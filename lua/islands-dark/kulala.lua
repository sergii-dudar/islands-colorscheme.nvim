-- =============================================================================
-- URL: https://github.com/sergii-dudar/islands-colorscheme.nvim
-- Filename: lua/islands-dark/kulala.lua
-- License: Apache-2.0
-- =============================================================================

-- kulala.nvim: the summary above a response,
--
--   Request: 2/2  Code: 0  Duration: 214.08 ms  Time: Dec 11 11:44:15
--   URL: POST https://example.org/auth/token  Env: uat  Status: 200  Assert: success
--   Buffer: /path/to/login.http::100  Name: login
--
-- kulala paints these lines in one colour (green, or red when the request failed) and has no highlight groups
-- for their parts. Here every part gets a group of its own (IjKulala*, colors/islands-dark.vim): the field names,
-- the method and the URL, the environment, the HTTP status by its class, and so on.
--
-- The fields are read from the text (`Name: value`, two spaces between fields), so a field that a later version
-- of kulala adds gets the plain colours, and lines that do not look like the summary are left alone.
--
-- Cost: a decoration provider. A window that shows the top of a kulala response reads the first three lines once
-- per change of the buffer and draws the kept marks on every redraw; the marks are ephemeral (drawn, not
-- stored). Other windows cost one comparison, or one filetype check when they show the top of their buffer.

local M = {}

local api = vim.api

local NS = api.nvim_create_namespace("islands-dark.kulala")
local AUGROUP = "IslandsDarkKulala"
-- Above kulala's own colour of the summary (1) and above Treesitter (100): in the views that kulala parses as
-- Markdown the summary is a paragraph of that document
local PRIORITY = 200
local FILETYPE = "kulala_ui"
local LAST_ROW = 2 -- the summary has three lines

local LABEL, VALUE = "IjKulalaLabel", "IjKulalaValue"
local METHOD, URL = "IjKulalaMethod", "IjKulalaUrl"
local SUCCESS, INFO, WARNING, ERROR = "IjKulalaSuccess", "IjKulalaInfo", "IjKulalaWarning", "IjKulalaError"

local active = false
-- The marks of the summary last seen: kulala has one response buffer
local kept_buf, kept_tick, kept_marks ---@type integer?, integer?, table?

--- Adds a mark of `len` bytes at byte `col` (from 0) of line `row` to a list of marks (four values per mark).
local function mark(list, row, col, len, group)
    if len > 0 then
        local n = #list
        list[n + 1], list[n + 2], list[n + 3], list[n + 4] = row, col, len, group
    end
end

--- The group of an HTTP status. Without a response kulala shows 0, or the exit code of curl when curl failed.
local function status_group(text)
    local code = tonumber(text)
    if not code or code == 0 then
        return VALUE
    elseif code < 100 or code >= 500 then
        return ERROR
    elseif code >= 400 then
        return WARNING
    elseif code >= 200 and code < 300 then
        return SUCCESS
    end
    return INFO -- 1xx and 3xx
end

-- Fields whose value has one group
local GROUPS = {
    Env = "IjKulalaEnv",
    Duration = "IjKulalaDuration",
    Name = "IjKulalaName",
}

-- Fields whose value has parts, or a group that depends on the value: function(list, row, col, text), where
-- `text` is the value and `col` its first byte
local VALUES = {
    -- The exit code of curl
    Code = function(list, row, col, text)
        mark(list, row, col, #text, text == "0" and VALUE or ERROR)
    end,
    Status = function(list, row, col, text)
        mark(list, row, col, #text, status_group(text))
    end,
    -- success, failed, or "-" for a request without asserts
    Assert = function(list, row, col, text)
        mark(list, row, col, #text, text == "success" and SUCCESS or text == "failed" and ERROR or LABEL)
    end,
    -- POST https://example.org/path
    URL = function(list, row, col, text)
        local method = text:match("^%u+ ")
        if method then
            mark(list, row, col, #method - 1, METHOD)
            mark(list, row, col + #method, #text - #method, URL)
        else
            mark(list, row, col, #text, URL)
        end
    end,
    -- /path/to/file.http::100, the file and the line of the request
    Buffer = function(list, row, col, text)
        local line = text:match("::%d+$")
        if line then
            local path = #text - #line
            mark(list, row, col, path, "IjKulalaPath")
            mark(list, row, col + path, 2, LABEL)
            mark(list, row, col + path + 2, #line - 2, VALUE)
        else
            mark(list, row, col, #text, "IjKulalaPath")
        end
    end,
}

--- Marks the fields of one line of the summary.
local function line_marks(list, row, line)
    local from, to = line:find("^%u%a*: ")
    while from do
        -- The value ends where the next field starts, or with the line
        local next_from, next_to = line:find("  %u%a*: ", to + 1)
        local name = line:sub(from, to - 2)
        local text = line:sub(to + 1, (next_from or #line + 1) - 1)
        mark(list, row, from - 1, to - from, LABEL)
        local value = VALUES[name]
        if value then
            value(list, row, to, text)
        else
            mark(list, row, to, #text, GROUPS[name] or VALUE)
        end
        from, to = next_from and next_from + 2, next_to
    end
end

--- Finds the marks of the summary at the top of a buffer; none when it does not start with one.
local function find(buf)
    local list = {}
    local lines = api.nvim_buf_get_lines(buf, 0, LAST_ROW + 1, false)
    if lines[1] and lines[1]:find("^Request: %d+/%d+  ") then
        for i, line in ipairs(lines) do
            line_marks(list, i - 1, line)
        end
    end
    return list
end

--- Colours the summary of a kulala response window (decoration provider).
local function on_win(_, _, buf, toprow, botrow)
    if not active or toprow > LAST_ROW or vim.bo[buf].filetype ~= FILETYPE then
        return false
    end
    local tick = api.nvim_buf_get_changedtick(buf)
    if kept_buf ~= buf or kept_tick ~= tick then
        kept_buf, kept_tick, kept_marks = buf, tick, find(buf)
    end
    local marks = kept_marks
    for i = 1, #marks, 4 do
        local row, col = marks[i], marks[i + 1]
        if row >= toprow and row <= botrow then
            api.nvim_buf_set_extmark(buf, NS, row, col, {
                end_col = col + marks[i + 2],
                hl_group = marks[i + 3],
                priority = PRIORITY,
                ephemeral = true,
            })
        end
    end
    return false
end

--- Starts the colours of the summary. Called from colors/islands-dark.vim every time the colorscheme is
--- loaded; another colorscheme stops them.
function M.setup()
    active = true
    kept_buf, kept_tick, kept_marks = nil, nil, nil
    api.nvim_set_decoration_provider(NS, { on_win = on_win })
    local augroup = api.nvim_create_augroup(AUGROUP, { clear = true })
    api.nvim_create_autocmd("ColorScheme", {
        group = augroup,
        callback = function()
            if vim.g.colors_name ~= "islands-dark" then
                active = false
                kept_buf, kept_tick, kept_marks = nil, nil, nil
                api.nvim_del_augroup_by_name(AUGROUP)
            end
        end,
    })
end

return M

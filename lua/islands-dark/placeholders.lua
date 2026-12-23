-- =============================================================================
-- URL: https://github.com/sergii-dudar/islands-colorscheme.nvim
-- Filename: lua/islands-dark/placeholders.lua
-- License: Apache-2.0
-- =============================================================================

-- Spring property placeholders in Java annotations, like @Value("${spring.application.name}") or
-- @KafkaListener(topics = "${app.topic:payments}"): the key gets its own colour (IjEmbeddedPlaceholder), the
-- default value and the `${ : }` signs the colours of code inside strings (IjEmbeddedString,
-- IjEmbeddedOperator). The Spring Boot language server colours a placeholder only inside SpEL (#{...},
-- @ConditionalOnExpression), so the plain ones are found here, from Treesitter, and also look the same before
-- the servers start.
--
-- Cost: a decoration provider. When a Java window shows new lines or a new Treesitter tree (after an edit), it
-- looks for "${" in the text of the visible lines (a few microseconds; most windows have none, and that is all).
-- Only when one has it, it asks the tree for the string pieces with "${" and keeps the placeholders of those that
-- belong to an annotation (about 0.1 ms). Any other redraw only draws the kept marks again. The marks are
-- ephemeral (drawn, not stored). Other buffers cost one filetype check per redraw.

local M = {}

local api = vim.api

local NS = api.nvim_create_namespace("islands-dark.placeholders")
local AUGROUP = "IslandsDarkPlaceholders"
-- The signs and the default value: above Treesitter's string (100), below the tokens of the language servers
-- (125 and more), so that where the Spring Boot server colours a placeholder itself (inside SpEL), its colours
-- win; they are the same groups. The key: above that server's colour of a property (131), so that a key has
-- one colour everywhere
local PRIORITY, KEY_PRIORITY = 110, 132
local SIGN, KEY, DEFAULT = "IjEmbeddedOperator", "IjEmbeddedPlaceholder", "IjEmbeddedString"

local active = false
local query ---@type vim.treesitter.Query|false|nil the string pieces with "${"; false when it cannot be parsed
local found = {} ---@type table<integer, table> window -> marks of its visible lines, with the tree and the lines

--- Adds a mark of `len` bytes at `col` of line `row` to a list of marks (four values per mark).
local function mark(list, row, col, len, group)
    if len > 0 then
        local n = #list
        list[n + 1], list[n + 2], list[n + 3], list[n + 4] = row, col, len, group
    end
end

--- Marks the placeholder that starts at byte `i` of `text` (at "${") and returns the byte after it, or nil
--- when it is not closed. A default value can hold placeholders itself: ${a:${b:c}}.
local function placeholder(list, row, col, text, i)
    local j = i + 2
    local len = #text
    while j <= len do
        local c = text:sub(j, j)
        if c == "}" or c == ":" then
            break
        end
        j = j + 1
    end
    if j > len then
        return nil
    end
    mark(list, row, col + i - 1, 2, SIGN)
    mark(list, row, col + i + 1, j - i - 2, KEY)
    if text:sub(j, j) == ":" then
        mark(list, row, col + j - 1, 1, SIGN)
        j = j + 1
        local from = j
        while j <= len and text:sub(j, j) ~= "}" do
            if text:sub(j, j + 1) == "${" then
                mark(list, row, col + from - 1, j - from, DEFAULT)
                j = placeholder(list, row, col, text, j)
                if not j then
                    return nil
                end
                from = j
            else
                j = j + 1
            end
        end
        if j > len then
            return nil
        end
        mark(list, row, col + from - 1, j - from, DEFAULT)
    end
    mark(list, row, col + j - 1, 1, SIGN)
    return j + 1
end

-- Nodes between a string literal and its annotation
local ANNOTATION_PARTS = {
    annotation_argument_list = true,
    element_value_pair = true,
    element_value_array_initializer = true,
    binary_expression = true,
}

--- Tells whether a string piece belongs to an annotation: @A("..."), @A(key = "..."), @A({"...", "..."}),
--- @A("..." + SUFFIX).
local function in_annotation(node)
    local parent = node:parent() -- the string literal
    for _ = 1, 5 do
        parent = parent and parent:parent()
        if not parent then
            return false
        end
        local kind = parent:type()
        if kind == "annotation" then
            return true
        elseif not ANNOTATION_PARTS[kind] then
            return false
        end
    end
    return false
end

--- Finds the marks of the placeholders in annotations between two lines of a tree.
local function find(buf, tree, toprow, botrow)
    local list = {}
    for _, node in query:iter_captures(tree:root(), buf, toprow, botrow + 1) do
        local row, col, end_row = node:range()
        if row == end_row and in_annotation(node) then
            local text = vim.treesitter.get_node_text(node, buf)
            local i = text:find("${", 1, true)
            while i do
                local after = placeholder(list, row, col, text, i)
                i = after and text:find("${", after, true)
            end
        end
    end
    return list
end

--- Tells whether one of the lines from `toprow` to `botrow` (0-based, inclusive) of a buffer contains `text`.
local function lines_contain(buf, toprow, botrow, text)
    for _, line in ipairs(api.nvim_buf_get_lines(buf, toprow, botrow + 1, false)) do
        if line:find(text, 1, true) then
            return true
        end
    end
    return false
end

--- Colours the placeholders of the visible lines of a Java window (decoration provider). The marks are kept per
--- window with the tree and the lines they were found for: a new tree comes with every edit.
local function on_win(_, win, buf, toprow, botrow)
    if not active or vim.bo[buf].filetype ~= "java" then
        return false
    end
    local ok, parser = pcall(vim.treesitter.get_parser, buf, "java", { error = false })
    local tree = ok and parser and parser:trees()[1]
    if not tree then
        return false
    end
    local kept = found[win]
    if not (kept and kept.tree == tree and kept.top == toprow and kept.bot == botrow) then
        local list = {}
        -- Most windows show no "${" at all: nothing to mark, so no need to ask the tree (nor to parse the query)
        if lines_contain(buf, toprow, botrow, "${") then
            if query == nil then
                ok, query = pcall(vim.treesitter.query.parse, "java", '((string_fragment) @s (#lua-match? @s "%${"))')
                query = ok and query or false
            end
            if query then
                list = find(buf, tree, toprow, botrow)
            end
        end
        kept = { tree = tree, top = toprow, bot = botrow, marks = list }
        found[win] = kept
    end
    local marks = kept.marks
    for i = 1, #marks, 4 do
        local col, group = marks[i + 1], marks[i + 3]
        api.nvim_buf_set_extmark(buf, NS, marks[i], col, {
            end_col = col + marks[i + 2],
            hl_group = group,
            priority = group == KEY and KEY_PRIORITY or PRIORITY,
            ephemeral = true,
        })
    end
    return false
end

--- Starts the placeholder colours. Called from colors/islands-dark.vim every time the colorscheme is loaded;
--- another colorscheme stops them.
function M.setup()
    active = true
    found = {}
    api.nvim_set_decoration_provider(NS, { on_win = on_win })
    local augroup = api.nvim_create_augroup(AUGROUP, { clear = true })
    api.nvim_create_autocmd("WinClosed", {
        group = augroup,
        callback = function(ev)
            found[tonumber(ev.match)] = nil
        end,
    })
    api.nvim_create_autocmd("ColorScheme", {
        group = augroup,
        callback = function()
            if vim.g.colors_name ~= "islands-dark" then
                active = false
                found = {}
                api.nvim_del_augroup_by_name(AUGROUP)
            end
        end,
    })
end

return M

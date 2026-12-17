-- =============================================================================
-- URL: https://github.com/sergii-dudar/islands-colorscheme.nvim
-- Filename: lua/islands-dark/grug-far.lua
-- License: Apache-2.0
-- =============================================================================

-- grug-far.nvim: whole-line backgrounds in the replace preview, as in a diff.
--
--   ▒   8         this.orderRepository = orderRepository;    the line as it is now (- sign)
--   ▒   8         this.orders = orders;                      the line after the replace (+ sign)
--
-- grug-far colours the replaced words (GrugFarResultsMatchRemoved / GrugFarResultsMatchAdded) and the sign in
-- front of the line, and has no group for the whole line. Here every line with grug-far's "removed" or "added"
-- sign gets a background under the whole line (IjGrugFarLine*, colors/islands-dark.vim); the words keep their
-- stronger colour on top. On the cursor row the background is one step lighter, so that the cursor line stays
-- visible. The line numbers and the [n] counters are grug-far's own virtual text and keep their colours.
--
-- Cost: a decoration provider. A grug-far window reads the signs of its visible lines on every redraw; the
-- backgrounds are ephemeral (drawn, not stored). Other windows cost one filetype check per redraw.

local M = {}

local api = vim.api

local NS = api.nvim_create_namespace("islands-dark.grug-far")
local AUGROUP = "IslandsDarkGrugFar"
local FILETYPE = "grug-far"
-- Under everything else on the line: the Treesitter colours of the result text and grug-far's colours of the
-- replaced words are drawn over it
local PRIORITY = 1

-- grug-far's sign group -> { group of the line, group of the line on the cursor row }
local LINES = {
    GrugFarResultsRemoveIndicator = { "IjGrugFarLineRemoved", "IjGrugFarLineRemovedCursor" },
    GrugFarResultsAddIndicator = { "IjGrugFarLineAdded", "IjGrugFarLineAddedCursor" },
}

local active = false

--- The row (from 0) that a window shows with the cursor line, or -1 when it shows no cursor line.
---@param win integer
---@return integer
local function cursor_row(win)
    local wo = vim.wo[win]
    if not wo.cursorline or wo.cursorlineopt == "number" then
        return -1
    end
    return api.nvim_win_get_cursor(win)[1] - 1
end

--- Draws the line backgrounds of a grug-far window (decoration provider).
local function on_win(_, win, buf, toprow, botrow)
    if not active or vim.bo[buf].filetype ~= FILETYPE then
        return false
    end
    local signs = api.nvim_buf_get_extmarks(buf, -1, { toprow, 0 }, { botrow, -1 }, { details = true, type = "sign" })
    if #signs == 0 then
        return false
    end
    local cursor = cursor_row(win)
    for _, sign in ipairs(signs) do
        local groups = LINES[sign[4].sign_hl_group]
        if groups then
            local row = sign[2]
            -- Up to the start of the next line, so that the background goes on after the end of the text;
            -- strict = false for the last line of the buffer, which has no next line
            api.nvim_buf_set_extmark(buf, NS, row, 0, {
                end_row = row + 1,
                end_col = 0,
                hl_eol = true,
                hl_group = groups[row == cursor and 2 or 1],
                priority = PRIORITY,
                strict = false,
                ephemeral = true,
            })
        end
    end
    return false
end

--- Starts the line backgrounds. Called from colors/islands-dark.vim every time the colorscheme is loaded;
--- another colorscheme stops them.
function M.setup()
    active = true
    api.nvim_set_decoration_provider(NS, { on_win = on_win })
    local augroup = api.nvim_create_augroup(AUGROUP, { clear = true })
    api.nvim_create_autocmd("ColorScheme", {
        group = augroup,
        callback = function()
            if vim.g.colors_name ~= "islands-dark" then
                active = false
                api.nvim_del_augroup_by_name(AUGROUP)
            end
        end,
    })
end

return M

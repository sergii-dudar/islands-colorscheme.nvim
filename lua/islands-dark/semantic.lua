-- =============================================================================
-- URL: https://github.com/sergii-dudar/islands-colorscheme.nvim
-- Filename: lua/islands-dark/semantic.lua
-- License: Apache-2.0
-- =============================================================================

-- Semantic highlighting, as in IntelliJ IDEA: every parameter and local variable gets a colour picked by its
-- name, so one name has one colour wherever it is used.
--
-- The names come from the semantic tokens of the language server, so it works where a server sends them.
-- The colours are a spectrum generated from a few base colours the way IntelliJ does it: 4 colours between
-- every two neighbours (5 base colours give 21). A name is hashed with IntelliJ's own function, so an ASCII name
-- lands on the same place of the spectrum as in the IDE. IntelliJ does two more things, which this module does
-- not do: it moves a name to a free colour when two names of one method land on the same one, and it shifts a
-- generated colour that is too close to another colour of its scheme.
--
-- Cost: Neovim fires `LspTokenUpdate` once for every token it marks. For a parameter or a local variable the
-- callback reads the name, finds its highlight group in a table and adds one highlight; for any other token it
-- returns after two comparisons. Most of the cost is Neovim's own call of the event, so every buffer gets its
-- own hook: a hook with a pattern has the pattern matched against the file name for every single token.
--
-- The same hook gives code inside Java strings its own colours (always on, also without semantic highlighting).
-- The Spring Boot language server colours SpEL, JPQL/HQL, SQL and cron there with ordinary token types (keyword,
-- method, property, variable...), which would otherwise get the colours of Java code. Its tokens inside strings
-- have no modifiers; it also sends a copy of the Java tokens, which are treated as the tokens of any server.
-- Without semantic highlighting only Java buffers of such a server get the hook.

local M = {}

local api = vim.api
local bit = require("bit")
local band, bxor, lshift, rshift, tobit = bit.band, bit.bxor, bit.lshift, bit.rshift, bit.tobit
local byte = string.byte

local AUGROUP = "IslandsDarkSemantic"
local GROUP = "IjSemantic"
local BETWEEN = 4 -- generated colours between two base colours, as in IntelliJ
local SEED = 0x55AA -- IntelliJ's seed for the hash of a name
local MURMUR = 0x5bd1e995
-- Above the server's own highlights of a token (125 to 127) and above the Treesitter captures that the theme's
-- queries raise over them (130), so that a variable keeps its colour where it is called
local MARK = { priority = 131 }

-- Groups for the tokens of code inside Java strings, by token type
local EMBEDDED = {
    keyword = "IjEmbeddedKeyword",
    operator = "IjEmbeddedOperator",
    number = "IjEmbeddedNumber",
    string = "IjEmbeddedString",
    property = "IjEmbeddedProperty",
    method = "IjEmbeddedFunction",
    variable = "IjEmbeddedVariable",
    parameter = "IjEmbeddedParameter",
    type = "IjEmbeddedType",
    class = "IjEmbeddedType",
    interface = "IjEmbeddedType",
    namespace = "IjEmbeddedNamespace",
    enum = "IjEmbeddedConstant",
    enumMember = "IjEmbeddedConstant",
    macro = "IjEmbeddedConstant",
}
-- Treesitter nodes that hold the text of a Java string literal (text blocks too)
local STRING_TEXT = { string_fragment = true, multiline_string_fragment = true, escape_sequence = true }

local count = 0 -- colours in the spectrum
local groups = {} ---@type table<string, string|false> name -> highlight group, false: never coloured
local rules = {} ---@type table<integer, table> client id -> how the server marks its local variables
local java_buffers = {} ---@type table<integer, boolean> buffer -> whether it holds Java
local highlight_token ---@type function? vim.lsp.semantic_tokens.highlight_token, taken at the first token

--- Multiplies two 32-bit numbers with the wrap-around of Java's `int`.
local function mul(a, b)
    local al, bl = band(a, 0xffff), band(b, 0xffff)
    return tobit(al * bl + lshift(band(rshift(a, 16) * bl + al * rshift(b, 16), 0xffff), 16))
end

--- Hashes a name as IntelliJ does (StringHash.murmur, over bytes instead of UTF-16 units).
local function murmur(name)
    local len = #name
    local h = bxor(SEED, len)
    local i = 1
    while i + 3 <= len do
        local c1, c2, c3, c4 = byte(name, i, i + 3)
        local k = mul(tobit(c1 + lshift(c2, 8) + lshift(c3, 16) + lshift(c4, 24)), MURMUR)
        k = mul(bxor(k, rshift(k, 24)), MURMUR)
        h = bxor(mul(h, MURMUR), k)
        i = i + 4
    end
    local rest = len - i + 1
    if rest > 0 then
        if rest == 3 then
            h = bxor(h, lshift(byte(name, i + 2), 16))
        end
        if rest >= 2 then
            h = bxor(h, lshift(byte(name, i + 1), 8))
        end
        h = mul(bxor(h, byte(name, i)), MURMUR)
    end
    h = mul(bxor(h, rshift(h, 13)), MURMUR)
    return bxor(h, rshift(h, 15))
end

--- Finds the highlight group of a name and remembers it; `false` for what is not a name of its own
--- (`_`, `self`, `this`, and tokens that are not names, like Lua's method colon and `...`).
local function group_of(name)
    local first = byte(name, 1)
    local group = false
    -- a name starts with a letter, `_`, `$` or a non-ASCII character
    local starts_name = first
        and (
            first >= 128
            or first == 95
            or first == 36
            or (first >= 65 and first <= 90)
            or (first >= 97 and first <= 122)
        )
    if starts_name and name ~= "_" and name ~= "self" and name ~= "this" then
        group = GROUP .. (math.abs(math.fmod(murmur(name), count)) + 1)
    end
    groups[name] = group
    return group
end

--- Works out how a server marks its local variables and remembers it. The TypeScript servers have the modifier
--- `local` and clangd has `functionScope`; the other servers only mark what is not local. The Go server sends
--- constants as read-only variables; whether a server is the Go server is decided by the first buffer it sends
--- tokens for. A server with operator tokens colours code inside strings when it serves Java (jdtls has none).
local function rule_of(client_id, buf)
    local client = vim.lsp.get_client_by_id(client_id)
    local provider = client and client.server_capabilities.semanticTokensProvider
    local legend = provider and provider.legend or {}
    local rule = { constants = vim.bo[buf].filetype:find("^go") ~= nil }
    for _, modifier in ipairs(legend.tokenModifiers or {}) do
        if modifier == "local" or modifier == "functionScope" then
            rule.scope = modifier
        end
    end
    for _, kind in ipairs(legend.tokenTypes or {}) do
        if kind == "operator" then
            rule.embedded = true
        end
    end
    rules[client_id] = rule
    return rule
end

--- Tells whether a position of a Java buffer lies in the text of a string literal (text blocks too), after the
--- Treesitter tree that highlights the buffer. The quotes do not count: a token over a whole literal is not code
--- inside it.
local function in_string(buf, line, col)
    local ok, parser = pcall(vim.treesitter.get_parser, buf, "java", { error = false })
    local tree = ok and parser and parser:trees()[1]
    if not tree then
        return false
    end
    local node = tree:root():named_descendant_for_range(line, col, line, col + 1)
    return node ~= nil and STRING_TEXT[node:type()] == true
end

--- Finds the semantic highlighting group of the name a token covers; nil or false when it has none.
local function name_group(buf, token)
    local line = token.line
    -- the tokens can be older than the text for a moment, so the position may be gone
    local ok, text = pcall(api.nvim_buf_get_text, buf, line, token.start_col, token.end_line or line, token.end_col, {})
    local name = ok and text[1]
    if not name then
        return nil
    end
    local group = groups[name]
    if group == nil then
        group = group_of(name)
    end
    return group
end

--- Gives a token of code inside a Java string its own colour and tells whether it was one; with semantic
--- highlighting a variable or a parameter there gets the colour of its name, as in Java code (SpEL's #amount
--- the colour of the parameter amount). Code in a string is told apart by two things: its tokens have no
--- modifiers (most tokens of Java code have some), and they lie in the text of a string literal.
local function on_embedded_token(ev, token, client_id)
    local kind = token.type
    local group = EMBEDDED[kind]
    if not (group and next(token.modifiers) == nil and in_string(ev.buf, token.line, token.start_col)) then
        return false
    end
    if count > 0 and (kind == "variable" or kind == "parameter") then
        group = name_group(ev.buf, token) or group
    end
    highlight_token = highlight_token or vim.lsp.semantic_tokens.highlight_token
    highlight_token(token, ev.buf, client_id, group, MARK)
    return true
end

--- Gives a parameter or a local variable the colour of its name, and code inside Java strings its own colours
--- (`LspTokenUpdate`).
local function on_token(ev)
    local data = ev.data
    local token = data.token
    local rule = rules[data.client_id] or rule_of(data.client_id, ev.buf)
    if rule.embedded and java_buffers[ev.buf] and on_embedded_token(ev, token, data.client_id) then
        return
    end
    if count == 0 then
        return
    end
    local kind = token.type
    if kind == "variable" then
        local modifiers = token.modifiers
        if rule.scope then
            if not modifiers[rule.scope] then
                return
            end
        elseif
            modifiers.static
            or modifiers.global
            or modifiers.defaultLibrary
            or (rule.constants and modifiers.readonly)
        then
            return
        end
    elseif kind ~= "parameter" then
        return
    end
    local group = name_group(ev.buf, token)
    if group then
        highlight_token = highlight_token or vim.lsp.semantic_tokens.highlight_token
        highlight_token(token, ev.buf, data.client_id, group, MARK)
    end
end

--- Reads a colour like `#529d52` or `529D52` into `{ red, green, blue }`.
local function parse(hex)
    local r, g, b = tostring(hex):match("^#?(%x%x)(%x%x)(%x%x)$")
    if r then
        return { tonumber(r, 16), tonumber(g, 16), tonumber(b, 16) }
    end
end

--- Builds the spectrum: the base colours with `BETWEEN` colours generated between every two neighbours, in the
--- order and with the rounding of IntelliJ's ColorGenerator.
local function spectrum(stops)
    local colors = {}
    for i, stop in ipairs(stops) do
        local previous = stops[i - 1]
        for step = 1, previous and BETWEEN or 0 do
            local color = {}
            for channel = 1, 3 do
                color[channel] =
                    math.floor(previous[channel] + (stop[channel] - previous[channel]) * step / (BETWEEN + 1))
            end
            colors[#colors + 1] = color
        end
        colors[#colors + 1] = stop
    end
    return colors
end

--- Finds the nearest colour of the 256-colour terminal palette (colour cube or grey ramp), for a terminal
--- without true colour.
local function cterm(r, g, b)
    local levels = { [0] = 0, 95, 135, 175, 215, 255 }
    local function level(value)
        return value < 48 and 0 or value < 115 and 1 or math.floor((value - 35) / 40)
    end
    local lr, lg, lb = level(r), level(g), level(b)
    local grey = math.max(0, math.min(23, math.floor(((r + g + b) / 3 - 8) / 10 + 0.5)))
    local shade = 8 + grey * 10
    local to_cube = (r - levels[lr]) ^ 2 + (g - levels[lg]) ^ 2 + (b - levels[lb]) ^ 2
    local to_grey = (r - shade) ^ 2 + (g - shade) ^ 2 + (b - shade) ^ 2
    return to_grey < to_cube and 232 + grey or 16 + 36 * lr + 6 * lg + lb
end

--- Calls `on_token` and switches the feature off at the first error: the error would come back for every token,
--- and errors inside the token event also stop Neovim's own semantic highlighting.
local function on_token_guarded(ev)
    local ok, err = pcall(on_token, ev)
    if not ok then
        pcall(api.nvim_del_augroup_by_name, AUGROUP)
        vim.schedule(function()
            vim.notify(
                "islands-dark: semantic highlighting and the colours of code in strings are switched off: "
                    .. tostring(err),
                vim.log.levels.WARN
            )
        end)
    end
end

--- Hooks the token event for one buffer, once, when a feature needs it: semantic highlighting needs every buffer
--- with a server, the colours of code in strings only Java buffers of a server that colours such code.
local function hook(buf, client_id)
    if not api.nvim_buf_is_valid(buf) then
        return
    end
    java_buffers[buf] = vim.bo[buf].filetype == "java"
    if count == 0 then
        local rule = rules[client_id] or rule_of(client_id, buf)
        if not (rule.embedded and java_buffers[buf]) then
            return
        end
    end
    if #api.nvim_get_autocmds({ group = AUGROUP, event = "LspTokenUpdate", buffer = buf }) == 0 then
        api.nvim_create_autocmd("LspTokenUpdate", { group = AUGROUP, buffer = buf, callback = on_token_guarded })
    end
end

--- Asks the servers for their tokens again, so that tokens marked before a change are marked anew. Does nothing
--- before the first language server has started.
local function refresh()
    local semantic_tokens = package.loaded["vim.lsp.semantic_tokens"]
    if semantic_tokens then
        semantic_tokens.force_refresh()
    end
end

--- Turns semantic highlighting on or off and hooks the buffers that need the token event. Called from
--- colors/islands-dark.vim every time the colorscheme is loaded, because loading it clears the highlight groups.
---@param opts { enabled: boolean, colors: string[] }
function M.setup(opts)
    local was_on = pcall(api.nvim_get_autocmds, { group = AUGROUP })
    local before = count
    local stops = {}
    -- a wrong value of the option (not a list, no usable colour) must not stop the colorscheme from loading
    for _, hex in ipairs(opts.enabled and type(opts.colors) == "table" and opts.colors or {}) do
        stops[#stops + 1] = parse(hex)
    end
    local colors = spectrum(stops)
    count = #colors
    groups = {}
    if count == 0 and opts.enabled then
        vim.schedule(function()
            vim.notify(
                "islands-dark: semantic highlighting off: g:islands_dark_semantic_colors has no '#rrggbb' colour",
                vim.log.levels.WARN
            )
        end)
    end
    for i, color in ipairs(colors) do
        local r, g, b = color[1], color[2], color[3]
        api.nvim_set_hl(0, GROUP .. i, { fg = string.format("#%02x%02x%02x", r, g, b), ctermfg = cterm(r, g, b) })
    end
    -- clearing the group also drops the hooks of the buffers: semantic highlighting may have been turned off
    local augroup = api.nvim_create_augroup(AUGROUP, { clear = true })
    api.nvim_create_autocmd("LspAttach", {
        group = augroup,
        callback = function(ev)
            hook(ev.buf, ev.data.client_id)
        end,
    })
    -- buffers that have a server already: the colorscheme was loaded again, or after the servers
    if package.loaded["vim.lsp"] then
        for _, client in ipairs((vim.lsp.get_clients or vim.lsp.get_active_clients)()) do
            for buf in pairs(client.attached_buffers) do
                hook(buf, client.id)
            end
        end
    end
    api.nvim_create_autocmd("ColorScheme", {
        group = augroup,
        callback = function()
            -- another colorscheme has cleared the colours
            if vim.g.colors_name ~= "islands-dark" then
                api.nvim_del_augroup_by_name(AUGROUP)
            end
        end,
    })
    -- with another number of colours a name lands on another one: tokens marked before must be marked anew
    if not was_on or before ~= count then
        refresh()
    end
end

return M

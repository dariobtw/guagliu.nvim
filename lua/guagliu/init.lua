local theme = require("guagliu.theme")

local M = {}

local config = {
  transparent = false,
  terminal_colors = true,
}

M.setup = function(opts)
  config = vim.tbl_deep_extend("force", config, opts or {})

  if config.terminal_colors then
    for i = 0, 15 do
      vim.g["terminal_color_" .. i] = theme.terminal[i]
    end
  end

  local a = theme.colors.ansi
  local c = theme.colors

  local red, redBri = a[2], a[10]
  local green, greenBri = a[3], a[11]
  local yellow, yellowBri = a[4], a[12]
  local blue, blueBri = a[5], a[13]
  local magenta, magentaBri = a[6], a[14]
  local cyan, cyanBri = a[7], a[15]
  local white, whiteBri = a[8], a[16]
  local black, blackBri = a[1], a[9]
  local accent = c.accent

  local bg = c.bg
  local fg = c.fg
  local dim = "#55555a"
  local cursorline = "#171719"
  local visual = "#2b2b2f"

  if config.transparent then
    bg = "NONE"
  end

  local function hl(group, spec)
    vim.api.nvim_set_hl(0, group, spec)
  end

  local function link(from, to)
    vim.api.nvim_set_hl(0, from, { link = to, default = true })
  end

  ------------------------------------------------------------------
  -- Editor
  ------------------------------------------------------------------
  hl("Normal", { fg = fg, bg = bg })
  hl("NormalFloat", { fg = fg, bg = config.transparent and bg or blackBri })
  hl("NormalSB", { fg = fg, bg = blackBri })
  hl("FloatBorder", { fg = cyan, bg = config.transparent and bg or blackBri })
  hl("FloatTitle", { fg = blueBri, bg = config.transparent and bg or blackBri })
  hl("EndOfBuffer", { fg = fg })
  link("NonText", "Comment")
  link("SpecialKey", "Comment")
  link("Whitespace", "Comment")

  hl("Cursor", { fg = black, bg = cyanBri })
  hl("CursorLine", { bg = cursorline })
  hl("CursorLineNr", { fg = cyanBri })
  hl("CursorColumn", { bg = cursorline })
  hl("CursorIM", { fg = black, bg = cyanBri })
  hl("Visual", { bg = visual })
  hl("VisualNOS", { fg = fg, bg = visual })
  hl("Search", { fg = black, bg = yellowBri })
  hl("IncSearch", { fg = black, bg = cyanBri })
  hl("CurSearch", { fg = black, bg = magentaBri })
  hl("MatchParen", { fg = yellowBri, bg = "NONE" })
  hl("MatchWord", { fg = yellowBri, underline = true })
  hl("WildMenu", { fg = black, bg = blueBri })
  hl("QuickFixLine", { bg = visual })
  hl("Conceal", { fg = dim })

  hl("LineNr", { fg = a[8], bg = bg })
  hl("SignColumn", { fg = a[1], bg = bg })
  hl("FoldColumn", { fg = a[1], bg = bg })
  hl("ColorColumn", { bg = cursorline })
  hl("CursorSign", { fg = fg })

  hl("StatusLine", { fg = fg, bg = blackBri })
  hl("StatusLineNC", { fg = a[1], bg = blackBri })
  hl("StatusLineTerm", { fg = fg, bg = blackBri })
  hl("StatusLineTermNC", { fg = a[1], bg = blackBri })
  hl("WinBar", { fg = fg, bg = blackBri })
  hl("WinBarNC", { fg = a[1], bg = blackBri })
  hl("WinSeparator", { fg = a[1], bg = bg })
  hl("TabLine", { fg = a[1], bg = blackBri })
  hl("TabLineSel", { fg = fg, bg = bg })
  hl("TabLineFill", { fg = fg, bg = blackBri })
  hl("Title", { fg = magentaBri, bold = true })

  hl("Pmenu", { fg = fg, bg = blackBri })
  hl("PmenuSel", { fg = black, bg = blueBri })
  hl("PmenuKind", { fg = cyanBri, bg = blackBri })
  hl("PmenuKindSel", { fg = black, bg = blueBri })
  hl("PmenuExtra", { fg = fg, bg = blackBri })
  hl("PmenuExtraSel", { fg = black, bg = blueBri })
  hl("PmenuSbar", { bg = blackBri })
  hl("PmenuThumb", { bg = a[1] })

  hl("MsgArea", { fg = fg, bg = bg })
  hl("MsgSeparator", { fg = fg, bg = bg })
  hl("ModeMsg", { fg = whiteBri })
  hl("Msg", { fg = fg })
  hl("Error", { fg = redBri, bg = "NONE" })
  hl("ErrorMsg", { fg = redBri })
  hl("WarningMsg", { fg = yellowBri })
  hl("InfoMsg", { fg = cyanBri })
  hl("Question", { fg = greenBri })
  hl("MoreMsg", { fg = greenBri })
  hl("Debug", { fg = yellowBri })

  hl("DiffAdd", { fg = greenBri, bg = "NONE" })
  hl("DiffChange", { fg = yellowBri, bg = "NONE" })
  hl("DiffDelete", { fg = redBri, bg = "NONE" })
  hl("DiffText", { fg = blueBri, bg = "NONE" })

  hl("SpellBad", { fg = redBri, undercurl = true })
  hl("SpellCap", { fg = yellowBri, undercurl = true })
  hl("SpellLocal", { fg = cyanBri, undercurl = true })
  hl("SpellRare", { fg = magentaBri, undercurl = true })

  hl("Directory", { fg = blueBri })

  -- Diagnostics
  hl("DiagnosticError", { fg = redBri })
  hl("DiagnosticWarn", { fg = yellowBri })
  hl("DiagnosticInfo", { fg = cyanBri })
  hl("DiagnosticHint", { fg = fg })
  hl("DiagnosticOk", { fg = greenBri })
  hl("DiagnosticUnderlineError", { undercurl = true, sp = redBri })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = yellowBri })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = cyanBri })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = fg })
  hl("DiagnosticSignError", { fg = redBri })
  hl("DiagnosticSignWarn", { fg = yellowBri })
  hl("DiagnosticSignInfo", { fg = cyanBri })
  hl("DiagnosticSignHint", { fg = fg })
  hl("DiagnosticVirtualTextError", { fg = redBri })
  hl("DiagnosticVirtualTextWarn", { fg = yellowBri })
  hl("DiagnosticVirtualTextInfo", { fg = cyanBri })
  hl("DiagnosticVirtualTextHint", { fg = fg })
  hl("DiagnosticFloatingError", { fg = redBri })
  hl("DiagnosticFloatingWarn", { fg = yellowBri })
  hl("DiagnosticFloatingInfo", { fg = cyanBri })
  hl("DiagnosticFloatingHint", { fg = fg })

  -- LSP
  hl("LspReferenceText", { bg = visual })
  hl("LspReferenceRead", { bg = visual })
  hl("LspReferenceWrite", { bg = visual })
  hl("LspSignatureActiveParameter", { fg = yellowBri, bold = true })
  hl("LspCodeLens", { fg = a[1] })
  hl("LspInlayHint", { fg = a[1] })

  ------------------------------------------------------------------
  -- Syntax
  ------------------------------------------------------------------
  hl("Comment", { fg = "#7c7c82", italic = true })
  hl("Todo", { fg = accent[2], bg = "NONE", bold = true })

  hl("Constant", { fg = magentaBri })
  link("String", "Constant")
  link("Character", "Constant")
  hl("Number", { fg = yellowBri })
  link("Boolean", "Number")
  link("Float", "Number")

  hl("Identifier", { fg = cyanBri })
  hl("Function", { fg = blueBri })

  hl("Statement", { fg = redBri })
  link("Conditional", "Statement")
  link("Repeat", "Statement")
  link("Label", "Statement")
  link("Keyword", "Statement")
  link("Exception", "Statement")
  link("Operator", "Statement")

  hl("PreProc", { fg = yellowBri })
  link("Include", "PreProc")
  link("Define", "PreProc")
  link("Macro", "PreProc")
  link("PreCondit", "PreProc")

  hl("Type", { fg = greenBri })
  link("StorageClass", "Type")
  link("Structure", "Type")
  link("Typedef", "Type")

  hl("Special", { fg = cyan })
  link("SpecialChar", "Special")
  link("Tag", "Special")
  link("Delimiter", "Special")
  link("SpecialComment", "Special")

  hl("Underlined", { underline = true })
  hl("Bold", { bold = true })
  hl("Italic", { italic = true })

  ------------------------------------------------------------------
  -- Tree-sitter
  ------------------------------------------------------------------
  link("@comment", "Comment")
  link("@comment.todo", "Todo")
  link("@comment.error", "DiagnosticError")
  link("@comment.warning", "DiagnosticWarn")
  link("@comment.note", "DiagnosticInfo")

  link("@constant", "Constant")
  link("@constant.builtin", "Special")
  link("@constant.macro", "Define")
  link("@string", "String")
  link("@string.escape", "SpecialChar")
  link("@string.special", "SpecialChar")
  link("@string.regex", "SpecialChar")
  link("@character", "Character")
  link("@character.special", "SpecialChar")
  link("@number", "Number")
  link("@boolean", "Boolean")
  link("@float", "Float")

  link("@function", "Function")
  link("@function.call", "Function")
  link("@function.builtin", "Special")
  link("@function.macro", "Macro")
  link("@method", "Function")
  link("@method.call", "Function")
  link("@constructor", "Type")
  link("@keyword", "Keyword")
  link("@keyword.function", "Function")
  link("@keyword.return", "Keyword")
  link("@keyword.operator", "Operator")
  link("@keyword.storage", "StorageClass")
  link("@operator", "Operator")
  link("@parameter", "Identifier")
  link("@parameter.reference", "Identifier")
  link("@variable", "Identifier")
  link("@variable.builtin", "Special")
  link("@variable.member", "Identifier")
  link("@property", "Identifier")
  link("@field", "Identifier")
  link("@type", "Type")
  link("@type.builtin", "Special")
  link("@type.definition", "Typedef")
  link("@namespace", "Include")
  link("@label", "Label")
  link("@punctuation.delimiter", "Delimiter")
  link("@punctuation.bracket", "Delimiter")
  link("@punctuation.special", "SpecialComment")
  link("@error", "Error")
  link("@preproc", "PreProc")
  link("@define", "Define")
  link("@macro", "Macro")
  link("@conditional", "Conditional")
  link("@repeat", "Repeat")
  link("@exception", "Exception")
  link("@include", "Include")
  link("@storageclass", "StorageClass")
  link("@attribute", "PreProc")
  link("@tag", "Tag")
  link("@tag.attribute", "Type")
  link("@tag.delimiter", "Delimiter")

  -- Text
  hl("@text", { fg = fg })
  hl("@text.strong", { bold = true })
  hl("@text.emphasis", { italic = true })
  hl("@text.underline", { underline = true })
  hl("@text.strike", { strikethrough = true })
  hl("@text.title", { fg = magentaBri, bold = true })
  hl("@text.uri", { fg = accent[1], underline = true })
  hl("@text.literal", { fg = greenBri })
  hl("@text.reference", { fg = cyanBri })
  link("@text.environment", "Macro")
  link("@text.todo", "Todo")
  hl("@text.note", { fg = cyanBri })
  hl("@text.warning", { fg = yellowBri })
  hl("@text.danger", { fg = redBri })

  -- LSP semantic tokens
  link("@lsp.type.namespace", "@namespace")
  link("@lsp.type.class", "Type")
  link("@lsp.type.enum", "Type")
  link("@lsp.type.enumMember", "Number")
  link("@lsp.type.function", "Function")
  link("@lsp.type.interface", "Type")
  link("@lsp.type.keyword", "Keyword")
  link("@lsp.type.method", "Function")
  link("@lsp.type.property", "Identifier")
  link("@lsp.type.struct", "Type")
  link("@lsp.type.type", "Type")
  link("@lsp.type.typeParameter", "SpecialChar")
  link("@lsp.type.variable", "Identifier")
  link("@lsp.typemod.function.defaultLibrary", "Function")
  link("@lsp.typemod.function.readonly", "Function")
  link("@lsp.typemod.keyword.async", "Keyword")
  link("@lsp.typemod.macro.defaultLibrary", "Macro")
  link("@lsp.typemod.type.defaultLibrary", "Type")
  link("@lsp.typemod.variable.defaultLibrary", "Identifier")
  link("@lsp.typemod.variable.readonly", "Constant")

  vim.g.colors_name = "guagliu"
end

M.colors = theme.colors
M.theme = theme

return M

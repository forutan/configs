-- VSCode "Dark Modern" syntax colors, layered on top of the current
-- colorscheme (inspired by Mofiqul/vscode.nvim).
--
-- Token colors are taken verbatim from VSCode's Dark Modern theme, which
-- inherits its tokenColors from Dark+ (dark_plus.json -> dark_vs.json).
-- Only code highlighting is overridden -- the background / UI colors of the
-- active colorscheme are left untouched. Re-applied on every :colorscheme.

local M = {}

-- https://code.visualstudio.com (Dark Modern token colors)
local C = {
  comment = '#6A9955',
  keyword = '#569CD6',
  control = '#C586C0', -- if / for / return / import
  string = '#CE9178',
  escape = '#D7BA7D',
  regex = '#D16969',
  number = '#B5CEA8',
  boolean = '#569CD6',
  func = '#DCDCAA',
  type = '#4EC9B0',
  variable = '#9CDCFE',
  constant = '#4FC1FF',
  operator = '#D4D4D4',
  delimiter = '#D4D4D4',
  label = '#C8C8C8',
  tag = '#569CD6',
  attribute = '#9CDCFE',
  tag_delim = '#808080',
}

local function hl(name, spec)
  vim.api.nvim_set_hl(0, name, spec)
end

local function apply()
  -- Built-in (fallback for buffers without treesitter)
  hl('Comment', { fg = C.comment })
  hl('String', { fg = C.string })
  hl('Character', { fg = C.string })
  hl('Number', { fg = C.number })
  hl('Boolean', { fg = C.boolean })
  hl('Identifier', { fg = C.variable })
  hl('Function', { fg = C.func })
  hl('Statement', { fg = C.keyword })
  hl('Conditional', { fg = C.control })
  hl('Repeat', { fg = C.control })
  hl('Label', { fg = C.label })
  hl('Operator', { fg = C.operator })
  hl('Delimiter', { fg = C.delimiter })
  hl('Type', { fg = C.type })
  hl('PreProc', { fg = C.control })
  hl('Special', { fg = C.escape })

  -- Treesitter
  local groups = {
    -- comments
    ['@comment'] = { fg = C.comment },

    -- keywords
    ['@keyword'] = { fg = C.keyword },
    ['@keyword.function'] = { fg = C.keyword },
    ['@keyword.operator'] = { fg = C.control },
    ['@keyword.return'] = { fg = C.control },
    ['@keyword.exception'] = { fg = C.control },
    ['@keyword.control'] = { fg = C.control },
    ['@keyword.import'] = { fg = C.control },
    ['@keyword.repeat'] = { fg = C.control },
    ['@keyword.conditional'] = { fg = C.control },
    ['@repeat'] = { fg = C.control }, -- legacy capture names
    ['@conditional'] = { fg = C.control },
    ['@include'] = { fg = C.control },

    -- primitives
    ['@string'] = { fg = C.string },
    ['@string.escape'] = { fg = C.escape },
    ['@string.regexp'] = { fg = C.regex },
    ['@character'] = { fg = C.string },
    ['@character.escape'] = { fg = C.escape },
    ['@number'] = { fg = C.number },
    ['@float'] = { fg = C.number },
    ['@boolean'] = { fg = C.boolean },

    -- functions
    ['@function'] = { fg = C.func },
    ['@function.call'] = { fg = C.func },
    ['@function.builtin'] = { fg = C.func },
    ['@function.macro'] = { fg = C.func },
    ['@method'] = { fg = C.func },

    -- variables / members
    ['@variable'] = { fg = C.variable },
    -- VSCode renders `this` / `self` / `nil` / `null` / `undefined` in keyword blue
    ['@variable.builtin'] = { fg = C.keyword },
    ['@variable.parameter'] = { fg = C.variable },
    ['@variable.member'] = { fg = C.variable },
    ['@parameter'] = { fg = C.variable }, -- legacy
    ['@field'] = { fg = C.variable }, -- legacy
    ['@property'] = { fg = C.variable },

    -- constants
    ['@constant'] = { fg = C.constant },
    ['@constant.builtin'] = { fg = C.keyword },

    -- types / namespaces
    ['@type'] = { fg = C.type },
    ['@type.builtin'] = { fg = C.type },
    ['@type.definition'] = { fg = C.type },
    ['@class'] = { fg = C.type },
    ['@module'] = { fg = C.type },
    ['@namespace'] = { fg = C.type }, -- legacy

    -- misc
    ['@operator'] = { fg = C.operator },
    ['@label'] = { fg = C.label },
    ['@attribute'] = { fg = C.attribute },
    ['@constructor'] = { fg = C.delimiter },
    ['@tag'] = { fg = C.tag },
    ['@tag.attribute'] = { fg = C.attribute },
    ['@tag.delimiter'] = { fg = C.tag_delim },
    ['@keyword.modifier'] = { fg = C.keyword },
    ['@error'] = { fg = '#F44747' }, -- invalid

    -- regular expressions (Dark+ scope colors)
    ['@string.regexp'] = { fg = C.regex },
    ['@constant.regexp'] = { fg = '#646695' },

    -- JS/TS word-operators, see after/queries/ecma/highlights.scm
    ['@keyword.operator.expression'] = { fg = C.keyword }, -- typeof/in/instanceof
    ['@keyword.operator.new'] = { fg = C.control }, -- new/delete
    ['@keyword.control.default'] = { fg = C.control }, -- export default / switch default

    -- JSX: see after/queries/jsx/highlights.scm
    -- lowercase intrinsics (<div>) blue; capitalized components (<Button>)
    -- resolve to @type (teal) via the query above, like VSCode semantics
    ['@tag.builtin'] = { fg = C.tag },

    -- import/export braces, see after/queries/ecma/highlights.scm
    ['@punctuation.bracket.import'] = { fg = C.func },

    -- LSP semantic tokens (readonly -> constant blue, like VSCode's
    -- variable.other.constant; enum members #4FC1FF)
    ['@lsp.mod.readonly'] = { fg = C.constant },
    ['@lsp.type.enumMember'] = { fg = C.constant },

    -- diff (markup.inserted/deleted/changed)
    ['@diff.plus'] = { fg = C.number },
    ['@diff.minus'] = { fg = C.string },
    ['@diff.delta'] = { fg = C.keyword },

    -- markdown (markup.* scopes from dark_vs.json)
    ['@markup.heading'] = { bold = true, fg = C.keyword },
    ['@markup.bold'] = { bold = true, fg = C.keyword },
    ['@markup.italic'] = { italic = true, fg = C.control },
    ['@markup.underline'] = { underline = true },
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.raw'] = { fg = C.string },
    ['@markup.quote'] = { fg = C.comment },
    ['@markup.list'] = { fg = '#6796E6' },
  }

  for name, spec in pairs(groups) do
    hl(name, spec)
  end
end

function M.setup()
  apply()
  vim.api.nvim_create_autocmd('ColorScheme', {
    group = vim.api.nvim_create_augroup('CustomVscodeSyntax', { clear = true }),
    callback = apply,
  })
end

return M

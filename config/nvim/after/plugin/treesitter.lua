-- nvim-treesitter `main` branch API (required for Neovim 0.12+).
-- The legacy `master` branch is frozen and crashes on 0.12 core
-- (`vim/treesitter.lua: attempt to call method 'range' (a nil value)`).
-- On `main` there is no `.configs.setup{}` / `ensure_installed` /
-- `highlight.enable`; you install parsers and start TS yourself.

-- NOTE: Neovim 0.12 statically bundles these parsers + their queries:
--   c, lua, vim, vimdoc, query, markdown, markdown_inline
-- Do NOT install them via nvim-treesitter — its copies shadow the built-ins
-- and mismatch Neovim's bundled queries (checkhealth `x` on highlights).
-- Only install languages Neovim does not ship.
local parsers = {
  'javascript', 'typescript', 'tsx', 'ruby', 'html', 'sql', 'python', 'css', 'json', 'yaml', 'c_sharp',
  'embedded_template', 'razor', 'elixir' -- ERB (.html.erb / filetype `eruby`); injects html + ruby
}

-- Install / update parsers (async; no-op when already present & current).
require('nvim-treesitter').install(parsers)

-- Enable tree-sitter highlighting + indentation for any buffer whose
-- filetype has an available parser. Replaces the old `auto_install` +
-- `highlight = { enable = true }` + `indent = { enable = true }`.
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    local lang = vim.treesitter.language.get_lang(ft)
    if lang and vim.treesitter.language.add(lang) then
      vim.treesitter.start(args.buf, lang)
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

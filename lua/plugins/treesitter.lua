
return {

  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = 'false',
  build = ':TSUpdate',
  config = function()
    local config = require("nvim-treesitter.config")
    config.setup({
      ensure_installed = {"c", "cpp", "scala", "java", "haskell"},
      highlight = { enable = true },
      indent = { enable = true },
    })
  end
}

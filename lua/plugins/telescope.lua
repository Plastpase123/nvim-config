return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },

    opts = {
      defaults = {
        sorting_strategy = "ascending",
        layout_config = {
          prompt_position = "top",
        },
      },
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case",
        },
      },
    },

    keys = {
      { "<leader>pf", function() require("telescope.builtin").find_files() end, desc = "Find files" },
      { "<leader>ps", function() require("telescope.builtin").live_grep() end, desc = "Live grep" },
      { "<leader>pb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
      { "<leader>ph", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
    },
  },
}

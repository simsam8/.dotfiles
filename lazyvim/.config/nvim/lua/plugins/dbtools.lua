-- XConsole migrations: ~/repos/tools/NvimDBTools (see its README)
return {
  {
    dir = "~/repos/tools/NvimDBTools",
    name = "dbtools",
    lazy = false, -- setup is cheap; loading early gets the TOML sql_script highlighting in place
    opts = {
      -- server/database default to dev/Scripts/config.json; override here or with :DBTools set_db
    },
    keys = {
      { "<leader>m", "", desc = "+migrations" },
      { "<leader>mm", "<cmd>DBTools migrate<cr>", desc = "Migrate this file" },
      { "<leader>md", "<cmd>DBTools dry_run<cr>", desc = "Dry run this migration" },
      { "<leader>mp", "<cmd>DBTools pending<cr>", desc = "Pending migrations" },
      { "<leader>ma", "<cmd>DBTools migrate_all<cr>", desc = "Migrate all pending" },
      { "<leader>mn", "<cmd>DBTools new<cr>", desc = "New migration" },
      { "<leader>mc", "<cmd>DBTools coverage<cr>", desc = "SQL without migration" },
      { "<leader>mi", "<cmd>DBTools info<cr>", desc = "DBTools info" },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    optional = true,
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, 1, {
        function()
          return require("dbtools").status()
        end,
        cond = function()
          return package.loaded["dbtools"] ~= nil and require("dbtools").status() ~= ""
        end,
      })
    end,
  },
}

return {
  {
    "lewis6991/gitsigns.nvim",
    opts = function(_, opts)
      opts.diff_opts = { algorithm = "histogram" }
      opts.current_line_blame = true
      opts.current_line_blame_opts = {
        delay = 300,
        -- See lua/config/overrides/virtual_text_priority.lua for the ordering rationale.
        virt_text_priority = require("config.overrides.virtual_text_priority").git_blame,
      }

      -- Wrap LazyVim's on_attach to keep its other maps, but make hunk navigation include staged hunks.
      local lazyvim_on_attach = opts.on_attach
      opts.on_attach = function(buf)
        lazyvim_on_attach(buf)
        local gs = require("gitsigns")
        local function map(lhs, direction, diff_key, desc)
          vim.keymap.set("n", lhs, function()
            if diff_key and vim.wo.diff then
              vim.cmd.normal({ diff_key, bang = true })
            else
              gs.nav_hunk(direction, { target = "all" })
            end
          end, { buffer = buf, desc = desc, silent = true })
        end
        map("]h", "next", "]c", "Next Hunk")
        map("[h", "prev", "[c", "Prev Hunk")
        map("]H", "last", nil, "Last Hunk")
        map("[H", "first", nil, "First Hunk")
      end
    end,
  },
}

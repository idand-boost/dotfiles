-- Snacks picker tweaks:
-- * files/grep: include hidden (dot) and git-ignored files, skip dependency/cache folders
-- * explorer: show hidden + git-ignored files (unchanged)
-- * highlights: untracked files green (like VSCode), hidden paths not greyed out
local exclude = {
  ".git",
  "node_modules",
  "venv",
  ".venv",
  "__pycache__",
  ".mypy_cache",
  ".pytest_cache",
  ".ruff_cache",
  ".tox",
  ".next",
  ".terraform",
  "vendor", -- Go vendored dependencies
  "target", -- Rust build output
  "build",
  "dist",
  ".turbo",
  ".cache",
  ".DS_Store",
}

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        files = { hidden = true, ignored = true, exclude = exclude },
        grep = { hidden = true, ignored = true, exclude = exclude },
        explorer = {
          hidden = true,
          ignored = true,
        },
      },
    },
  },
  init = function()
    local function set_hl()
      vim.api.nvim_set_hl(0, "SnacksPickerGitStatusUntracked", { link = "Added" })
      vim.api.nvim_set_hl(0, "SnacksPickerPathHidden", { link = "Normal" })
    end
    set_hl()
    vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })
  end,
}

return {
  "bjarneo/vantablack.nvim",
  lazy = true, -- loaded by LazyVim, see colorscheme.lua
  init = function()
    -- Groups the theme leaves at Neovim's bright defaults (its `on_highlights` option is never called)
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("VantablackOverrides", { clear = true }),
      pattern = "vantablack",
      callback = function()
        vim.api.nvim_set_hl(0, "Added", { fg = "#7fa87f" })
        vim.api.nvim_set_hl(0, "Changed", { fg = "#c9a26d" })
        vim.api.nvim_set_hl(0, "Removed", { fg = "#d75f5f" })
      end,
    })
  end,
  opts = {
    -- The theme's own background is #0d0d0d; use true black.
    colors = { bg = "#000000", bg_dark = "#000000", bg_dark1 = "#000000" },
    on_colors = function(c)
      c.cursorline_bg = "#141414"
      c.bg_visual = "#333333"
      -- The theme is fully grayscale. Keep some color where it carries meaning.
      c.error = "#d75f5f"
      c.warning = "#c9a26d"
      c.git.add = "#7fa87f"
      c.git.change = "#c9a26d"
      c.git.delete = "#d75f5f"
      c.diff.add = "#0f2412"
      c.diff.delete = "#2e1010"
      c.diff.change = "#1a1a1a"
      c.diff.text = "#3a3a3a"
    end,
  },
}

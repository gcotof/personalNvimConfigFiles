return {
  "vyfor/cord.nvim",
  lazy = false, -- NvChad sets defaults.lazy = true, so this must be explicit or Cord never loads
  build = ":Cord update", -- downloads the small server binary Cord needs
  ---@type CordConfig
  opts = {
    display = {
      -- This is the "theme" of your Discord status icons/style.
      -- Options: "default", "atom", "catppuccin", "minecraft", "void", "classic"
      theme = "catppuccin",
      flavor = "dark", -- most themes also have "light" and sometimes "accent"
    },
    text = {
      -- Empty string = don't show this line at all, so your workspace/folder
      -- name never appears in your Discord status.
      workspace = "",
      editing = function(opts)
        return "Editing a " .. opts.filetype .. " file"
      end,
      viewing = function(opts)
        return "Viewing a " .. opts.filetype .. " file"
      end,
    }, 
  },
}

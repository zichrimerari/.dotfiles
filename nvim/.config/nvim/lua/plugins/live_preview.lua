return {
  {
    "brianhuster/live-preview.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      require("livepreview.config").set()
    end,
  },
}

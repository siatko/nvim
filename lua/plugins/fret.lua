return {
  dir = "/var/home/siatko/Development/fret.nvim",
  dependencies = {
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    require("fret").setup({
      fret_dir = vim.fn.expand("~/Documents/fret"),
    })
  end,
}

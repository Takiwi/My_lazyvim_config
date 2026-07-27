return {
  {
    "Mofiqul/vscode.nvim",
    priority = 1000,
    opts = {
      -- Chọn style giống VS Code Dark Modern / Dark+
      style = "dark",

      -- Bật màu nền đục trùng với màu nền gốc VS Code (#1E1E1E)
      transparent = false,

      -- Bật tô màu ngữ nghĩa giống hệt VS Code
      italic_comments = true,
      underline_links = true,
      disable_nvim_tree_bg = true,
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "vscode",
    },
  },
}

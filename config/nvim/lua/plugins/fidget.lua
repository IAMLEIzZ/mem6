-- 右下角 LSP / 格式化进度小动画
return {
  "j-hui/fidget.nvim",
  event = "LspAttach",
  opts = {
    notification = {
      window = {
        winblend = 0, -- 不透明，配合 catppuccin 背景
      },
    },
  },
}

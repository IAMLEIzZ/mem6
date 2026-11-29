-- undo/redo 时高亮闪烁改动的位置
return {
  "tzachar/highlight-undo.nvim",
  keys = { "u", "<C-r>" },
  opts = {
    duration = 300,
    undo = { hlgroup = "HighlightUndo" },
    redo = { hlgroup = "HighlightRedo" },
  },
}

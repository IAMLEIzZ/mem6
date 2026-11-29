-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.cmd("highlight Normal ctermbg=none guibg=none")
-- vim.cmd.colorscheme("cyberdream")
vim.opt.spelllang = { "en", "cjk" }

-- Neovide 满配甜点套餐（只在 Neovide 里生效）
if vim.g.neovide then
  -- ===== 字体（Nerd Font，修复图标/分隔符缺字形）=====
  vim.o.guifont = "JetBrainsMonoNL Nerd Font Mono:h14"

  -- ===== 磨玻璃 =====
  vim.g.neovide_opacity = 0.82
  vim.g.neovide_normal_opacity = 0.82
  vim.g.neovide_window_blurred = true -- macOS 系统毛玻璃
  vim.g.neovide_floating_blur_amount_x = 4.0 -- 浮动窗口(补全菜单)也糊
  vim.g.neovide_floating_blur_amount_y = 4.0
  vim.g.neovide_floating_shadow = true
  vim.g.neovide_floating_z_height = 10
  vim.g.neovide_light_angle_degrees = 45
  vim.g.neovide_light_radius = 5

  -- ===== 光标：railgun 能量光轨 =====
  vim.g.neovide_cursor_animation_length = 0.15
  vim.g.neovide_cursor_trail_size = 1.0
  vim.g.neovide_cursor_smooth_blink = true
  vim.g.neovide_cursor_vfx_mode = "railgun"
  vim.g.neovide_cursor_vfx_opacity = 200.0
  vim.g.neovide_cursor_vfx_particle_lifetime = 1.2
  vim.g.neovide_cursor_vfx_particle_density = 10.0
  vim.g.neovide_cursor_vfx_particle_speed = 12.0

  -- ===== 滚动 & 输入手感 =====
  vim.g.neovide_scroll_animation_length = 0.25
  vim.g.neovide_scroll_animation_far_lines = 1
  vim.g.neovide_hide_mouse_when_typing = true

  -- ===== 刷新率拉满（ProMotion 120Hz 吃满）=====
  vim.g.neovide_refresh_rate = 120
  vim.g.neovide_refresh_rate_idle = 5
end

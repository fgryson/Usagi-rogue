local G = {}

local font_width, font_height = usagi.measure_text(".")

function G.grid_bounds()
  return util.round(usagi.GAME_W / font_width) - 1, util.round(usagi.GAME_H / font_height) - 1
end

function G.draw_rect(grid_x_1, grid_y_1, grid_x_2, grid_y_2, color)
  gfx.rect_fill(
    grid_x_1 * font_width,
    grid_y_1 * font_height,
    (grid_x_2 - grid_x_1) * font_width,
    (grid_y_2 - grid_y_1) * font_height,
    color
  )
end

function G.text_at_point(text, grid_x, grid_y, color)
  gfx.text(text, grid_x * font_width, grid_y * font_height, color)
end

return G
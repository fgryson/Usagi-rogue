local grid = require("grid")

function _config()
  return { name = "Page", game_id = "com.usagiengine.Page" }
end

FW, FH = usagi.measure_text(".")
GRIDW, GRIDH = grid.grid_bounds()

function _init()
  -- Live reload preserves globals across saved edits but resets locals.
  -- Stash mutable game state in a capitalized global like `State` so it
  -- survives reloads; F5 calls _init again to reset.
  State = {
    x = 8,
    y = 1,
    health = 20,
    mana = 10,
    gold = 0
  }
end

local function handle_input()
  if input.pressed(input.LEFT) then
    State.x = util.clamp(State.x - 1, 7, GRIDW)
  end
  if input.pressed(input.RIGHT) then
    State.x = util.clamp(State.x + 1, 7, GRIDW)
  end
  if input.pressed(input.UP) then
    State.y = util.clamp(State.y - 1, 0, GRIDH)
  end
  if input.pressed(input.DOWN) then
    State.y = util.clamp(State.y + 1, 0, GRIDH)
  end
end

function _update(dt)
  State.health = util.clamp(State.health, 0, 100)
  State.mana = util.clamp(State.mana, 0, 50)
  State.gold = util.clamp(State.gold, 0, 999)

  handle_input()
end

local function render_ui()
  grid.draw_rect(0, 0, 7, GRIDH + 1, gfx.COLOR_DARK_GREEN)
  grid.draw_rect(1, 1, 6, GRIDH, gfx.COLOR_GREEN)
  grid.text_at_point("H:"..State.health, 1, 1, gfx.COLOR_WHITE)
  grid.text_at_point("M:"..State.mana, 1, 2, gfx.COLOR_WHITE)
  grid.text_at_point("G:"..State.gold, 1, 3, gfx.COLOR_WHITE)
  grid.text_at_point("X:"..State.x, 1, 4, gfx.COLOR_WHITE)
  grid.text_at_point("Y:"..State.y, 1, 5, gfx.COLOR_WHITE)
  grid.text_at_point("W:"..GRIDW, 1, 6, gfx.COLOR_WHITE)
  grid.text_at_point("H:"..GRIDH, 1, 7, gfx.COLOR_WHITE)
end

local function render_player()
  grid.draw_rect(State.x, State.y, State.x + 1, State.y + 1, gfx.COLOR_INDIGO)
  grid.text_at_point("@", State.x, State.y, gfx.COLOR_PEACH)
end

function _draw(dt)
  gfx.clear(gfx.COLOR_BLACK)
  render_ui()
  render_player()
end

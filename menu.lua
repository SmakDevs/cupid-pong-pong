
local Menu = {}
local smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 20)

-- Menu PONG PONG
function Menu.draw()
  love.graphics.setColor(1, 1, 1)
  --Tittle
  love.graphics.setFont(bigfont)
  love.graphics.printf("PONG PONG", 0, 80, 800, "center")
  -- Options
  love.graphics.setFont(smallfont)
  love.graphics.printf("PLAY", 0, 300, 800, "center")
  love.graphics.printf("BACKGROUND", 0, 380, 800, "center")
end

function Menu.mousepressed(x, y, button)
  if button == 1 then
    if x >= 300 and x <= 500 and y >= 300 and y <= 340 then
      return "play"
    elseif x >= 250 and x <= 550 and y >= 380 and y <= 420 then
      return "background"
    end
  end
end

return Menu

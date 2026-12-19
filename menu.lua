local Menu = {}
local tittleFont = love.graphics.newFont(60)
local smallfont = love.graphics.newFont(20)

-- Menu PONG PONG
function Menu.draw()
  love.graphics.setColor(1, 1, 1)
  --Tittle
  love.graphics.setFont(tittleFont)
  love.graphics.printf("PONG PONG", 0, 80, 800, "center")
  -- Options
  love.graphics.setFont(smallfont)
  love.graphics.printf("PLAY", 0, 300, 800, "center")
end

function Menu.mousepressed(x, y, button)
  if button == 1 then
    if y >= 300 and x <= 500 and y >= 300 and y <= 340 then
      return "play"
    end
  end
end

-- Key Press
function love.mousepressed(x, y, button)
  if gameState == "menu" then
    local action = Menu.mousepressed(x, y, button)
    if action == "play" then
      gameState = "playing"
    end
  end
end
return Menu

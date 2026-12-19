local Menu = {}
local tittleFont = love.graphics.newFont(60)

-- Tittle PONG PONG
function Menu.draw()
  love.graphics.setFont(tittleFont)
  love.graphics.setColor(1, 1, 1)
  love.graphics.printf("PONG PONG", 0, 150, 800, "center")
end

return Menu

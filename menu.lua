local titleTimer = 0
local titlescale = 1

local Menu = {}
local smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 20)
local menuScreen = "main"

-- Menu PONG PONG
function Menu.draw()
  love.graphics.setColor(1, 1, 1)

  if menuScreen == "main" then
    --Tittle
    love.graphics.push()
    love.graphics.translate(400, 120)
    love.graphics.scale(titlescale, titlescale)
    love.graphics.setFont(bigfont)
    love.graphics.printf("PONG PONG", -400, 10, 800, "center")
    love.graphics.pop()
    -- Options
    love.graphics.setFont(smallfont)
    love.graphics.printf("PLAY 2P", 0, 300, 800, "center")
    love.graphics.printf("BACKGROUND", 0, 380, 800, "center")
    love.graphics.printf("CONTROLS", 0, 460, 800, "center")
    love.graphics.printf("VS AI", 0, 540, 800, "center")
  elseif menuScreen == "background" then
    love.graphics.setFont(smallfont)
    love.graphics.printf("BACKGROUNDS", 0, 100, 800, "center")
    love.graphics.printf("CLASSIC", 0, 200, 800, "center")
    love.graphics.printf("SPACE", 0, 260, 800, "center")
    love.graphics.printf("NIGHT", 0, 320, 800, "center")
    love.graphics.printf("BATMAN", 0, 380, 800, "center")
    love.graphics.printf("SUNG JIN WOO", 0, 440, 800, "center")
    love.graphics.printf("BACK", 0, 520, 800, "center")
  elseif menuScreen == "controls" then
    love.graphics.setFont(smallfont)
    love.graphics.printf("CONTROLS", 0, 100, 800, "center")
    love.graphics.printf("○ W/S for Player 1 Movement", 0, 200, 800, "left")
    love.graphics.printf("○ Arrows UP/DOWN for Player 2 Movement", 0, 260, 800, "left")
    love.graphics.printf("○ Press R to return to menu/retry", 0, 320, 800, "left")
    love.graphics.printf("○ About AI: He's invincible", 0, 380, 800, "left")
    love.graphics.printf("BACK", 0, 520, 800, "center")
  end
end

function Menu.update(dt)
  titleTimer = titleTimer + dt
  titlescale = 1 + math.sin(titleTimer * 3) * 0.05
end

function Menu.mousepressed(x, y, button)
  if button == 1 then
    if menuScreen == "main" then
      if x >= 300 and x <= 500 and y >= 300 and y <= 340 then
        return "play"
      elseif x >= 250 and x <= 550 and y >= 380 and y <= 420 then
        menuScreen = "background"
      elseif x >= 200 and x <= 600 and y >= 460 and y <= 500 then
        menuScreen = "controls"
      elseif x >= 300 and x <= 500 and y >= 540 and y <= 580 then
        return "vsai"
      end
    elseif menuScreen == "background" then
      if y >= 200 and y <= 240 then
        return "classic"
      elseif y >= 260 and y <= 300 then
        return "space"
      elseif y >= 320 and y <= 360 then
        return "night"
      elseif y >= 380 and y <= 420 then
        return "batman"
      elseif y >= 440 and y <= 480 then
        return "sung"
      elseif y >= 520 and y <= 560 then
        menuScreen = "main"
      end
    elseif menuScreen == "controls" then
      if y >= 520 and y <= 540 then
        menuScreen = "main"
      end
    end
  end
end

return Menu

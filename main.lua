-- Modes
local gameMode = "2players"
-- Awesome Visual Effects
local hitcount = 0
local messagetext = ""
local messageAlpha = 0
local messagetimer = 0

local messages = {
  "AWESOME",
  "INCREDIBLE",
  "BLAH BLAH BLAH",
  "UNSTOPPABLE",
  "INSANE",
  "CRAZY",
  "SUPERB",
  "OHHHH!",
  "FIRE!",
  "EXCELLENT"
}
-- Screen Shake
local shakeDuration = 0
local shakeMagnitude = 5
local shakeX = 0
local shakeY = 0

local function screenshake(duration, magnitude)
  shakeDuration = duration
  shakeMagnitude = magnitude
end

-- Themes
local currentTheme = "classic"
-- Menu
local gameState = "menu"
local Menu = require("menu")
-- Game Over/Winner
local gameOver = false
local winner = ""
-- Font Size
local smallfont = love.graphics.newFont(10)
-- Scores
local lives1 = 3
local lives2 = 3

-- PLayers
local playerY1 = 250
local playerY2 = 250

-- Ball Info
local ballX = 400
local ballY = 300
local ballsize = 15
local ballspeedX = 300
local ballspeedY = 200
local balltrail = {}

-- Paddle Info
local paddlewidth = 15
local paddleheight = 100
local paddlespeed = 600

function love.load() ---------------------------------------------
  paddleHit = love.audio.newSource("sfx/Bounce.wav", "static")
  lifecut = love.audio.newSource("sfx/lifecut.wav", "static")
  GameOver = love.audio.newSource("sfx/Gameover.wav", "static")
  BackMusic = love.audio.newSource("music/music.wav", "stream")

  BackMusic:setLooping(true)
  BackMusic:setVolume(0.3)
  BackMusic:play()

  Awesome = love.audio.newSource("sfx/Awesome.wav", "static")

  Space = love.graphics.newImage("Background/synth.png")
  Pixel = love.graphics.newImage("Background/Cyber.png")
  Bat = love.graphics.newImage("Background/bat.png")
  Sung = love.graphics.newImage("Background/sung.png")

  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 54)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 20)
end

function love.draw() --------------------------------------------
  -- Menu
  if gameState == "menu" then
    love.graphics.clear(0, 0, 0)
    Menu.draw()
    return
  end
  -- Background
  if currentTheme == "classic" then
    love.graphics.clear(0, 0, 0)
  elseif currentTheme == "night" then
    love.graphics.draw(Pixel, 0, 0, 0, 800 / Pixel:getWidth(), 600 / Pixel:getHeight())
  elseif currentTheme == "space" then
    love.graphics.draw(Space, 0, 0, 0, 800 / Space:getWidth(), 600 / Space:getHeight())
  elseif currentTheme == "batman" then
    love.graphics.draw(Bat, 0, 0, 0, 800 / Bat:getWidth(), 600 / Bat:getHeight())
  elseif currentTheme == "sung" then
    love.graphics.draw(Sung, 0, 0, 0, 800 / Sung:getWidth(), 600 / Sung:getHeight())
  end
  -- Shake
  love.graphics.translate(shakeX, shakeY)
  -- Lives Display
  love.graphics.setFont(smallfont)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("P1: " .. lives1, 30, 20)

  love.graphics.setFont(smallfont)
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("P2: " .. lives2, 680, 20)
 -- Paddles
  if currentTheme == "classic" then
    love.graphics.setColor(1, 1, 1)
  elseif currentTheme == "pixel" then
    love.graphics.setColor(1, 1, 1)
  elseif currentTheme == "space" then
    love.graphics.setColor(1, 1, 1)
  elseif currentTheme == "batman" then
    love.graphics.setColor(1, 1, 1)
  elseif currentTheme == "sung" then
    love.graphics.setColor(1, 1, 1)
  end
 -- Paddles 1 & 2
  love.graphics.rectangle("fill", 30, playerY1, paddlewidth, paddleheight)
  love.graphics.rectangle("fill", 755, playerY2, paddlewidth, paddleheight)
  love.graphics.origin()
  -- Ball
  love.graphics.setColor(1, 1, 1)
  love.graphics.circle("fill", ballX, ballY, ballsize)
  for i, trail in ipairs(balltrail) do
    love.graphics.setColor(1, 1, 1, trail.alpha)
    love.graphics.circle("fill", trail.x, trail.y, ballsize * 0.8)
  end
  -- Shake Effect
  if shakeDuration > 0 then
    love.graphics.translate(shakeX, shakeY)
  end
  -- Message Appears
  if messagetimer > 0 then
    love.graphics.setFont(bigfont)
    love.graphics.setColor(1, 1, 1, messageAlpha)
    love.graphics.printf(messagetext, 0, 260, 800, "center")
  end
  -- Game Over/Winner Display
  if gameOver then
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(winner, 0, 250, 800, "center")
    love.graphics.printf("Press R to Retry", 0, 350, 800, "center")
  end
  love.graphics.origin()
end

function love.update(dt) ------------------------------------------------
  -- Main Menu things
  if gameState == "menu" then
    Menu.update(dt)
    return
  end
  -- Screen Shzke effect
  if shakeDuration > 0 then
    shakeDuration = shakeDuration - dt
    shakeX = love.math.random(-shakeMagnitude, shakeMagnitude)
    shakeY = love.math.random(-shakeMagnitude, shakeMagnitude)
  else
    shakeX = 0
    shakeY = 0
  end
  -- Menu Appearing stuff
  if gameState ~= "playing" then
    return
  end
  -- Game Stop
    if gameOver then
      return
    end
  -- Messages Effect
  if messagetimer > 0 then
    messagetimer = messagetimer - dt
    if messagetimer > 1 then
        messageAlpha = messageAlpha + dt * 2
    else
        messageAlpha = messageAlpha - dt * 2
    end
    messageAlpha = math.min(1, math.max(0, messageAlpha))
  else
    messageAlpha = 0
  end
  -- Bounderies
  playerY1 = math.max(0, playerY1)
  playerY1= math.min(500, playerY1)

  playerY2 = math.max(0, playerY2)
  playerY2 = math.min(500, playerY2)
  -- Paddle Movement
  if love.keyboard.isDown("w") then
    playerY1 = playerY1 - paddlespeed * dt
  end
  if love.keyboard.isDown("s") then
    playerY1 = playerY1 + paddlespeed * dt
  end
  if gameMode == "ai" then
  if playerY2 + paddleheight / 2 < ballY then
    playerY2 = playerY2 + 400 * dt
  elseif playerY2 + paddleheight / 2 > ballY then
    playerY2 = playerY2 - 400 * dt
  end
    else
    if love.keyboard.isDown("up") then
      playerY2 = playerY2 - paddlespeed * dt
    elseif love.keyboard.isDown("down") then
      playerY2 = playerY2 + paddlespeed * dt
    end
  end
  --- Ball Movement
  ballX = ballX + ballspeedX * dt
  ballY = ballY + ballspeedY * dt
  table.insert(balltrail, {
      x = ballX,
      y = ballY,
      alpha = 0.3
  })
  if #balltrail > 7 then
    table.remove(balltrail, 1)
  end
  for i, trail in ipairs(balltrail) do
    trail.alpha = trail.alpha - dt * 2
  end
  -- Collision
  if ballX - ballsize  <= 30 + paddlewidth and
    ballX + ballsize >= 30 and
    ballY + ballsize >= playerY1 and
    ballY - ballsize <= playerY1 + paddleheight and
    ballspeedX < 0 then
    ballspeedX = -ballspeedX
    hitcount = hitcount + 1
    love.audio.play(paddleHit)
    screenshake(0.15, 5)
    if hitcount >= 7 then
      messagetext = messages[math.random(#messages)]
      love.audio.play(Awesome)
      messageAlpha = 0
      messagetimer = 2
      hitcount = 0
    end
  end
  if ballX - ballsize  <= 755 + paddlewidth and
    ballX + ballsize >= 755 and
    ballY + ballsize >= playerY2 and
    ballY - ballsize <= playerY2 + paddleheight and
    ballspeedX > 0 then
    ballspeedX = -ballspeedX
    hitcount = hitcount + 1
    love.audio.play(paddleHit)
    screenshake(0.15, 5)
    if hitcount >= 7 then
        messagetext = messages[math.random(#messages)]
      love.audio.play(Awesome)
        messageAlpha = 0
        messagetimer = 2
        hitcount = 0
      end
    end
  -- Wall Colliding
  if ballY - ballsize <= 0 and ballspeedY < 0 then
    ballspeedY = -ballspeedY
  end
  if ballY + ballsize >= 600 and ballspeedY > 0 then
    ballspeedY = -ballspeedY
  end
  -- Lives
  if ballX + ballsize < 0 then
    lives1 = lives1 - 1
    love.audio.play(lifecut)
    ballX = 400
    ballY = 300
  end
  if ballX - ballsize > 800 then
    lives2 = lives2 - 1
    love.audio.play(lifecut)
    ballX = 400
    ballY = 300
  end
  -- Game Over/Winner
  if lives1 <= 0 then
    gameOver = true
    love.audio.play(GameOver)
    winner = "PLAYER 2 WINS!"
    elseif
    lives2 <= 0 then
    gameOver = true
    love.audio.play(GameOver)
    winner = "PLAYER 1 WINS!"
  end
end

function resetGame() --------------------------------------------
  lives1 = 3
  lives2 = 3
  playerY1 = 250
  playerY2 = 250
  ballspeedX = 300
  ballspeedY = 200
  ballX = 400
  ballY = 300
  ballsize = 15
  gameOver = false
  winner = ""
  hitcount = 0
  messagetext = ""
  messageAlpha = 0
  messagetimer = 0
  balltrail = {}
end

function love.keypressed(key) ------------------------------------------
  if key == "r" and gameOver then
    gameState = "menu"
  end
end

function love.mousepressed(x, y, button) ---------------------------------
  if gameState == "menu" then
    local action = Menu.mousepressed(x, y, button)
    if action == "play" then
      gameMode = "2players"
      resetGame()
      gameState = "playing"
    elseif action == "vsai" then
      resetGame()
      gameMode = "ai"
      gameState = "playing"
    elseif action == "classic" or action == "space" or action == "night" or action == "batman" or action == "sung" then
      currentTheme = action
      resetGame()
      gameState = "playing"
    end
  end
end

-- You found hidden JOJO References in my game.
---------------Jonathon----------------Part 1
----------------Joseph-----------------Part 2
----------------Jotaro-----------------Part 3
----------------Josuke-----------------Part 4
----------------Girno------------------Part 5
--------------Watching-----------------Part 6
---------Haven't watched yet-----------Part 7
---------Haven't watched yet-----------Part 8
---------Haven't watched yet-----------Part 9

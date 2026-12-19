-- PLayers
local playerY1 = 250
local playerY2 = 250

-- Ball Info
local ballX = 400
local ballY = 300
local ballsize = 15
local ballspeedX = 300
local ballspeedY = 200

-- Paddle Info
local paddlewidth = 15
local paddleheight = 100
local paddlespeed = 600

function love.load() ---------------------------------------------
end

function love.draw() ----------------------------------------------
  -- Paddle 1
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("fill", 30, playerY1, paddlewidth, paddleheight)
  -- Paddle 2
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("fill", 755, playerY2, paddlewidth, paddleheight)
  -- Ball
  love.graphics.setColor(1, 1, 1)
  love.graphics.circle("fill", ballX, ballY, ballsize)
end

function love.update(dt) ------------------------------------------------
  -- Bounderies
  playerY1 = math.max(0, playerY1)
  playerY1= math.min(500, playerY1)

  playerY2 = math.max(0, playerY2)
  playerY2 = math.min(500, playerY2)
  -- Paddle Movement
  if love.keyboard.isDown("w") then
    playerY1 = playerY1 - paddlespeed * dt
  end
  if love.keyboard.isDown("up") then
    playerY2 = playerY2 - paddlespeed * dt
  end
  if love.keyboard.isDown("s") then
    playerY1 = playerY1 + paddlespeed * dt
  end
  if love.keyboard.isDown("down") then
    playerY2 = playerY2 + paddlespeed * dt
  end
  --- Ball Movement
  ballX = ballX + ballspeedX * dt
  ballY = ballY + ballspeedY * dt
  -- Collision
  if ballX - ballsize  <= 30 + paddlewidth and
    ballX + ballsize >= 30 and
    ballY + ballsize >= playerY1 and
    ballY - ballsize <= playerY1 + paddleheight then
    ballspeedX = -ballspeedX
  end

  if ballX - ballsize  <= 755 + paddlewidth and
    ballX + ballsize >= 755 and
    ballY + ballsize >= playerY2 and
    ballY - ballsize <= playerY2 + paddleheight then
    ballspeedX = -ballspeedX
  end
  -- Wall Colliding
  if ballY - ballsize <= 0 and ballspeedY < 0 then
    ballspeedY = -ballspeedY
  end
  if ballY + ballsize >= 600 and ballspeedY > 0 then
    ballspeedY = -ballspeedY
  end
end

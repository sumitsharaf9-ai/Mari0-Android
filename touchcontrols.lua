-- Android touch controls and fullscreen coordinate mapping for Mari0
touchcontrols = {}

touchcontrols.enabled = false
touchcontrols.touches = {} -- [touchId] = {x, y, action, dpadDir}
touchcontrols.held = {
	left = false,
	right = false,
	up = false,
	down = false,
	jump = false,
	run = false,
	use = false,
	reload = false,
	portal1 = false,
	portal2 = false,
	pause = false
}

touchcontrols.screenW = 800
touchcontrols.screenH = 448
touchcontrols.screenScale = 1
touchcontrols.offsetX = 0
touchcontrols.offsetY = 0
touchcontrols.aimX = 400
touchcontrols.aimY = 224

touchcontrols.buttons = {}
touchcontrols.dpad = { x = 0, y = 0, r = 0 }

function touchcontrols.init()
	touchcontrols.enabled = (love.system.getOS() == "Android")
	touchcontrols.updateLayout()
end

function touchcontrols.updateLayout()
	local sw, sh = love.graphics.getDimensions()
	touchcontrols.screenW = sw
	touchcontrols.screenH = sh

	local gw = (width or 25) * 16 * (scale or 2)
	local gh = 224 * (scale or 2)
	touchcontrols.screenScale = math.min(sw / gw, sh / gh)
	touchcontrols.offsetX = math.floor((sw - gw * touchcontrols.screenScale) / 2)
	touchcontrols.offsetY = math.floor((sh - gh * touchcontrols.screenScale) / 2)

	local unit = math.min(sw, sh)
	local margin = math.floor(unit * 0.05)
	local dpadR = math.floor(unit * 0.16)
	touchcontrols.dpad = {
		x = margin + dpadR,
		y = sh - margin - dpadR,
		r = dpadR
	}

	local btnR = math.floor(unit * 0.078)
	local gap = math.floor(btnR * 2.35)
	local rightBaseX = sw - margin - btnR
	local bottomBaseY = sh - margin - btnR

	touchcontrols.buttons = {
		{
			id = "jump",
			label = "A",
			x = rightBaseX,
			y = bottomBaseY,
			r = btnR,
			color = {0.2, 0.78, 0.35}
		},
		{
			id = "run",
			label = "B",
			x = rightBaseX - gap,
			y = bottomBaseY + math.floor(btnR * 0.12),
			r = btnR,
			color = {0.88, 0.25, 0.25}
		},
		{
			id = "portal2",
			label = "P2",
			x = rightBaseX,
			y = bottomBaseY - gap,
			r = math.floor(btnR * 0.88),
			color = {1.0, 0.55, 0.1}
		},
		{
			id = "portal1",
			label = "P1",
			x = rightBaseX - gap,
			y = bottomBaseY - math.floor(gap * 0.88),
			r = math.floor(btnR * 0.88),
			color = {0.2, 0.55, 1.0}
		},
		{
			id = "use",
			label = "USE",
			x = rightBaseX - gap * 2,
			y = bottomBaseY - math.floor(gap * 0.35),
			r = math.floor(btnR * 0.75),
			color = {0.7, 0.7, 0.75}
		},
		{
			id = "reload",
			label = "R",
			x = rightBaseX - gap,
			y = bottomBaseY - math.floor(gap * 1.78),
			r = math.floor(btnR * 0.68),
			color = {0.65, 0.45, 0.85}
		},
		{
			id = "pause",
			label = "II",
			x = sw - margin - math.floor(btnR * 0.65),
			y = margin + math.floor(btnR * 0.65),
			r = math.floor(btnR * 0.65),
			color = {0.5, 0.5, 0.55}
		}
	}
end

function touchcontrols.screenToGame(sx, sy)
	local gx = (sx - touchcontrols.offsetX) / touchcontrols.screenScale
	local gy = (sy - touchcontrols.offsetY) / touchcontrols.screenScale
	return gx, gy
end

function touchcontrols.isDown(action)
	return touchcontrols.enabled and (touchcontrols.held[action] == true)
end

local function dist2(x1, y1, x2, y2)
	local dx = x1 - x2
	local dy = y1 - y2
	return dx * dx + dy * dy
end

local function hitTest(sx, sy)
	local d = touchcontrols.dpad
	if dist2(sx, sy, d.x, d.y) <= (d.r * 1.2) ^ 2 then
		return "dpad"
	end

	for _, b in ipairs(touchcontrols.buttons) do
		if dist2(sx, sy, b.x, b.y) <= (b.r * 1.25) ^ 2 then
			return b.id
		end
	end

	return "aim"
end

local function getDpadDirs(sx, sy)
	local d = touchcontrols.dpad
	local dx = sx - d.x
	local dy = sy - d.y
	local dead = d.r * 0.25
	local dirs = {
		left = dx < -dead,
		right = dx > dead,
		up = dy < -dead,
		down = dy > dead
	}
	return dirs
end

local function triggerPress(action)
	if action == "pause" then
		love.keypressed("escape", "escape", false)
		return
	end

	if gamestate == "intro" then
		if action == "jump" or action == "run" then
			intro_keypressed()
		end
		return
	end

	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "options" then
		local keyMap = {
			left = "left",
			right = "right",
			up = "up",
			down = "down",
			jump = "return",
			run = "escape"
		}
		local k = keyMap[action]
		if k then
			love.keypressed(k, k, false)
		end
		return
	end

	if gamestate == "game" then
		if pausemenuopen then
			local keyMap = {
				left = "left",
				right = "right",
				up = "up",
				down = "down",
				jump = "return",
				run = "escape"
			}
			local k = keyMap[action]
			if k then
				love.keypressed(k, k, false)
			end
			return
		end

		local scancode = controls and controls[1] and controls[1][action] and controls[1][action][1]
		if scancode then
			game_keypressed(scancode, scancode)
		end
	end
end

local function triggerRelease(action)
	if action == "pause" then
		love.keyreleased("escape", "escape")
		return
	end

	if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "options" then
		local keyMap = {
			left = "left",
			right = "right",
			up = "up",
			down = "down",
			jump = "return",
			run = "escape"
		}
		local k = keyMap[action]
		if k then
			love.keyreleased(k, k)
		end
		return
	end

	if gamestate == "game" and not pausemenuopen then
		local scancode = controls and controls[1] and controls[1][action] and controls[1][action][1]
		if scancode then
			game_keyreleased(scancode, scancode)
		end
	end
end

local function recomputeHeld()
	local newHeld = {
		left = false,
		right = false,
		up = false,
		down = false,
		jump = false,
		run = false,
		use = false,
		reload = false,
		portal1 = false,
		portal2 = false,
		pause = false
	}

	for _, t in pairs(touchcontrols.touches) do
		if t.action == "dpad" and t.dirs then
			if t.dirs.left then newHeld.left = true end
			if t.dirs.right then newHeld.right = true end
			if t.dirs.up then newHeld.up = true end
			if t.dirs.down then newHeld.down = true end
		elseif t.action ~= "aim" and newHeld[t.action] ~= nil then
			newHeld[t.action] = true
		end
	end

	for k, v in pairs(newHeld) do
		if v and not touchcontrols.held[k] then
			touchcontrols.held[k] = true
			triggerPress(k)
		elseif not v and touchcontrols.held[k] then
			touchcontrols.held[k] = false
			triggerRelease(k)
		end
	end
end

local function dispatchAimMouse(eventType, sx, sy)
	local gx, gy = touchcontrols.screenToGame(sx, sy)
	touchcontrols.aimX = gx
	touchcontrols.aimY = gy

	if eventType == "press" then
		if gamestate == "menu" or gamestate == "mappackmenu" or gamestate == "onlinemenu" or gamestate == "options" then
			menu_mousepressed(gx, gy, 1)
		elseif gamestate == "game" then
			if not pausemenuopen then
				game_mousepressed(gx, gy, 1)
			end
		elseif gamestate == "intro" then
			intro_mousepressed()
		end

		for _, v in pairs(guielements) do
			if v.priority and v:click(gx, gy, 1) then
				return
			end
		end
		for _, v in pairs(guielements) do
			if not v.priority and v:click(gx, gy, 1) then
				return
			end
		end
	elseif eventType == "release" then
		if gamestate == "menu" or gamestate == "options" then
			menu_mousereleased(gx, gy, 1)
		elseif gamestate == "game" then
			game_mousereleased(gx, gy, 1)
		end

		for _, v in pairs(guielements) do
			v:unclick(gx, gy, 1)
		end
	end
end

function touchcontrols.touchpressed(id, sx, sy)
	if not touchcontrols.enabled then return end
	local action = hitTest(sx, sy)
	local entry = { x = sx, y = sy, action = action }
	if action == "dpad" then
		entry.dirs = getDpadDirs(sx, sy)
	end
	touchcontrols.touches[id] = entry

	if action == "aim" then
		dispatchAimMouse("press", sx, sy)
	else
		recomputeHeld()
	end
end

function touchcontrols.touchmoved(id, sx, sy)
	if not touchcontrols.enabled then return end
	local entry = touchcontrols.touches[id]
	if not entry then return end

	entry.x = sx
	entry.y = sy

	if entry.action == "dpad" then
		entry.dirs = getDpadDirs(sx, sy)
		recomputeHeld()
	elseif entry.action == "aim" then
		local gx, gy = touchcontrols.screenToGame(sx, sy)
		touchcontrols.aimX = gx
		touchcontrols.aimY = gy
	end
end

function touchcontrols.touchreleased(id, sx, sy)
	if not touchcontrols.enabled then return end
	local entry = touchcontrols.touches[id]
	if not entry then return end

	local wasAim = (entry.action == "aim")
	touchcontrols.touches[id] = nil

	if wasAim then
		dispatchAimMouse("release", sx, sy)
	else
		recomputeHeld()
	end
end

function touchcontrols.draw()
	if not touchcontrols.enabled then return end

	love.graphics.push("all")
	love.graphics.setLineWidth(2)

	-- Draw D-pad
	local d = touchcontrols.dpad
	love.graphics.setColor(0.15, 0.15, 0.18, 0.35)
	love.graphics.circle("fill", d.x, d.y, d.r)
	love.graphics.setColor(1, 1, 1, 0.45)
	love.graphics.circle("line", d.x, d.y, d.r)

	local arm = d.r * 0.42
	local thick = d.r * 0.32
	-- Highlight active directions
	local dirs = {
		{ name = "up",    x = d.x - thick/2, y = d.y - d.r * 0.85, w = thick, h = arm },
		{ name = "down",  x = d.x - thick/2, y = d.y + d.r * 0.85 - arm, w = thick, h = arm },
		{ name = "left",  x = d.x - d.r * 0.85, y = d.y - thick/2, w = arm, h = thick },
		{ name = "right", x = d.x + d.r * 0.85 - arm, y = d.y - thick/2, w = arm, h = thick }
	}
	for _, seg in ipairs(dirs) do
		if touchcontrols.held[seg.name] then
			love.graphics.setColor(1, 1, 1, 0.75)
		else
			love.graphics.setColor(1, 1, 1, 0.28)
		end
		love.graphics.rectangle("fill", seg.x, seg.y, seg.w, seg.h, 4, 4)
	end

	-- Draw action buttons
	for _, b in ipairs(touchcontrols.buttons) do
		local active = touchcontrols.held[b.id]
		local alpha = active and 0.75 or 0.38
		love.graphics.setColor(b.color[1], b.color[2], b.color[3], alpha)
		love.graphics.circle("fill", b.x, b.y, b.r)
		love.graphics.setColor(1, 1, 1, active and 0.9 or 0.5)
		love.graphics.circle("line", b.x, b.y, b.r)

		love.graphics.setColor(1, 1, 1, active and 1.0 or 0.85)
		local font = love.graphics.getFont()
		local tw = font:getWidth(b.label)
		local th = font:getHeight()
		love.graphics.print(b.label, math.floor(b.x - tw / 2), math.floor(b.y - th / 2))
	end

	love.graphics.pop()
end

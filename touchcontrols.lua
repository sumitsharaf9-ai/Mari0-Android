-- Android virtual joystick (movement + 8-way aim), movable touch controls, dynamic Portal/Attack buttons, and Character Select grid
touchcontrols = {}

touchcontrols.enabled = false
touchcontrols.touches = {} -- [touchId] = {x, y, action, dragTarget, dragOffX, dragOffY}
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
	atk = false,
	special = false,
	pause = false
}

touchcontrols.screenW = 800
touchcontrols.screenH = 448
touchcontrols.screenScale = 1
touchcontrols.offsetX = 0
touchcontrols.offsetY = 0
touchcontrols.aimX = 400
touchcontrols.aimY = 224

touchcontrols.joyActive = false
touchcontrols.joyAimAngle = -math.pi / 2
touchcontrols.lastFacingAngle = -math.pi / 2
touchcontrols.manualAim = false

touchcontrols.editMode = false
touchcontrols.charMenuOpen = false
touchcontrols.startCallback = nil
touchcontrols.charPage = 1
touchcontrols.customPositions = {} -- [id] = { xRatio, yRatio }

touchcontrols.joystick = {
	x = 0,
	y = 0,
	r = 0,
	knobX = 0,
	knobY = 0,
	knobR = 0,
	active = false
}

touchcontrols.buttons = {}
touchcontrols.editButton = { x = 0, y = 0, w = 0, h = 0 }
touchcontrols.resetButton = { x = 0, y = 0, w = 0, h = 0 }
touchcontrols.charButton = { x = 0, y = 0, w = 0, h = 0 }

local LAYOUT_FILE = "touchlayout.txt"

local function loadLayout()
	if not love.filesystem.getInfo(LAYOUT_FILE) then return end
	local data = love.filesystem.read(LAYOUT_FILE)
	if not data then return end
	for line in data:gmatch("[^\r\n]+") do
		local id, rx, ry = line:match("^([^:]+):([%d%.%-]+):([%d%.%-]+)$")
		if id and rx and ry then
			touchcontrols.customPositions[id] = { tonumber(rx), tonumber(ry) }
		end
	end
end

local function saveLayout()
	local lines = {}
	for id, pos in pairs(touchcontrols.customPositions) do
		table.insert(lines, string.format("%s:%.4f:%.4f", id, pos[1], pos[2]))
	end
	love.filesystem.write(LAYOUT_FILE, table.concat(lines, "\n"))
end

function touchcontrols.openCharSelectAtStart(cb)
	touchcontrols.startCallback = cb
	touchcontrols.charMenuOpen = true
end

function touchcontrols.init()
	touchcontrols.enabled = (love.system.getOS() == "Android")
	loadLayout()
	touchcontrols.updateLayout()
end

function touchcontrols.updateLayout()
	local sw, sh = love.graphics.getDimensions()
	if sw <= 0 or sh <= 0 then return end
	touchcontrols.screenW = sw
	touchcontrols.screenH = sh

	local gw = (width or 25) * 16 * (scale or 2)
	local gh = 224 * (scale or 2)
	touchcontrols.screenScale = math.min(sw / gw, sh / gh)
	touchcontrols.offsetX = math.floor((sw - gw * touchcontrols.screenScale) / 2)
	touchcontrols.offsetY = math.floor((sh - gh * touchcontrols.screenScale) / 2)

	local unit = math.min(sw, sh)
	local margin = math.floor(unit * 0.05)
	local joyR = math.floor(unit * 0.16)

	local joyX = margin + joyR
	local joyY = sh - margin - joyR
	if touchcontrols.customPositions["joystick"] then
		joyX = math.floor(touchcontrols.customPositions["joystick"][1] * sw)
		joyY = math.floor(touchcontrols.customPositions["joystick"][2] * sh)
	end

	touchcontrols.joystick = {
		x = joyX,
		y = joyY,
		r = joyR,
		knobX = joyX,
		knobY = joyY,
		knobR = math.floor(joyR * 0.42),
		active = false
	}

	local btnR = math.floor(unit * 0.078)
	local gap = math.floor(btnR * 2.35)
	local rightBaseX = sw - margin - btnR
	local bottomBaseY = sh - margin - btnR

	local hasPortal = (not characters) or characters.hasPortalGun()

	local defs = {
		{
			id = "jump",
			label = "JUMP",
			x = rightBaseX,
			y = bottomBaseY,
			r = btnR,
			color = {0.2, 0.78, 0.35}
		},
		{
			id = "run",
			label = "RUN",
			x = rightBaseX - gap,
			y = bottomBaseY + math.floor(btnR * 0.12),
			r = btnR,
			color = {0.88, 0.25, 0.25}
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
			id = "pause",
			label = "PAUSE",
			x = sw - margin - math.floor(btnR * 0.65),
			y = margin + math.floor(btnR * 0.65),
			r = math.floor(btnR * 0.65),
			color = {0.5, 0.5, 0.55}
		}
	}

	if hasPortal then
		table.insert(defs, {
			id = "portal2",
			label = "P2",
			x = rightBaseX,
			y = bottomBaseY - gap,
			r = math.floor(btnR * 0.88),
			color = {1.0, 0.55, 0.1}
		})
		table.insert(defs, {
			id = "portal1",
			label = "P1",
			x = rightBaseX - gap,
			y = bottomBaseY - math.floor(gap * 0.88),
			r = math.floor(btnR * 0.88),
			color = {0.2, 0.55, 1.0}
		})
		table.insert(defs, {
			id = "reload",
			label = "RESET",
			x = rightBaseX - gap,
			y = bottomBaseY - math.floor(gap * 1.78),
			r = math.floor(btnR * 0.68),
			color = {0.65, 0.45, 0.85}
		})
	else
		table.insert(defs, {
			id = "atk",
			label = "ATK",
			x = rightBaseX,
			y = bottomBaseY - gap,
			r = math.floor(btnR * 0.92),
			color = {1.0, 0.55, 0.1}
		})
		table.insert(defs, {
			id = "special",
			label = "SPL",
			x = rightBaseX - gap,
			y = bottomBaseY - math.floor(gap * 0.88),
			r = math.floor(btnR * 0.84),
			color = {0.65, 0.35, 0.95}
		})
	end

	for _, b in ipairs(defs) do
		local custom = touchcontrols.customPositions[b.id]
		if custom then
			b.x = math.floor(custom[1] * sw)
			b.y = math.floor(custom[2] * sh)
		end
	end
	touchcontrols.buttons = defs

	local ew = math.floor(unit * 0.16)
	local eh = math.floor(unit * 0.08)
	touchcontrols.editButton = {
		x = margin,
		y = margin,
		w = ew,
		h = eh
	}
	touchcontrols.resetButton = {
		x = margin + ew + math.floor(margin * 0.5),
		y = margin,
		w = ew,
		h = eh
	}
	touchcontrols.charButton = {
		x = margin + ew + math.floor(margin * 0.5),
		y = margin,
		w = math.floor(ew * 2.1),
		h = eh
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

local function inRect(sx, sy, r)
	return sx >= r.x and sx <= r.x + r.w and sy >= r.y and sy <= r.y + r.h
end

local function hitTest(sx, sy)
	if inRect(sx, sy, touchcontrols.editButton) then
		return "edit_toggle"
	end
	if touchcontrols.editMode and inRect(sx, sy, touchcontrols.resetButton) then
		return "edit_reset"
	end
	if not touchcontrols.editMode and touchcontrols.charButton and inRect(sx, sy, touchcontrols.charButton) then
		return "char_cycle"
	end

	local j = touchcontrols.joystick
	if dist2(sx, sy, j.x, j.y) <= (j.r * 1.25) ^ 2 then
		return "joystick"
	end

	for _, b in ipairs(touchcontrols.buttons) do
		if dist2(sx, sy, b.x, b.y) <= (b.r * 1.25) ^ 2 then
			return b.id
		end
	end

	return "aim"
end

local function updateJoystickFromTouch(sx, sy)
	local j = touchcontrols.joystick
	local dx = sx - j.x
	local dy = sy - j.y
	local dist = math.sqrt(dx * dx + dy * dy)
	local maxDist = j.r * 0.85

	if dist > maxDist and dist > 0 then
		j.knobX = j.x + (dx / dist) * maxDist
		j.knobY = j.y + (dy / dist) * maxDist
	else
		j.knobX = sx
		j.knobY = sy
	end
	j.active = true

	-- Update 8-way aim direction from joystick vector
	if dist > j.r * 0.16 then
		local rawAngle = math.atan2(dy, dx)
		local octant = math.floor(rawAngle / (math.pi / 4) + 0.5)
		local snapped = octant * (math.pi / 4)
		local ax = math.cos(snapped)
		local ay = math.sin(snapped)
		-- Mari0 pointingangle: 0 = up, -pi/2 = right, pi/2 = left, pi = down
		touchcontrols.joyAimAngle = math.atan2(-ax, -ay)
		touchcontrols.joyActive = true
		touchcontrols.manualAim = false
		if ax > 0.25 then
			touchcontrols.lastFacingAngle = -math.pi / 2
		elseif ax < -0.25 then
			touchcontrols.lastFacingAngle = math.pi / 2
		end
	end

	local dead = j.r * 0.22
	return {
		left = dx < -dead,
		right = dx > dead,
		up = dy < -dead,
		down = dy > dead
	}
end

local function triggerPress(action)
	if action == "pause" then
		love.keypressed("escape", "escape", false)
		return
	end

	if gamestate == "intro" then
		if action == "jump" or action == "run" or action == "atk" then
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
			atk = "return",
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
				atk = "return",
				run = "escape"
			}
			local k = keyMap[action]
			if k then
				love.keypressed(k, k, false)
			end
			return
		end

		if action == "portal1" then
			if not characters or characters.hasPortalGun() then
				game_mousepressed(touchcontrols.aimX, touchcontrols.aimY, 1)
			end
			return
		elseif action == "portal2" then
			if not characters or characters.hasPortalGun() then
				game_mousepressed(touchcontrols.aimX, touchcontrols.aimY, 2)
			end
			return
		elseif action == "atk" then
			local p = objects and objects["player"] and objects["player"][1]
			if characters and p then
				characters.shoot(p)
			end
			return
		elseif action == "special" then
			local p = objects and objects["player"] and objects["player"][1]
			if characters and p then
				characters.special(p)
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
			atk = "return",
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
		atk = false,
		special = false,
		pause = false
	}

	local joyActive = false
	for _, t in pairs(touchcontrols.touches) do
		if t.action == "joystick" and t.dirs then
			joyActive = true
			if t.dirs.left then newHeld.left = true end
			if t.dirs.right then newHeld.right = true end
			if t.dirs.up then newHeld.up = true end
			if t.dirs.down then newHeld.down = true end
		elseif t.action ~= "aim" and newHeld[t.action] ~= nil then
			newHeld[t.action] = true
		end
	end

	if not joyActive then
		touchcontrols.joystick.knobX = touchcontrols.joystick.x
		touchcontrols.joystick.knobY = touchcontrols.joystick.y
		touchcontrols.joystick.active = false
		touchcontrols.joyActive = false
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
	touchcontrols.manualAim = (eventType == "press")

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
		touchcontrols.manualAim = false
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

local function getCharMenuRects()
	local sw, sh = touchcontrols.screenW, touchcontrols.screenH
	local cols, rows = 6, 4
	local perPage = cols * rows
	local total = characterlist and #characterlist or 0
	local totalPages = math.max(1, math.ceil(total / perPage))
	if touchcontrols.charPage > totalPages then touchcontrols.charPage = totalPages end
	if touchcontrols.charPage < 1 then touchcontrols.charPage = 1 end

	local padX = math.floor(sw * 0.05)
	local padTop = math.floor(sh * 0.14)
	local padBot = math.floor(sh * 0.05)
	local gap = 6
	local boxW = sw - padX * 2
	local boxH = sh - padTop - padBot
	local cellW = math.floor((boxW - gap * (cols - 1)) / cols)
	local cellH = math.floor((boxH - gap * (rows - 1)) / rows)

	local cards = {}
	local startIdx = (touchcontrols.charPage - 1) * perPage + 1
	local endIdx = math.min(total, startIdx + perPage - 1)
	if characterlist then
		for idx = startIdx, endIdx do
			local localIdx = idx - startIdx
			local c = localIdx % cols
			local r = math.floor(localIdx / cols)
			table.insert(cards, {
				id = characterlist[idx],
				x = padX + c * (cellW + gap),
				y = padTop + r * (cellH + gap),
				w = cellW,
				h = cellH
			})
		end
	end

	local topY = math.max(6, padTop - 36)
	local closeBtn = { x = sw - padX - 84, y = topY, w = 84, h = 28 }
	local nextBtn  = { x = closeBtn.x - 90, y = topY, w = 82, h = 28 }
	local prevBtn  = { x = nextBtn.x - 90, y = topY, w = 82, h = 28 }
	return cards, closeBtn, prevBtn, nextBtn, totalPages
end

function touchcontrols.touchpressed(id, sx, sy)
	if not touchcontrols.enabled then return end

	if touchcontrols.charMenuOpen then
		local cards, closeBtn, prevBtn, nextBtn, totalPages = getCharMenuRects()
		if inRect(sx, sy, closeBtn) then
			touchcontrols.charMenuOpen = false
			return
		end
		if inRect(sx, sy, prevBtn) then
			touchcontrols.charPage = touchcontrols.charPage - 1
			if touchcontrols.charPage < 1 then touchcontrols.charPage = totalPages end
			return
		end
		if inRect(sx, sy, nextBtn) then
			touchcontrols.charPage = touchcontrols.charPage + 1
			if touchcontrols.charPage > totalPages then touchcontrols.charPage = 1 end
			return
		end
		for _, card in ipairs(cards) do
			if inRect(sx, sy, card) then
				if characters then
					characters.set(card.id)
				end
				touchcontrols.charMenuOpen = false
				if touchcontrols.startCallback then
					local cb = touchcontrols.startCallback
					touchcontrols.startCallback = nil
					cb()
				end
				return
			end
		end
		touchcontrols.charMenuOpen = false
		return
	end

	local action = hitTest(sx, sy)

	if action == "edit_toggle" then
		touchcontrols.editMode = not touchcontrols.editMode
		if not touchcontrols.editMode then
			saveLayout()
		end
		return
	end

	if action == "char_cycle" then
		touchcontrols.charMenuOpen = true
		return
	end

	if touchcontrols.editMode then
		if action == "edit_reset" then
			touchcontrols.customPositions = {}
			saveLayout()
			touchcontrols.updateLayout()
			return
		end
		if action == "joystick" then
			touchcontrols.touches[id] = {
				x = sx, y = sy, action = "drag",
				dragTarget = "joystick",
				dragOffX = touchcontrols.joystick.x - sx,
				dragOffY = touchcontrols.joystick.y - sy
			}
			return
		elseif action ~= "aim" then
			for _, b in ipairs(touchcontrols.buttons) do
				if b.id == action then
					touchcontrols.touches[id] = {
						x = sx, y = sy, action = "drag",
						dragTarget = b,
						dragOffX = b.x - sx,
						dragOffY = b.y - sy
					}
					return
				end
			end
		end
		return
	end

	local entry = { x = sx, y = sy, action = action }
	if action == "joystick" then
		entry.dirs = updateJoystickFromTouch(sx, sy)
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

	if entry.action == "drag" then
		local nx = math.max(20, math.min(touchcontrols.screenW - 20, sx + entry.dragOffX))
		local ny = math.max(20, math.min(touchcontrols.screenH - 20, sy + entry.dragOffY))
		if entry.dragTarget == "joystick" then
			touchcontrols.joystick.x = nx
			touchcontrols.joystick.y = ny
			touchcontrols.joystick.knobX = nx
			touchcontrols.joystick.knobY = ny
			touchcontrols.customPositions["joystick"] = {
				nx / touchcontrols.screenW,
				ny / touchcontrols.screenH
			}
		else
			local b = entry.dragTarget
			b.x = nx
			b.y = ny
			touchcontrols.customPositions[b.id] = {
				nx / touchcontrols.screenW,
				ny / touchcontrols.screenH
			}
		end
		return
	end

	if entry.action == "joystick" then
		entry.dirs = updateJoystickFromTouch(sx, sy)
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
	local wasDrag = (entry.action == "drag")
	touchcontrols.touches[id] = nil

	if wasDrag then
		saveLayout()
	elseif wasAim then
		dispatchAimMouse("release", sx, sy)
	else
		recomputeHeld()
	end
end

function touchcontrols.draw()
	if not touchcontrols.enabled then return end

	local sw, sh = love.graphics.getDimensions()
	if sw ~= touchcontrols.screenW or sh ~= touchcontrols.screenH then
		touchcontrols.updateLayout()
	end

	love.graphics.push("all")
	love.graphics.setLineWidth(2)
	local font = love.graphics.getFont()

	-- Draw Virtual Joystick (Movement + 8-Way Aim)
	local j = touchcontrols.joystick
	love.graphics.setColor(0.15, 0.15, 0.18, 0.35)
	love.graphics.circle("fill", j.x, j.y, j.r)
	love.graphics.setColor(1, 1, 1, touchcontrols.editMode and 0.85 or 0.45)
	love.graphics.circle("line", j.x, j.y, j.r)

	-- Show active aim direction dot on joystick rim
	local aimAngle = touchcontrols.joyActive and touchcontrols.joyAimAngle or touchcontrols.lastFacingAngle
	local ax = -math.sin(aimAngle)
	local ay = -math.cos(aimAngle)
	love.graphics.setColor(1, 0.85, 0.25, touchcontrols.joyActive and 0.9 or 0.45)
	love.graphics.circle("fill", j.x + ax * j.r * 0.86, j.y + ay * j.r * 0.86, 5)

	love.graphics.setColor(1, 1, 1, j.active and 0.8 or 0.45)
	love.graphics.circle("fill", j.knobX, j.knobY, j.knobR)
	love.graphics.setColor(1, 1, 1, 0.9)
	love.graphics.circle("line", j.knobX, j.knobY, j.knobR)

	-- Draw Action Buttons
	for _, b in ipairs(touchcontrols.buttons) do
		local active = touchcontrols.held[b.id]
		local alpha = active and 0.75 or 0.38
		love.graphics.setColor(b.color[1], b.color[2], b.color[3], alpha)
		love.graphics.circle("fill", b.x, b.y, b.r)
		love.graphics.setColor(1, 1, 1, (active or touchcontrols.editMode) and 0.9 or 0.5)
		love.graphics.circle("line", b.x, b.y, b.r)

		love.graphics.setColor(1, 1, 1, active and 1.0 or 0.9)
		local tw = font:getWidth(b.label)
		local th = font:getHeight()
		love.graphics.print(b.label, math.floor(b.x - tw / 2), math.floor(b.y - th / 2))
	end

	-- Draw Edit / Done button
	local eb = touchcontrols.editButton
	love.graphics.setColor(touchcontrols.editMode and 0.2 or 0.15, touchcontrols.editMode and 0.75 or 0.15, 0.25, 0.6)
	love.graphics.rectangle("fill", eb.x, eb.y, eb.w, eb.h, 6, 6)
	love.graphics.setColor(1, 1, 1, 0.75)
	love.graphics.rectangle("line", eb.x, eb.y, eb.w, eb.h, 6, 6)
	local elabel = touchcontrols.editMode and "DONE" or "MOVE"
	love.graphics.print(elabel, math.floor(eb.x + (eb.w - font:getWidth(elabel)) / 2), math.floor(eb.y + (eb.h - font:getHeight()) / 2))

	if touchcontrols.editMode then
		local rb = touchcontrols.resetButton
		love.graphics.setColor(0.75, 0.25, 0.25, 0.65)
		love.graphics.rectangle("fill", rb.x, rb.y, rb.w, rb.h, 6, 6)
		love.graphics.setColor(1, 1, 1, 0.75)
		love.graphics.rectangle("line", rb.x, rb.y, rb.w, rb.h, 6, 6)
		local rlabel = "RESET"
		love.graphics.print(rlabel, math.floor(rb.x + (rb.w - font:getWidth(rlabel)) / 2), math.floor(rb.y + (rb.h - font:getHeight()) / 2))

		local hint = "DRAG JOYSTICK OR BUTTONS TO MOVE"
		love.graphics.setColor(1, 1, 0.4, 0.95)
		love.graphics.print(hint, math.floor((sw - font:getWidth(hint)) / 2), eb.y + eb.h + 8)
	elseif characters and touchcontrols.charButton and gamestate ~= "game" then
		local cb = touchcontrols.charButton
		love.graphics.setColor(0.15, 0.25, 0.45, 0.65)
		love.graphics.rectangle("fill", cb.x, cb.y, cb.w, cb.h, 6, 6)
		love.graphics.setColor(1, 1, 1, 0.75)
		love.graphics.rectangle("line", cb.x, cb.y, cb.w, cb.h, 6, 6)
		local cname = characternames[characters.current()] or characters.current()
		local clabel = string.upper(cname)
		love.graphics.print(clabel, math.floor(cb.x + (cb.w - font:getWidth(clabel)) / 2), math.floor(cb.y + (cb.h - font:getHeight()) / 2))
	end

	if touchcontrols.charMenuOpen and characters then
		love.graphics.setColor(0, 0, 0, 0.84)
		love.graphics.rectangle("fill", 0, 0, sw, sh)

		local cards, closeBtn, prevBtn, nextBtn, totalPages = getCharMenuRects()
		local title = string.format("SELECT HERO (%d TOTAL) - PAGE %d/%d", #characterlist, touchcontrols.charPage, totalPages)
		love.graphics.setColor(1, 1, 0.5, 1)
		love.graphics.print(title, math.floor(sw * 0.05), closeBtn.y + 6)

		for _, btnInfo in ipairs({
			{ r = prevBtn, lbl = "< PREV", col = {0.22, 0.35, 0.55} },
			{ r = nextBtn, lbl = "NEXT >", col = {0.22, 0.35, 0.55} },
			{ r = closeBtn, lbl = "CLOSE", col = {0.75, 0.22, 0.22} }
		}) do
			local r = btnInfo.r
			love.graphics.setColor(btnInfo.col[1], btnInfo.col[2], btnInfo.col[3], 0.85)
			love.graphics.rectangle("fill", r.x, r.y, r.w, r.h, 6, 6)
			love.graphics.setColor(1, 1, 1, 0.9)
			love.graphics.rectangle("line", r.x, r.y, r.w, r.h, 6, 6)
			love.graphics.print(btnInfo.lbl, math.floor(r.x + (r.w - font:getWidth(btnInfo.lbl)) / 2), math.floor(r.y + (r.h - font:getHeight()) / 2))
		end

		local cur = characters.current()
		for _, card in ipairs(cards) do
			local selected = (card.id == cur)
			local prof = characters.getProfile(card.id)
			if selected then
				love.graphics.setColor(0.18, 0.52, 0.85, 0.92)
			else
				love.graphics.setColor(0.14, 0.16, 0.22, 0.88)
			end
			love.graphics.rectangle("fill", card.x, card.y, card.w, card.h, 6, 6)
			love.graphics.setColor(selected and 1 or 0.7, selected and 1 or 0.7, selected and 0.4 or 0.8, 0.95)
			love.graphics.rectangle("line", card.x, card.y, card.w, card.h, 6, 6)

			local iconSize = math.min(math.floor(card.h * 0.58), math.floor(card.w * 0.65))
			local ix = math.floor(card.x + (card.w - iconSize) / 2)
			local iy = card.y + 4
			if not characters.drawIcon(card.id, ix, iy, iconSize) then
				love.graphics.setColor(0.9, 0.2, 0.2, 0.9)
				love.graphics.circle("fill", ix + iconSize / 2, iy + iconSize / 2, iconSize * 0.36)
				love.graphics.setColor(1, 1, 1, 1)
				love.graphics.print("M", math.floor(ix + iconSize / 2 - font:getWidth("M") / 2), math.floor(iy + iconSize / 2 - font:getHeight() / 2))
			end

			if prof.portalGun then
				love.graphics.setColor(0.2, 0.75, 1.0, 0.95)
				love.graphics.print("PORTAL", card.x + 4, card.y + 3)
			end

			local nm = string.upper(characternames[card.id] or card.id)
			if #nm > 12 then nm = string.sub(nm, 1, 11) .. "." end
			love.graphics.setColor(1, 1, 1, 1)
			love.graphics.print(nm, math.floor(card.x + (card.w - font:getWidth(nm)) / 2), card.y + card.h - font:getHeight() - 4)
		end
	end

	love.graphics.pop()
end

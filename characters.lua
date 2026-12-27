-- Custom playable characters (Contra Bill & Lance, Batman, Simon Belmont) and weapons
characters = {}

characterlist = {"mario", "bill", "lance", "batman", "simon"}
characternames = {
	mario = "mario",
	bill = "bill (contra)",
	lance = "lance (contra)",
	batman = "batman",
	simon = "simon belmont"
}
characteri = 1

characters.sheets = {}
characters.quads = {}
characters.projImg = nil
characters.projQuads = {}
characters.projectiles = {}
characters.shootCooldown = 0

function characters.load()
	for _, id in ipairs(characterlist) do
		if id ~= "mario" then
			local path = "graphics/characters/" .. id .. ".png"
			if love.filesystem.getInfo(path) then
				local img = love.graphics.newImage(path)
				img:setFilter("nearest", "nearest")
				characters.sheets[id] = img
				characters.quads[id] = {}
				for f = 1, 6 do
					characters.quads[id][f] = love.graphics.newQuad((f - 1) * 48, 0, 48, 48, 48 * 6, 48)
				end
			end
		end
	end

	local ppath = "graphics/characters/projectiles.png"
	if love.filesystem.getInfo(ppath) then
		characters.projImg = love.graphics.newImage(ppath)
		characters.projImg:setFilter("nearest", "nearest")
		for f = 1, 4 do
			characters.projQuads[f] = love.graphics.newQuad((f - 1) * 16, 0, 16, 16, 64, 16)
		end
	end
end

function characters.current()
	return characterlist[characteri] or "mario"
end

function characters.isCustom()
	return characters.current() ~= "mario" and characters.sheets[characters.current()] ~= nil
end

function characters.cycle(dir)
	characteri = characteri + (dir or 1)
	if characteri > #characterlist then
		characteri = 1
	elseif characteri < 1 then
		characteri = #characterlist
	end
end

function characters.drawPlayer(v, dirscale, horscale)
	local id = characters.current()
	local img = characters.sheets[id]
	local quads = characters.quads[id]
	if not img or not quads then return false end

	local frame = 1
	if v.ducking then
		frame = 6
	elseif v.jumping or v.falling then
		frame = 5
	elseif v.animationstate == "running" then
		local rf = math.floor((v.runframe or 1))
		frame = 2 + ((rf - 1) % 3)
	else
		frame = 1
	end

	local targetH = (v.size and v.size > 1) and 32 or 22
	local charScale = (targetH / 42)
	local sx = (dirscale < 0 and -1 or 1) * math.abs(dirscale) * charScale
	local sy = (horscale < 0 and -1 or 1) * math.abs(horscale) * charScale

	local px = math.floor(((v.x - xscroll) * 16 + v.width * 8) * scale)
	local py = math.floor(((v.y + v.height) * 16) * scale)

	love.graphics.setColor(1, 1, 1)
	love.graphics.draw(img, quads[frame], px, py, v.rotation or 0, sx, sy, 24, 48)
	return true
end

function characters.shoot(player)
	if not characters.isCustom() then return end
	if not player or player.dead or not player.controlsenabled then return end
	if characters.shootCooldown > 0 then return end

	local id = characters.current()
	local angle = player.pointingangle or 0
	-- pointingangle in Mari0: 0 is up, -pi/2 is right, pi/2 is left, pi is down
	local vx = -math.sin(angle)
	local vy = -math.cos(angle)

	local spawnX = player.x + player.width / 2
	local spawnY = player.y + player.height * 0.45

	local speed = 26
	local projFrame = 1
	local spin = 0

	if id == "bill" or id == "lance" then
		characters.shootCooldown = 0.14
		projFrame = (player.size and player.size >= 2) and 2 or 1
		if player.size and player.size >= 2 then
			-- Spread shot (3 bullets)
			for _, offset in ipairs({-0.22, 0, 0.22}) do
				local a = angle + offset
				table.insert(characters.projectiles, {
					x = spawnX,
					y = spawnY,
					vx = -math.sin(a) * speed,
					vy = -math.cos(a) * speed,
					frame = 2,
					rot = 0,
					spin = 0,
					life = 1.6
				})
			end
		else
			table.insert(characters.projectiles, {
				x = spawnX,
				y = spawnY,
				vx = vx * speed,
				vy = vy * speed,
				frame = 1,
				rot = 0,
				spin = 0,
				life = 1.6
			})
		end
	elseif id == "batman" then
		characters.shootCooldown = 0.22
		table.insert(characters.projectiles, {
			x = spawnX,
			y = spawnY,
			vx = vx * 22,
			vy = vy * 22,
			frame = 3,
			rot = 0,
			spin = 16,
			life = 1.8
		})
	elseif id == "simon" then
		characters.shootCooldown = 0.24
		table.insert(characters.projectiles, {
			x = spawnX,
			y = spawnY,
			vx = vx * 20,
			vy = vy * 20,
			frame = 4,
			rot = 0,
			spin = 14,
			life = 1.8
		})
	end

	if fireballsound then
		playsound(fireballsound)
	end
end

local enemyTables = {"goomba", "koopa", "plant", "cheep", "squid", "hammerbro", "lakito", "bulletbill", "flyingfish", "bowser"}

function characters.update(dt)
	if characters.shootCooldown > 0 then
		characters.shootCooldown = math.max(0, characters.shootCooldown - dt)
	end

	-- Rapid fire when holding run/fire button as custom character
	if characters.isCustom() and gamestate == "game" and not pausemenuopen and not editormode then
		local p = objects and objects["player"] and objects["player"][1]
		if p and runkey(1) and characters.shootCooldown <= 0 then
			characters.shoot(p)
		end
	end

	for i = #characters.projectiles, 1, -1 do
		local pr = characters.projectiles[i]
		pr.x = pr.x + pr.vx * dt
		pr.y = pr.y + pr.vy * dt
		pr.rot = pr.rot + pr.spin * dt
		pr.life = pr.life - dt

		local remove = pr.life <= 0

		-- Check tile collision
		if not remove and map then
			local tx = math.floor(pr.x) + 1
			local ty = math.floor(pr.y) + 1
			if inmap and inmap(tx, ty) and map[tx] and map[tx][ty] then
				local t = map[tx][ty][1]
				if tilequads and tilequads[t] and tilequads[t].collision then
					remove = true
				end
			end
		end

		-- Check enemy collisions
		if not remove and objects then
			for _, etype in ipairs(enemyTables) do
				if objects[etype] then
					for _, e in pairs(objects[etype]) do
						if e and not e.dead and e.x and e.y and e.width and e.height then
							if pr.x >= e.x - 0.3 and pr.x <= e.x + e.width + 0.3 and pr.y >= e.y - 0.3 and pr.y <= e.y + e.height + 0.3 then
								if e.shotted then
									local dir = pr.vx >= 0 and "right" or "left"
									e:shotted(dir)
									if addpoints then
										addpoints(100, e.x + e.width / 2, e.y)
									end
									remove = true
									break
								end
							end
						end
					end
				end
				if remove then break end
			end
		end

		if remove then
			table.remove(characters.projectiles, i)
		end
	end
end

function characters.drawProjectiles()
	if not characters.projImg then return end
	love.graphics.setColor(1, 1, 1)
	for _, pr in ipairs(characters.projectiles) do
		local q = characters.projQuads[pr.frame]
		if q then
			local px = math.floor((pr.x - xscroll) * 16 * scale)
			local py = math.floor(pr.y * 16 * scale)
			love.graphics.draw(characters.projImg, q, px, py, pr.rot, scale, scale, 8, 8)
		end
	end
end

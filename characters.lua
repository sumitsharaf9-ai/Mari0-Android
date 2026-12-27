-- Crossover playable characters merged from Contra, Batman, Castlevania, Mari0 AE, Mari0 CE, Mari0pository, and SMB-Crossover
characters = {}

characterlist = {
	"mario",
	"luigi",
	"toad",
	"toadette",
	"chell",
	"bill",
	"lance",
	"batman",
	"simon",
	"sonic",
	"samus",
	"quote",
	"link",
	"littlemac",
	"pit",
	"iceclimber",
	"blackmage",
	"fighter",
	"rainbowdash",
	"shrek"
}

characternames = {
	mario = "mario",
	luigi = "luigi",
	toad = "toad",
	toadette = "toadette",
	chell = "chell",
	bill = "bill (contra)",
	lance = "lance (contra)",
	batman = "batman",
	simon = "simon belmont",
	sonic = "sonic",
	samus = "samus aran",
	quote = "quote",
	link = "link",
	littlemac = "little mac",
	pit = "pit",
	iceclimber = "popo",
	blackmage = "black mage",
	fighter = "fighter",
	rainbowdash = "rainbow dash",
	shrek = "shrek"
}

characterweapons = {
	mario = "fireball / portal",
	luigi = "green fireball",
	toad = "spore shot",
	toadette = "star shot",
	chell = "energy orb",
	bill = "rifle / spread",
	lance = "rifle / spread",
	batman = "batarang",
	simon = "holy cross",
	sonic = "sonic wave",
	samus = "power beam",
	quote = "polar star",
	link = "sword beam",
	littlemac = "ko punch wave",
	pit = "sacred arrow",
	iceclimber = "ice mallet",
	blackmage = "fire / bolt",
	fighter = "blade slash",
	rainbowdash = "sonic rainboom",
	shrek = "onion toss"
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

	-- Auto-discover any extra 288x48 character strips placed in graphics/characters/
	if love.filesystem.getInfo("graphics/characters") then
		for _, fname in ipairs(love.filesystem.getDirectoryItems("graphics/characters")) do
			local id = fname:match("^(.+)%.png$")
			if id and id ~= "projectiles" and not characternames[id] then
				local path = "graphics/characters/" .. fname
				local img = love.graphics.newImage(path)
				if img:getWidth() >= 48 * 6 and img:getHeight() >= 48 then
					img:setFilter("nearest", "nearest")
					table.insert(characterlist, id)
					characternames[id] = id
					characterweapons[id] = "custom shot"
					characters.sheets[id] = img
					characters.quads[id] = {}
					for f = 1, 6 do
						characters.quads[id][f] = love.graphics.newQuad((f - 1) * 48, 0, 48, 48, img:getWidth(), img:getHeight())
					end
				end
			end
		end
	end

	local ppath = "graphics/characters/projectiles.png"
	if love.filesystem.getInfo(ppath) then
		characters.projImg = love.graphics.newImage(ppath)
		characters.projImg:setFilter("nearest", "nearest")
		local pw, ph = characters.projImg:getDimensions()
		local count = math.floor(pw / 16)
		for f = 1, count do
			characters.projQuads[f] = love.graphics.newQuad((f - 1) * 16, 0, 16, 16, pw, ph)
		end
	end

	if love.filesystem.getInfo("character.txt") then
		local saved = love.filesystem.read("character.txt")
		if saved then
			saved = saved:gsub("%s+", "")
			characters.set(saved)
		end
	end
end

function characters.save()
	love.filesystem.write("character.txt", characters.current())
end

function characters.current()
	return characterlist[characteri] or "mario"
end

function characters.set(id)
	for idx, cid in ipairs(characterlist) do
		if cid == id then
			characteri = idx
			characters.save()
			return true
		end
	end
	return false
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
	characters.save()
end

function characters.drawIcon(id, x, y, size)
	local img = characters.sheets[id]
	local quads = characters.quads[id]
	if not img or not quads or not quads[1] then return false end
	local s = size / 48
	love.graphics.setColor(1, 1, 1)
	love.graphics.draw(img, quads[1], x, y, 0, s, s)
	return true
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

local function spawnProj(x, y, angle, speed, frame, spin, life)
	table.insert(characters.projectiles, {
		x = x,
		y = y,
		vx = -math.sin(angle) * speed,
		vy = -math.cos(angle) * speed,
		frame = frame,
		rot = 0,
		spin = spin or 0,
		life = life or 1.6
	})
end

function characters.shoot(player)
	if not characters.isCustom() then return end
	if not player or player.dead or not player.controlsenabled then return end
	if characters.shootCooldown > 0 then return end

	local id = characters.current()
	local angle = player.pointingangle or 0
	local spawnX = player.x + player.width / 2
	local spawnY = player.y + player.height * 0.45

	if id == "bill" or id == "lance" then
		characters.shootCooldown = 0.14
		if player.size and player.size >= 2 then
			for _, offset in ipairs({-0.22, 0, 0.22}) do
				spawnProj(spawnX, spawnY, angle + offset, 26, 2, 0, 1.5)
			end
		else
			spawnProj(spawnX, spawnY, angle, 26, 1, 0, 1.5)
		end
	elseif id == "batman" then
		characters.shootCooldown = 0.22
		spawnProj(spawnX, spawnY, angle, 22, 3, 16, 1.8)
	elseif id == "simon" then
		characters.shootCooldown = 0.24
		spawnProj(spawnX, spawnY, angle, 20, 4, 14, 1.8)
	elseif id == "samus" then
		characters.shootCooldown = 0.16
		spawnProj(spawnX, spawnY, angle, 27, 6, 0, 1.6)
		if player.size and player.size >= 2 then
			spawnProj(spawnX, spawnY, angle - 0.12, 27, 6, 0, 1.6)
			spawnProj(spawnX, spawnY, angle + 0.12, 27, 6, 0, 1.6)
		end
	elseif id == "quote" or id == "chell" then
		characters.shootCooldown = 0.15
		spawnProj(spawnX, spawnY, angle, 25, 5, 0, 1.5)
	elseif id == "link" or id == "fighter" then
		characters.shootCooldown = 0.20
		spawnProj(spawnX, spawnY, angle, 24, 7, 10, 1.5)
	elseif id == "blackmage" then
		characters.shootCooldown = 0.20
		spawnProj(spawnX, spawnY, angle, 23, 2, 12, 1.6)
	elseif id == "pit" then
		characters.shootCooldown = 0.18
		spawnProj(spawnX, spawnY, angle, 28, 7, 0, 1.6)
	elseif id == "sonic" or id == "rainbowdash" then
		characters.shootCooldown = 0.18
		spawnProj(spawnX, spawnY, angle, 26, 8, 18, 1.5)
	elseif id == "littlemac" then
		characters.shootCooldown = 0.18
		spawnProj(spawnX, spawnY, angle, 22, 1, 0, 0.7)
	elseif id == "iceclimber" then
		characters.shootCooldown = 0.22
		spawnProj(spawnX, spawnY, angle, 20, 5, 12, 1.5)
	else
		-- luigi, toad, toadette, shrek
		characters.shootCooldown = 0.22
		spawnProj(spawnX, spawnY, angle, 21, 2, 12, 1.5)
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

		if not remove and objects then
			for _, etype in ipairs(enemyTables) do
				if objects[etype] then
					for _, e in pairs(objects[etype]) do
						if e and not e.dead and e.x and e.y and e.width and e.height then
							if pr.x >= e.x - 0.35 and pr.x <= e.x + e.width + 0.35 and pr.y >= e.y - 0.35 and pr.y <= e.y + e.height + 0.35 then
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
		local q = characters.projQuads[pr.frame] or characters.projQuads[1]
		if q then
			local px = math.floor((pr.x - xscroll) * 16 * scale)
			local py = math.floor(pr.y * 16 * scale)
			love.graphics.draw(characters.projImg, q, px, py, pr.rot, scale, scale, 8, 8)
		end
	end
end

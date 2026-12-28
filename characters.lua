-- Crossover characters, physics, weapons, per-character chiptune music, and Portal Gun restriction
characters = {}

characterlist = {
	"mario",
	"bill",
	"lance",
	"simon",
	"megaman",
	"samus",
	"link",
	"ryu",
	"sophia",
	"luigi",
	"protoman",
	"bass",
	"roll",
	"alucard",
	"sypha",
	"grant",
	"pit",
	"kirby",
	"metaknight",
	"vicviper",
	"twinbee",
	"littlemac",
	"leonardo",
	"raphael",
	"michelangelo",
	"donatello",
	"darkwing",
	"scrooge",
	"blackmage",
	"fighter",
	"mikejones",
	"rygar",
	"iceclimber",
	"chip",
	"dale",
	"zelda2link",
	"smb3mario",
	"smb3luigi",
	"chell",
	"sonic",
	"batman",
	"quote",
	"toad",
	"toadette",
	"rainbowdash",
	"shrek"
}

characternames = {
	mario = "mario (portal)",
	bill = "bill (contra)",
	lance = "lance (contra)",
	simon = "simon belmont",
	megaman = "mega man",
	samus = "samus aran",
	link = "link",
	ryu = "ryu hayabusa",
	sophia = "sophia iii",
	luigi = "luigi",
	protoman = "proto man",
	bass = "bass",
	roll = "roll",
	alucard = "alucard",
	sypha = "sypha",
	grant = "grant",
	pit = "pit",
	kirby = "kirby",
	metaknight = "meta knight",
	vicviper = "vic viper",
	twinbee = "twinbee",
	littlemac = "little mac",
	leonardo = "leonardo",
	raphael = "raphael",
	michelangelo = "michelangelo",
	donatello = "donatello",
	darkwing = "darkwing duck",
	scrooge = "scrooge mcduck",
	blackmage = "black mage",
	fighter = "fighter",
	mikejones = "mike jones",
	rygar = "rygar",
	iceclimber = "popo",
	chip = "chip",
	dale = "dale",
	zelda2link = "zelda ii link",
	smb3mario = "smb3 mario",
	smb3luigi = "smb3 luigi",
	chell = "chell (portal)",
	sonic = "sonic",
	batman = "batman",
	quote = "quote",
	toad = "toad",
	toadette = "toadette",
	rainbowdash = "rainbow dash",
	shrek = "shrek"
}

-- Per-character traits: portalGun, music theme, sfx, speed/jump/gravity multipliers, airJumps, projectile frame
characters.profiles = {
	mario        = { portalGun = true,  music = nil,       sfx = nil,      speedMul = 1.00, jumpMul = 1.00, gravMul = 1.00, airJumps = 0, proj = 1,  rate = 0.20 },
	chell        = { portalGun = true,  music = nil,       sfx = "buster", speedMul = 1.04, jumpMul = 1.03, gravMul = 0.98, airJumps = 0, proj = 5,  rate = 0.20 },
	bill         = { portalGun = false, music = "vic",     sfx = "gun",    speedMul = 1.12, jumpMul = 1.02, gravMul = 1.00, airJumps = 0, proj = 1,  rate = 0.13, contra = true, noStomp = true },
	lance        = { portalGun = false, music = "vic",     sfx = "gun",    speedMul = 1.12, jumpMul = 1.02, gravMul = 1.00, airJumps = 0, proj = 2,  rate = 0.13, contra = true, noStomp = true },
	simon        = { portalGun = false, music = "cv3",     sfx = "slash",  speedMul = 0.96, jumpMul = 1.05, gravMul = 1.05, airJumps = 1, proj = 4,  rate = 0.22, spin = 14, noStomp = true, whipLadder = true },
	alucard      = { portalGun = false, music = "cv3",     sfx = "magic",  speedMul = 1.08, jumpMul = 1.06, gravMul = 0.90, airJumps = 2, proj = 2,  rate = 0.18, spread = 3, noStomp = true },
	sypha        = { portalGun = false, music = "cv3",     sfx = "magic",  speedMul = 1.00, jumpMul = 1.02, gravMul = 0.95, airJumps = 1, proj = 5,  rate = 0.17, spread = 3, noStomp = true },
	grant        = { portalGun = false, music = "cv3",     sfx = "slash",  speedMul = 1.18, jumpMul = 1.10, gravMul = 0.90, airJumps = 2, proj = 9,  rate = 0.16, spin = 18, wallClimb = true },
	megaman      = { portalGun = false, music = "mario3",  sfx = "buster", speedMul = 1.02, jumpMul = 1.00, gravMul = 1.02, airJumps = 0, proj = 5,  rate = 0.15, noStomp = true, chargeShot = true },
	protoman     = { portalGun = false, music = "mario3",  sfx = "buster", speedMul = 1.05, jumpMul = 1.02, gravMul = 1.00, airJumps = 0, proj = 5,  rate = 0.14 },
	bass         = { portalGun = false, music = "mario3",  sfx = "buster", speedMul = 1.14, jumpMul = 1.04, gravMul = 0.98, airJumps = 1, proj = 5,  rate = 0.11 },
	roll         = { portalGun = false, music = "mario3",  sfx = "buster", speedMul = 1.06, jumpMul = 1.04, gravMul = 0.96, airJumps = 1, proj = 12, rate = 0.17 },
	samus        = { portalGun = false, music = "vic",     sfx = "laser",  speedMul = 1.04, jumpMul = 1.08, gravMul = 0.84, airJumps = 1, proj = 6,  rate = 0.15, noStomp = true, morphBall = true },
	link         = { portalGun = false, music = "zelda2",  sfx = "slash",  speedMul = 1.02, jumpMul = 1.00, gravMul = 1.00, airJumps = 0, proj = 7,  rate = 0.20, spin = 10, noStomp = true, boomerang = true },
	zelda2link   = { portalGun = false, music = "zelda2",  sfx = "slash",  speedMul = 1.05, jumpMul = 1.05, gravMul = 0.98, airJumps = 0, proj = 7,  rate = 0.18, spin = 12 },
	ryu          = { portalGun = false, music = "tmnt",    sfx = "slash",  speedMul = 1.22, jumpMul = 1.12, gravMul = 0.95, airJumps = 1, proj = 9,  rate = 0.15, spin = 20, wallClimb = true },
	sophia       = { portalGun = false, music = "vic",     sfx = "laser",  speedMul = 1.08, jumpMul = 1.10, gravMul = 0.85, airJumps = 3, proj = 11, rate = 0.18, noStomp = true, tank = true },
	pit          = { portalGun = false, music = "zelda2",  sfx = "slash",  speedMul = 1.04, jumpMul = 1.02, gravMul = 0.82, airJumps = 4, proj = 7,  rate = 0.17 },
	kirby        = { portalGun = false, music = "kirby",   sfx = "magic",  speedMul = 0.98, jumpMul = 0.96, gravMul = 0.78, airJumps = 6, proj = 12, rate = 0.18, inhale = true },
	metaknight   = { portalGun = false, music = "kirby",   sfx = "slash",  speedMul = 1.16, jumpMul = 1.04, gravMul = 0.82, airJumps = 5, proj = 7,  rate = 0.14, spin = 12, tornado = true },
	vicviper     = { portalGun = false, music = "vic",     sfx = "laser",  speedMul = 1.25, jumpMul = 0.88, gravMul = 0.45, airJumps = 99, proj = 10, rate = 0.12, noStomp = true, ship = true },
	twinbee      = { portalGun = false, music = "vic",     sfx = "laser",  speedMul = 1.20, jumpMul = 0.88, gravMul = 0.45, airJumps = 99, proj = 10, rate = 0.13, noStomp = true, ship = true },
	littlemac    = { portalGun = false, music = "mac",     sfx = "slash",  speedMul = 1.20, jumpMul = 1.02, gravMul = 1.02, airJumps = 0, proj = 1,  rate = 0.16, shortRange = true, starPunch = true },
	leonardo     = { portalGun = false, music = "tmnt",    sfx = "slash",  speedMul = 1.12, jumpMul = 1.06, gravMul = 0.96, airJumps = 1, proj = 7,  rate = 0.17, spin = 16 },
	raphael      = { portalGun = false, music = "tmnt",    sfx = "slash",  speedMul = 1.15, jumpMul = 1.05, gravMul = 0.96, airJumps = 1, proj = 9,  rate = 0.15, spin = 18 },
	michelangelo = { portalGun = false, music = "tmnt",    sfx = "slash",  speedMul = 1.14, jumpMul = 1.08, gravMul = 0.94, airJumps = 1, proj = 4,  rate = 0.16, spin = 20 },
	donatello    = { portalGun = false, music = "tmnt",    sfx = "slash",  speedMul = 1.08, jumpMul = 1.08, gravMul = 0.95, airJumps = 1, proj = 7,  rate = 0.19, spin = 12 },
	darkwing     = { portalGun = false, music = "darkwing",sfx = "gun",    speedMul = 1.06, jumpMul = 1.04, gravMul = 0.96, airJumps = 1, proj = 5,  rate = 0.17 },
	scrooge      = { portalGun = false, music = "darkwing",sfx = "slash",  speedMul = 1.05, jumpMul = 1.08, gravMul = 0.95, airJumps = 1, proj = 3,  rate = 0.20, spin = 14 },
	blackmage    = { portalGun = false, music = "zelda2",  sfx = "magic",  speedMul = 0.98, jumpMul = 1.00, gravMul = 0.96, airJumps = 1, proj = 2,  rate = 0.18, spin = 12 },
	fighter      = { portalGun = false, music = "zelda2",  sfx = "slash",  speedMul = 1.04, jumpMul = 1.02, gravMul = 1.00, airJumps = 0, proj = 7,  rate = 0.18, spin = 10 },
	mikejones    = { portalGun = false, music = "mike",    sfx = "slash",  speedMul = 1.06, jumpMul = 1.05, gravMul = 0.98, airJumps = 0, proj = 8,  rate = 0.18, spin = 16 },
	rygar        = { portalGun = false, music = "cv3",     sfx = "slash",  speedMul = 1.04, jumpMul = 1.04, gravMul = 0.98, airJumps = 0, proj = 9,  rate = 0.17, spin = 20 },
	iceclimber   = { portalGun = false, music = "chip",    sfx = "buster", speedMul = 1.02, jumpMul = 1.12, gravMul = 0.92, airJumps = 0, proj = 5,  rate = 0.20, spin = 12 },
	chip         = { portalGun = false, music = "chip",    sfx = "gun",    speedMul = 1.12, jumpMul = 1.06, gravMul = 0.95, airJumps = 0, proj = 11, rate = 0.20 },
	dale         = { portalGun = false, music = "chip",    sfx = "gun",    speedMul = 1.12, jumpMul = 1.06, gravMul = 0.95, airJumps = 0, proj = 11, rate = 0.20 },
	luigi        = { portalGun = false, music = nil,       sfx = "magic",  speedMul = 0.98, jumpMul = 1.14, gravMul = 0.88, airJumps = 0, proj = 2,  rate = 0.22, spin = 12 },
	smb3mario    = { portalGun = false, music = "mario3",  sfx = "magic",  speedMul = 1.04, jumpMul = 1.04, gravMul = 0.98, airJumps = 0, proj = 2,  rate = 0.20, spin = 12 },
	smb3luigi    = { portalGun = false, music = "mario3",  sfx = "magic",  speedMul = 1.02, jumpMul = 1.14, gravMul = 0.88, airJumps = 0, proj = 2,  rate = 0.20, spin = 12 },
	sonic        = { portalGun = false, music = "mike",    sfx = "buster", speedMul = 1.38, jumpMul = 1.06, gravMul = 1.00, airJumps = 1, proj = 8,  rate = 0.16, spin = 22 },
	batman       = { portalGun = false, music = "darkwing",sfx = "slash",  speedMul = 1.08, jumpMul = 1.06, gravMul = 0.95, airJumps = 1, proj = 3,  rate = 0.20, spin = 18 },
	quote        = { portalGun = false, music = "vic",     sfx = "gun",    speedMul = 1.08, jumpMul = 1.04, gravMul = 0.96, airJumps = 0, proj = 5,  rate = 0.14 },
	toad         = { portalGun = false, music = "mario3",  sfx = "buster", speedMul = 1.16, jumpMul = 0.96, gravMul = 1.02, airJumps = 0, proj = 12, rate = 0.20 },
	toadette     = { portalGun = false, music = "mario3",  sfx = "buster", speedMul = 1.16, jumpMul = 0.98, gravMul = 1.00, airJumps = 0, proj = 12, rate = 0.20 },
	rainbowdash  = { portalGun = false, music = "kirby",   sfx = "laser",  speedMul = 1.32, jumpMul = 1.04, gravMul = 0.75, airJumps = 5, proj = 8,  rate = 0.15, spin = 18 },
	shrek        = { portalGun = false, music = "mac",     sfx = "slash",  speedMul = 0.94, jumpMul = 1.00, gravMul = 1.05, airJumps = 0, proj = 11, rate = 0.24, spin = 10 },
}

characteri = 1
characters.sheets = {}
characters.quads = {}
characters.projImg = nil
characters.projQuads = {}
characters.projectiles = {}
characters.shootCooldown = 0
characters.pickupImg = nil
characters.pickupQuads = {}
characters.slashes = {}
characters.bombs = {}
characters.boomerangs = {}
characters.chargeTimer = 0
characters.wasCharging = false
characters.kirbyInhaleTimer = 0
characters.kirbyCopy = nil

characters.meleeHeroes = {
	simon = { reach = 3.2, color = {0.95, 0.78, 0.35}, style = "whip" },
	link = { reach = 2.0, color = {0.45, 0.95, 0.55}, style = "sword" },
	zelda2link = { reach = 2.1, color = {0.45, 0.95, 0.55}, style = "sword" },
	ryu = { reach = 1.9, color = {0.65, 0.85, 1.0}, style = "sword" },
	metaknight = { reach = 2.2, color = {1.0, 0.9, 0.3}, style = "sword" },
	fighter = { reach = 2.0, color = {0.4, 0.95, 1.0}, style = "sword" },
	littlemac = { reach = 1.5, color = {0.3, 0.95, 0.4}, style = "punch" },
	leonardo = { reach = 2.0, color = {0.3, 0.7, 1.0}, style = "sword" },
	raphael = { reach = 1.7, color = {1.0, 0.3, 0.3}, style = "sword" },
	michelangelo = { reach = 2.1, color = {1.0, 0.65, 0.2}, style = "whip" },
	donatello = { reach = 2.4, color = {0.75, 0.45, 1.0}, style = "whip" },
	rygar = { reach = 2.6, color = {1.0, 0.75, 0.25}, style = "whip" },
	iceclimber = { reach = 1.8, color = {0.6, 0.9, 1.0}, style = "punch" },
	shrek = { reach = 1.7, color = {0.5, 0.9, 0.3}, style = "punch" }
}
characters.pickupMap = {
	bill = 1, lance = 1,
	simon = 2, alucard = 2, sypha = 2, grant = 2, rygar = 2,
	megaman = 3, protoman = 3, bass = 3, roll = 3, samus = 3, sophia = 3, vicviper = 3, twinbee = 3,
	link = 4, zelda2link = 4, pit = 4, blackmage = 4, fighter = 4,
	ryu = 5, leonardo = 5, raphael = 5, michelangelo = 5, donatello = 5,
	kirby = 6, metaknight = 6, rainbowdash = 6,
	sonic = 7, darkwing = 7, scrooge = 7, chip = 7, dale = 7,
	littlemac = 8, mikejones = 8, iceclimber = 8, shrek = 8
}

characters.specialCooldown = 0
characters.musicSources = {}
characters.sfxSources = {}
characters.currentMusicName = nil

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
					characters.profiles[id] = { portalGun = false, music = nil, sfx = "gun", speedMul = 1.05, jumpMul = 1.02, gravMul = 1.0, airJumps = 0, proj = 1, rate = 0.18 }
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

	local pkpath = "graphics/characters/pickups.png"
	if love.filesystem.getInfo(pkpath) then
		characters.pickupImg = love.graphics.newImage(pkpath)
		characters.pickupImg:setFilter("nearest", "nearest")
		local pkw, pkh = characters.pickupImg:getDimensions()
		for f = 1, math.floor(pkw / 16) do
			characters.pickupQuads[f] = love.graphics.newQuad((f - 1) * 16, 0, 16, 16, pkw, pkh)
		end
	end

	for _, sname in ipairs({"gun", "buster", "laser", "slash", "magic"}) do
		local spath = "sounds/chars/sfx_" .. sname .. ".ogg"
		if love.filesystem.getInfo(spath) then
			characters.sfxSources[sname] = love.audio.newSource(spath, "static")
		end
	end

	if love.filesystem.getInfo("character.txt") then
		local saved = love.filesystem.read("character.txt")
		if saved then
			saved = saved:gsub("%s+", "")
			characters.set(saved, true)
		end
	end
end

function characters.save()
	love.filesystem.write("character.txt", characters.current())
end

function characters.current()
	return characterlist[characteri] or "mario"
end

function characters.getProfile(id)
	return characters.profiles[id or characters.current()] or characters.profiles.mario
end

function characters.getStat(key)
	local p = characters.getProfile()
	return p[key]
end

function characters.hasPortalGun()
	local p = characters.getProfile()
	return p.portalGun == true
end

function characters.isCustom()
	return characters.current() ~= "mario" and characters.sheets[characters.current()] ~= nil
end

function characters.playSfx(name)
	if not soundenabled or not name then return end
	local src = characters.sfxSources[name]
	if src then
		src:stop()
		src:play()
	elseif fireballsound then
		playsound(fireballsound)
	end
end

function characters.stopTheme()
	if characters.currentMusicName and characters.musicSources[characters.currentMusicName] then
		characters.musicSources[characters.currentMusicName]:stop()
	end
	characters.currentMusicName = nil
end

function characters.hasTheme()
	local p = characters.getProfile()
	return p.music ~= nil and love.filesystem.getInfo("sounds/chars/" .. p.music .. ".ogg") ~= nil
end

function characters.playTheme()
	local p = characters.getProfile()
	if not p.music or not soundenabled then return false end
	local path = "sounds/chars/" .. p.music .. ".ogg"
	if not love.filesystem.getInfo(path) then return false end

	if characters.currentMusicName and characters.currentMusicName ~= p.music then
		characters.stopTheme()
	end

	if not characters.musicSources[p.music] then
		local ok, src = pcall(love.audio.newSource, path, "stream")
		if ok and src then
			src:setLooping(true)
			characters.musicSources[p.music] = src
		end
	end

	local src = characters.musicSources[p.music]
	if src then
		characters.currentMusicName = p.music
		if not src:isPlaying() then
			src:play()
		end
		return true
	end
	return false
end

function characters.syncMusicOnSwitch()
	if gamestate ~= "game" or pausemenuopen then return end
	local p1 = objects and objects["player"] and objects["player"][1]
	if p1 and p1.starred then return end

	-- Clear active portals if switching away from a Portal Gun hero
	if not characters.hasPortalGun() and objects and objects["player"] then
		for _, pl in pairs(objects["player"]) do
			if pl and pl.removeportals then
				pl:removeportals()
			end
		end
	end

	characters.stopTheme()
	if stopmusic then
		pcall(stopmusic)
	end
	if playmusic then
		pcall(playmusic)
	end
	if touchcontrols and touchcontrols.updateLayout then
		touchcontrols.updateLayout()
	end
end

function characters.set(id, silent)
	for idx, cid in ipairs(characterlist) do
		if cid == id then
			characteri = idx
			characters.save()
			if not silent then
				characters.syncMusicOnSwitch()
			end
			return true
		end
	end
	return false
end

function characters.cycle(dir)
	characteri = characteri + (dir or 1)
	if characteri > #characterlist then
		characteri = 1
	elseif characteri < 1 then
		characteri = #characterlist
	end
	characters.save()
	characters.syncMusicOnSwitch()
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

	if characters.current() == "megaman" and characters.chargeTimer > 0.25 then
		local pulse = 0.5 + 0.5 * math.sin(love.timer.getTime() * 24)
		if characters.chargeTimer >= 0.75 then
			love.graphics.setColor(0.3, 0.95, 1.0, 0.45 + 0.35 * pulse)
		else
			love.graphics.setColor(0.2, 0.6, 1.0, 0.35)
		end
		love.graphics.circle("fill", px, py - 12 * scale, (11 + 3 * pulse) * scale)
	end
	love.graphics.setColor(1, 1, 1)
	love.graphics.draw(img, quads[frame], px, py, v.rotation or 0, sx, sy, 24, 48)
	return true
end

local function spawnProj(x, y, angle, speed, frame, spin, life, pierce, wave, big)
	table.insert(characters.projectiles, {
		x = x,
		y = y,
		vx = -math.sin(angle) * speed,
		vy = -math.cos(angle) * speed,
		frame = frame,
		rot = 0,
		spin = spin or 0,
		life = life or 1.6,
		pierce = pierce or false,
		wave = wave or false,
		big = big or false,
		hit = {}
	})
end

function characters.shoot(player)
	if not player or player.dead or not player.controlsenabled then return end
	if characters.shootCooldown > 0 then return end

	local p = characters.getProfile()
	local angle = player.pointingangle or (-math.pi / 2)
	local spawnX = player.x + player.width / 2
	local spawnY = player.y + player.height * 0.45
	local tier = player.size or 1
	local speed = p.shortRange and 22 or 26
	local life = p.shortRange and 0.45 or 1.6

	characters.shootCooldown = p.rate or 0.18

	-- Samus Morph Ball Bomb when ducking
	if p.morphBall and player.ducking then
		if #characters.bombs < 3 then
			table.insert(characters.bombs, { x = spawnX, y = player.y + player.height - 0.35, timer = 0.7 })
			characters.playSfx("buster")
		end
		return
	end

	-- Kirby Copy Ability or Inhale
	if p.inhale then
		if characters.kirbyCopy == "fire" then
			for _, off in ipairs({-0.18, 0, 0.18}) do
				spawnProj(spawnX, spawnY, angle + off, 24, 2, 12, 0.9, false, false, true)
			end
			characters.playSfx("magic")
		elseif characters.kirbyCopy == "shell" then
			spawnProj(spawnX, spawnY, angle, 28, 12, 20, 1.5, true, false, true)
			characters.playSfx("gun")
		elseif characters.kirbyCopy == "star" then
			spawnProj(spawnX, spawnY, angle, 26, 12, 16, 1.6, true, false, true)
			characters.kirbyCopy = nil
			characters.playSfx("magic")
		else
			characters.kirbyInhaleTimer = 0.35
			characters.playSfx("magic")
		end
		return
	end

	local m = characters.meleeHeroes[characters.current()]
	if m then
		local dir = (math.sin(angle) <= 0) and 1 or -1
		local reach = m.reach
		local col = m.color
		if p.whipLadder then
			if tier == 2 then reach = 3.8; col = {1.0, 0.85, 0.2}
			elseif tier >= 3 then reach = 4.4; col = {1.0, 0.35, 0.1} end
		end
		table.insert(characters.slashes, {
			x = spawnX, y = spawnY, dir = dir, reach = reach,
			color = col, style = m.style, life = 0.16, maxLife = 0.16, hit = {}
		})
		if tier >= 2 and not p.whipLadder then
			spawnProj(spawnX, spawnY, angle, speed, p.proj or 7, p.spin or 10, life)
		elseif p.whipLadder and tier >= 3 then
			spawnProj(spawnX, spawnY, angle, 22, 2, 10, 0.7)
		end
		characters.playSfx(p.sfx or "slash")
		return
	end

	if p.contra then
		if tier >= 3 then
			-- Contra Laser (piercing beam!)
			spawnProj(spawnX, spawnY, angle, 34, 10, 0, 1.4, true, false, true)
			characters.playSfx("laser")
		elseif tier >= 2 then
			for _, off in ipairs({-0.22, 0, 0.22}) do
				spawnProj(spawnX, spawnY, angle + off, speed, 2, 0, life)
			end
			characters.playSfx("gun")
		else
			spawnProj(spawnX, spawnY, angle, speed, p.proj or 1, 0, life)
			characters.playSfx("gun")
		end
		return
	end

	if p.tank then
		characters.specialCooldown = 0.55
		for _, off in ipairs({-0.30, -0.10, 0.10, 0.30}) do
			spawnProj(spawnX, spawnY, angle + off, 26, 11, 0, 1.5, false, false, true)
		end
		characters.playSfx("laser")
		return
	end

	if p.ship then
		characters.specialCooldown = 0.45
		for _, off in ipairs({-0.25, 0, 0.25}) do
			spawnProj(spawnX, spawnY, angle + off, 32, 10, 0, 1.5, true, false, false)
		end
		characters.playSfx("laser")
		return
	end

	if p.tornado then
		characters.specialCooldown = 0.60
		local dir = (math.sin(angle) <= 0) and 1 or -1
		table.insert(characters.slashes, {
			x = spawnX, y = spawnY, dir = dir, reach = 2.8,
			color = {1.0, 0.9, 0.3}, style = "whip", life = 0.25, maxLife = 0.25, hit = {}
		})
		spawnProj(spawnX, spawnY, angle, 24, 7, 24, 1.2, true, false, true)
		characters.playSfx("slash")
		return
	end

	if p.starPunch then
		characters.specialCooldown = 0.55
		local dir = (math.sin(angle) <= 0) and 1 or -1
		player.speedx = dir * 14
		spawnProj(spawnX, spawnY, angle, 26, 12, 18, 0.7, true, false, true)
		characters.playSfx("slash")
		return
	end

	if p.morphBall then
		-- Samus Beam Ladder: Short -> Long -> Wave (passes through walls)
		local wave = (tier >= 3)
		local beamLife = (tier == 1) and 0.45 or 1.6
		spawnProj(spawnX, spawnY, angle, 27, 6, 0, beamLife, wave, wave, tier >= 3)
		characters.playSfx("laser")
		return
	end
	elseif p.spread or tier >= 3 then
		-- Power-up / magic spread
		local count = (tier >= 2) and 3 or 1
		if count == 3 then
			for _, off in ipairs({-0.18, 0, 0.18}) do
				spawnProj(spawnX, spawnY, angle + off, speed, p.proj or 5, p.spin or 0, life)
			end
		else
			spawnProj(spawnX, spawnY, angle, speed, p.proj or 5, p.spin or 0, life)
		end
	elseif tier >= 2 then
		-- Twin shot when Mushroom powered up
		spawnProj(spawnX, spawnY - 0.18, angle, speed, p.proj or 5, p.spin or 0, life)
		spawnProj(spawnX, spawnY + 0.18, angle, speed, p.proj or 5, p.spin or 0, life)
	else
		spawnProj(spawnX, spawnY, angle, speed, p.proj or 5, p.spin or 0, life)
	end

	characters.playSfx(p.sfx)
end

function characters.special(player)
	if not player or player.dead or not player.controlsenabled then return end
	if characters.specialCooldown > 0 then return end
	local p = characters.getProfile()
	local angle = player.pointingangle or (-math.pi / 2)
	local spawnX = player.x + player.width / 2
	local spawnY = player.y + player.height * 0.45

	if p.morphBall then
		characters.specialCooldown = 0.35
		table.insert(characters.bombs, { x = spawnX, y = player.y + player.height - 0.35, timer = 0.7 })
		characters.playSfx("buster")
		return
	end

	if p.boomerang or p.whipLadder then
		characters.specialCooldown = 0.55
		local dir = (math.sin(angle) <= 0) and 1 or -1
		table.insert(characters.boomerangs, {
			x = spawnX, y = spawnY,
			vx = -math.sin(angle) * 20, vy = -math.cos(angle) * 20,
			t = 0, frame = p.whipLadder and 4 or 3, rot = 0, dir = dir
		})
		characters.playSfx("slash")
		return
	end

	if p.inhale then
		characters.specialCooldown = 0.4
		characters.kirbyInhaleTimer = 0.4
		characters.playSfx("magic")
		return
	end

	if p.chargeShot then
		characters.specialCooldown = 0.65
		spawnProj(spawnX, spawnY, angle, 30, 5, 0, 1.6, true, false, true)
		characters.playSfx("laser")
		return
	end

	characters.specialCooldown = 0.75
	for _, off in ipairs({-0.45, -0.22, 0, 0.22, 0.45}) do
		spawnProj(spawnX, spawnY, angle + off, 28, p.proj or 2, p.spin or 12, 1.4)
	end
	characters.playSfx(p.sfx or "magic")
end

local enemyTables = {"goomba", "koopa", "plant", "cheep", "squid", "hammerbro", "lakito", "bulletbill", "flyingfish", "bowser"}

function characters.update(dt)
	if characters.shootCooldown > 0 then
		characters.shootCooldown = math.max(0, characters.shootCooldown - dt)
	end
	if characters.specialCooldown > 0 then
		characters.specialCooldown = math.max(0, characters.specialCooldown - dt)
	end

	-- Rapid fire when holding ATK (or RUN for non-portal characters)
	if gamestate == "game" and not pausemenuopen and not editormode then
		local p = objects and objects["player"] and objects["player"][1]
		if p then
			local prof = characters.getProfile()
			local wantFire = false
			if touchcontrols and touchcontrols.enabled then
				if touchcontrols.isDown("atk") then
					wantFire = true
				elseif not characters.hasPortalGun() and touchcontrols.isDown("run") then
					wantFire = true
				end
			elseif not characters.hasPortalGun() and runkey(1) then
				wantFire = true
			end

			if prof.chargeShot then
				if wantFire then
					characters.chargeTimer = characters.chargeTimer + dt
					characters.wasCharging = true
				elseif characters.wasCharging then
					if characters.chargeTimer >= 0.75 then
						local angle = p.pointingangle or (-math.pi / 2)
						spawnProj(p.x + p.width/2, p.y + p.height*0.45, angle, 30, 5, 0, 1.6, true, false, true)
						characters.playSfx("laser")
					else
						characters.shoot(p)
					end
					characters.chargeTimer = 0
					characters.wasCharging = false
				end
			elseif wantFire and characters.shootCooldown <= 0 then
				characters.shoot(p)
			end

			-- Kirby inhale suction
			if characters.kirbyInhaleTimer > 0 then
				characters.kirbyInhaleTimer = math.max(0, characters.kirbyInhaleTimer - dt)
				local facing = (math.sin(p.pointingangle or (-math.pi/2)) <= 0) and 1 or -1
				local kx, ky = p.x + p.width / 2, p.y + p.height / 2
				if objects then
					for _, etype in ipairs(enemyTables) do
						if objects[etype] then
							for _, e in pairs(objects[etype]) do
								if e and not e.dead and e.x and e.y and e.width and e.height then
									local ex, ey = e.x + e.width / 2, e.y + e.height / 2
									local dx, dy = ex - kx, ey - ky
									if dx * facing >= -0.3 and math.abs(dx) < 4.5 and math.abs(dy) < 1.6 then
										e.x = e.x - facing * 8 * dt
										if math.abs(dx) < 0.8 then
											if e.shotted then e:shotted(facing > 0 and "right" or "left") end
											if etype == "koopa" then characters.kirbyCopy = "shell"
											elseif etype == "bowser" or etype == "upfire" then characters.kirbyCopy = "fire"
											else characters.kirbyCopy = "star" end
											characters.kirbyInhaleTimer = 0
											break
										end
									end
								end
							end
						end
					end
				end
			end
		end
	end

	-- Samus Morph Ball Bombs
	for i = #characters.bombs, 1, -1 do
		local b = characters.bombs[i]
		b.timer = b.timer - dt
		if b.timer <= 0 then
			if objects then
				for _, etype in ipairs(enemyTables) do
					if objects[etype] then
						for _, e in pairs(objects[etype]) do
							if e and not e.dead and e.x and e.y then
								if math.abs(e.x - b.x) < 2.4 and math.abs(e.y - b.y) < 2.4 and e.shotted then
									e:shotted("right")
									if addpoints then addpoints(200, e.x, e.y) end
								end
							end
						end
					end
				end
			end
			characters.playSfx("gun")
			table.remove(characters.bombs, i)
		end
	end

	-- Link / Simon Boomerangs
	for i = #characters.boomerangs, 1, -1 do
		local bm = characters.boomerangs[i]
		bm.t = bm.t + dt
		bm.rot = bm.rot + 18 * dt
		local p1 = objects and objects["player"] and objects["player"][1]
		if bm.t > 0.42 and p1 then
			local dx = (p1.x + p1.width/2) - bm.x
			local dy = (p1.y + p1.height/2) - bm.y
			local d = math.sqrt(dx*dx + dy*dy)
			if d < 0.7 or bm.t > 1.8 then
				table.remove(characters.boomerangs, i)
				bm = nil
			else
				bm.x = bm.x + (dx / d) * 22 * dt
				bm.y = bm.y + (dy / d) * 22 * dt
			end
		else
			bm.x = bm.x + bm.vx * dt
			bm.y = bm.y + bm.vy * dt
		end
		if bm and objects then
			for _, etype in ipairs(enemyTables) do
				if objects[etype] then
					for _, e in pairs(objects[etype]) do
						if e and not e.dead and e.x and e.y and e.width and e.height then
							if bm.x >= e.x - 0.4 and bm.x <= e.x + e.width + 0.4 and bm.y >= e.y - 0.4 and bm.y <= e.y + e.height + 0.4 then
								if e.shotted then
									e:shotted(bm.vx >= 0 and "right" or "left")
									if addpoints then addpoints(100, e.x, e.y) end
								end
							end
						end
					end
				end
			end
		end
	end

	for i = #characters.slashes, 1, -1 do
		local sl = characters.slashes[i]
		sl.life = sl.life - dt
		local p1 = objects and objects["player"] and objects["player"][1]
		if p1 then
			sl.x = p1.x + p1.width / 2
			sl.y = p1.y + p1.height * 0.45
		end
		local x0 = sl.dir > 0 and sl.x or (sl.x - sl.reach)
		local x1 = sl.dir > 0 and (sl.x + sl.reach) or sl.x
		if objects then
			for _, etype in ipairs(enemyTables) do
				if objects[etype] then
					for _, e in pairs(objects[etype]) do
						if e and not e.dead and not sl.hit[e] and e.x and e.y and e.width and e.height then
							if e.x + e.width >= x0 and e.x <= x1 and e.y + e.height >= sl.y - 0.8 and e.y <= sl.y + 0.8 then
								if e.shotted then
									e:shotted(sl.dir > 0 and "right" or "left")
									sl.hit[e] = true
									if addpoints then addpoints(100, e.x + e.width / 2, e.y) end
								end
							end
						end
					end
				end
			end
		end
		if sl.life <= 0 then
			table.remove(characters.slashes, i)
		end
	end

	for i = #characters.projectiles, 1, -1 do
		local pr = characters.projectiles[i]
		pr.x = pr.x + pr.vx * dt
		pr.y = pr.y + pr.vy * dt
		pr.rot = pr.rot + pr.spin * dt
		pr.life = pr.life - dt

		local remove = pr.life <= 0

		if not remove and not pr.wave and map then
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
							if not pr.hit[e] and pr.x >= e.x - 0.35 and pr.x <= e.x + e.width + 0.35 and pr.y >= e.y - 0.35 and pr.y <= e.y + e.height + 0.35 then
								if e.shotted then
									local dir = pr.vx >= 0 and "right" or "left"
									e:shotted(dir)
									if addpoints then
										addpoints(100, e.x + e.width / 2, e.y)
									end
									pr.hit[e] = true
									if not pr.pierce then remove = true; break end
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
	for _, b in ipairs(characters.bombs) do
		local px = math.floor((b.x - xscroll) * 16 * scale)
		local py = math.floor(b.y * 16 * scale)
		love.graphics.setColor(1, b.timer < 0.25 and 0.2 or 0.7, 0.1, 1)
		love.graphics.circle("fill", px, py, 4 * scale)
		love.graphics.setColor(1, 1, 1, 0.9)
		love.graphics.circle("line", px, py, 4 * scale)
	end
	for _, bm in ipairs(characters.boomerangs) do
		local q = characters.projQuads[bm.frame] or characters.projQuads[3]
		if q and characters.projImg then
			love.graphics.setColor(1, 1, 1)
			love.graphics.draw(characters.projImg, q, math.floor((bm.x - xscroll)*16*scale), math.floor(bm.y*16*scale), bm.rot, scale, scale, 8, 8)
		end
	end
	if characters.kirbyInhaleTimer > 0 and objects and objects["player"] and objects["player"][1] then
		local p1 = objects["player"][1]
		local facing = (math.sin(p1.pointingangle or (-math.pi/2)) <= 0) and 1 or -1
		local px = math.floor((p1.x + p1.width/2 - xscroll) * 16 * scale)
		local py = math.floor((p1.y + p1.height/2) * 16 * scale)
		love.graphics.setColor(1, 0.7, 0.9, 0.35)
		love.graphics.arc("fill", px, py, 56 * scale, facing > 0 and -0.45 or (math.pi - 0.45), facing > 0 and 0.45 or (math.pi + 0.45))
	end
	for _, sl in ipairs(characters.slashes) do
		local px = math.floor((sl.x - xscroll) * 16 * scale)
		local py = math.floor(sl.y * 16 * scale)
		local len = sl.reach * 16 * scale
		love.graphics.setColor(sl.color[1], sl.color[2], sl.color[3], 0.9)
		if sl.style == "whip" then
			love.graphics.setLineWidth(math.max(2, 3 * scale))
			love.graphics.line(px, py, px + sl.dir * len, py)
			love.graphics.circle("fill", px + sl.dir * len, py, 3 * scale)
		elseif sl.style == "punch" then
			love.graphics.circle("fill", px + sl.dir * len * 0.65, py, 5 * scale)
		else
			love.graphics.arc("fill", px, py, len * 0.85, sl.dir > 0 and -0.8 or (math.pi - 0.8), sl.dir > 0 and 0.8 or (math.pi + 0.8))
		end
	end
	if not characters.projImg then return end
	love.graphics.setColor(1, 1, 1)
	for _, pr in ipairs(characters.projectiles) do
		local q = characters.projQuads[pr.frame] or characters.projQuads[1]
		if q then
			local px = math.floor((pr.x - xscroll) * 16 * scale)
			local py = math.floor(pr.y * 16 * scale)
			local ps = pr.big and (scale * 1.6) or scale
			love.graphics.draw(characters.projImg, q, px, py, pr.rot, ps, ps, 8, 8)
		end
	end
end

function characters.drawPickup(j, v)
	if not characters.isCustom() or not characters.pickupImg then return false end
	if j ~= "mushroom" and j ~= "flower" then return false end
	local idx = characters.pickupMap[characters.current()] or 1
	local q = characters.pickupQuads[idx]
	if not q then return false end
	love.graphics.setColor(1, 1, 1)
	local px = math.floor(((v.x - xscroll) * 16 + (v.offsetX or 0)) * scale)
	local py = math.floor((v.y * 16 - (v.offsetY or 0)) * scale)
	love.graphics.draw(characters.pickupImg, q, px, py, 0, scale, scale, v.quadcenterX or 0, v.quadcenterY or 0)
	return true
end

function love.conf(t)
	t.author = "Maurice"
	t.identity = "mari0"
	t.console = false
	--t.screen = false
	t.modules.physics = false
	t.version = "11.5"
	if love._os == "Android" then
		t.window.fullscreen = true
		t.window.usedpiscale = false
		t.window.resizable = true
	end
end
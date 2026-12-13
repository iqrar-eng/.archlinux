-- https://yazi-rs.github.io/docs/dds#session.lua
require("session"):setup({
	sync_yanked = true,
})

require("relative-motions"):setup({ show_numbers = "relative", show_motion = true, enter_mode = "first" })
require("gvfs"):setup()

local sub = ps.sub
if os.getenv("SESSION_AUTOSAVE") ~= "1" then
	ps.sub = function() end
end
require("autosave"):setup()
ps.sub = sub

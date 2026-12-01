local module = require("@luauforge/bundled/dKI")

local module2 = require("@luauforge/bundled/dKJ")

return {
	key = "ExperienceSongsKey",
	reducer = function(options, p2)
		local joined = options or {}
		assert(joined, "")

		if p2 and p2.type == module2.name then
			joined = module.Dictionary.join(joined, p2.experienceSongs)
		end

		return joined
	end
}

require("@luauforge/bundled/dFR")
local module = require("@luauforge/bundled/dFT")
local useSelector = require("@luauforge/bundled/dFW").Hooks.RoactRodux.useSelector
local useSongAlbumArt = require("@luauforge/bundled/dFX").useSongAlbumArt

local module2 = require("@luauforge/bundled/dFY")

return function(p2)
	local v5 = useSongAlbumArt(p2)

	return {
		song = useSelector(function(p3)
			return p3.Personalization[module.key][p2]
		end, module2.shallowEqual),
		thumbnail = v5.value
	}
end

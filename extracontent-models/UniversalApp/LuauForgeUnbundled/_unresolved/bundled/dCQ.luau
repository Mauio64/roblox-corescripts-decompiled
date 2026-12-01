require("@luauforge/bundled/dCM")
local module = require("@luauforge/bundled/dCO")
local useSelector = require("@luauforge/bundled/dCR").Hooks.RoactRodux.useSelector
local useSongAlbumArt = require("@luauforge/bundled/dCS").useSongAlbumArt

local module2 = require("@luauforge/bundled/dCT")

return function(p2)
	local v5 = useSongAlbumArt(p2)

	return {
		song = useSelector(function(p3)
			return p3.Personalization[module.key][p2]
		end, module2.shallowEqual),
		thumbnail = v5.value
	}
end

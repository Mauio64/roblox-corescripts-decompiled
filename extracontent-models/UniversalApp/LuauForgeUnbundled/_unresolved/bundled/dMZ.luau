local module = require("@luauforge/bundled/dNa")

local module2 = require("@luauforge/bundled/dNb")
local useDispatch = module2.Hooks.RoactRodux.useDispatch
local useSelector = module2.Hooks.RoactRodux.useSelector
local useRoactService = require("@luauforge/bundled/dNc").useRoactService

local roactNetworking = require("@luauforge/bundled/dNd").RoactNetworking

local module3 = require("@luauforge/bundled/dNe")
local module4 = require("@luauforge/bundled/dMQ")

require("@luauforge/bundled/dNm")

return function(p2)
	local v5 = useDispatch()
	local v6 = useRoactService(roactNetworking)

	local v7 = useSelector(function(p3)
		return p2 and module3.GetFetchingStatus(p3, p2) or nil
	end)

	local v8 = useSelector(function(p3)
		return p2 and p3.Personalization[module4.key][p2] or {}
	end)

	local v9 = module.useCallback(function()
		if p2 then
			v5(module3.Fetch(v6, p2))
		end
	end, { v5, v6, p2 })

	module.useEffect(function()
		v9()
	end, { v9 })

	return { artistSongIds = v8, fetchStatus = v7, refetchArtistSongs = v9 }
end

local module = require("@luauforge/deferred/eCN")
local createDataCache = module.createDataCache
local createDataResolver = module.createDataResolver

local module2 = require("@luauforge/deferred/eDk")
require("@luauforge/deferred/eCL")

local function createCollegeCopyStore()
	local dataResolver = createDataResolver({
		cache = createDataCache(1e999, 1e999),
		supportsMultiGet = false,
		replaceItems = true,
		requestTimeoutSec = 3,
		ignoreResponsesAfterTimeout = true,
		fetchFn = function(p2, p3)
			return module2():andThen(function(p4)
				return { isCollegeCopy = p4 }
			end)
		end,
		queueProcessDelaySec = 0
	})

	return {
		getCollegeCopy = function(p2)
			return dataResolver.getAndFetchItem(p2)
		end,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createCollegeCopyStore

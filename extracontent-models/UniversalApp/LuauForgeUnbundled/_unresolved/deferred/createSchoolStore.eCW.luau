local module = require("@luauforge/deferred/eCN")
local createDataCache = module.createDataCache
local createDataResolver = module.createDataResolver

local module2 = require("@luauforge/deferred/eCX")
local module3 = require("@luauforge/deferred/eCK")
require("@luauforge/deferred/eCL")

local function createSchoolStore()
	local dataCache = createDataCache()
	local dataResolver = createDataResolver({
		cache = dataCache,
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(p2, p3)
			return module2():andThen(function(p4)
				if p4 == nil or p4.status ~= module3.SchoolStatus.Locked then
					return { school = p4 }
				end

				return { school = p4, isLocked = true }
			end)
		end,
		queueProcessDelaySec = 0
	})

	local function getVerifiedSchoolResult(p2)
		return (dataResolver.getAndFetchItem(p2))
	end

	return {
		getVerifiedSchool = getVerifiedSchoolResult,
		updateVerifiedSchool = function(p2, p3)
			dataCache.replaceItem(p2, { school = p3 })
		end,
		refresh = function(p2)
			dataResolver.fetchItem(p2)
		end,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createSchoolStore

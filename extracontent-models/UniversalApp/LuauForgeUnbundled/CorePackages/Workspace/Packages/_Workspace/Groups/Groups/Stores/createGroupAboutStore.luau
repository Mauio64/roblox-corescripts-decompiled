local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/DataHydration")
local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/HttpClient")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/UrlBuilder").UrlBuilder

local function createGroupAboutStore(p2)
	local network = if p2 then p2.network else nil
	local v5 = urlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")

	local dataCache = DataHydration.createDataCache()
	local dataResolver = DataHydration.createDataResolver({
		cache = dataCache,
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(p3, p4)
			return HttpClient.asPromise(HttpClient.fetch({
				method = "POST",
				url = v5(),
				analyticsKey = "profilePlatform.getCommunityAbout",
				body = {
					profileId = tonumber(p3),
					profileType = "Community",
					components = {
						{ component = "About" }
					}
				},
				network = network,
				decode = function(p5)
					if type(p5) ~= "table" then
						error("Profile Platform's About response isn't a JSON object")
					end

					local components = p5.components

					if components and components.About then
						return components.About
					end

					return {}
				end
			}))
		end
	})

	return {
		getAbout = function(p3)
			return (dataResolver.getCachedItem(p3))
		end,
		fetchAbout = function(p3, p4)
			if p4 then
				return (dataResolver.refetchItem(p3))
			end

			return (dataResolver.getAndFetchItem(p3))
		end,
		isFetching = dataResolver.isRequestInQueueOrInFlight,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createGroupAboutStore

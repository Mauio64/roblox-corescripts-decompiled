local parent = script:FindFirstAncestor("Groups").Parent

local DataHydration = require(parent.DataHydration)
local HttpClient = require(parent.HttpClient)
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local function createGroupAboutStore(p)
	local network

	if p then
		network = p.network
	else
		network = nil
	end

	local v = urlBuilder.fromString("apis:profile-platform-api/v1/profiles/get")

	local dataCache = DataHydration.createDataCache()
	local dataResolver = DataHydration.createDataResolver({
		cache = dataCache,
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(p2: string, _)
			return HttpClient.asPromise(HttpClient.fetch({
				method = "POST",
				url = v(),
				analyticsKey = "profilePlatform.getCommunityAbout",
				body = {
					profileId = tonumber(p2),
					profileType = "Community",
					components = {
						{ component = "About" }
					}
				},
				network = network,
				decode = function(p3)
					if type(p3) ~= "table" then
						error("Profile Platform's About response isn't a JSON object")
					end

					local components = p3.components

					if components and components.About then
						return components.About
					end

					return {}
				end
			}))
		end
	})

	return {
		getAbout = function(p2: string)
			return (dataResolver.getCachedItem(p2))
		end,
		fetchAbout = function(p2: string, flag: boolean?)
			if flag then
				return (dataResolver.refetchItem(p2))
			end

			return (dataResolver.getAndFetchItem(p2))
		end,
		isFetching = dataResolver.isRequestInQueueOrInFlight,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createGroupAboutStore

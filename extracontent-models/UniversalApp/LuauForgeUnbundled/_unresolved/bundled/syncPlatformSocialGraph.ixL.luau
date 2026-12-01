local MessageBusService = game:GetService("MessageBusService")
local HttpService = game:GetService("HttpService")

local urlBuilder = require("@luauforge/bundled/ixM").UrlBuilder
local urlBase = require("@luauforge/bundled/ixM").UrlBase
local module = require("@luauforge/bundled/ixN")

local module2 = require("@luauforge/bundled/ixO")
local friendsRecommendationsStore = module2.FriendsRecommendationsStore
local dataSource = module2.Enums.DataSource

local defineFastInt = game:DefineFastInt("SocialGraphSyncRequestRetryCount", 1)

local v5 = urlBuilder.new({
	base = urlBase.APIS,
	path = "platform-social-graph-sync-gateway/v1/start-sync"
})

local function getHeaders()
	return module.new(function(callback, p2)
		MessageBusService:MakeRequest(
			"CredentialsProtocol",
			"getHeaders",
			{ ["url"] = v5(), method = "POST" },
			function(p3)
				callback(p3)
			end,
			{}
		)
	end)
end

local function syncPlatformSocialGraph(p2, callback, p3)
	return module.new(function(callback2, p4)
		MessageBusService:MakeRequest(
			"CredentialsProtocol",
			"getHeaders",
			{ ["url"] = v5(), method = "POST" },
			function(p5)
				callback2(p5)
			end,
			{}
		)
	end):andThen(function(p4)
		if p4 == nil or not p4.success then
			warn("credential headers error")
			return
		end

		local v6 = {
			headers = p4.headers or {},
			postBody = HttpService:JSONEncode({}),
			maxRetryCount = defineFastInt
		}

		return callback(v5(), "POST", v6):andThen(function(p5)
			friendsRecommendationsStore.get().refreshFriendsRecommendations(dataSource.HomepageFriendsCarousel)
		end, function(p5)
			warn("platform social graph sync request failed")
			p3.Diag:reportCounter("TriggerPlatformSocialGraphSyncFailed", 1)
			return module.resolve()
		end)
	end)
end

return syncPlatformSocialGraph

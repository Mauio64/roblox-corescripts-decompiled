local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SduiSharedUtilities")
local sduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local friendRecommendations = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration/FriendsRecommendations").FriendRecommendations
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UrlBuilder").UrlBuilder
local url = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/Http").Url

local getSeededPymkConfigKey = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/SeededPymk/getSeededPymkConfigKey")

local v5 = urlBuilder.new({
	base = url.APIS_URL,
	path = "friend-recommendations/v1/seeded-recommendations",
	query = { seedUserId = "{seedUserId}" }
})

local function fetchSeededPymkPage(p2, p3, p4)
	local v6 = getSeededPymkConfigKey(p2, p3)

	local seeded_recommendations_page = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ServiceContractsProto").apppageplatform.friendrecommendations.seeded_recommendations_page

	local loadTimer = sduiLoadTimer.createLoadTimer("SeededPymk")

	return getSduiApiStore().fetchIfNeeded({
		responseType = sduiResponseType.ProtobufJson,
		url = v5({ seedUserId = p3 }),
		surfaceKey = p4,
		configKey = v6,
		loadTimer = loadTimer,
		apiProto = seeded_recommendations_page.SeededRecommendationsResponse,
		allowNoConfigsBuilt = true,
		clearOnEmptyResponse = true,
		replaceOnFetch = true,
		onSuccess = function(p5, p6)
			local store = friendRecommendations.getStore(v6)
			local hydration_data = if p6 then p6.hydration_data else nil
			local friend_recommendation = if hydration_data then hydration_data.friend_recommendation else nil
			store.replaceFriendRecommendations(not friend_recommendation and {} or friendRecommendations.mapFromProto(friend_recommendation))

			loadTimer.logRefreshComplete()
		end
	})
end

return fetchSeededPymkPage

local parent = script:FindFirstAncestor("ProfilePlatform").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiResponseType = SduiSharedUtilities.SduiResponseType
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local FriendsRecommendations = require(parent.DataHydration.FriendsRecommendations)
local FriendRecommendations = FriendsRecommendations.FriendRecommendations
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local Http = require(parent.Http)
local Url = Http.Url

local getSeededPymkConfigKey = require(script.Parent.getSeededPymkConfigKey)

local v = urlBuilder.new({
	base = Url.APIS_URL,
	path = "friend-recommendations/v1/seeded-recommendations",
	query = { seedUserId = "{seedUserId}" }
})

local function fetchSeededPymkPage(p: string, seedUserId: string, surfaceKey: string)
	local seededPymkConfigKey = getSeededPymkConfigKey(p, seedUserId)

	local ServiceContractsProto = require(parent.ServiceContractsProto)

	local seeded_recommendations_page = ServiceContractsProto.apppageplatform.friendrecommendations.seeded_recommendations_page

	local loadTimer = SduiLoadTimer.createLoadTimer("SeededPymk")

	return getSduiApiStore().fetchIfNeeded({
		responseType = SduiResponseType.ProtobufJson,
		url = v({ seedUserId = seedUserId }),
		surfaceKey = surfaceKey,
		configKey = seededPymkConfigKey,
		loadTimer = loadTimer,
		apiProto = seeded_recommendations_page.SeededRecommendationsResponse,
		allowNoConfigsBuilt = true,
		clearOnEmptyResponse = true,
		replaceOnFetch = true,
		onSuccess = function(_, p2)
			local store = FriendRecommendations.getStore(seededPymkConfigKey)
			local hydration_data

			if p2 then
				hydration_data = p2.hydration_data
			end

			local friend_recommendation

			if hydration_data then
				friend_recommendation = hydration_data.friend_recommendation
			end

			store.replaceFriendRecommendations(not friend_recommendation and {} or FriendRecommendations.mapFromProto(friend_recommendation))

			loadTimer.logRefreshComplete()
		end
	})
end

return fetchSeededPymkPage

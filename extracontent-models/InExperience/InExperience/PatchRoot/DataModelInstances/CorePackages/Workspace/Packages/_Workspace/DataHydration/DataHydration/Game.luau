local parent = script:FindFirstAncestor("DataHydration").Parent

local createGameInfoStore = require(script.GameInfo.createGameInfoStore)
local createFavoritesStore = require(script.Favorites.createFavoritesStore)
local createFollowingsStore = require(script.Followings.createFollowingsStore)
local createVotesStore = require(script.Votes.createVotesStore)
local createUserVoteFeedbackMetadataStore = require(script.Votes.createUserVoteFeedbackMetadataStore)
local createPlayabilityStore = require(script.Playability.createPlayabilityStore)
local createAgeRecommendationStore = require(script.AgeRecommendations.createAgeRecommendationStore)
local createGameMediaStore = require(script.GameMedia.createGameMediaStore)
local createGameIconStore = require(script.GameIcon.createGameIconStore)
local GameIconSize = require(script.GameIcon.GameIconSize)

local getFavoritesStore = require(script.Favorites.getFavoritesStore)
local getGameInfoStore = require(script.GameInfo.getGameInfoStore)
local getGameIconStore = require(script.GameIcon.getGameIconStore)
local getFollowingsStore = require(script.Followings.getFollowingsStore)
local getVotesStore = require(script.Votes.getVotesStore)
local getUserVoteFeedbackMetadataStore = require(script.Votes.getUserVoteFeedbackMetadataStore)

local getAgeRecommendationStore = require(script.AgeRecommendations.getAgeRecommendationStore)
local getPlayabilityStore = require(script.Playability.getPlayabilityStore)
local getGameMediaStore = require(script.GameMedia.getGameMediaStore)
local getConnectionsPlayedStore = require(script.ConnectionsPlayed.getConnectionsPlayedStore)
local createConnectionsPlayedStore = require(script.ConnectionsPlayed.createConnectionsPlayedStore)

local GamePass = require(script.GamePass)
local createGamePassStore = GamePass.createGamePassStore
local getGamePassStore = GamePass.getGamePassStore

local GameDeveloperProduct = require(script.GameDeveloperProduct)
local createGameDeveloperProductStore = GameDeveloperProduct.createGameDeveloperProductStore
local getGameDeveloperProductStore = GameDeveloperProduct.getGameDeveloperProductStore

local GameSubscription = require(script.GameSubscription)
local createGameSubscriptionStore = GameSubscription.createGameSubscriptionStore
local getGameSubscriptionStore = GameSubscription.getGameSubscriptionStore

require(script.Followings.FollowingsStoreTypes)
require(script.Votes.VotesStoreTypes)
local VotesUtils = require(script.Votes.VotesUtils)
require(script.Favorites.FavoritesStoreTypes)
require(script.AgeRecommendations.AgeRecommendationStoreTypes)
local AgeRecommendationUtils = require(script.AgeRecommendations.AgeRecommendationUtils)
require(script.GameInfo.GameInfoStoreTypes)
require(script.GameIcon.GameIconStoreTypes)
require(script.Playability.PlayabilityStoreTypes)
require(script.GameMedia.GameMediaStoreTypes)
require(script.Votes.UserVoteFeedbackMetadataStoreTypes)
require(script.GamePass.GamePassStoreTypes)
require(script.GameDeveloperProduct.GameDeveloperProductStoreTypes)
require(script.GameSubscription.GameSubscriptionStoreTypes)
require(script.GamePassVote.GamePassVoteStoreTypes)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppDataHydrationConnectionsPlayedStore = SharedFlags.FFlagLuaAppDataHydrationConnectionsPlayedStore
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiToggleGamePassVote = SharedFlags2.FFlagSduiToggleGamePassVote
local createGamePassVoteStore

if FFlagSduiToggleGamePassVote then
	createGamePassVoteStore = require(script.GamePassVote.createGamePassVoteStore)
end

local getGamePassVoteStore

if FFlagSduiToggleGamePassVote then
	getGamePassVoteStore = require(script.GamePassVote.getGamePassVoteStore)
end

if not FFlagLuaAppDataHydrationConnectionsPlayedStore then
	createConnectionsPlayedStore = nil
end

if not FFlagLuaAppDataHydrationConnectionsPlayedStore then
	getConnectionsPlayedStore = nil
end

return {
	createGamePassStore = createGamePassStore,
	getGamePassStore = getGamePassStore,
	createGamePassVoteStore = createGamePassVoteStore,
	getGamePassVoteStore = getGamePassVoteStore,
	createGameDeveloperProductStore = createGameDeveloperProductStore,
	getGameDeveloperProductStore = getGameDeveloperProductStore,
	createGameSubscriptionStore = createGameSubscriptionStore,
	getGameSubscriptionStore = getGameSubscriptionStore,
	createFavoritesStore = createFavoritesStore,
	createAgeRecommendationStore = createAgeRecommendationStore,
	createFollowingsStore = createFollowingsStore,
	createGameInfoStore = createGameInfoStore,
	createPlayabilityStore = createPlayabilityStore,
	createVotesStore = createVotesStore,
	createUserVoteFeedbackMetadataStore = createUserVoteFeedbackMetadataStore,
	createConnectionsPlayedStore = createConnectionsPlayedStore,
	getFavoritesStore = getFavoritesStore,
	getAgeRecommendationStore = getAgeRecommendationStore,
	getFollowingsStore = getFollowingsStore,
	getGameInfoStore = getGameInfoStore,
	getPlayabilityStore = getPlayabilityStore,
	getVotesStore = getVotesStore,
	getUserVoteFeedbackMetadataStore = getUserVoteFeedbackMetadataStore,
	VotesUtils = VotesUtils,
	AgeRecommendationUtils = AgeRecommendationUtils,
	getConnectionsPlayedStore = getConnectionsPlayedStore,
	createGameMediaStore = createGameMediaStore,
	getGameMediaStore = getGameMediaStore,
	createGameIconStore = createGameIconStore,
	getGameIconStore = getGameIconStore,
	GameIconSize = GameIconSize
}

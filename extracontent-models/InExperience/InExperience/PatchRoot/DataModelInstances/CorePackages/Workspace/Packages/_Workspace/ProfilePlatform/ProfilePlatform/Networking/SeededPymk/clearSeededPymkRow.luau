local parent = script:FindFirstAncestor("ProfilePlatform").Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local FriendsRecommendations = require(parent.DataHydration.FriendsRecommendations)
local FriendRecommendations = FriendsRecommendations.FriendRecommendations

local getSeededPymkConfigKey = require(script.Parent.getSeededPymkConfigKey)

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiReleaseSearchResultsPageState = SharedFlags.FFlagSduiReleaseSearchResultsPageState

local function clearSeededPymkRow(p: string, p2: string)
	local seededPymkConfigKey = getSeededPymkConfigKey(p, p2)
	FriendRecommendations.disposeStore(seededPymkConfigKey)

	if FFlagSduiReleaseSearchResultsPageState then
		getSduiApiStore().releaseConfigKey(seededPymkConfigKey)
	end
end

return clearSeededPymkRow

local getSduiApiStore = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SduiSharedUtilities").getSduiApiStore
local friendRecommendations = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration/FriendsRecommendations").FriendRecommendations

local getSeededPymkConfigKey = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/SeededPymk/getSeededPymkConfigKey")

local fFlagSduiReleaseSearchResultsPageState = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SharedFlags").FFlagSduiReleaseSearchResultsPageState

local function clearSeededPymkRow(p2, p3)
	local v5 = getSeededPymkConfigKey(p2, p3)
	friendRecommendations.disposeStore(v5)

	if fFlagSduiReleaseSearchResultsPageState then
		getSduiApiStore().releaseConfigKey(v5)
	end
end

return clearSeededPymkRow

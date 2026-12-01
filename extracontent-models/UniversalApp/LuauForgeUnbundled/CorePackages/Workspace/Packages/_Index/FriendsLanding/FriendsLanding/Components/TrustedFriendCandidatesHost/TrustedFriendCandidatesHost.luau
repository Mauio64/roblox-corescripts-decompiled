local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/AppCommonLib")
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Navigation").useNavigation
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppEnums").AppPage
local sources = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SocialLuaAnalytics").Analytics.Enums.Sources
local trustedFriendCandidatesSection = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/TrustedFriendCandidates").TrustedFriendCandidatesSection
local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagEnableSplitPane
local fFlagFriendsLandingRefreshKeepsFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagFriendsLandingRefreshKeepsFilter

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Common/Constants")
local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/EnumScreens")

local function TrustedFriendCandidatesHost(p2)
	local v5 = useNavigation()

	local v6 = React.useCallback(function(p3, onRequestSent)
		v5.push(appPage.TrustedContactsModal, {
			props = {
				userId = p3,
				source = sources.FriendsLandingTrustedCandidates,
				onRequestSent = onRequestSent
			}
		})
	end, { v5 })

	local v7 = React.useCallback(function(p3)
		v5.push(appPage.TrustedContactsModal, {
			props = { userId = p3, source = sources.FriendsLandingTrustedCandidates }
		})
	end, { v5 })

	local v8 = React.useCallback(function(p3)
		local v9 = if fFlagEnableSplitPane then v5.push else v5.navigate
		v9(appPage.ProfilePlatform, {
			detail = p3,
			extraProps = { source = Constants.FriendsLandingTrustedCandidatesSourceName }
		})
	end, { v5 })

	local createElement = React.createElement
	local v10 = {
		onAddPress = v6,
		onAcceptPress = v7,
		onRowSelected = v8,
		pageContext = EnumScreens.FriendsLanding,
		layoutOrder = p2.layoutOrder,
		refreshSignal = 0
	}
	local v11 = if fFlagFriendsLandingRefreshKeepsFilter then p2.refreshSignal else nil
	v10.refreshSignal = v11
	return createElement(trustedFriendCandidatesSection, v10)
end

return TrustedFriendCandidatesHost

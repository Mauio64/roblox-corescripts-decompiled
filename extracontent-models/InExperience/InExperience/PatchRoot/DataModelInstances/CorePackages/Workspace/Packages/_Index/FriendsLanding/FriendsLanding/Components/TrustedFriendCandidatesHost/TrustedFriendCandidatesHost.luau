local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local parent = FriendsLanding.Parent

local React = require(parent.React)
require(parent.AppCommonLib)
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local Sources = SocialLuaAnalytics.Analytics.Enums.Sources
local TrustedFriendCandidates = require(parent.TrustedFriendCandidates)
local TrustedFriendCandidatesSection = TrustedFriendCandidates.TrustedFriendCandidatesSection
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local SharedFlags2 = require(parent.SharedFlags)
local FFlagFriendsLandingRefreshKeepsFilter = SharedFlags2.FFlagFriendsLandingRefreshKeepsFilter

local Constants = require(FriendsLanding.Common.Constants)
local EnumScreens = require(FriendsLanding.EnumScreens)

local function TrustedFriendCandidatesHost(p)
	local v = useNavigation()

	local onAddPress = React.useCallback(function(userId: string, onRequestSent)
		v.push(AppPage.TrustedContactsModal, {
			props = {
				userId = userId,
				source = Sources.FriendsLandingTrustedCandidates,
				onRequestSent = onRequestSent
			}
		})
	end, { v })

	local onAcceptPress = React.useCallback(function(userId: string)
		v.push(AppPage.TrustedContactsModal, {
			props = { userId = userId, source = Sources.FriendsLandingTrustedCandidates }
		})
	end, { v })

	local onRowSelected = React.useCallback(function(detail: string)
		local v2

		if FFlagEnableSplitPane then
			v2 = v.push
		else
			v2 = v.navigate
		end

		v2(AppPage.ProfilePlatform, {
			detail = detail,
			extraProps = { source = Constants.FriendsLandingTrustedCandidatesSourceName }
		})
	end, { v })

	local createElement = React.createElement
	local v2 = {
		onAddPress = onAddPress,
		onAcceptPress = onAcceptPress,
		onRowSelected = onRowSelected,
		pageContext = EnumScreens.FriendsLanding,
		layoutOrder = p.layoutOrder,
		refreshSignal = 0
	}
	local refreshSignal

	if FFlagFriendsLandingRefreshKeepsFilter then
		refreshSignal = p.refreshSignal
	end

	v2.refreshSignal = refreshSignal
	return createElement(TrustedFriendCandidatesSection, v2)
end

return TrustedFriendCandidatesHost

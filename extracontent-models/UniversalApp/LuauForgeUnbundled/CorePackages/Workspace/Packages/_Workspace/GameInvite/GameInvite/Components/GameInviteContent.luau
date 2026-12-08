local FriendsMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/FriendsMenu")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/React")
local ReactRoblox = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/ReactRoblox")
local NotificationsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/NotificationsCommon")
local deviceInfo = NotificationsCommon.DeviceInfo
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/RoactUtils")

local friendsMenuFriendsList = FriendsMenu.FriendsMenuFriendsList
local inviteFriendContext = FriendsMenu.InviteFriendContext
local friendsMenuContextWrapper = FriendsMenu.FriendsMenuContextWrapper
local friendsMenuSearch = FriendsMenu.FriendsMenuSearch
local friendMenuType = FriendsMenu.FriendMenuType

local GameInviteAnalyticsManager = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/analytics/GameInviteAnalyticsManager")
local module8 = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteTitle")
local GameInviteRewardsBanner = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteRewardsBanner")
local GameInviteCustomText = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteCustomText")

local GameInviteFriendsListContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteFriendsList/GameInviteFriendsListContainer")
local GameInviteConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/GameInviteConstants")

local GameInviteModalLayoutContext = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Context/GameInviteModalLayoutContext")
local GameDetailsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Context/GameDetailsContext")
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local getFFlagEnableCommonFriendsMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").GetFFlagEnableCommonFriendsMenu
local getFFlagEnableGameInviteRewardsBanner = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").GetFFlagEnableGameInviteRewardsBanner
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Loggers").Logger:new("GameInviteContent")
local GetRewardMetadata = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Requests/GetRewardMetadata")
local FFlagGameInviteInExpUserListRenderer = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Flags/FFlagGameInviteInExpUserListRenderer")
local fFlagGameInviteHidePresenceOnLegacyList = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").FFlagGameInviteHidePresenceOnLegacyList
local isPioneerEnabledLegacyInviteFriendsList = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/isPioneerEnabledLegacyInviteFriendsList")
local fFlagGameInviteLegacyListJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").FFlagGameInviteLegacyListJoin
local shouldShowJoinCta = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/shouldShowJoinCta")

local v6 = if fFlagGameInviteLegacyListJoin then require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteLegacyJoinButton") else nil

local useGameInviteJoinCard = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteFriendsList/useGameInviteJoinCard")
require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInviteFriendsList/joinFriendFromExperience")

local v7 = if fFlagGameInviteHidePresenceOnLegacyList then require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/GameInvitePresenceHiddenFriendsList") else nil

local sidePadding = GameInviteConstants.Layout.SidePadding
local titleHeight = GameInviteConstants.Layout.TitleHeight

local function GameInviteLegacyJoinCardPortal(p2)
	local v8 = Foundation.Hooks.useOverlay()
	local joinCard = p2.joinCard
	local cardComponent = joinCard.cardComponent

	if v8 == nil or cardComponent == nil then
		return nil
	end

	return ReactRoblox.createPortal({
		GameInviteLegacyJoinCard = React.createElement(cardComponent, {
			userId = joinCard.userId,
			onJoin = p2.onJoin,
			onClose = joinCard.close
		})
	}, v8)
end

local function fn(p2)
	local isGameInviteJoinForPioneerEnabled = NotificationsCommon.isGameInviteJoinForPioneerEnabled
	local v8 = React.useContext(GameInviteModalLayoutContext)
	local v9 = React.useContext(GameDetailsContext)
	local state, setState = React.useState(nil)

	if getFFlagEnableGameInviteRewardsBanner() then
		React.useEffect(function()
			if game.GameId > 0 then
				GetRewardMetadata():andThen(function(p3)
					if p3.responseBody and p3.responseBody.name and p3.responseBody.description then
						setState(p3.responseBody)
					end
				end):catch(function(p3)
					v5:error(`Error fetching reward metadata: {p3}`)
				end)
			end
		end, {})
	end

	local v10, v11, v12

	if fFlagGameInviteLegacyListJoin and not isGameInviteJoinForPioneerEnabled and isPioneerEnabledLegacyInviteFriendsList() then
		local gameId = tostring(game.GameId)
		local jobId = game.JobId

		v10 = useGameInviteJoinCard(gameId, jobId)
		local open = v10.open
		local join = v10.join

		v11 = React.useCallback(function(p3)
			if p3.universeId == gameId then
				join(p3)
			end
		end, { join, gameId })

		v12 = React.useCallback(function(p3, p4)
			return React.createElement(v6, {
				userId = p3.id,
				universeId = gameId,
				jobId = jobId,
				layoutOrder = p4,
				onJoin = open
			})
		end, { open, gameId, jobId })
	end

	local v13 = useSelector(function(p3)
		return p3.TopBar
	end)

	local console = deviceInfo.isConsole()
	local v14 = v8.modalMode == "compact"
	local promptMessage = v9.promptMessage
	local v15 = promptMessage and #promptMessage > 0

	local v16 = titleHeight + 12
	local v17 = not (v14 or console)

	if v17 then
		v16 += 48
	end

	if v15 then
		v16 += 48
	end

	local v18 = titleHeight

	if not v9.isCoreScript and v13 and v13.statusBarHeight and v13 then
		v16 += v13.statusBarHeight
		v18 += v13.statusBarHeight
	end

	local v19 = {
		layoutOrder = 3,
		size = UDim2.new(1, 0, 1, -v16),
		parentComponentName = GameInviteConstants.ParentComponentName,
		menuType = friendMenuType.SingleSelect,
		gameDetailsData = v9,
		disableSelectionParentManagement = p2.disableSelectionParentManagement,
		renderJoinButton = 0
	}

	if not (v12 and shouldShowJoinCta(v9)) then
		v12 = nil
	end

	v19.renderJoinButton = v12

	local createElement = React.createElement
	local v21 = {
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, 0)
	}
	local v22 = {
		UIPadding = React.createElement("UIPadding", {
			PaddingBottom = UDim.new(0, 8),
			PaddingTop = UDim.new(0, 8)
		}),
		UIListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, 12),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Top
		}),
		TitleContainer = React.createElement(
			"Frame",
			{
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = 0,
				Size = UDim2.new(1, 0, 0, v18)
			},
			{
				GameInviteTitle = React.createElement(module8, {
					layoutOrder = 0,
					size = UDim2.new(1, 0, 0, titleHeight),
					hideCloseButton = p2.hideCloseButton
				})
			}
		),
		SearchBox = v17 and React.createElement(
			"Frame",
			{
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				Size = UDim2.new(1, 0, 0, 36)
			},
			{
				UIPadding = React.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, sidePadding),
					PaddingRight = UDim.new(0, sidePadding)
				}),
				UIListLayout = React.createElement("UIListLayout", {
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, 12),
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Top
				}),
				FriendsMenuSearch = React.createElement(friendsMenuSearch, {
					layoutOrder = 1,
					size = UDim2.new(1, 0, 0, 36),
					focusElement = false,
					onFocus = function()
						GameInviteAnalyticsManager:onSearchFocused()
					end
				})
			}
		) or nil,
		CustomTextContainer = v15 and React.createElement(GameInviteCustomText, {
			layoutOrder = 2,
			size = UDim2.new(1, 0, 0, 36),
			promptMessage = promptMessage
		}) or nil,
		RewardsBanner = 0,
		FriendsList = 0,
		LegacyJoinCard = 0
	}

	local v23 = if getFFlagEnableGameInviteRewardsBanner() and state ~= nil then React.createElement(GameInviteRewardsBanner, {
		layoutOrder = 2,
		rewardMetadata = state
	}) or nil else nil
	v22.RewardsBanner = v23
	local v24

	if (FFlagGameInviteInExpUserListRenderer or isGameInviteJoinForPioneerEnabled) and v9.trigger == GameInviteConstants.Triggers.GameMenu then
		v24 = React.createElement(GameInviteFriendsListContainer, {
			layoutOrder = 3,
			size = UDim2.new(1, 0, 1, -v16)
		})
	elseif fFlagGameInviteHidePresenceOnLegacyList and isPioneerEnabledLegacyInviteFriendsList() then
		v24 = React.createElement(v7, v19)
	else
		v24 = React.createElement(friendsMenuFriendsList, v19)
	end

	v22.FriendsList = v24

	local v25 = if v10 and v11 then React.createElement(GameInviteLegacyJoinCardPortal, {
		joinCard = v10,
		onJoin = v11
	}) else nil
	v22.LegacyJoinCard = v25
	return createElement("Frame", v21, v22)
end

return function(p2)
	local v8 = not getFFlagEnableCommonFriendsMenu() and {
		inviteSingleFriend = function() end,
		getMaxRecipientRowNum = function() end
	} or React.useContext(inviteFriendContext)

	if getFFlagEnableCommonFriendsMenu() then
		return (React.createElement(friendsMenuContextWrapper, {
			inviteSingleFriend = v8.inviteSingleFriend,
			inviteMultiFriends = function() end,
			isLoadingCustomParams = p2.isLoadingCustomParams
		}, { GameInviteContent = React.createElement(fn, p2) }))
	end

	return (React.createElement(fn, p2))
end

local FriendsMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/FriendsMenu")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/UIBlox")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Foundation")
local getTextSize = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Style").GetTextSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/UniversalAppPolicy")
local deviceInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/NotificationsCommon").DeviceInfo
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/AppCommonLib").IsVRAppBuild

local friendsMenuSearch = FriendsMenu.FriendsMenuSearch
local friendsListContext = FriendsMenu.FriendsListContext
local inviteFriendContext = FriendsMenu.InviteFriendContext

local GameInviteAnalyticsManager = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/analytics/GameInviteAnalyticsManager")
local GameInviteModalManager = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/GameInviteModalManager")
local module8 = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Components/ShareGameInviteLink")
local isExperienceOlderThanOneWeek = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/isExperienceOlderThanOneWeek")
require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/gameInviteModalType")
local localizationHelper = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/NotificationsCommon").LocalizationHelper
local GameInviteConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/GameInviteConstants")
local shouldShowJoinCta = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/shouldShowJoinCta")
local FFlagGameInviteInExpJoinCta = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Flags/FFlagGameInviteInExpJoinCta")
local isGameInviteJoinForPioneerEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/NotificationsCommon").isGameInviteJoinForPioneerEnabled

local GameInviteModalLayoutContext = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Context/GameInviteModalLayoutContext")
local GameDetailsContext = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Context/GameDetailsContext")

local useStyle = UIBlox.Core.Style.useStyle
local imageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local images = UIBlox.App.ImageSet.Images
local getLocalizedStrings = localizationHelper.getLocalizedStrings
local useAppPolicy = UniversalAppPolicy.useAppPolicy

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags")
local getFFlagEnableGameInviteModalVRSupport = SharedFlags.GetFFlagEnableGameInviteModalVRSupport
local fFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight

local v5 = if fFlagAlignSideSheetWindowCloseRight then require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetUtils/isSideSheetEnabled") else false

local titleIconSize = GameInviteConstants.Layout.TitleIconSize
local sidePadding = GameInviteConstants.Layout.SidePadding

local iconsnavigationclose = images["icons/navigation/close"]
local iconsmenusearch = images["icons/menu/search"]

local v6 = {
	cancelText = "Feature.SettingsHub.Action.CancelSearch",
	inviteFriends = "CoreScripts.InGameMenu.PageTitle.InviteFriends",
	joinOrInviteFriends = (FFlagGameInviteInExpJoinCta or isGameInviteJoinForPioneerEnabled()) and "CoreScripts.InGameMenu.PageTitle.JoinOrInviteFriends" or nil,
	copyLink = "Feature.SocialShare.Action.CopyLink"
}

local function fn(data, console, p2)
	if getFFlagEnableGameInviteModalVRSupport() then
		local v7 = not isVRAppBuild() and p2 and not console and data and data.isCoreScript

		if v7 then
			v7 = data.serverType == "StandardServer" and isExperienceOlderThanOneWeek(data.gameDetails)
		end

		return v7
	else
		local v7 = not console and p2 and data and data.isCoreScript

		if v7 then
			v7 = data.serverType == "StandardServer" and isExperienceOlderThanOneWeek(data.gameDetails)
		end

		return v7
	end
end

return function(props)
	local v7 = useStyle()
	local v8 = React.useContext(GameInviteModalLayoutContext)
	local v9 = React.useContext(GameDetailsContext)
	local v10 = React.useContext(friendsListContext)
	local v11 = React.useContext(inviteFriendContext)

	local state, setState = React.useState(false)
	local localizedStrings = getLocalizedStrings(v6)
	local v12

	if (FFlagGameInviteInExpJoinCta or isGameInviteJoinForPioneerEnabled()) and shouldShowJoinCta(v9) then
		v12 = localizedStrings.joinOrInviteFriends
	else
		v12 = localizedStrings.inviteFriends
	end

	local searchFriends = v10.searchFriends

	local v13 = useAppPolicy(function(p2)
		return p2.getExperienceInviteShareLinkEnabled()
	end)

	local v14 = v8.modalMode == "compact"
	local isFullWidth = v8.isFullWidth
	local desktopDevice = deviceInfo.isDesktopDevice()
	local v15 = fn(v9, deviceInfo.isConsole(), v13)
	local v16 = desktopDevice and not isFullWidth
	local v17 = v7.Font.BaseSize * v7.Font.Header2.RelativeSize
	local v18 = v7.Font.BaseSize * v7.Font.Body.RelativeSize

	local textSize = getTextSize(
		localizedStrings.copyLink,
		v17,
		v7.Tokens.Typography.TitleLarge.Font,
		Vector2.new(300 - titleIconSize, 1e999),
		{ addTemporaryPadding = false }
	)

	local total = 0
	local udim

	if v15 then
		if desktopDevice and v16 then
			local v19 = math.ceil(textSize.X) + 10
			udim = UDim2.new(0, v19, 1, 0)
			total += v19
		else
			udim = UDim2.new(0, titleIconSize, 0, titleIconSize)
			total += titleIconSize
		end
	else
		udim = nil
	end

	if v14 then
		total += titleIconSize
	end

	if v14 and v15 then
		total += 4
	end

	local v19 = fFlagAlignSideSheetWindowCloseRight and v5 and v9.isCoreScript

	if v19 then
		v19 = v9.trigger == GameInviteConstants.Triggers.GameMenu and not props.hideCloseButton
	end

	if v19 then
		if total > 0 then
			total += 4
		end

		total += titleIconSize
	end

	local function fn2()
		GameInviteModalManager:closeModal(v11.getMaxRecipientRowNum())
	end

	local function fn3()
		setState(true)
	end

	local function fn4()
		setState(false)
		searchFriends("")
	end

	if not v14 and state then
		setState(false)
		searchFriends("")
	end

	local v20 = React.useMemo(function()
		local children = {
			UIPadding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, sidePadding),
				PaddingRight = UDim.new(0, sidePadding)
			}),
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			LeftActionContainer = 0,
			Title = 0,
			RightActionContainer = 0
		}

		local createElement = React.createElement
		local v22 = {
			Size = UDim2.new(0, total, 1, 0),
			LayoutOrder = 0,
			BackgroundTransparency = 1
		}

		local v23 = {
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				Padding = UDim.new(0, 4)
			}),
			CloseButton = 0
		}
		local v24

		if not (props.hideCloseButton or v19) then
			v24 = React.createElement(imageSetButton, {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, titleIconSize, 0, titleIconSize),
				[React.Event.Activated] = fn2,
				Image = iconsnavigationclose,
				ImageColor3 = v7.Theme.IconEmphasis.Color,
				ImageTransparency = v7.Theme.IconEmphasis.Transparency,
				BorderSizePixel = 0
			})
		end

		v23.CloseButton = v24
		children.LeftActionContainer = createElement("Frame", v22, v23)

		children.Title = React.createElement("TextLabel", {
			BackgroundTransparency = 1,
			Text = v12,
			TextSize = v17,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextColor3 = v7.Theme.TextEmphasis.Color,
			FontFace = normalizeFontFace(v7.Tokens.Typography.TitleLarge.Font),
			Size = UDim2.new(1, total * 2 * -1, 1, 0),
			LayoutOrder = 1
		})

		local createElement2 = React.createElement
		local v26 = {
			Size = UDim2.new(0, total, 1, 0),
			LayoutOrder = 2,
			BackgroundTransparency = 1
		}

		local v27 = {
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				Padding = UDim.new(0, 4)
			}),
			SearchButton = 0,
			ShareGameInviteLink = 0,
			CloseButton = 0
		}
		local v28

		if v14 then
			v28 = React.createElement(imageSetButton, {
				LayoutOrder = 0,
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.new(0, titleIconSize, 0, titleIconSize),
				[React.Event.Activated] = fn3,
				Image = iconsmenusearch,
				ImageColor3 = v7.Theme.IconEmphasis.Color,
				ImageTransparency = v7.Theme.IconEmphasis.Transparency,
				BorderSizePixel = 0
			}) or nil
		end

		v27.SearchButton = v28

		v27.ShareGameInviteLink = v15
			and React.createElement(module8, {
				layoutOrder = 1,
				isDesktop = desktopDevice,
				isFullSize = v16,
				size = udim
			})
			or nil
		local v29

		if v19 then
			v29 = React.createElement(imageSetButton, {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Size = UDim2.new(0, titleIconSize, 0, titleIconSize),
				[React.Event.Activated] = fn2,
				Image = iconsnavigationclose,
				ImageColor3 = v7.Theme.IconEmphasis.Color,
				ImageTransparency = v7.Theme.IconEmphasis.Transparency,
				BorderSizePixel = 0
			})
		end

		v27.CloseButton = v29
		children.RightActionContainer = createElement2("Frame", v26, v27)
		return children
	end, { state, v16, v14, v15, desktopDevice, v12, v19 })

	local v21 = React.useMemo(function()
		return {
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				HorizontalAlignment = Enum.HorizontalAlignment.Right,
				Padding = UDim.new(0, 4)
			}),
			SearchBox = React.createElement(friendsMenuSearch, {
				layoutOrder = 0,
				size = UDim2.new(1, -120, 1, -20),
				focusElement = true,
				onFocus = function()
					GameInviteAnalyticsManager:onSearchFocused()
				end
			}),
			CancelButton = React.createElement("TextButton", {
				LayoutOrder = 1,
				BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, 0, 0.5, 0),
				Size = UDim2.new(0, 100, 1, 0),
				TextSize = v18,
				TextColor3 = v7.Theme.UIDefault.Color,
				Text = localizedStrings.cancelText,
				FontFace = normalizeFontFace(v7.Tokens.Typography.BodyLarge.Font),
				[React.Event.Activated] = fn4
			})
		}
	end, { state })

	if state then
		v20 = v21
	end

	return React.createElement("Frame", {
		BackgroundTransparency = 1,
		AnchorPoint = Vector2.new(0, 1),
		LayoutOrder = props.layoutOrder,
		Position = UDim2.new(0, 0, 1, 0),
		Size = props.size
	}, v20)
end

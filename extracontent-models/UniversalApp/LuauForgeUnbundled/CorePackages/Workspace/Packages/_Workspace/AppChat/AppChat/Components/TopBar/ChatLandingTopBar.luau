local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppEnums").AppPage
local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Constants")
local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/EnumScreens")
local ChatTopBarBase = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/ChatTopBarBase")
local GetTopBarStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetTopBarStore")
local SearchTopBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/SearchTopBar")
local ChatLandingSearchRow = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/ChatLandingSearchRow")
local useChatLandingSearchFade = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/useChatLandingSearchFade")
local getScrollAwayHeaderPosition = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/getScrollAwayHeaderPosition")
local SnoozeToastNotificationsButton = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/SnoozeToastNotificationsButton")
local useChatLandingVisibility = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatLandingVisibility")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact").useSignalState

local useTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/useTelemetry")
local ChatConversationTelemetryLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Layers/ChatConversationTelemetryLayer")
local ChatLandingTelemetryEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ChatLandingTelemetryEvents")
local streamNotificationsBellIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/StreamNotifications").StreamNotificationsBellIcon
local useDisplayOrderAboveFriendsChat = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/App/useDisplayOrderAboveFriendsChat")

local iconButton = UIBlox.App.Button.IconButton
local images = UIBlox.App.ImageSet.Images
local DomLocators = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/DomLocators")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local getFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local fFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagAppChatFoundationSearchInput = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatFoundationSearchInput")
local FFlagAppChatWideAlwaysVisibleSearchBox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatWideAlwaysVisibleSearchBox")
local FFlagAppChatSearchFadeMotion = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatSearchFadeMotion")
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagEnableHeaderBarButtonsUpdate = SharedFlags.FFlagEnableHeaderBarButtonsUpdate
local fFlagStreamNotificationBellEntryPoint = SharedFlags.FFlagStreamNotificationBellEntryPoint
local FFlagDebugAppChatEnableDomLocators = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagDebugAppChatEnableDomLocators")
local FFlagAppChatLandingNotifBtnTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatLandingNotifBtnTelemetry")
local ThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ThemeBackground")
local flyoutLeftHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FlyoutSidePanel").Components.FlyoutLeftHeader
local flyoutSidePanelIXP = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedExperimentDefinition").FlyoutSidePanelIXP

local function SearchTopBarWrapper()
	local v5 = GetTopBarStore(false)
	local setScreenTopBar = v5.setScreenTopBar
	local v6 = v5.getScreenTopBar(EnumScreens.ChatLanding)(false)

	local v7 = useLocalization({
		searchPlaceholderText = "Feature.Chat.Label.SearchWord",
		cancelText = "Feature.Chat.Action.Cancel"
	})

	local v8 = React.useCallback(function()
		local closeInputBar = v6.closeInputBar

		if closeInputBar then
			closeInputBar()
		end
	end, { v6.closeInputBar })

	local v9 = React.useCallback(function()
		setScreenTopBar(EnumScreens.ChatLanding, { shouldAutoFocusCenter = false })
	end, { setScreenTopBar })

	local v10 = React.useCallback(function()
		setScreenTopBar(EnumScreens.ChatLanding, {
			shouldRenderCenter = false,
			filterText = ""
		})
	end, { setScreenTopBar })

	local v11 = React.useCallback(function(p2)
		setScreenTopBar(EnumScreens.ChatLanding, { filterText = p2 })
	end, { setScreenTopBar })

	return React.createElement("Frame", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1
	}, {
		filterBox = React.createElement(SearchTopBar, {
			initialInputText = v6.filterText,
			cancelText = v7.cancelText,
			searchPlaceholderText = v7.searchPlaceholderText,
			captureFocusOnMount = v6.shouldAutoFocusCenter,
			onSelectCallback = v8,
			resetOnMount = v9,
			cancelCallback = v10,
			textChangedCallback = v11
		})
	})
end

local function fn()
	return React.createElement(SearchTopBarWrapper)
end

local function ChatLandingTopBar(p2)
	local screenName = p2.screenName
	local navigation = p2.navigation
	local screenProps = navigation.getScreenProps("isInExperience", false)
	local screenProps2 = navigation.getScreenProps("wideMode", false)
	local iconButtonWidth = Constants:GetIconButtonWidth(screenProps2)

	local v5 = GetTopBarStore(false)
	local setScreenTopBar = v5.setScreenTopBar
	local v6 = useSignalState((v5.getScreenTopBar(screenName)))

	local v7 = useChatLandingVisibility()
	local v8 = useTelemetry(ChatConversationTelemetryLayer.Context)

	local v9 = if fFlagKeepSideSheetOpenBesideMenu then useDisplayOrderAboveFriendsChat() else nil

	local shouldRenderCenter = v6.shouldRenderCenter

	local v10 = if FFlagAppChatSearchFadeMotion then useChatLandingSearchFade(shouldRenderCenter == true) else nil

	local v11 = if FFlagAppChatSearchFadeMotion then ThemeBackground.useThemeBackground() else nil
	local rightHidden = v6.rightHidden
	local headerText = v6.headerText or { raw = "", shouldLocalize = false }

	local v14 = if headerText.shouldLocalize then headerText.raw or nil else nil
	local v15 = useLocalization({ headerText = v14 })

	local headerText2 = headerText.shouldLocalize and v15.headerText or headerText.raw or ""

	local v16 = React.useCallback(function()
		return React.createElement(ChatLandingSearchRow, {
			exitVariant = screenProps2 and "Cancel" or "Chevron"
		})
	end, { screenProps2 })
	local v17 = if shouldRenderCenter then (if FFlagAppChatFoundationSearchInput then v16 else fn) else nil
	local v18 = React.useCallback(function()
		setScreenTopBar(EnumScreens.ChatLanding, {
			shouldRenderCenter = true,
			shouldAutoFocusCenter = true,
			isSecondary = true
		})

		v8.emit(ChatLandingTelemetryEvents.ChatLandingSearchBtnClicked, {})
	end, { v8, setScreenTopBar })

	local v19 = React.useCallback(function()
		navigation.navigate(EnumScreens.CreateNewChat)
		v8.emit(ChatLandingTelemetryEvents.ChatLandingComposeBtnClicked, {})
	end, { v8, navigation })

	local v20 = React.useCallback(function()
		v8.emit(ChatLandingTelemetryEvents.ChatLandingNotifBtnClicked, {})
	end, { v8 })

	local v21 = React.useCallback(function()
		return React.createElement(flyoutLeftHeader, {
			titleText = headerText2,
			isFlyoutEntrypointEnabled = flyoutSidePanelIXP.isFlyoutSidePanelEnabled(),
			isAlternateEntryPointEnabled = flyoutSidePanelIXP.isAlternateEntryPointEnabled()
		})
	end, { headerText2 })

	local v22 = v7.topBarShowSearch

	if FFlagAppChatWideAlwaysVisibleSearchBox and screenProps2 then
		v22 = false
	end

	local topBarShowCreateChatGroup = v7.topBarShowCreateChatGroup
	local topBarShowNotifications = v7.topBarShowNotifications
	local topBarShowSnoozeNotifications = v7.topBarShowSnoozeNotifications
	local notificationCount = v7.notificationCount

	local function fn2()
		if rightHidden then
			return nil
		end

		if fFlagEnableHeaderBarButtonsUpdate then
			local createElement = React.createElement
			local view = Foundation.View
			local v25

			if v22 then
				local createElement2 = React.createElement
				local iconButton2 = Foundation.IconButton
				local v26 = {
					size = Foundation.Enums.InputSize.Medium,
					isCircular = true,
					icon = Foundation.Enums.IconName.MagnifyingGlass,
					testId = 0,
					LayoutOrder = 1,
					onActivated = 0
				}

				local v27 = if FFlagDebugAppChatEnableDomLocators then DomLocators.chatLandingTopBarIconButton("search") else nil
				v26.testId = v27

				v26.onActivated = v18
				v25 = createElement2(iconButton2, v26)
			end

			local v26

			if topBarShowCreateChatGroup then
				local createElement2 = React.createElement
				local iconButton2 = Foundation.IconButton
				local v27 = {
					size = Foundation.Enums.InputSize.Medium,
					isCircular = true,
					icon = Foundation.Enums.IconName.PencilSquare,
					testId = 0,
					LayoutOrder = 2,
					onActivated = 0
				}

				local v28 = if FFlagDebugAppChatEnableDomLocators then DomLocators.chatLandingTopBarIconButton("createChat") else nil
				v27.testId = v28

				v27.onActivated = v19
				v26 = createElement2(iconButton2, v27)
			end

			local v27

			if topBarShowNotifications then
				local createElement2 = React.createElement
				local v29 = {
					notificationCount = notificationCount,
					layoutOrder = 3,
					entryPoint = 0,
					onActivated = 0,
					testId = 0,
					displayOrder = 0
				}

				local v30 = if fFlagStreamNotificationBellEntryPoint then appPage.Chat else nil
				v29.entryPoint = v30
				v29.onActivated = if FFlagAppChatLandingNotifBtnTelemetry then v20 else nil

				local v32 = if FFlagDebugAppChatEnableDomLocators then DomLocators.chatLandingTopBarIconButton("notifications") else nil
				v29.testId = v32

				v29.displayOrder = v9
				v27 = createElement2(streamNotificationsBellIcon, v29)
			end

			local v28 = if topBarShowSnoozeNotifications then React.createElement(SnoozeToastNotificationsButton, {
				layoutOrder = 4,
				size = UDim2.new(0, iconButtonWidth, 1, 0)
			}) else nil
			return createElement(view, {
				tag = "row align-x-right align-y-center gap-xsmall auto-xy"
			}, {
				filter = v25,
				createNewChat = v26,
				notifications = v27,
				snoozeChatNotifications = v28
			})
		else
			local createElement = React.createElement
			local fragment = React.Fragment
			local v25 = v22

			if v25 then
				if FFlagDebugAppChatEnableDomLocators then
					v25 = React.createElement(Foundation.IconButton, {
						size = Foundation.Enums.InputSize.Medium,
						isCircular = true,
						icon = Foundation.Enums.IconName.MagnifyingGlass,
						testId = DomLocators.chatLandingTopBarIconButton("search"),
						LayoutOrder = 1,
						onActivated = v18
					})
				else
					v25 = React.createElement(iconButton, {
						size = UDim2.new(0, iconButtonWidth, 1, 0),
						icon = images["icons/common/search"],
						layoutOrder = 1,
						onActivated = v18
					})
				end
			end

			local v26 = topBarShowCreateChatGroup

			if v26 then
				if FFlagDebugAppChatEnableDomLocators then
					v26 = React.createElement(Foundation.IconButton, {
						size = Foundation.Enums.InputSize.Medium,
						isCircular = true,
						icon = Foundation.Enums.IconName.PlusLarge,
						testId = DomLocators.chatLandingTopBarIconButton("createChat"),
						LayoutOrder = 2,
						onActivated = v19
					})
				else
					local createElement2 = React.createElement
					local v28 = {
						size = UDim2.new(0, iconButtonWidth, 1, 0),
						icon = 0,
						layoutOrder = 2,
						onActivated = 0
					}
					local v29 = if getFFlagIsSquadEnabled() then images["icons/common/plus"] else images["icons/actions/compose"]
					v28.icon = v29

					v28.onActivated = v19
					v26 = createElement2(iconButton, v28)
				end
			end

			local v27 = topBarShowNotifications

			if v27 then
				if FFlagDebugAppChatEnableDomLocators then
					local createElement2 = React.createElement
					local view = Foundation.View
					local v28 = {
						Size = UDim2.new(0, iconButtonWidth, 0, iconButtonWidth),
						tag = "row align-x-center align-y-center radius-circle",
						testId = DomLocators.chatLandingTopBarIconButton("notifications")
					}

					local createElement3 = React.createElement
					local v31 = {
						notificationCount = notificationCount,
						compactWidth = not screenProps2,
						entryPoint = 0,
						onActivated = 0,
						displayOrder = 0
					}

					local v32 = if fFlagStreamNotificationBellEntryPoint then appPage.Chat else nil
					v31.entryPoint = v32
					v31.onActivated = if FFlagAppChatLandingNotifBtnTelemetry then v20 else nil

					v31.displayOrder = v9
					v27 = createElement2(view, v28, {
						BellIcon = createElement3(streamNotificationsBellIcon, v31)
					})
				else
					local createElement2 = React.createElement
					local v29 = {
						notificationCount = notificationCount,
						compactWidth = not screenProps2,
						layoutOrder = 3,
						entryPoint = 0,
						onActivated = 0,
						displayOrder = 0
					}

					local v30 = if fFlagStreamNotificationBellEntryPoint then appPage.Chat else nil
					v29.entryPoint = v30
					v29.onActivated = if FFlagAppChatLandingNotifBtnTelemetry then v20 else nil
					v29.displayOrder = v9
					v27 = createElement2(streamNotificationsBellIcon, v29)
				end
			end

			local v28 = if topBarShowSnoozeNotifications then React.createElement(SnoozeToastNotificationsButton, {
				layoutOrder = 4,
				size = UDim2.new(0, iconButtonWidth, 1, 0)
			}) else nil
			return createElement(fragment, nil, {
				filter = v25,
				createNewChat = v26,
				notifications = v27,
				snoozeChatNotifications = v28
			})
		end
	end

	local v25 = React.useCallback(fn2, {
		iconButtonWidth,
		notificationCount,
		v19,
		v18,
		if FFlagAppChatLandingNotifBtnTelemetry then v20 else false,
		rightHidden,
		topBarShowCreateChatGroup,
		topBarShowNotifications,
		v22,
		topBarShowSnoozeNotifications,
		screenProps2,
		v9
	})

	local v26 = flyoutSidePanelIXP.isFlyoutSidePanelEnabled() and not screenProps

	if FFlagAppChatSearchFadeMotion and v10 and FFlagAppChatFoundationSearchInput and not screenProps2 then
		local fadeProgress = v10.fadeProgress
		local screenProps3 = navigation.getScreenProps("topBarHeight", 0)

		local v27 = v11 == nil and (fFlagAppIaScrollAway and not screenProps)
		local createElement = React.createElement
		local view = Foundation.View
		local v28 = {
			Size = UDim2.new(1, 0, 0, screenProps3),
			LayoutOrder = -1,
			ZIndex = fFlagAppIaScrollAway and 2 or nil
		}

		local v30 = if v27 then React.createElement(Foundation.View, {
			tag = "size-full bg-surface-0",
			testId = "ChatLandingTopBar.Background",
			Position = getScrollAwayHeaderPosition(screenProps3, screenProps),
			ZIndex = 0
		}) else nil

		local createElement2 = React.createElement
		local view2 = Foundation.View
		local v31 = {
			tag = "size-full",
			testId = "ChatLandingTopBar.DefaultBar",
			GroupTransparency = fadeProgress,
			Visible = fadeProgress:map(function(p3): boolean
				return p3 < 1
			end)
		}

		local createElement3 = React.createElement
		local v34 = {
			screenName = screenName,
			navigation = navigation,
			renderRight = 0,
			renderLeft = 0,
			hideTitle = 0
		}

		if not v10.isDefaultLayerRendered then
			v25 = nil
		end

		v34.renderRight = v25

		if not v26 then
			v21 = nil
		end

		v34.renderLeft = v21
		v34.hideTitle = v26
		local v29 = {
			Background = v30,
			DefaultBar = createElement2(view2, v31, {
				TopBar = createElement3(ChatTopBarBase, v34)
			}),
			SearchBar = 0
		}
		local v35

		if v10.isSearchLayerRendered then
			v35 = React.createElement(Foundation.View, {
				tag = "size-full",
				testId = "ChatLandingTopBar.SearchBar",
				ZIndex = 2,
				GroupTransparency = fadeProgress:map(function(p3)
					return 1 - p3
				end),
				Visible = shouldRenderCenter and true or fadeProgress:map(function(p3): boolean
					return p3 > 0
				end),
				ref = v10.searchLayerRef
			}, {
				TopBar = React.createElement(ChatTopBarBase, {
					screenName = screenName,
					navigation = navigation,
					renderCenter = v16
				})
			})
		end

		v29.SearchBar = v35
		return createElement(view, v28, v29)
	else
		local createElement = React.createElement
		local v28 = {
			screenName = screenName,
			navigation = navigation,
			renderRight = nil,
			renderCenter = nil,
			renderLeft = nil,
			hideTitle = nil
		}

		if shouldRenderCenter then
			v25 = nil
		end

		v28.renderRight = v25
		v28.renderCenter = v17

		if not v26 then
			v21 = nil
		end

		v28.renderLeft = v21
		v28.hideTitle = v26
		return createElement(ChatTopBarBase, v28)
	end
end

return ChatLandingTopBar

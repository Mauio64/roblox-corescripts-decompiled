local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local Constants = require(AppChat.Constants)
local EnumScreens = require(AppChat.EnumScreens)
local ChatTopBarBase = require(script.Parent.ChatTopBarBase)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local SearchTopBar = require(AppChat.Components.ChatLanding.SearchTopBar)
local ChatLandingSearchRow = require(script.Parent.ChatLandingSearchRow)
local useChatLandingSearchFade = require(script.Parent.useChatLandingSearchFade)
local getScrollAwayHeaderPosition = require(script.Parent.getScrollAwayHeaderPosition)
local SnoozeToastNotificationsButton = require(AppChat.Components.ChatLanding.SnoozeToastNotificationsButton)
local useChatLandingVisibility = require(AppChat.Hooks.useChatLandingVisibility)

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryEvents = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)
local StreamNotifications = require(parent.StreamNotifications)
local StreamNotificationsBellIcon = StreamNotifications.StreamNotificationsBellIcon
local useDisplayOrderAboveFriendsChat = require(AppChat.App.useDisplayOrderAboveFriendsChat)

local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local DomLocators = require(AppChat.Utils.DomLocators)

local SharedFlags = require(parent.SharedFlags)
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagAppChatFoundationSearchInput = require(AppChat.Flags.FFlagAppChatFoundationSearchInput)
local FFlagAppChatWideAlwaysVisibleSearchBox = require(AppChat.Flags.FFlagAppChatWideAlwaysVisibleSearchBox)
local FFlagAppChatSearchFadeMotion = require(AppChat.Flags.FFlagAppChatSearchFadeMotion)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagEnableHeaderBarButtonsUpdate = SharedFlags.FFlagEnableHeaderBarButtonsUpdate
local FFlagStreamNotificationBellEntryPoint = SharedFlags.FFlagStreamNotificationBellEntryPoint
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatLandingNotifBtnTelemetry = require(AppChat.Flags.FFlagAppChatLandingNotifBtnTelemetry)
local ThemeBackground = require(parent.ThemeBackground)
local FlyoutSidePanel = require(parent.FlyoutSidePanel)
local FlyoutLeftHeader = FlyoutSidePanel.Components.FlyoutLeftHeader
local SharedExperimentDefinition = require(parent.SharedExperimentDefinition)
local FlyoutSidePanelIXP = SharedExperimentDefinition.FlyoutSidePanelIXP

local function SearchTopBarWrapper()
	local topBarStore = GetTopBarStore(false)
	local setScreenTopBar = topBarStore.setScreenTopBar
	local v = topBarStore.getScreenTopBar(EnumScreens.ChatLanding)(false)

	local v2 = useLocalization({
		searchPlaceholderText = "Feature.Chat.Label.SearchWord",
		cancelText = "Feature.Chat.Action.Cancel"
	})

	local onSelectCallback = React.useCallback(function()
		local closeInputBar = v.closeInputBar

		if closeInputBar then
			closeInputBar()
		end
	end, { v.closeInputBar })

	local resetOnMount = React.useCallback(function()
		setScreenTopBar(EnumScreens.ChatLanding, { shouldAutoFocusCenter = false })
	end, { setScreenTopBar })

	local cancelCallback = React.useCallback(function()
		setScreenTopBar(EnumScreens.ChatLanding, { shouldRenderCenter = false, filterText = "" })
	end, { setScreenTopBar })

	local textChangedCallback = React.useCallback(function(filterText)
		setScreenTopBar(EnumScreens.ChatLanding, { filterText = filterText })
	end, { setScreenTopBar })

	return React.createElement("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, {
		filterBox = React.createElement(SearchTopBar, {
			initialInputText = v.filterText,
			cancelText = v2.cancelText,
			searchPlaceholderText = v2.searchPlaceholderText,
			captureFocusOnMount = v.shouldAutoFocusCenter,
			onSelectCallback = onSelectCallback,
			resetOnMount = resetOnMount,
			cancelCallback = cancelCallback,
			textChangedCallback = textChangedCallback
		})
	})
end

local function fn()
	return React.createElement(SearchTopBarWrapper)
end

local function ChatLandingTopBar(p)
	local screenName = p.screenName
	local navigation = p.navigation
	local screenProps = navigation.getScreenProps("isInExperience", false)
	local screenProps2 = navigation.getScreenProps("wideMode", false)
	local iconButtonWidth = Constants:GetIconButtonWidth(screenProps2)

	local topBarStore = GetTopBarStore(false)
	local setScreenTopBar = topBarStore.setScreenTopBar
	local v = useSignalState((topBarStore.getScreenTopBar(screenName)))

	local v2 = useChatLandingVisibility()
	local v3 = useTelemetry(ChatLandingTelemetryLayer.Context)
	local displayOrder

	if FFlagKeepSideSheetOpenBesideMenu then
		displayOrder = useDisplayOrderAboveFriendsChat()
	else
		displayOrder = nil
	end

	local shouldRenderCenter = v.shouldRenderCenter
	local v4

	if FFlagAppChatSearchFadeMotion then
		v4 = useChatLandingSearchFade(shouldRenderCenter == true)
	end

	local v5

	if FFlagAppChatSearchFadeMotion then
		v5 = ThemeBackground.useThemeBackground()
	end

	local rightHidden = v.rightHidden
	local headerText = v.headerText or { raw = "", shouldLocalize = false }
	local headerText3

	if headerText.shouldLocalize then
		headerText3 = headerText.raw or nil
	end

	local v6 = useLocalization({ headerText = headerText3 })

	local headerText2 = headerText.shouldLocalize and v6.headerText or headerText.raw or ""

	local renderCenter = React.useCallback(function()
		return React.createElement(ChatLandingSearchRow, {
			exitVariant = screenProps2 and "Cancel" or "Chevron"
		})
	end, { screenProps2 })
	local renderCenter2

	if shouldRenderCenter then
		if FFlagAppChatFoundationSearchInput then
			renderCenter2 = renderCenter
		else
			renderCenter2 = fn
		end
	end

	local onActivated = React.useCallback(function()
		setScreenTopBar(EnumScreens.ChatLanding, {
			shouldRenderCenter = true,
			shouldAutoFocusCenter = true,
			isSecondary = true
		})

		v3.emit(ChatLandingTelemetryEvents.ChatLandingSearchBtnClicked, {})
	end, { v3, setScreenTopBar })

	local onActivated2 = React.useCallback(function()
		navigation.navigate(EnumScreens.CreateNewChat)
		v3.emit(ChatLandingTelemetryEvents.ChatLandingComposeBtnClicked, {})
	end, { v3, navigation })

	local v7 = React.useCallback(function()
		v3.emit(ChatLandingTelemetryEvents.ChatLandingNotifBtnClicked, {})
	end, { v3 })

	local renderLeft = React.useCallback(function()
		return React.createElement(FlyoutLeftHeader, {
			titleText = headerText2,
			isFlyoutEntrypointEnabled = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled(),
			isAlternateEntryPointEnabled = FlyoutSidePanelIXP.isAlternateEntryPointEnabled()
		})
	end, { headerText2 })

	local v8 = v2.topBarShowSearch

	if FFlagAppChatWideAlwaysVisibleSearchBox and screenProps2 then
		v8 = false
	end

	local topBarShowCreateChatGroup = v2.topBarShowCreateChatGroup
	local topBarShowNotifications = v2.topBarShowNotifications
	local topBarShowSnoozeNotifications = v2.topBarShowSnoozeNotifications
	local notificationCount = v2.notificationCount

	local useCallback = React.useCallback
	local function fn2()
		if rightHidden then
			return nil
		end

		if FFlagEnableHeaderBarButtonsUpdate then
			local createElement = React.createElement
			local view = Foundation.View
			local filter

			if v8 then
				local createElement2 = React.createElement
				local iconButton = Foundation.IconButton
				local v9 = {
					size = Foundation.Enums.InputSize.Medium,
					isCircular = true,
					icon = Foundation.Enums.IconName.MagnifyingGlass,
					testId = 0,
					LayoutOrder = 1,
					onActivated = 0
				}
				local testId

				if FFlagDebugAppChatEnableDomLocators then
					testId = DomLocators.chatLandingTopBarIconButton("search")
				end

				v9.testId = testId

				v9.onActivated = onActivated
				filter = createElement2(iconButton, v9)
			end

			local createNewChat

			if topBarShowCreateChatGroup then
				local createElement2 = React.createElement
				local iconButton = Foundation.IconButton
				local v9 = {
					size = Foundation.Enums.InputSize.Medium,
					isCircular = true,
					icon = Foundation.Enums.IconName.PencilSquare,
					testId = 0,
					LayoutOrder = 2,
					onActivated = 0
				}
				local testId

				if FFlagDebugAppChatEnableDomLocators then
					testId = DomLocators.chatLandingTopBarIconButton("createChat")
				end

				v9.testId = testId

				v9.onActivated = onActivated2
				createNewChat = createElement2(iconButton, v9)
			end

			local notifications

			if topBarShowNotifications then
				local createElement2 = React.createElement
				local v9 = {
					notificationCount = notificationCount,
					layoutOrder = 3,
					entryPoint = 0,
					onActivated = 0,
					testId = 0,
					displayOrder = 0
				}
				local entryPoint

				if FFlagStreamNotificationBellEntryPoint then
					entryPoint = AppPage.Chat
				end

				v9.entryPoint = entryPoint
				local onActivated3

				if FFlagAppChatLandingNotifBtnTelemetry then
					onActivated3 = v7
				end

				v9.onActivated = onActivated3
				local testId

				if FFlagDebugAppChatEnableDomLocators then
					testId = DomLocators.chatLandingTopBarIconButton("notifications")
				end

				v9.testId = testId

				v9.displayOrder = displayOrder
				notifications = createElement2(StreamNotificationsBellIcon, v9)
			end

			local snoozeChatNotifications

			if topBarShowSnoozeNotifications then
				snoozeChatNotifications = React.createElement(SnoozeToastNotificationsButton, {
					layoutOrder = 4,
					size = UDim2.new(0, iconButtonWidth, 1, 0)
				})
			end

			return createElement(view, {
				tag = "row align-x-right align-y-center gap-xsmall auto-xy"
			}, {
				filter = filter,
				createNewChat = createNewChat,
				notifications = notifications,
				snoozeChatNotifications = snoozeChatNotifications
			})
		else
			local createElement = React.createElement
			local fragment = React.Fragment
			local filter = v8

			if filter then
				if FFlagDebugAppChatEnableDomLocators then
					filter = React.createElement(Foundation.IconButton, {
						size = Foundation.Enums.InputSize.Medium,
						isCircular = true,
						icon = Foundation.Enums.IconName.MagnifyingGlass,
						testId = DomLocators.chatLandingTopBarIconButton("search"),
						LayoutOrder = 1,
						onActivated = onActivated
					})
				else
					filter = React.createElement(IconButton, {
						size = UDim2.new(0, iconButtonWidth, 1, 0),
						icon = Images["icons/common/search"],
						layoutOrder = 1,
						onActivated = onActivated
					})
				end
			end

			local createNewChat = topBarShowCreateChatGroup

			if createNewChat then
				if FFlagDebugAppChatEnableDomLocators then
					createNewChat = React.createElement(Foundation.IconButton, {
						size = Foundation.Enums.InputSize.Medium,
						isCircular = true,
						icon = Foundation.Enums.IconName.PlusLarge,
						testId = DomLocators.chatLandingTopBarIconButton("createChat"),
						LayoutOrder = 2,
						onActivated = onActivated2
					})
				else
					local createElement2 = React.createElement
					local v9 = {
						size = UDim2.new(0, iconButtonWidth, 1, 0),
						icon = 0,
						layoutOrder = 2,
						onActivated = 0
					}
					local icon

					if GetFFlagIsSquadEnabled() then
						icon = Images["icons/common/plus"]
					else
						icon = Images["icons/actions/compose"]
					end

					v9.icon = icon

					v9.onActivated = onActivated2
					createNewChat = createElement2(IconButton, v9)
				end
			end

			local notifications = topBarShowNotifications

			if notifications then
				if FFlagDebugAppChatEnableDomLocators then
					local createElement2 = React.createElement
					local view = Foundation.View
					local v9 = {
						Size = UDim2.new(0, iconButtonWidth, 0, iconButtonWidth),
						tag = "row align-x-center align-y-center radius-circle",
						testId = DomLocators.chatLandingTopBarIconButton("notifications")
					}

					local createElement3 = React.createElement
					local v10 = {
						notificationCount = notificationCount,
						compactWidth = not screenProps2,
						entryPoint = 0,
						onActivated = 0,
						displayOrder = 0
					}
					local entryPoint

					if FFlagStreamNotificationBellEntryPoint then
						entryPoint = AppPage.Chat
					end

					v10.entryPoint = entryPoint
					local onActivated3

					if FFlagAppChatLandingNotifBtnTelemetry then
						onActivated3 = v7
					end

					v10.onActivated = onActivated3

					v10.displayOrder = displayOrder
					notifications = createElement2(view, v9, {
						BellIcon = createElement3(StreamNotificationsBellIcon, v10)
					})
				else
					local createElement2 = React.createElement
					local v9 = {
						notificationCount = notificationCount,
						compactWidth = not screenProps2,
						layoutOrder = 3,
						entryPoint = 0,
						onActivated = 0,
						displayOrder = 0
					}
					local entryPoint

					if FFlagStreamNotificationBellEntryPoint then
						entryPoint = AppPage.Chat
					end

					v9.entryPoint = entryPoint
					local onActivated3

					if FFlagAppChatLandingNotifBtnTelemetry then
						onActivated3 = v7
					end

					v9.onActivated = onActivated3
					v9.displayOrder = displayOrder
					notifications = createElement2(StreamNotificationsBellIcon, v9)
				end
			end

			local snoozeChatNotifications

			if topBarShowSnoozeNotifications then
				snoozeChatNotifications = React.createElement(SnoozeToastNotificationsButton, {
					layoutOrder = 4,
					size = UDim2.new(0, iconButtonWidth, 1, 0)
				})
			end

			return createElement(fragment, nil, {
				filter = filter,
				createNewChat = createNewChat,
				notifications = notifications,
				snoozeChatNotifications = snoozeChatNotifications
			})
		end
	end

	local v9

	if FFlagAppChatLandingNotifBtnTelemetry then
		v9 = v7
	else
		v9 = false
	end

	local renderRight = useCallback(fn2, {
		iconButtonWidth,
		notificationCount,
		onActivated2,
		onActivated,
		v9,
		rightHidden,
		topBarShowCreateChatGroup,
		topBarShowNotifications,
		v8,
		topBarShowSnoozeNotifications,
		screenProps2,
		displayOrder
	})

	local hideTitle = FlyoutSidePanelIXP.isFlyoutSidePanelEnabled() and not screenProps

	if FFlagAppChatSearchFadeMotion and v4 and FFlagAppChatFoundationSearchInput and not screenProps2 then
		local fadeProgress = v4.fadeProgress
		local screenProps3 = navigation.getScreenProps("topBarHeight", 0)
		local v10

		if v5 == nil then
			v10 = FFlagAppIaScrollAway and not screenProps
		else
			v10 = false
		end

		local createElement = React.createElement
		local view = Foundation.View
		local v11 = {
			Size = UDim2.new(1, 0, 0, screenProps3),
			LayoutOrder = -1,
			ZIndex = FFlagAppIaScrollAway and 2 or nil
		}
		local background

		if v10 then
			background = React.createElement(Foundation.View, {
				tag = "size-full bg-surface-0",
				testId = "ChatLandingTopBar.Background",
				Position = getScrollAwayHeaderPosition(screenProps3, screenProps),
				ZIndex = 0
			})
		end

		local createElement2 = React.createElement
		local view2 = Foundation.View
		local v12 = {
			tag = "size-full",
			testId = "ChatLandingTopBar.DefaultBar",
			GroupTransparency = fadeProgress,
			Visible = fadeProgress:map(function(p2: number): boolean
				return p2 < 1
			end)
		}

		local createElement3 = React.createElement
		local v13 = {
			screenName = screenName,
			navigation = navigation,
			renderRight = 0,
			renderLeft = 0,
			hideTitle = 0
		}

		if not v4.isDefaultLayerRendered then
			renderRight = nil
		end

		v13.renderRight = renderRight

		if not hideTitle then
			renderLeft = nil
		end

		v13.renderLeft = renderLeft
		v13.hideTitle = hideTitle
		local v14 = {
			Background = background,
			DefaultBar = createElement2(view2, v12, {
				TopBar = createElement3(ChatTopBarBase, v13)
			}),
			SearchBar = 0
		}
		local searchBar

		if v4.isSearchLayerRendered then
			searchBar = React.createElement(Foundation.View, {
				tag = "size-full",
				testId = "ChatLandingTopBar.SearchBar",
				ZIndex = 2,
				GroupTransparency = fadeProgress:map(function(p2: number)
					return 1 - p2
				end),
				Visible = shouldRenderCenter and true or fadeProgress:map(function(p2: number): boolean
					return p2 > 0
				end),
				ref = v4.searchLayerRef
			}, {
				TopBar = React.createElement(ChatTopBarBase, {
					screenName = screenName,
					navigation = navigation,
					renderCenter = renderCenter
				})
			})
		end

		v14.SearchBar = searchBar
		return createElement(view, v11, v14)
	else
		local createElement = React.createElement
		local v10 = {
			screenName = screenName,
			navigation = navigation,
			renderRight = nil,
			renderCenter = nil,
			renderLeft = nil,
			hideTitle = nil
		}

		if shouldRenderCenter then
			renderRight = nil
		end

		v10.renderRight = renderRight
		v10.renderCenter = renderCenter2

		if not hideTitle then
			renderLeft = nil
		end

		v10.renderLeft = renderLeft
		v10.hideTitle = hideTitle
		return createElement(ChatTopBarBase, v10)
	end
end

return ChatLandingTopBar

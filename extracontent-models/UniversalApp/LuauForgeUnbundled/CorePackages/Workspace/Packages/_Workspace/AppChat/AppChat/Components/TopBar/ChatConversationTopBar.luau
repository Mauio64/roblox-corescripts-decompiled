local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/EnumScreens")
local FFlagDebugAppChatEnableDomLocators = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagDebugAppChatEnableDomLocators")
local DomLocators = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/DomLocators")
local ChatTopBarBase = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/ChatTopBarBase")
local createBackFunc = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/TopBar/createBackFunc")
local GetTopBarStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetTopBarStore")
local HeaderBarTitleLeftAligned = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/HeaderBarTitleLeftAligned")
local useChatPlacementContext = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Contexts/ChatPlacementContext").useChatPlacementContext

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")
local AppHeaderBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppHeaderBar")

local SquadJoinButton = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Squads/SquadJoinButton")
local squadButtonSourceEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Squads/Enums").SquadButtonSourceEnum
local SquadComponentAccessWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Squads/SquadComponentAccessWrapper")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local fFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/FFlagFriendsCallingDebugTraceLua")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/FriendsCallingTelemetrySurface")

local v5 = if fFlagFriendsCallingClientGate_DEV then require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsCallButtonEligible") else nil

local v6 = if fFlagFriendsCallingClientGate_DEV then require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsCalling/useIsCallButtonDisabled") else nil

local getFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled

local v7 = if fFlagFriendsCallingClientGate_DEV then require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/startConversationCall") else nil

local useSignalState = SignalsReact.useSignalState

local function noOp(): nil
	return nil
end

local function ChatConversationTopBar(p2)
	local screenName = p2.screenName
	local navigation = p2.navigation

	local v8 = useSignalState((GetTopBarStore(false).getScreenTopBar(screenName)))

	local headerText = v8.headerText or {}
	local backButtonEnabled = v8.backButtonEnabled
	local isRoot = v8.isRoot
	local conversationId = v8.conversationId

	local v9 = if fFlagFriendsCallingClientGate_DEV and v5 then v5(conversationId) else false

	local v10 = if fFlagFriendsCallingClientGate_DEV then v6() else false
	local navigateToChatDetails = v8.navigateToChatDetails
	local rightPaddingOverride = v8.rightPaddingOverride
	local v11 = useChatPlacementContext()

	local v14 = if headerText.shouldLocalize then headerText.raw or nil else nil
	local v15 = useLocalization({ headerText = v14 })

	local screenProps = navigation.getScreenProps("navigateToRootStack", nil)
	local makeBackButton = AppHeaderBar.makeBackButton

	local v16 = createBackFunc({
		navigation = navigation,
		navigateToRootStack = screenProps,
		isRoot = isRoot
	})

	local v17 = if backButtonEnabled then makeBackButton(v16) else nil
	local v18

	if v7 == nil then
		v18 = nil
	else
		v18 = React.useCallback(function()
			if conversationId == nil then
				return
			end

			local v21 = if FFlagFriendsCallingDebugTraceLua then FriendsCallingTelemetrySurface.ChatConversationTopBar else nil
			v7(conversationId, v21)
		end, { conversationId })
	end

	local v19 = fFlagFriendsCallingClientGate_DEV

	if v19 then
		v19 = not (conversationId == nil) and v9
	end

	local v20 = not fFlagFriendsCallingClientGate_DEV and getFFlagIsSquadEnabled() and conversationId ~= nil
	local fn

	if v19 and v18 then
		fn = function()
			local createElement = React.createElement
			local view = Foundation.View

			local createElement2 = React.createElement
			local iconButton = Foundation.IconButton
			local v23 = {
				icon = Foundation.Enums.IconName.Phone,
				isCircular = true,
				size = Foundation.Enums.InputSize.Medium,
				onActivated = v18,
				isDisabled = v10,
				testId = 0
			}

			local v24 = if FFlagDebugAppChatEnableDomLocators then DomLocators.chatConversationTopBarButton("call") else nil
			v23.testId = v24
			return createElement(view, {
				tag = "row align-x-right align-y-center auto-xy"
			}, {
				CallButton = createElement2(iconButton, v23)
			})
		end
	else
		fn = v20 and function()
			return React.createElement(Foundation.View, {
				tag = "row align-x-right auto-xy"
			}, {
				GroupUpButton = React.createElement(
					SquadComponentAccessWrapper,
					{ parentChannelId = conversationId },
					React.createElement(SquadJoinButton, {
						conversationId = conversationId,
						isFullWidth = false,
						isInCard = false,
						layoutOrder = 0,
						onActivated = function()
							navigation.navigate(EnumScreens.SquadLobby, {
								conversationId = conversationId
							})
						end,
						shouldAnimate = true,
						shouldShowSignifier = true,
						squadButtonSource = squadButtonSourceEnum.ChatConversationScreen,
						squadLocation = v11.chatPlacement
					})
				)
			})
		end or nil
	end

	local function fn2()
		local headerText2 = headerText.shouldLocalize and v15.headerText or headerText.raw or ""
		return React.createElement(HeaderBarTitleLeftAligned, {
			renderLeft = v17,
			renderRight = fn,
			titleText = headerText2,
			conversationId = conversationId or "",
			navigateToChatDetails = navigateToChatDetails or function() end,
			ignoreRightMargin = rightPaddingOverride ~= nil
		})
	end

	return React.createElement(ChatTopBarBase, {
		screenName = screenName,
		navigation = navigation,
		renderLeft = noOp,
		renderCenter = fn2
	})
end

return ChatConversationTopBar

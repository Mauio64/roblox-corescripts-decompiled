local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local EnumScreens = require(AppChat.EnumScreens)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local DomLocators = require(AppChat.Utils.DomLocators)
local ChatTopBarBase = require(script.Parent.ChatTopBarBase)
local createBackFunc = require(script.Parent.createBackFunc)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local HeaderBarTitleLeftAligned = require(AppChat.Components.ChatConversation.HeaderBarTitleLeftAligned)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SignalsReact = require(parent.SignalsReact)
local AppHeaderBar = require(parent.AppHeaderBar)

local SquadJoinButton = require(parent.Squads.SquadJoinButton)
local Enums = require(parent.Squads.Enums)
local SquadButtonSourceEnum = Enums.SquadButtonSourceEnum
local SquadComponentAccessWrapper = require(parent.Squads.SquadComponentAccessWrapper)

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require(parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local FriendsCallingTelemetrySurface = require(parent.FriendsCalling.FriendsCallingTelemetrySurface)
local useIsCallButtonEligible

if FFlagFriendsCallingClientGate_DEV then
	useIsCallButtonEligible = require(AppChat.Hooks.useIsCallButtonEligible)
else
	useIsCallButtonEligible = nil
end

local useIsCallButtonDisabled

if FFlagFriendsCallingClientGate_DEV then
	useIsCallButtonDisabled = require(parent.FriendsCalling.useIsCallButtonDisabled)
else
	useIsCallButtonDisabled = nil
end

local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local startConversationCall

if FFlagFriendsCallingClientGate_DEV then
	startConversationCall = require(AppChat.Utils.startConversationCall)
else
	startConversationCall = nil
end

local useSignalState = SignalsReact.useSignalState

local function noOp(): nil
	return nil
end

local function ChatConversationTopBar(p)
	local screenName = p.screenName
	local navigation = p.navigation

	local v = useSignalState((GetTopBarStore(false).getScreenTopBar(screenName)))

	local headerText = v.headerText or {}
	local backButtonEnabled = v.backButtonEnabled
	local isRoot = v.isRoot
	local conversationId = v.conversationId
	local v2

	if FFlagFriendsCallingClientGate_DEV and useIsCallButtonEligible then
		v2 = useIsCallButtonEligible(conversationId)
	else
		v2 = false
	end

	local isDisabled

	if FFlagFriendsCallingClientGate_DEV then
		isDisabled = useIsCallButtonDisabled()
	else
		isDisabled = false
	end

	local navigateToChatDetails = v.navigateToChatDetails
	local rightPaddingOverride = v.rightPaddingOverride
	local v3 = useChatPlacementContext()
	local headerText3

	if headerText.shouldLocalize then
		headerText3 = headerText.raw or nil
	end

	local v4 = useLocalization({ headerText = headerText3 })

	local screenProps = navigation.getScreenProps("navigateToRootStack", nil)
	local makeBackButton = AppHeaderBar.makeBackButton

	local backFunc = createBackFunc({
		navigation = navigation,
		navigateToRootStack = screenProps,
		isRoot = isRoot
	})
	local renderLeft

	if backButtonEnabled then
		renderLeft = makeBackButton(backFunc)
	else
		renderLeft = nil
	end

	local onActivated

	if startConversationCall == nil then
		onActivated = nil
	else
		onActivated = React.useCallback(function()
			if conversationId == nil then
				return
			end

			local v5

			if FFlagFriendsCallingDebugTraceLua then
				v5 = FriendsCallingTelemetrySurface.ChatConversationTopBar
			end

			startConversationCall(conversationId, v5)
		end, { conversationId })
	end

	local v5 = FFlagFriendsCallingClientGate_DEV

	if v5 then
		v5 = not (conversationId == nil) and v2
	end

	local v6 = not FFlagFriendsCallingClientGate_DEV and GetFFlagIsSquadEnabled() and conversationId ~= nil
	local fn

	if v5 and onActivated then
		fn = function()
			local createElement = React.createElement
			local view = Foundation.View

			local createElement2 = React.createElement
			local iconButton = Foundation.IconButton
			local v7 = {
				icon = Foundation.Enums.IconName.Phone,
				isCircular = true,
				size = Foundation.Enums.InputSize.Medium,
				onActivated = onActivated,
				isDisabled = isDisabled,
				testId = 0
			}
			local testId

			if FFlagDebugAppChatEnableDomLocators then
				testId = DomLocators.chatConversationTopBarButton("call")
			end

			v7.testId = testId
			return createElement(view, { tag = "row align-x-right align-y-center auto-xy" }, {
				CallButton = createElement2(iconButton, v7)
			})
		end
	else
		fn = v6 and function()
			return React.createElement(Foundation.View, { tag = "row align-x-right auto-xy" }, {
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
						squadButtonSource = SquadButtonSourceEnum.ChatConversationScreen,
						squadLocation = v3.chatPlacement
					})
				)
			})
		end or nil
	end

	local function fn2()
		local headerText2 = headerText.shouldLocalize and v4.headerText or headerText.raw or ""
		return React.createElement(HeaderBarTitleLeftAligned, {
			renderLeft = renderLeft,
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

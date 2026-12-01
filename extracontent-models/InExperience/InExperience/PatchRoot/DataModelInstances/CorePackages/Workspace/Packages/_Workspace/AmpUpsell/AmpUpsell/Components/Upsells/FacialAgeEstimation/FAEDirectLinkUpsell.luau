local parent = script:FindFirstAncestor("AmpUpsell").Parent

local React = require(parent.React)

local RoactServiceTags = require(parent.RoactServiceTags)
local AppLinking = RoactServiceTags.AppLinking
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RobloxAppHooks2 = require(parent.RobloxAppHooks)
local useScreenSize = RobloxAppHooks2.useScreenSize
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local UIBlox = require(parent.UIBlox)
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images

local Foundation = require(parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

local AuthAnalytics = require(parent.AuthAnalytics)
local authButtonClick = AuthAnalytics.Events.authButtonClick

local SharedFlags = require(parent.SharedFlags)
local FFlagAgeVerificationFocusNav = SharedFlags.FFlagAgeVerificationFocusNav

local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior
local FocusNavigationUtils

if FFlagAgeVerificationFocusNav then
	FocusNavigationUtils = require(parent.FocusNavigationUtils)
end

local InputHandlers

if FFlagAgeVerificationFocusNav then
	InputHandlers = require(parent.InputHandlers)
else
	InputHandlers = nil
end

local focusNavigableSurfaceIdentifierEnum

if FFlagAgeVerificationFocusNav then
	focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
else
	focusNavigableSurfaceIdentifierEnum = nil
end

local focusNavigationEventNameEnum

if FFlagAgeVerificationFocusNav then
	focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
else
	focusNavigationEventNameEnum = nil
end

local useFocusRoot

if FFlagAgeVerificationFocusNav then
	useFocusRoot = FocusNavigationUtils.useFocusRoot
else
	useFocusRoot = nil
end

local navigateBacks

if FFlagAgeVerificationFocusNav then
	navigateBacks = {}
	navigateBacks[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack
	navigateBacks[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
else
	navigateBacks = nil
end

local function FAEDirectLinkUpsell(props)
	local webLink = props.webLink
	local onCancel = props.onCancel
	local sessionId = props.sessionId
	local entryPointEventCtx = props.entryPointEventCtx

	local screenSize = useScreenSize()
	local v = useTokens()
	local v2 = useRoactService(AppLinking)

	local v3 = useLocalization({
		title = "Amp.FAEUpsell.Modal.ExternalLink.Title",
		bodyText = "Amp.FAEUpsell.Modal.ExternalLink.Text",
		startBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonStart",
		cancelBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonCancel"
	})

	local onActivated = React.useCallback(function()
		authButtonClick(entryPointEventCtx, "startFaeNonNative", sessionId)
		v2:openURL(webLink)
	end, { v2, webLink, sessionId, entryPointEventCtx })

	local v4 = React.useCallback(function()
		authButtonClick(entryPointEventCtx, "cancelFaeNonNative", sessionId)
		onCancel()
	end, { onCancel, sessionId, entryPointEventCtx })
	local buttonRef, ref

	if FFlagAgeVerificationFocusNav then
		local eventHandlers = React.useMemo(function()
			return {
				[focusNavigationEventNameEnum.NavigateBack] = {
					handler = InputHandlers.onRelease(function(object)
						v4()
						object:cancel()
					end)
				}
			}
		end, { v4 })

		buttonRef, ref = useDefaultFocusBehavior((useFocusRoot({
			surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
			shouldRestoreFocus = false,
			eventMap = navigateBacks,
			eventHandlers = eventHandlers
		})))
	end

	local createElement = React.createElement
	local v5 = {
		title = v3.title,
		screenSize = screenSize,
		onCloseClicked = v4,
		buttonStackProps = 0
	}

	local buttonStackProps = {
		forcedFillDirection = Enum.FillDirection.Vertical,
		disableGamepadRefs = FFlagAgeVerificationFocusNav and true or nil,
		buttons = 0
	}

	local v6 = {
		buttonType = ButtonType.Secondary,
		props = { onActivated = v4, text = v3.cancelBtn }
	}

	local v7 = { buttonType = ButtonType.PrimaryContextual, props = 0 }
	local props2 = {
		icon = Images["icons/navigation/externallink_medium"],
		onActivated = onActivated,
		text = v3.startBtn,
		buttonRef = 0
	}

	if not FFlagAgeVerificationFocusNav then
		buttonRef = nil
	end

	props2.buttonRef = buttonRef
	v7.props = props2
	buttonStackProps.buttons = { v6, v7 }
	v5.buttonStackProps = buttonStackProps
	local element = createElement(PartialPageModal, v5, {
		ViewFrame = React.createElement(
			"Frame",
			{
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 0)
			},
			{
				UIListLayout = React.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					VerticalAlignment = Enum.VerticalAlignment.Center
				}),
				OuterPadding = React.createElement("UIPadding", {
					PaddingTop = UDim.new(0, v.Padding.XXLarge),
					PaddingBottom = UDim.new(0, v.Padding.XXLarge)
				}),
				BodyText = React.createElement(Text, {
					tag = "auto-y grow size-full-0 text-align-x-left text-wrap",
					Text = v3.bodyText,
					LayoutOrder = 1
				})
			}
		)
	})

	if FFlagAgeVerificationFocusNav then
		return React.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			SelectionGroup = true,
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
			ref = ref
		}, { Modal = element })
	end

	return element
end

return FAEDirectLinkUpsell

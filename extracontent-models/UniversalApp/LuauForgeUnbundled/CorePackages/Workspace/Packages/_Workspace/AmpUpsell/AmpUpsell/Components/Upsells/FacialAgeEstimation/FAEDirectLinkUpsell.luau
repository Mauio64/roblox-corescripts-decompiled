local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/React")

local appLinking = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/RoactServiceTags").AppLinking
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/RobloxAppHooks").useRoactService
local useScreenSize = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/RobloxAppHooks").useScreenSize
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/Localization").Hooks.useLocalization

local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/UIBlox")
local partialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local buttonType = UIBlox.App.Button.Enum.ButtonType
local images = UIBlox.App.ImageSet.Images

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/Foundation")
local text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens

local authButtonClick = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/AuthAnalytics").Events.authButtonClick

local fFlagAgeVerificationFocusNav = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/SharedFlags").FFlagAgeVerificationFocusNav

local useDefaultFocusBehavior = require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/ReactFocusNavigation").useDefaultFocusBehavior

local v5 = if fFlagAgeVerificationFocusNav then require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/FocusNavigationUtils") else nil

local v6 = if fFlagAgeVerificationFocusNav then require("@game/CorePackages/Workspace/Packages/_Workspace/AmpUpsell/InputHandlers") else nil

local focusNavigableSurfaceIdentifierEnum = if fFlagAgeVerificationFocusNav then v5.FocusNavigableSurfaceIdentifierEnum else nil

local focusNavigationEventNameEnum = if fFlagAgeVerificationFocusNav then v5.FocusNavigationEventNameEnum else nil

local useFocusRoot = if fFlagAgeVerificationFocusNav then v5.useFocusRoot else nil
local navigateBacks

if fFlagAgeVerificationFocusNav then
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

	local v7 = useScreenSize()
	local v8 = useTokens()
	local v9 = useRoactService(appLinking)

	local v10 = useLocalization({
		title = "Amp.FAEUpsell.Modal.ExternalLink.Title",
		bodyText = "Amp.FAEUpsell.Modal.ExternalLink.Text",
		startBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonStart",
		cancelBtn = "Amp.FAEUpsell.Modal.ExternalLink.ButtonCancel"
	})

	local v11 = React.useCallback(function()
		authButtonClick(entryPointEventCtx, "startFaeNonNative", sessionId)
		v9:openURL(webLink)
	end, { v9, webLink, sessionId, entryPointEventCtx })

	local v12 = React.useCallback(function()
		authButtonClick(entryPointEventCtx, "cancelFaeNonNative", sessionId)
		onCancel()
	end, { onCancel, sessionId, entryPointEventCtx })
	local v13, v14

	if fFlagAgeVerificationFocusNav then
		local v15 = React.useMemo(function()
			return {
				[focusNavigationEventNameEnum.NavigateBack] = {
					handler = v6.onRelease(function(object)
						v12()
						object:cancel()
					end)
				}
			}
		end, { v12 })

		v13, v14 = useDefaultFocusBehavior((useFocusRoot({
			surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
			shouldRestoreFocus = false,
			eventMap = navigateBacks,
			eventHandlers = v15
		})))
	end

	local createElement = React.createElement
	local v16 = {
		title = v10.title,
		screenSize = v7,
		onCloseClicked = v12,
		buttonStackProps = 0
	}

	local v17 = {
		forcedFillDirection = Enum.FillDirection.Vertical,
		disableGamepadRefs = fFlagAgeVerificationFocusNav and true or nil,
		buttons = 0
	}

	local v19 = {
		buttonType = buttonType.Secondary,
		props = { onActivated = v12, text = v10.cancelBtn }
	}

	local v20 = { buttonType = buttonType.PrimaryContextual, props = 0 }
	local v21 = {
		icon = images["icons/navigation/externallink_medium"],
		onActivated = v11,
		text = v10.startBtn,
		buttonRef = 0
	}

	if not fFlagAgeVerificationFocusNav then
		v13 = nil
	end

	v21.buttonRef = v13
	v20.props = v21
	v17.buttons = { v19, v20 }
	v16.buttonStackProps = v17
	local element = createElement(partialPageModal, v16, {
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
					PaddingTop = UDim.new(0, v8.Padding.XXLarge),
					PaddingBottom = UDim.new(0, v8.Padding.XXLarge)
				}),
				BodyText = React.createElement(text, {
					tag = "auto-y grow size-full-0 text-align-x-left text-wrap",
					Text = v10.bodyText,
					LayoutOrder = 1
				})
			}
		)
	})

	if fFlagAgeVerificationFocusNav then
		return React.createElement("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			SelectionGroup = true,
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
			ref = v14
		}, { Modal = element })
	end

	return element
end

return FAEDirectLinkUpsell

local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local React = require(CorePackages.Packages.React)

local UIBlox = require(CorePackages.Packages.UIBlox)
local withStyle = UIBlox.Style.withStyle
local buttonType = UIBlox.App.Button.Enum.ButtonType
local linkButton = UIBlox.App.Button.LinkButton
local partialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local getPartialPageModalMiddleContentWidth = UIBlox.App.Dialog.Modal.getPartialPageModalMiddleContentWidth
local AuthCommon = require("@game/CorePackages/Workspace/Packages/AuthCommon")
local authStatefulRoundCornerBorder = AuthCommon.Components.AuthStatefulRoundCornerBorder
local textInputBoxWithBorder = AuthCommon.Components.TextInputBoxWithBorder
local v5 = AuthCommon.Components.ScrollablePartialPageModal
local getPartialPageModalMaxMiddleHeight = AuthCommon.Components.getPartialPageModalMaxMiddleHeight
local imageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local getImageData = require("@game/CorePackages/Workspace/Packages/RobloxAppAssets").GetImageData
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens

local Cryo = require(CorePackages.Packages.Cryo)
local FitChildren = require("@game/CorePackages/Workspace/Packages/_Index/PeekView/PeekView/FitChildren")
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FitFrame = require(CorePackages.Packages.FitFrame)
local fitTextLabel = FitFrame.FitTextLabel

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local getFFlagEnableAuthsecImageUpdate = SharedFlags.GetFFlagEnableAuthsecImageUpdate
local fFlagScrollVerificationUpsellModalContent = SharedFlags.FFlagScrollVerificationUpsellModalContent

if not fFlagScrollVerificationUpsellModalContent then
	v5 = partialPageModal
end

local UserInputService = game:GetService("UserInputService")

local module4 = require("@luauforge/deferred/irB")

local extended = Roact.PureComponent:extend("EmailVerificationUpsellStep")

local images = UIBlox.App.ImageSet.Images
local iconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSizeUDim2 = UIBlox.App.ImageSet.getIconSizeUDim2

local iconsgraphiclock_xxlarge = images["icons/graphic/lock_xxlarge"]
local iconSizeUDim2 = getIconSizeUDim2(iconSize.XLarge)

extended.defaultProps = {
	shouldShowPrivacyPolicyLink = function(): boolean
		return false
	end,
	primaryButtonType = buttonType.PrimarySystem,
	secondaryButtonType = buttonType.Secondary
}

function extended:init()
	self.state = { onScreenKeyboardHeight = 0 }

	if fFlagScrollVerificationUpsellModalContent then
		function self.onMaxMiddleHeightChanged(p2)
			if self.state.maxMiddleHeight ~= p2 then
				self:setState({ maxMiddleHeight = p2 })
			end
		end
	end

	function self.getLinks()
		local props = self.props
		local mapped = Cryo.List.map(props.links, function(props2, p2)
			return Roact.createElement(module4, {
				textKey = props2.textKey,
				layoutOrder = p2,
				onActivatedCallback = props2.onClicked,
				isPrimaryLink = props2.isPrimaryLink,
				testId = "auth-signup-upsell-link-" .. tostring(p2)
			})
		end)

		return Roact.createFragment(mapped)
	end

	function self.getEnvelopeIconImage(p2): string
		if p2 == Foundation.Enums.ColorMode.Dark then
			return "icons/graphic/envelope_dark"
		end

		return "icons/graphic/envelope_light"
	end

	function self.getButtonStackProps()
		local props = self.props

		local primaryButtonText = props.primaryButtonText
		local secondaryButtonText = props.secondaryButtonText
		local onPrimaryButtonActivated = props.onPrimaryButtonActivated
		local onSecondaryButtonActivated = props.onSecondaryButtonActivated
		local primaryButtonType = props.primaryButtonType
		local secondaryButtonType = props.secondaryButtonType

		local isPrimaryButtonDisabled = self.state.isPrimaryButtonDisabled
		local joined = primaryButtonText and {
			{
				buttonType = primaryButtonType,
				props = {
					onActivated = onPrimaryButtonActivated,
					text = primaryButtonText,
					isDisabled = isPrimaryButtonDisabled
				}
			}
		} or {}

		if secondaryButtonText then
			joined = Cryo.List.join({
				{
					buttonType = secondaryButtonType,
					props = {
						onActivated = onSecondaryButtonActivated,
						text = secondaryButtonText
					}
				}
			}, joined)
		end

		return {
			buttonHeight = 48,
			forcedFillDirection = Enum.FillDirection.Vertical,
			buttons = joined
		}
	end

	function self.getUpdatedModalMiddleContent(props, p2)
		local props2 = self.props
		local errorMessage = props2.errorMessage
		local v6 = errorMessage and errorMessage ~= ""
		local default = authStatefulRoundCornerBorder.BorderState.Default

		local createElement = React.createElement
		local v8 = {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			BorderSizePixel = 0
		}

		local v9 = {
			ContentPadding = React.createElement("UIPadding", {
				PaddingTop = UDim.new(0, 24)
			}),
			ListLayout = React.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, 24)
			}),
			BodyText = React.createElement(fitTextLabel, {
				LayoutOrder = 2,
				BackgroundTransparency = 1,
				Text = props2.bodyText,
				TextSize = props.Font.Body.RelativeSize * props.Font.BaseSize,
				TextColor3 = props.Theme.TextDefault.Color,
				TextTransparency = props.Theme.TextDefault.Transparency,
				Font = normalizeFontFace(props.Tokens.Typography.BodyLarge.Font),
				TextXAlignment = Enum.TextXAlignment.Left,
				width = UDim.new(0, p2),
				TextWrapped = true,
				Size = UDim2.new(0, p2, 0, 0)
			}),
			TextBox = 0,
			LegalLinks = 0,
			Links = 0
		}

		local v10 = props2.textInputType

		if v10 then
			local createElement2 = React.createElement
			local v12 = {
				textInputType = props2.textInputType,
				textInputHeight = 48,
				layoutOrder = 3,
				borderState = default,
				textBarColor = props.Theme.BackgroundMuted.Color,
				placeholderText = props2.textFieldPlaceholderText,
				placeholderTextColor = props.Theme.TextMuted.Color,
				onChangeTextCallback = props2.onChangeTextCallback,
				onFocused = props2.onEmailFocused,
				labelText = props2.textFieldLabelText,
				labelTextColor = props.Theme.TextDefault.Color,
				errorText = 0,
				Size = 0
			}

			if not v6 then
				errorMessage = nil
			end

			v12.errorText = errorMessage
			v12.Size = UDim2.new(1, 0, 0, 0)
			v10 = createElement2(textInputBoxWithBorder, v12)
		end

		v9.TextBox = v10

		local v11 = if props2.shouldShowPrivacyPolicyLink() then React.createElement(
			"Frame",
			{
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = 4
			},
			{
				Padding = React.createElement("UIPadding", {
					PaddingBottom = UDim.new(0, 12)
				}),
				LinksList = React.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					FillDirection = Enum.FillDirection.Horizontal,
					Padding = UDim.new(0, 24)
				}),
				TermsButton = React.createElement(module4, {
					textKey = props2.termsOfServiceLinkKey,
					onActivatedCallback = props2.onTermsOfServiceLinkActivated,
					isPrimaryLink = false,
					textPadding = 0,
					layoutOrder = 1,
					shouldUseAutomaticSize = true,
					testId = "auth-signup-upsell-terms"
				}),
				PrivacyPolicyButton = props2.shouldShowPrivacyPolicyLink() and React.createElement(module4, {
					textKey = props2.privacyPolicyLinkKey,
					onActivatedCallback = props2.onPrivacyPolicyLinkActivated,
					isPrimaryLink = false,
					textPadding = 0,
					layoutOrder = 2,
					shouldUseAutomaticSize = true,
					testId = "auth-signup-upsell-privacy"
				})
			}
		) else nil
		v9.LegalLinks = v11

		v9.Links = props2.links and React.createElement("Frame", {
			Size = UDim2.new(1, 0, 0, #props2.links * 36),
			BackgroundTransparency = 1,
			LayoutOrder = 5
		}, {
			LinksList = React.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				Padding = UDim.new(0, 12)
			}),
			self.getLinks()
		})
		return createElement("Frame", v8, v9)
	end

	function self.getIcon(p2, p3, p4)
		local props = self.props

		if getFFlagEnableAuthsecImageUpdate() then
			return Roact.createElement("Frame", {
				LayoutOrder = 1,
				Size = UDim2.new(0, p2, 0, p3 - p4),
				BackgroundTransparency = 1
			}, {
				Image = Roact.createElement(imageSetLabel, {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(0, p2, 0, p3),
					ScaleType = Enum.ScaleType.Fit,
					BackgroundTransparency = 1,
					LayoutOrder = 1,
					Image = images[self.getEnvelopeIconImage(props.tokens.Config.ColorMode.Name)]
				})
			})
		end

		return Roact.createElement(imageSetLabel, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			Size = UDim2.new(0, 100, 0, 100),
			ScaleType = Enum.ScaleType.Fit,
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			Image = getImageData("LuaApp/graphic/verificationUpsellModal") or "LuaApp/graphic/verificationUpsellModal"
		})
	end
end

function extended:didMount()
	self.keyboardVisibleChanged = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"):Connect(function()
		local y = UserInputService.OnScreenKeyboardVisible and UserInputService.OnScreenKeyboardSize.Y or 0

		self:setState({ onScreenKeyboardHeight = y })
	end)
end

function extended:willUnmount()
	if self.keyboardVisibleChanged then
		self.keyboardVisibleChanged:disconnect()
	end

	self.keyboardVisibleChanged = nil
end

function extended.render(data)
	local props = data.props
	local screenSize = props.screenSize
	local partialPageModalMiddleContentWidth = getPartialPageModalMiddleContentWidth(screenSize.X)
	local v6 = data.state.onScreenKeyboardHeight > 0

	local v7 = props.tokens.Size.Size_2000 * 4
	local v8 = props.tokens.Size.Size_2200 * 2
	local size_1200 = props.tokens.Size.Size_1200

	local title = props.title
	local bodyText = props.bodyText
	local textInputType = props.textInputType
	local textFieldLabelText = props.textFieldLabelText
	local textFieldPlaceholderText = props.textFieldPlaceholderText
	local errorMessage = props.errorMessage
	local links = props.links
	local onEmailFocused = props.onEmailFocused

	local onChangeTextCallback = props.onChangeTextCallback
	local onCloseClickedCallback = props.onCloseClickedCallback

	local isEmailModalCalledFromHomePage = props.isEmailModalCalledFromHomePage
	local v9 = errorMessage and errorMessage ~= ""
	local v10 = authStatefulRoundCornerBorder.BorderState.Default

	if v9 then
		v10 = authStatefulRoundCornerBorder.BorderState.Error
	end

	local v11 = fFlagScrollVerificationUpsellModalContent
		and (data.state.maxMiddleHeight or getPartialPageModalMaxMiddleHeight({
			screenSize = screenSize,
			buttonStackProps = data.getButtonStackProps()
		})) < 300

	return withStyle(function(props2)
		local createElement = Roact.createElement
		local v13 = {
			title = title,
			screenSize = screenSize,
			position = v6 and UDim2.new(0.5, 0, 1, -data.state.onScreenKeyboardHeight) or nil,
			anchorPoint = v6 and Vector2.new(0.5, 1) or nil,
			buttonStackProps = data.getButtonStackProps(),
			onCloseClicked = onCloseClickedCallback,
			onMaxMiddleHeightChanged = 0,
			scrollResetKey = 0
		}

		local v14 = if fFlagScrollVerificationUpsellModalContent then data.onMaxMiddleHeightChanged else nil
		v13.onMaxMiddleHeightChanged = v14

		v13.scrollResetKey = if fFlagScrollVerificationUpsellModalContent then bodyText else nil
		local v17

		if props.useUpdatedModalDesign then
			v17 = data.getUpdatedModalMiddleContent(props2, partialPageModalMiddleContentWidth)
		else
			local createElement2 = Roact.createElement
			local fitFrame = FitChildren.FitFrame
			local v18 = {
				BackgroundTransparency = 1,
				fitAxis = FitChildren.FitAxis.Height,
				Size = UDim2.new(1, 0, 0, 0)
			}
			local v19 = {
				ContentPadding = Roact.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 24),
					PaddingBottom = UDim.new(0, 24)
				}),
				ListLayout = Roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Padding = UDim.new(0, 24)
				}),
				UIBloxLockImage = isEmailModalCalledFromHomePage and Roact.createElement(imageSetLabel, {
					Size = iconSizeUDim2,
					BackgroundTransparency = 1,
					LayoutOrder = 1,
					ScaleType = Enum.ScaleType.Fit,
					Image = iconsgraphiclock_xxlarge,
					ImageColor3 = props2.Theme.UIEmphasis.Color,
					ImageTransparency = 0
				}),
				Icon = not isEmailModalCalledFromHomePage and not v11 and data.getIcon(v7, v8, size_1200),
				BodyText = Roact.createElement(fitTextLabel, {
					LayoutOrder = 2,
					BackgroundTransparency = 1,
					Text = bodyText,
					TextSize = props2.Font.Body.RelativeSize * props2.Font.BaseSize,
					TextColor3 = props2.Theme.TextDefault.Color,
					TextTransparency = props2.Theme.TextDefault.Transparency,
					Font = normalizeFontFace(props2.Tokens.Typography.BodyLarge.Font),
					TextXAlignment = Enum.TextXAlignment.Center,
					width = UDim.new(0, partialPageModalMiddleContentWidth),
					TextWrapped = true,
					Size = UDim2.new(0, partialPageModalMiddleContentWidth, 0, 0)
				}),
				TextBox = 0,
				PrivacyPolicyButton = 0,
				Links = 0
			}

			local v20 = textInputType

			if v20 then
				v20 = Roact.createElement(textInputBoxWithBorder, {
					textInputType = textInputType,
					textInputHeight = 36,
					layoutOrder = 3,
					borderState = v10,
					placeholderText = textFieldPlaceholderText,
					onChangeTextCallback = onChangeTextCallback,
					onFocused = onEmailFocused,
					labelText = textFieldLabelText,
					errorText = if v9 then errorMessage else nil,
					Size = UDim2.new(1, 0, 0, 0)
				})
			end

			v19.TextBox = v20

			v19.PrivacyPolicyButton = props.shouldShowPrivacyPolicyLink()
				and Roact.createElement(linkButton, {
					text = props.privacyPolicyLinkText,
					onActivated = props.onPrivacyPolicyLinkActivated,
					layoutOrder = 4,
					fontStyle = "CaptionBody"
				})

			v19.Links = links and Roact.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, #links * 36),
				BackgroundTransparency = 1,
				LayoutOrder = 5
			}, {
				LinksList = Roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
					Padding = UDim.new(0, 12)
				}),
				TopPadding = Roact.createElement("UIPadding", {
					PaddingTop = UDim.new(0, 24)
				}),
				data.getLinks()
			})
			v17 = createElement2(fitFrame, v18, v19)
		end

		return createElement(v5, v13, { Middle = v17 })
	end)
end

local v6 = RoactRodux.connect(function(p2, p3)
	return { screenSize = p2.ScreenSize }
end)(extended)

return function(p2)
	local v7 = useTokens()

	return React.createElement(v6, Cryo.Dictionary.join(p2, { tokens = v7 }))
end

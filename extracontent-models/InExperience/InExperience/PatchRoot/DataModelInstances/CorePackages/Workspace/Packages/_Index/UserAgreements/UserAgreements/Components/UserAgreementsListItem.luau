local parent = script.Parent.Parent
local parent2 = parent.Parent
local dependencies = require(parent.dependencies)

local TextService = game:GetService("TextService")

local roact = dependencies.Roact
local roactRodux = dependencies.RoactRodux
local uiBlox = dependencies.UIBlox
local foundation = dependencies.Foundation
local text = foundation.Text
local icon = foundation.Icon
local enums = foundation.Enums
local t = dependencies.t

local robloxAppEnums = dependencies.RobloxAppEnums
local appPage = robloxAppEnums.AppPage
local roactServices = dependencies.RoactServices.RoactServices
local appLinking = dependencies.RoactServiceTags.AppLinking
local navigateDown = dependencies.NavigationRodux.Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = dependencies.SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if fFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent2.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local notificationType = robloxAppEnums.NotificationType
local withStyle = uiBlox.Core.Style.withStyle
local argCheck = dependencies.ArgCheck
local DEPRECATED_ImageSetLabel = require(script.Parent.DEPRECATED_ImageSetLabel)

local withLocalization = dependencies.Localization.withLocalization

local fFlagEnableModularizedUserAgreementsList = dependencies.SharedFlags.FFlagEnableModularizedUserAgreementsList
local getFFlagVngTOSRevisedEnabled = dependencies.SharedFlags.GetFFlagVngTOSRevisedEnabled
local fFlagKISAUserAgreementsRedesign = dependencies.SharedFlags.FFlagKISAUserAgreementsRedesign
local defineFastFlag = game:DefineFastFlag("TrimLongTitleForTOSEnabled", false)

local roactAppPolicy = dependencies.UniversalAppPolicy.RoactAppPolicy

local fitFrame = dependencies.FitFrame
local imageSetLabel = uiBlox.Core.ImageSet.ImageSetLabel
local images = uiBlox.App.ImageSet.Images
local styledTextLabel = uiBlox.App.Text.StyledTextLabel

local v = game:DefineFastFlag("FixLocalizationOfStudioTermsForVNGSKU", false)
	and {
		TermsOfService = "CommonUI.UserAgreements.Popup.Agreement.TermsOfService",
		PrivacyPolicy = "CommonUI.UserAgreements.Popup.Agreement.PrivacyPolicy",
		StudioTermsForVNGSKU = "CommonUI.UserAgreements.Popup.Agreement.StudioTermsForVNGSKU"
	}
	or {
		TermsOfService = "CommonUI.UserAgreements.Popup.Agreement.TermsOfService",
		PrivacyPolicy = "CommonUI.UserAgreements.Popup.Agreement.PrivacyPolicy"
	}

if game:DefineFastFlag("FixLocalizationOfMissingAgreementTitles", false) then
	v.PersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.PersonalInformationPolicy"

	v.ThirdPartyPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.ThirdPartyPersonalInformationPolicy"

	v.TransferPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.TransferPersonalInformationPolicy"

	v.OptionalPersonalInformationPolicy = "CommonUI.UserAgreements.Popup.Agreement.OptionalPersonalInformationPolicy"
end

local extended = roact.PureComponent:extend("UserAgreementsListItem")

local function createImageElement(p, p2, image, right: number, theme, useExternalLinkArrow, useChevronArrow)
	if useChevronArrow then
		return roact.createElement(icon, {
			name = enums.IconName.ChevronLargeRight,
			size = enums.IconSize.Medium,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -right, 0.5, 0)
		})
	end

	if fFlagKISAUserAgreementsRedesign then
		local createElement = roact.createElement
		local name

		if useExternalLinkArrow then
			name = enums.IconName.ArrowUpRightFromSquare
		else
			name = enums.IconName.ArrowLargeRight
		end

		local size

		if useExternalLinkArrow then
			size = enums.IconSize.Small
		else
			size = enums.IconSize.Medium
		end

		local v2 = { name = name, size = size, AnchorPoint = Vector2.new(1, 0.5), Position = 0 }
		local v3

		if useExternalLinkArrow then
			v3 = -math.floor(right * 0.75)
		else
			v3 = -right
		end

		v2.Position = UDim2.new(1, v3, 0.5, 0)
		return createElement(icon, v2)
	else
		local createElement = roact.createElement
		local v2 = {
			AnchorPoint = Vector2.new(1, 0.5),
			Size = UDim2.new(0, 14 * p2, 0, 14 * p2),
			Position = UDim2.new(1, -right, 0.5, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Image = image,
			ImageColor3 = 0,
			ImageTransparency = 0
		}
		local imageColor

		if fFlagEnableModularizedUserAgreementsList then
			imageColor = theme.UIEmphasis.Color
		else
			imageColor = theme.SecondaryDefault.Color
		end

		v2.ImageColor3 = imageColor

		v2.ImageTransparency = fFlagEnableModularizedUserAgreementsList and 0 or theme.SecondaryDefault.Transparency
		return createElement(p, v2)
	end
end

local strictInterface = t.strictInterface
local v2 = {
	LayoutOrder = t.integer,
	Size = 0,
	agreement = 0,
	minHeight = 0,
	widthOffset = 0,
	agreementTitleKey = 0,
	margin = 0,
	navigateDown = 0,
	agreementTypeExists = 0,
	useExternalBrowserForDisclaimerLinks = 0,
	linking = 0,
	hideLink = 0,
	checkBoxPresent = 0,
	useMutedText = 0,
	useExternalLinkArrow = 0,
	useChevronArrow = 0,
	useBoldTitle = 0
}
local size

if not getFFlagVngTOSRevisedEnabled() then
	size = t.UDim2
end

v2.Size = size
v2.agreement = t.strictInterface({
	id = t.string,
	agreementType = t.string,
	clientType = t.string,
	displayUrl = t.string,
	regulationType = t.string,
	agreementBodyText = t.optional(t.string)
})

v2.minHeight = t.optional(t.integer)
v2.widthOffset = t.optional(t.integer)
v2.agreementTitleKey = t.optional(t.string)
v2.margin = t.optional(t.strictInterface({
	top = t.integer,
	right = t.integer,
	bottom = t.integer,
	left = t.integer
}))

v2.navigateDown = t.callback
v2.agreementTypeExists = t.optional(t.boolean)

v2.useExternalBrowserForDisclaimerLinks = t.optional(t.boolean)
v2.linking = t.optional(t.table)
v2.hideLink = t.optional(t.boolean)
v2.checkBoxPresent = t.optional(t.boolean)
v2.useMutedText = t.optional(t.boolean)
v2.useExternalLinkArrow = t.optional(t.boolean)
v2.useChevronArrow = t.optional(t.boolean)
v2.useBoldTitle = t.optional(t.boolean)
extended.validateProps = strictInterface(v2)

extended.defaultProps = { margin = fitFrame.Rect.square(0), agreementTypeExists = false }

function openExternalBrowser(object, p)
	argCheck.isNotNil(object, "linking")
	argCheck.isType(p, "string", "url")

	object:openURL(p)
end

function extended:init()
	local binding, updateButtonPressed = roact.createBinding(false)
	self.buttonPressed = binding
	self.updateButtonPressed = updateButtonPressed

	function self.onButtonInputBegan(_, p)
		if p.UserInputType == Enum.UserInputType.Touch or p.UserInputType == Enum.UserInputType.MouseButton1 then
			if self.buttonPressed:getValue() then
				return
			end

			self.updateButtonPressed(true)
		end
	end

	function self.onButtonInputEnded()
		if self.buttonPressed:getValue() then
			self.updateButtonPressed(false)
		end
	end

	function self.showLinkText(): boolean
		if fFlagEnableModularizedUserAgreementsList then
			return not (self.props.hideLink or self.props.agreementTypeExists)
		end

		return not self.props.agreementTypeExists
	end
end

function extended:renderWithProviders(p, props)
	local layoutOrder = self.props.LayoutOrder
	local size2 = self.props.Size
	local minHeight = self.props.minHeight or 55
	local widthOffset = self.props.widthOffset or 0
	local margin = self.props.margin
	local agreement = self.props.agreement
	local checkBoxPresent = self.props.checkBoxPresent or false
	local useMutedText = self.props.useMutedText or false
	local useExternalLinkArrow = self.props.useExternalLinkArrow or false
	local useChevronArrow = self.props.useChevronArrow or false
	local useBoldTitle = self.props.useBoldTitle or false

	local font = props.Font
	local theme = props.Theme
	local tokens = props.Tokens

	local v3 = -(margin.left + margin.right + 14)
	local textSize

	if fFlagEnableModularizedUserAgreementsList and checkBoxPresent then
		textSize = tokens.FontSize.FontSize_350
	else
		textSize = font.BaseSize * font.Header2.RelativeSize
	end

	local lineHeight = 20 / textSize
	local textSize2 = font.BaseSize * font.CaptionHeader.RelativeSize
	local lineHeight2 = 14 / textSize2

	local displayUrl = agreement.displayUrl
	local agreementTitle = p.agreementTitle

	local shortTitle = p.shortTitle

	if getFFlagVngTOSRevisedEnabled() and self.state.titleTextWidth and self.state.titleTextWidth > 100 then
		minHeight = math.max(
			minHeight,
			TextService:GetTextSize(
				agreementTitle,
				textSize,
				font.Body.Font,
				Vector2.new(self.state.titleTextWidth, 1e999)
			).Y + 20 + margin.top + margin.bottom
		)
	end

	local v4, v5, v6

	if fFlagEnableModularizedUserAgreementsList then
		v4 = imageSetLabel

		v5 = images["icons/navigation/pushRight"]
		v6 = 3
	else
		v4 = DEPRECATED_ImageSetLabel
		v6 = 1
		v5 = "LuaApp/icons/navigation/pushRight_small"
	end

	local createElement = roact.createElement

	if getFFlagVngTOSRevisedEnabled() then
		size2 = UDim2.new(1, widthOffset, 0, minHeight)
	end

	local v7 = {
		LayoutOrder = layoutOrder,
		Size = size2,
		AutoButtonColor = false,
		BackgroundColor3 = props.Theme.BackgroundOnPress.Color,
		BackgroundTransparency = self.buttonPressed:map(function(p2)
			return p2 and props.Theme.BackgroundOnPress.Transparency or 1
		end),
		BorderSizePixel = 0,
		[roact.Event.InputBegan] = self.onButtonInputBegan,
		[roact.Event.InputEnded] = self.onButtonInputEnded,
		[roact.Event.Activated] = function()
			if self.props.useExternalBrowserForDisclaimerLinks then
				openExternalBrowser(self.props.linking, displayUrl)
				return
			end

			local title = agreementTitle

			if defineFastFlag and string.len(agreementTitle) > 30 then
				title = (shortTitle == nil or shortTitle == "") and "Terms" or shortTitle
			end

			self.props.navigateDown({
				name = appPage.GenericWebPage,
				detail = displayUrl,
				extraProps = {
					title = title,
					notificationType = notificationType.OPEN_CUSTOM_WEBVIEW
				}
			})
		end
	}

	local createElement2 = roact.createElement
	local v8 = {
		PaddingTop = UDim.new(0, margin.top),
		PaddingBottom = UDim.new(0, margin.bottom),
		PaddingLeft = UDim.new(0, margin.left),
		PaddingRight = 0
	}
	local udim

	if fFlagEnableModularizedUserAgreementsList and checkBoxPresent then
		local v9

		if useExternalLinkArrow then
			v9 = math.floor(margin.right * 2 * 0.75)
		else
			v9 = margin.right * 2
		end

		udim = UDim.new(0, v9)
	else
		udim = UDim.new(0, 0)
	end

	v8.PaddingRight = udim
	local children = {
		Padding = createElement2("UIPadding", v8),
		TextLayout = 0,
		RightImage = 0
	}

	local createElement3 = roact.createElement
	local v9 = { Size = UDim2.new(1, v3, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0 }

	local v10 = {
		ListLayout = roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		TitleText = 0,
		LinkText = 0
	}
	local titleText

	if useBoldTitle then
		titleText = roact.createElement(text, {
			LayoutOrder = 1,
			tag = "auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
			Size = UDim2.new(checkBoxPresent and 0.9 or 1, 0, 0, 0),
			BackgroundTransparency = 1,
			Text = agreementTitle
		})
	elseif fFlagKISAUserAgreementsRedesign then
		local createElement4 = roact.createElement
		local v11 = {
			LayoutOrder = 1,
			tag = {
				["auto-y text-body-medium text-wrap text-align-x-left content-muted"] = useMutedText,
				["text-body-medium text-wrap text-align-x-left content-emphasis"] = not useMutedText
			},
			Size = UDim2.new(checkBoxPresent and 0.9 or 1, 0, 0, 0),
			AutomaticSize = 0,
			BackgroundTransparency = 1,
			Text = 0
		}
		local automaticSize

		if not useMutedText then
			automaticSize = Enum.AutomaticSize.Y
		end

		v11.AutomaticSize = automaticSize

		v11.Text = agreementTitle
		titleText = createElement4(text, v11)
	elseif getFFlagVngTOSRevisedEnabled() then
		titleText = roact.createElement(styledTextLabel, {
			layoutOrder = 1,
			size = UDim2.new(1, 0, 0, 0),
			text = agreementTitle,
			fontStyle = font.Body,
			colorStyle = theme.TextMuted,
			textXAlignment = Enum.TextXAlignment.Left,
			textYAlignment = Enum.TextYAlignment.Center,
			textTruncate = Enum.TextTruncate.None,
			automaticSize = Enum.AutomaticSize.Y,
			onAbsoluteSizeChange = function(p2)
				local absoluteSize = p2.AbsoluteSize

				if self.state.titleTextWidth ~= absoluteSize.X then
					self:setState({ titleTextWidth = absoluteSize.X })
				end
			end
		})
	else
		local createElement4 = roact.createElement
		local v11 = {
			LayoutOrder = 1,
			Size = UDim2.new(
				fFlagEnableModularizedUserAgreementsList and checkBoxPresent and 0.9 or 1,
				0,
				0,
				fFlagEnableModularizedUserAgreementsList and 40 or 20
			),
			Position = UDim2.new(0, 0, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = agreementTitle,
			Font = 0,
			TextSize = 0,
			LineHeight = 0,
			TextColor3 = 0,
			TextTransparency = 0,
			TextXAlignment = 0,
			TextWrapped = 0,
			TextYAlignment = 0
		}
		local font2

		if fFlagEnableModularizedUserAgreementsList then
			font2 = font.Body.Font
		else
			font2 = font.Header2.Font
		end

		v11.Font = font2
		v11.TextSize = textSize
		v11.LineHeight = lineHeight
		v11.TextColor3 = theme.TextMuted.Color
		v11.TextTransparency = theme.TextMuted.Transparency
		v11.TextXAlignment = Enum.TextXAlignment.Left
		v11.TextWrapped = fFlagEnableModularizedUserAgreementsList and true or false
		v11.TextYAlignment = Enum.TextYAlignment.Center
		titleText = createElement4("TextLabel", v11)
	end

	v10.TitleText = titleText
	local linkText

	if self.showLinkText() then
		linkText = roact.createElement("TextLabel", {
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Text = displayUrl,
			Font = font.Header2.Font,
			TextSize = textSize2,
			LineHeight = lineHeight2,
			TextColor3 = theme.TextEmphasis.Color,
			TextTransparency = 0.5,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd
		}) or nil
	end

	v10.LinkText = linkText
	children.TextLayout = createElement3("Frame", v9, v10)

	children.RightImage = createImageElement(v4, v6, v5, margin.right, theme, useExternalLinkArrow, useChevronArrow)
	return createElement("ImageButton", v7, children)
end

function extended:render()
	local agreement = self.props.agreement
	local agreementTitleKey = self.props.agreementTitleKey
		or v[agreement.agreementType]
		or "CommonUI.UserAgreements.Popup.DefaultAgreementTitle"

	return withLocalization({
		agreementTitle = agreementTitleKey,
		shortTitle = "CommonUI.UserAgreements.Popup.TitleOnWebview"
	})(function(p)
		return withStyle(function(p2)
			return self:renderWithProviders(p, p2)
		end)
	end)
end

local v3 = roactAppPolicy.connect(function(p)
	return {
		useExternalBrowserForDisclaimerLinks = p.shouldUseExternalBrowserForDisclaimerLinks()
	}
end)(extended)

local v4 = roactServices.connect({ linking = appLinking })(v3)

return (roactRodux.connect(nil, function(callback)
	return {
		navigateDown = function(p)
			if fFlagSignalsNavP3Dispatch then
				navigationCommands.down(navigationCommands.fromLegacyPage(p))
			else
				callback(navigateDown(p))
			end
		end
	}
end)(v4))

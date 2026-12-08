local Roact = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Roact")
require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/React")
local RoactRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RoactRodux")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/UIBlox")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Foundation")
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local linkButton = UIBlox.App.Button.LinkButton
local contextualMenu = UIBlox.App.Menu.ContextualMenu
local menuDirection = UIBlox.App.Menu.MenuDirection
local imageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

local appLinking = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RoactServiceTags").AppLinking
local roactServices = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RoactServices").RoactServices
local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/UniversalAppPolicy").RoactAppPolicy
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Cryo")
local Style = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Style")
local getTextSize = Style.GetTextSize
local useDesignTokens = Style.useDesignTokens
local uiMode = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RobloxAppEnums").UiMode
local useUiModeInfo = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RobloxAppHooks").useUiModeInfo
local fFlagFoundationStylingOnSignUp = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/SharedFlags").FFlagFoundationStylingOnSignUp
local DisclaimerLinksVariant = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Enums/DisclaimerLinksVariant")

local FitChildren = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/FitChildren")
local navigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/NavigationRodux").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/SharedFlags").FFlagSignalsNavP3Dispatch
local fFlagLuaAppAddTestIdsForArrow = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/SharedFlags").FFlagLuaAppAddTestIdsForArrow

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RobloxAppNavigation").NavigationCommands else nil

local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/RobloxAppEnums").AppPage

local TransitionAnimation = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Enums/TransitionAnimation")

local withLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Localization").withLocalization
local withStyle = UIBlox.Style.withStyle

local OpenExternalBrowser = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Thunks/OpenExternalBrowser")
local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/UrlBuilder").UrlBuilder
local AuthAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/AuthAnalytics")
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local eventStreamConstants = AuthAnalytics.EventStreamConstants

local module12 = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/DisclaimerLinkButtons")

local RegisterAuditContent = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/RegisterAuditContent")
local RegisterAdditionalAuditContent = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/RegisterAdditionalAuditContent")

local getFFlagEnableAuditForSinglePageSignUp = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/SharedFlags").GetFFlagEnableAuditForSinglePageSignUp

local v5 = { [DisclaimerLinksVariant.Default] = "TextDefault", [DisclaimerLinksVariant.Link] = nil }

local v6 = { affordance = Foundation.Enums.StateLayerAffordance.None }

local function createFoundationLink(p2, onActivated, p3, underlineLinks, underlinedLinkTextTag, p4)
	if underlineLinks then
		return Roact.createElement(Foundation.View, {
			tag = "auto-xy padding-small",
			onActivated = onActivated,
			stateLayer = v6,
			LayoutOrder = p3,
			testId = p4
		}, {
			Label = Roact.createElement(Foundation.Text, {
				Text = `<u>{p2}</u>`,
				RichText = true,
				tag = `auto-xy content-emphasis {underlinedLinkTextTag or "text-caption-small"}`
			})
		})
	end

	return Roact.createElement(Foundation.Button, {
		text = p2,
		variant = Foundation.Enums.ButtonVariant.Utility,
		size = Foundation.Enums.ButtonSize.Small,
		onActivated = onActivated,
		LayoutOrder = p3,
		testId = p4
	})
end

local extended = Roact.PureComponent:extend("DisclaimerLinks")

function extended:init()
	function self.openDisclaimerLink(p2)
		local props = self.props

		if props.useExternalBrowserForDisclaimerLinks then
			OpenExternalBrowser(props.linking, p2)
		else
			props.navigateDown({
				name = appPage.GenericWebPage,
				detail = p2,
				extraProps = {
					title = "",
					transitionAnimation = TransitionAnimation.SlideInFromRight
				}
			})
		end
	end

	function self.openTermsLink()
		local terms = urlBuilder.static.about.terms()
		local props = self.props

		if props.ctx then
			authFormInteraction(props.ctx, eventStreamConstants.Field.TermsOfService, props.state)
		end

		self.openDisclaimerLink(terms)
	end

	function self.openPrivacyLink()
		local privacy = urlBuilder.static.about.privacy()
		local props = self.props

		if props.ctx then
			authFormInteraction(props.ctx, eventStreamConstants.Field.PrivacyPolicy, props.state)
		end

		self.openDisclaimerLink(privacy)
	end
end

function extended.render(data)
	local props = data.props
	local isDualLayout = props.isDualLayout

	local loginView = props.tokens.LuaApps.LoginView
	local v7 = not loginView and 4 or loginView.boxPadding

	return withLocalization({
		termsOfUseText = "CommonUI.Features.Label.Terms",
		termsOfUseTextLong = "CommonUI.Features.Label.TermsOfUse",
		privacyPolicyText = "CommonUI.Features.Label.Privacy",
		privacyPolicyTextLong = "CommonUI.Features.Label.PrivacyPolicy"
	})(function(data2)
		return withStyle(function(props2)
			local v8 = props.uiModeInfo.uiMode == uiMode.TenFoot
			local layoutOrder = props.LayoutOrder

			local v9 = if fFlagFoundationStylingOnSignUp then v5[props.variant] else nil

			local baseSize = props2.Font.BaseSize
			local v10 = isDualLayout and "CommonUI.Features.Label.TermsOfUse"
				or "CommonUI.Features.Label.Terms"
			local v11 = isDualLayout and "CommonUI.Features.Label.PrivacyPolicy"
				or "CommonUI.Features.Label.Privacy"
			local v12 = if isDualLayout then data2.termsOfUseTextLong else data2.termsOfUseText
			local v13

			if isDualLayout then
				v13 = data2.privacyPolicyTextLong
			else
				v13 = "<b>" .. data2.privacyPolicyText .. "</b>"
			end

			local v14 = getTextSize(
				" ",
				baseSize,
				props2.Tokens.Typography.TitleLarge.Font,
				Vector2.new(10000, 10000)
			).X / 2

			local x = getTextSize(
				"-",
				baseSize,
				props2.Tokens.Typography.TitleLarge.Font,
				Vector2.new(10000, 10000)
			).X
			local y = getTextSize(
				data2.privacyPolicyText,
				baseSize,
				props2.Tokens.Typography.TitleLarge.Font,
				Vector2.new(10000, 10000)
			).Y
			local v15 = y + v7

			if isDualLayout then
				v15 = 2 * (y + 2 * v7)
			end

			local v16 = isDualLayout and "Frame" or FitChildren.FitFrame

			local function fn()
				return {
					Image = Roact.createElement(imageSetLabel, {
						Size = UDim2.new(0, loginView.disclaimerIconSize, 0, loginView.disclaimerIconSize),
						Position = UDim2.fromOffset(0, 0),
						BackgroundTransparency = 1,
						LayoutOrder = 1,
						ScaleType = Enum.ScaleType.Fit,
						Image = loginView.linkIcon,
						ImageColor3 = props2.Theme.UIEmphasis.Color,
						ImageTransparency = 0
					})
				}
			end

			local function fn2()
				if not (props.enableAuditContentCapture and getFFlagEnableAuditForSinglePageSignUp()) then
					return {}
				end

				local v17 = {
					TermsAuditContent = RegisterAuditContent and v12 and Roact.createElement(RegisterAuditContent, {
						translationKey = v10,
						translatedSourceString = v12
					}),
					PrivacyAuditContent = 0,
					TermsLinkAuditContent = 0,
					PrivacyLinkAuditContent = 0
				}

				local v18 = RegisterAuditContent and v13

				if v18 then
					local createElement = Roact.createElement
					local v20 = { translationKey = v11, translatedSourceString = 0 }

					local v21 = if isDualLayout then data2.privacyPolicyTextLong else data2.privacyPolicyText
					v20.translatedSourceString = v21
					v18 = createElement(RegisterAuditContent, v20)
				end

				v17.PrivacyAuditContent = v18

				v17.TermsLinkAuditContent = RegisterAdditionalAuditContent
					and Roact.createElement(RegisterAdditionalAuditContent, {
						contentKey = "termsLink",
						value = urlBuilder.static.about.terms()
					})

				v17.PrivacyLinkAuditContent = RegisterAdditionalAuditContent
					and Roact.createElement(RegisterAdditionalAuditContent, {
						contentKey = "privacyLink",
						value = urlBuilder.static.about.privacy()
					})
				return v17
			end

			local function fn3()
				local createElement = Roact.createElement
				local v19 = {
					Padding = UDim.new(0, v14),
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = 0,
					HorizontalAlignment = 0,
					VerticalAlignment = 0
				}

				local v20 = if isDualLayout then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal
				v19.FillDirection = v20

				local v21 = if isDualLayout then Enum.HorizontalAlignment.Left else Enum.HorizontalAlignment.Center
				v19.HorizontalAlignment = v21

				v19.VerticalAlignment = Enum.VerticalAlignment.Center
				local v17 = {
					UIListLayout = createElement("UIListLayout", v19),
					ContextualMenu = 0,
					TermsOfUse = 0,
					Hyphen = 0,
					PrivacyPolicy = 0
				}

				local v22 = if isDualLayout then Roact.createElement(contextualMenu, {
					buttonProps = {
						{
							text = v12,
							fontStyle = props2.Font.Header1,
							onActivated = data.openTermsLink,
							rightSideGadgetSize = Vector2.new(
								loginView.disclaimerIconSize + loginView.disclaimerPadding,
								loginView.disclaimerIconSize
							),
							renderRightSideGadget = fn
						},
						{
							text = v13,
							fontStyle = props2.Font.Header1,
							onActivated = data.openPrivacyLink,
							rightSideGadgetSize = Vector2.new(
								loginView.disclaimerIconSize + loginView.disclaimerPadding,
								loginView.disclaimerIconSize
							),
							renderRightSideGadget = fn
						}
					},
					open = true,
					stayOnActivated = true,
					isElementBackgroundVisible = false,
					isElementDividerVisible = false,
					closeBackgroundVisible = false,
					topElementRounded = false,
					bottomElementRounded = false,
					horizontalAlignment = Enum.HorizontalAlignment.Center,
					menuDirection = menuDirection.Down,
					contextMenuWidthOverride = UDim.new(1, 0),
					elementHeight = loginView.disclaimerElementHeight,
					openPositionX = UDim.new(0, 0),
					openPositionY = UDim.new(0, 0),
					screenSize = Vector2.new(0, 0)
				}) else nil
				v17.ContextualMenu = v22
				local v23

				if not isDualLayout then
					local createElement2 = Roact.createElement
					local v25 = {
						text = v12,
						size = 0,
						fontStyle = "Header2",
						layoutOrder = 1,
						underlineAlwaysEnabled = true,
						onActivated = 0,
						colorStyleDefault = 0,
						colorStyleHover = 0
					}

					local v26 = if isDualLayout then UDim2.new(1, 0, 0.5, 0) else UDim2.new(0, 0, 1, 0)
					v25.size = v26

					v25.onActivated = data.openTermsLink
					v25.colorStyleDefault = v9
					v25.colorStyleHover = v9
					v23 = createElement2(linkButton, v25)
				end

				v17.TermsOfUse = v23

				local v24 = if not isDualLayout then Roact.createElement("TextLabel", {
					BackgroundTransparency = 1,
					Text = " ",
					Size = UDim2.new(0, x, 1, 0),
					FontFace = normalizeFontFace(props2.Tokens.Typography.TitleLarge.Font),
					TextColor3 = props2.Theme.TextEmphasis.Color,
					TextTransparency = props2.Theme.TextEmphasis.Transparency,
					TextSize = baseSize,
					LayoutOrder = 2
				}) else nil
				v17.Hyphen = v24
				local v25

				if not isDualLayout then
					local createElement2 = Roact.createElement
					local v27 = {
						text = v13,
						size = 0,
						fontStyle = "Header2",
						layoutOrder = 3,
						underlineAlwaysEnabled = true,
						onActivated = 0,
						colorStyleDefault = 0,
						colorStyleHover = 0
					}

					local v28 = if isDualLayout then UDim2.new(1, 0, 0.5, 0) else UDim2.new(0, 0, 1, 0)
					v27.size = v28

					v27.onActivated = data.openPrivacyLink
					v27.colorStyleDefault = v9
					v27.colorStyleHover = v9
					v25 = createElement2(linkButton, v27)
				end

				v17.PrivacyPolicy = v25
				return v17
			end

			if props.variant == DisclaimerLinksVariant.Foundation and not (isDualLayout or v8) then
				return Roact.createElement(
					"Frame",
					{
						Size = UDim2.new(0, 0, 0, 0),
						AutomaticSize = Enum.AutomaticSize.XY,
						BackgroundTransparency = 1,
						LayoutOrder = layoutOrder
					},
					Cryo.Dictionary.join({
						UIListLayout = Roact.createElement("UIListLayout", {
							FillDirection = Enum.FillDirection.Horizontal,
							HorizontalAlignment = Enum.HorizontalAlignment.Center,
							SortOrder = Enum.SortOrder.LayoutOrder
						}),
						TermsOfUse = createFoundationLink(
							data2.termsOfUseText,
							data.openTermsLink,
							1,
							props.underlineLinks,
							props.underlinedLinkTextTag,
							fFlagLuaAppAddTestIdsForArrow and "--auth-disclaimer-link-terms" or nil
						),
						PrivacyPolicy = createFoundationLink(
							data2.privacyPolicyText,
							data.openPrivacyLink,
							2,
							props.underlineLinks,
							props.underlinedLinkTextTag,
							fFlagLuaAppAddTestIdsForArrow and "--auth-disclaimer-link-privacy" or nil
						)
					}, fn2())
				)
			end

			if v8 then
				if getFFlagEnableAuditForSinglePageSignUp() then
					return Roact.createFragment(Cryo.Dictionary.join({
						DisclaimerLinkButtons = Roact.createElement(module12, {
							textTos = v12,
							activatedTos = data.openTermsLink,
							textPrivacy = v13,
							activatedPrivacy = data.openPrivacyLink,
							fillDirection = props.fillDirection,
							layoutOrder = layoutOrder,
							tokens = loginView
						})
					}, fn2()))
				end

				return Roact.createElement(module12, {
					textTos = v12,
					activatedTos = data.openTermsLink,
					textPrivacy = v13,
					activatedPrivacy = data.openPrivacyLink,
					fillDirection = props.fillDirection,
					layoutOrder = layoutOrder,
					tokens = loginView
				})
			else
				local v18 = if not isDualLayout then FitChildren.FitAxis.Width else nil
				local v17 = {
					fitAxis = v18,
					Size = UDim2.new(1, 0, 0, v15),
					BackgroundTransparency = 1,
					LayoutOrder = layoutOrder
				}

				if getFFlagEnableAuditForSinglePageSignUp() then
					return Roact.createElement(v16, v17, Cryo.Dictionary.join(fn3(), fn2()))
				end

				return Roact.createElement(v16, v17, fn3())
			end
		end)
	end)
end

local v7 = RoactRodux.connect(function(p2, p3)
	return {}
end, function(callback)
	return {
		navigateDown = function(p2)
			if fFlagSignalsNavP3Dispatch then
				return navigationCommands.down(navigationCommands.fromLegacyPage(p2))
			end

			return callback(navigateDown(p2))
		end
	}
end)(extended)

local v8 = roactAppPolicy.connect(function(p2)
	return {
		useExternalBrowserForDisclaimerLinks = p2.shouldUseExternalBrowserForDisclaimerLinks()
	}
end)(v7)

local v9 = roactServices.connect({ linking = appLinking })(v8)

return function(p2)
	local v10 = useDesignTokens()
	local v11 = useUiModeInfo()

	return Roact.createElement(v9, Cryo.Dictionary.join({
		tokens = v10,
		uiModeInfo = v11
	}, p2))
end

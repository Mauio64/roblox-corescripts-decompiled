local parent = script:FindFirstAncestor("InExperienceShop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local WebViewUtils = require(parent.WebViewUtils)
local useOpenWebView = WebViewUtils.useOpenWebView
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local InlineLayout = require(parent.InlineLayout)
local inlineLayout = InlineLayout.Components.InlineLayout
local LinkElement = InlineLayout.Components.InlineLayoutElements.LinkElement
local TextElement = InlineLayout.Components.InlineLayoutElements.TextElement
local RecycledInlineLayout = require(parent.RecycledInlineLayout)

local SharedFlags = require(parent.SharedFlags)
local isSupported = SharedFlags.FFlagRecycledInlineLayoutLinkedText and RecycledInlineLayout.isSupported

local v = {
	disclosure = {
		"Feature.InExperienceShop.Description.RobuxPurchaseLegalDisclosure",
		termsLinkStart = "<a>",
		termsLinkEnd = "</a>"
	}
}

local function RobuxTermsDisclosure(p)
	local v2 = useTokens()
	local v3 = useOpenWebView()
	local disclosure = useLocalization(v).disclosure

	local onActivated = React.useCallback(function()
		v3(urlBuilder.static.about.terms(), "")
	end, { v3 })

	local isMobile = p.isMobile == true
	local fontStyle

	if isMobile then
		fontStyle = v2.Typography.CaptionSmall
	else
		fontStyle = v2.Typography.BodySmall
	end

	local fontStyle2

	if isMobile then
		fontStyle2 = v2.Typography.CaptionSmall
	else
		fontStyle2 = v2.Typography.CaptionMedium
	end

	local textStyle

	if isMobile then
		textStyle = v2.Color.System.Neutral
	else
		textStyle = v2.Color.Content.Default
	end

	local textStyle2

	if isMobile then
		textStyle2 = v2.Color.Content.Emphasis
	else
		textStyle2 = textStyle
	end

	local elements = React.useMemo(function()
		if not isSupported then
			return nil
		end

		local text, text2, text3 = string.match(disclosure, "^(.*)<a>(.*)</a>(.*)$")

		if text2 == nil then
			return { RecycledInlineLayout.Text({
					Text = disclosure,
					fontStyle = fontStyle,
					textStyle = textStyle
				}) }
		end

		return {
			RecycledInlineLayout.Text({
				key = "leading",
				Text = text,
				fontStyle = fontStyle,
				textStyle = textStyle,
				testId = "RobuxTermsDisclosure-LeadingText"
			}),
			RecycledInlineLayout.Link(
				{
					key = "RobuxTermsDisclosure-TermsLink",
					onActivated = onActivated,
					testId = "RobuxTermsDisclosure-TermsLink"
				},
				{ RecycledInlineLayout.Text({
						Text = text2,
						fontStyle = fontStyle2,
						textStyle = textStyle2,
						testId = "RobuxTermsDisclosure-TermsLinkText"
					}) }
			),
			RecycledInlineLayout.Text({
				key = "trailing",
				Text = text3,
				fontStyle = fontStyle,
				textStyle = textStyle
			})
		}
	end, { disclosure, fontStyle, fontStyle2, textStyle, textStyle2, onActivated })

	local elements2 = React.useMemo(function()
		local text, text2, text3 = string.match(disclosure, "^(.*)<a>(.*)</a>(.*)$")

		if text2 == nil then
			return { TextElement.new({
					Text = disclosure,
					fontStyle = fontStyle,
					textStyle = textStyle
				}) }
		end

		return {
			TextElement.new({
				Text = text,
				fontStyle = fontStyle,
				textStyle = textStyle,
				testId = "RobuxTermsDisclosure-LeadingText"
			}),
			LinkElement.new(
				{ TextElement.new({
						Text = text2,
						fontStyle = fontStyle2,
						textStyle = textStyle2,
						testId = "RobuxTermsDisclosure-TermsLinkText"
					}) },
				{ key = "RobuxTermsDisclosure-TermsLink", onActivated = onActivated }
			),
			TextElement.new({ Text = text3, fontStyle = fontStyle, textStyle = textStyle })
		}
	end, { disclosure, fontStyle, fontStyle2, textStyle, textStyle2, onActivated })

	local createElement = React.createElement
	local v4 = {
		tag = "size-full-0 auto-y",
		testId = "RobuxTermsDisclosure",
		LayoutOrder = p.LayoutOrder
	}
	local layout

	if elements then
		layout = React.createElement(RecycledInlineLayout.InlineLayout, { elements = elements })
	else
		layout = React.createElement(inlineLayout, { Elements = elements2 })
	end

	return createElement(View, v4, { Layout = layout })
end

return React.memo(RobuxTermsDisclosure)

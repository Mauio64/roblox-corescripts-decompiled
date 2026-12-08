local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)

local FFlagLuaAppInterstitialAdPlayerR1 = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)

local Icon = Foundation.Icon
local Image = Foundation.Image
local Text = Foundation.Text
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization

local v = {
	[2] = "Feature.Catalog.Action.Buy",
	[3] = "Feature.Catalog.Label.Get",
	[4] = "Feature.Subscription.Action.Subscribe",
	[5] = "CoreScripts.Ads.Action.Watch"
}
local OverMediaControls = {}

function OverMediaControls.ctaLabelKey(p: number?)
	if p == nil or v[p] == nil then
		return "CommonUI.Messages.Action.View"
	end

	return v[p]
end

function OverMediaControls.ClickOutButton(props)
	local v2 = useTokens()
	local ctaButtonType = props.ctaButtonType
	local v3 = useLocalization({
		Label = (ctaButtonType == nil or v[ctaButtonType] == nil) and "CommonUI.Messages.Action.View" or v[ctaButtonType]
	})

	local state, setState = React.useState(false)
	local logo = props.logo
	local createElement = React.createElement
	local v4 = {
		LayoutOrder = 1,
		testId = "interstitial-ad-player--click-out",
		tag = FFlagLuaAppInterstitialAdPlayerR1 and "row align-y-center gap-small size-0-1000 auto-x padding-x-medium radius-medium bg-over-media-0" or "row align-y-center gap-small size-0-800 auto-x padding-x-small radius-medium bg-over-media-0",
		onActivated = props.onActivated
	}
	local logo2

	if not (logo == nil or logo == "" or state) then
		logo2 = React.createElement(Image, {
			LayoutOrder = 0,
			tag = FFlagLuaAppInterstitialAdPlayerR1 and "size-500 radius-small clip" or "size-400 radius-small clip",
			Image = logo,
			onLoaded = function(p)
				if p ~= Enum.AssetFetchStatus.Success then
					setState(true)
				end
			end
		})
	end

	return createElement(View, v4, {
		Logo = logo2,
		Label = React.createElement(Text, {
			LayoutOrder = 1,
			tag = "auto-xy text-label-small content-emphasis",
			Text = v3.Label
		}),
		Chevron = React.createElement(Icon, {
			LayoutOrder = 2,
			name = "chevron-large-right",
			size = IconSize.Small,
			style = v2.Color.Content.Emphasis
		})
	})
end

function OverMediaControls.PlusUpsellChip(p)
	local v2 = useTokens()
	return React.createElement(
		View,
		{
			testId = "interstitial-ad-player--plus-upsell-chip",
			tag = "row align-y-center gap-small size-0-800 auto-x padding-x-medium radius-circle bg-over-media-0",
			onActivated = p.onActivated
		},
		{
			Mark = React.createElement(Icon, {
				LayoutOrder = 1,
				name = "roblox-plus",
				size = IconSize.Small,
				style = v2.Color.Content.Emphasis
			}),
			Label = React.createElement(Text, {
				LayoutOrder = 2,
				tag = "auto-xy text-label-medium content-emphasis",
				Text = p.text
			})
		}
	)
end

function OverMediaControls.SkipButton(props)
	local createElement = React.createElement
	local v2 = {
		LayoutOrder = 2,
		testId = FFlagLuaAppInterstitialAdPlayerR1 and "interstitial-ad-player--skip" or nil,
		tag = FFlagLuaAppInterstitialAdPlayerR1 and "row align-y-center size-0-1000 auto-x padding-x-medium radius-medium bg-over-media-0" or "row align-y-center size-0-800 auto-x padding-x-medium radius-medium bg-over-media-0",
		GroupTransparency = FFlagLuaAppInterstitialAdPlayerR1 and 0 or props.isDisabled and 0.5 or 0,
		onActivated = 0
	}
	local onActivated

	if not props.isDisabled then
		onActivated = props.onActivated
	end

	v2.onActivated = onActivated
	return createElement(View, v2, {
		Label = React.createElement(Text, {
			tag = "auto-xy text-label-small content-emphasis",
			Text = props.text
		})
	})
end

function OverMediaControls.JoiningServer()
	local v2 = useTokens()
	local v3 = useLocalization({ JoiningServer = "InGame.ConnectionError.Joining" })
	return React.createElement(
		View,
		{
			tag = "row align-x-center padding-top-xlarge",
			Size = UDim2.new(1, 0, 0, 80),
			backgroundStyle = v2.Color.Surface.Surface_0
		},
		{
			Scrim = React.createElement("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new(0.2, 1)
			}),
			Label = React.createElement(Text, {
				tag = "auto-xy text-label-small content-emphasis",
				Text = v3.JoiningServer
			})
		}
	)
end

function OverMediaControls.BackButton(p)
	local v2 = useTokens()
	return React.createElement(
		View,
		{
			tag = "row align-x-center align-y-center size-1000 radius-circle bg-over-media-0",
			onActivated = p.onActivated
		},
		{
			Chevron = React.createElement(Icon, {
				name = "chevron-large-left",
				size = IconSize.Large,
				style = v2.Color.Content.Emphasis
			})
		}
	)
end

function OverMediaControls.Fade(props)
	local reducedMotion = usePreferences().reducedMotion
	local v2, v3 = ReactOtter.useAnimatedBinding(props.visible and 1 or 0)
	React.useEffect(function()
		local v4 = props.visible and 1 or 0
		local v5

		if reducedMotion then
			v5 = ReactOtter.instant(v4)
		else
			v5 = ReactOtter.ease(v4, props.ease)
		end

		v3(v5)
	end, { props.visible, props.ease, reducedMotion })
	return React.createElement(View, {
		tag = props.tag,
		ZIndex = 2,
		GroupTransparency = v2:map(function(p: number)
			return 1 - p
		end),
		Visible = v2:map(function(p: number): boolean
			return p > 0
		end)
	}, props.children)
end

return OverMediaControls

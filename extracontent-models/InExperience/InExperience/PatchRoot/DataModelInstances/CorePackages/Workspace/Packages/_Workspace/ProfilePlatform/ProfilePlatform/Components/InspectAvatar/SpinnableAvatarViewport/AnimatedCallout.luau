local parent = script:FindFirstAncestor("ProfilePlatform").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local AvatarExperienceUIKit = require(parent.AvatarExperienceUIKit)

local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local ItemCardPriceLine = AvatarExperienceUIKit.ItemCardComponents.ItemCardPriceLine

require(script.Parent.Parent.AvatarSpin.PinSeparation)
require(script.Parent.Parent.AvatarSpin.CalloutItemInfo)

local udim = UDim2.fromOffset(-1000, -1000)

local function renderLeader(props)
	local callout = props.callout
	local v = nil
	local v2 = nil
	local v3 = nil

	local mapped = React.joinBindings({ props.pinStates, props.reveal }):map(function(list)
		local v4 = list[1][callout.id]
		local v5 = list[2][callout.id] or 0

		if v4 == v and v5 == v2 then
			return v3
		end

		v = v4
		v2 = v5

		if not v4 or v4.opacity <= 0 then
			v3 = nil
			return nil
		end

		local v6 = (callout.attachPoint - v4.position) * v5
		v3 = {
			midpoint = v4.position + v6 / 2,
			length = v6.Magnitude,
			rotation = math.deg((math.atan2(v6.Y, v6.X))),
			transparency = 1 - 0.8 * v5 * v4.opacity
		}

		return v3
	end)

	return React.createElement(View, {
		tag = "anchor-center-center",
		testId = `InspectAvatarCalloutLeader_{callout.id}`,
		backgroundStyle = mapped:map(function(p)
			return {
				Color3 = props.leaderColor,
				Transparency = not p and 1 or p.transparency
			}
		end),
		Position = mapped:map(function(p)
			if p then
				return (UDim2.fromOffset(p.midpoint.X, p.midpoint.Y))
			end

			return udim
		end),
		Size = mapped:map(function(p)
			return UDim2.fromOffset(not p and 0 or p.length, 1)
		end),
		Rotation = mapped:map(function(p)
			return if p then p.rotation else 0
		end)
	})
end

local function renderCardContent(props)
	local createElement = React.createElement
	local v = {
		tag = {
			["col gap-xxsmall padding-small radius-medium bg-over-media-0"] = true,
			["stroke-thick stroke-action-emphasis"] = props.isFocused,
			["stroke-standard stroke-muted"] = not props.isFocused
		},
		Position = UDim2.fromOffset(3, 3),
		Size = UDim2.new(1, -6, 1, -6),
		onActivated = props.onActivated,
		testId = `InspectAvatarCallout_{props.id}`
	}
	local v2 = {
		Name = React.createElement(Text, {
			tag = "size-full-0 auto-y text-label-small text-align-x-left text-truncate-end content-emphasis",
			Text = props.name,
			LayoutOrder = 1
		}),
		Footer = 0
	}

	local createElement2 = React.createElement
	local price

	if props.priceLineContent then
		price = React.createElement(View, { tag = "fill auto-y", LayoutOrder = 1 }, {
			PriceLine = React.createElement(ItemCardPriceLine, { content = props.priceLineContent })
		})
	end

	local buy

	if props.buyText then
		buy = React.createElement(Button, {
			testId = `InspectAvatarCalloutBuy_{props.id}`,
			text = props.buyText,
			size = InputSize.XSmall,
			variant = ButtonVariant.Emphasis,
			onActivated = props.onBuy,
			LayoutOrder = 2
		})
	end

	v2.Footer = createElement2(View, {
		tag = "row align-x-right align-y-center size-full-0 auto-y",
		LayoutOrder = 2
	}, {
		Price = price,
		Buy = buy
	})
	return createElement(View, v, v2)
end

local function renderCard(props)
	local callout = props.callout
	local v = callout.position + callout.size / 2
	local v2

	if props.settledReveal == nil then
		v2 = props.reveal:map(function(p)
			return p[callout.id] or 0
		end)
	end

	local createElement = React.createElement
	local v3 = {
		tag = "anchor-center-center",
		Position = UDim2.fromOffset(v.X, v.Y),
		Size = UDim2.fromOffset(callout.size.X + 6, callout.size.Y + 6),
		GroupTransparency = 0,
		scale = 0,
		Visible = 0
	}
	local groupTransparency

	if v2 then
		groupTransparency = v2:map(function(p: number)
			return 1 - p
		end)
	end

	v3.GroupTransparency = groupTransparency
	local scale

	if v2 then
		scale = v2:map(function(p: number)
			return p * 0.09999999999999998 + 0.9
		end)
	end

	v3.scale = scale
	local visible

	if v2 then
		visible = v2:map(function(p: number): boolean
			return p > 0.01
		end)
	end

	v3.Visible = visible
	return createElement(View, v3, { Card = renderCardContent(callout) })
end

local function AnimatedCallout(p)
	if p.settledReveal == 0 then
		return nil
	end

	if p.layer == "leader" then
		return renderLeader(p)
	end

	return renderCard(p)
end

return AnimatedCallout

local parent = script:FindFirstAncestor("ProgressLoading").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local useTokens = Foundation.Hooks.useTokens

local function toPresentedOutcome(p): string -- 1 equivalent call inferred from this helper
	if p == Enum.AssetFetchStatus.Success then
		return "Success"
	end

	if p == Enum.AssetFetchStatus.TimedOut then
		return "TimedOut"
	end

	return "Failure"
end

local function RatingBadgeView(props)
	local v = useTokens()
	local content = props.content
	local icon = content.icon
	local onPresented = props.onPresented

	local onLoaded = React.useCallback(function(p)
		if onPresented then
			onPresented(toPresentedOutcome(p)) -- inferred equivalent call
		end
	end, { onPresented })
	local v2 = icon ~= nil
	React.useEffect(function()
		if not v2 and onPresented then
			onPresented("NoIcon")
		end
	end, { v2, onPresented })

	local v3 = props.variant == "Card"
	local v4

	if props.compact then
		v4 = v.Size.Size_850
	else
		v4 = v.Size.Size_1200
	end

	local vector2 = Vector2.new(v.Size.Size_1000 * 7, 1e999)

	local createElement = React.createElement
	local v5 = {
		tag = {
			["row align-y-center gap-medium auto-xy"] = true,
			["padding-large"] = v3,
			["radius-large bg-surface-0"] = v3
		},
		LayoutOrder = props.LayoutOrder,
		AnchorPoint = props.AnchorPoint,
		Position = props.Position,
		ref = props.rootRef,
		testId = "rating-badge"
	}
	local icon2

	if icon then
		icon2 = React.createElement(Image, {
			Image = icon.image,
			ScaleType = Enum.ScaleType.Fit,
			Size = UDim2.fromOffset(v4 * icon.aspectRatio, v4),
			onLoaded = onLoaded,
			LayoutOrder = 1,
			testId = "rating-badge-icon"
		})
	end

	local createElement2 = React.createElement

	local v6 = {
		Title = React.createElement(Text, {
			tag = "auto-xy text-title-small text-wrap text-align-x-left content-emphasis",
			Text = content.title,
			sizeConstraint = { MaxSize = vector2 },
			LayoutOrder = 1
		}),
		Description = 0
	}
	local description

	if content.description then
		description = React.createElement(Text, {
			tag = "auto-xy text-body-small text-wrap text-align-x-left content-muted",
			Text = content.description,
			sizeConstraint = { MaxSize = vector2 },
			LayoutOrder = 2
		})
	end

	v6.Description = description
	return createElement(View, v5, {
		Icon = icon2,
		TextColumn = createElement2(View, { tag = "col auto-xy", LayoutOrder = 2 }, v6)
	})
end

return React.memo(RatingBadgeView)

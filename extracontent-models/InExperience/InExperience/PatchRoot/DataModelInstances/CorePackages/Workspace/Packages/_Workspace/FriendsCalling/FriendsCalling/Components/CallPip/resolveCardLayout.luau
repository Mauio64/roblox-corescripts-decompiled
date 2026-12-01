local parent = script:FindFirstAncestor("FriendsCalling").Parent

local FloatingWindow = require(parent.FloatingWindow)

local Edge = FloatingWindow.Edge

local v = {
	edges = { Edge.Left, Edge.Right },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local v2 = {
	edges = { Edge.Left },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local v3 = {
	edges = { Edge.Right },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local function screenEdgeInsets(deviceBounds, edgeMargin: number) -- 2 equivalent calls inferred from this helper
	return {
		bottom = math.max(deviceBounds.bottom, edgeMargin),
		left = math.max(deviceBounds.left, edgeMargin),
		right = math.max(deviceBounds.right, edgeMargin),
		top = math.max(deviceBounds.top, edgeMargin)
	}
end

local function collapsedStashOptions(deviceBounds, edgeMargin: number) -- 1 equivalent call inferred from this helper
	local v4

	if edgeMargin < deviceBounds.left then
		v4 = deviceBounds.left > deviceBounds.right
	else
		v4 = false
	end

	local v5

	if edgeMargin < deviceBounds.right then
		v5 = deviceBounds.right > deviceBounds.left
	else
		v5 = false
	end

	if v4 or v5 then
		return if v4 then v3 else v2
	end

	return v
end

local function resolveExpandedCard(data)
	if data.isPortrait then
		local top = data.deviceBounds.top
		local topStaysOpen = data.topStaysOpen
		return {
			boundsInsets = {
				bottom = 0,
				left = 0,
				right = 0,
				top = not topStaysOpen and 0 or top
			},
			hasRoundedCorners = topStaysOpen,
			size = UDim2.fromScale(1, 1),
			topPadding = topStaysOpen and 0 or top
		}
	end

	return {
		boundsInsets = screenEdgeInsets(data.deviceBounds, data.edgeMargin), -- inferred equivalent call
		hasRoundedCorners = true,
		size = UDim2.new(0, 416, 1, 0),
		topPadding = 0
	}
end

local function resolveCardLayout(p)
	return {
		collapsed = {
			boundsInsets = screenEdgeInsets(p.deviceBounds, p.edgeMargin), -- inferred equivalent call
			stashOptions = collapsedStashOptions(p.deviceBounds, p.edgeMargin) -- inferred equivalent call
		},
		expanded = resolveExpandedCard(p)
	}
end

return resolveCardLayout

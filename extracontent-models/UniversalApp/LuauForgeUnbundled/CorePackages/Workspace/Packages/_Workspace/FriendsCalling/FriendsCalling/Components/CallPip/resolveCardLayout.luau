local edge = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FloatingWindow").Edge

local v5 = {
	edges = { edge.Left, edge.Right },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local v6 = {
	edges = { edge.Left },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local v7 = {
	edges = { edge.Right },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local function screenEdgeInsets(data, p2)
	return {
		bottom = math.max(data.bottom, p2),
		left = math.max(data.left, p2),
		right = math.max(data.right, p2),
		top = math.max(data.top, p2)
	}
end

local function collapsedStashOptions(p2, p3)
	local v8 = p3 < p2.left and p2.left > p2.right
	local v9 = p3 < p2.right and p2.right > p2.left

	if v8 or v9 then
		if v8 then
			return v7
		end

		return v6
	end

	return v5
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
	else
		local deviceBounds = data.deviceBounds
		local edgeMargin = data.edgeMargin
		return {
			boundsInsets = {
				bottom = math.max(deviceBounds.bottom, edgeMargin),
				left = math.max(deviceBounds.left, edgeMargin),
				right = math.max(deviceBounds.right, edgeMargin),
				top = math.max(deviceBounds.top, edgeMargin)
			},
			hasRoundedCorners = true,
			size = UDim2.new(0, 416, 1, 0),
			topPadding = 0
		}
	end
end

local function resolveCardLayout(p2)
	local deviceBounds = p2.deviceBounds
	local edgeMargin = p2.edgeMargin
	local v8 = {
		boundsInsets = {
			bottom = math.max(deviceBounds.bottom, edgeMargin),
			left = math.max(deviceBounds.left, edgeMargin),
			right = math.max(deviceBounds.right, edgeMargin),
			top = math.max(deviceBounds.top, edgeMargin)
		},
		stashOptions = 0
	}

	local deviceBounds2 = p2.deviceBounds
	local edgeMargin2 = p2.edgeMargin
	local v9 = edgeMargin2 < deviceBounds2.left and deviceBounds2.left > deviceBounds2.right
	local v10 = edgeMargin2 < deviceBounds2.right and deviceBounds2.right > deviceBounds2.left
	local v11 = if v9 or v10 then (if v9 then v7 else v6) else v5
	v8.stashOptions = v11
	return { collapsed = v8, expanded = resolveExpandedCard(p2) }
end

return resolveCardLayout

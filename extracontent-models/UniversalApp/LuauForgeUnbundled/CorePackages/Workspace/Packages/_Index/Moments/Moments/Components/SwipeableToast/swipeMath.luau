local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/Constants")

local v5 = {}

function v5.createLayout(p2, p3, p4, p5)
	local PULL_CANVAS_RANGE = Constants.PULL_CANVAS_RANGE
	return {
		restTop = p4,
		restLeft = math.floor((p2 - p3) / 2),
		width = p3,
		cardHeight = p5,
		rest = PULL_CANVAS_RANGE,
		exit = PULL_CANVAS_RANGE + p4 + p5 + Constants.EXIT_MARGIN
	}
end

function v5.offsetForCanvas(p2, p3)
	if p3.rest <= p2 then
		return p3.rest - p2
	end

	local v6 = p3.rest - p2
	local PULL_LIMIT = Constants.PULL_LIMIT
	return PULL_LIMIT * (1 - 1 / (1 + Constants.PULL_RESISTANCE * v6 / PULL_LIMIT))
end

function v5.canvasForOffset(p2, p3)
	if p2 <= 0 then
		return p3.rest - p2
	end

	local v6 = math.min(p2 / Constants.PULL_LIMIT, 0.999)
	return p3.rest - p2 / (Constants.PULL_RESISTANCE * (1 - v6))
end

function v5.offsetSlope(p2, p3)
	if p3.rest <= p2 then
		return 1
	end

	local v6 = p3.rest - p2
	local v7 = 1 + Constants.PULL_RESISTANCE * v6 / Constants.PULL_LIMIT
	return Constants.PULL_RESISTANCE / (v7 * v7)
end

function v5.cardCanvasPosition(p2, p3, p4)
	local v6 = p2 + v5.offsetForCanvas(p2, p4)

	if p3 then
		return p4.restLeft, v6 + p4.restTop
	end

	return 0, v6
end

function v5.resolveRelease(p2, p3, p4): string
	if p2 + p3 * Constants.THROW_SENSITIVITY <= -p4 * Constants.DISMISS_FRACTION then
		return "dismiss"
	end

	return "rest"
end

function v5.isOffscreen(p2, p3): boolean
	return p3.restTop + v5.offsetForCanvas(p2, p3) + p3.cardHeight <= 0
end

return v5

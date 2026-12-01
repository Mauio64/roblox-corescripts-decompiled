local Constants = require(script.Parent.Constants)

local SwipeMath = {}

function SwipeMath.createLayout(p: number, width: number, restTop: number, cardHeight: number)
	local PULL_CANVAS_RANGE = Constants.PULL_CANVAS_RANGE
	return {
		restTop = restTop,
		restLeft = math.floor((p - width) / 2),
		width = width,
		cardHeight = cardHeight,
		rest = PULL_CANVAS_RANGE,
		exit = PULL_CANVAS_RANGE + restTop + cardHeight + Constants.EXIT_MARGIN
	}
end

function SwipeMath.offsetForCanvas(p: number, p2)
	if p2.rest <= p then
		return p2.rest - p
	end

	local v = p2.rest - p
	local PULL_LIMIT = Constants.PULL_LIMIT
	return PULL_LIMIT * (1 - 1 / (1 + Constants.PULL_RESISTANCE * v / PULL_LIMIT))
end

function SwipeMath.canvasForOffset(p: number, p2)
	if p <= 0 then
		return p2.rest - p
	end

	local v = math.min(p / Constants.PULL_LIMIT, 0.999)
	return p2.rest - p / (Constants.PULL_RESISTANCE * (1 - v))
end

function SwipeMath.offsetSlope(p: number, p2)
	if p2.rest <= p then
		return 1
	end

	local v = p2.rest - p
	local v2 = 1 + Constants.PULL_RESISTANCE * v / Constants.PULL_LIMIT
	return Constants.PULL_RESISTANCE / (v2 * v2)
end

function SwipeMath.cardCanvasPosition(p: number, flag: boolean, p2)
	local v = p + SwipeMath.offsetForCanvas(p, p2)

	if flag then
		return p2.restLeft, v + p2.restTop
	end

	return 0, v
end

function SwipeMath.resolveRelease(p: number, p2: number, p3: number): string
	if p + p2 * Constants.THROW_SENSITIVITY <= -p3 * Constants.DISMISS_FRACTION then
		return "dismiss"
	end

	return "rest"
end

function SwipeMath.isOffscreen(p: number, p2): boolean
	return p2.restTop + SwipeMath.offsetForCanvas(p, p2) + p2.cardHeight <= 0
end

return SwipeMath

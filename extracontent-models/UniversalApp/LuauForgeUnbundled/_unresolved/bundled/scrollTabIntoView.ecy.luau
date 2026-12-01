local module = require("@luauforge/bundled/eck")

local function scrollTabIntoView(state, p2)
	local x = state.AbsoluteWindowSize.X

	if x == 0 then
		return
	end

	local v5 = p2.AbsolutePosition.X - state.AbsolutePosition.X
	local v6 = v5 + p2.AbsoluteSize.X
	local v7 = v5 > 0 and v5 < x
	local v8 = v6 > 0 and v6 < x

	if not (v7 or v8) then
		local canvasPosition = state.CanvasPosition
		state.CanvasPosition = Vector2.new(
			math.max(0, canvasPosition.X + v5 - module.GRADIENT_SIZE),
			canvasPosition.Y
		)
	end
end

return scrollTabIntoView

local MODAL_POSITION_OFFSET = require(script.Parent.MODAL_POSITION_OFFSET)

local function getModalPlacement(p: number, flag: boolean?)
	if flag then
		return {
			position = UDim2.new(0.5, 0, 0.5, p / 2),
			anchorPoint = Vector2.new(0.5, 0.5)
		}
	end

	return {
		position = UDim2.new(0.5, 0, 0, p + MODAL_POSITION_OFFSET),
		anchorPoint = Vector2.new(0.5, 0)
	}
end

return getModalPlacement

local MODAL_POSITION_OFFSET = require("@game/CorePackages/Workspace/Packages/_Workspace/GenericAbuseReporting/GenericAbuseReporting/Common/MODAL_POSITION_OFFSET")

local function getModalPlacement(p2, p3)
	if p3 then
		return {
			position = UDim2.new(0.5, 0, 0.5, p2 / 2),
			anchorPoint = Vector2.new(0.5, 0.5)
		}
	end

	return {
		position = UDim2.new(0.5, 0, 0, p2 + MODAL_POSITION_OFFSET),
		anchorPoint = Vector2.new(0.5, 0)
	}
end

return getModalPlacement

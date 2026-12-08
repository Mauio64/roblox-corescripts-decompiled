local parent = script.Parent.Parent.Parent

local Responsive = require(parent.Responsive)

return function(p: string, vector2: Vector2): boolean
	if p ~= Responsive.Input.Touch then
		return false
	end

	local v = math.min(vector2.X, vector2.Y)

	return v > 0 and v < 600
end

local function createWorldTouchInput()
	local move = Vector2.zero
	local elevate = 0
	return {
		getMove = function()
			return move
		end,
		setMove = function(vector2: Vector2)
			move = vector2
		end,
		getElevate = function()
			return elevate
		end,
		setElevate = function(value: number)
			elevate = math.clamp(value, -1, 1)
		end,
		reset = function()
			move = Vector2.zero
			elevate = 0
		end
	}
end

return createWorldTouchInput

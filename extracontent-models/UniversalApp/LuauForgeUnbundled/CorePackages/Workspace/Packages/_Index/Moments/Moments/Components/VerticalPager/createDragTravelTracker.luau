local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")

local function createDragTravelTracker()
	local signal, v5 = Signals.createSignal(Vector2.zero)
	local v6 = nil
	local v7 = Vector2.zero

	return {
		getTravel = signal,
		began = function(p2)
			if p2.UserInputType ~= Enum.UserInputType.Touch then
				return
			end

			v6 = p2
			v7 = Vector2.new(p2.Position.X, p2.Position.Y)
		end,
		moved = function(p2)
			if p2 ~= v6 then
				return
			end

			v5(Vector2.new(p2.Position.X, p2.Position.Y) - v7)
		end,
		ended = function(p2)
			if p2 ~= v6 then
				return
			end

			v6 = nil
			v5(Vector2.zero)
		end,
		reset = function()
			v6 = nil
			v5(Vector2.zero)
		end
	}
end

return createDragTravelTracker

local parent = script:FindFirstAncestor("Moments").Parent

local Signals = require(parent.Signals)

local function createDragTravelTracker()
	local signal, v = Signals.createSignal(Vector2.zero)
	local v2 = nil
	local v3 = Vector2.zero

	local function reset() -- 1 equivalent call inferred from this helper
		v2 = nil
		v(Vector2.zero)
	end

	return {
		getTravel = signal,
		began = function(p)
			if p.UserInputType ~= Enum.UserInputType.Touch then
				return
			end

			v2 = p
			v3 = Vector2.new(p.Position.X, p.Position.Y)
		end,
		moved = function(p)
			if p ~= v2 then
				return
			end

			v(Vector2.new(p.Position.X, p.Position.Y) - v3)
		end,
		ended = function(p)
			if p ~= v2 then
				return
			end

			reset() -- inferred equivalent call
		end,
		reset = reset
	}
end

return createDragTravelTracker

local parent = script:FindFirstAncestor("Moments").Parent

local Signals = require(parent.Signals)
local GetAppAttentionStore = require(parent.AppAttention.GetAppAttentionStore)

local function createAppActiveDurationTimer(options)
	local v = options or {}
	local getIsAway = v.getIsAway or GetAppAttentionStore(false).getIsAway
	local clock = v.clock or os.clock
	local total = 0
	local v2 = nil
	local v3 = false
	local v4 = true
	local v5 = false

	local function updateActiveTime() -- 3 equivalent calls inferred from this helper
		local v6 = clock()

		if v2 ~= nil then
			total += math.max(0, v6 - v2)
		end

		if v5 or v3 or not v4 then
			v6 = nil
		end

		v2 = v6
	end

	local effect = Signals.createEffect(function(p)
		v3 = getIsAway(p)
		updateActiveTime() -- inferred equivalent call
	end)

	return {
		setIsVisible = function(flag: boolean)
			if not v5 and v4 ~= flag then
				v4 = flag
				updateActiveTime() -- inferred equivalent call
			end
		end,
		finish = function()
			if not v5 then
				v5 = true
				effect()
				updateActiveTime() -- inferred equivalent call
			end

			return total
		end
	}
end

return createAppActiveDurationTimer

local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")
local GetAppAttentionStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/AppAttention/GetAppAttentionStore")

local function createAppActiveDurationTimer(options)
	local v5 = options or {}
	local getIsAway = v5.getIsAway or GetAppAttentionStore(false).getIsAway
	local clock = v5.clock or os.clock
	local total = 0
	local v6 = nil
	local v7 = false
	local v8 = true
	local flag = false

	local function updateActiveTime()
		local v9 = clock()

		if v6 ~= nil then
			total += math.max(0, v9 - v6)
		end

		if flag or v7 or not v8 then
			v9 = nil
		end

		v6 = v9
	end

	local effect = Signals.createEffect(function(p2)
		v7 = getIsAway(p2)
		local v9 = clock()

		if v6 ~= nil then
			total += math.max(0, v9 - v6)
		end

		if flag or v7 or not v8 then
			v9 = nil
		end

		v6 = v9
	end)

	return {
		setIsVisible = function(p2)
			if not flag and v8 ~= p2 then
				v8 = p2
				local v9 = clock()

				if v6 ~= nil then
					total += math.max(0, v9 - v6)
				end

				if flag or v7 or not v8 then
					v9 = nil
				end

				v6 = v9
			end
		end,
		finish = function()
			if flag then
				return total
			end

			flag = true
			effect()
			local v9 = clock()

			if v6 ~= nil then
				total += math.max(0, v9 - v6)
			end

			if flag or v7 or not v8 then
				v9 = nil
			end

			v6 = v9

			return total
		end
	}
end

return createAppActiveDurationTimer

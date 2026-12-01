local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")

local v5 = math.max(game:DefineFastInt("SocialCarouselFriendRequestPresencePollInterval", 60), 1)

local function useFriendRequestPollTrigger(callback, callback2, object, object2)
	local ref = React.useRef(nil)
	local v6 = React.useCallback(function()
		ref.current = os.clock()
		callback2()
	end, { callback2 })

	local v7 = React.useCallback(function()
		if not callback() then
			return
		end

		local current = ref.current

		if current and os.clock() - current < v5 then
			return
		end

		v6()
	end, { callback, v6 })

	React.useEffect(function()
		v7()

		local thread = nil
		local function schedulePoll()
			local current = ref.current
			local v8 = not current and 0 or v5 - (os.clock() - current)
			local delay2 = task.delay

			if not (v8 > 0) then
				v8 = v5
			end

			thread = delay2(v8, function()
				v7()
				schedulePoll()
			end)
		end
		schedulePoll()

		return function()
			task.cancel(thread)
		end
	end, { v7 })

	React.useEffect(function()
		local function onRefreshRequested()
			if callback() then
				v6()
			end
		end

		local connection = if object then object:connect(onRefreshRequested) else nil

		local connection2 = if object2 then object2:connect(v7) else nil

		return function()
			if connection then
				connection:disconnect()
			end

			if connection2 then
				connection2:disconnect()
			end
		end
	end, { callback, v6, v7, object, object2 })
end

return useFriendRequestPollTrigger

local parent = script:FindFirstAncestor("SocialCarousel").Parent

local React = require(parent.React)

local v = math.max(game:DefineFastInt("SocialCarouselFriendRequestPresencePollInterval", 60), 1)

local function useFriendRequestPollTrigger(callback, callback2, object, object2)
	local ref = React.useRef(nil)
	local v2 = React.useCallback(function()
		ref.current = os.clock()
		callback2()
	end, { callback2 })

	local v3 = React.useCallback(function()
		if not callback() then
			return
		end

		local current = ref.current

		if current and os.clock() - current < v then
			return
		end

		v2()
	end, { callback, v2 })

	React.useEffect(function()
		v3()

		local thread = nil
		local function schedulePoll()
			local current = ref.current
			local v4 = not current and 0 or v - (os.clock() - current)

			if not (v4 > 0) then
				v4 = v
			end

			thread = task.delay(v4, function()
				v3()
				schedulePoll()
			end)
		end
		schedulePoll()

		return function()
			task.cancel(thread)
		end
	end, { v3 })

	React.useEffect(function()
		local function onRefreshRequested()
			if callback() then
				v2()
			end
		end

		local connection

		if object then
			connection = object:connect(onRefreshRequested)
		else
			connection = nil
		end

		local connection2

		if object2 then
			connection2 = object2:connect(v3)
		else
			connection2 = nil
		end

		return function()
			if connection then
				connection:disconnect()
			end

			if connection2 then
				connection2:disconnect()
			end
		end
	end, { callback, v2, v3, object, object2 })
end

return useFriendRequestPollTrigger

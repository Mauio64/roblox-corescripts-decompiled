require(script.Parent.swipeMath)

local function createSwipeMachine(flag: boolean)
	local phase = "idle"
	local v = false
	local flag2 = false
	local v2 = flag

	local function arrive(list)
		if phase == "entering" or phase == "settling" then
			phase = "resting"
			table.insert(list, { kind = "restartTimer" })
		elseif phase == "leaving" then
			phase = "gone"
			table.insert(list, { kind = "exited" })
		end
	end

	local function moveTo(list, target: string, carryVelocity: boolean)
		if not v2 then
			table.insert(list, { kind = "spring", target = target, carryVelocity = carryVelocity })

			return
		end

		table.insert(list, { kind = "jump", target = target })
		arrive(list)
	end

	local function collapse(list) -- 2 equivalent calls inferred from this helper
		if flag2 then
			flag2 = false
			table.insert(list, { kind = "collapse" })
		end
	end

	return {
		getPhase = function()
			return phase
		end,
		isExpanded = function()
			return flag2
		end,
		setReducedMotion = function(flag3: boolean)
			v2 = flag3
		end,
		start = function()
			local v3 = {}

			if phase ~= "idle" then
				return v3
			end

			phase = "entering"

			if not v2 then
				table.insert(v3, { kind = "jump", target = "exit" })
			end

			moveTo(v3, "rest", false)
			return v3
		end,
		press = function()
			local v3 = {}

			if v or phase == "idle" or phase == "leaving" or phase == "gone" then
				return v3
			end

			v = true

			if phase == "entering" or phase == "settling" then
				table.insert(v3, { kind = "stopSpring" })
			end

			return v3
		end,
		scroll = function()
			local v3 = {}

			if not v or flag2 then
				return v3
			end

			phase = "dragging"
			flag2 = true
			table.insert(v3, { kind = "expand" })
			table.insert(v3, { kind = "pauseTimer" })
			return v3
		end,
		release = function(p)
			local v3 = {}

			if not v then
				return v3
			end

			v = false

			if phase == "dragging" then
				collapse(v3) -- inferred equivalent call

				if p == "dismiss" then
					phase = "leaving"
					table.insert(v3, { kind = "dismiss" })
					moveTo(v3, "exit", true)
				else
					phase = "settling"
					moveTo(v3, "rest", true)
				end
			elseif phase == "entering" or phase == "settling" then
				moveTo(v3, "rest", false)
			end

			return v3
		end,
		requestExit = function()
			local exit = {}

			if phase == "leaving" or phase == "gone" then
				return exit
			end

			if phase == "idle" then
				phase = "gone"
				table.insert(exit, { kind = "exited" })
			else
				v = false
				collapse(exit) -- inferred equivalent call
				phase = "leaving"
				table.insert(exit, { kind = "pauseTimer" })
				moveTo(exit, "exit", false)
			end

			return exit
		end,
		settled = function()
			local v3 = {}

			if not v then
				arrive(v3)
			end

			return v3
		end
	}
end

return createSwipeMachine

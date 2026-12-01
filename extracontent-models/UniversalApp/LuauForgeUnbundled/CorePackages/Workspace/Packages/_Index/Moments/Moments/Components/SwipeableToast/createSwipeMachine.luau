require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/SwipeableToast/swipeMath")

local function createSwipeMachine(p2)
	local phase = "idle"
	local v5 = false
	local flag = false
	local v6 = p2

	local function arrive(list)
		if phase == "entering" or phase == "settling" then
			phase = "resting"
			table.insert(list, { kind = "restartTimer" })
		elseif phase == "leaving" then
			phase = "gone"
			table.insert(list, { kind = "exited" })
		end
	end

	local function moveTo(list, p3, p4)
		if not v6 then
			table.insert(list, { kind = "spring", target = p3, carryVelocity = p4 })

			return
		end

		table.insert(list, { kind = "jump", target = p3 })
		arrive(list)
	end

	local function collapse(list)
		if flag then
			flag = false
			table.insert(list, { kind = "collapse" })
		end
	end

	return {
		getPhase = function()
			return phase
		end,
		isExpanded = function()
			return flag
		end,
		setReducedMotion = function(p3)
			v6 = p3
		end,
		start = function()
			local v7 = {}

			if phase ~= "idle" then
				return v7
			end

			phase = "entering"

			if not v6 then
				table.insert(v7, { kind = "jump", target = "exit" })
			end

			moveTo(v7, "rest", false)
			return v7
		end,
		press = function()
			local v7 = {}

			if v5 or phase == "idle" or phase == "leaving" or phase == "gone" then
				return v7
			end

			v5 = true

			if phase == "entering" or phase == "settling" then
				table.insert(v7, { kind = "stopSpring" })
			end

			return v7
		end,
		scroll = function()
			local v7 = {}

			if not v5 or flag then
				return v7
			end

			phase = "dragging"
			flag = true
			table.insert(v7, { kind = "expand" })
			table.insert(v7, { kind = "pauseTimer" })
			return v7
		end,
		release = function(p3)
			local v7 = {}

			if not v5 then
				return v7
			end

			v5 = false

			if phase == "dragging" then
				if flag then
					flag = false
					table.insert(v7, { kind = "collapse" })
				end

				if p3 == "dismiss" then
					phase = "leaving"
					table.insert(v7, { kind = "dismiss" })
					moveTo(v7, "exit", true)
				else
					phase = "settling"
					moveTo(v7, "rest", true)
				end
			elseif phase == "entering" or phase == "settling" then
				moveTo(v7, "rest", false)
			end

			return v7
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
				v5 = false

				if flag then
					flag = false
					table.insert(exit, { kind = "collapse" })
				end

				phase = "leaving"
				table.insert(exit, { kind = "pauseTimer" })
				moveTo(exit, "exit", false)
			end

			return exit
		end,
		settled = function()
			local v7 = {}

			if not v5 then
				arrive(v7)
			end

			return v7
		end
	}
end

return createSwipeMachine

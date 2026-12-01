local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

require(parent.HttpClient)
require(parent.DataHydration.MomentsStoreTypes)
require(parent.MomentsTypes)
local Signals = require(parent.Signals)

local FFlagMomentsEngagementToastAnalytics = require(Moments.Flags.FFlagMomentsEngagementToastAnalytics)

local v = { "comments", "reactionMilestone", "likes", "rollup" }

local signal = Signals.createSignal(false)

local function defaultSchedule(p: number, callback)
	local thread = task.delay(p / 1000, callback)
	return function()
		pcall(task.cancel, thread)
	end
end

local function observeRequest(p, fn)
	local flag = false
	local v2 = nil

	local function stop() -- 2 equivalent calls inferred from this helper
		if flag then
			return
		end

		flag = true

		if v2 ~= nil then
			v2()
			v2 = nil
		end

		p.dispose()
	end

	local function settle(state) -- 1 equivalent call inferred from this helper
		if flag or state.status == "pending" then
			return
		end

		stop() -- inferred equivalent call
		fn(state)
	end

	local state = p.state(false)

	if state.status == "pending" then
		v2 = Signals.createEffect(function(p2)
			local state2 = p.state(p2)

			if not flag then
				if state2.status == "pending" then
					return
				end

				stop() -- inferred equivalent call
				fn(state2)
			end
		end)

		if flag and v2 ~= nil then
			v2()
			v2 = nil
		end
	else
		settle(state) -- inferred equivalent call
	end

	return stop
end

local function createNextToastCoordinator(data)
	local schedule = data.schedule or defaultSchedule

	local signal2, v2 = Signals.createSignal(nil)
	local trigger = nil

	local signal3, v3 = Signals.createSignal({})
	local count = 0
	local signal4, v4 = Signals.createSignal(true)

	local signal5, v5 = Signals.createSignal({})
	local count2 = 0

	local computed = Signals.createComputed(function(p)
		local set = {}

		for _, v6 in signal5(p) do
			for _, v7 in v6 do
				set[v7] = true
			end
		end

		local result = {}

		for _, v6 in v do
			if set[v6] then
				table.insert(result, v6)
			end
		end

		return result
	end)

	local computed2 = Signals.createComputed(function(p): boolean
		for _, v6 in signal3(p) do
			if not v6(p) then
				return true
			end
		end

		return false
	end)

	local computed3 = Signals.createComputed(function(p)
		local v6 = computed2(p) and signal4(p)

		if v6 then
			if signal2(p) == nil then
				return not data.getHasOtherToast(p)
					and not (data.getIsUploading(p) or data.getIsCoveringSheetOpen(p))
					and #computed(p) > 0
			end

			return false
		end

		return v6
	end)

	local v6 = nil

	local v7 = nil
	local v8 = nil

	local v9 = false
	local flag = false

	local function clearTimer() -- 3 equivalent calls inferred from this helper
		if v8 ~= nil then
			v8()
			v8 = nil
		end

		v9 = false
	end

	local fn

	local function enqueue(p, fromPing: boolean)
		if flag then
			return
		end

		local v10 = v6
		local v11 = {
			trigger = (p == "open" or v10 ~= nil and v10.trigger == "open") and "open" or "live",
			fromPing = 0
		}

		if not fromPing then
			fromPing = not (v10 == nil) and v10.fromPing
		end

		v11.fromPing = fromPing
		v6 = v11

		fn()
	end

	local function retryLater(p: number, flag2: boolean) -- 2 equivalent calls inferred from this helper
		clearTimer() -- inferred equivalent call
		v9 = flag2
		v8 = schedule(p, function()
			v8 = nil
			v9 = false

			if flag then
				return
			end

			local v10 = v6
			v6 = {
				trigger = (v10 == nil or v10.trigger ~= "open") and "live" or "open",
				fromPing = v10 ~= nil and v10.fromPing
			}

			fn()
		end)
	end

	local function settle(p, p2)
		if p2.status ~= "succeeded" or p2.result == nil then
			return
		end

		local result = p2.result

		if result.toast == nil then
			if result.retryAfter == nil then
				if p.fromPing then
					retryLater(2000, true) -- inferred equivalent call
				end
			else
				retryLater(math.clamp(result.retryAfter, 1, 1800) * 1000, false) -- inferred equivalent call
			end
		else
			if FFlagMomentsEngagementToastAnalytics then
				trigger = p.trigger
			end

			v2(result.toast)
		end
	end

	fn = function()
		local v10 = v6

		if flag or v7 ~= nil or v10 == nil or not computed3(false) then
			return
		end

		v6 = nil

		local v11 = v9 and { trigger = v10.trigger, fromPing = true } or v10
		clearTimer() -- inferred equivalent call
		local v12 = false
		local v13 = observeRequest(
			data.postNextToast({
				surface = "moments",
				kinds = computed(false),
				trigger = v11.trigger
			}, data.network),
			function(p)
				v12 = true
				v7 = nil
				settle(v11, p)
				fn()
			end
		)

		if not v12 then
			v7 = v13
		end
	end

	local v10 = false
	local v11 = { Signals.createEffect(function(p)
			local v11 = next(signal3(p)) ~= nil
			local v12 = computed3(p)
			local v13 = v11 and not v10
			v10 = v11

			if v13 then
				if flag then
					return
				end

				local v14 = v6
				v6 = {
					trigger = "open",
					fromPing = v14 ~= nil and v14.fromPing
				}

				fn()
			elseif v12 then
				fn()
			end
		end) }

	local function ping()
		if flag then
			return
		end

		local v12 = v6
		v6 = {
			trigger = (v12 == nil or v12.trigger ~= "open") and "live" or "open",
			fromPing = true
		}

		fn()
	end

	local function request(p)
		if flag then
			return
		end

		local v12 = v6
		v6 = {
			trigger = (p == "open" or v12 ~= nil and v12.trigger == "open") and "open" or "live",
			fromPing = v12 ~= nil and v12.fromPing
		}

		fn()
	end

	local function markSurfaceVisible(p)
		count += 1
		local v12 = count
		v3(function(p2)
			local clone = table.clone(p2)
			clone[v12] = p or signal
			return clone
		end)

		return function()
			v3(function(p2)
				if p2[v12] == nil then
					return p2
				end

				local clone = table.clone(p2)
				clone[v12] = nil
				return clone
			end)
		end
	end

	local function setForegrounded(flag2: boolean) -- 1 equivalent call inferred from this helper
		if flag2 and not (signal4(false) or flag) then
			local v12 = v6
			v6 = {
				trigger = "open",
				fromPing = v12 ~= nil and v12.fromPing
			}

			fn()
		end

		v4(flag2)
	end

	local function registerKinds(p)
		count2 += 1
		local v12 = count2
		v5(function(p2)
			local clone = table.clone(p2)
			clone[v12] = table.clone(p)
			return clone
		end)

		return function()
			v5(function(p2)
				if p2[v12] == nil then
					return p2
				end

				local clone = table.clone(p2)
				clone[v12] = nil
				return clone
			end)
		end
	end

	local connections = {}

	if data.onAppHidden ~= nil and data.onAppShown ~= nil then
		table.insert(connections, data.onAppHidden:Connect(function()
			v4(false)
		end))

		table.insert(connections, data.onAppShown:Connect(function()
			setForegrounded(true) -- inferred equivalent call
		end))
	end

	local function toastClosed()
		if signal2(false) == nil then
			return
		end

		if not flag then
			local v12 = v6
			v6 = {
				trigger = (v12 == nil or v12.trigger ~= "open") and "live" or "open",
				fromPing = v12 ~= nil and v12.fromPing
			}

			fn()
		end

		if FFlagMomentsEngagementToastAnalytics then
			trigger = nil
		end

		v2(nil)
	end

	local function dispose()
		flag = true
		v6 = nil
		clearTimer() -- inferred equivalent call

		if v7 ~= nil then
			v7()
			v7 = nil
		end

		for _, v12 in v11 do
			v12()
		end

		table.clear(v11)

		for _, connection in connections do
			connection:Disconnect()
		end

		table.clear(connections)
	end

	local function getCurrentToastTrigger()
		return trigger
	end

	return {
		getCurrentToast = signal2,
		getCurrentToastTrigger = getCurrentToastTrigger,
		ping = ping,
		request = request,
		markSurfaceVisible = markSurfaceVisible,
		setForegrounded = setForegrounded,
		registerKinds = registerKinds,
		toastClosed = toastClosed,
		dispose = dispose
	}
end

return createNextToastCoordinator

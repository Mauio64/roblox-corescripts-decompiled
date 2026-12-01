require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/HttpClient")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/MomentsTypes")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Signals")

local FFlagMomentsEngagementToastAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToastAnalytics")

local v5 = { "comments", "reactionMilestone", "likes", "rollup" }

local signal = Signals.createSignal(false)

local function defaultSchedule(p2, callback)
	local thread = task.delay(p2 / 1000, callback)
	return function()
		pcall(task.cancel, thread)
	end
end

local function observeRequest(p2, fn)
	local flag = false
	local v6 = nil

	local function stop()
		if flag then
			return
		end

		flag = true

		if v6 ~= nil then
			v6()
			v6 = nil
		end

		p2.dispose()
	end

	local function settle(p3)
		if flag or p3.status == "pending" then
			return
		end

		if not flag then
			flag = true

			if v6 ~= nil then
				v6()
				v6 = nil
			end

			p2.dispose()
		end

		fn(p3)
	end

	local state = p2.state(false)

	if state.status == "pending" then
		v6 = Signals.createEffect(function(p3)
			local state2 = p2.state(p3)

			if not flag then
				if state2.status == "pending" then
					return
				end

				if not flag then
					flag = true

					if v6 ~= nil then
						v6()
						v6 = nil
					end

					p2.dispose()
				end

				fn(state2)
			end
		end)

		if flag and v6 ~= nil then
			v6()
			v6 = nil
		end
	elseif not flag and state.status ~= "pending" then
		if not flag then
			flag = true

			if v6 ~= nil then
				v6()
				v6 = nil
			end

			p2.dispose()
		end

		fn(state)
	end

	return stop
end

local function createNextToastCoordinator(data)
	local schedule = data.schedule or defaultSchedule

	local signal2, v6 = Signals.createSignal(nil)
	local trigger = nil

	local signal3, v7 = Signals.createSignal({})
	local count = 0
	local signal4, v8 = Signals.createSignal(true)

	local signal5, v9 = Signals.createSignal({})
	local count2 = 0

	local computed = Signals.createComputed(function(p2)
		local set = {}

		for k, v10 in signal5(p2) do
			for k2, v11 in v10 do
				set[v11] = true
			end
		end

		local result = {}

		for k, v10 in v5 do
			if set[v10] then
				table.insert(result, v10)
			end
		end

		return result
	end)

	local computed2 = Signals.createComputed(function(p2): boolean
		for k, v10 in signal3(p2) do
			if not v10(p2) then
				return true
			end
		end

		return false
	end)

	local computed3 = Signals.createComputed(function(p2)
		local v10 = computed2(p2) and signal4(p2)

		if v10 then
			if signal2(p2) == nil then
				v10 = not data.getHasOtherToast(p2)
					and not (data.getIsUploading(p2) or data.getIsCoveringSheetOpen(p2))
					and #computed(p2) > 0
			else
				v10 = false
			end
		end

		return v10
	end)

	local v10 = nil

	local v11 = nil
	local v12 = nil

	local v13 = false
	local flag = false

	local function clearTimer()
		if v12 ~= nil then
			v12()
			v12 = nil
		end

		v13 = false
	end

	local fn

	local function enqueue(p2, fromPing)
		if flag then
			return
		end

		local v14 = v10
		local v15 = {
			trigger = (p2 == "open" or v14 ~= nil and v14.trigger == "open") and "open" or "live",
			fromPing = 0
		}

		if not fromPing then
			fromPing = not (v14 == nil) and v14.fromPing
		end

		v15.fromPing = fromPing
		v10 = v15

		fn()
	end

	local function retryLater(p2, p3)
		if v12 ~= nil then
			v12()
			v12 = nil
		end

		v13 = false

		v13 = p3
		v12 = schedule(p2, function()
			v12 = nil
			v13 = false

			if flag then
				return
			end

			local v14 = v10
			v10 = {
				trigger = (v14 == nil or v14.trigger ~= "open") and "live" or "open",
				fromPing = v14 ~= nil and v14.fromPing
			}

			fn()
		end)
	end

	local function settle(p2, p3)
		if p3.status ~= "succeeded" or p3.result == nil then
			return
		end

		local result = p3.result

		if result.toast == nil then
			if result.retryAfter == nil then
				if p2.fromPing then
					if v12 ~= nil then
						v12()
						v12 = nil
					end

					v13 = false

					v13 = true
					v12 = schedule(2000, function()
						v12 = nil
						v13 = false

						if flag then
							return
						end

						local v14 = v10
						v10 = {
							trigger = (v14 == nil or v14.trigger ~= "open") and "live" or "open",
							fromPing = v14 ~= nil and v14.fromPing
						}

						fn()
					end)
				end
			else
				local v14 = math.clamp(result.retryAfter, 1, 1800) * 1000

				if v12 ~= nil then
					v12()
					v12 = nil
				end

				v13 = false

				v13 = false
				v12 = schedule(v14, function()
					v12 = nil
					v13 = false

					if flag then
						return
					end

					local v15 = v10
					v10 = {
						trigger = (v15 == nil or v15.trigger ~= "open") and "live" or "open",
						fromPing = v15 ~= nil and v15.fromPing
					}

					fn()
				end)
			end
		else
			if FFlagMomentsEngagementToastAnalytics then
				trigger = p2.trigger
			end

			v6(result.toast)
		end
	end

	fn = function()
		local v14 = v10

		if flag or v11 ~= nil or v14 == nil or not computed3(false) then
			return
		end

		v10 = nil

		local v15 = v13 and { trigger = v14.trigger, fromPing = true } or v14

		if v12 ~= nil then
			v12()
			v12 = nil
		end

		v13 = false

		local v16 = false
		local v17 = observeRequest(
			data.postNextToast(
				{ surface = "moments", kinds = computed(false), trigger = v15.trigger },
				data.network
			),
			function(p2)
				v16 = true
				v11 = nil
				settle(v15, p2)
				fn()
			end
		)

		if not v16 then
			v11 = v17
		end
	end

	local v14 = false
	local v15 = { Signals.createEffect(function(p2)
			local v16 = next(signal3(p2)) ~= nil
			local v17 = computed3(p2)
			local v18 = v16 and not v14
			v14 = v16

			if v18 then
				if flag then
					return
				end

				local v19 = v10
				v10 = {
					trigger = "open",
					fromPing = v19 ~= nil and v19.fromPing
				}

				fn()
			elseif v17 then
				fn()
			end
		end) }

	local function ping()
		if flag then
			return
		end

		local v16 = v10
		v10 = {
			trigger = (v16 == nil or v16.trigger ~= "open") and "live" or "open",
			fromPing = true
		}

		fn()
	end

	local function request(p2)
		if flag then
			return
		end

		local v16 = v10
		v10 = {
			trigger = (p2 == "open" or v16 ~= nil and v16.trigger == "open") and "open" or "live",
			fromPing = v16 ~= nil and v16.fromPing
		}

		fn()
	end

	local function markSurfaceVisible(p2)
		count += 1
		local v16 = count
		v7(function(p3)
			local clone = table.clone(p3)
			clone[v16] = p2 or signal
			return clone
		end)

		return function()
			v7(function(p3)
				if p3[v16] == nil then
					return p3
				end

				local clone = table.clone(p3)
				clone[v16] = nil
				return clone
			end)
		end
	end

	local function setForegrounded(p2)
		if p2 and not (signal4(false) or flag) then
			local v16 = v10
			v10 = {
				trigger = "open",
				fromPing = v16 ~= nil and v16.fromPing
			}

			fn()
		end

		v8(p2)
	end

	local function registerKinds(p2)
		count2 += 1
		local v16 = count2
		v9(function(p3)
			local clone = table.clone(p3)
			clone[v16] = table.clone(p2)
			return clone
		end)

		return function()
			v9(function(p3)
				if p3[v16] == nil then
					return p3
				end

				local clone = table.clone(p3)
				clone[v16] = nil
				return clone
			end)
		end
	end

	local connections = {}

	if data.onAppHidden ~= nil and data.onAppShown ~= nil then
		table.insert(connections, data.onAppHidden:Connect(function()
			v8(false)
		end))

		table.insert(connections, data.onAppShown:Connect(function()
			if not (signal4(false) or flag) then
				local v16 = v10
				v10 = {
					trigger = "open",
					fromPing = v16 ~= nil and v16.fromPing
				}

				fn()
			end

			v8(true)
		end))
	end

	local function toastClosed()
		if signal2(false) == nil then
			return
		end

		if not flag then
			local v16 = v10
			v10 = {
				trigger = (v16 == nil or v16.trigger ~= "open") and "live" or "open",
				fromPing = v16 ~= nil and v16.fromPing
			}

			fn()
		end

		if FFlagMomentsEngagementToastAnalytics then
			trigger = nil
		end

		v6(nil)
	end

	local function dispose()
		flag = true
		v10 = nil

		if v12 ~= nil then
			v12()
			v12 = nil
		end

		v13 = false

		if v11 ~= nil then
			v11()
			v11 = nil
		end

		for k, v16 in v15 do
			v16()
		end

		table.clear(v15)

		for k, connection in connections do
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

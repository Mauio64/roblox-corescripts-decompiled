local defineFastInt = game:DefineFastInt("LuaAppSduiGameDwellSendSettleMs", 250)

local function createDeferredDwellSender()
	local v = {}
	local v2 = 1
	local count = 0
	local thread = nil
	local lastTime = nil
	local v3 = math.max(0, defineFastInt) / 1000

	local function hasQueuedBatches(): boolean -- 4 equivalent calls inferred from this helper
		return v2 <= count
	end

	local function dequeueNextBatch() -- 2 equivalent calls inferred from this helper
		local v4 = v[v2]
		v[v2] = nil
		v2 += 1

		if not hasQueuedBatches() then -- inferred equivalent call
			v2 = 1
			count = 0
		end

		return v4
	end

	local function getRemainingSettleSeconds() -- 4 equivalent calls inferred from this helper
		if lastTime == nil or v3 <= 0 then
			return 0
		end

		return (math.max(0, v3 - (os.clock() - lastTime)))
	end

	local fn

	local function scheduleNextDrain()
		if thread ~= nil or not hasQueuedBatches() then -- inferred equivalent call
			return
		end

		local v4 = math.max(1 / 60, getRemainingSettleSeconds()) -- inferred equivalent call
		thread = task.delay(v4, fn)
	end

	fn = function()
		thread = nil

		if not (v2 <= count) then
			return
		end

		local remainingSettleSeconds = getRemainingSettleSeconds() -- inferred equivalent call

		if remainingSettleSeconds > 0 then
			thread = task.delay(remainingSettleSeconds, fn)
			return
		end

		dequeueNextBatch()() -- inferred equivalent call

		if thread == nil and v2 <= count then
			local v4 = math.max(1 / 60, getRemainingSettleSeconds()) -- inferred equivalent call
			thread = task.delay(v4, fn)
		end
	end

	return {
		enqueue = function(p)
			count += 1
			v[count] = p

			if thread == nil and hasQueuedBatches() then -- inferred equivalent call
				local v4 = math.max(1 / 60, getRemainingSettleSeconds()) -- inferred equivalent call
				thread = task.delay(v4, fn)
			end
		end,
		recordScrollActivity = function()
			lastTime = os.clock()
		end,
		flushAll = function()
			if thread ~= nil then
				task.cancel(thread)
				thread = nil
			end

			while hasQueuedBatches() do -- inferred equivalent call
				dequeueNextBatch()() -- inferred equivalent call
			end
		end
	}
end

return createDeferredDwellSender

local defineFastInt = game:DefineFastInt("LuaAppSduiGameDwellSendSettleMs", 250)

local function createDeferredDwellSender()
	local v5 = {}
	local v6 = 1
	local count = 0
	local thread = nil
	local lastTime = nil
	local v7 = math.max(0, defineFastInt) / 1000

	local function hasQueuedBatches(): boolean
		return v6 <= count
	end

	local function dequeueNextBatch()
		local v8 = v5[v6]
		v5[v6] = nil
		v6 += 1

		if not (v6 <= count) then
			v6 = 1
			count = 0
		end

		return v8
	end

	local function getRemainingSettleSeconds()
		if lastTime == nil or v7 <= 0 then
			return 0
		end

		return (math.max(0, v7 - (os.clock() - lastTime)))
	end

	local fn

	local function scheduleNextDrain()
		if thread ~= nil or not (v6 <= count) then
			return
		end

		local v8 = math.max(
			1 / 60,
			(lastTime == nil or v7 <= 0) and 0 or math.max(0, v7 - (os.clock() - lastTime))
		)
		thread = task.delay(v8, fn)
	end

	fn = function()
		thread = nil

		if not (v6 <= count) then
			return
		end

		local v8 = (lastTime == nil or v7 <= 0) and 0 or math.max(0, v7 - (os.clock() - lastTime))

		if v8 > 0 then
			thread = task.delay(v8, fn)
			return
		end

		local v9 = v5[v6]
		v5[v6] = nil
		v6 += 1

		if not (v6 <= count) then
			v6 = 1
			count = 0
		end

		v9()

		if thread == nil and v6 <= count then
			local v10 = math.max(
				1 / 60,
				(lastTime == nil or v7 <= 0) and 0 or math.max(0, v7 - (os.clock() - lastTime))
			)
			thread = task.delay(v10, fn)
		end
	end

	return {
		enqueue = function(p2)
			count += 1
			v5[count] = p2

			if thread == nil and v6 <= count then
				local v8 = math.max(
					1 / 60,
					(lastTime == nil or v7 <= 0) and 0 or math.max(0, v7 - (os.clock() - lastTime))
				)
				thread = task.delay(v8, fn)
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

			while v6 <= count do
				local v8 = v5[v6]
				v5[v6] = nil
				v6 += 1

				if not (v6 <= count) then
					v6 = 1
					count = 0
				end

				v8()
			end
		end
	}
end

return createDeferredDwellSender

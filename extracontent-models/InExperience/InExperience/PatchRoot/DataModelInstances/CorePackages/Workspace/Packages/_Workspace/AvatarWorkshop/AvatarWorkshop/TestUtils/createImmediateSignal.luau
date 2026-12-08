local function createImmediateSignal()
	local v = {}
	local threads = {}

	local event = {}

	function event.Connect(_, p)
		local v2 = {}
		function v2.Disconnect()
			v[v2] = nil
		end
		v[v2] = p
		return v2
	end

	function event.Wait()
		table.insert(threads, coroutine.running())
		return coroutine.yield()
	end

	local immediateSignal = { Event = event }

	function immediateSignal.Fire(_, ...)
		for _, callback in table.clone(v) do
			task.spawn(callback, ...)
		end

		local v2 = threads
		threads = {}

		for _, callback in v2 do
			task.spawn(callback, ...)
		end
	end

	return immediateSignal
end

return createImmediateSignal

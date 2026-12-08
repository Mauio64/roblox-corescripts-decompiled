local function createFakeSignal()
	local v = {}
	local fakeSignal = {}

	function fakeSignal.Connect(_, p)
		local v2 = { Connected = true }
		v[v2] = p
		function v2.Disconnect()
			v2.Connected = false
			v[v2] = nil
		end
		return v2
	end

	fakeSignal.connect = fakeSignal.Connect

	function fakeSignal.Fire(_, ...)
		local v2 = {}

		for k, v3 in v do
			v2[k] = v3
		end

		for k, v3 in v2 do
			if k.Connected then
				v3(...)
			end
		end
	end

	function fakeSignal.getListenerCount(_)
		local count = 0

		for _ in v do
			count += 1
		end

		return count
	end

	return fakeSignal
end

return createFakeSignal

local function createDefaultVoiceDeviceRequester(data)
	local v = {}
	local v2 = {}

	local function tryCreateDevice(p)
		local success, result = pcall(data.isVoiceEnabledAsync, p)

		if not success then
			data.log("Error getting voice enabled status for", p.Name, ": \"", result, "\"")
			return
		end

		data.log("Voice enabled for", p.Name, ":", result)

		if result and data.isPlayerInGame(p) then
			xpcall(data.createDevice, function(p2)
				data.log("Error creating voice device for", p.Name, ": \"", p2, "\"")
			end, p)
		end
	end

	return function(p)
		if v[p] then
			v2[p] = true
			return
		end

		if data.playerHasDevice(p) then
			data.log("Skipping voice device for", p.Name, "that already has one")
			return
		end

		v[p] = true

		repeat
			v2[p] = nil
			tryCreateDevice(p)
		until not v2[p] or data.playerHasDevice(p) or not data.isPlayerInGame(p)

		v[p] = nil
		v2[p] = nil
	end
end

return createDefaultVoiceDeviceRequester

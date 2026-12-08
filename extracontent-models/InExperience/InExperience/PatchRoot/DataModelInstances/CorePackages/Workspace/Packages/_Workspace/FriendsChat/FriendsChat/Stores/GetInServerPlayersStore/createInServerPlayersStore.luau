local parent = script:FindFirstAncestor("FriendsChat").Parent

local Signals = require(parent.Signals)

local function createInServerPlayersStore(data)
	local function isLocalUser(p: number): boolean -- 2 equivalent calls inferred from this helper
		return p == data.getLocalUserId()
	end

	local v = {}
	local set = {}

	for _, v2 in data.getPlayerUserIds() do
		if isLocalUser(v2) then -- inferred equivalent call
			continue
		end

		table.insert(v, (tostring(v2)))

		if data.isBlocked(v2) then
			set[tostring(v2)] = true
		end
	end

	local signal, v2 = Signals.createSignal(v)
	local signal2, v3 = Signals.createSignal(set)

	local function setBlocked(p: number, flag: boolean) -- 1 equivalent call inferred from this helper
		local v4 = tostring(p)
		v3(function(p2)
			if (p2[v4] == true) == flag then
				return p2
			end

			local clone = table.clone(p2)

			if flag then
				clone[v4] = true
				return clone
			end

			clone[v4] = nil

			return clone
		end)
	end

	local v4 = {
		data.onPlayerAdded(function(p: number)
			if isLocalUser(p) then -- inferred equivalent call
				return
			end

			setBlocked(p, data.isBlocked(p)) -- inferred equivalent call
			local v4 = tostring(p)
			v2(function(list)
				if table.find(list, v4) ~= nil then
					return list
				end

				local clone = table.clone(list)
				table.insert(clone, v4)
				return clone
			end)
		end),
		data.onPlayerRemoving(function(p: number)
			local v4 = tostring(p)
			v2(function(list)
				local index = table.find(list, v4)

				if index == nil then
					return list
				end

				local clone = table.clone(list)
				table.remove(clone, index)
				return clone
			end)
		end),
		data.onBlockedStatusChanged(setBlocked)
	}

	return {
		getUserIds = Signals.createComputed(function(p)
			local v5 = signal2(p)
			local result = {}

			for _, v6 in signal(p) do
				if not v5[v6] then
					table.insert(result, v6)
				end
			end

			return result
		end),
		dispose = function()
			for _, v5 in v4 do
				v5()
			end

			table.clear(v4)
		end
	}
end

return createInServerPlayersStore

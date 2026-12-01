local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local v = {}
local v2 = nil

local function isNameCharacter(value: string): boolean -- 2 equivalent calls inferred from this helper
	return string.match(value, "[%w_]") ~= nil
end

local function findWholeName(value: string, value2: string, p: number)
	if value2 == "" then
		return nil, nil
	end

	local v3 = string.lower(value)
	local v4 = string.lower(value2)

	while true do
		local v5, v6 = string.find(v3, v4, p, true)

		if v5 == nil or v6 == nil then
			return nil, nil
		end

		local v7 = not (v5 > 1) and "" or string.sub(value, v5 - 1, v5 - 1)
		local v8 = not (v6 < #value) and "" or string.sub(value, v6 + 1, v6 + 1)
		local v9

		if v7 == "" then
			v9 = true
		else
			v9 = not isNameCharacter(v7) -- inferred equivalent call
		end

		local v10

		if v8 == "" then
			v10 = true
		else
			v10 = not isNameCharacter(v8) -- inferred equivalent call
		end

		if v9 and v10 then
			return v5, v6
		end

		p = v5 + 1
	end
end

local PlaybackAnonymizer = {}

function PlaybackAnonymizer.resolveName(p: string)
	return v[p]
end

function PlaybackAnonymizer.failureReason()
	return v2
end

function PlaybackAnonymizer.start(data)
	local v3

	if data and data.root then
		v3 = { data.root }
	elseif data and data.roots then
		v3 = data.roots
	else
		v3 = { Workspace, Players, CoreGui }
	end

	local players

	if data and data.players then
		players = data.players
	else
		players = Players:GetPlayers()
	end

	local v4

	if data and data.connectPlayerAdded then
		v4 = data.connectPlayerAdded
	else
		v4 = function(onPlayerAdded)
			local playerAddedConnection = Players.PlayerAdded:Connect(onPlayerAdded)
			return function()
				playerAddedConnection:Disconnect()
			end
		end
	end

	local v5 = {}
	local v6 = {}
	local object = setmetatable({}, { __mode = "k" })
	local v7 = {}
	local set = {}

	local set2 = {}
	local object2 = setmetatable({}, { __mode = "k" })
	local v8 = {}
	local object3 = setmetatable({}, { __mode = "k" })
	local v9 = {}
	local v10 = 1
	local flag = false
	local v11 = false
	v = v5
	v2 = nil

	for _, player in players do
		if type(player.Name) == "string" and player.Name ~= "" then
			set[string.lower(player.Name)] = true
		end

		if type(player.DisplayName) == "string" and player.DisplayName ~= "" then
			set[string.lower(player.DisplayName)] = true
		end
	end

	local function anonymizeText(value: string)
		local v12 = 1
		local v13 = {}

		while v12 <= #value do
			local v14 = nil
			local v15 = nil
			local v16 = nil

			for _, v17 in v6 do
				local wholeName, v18 = findWholeName(value, v17, v12)

				if not (wholeName ~= nil and (v14 == nil or wholeName < v14)) then
					continue
				end

				v16 = v5[v17]
				v15 = v18
				v14 = wholeName
			end

			if v14 == nil or v15 == nil or v16 == nil then
				table.insert(v13, (string.sub(value, v12)))
				break
			end

			table.insert(v13, (string.sub(value, v12, v14 - 1)))
			table.insert(v13, v16)
			v12 = v15 + 1
		end

		return table.concat(v13)
	end

	local function anonymizeRichText(value: string)
		local v12 = 1
		local v13 = {}

		while v12 <= #value do
			local v14, v15 = string.find(value, "<[^<>]*>", v12)

			if v14 == nil or v15 == nil then
				table.insert(v13, anonymizeText(string.sub(value, v12)))
				break
			end

			table.insert(v13, anonymizeText(string.sub(value, v12, v14 - 1)))
			table.insert(v13, (string.sub(value, v14, v15)))
			v12 = v15 + 1
		end

		return table.concat(v13)
	end

	local function isRichText(instance, p: string) -- 1 equivalent call inferred from this helper
		if p ~= "Text" then
			return false
		end

		local success, result = pcall(function()
			return instance.RichText
		end)

		return success and result == true
	end

	local function sanitizeProperty(instance, p: string)
		local v12 = object2[instance]
		local v13 = v12 and v12[p]

		if v13 == nil or v13.applying then
			return
		end

		local success, result = pcall(function()
			return instance[p]
		end)

		if not success or type(result) ~= "string" then
			return
		end

		local v14

		if result == v13.lastApplied and v13.lastSource ~= nil then
			v14 = v13.lastSource
		else
			v13.lastSource = result
			v14 = result
		end

		local lastApplied = v13.replacement

		if not lastApplied then
			if isRichText(instance, p) then -- inferred equivalent call
				lastApplied = anonymizeRichText(v14)
			else
				lastApplied = anonymizeText(v14)
			end
		end

		if lastApplied == result then
			return
		end

		v13.applying = true
		local v15 = pcall(function()
			instance[p] = lastApplied
		end)
		v13.applying = false

		if v15 then
			v13.lastApplied = lastApplied
		elseif not v13.writeFailureWarned then
			v13.writeFailureWarned = true
			local v16

			if typeof(instance) == "Instance" then
				v16 = instance.ClassName
			else
				v16 = typeof(instance)
			end

			local v17 = "write-failed property=" .. p .. " instanceType=" .. v16
			warn("[PLAYBACKANON] " .. v17)

			if v == v5 then
				v2 = v17
			end
		end
	end

	local function trackConnection(p, p2) -- 4 equivalent calls inferred from this helper
		v8[p] = true

		if p2 ~= nil then
			local v12 = object3[p2]

			if v12 == nil then
				v12 = {}
				object3[p2] = v12
			end

			v12[p] = true
		end
	end

	local function unwatchInstance(instance) -- 1 equivalent call inferred from this helper
		object2[instance] = nil

		object[instance] = nil
		local v12 = object3[instance]

		if v12 == nil then
			return
		end

		object3[instance] = nil

		for connection in v12 do
			connection:Disconnect()
			v8[connection] = nil
		end
	end

	local function ensureInstanceCleanup(instance)
		if typeof(instance) ~= "Instance" or object3[instance] ~= nil then
			return
		end

		object3[instance] = {}
		trackConnection(instance.AncestryChanged:Connect(function() -- inferred equivalent call
			local v12 = false

			for _, ancestor in v3 do
				if instance == ancestor or instance:IsDescendantOf(ancestor) then
					v12 = true
					break
				end
			end

			if not v12 then
				unwatchInstance(instance) -- inferred equivalent call
			end
		end), instance)
	end

	local function watchProperty(instance, propertyName: string, onChanged, replacement: string?)
		local v12 = object2[instance]

		if v12 == nil then
			v12 = {}
			object2[instance] = v12
		end

		local v13 = v12[propertyName]

		if v13 == nil then
			v12[propertyName] = {
				applying = false,
				lastSource = nil,
				lastApplied = nil,
				onChanged = onChanged,
				replacement = replacement,
				writeFailureWarned = false
			}

			ensureInstanceCleanup(instance)
			local success, result = pcall(function()
				return instance:GetPropertyChangedSignal(propertyName)
			end)

			if success then
				trackConnection(result:Connect(function() -- inferred equivalent call
					local v14 = object2[instance]
					local v15 = v14 and v14[propertyName]

					if v15 == nil or v15.onChanged == nil then
						sanitizeProperty(instance, propertyName)
					else
						v15.onChanged()
					end
				end), instance)
			end

			if onChanged == nil then
				sanitizeProperty(instance, propertyName)
			else
				onChanged()
			end
		else
			if replacement ~= nil then
				v13.replacement = replacement
			end

			if onChanged == nil then
				if replacement ~= nil then
					sanitizeProperty(instance, propertyName)
				end
			else
				v13.onChanged = onChanged
				onChanged()
			end
		end
	end

	local function fn()
		local v12 = {}

		for k, v13 in pairs(object2) do
			for k2 in pairs(v13) do
				table.insert(v12, { instance = k, property = k2 })
			end
		end

		for _, v13 in v12 do
			sanitizeProperty(v13.instance, v13.property)
		end
	end

	local function scheduleSanitizeAll() -- 7 equivalent calls inferred from this helper
		if flag then
			return
		end

		flag = true
		task.defer(function()
			if not flag then
				return
			end

			flag = false

			if not v11 then
				fn()
			end
		end)
	end

	local function rememberName(value, p: string): boolean
		if type(value) ~= "string" or value == "" or value == p or v5[value] ~= nil then
			return false
		end

		if set2[string.lower(value)] then
			return false
		end

		v5[value] = p
		table.insert(v6, value)
		table.sort(v6, function(a, b): boolean
			return #a > #b
		end)

		return true
	end

	local function watchIdentityProperty(p, p2: string, replacement: string)
		local function rememberAndSanitize()
			local v12 = object2[p]
			local v13 = v12 and v12[p2]

			if v13 == nil or v13.applying then
				return
			end

			local success, result = pcall(function()
				return p[p2]
			end)
			local v14

			if success and result ~= v13.lastApplied then
				v14 = rememberName(result, replacement)
			else
				v14 = false
			end

			sanitizeProperty(p, p2)

			if v14 then
				scheduleSanitizeAll() -- inferred equivalent call
			end
		end

		watchProperty(p, p2, rememberAndSanitize, replacement)
	end

	local function watchVisibleInstance(descendant)
		if descendant:IsA("TextLabel") or descendant:IsA("TextButton") or descendant:IsA("TextBox") then
			watchProperty(descendant, "Text")
		elseif descendant:IsA("StringValue") then
			watchProperty(descendant, "Value")
		elseif descendant:IsA("Humanoid") then
			watchProperty(descendant, "DisplayName")
			watchProperty(descendant, "InternalDisplayName")
			local parent = descendant.Parent

			if parent and parent:IsA("Model") then
				watchProperty(parent, "Name")
			end
		end
	end

	local function watchCharacterIdentity(instance, replacement: string)
		local v12 = "Name"
		local function rememberAndSanitize()
			local v13 = object2[instance]
			local v14 = v13 and v13[v12]

			if v14 == nil or v14.applying then
				return
			end

			local success, result = pcall(function()
				return instance[v12]
			end)
			local v15

			if success and result ~= v14.lastApplied then
				v15 = rememberName(result, replacement)
			else
				v15 = false
			end

			sanitizeProperty(instance, v12)

			if v15 then
				scheduleSanitizeAll() -- inferred equivalent call
			end
		end

		watchProperty(instance, "Name", rememberAndSanitize, replacement)

		if typeof(instance) ~= "Instance" then
			return
		end

		local humanoid = instance:FindFirstChildOfClass("Humanoid")

		if humanoid ~= nil then
			local v13 = "DisplayName"
			local function rememberAndSanitize2()
				local v14 = object2[humanoid]
				local v15 = v14 and v14[v13]

				if v15 == nil or v15.applying then
					return
				end

				local success, result = pcall(function()
					return humanoid[v13]
				end)
				local v16

				if success and result ~= v15.lastApplied then
					v16 = rememberName(result, replacement)
				else
					v16 = false
				end

				sanitizeProperty(humanoid, v13)

				if v16 then
					scheduleSanitizeAll() -- inferred equivalent call
				end
			end

			watchProperty(humanoid, "DisplayName", rememberAndSanitize2, replacement)
			local v14 = "InternalDisplayName"
			local function rememberAndSanitize3()
				local v15 = object2[humanoid]
				local v16 = v15 and v15[v14]

				if v16 == nil or v16.applying then
					return
				end

				local success, result = pcall(function()
					return humanoid[v14]
				end)
				local v17

				if success and result ~= v16.lastApplied then
					v17 = rememberName(result, replacement)
				else
					v17 = false
				end

				sanitizeProperty(humanoid, v14)

				if v17 then
					scheduleSanitizeAll() -- inferred equivalent call
				end
			end

			watchProperty(humanoid, "InternalDisplayName", rememberAndSanitize3, replacement)
		end
	end

	local function watchPlayer(player)
		if object[player] ~= nil then
			return
		end

		local userId = tonumber(player.UserId)

		if type(player.Name) == "string" and player.Name ~= "" then
			set[string.lower(player.Name)] = true
		end

		if type(player.DisplayName) == "string" and player.DisplayName ~= "" then
			set[string.lower(player.DisplayName)] = true
		end

		local v12

		if userId == nil or not (userId > 0) then
			v12 = nil
		else
			v12 = v7[userId]
		end

		if v12 == nil then
			repeat
				v12 = "Player" .. tostring(v10)
				v10 += 1
			until not set[string.lower(v12)]

			if userId ~= nil and userId > 0 then
				v7[userId] = v12
			end
		end

		object[player] = v12
		set2[string.lower(v12)] = true
		rememberName(player.Name, v12)
		rememberName(player.DisplayName, v12)

		local replacement = v12
		local v13 = "Name"
		local function rememberAndSanitize()
			local v14 = object2[player]
			local v15 = v14 and v14[v13]

			if v15 == nil or v15.applying then
				return
			end

			local success, result = pcall(function()
				return player[v13]
			end)
			local v16

			if success and result ~= v15.lastApplied then
				v16 = rememberName(result, replacement)
			else
				v16 = false
			end

			sanitizeProperty(player, v13)

			if v16 then
				scheduleSanitizeAll() -- inferred equivalent call
			end
		end

		watchProperty(player, "Name", rememberAndSanitize, replacement)

		local replacement2 = v12
		local v14 = "DisplayName"
		local function rememberAndSanitize2()
			local v15 = object2[player]
			local v16 = v15 and v15[v14]

			if v16 == nil or v16.applying then
				return
			end

			local success, result = pcall(function()
				return player[v14]
			end)
			local v17

			if success and result ~= v16.lastApplied then
				v17 = rememberName(result, replacement2)
			else
				v17 = false
			end

			sanitizeProperty(player, v14)

			if v17 then
				scheduleSanitizeAll() -- inferred equivalent call
			end
		end

		watchProperty(player, "DisplayName", rememberAndSanitize2, replacement2)

		local character = player.Character

		if character then
			watchCharacterIdentity(character, v12)
		end

		local success, result = pcall(function()
			return player.CharacterAdded
		end)

		if success and result then
			trackConnection(result:Connect(function(p) -- inferred equivalent call
				watchCharacterIdentity(p, v12)
			end), player)
		end

		scheduleSanitizeAll() -- inferred equivalent call
	end

	table.sort(players, function(a, b): boolean
		local userId = tonumber(a.UserId) or 0
		local userId2 = tonumber(b.UserId) or 0

		if userId == userId2 then
			return tostring(a.Name) < tostring(b.Name)
		end

		return userId < userId2
	end)

	for _, player in players do
		watchPlayer(player)
	end

	for _, folder in v3 do
		for _, descendant in folder:GetDescendants() do
			watchVisibleInstance(descendant)
		end

		local descendantAddedConnection, v12 = folder.DescendantAdded:Connect(watchVisibleInstance)
		trackConnection(descendantAddedConnection, v12) -- inferred equivalent call
	end

	table.insert(v9, v4(watchPlayer))

	fn()
	flag = false
	print("[PLAYBACKANON] enabled source=lua")

	return function()
		v11 = true
		flag = false

		for connection in v8 do
			connection:Disconnect()
		end

		for _, v12 in v9 do
			v12()
		end

		if v == v5 then
			v = {}
			v2 = nil
		end
	end
end

return PlaybackAnonymizer

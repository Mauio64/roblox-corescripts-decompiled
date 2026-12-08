local Players = game:GetService("Players")

local AimAlignmentProbe = require(script.Parent.AimAlignmentProbe)

local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)

local function translatedPosition(base: UDim2, offset: Vector2) -- 1 equivalent call inferred from this helper
	return UDim2.new(
		base.X.Scale,
		base.X.Offset + math.round(offset.X),
		base.Y.Scale,
		base.Y.Offset + math.round(offset.Y)
	)
end

local function isEnabledScreenGuiDescendant(p, p2)
	local parent = p.Parent

	while parent ~= nil and parent ~= p2 do
		if parent:IsA("GuiObject") and not parent.Visible then
			return false
		end

		if parent:IsA("ScreenGui") then
			return parent.Enabled
		end

		if parent:IsA("BillboardGui") or parent:IsA("SurfaceGui") then
			return false
		end

		parent = parent.Parent
	end

	return false
end

local function isWeaponCrosshair(guiObject, folder): boolean
	if string.lower(guiObject.Name) ~= "crosshair" then
		return false
	end

	local parent = guiObject.Parent

	while parent ~= nil and parent ~= folder do
		if parent.Name == "Mouse" then
			return true
		end

		parent = parent.Parent
	end

	return false
end

local function discover(folder, vector2: Vector2?, vector2_2: Vector2)
	local guiObjects = {}

	local result = {}
	local guiObjects2 = {}

	for _, guiObject in folder:GetDescendants() do
		if not (guiObject:IsA("GuiObject") and guiObject.Visible and isEnabledScreenGuiDescendant(guiObject, folder)) then
			continue
		end

		local absoluteSize = guiObject.AbsoluteSize
		local v = isWeaponCrosshair(guiObject, folder)
		local v2 = v and 256 or 128

		if not (absoluteSize.X > 0 and absoluteSize.Y > 0 and absoluteSize.X <= v2 and absoluteSize.Y <= v2) then
			continue
		end

		local v3 = guiObject.AbsolutePosition + absoluteSize / 2
		local v4

		if vector2 == nil or not (math.abs(v3.X - vector2.X) <= 8) then
			v4 = false
		else
			v4 = math.abs(v3.Y - vector2.Y) <= 8
		end

		local v5

		if math.abs(v3.X - vector2_2.X) <= 128 then
			v5 = math.abs(v3.Y - vector2_2.Y) <= 128
		else
			v5 = false
		end

		local v6

		if vector2 == nil or not (math.abs(v3.X - vector2.X) <= 128) then
			v6 = false
		else
			v6 = math.abs(v3.Y - vector2.Y) <= 128
		end

		if v then
			if v3.X >= 0 and v3.Y >= 0 and v3.X <= vector2_2.X * 2 then
				v = v3.Y <= vector2_2.Y * 2
			else
				v = false
			end
		end

		if AimAlignmentProbe.isAimName(guiObject.Name) and (v5 or v6 or v) then
			table.insert(guiObjects, guiObject)
			result[guiObject] = v3
		elseif v4 then
			table.insert(guiObjects2, guiObject)
			result[guiObject] = v3
		end
	end

	if #guiObjects > 0 then
		guiObjects2 = guiObjects
	end

	local set = {}

	for _, v in guiObjects2 do
		set[v] = true
	end

	local result2 = {}

	for _, v in guiObjects2 do
		local parent = v.Parent
		local v2 = false

		while parent ~= nil and parent ~= folder do
			if set[parent] then
				v2 = true
				break
			end

			parent = parent.Parent
		end

		if not v2 then
			table.insert(result2, v)
		end
	end

	return result2, #guiObjects > 0, result
end

return {
	create = function(p)
		local v = {}
		local v2 = {}
		local count = 0

		local v3 = p or function()
			local localPlayer = Players.LocalPlayer
			return localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
		end

		local function clear()
			for _, v4 in v do
				if v4.object.Parent ~= nil and v4.object.Position == v4.applied then
					v4.object.Position = v4.base
				end
			end

			v = {}
			v2 = {}
			count = 0
		end

		return {
			step = function(instance, instance2, vector2: Vector2?)
				if instance == nil then
					clear()
					return
				end

				local viewportSize = instance.ViewportSize
				local v4

				if instance2 then
					v4 = instance2:GetAttribute("DMCTRecordedViewportSize")
				end

				if typeof(v4) ~= "Vector2" and instance.GetAttribute then
					v4 = instance:GetAttribute("DMCTRecordedViewportSize")
				end

				if FFlagExperienceStateReplayRecordedViewportEvent then
					v4 = vector2
				end

				if viewportSize.X < 16 or viewportSize.Y < 16 then
					clear()
					return
				end

				local v5

				if typeof(v4) == "Vector2" and v4.X >= 16 then
					v5 = v4.Y >= 16
				else
					v5 = false
				end

				local v6

				if v5 then
					v6 = (viewportSize - v4) / 2
				else
					v6 = Vector2.zero
				end

				local v7 = v3()

				if v7 == nil then
					clear()
					return
				end

				count += 1
				local flag = false

				for i = #v, 1, -1 do
					local v8 = v[i]

					if
						v8.object:IsDescendantOf(v7)
						and v8.object.Visible
						and isEnabledScreenGuiDescendant(v8.object, v7)
					then
						continue
					end

					if v8.object.Parent ~= nil and v8.object.Position == v8.applied then
						v8.object.Position = v8.base
					end

					print("[AIMALIGN] deselecting " .. v8.object:GetFullName())
					table.remove(v, i)
					flag = true
				end

				if flag then
					v2 = {}
				end

				if #v == 0 and (flag or count % 60 == 1) then
					local v8

					if v5 then
						v8 = v4 / 2
					end

					local v9, v10, v11 = discover(v7, v8, viewportSize / 2)
					local set = {}

					for _, object in v9 do
						if v10 or v2[object] then
							local v12 = v
							local v13 = {
								object = object,
								base = object.Position,
								applied = object.Position,
								offset = 0
							}
							local offset

							if v10 then
								offset = viewportSize / 2 - v11[object]
							end

							v13.offset = offset
							table.insert(v12, v13)

							print("[AIMALIGN] centering " .. object:GetFullName())
						else
							set[object] = true
						end
					end

					v2 = set
				end

				for _, v8 in v do
					local position = v8.object.Position

					if position ~= v8.applied then
						v8.base = position
					end

					v8.applied = translatedPosition(v8.base, v8.offset or v6) -- inferred equivalent call
					v8.object.Position = v8.applied
				end

				if count % 300 == 1 and #v > 0 then
					local v8 = v[1]
					print("[AIMALIGN] active=" .. v8.object:GetFullName() .. " applied=" .. tostring(v8.applied) .. " absolute=" .. tostring(v8.object.AbsolutePosition))
				end
			end,
			clear = clear
		}
	end
}

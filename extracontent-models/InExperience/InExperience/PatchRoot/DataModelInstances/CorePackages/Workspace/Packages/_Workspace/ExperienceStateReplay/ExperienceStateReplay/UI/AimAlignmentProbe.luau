local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")

local FFlagExperienceStateReplayRecordedViewportEvent = require(script.Parent.Parent.Flags.FFlagExperienceStateReplayRecordedViewportEvent)

local AimAlignmentProbe = {}

local function hasSightWord(value: string)
	local v = string.lower(value)
	local v2 = 1

	while true do
		local v3, v4 = string.find(v, "sight", v2, true)

		if v3 == nil or v4 == nil then
			return false
		end

		local v5 = not (v3 > 1) and "" or string.sub(value, v3 - 1, v3 - 1)
		local v6 = string.sub(value, v3, v3)
		local v7 = string.sub(value, v4 + 1, v4 + 1)

		if v7 == "s" then
			v7 = string.sub(value, v4 + 2, v4 + 2)
		end

		local v8 = v5 == "" or string.match(v5, "%l") == nil or v6 == "S"
		local v9 = v7 == "" or string.match(v7, "%l") == nil

		if v8 and v9 then
			return true
		end

		v2 = v3 + 1
	end
end

function AimAlignmentProbe.isAimName(value: string)
	local v = string.lower(value)
	return string.find(v, "crosshair", 1, true) ~= nil
		or (string.find(v, "reticle", 1, true) ~= nil or hasSightWord(value))
end

function AimAlignmentProbe.offsetFromViewportCenter(vector2: Vector2, vector2_2: Vector2, vector2_3: Vector2)
	return vector2 + vector2_2 / 2 - vector2_3 / 2
end

local function firstHiddenAncestor(guiObject, playerGui)
	local parent = guiObject.Parent

	while parent ~= nil and parent ~= playerGui do
		if parent:IsA("GuiObject") and not parent.Visible then
			return parent
		end

		if parent:IsA("ScreenGui") and not parent.Enabled then
			return parent
		end

		parent = parent.Parent
	end

	return nil
end

function AimAlignmentProbe.sample(instance, instance2, vector2: Vector2?)
	if instance == nil then
		return
	end

	local viewportSize = instance.ViewportSize

	if viewportSize.X < 16 or viewportSize.Y < 16 then
		return
	end

	local v

	if instance2 ~= nil then
		v = instance2:GetAttribute("DMCTRecordedViewportSize")
	end

	if typeof(v) ~= "Vector2" and instance.GetAttribute then
		v = instance:GetAttribute("DMCTRecordedViewportSize")
	end

	if FFlagExperienceStateReplayRecordedViewportEvent then
		v = vector2
	end

	if typeof(v) ~= "Vector2" then
		v = Vector2.new(0, 0)
	end

	print(string.format(
		"[AIMALIGN] renderViewport=%.0fx%.0f recordedViewport=%.0fx%.0f recordedCameraPresent=%s",
		viewportSize.X,
		viewportSize.Y,
		v.X,
		v.Y,
		(tostring(instance2 ~= nil))
	))

	local guiInset, v2 = GuiService:GetGuiInset()
	print(string.format("[AIMALIGN] guiInset topLeft=%s bottomRight=%s", tostring(guiInset), (tostring(v2))))

	local localPlayer = Players.LocalPlayer
	local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")

	if playerGui == nil then
		print("[AIMALIGN] PlayerGui unavailable")
		return
	end

	local count = 0
	local count2 = 0
	local v3 = {}

	for _, screenGui in playerGui:GetChildren() do
		if not screenGui:IsA("ScreenGui") then
			continue
		end

		count += 1

		if count <= 12 then
			print(string.format(
				"[AIMALIGN] screenGui=%s enabled=%s ignoreInset=%s",
				screenGui:GetFullName(),
				tostring(screenGui.Enabled),
				(tostring(screenGui.IgnoreGuiInset))
			))
		end
	end

	print("[AIMALIGN] screenGuiCount=" .. tostring(count))

	for _, guiObject in playerGui:GetDescendants() do
		if not guiObject:IsA("GuiObject") then
			continue
		end

		local success, result, size = pcall(function()
			return guiObject.AbsolutePosition, guiObject.AbsoluteSize
		end)

		if not (success and result ~= nil and size ~= nil) then
			continue
		end

		local center = result + size / 2
		local v4 = firstHiddenAncestor(guiObject, playerGui)

		if
			guiObject.Visible
			and v4 == nil
			and size.X > 0
			and size.Y > 0
			and size.X <= 128
			and size.Y <= 128
			and math.abs(center.X - viewportSize.X / 2) <= 160
			and math.abs(center.Y - viewportSize.Y / 2) <= 100
		then
			table.insert(v3, {
				object = guiObject,
				center = center,
				size = size,
				distance = (center - viewportSize / 2).Magnitude
			})
		end

		local v5

		if
			v.X > 16
			and v.Y > 16
			and size.X > 0
			and size.Y > 0
			and size.X <= 128
			and size.Y <= 128
			and math.abs(center.X - v.X / 2) <= 8
		then
			v5 = math.abs(center.Y - v.Y / 2) <= 8
		else
			v5 = false
		end

		local v6 = AimAlignmentProbe.isAimName(guiObject.Name) or v5

		if v6 then
			count2 += 1
		end

		if not (v6 and count2 <= 12) then
			continue
		end

		local offsetFromViewportCenter = AimAlignmentProbe.offsetFromViewportCenter(result, size, viewportSize)
		local parent = guiObject.Parent
		local v7 = not (parent and parent:IsA("GuiObject")) and ""
			or string.format(" pos=%s size=%s", tostring(parent.AbsolutePosition), (tostring(parent.AbsoluteSize)))

		print(string.format(
			"[AIMALIGN] candidate=%s nearRecordedCenter=%s visible=%s hiddenAncestor=%s pos=(%.1f,%.1f) size=(%.1f,%.1f) centerOffset=(%.1f,%.1f) authored=%s anchor=%s parent=%s%s",
			guiObject:GetFullName(),
			tostring(v5),
			tostring(guiObject.Visible),
			not v4 and "none" or v4:GetFullName(),
			result.X,
			result.Y,
			size.X,
			size.Y,
			offsetFromViewportCenter.X,
			offsetFromViewportCenter.Y,
			tostring(guiObject.Position),
			tostring(guiObject.AnchorPoint),
			not parent and "nil" or parent:GetFullName(),
			v7
		))
	end

	print("[AIMALIGN] candidateCount=" .. tostring(count2))
	table.sort(v3, function(a, b): boolean
		return a.distance < b.distance
	end)

	for i = 1, math.min(#v3, 12) do
		local v4 = v3[i]
		print(string.format(
			"[AIMALIGN] nearCenterVisible=%s class=%s center=(%.1f,%.1f) size=(%.1f,%.1f) parent=%s",
			v4.object:GetFullName(),
			v4.object.ClassName,
			v4.center.X,
			v4.center.Y,
			v4.size.X,
			v4.size.Y,
			v4.object.Parent:GetFullName()
		))
	end
end

return AimAlignmentProbe

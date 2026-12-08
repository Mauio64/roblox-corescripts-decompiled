require(script.Parent.CalloutLayout)
require(script.Parent.ItemAnchors)
local ItemVisibility = require(script.Parent.ItemVisibility)
require(script.Parent.PinSeparation)
local ViewportProjection = require(script.Parent.ViewportProjection)

local function coversPart(anchor, instance, position: Vector3): boolean -- 1 equivalent call inferred from this helper
	local covers = anchor.covers
	local v

	if anchor.part == instance then
		v = true
	elseif covers == nil or covers[instance.Name] ~= true then
		v = false
	else
		v = instance.Parent == anchor.part.Parent
	end

	if v then
		return not anchor.frontOnly or instance.CFrame:PointToObjectSpace(position).Z <= 0
	end

	return false
end

local TapTargets = { PIN_HIT_SIZE = 28 }

function TapTargets.isOverPinOrCard(vector2: Vector2, items, items2): boolean
	for _, item in items do
		if
			vector2.X >= item.x
			and vector2.X <= item.x + item.width
			and vector2.Y >= item.y
			and vector2.Y <= item.y + item.height
		then
			return true
		end
	end

	local v = TapTargets.PIN_HIT_SIZE / 2

	for _, item in items2 do
		if
			item.opacity > 0
			and math.abs(vector2.X - item.position.X) <= v
			and math.abs(vector2.Y - item.position.Y) <= v
		then
			return true
		end
	end

	return false
end

function TapTargets.findTappedItem(data, items, vector2: Vector2, p)
	local absoluteSize = data.viewportFrame.AbsoluteSize

	if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
		return nil
	end

	local camera = data.camera
	local viewportToRay = ViewportProjection.viewportToRay(camera.CFrame, camera.FieldOfView, absoluteSize, vector2)
	local visibleCharacterParams = ItemVisibility.visibleCharacterParams(data.worldModel, data.character)
	local raycastResult = data.worldModel:Raycast(camera.CFrame.Position, viewportToRay * 200, visibleCharacterParams)

	if not raycastResult then
		return nil
	end

	local instance = raycastResult.Instance

	local function isPinShown(itemId: string): boolean -- 2 equivalent calls inferred from this helper
		local v

		if p then
			v = p[itemId]
		end

		return v ~= nil and v.opacity > 0
	end

	local v = 0
	local itemId = nil

	for _, item in items do
		for _, anchor in item.anchors do
			local target = anchor.target
			local v2 = 0

			if target == anchor.part or instance ~= target and not instance:IsDescendantOf(target) then
				if instance:IsA("BasePart") then
					v2 = coversPart(anchor, instance, raycastResult.Position) -- inferred equivalent call
						and (target:IsA("Accessory") and anchor.part.Name ~= "Head" and 2 or 1)
						or v2
				end
			else
				v2 = 3
			end

			local v3

			if v2 > 0 and v2 == v then
				v3 = isPinShown(item.itemId) -- inferred equivalent call

				if v3 then
					v3 = itemId == nil or not isPinShown(itemId) -- inferred equivalent call
				end
			else
				v3 = false
			end

			if not (v < v2 or v3) then
				continue
			end

			itemId = item.itemId
			v = v2
		end
	end

	return itemId
end

return TapTargets

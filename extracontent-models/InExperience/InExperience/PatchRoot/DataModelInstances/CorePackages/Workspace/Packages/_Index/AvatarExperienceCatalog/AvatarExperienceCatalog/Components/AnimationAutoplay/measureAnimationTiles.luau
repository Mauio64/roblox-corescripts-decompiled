local Workspace = game:GetService("Workspace")

local AnimationAutoplayTuning = require(script.Parent.AnimationAutoplayTuning)
require(script.Parent.Types)

local carouselMinVisibleFraction = AnimationAutoplayTuning.carouselMinVisibleFraction

local function getVisibleSize(data, items)
	local left = data.left
	local top = data.top
	local right = data.right
	local bottom = data.bottom

	for _, item in items do
		left = math.max(left, item.left)
		top = math.max(top, item.top)
		right = math.min(right, item.right)
		bottom = math.min(bottom, item.bottom)
	end

	return right - left, bottom - top
end

local function boundsOf(absolutePosition: Vector2, vector2: Vector2) -- 4 equivalent calls inferred from this helper
	return {
		left = absolutePosition.X,
		top = absolutePosition.Y,
		right = absolutePosition.X + vector2.X,
		bottom = absolutePosition.Y + vector2.Y
	}
end

local function inspect(p)
	local instance = p
	local result = {}
	local v = nil
	local v2 = nil

	while instance do
		if instance:IsA("GuiObject") then
			if not instance.Visible then
				return false, result, nil, nil
			end

			if instance ~= p then
				if instance:IsA("ScrollingFrame") then
					table.insert(result, boundsOf(instance.AbsolutePosition, instance.AbsoluteWindowSize)) -- inferred equivalent call
					local scrollingDirection = instance.ScrollingDirection
					local absoluteCanvasSize = instance.AbsoluteCanvasSize
					local absoluteWindowSize = instance.AbsoluteWindowSize

					if
						v == nil
						and scrollingDirection ~= Enum.ScrollingDirection.X
						and absoluteCanvasSize.Y > absoluteWindowSize.Y + 1
					then
						v = instance
					end

					if
						v2 == nil
						and scrollingDirection ~= Enum.ScrollingDirection.Y
						and absoluteCanvasSize.X > absoluteWindowSize.X + 1
					then
						v2 = instance
					end
				elseif instance.ClipsDescendants then
					table.insert(result, boundsOf(instance.AbsolutePosition, instance.AbsoluteSize)) -- inferred equivalent call
				end
			end
		elseif instance:IsA("LayerCollector") and not instance.Enabled then
			return false, result, nil, nil
		end

		instance = instance.Parent
	end

	return true, result, v, v2
end

local MeasureAnimationTiles = {}

function MeasureAnimationTiles.measureAnimationTiles(items)
	local currentCamera = Workspace.CurrentCamera
	local v

	if currentCamera then
		v = currentCamera.ViewportSize
	else
		v = Vector2.new(1920, 1080)
	end

	local v2 = { left = 0, top = 0, right = v.X, bottom = v.Y }
	local v3 = {}
	local count = 0
	local function idOf(p) -- 1 equivalent call inferred from this helper
		local v4 = v3[p]

		if v4 == nil then
			count += 1
			v4 = count
			v3[p] = v4
		end

		return v4
	end

	local animationTiles = {}

	for k, item in items do
		local absoluteSize = item.AbsoluteSize

		if item.Parent == nil or (absoluteSize.X <= 0 or absoluteSize.Y <= 0) then
			continue
		end

		local absolutePosition = item.AbsolutePosition
		local visibleSize, v4 = getVisibleSize(boundsOf(absolutePosition, absoluteSize), { v2 }) -- inferred equivalent call

		if v4 <= 0 or visibleSize < absoluteSize.X * carouselMinVisibleFraction then
			continue
		end

		local v5, v6, v7, v8 = inspect(item)

		if not v5 then
			continue
		end

		table.insert(v6, v2)
		local visibleSize2, visibleHeight = getVisibleSize(boundsOf(absolutePosition, absoluteSize), v6) -- inferred equivalent call

		if visibleHeight <= 0 or visibleSize2 < absoluteSize.X * carouselMinVisibleFraction then
			continue
		end

		local v9 = {
			key = k,
			x = absolutePosition.X,
			y = absolutePosition.Y,
			height = absoluteSize.Y,
			visibleHeight = visibleHeight,
			groupId = 0,
			isCarousel = 0
		}
		local groupId

		if v8 then
			groupId = `carousel:{idOf(v8)}` -- inferred equivalent call
		else
			local v10

			if v7 then
				v10 = v3[v7]

				if v10 == nil then
					count += 1
					v10 = count
					v3[v7] = v10
				end
			else
				v10 = 0
			end

			groupId = `grid:{v10}`
		end

		v9.groupId = groupId

		v9.isCarousel = v8 ~= nil
		table.insert(animationTiles, v9)
	end

	return animationTiles
end

function MeasureAnimationTiles.isTileShown(p)
	return p.Parent ~= nil and inspect(p)
end

MeasureAnimationTiles.getVisibleSize = getVisibleSize
return MeasureAnimationTiles

local Workspace = game:GetService("Workspace")

local AnimationAutoplayTuning = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/AnimationAutoplay/AnimationAutoplayTuning")
require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceCatalog/AvatarExperienceCatalog/Components/AnimationAutoplay/Types")

local carouselMinVisibleFraction = AnimationAutoplayTuning.carouselMinVisibleFraction

local function getVisibleSize(data, items)
	local left = data.left
	local top = data.top
	local right = data.right
	local bottom = data.bottom

	for k, item in items do
		left = math.max(left, item.left)
		top = math.max(top, item.top)
		right = math.min(right, item.right)
		bottom = math.min(bottom, item.bottom)
	end

	return right - left, bottom - top
end

local function boundsOf(p2, p3)
	return {
		left = p2.X,
		top = p2.Y,
		right = p2.X + p3.X,
		bottom = p2.Y + p3.Y
	}
end

local function inspect(p2)
	local instance = p2
	local result = {}
	local v5 = nil
	local v6 = nil

	while instance do
		if instance:IsA("GuiObject") then
			if not instance.Visible then
				return false, result, nil, nil
			end

			if instance ~= p2 then
				if instance:IsA("ScrollingFrame") then
					local absolutePosition = instance.AbsolutePosition
					local absoluteWindowSize = instance.AbsoluteWindowSize
					table.insert(result, {
						left = absolutePosition.X,
						top = absolutePosition.Y,
						right = absolutePosition.X + absoluteWindowSize.X,
						bottom = absolutePosition.Y + absoluteWindowSize.Y
					})
					local scrollingDirection = instance.ScrollingDirection
					local absoluteCanvasSize = instance.AbsoluteCanvasSize
					local absoluteWindowSize2 = instance.AbsoluteWindowSize

					if
						v5 == nil
						and scrollingDirection ~= Enum.ScrollingDirection.X
						and absoluteCanvasSize.Y > absoluteWindowSize2.Y + 1
					then
						v5 = instance
					end

					if
						v6 == nil
						and scrollingDirection ~= Enum.ScrollingDirection.Y
						and absoluteCanvasSize.X > absoluteWindowSize2.X + 1
					then
						v6 = instance
					end
				elseif instance.ClipsDescendants then
					local absolutePosition = instance.AbsolutePosition
					local absoluteSize = instance.AbsoluteSize
					table.insert(result, {
						left = absolutePosition.X,
						top = absolutePosition.Y,
						right = absolutePosition.X + absoluteSize.X,
						bottom = absolutePosition.Y + absoluteSize.Y
					})
				end
			end
		elseif instance:IsA("LayerCollector") and not instance.Enabled then
			return false, result, nil, nil
		end

		instance = instance.Parent
	end

	return true, result, v5, v6
end

return {
	measureAnimationTiles = function(items)
		local currentCamera = Workspace.CurrentCamera
		local v5 = if currentCamera then currentCamera.ViewportSize else Vector2.new(1920, 1080)
		local v6 = { left = 0, top = 0, right = v5.X, bottom = v5.Y }
		local v7 = {}
		local count = 0
		local function idOf(p2)
			local v8 = v7[p2]

			if v8 == nil then
				count += 1
				v8 = count
				v7[p2] = v8
			end

			return v8
		end

		local animationTiles = {}

		for k, item in items do
			local absoluteSize = item.AbsoluteSize

			if item.Parent == nil or (absoluteSize.X <= 0 or absoluteSize.Y <= 0) then
				continue
			end

			local absolutePosition = item.AbsolutePosition
			local visibleSize, v8 = getVisibleSize({
				left = absolutePosition.X,
				top = absolutePosition.Y,
				right = absolutePosition.X + absoluteSize.X,
				bottom = absolutePosition.Y + absoluteSize.Y
			}, { v6 })

			if v8 <= 0 or visibleSize < absoluteSize.X * carouselMinVisibleFraction then
				continue
			end

			local v9, v10, v11, v12 = inspect(item)

			if not v9 then
				continue
			end

			table.insert(v10, v6)
			local visibleSize2, v13 = getVisibleSize({
				left = absolutePosition.X,
				top = absolutePosition.Y,
				right = absolutePosition.X + absoluteSize.X,
				bottom = absolutePosition.Y + absoluteSize.Y
			}, v10)

			if v13 <= 0 or visibleSize2 < absoluteSize.X * carouselMinVisibleFraction then
				continue
			end

			local v14 = {
				key = k,
				x = absolutePosition.X,
				y = absolutePosition.Y,
				height = absoluteSize.Y,
				visibleHeight = v13,
				groupId = 0,
				isCarousel = 0
			}
			local v15

			if v12 then
				local v17 = v7[v12]

				if v17 == nil then
					count += 1
					v17 = count
					v7[v12] = v17
				end

				v15 = `carousel:{v17}`
			else
				local v17

				if v11 then
					v17 = v7[v11]

					if v17 == nil then
						count += 1
						v17 = count
						v7[v11] = v17
					end
				else
					v17 = 0
				end

				v15 = `grid:{v17}`
			end

			v14.groupId = v15

			v14.isCarousel = v12 ~= nil
			table.insert(animationTiles, v14)
		end

		return animationTiles
	end,
	isTileShown = function(p2)
		if p2.Parent == nil then
			return false
		end

		return (inspect(p2))
	end,
	getVisibleSize = getVisibleSize
}

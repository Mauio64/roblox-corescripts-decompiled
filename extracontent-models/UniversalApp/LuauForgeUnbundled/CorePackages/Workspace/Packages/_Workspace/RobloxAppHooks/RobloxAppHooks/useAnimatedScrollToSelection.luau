local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppHooks/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppHooks/ReactOtter")

local userScrollInput = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppHooks/RobloxAppHooks/userScrollInput")

local fFlagFriendsDeepLinkScrollToCandidates = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppHooks/SharedFlags").FFlagFriendsDeepLinkScrollToCandidates

local v5 = { dampingRatio = 1, frequency = 3 }

local function calculateTargetScrollOffset(p2, p3, p4, p5, p6)
	local v6

	if p4 == Enum.ScrollingDirection.X then
		v6 = p2.CanvasPosition.X + (p3.AbsolutePosition.X - p2.AbsolutePosition.X)
	else
		v6 = p2.CanvasPosition.Y + (p3.AbsolutePosition.Y - p2.AbsolutePosition.Y)
	end

	if v6 < p6 then
		return 0
	end

	return (math.max(v6 - p5, 0))
end

local function useAnimatedScrollToSelection(p2, value, value2, p3)
	local v6 = value or 0
	local v7 = value2 or 0
	local v8 = p3 or v5
	local ref = if fFlagFriendsDeepLinkScrollToCandidates then React.useRef(nil) else nil
	local v9

	if fFlagFriendsDeepLinkScrollToCandidates then
		v9 = React.useCallback(function()
			if ref.current then
				ref.current()
			end
		end, {})
	else
		v9 = nil
	end

	local v10, v11 = ReactOtter.useAnimatedBinding(0, v9)

	if fFlagFriendsDeepLinkScrollToCandidates then
		React.useEffect(function()
			return v9
		end, { v9 })
	end

	local v12 = React.useCallback(function(ancestor, p4, p5, instance)
		if p4 then
			return
		end

		if instance and instance:IsDescendantOf(ancestor) then
			local v15

			if p2 == Enum.ScrollingDirection.X then
				v15 = ancestor.CanvasPosition.X + (instance.AbsolutePosition.X - ancestor.AbsolutePosition.X)
			else
				v15 = ancestor.CanvasPosition.Y + (instance.AbsolutePosition.Y - ancestor.AbsolutePosition.Y)
			end

			local v16 = v15 < v7 and 0 or math.max(v15 - v6, 0)

			v11(ReactOtter.spring(v16, v8))
		end
	end, { v6, p2, v7, v8 })
	local v13

	if fFlagFriendsDeepLinkScrollToCandidates then
		v13 = React.useCallback(function(data, p4, p5)
			local function getAxis(p6)
				if p2 == Enum.ScrollingDirection.X then
					return p6.X
				end

				return p6.Y
			end

			local v16

			if p2 == Enum.ScrollingDirection.X then
				v16 = data.CanvasPosition.X + (p4.AbsolutePosition.X - data.AbsolutePosition.X)
			else
				v16 = data.CanvasPosition.Y + (p4.AbsolutePosition.Y - data.AbsolutePosition.Y)
			end

			local v17 = v16 < v7 and 0 or math.max(v16 - v6, 0)

			local absoluteCanvasSize = data.AbsoluteCanvasSize
			local v18 = if p2 == Enum.ScrollingDirection.X then absoluteCanvasSize.X else absoluteCanvasSize.Y

			local absoluteWindowSize = data.AbsoluteWindowSize
			local v19 = if p2 == Enum.ScrollingDirection.X then absoluteWindowSize.X else absoluteWindowSize.Y
			local v20 = math.clamp(v17, 0, (math.max(v18 - v19, 0)))

			v9()

			local value3 = v10:getValue()
			local canvasPosition = data.CanvasPosition
			local v21 = if p2 == Enum.ScrollingDirection.X then canvasPosition.X else canvasPosition.Y

			if math.abs(value3 - v21) > 1 then
				v11(ReactOtter.instant(v20))
				return
			end

			v11(ReactOtter.spring(v20, p5 or v8))

			local function interrupt()
				v9()
				local instant = ReactOtter.instant
				local canvasPosition2 = data.CanvasPosition
				local v23 = if p2 == Enum.ScrollingDirection.X then canvasPosition2.X else canvasPosition2.Y

				v11(instant(v23))
			end
			local UserInputService = game:GetService("UserInputService")
			local v22 = {
				UserInputService.InputBegan:Connect(function(input)
					if userScrollInput.isUserInput(input) then
						v9()
						local instant = ReactOtter.instant
						local canvasPosition2 = data.CanvasPosition
						local v24 = if p2 == Enum.ScrollingDirection.X then canvasPosition2.X else canvasPosition2.Y

						v11(instant(v24))
					end
				end),
				UserInputService.InputChanged:Connect(function(input)
					if userScrollInput.isUserScroll(input) then
						v9()
						local instant = ReactOtter.instant
						local canvasPosition2 = data.CanvasPosition
						local v24 = if p2 == Enum.ScrollingDirection.X then canvasPosition2.X else canvasPosition2.Y

						v11(instant(v24))
					end
				end)
			}

			function ref.current()
				ref.current = nil

				for k, connection in v22 do
					connection:Disconnect()
				end
			end
		end, { v6, p2, v7, v8, v10, v9 })
	end

	return React.useMemo(function()
		return v10:map(function(p4)
			if p2 == Enum.ScrollingDirection.X then
				return (Vector2.new(p4, 0))
			end

			return (Vector2.new(0, p4))
		end)
	end, { p2 }), v12, v13
end

return useAnimatedScrollToSelection

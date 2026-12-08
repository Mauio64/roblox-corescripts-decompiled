local parent = script:FindFirstAncestor("RobloxAppHooks").Parent
local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)

local userScrollInput = require(script.Parent.userScrollInput)

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsDeepLinkScrollToCandidates = SharedFlags.FFlagFriendsDeepLinkScrollToCandidates

local v = { dampingRatio = 1, frequency = 3 }

local function calculateTargetScrollOffset(p, p2, p3, p4: number, p5: number) -- 2 equivalent calls inferred from this helper
	local v2

	if p3 == Enum.ScrollingDirection.X then
		v2 = p.CanvasPosition.X + (p2.AbsolutePosition.X - p.AbsolutePosition.X)
	else
		v2 = p.CanvasPosition.Y + (p2.AbsolutePosition.Y - p.AbsolutePosition.Y)
	end

	if v2 < p5 then
		return 0
	end

	return (math.max(v2 - p4, 0))
end

local function useAnimatedScrollToSelection(p, value: number?, value2: number?, p2)
	local v2 = value or 0
	local v3 = value2 or 0
	local v4 = p2 or v
	local ref

	if FFlagFriendsDeepLinkScrollToCandidates then
		ref = React.useRef(nil)
	else
		ref = nil
	end

	local v5

	if FFlagFriendsDeepLinkScrollToCandidates then
		v5 = React.useCallback(function()
			if ref.current then
				ref.current()
			end
		end, {})
	else
		v5 = nil
	end

	local v6, v7 = ReactOtter.useAnimatedBinding(0, v5)

	if FFlagFriendsDeepLinkScrollToCandidates then
		React.useEffect(function()
			return v5
		end, { v5 })
	end

	local v8 = React.useCallback(function(ancestor, flag: boolean, _, instance)
		if flag then
			return
		end

		if instance and instance:IsDescendantOf(ancestor) then
			local targetScrollOffset = calculateTargetScrollOffset(ancestor, instance, p, v2, v3) -- inferred equivalent call
			v7(ReactOtter.spring(targetScrollOffset, v4))
		end
	end, { v2, p, v3, v4 })
	local v9

	if FFlagFriendsDeepLinkScrollToCandidates then
		v9 = React.useCallback(function(data, p3, p4)
			local function getAxis(vector2: Vector2) -- 4 equivalent calls inferred from this helper
				if p == Enum.ScrollingDirection.X then
					return vector2.X
				end

				return vector2.Y
			end
			local v10 = math.clamp(
				calculateTargetScrollOffset(data, p3, p, v2, v3), -- inferred equivalent call
				0,
				(math.max(getAxis(data.AbsoluteCanvasSize) - getAxis(data.AbsoluteWindowSize), 0)) -- inferred equivalent call
			)

			v5()

			local value3 = v6:getValue()

			if math.abs(value3 - getAxis(data.CanvasPosition)) > 1 then -- inferred equivalent call
				v7(ReactOtter.instant(v10))
				return
			end

			v7(ReactOtter.spring(v10, p4 or v4))

			local function interrupt() -- 2 equivalent calls inferred from this helper
				v5()
				v7(ReactOtter.instant(getAxis(data.CanvasPosition))) -- inferred equivalent call
			end
			local UserInputService = game:GetService("UserInputService")
			local v11 = {
				UserInputService.InputBegan:Connect(function(input)
					if userScrollInput.isUserInput(input) then
						interrupt() -- inferred equivalent call
					end
				end),
				UserInputService.InputChanged:Connect(function(input)
					if userScrollInput.isUserScroll(input) then
						interrupt() -- inferred equivalent call
					end
				end)
			}

			function ref.current()
				ref.current = nil

				for _, connection in v11 do
					connection:Disconnect()
				end
			end
		end, { v2, p, v3, v4, v6, v5 })
	end

	return React.useMemo(function()
		return v6:map(function(p3: number)
			if p == Enum.ScrollingDirection.X then
				return (Vector2.new(p3, 0))
			end

			return (Vector2.new(0, p3))
		end)
	end, { p }), v8, v9
end

return useAnimatedScrollToSelection

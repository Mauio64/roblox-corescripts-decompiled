local TweenService = game:GetService("TweenService")

local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)
require(parent.ViewRecycler)

require(script.Parent.RecycledFeedTypes)
local getUserSettings = require(script.Parent.Parent.Utils.getUserSettings)

local FFlagViewRecyclerReact084 = require(script.Parent.FFlagViewRecyclerReact084)

local v = { animated = true, frequency = 5, jumpDistance = 2 }

local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function useRecycledFeedHandle(p, p2, current)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(current)
	ref2.current = current

	local ref3 = React.useRef(nil)

	local ref4 = React.useRef(nil)
	local v2 = React.useCallback(function()
		local current2 = ref4.current

		if current2 then
			ref4.current = nil
			current2:Cancel()

			current2:Destroy()
		end
	end, {})

	local ref5 = React.useRef({})
	local v3 = React.useCallback(function()
		for _, connection in ref5.current do
			connection:Disconnect()
		end

		ref5.current = {}
	end, {})
	local v4 = React.useCallback(function(current2)
		v2()
		v3()
		ref.current = current2

		if current2 ~= nil then
			ref5.current = {
				current2.InputBegan:Connect(function(input)
					if
						input.UserInputType == Enum.UserInputType.Touch
						or input.UserInputType == Enum.UserInputType.MouseWheel
					then
						v2()
					end
				end),
				current2.InputChanged:Connect(function(input)
					if input.UserInputType == Enum.UserInputType.MouseWheel then
						v2()
					end
				end)
			}
		end

		local current3

		if current2 == nil then
			current3 = ref3.current
		else
			current3 = ref2.current
		end

		local current4

		if current2 ~= nil then
			current4 = current3
		end

		ref3.current = current4

		if current3 then
			current3(current2)
		end
	end, { v2, v3 })

	React.useLayoutEffect(function()
		local current2 = ref3.current
		local current3 = ref.current

		if current3 == nil or current2 == current then
			return
		end

		ref3.current = current

		if current2 then
			current2(nil)
		end

		if current then
			current(current3)
		end
	end, { current })

	React.useEffect(function()
		return function()
			v2()
			v3()
		end
	end, { v2, v3 })

	local scrollToOffset = React.useCallback(function(p3: number, flag: boolean?)
		v2()
		local current2 = p.current
		local current3 = ref.current

		if current2 == nil then
			return
		end

		if flag and current3 ~= nil and not getUserSettings().ReducedMotion then
			if FFlagViewRecyclerReact084 then
				if p3 <= 0 then
					current2.scrollToStart(v)
				else
					current2.scrollToOffset(p3, v)
				end
			else
				local v5 = current3.CanvasPosition.Y + p3 - current2.getScrollState().scrollOffset
				local tween = TweenService:Create(current3, tweenInfo, {
					CanvasPosition = Vector2.new(current3.CanvasPosition.X, v5)
				})

				tween.Completed:Connect(function(p4)
					if p4 ~= Enum.PlaybackState.Completed or ref4.current ~= tween then
						return
					end

					ref4.current = nil
					tween:Destroy()

					local current4 = p.current

					if current4 and p3 <= 0 then
						current4.scrollToStart()
					elseif current4 then
						current4.scrollToOffset(p3)
					end
				end)
				ref4.current = tween
				tween:Play()
			end
		elseif p3 <= 0 then
			current2.scrollToStart()
		else
			current2.scrollToOffset(p3)
		end
	end, { v2 })

	React.useLayoutEffect(function()
		if p2 == nil then
			return nil
		end

		local current2 = {
			scrollToOffset = scrollToOffset,
			captureScrollAnchorSnapshot = function()
				local current2 = p.current

				if current2 then
					return (current2.captureScrollAnchorSnapshot())
				end

				return nil
			end,
			restoreScrollAnchorSnapshot = function(p3): boolean
				v2()
				local current2 = p.current

				if current2 == nil then
					return false
				end

				current2.restoreScrollAnchorSnapshot(p3)
				return true
			end
		}

		p2.current = current2
		return function()
			if p2.current == current2 then
				p2.current = nil
			end
		end
	end, { p2, scrollToOffset, v2 })

	return v4
end

return useRecycledFeedHandle

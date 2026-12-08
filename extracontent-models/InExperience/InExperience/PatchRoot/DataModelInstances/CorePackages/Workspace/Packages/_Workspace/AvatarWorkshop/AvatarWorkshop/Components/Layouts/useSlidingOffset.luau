local TweenService = game:GetService("TweenService")

local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local usePreferences = Foundation.Hooks.usePreferences

local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function useSlidingOffset(p, p2: number, current: boolean)
	local reducedMotion = usePreferences().reducedMotion
	local ref = React.useRef(current)

	React.useEffect(function()
		local current2 = p.current

		if current2 == nil then
			return
		end

		local udim = UDim2.fromOffset(0, p2)
		local v

		if ref.current == current then
			v = false
		else
			v = not reducedMotion
		end

		ref.current = current

		if not v then
			current2.Position = udim
			return
		end

		local tween = TweenService:Create(current2, tweenInfo, { Position = udim })
		tween:Play()

		return function()
			tween:Cancel()
		end
	end, { p, p2, current, reducedMotion })
end

return useSlidingOffset

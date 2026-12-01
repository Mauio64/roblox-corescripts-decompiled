local RunService = game:GetService("RunService")

local module = require("@luauforge/bundled/eaA")
local module2 = require("@luauforge/bundled/ecl")
local module3 = require("@luauforge/bundled/ecj")

local module4 = require("@luauforge/bundled/eck")

local imageSetButton = module3.Core.ImageSet.ImageSetButton
local useStyle = module3.Core.Style.useStyle

local function getScrollToLocation(defaultUseProps, navDirection)
	local current = defaultUseProps.scrollingFrameRef.current

	if not current then
		return 0
	end

	local buttonPadding = defaultUseProps.buttonPadding
	local v5 = {}

	for k, buttonRef in defaultUseProps.buttonRefs do
		table.insert(v5, not buttonRef.current and 0 or buttonRef.current.Size.X.Offset)
	end

	local v6 = 0

	if navDirection == module4.NavigationDirection.IS_LEFT then
		local v7 = current.CanvasPosition.X - current.AbsoluteSize.X * module4.ARROW_ADDITIONAL_SCROLL_PERCENTAGE

		for k, v8 in v5 do
			if v6 + v8 + buttonPadding < v7 then
				v6 = v6 + v8 + buttonPadding
			else
				return v6
			end
		end

		return v6
	else
		local v7 = current.CanvasPosition.X + current.AbsoluteSize.X * module4.ARROW_ADDITIONAL_SCROLL_PERCENTAGE
		v6 = -current.AbsoluteSize.X

		for k, v9 in v5 do
			if v7 < v6 then
				break
			end

			v6 = v6 + v9 + buttonPadding
		end

		return v6
	end
end

local function LegacyArrowNav(props)
	local theme = useStyle().Theme

	local ref = module.useRef(props)
	ref.current = props

	local ref2 = module.useRef(nil)
	local ref3 = module.useRef(nil)
	local ref4 = module.useRef(0)

	local v5 = module.useCallback(function(p2)
		local singleMotor = module2.createSingleMotor(p2)
		local function onValue(p3)
			ref.current.defaultUseProps.updateCanvasPosition(Vector2.new(p3, 0))
		end
		singleMotor:onStep(onValue)
		singleMotor:onComplete(onValue)
		ref2.current = singleMotor
	end, {})

	local v6 = module.useCallback(function()
		if ref3.current then
			ref3.current:Disconnect()
			ref3.current = nil
		end
	end, {})

	module.useEffect(function()
		v5(0)
		return function()
			v6()

			if ref2.current then
				ref2.current:destroy()
				ref2.current = nil
			end
		end
	end, {})

	local v7 = module.useCallback(function(p2, p3)
		if p3.UserInputState ~= Enum.UserInputState.Begin then
			return
		end

		ref4.current = os.clock()
		v6()
		ref3.current = RunService.RenderStepped:Connect(function(dt)
			local current = ref.current
			local current2 = current.defaultUseProps.scrollingFrameRef.current

			if not current2 then
				return
			end

			local v8 = os.clock() - ref4.current
			local v9 = (current.navDirection == module4.NavigationDirection.IS_LEFT and -1 or 1) * module4.ARROW_SCROLL_CONSTANT * dt * v8 ^ 2
			current.defaultUseProps.updateCanvasPosition(current2.CanvasPosition + Vector2.new(v9, 0))
		end)
	end, { v6 })

	local v8 = module.useCallback(function(p2, p3)
		if p3.UserInputState ~= Enum.UserInputState.End then
			return
		end

		local current = ref.current
		local current2 = current.defaultUseProps.scrollingFrameRef.current

		if current2 then
			if os.clock() - ref4.current <= module4.ARROW_TAP_MAX_SECONDS then
				if ref2.current then
					ref2.current:destroy()
				end

				v5(current2.CanvasPosition.X)
				local scrollToLocation = getScrollToLocation(current.defaultUseProps, current.navDirection)
				ref2.current:setGoal(module2.spring(scrollToLocation, module4.SPRING_SETTINGS))
			elseif ref2.current then
				ref2.current:setGoal(module2.instant(current2.CanvasPosition.X))
			end
		end

		v6()
	end, { v5, v6 })

	return module.createElement(imageSetButton, {
		AnchorPoint = props.AnchorPoint,
		Position = props.Position,
		Image = props.Image,
		Visible = props.Visible,
		BackgroundTransparency = 1,
		ImageColor3 = theme.IconEmphasis.Color,
		Size = UDim2.fromOffset(module4.ARROW_SIZE, module4.ARROW_SIZE),
		[module.Event.InputBegan] = v7,
		[module.Event.InputEnded] = v8
	})
end

return LegacyArrowNav

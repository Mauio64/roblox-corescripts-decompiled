local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local Motion = require(parent.Motion)
local React = require(parent.React)

local View = Foundation.View

local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function HeightReveal(props)
	local v = Foundation.Hooks.useTokens()
	local isOpen = props.isOpen
	local isHeldOpen = props.isHeldOpen == true
	local v2 = isOpen or isHeldOpen

	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion or UserGameSettings.ReducedMotion
	local v3, v4 = React.useBinding(0)
	local state, setState = React.useState({ isMounted = v2, isAnimating = false })
	local v5, v6 = Motion.useMotion({
		progress = v2 and 1 or 0
	})
	local ref = React.useRef(v2)
	local ref2 = React.useRef(isOpen)
	local ref3 = React.useRef(isHeldOpen)

	local ref4 = React.useRef(0)

	local v7 = React.useMemo(function()
		local standardOut = v.Ease.StandardOut
		local transition = Motion.transition({
			duration = reducedMotion and 0 or v.Time.Time_200,
			easingStyle = standardOut
		})

		local transition2 = Motion.transition({ duration = 0, easingStyle = standardOut })
		return {
			open = Motion.createState({ progress = 1 }, { default = transition }),
			closed = Motion.createState({ progress = 0 }, { default = transition }),
			openAtOnce = Motion.createState({ progress = 1 }, { default = transition2 }),
			closedAtOnce = Motion.createState({ progress = 0 }, { default = transition2 })
		}
	end, { reducedMotion, v })

	React.useLayoutEffect(function()
		return function()
			ref4.current += 1
		end
	end, {})

	React.useLayoutEffect(function()
		local v8 = ref2.current ~= isOpen
		local v9 = ref3.current ~= isHeldOpen
		ref2.current = isOpen
		ref3.current = isHeldOpen

		if ref.current == v2 then
			if v2 and not isOpen and (v8 or v9) then
				ref4.current += 1
				setState(function(p)
					if p.isAnimating then
						return { isMounted = true, isAnimating = false }
					end

					return p
				end)

				v6(v7.openAtOnce)
			end
		else
			ref.current = v2
			ref4.current += 1
			local current = ref4.current

			if reducedMotion or not v8 or v9 then
				setState({ isMounted = v2, isAnimating = false })
				local v10

				if v2 then
					v10 = v7.openAtOnce
				else
					v10 = v7.closedAtOnce
				end

				v6(v10)
			else
				local v10 = if v2 then v7.open else v7.closed
				setState({ isMounted = true, isAnimating = true })
				v6(v10, {
					onAnimationComplete = function(p)
						if p == true and ref4.current == current then
							setState({ isMounted = v2, isAnimating = false })
						end
					end
				})
			end
		end
	end, { v2, isOpen, isHeldOpen, reducedMotion, v7, v6 })

	local size = React.useMemo(function()
		return React.joinBindings({ v5.progress, v3 }):map(function(list)
			return UDim2.new(1, 0, 0, (math.round(list[1] * list[2])))
		end)
	end, { v5.progress, v3 })
	local onAbsoluteSizeChanged = React.useCallback(function(p)
		v4(p.AbsoluteSize.Y)
	end, { v4 })

	if not state.isMounted then
		return nil
	end

	local isAnimating = state.isAnimating

	local createElement = React.createElement
	local v8 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col",
		Size = 0,
		AutomaticSize = 0,
		ClipsDescendants = 0,
		testId = 0
	}

	if not isAnimating then
		size = UDim2.fromScale(1, 0)
	end

	v8.Size = size
	local automaticSize

	if isAnimating then
		automaticSize = Enum.AutomaticSize.None
	else
		automaticSize = Enum.AutomaticSize.Y
	end

	v8.AutomaticSize = automaticSize
	v8.ClipsDescendants = isAnimating
	v8.testId = props.testId or "HeightReveal"
	return createElement(View, v8, {
		Content = React.createElement(
			View,
			{ tag = "col size-full-0 auto-y", onAbsoluteSizeChanged = onAbsoluteSizeChanged },
			props.children
		)
	})
end

return HeightReveal

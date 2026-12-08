local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Motion = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Motion")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local view = Foundation.View

local UserGameSettings = UserSettings():GetService("UserGameSettings")

local function HeightReveal(props)
	local v5 = Foundation.Hooks.useTokens()
	local isOpen = props.isOpen
	local isHeldOpen = props.isHeldOpen == true
	local v6 = isOpen or isHeldOpen

	local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion or UserGameSettings.ReducedMotion
	local v7, v8 = React.useBinding(0)
	local state, setState = React.useState({ isMounted = v6, isAnimating = false })
	local v9, v10 = Motion.useMotion({
		progress = v6 and 1 or 0
	})
	local ref = React.useRef(v6)
	local ref2 = React.useRef(isOpen)
	local ref3 = React.useRef(isHeldOpen)

	local ref4 = React.useRef(0)

	local v11 = React.useMemo(function()
		local standardOut = v5.Ease.StandardOut
		local transition = Motion.transition({
			duration = reducedMotion and 0 or v5.Time.Time_200,
			easingStyle = standardOut
		})

		local transition2 = Motion.transition({
			duration = 0,
			easingStyle = standardOut
		})
		return {
			open = Motion.createState({ progress = 1 }, { default = transition }),
			closed = Motion.createState({ progress = 0 }, { default = transition }),
			openAtOnce = Motion.createState({ progress = 1 }, { default = transition2 }),
			closedAtOnce = Motion.createState({ progress = 0 }, {
				default = transition2
			})
		}
	end, { reducedMotion, v5 })

	React.useLayoutEffect(function()
		return function()
			ref4.current += 1
		end
	end, {})

	React.useLayoutEffect(function()
		local v12 = ref2.current ~= isOpen
		local v13 = ref3.current ~= isHeldOpen
		ref2.current = isOpen
		ref3.current = isHeldOpen

		if ref.current == v6 then
			if v6 and not isOpen and (v12 or v13) then
				ref4.current += 1
				setState(function(p2)
					if p2.isAnimating then
						return { isMounted = true, isAnimating = false }
					end

					return p2
				end)

				v10(v11.openAtOnce)
			end
		else
			ref.current = v6
			ref4.current += 1
			local current = ref4.current

			if reducedMotion or not v12 or v13 then
				setState({ isMounted = v6, isAnimating = false })
				local v16 = if v6 then v11.openAtOnce else v11.closedAtOnce
				v10(v16)
			else
				local v15 = if v6 then v11.open else v11.closed
				setState({ isMounted = true, isAnimating = true })
				v10(v15, {
					onAnimationComplete = function(p2)
						if p2 == true and ref4.current == current then
							setState({ isMounted = v6, isAnimating = false })
						end
					end
				})
			end
		end
	end, { v6, isOpen, isHeldOpen, reducedMotion, v11, v10 })

	local v12 = React.useMemo(function()
		return React.joinBindings({ v9.progress, v7 }):map(function(list)
			return UDim2.new(1, 0, 0, (math.round(list[1] * list[2])))
		end)
	end, { v9.progress, v7 })
	local v13 = React.useCallback(function(p2)
		v8(p2.AbsoluteSize.Y)
	end, { v8 })

	if not state.isMounted then
		return nil
	end

	local isAnimating = state.isAnimating

	local createElement = React.createElement
	local v15 = {
		LayoutOrder = props.LayoutOrder,
		tag = "col",
		Size = 0,
		AutomaticSize = 0,
		ClipsDescendants = 0,
		testId = 0
	}

	if not isAnimating then
		v12 = UDim2.fromScale(1, 0)
	end

	v15.Size = v12
	local v16 = if isAnimating then Enum.AutomaticSize.None else Enum.AutomaticSize.Y
	v15.AutomaticSize = v16
	v15.ClipsDescendants = isAnimating
	v15.testId = props.testId or "HeightReveal"
	return createElement(view, v15, {
		Content = React.createElement(
			view,
			{ tag = "col size-full-0 auto-y", onAbsoluteSizeChanged = v13 },
			props.children
		)
	})
end

return HeightReveal

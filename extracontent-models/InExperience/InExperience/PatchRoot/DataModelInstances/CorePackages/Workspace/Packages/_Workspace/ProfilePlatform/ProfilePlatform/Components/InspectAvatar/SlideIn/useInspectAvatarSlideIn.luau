local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local React = require(parent.React)
local GetInspectAvatarHeroStore = require(ProfilePlatform.Stores.GetInspectAvatarHeroStore)
require(parent.EditProfileBackground)

local v = { heroPosition = Vector2.zero, heroSize = Vector2.zero, rootHeight = 0, progress = 0 }

local function ease(progress: number) -- 2 equivalent calls inferred from this helper
	return TweenService:GetValue(progress, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
end

local function panelTop(p) -- 2 equivalent calls inferred from this helper
	return p.heroPosition.Y + p.heroSize.Y
end

local function useInspectAvatarSlideIn(data)
	local serviceOverrides = data.serviceOverrides
	local v2

	if serviceOverrides and serviceOverrides.runService then
		v2 = serviceOverrides.runService
	else
		v2 = RunService
	end

	local v3

	if serviceOverrides and serviceOverrides.userInputService then
		v3 = serviceOverrides.userInputService
	else
		v3 = UserInputService
	end

	local clock

	if serviceOverrides and serviceOverrides.clock then
		clock = serviceOverrides.clock
	else
		clock = os.clock
	end

	local scene = data.scene

	local v4 = React.useState(function()
		return {
			isInstant = data.reducedMotion == true,
			keepScroll = data.keepScroll == true
		}
	end)

	local ref = React.useRef(nil)
	local ref2 = React.useRef(0)

	local ref3 = React.useRef(nil)
	local v5, v6 = React.useBinding(v)
	local state, setState = React.useState(false)
	local ref4 = React.useRef(false)
	local ref5 = React.useRef(false)
	local ref6 = React.useRef(data.onClosed)
	ref6.current = data.onClosed

	local ref7 = React.useRef(nil)

	React.useEffect(function()
		if scene then
			local viewportFrame = scene.viewportFrame
			local scrollingFrame

			if v4.keepScroll then
				scrollingFrame = nil
			else
				scrollingFrame = viewportFrame:FindFirstAncestorWhichIsA("ScrollingFrame")
			end

			local current4 = ref7.current

			if not current4 or current4.scene ~= scene then
				current4 = { scene = scene, progress = 0, startCanvas = 0 }
				local startCanvas

				if scrollingFrame and scrollingFrame.CanvasPosition.Y > 0 then
					startCanvas = scrollingFrame.CanvasPosition
				end

				current4.startCanvas = startCanvas
			end

			ref7.current = current4
			local v7 = v

			local v8 = "InspectAvatarSlideIn_" .. HttpService:GenerateGUID(false)

			local v9 = v4.isInstant and 0.001 or 0.32
			local v10 = v4.isInstant and 0.001 or 0.26

			v2:BindToRenderStep(v8, Enum.RenderPriority.Last.Value, function(p: number)
				local current = ref4.current
				local current2 = ref.current
				local current3 = ref3.current

				if current2 and current3 and not current then
					local v11 = math.max(1, ref2.current)
					current4.progress = 1 - (1 - (1 - math.clamp(current2.offset / v11, 0, 1))) ^ (1 / 3)
				elseif current then
					current4.progress = math.max(0, current4.progress - p / v10)
				else
					current4.progress = math.min(1, current4.progress + p / v9)
				end

				local progress = current4.progress
				local progress2 = ease(progress) -- inferred equivalent call
				local startCanvas = current4.startCanvas

				if scrollingFrame and startCanvas and not current then
					scrollingFrame.CanvasPosition = Vector2.new(startCanvas.X, startCanvas.Y * (1 - progress2))

					if progress2 >= 1 then
						current4.startCanvas = nil
					end
				end

				if current3 then
					local heroPosition = viewportFrame.AbsolutePosition - current3.AbsolutePosition
					local absoluteSize = viewportFrame.AbsoluteSize
					local y = current3.AbsoluteSize.Y
					ref2.current = math.max(0, y - (heroPosition.Y + absoluteSize.Y))

					if
						heroPosition ~= v7.heroPosition
						or absoluteSize ~= v7.heroSize
						or y ~= v7.rootHeight
						or progress2 ~= v7.progress
					then
						v7 = {
							heroPosition = heroPosition,
							heroSize = absoluteSize,
							rootHeight = y,
							progress = progress2
						}

						v6(v7)
					end
				end

				if current and progress <= 0 and not ref5.current then
					ref5.current = true
					ref6.current()
				end
			end)

			return function()
				v2:UnbindFromRenderStep(v8)
			end
		end

		if ref4.current and not ref5.current then
			ref5.current = true
			ref6.current()
		end

		return nil
	end, { scene, v2, v6, v4 })

	local v7 = React.useCallback(function()
		if ref4.current then
			return
		end

		ref4.current = true
		setState(true)

		if not scene then
			ref5.current = true
			ref6.current()
		end
	end, { scene })

	local ref8 = React.useRef(v7)
	ref8.current = v7

	local onHandleInputBegan = React.useCallback(function(_, input)
		if not scene or ref4.current or ref.current then
			return
		end

		local isTouch = input.UserInputType == Enum.UserInputType.Touch

		if not isTouch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end

		local current = ref7.current
		local v8

		if current then
			v8 = (1 - ease(current.progress)) * ref2.current -- inferred equivalent call
		else
			v8 = 0
		end

		ref.current = {
			input = input,
			isTouch = isTouch,
			startY = input.Position.Y,
			startOffset = v8,
			offset = v8,
			lastY = input.Position.Y,
			lastTime = clock(),
			velocity = 0
		}
	end, { scene, clock })

	React.useEffect(function()
		local function isHandleInput(current, input, p): boolean -- 2 equivalent calls inferred from this helper
			if current.isTouch then
				return input == current.input
			end

			return input.UserInputType == p
		end

		local function letGo(current) -- 3 equivalent calls inferred from this helper
			ref.current = nil
			local v8 = clock() - current.lastTime > 0.1 and 0 or current.velocity
			local v9 = math.max(80, ref2.current * 0.25)

			if current.offset > current.startOffset and v9 <= current.offset or v8 >= 800 then
				ref8.current()
			end
		end
		local inputChangedConnection = v3.InputChanged:Connect(function(input)
			local current = ref.current

			if current and isHandleInput(current, input, Enum.UserInputType.MouseMovement) then -- inferred equivalent call
				if current.isTouch or v3:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
					local lastTime = clock()
					local y = input.Position.Y
					local v8 = lastTime - current.lastTime

					if v8 > 0 then
						current.velocity = (y - current.lastY) / v8
					end

					current.lastY = y
					current.lastTime = lastTime
					current.offset = math.max(0, current.startOffset + y - current.startY)
				else
					letGo(current) -- inferred equivalent call
				end
			end
		end)
		local inputEndedConnection = v3.InputEnded:Connect(function(input)
			local current = ref.current

			if current and isHandleInput(current, input, Enum.UserInputType.MouseButton1) then -- inferred equivalent call
				letGo(current) -- inferred equivalent call
			end
		end)
		local windowFocusReleasedConnection = v3.WindowFocusReleased:Connect(function()
			local current = ref.current

			if current then
				letGo(current) -- inferred equivalent call
			end
		end)
		return function()
			inputChangedConnection:Disconnect()
			inputEndedConnection:Disconnect()
			windowFocusReleasedConnection:Disconnect()
			ref.current = nil
		end
	end, { v3, clock })

	local v8 = React.useMemo(function()
		return {
			heroPosition = v5:map(function(p)
				return UDim2.fromOffset(p.heroPosition.X, p.heroPosition.Y)
			end),
			heroSize = v5:map(function(p)
				return UDim2.fromOffset(p.heroSize.X, p.heroSize.Y)
			end),
			panelPosition = v5:map(function(data2)
				local v8 = panelTop(data2) -- inferred equivalent call
				local v9 = math.max(0, data2.rootHeight - v8)
				return UDim2.fromOffset(data2.heroPosition.X, v8 + (1 - data2.progress) * v9)
			end),
			panelSize = v5:map(function(p)
				return UDim2.fromOffset(p.heroSize.X, (math.max(0, p.rootHeight - panelTop(p)))) -- inferred equivalent call
			end),
			chromeFade = v5:map(function(p)
				return p.progress
			end)
		}
	end, { v5 })

	local userId = data.userId
	React.useEffect(function()
		if not scene then
			return nil
		end

		local inspectAvatarHeroStore = GetInspectAvatarHeroStore(false)
		local chromeFade = v8.chromeFade
		inspectAvatarHeroStore.setChromeFade(userId, chromeFade)
		return function()
			if inspectAvatarHeroStore.getChromeFades(false)[userId] == chromeFade then
				inspectAvatarHeroStore.setChromeFade(userId, nil)
			end
		end
	end, { scene, userId, v8 })

	return {
		scene = scene,
		rootRef = ref3,
		heroPosition = v8.heroPosition,
		heroSize = v8.heroSize,
		panelPosition = v8.panelPosition,
		panelSize = v8.panelSize,
		isClosing = state,
		requestClose = v7,
		onHandleInputBegan = onHandleInputBegan
	}
end

return useInspectAvatarSlideIn

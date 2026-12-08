local parent = script.Parent.Parent
local parent2 = parent.Parent

local CapturesCommon = require(parent2.CapturesCommon)
local React = require(parent2.React)
local ReactOtter = require(parent2.ReactOtter)

local useAnimatedBinding = ReactOtter.useAnimatedBinding
local useCallback = React.useCallback
local Responsive = require(parent2.Responsive)
local useDeviceInsets = Responsive.useDeviceInsets
local useEffect = React.useEffect
local useGuiInset = CapturesCommon.Hooks.useGuiInset
local useRef = React.useRef
local useState = React.useState

local CaptureControlsConfiguration = require(parent.Utils.CaptureControlsConfiguration)

local SnapDirection = require(parent.Enums.SnapDirection)
local FFlagCapturesDragAreaExpandHorizontal = require(parent.Flags.FFlagCapturesDragAreaExpandHorizontal)
local FFlagCapturesDragAreaExpandVertical = require(parent.Flags.FFlagCapturesDragAreaExpandVertical)
local FFlagCapturesEntrypointDraggedEvent = require(parent.Flags.FFlagCapturesEntrypointDraggedEvent)
local engineFeature = game:GetEngineFeature("UIDragDetectorFixEventPositionEnabled")

local v = { x = 0.5, y = 0.5 }
local v2 = { xOffset = -100, yOffset = -100 }
local vector2 = Vector2.new(1, 0.5)
local Right = SnapDirection.Right

local v3 = {
	duration = 0.4,
	easingStyle = { 0.19, 1, 0.22, 1 }
}

local function validateRefs(items): boolean
	for _, item in items do
		if item.current == nil or (item.current.AbsoluteSize.X <= 0 or item.current.AbsoluteSize.Y <= 0) then
			return false
		end
	end

	return true
end

local function clampItemPosition(vector2_2: Vector2, vector2_3: Vector2, vector2_4: Vector2, vector2_5: Vector2, vector2_6: Vector2, value: number?)
	local v4 = vector2_2 - vector2_4
	local v5 = FFlagCapturesDragAreaExpandHorizontal and 8 or 50
	local v6 = FFlagCapturesDragAreaExpandVertical and 0 or vector2_6.Y

	local v7 = nil
	local v8

	if FFlagCapturesDragAreaExpandVertical and v4.Y < vector2_6.Y then
		local v9 = math.min(value or 1e999, vector2_5.X - v5)
		local v10 = v9 - vector2_6.X >= vector2_3.X
		local v11

		if value == nil then
			v11 = false
		else
			v11 = value < v4.X + vector2_3.X
		end

		if v10 and not (v11 or v4.X + vector2_3.X < vector2_6.X) then
			v8 = math.max(v5, vector2_6.X)
			v7 = v9 - vector2_3.X
		else
			v6 = vector2_6.Y
			v8 = v5
		end
	else
		v8 = v5
	end

	local v9 = v7 or vector2_5.X - vector2_3.X - v5

	if FFlagCapturesDragAreaExpandHorizontal or FFlagCapturesDragAreaExpandVertical then
		v9 = math.max(v9, v8)
	end

	if vector2_5.X - v8 > vector2_3.X then
		v8 = math.clamp(v4.X, v8, v9)
	end

	if vector2_5.Y - v6 > vector2_3.Y then
		v6 = math.clamp(v4.Y, v6, vector2_5.Y - vector2_3.Y)
	end

	return Vector2.new(v8, v6)
end

local function getSnapPosition(vector2_2: Vector2, vector2_3: Vector2, absolutePosition: Vector2, absoluteSize: Vector2, vector2_4: Vector2, current: Vector2, p: number?)
	return (clampItemPosition(
		Vector2.new(absoluteSize.X * vector2_4.X, absoluteSize.Y * vector2_4.Y) - Vector2.new(
			vector2_2.X * vector2_3.X,
			vector2_2.Y * vector2_3.Y
		) + absolutePosition,
		vector2_2,
		absolutePosition,
		absoluteSize,
		current,
		p
	))
end

local function getSnapAnchorPoint(vector2_2: Vector2, absolutePosition: Vector2, absoluteSize: Vector2, current: Vector2)
	local v4 = vector2_2 - absolutePosition

	local v5 = {
		Vector2.new(0, (math.max(v4.Y, current.Y))),
		Vector2.new(absoluteSize.X, v4.Y),
		Vector2.new(math.max(v4.X, current.X), 0),
		Vector2.new(v4.X, absoluteSize.Y)
	}

	table.sort(v5, function(a, b): boolean
		return (a - v4).Magnitude < (b - v4).Magnitude
	end)

	local v6 = v5[1]
	local magnitude = (v6 - v4).Magnitude
	return v6 / absoluteSize, magnitude
end

local function getSnapDirectionFromAnchorPoint(vector2_2: Vector2) -- 2 equivalent calls inferred from this helper
	if vector2_2.X == 0 then
		return SnapDirection.Left
	end

	if vector2_2.X == 1 then
		return SnapDirection.Right
	end

	if vector2_2.Y == 0 then
		return SnapDirection.Top
	end

	return SnapDirection.Bottom
end

local function getShouldRotate(flag: boolean, vector2_2: Vector2)
	local v4 = vector2_2.X == 0 or vector2_2.X == 1
	local v5 = vector2_2.Y == 0 or vector2_2.Y == 1

	if v4 and v5 then
		return false
	end

	if v5 and not flag then
		return true
	end

	return v4 and flag and true or false
end

local function useCaptureControlsController(flag: boolean, current: Vector2, p: number?, callback)
	local v4 = useRef(current)
	local v5

	if FFlagCapturesDragAreaExpandVertical then
		v5 = useRef({ rightX = p, lastRightX = p, refreshPending = false, refreshPosition = nil })
	else
		v5 = nil
	end

	if v5 then
		v5.current.rightX = p
	end

	local v6

	if FFlagCapturesEntrypointDraggedEvent then
		v6 = useRef(false)
	else
		v6 = nil
	end

	local dragContainerRef = useRef(nil)
	local dragDetectorRef = useRef(nil)
	local dragItemRef = useRef(nil)
	local v7 = useRef(false)
	local screenshotButtonRef = useRef(nil)
	local v8 = useRef(CaptureControlsConfiguration.getStoredSnapAnchorPoint())

	local state, setState = useState(vector2)
	local state2, setState2 = useState(false)
	local state3, setState3 = useState(false)
	local state4, setState4 = useState(Right)

	local v9 = useGuiInset()
	local v10 = useDeviceInsets()

	local v11 = useCallback(function()
		v7.current = false

		if v5 and v5.current.refreshPending and v5.current.refreshPosition then
			v5.current.refreshPending = false
			v5.current.refreshPosition()
		end
	end, {})

	local dragItemAnchorPointBinding, v12 = useAnimatedBinding(v)

	local dragItemPositionBinding, v13 = useAnimatedBinding(v2, v11)

	useEffect(function()
		if not (flag and validateRefs({ dragItemRef, dragContainerRef })) then
			return
		end

		assert(dragItemRef.current ~= nil, "dragItemRef is nil")
		assert(dragContainerRef.current ~= nil, "dragContainerRef is nil")

		v4.current = current

		if v5 then
			v5.current.lastRightX = v5.current.rightX
		end

		local current2 = v8.current

		setState(current2)
		setState4(getSnapDirectionFromAnchorPoint(current2)) -- inferred equivalent call

		local v14 = dragItemRef.current.AbsoluteSize
		local v15 = dragItemRef.current.AnchorPoint

		local isItemHorizontal = state3
		local v16 = current2.X == 0 or current2.X == 1
		local v17 = current2.Y == 0 or current2.Y == 1
		local v18

		if v16 and v17 then
			v18 = false
		else
			v18 = v17 and not isItemHorizontal and true or v16 and isItemHorizontal and true or false
		end

		if v18 then
			v14 = Vector2.new(v14.Y, v14.X)
			v15 = Vector2.new(v15.Y, v15.X)
			v12({ x = ReactOtter.ease(v15.X, v3), y = ReactOtter.ease(v15.Y, v3) })

			setState3(not state3)
		end

		local absolutePosition = dragContainerRef.current.AbsolutePosition
		local absoluteSize = dragContainerRef.current.AbsoluteSize
		local v19

		if v5 then
			v19 = v5.current.rightX
		end

		local snapPosition = getSnapPosition(v14, v15, absolutePosition, absoluteSize, current2, current, v19)

		local vector2_2 = Vector2.new(v14.X * v15.X, v14.Y * v15.Y)

		v13({
			xOffset = ReactOtter.instant(snapPosition.X + vector2_2.X),
			yOffset = ReactOtter.instant(snapPosition.Y + vector2_2.Y)
		})
	end, { flag, current, v12, v13 })

	local refreshPosition = useCallback(function()
		if v5 and flag and v7.current then
			v5.current.refreshPending = true
			return
		end

		if v5 and state2 or (not flag or v7.current or not validateRefs({ dragItemRef, dragContainerRef })) then
			return
		end

		assert(dragItemRef.current ~= nil, "dragItemRef is nil")
		assert(dragContainerRef.current ~= nil, "dragContainerRef is nil")

		local absoluteSize = dragItemRef.current.AbsoluteSize
		local anchorPoint = dragItemRef.current.AnchorPoint

		local snapPosition = getSnapPosition(
			absoluteSize,
			anchorPoint,
			dragContainerRef.current.AbsolutePosition,
			dragContainerRef.current.AbsoluteSize,
			state,
			current,
			p
		)

		local vector2_2 = Vector2.new(absoluteSize.X * anchorPoint.X, absoluteSize.Y * anchorPoint.Y)

		v13({
			xOffset = ReactOtter.instant(snapPosition.X + vector2_2.X),
			yOffset = ReactOtter.instant(snapPosition.Y + vector2_2.Y)
		})
	end, { flag, current, p, state, state2, v13 })

	if v5 then
		v5.current.refreshPosition = refreshPosition
	end

	local function fn(vector2_2: Vector2)
		if not flag or state2 or not validateRefs({ dragContainerRef, dragItemRef }) then
			return
		end

		assert(dragItemRef.current ~= nil, "dragItemRef is nil")
		assert(dragContainerRef.current ~= nil, "dragContainerRef is nil")

		local v14 = vector2_2 - Vector2.new(v9.left + v10.left, v9.top + v10.top)
		setState2(true)

		if v6 then
			v6.current = false
		end

		local absoluteSize = dragItemRef.current.AbsoluteSize
		local absolutePosition = dragItemRef.current.AbsolutePosition
		local _anchorPoint = dragItemRef.current.AnchorPoint

		local v15 = clampItemPosition(
			absolutePosition,
			absoluteSize,
			dragContainerRef.current.AbsolutePosition,
			dragContainerRef.current.AbsoluteSize,
			current,
			p
		)
		local v16

		if state3 then
			local v17 = if engineFeature then vector2_2 else v14
			v16 = (v17.X - absolutePosition.X) / absoluteSize.X
		else
			v16 = 0.5
		end

		local v17

		if state3 then
			v17 = 0.5
		else
			if engineFeature then
				v14 = vector2_2
			end

			v17 = (v14.Y - absolutePosition.Y) / absoluteSize.Y
		end

		local vector2_3 = Vector2.new(v16, v17)

		v12({
			x = ReactOtter.instant(vector2_3.X),
			y = ReactOtter.instant(vector2_3.Y)
		})

		local vector2_4 = Vector2.new(absoluteSize.X * vector2_3.X, absoluteSize.Y * vector2_3.Y)

		v13({
			xOffset = ReactOtter.instant(v15.X + vector2_4.X),
			yOffset = ReactOtter.instant(v15.Y + vector2_4.Y)
		})
	end

	local v14

	if not engineFeature then
		v14 = v10
	end

	local v15

	if not engineFeature then
		v15 = v9
	end

	local v16 = useCallback(fn, {
		flag,
		current,
		p,
		clampItemPosition,
		v14,
		v15,
		state2,
		state3,
		v13,
		v12
	})

	local function fn2(vector2_2: Vector2, flag2: boolean)
		if not validateRefs({ dragItemRef, dragContainerRef }) then
			return
		end

		assert(dragItemRef.current ~= nil, "dragItemRef is nil")
		assert(dragContainerRef.current ~= nil, "dragContainerRef is nil")

		local v17 = vector2_2 - Vector2.new(v9.left + v10.left, v9.top + v10.top)

		local absolutePosition = dragContainerRef.current.AbsolutePosition
		local absoluteSize = dragContainerRef.current.AbsoluteSize
		local v18 = if engineFeature then vector2_2 else v17
		local snapAnchorPoint, v19 = getSnapAnchorPoint(v18, absolutePosition, absoluteSize, current)

		local v20 = v19 < 70 or not flag2

		local v21 = dragItemRef.current.AbsoluteSize
		local v22 = dragItemRef.current.AnchorPoint

		local isItemHorizontal = state3
		local v23 = snapAnchorPoint.X == 0 or snapAnchorPoint.X == 1
		local v24 = snapAnchorPoint.Y == 0 or snapAnchorPoint.Y == 1
		local v25

		if v23 and v24 then
			v25 = false
		else
			v25 = v24 and not isItemHorizontal and true or v23 and isItemHorizontal and true or false
		end

		if v20 and v25 then
			v21 = Vector2.new(v21.Y, v21.X)
			v22 = Vector2.new(v22.Y, v22.X)
			v12({ x = ReactOtter.instant(v22.X), y = ReactOtter.instant(v22.Y) })

			setState3(not state3)
		end

		local vector2_3 = Vector2.new(v21.X * v22.X, v21.Y * v22.Y)
		local v26

		if v20 then
			v26 = getSnapPosition(v21, v22, absolutePosition, absoluteSize, snapAnchorPoint, current, p)
		else
			if engineFeature then
				v17 = vector2_2
			end

			v26 = clampItemPosition(v17 - vector2_3, v21, absolutePosition, absoluteSize, current, p)
		end

		if flag2 then
			v13({
				xOffset = ReactOtter.instant(v26.X + vector2_3.X),
				yOffset = ReactOtter.instant(v26.Y + vector2_3.Y)
			})
			return
		end

		v7.current = true
		v13({
			xOffset = ReactOtter.ease(v26.X + vector2_3.X, v3),
			yOffset = ReactOtter.ease(v26.Y + vector2_3.Y, v3)
		})

		setState(snapAnchorPoint)
		setState4(getSnapDirectionFromAnchorPoint(snapAnchorPoint)) -- inferred equivalent call

		CaptureControlsConfiguration.setStoredSnapAnchorPoint(snapAnchorPoint)
		v8.current = snapAnchorPoint
	end

	local v17

	if not engineFeature then
		v17 = v10
	end

	local v18

	if not engineFeature then
		v18 = v9
	end

	local v19 = useCallback(fn2, { current, p, v17, v18, state3, v13, v12 })

	local v20 = useCallback(function(vector2_2: Vector2)
		if not (flag and state2) then
			return
		end

		if v6 then
			v6.current = true
		end

		v19(vector2_2, true)
	end, { flag, v19, state2 })

	local function fn3(vector2_2: Vector2)
		if not (flag and state2) then
			return
		end

		v19(vector2_2, false)
		setState2(false)

		if v6 and v6.current and callback then
			v6.current = false
			callback()
		end
	end

	local v21

	if v6 then
		v21 = callback
	end

	local v22 = useCallback(fn3, { flag, v19, state2, v21 })

	useEffect(function()
		if not flag then
			return
		end

		if v4.current ~= current then
			v4.current = current
			refreshPosition()
		end
	end, { flag, current, refreshPosition })

	if FFlagCapturesDragAreaExpandVertical then
		useEffect(function()
			local current2 = assert(v5, "rowStateRef is set when vertical expansion is enabled").current

			if not flag or current2.lastRightX == p then
				return
			end

			current2.lastRightX = p
			refreshPosition()
		end, { flag, p, refreshPosition })
	end

	useEffect(function()
		if not flag then
			return
		end

		local connections = {}

		if dragDetectorRef.current ~= nil then
			table.insert(connections, dragDetectorRef.current.DragStart:Connect(v16))
			table.insert(connections, dragDetectorRef.current.DragContinue:Connect(v20))
			table.insert(connections, dragDetectorRef.current.DragEnd:Connect(v22))
		end

		if dragContainerRef.current ~= nil then
			table.insert(
				connections,
				dragContainerRef.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshPosition)
			)
		end

		if dragItemRef.current ~= nil then
			table.insert(
				connections,
				dragItemRef.current:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshPosition)
			)
		end

		return function()
			for _, connection in connections do
				connection:Disconnect()
			end
		end
	end, { flag, v16, v20, v22, refreshPosition })

	return {
		dragContainerRef = dragContainerRef,
		dragDetectorRef = dragDetectorRef,
		dragItemAnchorPointBinding = dragItemAnchorPointBinding,
		dragItemPositionBinding = dragItemPositionBinding,
		dragItemRef = dragItemRef,
		isItemHorizontal = state3,
		screenshotButtonRef = screenshotButtonRef,
		snapDirection = state4
	}
end

return useCaptureControlsController

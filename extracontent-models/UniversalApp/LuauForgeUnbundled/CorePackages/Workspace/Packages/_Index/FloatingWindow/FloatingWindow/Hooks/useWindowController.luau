local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FloatingWindow/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/FloatingWindow/ReactOtter")

local Behaviors = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Behaviors")
require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Corner")
local Edge = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Edge")
local Geometry = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Geometry")
local PlacementKind = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/PlacementKind")
local Snap = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Snap")
local Stash = require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Stash")
require("@game/CorePackages/Workspace/Packages/_Index/FloatingWindow/FloatingWindow/Types")

local v5 = { Idle = "Idle", Pressed = "Pressed", Dragging = "Dragging" }

local udim = UDim2.fromScale(0.5, 0.5)

local v6 = {
	edges = { Edge.Left, Edge.Right },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local v7 = { dampingRatio = 1, frequency = 4 }

local function toVector2(p2)
	return Vector2.new(p2.x, p2.y)
end

local function screenInsetOn(data, p2)
	local parent = data.Parent
	local v8 = data.AbsolutePosition.X - parent.AbsolutePosition.X

	if p2 == Edge.Left then
		return v8
	end

	return parent.AbsoluteSize.X - data.AbsoluteSize.X - v8
end

local function toPlacement(p2, p3)
	if p3 ~= nil then
		return { kind = PlacementKind.Stashed, edge = p3 }
	end

	if p2 == nil then
		return { kind = PlacementKind.Free }
	end

	return { kind = PlacementKind.CornerDocked, corner = p2 }
end

local function useWindowController(data)
	local behavior = data.behavior or Behaviors.Contained

	local stashOptions = if data.enableStash and data.draggable ~= false then data.stashOptions or v6 else nil

	local dragThreshold = data.dragThreshold or 25

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local state, setState = React.useState(false)
	local ref3 = React.useRef({})
	local ref4 = React.useRef("Idle")
	local ref5 = React.useRef(Vector2.zero)
	local ref6 = React.useRef(Vector2.zero)

	local ref7 = React.useRef(nil)
	local ref8 = React.useRef(false)
	local ref9 = React.useRef(data.onPlacementChanged)
	ref9.current = data.onPlacementChanged

	local ref10 = React.useRef(false)
	local function setDock(corner, edge)
		local current = ref3.current

		if ref10.current and current.corner == corner and current.edge == edge then
			return
		end

		ref10.current = true
		ref3.current = { corner = corner, edge = edge }
		local current2 = ref9.current

		if current2 ~= nil then
			current2(toPlacement(corner, edge))
		end
	end

	local v8 = React.useCallback(function()
		ref8.current = false
	end, {})

	local v9, v10 = React.useBinding(Vector2.zero)
	local v11 = React.useCallback(function(p2)
		v10(toVector2(p2))
	end, {})
	local v12 = ReactOtter.useMotor({ x = 0, y = 0 }, v11, v8)
	local v13 = React.useMemo(function()
		return v9:map(function(p2)
			return UDim2.fromOffset(p2.X, p2.Y)
		end)
	end, { v9 })

	local v14 = React.useCallback(function(p2)
		v10(p2)
		v12({ x = ReactOtter.instant(p2.X), y = ReactOtter.instant(p2.Y) })
	end, {})

	local function moveTo(data2, p2)
		setDock(data2.corner, data2.edge)

		if not p2 then
			v14(data2.center)

			return
		end

		ref8.current = true
		v12({
			x = ReactOtter.spring(data2.center.X, v7),
			y = ReactOtter.spring(data2.center.Y, v7)
		})
	end

	local function jumpTo(data2)
		setDock(data2.corner, data2.edge)

		v14(data2.center)
	end

	local function animateTo(p2)
		moveTo(p2, true)
	end

	local function isMounted(): boolean
		return ref.current ~= nil and ref2.current ~= nil
	end

	local function placeFor(p2)
		local current = ref.current
		return {
			center = p2,
			desiredCenter = ref7.current,
			boundsSize = current.AbsoluteSize,
			windowSize = ref2.current.AbsoluteSize,
			dock = ref3.current,
			screenInset = function(p3)
				local v15 = current
				local parent = v15.Parent
				local v16 = v15.AbsolutePosition.X - parent.AbsolutePosition.X

				if p3 == Edge.Left then
					return v16
				end

				return parent.AbsoluteSize.X - v15.AbsoluteSize.X - v16
			end
		}
	end

	local v15 = React.useCallback(function()
		local v16 = not (ref.current == nil) and ref2.current ~= nil

		if not v16 then
			return
		end

		local absoluteSize = ref.current.AbsoluteSize
		local absoluteSize2 = ref2.current.AbsoluteSize

		if not (Geometry.hasPositiveSize(absoluteSize) and Geometry.hasPositiveSize(absoluteSize2)) then
			return
		end

		local v17 = ref7.current == nil

		if v17 then
			ref7.current = Geometry.resolveCenter(data.initialCenter or udim, absoluteSize)
		elseif ref4.current ~= "Idle" then
			return
		end

		local v18 = if v17 then ref7.current else v9:getValue()
		local v19 = placeFor(v18)
		local rest = Snap[behavior].rest(v19)

		if stashOptions ~= nil then
			rest = Stash.rest(rest, v19, stashOptions)
		end

		if ref8.current then
			moveTo(rest, true)
		else
			setDock(rest.corner, rest.edge)

			v14(rest.center)
		end

		if v17 then
			setState(true)
		end
	end, { behavior, data.initialCenter, stashOptions })
	local ref11 = React.useRef(v15)
	ref11.current = v15

	React.useLayoutEffect(function()
		v15()
	end, { v15 })

	React.useLayoutEffect(function()
		if ref4.current == "Idle" then
			return
		end

		ref4.current = "Idle"
		ref11.current()
	end, { data.draggable, data.dragInputTarget })

	local v16 = React.useCallback(function(p2, p3)
		local v17 = not (ref.current == nil) and ref2.current ~= nil

		if not v17 then
			return nil
		end

		local v18 = p3 - ref5.current
		local magnitude = v18.Magnitude

		if ref4.current == "Pressed" and magnitude <= dragThreshold then
			return nil
		end

		ref4.current = "Dragging"

		local v19 = math.max(magnitude - dragThreshold, 0)
		local v20 = if magnitude > 0 then v18.Unit * v19 else Vector2.zero
		local v21 = ref6.current + v20
		ref7.current = v21
		local v22 = placeFor(v21)
		local v23

		if stashOptions == nil then
			v23 = Geometry.clampCenter(v22.center, v22.boundsSize, v22.windowSize)
		else
			v23 = Stash.follow(v22, stashOptions)
		end

		v14(v23)
		return v23
	end, { dragThreshold, stashOptions })

	local v17 = React.useCallback(function(p2, current)
		ref8.current = false
		local value = v9:getValue()
		v14(value)
		ref5.current = current
		ref6.current = value
		ref4.current = "Pressed"
	end, {})

	return {
		boundsRef = ref,
		initialized = state,
		onDragContinue = v16,
		onDragEnd = React.useCallback(function(p2, p3)
			local v18 = not (ref.current == nil) and ref2.current ~= nil

			if not v18 then
				ref4.current = "Idle"
				return
			end

			local v19 = v16(nil, p3)
			ref4.current = "Idle"
			local v20 = Snap[behavior]

			if v19 == nil then
				local v21 = ref3.current.edge ~= nil
				moveTo(v20.rest(placeFor(ref6.current)), true)

				if not v21 and data.onActivated ~= nil then
					data.onActivated()
				end
			else
				local v21 = placeFor(v19)
				local v22 = v20.release(v21)

				if stashOptions ~= nil then
					v22 = Stash.release(v22, v21, stashOptions)
				end

				if v22.edge ~= nil or v20.animateRelease then
					moveTo(v22, true)

					return
				end

				setDock(v22.corner, v22.edge)

				v14(v22.center)
			end
		end, { behavior, v16, data.onActivated, stashOptions }),
		onDragStart = v17,
		position = v13,
		refit = v15,
		windowRef = ref2
	}
end

return useWindowController

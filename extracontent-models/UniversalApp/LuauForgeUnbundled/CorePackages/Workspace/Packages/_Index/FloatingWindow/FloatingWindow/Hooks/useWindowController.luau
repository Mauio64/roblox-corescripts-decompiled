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
		local absoluteSize = ref.current.AbsoluteSize
		local absoluteSize2 = ref2.current.AbsoluteSize

		if not (Geometry.hasPositiveSize(absoluteSize) and Geometry.hasPositiveSize(absoluteSize2)) then
			return
		end

		local v16 = ref7.current == nil

		if v16 then
			ref7.current = Geometry.resolveCenter(data.initialCenter or udim, absoluteSize)
		elseif ref4.current ~= "Idle" then
			return
		end

		local v17 = if v16 then ref7.current else v9:getValue()
		local v18 = placeFor(v17)
		local rest = Snap[behavior].rest(v18)

		if stashOptions ~= nil then
			rest = Stash.rest(rest, v18, stashOptions)
		end

		if ref8.current then
			moveTo(rest, true)
		else
			setDock(rest.corner, rest.edge)

			v14(rest.center)
		end

		if v16 then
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
		local v17 = p3 - ref5.current
		local magnitude = v17.Magnitude

		if ref4.current == "Pressed" and magnitude <= dragThreshold then
			return nil
		end

		ref4.current = "Dragging"

		local v18 = math.max(magnitude - dragThreshold, 0)
		local v19 = if magnitude > 0 then v17.Unit * v18 else Vector2.zero
		local v20 = ref6.current + v19
		ref7.current = v20
		local v21 = placeFor(v20)
		local v22

		if stashOptions == nil then
			v22 = Geometry.clampCenter(v21.center, v21.boundsSize, v21.windowSize)
		else
			v22 = Stash.follow(v21, stashOptions)
		end

		v14(v22)
		return v22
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
			local v18 = v16(nil, p3)
			ref4.current = "Idle"
			local v19 = Snap[behavior]

			if v18 == nil then
				local v20 = ref3.current.edge ~= nil
				moveTo(v19.rest(placeFor(ref6.current)), true)

				if not v20 and data.onActivated ~= nil then
					data.onActivated()
				end
			else
				local v20 = placeFor(v18)
				local v21 = v19.release(v20)

				if stashOptions ~= nil then
					v21 = Stash.release(v21, v20, stashOptions)
				end

				if v21.edge ~= nil or v19.animateRelease then
					moveTo(v21, true)

					return
				end

				setDock(v21.corner, v21.edge)

				v14(v21.center)
			end
		end, { behavior, v16, data.onActivated, stashOptions }),
		onDragStart = v17,
		position = v13,
		refit = v15,
		windowRef = ref2
	}
end

return useWindowController

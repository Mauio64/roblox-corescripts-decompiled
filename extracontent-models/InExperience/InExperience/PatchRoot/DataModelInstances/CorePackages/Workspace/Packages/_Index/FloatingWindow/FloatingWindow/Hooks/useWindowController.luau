local parent = script.Parent.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local ReactOtter = require(parent2.ReactOtter)

local Behaviors = require(parent.Behaviors)
require(parent.Corner)
local Edge = require(parent.Edge)
local Geometry = require(parent.Geometry)
local PlacementKind = require(parent.PlacementKind)
local Snap = require(parent.Snap)
local Stash = require(parent.Stash)
require(parent.Types)

local _ = { Idle = "Idle", Pressed = "Pressed", Dragging = "Dragging" }

local udim = UDim2.fromScale(0.5, 0.5)

local v = {
	edges = { Edge.Left, Edge.Right },
	minimumHiddenFraction = 0.25,
	visiblePixels = 28
}

local v2 = { dampingRatio = 1, frequency = 4 }

local function toVector2(p)
	return Vector2.new(p.x, p.y)
end

local function screenInsetOn(current, p) -- 1 equivalent call inferred from this helper
	local parent3 = current.Parent
	local v3 = current.AbsolutePosition.X - parent3.AbsolutePosition.X

	if p == Edge.Left then
		return v3
	end

	return parent3.AbsoluteSize.X - current.AbsoluteSize.X - v3
end

local function toPlacement(corner, edge)
	if edge ~= nil then
		return { kind = PlacementKind.Stashed, edge = edge }
	end

	if corner == nil then
		return { kind = PlacementKind.Free }
	end

	return { kind = PlacementKind.CornerDocked, corner = corner }
end

local function useWindowController(data)
	local behavior = data.behavior or Behaviors.Contained
	local stashOptions

	if data.enableStash and data.draggable ~= false then
		stashOptions = data.stashOptions or v
	else
		stashOptions = nil
	end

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

	local v3 = React.useCallback(function()
		ref8.current = false
	end, {})

	local v4, v5 = React.useBinding(Vector2.zero)
	local v6 = React.useCallback(function(p)
		v5(toVector2(p))
	end, {})
	local v7 = ReactOtter.useMotor({ x = 0, y = 0 }, v6, v3)
	local position = React.useMemo(function()
		return v4:map(function(vector2: Vector2)
			return UDim2.fromOffset(vector2.X, vector2.Y)
		end)
	end, { v4 })

	local v8 = React.useCallback(function(vector2: Vector2)
		v5(vector2)
		v7({ x = ReactOtter.instant(vector2.X), y = ReactOtter.instant(vector2.Y) })
	end, {})

	local function moveTo(data2, flag: boolean) -- 3 equivalent calls inferred from this helper
		setDock(data2.corner, data2.edge)

		if not flag then
			v8(data2.center)

			return
		end

		ref8.current = true
		v7({
			x = ReactOtter.spring(data2.center.X, v2),
			y = ReactOtter.spring(data2.center.Y, v2)
		})
	end

	local function jumpTo(data2)
		moveTo(data2, false) -- inferred equivalent call
	end

	local function animateTo(p) -- 3 equivalent calls inferred from this helper
		moveTo(p, true)
	end

	local function isMounted(): boolean -- 3 equivalent calls inferred from this helper
		return ref.current ~= nil and ref2.current ~= nil
	end

	local function placeFor(center: Vector2)
		local current = ref.current
		return {
			center = center,
			desiredCenter = ref7.current,
			boundsSize = current.AbsoluteSize,
			windowSize = ref2.current.AbsoluteSize,
			dock = ref3.current,
			screenInset = function(p)
				return screenInsetOn(current, p) -- inferred equivalent call
			end
		}
	end

	local v9 = React.useCallback(function()
		if not isMounted() then -- inferred equivalent call
			return
		end

		local absoluteSize = ref.current.AbsoluteSize
		local absoluteSize2 = ref2.current.AbsoluteSize

		if not (Geometry.hasPositiveSize(absoluteSize) and Geometry.hasPositiveSize(absoluteSize2)) then
			return
		end

		local v9 = ref7.current == nil

		if v9 then
			ref7.current = Geometry.resolveCenter(data.initialCenter or udim, absoluteSize)
		elseif ref4.current ~= "Idle" then
			return
		end

		local v10

		if v9 then
			v10 = ref7.current
		else
			v10 = v4:getValue()
		end

		local v11 = placeFor(v10)
		local rest = Snap[behavior].rest(v11)

		if stashOptions ~= nil then
			rest = Stash.rest(rest, v11, stashOptions)
		end

		if ref8.current then
			animateTo(rest) -- inferred equivalent call
		else
			moveTo(rest, false) -- inferred equivalent call
		end

		if v9 then
			setState(true)
		end
	end, { behavior, data.initialCenter, stashOptions })
	local ref11 = React.useRef(v9)
	ref11.current = v9

	React.useLayoutEffect(function()
		v9()
	end, { v9 })

	React.useLayoutEffect(function()
		if ref4.current == "Idle" then
			return
		end

		ref4.current = "Idle"
		ref11.current()
	end, { data.draggable, data.dragInputTarget })

	local onDragContinue = React.useCallback(function(_, vector2: Vector2)
		if not isMounted() then -- inferred equivalent call
			return nil
		end

		local v10 = vector2 - ref5.current
		local magnitude = v10.Magnitude

		if ref4.current == "Pressed" and magnitude <= dragThreshold then
			return nil
		end

		ref4.current = "Dragging"

		local v11 = math.max(magnitude - dragThreshold, 0)
		local v12

		if magnitude > 0 then
			v12 = v10.Unit * v11
		else
			v12 = Vector2.zero
		end

		local current = ref6.current + v12
		ref7.current = current
		local v13 = placeFor(current)
		local selected

		if stashOptions == nil then
			selected = Geometry.clampCenter(v13.center, v13.boundsSize, v13.windowSize)
		else
			selected = Stash.follow(v13, stashOptions)
		end

		v8(selected)
		return selected
	end, { dragThreshold, stashOptions })

	local onDragStart = React.useCallback(function(_, current: Vector2)
		ref8.current = false
		local current2 = v4:getValue()
		v8(current2)
		ref5.current = current
		ref6.current = current2
		ref4.current = "Pressed"
	end, {})

	return {
		boundsRef = ref,
		initialized = state,
		onDragContinue = onDragContinue,
		onDragEnd = React.useCallback(function(_, vector2: Vector2)
			if not isMounted() then -- inferred equivalent call
				ref4.current = "Idle"
				return
			end

			local center = onDragContinue(nil, vector2)
			ref4.current = "Idle"
			local v10 = Snap[behavior]

			if center == nil then
				local v11 = ref3.current.edge ~= nil
				animateTo(v10.rest(placeFor(ref6.current))) -- inferred equivalent call

				if not v11 and data.onActivated ~= nil then
					data.onActivated()
				end
			else
				local v11 = placeFor(center)
				local v12 = v10.release(v11)

				if stashOptions ~= nil then
					v12 = Stash.release(v12, v11, stashOptions)
				end

				if v12.edge ~= nil or v10.animateRelease then
					animateTo(v12) -- inferred equivalent call
					return
				end

				moveTo(v12, false) -- inferred equivalent call
			end
		end, { behavior, onDragContinue, data.onActivated, stashOptions }),
		onDragStart = onDragStart,
		position = position,
		refit = v9,
		windowRef = ref2
	}
end

return useWindowController

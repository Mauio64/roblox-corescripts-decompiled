local ModelViewport = script:FindFirstAncestor("ModelViewport")
local parent = ModelViewport.Parent

local React = require(parent.React)

local Constants = require(ModelViewport.Constants)
local MouseDragKind = require(ModelViewport.Enums.MouseDragKind)
require(ModelViewport.Types)
local ViewportInputTypes = require(ModelViewport.ViewportInputTypes)
local ViewportUserInputSubscriptions = require(ModelViewport.ViewportUserInputSubscriptions)

local function useViewportPointerInput(current)
	local ref = React.useRef(current)
	ref.current = current

	local ref2 = React.useRef(nil)

	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(false)
	local ref5 = React.useRef(nil)
	local ref6 = React.useRef(0)

	local ref7 = React.useRef({})

	local ref8 = React.useRef({})

	local ref9 = React.useRef(nil)

	local ref10 = React.useRef(false)
	local ref11 = React.useRef(0)
	local ref12 = React.useRef(Vector2.zero)
	local ref13 = React.useRef(false)

	local ref14 = React.useRef(false)

	local v = React.useCallback(function()
		if ref13.current then
			ref13.current = false
			ref.current.onEnded()
		end
	end, {})

	local v2 = React.useCallback(function(flag: boolean, p)
		local current2 = ref5.current
		ref5.current = p.Position

		if not current2 then
			return
		end

		local current3 = ref.current
		local vector2 = Vector2.new(p.Position.X - current2.X, p.Position.Y - current2.Y)

		if not current3.enabled or vector2 == Vector2.zero then
			return
		end

		if flag then
			if current3.canPan then
				ref13.current = true
				current3.onPan(vector2)
			end
		elseif current3.canRotate then
			ref13.current = true
			current3.onRotate(vector2)
		end
	end, {})

	local v3 = React.useCallback(function()
		ref4.current = false
		ref9.current = nil
		ref5.current = nil
	end, {})

	local v4 = React.useCallback(function()
		ref2.current = nil
		ref3.current = nil
		ref5.current = nil
		v()
	end, { v })

	local v5 = React.useCallback(function(p): boolean
		return ref2.current ~= nil and p.UserInputType == ref3.current
	end, {})

	local v6 = React.useCallback(function(p)
		local current2 = ref2.current

		if current2 then
			if ViewportInputTypes.isMouseMovement(p) then
				v2(current2 == MouseDragKind.Pan, p)
			end
		elseif ref4.current and ref6.current == 1 and p == ref9.current then
			v2(false, p)
		end
	end, { v2 })

	React.useEffect(function()
		local connection = ViewportUserInputSubscriptions.connectInputChanged(function(p)
			ref14.current = true
			v6(p)
		end)

		return function()
			connection:Disconnect()
		end
	end, { v6 })

	React.useEffect(function()
		local connection = ViewportUserInputSubscriptions.connectInputEnded(function(p)
			if v5(p) then
				v4()
				return
			end

			if ref8.current[p] then
				ref8.current[p] = nil
				return
			end

			if not (ViewportInputTypes.isTouch(p) and ref7.current[p]) then
				return
			end

			ref7.current[p] = nil
			ref6.current = math.max(0, ref6.current - 1)

			if ref6.current == 0 then
				ref10.current = false
				v3()
				v()
			else
				if ref6.current > 1 then
					v3()
					return
				end

				local current2 = next(ref7.current)

				if current2 then
					ref4.current = true
					ref9.current = current2
					ref5.current = current2.Position
				end
			end
		end)

		return function()
			connection:Disconnect()
		end
	end, { v4, v5, v3, v })

	React.useEffect(function()
		local connection = ViewportUserInputSubscriptions.connectWindowFocusReleased(function()
			v4()
			ref6.current = 0
			table.clear(ref7.current)
			table.clear(ref8.current)
			ref10.current = false
			v3()
			v()
		end)

		return function()
			connection:Disconnect()
		end
	end, { v4, v3, v })

	React.useEffect(function()
		return function()
			ref2.current = nil
			ref3.current = nil
			ref6.current = 0
			table.clear(ref7.current)
			table.clear(ref8.current)
			ref10.current = false
			v3()
			v()
		end
	end, { v3, v })

	local onInputBegan = React.useCallback(function(_, current2)
		local current3 = ref.current

		if not current3.enabled then
			return
		end

		local v7

		if ref2.current == nil then
			v7 = ref6.current == 0
		else
			v7 = false
		end

		if ViewportInputTypes.isPrimaryPointer(current2) then
			if current3.canRotate and v7 then
				ref2.current = MouseDragKind.Rotate
				ref3.current = current2.UserInputType
				ref5.current = current2.Position
			end
		elseif ViewportInputTypes.isPanPointer(current2) then
			if current3.canPan and v7 then
				ref2.current = MouseDragKind.Pan
				ref3.current = current2.UserInputType
				ref5.current = current2.Position
			end
		else
			if not ViewportInputTypes.isTouch(current2) then
				return
			end

			if ref2.current then
				ref8.current[current2] = true
				return
			end

			if ref8.current[current2] or ref7.current[current2] then
				return
			end

			ref7.current[current2] = true
			ref6.current += 1

			if ref6.current > 1 then
				v3()
				return
			end

			ref4.current = true
			ref9.current = current2
			ref5.current = current2.Position
		end
	end, { v3 })

	local onInputChanged = React.useCallback(function(_, p)
		if not ViewportInputTypes.isMouseWheel(p) then
			v6(p)
			return
		end

		local current2 = ref.current

		if current2.enabled and current2.canZoom then
			current2.onZoom(p.Position.Z)
			ref13.current = true

			if ref2.current == nil and ref6.current == 0 then
				v()
			end
		end
	end, { v6, v })

	local onInputEnded = React.useCallback(function(_, p)
		if v5(p) then
			v4()
		elseif ref2.current and not ref14.current and ViewportInputTypes.isMouseMovement(p) then
			v4()
		end
	end, { v5, v4 })

	local onTouchPinch = React.useCallback(function(_, list, _: number, _: number, p)
		local current2 = ref.current

		if not current2.enabled or #list < 2 then
			return
		end

		local magnitude = (list[1] - list[2]).Magnitude
		local current3 = (list[1] + list[2]) / 2

		if p == Enum.UserInputState.Begin then
			ref10.current = ref2.current == nil and ref6.current > 0 and next(ref8.current) == nil

			if not ref10.current then
				return
			end

			ref11.current = magnitude
			ref12.current = current3
			v3()
		else
			if not ref10.current then
				return
			end

			local v7 = magnitude - ref11.current
			local v8 = current3 - ref12.current
			ref11.current = magnitude
			ref12.current = current3

			if current2.canZoom and v7 ~= 0 then
				ref13.current = true

				current2.onZoom(v7 / Constants.PinchPixelsPerZoomStep)
			end

			if current2.canPan and v8 ~= Vector2.zero then
				ref13.current = true
				current2.onPan(v8)
			end
		end
	end, { v3 })

	return React.useMemo(function()
		return {
			onInputBegan = onInputBegan,
			onInputChanged = onInputChanged,
			onInputEnded = onInputEnded,
			onTouchPinch = onTouchPinch
		}
	end, { onInputBegan, onInputChanged, onInputEnded, onTouchPinch })
end

return useViewportPointerInput

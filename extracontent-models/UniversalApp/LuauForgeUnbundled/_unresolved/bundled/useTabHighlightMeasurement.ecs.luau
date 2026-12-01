local module = require("@luauforge/bundled/eaA")

local function measure(p2, p3)
	local v5, v6

	if p2 then
		v5 = p2.AbsoluteSize.X
		v6 = p2.AbsolutePosition.X
	else
		v6 = 0
		v5 = 0
	end

	if p3 then
		v6 = v6 + p3.CanvasPosition.X - p3.AbsolutePosition.X
	end

	return { width = v5, position = v6 }
end

local function useTabHighlightMeasurement(instance, p2)
	local state, setState = module.useState(0)
	local current = p2.current
	local v5, v6

	if instance then
		v5 = instance.AbsoluteSize.X
		v6 = instance.AbsolutePosition.X
	else
		v6 = 0
		v5 = 0
	end

	if current then
		v6 = v6 + current.CanvasPosition.X - current.AbsolutePosition.X
	end

	local v7 = { width = v5, position = v6 }

	local ref = module.useRef(v7)
	ref.current = v7

	module.useEffect(function()
		if instance == nil then
			return nil
		end

		local v8 = instance
		local current2 = p2.current
		local v9, v10

		if v8 then
			v9 = v8.AbsoluteSize.X
			v10 = v8.AbsolutePosition.X
		else
			v10 = 0
			v9 = 0
		end

		if current2 then
			v10 = v10 + current2.CanvasPosition.X - current2.AbsolutePosition.X
		end

		local v11 = { width = 0, position = 0 }
		v11.width = v9
		v11.position = v10

		local function onLayoutChanged()
			local v12 = instance
			local current3 = p2.current
			local v13, v14

			if v12 then
				v13 = v12.AbsoluteSize.X
				v14 = v12.AbsolutePosition.X
			else
				v14 = 0
				v13 = 0
			end

			if current3 then
				v14 = v14 + current3.CanvasPosition.X - current3.AbsolutePosition.X
			end

			local v15 = { width = v13, position = v14 }

			if v15.width ~= v11.width or v15.position ~= v11.position then
				v11 = v15
				setState(function(p3)
					return p3 + 1
				end)
			end
		end
		local absolutePositionChangedConnection = instance:GetPropertyChangedSignal("AbsolutePosition"):Connect(onLayoutChanged)
		local absoluteSizeChangedConnection = instance:GetPropertyChangedSignal("AbsoluteSize"):Connect(onLayoutChanged)

		local current3 = ref.current

		if current3.width ~= v11.width or current3.position ~= v11.position then
			setState(function(p3)
				return p3 + 1
			end)
		end

		return function()
			absolutePositionChangedConnection:Disconnect()
			absoluteSizeChangedConnection:Disconnect()
		end
	end, { instance, p2 })

	return v7
end

return useTabHighlightMeasurement

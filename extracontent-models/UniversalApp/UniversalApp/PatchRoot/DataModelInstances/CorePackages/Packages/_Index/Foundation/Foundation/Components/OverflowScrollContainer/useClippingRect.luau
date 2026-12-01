local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local Wrappers = require(Foundation.Utility.Wrappers)
local Connection = Wrappers.Connection
local instance = Wrappers.Instance
local Signal = Wrappers.Signal

local function useClippingRect(p)
	local v, v2 = React.useBinding(Rect.new(Vector2.zero, Vector2.zero))

	local state, setState = React.useState(true)

	React.useEffect(function()
		local current = p.current

		if not (current and current:IsA("GuiObject")) then
			return
		end

		local parent2 = current.Parent
		local v3 = nil

		while parent2 do
			if parent2:IsA("GuiObject") and parent2.ClipsDescendants then
				v3 = parent2
				break
			end

			parent2 = parent2.Parent
		end

		setState(v3 ~= nil)
		local v4 = v3 or current

		local function update() -- 1 equivalent call inferred from this helper
			if v4 then
				local absolutePosition = current.AbsolutePosition
				v2(Rect.new(
					v4.AbsolutePosition - absolutePosition,
					v4.AbsolutePosition + v4.AbsoluteSize - absolutePosition
				))
			end
		end

		local v5 = { Signal.Connect(instance.GetPropertyChangedSignal(current, "AbsolutePosition"), update) }

		if v4 then
			table.insert(v5, Signal.Connect(instance.GetPropertyChangedSignal(v4, "AbsolutePosition"), update))

			table.insert(v5, Signal.Connect(instance.GetPropertyChangedSignal(v4, "AbsoluteSize"), update))
		end

		update() -- inferred equivalent call
		return function()
			for _, v6 in v5 do
				Connection.Disconnect(v6)
			end
		end
	end, {})

	return v, state
end

return useClippingRect

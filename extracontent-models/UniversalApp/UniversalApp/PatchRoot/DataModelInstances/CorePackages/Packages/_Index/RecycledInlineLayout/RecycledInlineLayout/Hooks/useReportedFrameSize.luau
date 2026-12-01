local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)

local uiScale = require(RecycledInlineLayout.Utils.uiScale)
local useReportedSize = require(RecycledInlineLayout.Hooks.useReportedSize)

local function offsetSize(p) -- 1 equivalent call inferred from this helper
	local v = uiScale(p)

	if v == 0 then
		return nil
	end

	local v2 = p.AbsoluteSize / v
	return Vector2.new(math.round(v2.X * 100) / 100, math.round(v2.Y * 100) / 100)
end

local function useReportedFrameSize()
	local v = React.useState(function()
		local signal, setSize = Signals.createSignal(nil)
		return { size = signal, setSize = setSize }
	end)

	useReportedSize(v.size)
	return React.useCallback(function(p)
		local v2 = offsetSize(p) -- inferred equivalent call

		if v2 ~= nil then
			v.setSize(v2)
		end
	end, { v })
end

return useReportedFrameSize

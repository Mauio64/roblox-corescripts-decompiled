local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local parent = RecycledInlineLayout.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)

local ReportSizeContext = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)

local v = false

local function useReportedSize(state)
	local v2 = React.useContext(ReportSizeContext) or nil

	React.useLayoutEffect(function()
		if v2 == nil then
			if not v then
				v = true
				warn("useReportedSize does nothing outside an Atomic Leaf's view (a Leaf without split)")
			end
		else
			local v3 = Reactive.peek(state)

			if v3 ~= nil then
				v2(v3)
			end
		end
	end)

	React.useLayoutEffect(function()
		if v2 == nil then
			return nil
		end

		local function reportValue(vector2: Vector2?) -- 1 equivalent call inferred from this helper
			if vector2 ~= nil then
				v2(vector2)
			end
		end
		local v3 = state

		if Reactive.isBinding(v3) then
			return React.__subscribeToBinding(v3, reportValue)
		end

		if Reactive.isSignal(v3) then
			return Signals.createEffect(function(p)
				reportValue(v3(p)) -- inferred equivalent call
			end)
		end

		return nil
	end, { v2, state })
end

return useReportedSize

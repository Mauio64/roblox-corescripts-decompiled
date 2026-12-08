local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local parent = ChatUIPrimitives.Parent
local React = require(parent.React)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local useFinishChatWindowMessageRenderIntervals = require(ChatUIPrimitives.Hooks.useFinishChatWindowMessageRenderIntervals)
local MessageRenderedContext = require(script.Parent.MessageRenderedContext)
require(script.Parent.groupMessages)

local function FinishMessageRenderIntervals(p): nil
	local itemSignal = p.itemSignal
	local v = React.useContext(MessageRenderedContext)
	local v2 = React.useMemo(function()
		return Signals.createComputed(function(p2)
			return itemSignal(p2).id
		end)
	end, { itemSignal })
	local v3 = SignalsReact.useSignalState(v2)
	local v4 = useFinishChatWindowMessageRenderIntervals((React.useCallback(function()
		return v3
	end, { v3 })))
	React.useEffect(function()
		if v == nil then
			v4()
		else
			v(v3)
		end
	end, { v4, v, v3 })
	return nil
end

return FinishMessageRenderIntervals

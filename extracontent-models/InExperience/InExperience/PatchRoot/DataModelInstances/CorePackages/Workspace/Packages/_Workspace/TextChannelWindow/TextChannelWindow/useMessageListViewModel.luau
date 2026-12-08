local parent = script.Parent.Parent

local React = require(parent.React)
local Signals = require(parent.Signals)
local ChatUIPrimitives = require(parent.ChatUIPrimitives)
require(parent.ChatUIPrimitives.MessageList)

local toMessageEnvelopes = require(script.Parent.toMessageEnvelopes)
local createProjector = toMessageEnvelopes.createProjector
local TextChannelWindowPerfTracker = ChatUIPrimitives.Telemetry.TextChannelWindowPerfTracker

local signal = Signals.createSignal({})

local function useMessageListViewModel(p)
	local messagesSignal = p.messagesSignal or signal
	return {
		displayMode = "inline",
		getMessageEnvelopes = React.useMemo(function()
			local projector = createProjector()
			return Signals.createComputed(function(p2)
				return projector(messagesSignal(p2))
			end)
		end, { messagesSignal }),
		groupingEnabled = false,
		onUserScrollInput = p.onScroll,
		onMessageRendered = TextChannelWindowPerfTracker.finishMessageIntervals
	}
end

return useMessageListViewModel

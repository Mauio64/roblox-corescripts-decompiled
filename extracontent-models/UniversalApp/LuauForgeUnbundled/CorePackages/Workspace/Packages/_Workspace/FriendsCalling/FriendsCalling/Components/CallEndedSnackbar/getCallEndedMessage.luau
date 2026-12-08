local v5 = {
	LocalHangup = "You left the call",
	RemoteHangup = "Call ended",
	Missed = "Call missed",
	Declined = "Call declined",
	Failed = "Call failed",
	Canceled = "Call canceled",
	NoReason = "Call ended"
}

local function getCallEndedMessage(p2)
	return v5[p2.Name]
end

return getCallEndedMessage

local parent = script.Parent.Parent
local checkAndSendEvent = require(parent.Utils.checkAndSendEvent)
local FFlagLuaAppSsoLinkCandidate = require(parent.Flags.FFlagLuaAppSsoLinkCandidate)

return function(p: string, state: string, field: string, errorCode: string?, associatedText: string?, origin: string?)
	local v = {}

	if state then
		v.state = state
	end

	if field then
		v.field = field
	end

	if errorCode then
		v.errorCode = errorCode
	end

	if associatedText then
		v.associatedText = associatedText
	end

	if FFlagLuaAppSsoLinkCandidate and origin then
		v.origin = origin
	end

	checkAndSendEvent(p, "authMsgShown", v)
end

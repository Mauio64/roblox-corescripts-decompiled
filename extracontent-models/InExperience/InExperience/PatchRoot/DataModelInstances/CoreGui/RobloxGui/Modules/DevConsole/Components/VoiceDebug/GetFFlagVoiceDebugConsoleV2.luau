local VoiceDebugConsoleV2TestOverride = require(script.Parent.VoiceDebugConsoleV2TestOverride)
local Constants = require(script.Parent.Parent.Parent.Constants)

return function()
	local v = VoiceDebugConsoleV2TestOverride.get()

	if v == nil then
		return game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab2)
	end

	return v
end

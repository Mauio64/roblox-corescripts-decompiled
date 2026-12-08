local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.VoiceDebug.GetFFlagVoiceDebugConsoleV2)

game:DefineFastFlag("DevConsoleVoiceDebugPlayerVisible", false)

return function()
	return game:GetFastFlag("DevConsoleVoiceDebugPlayerVisible") and GetFFlagVoiceDebugConsoleV2()
end

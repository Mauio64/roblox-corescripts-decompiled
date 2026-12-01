local v = game:DefineFastFlag("LuaAppSduiPersonalizedRecommendationsEntryPoint", false)

if v then
	local FFlagSduiOpenAccountSettingsAction = require(script.Parent.FFlagSduiOpenAccountSettingsAction)
	return FFlagSduiOpenAccountSettingsAction and require(script.Parent.FFlagInitializeSduiForApp)
end

return v

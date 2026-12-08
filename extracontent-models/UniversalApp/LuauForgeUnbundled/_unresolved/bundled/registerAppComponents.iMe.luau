local function registerAppComponents()
	require("@luauforge/bundled/iMf").registerCommonComponents()
	require("@luauforge/bundled/iON")()
end

return registerAppComponents

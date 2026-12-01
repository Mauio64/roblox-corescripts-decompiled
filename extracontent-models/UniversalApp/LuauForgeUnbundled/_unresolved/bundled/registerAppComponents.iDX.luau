local function registerAppComponents()
	require("@luauforge/bundled/iDY").registerCommonComponents()
	require("@luauforge/bundled/iqp")()
end

return registerAppComponents

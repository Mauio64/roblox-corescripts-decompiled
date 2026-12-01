local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/izS")

local function useBodyDataEventsContext()
	return React.useContext(module)
end

return useBodyDataEventsContext

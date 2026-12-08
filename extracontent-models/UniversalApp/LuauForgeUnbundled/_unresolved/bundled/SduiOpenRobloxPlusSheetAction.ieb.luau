local appPage = require("@luauforge/bundled/ibk").AppPage
require("@luauforge/bundled/ibZ")

local module = require("@luauforge/bundled/ibx")

local function SduiOpenRobloxPlusSheetAction(p2, p3, p4)
	module.navigateDown({ name = appPage.Blackbird }, p4.dependencies.dispatch)
end

return SduiOpenRobloxPlusSheetAction

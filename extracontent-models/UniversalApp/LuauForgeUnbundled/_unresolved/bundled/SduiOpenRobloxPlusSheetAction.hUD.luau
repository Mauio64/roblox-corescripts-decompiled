local appPage = require("@luauforge/bundled/hRP").AppPage
require("@luauforge/bundled/hSE")

local module = require("@luauforge/bundled/hSc")

local function SduiOpenRobloxPlusSheetAction(p2, p3, p4)
	module.navigateDown({ name = appPage.Blackbird }, p4.dependencies.dispatch)
end

return SduiOpenRobloxPlusSheetAction

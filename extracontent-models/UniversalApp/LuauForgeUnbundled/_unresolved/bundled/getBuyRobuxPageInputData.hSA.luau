local appPage = require("@luauforge/bundled/hRP").AppPage
local getSduiApiStore = require("@luauforge/bundled/hRY").getSduiApiStore

local module = require("@luauforge/bundled/hSj")

local function getBuyRobuxPageInputData()
	return getSduiApiStore().getInputData(appPage.BuyRobux, module.PageEntryIdentifier)
end

return getBuyRobuxPageInputData

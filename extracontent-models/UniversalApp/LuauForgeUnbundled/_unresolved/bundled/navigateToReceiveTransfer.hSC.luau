local appPage = require("@luauforge/bundled/hRP").AppPage

local module = require("@luauforge/bundled/hSc")

local function navigateToReceiveTransfer(p2, p3)
	local v5 = {
		name = appPage.TransferRobuxFlow,
		extraProps = { direction = "receive", transferId = `RXT-{p2}` }
	}

	module.navigateDown(v5, p3)
end

return navigateToReceiveTransfer

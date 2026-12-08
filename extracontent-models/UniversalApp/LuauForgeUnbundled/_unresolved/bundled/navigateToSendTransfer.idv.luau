local module = require("@luauforge/bundled/icE")
local module2 = require("@luauforge/bundled/ibL")

local appPage = require("@luauforge/bundled/ibk").AppPage

local module3 = require("@luauforge/bundled/ibx")
local module4 = require("@luauforge/bundled/idl")

local function navigateToSendTransfer(p2, p3)
	local v5 = {
		name = appPage.TransferRobuxFlow,
		extraProps = {
			direction = "send",
			recipientUserId = p2,
			transferOrigination = module4.TransferOrigination
		}
	}

	if module then
		module2.trackCounter("SendTransferDeepLink")
	end

	module3.navigateDown(v5, p3)
end

return navigateToSendTransfer

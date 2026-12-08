local RequestType = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/PurchasePrompt/Enums/RequestType")

function LUAUWEAVE_MODULE_GLOBALS_bon_isMultiItemPurchase(p2): boolean
	return p2 == RequestType.Look
end

return LUAUWEAVE_MODULE_GLOBALS_bon_isMultiItemPurchase

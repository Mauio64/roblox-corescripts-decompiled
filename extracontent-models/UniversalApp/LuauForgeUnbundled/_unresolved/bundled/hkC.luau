local module = require("@luauforge/bundled/hkD")

local module2 = require("@luauforge/bundled/hkN")
local module3 = require("@luauforge/bundled/hkR")

return {
	Constants = require("@luauforge/bundled/hkW"),
	Components = {
		PhotoboothMomentsButton = module,
		PhotoboothMomentsFullViewButton = module2,
		PhotoboothMomentsPage = module3
	},
	Stores = { GetPhotoboothMomentsStore = require("@luauforge/bundled/hld") },
	Utils = {
		buildAvatarMomentLookRequest = require("@luauforge/bundled/hlt"),
		playPhotoboothMomentsR6Wave = require("@luauforge/bundled/hlu")
	}
}

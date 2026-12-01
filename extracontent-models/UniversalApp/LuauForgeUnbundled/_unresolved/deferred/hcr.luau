local module = require("@luauforge/deferred/hcs")

local module2 = require("@luauforge/deferred/hcC")
local module3 = require("@luauforge/deferred/hcG")

return {
	Constants = require("@luauforge/deferred/hcL"),
	Components = {
		PhotoboothMomentsButton = module,
		PhotoboothMomentsFullViewButton = module2,
		PhotoboothMomentsPage = module3
	},
	Stores = { GetPhotoboothMomentsStore = require("@luauforge/deferred/hcS") },
	Utils = {
		buildAvatarMomentLookRequest = require("@luauforge/deferred/hdi"),
		playPhotoboothMomentsR6Wave = require("@luauforge/deferred/hdj")
	}
}

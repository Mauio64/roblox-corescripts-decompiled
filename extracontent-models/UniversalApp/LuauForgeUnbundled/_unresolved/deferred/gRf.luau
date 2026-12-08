require("@luauforge/deferred/gQN")

local module = require("@luauforge/deferred/gQQ")

local module2 = require("@luauforge/deferred/gRg")

require("@luauforge/deferred/gQU")

local function AppealsProcess(p2)
	return module.createElement(module2, {
		moderationDetail = p2.moderationDetail,
		layoutOrder = p2.layoutOrder
	})
end

return {
	getIsVisible = function(p2)
		return p2.showAppealsProcessLink
	end,
	renderComponent = module.memo(AppealsProcess)
}

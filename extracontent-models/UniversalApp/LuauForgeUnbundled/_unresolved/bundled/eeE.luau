local CorePackages = game:GetService("CorePackages")

local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)

local module = require("@luauforge/bundled/eeF")
local module2 = require("@luauforge/bundled/eeG")
local module3 = require("@luauforge/bundled/eeH")
local module4 = require("@luauforge/bundled/eeI")

return Rodux.createReducer({ OrderedList = {}, RemovedList = {} }, {
	[module.name] = function(p2, p3)
		return Cryo.Dictionary.join(p2, { OrderedList = p3.currentSort })
	end,
	[module2.name] = function(p2, p3)
		return Cryo.Dictionary.join(p2, { OrderedList = {}, RemovedList = {} })
	end,
	[module3.name] = function(p2, p3)
		local removedList = p2.RemovedList or {}
		return Cryo.Dictionary.join(p2, {
			RemovedList = Cryo.Dictionary.join(removedList, {
				[p3.removedAssetId] = p3.removedAssetTypeId
			})
		})
	end,
	[module4.name] = function(p2, p3)
		return Cryo.Dictionary.join(p2, { RemovedList = {} })
	end
})

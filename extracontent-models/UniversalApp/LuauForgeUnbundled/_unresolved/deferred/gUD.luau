local CorePackages = game:GetService("CorePackages")

local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local module = require("@luauforge/bundled/dGO")
local Promise = require(CorePackages.Packages.Promise)

local module2 = require("@luauforge/bundled/dYw")
local module3 = require("@luauforge/bundled/dMl")
local module4 = require("@luauforge/bundled/dGD")

local module5 = require("@luauforge/bundled/fLQ")
local v5

if require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXRefetchInventoryOnUpdate then
	v5 = require("@luauforge/bundled/gUE")
else
	v5 = require("@luauforge/bundled/dYM")
end

require("@luauforge/bundled/BF")
require("@luauforge/bundled/dSj")

local v6 = {
	toastMessage = "Feature.Avatar.Message.FailedDeleteCostume",
	isLocalized = false,
	toastType = module4.InformationMessage
}

local function keyMapper(p2)
	return module2.DeleteOutfitsKey .. p2
end

return function(p2)
	module.isType(p2, "string", "DeleteOutfit thunk expects id to be a string")

	return function(p3, p4)
		local avatarEditorService = p4.avatarEditorService
		return performFetch.Single(module2.DeleteOutfitsKey .. p2, function(object)
			return Promise.new(function(callback, callback2)
				if module5.doAESCallAndAwaitResult(
					avatarEditorService,
					avatarEditorService.NoPromptDeleteOutfit,
					avatarEditorService.PromptDeleteOutfitCompleted,
					p2
				) == Enum.AvatarPromptResult.Success then
					object:dispatch(v5(p2))
					callback()
				else
					object:dispatch(module3(v6))
					callback2()
				end
			end)
		end)(p3)
	end
end

local fFlagAXOutfitPageRevamp = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXOutfitPageRevamp

local module = require("@luauforge/deferred/gSs")

local module2 = require("@luauforge/deferred/hab")

local module3 = require("@luauforge/deferred/hag")
local module4 = require("@luauforge/deferred/hao")

if fFlagAXOutfitPageRevamp then
	return module2(module(module4))
end

return module2(module3)

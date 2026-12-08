local CorePackages = game:GetService("CorePackages")
local RoactRodux = require(CorePackages.Packages.RoactRodux)

local module = require("@luauforge/deferred/fMC")
local module2 = require("@luauforge/deferred/fMD")
local module3 = require("@luauforge/deferred/fME")

local fFlagSignalsNavP3aWrapAppPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3aWrapAppPage

local connect = RoactRodux.connect

if fFlagSignalsNavP3aWrapAppPage then
	module = nil
end

return (connect(module, module2)(module3))

local CorePackages = game:GetService("CorePackages")
local RoactRodux = require(CorePackages.Packages.RoactRodux)

local module = require("@luauforge/deferred/fFB")
local module2 = require("@luauforge/deferred/fFC")
local module3 = require("@luauforge/deferred/fFD")

local fFlagSignalsNavP3aWrapAppPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3aWrapAppPage

local connect = RoactRodux.connect

if fFlagSignalsNavP3aWrapAppPage then
	module = nil
end

return (connect(module, module2)(module3))

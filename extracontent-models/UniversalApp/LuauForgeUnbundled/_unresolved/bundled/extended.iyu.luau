local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local module = require("@luauforge/bundled/iyv")
local module2 = require("@luauforge/bundled/izn")
local module3 = require("@luauforge/bundled/izo")

local module4 = require("@luauforge/bundled/izB")
local module5 = require("@luauforge/bundled/ezv")
local module6 = require("@luauforge/bundled/izC")

local defineFastInt = game:DefineFastInt("EnableSentryUADebugRolloutPercentage", 0)
local v5 = math.random(1, 100) <= math.clamp(defineFastInt, 0, 100)

local extended = Roact.Component:extend("MutedErrorReporter")

function extended:init()
	local appName = self.props.appName

	local v6 = if module6() then module4 else nil
	local v7 = if v5 then module3 else nil
	self.errorReporter = module.new(module5.ReportMutedError, nil, v6, module2.DEBUG, v7)

	self.errorReporter:setCurrentApp(appName)
end

function extended.render(p2): nil
	return nil
end

return extended

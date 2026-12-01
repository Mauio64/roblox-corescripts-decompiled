local module = require("@luauforge/bundled/ijy")
local module2 = require("@luauforge/bundled/ijz")
require("@luauforge/bundled/ijK")
require("@luauforge/bundled/ijJ")

local module3 = require("@luauforge/bundled/ikd")
local module4 = require("@luauforge/bundled/ikg")
require("@luauforge/bundled/ijO")

local defineFastInt = game:DefineFastInt("InAppBugReporterMinCommentLength", 15)

local function BugReporterModalContainer(p2)
	local v5 = module4(module.assign(p2, { minCommentLength = defineFastInt }))

	return module2.createElement(module3, v5)
end

return BugReporterModalContainer

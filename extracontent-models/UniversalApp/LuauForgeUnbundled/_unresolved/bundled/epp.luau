local CorePackages = game:GetService("CorePackages")

local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local module = require("@luauforge/bundled/epq")
local module2 = require("@luauforge/bundled/epr")

if require("@luauforge/bundled/eps")() then
	return function(p2)
		return module2({ localizedText = p2.Text })(function(p3)
			return Roact.createElement("TextButton", Cryo.Dictionary.join(p2, {
				Text = p3.localizedText
			}))
		end)
	end
end

return module.connect({ "Text" })("TextButton")

local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hea")
local module2 = require("@luauforge/bundled/hfd")

local function CreateFolderDialogContainer()
	local v5 = module2()
	return React.createElement(module, v5)
end

return CreateFolderDialogContainer

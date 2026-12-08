local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/huq")

local module2 = require("@luauforge/bundled/hsr")

local function AvatarOutfitSwitcherFrame(p2)
	local v5 = module(p2)
	return React.createElement(module2, v5)
end

return AvatarOutfitSwitcherFrame

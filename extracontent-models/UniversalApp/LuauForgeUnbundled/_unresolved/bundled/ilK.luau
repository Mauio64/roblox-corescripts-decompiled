local module = require("@luauforge/bundled/ilI")

local module2 = require("@luauforge/bundled/ilL")
local module3 = require("@luauforge/bundled/ime")

local module4 = require("@luauforge/bundled/imt")
local module5 = require("@luauforge/bundled/imv")
local function SupportRegionAvatarOverlayContainer()
	local v5 = module3()

	module5({
		showLeftChevron = v5.showLeftChevron,
		isSwitchingOutfit = v5.isSwitchingOutfit,
		onLeftChevronActivated = v5.onLeftChevronActivated,
		onRightChevronActivated = v5.onRightChevronActivated
	})

	module4()

	return module.createElement(module2, v5)
end

return module.memo(SupportRegionAvatarOverlayContainer)

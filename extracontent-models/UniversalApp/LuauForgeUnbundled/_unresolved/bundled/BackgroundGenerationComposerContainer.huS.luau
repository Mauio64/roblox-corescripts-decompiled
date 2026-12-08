local module = require("@luauforge/bundled/huL")

local module2 = require("@luauforge/bundled/huT")
local module3 = require("@luauforge/bundled/huV")
local module4 = require("@luauforge/bundled/huX")

local function BackgroundGenerationComposerContentContainer(p2)
	local v5 = module3(p2)
	return module.createElement(module2, v5)
end

local function BackgroundGenerationComposerContainer(p2)
	return module.createElement(module4, nil, {
		Content = module.createElement(BackgroundGenerationComposerContentContainer, p2)
	})
end

return BackgroundGenerationComposerContainer

local module = require("@luauforge/bundled/gzW")
local module2 = require("@luauforge/bundled/gzX")

local module3 = require("@luauforge/bundled/gzV")
local module4 = require("@luauforge/bundled/gDP")

local config = module2.LinkCandidate.Config

local function showLinkedToast(data)
	local provider = config.getProvider(data.provider)
	data.showToast({
		toastMessage = module4.resolve(data.format, config.copyKeys.linkedToast, {
			provider = provider.displayName
		}),
		isLocalized = true,
		slideIn = true,
		toastIcon = provider.texture,
		toastIconColorStyle = provider.texture and {
			Color = Color3.new(1, 1, 1),
			Transparency = 0
		} or nil
	})

	module3.new({
		provider = data.provider,
		entryContext = module.EventStreamConstants.Context.SsoAccountLink
	}).linkedToastShown()
end

return showLinkedToast

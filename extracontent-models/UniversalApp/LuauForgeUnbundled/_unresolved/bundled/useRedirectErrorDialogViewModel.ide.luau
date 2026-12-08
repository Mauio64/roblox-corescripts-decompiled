local useLocalization = require("@luauforge/bundled/ibR").Hooks.useLocalization

require("@luauforge/bundled/icw")
local module = require("@luauforge/bundled/ibW")

local function useRedirectErrorDialogViewModel(p2)
	local v5 = useLocalization({
		title = "Feature.Premium.Message.SomethingWentWrong",
		body = "Feature.Premium.Message.PleaseTryAgain"
	})

	local v6 = module(p2.onClose)

	return {
		title = v5.title,
		body = v5.body,
		onClose = p2.onClose,
		focusRef = v6,
		testId = "redirect-error-dialog"
	}
end

return useRedirectErrorDialogViewModel

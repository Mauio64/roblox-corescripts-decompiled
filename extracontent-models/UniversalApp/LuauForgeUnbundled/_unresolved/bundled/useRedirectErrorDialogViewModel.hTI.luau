local useLocalization = require("@luauforge/bundled/hSw").Hooks.useLocalization

require("@luauforge/bundled/hTb")
local useChatOverflowMenuViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Components/ChatChannels/useChatOverflowMenuViewModel")

local function useRedirectErrorDialogViewModel(p2)
	local v5 = useLocalization({
		title = "Feature.Premium.Message.SomethingWentWrong",
		body = "Feature.Premium.Message.PleaseTryAgain"
	})

	local v6 = useChatOverflowMenuViewModel(p2.onClose)

	return {
		title = v5.title,
		body = v5.body,
		onClose = p2.onClose,
		focusRef = v6,
		testId = "redirect-error-dialog"
	}
end

return useRedirectErrorDialogViewModel

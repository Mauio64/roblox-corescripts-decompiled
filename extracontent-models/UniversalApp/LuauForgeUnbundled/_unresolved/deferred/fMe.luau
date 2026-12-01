local module = require("@luauforge/bundled/dXd")
local module2 = require("@luauforge/bundled/dYv")
local module3 = require("@luauforge/bundled/epE")
local module4 = require("@luauforge/bundled/fLU")
local module5 = require("@luauforge/bundled/epD")

local editProfileImageAnalytics = require("@luauforge/deferred/fMf").EditProfileImageAnalytics

return function(data, callback)
	return function(object)
		object:dispatch(module3(module5.ConfirmationDialog, {
			title = data.title,
			body = data.body,
			confirmButtonText = data.confirm,
			cancelButtonText = data.cancel,
			disablePortal = false,
			onConfirm = function()
				object:dispatch(module2(module.AvatarType.R15))
				editProfileImageAnalytics.logR15UpgradePromptInteraction("confirm")
				callback()
				object:dispatch(module4())
			end,
			onCancel = function()
				editProfileImageAnalytics.logR15UpgradePromptInteraction("cancel")
				object:dispatch(module4())
			end
		}))

		editProfileImageAnalytics.logR15UpgradePromptShown()
	end
end

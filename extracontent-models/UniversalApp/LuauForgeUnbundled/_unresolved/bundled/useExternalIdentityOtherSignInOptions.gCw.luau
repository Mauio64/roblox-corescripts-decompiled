local module = require("@luauforge/bundled/gwp")
local eventStreamConstants = require("@luauforge/bundled/gAj").EventStreamConstants
local dialogSize = require("@luauforge/bundled/gAm").Enums.DialogSize

local module2 = require("@luauforge/bundled/gAn")
require("@luauforge/bundled/gAo")

local function useExternalIdentityOtherSignInOptions(p2, p3)
	local module3 = require("@luauforge/bundled/gCx")
	local v5 = module.useContext(module2)
	local utils = v5.utils
	local loginFormV2Username = eventStreamConstants.Context.LoginFormV2Username
	local openSsoAccountLink = utils.openSsoAccountLink

	local v6 = {
		isUserAuthenticated = utils.isUserAuthenticated,
		getCapabilities = utils.getExternalIdentityCapabilities,
		authenticate = utils.authenticateWithExternalIdentity,
		onLinkCandidate = openSsoAccountLink and function(p4, p5)
			openSsoAccountLink(p4, p5, loginFormV2Username)
		end or nil,
		eventContext = loginFormV2Username,
		eventOrigin = v5.eventOrigin,
		modalField = eventStreamConstants.Field.LoginV2OtherSignInOptionsModal,
		dialogSize = 0
	}

	local v7 = if v5.isDialogLayoutForced then dialogSize.Medium else nil
	v6.dialogSize = v7
	return module3(p2, p3, v6)
end

return useExternalIdentityOtherSignInOptions

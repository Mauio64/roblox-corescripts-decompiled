local parent = script.Parent.Parent
local AppCommonLib = require(parent.AppCommonLib)
local Logging = AppCommonLib.Logging

local agreementTypes = {
	TermsOfService = true,
	PrivacyPolicy = true,
	RiderTerms = true,
	ChildrenPrivacyPolicy = true,
	LuobuThirdPartyDataUse = true,
	TransferPersonalInformationPolicy = true,
	OptionalPersonalInformationPolicy = true,
	ThirdPartyPersonalInformationPolicy = true,
	PersonalInformationPolicy = true,
	StudioTermsForVNGSKU = true
}

setmetatable(agreementTypes, {
	__index = function(_, p): boolean
		Logging.warn(string.format("Unknown User Agreement Type: %s", (tostring(p))))
		return false
	end
})

return {
	["agreementTypes"] = agreementTypes,
	CheckAgreementTypeExists = function(p)
		return agreementTypes[p]
	end
}

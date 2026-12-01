local module = require("@luauforge/deferred/esW")
local module2 = require("@luauforge/deferred/esX")

local module3 = require("@luauforge/deferred/esY")
local module4 = require("@luauforge/deferred/eta")
local module5 = require("@luauforge/deferred/etb")
local module6 = require("@luauforge/deferred/esI")
require("@luauforge/deferred/esJ")

local verifyErrorKind = module6.VerifyErrorKind

local v5 = {
	invalidEmailFormat = verifyErrorKind.NotSchoolEmail,
	invalidEmailAddress = verifyErrorKind.NotSchoolEmail,
	emailNotAllowed = verifyErrorKind.NotSchoolEmail,
	unsupportedCountry = verifyErrorKind.NotSchoolEmail,
	emailVerificationNotSupported = verifyErrorKind.NotSchoolEmail,
	emailAlreadyLinked = verifyErrorKind.AlreadyLinked
}

v5.schoolNotAvailable = verifyErrorKind.SchoolNotAvailable
v5.noSchoolsMatched = verifyErrorKind.NotSchoolEmail

local function submitSchoolEmail(p2, p3)
	local fetched = module.fetch({
		method = "POST",
		url = module3.email,
		analyticsKey = "school-verification.submit-email",
		body = { emailAddress = p2 },
		network = p3,
		decode = function(p4)
			return module5.decodeSchoolVerification(p4)
		end
	})

	return module.asPromise(fetched):catch(function(p4)
		return module2.reject(module4(p4, v5))
	end)
end

return submitSchoolEmail

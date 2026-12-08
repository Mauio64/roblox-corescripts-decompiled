local module = require("@luauforge/deferred/eCY")
local module2 = require("@luauforge/deferred/eCZ")

local module3 = require("@luauforge/deferred/eDa")
local module4 = require("@luauforge/deferred/eDc")
local module5 = require("@luauforge/deferred/eDd")
local module6 = require("@luauforge/deferred/eCK")
require("@luauforge/deferred/eCL")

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

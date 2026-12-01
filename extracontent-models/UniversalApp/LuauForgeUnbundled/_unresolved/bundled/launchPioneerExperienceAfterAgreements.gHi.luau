local getAppFeaturePolicies = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").getAppFeaturePolicies
local launchPioneerExperience = require("@luauforge/bundled/gqu").launchPioneerExperience

local function launchPioneerExperienceAfterAgreements(callback, p2, p3)
	local function launch()
		launchPioneerExperience()
	end

	if not getAppFeaturePolicies().getCheckUserAgreementsUpdatedOnLogin() then
		launchPioneerExperience()

		return
	end

	local fetchUpdatedUserAgreements = require("@luauforge/bundled/gBn").FetchUpdatedUserAgreements
	local module = require("@luauforge/bundled/epE")
	local module2 = require("@luauforge/bundled/epD")

	fetchUpdatedUserAgreements(p2, p3):andThen(function(list)
		if list and #list > 0 then
			callback(module(
				module2.UserAgreementsUpdatedPopup,
				{ agreements = list, agreementAccepted = launch },
				{ DisableBackButtonClose = true }
			))
		else
			launchPioneerExperience()
		end
	end, function()
		launchPioneerExperience()
	end)
end

return launchPioneerExperienceAfterAgreements

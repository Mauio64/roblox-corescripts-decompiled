local CorePackages = game:GetService("CorePackages")

local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local FFlagExperienceAgeRatingBadge = InExperienceTopBar.Flags.FFlagExperienceAgeRatingBadge

return {
	isEligible = function(flag: boolean?, flag2: boolean, flag3: boolean, flag4: boolean)
		local fFlagExperienceAgeRatingBadge = FFlagExperienceAgeRatingBadge

		if fFlagExperienceAgeRatingBadge then
			if flag == true then
				return flag2 and flag3 and not flag4
			end

			return false
		end

		return fFlagExperienceAgeRatingBadge
	end,
	keepOutAreaId = "experience-age-rating"
}

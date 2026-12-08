require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/t")

local interface = t.interface({
	displayName = t.optional(t.string),
	displayNameWithHeaderShort = t.optional(t.string),
	igrsRating = t.optional(t.string),
	igrsRatingDisplayMessage = t.optional(t.string),
	minimumAgeDisplay = t.optional(t.string)
})

return {
	ageRecommendationResponseValidator = t.interface({
		ageRecommendationDetails = t.interface({
			summary = t.interface({
				ageRecommendation = t.optional(interface)
			})
		})
	})
}

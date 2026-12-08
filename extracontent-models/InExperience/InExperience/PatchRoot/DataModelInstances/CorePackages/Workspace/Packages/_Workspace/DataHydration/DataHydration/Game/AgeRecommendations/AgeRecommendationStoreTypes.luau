local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)
local t = require(parent.t)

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
			summary = t.interface({ ageRecommendation = t.optional(interface) })
		})
	})
}

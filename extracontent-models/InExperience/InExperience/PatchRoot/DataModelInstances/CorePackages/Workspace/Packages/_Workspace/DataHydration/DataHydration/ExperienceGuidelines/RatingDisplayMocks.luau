local parent = script:FindFirstAncestor("DataHydration").Parent

local HttpService = game:GetService("HttpService")

local HttpClient = require(parent.HttpClient)

require(script.Parent.ExperienceGuidelinesStoreTypes)

local function bodyOf(p) -- 1 equivalent call inferred from this helper
	local body = p.body
	assert(typeof(body) == "string", "rating display mock expects a JSON string body")
	return body
end

return {
	PEGI_7 = {
		sourceType = "RATING_SOURCE_TYPE_RA",
		source = "PEGI",
		rating = "PEGI 7",
		fullIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 64,
			heightPx = 78,
			aspectRatio = 0.82,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		minimizedIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 24,
			heightPx = 29,
			aspectRatio = 0.82,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		localizedDescriptorStrings = { "Mild Violence" },
		iarc = {
			raid = 2,
			ageId = 7,
			productId = "0-00000000",
			interactiveElementsStrings = { "In-Game Purchases" }
		}
	},
	CONTENT_MATURITY_MODERATE = {
		sourceType = "RATING_SOURCE_TYPE_CONTENT_MATURITY",
		source = "Roblox",
		rating = "Moderate",
		fullIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 64,
			heightPx = 64,
			aspectRatio = 1,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		minimizedIconVariant = {
			contentId = "rbxassetid://0",
			widthPx = 24,
			heightPx = 24,
			aspectRatio = 1,
			contentSource = "CONTENT_SOURCE_ASSETS_REGISTRY"
		},
		localizedDescriptorStrings = { "Moderate Violence" },
		contentMaturity = { creatorOverrides = "" }
	},
	createRatingDisplayMockNetwork = function(p)
		local function ratingFor(universeId: number) -- 1 equivalent call inferred from this helper
			local v = p[universeId]

			if v == nil then
				return nil
			end

			local clone = table.clone(v)
			clone.universeId = universeId
			return clone
		end

		return HttpClient.createMockNetwork({
			routes = {
				{
					pattern = "/v2beta1/batch-rating-display",
					respond = function(p2)
						local body = bodyOf(p2) -- inferred equivalent call
						local displayRating = {}

						for _, universeId in HttpService:JSONDecode(body).universeIds do
							local clone = ratingFor(universeId) -- inferred equivalent call

							if clone then
								table.insert(displayRating, clone)
							end
						end

						return { displayRating = displayRating }
					end
				}
			}
		})
	end
}

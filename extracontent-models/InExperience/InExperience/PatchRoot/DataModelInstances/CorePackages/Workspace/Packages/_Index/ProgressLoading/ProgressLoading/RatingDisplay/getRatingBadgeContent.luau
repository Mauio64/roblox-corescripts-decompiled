local parent = script:FindFirstAncestor("ProgressLoading").Parent

require(parent.DataHydration.ExperienceGuidelines)

require(script.Parent.RatingBadgeView)

local function toIcon(fullIconVariant)
	local contentId

	if type(fullIconVariant) == "table" then
		contentId = fullIconVariant.contentId
	end

	local aspectRatio

	if type(fullIconVariant) == "table" then
		aspectRatio = fullIconVariant.aspectRatio
	end

	if type(contentId) == "string" and contentId ~= "" and type(aspectRatio) == "number" and aspectRatio > 0 then
		return { image = contentId, aspectRatio = aspectRatio }
	end

	return nil
end

local function appendStrings(list, items)
	if type(items) ~= "table" then
		return
	end

	for _, item in items do
		if type(item) == "string" and item ~= "" then
			table.insert(list, item)
		end
	end
end

local function getRatingBadgeContent(data, p: string)
	local rating

	if data then
		rating = data.rating
	end

	if not data or type(rating) ~= "string" or rating == "" then
		return nil
	end

	local v = {}
	appendStrings(v, data.localizedDescriptorStrings)
	local iarc = data.iarc
	local v2

	if type(iarc) == "table" then
		v2 = iarc.interactiveElementsStrings
	end

	appendStrings(v, v2)
	local description

	if #v > 0 then
		description = table.concat(v, p)
	end

	return { title = rating, description = description, icon = toIcon(data.fullIconVariant) }
end

return getRatingBadgeContent

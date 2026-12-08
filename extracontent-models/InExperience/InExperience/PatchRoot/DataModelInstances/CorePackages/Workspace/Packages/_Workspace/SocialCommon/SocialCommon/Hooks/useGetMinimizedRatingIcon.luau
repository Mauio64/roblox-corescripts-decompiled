local useGetRatingDisplayByUniverseId = require(script.Parent.useGetRatingDisplayByUniverseId)

local function useGetMinimizedRatingIcon(p)
	if p == "" then
		p = nil
	end

	local v = useGetRatingDisplayByUniverseId(p)
	local minimizedIconVariant

	if type(v) == "table" then
		minimizedIconVariant = v.minimizedIconVariant
	end

	local contentId

	if type(minimizedIconVariant) == "table" then
		contentId = minimizedIconVariant.contentId
	end

	local aspectRatio

	if type(minimizedIconVariant) == "table" then
		aspectRatio = minimizedIconVariant.aspectRatio
	end

	if type(contentId) == "string" and contentId ~= "" and type(aspectRatio) == "number" and aspectRatio > 0 then
		return contentId, aspectRatio
	end

	return nil, nil
end

return useGetMinimizedRatingIcon

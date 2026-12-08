local useGetRatingDisplayByUniverseId = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCommon/SocialCommon/Hooks/useGetRatingDisplayByUniverseId")

local function useGetMinimizedRatingIcon(p2)
	if p2 == "" then
		p2 = nil
	end

	local v6 = useGetRatingDisplayByUniverseId(p2)

	local minimizedIconVariant = if type(v6) == "table" then v6.minimizedIconVariant else nil
	local contentId = if type(minimizedIconVariant) == "table" then minimizedIconVariant.contentId else nil
	local aspectRatio = if type(minimizedIconVariant) == "table" then minimizedIconVariant.aspectRatio else nil

	if
		type(contentId) == "string"
		and contentId ~= ""
		and type(aspectRatio) == "number"
		and aspectRatio > 0
	then
		return contentId, aspectRatio
	end

	return nil, nil
end

return useGetMinimizedRatingIcon

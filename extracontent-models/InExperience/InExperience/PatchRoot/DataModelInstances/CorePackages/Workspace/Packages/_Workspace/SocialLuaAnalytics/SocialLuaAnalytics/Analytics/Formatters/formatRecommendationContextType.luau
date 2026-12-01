local parent = script.Parent.Parent.Parent
local Enums = require(parent.Analytics.Enums)
local RecommendationContextTypes = Enums.RecommendationContextTypes

return function(value)
	if value == nil then
		return nil
	end

	if type(value) ~= "string" then
		value = value.rawValue()
	end

	local recommendationContextType = RecommendationContextTypes[value]

	if recommendationContextType then
		return (recommendationContextType.rawValue())
	end

	return nil
end

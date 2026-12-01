local parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent

local AvatarExperienceAnalytics = require(parent.AvatarExperienceAnalytics)
local UnifiedEventLogConstants = AvatarExperienceAnalytics.UnifiedEventLogConstants

local function numberAttribute(item, p: string) -- 6 equivalent calls inferred from this helper
	local v = item[UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. p]
	return if type(v) == "number" then v else nil
end

local function getDeselectedItemPosition(items, p: string, p2)
	local ATTRIBUTE_PREFIX = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
	local v = ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_ID
	local v2 = ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_TYPE

	for _, item in items do
		if tostring(item[v]) == tostring(p) and tostring(item[v2]) == tostring(p2) then
			return {
				gridPositionRow = numberAttribute(item, UnifiedEventLogConstants.FIELD_GRID_POSITION_ROW), -- inferred equivalent call
				gridPositionColumn = numberAttribute(item, UnifiedEventLogConstants.FIELD_GRID_POSITION_COLUMN), -- inferred equivalent call
				elementSizeHeight = numberAttribute(item, UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_HEIGHT), -- inferred equivalent call
				elementSizeWidth = numberAttribute(item, UnifiedEventLogConstants.FIELD_ELEMENT_SIZE_WIDTH), -- inferred equivalent call
				screenSizeHeight = numberAttribute(item, UnifiedEventLogConstants.FIELD_SCREEN_SIZE_HEIGHT), -- inferred equivalent call
				screenSizeWidth = numberAttribute(item, UnifiedEventLogConstants.FIELD_SCREEN_SIZE_WIDTH) -- inferred equivalent call
			}
		end
	end

	return {}
end

return getDeselectedItemPosition

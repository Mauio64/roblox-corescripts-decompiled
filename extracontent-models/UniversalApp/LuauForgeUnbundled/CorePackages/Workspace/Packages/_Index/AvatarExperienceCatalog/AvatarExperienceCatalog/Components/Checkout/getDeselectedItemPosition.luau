local unifiedEventLogConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceCatalog/AvatarExperienceAnalytics").UnifiedEventLogConstants

local function numberAttribute(p2, p3)
	local v5 = p2[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. p3]

	if type(v5) == "number" then
		return v5
	end

	return nil
end

local function getDeselectedItemPosition(items, p2, p3)
	local ATTRIBUTE_PREFIX = unifiedEventLogConstants.ATTRIBUTE_PREFIX
	local v5 = ATTRIBUTE_PREFIX .. unifiedEventLogConstants.FIELD_ITEM_ID
	local v6 = ATTRIBUTE_PREFIX .. unifiedEventLogConstants.FIELD_ITEM_TYPE

	for k, item in items do
		if tostring(item[v5]) == tostring(p2) and tostring(item[v6]) == tostring(p3) then
			local FIELD_GRID_POSITION_ROW = unifiedEventLogConstants.FIELD_GRID_POSITION_ROW
			local v7 = item[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_GRID_POSITION_ROW]

			if type(v7) ~= "number" then
				v7 = nil
			end

			local FIELD_GRID_POSITION_COLUMN = unifiedEventLogConstants.FIELD_GRID_POSITION_COLUMN
			local v8 = item[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_GRID_POSITION_COLUMN]

			if type(v8) ~= "number" then
				v8 = nil
			end

			local FIELD_ELEMENT_SIZE_HEIGHT = unifiedEventLogConstants.FIELD_ELEMENT_SIZE_HEIGHT
			local v9 = item[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_ELEMENT_SIZE_HEIGHT]

			if type(v9) ~= "number" then
				v9 = nil
			end

			local FIELD_ELEMENT_SIZE_WIDTH = unifiedEventLogConstants.FIELD_ELEMENT_SIZE_WIDTH
			local v10 = item[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_ELEMENT_SIZE_WIDTH]

			if type(v10) ~= "number" then
				v10 = nil
			end

			local FIELD_SCREEN_SIZE_HEIGHT = unifiedEventLogConstants.FIELD_SCREEN_SIZE_HEIGHT
			local v11 = item[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_SCREEN_SIZE_HEIGHT]

			if type(v11) ~= "number" then
				v11 = nil
			end

			local FIELD_SCREEN_SIZE_WIDTH = unifiedEventLogConstants.FIELD_SCREEN_SIZE_WIDTH
			local v12 = item[unifiedEventLogConstants.ATTRIBUTE_PREFIX .. FIELD_SCREEN_SIZE_WIDTH]

			if type(v12) ~= "number" then
				v12 = nil
			end

			return {
				gridPositionRow = v7,
				gridPositionColumn = v8,
				elementSizeHeight = v9,
				elementSizeWidth = v10,
				screenSizeHeight = v11,
				screenSizeWidth = v12
			}
		end
	end

	return {}
end

return getDeselectedItemPosition

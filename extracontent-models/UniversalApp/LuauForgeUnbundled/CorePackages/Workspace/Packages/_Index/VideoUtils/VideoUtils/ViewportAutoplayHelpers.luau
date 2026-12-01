local ViewportAutoplayRowSpanAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayRowSpanAttribute")
local ViewportAutoplayCellVerticalPaddingAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayCellVerticalPaddingAttribute")
local ViewportAutoplayAlignmentTypeAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayAlignmentTypeAttribute")
local ViewportAutoplayColSpanAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayColSpanAttribute")

local ViewportAutoplayCellHorizontalPaddingAttribute = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayCellHorizontalPaddingAttribute")
local ViewportAutoplayGridCellTag = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ViewportAutoplayGridCellTag")
local ReadingOrderPosition = require("@game/CorePackages/Workspace/Packages/_Index/VideoUtils/VideoUtils/ReadingOrderPosition")
local alignmentType = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/DiscoveryTypes").GameCollectionItemTypes.AlignmentType

local fFlagLuaAppSduiSearchResultsVideoPreview = require("@game/CorePackages/Workspace/Packages/_Workspace/VideoUtils/SharedFlags").FFlagLuaAppSduiSearchResultsVideoPreview

local v5 = {
	getTileRowSpan = function(instance)
		local attribute = instance:GetAttribute(ViewportAutoplayRowSpanAttribute)

		if typeof(attribute) == "number" and attribute > 0 then
			return (math.floor(attribute))
		end

		return 1
	end,
	resolveOneByOneHeight = function(instance, p2)
		local attribute = instance:GetAttribute(ViewportAutoplayCellVerticalPaddingAttribute)

		if typeof(attribute) == "number" and not (p2 < 2) then
			return (instance.AbsoluteSize.Y - attribute * (p2 - 1)) / p2
		end

		return nil
	end,
	isTilePinnedLeft = function(instance): nil | boolean
		local attribute = instance:GetAttribute(ViewportAutoplayAlignmentTypeAttribute)

		if attribute == alignmentType.LeftPin then
			return true
		end

		if attribute == alignmentType.RightPin then
			return false
		end

		return nil
	end,
	getReadingOrderPositions = function(p2, p3, p4, p5, p6)
		local y = p2.AbsolutePosition.Y
		local y2 = p2.AbsoluteSize.Y

		if p5 <= 1 or p6 == nil then
			return { if fFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPosition.get(y, p3, y2, p4) else y + p3 / p4 * y2 }
		else
			local v6 = (y2 - p6) / (p5 - 1)
			local v7

			if fFlagLuaAppSduiSearchResultsVideoPreview then
				v7 = ReadingOrderPosition.getOffset(p3, p6, p4)
			else
				v7 = p3 / p4 * p6
			end

			local result = table.create(p5)

			for i = 0, p5 - 1 do
				result[i + 1] = y + i * v6 + v7
			end

			return result
		end
	end,
	findGridCell = function(guiObject, p2)
		while guiObject and guiObject ~= p2 do
			if guiObject:IsA("GuiObject") and guiObject:HasTag(ViewportAutoplayGridCellTag) then
				return guiObject
			end

			guiObject = guiObject.Parent
		end

		return nil
	end,
	getTopRowReadingOrderPositions = function(instance, p2)
		local attribute = instance:GetAttribute(ViewportAutoplayColSpanAttribute)
		local attribute2 = instance:GetAttribute(ViewportAutoplayCellHorizontalPaddingAttribute)

		if typeof(attribute) ~= "number" or attribute < 2 or typeof(attribute2) ~= "number" then
			return nil
		end

		local v6 = math.floor(attribute)
		local y = instance.AbsoluteSize.Y
		local v7 = instance.AbsoluteSize.X + attribute2
		local y2 = instance.AbsolutePosition.Y
		local result = table.create(v6)

		for i = 0, v6 - 1 do
			local v8 = instance.AbsolutePosition.X + i * v7
			result[i + 1] = {
				absoluteX = v8,
				readingOrderPosition = ReadingOrderPosition.get(y2, v8, y, p2)
			}
		end

		return result
	end
}

function v5.computeRowAnchorOverrides(items, p2)
	local rowAnchorOverrides = {}

	for k, item in items do
		if v5.getTileRowSpan(item) ~= 2 then
			continue
		end

		local tilePinnedLeft = v5.isTilePinnedLeft(item)

		if tilePinnedLeft == nil then
			continue
		end

		local oneByOneHeight = v5.resolveOneByOneHeight(item, 2)

		if oneByOneHeight == nil then
			continue
		end

		local v6 = item.AbsoluteSize.Y - oneByOneHeight
		local y = item.AbsolutePosition.Y
		local v7 = y + item.AbsoluteSize.Y
		local v8 = (y + v7) / 2
		local v9 = if tilePinnedLeft then y else v8

		if tilePinnedLeft then
			v7 = v8
		end

		if not tilePinnedLeft then
			y += v6
		end

		local v11 = {
			instance = item,
			absoluteX = item.AbsolutePosition.X,
			rowTop = y,
			naturalOffset = 0
		}

		local v12 = if fFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPosition.getOffset(
			item.AbsolutePosition.X,
			oneByOneHeight,
			p2
		) else item.AbsolutePosition.X / p2 * oneByOneHeight
		v11.naturalOffset = v12
		local v10 = { v11 }

		for k2, item2 in items do
			if not (item2 ~= item and v5.getTileRowSpan(item2) == 1) then
				continue
			end

			local v13 = item2.AbsolutePosition.Y + item2.AbsoluteSize.Y / 2

			if not (v9 <= v13 and v13 <= v7) then
				continue
			end

			local v14 = {
				instance = item2,
				absoluteX = item2.AbsolutePosition.X,
				rowTop = item2.AbsolutePosition.Y,
				naturalOffset = 0
			}

			local v15 = if fFlagLuaAppSduiSearchResultsVideoPreview then ReadingOrderPosition.getOffset(
				item2.AbsolutePosition.X,
				item2.AbsoluteSize.Y,
				p2
			) else item2.AbsolutePosition.X / p2 * item2.AbsoluteSize.Y
			v14.naturalOffset = v15
			table.insert(v10, v14)
		end

		table.sort(v10, function(a, b): boolean
			return a.absoluteX < b.absoluteX
		end)

		local count = #v10

		for k2, v13 in v10 do
			local v14 = if tilePinnedLeft then (k2 - 2) % count + 1 else k2 % count + 1
			rowAnchorOverrides[v13.instance] = v13.rowTop + v10[v14].naturalOffset
		end
	end

	return rowAnchorOverrides
end

return v5

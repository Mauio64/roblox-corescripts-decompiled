local VideoUtils = script:FindFirstAncestor("VideoUtils")
local parent = VideoUtils.Parent

local ViewportAutoplayRowSpanAttribute = require(VideoUtils.ViewportAutoplayRowSpanAttribute)
local ViewportAutoplayCellVerticalPaddingAttribute = require(VideoUtils.ViewportAutoplayCellVerticalPaddingAttribute)
local ViewportAutoplayAlignmentTypeAttribute = require(VideoUtils.ViewportAutoplayAlignmentTypeAttribute)
local ViewportAutoplayColSpanAttribute = require(VideoUtils.ViewportAutoplayColSpanAttribute)

local ViewportAutoplayCellHorizontalPaddingAttribute = require(VideoUtils.ViewportAutoplayCellHorizontalPaddingAttribute)
local ViewportAutoplayGridCellTag = require(VideoUtils.ViewportAutoplayGridCellTag)
local ReadingOrderPosition = require(VideoUtils.ReadingOrderPosition)
local DiscoveryTypes = require(parent.DiscoveryTypes)
local AlignmentType = DiscoveryTypes.GameCollectionItemTypes.AlignmentType

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags.FFlagLuaAppSduiSearchResultsVideoPreview

local ViewportAutoplayHelpers = {
	getTileRowSpan = function(instance)
		local attribute = instance:GetAttribute(ViewportAutoplayRowSpanAttribute)

		if typeof(attribute) == "number" and attribute > 0 then
			return (math.floor(attribute))
		end

		return 1
	end,
	resolveOneByOneHeight = function(instance, p: number)
		local attribute = instance:GetAttribute(ViewportAutoplayCellVerticalPaddingAttribute)

		if typeof(attribute) == "number" and not (p < 2) then
			return (instance.AbsoluteSize.Y - attribute * (p - 1)) / p
		end

		return nil
	end,
	isTilePinnedLeft = function(instance): nil | boolean
		local attribute = instance:GetAttribute(ViewportAutoplayAlignmentTypeAttribute)

		if attribute == AlignmentType.LeftPin then
			return true
		end

		if attribute == AlignmentType.RightPin then
			return false
		end

		return nil
	end,
	getReadingOrderPositions = function(p, p2: number, p3: number, p4: number, p5: number?)
		local y = p.AbsolutePosition.Y
		local y2 = p.AbsoluteSize.Y

		if p4 <= 1 or p5 == nil then
			local v

			if FFlagLuaAppSduiSearchResultsVideoPreview then
				v = ReadingOrderPosition.get(y, p2, y2, p3)
			else
				v = y + p2 / p3 * y2
			end

			return { v }
		else
			local v = (y2 - p5) / (p4 - 1)
			local v2

			if FFlagLuaAppSduiSearchResultsVideoPreview then
				v2 = ReadingOrderPosition.getOffset(p2, p5, p3)
			else
				v2 = p2 / p3 * p5
			end

			local result = table.create(p4)

			for i = 0, p4 - 1 do
				result[i + 1] = y + i * v + v2
			end

			return result
		end
	end,
	findGridCell = function(guiObject, p)
		while guiObject and guiObject ~= p do
			if guiObject:IsA("GuiObject") and guiObject:HasTag(ViewportAutoplayGridCellTag) then
				return guiObject
			end

			guiObject = guiObject.Parent
		end

		return nil
	end,
	getTopRowReadingOrderPositions = function(instance, p: number)
		local attribute = instance:GetAttribute(ViewportAutoplayColSpanAttribute)
		local attribute2 = instance:GetAttribute(ViewportAutoplayCellHorizontalPaddingAttribute)

		if typeof(attribute) ~= "number" or attribute < 2 or typeof(attribute2) ~= "number" then
			return nil
		end

		local v = math.floor(attribute)
		local y = instance.AbsoluteSize.Y
		local v2 = instance.AbsoluteSize.X + attribute2
		local y2 = instance.AbsolutePosition.Y
		local result = table.create(v)

		for i = 0, v - 1 do
			local absoluteX = instance.AbsolutePosition.X + i * v2
			result[i + 1] = {
				absoluteX = absoluteX,
				readingOrderPosition = ReadingOrderPosition.get(y2, absoluteX, y, p)
			}
		end

		return result
	end
}

function ViewportAutoplayHelpers.computeRowAnchorOverrides(items, p: number)
	local rowAnchorOverrides = {}

	for _, item in items do
		if ViewportAutoplayHelpers.getTileRowSpan(item) ~= 2 then
			continue
		end

		local tilePinnedLeft = ViewportAutoplayHelpers.isTilePinnedLeft(item)

		if tilePinnedLeft == nil then
			continue
		end

		local oneByOneHeight = ViewportAutoplayHelpers.resolveOneByOneHeight(item, 2)

		if oneByOneHeight == nil then
			continue
		end

		local v = item.AbsoluteSize.Y - oneByOneHeight
		local y = item.AbsolutePosition.Y
		local v2 = y + item.AbsoluteSize.Y
		local midpoint = (y + v2) / 2
		local v3 = if tilePinnedLeft then y else midpoint

		if tilePinnedLeft then
			v2 = midpoint
		end

		if not tilePinnedLeft then
			y += v
		end

		local v4 = {
			instance = item,
			absoluteX = item.AbsolutePosition.X,
			rowTop = y,
			naturalOffset = 0
		}
		local naturalOffset

		if FFlagLuaAppSduiSearchResultsVideoPreview then
			naturalOffset = ReadingOrderPosition.getOffset(item.AbsolutePosition.X, oneByOneHeight, p)
		else
			naturalOffset = item.AbsolutePosition.X / p * oneByOneHeight
		end

		v4.naturalOffset = naturalOffset
		local v5 = { v4 }

		for _, item2 in items do
			if not (item2 ~= item and ViewportAutoplayHelpers.getTileRowSpan(item2) == 1) then
				continue
			end

			local v6 = item2.AbsolutePosition.Y + item2.AbsoluteSize.Y / 2

			if not (v3 <= v6 and v6 <= v2) then
				continue
			end

			local v7 = {
				instance = item2,
				absoluteX = item2.AbsolutePosition.X,
				rowTop = item2.AbsolutePosition.Y,
				naturalOffset = 0
			}
			local naturalOffset2

			if FFlagLuaAppSduiSearchResultsVideoPreview then
				naturalOffset2 = ReadingOrderPosition.getOffset(item2.AbsolutePosition.X, item2.AbsoluteSize.Y, p)
			else
				naturalOffset2 = item2.AbsolutePosition.X / p * item2.AbsoluteSize.Y
			end

			v7.naturalOffset = naturalOffset2
			table.insert(v5, v7)
		end

		table.sort(v5, function(a, b): boolean
			return a.absoluteX < b.absoluteX
		end)

		local count = #v5

		for k, v6 in v5 do
			local v7

			if tilePinnedLeft then
				v7 = (k - 2) % count + 1
			else
				v7 = k % count + 1
			end

			rowAnchorOverrides[v6.instance] = v6.rowTop + v5[v7].naturalOffset
		end
	end

	return rowAnchorOverrides
end

return ViewportAutoplayHelpers

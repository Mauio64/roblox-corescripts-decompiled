local CollectionService = game:GetService("CollectionService")

local parent = script:FindFirstAncestor("SearchResults").Parent

local VideoUtils = require(parent.VideoUtils)
local ReadingOrderPosition = VideoUtils.ReadingOrderPosition
local ViewportAutoplayAnchorTileTag = VideoUtils.ViewportAutoplayAnchorTileTag

local SharedFlags = require(parent.SharedFlags)
local FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = SharedFlags.FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx

local v = game:DefineFastInt("LuaAppVideoAutoplayWinnerLineTieMarginTenthsPx", 5) / 10

local function getFirstTwoAnchors(scrollingFrame, p: number)
	local v2 = nil
	local v3 = nil
	local v4 = nil
	local v5 = nil

	for _, guiObject in CollectionService:GetTagged(ViewportAutoplayAnchorTileTag) do
		if not (guiObject:IsA("GuiObject") and guiObject:IsDescendantOf(scrollingFrame)) then
			continue
		end

		local absolutePosition = guiObject.AbsolutePosition
		local absoluteSize = guiObject.AbsoluteSize

		if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
			continue
		end

		local v6 = ReadingOrderPosition.get(absolutePosition.Y, absolutePosition.X, absoluteSize.Y, p)

		if v2 == nil or v6 < v2 then
			v5 = v3
			v3 = guiObject
			v4 = v2
			v2 = v6
		elseif v4 == nil or v6 < v4 then
			v5 = guiObject
			v4 = v6
		end
	end

	return v3, v2, v5, v4
end

local function createSearchResultsVideoAutoplayWinnerLine()
	local v2 = nil
	local v3 = nil
	local v4 = nil
	local v5 = nil

	return function(p, scrollingFrame)
		local v6 = math.max(p.max.X - p.min.X, 1)

		if scrollingFrame:IsA("ScrollingFrame") and scrollingFrame.CanvasPosition.Y == 0 then
			v2 = nil
			v3 = nil
			v4 = nil
			v5 = nil

			local firstTwoAnchors, v7, v8, v9 = getFirstTwoAnchors(scrollingFrame, v6)

			if firstTwoAnchors == nil or v7 == nil then
				return nil
			end

			local v10

			if v8 == nil or v9 == nil or firstTwoAnchors.Parent ~= v8.Parent then
				v10 = math.min(
					firstTwoAnchors.AbsolutePosition.Y + firstTwoAnchors.AbsoluteSize.Y / 2,
					p.min.Y + FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx
				)
			else
				v10 = (v7 + v9) / 2 - v
			end

			if p.max.Y < v10 then
				return nil
			end

			v2 = v6
			v3 = firstTwoAnchors
			v4 = v8
			v5 = v10
			return v10 - p.min.Y
		elseif
			v6 == v2
			and v5 ~= nil
			and v3 ~= nil
			and v3:IsDescendantOf(scrollingFrame)
			and (v4 == nil or v4:IsDescendantOf(scrollingFrame))
		then
			return v5 - p.min.Y
		else
			return nil
		end
	end
end

return createSearchResultsVideoAutoplayWinnerLine

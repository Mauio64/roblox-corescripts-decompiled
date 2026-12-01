local CollectionService = game:GetService("CollectionService")

local VideoUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/VideoUtils")
local readingOrderPosition = VideoUtils.ReadingOrderPosition
local viewportAutoplayAnchorTileTag = VideoUtils.ViewportAutoplayAnchorTileTag

local fIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx

local v5 = game:DefineFastInt("LuaAppVideoAutoplayWinnerLineTieMarginTenthsPx", 5) / 10

local function getFirstTwoAnchors(scrollingFrame, p2)
	local v6 = nil
	local v7 = nil
	local v8 = nil
	local v9 = nil

	for k, guiObject in CollectionService:GetTagged(viewportAutoplayAnchorTileTag) do
		if not (guiObject:IsA("GuiObject") and guiObject:IsDescendantOf(scrollingFrame)) then
			continue
		end

		local absolutePosition = guiObject.AbsolutePosition
		local absoluteSize = guiObject.AbsoluteSize

		if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
			continue
		end

		local v10 = readingOrderPosition.get(absolutePosition.Y, absolutePosition.X, absoluteSize.Y, p2)

		if v6 == nil or v10 < v6 then
			v9 = v7
			v7 = guiObject
			v8 = v6
			v6 = v10
		elseif v8 == nil or v10 < v8 then
			v9 = guiObject
			v8 = v10
		end
	end

	return v7, v6, v9, v8
end

local function createSearchResultsVideoAutoplayWinnerLine()
	local v6 = nil
	local v7 = nil
	local v8 = nil
	local v9 = nil

	return function(p2, scrollingFrame)
		local v10 = math.max(p2.max.X - p2.min.X, 1)

		if scrollingFrame:IsA("ScrollingFrame") and scrollingFrame.CanvasPosition.Y == 0 then
			v6 = nil
			v7 = nil
			v8 = nil
			v9 = nil

			local firstTwoAnchors, v11, v12, v13 = getFirstTwoAnchors(scrollingFrame, v10)

			if firstTwoAnchors == nil or v11 == nil then
				return nil
			end

			local v14

			if v12 == nil or v13 == nil or firstTwoAnchors.Parent ~= v12.Parent then
				v14 = math.min(
					firstTwoAnchors.AbsolutePosition.Y + firstTwoAnchors.AbsoluteSize.Y / 2,
					p2.min.Y + fIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx
				)
			else
				v14 = (v11 + v13) / 2 - v5
			end

			if p2.max.Y < v14 then
				return nil
			end

			v6 = v10
			v7 = firstTwoAnchors
			v8 = v12
			v9 = v14
			return v14 - p2.min.Y
		elseif
			v10 == v6
			and v9 ~= nil
			and v7 ~= nil
			and v7:IsDescendantOf(scrollingFrame)
			and (v8 == nil or v8:IsDescendantOf(scrollingFrame))
		then
			return v9 - p2.min.Y
		else
			return nil
		end
	end
end

return createSearchResultsVideoAutoplayWinnerLine

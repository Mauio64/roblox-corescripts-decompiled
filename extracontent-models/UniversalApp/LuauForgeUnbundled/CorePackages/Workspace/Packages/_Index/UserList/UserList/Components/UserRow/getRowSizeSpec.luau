require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Foundation")
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Constants")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")

local function medium()
	return {
		tileHeight = Constants.USER_ROW_HEIGHT,
		avatarSize = nil,
		useSmallSubtitle = false,
		rowPadding = "Standard",
		hideAvatar = false,
		iconOnlyPrimaryCta = false
	}
end

local function small(p2, p3)
	local v6 = if p3 then p2.Size.Size_1400 else p2.Size.Size_1000
	return {
		tileHeight = v6,
		avatarSize = UDim2.fromOffset(p2.Size.Size_1000, p2.Size.Size_1000),
		useSmallSubtitle = true,
		rowPadding = p3 and "TrimmedBottom" or "Standard",
		hideAvatar = false,
		iconOnlyPrimaryCta = false
	}
end

local v5 = {
	[Enums.RowSize.Medium] = medium,
	[Enums.RowSize.Small] = small,
	[Enums.RowSize.XSmall] = function(p2, p3)
		local v6 = small(p2, p3)
		v6.hideAvatar = true
		v6.iconOnlyPrimaryCta = true
		return v6
	end
}

local function compact(p2)
	return {
		tileHeight = nil,
		avatarSize = UDim2.fromOffset(p2.Size.Size_1400, p2.Size.Size_1400),
		useSmallSubtitle = false,
		rowPadding = nil,
		hideAvatar = false,
		iconOnlyPrimaryCta = false
	}
end

local frozen = table.freeze({
	tileHeight = nil,
	avatarSize = nil,
	useSmallSubtitle = false,
	rowPadding = nil,
	hideAvatar = false,
	iconOnlyPrimaryCta = false
})

local function getRowSizeSpec(p2, p3, p4, p5)
	if p3 == Enums.RowLayoutMode.Wide then
		return v5[p4 or Enums.RowSize.Medium](p2, p5)
	end

	if p3 == Enums.RowLayoutMode.Compact then
		return {
			tileHeight = nil,
			avatarSize = UDim2.fromOffset(p2.Size.Size_1400, p2.Size.Size_1400),
			useSmallSubtitle = false,
			rowPadding = nil,
			hideAvatar = false,
			iconOnlyPrimaryCta = false
		}
	end

	return frozen
end

return getRowSizeSpec

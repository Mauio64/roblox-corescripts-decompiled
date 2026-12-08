local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

require(parent.Foundation)
local Constants = require(UserList.Common.Constants)
local Enums = require(UserList.Common.Enums)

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

local function small(p, flag: boolean)
	local tileHeight

	if flag then
		tileHeight = p.Size.Size_1400
	else
		tileHeight = p.Size.Size_1000
	end

	return {
		tileHeight = tileHeight,
		avatarSize = UDim2.fromOffset(p.Size.Size_1000, p.Size.Size_1000),
		useSmallSubtitle = true,
		rowPadding = flag and "TrimmedBottom" or "Standard",
		hideAvatar = false,
		iconOnlyPrimaryCta = false
	}
end

local v = {
	[Enums.RowSize.Medium] = medium,
	[Enums.RowSize.Small] = small,
	[Enums.RowSize.XSmall] = function(p, flag: boolean)
		local v = small(p, flag)
		v.hideAvatar = true
		v.iconOnlyPrimaryCta = true
		return v
	end
}

local function compact(p) -- 1 equivalent call inferred from this helper
	return {
		tileHeight = nil,
		avatarSize = UDim2.fromOffset(p.Size.Size_1400, p.Size.Size_1400),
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

local function getRowSizeSpec(p, p2, p3, flag: boolean)
	if p2 == Enums.RowLayoutMode.Wide then
		return v[p3 or Enums.RowSize.Medium](p, flag)
	end

	if p2 == Enums.RowLayoutMode.Compact then
		return compact(p) -- inferred equivalent call
	end

	return frozen
end

return getRowSizeSpec

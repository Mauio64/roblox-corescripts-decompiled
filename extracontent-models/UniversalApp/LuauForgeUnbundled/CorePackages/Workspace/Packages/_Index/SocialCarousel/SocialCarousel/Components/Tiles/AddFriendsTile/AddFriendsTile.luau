local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Localization")
local FFlagSocialCarouselXXSmallTiles = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselXXSmallTiles")

local useLocalization = Localization.Hooks.useLocalization
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/Constants")
local Tile = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/BaseComponents/Tile")

local function AddFriendsTile(props)
	local v5 = FFlagSocialCarouselXXSmallTiles and props.isCompact == true

	local v8 = if v5 then Constants.LOCALIZATION.ADD_FRIENDS_HEADING_SENTENCE_CASE else Constants.LOCALIZATION.ADD_FRIENDS_HEADING
	local v9 = useLocalization({ addFriendsHeading = v8 })

	local createElement = React.createElement
	local v11 = {
		testId = props.testId or `--social-social-carousel-view-add-friends-{props.index}`,
		index = props.index,
		itemSize = props.itemSize,
		onActivated = props.onActivated,
		title = v9.addFriendsHeading,
		icon = v5 and "person-plus" or "icons/actions/friend_sort/add_friends",
		iconScale = 0,
		titleOverhang = 0,
		selectionOrder = 0,
		badge = 0
	}

	local v12 = if v5 then Constants.TILE_ICON_SCALE else nil
	v11.iconScale = v12
	local v13 = if v5 then Constants.ADD_FRIENDS_TITLE_OVERHANG else nil
	v11.titleOverhang = v13
	v11.selectionOrder = props.selectionOrder
	v11.badge = props.badge
	return createElement(Tile, v11)
end

return AddFriendsTile

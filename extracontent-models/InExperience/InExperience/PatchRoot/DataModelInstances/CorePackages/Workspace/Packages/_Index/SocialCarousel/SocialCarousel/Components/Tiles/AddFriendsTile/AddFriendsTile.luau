local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local parent = SocialCarousel.Parent
local React = require(parent.React)
local Localization = require(parent.Localization)
local FFlagSocialCarouselXXSmallTiles = require(SocialCarousel.Flags.FFlagSocialCarouselXXSmallTiles)

local useLocalization = Localization.Hooks.useLocalization
local Constants = require(SocialCarousel.Common.Constants)
local Tile = require(SocialCarousel.BaseComponents.Tile)

local function AddFriendsTile(props)
	local v = FFlagSocialCarouselXXSmallTiles and props.isCompact == true
	local addFriendsHeading

	if v then
		addFriendsHeading = Constants.LOCALIZATION.ADD_FRIENDS_HEADING_SENTENCE_CASE
	else
		addFriendsHeading = Constants.LOCALIZATION.ADD_FRIENDS_HEADING
	end

	local v2 = useLocalization({ addFriendsHeading = addFriendsHeading })

	local createElement = React.createElement
	local v3 = {
		testId = props.testId or `--social-social-carousel-view-add-friends-{props.index}`,
		index = props.index,
		itemSize = props.itemSize,
		onActivated = props.onActivated,
		title = v2.addFriendsHeading,
		icon = v and "person-plus" or "icons/actions/friend_sort/add_friends",
		iconScale = 0,
		titleOverhang = 0,
		selectionOrder = 0,
		badge = 0
	}
	local iconScale

	if v then
		iconScale = Constants.TILE_ICON_SCALE
	end

	v3.iconScale = iconScale
	local titleOverhang

	if v then
		titleOverhang = Constants.ADD_FRIENDS_TITLE_OVERHANG
	end

	v3.titleOverhang = titleOverhang
	v3.selectionOrder = props.selectionOrder
	v3.badge = props.badge
	return createElement(Tile, v3)
end

return AddFriendsTile

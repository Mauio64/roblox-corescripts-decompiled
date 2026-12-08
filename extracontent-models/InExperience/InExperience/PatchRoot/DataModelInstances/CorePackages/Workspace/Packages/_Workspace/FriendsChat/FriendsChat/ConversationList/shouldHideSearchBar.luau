local function shouldHideSearchBar(data)
	return data.isUnderFriendCountThreshold and not (data.hasSearchText or data.isSearchBoxFocused)
end

return shouldHideSearchBar

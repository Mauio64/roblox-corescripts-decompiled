local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local SignalsReact = require(parent.SignalsReact)

require(script.Parent.Parent.LibraryCategories)
require(script.Parent.LibraryCategoryView)
require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
require(script.Parent.Parent.LibraryTypes)
local useLibraryStrings = require(script.Parent.Parent.useLibraryStrings)
local useLibraryItems = require(script.Parent.Parent.useLibraryItems)
local getFolderPreview = require(script.Parent.Parent.getFolderPreview)
local useLibraryTilePlayback = require(script.Parent.Parent.useLibraryTilePlayback)
local getLibraryTileSoundId = require(script.Parent.Parent.getLibraryTileSoundId)
local FFlagBuildExperienceLibraryTilePlayback = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)

local function useLibraryCategoryViewModel(data)
	local v = useLibraryStrings()
	local v2 = SignalsReact.useSignalState(data.library.getItems)
	local v3, v4, onLoadMore = useLibraryItems(
		data.library,
		v2,
		data.itemKind,
		data.query,
		24,
		data.categoryKey,
		data.folderId
	)
	local v5

	if FFlagBuildExperienceLibraryTilePlayback then
		local libraryTileSoundIds = {}

		for _, v6 in v3 do
			local libraryTileSoundId = getLibraryTileSoundId(v6)

			if libraryTileSoundId ~= nil then
				table.insert(libraryTileSoundIds, libraryTileSoundId)
			end
		end

		v5 = useLibraryTilePlayback({
			surface = "Category",
			isOpen = data.isOpen ~= false,
			visibleSoundIds = libraryTileSoundIds
		})
	else
		v5 = nil
	end

	local items = {}

	for _, v6 in v3 do
		local v7

		if v5 == nil then
			v7 = nil
		else
			v7 = getLibraryTileSoundId(v6)
		end

		local v8 = {
			tileKey = `library-item-{v6.id}`,
			itemId = v6.id,
			itemKind = v6.kind,
			isFolder = v6.className == "Folder",
			folderPreview = getFolderPreview(v6, v2),
			displayName = v6.displayName,
			unavailableText = v.modelUnavailable,
			thumbnail = v6.image,
			model = v6.model,
			onActivated = function()
				if v6.className == "Folder" then
					if data.onOpenCategory ~= nil then
						data.onOpenCategory(v6.kind, v6.id, v6.displayName, v6.id)
					end
				else
					data.onOpenItem(v6.id, v6.kind)
				end
			end,
			isSoundPlaying = 0,
			onTogglePlayback = 0
		}
		local isSoundPlaying

		if not (v5 == nil or v7 == nil) then
			isSoundPlaying = v5.playingSoundId == v7
		end

		v8.isSoundPlaying = isSoundPlaying

		v8.onTogglePlayback = v5 ~= nil and v7 ~= nil and function()
			v5.onTogglePlayback(v7)
		end or nil
		table.insert(items, v8)
	end

	local v6 = {
		items = items,
		status = data.isReady and "Ready" or "Loading",
		hasMore = data.isReady and v4,
		strings = 0,
		onLoadMore = 0
	}

	local empty = if data.query == "" then v.empty else v.searchEmpty
	v6.strings = { empty = empty }

	v6.onLoadMore = onLoadMore
	return v6
end

return useLibraryCategoryViewModel

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)

require(BuildExperience.Stores.BuildLibrary.createBuildLibraryStore)
local LibraryCategories = require(script.Parent.Parent.LibraryCategories)
require(script.Parent.LibraryBrowserView)
require(script.Parent.Parent.LibraryTypes)
local useLibraryStrings = require(script.Parent.Parent.useLibraryStrings)
local useLibraryItems = require(script.Parent.Parent.useLibraryItems)
local getFolderPreview = require(script.Parent.Parent.getFolderPreview)
require(script.Parent.Parent.LibraryWorldCutout.LibraryWorldCutoutView)
local useLibraryTilePlayback = require(script.Parent.Parent.useLibraryTilePlayback)
local getLibraryTileSoundId = require(script.Parent.Parent.getLibraryTileSoundId)
local FFlagBuildExperienceLibraryTilePlayback = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)

local function useCarousel(library, p, p2, query: string)
	local items, hasMore, v = useLibraryItems(library, p, p2, query, 6)
	return {
		items = items,
		hasMore = hasMore,
		onScrollChanged = React.useCallback(function(data)
			if
				data.AbsoluteWindowSize.X > 0
				and data.AbsoluteCanvasSize.X > 0
				and data.CanvasPosition.X + data.AbsoluteWindowSize.X >= data.AbsoluteCanvasSize.X - 192
			then
				v()
			end
		end, { v })
	}
end

local function useLibraryBrowserViewModel(data)
	local strings = useLibraryStrings()
	local v = SignalsReact.useSignalState(data.library.getItems)
	local query = data.query
	local model = useCarousel(data.library, v, "Model", query)
	local image = useCarousel(data.library, v, "Image", query)
	local sound = useCarousel(data.library, v, "Sound", query)
	local v2 = { Model = model, Image = image, Sound = sound }
	local v3 = {}

	for _, v4 in v2 do
		for _, item in v4.items do
			table.insert(v3, item)
		end
	end

	local status = data.isReady and "Ready" or "Loading"
	local v4

	if FFlagBuildExperienceLibraryTilePlayback then
		local libraryTileSoundIds = {}

		for _, item in sound.items do
			local libraryTileSoundId = getLibraryTileSoundId(item)

			if libraryTileSoundId ~= nil then
				table.insert(libraryTileSoundIds, libraryTileSoundId)
			end
		end

		v4 = useLibraryTilePlayback({
			surface = "Browser",
			isOpen = data.isOpen ~= false,
			visibleSoundIds = libraryTileSoundIds
		})
	else
		v4 = nil
	end

	local categoryEntries = {}

	for _, v5 in LibraryCategories.fromItems(v3, strings) do
		local v6 = v2[v5.itemKind]
		local items = {}

		for _, item in v6.items do
			local v7

			if v4 == nil then
				v7 = nil
			else
				v7 = getLibraryTileSoundId(item)
			end

			local v8 = item
			local v9 = {
				tileKey = `library-item-{item.id}`,
				itemId = item.id,
				itemKind = item.kind,
				isFolder = item.className == "Folder",
				folderPreview = getFolderPreview(item, v),
				displayName = item.displayName,
				unavailableText = strings.modelUnavailable,
				thumbnail = item.image,
				model = item.model,
				onActivated = (data.onOpenItem ~= nil or data.onOpenCategory ~= nil) and function()
					if v8.className == "Folder" then
						if data.onOpenCategory ~= nil then
							data.onOpenCategory(v8.kind, v8.id, v8.displayName, v8.id)
						end
					elseif data.onOpenItem ~= nil then
						data.onOpenItem(v8.id, v8.kind)
					end
				end or nil,
				isSoundPlaying = 0,
				onTogglePlayback = 0
			}
			local isSoundPlaying

			if not (v4 == nil or v7 == nil) then
				isSoundPlaying = v4.playingSoundId == v7
			end

			v9.isSoundPlaying = isSoundPlaying

			v9.onTogglePlayback = v4 ~= nil and v7 ~= nil and function()
				v4.onTogglePlayback(v7)
			end or nil
			table.insert(items, v9)
		end

		local fn = data.onOpenCategory ~= nil and function()
			data.onOpenCategory(v5.itemKind, v5.key, v5.title)
		end or nil
		table.insert(categoryEntries, {
			categoryKey = v5.key,
			itemKind = v5.itemKind,
			title = v5.title,
			items = items,
			status = status,
			hasMore = v6.hasMore,
			onScrollChanged = v6.onScrollChanged,
			onOpenCategory = fn
		})
	end

	return {
		categories = categoryEntries,
		status = status,
		strings = strings,
		worldCutout = data.worldCutout
	}
end

return useLibraryBrowserViewModel

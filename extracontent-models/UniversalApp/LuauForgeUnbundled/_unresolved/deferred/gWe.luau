local module = require("@luauforge/deferred/gWf")

return {
	Api = {
		getFolders = require("@luauforge/deferred/gWi"),
		createFolder = require("@luauforge/deferred/gWo"),
		renameFolder = require("@luauforge/deferred/gWp"),
		deleteFolder = require("@luauforge/deferred/gWq"),
		addAvatarItemsToFolder = require("@luauforge/deferred/gWr"),
		removeAvatarItemsFromFolder = require("@luauforge/deferred/gWs")
	},
	Stores = { createFoldersStore = require("@luauforge/deferred/gWt") },
	Context = { FoldersStoreContext = require("@luauforge/deferred/gWw") },
	Hooks = {
		useFoldersStore = require("@luauforge/deferred/gWw").useFoldersStore,
		useFolderItemIdsFilter = require("@luauforge/deferred/gWy"),
		useRefreshFolders = require("@luauforge/deferred/gWC"),
		useFolderSettingsActions = require("@luauforge/deferred/gWD"),
		useReconcileDeletedOutfits = require("@luauforge/deferred/gWF")
	},
	Components = { FolderNavigationBar = require("@luauforge/deferred/gWG") },
	Utils = {
		isFolderNameValid = require("@luauforge/deferred/gWO"),
		mapFolderMutationError = require("@luauforge/deferred/gWQ")
	},
	Enums = {
		LoadStatus = require("@game/CorePackages/Packages/_Index/MomentsCommon/MomentsCommon/Enums/LoadingState"),
		FolderErrorReason = require("@luauforge/deferred/gWh")
	},
	Constants = require("@luauforge/deferred/gWN"),
	Types = module
}

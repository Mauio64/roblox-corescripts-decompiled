local module = require("@luauforge/bundled/heq")

return {
	Api = {
		getFolders = require("@luauforge/bundled/het"),
		createFolder = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/AvatarWorkshop/WebApi/postCreateOutfit"),
		renameFolder = require("@luauforge/bundled/heA"),
		deleteFolder = require("@luauforge/bundled/heB"),
		addAvatarItemsToFolder = require("@luauforge/bundled/heC"),
		removeAvatarItemsFromFolder = require("@luauforge/bundled/heD")
	},
	Stores = { createFoldersStore = require("@luauforge/bundled/heE") },
	Context = { FoldersStoreContext = require("@luauforge/bundled/heH") },
	Hooks = {
		useFoldersStore = require("@luauforge/bundled/heH").useFoldersStore,
		useFolderItemIdsFilter = require("@luauforge/bundled/heJ"),
		useRefreshFolders = require("@luauforge/bundled/heN"),
		useFolderSettingsActions = require("@luauforge/bundled/heO"),
		useReconcileDeletedOutfits = require("@luauforge/bundled/heQ")
	},
	Components = { FolderNavigationBar = require("@luauforge/bundled/heR") },
	Utils = {
		isFolderNameValid = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarWorkshop/AvatarWorkshop/Utils/isOutfitNameValid"),
		mapFolderMutationError = require("@luauforge/bundled/hfb")
	},
	Enums = {
		LoadStatus = require("@game/CorePackages/Packages/_Index/MomentsCommon/MomentsCommon/Enums/LoadingState"),
		FolderErrorReason = require("@luauforge/bundled/hes")
	},
	Constants = require("@luauforge/bundled/heY"),
	Types = module
}

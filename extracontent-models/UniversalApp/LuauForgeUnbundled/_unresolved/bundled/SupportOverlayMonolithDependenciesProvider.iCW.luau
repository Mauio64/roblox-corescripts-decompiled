local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local supportOverlayMonolithDependenciesContext = require("@luauforge/bundled/ilF").Providers.SupportOverlayMonolithDependenciesContext

local module = require("@luauforge/bundled/epE")
local module2 = require("@luauforge/bundled/fLU")
local module3 = require("@luauforge/bundled/epS")

local module4 = require("@luauforge/bundled/dYw")
local module5 = require("@luauforge/bundled/dXd")
local module6 = require("@luauforge/bundled/fLQ")
local module7 = require("@luauforge/bundled/dYP")

local module8 = require("@luauforge/bundled/gUo")
local module9 = require("@luauforge/bundled/fMH")
local module10 = require("@luauforge/bundled/gSx")
local module11 = require("@luauforge/bundled/dWA")
local module12 = require("@luauforge/bundled/gXs")

local module13 = require("@luauforge/bundled/hca")

local v5 = {
	SetCentralOverlay = module,
	CloseCentralOverlay = module2,
	GetOutfits = module8,
	GetOutfit = module9,
	EquipOutfit = module10,
	StartedWaitingOnLCUpdate = module11,
	NavigateIntoAvatarExperience = module12,
	OpenProfilePeekView = module3,
	isWearingOutfit = module6.isWearingOutfit,
	getAvatarEditorCategories = module7,
	useSceneInteractionCallbacks = module13,
	CharacterKey = module4.CharacterKey,
	EditableCharacterKey = module4.EditableCharacterKey,
	OutfitsKey = module5.OutfitsKey
}

local function SupportOverlayMonolithDependenciesProvider(p2)
	return React.createElement(
		supportOverlayMonolithDependenciesContext.Provider,
		{ value = v5 },
		p2.children
	)
end

return SupportOverlayMonolithDependenciesProvider

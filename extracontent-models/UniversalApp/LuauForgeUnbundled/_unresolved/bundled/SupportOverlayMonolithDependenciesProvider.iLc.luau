local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local supportOverlayMonolithDependenciesContext = require("@luauforge/bundled/ivz").Providers.SupportOverlayMonolithDependenciesContext

local module = require("@luauforge/bundled/ezN")
local module2 = require("@luauforge/bundled/fRC")
local module3 = require("@luauforge/bundled/eAb")

local module4 = require("@luauforge/bundled/eiD")
local module5 = require("@luauforge/bundled/ehk")
local module6 = require("@luauforge/bundled/fRy")
local module7 = require("@luauforge/bundled/eiW")

local module8 = require("@luauforge/bundled/hcz")
local module9 = require("@luauforge/bundled/fSq")
local module10 = require("@luauforge/bundled/haI")
local module11 = require("@luauforge/bundled/egH")
local module12 = require("@luauforge/bundled/hfD")

local module13 = require("@luauforge/bundled/hkl")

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

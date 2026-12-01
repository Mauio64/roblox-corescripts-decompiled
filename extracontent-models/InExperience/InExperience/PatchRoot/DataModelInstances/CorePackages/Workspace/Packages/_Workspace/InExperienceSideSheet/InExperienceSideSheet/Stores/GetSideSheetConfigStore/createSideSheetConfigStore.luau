local GuiService = game:GetService("GuiService")

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local Signals = require(parent.Signals)

local Flags = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local defineFastInt = game:DefineFastInt("MaxIGMBackgroundTransparencyPercent", 30)

local function createSideSheetConfigStore()
	local signal, v = Signals.createSignal(0)
	local signal2, setSideSheetDrawerWidth = Signals.createSignal(0)
	local signal3, setIsPeoplePageOpen = Signals.createSignal(false)
	local signal4, setDidSideSheetOpenWithPeoplePage = Signals.createSignal(false)
	local getIsMenuShownBesideSideSheet, setIsMenuShownBesideSideSheet, getWindowShownBesideSideSheet, setWindowShownBesideSideSheet

	if FFlagKeepSideSheetOpenBesideMenu then
		getIsMenuShownBesideSideSheet, setIsMenuShownBesideSideSheet = Signals.createSignal(false)
		local GetSideSheetStore = require(parent.InExperienceSideSheetStore.GetSideSheetStore)
		local sideSheetStore = GetSideSheetStore(false)
		getWindowShownBesideSideSheet = sideSheetStore.getWindowShownBesideSideSheet
		setWindowShownBesideSideSheet = sideSheetStore.setWindowShownBesideSideSheet
	end

	local function updateBackgroundTransparency() -- 2 equivalent calls inferred from this helper
		return v(GuiService.PreferredTransparency * defineFastInt / 100)
	end

	updateBackgroundTransparency() -- inferred equivalent call
	local preferredTransparencyChangedConnection = GuiService:GetPropertyChangedSignal("PreferredTransparency"):Connect(function()
		updateBackgroundTransparency() -- inferred equivalent call
	end)

	return {
		getBackgroundTransparency = signal,
		getSideSheetDrawerWidth = signal2,
		setSideSheetDrawerWidth = setSideSheetDrawerWidth,
		getIsPeoplePageOpen = signal3,
		setIsPeoplePageOpen = setIsPeoplePageOpen,
		getDidSideSheetOpenWithPeoplePage = signal4,
		setDidSideSheetOpenWithPeoplePage = setDidSideSheetOpenWithPeoplePage,
		getIsMenuShownBesideSideSheet = getIsMenuShownBesideSideSheet,
		setIsMenuShownBesideSideSheet = setIsMenuShownBesideSideSheet,
		getWindowShownBesideSideSheet = getWindowShownBesideSideSheet,
		setWindowShownBesideSideSheet = setWindowShownBesideSideSheet,
		cleanUp = function()
			preferredTransparencyChangedConnection:Disconnect()
		end
	}
end

return createSideSheetConfigStore

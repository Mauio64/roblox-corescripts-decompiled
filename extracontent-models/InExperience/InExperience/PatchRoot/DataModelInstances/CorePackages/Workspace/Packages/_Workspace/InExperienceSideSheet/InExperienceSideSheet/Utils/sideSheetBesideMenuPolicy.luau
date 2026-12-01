local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local Chrome = require(parent.Chrome)
local Display = require(parent.Display)
local CoreScriptsCommon = require(parent.CoreScriptsCommon)
local InGameMenu = CoreScriptsCommon.Constants.InGameMenu
require(parent.InExperienceSideSheetStore.Types)
require(parent.Signals)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetDrawerWidth = require(InExperienceSideSheet.Utils.getSideSheetDrawerWidth)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)

local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local SideSheetOpenBehavior = Chrome.Enums.SideSheetOpenBehavior

local vector2 = Vector2.new(
	InGameMenu.HubBarWidth + InGameMenu.HubPaddingX * 2,
	InGameMenu.PageMaxHeight + InGameMenu.HubBarHeight + InGameMenu.HubPaddingBottom
)

local function centerMenuInArea(p, vector2_2: Vector2)
	local v = math.min(p.size.X, vector2_2.X)
	local v2 = math.min(p.size.Y, vector2_2.Y)

	return {
		position = Vector2.new(p.position.X + (p.size.X - v) / 2, p.position.Y + (p.size.Y - v2) / 2),
		size = Vector2.new(v, v2)
	}
end

local function getAreaBesideSideSheet(x: number, y: number, p)
	if not FFlagKeepSideSheetOpenBesideMenu or p == nil then
		p = false
	end

	local v

	if FFlagKeepSideSheetOpenBesideMenu then
		v = getSideSheetVisibility(p)
	else
		v = getSideSheetVisibility()
	end

	if not (v and getHasRoomForPeoplePage(p, x)) then
		return nil
	end

	local v2 = getSideSheetDrawerWidth(p)

	if v2 <= 0 then
		v2 = Constants.NominalSideSheetWidth
	end

	local deviceSafePadding = Display.GetDisplayStore(p).getDeviceSafePadding(p)
	local v3 = v2 + math.max(0, Constants.MenuScreenMargin - deviceSafePadding.left)
	local v4 = math.max(0, Constants.MenuScreenMargin - deviceSafePadding.right)
	local v5 = math.max(0, Constants.MenuScreenMargin - deviceSafePadding.top)
	local v6 = math.max(0, Constants.MenuScreenMargin - deviceSafePadding.bottom)
	return centerMenuInArea({
		position = Vector2.new(v3, v5),
		size = Vector2.new(math.max(0, x - v3 - v4), (math.max(0, y - v5 - v6)))
	}, vector2)
end

local SideSheetBesideMenuPolicy = {}
SideSheetBesideMenuPolicy.doesMenuPageCloseSideSheet = doesMenuPageCloseSideSheet

function SideSheetBesideMenuPolicy.doesMenuStayOpenAloneOnSideSheetRelease(flag: boolean, p: string?, p2: number?)
	if not flag then
		return false
	end

	if doesMenuPageCloseSideSheet(p) then
		return true
	end

	local v = not getHasRoomForPeoplePage(false)

	if not v then
		if p2 == nil or not (p2 > 0) then
			return false
		end

		return not getHasRoomForPeoplePage(false, p2)
	end

	return v
end

SideSheetBesideMenuPolicy.getAreaBesideSideSheet = getAreaBesideSideSheet

function SideSheetBesideMenuPolicy.getBesideSideSheetWindowArea(p)
	if not FFlagKeepSideSheetOpenBesideMenu or p == nil then
		p = false
	end

	local viewportSize = Display.GetDisplayStore(p).getViewportSize(p)
	return getAreaBesideSideSheet(viewportSize.X, viewportSize.Y, p)
end

function SideSheetBesideMenuPolicy.getInGameMenuMaxSize()
	return vector2
end

function SideSheetBesideMenuPolicy.getWindowPositionBesideSideSheet(p, udim: UDim2, _: Vector2, vector2_2: Vector2)
	if p ~= SideSheetOpenBehavior.WindowBesideSheet then
		return udim
	end

	local areaBesideSideSheet = getAreaBesideSideSheet(vector2_2.X, vector2_2.Y)

	if areaBesideSideSheet == nil then
		return udim
	end

	return UDim2.fromOffset(areaBesideSideSheet.position.X, areaBesideSideSheet.position.Y)
end

function SideSheetBesideMenuPolicy.isWindowBesideSideSheet(p): boolean
	return p == SideSheetOpenBehavior.WindowBesideSheet
end

function SideSheetBesideMenuPolicy.shouldCloseSideSheetOnItemActivated(p): boolean
	return not getHasRoomForPeoplePage() or p == nil or p == SideSheetOpenBehavior.CloseSheet
end

return SideSheetBesideMenuPolicy

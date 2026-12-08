local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/Foundation")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiCoreSystem")
local sduiComponentType = SduiCoreSystem.SduiComponentType
local sduiParsers = SduiCoreSystem.SduiParsers

local parseBooleanProp_ = sduiParsers.parseBooleanProp_
local parseCallbackProp_ = sduiParsers.parseCallbackProp_
local parseColorTokenProp_ = sduiParsers.parseColorTokenProp_
local parseIconProp_ = sduiParsers.parseIconProp_
local parseIntegerProp_ = sduiParsers.parseIntegerProp_
local parseNumberProp_ = sduiParsers.parseNumberProp_
local parseStringProp_ = sduiParsers.parseStringProp_
local parseUDimProp_ = sduiParsers.parseUDimProp_
local parseUDim2Prop_ = sduiParsers.parseUDim2Prop_
local parseVector2Prop_ = sduiParsers.parseVector2Prop_
local getLuaTableEnumParser = sduiParsers.getLuaTableEnumParser

local FFlagSduiFoundationFloatingBanner = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationFloatingBanner")
local FFlagSduiFoundationRating = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationRating")
local FFlagSduiFoundationStatusBadge = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationStatusBadge")
local FFlagSduiFoundationStatusIndicator = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Flags/FFlagSduiFoundationStatusIndicator")
local fFlagMigrateSduiButton = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SharedFlags").FFlagMigrateSduiButton
local fFlagMigrateSduiIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SharedFlags").FFlagMigrateSduiIcon
local fFlagMigrateSduiSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SharedFlags").FFlagMigrateSduiSkeleton

local function getComponentDefinitions()
	return {
		[sduiComponentType.Button] = fFlagMigrateSduiButton and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiButton")
			end,
			propParsers = {
				anchorPoint = parseVector2Prop_,
				cursorType = getLuaTableEnumParser(Foundation.Enums.CursorType, "string"),
				fillBehavior = getLuaTableEnumParser(Foundation.Enums.FillBehavior, "string"),
				icon = parseIconProp_,
				inputDelay = parseNumberProp_,
				isDisabled = parseBooleanProp_,
				isLoading = parseBooleanProp_,
				layoutOrder = parseIntegerProp_,
				onActivated = parseCallbackProp_,
				position = parseUDim2Prop_,
				selectable = parseBooleanProp_,
				size = getLuaTableEnumParser(Foundation.Enums.InputSize, "string"),
				tag = parseStringProp_,
				testId = parseStringProp_,
				text = parseStringProp_,
				variant = getLuaTableEnumParser(Foundation.Enums.ButtonVariant, "string"),
				visible = parseBooleanProp_,
				width = parseUDimProp_,
				zIndex = parseNumberProp_
			}
		} or nil,
		[sduiComponentType.FloatingBanner] = FFlagSduiFoundationFloatingBanner and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiFloatingBanner")
			end
		} or nil,
		[sduiComponentType.Icon] = fFlagMigrateSduiIcon and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiIcon")
			end,
			propParsers = {
				name = getLuaTableEnumParser(Foundation.Enums.IconName, "string"),
				style = parseColorTokenProp_,
				size = getLuaTableEnumParser(Foundation.Enums.IconSize, "string"),
				variant = getLuaTableEnumParser(Foundation.Enums.IconVariant, "string"),
				anchorPoint = parseVector2Prop_,
				layoutOrder = parseIntegerProp_,
				position = parseUDim2Prop_,
				visible = parseBooleanProp_,
				zIndex = parseNumberProp_,
				testId = parseStringProp_
			}
		} or nil,
		[sduiComponentType.Rating] = FFlagSduiFoundationRating and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiRating")
			end
		} or nil,
		[sduiComponentType.Skeleton] = fFlagMigrateSduiSkeleton and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiSkeleton")
			end
		} or nil,
		[sduiComponentType.StatusBadge] = FFlagSduiFoundationStatusBadge and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiStatusBadge")
			end
		} or nil,
		[sduiComponentType.StatusIndicator] = FFlagSduiFoundationStatusIndicator and {
			getLazyComponent = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/SduiFoundation/SduiFoundation/Components/SduiStatusIndicator")
			end
		} or nil
	}
end

return getComponentDefinitions

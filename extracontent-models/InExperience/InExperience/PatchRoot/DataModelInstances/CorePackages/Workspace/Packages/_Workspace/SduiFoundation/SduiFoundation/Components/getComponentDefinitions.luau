local SduiFoundation = script:FindFirstAncestor("SduiFoundation")
local parent = SduiFoundation.Parent

local Foundation = require(parent.Foundation)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiComponentType = SduiCoreSystem.SduiComponentType
local SduiParsers = SduiCoreSystem.SduiParsers

local parseBooleanProp_ = SduiParsers.parseBooleanProp_
local parseCallbackProp_ = SduiParsers.parseCallbackProp_
local parseColorTokenProp_ = SduiParsers.parseColorTokenProp_
local parseIconProp_ = SduiParsers.parseIconProp_
local parseIntegerProp_ = SduiParsers.parseIntegerProp_
local parseNumberProp_ = SduiParsers.parseNumberProp_
local parseStringProp_ = SduiParsers.parseStringProp_
local parseUDimProp_ = SduiParsers.parseUDimProp_
local parseUDim2Prop_ = SduiParsers.parseUDim2Prop_
local parseVector2Prop_ = SduiParsers.parseVector2Prop_
local getLuaTableEnumParser = SduiParsers.getLuaTableEnumParser

local FFlagSduiFoundationFloatingBanner = require(SduiFoundation.Flags.FFlagSduiFoundationFloatingBanner)
local FFlagSduiFoundationRating = require(SduiFoundation.Flags.FFlagSduiFoundationRating)
local FFlagSduiFoundationStatusBadge = require(SduiFoundation.Flags.FFlagSduiFoundationStatusBadge)
local FFlagSduiFoundationStatusIndicator = require(SduiFoundation.Flags.FFlagSduiFoundationStatusIndicator)
local SharedFlags = require(parent.SharedFlags)
local FFlagMigrateSduiButton = SharedFlags.FFlagMigrateSduiButton
local SharedFlags2 = require(parent.SharedFlags)
local FFlagMigrateSduiIcon = SharedFlags2.FFlagMigrateSduiIcon
local SharedFlags3 = require(parent.SharedFlags)
local FFlagMigrateSduiSkeleton = SharedFlags3.FFlagMigrateSduiSkeleton

local function getComponentDefinitions()
	return {
		[SduiComponentType.Button] = FFlagMigrateSduiButton and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiButton)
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
		[SduiComponentType.FloatingBanner] = FFlagSduiFoundationFloatingBanner and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiFloatingBanner)
			end
		} or nil,
		[SduiComponentType.Icon] = FFlagMigrateSduiIcon and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiIcon)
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
		[SduiComponentType.Rating] = FFlagSduiFoundationRating and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiRating)
			end
		} or nil,
		[SduiComponentType.Skeleton] = FFlagMigrateSduiSkeleton and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiSkeleton)
			end
		} or nil,
		[SduiComponentType.StatusBadge] = FFlagSduiFoundationStatusBadge and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiStatusBadge)
			end
		} or nil,
		[SduiComponentType.StatusIndicator] = FFlagSduiFoundationStatusIndicator and {
			getLazyComponent = function()
				return require(SduiFoundation.Components.SduiStatusIndicator)
			end
		} or nil
	}
end

return getComponentDefinitions

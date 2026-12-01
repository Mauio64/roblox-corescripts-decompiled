local module = require("@luauforge/deferred/hmx")
local module2 = require("@luauforge/deferred/hmV")
local module3 = require("@luauforge/deferred/hmQ")
local module4 = require("@luauforge/deferred/hns")

local sendUnifiedEventLog = module2.sendUnifiedEventLog
local unifiedEventLogEnums = module2.UnifiedEventLogEnums
local unifiedLoggingElementNameEnums = module2.Enums.UnifiedLoggingElementNameEnums
local unifiedEventLoggingUtils = module2.Utils.UnifiedEventLoggingUtils
local unifiedLoggingSurface = module3.Enums.UnifiedLoggingSurface

local frozen = table.freeze({
	InventoryHeader = "inventory_header",
	InventoryExclusiveTile = "inventory_exclusive_tile"
})

local v5 = {
	[frozen.InventoryHeader] = frozen.InventoryHeader,
	[frozen.InventoryExclusiveTile] = frozen.InventoryExclusiveTile
}

local function getUpsellMetadata(p2, p3, p4)
	local HttpService = game:GetService("HttpService")
	return HttpService:JSONEncode({
		entry_source = p2,
		item_id = p3,
		purchase_flow_uuid = p4
	})
end

return {
	EntrySource = frozen,
	setUpsellTargetAttributes = function(instance, AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE, AX_SPAWN_EFFECTS_PLUS_ITEM_ID)
		instance:SetAttribute("AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE", AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE)
		instance:SetAttribute("AX_SPAWN_EFFECTS_PLUS_ITEM_ID", AX_SPAWN_EFFECTS_PLUS_ITEM_ID)
	end,
	useUpsellImpressionTarget = function(p2, p3, p4)
		return module4(p3, p4, (module.useCallback(function(instance, p5)
			instance:SetAttribute("AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE", if p5 then p2 else nil)
			instance:SetAttribute("AX_SPAWN_EFFECTS_PLUS_ITEM_ID", nil)
		end, { p2 })))
	end,
	reportVisibleUpsellImpression = function(p2)
		local AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE = p2.visibleInstance:GetAttribute("AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE")
		local v6

		if type(AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE) == "string" then
			v6 = v5[AX_SPAWN_EFFECTS_PLUS_ENTRY_SOURCE]
		end

		if not v6 then
			return
		end

		local AX_SPAWN_EFFECTS_PLUS_ITEM_ID = p2.visibleInstance:GetAttribute("AX_SPAWN_EFFECTS_PLUS_ITEM_ID")

		if type(AX_SPAWN_EFFECTS_PLUS_ITEM_ID) ~= "string" then
			AX_SPAWN_EFFECTS_PLUS_ITEM_ID = nil
		end

		local screenSize = unifiedEventLoggingUtils.getScreenSize(p2.visibleInstance)
		local elementSizeAndPosition = unifiedEventLoggingUtils.getElementSizeAndPosition(p2.visibleInstance)
		local v8 = {
			action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION,
			surface = unifiedLoggingSurface.CUSTOMIZE,
			elementName = unifiedLoggingElementNameEnums.SPAWN_EFFECTS.PLUS.UPSELL_ENTRY,
			elementMetadata = 0,
			screenSizeWidth = 0,
			screenSizeHeight = 0,
			elementSizeWidth = 0,
			elementSizeHeight = 0,
			elementCoordinatesX = 0,
			elementCoordinatesY = 0,
			elementRelativePositionX = 0,
			elementRelativePositionY = 0
		}
		local HttpService = game:GetService("HttpService")
		v8.elementMetadata = HttpService:JSONEncode({
			entry_source = v6,
			item_id = AX_SPAWN_EFFECTS_PLUS_ITEM_ID,
			purchase_flow_uuid = nil
		})
		v8.screenSizeWidth = screenSize.screenSizeWidth
		v8.screenSizeHeight = screenSize.screenSizeHeight
		v8.elementSizeWidth = elementSizeAndPosition.elementSizeWidth
		v8.elementSizeHeight = elementSizeAndPosition.elementSizeHeight
		v8.elementCoordinatesX = elementSizeAndPosition.elementCoordinatesX
		v8.elementCoordinatesY = elementSizeAndPosition.elementCoordinatesY
		v8.elementRelativePositionX = elementSizeAndPosition.elementRelativePositionX
		v8.elementRelativePositionY = elementSizeAndPosition.elementRelativePositionY
		sendUnifiedEventLog(v8, p2.visibleInstance)
	end,
	sendUpsellClick = function(p2, p3, p4)
		local v7 = {
			action = unifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
			surface = unifiedLoggingSurface.CUSTOMIZE,
			elementName = unifiedLoggingElementNameEnums.SPAWN_EFFECTS.PLUS.UPSELL_ENTRY,
			elementMetadata = 0
		}
		local HttpService = game:GetService("HttpService")
		v7.elementMetadata = HttpService:JSONEncode({
			entry_source = p2,
			item_id = p3,
			purchase_flow_uuid = p4
		})
		sendUnifiedEventLog(v7)
	end
}

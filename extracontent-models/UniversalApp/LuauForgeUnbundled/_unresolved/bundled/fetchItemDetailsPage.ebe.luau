local module = require("@luauforge/bundled/ebc")
local sduiResponseType = module.SduiResponseType
local getSduiApiStore = module.getSduiApiStore
local sduiApiStorePostConfigContentType = module.SduiApiStorePostConfigContentType
local avatarScreen = require("@luauforge/bundled/ebb").Enums.AvatarScreen

local module2 = require("@luauforge/bundled/ebf")
local module3 = require("@luauforge/bundled/ebi")
local normalizeScreenSizeForWire = require("@luauforge/bundled/ebj").Utils.normalizeScreenSizeForWire

local function fetchItemDetailsPage(data, p2, p3)
	local marketplace_item_details_page = require("@luauforge/bundled/ebk").apppageplatform.marketplacecatalog.marketplace_item_details_page

	local clone = table.clone(data)
	clone.screenSize = normalizeScreenSizeForWire(data.screenSize)

	local v5 = p3 ~= nil and p3.forceRefresh == true
	getSduiApiStore().fetchIfNeeded({
		responseType = sduiResponseType.Protobuf,
		url = module2(),
		surfaceKey = avatarScreen.ItemDetails,
		configKey = module3(data.itemType, data.itemId, data.screenSize, data.entryContext),
		loadTimer = p2,
		apiProto = marketplace_item_details_page.MarketplaceItemDetailsPageResponse,
		postConfig = {
			body = clone,
			contentType = sduiApiStorePostConfigContentType.Json
		}
	}, v5)
end

return fetchItemDetailsPage

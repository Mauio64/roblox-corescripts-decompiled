local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

local PublishAssetAnalytics = {
	ItemType = { Asset = "Asset", Outfit = "Outfit" },
	Section = {
		BuyCreationPage = "buy_creation_page",
		BuyItemModal = "buy_item_modal",
		ProcessCompleteModal = "process_complete_modal"
	},
	Action = {
		FieldTouched = "field_touched",
		ButtonClicked = "button_clicked",
		PageLoad = "page_load"
	},
	Element = {
		Name = "name",
		Description = "description",
		X = "x",
		Expand = "expand",
		Buy = "buy",
		Cancel = "cancel"
	}
}

local itemType = nil
local itemSubType = nil

local function sendEvent(section: string, action: string, element: string?)
	RbxAnalyticsService:SendEventDeferred("client", "publish_avatar_prompt", "iec_funnel_user_creation", {
		section = section,
		action = action,
		element = element,
		itemType = itemType,
		itemSubType = itemSubType,
		universeid = tostring(game.GameId),
		placeid = tostring(game.PlaceId),
		sessionid = RbxAnalyticsService:GetSessionId()
	})
end

function PublishAssetAnalytics.setItemDetails(p: string?, p2: string?)
	itemType = p
	itemSubType = p2
end

function PublishAssetAnalytics.sendPageLoad(p)
	sendEvent(p, PublishAssetAnalytics.Action.PageLoad)
end

function PublishAssetAnalytics.sendFieldTouched(section, element)
	sendEvent(section, PublishAssetAnalytics.Action.FieldTouched, element)
end

function PublishAssetAnalytics.sendButtonClicked(section, element)
	sendEvent(section, PublishAssetAnalytics.Action.ButtonClicked, element)
end

return PublishAssetAnalytics

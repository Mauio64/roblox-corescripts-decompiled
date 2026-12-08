local RbxAnalyticsService = game:GetService("RbxAnalyticsService")

local v5 = {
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

local v6 = nil
local v7 = nil

local function sendEvent(p2, p3, p4)
	RbxAnalyticsService:SendEventDeferred("client", "publish_avatar_prompt", "iec_funnel_user_creation", {
		section = p2,
		action = p3,
		element = p4,
		itemType = v6,
		itemSubType = v7,
		universeid = tostring(game.GameId),
		placeid = tostring(game.PlaceId),
		sessionid = RbxAnalyticsService:GetSessionId()
	})
end

function v5.setItemDetails(p2, p3)
	v6 = p2
	v7 = p3
end

function v5.sendPageLoad(p2)
	sendEvent(p2, v5.Action.PageLoad)
end

function v5.sendFieldTouched(p2, p3)
	sendEvent(p2, v5.Action.FieldTouched, p3)
end

function v5.sendButtonClicked(p2, p3)
	sendEvent(p2, v5.Action.ButtonClicked, p3)
end

return v5

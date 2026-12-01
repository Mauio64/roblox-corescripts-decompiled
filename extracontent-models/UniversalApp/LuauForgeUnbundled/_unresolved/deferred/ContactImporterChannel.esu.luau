local module = require("@luauforge/deferred/eqD")

local useBeginContactImporter = require("@luauforge/deferred/esv").useBeginContactImporter
local analytics = require("@luauforge/deferred/esw").Analytics

local eventNames = require("@luauforge/deferred/eqM").EventNames

local useLocalization = require("@luauforge/deferred/erY").Hooks.useLocalization

local fFlagConnectionChannelsTileSize = require("@luauforge/deferred/eqR").FFlagConnectionChannelsTileSize

require("@luauforge/deferred/esx")

local function ContactImporterChannel(props)
	local component = props.component
	local componentUIProps = props.componentUIProps
	local fireAnalyticsEvent = props.fireAnalyticsEvent

	local v5, v6 = useBeginContactImporter({
		entryPoint = analytics.EntryPoints.AddFriends
	})

	local v7 = module.useCallback(function()
		fireAnalyticsEvent(eventNames.CIBtnClick)
		v6()
	end, { fireAnalyticsEvent, v6 })

	local v8 = module.useCallback(function()
		fireAnalyticsEvent(eventNames.CIBtnImpression)
	end, { fireAnalyticsEvent })

	local v9 = useLocalization({
		contactTitle = "Feature.AddFriends.Label.ContactsTile"
	})

	return module.createElement(component, {
		icon = fFlagConnectionChannelsTileSize and "square-person" or "icons/menu/contacts_large",
		title = v9.contactTitle,
		text = nil,
		onActivated = v7,
		onMounted = v8,
		componentUIProps = componentUIProps,
		isVisible = v6 and true or false
	})
end

return ContactImporterChannel

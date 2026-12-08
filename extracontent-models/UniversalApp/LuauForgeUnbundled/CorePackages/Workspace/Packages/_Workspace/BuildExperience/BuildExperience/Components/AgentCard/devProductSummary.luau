local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/activityLabelHelpers")
local FFlagBuildExperienceMonetizationNativeUI = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationNativeUI")

local FFlagCreatorAgentChatMonetizationToolHelpers = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagCreatorAgentChatMonetizationToolHelpers")

local FFlagBuildExperienceMonetizationCardFixes = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationCardFixes")

local LocalizationService = game:GetService("LocalizationService")
local numberLocalization = Localization.NumberLocalization

local v5 = {
	title = LocalizationStrings.AGENT_DEV_PRODUCT_TITLE,
	create = LocalizationStrings.AGENT_DEV_PRODUCT_CREATE,
	update = LocalizationStrings.AGENT_DEV_PRODUCT_UPDATE,
	activate = LocalizationStrings.AGENT_DEV_PRODUCT_ACTIVATE,
	deactivate = LocalizationStrings.AGENT_DEV_PRODUCT_DEACTIVATE
}

local v6 = {
	gamePass = {
		title = LocalizationStrings.AGENT_GAME_PASS_TITLE,
		create = LocalizationStrings.AGENT_GAME_PASS_CREATE,
		update = LocalizationStrings.AGENT_GAME_PASS_UPDATE,
		activate = LocalizationStrings.AGENT_GAME_PASS_ACTIVATE,
		deactivate = LocalizationStrings.AGENT_GAME_PASS_DEACTIVATE
	},
	subscription = {
		title = LocalizationStrings.AGENT_SUBSCRIPTION_TITLE,
		create = LocalizationStrings.AGENT_SUBSCRIPTION_CREATE,
		update = LocalizationStrings.AGENT_SUBSCRIPTION_UPDATE,
		activate = LocalizationStrings.AGENT_SUBSCRIPTION_ACTIVATE,
		deactivate = LocalizationStrings.AGENT_SUBSCRIPTION_DEACTIVATE,
		deactivateCancelRenewals = LocalizationStrings.AGENT_SUBSCRIPTION_DEACTIVATE_CANCEL_RENEWALS,
		delete = LocalizationStrings.AGENT_SUBSCRIPTION_DELETE
	}
}

local v7 = {
	consumable = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_CONSUMABLE,
	currency = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_CURRENCY,
	durable = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_DURABLE
}

local function idActionKey(p2, p3)
	if p3.action == "create" or p3.action == "update" or p3.action == "title" then
		return nil
	end

	if p3.action == "deactivate" and p3.cancelRenewals == true and p2.deactivateCancelRenewals ~= nil then
		return p2.deactivateCancelRenewals
	end

	return p2[p3.action]
end

local function itemIdText(p2)
	return p2.itemId or tostring(p2.productId)
end

local function formatSummary(object, p2, p3)
	return object:Format(p2, p3)
end

local function formatPrice(p2)
	return numberLocalization.localize(tostring(p2), LocalizationService.RobloxLocaleId)
end

local function kindText(data, object)
	local AGENT_SUBSCRIPTION_PRODUCT_TYPE = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE
	local v10 = if data.itemKind == nil then v5 else v6[data.itemKind] or v5

	return formatSummary(object, AGENT_SUBSCRIPTION_PRODUCT_TYPE, {
		PRODUCT_TYPE = object:Format(v10.title, {})
	})
end

local function appendSubscriptionProductType(list, data, object)
	if data.itemKind ~= "subscription" or data.productType == nil then
		return
	end

	local v8 = v7[data.productType]

	if v8 == nil then
		return
	end

	table.insert(
		list,
		formatSummary(object, LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE, {
			PRODUCT_TYPE = object:Format(v8, {})
		})
	)
end

local function devProductSummaryText(data, object, p2, p3)
	local action = data.action

	if action == "create" then
		local name = data.name or p2

		if data.priceInRobux ~= nil then
			local priceInRobux = data.priceInRobux
			p3 = numberLocalization.localize(tostring(priceInRobux), LocalizationService.RobloxLocaleId)
		end

		if FFlagBuildExperienceMonetizationNativeUI then
			local formatted = object:Format(LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, {
				PRICE = p3
			})

			if FFlagBuildExperienceMonetizationCardFixes then
				return `{formatted}\n{kindText(data, object)}`
			end

			return formatted
		else
			local v8 = { formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_CREATE, {
					NAME = name,
					PRICE = p3
				}) }

			if data.description ~= nil then
				table.insert(
					v8,
					formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
						DESCRIPTION = data.description
					})
				)
			end

			return table.concat(v8, "\n")
		end
	elseif action == "update" then
		local productId = tostring(data.productId)
		local v8 = { formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_UPDATE, {
				PRODUCT_ID = productId
			}) }

		if data.name ~= nil then
			table.insert(v8, formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_NAME, {
				NAME = data.name
			}))
		end

		if data.description ~= nil then
			table.insert(
				v8,
				formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
					DESCRIPTION = data.description
				})
			)
		end

		if data.priceInRobux ~= nil then
			local priceInRobux = data.priceInRobux
			local localize = numberLocalization.localize(
				tostring(priceInRobux),
				LocalizationService.RobloxLocaleId
			)

			table.insert(v8, formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, {
				PRICE = localize
			}))
		end

		return table.concat(v8, "\n")
	else
		if action == "activate" then
			local productId = tostring(data.productId)
			return formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_ACTIVATE, {
				PRODUCT_ID = productId
			})
		end

		if action ~= "deactivate" then
			return formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_MANAGE, {})
		end

		local productId = tostring(data.productId)
		return formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_DEACTIVATE, {
			PRODUCT_ID = productId
		})
	end
end

local function itemSummaryText(data, p2, p3, p4)
	local action = data.action
	local v8 = if data.itemKind == nil then v5 else v6[data.itemKind] or v5

	if action == "create" then
		local name = data.name or p3

		if data.priceInRobux ~= nil then
			local priceInRobux = data.priceInRobux
			p4 = numberLocalization.localize(tostring(priceInRobux), LocalizationService.RobloxLocaleId)
		end

		local v9

		if FFlagBuildExperienceMonetizationNativeUI then
			v9 = { formatSummary(p2, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, { PRICE = p4 }) }
		else
			v9 = { formatSummary(p2, v8.create, { NAME = name, PRICE = p4 }) }
		end

		if FFlagBuildExperienceMonetizationCardFixes and FFlagBuildExperienceMonetizationNativeUI then
			table.insert(v9, kindText(data, p2))
		end

		appendSubscriptionProductType(v9, data, p2)

		if FFlagBuildExperienceMonetizationNativeUI then
			return table.concat(v9, "\n")
		end

		if data.description ~= nil then
			table.insert(
				v9,
				formatSummary(p2, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
					DESCRIPTION = data.description
				})
			)
		end

		return table.concat(v9, "\n")
	elseif action == "update" then
		local v9 = { formatSummary(p2, v8.update, {
				PRODUCT_ID = data.itemId or tostring(data.productId)
			}) }

		if data.name ~= nil then
			table.insert(v9, formatSummary(p2, LocalizationStrings.AGENT_DEV_PRODUCT_NAME, {
				NAME = data.name
			}))
		end

		if data.description ~= nil then
			table.insert(
				v9,
				formatSummary(p2, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
					DESCRIPTION = data.description
				})
			)
		end

		if data.priceInRobux ~= nil then
			local priceInRobux = data.priceInRobux
			local localize = numberLocalization.localize(
				tostring(priceInRobux),
				LocalizationService.RobloxLocaleId
			)

			table.insert(v9, formatSummary(p2, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, {
				PRICE = localize
			}))
		end

		return table.concat(v9, "\n")
	else
		local v9

		if not (data.action == "create" or data.action == "update" or data.action == "title") then
			if
				data.action == "deactivate"
				and data.cancelRenewals == true
				and v8.deactivateCancelRenewals ~= nil
			then
				v9 = v8.deactivateCancelRenewals
			else
				v9 = v8[data.action]
			end
		end

		if v9 == nil then
			return formatSummary(p2, LocalizationStrings.AGENT_DEV_PRODUCT_MANAGE, {})
		end

		return formatSummary(p2, v9, {
			PRODUCT_ID = data.itemId or tostring(data.productId)
		})
	end
end

return {
	summaryKeys = function(p2)
		local v8

		if p2.itemKind == nil then
			v8 = v5
			return v8
		end

		v8 = v6[p2.itemKind]

		if v8 then
			return v8
		end

		return v5
	end,
	createCardTitle = function(p2, p3, p4, price)
		local AGENT_MONETIZATION_CREATE_TITLE = LocalizationStrings.AGENT_MONETIZATION_CREATE_TITLE
		local v9 = {
			NAME = p2.name or p4,
			PRICE = 0
		}

		if p2.priceInRobux ~= nil then
			local priceInRobux = p2.priceInRobux
			price = numberLocalization.localize(tostring(priceInRobux), LocalizationService.RobloxLocaleId)
		end

		v9.PRICE = price
		return formatSummary(p3, AGENT_MONETIZATION_CREATE_TITLE, v9)
	end,
	summaryText = function(p2, p3, p4, p5)
		if FFlagCreatorAgentChatMonetizationToolHelpers or p2.itemKind ~= nil then
			return itemSummaryText(p2, p3, p4, p5)
		end

		return devProductSummaryText(p2, p3, p4, p5)
	end,
	usesCreateCardLayout = function(p2)
		return FFlagBuildExperienceMonetizationCardFixes and FFlagBuildExperienceMonetizationNativeUI and p2.action == "create"
	end,
	cardText = function(data, object, p2, price)
		if FFlagBuildExperienceMonetizationCardFixes and FFlagBuildExperienceMonetizationNativeUI and data.action == "create" then
			local AGENT_MONETIZATION_CREATE_TITLE = LocalizationStrings.AGENT_MONETIZATION_CREATE_TITLE
			local v8 = {
				NAME = data.name or p2,
				PRICE = 0
			}

			if data.priceInRobux ~= nil then
				local priceInRobux = data.priceInRobux
				price = numberLocalization.localize(
					tostring(priceInRobux),
					LocalizationService.RobloxLocaleId
				)
			end

			v8.PRICE = price
			local formatted = object:Format(AGENT_MONETIZATION_CREATE_TITLE, v8)

			if data.description == nil or data.description == "" then
				return formatted
			end

			return `{formatted}\n{data.description}`
		else
			local v8

			if FFlagCreatorAgentChatMonetizationToolHelpers or data.itemKind ~= nil then
				v8 = itemSummaryText(data, object, p2, price)
			else
				v8 = devProductSummaryText(data, object, p2, price)
			end

			if FFlagBuildExperienceMonetizationNativeUI and data.action == "create" then
				return `{data.name or p2}\n{v8}`
			end

			return v8
		end
	end
}

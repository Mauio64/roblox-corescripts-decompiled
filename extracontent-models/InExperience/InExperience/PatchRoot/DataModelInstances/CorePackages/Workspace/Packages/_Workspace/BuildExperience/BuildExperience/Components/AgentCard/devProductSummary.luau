local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Localization = require(parent.Localization)
require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
require(BuildExperience.Components.Chat.activityLabelHelpers)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)

local FFlagCreatorAgentChatMonetizationToolHelpers = require(BuildExperience.Flags.FFlagCreatorAgentChatMonetizationToolHelpers)

local FFlagBuildExperienceMonetizationCardFixes = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationCardFixes)

local LocalizationService = game:GetService("LocalizationService")
local NumberLocalization = Localization.NumberLocalization

local v = {
	title = LocalizationStrings.AGENT_DEV_PRODUCT_TITLE,
	create = LocalizationStrings.AGENT_DEV_PRODUCT_CREATE,
	update = LocalizationStrings.AGENT_DEV_PRODUCT_UPDATE,
	activate = LocalizationStrings.AGENT_DEV_PRODUCT_ACTIVATE,
	deactivate = LocalizationStrings.AGENT_DEV_PRODUCT_DEACTIVATE
}

local v2 = {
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

local v3 = {
	consumable = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_CONSUMABLE,
	currency = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_CURRENCY,
	durable = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE_DURABLE
}

local function idActionKey(p, data) -- 1 equivalent call inferred from this helper
	if data.action == "create" or data.action == "update" or data.action == "title" then
		return nil
	end

	if data.action == "deactivate" and data.cancelRenewals == true and p.deactivateCancelRenewals ~= nil then
		return p.deactivateCancelRenewals
	end

	return p[data.action]
end

local function itemIdText(data) -- 2 equivalent calls inferred from this helper
	return data.itemId or tostring(data.productId)
end

local function formatSummary(object, p: string, p2) -- 1 equivalent call inferred from this helper
	return object:Format(p, p2)
end

local function formatPrice(priceInRobux: number) -- 5 equivalent calls inferred from this helper
	return NumberLocalization.localize(tostring(priceInRobux), LocalizationService.RobloxLocaleId)
end

local function kindText(data, object)
	local AGENT_SUBSCRIPTION_PRODUCT_TYPE = LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE
	local v4

	if data.itemKind == nil then
		v4 = v
	else
		v4 = v2[data.itemKind] or v
	end

	return formatSummary(object, AGENT_SUBSCRIPTION_PRODUCT_TYPE, {
		PRODUCT_TYPE = object:Format(v4.title, {})
	})
end

local function createCardTitle(data, p, p2: string, price: string) -- 1 equivalent call inferred from this helper
	local AGENT_MONETIZATION_CREATE_TITLE = LocalizationStrings.AGENT_MONETIZATION_CREATE_TITLE
	local v4 = {
		NAME = data.name or p2,
		PRICE = 0
	}

	if data.priceInRobux ~= nil then
		price = formatPrice(data.priceInRobux) -- inferred equivalent call
	end

	v4.PRICE = price
	return formatSummary(p, AGENT_MONETIZATION_CREATE_TITLE, v4)
end

local function appendSubscriptionProductType(list, data, object)
	if data.itemKind ~= "subscription" or data.productType == nil then
		return
	end

	local v4 = v3[data.productType]

	if v4 == nil then
		return
	end

	table.insert(
		list,
		formatSummary(object, LocalizationStrings.AGENT_SUBSCRIPTION_PRODUCT_TYPE, {
			PRODUCT_TYPE = object:Format(v4, {})
		})
	)
end

local function devProductSummaryText(data, object, p: string, price: string)
	local action = data.action

	if action == "create" then
		local name = data.name or p

		if data.priceInRobux ~= nil then
			price = formatPrice(data.priceInRobux) -- inferred equivalent call
		end

		if FFlagBuildExperienceMonetizationNativeUI then
			local v4 = formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, { -- inferred equivalent call
				PRICE = price
			})

			if FFlagBuildExperienceMonetizationCardFixes then
				return `{v4}\n{kindText(data, object)}`
			end

			return v4
		else
			local v4 = { formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_CREATE, {
					NAME = name,
					PRICE = price
				}) }

			if data.description ~= nil then
				table.insert(
					v4,
					formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
						DESCRIPTION = data.description
					})
				)
			end

			return table.concat(v4, "\n")
		end
	elseif action == "update" then
		local productId = tostring(data.productId)
		local v4 = { formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_UPDATE, {
				PRODUCT_ID = productId
			}) }

		if data.name ~= nil then
			table.insert(v4, formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_NAME, {
				NAME = data.name
			}))
		end

		if data.description ~= nil then
			table.insert(
				v4,
				formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
					DESCRIPTION = data.description
				})
			)
		end

		if data.priceInRobux ~= nil then
			local price2 = formatPrice(data.priceInRobux) -- inferred equivalent call
			table.insert(v4, formatSummary(object, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, {
				PRICE = price2
			}))
		end

		return table.concat(v4, "\n")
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

local function itemSummaryText(data, p, p2: string, price: string)
	local action = data.action
	local v4

	if data.itemKind == nil then
		v4 = v
	else
		v4 = v2[data.itemKind] or v
	end

	if action == "create" then
		local name = data.name or p2

		if data.priceInRobux ~= nil then
			price = formatPrice(data.priceInRobux) -- inferred equivalent call
		end

		local v5

		if FFlagBuildExperienceMonetizationNativeUI then
			v5 = { formatSummary(p, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, {
					PRICE = price
				}) }
		else
			v5 = { formatSummary(p, v4.create, { NAME = name, PRICE = price }) }
		end

		if FFlagBuildExperienceMonetizationCardFixes and FFlagBuildExperienceMonetizationNativeUI then
			table.insert(v5, kindText(data, p))
		end

		appendSubscriptionProductType(v5, data, p)

		if FFlagBuildExperienceMonetizationNativeUI then
			return table.concat(v5, "\n")
		end

		if data.description ~= nil then
			table.insert(
				v5,
				formatSummary(p, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
					DESCRIPTION = data.description
				})
			)
		end

		return table.concat(v5, "\n")
	elseif action == "update" then
		local v5 = { formatSummary(p, v4.update, { PRODUCT_ID = itemIdText(data) }) } -- inferred equivalent call

		if data.name ~= nil then
			table.insert(v5, formatSummary(p, LocalizationStrings.AGENT_DEV_PRODUCT_NAME, {
				NAME = data.name
			}))
		end

		if data.description ~= nil then
			table.insert(
				v5,
				formatSummary(p, LocalizationStrings.AGENT_DEV_PRODUCT_DESCRIPTION, {
					DESCRIPTION = data.description
				})
			)
		end

		if data.priceInRobux ~= nil then
			local price2 = formatPrice(data.priceInRobux) -- inferred equivalent call
			table.insert(v5, formatSummary(p, LocalizationStrings.AGENT_DEV_PRODUCT_PRICE, {
				PRICE = price2
			}))
		end

		return table.concat(v5, "\n")
	else
		local v5 = idActionKey(v4, data) -- inferred equivalent call

		if v5 == nil then
			return formatSummary(p, LocalizationStrings.AGENT_DEV_PRODUCT_MANAGE, {})
		end

		return formatSummary(p, v5, { PRODUCT_ID = itemIdText(data) }) -- inferred equivalent call
	end
end

local function summaryText(data, p, p2: string, price: string) -- 1 equivalent call inferred from this helper
	if FFlagCreatorAgentChatMonetizationToolHelpers or data.itemKind ~= nil then
		return itemSummaryText(data, p, p2, price)
	end

	return devProductSummaryText(data, p, p2, price)
end

local DevProductSummary = {}

function DevProductSummary.summaryKeys(p)
	local v4

	if p.itemKind == nil then
		return v
	end

	v4 = v2[p.itemKind]
	return v4 or v
end

DevProductSummary.createCardTitle = createCardTitle
DevProductSummary.summaryText = summaryText

function DevProductSummary.usesCreateCardLayout(p)
	return FFlagBuildExperienceMonetizationCardFixes
		and FFlagBuildExperienceMonetizationNativeUI
		and p.action == "create"
end

function DevProductSummary.cardText(data, p, p2: string, price: string)
	if
		FFlagBuildExperienceMonetizationCardFixes
		and FFlagBuildExperienceMonetizationNativeUI
		and data.action == "create"
	then
		local cardTitle = createCardTitle(data, p, p2, price) -- inferred equivalent call

		if data.description == nil or data.description == "" then
			return cardTitle
		end

		return `{cardTitle}\n{data.description}`
	else
		local v4 = summaryText(data, p, p2, price) -- inferred equivalent call

		if FFlagBuildExperienceMonetizationNativeUI and data.action == "create" then
			return `{data.name or p2}\n{v4}`
		end

		return v4
	end
end

return DevProductSummary

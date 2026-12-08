local HttpService = game:GetService("HttpService")

local module = require("@luauforge/deferred/gRA")
local module2 = require("@luauforge/deferred/gRL")
local module3 = require("@luauforge/deferred/gRk")
local module4 = require("@luauforge/deferred/gRB")
local module5 = require("@luauforge/deferred/gQV")
local useNotApprovedPageContext = require("@luauforge/deferred/gRh").useNotApprovedPageContext

require("@luauforge/deferred/gQN")

local module6 = require("@luauforge/deferred/gQQ")
local useMemo = module6.useMemo

local view = require("@luauforge/deferred/gQR").View

require("@luauforge/deferred/gQU")

local constants = require("@luauforge/deferred/gQL").Constants

local module7 = require("@luauforge/deferred/gRm")
local module8 = require("@luauforge/deferred/gRo")

local v5 = { TEXT = "text", IMAGE = "image" }

local function ViolationEvidence(p2)
	local translations = useNotApprovedPageContext().translations

	local violation = p2.moderationDetail.violation
	local beginDate = p2.moderationDetail.beginDate

	if not violation then
		return nil
	end

	local v6 = useMemo(function()
		return module3.filterForVisibleElements(violation.evidence.elements)
	end, { violation.evidence.elements })

	local v7 = useMemo(function()
		local children = {}

		for k, v8 in v6 do
			if v8.type ~= "text" then
				continue
			end

			local v9 = v8.text

			if module8 and v8.textKey then
				v9 = translations[v8.textKey .. "_" .. v8.labelKey]

				if not v9 or v9 == "" then
					module5({
						eventType = constants.EVENT_TYPES.MissingTranslation,
						additionalInfo = HttpService:JSONEncode({
							key = v8.textKey,
							params = v8.textKeyParameters
						})
					})

					v9 = v8.textKey
				end
			end

			local createElement = module6.createElement
			local v11 = {
				fieldLabel = translations[v8.labelKey],
				fieldValue = 0,
				layoutOrder = 0
			}

			if not module8 then
				v9 = v8.text
			end

			v11.fieldValue = v9
			v11.layoutOrder = k
			table.insert(children, createElement(module, v11))
		end

		return children
	end, { v6 })

	local url = nil

	if module7 then
		for k, v9 in v6 do
			if v9.type == "image" then
				url = v9.url
				break
			end
		end
	end

	local createElement = module6.createElement

	local v10 = if url then module6.createElement(module2, {
		url = url,
		layoutOrder = 1
	}) else nil
	return createElement(view, {
		tag = "size-full-0 auto-y col gap-small",
		LayoutOrder = 1
	}, {
		EvidenceImage = v10,
		Elements = module6.createElement(
			view,
			{ tag = "size-full-0 auto-y col gap-small", LayoutOrder = 2 },
			unpack(v7)
		),
		ReviewDate = module6.createElement(module, {
			fieldLabel = translations.dateReviewedLabel,
			fieldValue = module4(beginDate, translations),
			layoutOrder = 3
		})
	})
end

return {
	getIsVisible = function(p2)
		return module3.isVisibleInView(p2.violation)
	end,
	renderComponent = module6.memo(ViolationEvidence)
}

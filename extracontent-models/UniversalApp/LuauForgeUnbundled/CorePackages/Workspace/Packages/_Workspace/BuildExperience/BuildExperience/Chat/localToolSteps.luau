local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local FFlagBuildExperienceDevProductRecovery = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceDevProductRecovery")

local function getAnswerTexts(data)
	local answerTexts = {}

	if data.customResponseText ~= nil then
		table.insert(answerTexts, data.customResponseText)
		return answerTexts
	end

	local selectedOptionId = data.selectedOptionId

	for k, option in data.question.options do
		local v5

		if typeof(selectedOptionId) == "table" then
			v5 = table.find(selectedOptionId, option.id) ~= nil
		else
			v5 = selectedOptionId == option.id
		end

		if v5 then
			table.insert(answerTexts, option.title)
		end
	end

	return answerTexts
end

local function getAnswers(item)
	local answers = {}

	if item.isActive then
		return answers
	end

	local answeredPrompts = item.answeredPrompts or {}

	for k, v5 in item.answerStackPrompt ~= nil and { item.answerStackPrompt } or answeredPrompts do
		table.insert(answers, {
			question = v5.question.question,
			answers = getAnswerTexts(v5)
		})
	end

	return answers
end

local function areFieldsEqual(devProduct, devProduct2): boolean
	if devProduct == devProduct2 then
		return true
	end

	if devProduct == nil or devProduct2 == nil then
		return false
	end

	for k, item in devProduct do
		if devProduct2[k] ~= item then
			return false
		end
	end

	for k in devProduct2 do
		if devProduct[k] == nil then
			return false
		end
	end

	return true
end

local v5 = {
	manage_developer_product = "manage_developer_product",
	manage_game_pass = "manage_game_pass",
	manage_subscription = "manage_subscription",
	manage_monetization = "manage_monetization"
}

local function getProductToolName(data)
	local rawInput = data.rawInput
	local v6 = { data.title, data.kind }

	if typeof(rawInput) == "table" then
		table.insert(v6, rawInput.name)
		table.insert(v6, rawInput.toolName)
	end

	for k, v7 in v6 do
		if typeof(v7) == "string" and v5[string.lower(v7)] ~= nil then
			return v5[string.lower(v7)]
		end
	end

	return nil
end

return {
	areStepsEqual = function(items, items2): boolean
		if items == items2 then
			return true
		end

		if items == nil or items2 == nil then
			return false
		end

		for k, item in items do
			local item2 = items2[k]

			if
				item2 == nil
				or item.isWaiting ~= item2.isWaiting
				or item.isFailed ~= item2.isFailed
				or not areFieldsEqual(item.devProduct, item2.devProduct)
			then
				return false
			end

			local plan = item.plan
			local plan2 = item2.plan

			if
				plan ~= plan2
				and (plan == nil or plan2 == nil or plan.title ~= plan2.title or plan.summary ~= plan2.summary or plan.textContent ~= plan2.textContent or plan.isDefaultTitle ~= plan2.isDefaultTitle)
			then
				return false
			end

			local answers = item.answers
			local answers2 = item2.answers

			if (answers == nil) ~= (answers2 == nil) then
				return false
			end

			if not (answers ~= nil and answers2 ~= nil) then
				continue
			end

			if #answers ~= #answers2 then
				return false
			end

			for k2, answer in answers do
				local answer2 = answers2[k2]

				if
					answer.question ~= answer2.question
					or table.concat(answer.answers, "\n") ~= table.concat(answer2.answers, "\n")
				then
					return false
				end
			end
		end

		for k in items2 do
			if items[k] == nil then
				return false
			end
		end

		return true
	end,
	getPlanBody = function(data)
		local v6 = {}

		if data.isDefaultTitle ~= true and data.title ~= "" then
			table.insert(v6, data.title)
		end

		if data.summary ~= nil and data.summary ~= "" then
			table.insert(v6, data.summary)
		end

		local v7 = if #v6 > 0 then table.concat(v6, "\n\n") else nil
		local v8 = if data.textContent ~= "" then data.textContent else nil
		return { text = v7, markdown = v8 }
	end,
	getPromptToolName = function(p2)
		if p2 == nil then
			return nil
		end

		if CreatorAgentChat.StudioAskUserTool.toolCallLooksLikeAskUser(p2) then
			return CreatorAgentChat.StudioAskUserTool.TOOL_NAME
		end

		if CreatorAgentChat.StudioProposePlanTool.toolCallLooksLikeProposePlan(p2) then
			return CreatorAgentChat.StudioProposePlanTool.TOOL_NAME
		end

		return nil
	end,
	getDevProductToolName = function(p2)
		local v6 = if p2 ~= nil then getProductToolName(p2) else nil

		if v6 == nil or p2 == nil or typeof(p2.rawInput) ~= "table" then
			return nil
		end

		local action = p2.rawInput.action

		if typeof(action) == "string" and string.lower(action) ~= "list" then
			return v6
		end

		return nil
	end,
	fromSegments = function(items)
		local result = { isWaiting = false }
		local v6 = {}

		for k, item in items do
			if item.isActive then
				result.isWaiting = true
			end

			for k2, v7 in getAnswers(item) do
				table.insert(v6, v7)
			end

			local planProposal = item.planProposal

			if planProposal == nil or item.isActive then
				continue
			end

			result.plan = planProposal
		end

		if #v6 > 0 then
			result.answers = v6
		end

		return result
	end,
	fromDevProduct = function(devProduct, p2, p3, p4)
		local devProductProposal = if p2 ~= nil then p2.devProductProposal else nil

		if p2 == nil or devProductProposal == nil then
			local v6 = p3 and not p4

			if v6 then
				devProduct = nil
			end

			return { isWaiting = v6, devProduct = devProduct }
		else
			if p2.isActive then
				return { isWaiting = true }
			end

			local v6

			if devProductProposal.isApproved == true then
				v6 = if FFlagBuildExperienceDevProductRecovery then devProductProposal.isPending == true else not p4
			else
				v6 = false
			end

			return {
				isWaiting = v6,
				devProduct = devProduct,
				isFailed = not v6 and devProductProposal.hasError == true or nil
			}
		end
	end,
	keepsCard = function(p2): boolean
		if p2.isActive then
			return true
		end

		if p2.planProposal == nil then
			return false
		end

		return p2.planProposal.feedbackText ~= nil
	end
}

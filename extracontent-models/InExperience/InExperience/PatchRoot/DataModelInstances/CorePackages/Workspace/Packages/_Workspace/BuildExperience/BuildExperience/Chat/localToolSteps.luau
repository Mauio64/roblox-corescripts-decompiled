local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)

require(script.Parent.chatTypes)
local FFlagBuildExperienceDevProductRecovery = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)

local function getAnswerTexts(data)
	local answerTexts = {}

	if data.customResponseText ~= nil then
		table.insert(answerTexts, data.customResponseText)
		return answerTexts
	end

	local selectedOptionId = data.selectedOptionId

	for _, option in data.question.options do
		local v

		if typeof(selectedOptionId) == "table" then
			v = table.find(selectedOptionId, option.id) ~= nil
		else
			v = selectedOptionId == option.id
		end

		if v then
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

	for _, v in item.answerStackPrompt ~= nil and { item.answerStackPrompt } or answeredPrompts do
		table.insert(answers, { question = v.question.question, answers = getAnswerTexts(v) })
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

local v = {
	manage_developer_product = "manage_developer_product",
	manage_game_pass = "manage_game_pass",
	manage_subscription = "manage_subscription",
	manage_monetization = "manage_monetization"
}

local function getProductToolName(data)
	local rawInput = data.rawInput
	local v2 = { data.title, data.kind }

	if typeof(rawInput) == "table" then
		table.insert(v2, rawInput.name)
		table.insert(v2, rawInput.toolName)
	end

	for _, v3 in v2 do
		if typeof(v3) == "string" and v[string.lower(v3)] ~= nil then
			return v[string.lower(v3)]
		end
	end

	return nil
end

local LocalToolSteps = {}

function LocalToolSteps.areStepsEqual(items, items2): boolean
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
end

function LocalToolSteps.getPlanBody(data)
	local v2 = {}

	if data.isDefaultTitle ~= true and data.title ~= "" then
		table.insert(v2, data.title)
	end

	if data.summary ~= nil and data.summary ~= "" then
		table.insert(v2, data.summary)
	end

	local text

	if #v2 > 0 then
		text = table.concat(v2, "\n\n")
	end

	local markdown

	if data.textContent ~= "" then
		markdown = data.textContent
	end

	return { text = text, markdown = markdown }
end

function LocalToolSteps.getPromptToolName(p)
	if p == nil then
		return nil
	end

	if CreatorAgentChat.StudioAskUserTool.toolCallLooksLikeAskUser(p) then
		return CreatorAgentChat.StudioAskUserTool.TOOL_NAME
	end

	if CreatorAgentChat.StudioProposePlanTool.toolCallLooksLikeProposePlan(p) then
		return CreatorAgentChat.StudioProposePlanTool.TOOL_NAME
	end

	return nil
end

function LocalToolSteps.getDevProductToolName(p)
	local selected

	if p ~= nil then
		selected = getProductToolName(p)
	end

	if selected == nil or p == nil or typeof(p.rawInput) ~= "table" then
		return nil
	end

	local action = p.rawInput.action

	if typeof(action) == "string" and string.lower(action) ~= "list" then
		return selected
	end

	return nil
end

function LocalToolSteps.fromSegments(items)
	local result = { isWaiting = false }
	local answers = {}

	for _, item in items do
		if item.isActive then
			result.isWaiting = true
		end

		for _, v2 in getAnswers(item) do
			table.insert(answers, v2)
		end

		local planProposal = item.planProposal

		if planProposal == nil or item.isActive then
			continue
		end

		result.plan = planProposal
	end

	if #answers > 0 then
		result.answers = answers
	end

	return result
end

function LocalToolSteps.fromDevProduct(devProduct, p, flag: boolean, flag2: boolean)
	local devProductProposal

	if p ~= nil then
		devProductProposal = p.devProductProposal
	end

	if p == nil or devProductProposal == nil then
		local isWaiting = flag and not flag2

		if isWaiting then
			devProduct = nil
		end

		return { isWaiting = isWaiting, devProduct = devProduct }
	else
		if p.isActive then
			return { isWaiting = true }
		end

		local isWaiting

		if devProductProposal.isApproved == true then
			if FFlagBuildExperienceDevProductRecovery then
				isWaiting = devProductProposal.isPending == true
			else
				isWaiting = not flag2
			end
		else
			isWaiting = false
		end

		return {
			isWaiting = isWaiting,
			devProduct = devProduct,
			isFailed = not isWaiting and devProductProposal.hasError == true or nil
		}
	end
end

function LocalToolSteps.keepsCard(p): boolean
	if p.isActive then
		return true
	end

	return p.planProposal ~= nil and p.planProposal.feedbackText ~= nil
end

return LocalToolSteps

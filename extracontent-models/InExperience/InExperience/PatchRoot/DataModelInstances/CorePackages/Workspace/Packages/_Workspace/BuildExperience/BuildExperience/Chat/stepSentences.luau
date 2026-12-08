local BuildExperience = script:FindFirstAncestor("BuildExperience")

local FFlagBuildExperienceTurnWorkTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceTurnWorkTelemetry)
require(script.Parent.chatTypes)
local thoughtHeading = require(script.Parent.thoughtHeading)

local function normalize(value: string)
	local v = string.lower(value)
	local v2 = string.gsub(v, "[%p%c]", " ")
	local v3 = string.gsub(v2, "%s+", " ")
	return (string.match(v3, "^%s*(.-)%s*$"))
end

local function sameTitle(title: string, title2: string): boolean -- 1 equivalent call inferred from this helper
	local v = normalize(title)
	return v ~= "" and v == normalize(title2)
end

local function readsAsSameStep(data, item)
	if data.localTool ~= nil or item.localTool ~= nil or (data.isFailed == true) ~= (item.isFailed == true) then
		return false
	end

	if data.isFallback or item.isFallback then
		return data.isFallback == item.isFallback and data.toolKey == item.toolKey
	end

	return sameTitle(data.title, item.title) -- inferred equivalent call
end

local function mergeRepeats(items)
	local clones = {}

	for _, item in items do
		local v = clones[#clones]

		if v == nil or not readsAsSameStep(v, item) then
			table.insert(clones, table.clone(item))
		else
			if item.isFallback then
				v.title = item.title
			end

			v.hasActiveCall = v.hasActiveCall == true or item.hasActiveCall == true

			if item.body ~= nil then
				local body

				if v.body == nil then
					body = item.body
				else
					body = `{v.body}\n\n{item.body}`
				end

				v.body = body
			end
		end
	end

	return clones
end

local function isActiveCall(item): boolean -- 2 equivalent calls inferred from this helper
	return item.kind == "tool_call" and (item.status == "pending" or item.status == "in_progress" or item.status == nil)
end

local function joinParagraphs(p: string?, p2: string?) -- 5 equivalent calls inferred from this helper
	if p == nil or p == "" then
		return p2
	end

	if p2 == nil or p2 == "" then
		return p
	end

	return `{p}\n\n{p2}`
end

local function groupSteps(items, callback, flag: boolean, p)
	local result = {}
	local body = nil

	for k, item in items do
		if item.kind == "thought" then
			local splitThought = thoughtHeading.splitThought(item.text)
			local title = splitThought.title

			if title == nil then
				if splitThought.body ~= "" then
					body = joinParagraphs(body, splitThought.body) -- inferred equivalent call
				end
			else
				local v = {
					key = `Step{k}`,
					title = title,
					titleSource = FFlagBuildExperienceTurnWorkTelemetry and "heading" or nil,
					body = 0
				}
				local v2

				if splitThought.body ~= "" then
					v2 = splitThought.body
				end

				body = joinParagraphs(body, v2) -- inferred equivalent call
				v.body = body
				table.insert(result, v)
				body = nil
			end
		elseif item.kind == "tool_call" then
			local localTool

			if p ~= nil then
				localTool = p[item.toolCallId]
			end

			if item.status == "failed" then
				table.insert(result, {
					key = `Step{k}`,
					title = callback(item),
					titleSource = FFlagBuildExperienceTurnWorkTelemetry and "failed" or nil,
					isFailed = true,
					localTool = localTool
				})
			else
				local displaySummary = item.displaySummary
				local v = result[#result]

				if localTool == nil then
					if
						displaySummary == nil
						and v ~= nil
						and not v.isFailed
						and not v.isFallback
						and v.localTool == nil
					then
						v.body = joinParagraphs(v.body, body) -- inferred equivalent call
						v.hasActiveCall = v.hasActiveCall == true or isActiveCall(item) -- inferred equivalent call
					else
						local v2 = {
							key = `Step{k}`,
							title = displaySummary or callback(item),
							titleSource = FFlagBuildExperienceTurnWorkTelemetry and (displaySummary == nil and "fallback" or "summary") or nil,
							body = body,
							isFallback = displaySummary == nil,
							toolKey = displaySummary == nil and (item.title or "") or nil,
							hasActiveCall = isActiveCall(item) -- inferred equivalent call
						}
						table.insert(result, v2)
					end
				else
					table.insert(result, {
						key = `Step{k}`,
						title = displaySummary or callback(item),
						titleSource = FFlagBuildExperienceTurnWorkTelemetry and "askedUser" or nil,
						body = body,
						hasActiveCall = localTool.isWaiting,
						localTool = localTool
					})
				end

				body = nil
			end
		end
	end

	local v = nil

	for i = #result, 1, -1 do
		if result[i].localTool == nil then
			v = result[i]
			break
		end
	end

	if not flag and body ~= nil and v ~= nil and not v.isFailed then
		v.body = joinParagraphs(v.body, body) -- inferred equivalent call
	end

	return result
end

local function buildStepRows(p, fn, flag: boolean, flag2: boolean?, p2, callback)
	local v = mergeRepeats(groupSteps(p, fn, flag and flag2 ~= true, p2))

	local stepRows = {}

	for _, v2 in v do
		local v3 = flag and not v2.isFailed and v2.hasActiveCall == true
		local localTool = v2.localTool
		local v4

		if not (localTool == nil or callback == nil) then
			v4 = callback(localTool)
		end

		local v5 = {
			key = v2.key,
			title = v2.title,
			titleSource = v2.titleSource,
			toolKey = 0,
			body = 0,
			markdown = 0,
			answers = 0,
			isFailed = 0,
			isRunning = 0
		}
		local toolKey

		if FFlagBuildExperienceTurnWorkTelemetry then
			toolKey = v2.toolKey
		end

		v5.toolKey = toolKey
		local body = v2.body
		local v6

		if v4 ~= nil then
			v6 = v4.text
		end

		body = joinParagraphs(body, v6) -- inferred equivalent call
		v5.body = body
		local markdown

		if v4 ~= nil then
			markdown = v4.markdown
		end

		v5.markdown = markdown
		local answers

		if localTool ~= nil then
			answers = localTool.answers
		end

		v5.answers = answers
		v5.isFailed = v2.isFailed
		v5.isRunning = v3 and true or nil
		table.insert(stepRows, v5)
	end

	return stepRows
end

return {
	sameTitle = sameTitle,
	buildStepRows = buildStepRows,
	hasSteps = function(p): boolean
		return #buildStepRows(p, function(): string
			return ""
		end, false) > 0
	end,
	isActiveCall = isActiveCall
}

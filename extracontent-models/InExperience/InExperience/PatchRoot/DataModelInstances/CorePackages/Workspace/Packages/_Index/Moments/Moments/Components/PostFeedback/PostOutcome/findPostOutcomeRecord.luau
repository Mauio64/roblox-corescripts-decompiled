local parent = script:FindFirstAncestor("Moments").Parent

require(parent.DataHydration.MomentsStoreTypes)

local function findPostOutcomeRecord(items, p: string)
	local flag = false

	for _, item in items do
		if item.correlationId == p then
			return item, true
		end

		if item.correlationId ~= nil then
			flag = true
		end
	end

	if flag then
		return nil, false
	end

	local count = 0
	local count2 = 0
	local v = nil
	local v2 = nil

	for _, item in items do
		if item.status == "Moderated" then
			continue
		end

		if item.publishedMoment == nil then
			count += 1
			v2 = item
		else
			count2 += 1
			v = item
		end
	end

	if count == 1 then
		return v2, false
	end

	if count == 0 and count2 == 1 then
		return v, false
	end

	return nil, false
end

return findPostOutcomeRecord

require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")

local function findPostOutcomeRecord(items, p2)
	local flag = false

	for k, item in items do
		if item.correlationId == p2 then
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
	local v5 = nil
	local v6 = nil

	for k, item in items do
		if item.status == "Moderated" then
			continue
		end

		if item.publishedMoment == nil then
			count += 1
			v6 = item
		else
			count2 += 1
			v5 = item
		end
	end

	if count == 1 then
		return v6, false
	end

	if count == 0 and count2 == 1 then
		return v5, false
	end

	return nil, false
end

return findPostOutcomeRecord

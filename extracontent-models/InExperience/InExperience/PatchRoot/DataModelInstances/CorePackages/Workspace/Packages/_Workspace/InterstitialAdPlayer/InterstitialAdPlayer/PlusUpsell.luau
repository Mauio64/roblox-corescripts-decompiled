local PlusUpsell = {
	GrantChecks = 5,
	GrantCheckSeconds = 1,
	isSubscriber = function(p): nil | boolean
		local request = p.request("access-management/v1/feature-access?featureNames=IsRobloxPlusSubscribed&namespace=subscriptions/PlusSubscription")
		local responseBody

		if typeof(request) == "table" then
			responseBody = request.responseBody
		end

		local features

		if typeof(responseBody) == "table" then
			features = responseBody.features
		end

		if typeof(features) == "table" and typeof(features[1]) == "table" then
			return features[1].access == "Granted"
		end

		return nil
	end
}

function PlusUpsell.open(data, p: number, p2: string, p3)
	local flag = false
	local flag2 = false
	local function closed(flag3: boolean) -- 3 equivalent calls inferred from this helper
		if not flag then
			flag = true
			p3.onClosed(flag3)
		end
	end
	local function granted() -- 3 equivalent calls inferred from this helper
		flag = true

		if not flag2 then
			flag2 = true
			data.count("subscribed", p2)
			p3.onSubscribed()
		end
	end

	local function askOnce() -- 2 equivalent calls inferred from this helper
		data.spawn(function()
			if PlusUpsell.isSubscriber(data) == true then
				granted() -- inferred equivalent call
			end
		end)
	end

	local success, result = pcall(data.openUpsell, p, function(p4: string)
		if flag then
			return
		end

		if p4 == "Succeeded" then
			granted() -- inferred equivalent call
		elseif p4 == "Dismissed" then
			closed(false) -- inferred equivalent call
		elseif p4 == "Attempted" then
			closed(true) -- inferred equivalent call
			data.spawn(function()
				for _ = 1, PlusUpsell.GrantChecks do
					data.wait(PlusUpsell.GrantCheckSeconds)

					if flag2 then
						break
					end

					if PlusUpsell.isSubscriber(data) == true then
						granted() -- inferred equivalent call
						break
					end
				end
			end)
		else
			data.countUnexpected(p4)
			closed(true) -- inferred equivalent call
			askOnce() -- inferred equivalent call
		end
	end)

	if success then
		return function()
			if flag then
				return
			end

			flag = true
			result()
			askOnce() -- inferred equivalent call
		end
	end

	data.countUnexpected("open_failed")
	return nil
end

return PlusUpsell

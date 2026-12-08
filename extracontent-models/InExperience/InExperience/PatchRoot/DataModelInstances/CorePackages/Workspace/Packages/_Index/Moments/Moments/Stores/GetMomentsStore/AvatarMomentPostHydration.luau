local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

require(parent.DataHydration.MomentsStoreTypes)

require(Moments.Components.Feed.FeedTypes)
local deriveMomentFromPost = require(Moments.Utils.deriveMomentFromPost)
local AvatarMomentPostHydration = {}

function AvatarMomentPostHydration.getAvatarPostPayload(p)
	local v = nil
	local v2 = nil
	local tracks = p.tracks

	if tracks == nil then
		return nil, nil
	end

	for _, track in tracks do
		local slots = track.slots

		if slots == nil then
			continue
		end

		for _, slot in slots do
			local content = slot.content

			if content == nil then
				continue
			end

			if content.type == "avatar_annotation" then
				local outfit_id = content.value.outfit_id

				if typeof(outfit_id) == "number" and outfit_id > 0 then
					v2 = outfit_id
				end
			elseif content.type == "visual" then
				local content2 = content.value.content

				if content2 ~= nil and content2.type == "scene" then
					local rbxm_data = content2.value.rbxm_data

					if typeof(rbxm_data) == "buffer" and buffer.len(rbxm_data) > 0 then
						v = rbxm_data
					end
				end
			end
		end
	end

	return v, v2
end

function AvatarMomentPostHydration.classifyPost(p, p2, rbxmData: buffer, id: number)
	local clone = deriveMomentFromPost(p.moment, p2) or p.moment

	if clone == p.moment then
		local metadata = p2.metadata

		if metadata ~= nil and typeof(metadata.caption) == "string" and metadata.caption ~= "" then
			clone = table.clone(clone)
			clone.metadata = table.clone(p.moment.metadata)
			clone.metadata.description = metadata.caption
		end
	end

	return {
		kind = "avatarMoment",
		moment = clone,
		outfit = {
			source = { type = "outfit", id = id }
		},
		rbxmData = rbxmData
	}
end

return AvatarMomentPostHydration

require("@game/CorePackages/Workspace/Packages/_Index/Moments/DataHydration/MomentsStoreTypes")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local deriveMomentFromPost = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Utils/deriveMomentFromPost")

return {
	getAvatarPostPayload = function(p2)
		local v5 = nil
		local v6 = nil
		local tracks = p2.tracks

		if tracks == nil then
			return nil, nil
		end

		for k, track in tracks do
			local slots = track.slots

			if slots == nil then
				continue
			end

			for k2, slot in slots do
				local content = slot.content

				if content == nil then
					continue
				end

				if content.type == "avatar_annotation" then
					local outfit_id = content.value.outfit_id

					if typeof(outfit_id) == "number" and outfit_id > 0 then
						v6 = outfit_id
					end
				elseif content.type == "visual" then
					local content2 = content.value.content

					if content2 ~= nil and content2.type == "scene" then
						local rbxm_data = content2.value.rbxm_data

						if typeof(rbxm_data) == "buffer" and buffer.len(rbxm_data) > 0 then
							v5 = rbxm_data
						end
					end
				end
			end
		end

		return v5, v6
	end,
	classifyPost = function(p2, p3, p4, p5)
		local clone = deriveMomentFromPost(p2.moment, p3) or p2.moment

		if clone == p2.moment then
			local metadata = p3.metadata

			if metadata ~= nil and typeof(metadata.caption) == "string" and metadata.caption ~= "" then
				clone = table.clone(clone)
				clone.metadata = table.clone(p2.moment.metadata)
				clone.metadata.description = metadata.caption
			end
		end

		return {
			kind = "avatarMoment",
			moment = clone,
			outfit = {
				source = { type = "outfit", id = p5 }
			},
			rbxmData = p4
		}
	end
}

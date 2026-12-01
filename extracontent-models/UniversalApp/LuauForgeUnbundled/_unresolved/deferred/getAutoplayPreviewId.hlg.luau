require("@luauforge/deferred/hkQ")

local function getAutoplayPreviewId(data)
	local kind = data.kind
	local v5 = nil

	if data.kind == "Emote" or data.kind == "AnimationPack" then
		v5 = table.concat(data.assetIds, ",")
	elseif data.kind == "Accessory" or data.kind == "Wearable" or data.kind == "BodyPart" then
		v5 = data.assetId
	elseif data.kind == "Accessories" or data.kind == "Bundle" then
		v5 = data.bundleId
	elseif data.kind == "Look" then
		v5 = not data.lookData.id and "unknown" or tostring(data.lookData.id)
	else
		error(`no autoplay preview id for kind {kind}`)
	end

	return `{kind}:{v5}`
end

return getAutoplayPreviewId

local parent = script.Parent

require(parent.types)

return {
	request = function(p, submitterId: number, category: string, comment: string)
		return {
			abuseVector = "ad_v2",
			targetType = "ad_v2",
			category = category,
			comment = comment,
			submitterId = submitterId,
			targetIdStr = p.trackingData.encryptedAdTrackingData
		}
	end
}

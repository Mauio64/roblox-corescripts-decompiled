require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Common/Types")

return {
	new = function()
		return {}
	end,
	fromJSON = function(data)
		return {
			name = data.name,
			code = data.code,
			prefix = data.prefix,
			localizedName = data.localizedName,
			isDefault = data.isDefault
		}
	end
}

local AuthCommon = script:FindFirstAncestor("AuthCommon")

require(AuthCommon.Common.Types)
local CountryCode = {}

function CountryCode.new()
	return {}
end

function CountryCode.fromJSON(data)
	return {
		name = data.name,
		code = data.code,
		prefix = data.prefix,
		localizedName = data.localizedName,
		isDefault = data.isDefault
	}
end

return CountryCode

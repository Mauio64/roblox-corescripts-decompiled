local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

local ArgCheck = require(parent.ArgCheck)
local Http = require(parent.Http)
local Url = Http.Url

require(GenericAbuseReporting.Enums.AbuseVector)

local SharedFlags = require(parent.SharedFlags)
local FFlagAbuseReportInExpPlayerListV3 = SharedFlags.FFlagAbuseReportInExpPlayerListV3
local SharedFlags2 = require(parent.SharedFlags)
local FFlagAbuseReportSubmissionTargetV4 = SharedFlags2.FFlagAbuseReportSubmissionTargetV4

local defineFastFlag = game:DefineFastFlag("AbuseReportSubmissionLegacyChatV5", false)
local FFlagAbuseReportListTabsV6 = require(GenericAbuseReporting.Flags.FFlagAbuseReportListTabsV6)
local v

if FFlagAbuseReportListTabsV6 and defineFastFlag and FFlagAbuseReportSubmissionTargetV4 then
	v = "&version=6"
elseif defineFastFlag and FFlagAbuseReportSubmissionTargetV4 then
	v = "&version=5"
elseif FFlagAbuseReportSubmissionTargetV4 then
	v = "&version=4"
elseif FFlagAbuseReportInExpPlayerListV3 then
	v = "&version=3"
else
	v = "&version=2"
end

return function(callback, p, items)
	ArgCheck.assert(p, "abuseVector is required")
	ArgCheck.isType(p, "string", "fetchConfigWithAttributes expects abuseVector as a string")

	local robloxLocaleId = LocalizationService.RobloxLocaleId
	local v2

	if items and next(items) ~= nil then
		v2 = `&attributes={HttpService:UrlEncode((HttpService:JSONEncode(items)))}`
	else
		v2 = ""
	end

	local urlEncode = HttpService:UrlEncode(p)
	local urlEncode2 = HttpService:UrlEncode(robloxLocaleId)

	return callback(
		`{Url.APIS_URL}abuse-reporting/v1/dynamic-config?abuseVector={urlEncode}&locale={urlEncode2}&entryPoint=ua{v2}{v}`,
		"GET"
	)
end

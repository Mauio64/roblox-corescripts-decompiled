require(script.Parent.Parent.BugReporterTypes)

local FFlagBugReportOmitMetadataFields = require(script.Parent.Parent.Flags.FFlagBugReportOmitMetadataFields)
local FFlagBugReportOmitUserId = require(script.Parent.Parent.Flags.FFlagBugReportOmitUserId)
local FFlagBugReportOmitUserName = require(script.Parent.Parent.Flags.FFlagBugReportOmitUserName)
local FFlagBugReportOmitLocale = require(script.Parent.Parent.Flags.FFlagBugReportOmitLocale)

local function formatBugReportContent(data, p: number)
	local description = data.description or ""
	local v = p < #description and "..." or ""
	local title = string.sub(description, 1, p) .. v

	if not FFlagBugReportOmitMetadataFields then
		return {
			title = title,
			description = table.concat({
				description,
				"\n",
				"*Metadata:*",
				`- User ID: {data.userId}`,
				`- User Name: {data.userDisplayName}`,
				`- Screen: {data.additionalInfo.screen}`,
				`- Locale: {data.additionalInfo.locale}`,
				`- Client Channel: {data.additionalInfo.clientChannel}`,
				`- CoreScript Version: {data.additionalInfo.coreScriptVersion}`,
				`- Manufacturer: {data.systemInfo.manufacturer}`,
				`- Device Name: {data.systemInfo.deviceName}`,
				`- OS: {data.systemInfo.baseOs}`,
				`- System Version: {data.systemInfo.systemVersion}`,
				`- App Version: {data.systemInfo.appVersion}`,
				`- Network Type: {data.systemInfo.networkType}`,
				"\n\n",
				data.logUrl and `[Backtrace Device Log|{data.logUrl}]` or ""
			}, "\n")
		}
	end

	local v2 = { description, "\n", "*Metadata:*" }

	if not FFlagBugReportOmitUserId then
		table.insert(v2, `- User ID: {data.userId}`)
	end

	if not FFlagBugReportOmitUserName then
		table.insert(v2, `- User Name: {data.userDisplayName}`)
	end

	table.insert(v2, `- Screen: {data.additionalInfo.screen}`)

	if not FFlagBugReportOmitLocale then
		table.insert(v2, `- Locale: {data.additionalInfo.locale}`)
	end

	for _, v3 in {
		`- Client Channel: {data.additionalInfo.clientChannel}`,
		`- CoreScript Version: {data.additionalInfo.coreScriptVersion}`,
		`- Manufacturer: {data.systemInfo.manufacturer}`,
		`- Device Name: {data.systemInfo.deviceName}`,
		`- OS: {data.systemInfo.baseOs}`,
		`- System Version: {data.systemInfo.systemVersion}`,
		`- App Version: {data.systemInfo.appVersion}`,
		`- Network Type: {data.systemInfo.networkType}`,
		"\n\n",
		data.logUrl and `[Backtrace Device Log|{data.logUrl}]` or ""
	} do
		table.insert(v2, v3)
	end

	return { title = title, description = table.concat(v2, "\n") }
end

return formatBugReportContent

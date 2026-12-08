require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/BugReporterTypes")

local FFlagBugReportOmitMetadataFields = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Flags/FFlagBugReportOmitMetadataFields")
local FFlagBugReportOmitUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Flags/FFlagBugReportOmitUserId")
local FFlagBugReportOmitUserName = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Flags/FFlagBugReportOmitUserName")
local FFlagBugReportOmitLocale = require("@game/CorePackages/Workspace/Packages/_Workspace/BugReporting/BugReporting/Flags/FFlagBugReportOmitLocale")

local function formatBugReportContent(data, p2)
	local description = data.description or ""
	local v5 = p2 < #description and "..." or ""
	local v6 = string.sub(description, 1, p2) .. v5

	if not FFlagBugReportOmitMetadataFields then
		return {
			title = v6,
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

	local v7 = { description, "\n", "*Metadata:*" }

	if not FFlagBugReportOmitUserId then
		table.insert(v7, `- User ID: {data.userId}`)
	end

	if not FFlagBugReportOmitUserName then
		table.insert(v7, `- User Name: {data.userDisplayName}`)
	end

	table.insert(v7, `- Screen: {data.additionalInfo.screen}`)

	if not FFlagBugReportOmitLocale then
		table.insert(v7, `- Locale: {data.additionalInfo.locale}`)
	end

	for k, v8 in {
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
		table.insert(v7, v8)
	end

	return { title = v6, description = table.concat(v7, "\n") }
end

return formatBugReportContent

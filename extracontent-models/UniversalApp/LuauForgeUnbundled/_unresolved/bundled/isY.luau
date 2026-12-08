local module = require("@luauforge/bundled/ikS")

local v5 = {
	LocalizationKeyPrefix = "Feature.Home",
	LocalizationKeys = {
		ButtonText = "Feature.Home.Experiment.Reminders.Button",
		OkButtonText = "CommonUI.Controls.Action.OK",
		ReminderTitle = "Feature.Home.Experiment.Reminders.Title",
		SharedBody = "Feature.Home.Experiment.Reminders.BodyShared",
		PositiveVariantBody = "Feature.Home.Experiment.Reminders.BodyPositiveVariant",
		WarningVariantBody = "Feature.Home.Experiment.Reminders.BodyWarningVariant",
		TextFilterEducationKidsTitleModifiedVariant = "Feature.Home.Experiment.TextFilterEducation.Kids.Title.Modified",
		TextFilterEducationKidsTitleWarningVariant = "Feature.Home.Experiment.TextFilterEducation.Kids.Title.Warning",
		TextFilterEducationKidsBodyRespect = "Feature.Home.Experiment.TextFilterEducation.Kids.Body.Respect",
		TextFilterEducationKidsBodySpam = "Feature.Home.Experiment.TextFilterEducation.Kids.Body.Spam",
		TextFilterEducationKidsBodyPii = "Feature.Home.Experiment.TextFilterEducation.Kids.Body.Pii",
		TextFilterEducationGeneralTitleWarningVariant = "Feature.Home.Experiment.TextFilterEducation.General.Title.Warning",
		TextFilterEducationGeneralBodyRespectModifiedVariant = "Feature.Home.Experiment.TextFilterEducation.General.Body.Respect.Modified",
		TextFilterEducationGeneralBodySpamModifiedVariant = "Feature.Home.Experiment.TextFilterEducation.General.Body.Spam.Modified",
		TextFilterEducationGeneralBodyPiiModifiedVariant = "Feature.Home.Experiment.TextFilterEducation.General.Body.Pii.Modified",
		TextFilterEducationGeneralBodyRomanceModifiedVariant = "Feature.Home.Experiment.TextFilterEducation.General.Body.Romance.Modified",
		TextFilterEducationGeneralBodyRomanceWarningVariant = "Feature.Home.Experiment.TextFilterEducation.General.Body.Romance.Warning",
		TextFilterEducationGeneralBodyRespectWarningVariantV2 = "Feature.Home.TextFilterEducation.General.Body.Respect.Warning.V2",
		TextFilterEducationGeneralBodySpamWarningVariantV2 = "Feature.Home.TextFilterEducation.General.Body.Spam.Warning.V2",
		TextFilterEducationGeneralBodyPiiWarningVariantV2 = "Feature.Home.TextFilterEducation.General.Body.Pii.Warning.V2"
	}
}

local v6 = {
	[module.ContentVariant.TextFilterEducationKindWord] = v5.LocalizationKeys.TextFilterEducationKidsBodyRespect,
	[module.ContentVariant.TextFilterEducationNoSpam] = v5.LocalizationKeys.TextFilterEducationKidsBodySpam,
	[module.ContentVariant.TextFilterEducationNoPersonalInfo] = v5.LocalizationKeys.TextFilterEducationKidsBodyPii
}

local v7 = {
	[module.ContentVariant.TextFilterEducationKindWord] = v5.LocalizationKeys.TextFilterEducationGeneralBodyRespectModifiedVariant,
	[module.ContentVariant.TextFilterEducationNoSpam] = v5.LocalizationKeys.TextFilterEducationGeneralBodySpamModifiedVariant,
	[module.ContentVariant.TextFilterEducationNoPersonalInfo] = v5.LocalizationKeys.TextFilterEducationGeneralBodyPiiModifiedVariant,
	[module.ContentVariant.TextFilterEducationNoSexual] = v5.LocalizationKeys.TextFilterEducationGeneralBodyRomanceModifiedVariant
}

local v8 = {
	[module.ContentVariant.TextFilterEducationKindWord] = v5.LocalizationKeys.TextFilterEducationGeneralBodyRespectWarningVariantV2,
	[module.ContentVariant.TextFilterEducationNoSpam] = v5.LocalizationKeys.TextFilterEducationGeneralBodySpamWarningVariantV2,
	[module.ContentVariant.TextFilterEducationNoPersonalInfo] = v5.LocalizationKeys.TextFilterEducationGeneralBodyPiiWarningVariantV2,
	[module.ContentVariant.TextFilterEducationNoSexual] = v5.LocalizationKeys.TextFilterEducationGeneralBodyRomanceWarningVariant
}

local function getBodyKey(p2, p3, p4)
	if p3 == nil then
		return p4
	end

	return p2[p3] or p4
end

return {
	Constants = v5,
	getReminderVariantBodyKey = function(p2)
		local v9 = ""

		if p2 == "positive" then
			return v5.LocalizationKeys.PositiveVariantBody
		end

		if p2 == "warning" then
			v9 = v5.LocalizationKeys.WarningVariantBody
		end

		return v9
	end,
	getTextFilterEducationLocalizationKeys = function(p2, p3, p4)
		local v9 = p2 == module.ExperimentVariant.ChangeOrBlock

		if p4 then
			local v10

			if v9 then
				v10 = v5.LocalizationKeys.TextFilterEducationKidsTitleModifiedVariant
			else
				v10 = v5.LocalizationKeys.TextFilterEducationKidsTitleWarningVariant
			end

			local textFilterEducationKidsBodyRespect = v5.LocalizationKeys.TextFilterEducationKidsBodyRespect

			if p3 == nil then
				return v10, textFilterEducationKidsBodyRespect
			end

			return v10, v6[p3] or textFilterEducationKidsBodyRespect
		else
			local v10

			if v9 then
				v10 = v5.LocalizationKeys.TextFilterEducationKidsTitleModifiedVariant
			else
				v10 = v5.LocalizationKeys.TextFilterEducationGeneralTitleWarningVariant
			end

			local v11 = if v9 then v7 else v8
			local v12

			if v9 then
				v12 = v5.LocalizationKeys.TextFilterEducationGeneralBodyRespectModifiedVariant
			else
				v12 = v5.LocalizationKeys.TextFilterEducationGeneralBodyRespectWarningVariantV2
			end

			if p3 == nil then
				return v10, v12
			end

			return v10, v11[p3] or v12
		end
	end
}

local useAuthEntryVariant = require(script.useAuthEntryVariant)
return {
	AuthEntryIxpGate = require(script.AuthEntryIxpGate),
	enrolledInLuafiedRecoveryExperiment = require(script.enrolledInLuafiedRecoveryExperiment),
	AuthEntryVariant = useAuthEntryVariant.AuthEntryVariant,
	resolveAuthEntryVariant = useAuthEntryVariant.resolveAuthEntryVariant,
	useAuthEntryVariant = useAuthEntryVariant.useAuthEntryVariant
}

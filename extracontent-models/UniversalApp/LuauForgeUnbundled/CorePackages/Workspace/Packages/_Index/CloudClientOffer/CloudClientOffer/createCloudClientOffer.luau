local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/CloudClientOffer/Signals")

require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/CloudClientServiceAdapter")
require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/CloudClientExperiment")

require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Stores/GetCloudClientSessionStore/createCloudClientSessionStore")
local FFlagLuaAppCloudClientOfferDryRun = require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Flags/FFlagLuaAppCloudClientOfferDryRun")

local FFlagLuaAppCloudClientOfferSurvivesUnmount = require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Flags/FFlagLuaAppCloudClientOfferSurvivesUnmount")

local FFlagLuaAppCloudClientOfferDecisionTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/CloudClientOffer/CloudClientOffer/Flags/FFlagLuaAppCloudClientOfferDecisionTelemetry")

local function getRefusalKey(p2, p3)
	return `{p2}/{p3}`
end

local function createCloudClientOffer(data)
	local service = data.service
	local experiment = data.experiment
	local session = data.session
	local candidates = data.candidates

	local signal, v5 = Signals.createSignal(nil)
	local v6 = nil
	local v7 = nil
	local v8 = nil
	local count = 0
	local v9 = nil
	local v10 = false

	local function decide(p2)
		local v11 = v7
		v7 = nil
		v8 = nil

		if v6 ~= nil then
			v6 = nil
			v5(nil)
		end

		if v11 ~= nil then
			v11(p2)
		end
	end

	local function releaseHeldOffer()
		local v11 = v6

		if v11 ~= nil then
			service.releaseReservation(v11.reservationToken)
		end
	end

	local function tryCandidate(p2, p3, count2)
		local function isStale()
			return v10 or count2 ~= count
		end

		local candidate = candidates[p3]

		if candidate == nil then
			local v11 = { kind = "Local" }
			local v12 = v7
			v7 = nil
			v8 = nil

			if v6 ~= nil then
				v6 = nil
				v5(nil)
			end

			if v12 ~= nil then
				v12(v11)
			end
		else
			local function tryNextCandidate()
				if not v10 and count2 == count then
					tryCandidate(p2, p3 + 1, count2)
				end
			end

			local formatted = `{candidate.kind}/{p2}`
			local v11 = { kind = candidate.kind }

			if session.isPlaceRefused(formatted) then
				if not v10 and count2 == count then
					tryCandidate(p2, p3 + 1, count2)
				end
			else
				local function onReserved(p4)
					if v10 or count2 ~= count then
						service.releaseReservation(p4)
						return
					end

					local v12 = { kind = candidate.kind, reservationToken = p4 }

					v6 = v12
					v5(v12)
					local v13 = v8

					if v13 ~= nil then
						v13(v12)
					end
				end

				local function onReservationFailed(p4)
					if v10 or count2 ~= count then
						return
					end

					if FFlagLuaAppCloudClientOfferDryRun and p4.kind == "Unavailable" and p4.reason == "DryRun" then
						local v12 = { kind = "Local" }
						local v13 = v7
						v7 = nil
						v8 = nil

						if v6 ~= nil then
							v6 = nil
							v5(nil)
						end

						if v13 ~= nil then
							v13(v12)
						end
					else
						if p4.kind == "Ineligible" then
							session.markPlaceRefused(formatted)
						end

						if not v10 and count2 == count then
							tryCandidate(p2, p3 + 1, count2)
						end
					end
				end

				service.checkEligibility(v11):andThen(function(p4)
					if v10 or count2 ~= count then
						return
					end

					if p4 then
						experiment.logExposure()

						if experiment.isTreatment() then
							service.makeReservation(p2, v11):andThen(onReserved, onReservationFailed)
							return
						end

						local v12 = { kind = "Local" }
						local v13 = v7
						v7 = nil
						v8 = nil

						if v6 ~= nil then
							v6 = nil
							v5(nil)
						end

						if v13 ~= nil then
							v13(v12)
						end
					elseif not v10 and count2 == count then
						tryCandidate(p2, p3 + 1, count2)
					end
				end, tryNextCandidate)
			end
		end
	end

	local function request(p2, p3, p4)
		if FFlagLuaAppCloudClientOfferSurvivesUnmount then
			if v10 or v6 ~= nil or v7 ~= nil and v9 == p2 then
				return nil
			end

			v9 = p2
		elseif v10 or v7 ~= nil then
			return nil
		end

		count += 1
		v7 = p3
		v8 = p4
		tryCandidate(p2, 1, count)
		return count
	end

	local function cancel(p2)
		if v10 or p2 ~= count or v6 ~= nil or v7 == nil then
			return
		end

		count += 1
		v7 = nil
		v8 = nil
	end

	local function cancelPending()
		if v10 or v6 ~= nil or v7 == nil then
			return
		end

		count += 1
		v7 = nil
		v8 = nil
	end

	local function accept()
		local v11 = v6

		if v10 or v11 == nil then
			return
		end

		if FFlagLuaAppCloudClientOfferDecisionTelemetry then
			service.reportDecision(v11.reservationToken, "accepted")
		end

		local v12 = { kind = "Stream", offer = v11 }
		local v13 = v7
		v7 = nil
		v8 = nil

		if v6 ~= nil then
			v6 = nil
			v5(nil)
		end

		if v13 ~= nil then
			v13(v12)
		end
	end

	local function decline()
		if v10 or v6 == nil then
			return
		end

		if FFlagLuaAppCloudClientOfferDecisionTelemetry then
			service.reportDecision(v6.reservationToken, "rejected")
		end

		local v11 = v6

		if v11 ~= nil then
			service.releaseReservation(v11.reservationToken)
		end

		local v12 = { kind = "Local" }
		local v13 = v7
		v7 = nil
		v8 = nil

		if v6 ~= nil then
			v6 = nil
			v5(nil)
		end

		if v13 ~= nil then
			v13(v12)
		end
	end

	local function dismiss()
		if v10 or v6 == nil then
			return
		end

		if FFlagLuaAppCloudClientOfferDecisionTelemetry then
			service.reportDecision(v6.reservationToken, "dismissed")
		end

		local v11 = v6

		if v11 ~= nil then
			service.releaseReservation(v11.reservationToken)
		end

		local v12 = { kind = "Stay", expired = false }
		local v13 = v7
		v7 = nil
		v8 = nil

		if v6 ~= nil then
			v6 = nil
			v5(nil)
		end

		if v13 ~= nil then
			v13(v12)
		end
	end

	local connection = service.onReservationExpired(function(p2)
		local v11 = v6

		if v10 or v11 == nil or v11.reservationToken ~= p2 then
			return
		end

		local v12 = { kind = "Stay", expired = true }
		local v13 = v7
		v7 = nil
		v8 = nil

		if v6 ~= nil then
			v6 = nil
			v5(nil)
		end

		if v13 ~= nil then
			v13(v12)
		end
	end)

	local function dispose()
		v10 = true
		v7 = nil
		v8 = nil
		local v11 = v6

		if v11 ~= nil then
			service.releaseReservation(v11.reservationToken)
		end

		v6 = nil
		connection:Disconnect()
	end

	return {
		getHeldOffer = signal,
		request = request,
		cancel = cancel,
		cancelPending = cancelPending,
		accept = accept,
		decline = decline,
		dismiss = dismiss,
		dispose = dispose
	}
end

return createCloudClientOffer

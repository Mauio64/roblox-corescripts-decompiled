return {
	grab = function(cframe: CFrame, vector3: Vector3, vector3_2: Vector3, vector: Vector3)
		local dot = (cframe.Position - vector3):Dot(vector3_2)

		if dot < 0 then
			vector3_2 = -vector3_2
			dot = -dot
		end

		local dot2 = vector:Dot(vector3_2)

		if dot < 0.001 or dot2 > -0.05 then
			return nil
		end

		return CFrame.new(vector3 - vector * (dot / -dot2)) * cframe.Rotation
	end
}

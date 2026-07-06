local part = script.Parent

part.Touched:Connect(function(hit)
	local character = hit.Parent
	local humanoid = character and character:FindFirstChild("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")

	if humanoid and root then
		local force = Instance.new("BodyVelocity")
		force.MaxForce = Vector3.new(100000, 100000, 100000)
		force.Velocity = part.CFrame.LookVector * 120 + Vector3.new(0, 40, 0)
		force.Parent = root

		game:GetService("Debris"):AddItem(force, 0.2)
	end
end)

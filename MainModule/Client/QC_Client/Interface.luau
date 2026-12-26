--// Client Framework
return function (Client)
	--// locals
	--// Services
	const UIS = game:GetService("UserInputService")
	
	--// Config
	const Config = Client.Config
	
	--// Packages
	const Topbar = require(Client.Packages:WaitForChild("topbarplus"))
	const NexusVRCore = require(Client.Packages:WaitForChild("NexusVRCore"))
	const VRBottomBar = require(Client.Packages:WaitForChild("VRBottomBar"))
	
	--// Internal
	local Interface = {
		--// Internal
		VR_Enabled = UIS.VREnabled,
		
		--// Objects
		Icon = nil,
	}
	
	--// functions
	return {
		Init = function()
			--// Create Icon
			local TopbarIcon = Topbar.new()
				:setName("OspryQC_Icon")
				:setImage(Config.Behavior.Icon_Selected)
			
			--// Check for VR
			if Interface.VR_Enabled then
				const Context = VRBottomBar:WithTopbarPlus(Topbar)
				Context:Add(TopbarIcon, Config.Behavior.Display_Oroder)
				
			else
				TopbarIcon:setImage(125230976591996, "Deselected")
				TopbarIcon:setImage(93549485815803, "Selected")
				TopbarIcon:setCaption("Quickchat")
				TopbarIcon:setDisplayOrder(Config.Behavior.Display_Oroder)
			end
			
			--// Set Icon
			Interface.Icon = TopbarIcon
		end,
	}
end
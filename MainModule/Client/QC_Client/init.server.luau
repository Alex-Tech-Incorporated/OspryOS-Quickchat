-- OspryOS Quickchat Client --

--// locals
--// Services
const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")

--// Players
const Plr = Players.LocalPlayer

--// ReplicatedStorage / Shared
const Shared = ReplicatedStorage:WaitForChild("OspryQC_Shared")

const Themes = Shared:WaitForChild("Themes")
const Packages = Shared:WaitForChild("Packages")

const Remotes = Shared:WaitForChild("Remotes")

--// Client Table
local Client = {
	--// Client
	Plr = Plr,
	
	--// Shared
	Shared = Shared,
	Remotes = Remotes,
	
	Themes = Themes,
	Packages = Packages,
	
	--// Config
	Config = {
		--// Behavior
		Behavior = {
			TopbarIcon = true,
			Display_Oroder = 0,
			Settings_Join_Icon = false,
			Icon_Selected = "rbxassetid://93549485815803",
			Icon_Deselected = "rbxassetid://125230976591996",
		},
	},
	Phrases = {},
	
	--// Internal
	Version = nil,
	DebugMode = Shared:FindFirstChild(`QC_DebugMode`) ~= nil,
}

--// Modules
Client.Remote = require(script:WaitForChild("Remote"))(Client)
Client.Interface = require(script:WaitForChild("Interface"))(Client)

--// Loading Order
Client.Loading_Order = table.freeze({
	Client.Interface
})

--// Prints
function Client:print(...)
	print("[OspryQC-Client]:", ...)
end
function Client:warn(...)
	warn("[OspryQC-Client]:", ...)
end
function Client:debug(...)
	if not Client.DebugMode then return end
	warn(`[OspryQC-Client Debug]:`, ...)
end



-- Initialize --
Client:debug(`Client has been loaded with DebugMode enabled.`)

--// Initialize Client Listener
Client.Remote.Init()

--// Load Client
Client:print(`Sending Load Request to Server...`)
Client.Remote.Send("Load_Client")
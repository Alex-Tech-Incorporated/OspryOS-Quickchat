--// locals
--// Services
local RS = game:GetService("ReplicatedStorage")

--// Server
local Server = script
local MainModule = Server.Parent

--// Directories
local Shared = MainModule.Shared
local Client = MainModule.Client
local Modules = MainModule.Modules

--// Server Table
local OspryOS_Quickchat = {
	--// Config
	Config = require(Server.Base_Config),
	
	--// Shared
	Remotes = nil,
	Shared = nil,
	
	--// Internal
	Connections = {},
	
	--// Development
	DebugMode = false,
	Version = "2.0.0",
}

--// Modules
OspryOS_Quickchat.functions = require(Modules.functions)(OspryOS_Quickchat)
OspryOS_Quickchat.Remote = require(Modules.Remote)(OspryOS_Quickchat)

--// Loading Order
local Loading_Order = {
	OspryOS_Quickchat.functions,
	OspryOS_Quickchat.Remote
}

--// Prints
function OspryOS_Quickchat:print(...)
	print("[OspryOS Quickchat]:", ...)
end
function OspryOS_Quickchat:warn(...)
	warn("[OspryOS Quickchat]:", ...)
end
function OspryOS_Quickchat:debug(...)
	if not OspryOS_Quickchat.DebugMode then return end
	warn(`[OspryOS Quickchat Debug]:`, ...)
end



--// Writes the Loader's Config to the MainModule
function OspryOS_Quickchat:Overwrite(Config : typeof(OspryOS_Quickchat.Config))
	for Category, Values in Config do
		if typeof(Values) == "table" then
			for Index, Value in Values do
				const category = OspryOS_Quickchat.Config[Category]
				category[Index] = Value
			end
		end
	end
end

--// Adds a Connection to the Connections Table in the Server
function OspryOS_Quickchat:AddConnection(Connection : RBXScriptConnection)
	table.insert(OspryOS_Quickchat.Connections, Connection)
end

--// Initializes the MainModule
function OspryOS_Quickchat:Init(Loader : {any})
	--// Check for active MUTEX
	if _G.OspryQC_MUTEX then return false, `OspryOS Quickchat is already running!` end
	
	--// Set MUTEX and Initialize
	_G.OspryQC_MUTEX = true
	OspryOS_Quickchat:print(`Initializing...`)
	
	--// Check for Loader
	if not Loader or typeof(Loader) ~= "table" then
		OspryOS_Quickchat:warn(`The MainModule was required without the Loader!`)
		OspryOS_Quickchat:warn(`Falling back to default config...`)
		
	else
		--// Check for DebugMode
		const DebugMode_Enabled = Loader.DebugMode ~= false
		
		--// Create Client Debug Value
		if DebugMode_Enabled then
			local Client_Debug = Instance.new("BoolValue")
			Client_Debug.Name = "QC_DebugMode"
			Client_Debug.Value = true
			Client_Debug.Parent = Shared
		end
		
		--// Set DebugMode
		OspryOS_Quickchat.DebugMode = DebugMode_Enabled
		OspryOS_Quickchat:debug(`The Quickchat has been loaded with DebugMode enabled.`)
	end
	
	--// Client
	local QC_Client = Client.QC_Client
	QC_Client.Parent = game:GetService("ReplicatedStorage")
	
	--// Clone Shared
	local ClientShared = Shared:Clone()
	ClientShared.Name = "OspryQC_Shared"
	ClientShared.Parent = game:GetService("ReplicatedStorage")
	OspryOS_Quickchat.Shared = ClientShared
	OspryOS_Quickchat:debug(`Cloned Shared, running at {ClientShared:GetFullName()}`)
	
	--// Load Modules
	OspryOS_Quickchat:debug(`Loading Modules...`)
	for _, Module in Loading_Order do
		Module.Init()
	end
	OspryOS_Quickchat:debug(`Modules loaded.`)
	
	--// Initialized
	return true, `OspryOS Quickchat v{OspryOS_Quickchat.Version} successfully initialized`
end

--// Export
return OspryOS_Quickchat
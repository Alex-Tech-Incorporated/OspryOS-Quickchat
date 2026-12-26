--// locals
--// Services
local TextService = game:GetService("TextService")

--// OspryQC Framework
return function (OspryQC)
	return {
		--// Filters Text via TextService
		Filter = function(Text : string, Sender : Player): string?
			--// Pcall
			local success, result = pcall(function()
				return TextService:FilterStringAsync(Text, Sender.UserId, Enum.TextFilterContext.PublicChat)
			end)
			
			--// Check result
			if not success then
				OspryQC:warn(`Failed to filter Message from {Sender.Name}!`)
				OspryQC:warn(result)
				return nil
			end
			
			--// Export
			local FilterResult = result:GetNonChatStringForBroadcastAsync()
			return FilterResult
		end,
		
		--// Initializes functions
		Init = function()
			
		end,
	}
end
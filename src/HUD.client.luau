local player=game:GetService("Players").LocalPlayer
local gui=Instance.new("ScreenGui");gui.Name="EmpireBeyond";gui.ResetOnSpawn=false;gui.Parent=player:WaitForChild("PlayerGui")
local label=Instance.new("TextLabel");label.Size=UDim2.new(0.9,0,0,64);label.Position=UDim2.new(0.05,0,0,12);label.BackgroundColor3=Color3.fromRGB(20,25,40);label.TextColor3=Color3.new(1,1,1);label.TextScaled=true;label.TextWrapped=true;label.Text="EMPIRE BEYOND | HRP GAME STUDIOS\nGather wood • Sell at market • Buy businesses";label.Parent=gui
local corner=Instance.new("UICorner");corner.Parent=label

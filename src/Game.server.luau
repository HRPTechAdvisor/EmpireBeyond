local Players=game:GetService("Players")
local DSS=game:GetService("DataStoreService"):GetDataStore("EmpireBeyond_v1")
local sessions={}
local function part(name,pos,size,color)
 local p=Instance.new("Part"); p.Name=name;p.Anchored=true;p.Position=pos;p.Size=size;p.Color=color;p.Parent=workspace;return p
end
part("City",Vector3.new(0,-1,0),Vector3.new(400,2,400),Color3.fromRGB(65,85,70))
local spawn=Instance.new("SpawnLocation");spawn.Position=Vector3.new(0,1,0);spawn.Anchored=true;spawn.Parent=workspace
local function action(p,label,fn)
 local prompt=Instance.new("ProximityPrompt");prompt.ActionText=label;prompt.ObjectText=p.Name;prompt.MaxActivationDistance=12;prompt.Parent=p
 prompt.Triggered:Connect(function(player)
 local s=sessions[player];local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
 if not s or not root or (root.Position-p.Position).Magnitude>15 or os.clock()-s.last<0.5 then return end
 s.last=os.clock();fn(s)
 end)
end
for i=1,12 do
 local p=part("Resource "..i,Vector3.new(i*10-65,2,35),Vector3.new(5,4,5),Color3.fromRGB(120,100,70))
 action(p,"Gather",function(s) s.wood.Value+=1 end)
end
local market=part("Market",Vector3.new(-20,2,-20),Vector3.new(8,4,8),Color3.fromRGB(40,140,180))
action(market,"Sell wood ($10)",function(s) if s.wood.Value>0 then s.wood.Value-=1;s.cash.Value+=10 end end)
local office=part("Business HQ",Vector3.new(20,2,-20),Vector3.new(8,4,8),Color3.fromRGB(180,140,40))
action(office,"Buy business ($100)",function(s) if s.cash.Value>=100 and s.biz.Value<20 then s.cash.Value-=100;s.biz.Value+=1 end end)
for i=1,8 do part("Tower "..i,Vector3.new(i*20-90,15,-70),Vector3.new(12,30,12),Color3.fromRGB(100,115,140)) end
local function save(p)
 local s=sessions[p];if not s or not s.loaded then return end
 local data={cash=s.cash.Value,wood=s.wood.Value,biz=s.biz.Value}
 local ok,err=pcall(function() DSS:SetAsync(tostring(p.UserId),data) end)
 if not ok then warn(err) end
end
Players.PlayerAdded:Connect(function(p)
 local ok,data=pcall(function() return DSS:GetAsync(tostring(p.UserId)) end)
 if not p.Parent then return end
 data=type(data)=="table" and data or {}
 local folder=Instance.new("Folder");folder.Name="leaderstats";folder.Parent=p
 local function stat(n,v) local x=Instance.new("IntValue");x.Name=n;x.Value=v;x.Parent=folder;return x end
 sessions[p]={cash=stat("Cash",tonumber(data.cash) or 50),wood=stat("Wood",tonumber(data.wood) or 0),biz=stat("Businesses",tonumber(data.biz) or 0),last=0,loaded=ok}
end)
Players.PlayerRemoving:Connect(function(p) save(p);sessions[p]=nil end)
game:BindToClose(function() for p in pairs(sessions) do save(p) end end)
task.spawn(function() while task.wait(10) do for _,s in pairs(sessions) do s.cash.Value+=s.biz.Value*5 end end end)
task.spawn(function() while task.wait(60) do for p in pairs(sessions) do save(p) end end end)

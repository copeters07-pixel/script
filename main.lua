--[[ SBO:R v28 | K menu | RightShift stop ]]
if getgenv().S then pcall(getgenv().S) end
local P=game:GetService("Players") local U=game:GetService("UserInputService") local V=game:GetService("VirtualUser")
local Cam=workspace.CurrentCamera local LP=P.LocalPlayer local myGui
local C={Aura=true,Farm=true,Bring=true,Parry=true,Quest=true,Range=30,PR=14,Delay=0.3}
local function log(x) print("[SBO] "..tostring(x)) end
local function T(o) local a,b=pcall(function() return o.Text end) return a and tostring(b) or "" end
local function rp(m) return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChild("Torso") end
local function ch() local c=LP.Character if not c then return end local h=c:FindFirstChildOfClass("Humanoid") if h and h.Health>0 and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart) then return c end end
local function rt() local c=ch() if c then return c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart end end
local function hm() local c=ch() if c then return c:FindFirstChildOfClass("Humanoid") end end
local function mob(m) if not m:IsA("Model") or m.Name:lower():match("^%s*q%d") then return false end local h=m:FindFirstChildOfClass("Humanoid") return h~=nil and h.Health>0 and rp(m)~=nil end
local function pool() local f=workspace:FindFirstChild("Mobs") or workspace:FindFirstChild("Enemies") if f then return f:GetChildren() end local o={} for _,d in ipairs(workspace:GetChildren()) do if d:IsA("Model") and d~=LP.Character then o[#o+1]=d end end return o end
local function near(rg) local r=rt() if not r then return end local b,bd for _,m in ipairs(pool()) do if mob(m) then local p=rp(m) local d=(p.Position-r.Position).Magnitude if (not rg or d<=rg) and (not bd or d<bd) then b,bd={m=m,r=p,d=d},d end end end return b end
local function an(m) local h=m:FindFirstChildOfClass("Humanoid") local a=h and h:FindFirstChildOfClass("Animator") if not a then return {} end local o,t=pcall(function() return a:GetPlayingAnimationTracks() end) if o then return t end return {} end
local function sP() local c=ch() if not c then return false end for _,k in ipairs({"Parrying","Parry","Blocking"}) do if c:GetAttribute(k)==true then return true end local b=c:FindFirstChild(k) if b and b:IsA("BoolValue") and b.Value then return true end end for _,t in ipairs(an(c)) do local n="" pcall(function() n=tostring(t.Animation and t.Animation.Name or ""):lower() end) if n:find("parry") or n:find("block") then return true end end return false end
local function sh(g) local c=g while c and c~=game do if c:IsA("LayerCollector") and not c.Enabled then return false end if c:IsA("GuiObject") and not c.Visible then return false end c=c.Parent end return true end
local function dlg()
local pg=LP:FindFirstChild("PlayerGui") if not pg then return end
for _,d in ipairs(pg:GetDescendants()) do
if d:IsA("GuiButton") and sh(d) and not (myGui and d:IsDescendantOf(myGui)) then
local s=(d.Name.." "..T(d)):lower() for _,c in ipairs(d:GetDescendants()) do if c:IsA("TextLabel") then s=s.." "..T(c):lower() end end
if s:find("decline") then return d.Parent end
end end end
local function acc()
local bk=dlg() if not bk then return end
local l={} for _,d in ipairs(bk:GetDescendants()) do if d:IsA("GuiButton") and sh(d) then l[#l+1]=d end end
for _,d in ipairs(l) do local s=(d.Name.." "..T(d)):lower() for _,c in ipairs(d:GetDescendants()) do if c:IsA("TextLabel") then s=s.." "..T(c):lower() end end if s:find("accept") then return d end end
for i=#l,1,-1 do if not (l[i].Name.." "..T(l[i])):lower():find("decline") then return l[i] end end
end
local function qa() local pg=LP:FindFirstChild("PlayerGui") if not pg then return false end local bk=dlg() for _,d in ipairs(pg:GetDescendants()) do if (d:IsA("TextLabel") or d:IsA("TextButton")) and sh(d) and not (myGui and d:IsDescendantOf(myGui)) and not (bk and d:IsDescendantOf(bk)) then local t=T(d) if t:find("ACTIVE QUEST") or t:find("Defeat") or t:find("Kill") or t:find("Collect") or t:find("Slay") then return true end end end return false end
local accAt=nil
local function qact() return qa() or (accAt and os.clock()-accAt<90) end
local function fire(b) if not b or not b.Parent then return end local p=b.AbsolutePosition+b.AbsoluteSize/2 local x,y=math.floor(p.X),math.floor(p.Y) pcall(function() mousemoveabs(x,y) end) task.wait(0.06) pcall(function() mouse1click() end) for _,n in ipairs({"MouseButton1Click","MouseButton1Down","Activated"}) do local s=b[n] if s then pcall(firesignal,s) end end end
local function key(k) pcall(function() V:CaptureController() V:SendKeyEvent(true,k,false,game) end) pcall(keypress,k) task.wait(0.05) pcall(function() V:CaptureController() V:SendKeyEvent(false,k,false,game) end) pcall(keyrelease,k) end
local function poke(m) local p for _,d in ipairs(m:GetDescendants()) do if d:IsA("ProximityPrompt") and d.Enabled then p=d break end end if p then pcall(function() p.MaxActivationDistance=50 p.HoldDuration=0 end) pcall(fireproximityprompt,p) end end
local function mv(p) local h=hm() if h then pcall(function() h:MoveTo(p or rt().Position) end) end end
local function tp(p) local r=rt() if r then pcall(function() r.CFrame=CFrame.new(p+Vector3.new(0,4,0)) r.AssemblyLinearVelocity=Vector3.zero end) end end
local function hit(t) local c=ch() local tl=c and c:FindFirstChildOfClass("Tool") if tl then pcall(function() tl:Activate() end) pcall(firesignal,tl.Activated) end local p=t.r.Position pcall(function() Cam.CFrame=CFrame.lookAt(Cam.CFrame.Position,p) end) local v=Cam.ViewportSize local q,on=Cam:WorldToViewportPoint(p) local pt=(on and q.Z>0) and Vector2.new(math.clamp(q.X,4,v.X-4),math.clamp(q.Y,4,v.Y-4)) or Vector2.new(v.X/2,v.Y/2) pcall(V.Button1Down,V,pt,Cam.CFrame) task.wait(0.05) pcall(V.Button1Up,V,pt,Cam.CFrame) end
local lp,tr,ht,brt=0,0,0,{}
task.spawn(function() while true do task.wait(0.05) pcall(function()
if not C.Parry then return end
local t=near(C.PR) if not t or sP() then return end
local at=false for _,x in ipairs(an(t.m)) do local n="" pcall(function() n=tostring(x.Animation and x.Animation.Name or ""):lower() end) if n:find("attack") or n:find("swing") then at=true break end end
if os.clock()-lp<(at and 0.16 or 0.4) then return end
lp=os.clock() tr=tr+1 local w=sP()
local pg=LP:FindFirstChild("PlayerGui") local dv=pg and pg:FindFirstChild("DeviceGui") local mo=dv and dv:FindFirstChild("Mobile") local b=mo and mo:FindFirstChild("MobileParryButton") if b then fire(b) end
task.spawn(key,Enum.KeyCode.E)
task.delay(0.12,function() if not w and sP() then ht=ht+1 end end)
end) end end)
local gv,gva,lt,st,idle,cyc,opn={},0,0,"idle",0,0,nil
local function scan() local o={} for _,d in ipairs(workspace:GetDescendants()) do if d:IsA("Model") and d~=LP.Character and d.Name:lower():match("^%s*q%d") then local r=rp(d) if r then o[#o+1]={m=d,r=r} end end end gv,gva=o,os.clock() end
local function gv2() local r=rt() if not r then return end if os.clock()-gva>3 then scan() end local b for _,g in ipairs(gv) do if g.m.Parent then local d=(g.r.Position-r.Position).Magnitude if not b or d<b.d then b={m=g.m,r=g.r,d=d} end end end return b end
task.spawn(function() while true do task.wait(0.35) pcall(function()
if not C.Quest then st="off" return end
local q=qact() local g=gv2() local d=dlg()
if q then opn=nil cyc=0
local t=near() if t then st="hunt" idle=0 if t.d>40 then tp(t.r.Position) else mv(t.r.Position) end return end
if g and g.d<14 and d then st="turnin" if os.clock()-lt>1.2 then lt=os.clock() local a=acc() if a then log("turn") fire(a) accAt=nil end end return end
if g then st="back" mv(g.r.Position) end return end
if g and g.d<14 then
if d then st="accept" if not opn then opn=os.clock() end
if os.clock()-opn>0.8 and os.clock()-lt>1.2 and cyc<6 then lt=os.clock() cyc=cyc+1 local a=acc() if a then log("click") fire(a) accAt=os.clock() end end return end
opn=nil cyc=0 st="talk" if os.clock()-lt>1.5 then lt=os.clock() poke(g.m) task.delay(0.6,function() if not dlg() then task.spawn(key,Enum.KeyCode.X) end end) end return end
idle=idle+0.35 if idle<1.2 or not g then return end
st="walk" mv(g.r.Position) local h=hm() if h and h.MoveDirection.Magnitude<0.05 then h.Jump=true end
end) end end)
local gui=Instance.new("ScreenGui") gui.Name="SBO" gui.ResetOnSpawn=false gui.Parent=LP:WaitForChild("PlayerGui") myGui=gui
local f=Instance.new("Frame") f.Size=UDim2.new(0,190,0,250) f.Position=UDim2.new(0,16,0,16) f.BackgroundColor3=Color3.fromRGB(16,16,20) f.BorderSizePixel=0 f.Active=true f.Draggable=true f.Parent=gui
local paints={}
for _,e in ipairs({{"Aura",22},{"Farm",44},{"Bring",66},{"Parry",88},{"Quest",110}}) do local k=e[1] local b=Instance.new("TextButton") b.Size=UDim2.new(1,-12,0,20) b.Position=UDim2.new(0,6,0,e[2]) b.BorderSizePixel=0 b.Font=Enum.Font.Gotham b.TextSize=11 b.TextColor3=Color3.new(1,1,1) b.Parent=f local function paint() b.Text=k.." ["..(C[k] and "ON" or "OFF").."]" b.BackgroundColor3=C[k] and Color3.fromRGB(28,105,58) or Color3.fromRGB(40,40,48) end paints[#paints+1]=paint b.MouseButton1Click:Connect(function() C[k]=not C[k] paint() if not C[k] then mv() end end) paint() end
local function offAll() C.Aura=false C.Farm=false C.Bring=false C.Parry=false C.Quest=false cyc=0 st="idle" accAt=nil for _,p in ipairs(paints) do p() end mv() end
local sb=Instance.new("TextButton") sb.Size=UDim2.new(1,-12,0,20) sb.Position=UDim2.new(0,6,0,132) sb.BackgroundColor3=Color3.fromRGB(140,35,35) sb.BorderSizePixel=0 sb.Font=Enum.Font.GothamBold sb.TextSize=11 sb.TextColor3=Color3.new(1,1,1) sb.Text="STOP ALL" sb.Parent=f
sb.MouseButton1Click:Connect(function() offAll() log("stopped") end)
local s=Instance.new("TextLabel") s.Size=UDim2.new(1,-12,0,24) s.Position=UDim2.new(0,6,0,154) s.BackgroundTransparency=1 s.Font=Enum.Font.Code s.TextSize=9 s.TextWrapped=true s.TextXAlignment=Enum.TextXAlignment.Left s.TextColor3=Color3.fromRGB(200,200,200) s.Text="..." s.Parent=f
task.spawn(function() while true do pcall(function()
if not rt() then return end
local t=near(C.Range)
s.Text=("p:%d/%d q:%s c:%d Q:%s d:%s"):format(tr,ht,st,cyc,tostring(qact()),tostring(dlg()~=nil))
if t and C.Aura then if t.d>10 then mv(t.r.Position) end hit(t)
elseif C.Farm then local n=near() if n then if n.d>40 then tp(n.r.Position) else mv(n.r.Position) end end local h=hm() if h and h.MoveDirection.Magnitude<0.05 then h.Jump=true end end
if C.Bring then local r=rt() for _,m in ipairs(pool()) do if mob(m) and os.clock()-(brt[m] or 0)>1.5 then local p=rp(m) if p and (p.Position-r.Position).Magnitude<70 then brt[m]=os.clock() pcall(function() p.CFrame=CFrame.new(r.Position+r.CFrame.LookVector*4) end) end end end end
end) task.wait(C.Delay) end end)
U.InputBegan:Connect(function(i,p) if p then return end if i.KeyCode==Enum.KeyCode.K then f.Visible=not f.Visible elseif i.KeyCode==Enum.KeyCode.RightShift then offAll() end end)
getgenv().S=function() gui:Destroy() end
log("loaded v28")

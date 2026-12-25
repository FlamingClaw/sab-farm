local cm="v43"local pB=game:GetService("Players")local K=pB.LocalPlayer or pB.PlayerAdded:Wait()local function jI(y_)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="CHURN "..cm,Text=y_,Duration=6})
end)end jI("script started")local function za()local ag=game:GetService("ReplicatedStorage")local ak=game:GetService("Workspace")
local pC=game:GetService("UserInputService")local az=(type(getgenv)=="function"and getgenv())or _G if type(az.SAB_KILL)=="function"then pcall(az.SAB_KILL)end
local z=(type(tick)=="function")and tick or os.clock local jJ=(function()local zb,zc=pcall(function()return game:GetService("VirtualUser")end)return zb and zc or nil end)()
local e={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,BuyGap=1.2,PlaceTries=3,PadDwell=0.7,
PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,
DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,RenderBlack=true,NcHook=az.SAB_NCHOOK==true,
FarmSpeed=0.1,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,GuildXpBuy=false,
Campfire=true,Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,
}local c={alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=z(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,}local ab={name=nil,rar=nil,at=z(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}
local E={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}local j={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,
rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,ours=false,byYou=false,openedAt=0,win=nil}
local o,A,d,y,F,H,J={},{},{},{},{},{},{}local q,P={},{}local jK={}local jL,gj,d8,d9={},{},{},{}local function W(pD)jL[#jL+1]=pD return pD end
local function ah(zd)task.wait(zd)if not c.alive then error(jK,0)end end local function D(gk)gk=os.date("%H:%M:%S").." "..tostring(gk)
table.insert(gj,1,gk)if#gj>6 then table.remove(gj)end c.logN=(c.logN or 0)+1 d8[#d8+1]=gk if#d8>80 then table.remove(d8,1)end
end local function gl(pE)if type(pE)~="string"then return""end return(pE:lower():gsub("[^%w]",""))end local function T(ze)
local pF=gl(ze)local jM=pF:gsub("butter$","")if jM==""then jM=pF end return jM end local function aR(jN)if type(jN)~="string"then return false end
local jO=T(jN)if jO==""then return false end if q.isLimited and q.isLimited(jN)then return q.limitedHere()end
if q.want then return q.want(jO)end return e.Targets[jO]==true end local function zf(d_)d_=d_:lower()return d_:find("squishy",1,true)~=nil or d_:match("butter$")~=nil or d_:match("butter[^%a]")~=nil
end local jP={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function av(ea)if type(ea)~="number"then return"?"end
local gm=1 while math.abs(ea)>=1000 and gm<#jP do ea=ea/1000 gm=gm+1 end local zg=string.format("%.2f",ea):gsub("%.?0+$","")
return zg..jP[gm]end local function zh(pG)if type(pG)~="string"then return nil end local zi,eb=pG:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local jQ=tonumber(zi)if not jQ then return nil end if eb==""then return jQ end local zj={qd="qa",qn="qi"}eb=zj[eb:lower()]or eb
for zk,zl in ipairs(jP)do if zl:lower()==eb:lower()then return jQ*1000^(zk-1)end end return nil end local function bn()
local jR=K:FindFirstChild("MoneyValue")if jR and type(jR.Value)=="number"then return jR.Value end local pH=K:GetAttribute("BoardValueMoney")
if type(pH)=="number"then return pH end local pI=K:FindFirstChild("leaderstats")if pI then for Kn,zm in ipairs({"Cash","Money","Coins"})do
local jS=pI:FindFirstChild(zm)if jS and type(jS.Value)=="number"then return jS.Value end end end end local function gn(zn)
local jT=zn:GetFullName()if c.plot then local jU=c.plot:GetFullName()if jT:sub(1,#jU)==jU then return jT:sub(#jU+2)end
end return jT end local function aq()local go=K.Character if go and go:FindFirstChild("HumanoidRootPart")then
local pJ=go:FindFirstChildOfClass("Humanoid")if pJ and pJ.Health>0 then return go end end end local function bI()
local jV=ak:FindFirstChild("Plots")if not jV then return nil end local function pK(zo)local pL=zo:FindFirstChild("Plate")
return pL~=nil and pL:FindFirstChild("EditStackAttachment",true)~=nil end local pM=K:GetAttribute("PlotNumber")
if pM~=nil then local jW=jV:FindFirstChild(tostring(pM))if jW and pK(jW)then return jW end end for Ko,pN in ipairs(jV:GetChildren())do
if pK(pN)then return pN end end end local function ec(pO)local bJ=pO and pO.Parent for Kp=1,6 do if not bJ then return nil end
if bJ:IsA("BasePart")then return bJ end if bJ:IsA("Model")then return bJ.PrimaryPart or bJ:FindFirstChildWhichIsA("BasePart",true)end
bJ=bJ.Parent end end local function pP(pQ)local jX=pQ.Parent if jX and jX:IsA("Attachment")then return jX.WorldPosition end
local pR=ec(pQ)return pR and pR.Position end local function pS()local c9=c.plot and c.plot:FindFirstChild("Plate")
if not c9 then return nil end if c9:IsA("BasePart")then return c9 .Position end if c9:IsA("Model")then return c9:GetPivot().Position end
local pT=c9:FindFirstChildWhichIsA("BasePart",true)return pT and pT.Position end local function pU()local jY={}
local pV=c.plot and c.plot:FindFirstChild("WaxStations")if pV then for Kq,zp in ipairs(pV:GetChildren())do local pW=zp:FindFirstChild("SquishyPlaceHolder")
local jZ=pW and pW:FindFirstChild("PlacePrompt")if jZ and jZ:IsA("ProximityPrompt")then jY[#jY+1]=jZ end end end
return jY end local function gp()local pX,j0=pU(),0 for Kr,zq in ipairs(pX)do if zq.Enabled then j0=j0+1 end end
local j1=#pX local j2=K:GetAttribute("WaxStations")if type(j2)=="number"and j2>j1 then j1=j2 end return j0,j1
end local function zr()local pY=aq()local pZ=pY and pY.HumanoidRootPart.Position local j3,p0 for Ks,j4 in ipairs(pU())do
if j4 .Enabled then local p1=pP(j4)local p2=(p1 and pZ)and(p1-pZ).Magnitude or 1e9 if not j3 or p2<p0 then j3,p0=j4,p2 end
end end return j3 end local function p3()local gq=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not gq then return nil end local p4=gq:FindFirstChild("BuyPromptAttachment")local gr=(p4 and p4:FindFirstChild("BuyPrompt"))or gq:FindFirstChild("BuyPrompt",true)
if gr and gr:IsA("ProximityPrompt")and gr:IsDescendantOf(gq)then return gr end end local p5={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local zs={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local al={order={},price={},dirty=false}local N={seen={},at=0,boxes={},built=0}local ae={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local j5="SAB_order.txt"local function gs()if not al.dirty or type(writefile)~="function"then return end local aJ={}
for zt,zu in pairs(al.price)do aJ[#aJ+1]="P|"..zt.."|"..string.format("%.0f",zu)end for zv,zw in pairs(al.order)do aJ[#aJ+1]="O|"..zv.."|"..table.concat(zw,",")end
if j.learned and j.enc then aJ[#aJ+1]="M|mode|"..tostring(j.learned.mode or"")for zx,gt in ipairs(j.learned.seq)do
local p6={}for p7=1,gt.n do p6[p7]=j.enc(gt.args[p7])end aJ[#aJ+1]=("A|%d|%s|%d|%s"):format(zx,gt.m,gt.n,table.concat(p6,";"))
end end local function j6(zy,zz,gu)local p8={}for p9=1,gu.n do p8[p9]=j.enc(gu.args[p9])end aJ[#aJ+1]=("R|%d|%s|%s|%d|%s"):format(zz,zy,gu.m,gu.n,table.concat(p8,";"))
end if j.enc then for zA,zB in ipairs(E.rec.rules)do j6("rules",zA,zB)end if E.rec.on then j6("on",0,E.rec.on)end
if E.rec.off then j6("off",0,E.rec.off)end end for Kt,ed in pairs(N.seen)do aJ[#aJ+1]=("K|%s|%s|%s|%s"):format(ed.name,ed.title or"",ed.rar or"",ed.price and string.format("%.0f",ed.price)or"")
end if pcall(writefile,j5,table.concat(aJ,"\n"))then al.dirty=false end end local function zC()if type(isfile)~="function"or type(readfile)~="function"then return end
local zD,zE=pcall(isfile,j5)if not(zD and zE)then return end local zF,p_=pcall(readfile,j5)if not(zF and type(p_)=="string")then return end
for zG in p_:gmatch("[^\n]+")do local c_,da,bo=zG:match("^(%a)|([^|]+)|(.*)$")if c_=="P"then al.price[da]=tonumber(bo)
elseif c_=="M"then j.loadMode=(bo~=""and bo~="nil")and bo or nil elseif c_=="A"and j.dec then local qa=tonumber(da)
local qb,gv,zH=bo:match("^([^|]+)|(%d+)|(.*)$")if qa and qb then gv=tonumber(gv)local qc,gw={},0 for zI in(zH..";"):gmatch("([^;]*);")do
gw=gw+1 if gw<=gv then qc[gw]=j.dec(zI)end end j.loadSeq=j.loadSeq or{}j.loadSeq[qa]={m=qb,n=gv,args=qc}end elseif c_=="R"and j.dec then
local qe=tonumber(da)local gx,zJ,gy,zK=bo:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if qe and gx then gy=tonumber(gy)
local qf,gz={},0 for zL in(zK..";"):gmatch("([^;]*);")do gz=gz+1 if gz<=gy then qf[gz]=j.dec(zL)end end local j7={m=zJ,n=gy,args=qf}
if gx=="rules"then E.rec.rules[qe]=j7 elseif gx=="on"then E.rec.on=j7 elseif gx=="off"then E.rec.off=j7 end end
elseif c_=="K"then local qg,qh,zM=bo:match("^([^|]*)|([^|]*)|(.*)$")N.seen[N.key(da)]={name=da,title=qg~=""and qg or nil,
rar=qh~=""and qh or nil,price=tonumber(zM)}elseif c_=="O"and bo~=""then local gA={}for zN in bo:gmatch("[^,]+")do gA[#gA+1]=zN end
if#gA>0 then al.order[da]=gA end end end end local function zO(gB)if type(gB)~="table"then return end local cn,qi=gB.rarity,gB.contents
if type(cn)~="string"or cn==""or type(qi)~="table"then return end local ee={}for Ku,gC in ipairs(qi)do if type(gC)=="table"and type(gC.butter)=="string"then
ee[#ee+1]={n=gC.butter,ch=tonumber(gC.chance)or 0}end end if#ee==0 then return end table.sort(ee,function(zP,zQ)return zP.ch>zQ.ch end)
local ef,eg={},false for zR,zS in ipairs(ee)do ef[zR]=zS.n end local j8=al.order[cn]if not j8 or#j8~=#ef then eg=true end
if not eg then for qj=1,#ef do if j8[qj]~=ef[qj]then eg=true break end end end al.order[cn]=ef local j9=tonumber(gB.price)
if j9 and al.price[cn]~=j9 then al.price[cn]=j9 eg=true end if eg then al.dirty=true ae.at=0 D("learned the "..cn.." order from its crate")
end end local function db(zT,zU)local zV=zT:FindFirstChild(zU,true)local zW,j_=pcall(function()return zV.Text end)
return(zW and type(j_)=="string"and j_~="")and j_ or nil end local function am(qk)return ae.pretty[qk]or qk end
N.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function N.key(zX)return gl(zX or"")end
function N.learn(bp)if type(bp)~="table"or type(bp.name)~="string"then return end local ka=N.key(bp.name)local bq=N.seen[ka]or{}
local zY=(N.seen[ka]==nil)or(tonumber(bp.price)and bq.price~=tonumber(bp.price))bq.name,bq.title=bp.name,bp.title or bq.title
bq.rar,bq.price=bp.rarity or bq.rar,tonumber(bp.price)or bq.price N.seen[ka]=bq if zY then N.at,al.dirty=z(),true end
end function N.wanted(ql)if ql==nil then return false end local kb=N.key(ql)return e.CrateTicks[kb]==true or(e.BestCrate and q.bestCrate~=nil and(kb==q.bestCrate or kb==q.bestCrateTitle))
end function N.list()local dc={}for zZ,gD in ipairs(N.base)do dc[N.key(gD[1])]={name=gD[1],title=gD[2],rar=gD[3],i=zZ}end
for Kv,eh in ipairs(ae.rarOrder)do local qm=false for Kw,z0 in pairs(dc)do if z0 .rar==eh then qm=true break end end
if not qm and eh~="?"then local qo=eh:gsub("[^%w]","").."Crate"dc[N.key(qo)]={name=qo,title=eh.." Crate",rar=eh,i=50,guess=true}
end end for qp,gE in pairs(N.seen)do local a_=dc[qp]or{i=100}a_.name,a_.title,a_.rar=gE.name or a_.name,gE.title or a_.title,gE.rar or a_.rar
a_.price,a_.guess=gE.price or a_.price,nil dc[qp]=a_ end local ei,gF={},{}for z1,z2 in ipairs(p5)do ei[z2]=z1 end
for z3,qq in ipairs(ae.rarOrder)do ei[qq]=ei[qq]or(20+z3)end for z4,ej in pairs(dc)do ej.k=z4 ej.price=ej.price or al.price[ej.rar or""]
gF[#gF+1]=ej end table.sort(gF,function(co,cp)if co.price and cp.price and co.price~=cp.price then return co.price<cp.price end
local qr,qs=ei[co.rar or""]or 99,ei[cp.rar or""]or 99 if qr~=qs then return qr<qs end if(co.i or 100)~=(cp.i or 100)then return(co.i or 100)<(cp.i or 100)end
return co.k<cp.k end)return gF end local function z5()local qt=ag:FindFirstChild("Assets")local qu=qt and qt:FindFirstChild("Squishies")
if not qu then return false end local kc,qv,dd={},{},{}local gG=0 for Kx,gH in ipairs(qu:GetChildren())do local ek=T(gH.Name)
if ek~=""and not kc[ek]then local gI=db(gH,"RarityText")or"?"kc[ek]=gI qv[ek]=db(gH,"NameText")or gH.Name dd[gI]=dd[gI]or{}
table.insert(dd[gI],ek)gG=gG+1 end end if gG==0 then return false end for qw,z6 in pairs(dd)do local qx=al.order[qw]or zs[qw]
local kd={}if qx then for z7,z8 in ipairs(qx)do kd[T(z8)]=z7 end end table.sort(z6,function(qy,qz)local ke,kf=kd[qy],kd[qz]
if ke and kf then return ke<kf end if ke then return true end if kf then return false end return am(qy)<am(qz)
end)end local kg={}for z9,z_ in ipairs(p5)do kg[z_]=z9 end local gJ,cq={},{}for Aa in pairs(dd)do gJ[#gJ+1]=Aa end
pcall(function()for Ab,Ac in ipairs(require(ag.Modules.SquishyRNG).Keys)do cq[Ac]=Ab end end)table.sort(gJ,function(de,df)
if cq[de]and cq[df]and cq[de]~=cq[df]then return cq[de]<cq[df]end local kh,ki=al.price[de],al.price[df]if kh and ki and kh~=ki then return kh<ki end
local kj,kk=kg[de],kg[df]if kj and kk then return kj<kk end if kj then return true end if kk then return false end
return de<df end)ae.rar,ae.pretty,ae.members,ae.rarOrder,ae.n,ae.at=kc,qv,dd,gJ,gG,z()return true end local function kl()
if ae.at==0 or(z()-ae.at)>120 then pcall(z5)end return ae.n>0 end local function Ad(Ae)local qA=T(Ae)return ae.rar[qA]or(ab.name and T(ab.name)==qA and ab.rar)or"?"
end local function Af()local gK={}local Ag=((e.Best or 0)>0 and next(q.best or{}))and q.best or e.Targets for Ah,Ai in pairs(Ag)do if Ai then gK[#gK+1]=am(Ah)end end
table.sort(gK)return gK end local ar={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..K.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function qB()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function gL(qC)if type(makefolder)~="function"then return end local Aj,Ak=pcall(isfolder,qC)if not(Aj and Ak)then pcall(makefolder,qC)end
end local function el(qD)if type(isfile)~="function"or type(readfile)~="function"then return nil end local Al,Am=pcall(isfile,qD)
if not(Al and Am)then return nil end local An,Ao=pcall(readfile,qD)return An and Ao or nil end local function gM(Ap,Aq)
if type(writefile)~="function"then return false end return(pcall(writefile,Ap,Aq))end local function qE(Ar)local em={}
if type(listfiles)~="function"then return em end local As,qF=pcall(listfiles,Ar)if not As or type(qF)~="table"then return em end
for Ky,At in ipairs(qF)do em[#em+1]=tostring(At)end return em end local function qG()local gN={}for Kz,Au in ipairs(qE(ar.cfg))do
local qH=Au:match("([^/\\]+)%.txt$")if qH then gN[#gN+1]=qH end end table.sort(gN)return gN end local function Av()
local ac={"V|1"}ac[#ac+1]="N|Every|"..tostring(e.Every)ac[#ac+1]="N|GlazeLead|"..tostring(e.GlazeLead)ac[#ac+1]="N|FpsCap|"..tostring(e.FpsCap)
ac[#ac+1]="N|MemLimit|"..tostring(e.MemLimit)ac[#ac+1]="N|Best|"..tostring(e.Best or 0)for KA,qI in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ac[#ac+1]="S|"..qI.."|"..e[qI]end
do local gO={}for Aw,gP in pairs(e.Pets)do local qJ=(gP.b and"b"or"")..(gP.g and"g"or"")..(gP.w and"w"or"")..(tonumber(gP.f)==-1 and"k"or"")
if qJ~=""then gO[#gO+1]=Aw.."|"..qJ end end table.sort(gO)ac[#ac+1]="P|-"for KB,Ax in ipairs(gO)do ac[#ac+1]="P|"..Ax end
end for KC,qK in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ac[#ac+1]="B|"..qK.."|"..(e[qK]and"1"or"0")end local km=K:GetAttribute("AutoRollRules")if type(km)=="string"and km~=""then e.ARrules,e.ARstop=km,tostring(K:GetAttribute("AutoRollStop")or"")end
if e.ARrules~=""then ac[#ac+1]="S|rules|"..e.ARrules ac[#ac+1]="S|stop|"..e.ARstop end if c.winPos then ac[#ac+1]=("W|%d|%d"):format(c.winPos[1],c.winPos[2])end
if c.togPos then ac[#ac+1]=("G|%d|%d"):format(c.togPos[1],c.togPos[2])end for KD,kn in ipairs({{"T",e.Targets},{"K",e.CrateTicks}})do
local gQ={}for Ay,Az in pairs(kn[2])do if Az then gQ[#gQ+1]=Ay end end table.sort(gQ)ac[#ac+1]=kn[1].."|-"for KE,AA in ipairs(gQ)do ac[#ac+1]=kn[1].."|"..AA end
end return table.concat(ac,"\n")end local function AB(ko)if type(ko)~="string"or ko==""then return false end local qL,qM,qN,qO,en={},false,{},false,nil
for AC in ko:gmatch("[^\n]+")do local aK,ai,aC=AC:match("^(%a)|([^|]*)|?(.*)$")if aK=="N"and ai=="Every"then local kp=tonumber(aC)
if kp and kp>=1 then e.Every=math.floor(kp)end elseif aK=="N"and(ai=="FpsCap"or ai=="MemLimit")then local kq=tonumber(aC)
if kq and kq>=0 then e[ai]=math.floor(kq)end elseif aK=="N"and ai=="Best"then local gR=tonumber(aC)if gR and gR>=0 and gR<=4 then e.Best=math.floor(gR)end
elseif aK=="N"and ai=="GlazeLead"then local gS=tonumber(aC)if gS and gS>=5 and gS<=600 then e.GlazeLead=math.floor(gS)end
elseif aK=="S"and(ai=="TeamNormal"or ai=="TeamFull"or ai=="TeamGlaze"or ai=="TeamWax")then e[ai]=aC elseif aK=="P"and ai~=""then
if not en then en={}end if ai~="-"and aC~=""then en[ai]={b=aC:find("b",1,true)and true or nil,g=aC:find("g",1,true)and true or nil,
w=aC:find("w",1,true)and true or nil,f=aC:find("k",1,true)and-1 or nil}end elseif aK=="B"then if e[ai]~=nil then e[ai]=(aC=="1")end
elseif aK=="S"and ai=="rules"then e.ARrules=aC elseif aK=="S"and ai=="stop"then e.ARstop=aC elseif aK=="W"then
c.winPos={tonumber(ai)or 10,tonumber(aC)or 44}elseif aK=="G"then c.togPos={tonumber(ai)or 10,tonumber(aC)or 300}
elseif aK=="T"and ai~=""then if ai~="-"then qL[ai]=true end qM=true elseif aK=="K"and ai~=""then if ai~="-"then qN[ai]=true end
qO=true end end if qM then e.Targets=qL end if qO then e.CrateTicks=qN end if en then e.Pets=en end return true
end local function eo(dg)if not qB()then return false,"this executor cannot write files"end dg=(dg or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")
if dg==""then return false,"give the config a name"end gL(ar.dir)gL(ar.cfg)if not gM(ar.cfg.."/"..dg..".txt",Av())then return false,"could not write the file"end
c.config=dg return true,dg end local function kr(gT)local qP=el(ar.cfg.."/"..gT..".txt")if not qP then return false,"no config called "..tostring(gT)end
if not AB(qP)then return false,"that config looks empty"end c.config=gT return true,gT end local function ks(qQ)
gL(ar.dir)gM(ar.auto,qQ or"")c.autoload=qQ end local function AD()if c.selfPath then return c.selfPath end local gU
for KF,AE in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",ar.dir})do for KG,qR in ipairs(qE(AE))do local kt=qR:lower()
if kt:sub(-4)==".lua"and(kt:find("sab_farm",1,true)or kt:find("sab farm",1,true))then gU=gU or qR end end end
c.selfPath=gU return gU end ar.stub=[[
-- SAB autoloader v2: loads the newest SAB farm from GitHub on every join (a saved copy if GitHub is down).
task.spawn(function()
    task.wait(6)
    local G = (type(getgenv) == "function" and getgenv()) or _G
    if type(G.SAB) == "table" and type(G.SAB.S) == "table" and G.SAB.S.alive then return end -- already running
    local url, cache, src = "https://raw.githubusercontent.com/FlamingClaw/sab-farm/main/SAB_Farm.lua", "SAB/SAB_Farm_cache.lua", nil
    for _ = 1, 3 do
        local ok, s = pcall(function() return game:HttpGet(url .. "?t=" .. tostring(tick())) end)
        if ok and type(s) == "string" and #s > 1000 and s:find("SAB_KILL", 1, true) then src = s break end
        task.wait(3)
    end
    if src then
        pcall(function() if type(makefolder) == "function" then pcall(makefolder, "SAB") end writefile(cache, src) end)
    else
        local ok, s = pcall(readfile, cache)
        if ok and type(s) == "string" and #s > 1000 then src = s end
    end
    if not src and type(listfiles) == "function" then -- an older setup: a copy saved by hand
        for _, d in ipairs({ "", "scripts", "Scripts", "Delta", "Delta/Scripts", "SAB" }) do
            local ok, fs = pcall(listfiles, d)
            if ok and type(fs) == "table" then
                for _, f in ipairs(fs) do
                    local low = tostring(f):lower()
                    if not src and low:sub(-4) == ".lua" and low:find("sab_farm", 1, true) and not low:find("autoload", 1, true) then
                        local okr, s = pcall(readfile, tostring(f))
                        if okr and type(s) == "string" and #s > 1000 then src = s end
                    end
                end
            end
        end
    end
    if src then
        local fn = loadstring(src)
        if fn then pcall(fn) end
    end
end)
]]
local function AF()if not qB()then return false,"this executor cannot write files"end gL("autoexec")if not gM(ar.exec,ar.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local gV=(function()local AG,AH=pcall(function()return game:GetService("TeleportService")end)return AG and AH or nil end)()
local function qS()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local AI=queueonteleport or queue_on_teleport return(pcall(AI,ar.stub))end local function ep(AJ)if c.rejoining then return end
c.rejoining=true D("REJOIN ("..AJ..")")pcall(gs)if c.autoload then pcall(eo,c.autoload)end local AK=qS()D(AK and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for KH=1,30 do if not gV then break end pcall(function()gV:Teleport(game.PlaceId,K)end)task.wait(10)
end end)end local function AL()local AM,qT=pcall(function()return game:GetService("GuiService")end)if AM and qT then
pcall(function()W(qT.ErrorMessageChanged:Connect(function()if e.Rejoin then ep("roblox error message")end end))
end)end pcall(function()local qU=game:GetService("CoreGui")local qV=qU and qU:WaitForChild("RobloxPromptGui",15)
local qW=qV and qV:WaitForChild("promptOverlay",15)if qW then W(qW.ChildAdded:Connect(function(AN)if e.Rejoin and tostring(AN.Name):lower():find("errorprompt",1,true)then ep("disconnect prompt")end
end))end end)if gV then pcall(function()W(gV.TeleportInitFailed:Connect(function()c.rejoining=false if e.Rejoin then task.delay(5,function()ep("teleport retry")end)end
end))end)end end local function qX(AO)local qY=c.plot and c.plot:FindFirstChild(AO)if not qY then return nil,false end
for KI,ku in ipairs(qY:GetChildren())do if ku:IsA("Model")or ku:IsA("BasePart")then return ku,true end end return nil,true
end local function bK()local bL=qX("RolledSquishy")if not bL then return nil end return{model=bL,name=bL.Name,pretty=db(bL,"NameText")or am(T(bL.Name)),
rar=db(bL,"RarityText")or Ad(bL.Name),price=db(bL,"PriceText")}end local function qZ(kv)return type(kv)=="string"and(ae.rar[T(kv)]~=nil or zf(kv))
end local function ad()local kw=qX("SquishyEquipped")if kw then c.carrySrc,j.heldAt="model",z()return kw.Name,kw end
local q0=K.Character if q0 then for KJ,eq in ipairs(q0:GetDescendants())do if(eq:IsA("Model")or eq:IsA("Tool"))and qZ(eq.Name)then
c.carrySrc,j.heldAt="character",z()return eq.Name,eq end end end local gW=K:GetAttribute("SquishyEquipped")if type(gW)=="string"and gW~=""and qZ(gW)and z()>=(c.carryBlind or 0)then
c.carrySrc="attribute"return gW,nil end c.carrySrc=nil end local function KK()local KL,AP=ad()return AP end local function cr()
local er=bK()local gX=er and zh(er.price)local gY=bn()if gX and gY and gY<gX then return gY,gX end if er and type(er.price)=="string"and er.price:find("%d")and not gX then return gY or 0,math.huge end
end local function cs(AQ)d9[#d9+1]=os.date("%H:%M:%S").." "..AQ if#d9>40 then table.remove(d9,1)end end local function AS(ct,gZ)
if type(ct)~="string"then return end cs(("Roll(%s,%s)"):format(ct,tostring(gZ)))if ct:lower():find("crate",1,true)then
j.rolled,j.rolledAt=ct,z()return end ab.seq=ab.seq+1 ab.name,ab.at=ct,z()ab.rar=type(gZ)=="string"and gZ or nil
c.rolls=c.rolls+1 if aR(ct)then D(("ROLL %s [%s] = TARGET"):format(ct,tostring(gZ)))end end local function AT(cu)
if type(cu)~="table"then return end local g0=cu.butter or cu.itemName if type(g0)~="string"then return end c.gifts=c.gifts+1
ab.gift,ab.giftAt=g0,z()if type(cu.giftId)=="string"then local q1=ag:FindFirstChild("Remotes")local q2=q1 and q1:FindFirstChild("GiftThanks")
if q2 then pcall(function()q2:FireServer(cu.giftId)end)end end cs("Gift("..g0 .." from "..tostring(cu.fromName)..")")
D(("GIFT from %s: %s - it will not be waxed"):format(tostring(cu.fromName),g0))end local function AU()local q3=ag:WaitForChild("Remotes",30)
if not c.alive then return end if not q3 then D("Remotes folder missing - no roll events")return end W(K:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local q4=K:GetAttribute("SquishyEquipped")if type(q4)=="string"and q4~=""then j.heldAt=z()end end))local A0={
SquishyRollAnimation=AS,InitSquishy=function(q5)ab.init,ab.initAt=tostring(q5),z()cs("Init("..tostring(q5)..")")end,
CrateUpdate=function(dh,q6)pcall(zO,dh)pcall(N.learn,dh)if type(dh)=="table"then local AV=q6==true or(j.rolled~=nil and z()-j.rolledAt<15)or j.waiting
if not AV then return end local AW=not j.waiting local AX=j.on j.waiting,j.data,j.at=true,dh,z()j.on=(q6==true)
j.title=tostring(dh.title or dh.name or"crate")if j.on and not AX then j.openedAt,j.byYou=z(),not j.ours if j.onShow then task.spawn(j.onShow)end
end if j.on then cs("CrateWindow open("..j.title..")")elseif AW then cs("Crate waiting("..j.title..")")D(j.title.." is waiting on your stand")
end else if j.waiting then cs("Crate gone")end j.on,j.waiting,j.data,j.prompt=false,false,nil,nil local AY=j.byYou
j.summonFails,j.ours,j.byYou=0,false,false if j.onGone then task.spawn(j.onGone,AY)end if j.classify then local AZ=z()
task.spawn(function()pcall(j.classify,AZ)end)end end end,GiftReceived=AT,}for g1,A1 in pairs(A0)do local kx=q3:FindFirstChild(g1)
if kx and kx:IsA("RemoteEvent")then W(kx.OnClientEvent:Connect(A1))elseif g1~="CrateUpdate"and g1~="GiftReceived"then D("remote "..g1 .." missing")end
end end local function ky()local cv=bK()if cv then if aR(cv.name)then return{state="match",shown=cv.pretty,src="pad",info=cv}
end return{state="skip",info=cv,level="idle",text=("on pad: %s [%s] - not ticked"):format(cv.pretty,tostring(cv.rar))}
end if ab.name and(z()-ab.at)<4 then if aR(ab.name)then return{state="match",shown=am(T(ab.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(am(T(ab.name)),tostring(ab.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function g2(A2,A3,A4,A5)
local g3=RaycastParams.new()g3 .FilterType=Enum.RaycastFilterType.Exclude local kz={K.Character}for KM,A6 in ipairs(A5 or{})do kz[#kz+1]=A6 end
g3 .FilterDescendantsInstances=kz pcall(function()g3 .RespectCanCollide=true end)local q7=ak:Raycast(Vector3 .new(A2,A3+4,A4),Vector3 .new(0,-30,0),g3)
return q7 and q7 .Position or nil end local function di(q8)local q9=q8:FindFirstChildOfClass("Humanoid")return((q9 and q9 .HipHeight)or 2)+q8 .HumanoidRootPart.Size.Y/2+0.2
end local function kA(A7,A8)local kB=A7:FindFirstChildOfClass("Humanoid")local A9=z()while z()-A9<A8 do if kB and(kB.FloorMaterial~=Enum.Material.Air or kB.SeatPart)then return true end
ah(0.05)end return false end local function aG(A_,kC,kD)local q_=A_.HumanoidRootPart q_.AssemblyLinearVelocity=Vector3 .new(0,0,0)
q_.CFrame=kD and CFrame.new(kC,Vector3 .new(kD.X,kC.Y,kD.Z))or CFrame.new(kC)end local function cw(br,ra)local cx=aq()
if not cx or not br then return false end local bM=br.Position local g4=math.clamp(math.max(br.Size.X,br.Size.Z)/2+2.2,3,7)
local rb=(ra and ra.MaxActivationDistance)or 10 if g4>rb-2 then g4=math.max(2.5,rb-2)end local es={}local function cy(et)
et=Vector3 .new(et.X,0,et.Z)if et.Magnitude>0.05 then es[#es+1]=et.Unit end end local rc=pS()if rc then cy(rc-bM)end
cy(br.CFrame.LookVector)cy(-br.CFrame.LookVector)cy(br.CFrame.RightVector)cy(-br.CFrame.RightVector)cy(cx.HumanoidRootPart.Position-bM)
if#es==0 then cy(Vector3 .new(0,0,1))end local Ba,g5=di(cx),false for KN,Bb in ipairs(es)do local g6=bM+Bb*g4
local kE=g2(g6 .X,bM.Y,g6 .Z,{br})if kE and math.abs(kE.Y-bM.Y)<14 then aG(cx,Vector3 .new(g6 .X,kE.Y+Ba,g6 .Z),bM)
if kA(cx,0.7)then g5=true break end end end if not g5 then aG(cx,bM+es[1]*g4+Vector3 .new(0,3,0),bM)g5=kA(cx,1)
end ah(0.12)return g5 end local function rd(eu)if not eu.Parent or not eu.Enabled then return false end pcall(function()eu:InputHoldBegin()end)
ah(math.max(eu.HoldDuration,0)+0.08)pcall(function()eu:InputHoldEnd()end)return true end local function ao(rf,Bc)
local Bd=z()while z()-Bd<Bc do if rf()then return true end ah(0.05)end return rf()end local function ev(dj,Be,rg,Bf)
local Bg=c.zapFirst and{"zap","hold"}or{"hold","zap"}for Bh,kF in ipairs(Bg)do if Bh==2 and(Bf or not(dj.Parent and dj.Enabled and(not rg or rg())))then break end
local kG if kF=="hold"then kG=rd(dj)else kG=type(fireproximityprompt)=="function"and dj.Parent~=nil and dj.Enabled and pcall(fireproximityprompt,dj)end
if kG and ao(Be,1.2)then c.zapFirst=(kF=="zap")return true,kF end end return false end local function rh(kH)local bN=p3()
if not bN or not bN.Enabled then D("buy: nothing on the pad")return false end do local ri,rj=cr()if ri then c.cashFails=(c.cashFails or 0)+1
c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("not buying: have $%s, price %s"):format(av(ri),rj==math.huge and"unreadable"or("$"..av(rj))))
return false end end local kI=ec(bN)if not kI then D("buy: pad part missing")return false end c.lastBuyAt=z()
local Bi,rk=ab.seq,bn()local rl=aq()local Bj=rl and(rl.HumanoidRootPart.Position-kI.Position).Magnitude>12 cw(kI,bN)
if Bj then ah(0.4)end if not bN.Enabled then D("buy aborted: pad emptied")return false end local dk=ky()if not kH and dk.state~="match"then
D("buy aborted: "..(dk.text or"pad changed"))c.matchSince=nil return false end local kJ=dk.info and dk.info.name or(dk.state=="match"and ab.name)or nil
local function Bk()return bN.Enabled and ad()==nil and(kH or ky().state=="match")end local Bl,Bm=ev(bN,function()
return ad()~=nil or((not bN.Enabled)and(kH or ab.seq==Bi))end,Bk,cr()~=nil)if Bl then ao(function()return ad()~=nil end,0.8)
local ew=ad()local rm=bn()c.holding,c.bought,c.cashFails,c.buyMiss=true,c.bought+1,0,0 c.matchSince=nil ab.name,ab.rar,ab.at=nil,nil,z()
D(("BOUGHT %s%s via %s"):format(ew and am(T(ew))or(dk.shown or"?"),(rk and rm)and(" for $"..av(rk-rm))or"",Bm))
if ew and kJ and T(ew)~=T(kJ)then D(("note: picked up %s, not %s"):format(ew,kJ))end return true end local g7=bK()
if cr()then c.cashFails=c.cashFails+1 c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("BUY REFUSED: cash short - have $%s, price %s"):format(av(bn()),(g7 and g7 .price)or"?"))
else c.buyMiss=(c.buyMiss or 0)+1 c.noCashUntil=z()+(c.buyMiss<=3 and 1 or 6)D(("buy did not go through (%s, try %d) - again in %ds"):format(g7 and g7 .price or"?",c.buyMiss,c.buyMiss<=3 and 1 or 6))
end return false end local function rn()local ex=ad()if not ex then c.holding=false D("place: hands are empty")
return false end if not aR(ex)then D(("REFUSED TO WAX %s - it is not ticked"):format(am(T(ex))))return false end
for KO=1,e.PlaceTries do local bO=zr()if not bO then D("place: no free station")break end local ro=ec(bO)if ro then
cw(ro,bO)local rp=ad()if not rp then c.holding=false D("place: hands emptied on the way")return false end if not aR(rp)then D("place: what I carry changed, not waxing it")return false end
if bO.Enabled then local Bn,Bo=ev(bO,function()return not bO.Enabled end,function()return bO.Enabled end)if Bn then
c.holding,c.placed,c.placeFails=false,c.placed+1,0 c.carryBlind,c.attrStale=z()+2.5,0 ab.name,ab.rar,ab.at=nil,nil,z()
D(("WAXED %s #%d at %s via %s"):format(am(T(ex)),c.placed,bO.Parent.Parent.Name,Bo))if q.placed then pcall(q.placed,ex)end
return true end end end ah(0.25)end c.placeFails=c.placeFails+1 if ad()==nil then c.holding=false end D("PLACE FAILED ("..c.placeFails..")")
if c.placeFails>=2 then c.capHit,c.running,c.capAt=true,false,z()c.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(ad()))D(c.capMsg)end return false end function A.place()local Bp=z()while c.alive and A.editing and z()-Bp<25 do ah(0.2)end
if e.Teams and A.placeTeam()~=""then A.placing=true local Bq=z()local Br=A.current(nil,A.placeTeam())==A.placeTeam()
while c.alive and A.current(nil,A.placeTeam())~=A.placeTeam()and z()-Bq<5 do ah(0.1)end if A.current(nil,A.placeTeam())==A.placeTeam()then
if not(Br and az.SAB_EARLYWAX~=false)then ah(0.3)end else D("wax team did not come on in time - placing anyway")
end end local Bs,rq=pcall(rn)A.placing=false if not Bs then error(rq,0)end return rq end local function rr(rs)
return type(rs)=="string"and rs:lower():find("crate",1,true)~=nil end local Bt={SABFarmGui=1,SABToggle=1,SABError=1}
local function kK(Bu)local bP=Bu while bP do if Bt[bP.Name]then return false end if bP:IsA("ScreenGui")then local Bv,Bw=pcall(function()return bP.Enabled end)
return(not Bv)or Bw~=false end if bP:IsA("GuiObject")and not bP.Visible then return false end bP=bP.Parent end
return false end local function g8(g9)local dl=""pcall(function()if g9:IsA("TextButton")then dl=g9 .Text end end)
if not dl:find("%a")then for KP,g_ in ipairs(g9:GetDescendants())do if(g_:IsA("TextLabel")or g_:IsA("TextButton"))and g_.Text:find("%a")then dl=g_.Text break end
end end if not dl:find("%a")then dl=g9 .Name end return(dl:lower():gsub("[^%a]",""))end local function Bx()local ey,ez
local rt=K:FindFirstChildOfClass("PlayerGui")if not rt then return nil,nil end for KQ,eA in ipairs(rt:GetDescendants())do
if eA:IsA("GuiButton")and kK(eA)then local kL=g8(eA)if kL:sub(1,4)=="open"and not kL:find("shop",1,true)then ey=ey or eA end
if kL:sub(1,7)=="discard"then ez=ez or eA end end end if ey and ez then return ey,ez end if j.on then return ey,ez end
return nil,nil end local kM=(function()local By,Bz=pcall(function()return game:GetService("VirtualInputManager")end)return By and Bz or nil end)()
local function ru(bs,kN)local kO={}local function rv(BA)kO[#kO+1]=BA end if c.tapWay then rv(c.tapWay)end for KR,rw in ipairs({"touch","conn","signal"})do
if rw~=c.tapWay then rv(rw)end end local function rx(BB,...)local BC,kP=pcall(getconnections,BB)if not(BC and type(kP)=="table"and#kP>0)then return false end
local ry,BD,BE=false,{...},select("#",...)for KS,BF in ipairs(kP)do if pcall(function()BF:Fire(table.unpack(BD,1,BE))end)then ry=true end
end return ry end local function rz()local rA=Vector3 .new(0,0,0)pcall(function()local rB,rC=bs.AbsolutePosition,bs.AbsoluteSize
rA=Vector3 .new(rB.X+rC.X/2,rB.Y+rC.Y/2,0)end)local kQ={Position=rA,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()kQ.UserInputType=Enum.UserInputType.Touch end)pcall(function()kQ.UserInputState=Enum.UserInputState.End end)
return kQ end for KT,bt in ipairs(kO)do local eB=false if bt=="conn"and type(getconnections)=="function"then if rx(bs.MouseButton1Click)then
eB=true if ao(kN,1.5)then c.tapWay=bt return true,bt end end eB=rx(bs.Activated,rz(),1)elseif bt=="signal"and type(firesignal)=="function"then
if pcall(firesignal,bs.MouseButton1Click)then if ao(kN,1.5)then c.tapWay=bt return true,bt end end eB=pcall(firesignal,bs.Activated,rz(),1)
elseif bt=="touch"and kM then eB=pcall(function()local rD,rE=bs.AbsolutePosition,bs.AbsoluteSize local rF=0 local rG=bs:FindFirstAncestorWhichIsA("ScreenGui")
local BG,BH=pcall(function()return rG and rG.IgnoreGuiInset end)if not(BG and BH)then pcall(function()rF=game:GetService("GuiService"):GetGuiInset().Y end)
end local rH,rI=rD.X+rE.X/2,rD.Y+rE.Y/2+rF kM:SendMouseButtonEvent(rH,rI,0,true,game,1)task.wait(0.06)kM:SendMouseButtonEvent(rH,rI,0,false,game,1)
end)end if eB and ao(kN,1.5)then c.tapWay=bt return true,bt end end return false end j.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function kR(rJ)local eC=rJ.Parent while eC and eC~=c.plot do if j.NOT[eC.Name]then return false end eC=eC.Parent
end local kS=(rJ.ActionText or""):lower()if kS:find("roll",1,true)or kS:find("place",1,true)or kS:find("sell",1,true)then return false end
return true end local function rK()if j.prompt and j.prompt.Parent and j.prompt.Enabled then return j.prompt end
if not c.plot then return nil end local rL=c.plot:FindFirstChild("CrateStand")local eD if rL then for KU,ha in ipairs(rL:GetDescendants())do
if ha:IsA("ProximityPrompt")and ha.Enabled and kR(ha)then eD=ha break end end end if not eD then for KV,bQ in ipairs(c.plot:GetDescendants())do
if bQ:IsA("ProximityPrompt")and bQ.Enabled and kR(bQ)then local rM=bQ:FindFirstAncestorWhichIsA("Model")local BI=((bQ.ActionText or"").." "..(bQ.ObjectText or"").." "..bQ.Name.." "..(rM and rM.Name or"")):lower()
if BI:find("crate",1,true)then eD=bQ break end end end end j.prompt=eD return eD end local function kT()if j.on then return true end
local eE=rK()if not eE then j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: cannot find where to open "..j.title.." - open it once by hand")
return false end local rN=ec(eE)if rN then cw(rN,eE)end j.ours=true ev(eE,function()return j.on end)if ao(function()return j.on end,3)then
j.summonFails=0 return true end j.ours=false j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: pressed "..gn(eE).." but no window came up")
return false end do local function BJ(rO)local dm=rO.Parent while dm and dm:IsA("GuiObject")do local rP,rQ=false,false
for KW,eF in ipairs(dm:GetDescendants())do if eF~=rO and eF:IsA("GuiButton")and g8(eF):sub(1,7)=="discard"then rP=true end
if eF:IsA("TextLabel")then local kU=eF.Text:lower()if kU:find("crate",1,true)or kU:find("can contain",1,true)or kU:find("cost",1,true)then rQ=true end
end if rP and rQ then return dm end end dm=dm.Parent end end function j.findWin()if j.win and j.win.Parent then return j.win end
local rR=K:FindFirstChildOfClass("PlayerGui")if not rR then return nil end for KX,hb in ipairs(rR:GetDescendants())do
if hb:IsA("GuiButton")and not hb:FindFirstAncestor("SABFarmGui")and g8(hb):sub(1,4)=="open"then local kV=BJ(hb)
if kV then j.win=kV return kV end end end end local function BK(BL)for KY,hc in ipairs(BL:GetDescendants())do
if hc:IsA("GuiButton")then local rS,kW=g8(hc),hc.Name:lower()if rS=="x"or rS=="close"or kW=="x"or kW:find("close",1,true)or kW:find("exit",1,true)then return hc end
end end end j.onShow=function()j.win=nil j.findWin()end j.onGone=function(BM)task.wait(BM and 4 or 1.2)if j.on or j.waiting then return end
local hd=j.findWin()if not hd or not kK(hd)then return end local rT=BK(hd)if rT and ru(rT,function()return not kK(hd)end)then return end
D("the crate window is still open - tap its X")end end local function eG(he)if not kT()then return false end local rU=z()-(j.openedAt or 0)
if rU<0.6 then ah(0.6-rU)end local kX=j.title local BN,BO=Bx()local rV=he and BN or BO if not rV then j.lastFail=z()
c.crateFails=c.crateFails+1 D(("crate: no %s button found in %s"):format(he and"Open"or"Discard",kX))return false
end local BP=ad()local BQ,KZ=ru(rV,function()return(not j.on)or(ad()~=nil and ad()~=BP)end)if not BQ then j.lastFail=z()
c.crateFails=c.crateFails+1 D("crate: could not press "..(he and"Open"or"Discard").." (no working tap method)")
return false end c.crateFails=0 if he then c.crates=c.crates+1 ao(function()return ad()~=nil end,1.5)local rW=ad()
D(("OPENED %s -> %s"):format(kX,rW and am(T(rW))or"?"))else D("discarded "..kX.." (nothing ticked in it)")end
return true end j.calls={}function j.saw(BR,...)local BS=select("#",...)j.calls[#j.calls+1]={t=z(),m=BR,n=BS,args={...},data=j.data,
crate=j.data and j.data.name,title=j.title,rar=j.data and j.data.rarity}if#j.calls>12 then table.remove(j.calls,1)end
end function j.slot(aL,bu)local bR=type(aL)if(bR=="string"or bR=="number")and type(bu.data)=="table"then for rX,kY in pairs(bu.data)do
if kY==aL and type(rX)=="string"and(type(kY)=="string"or type(kY)=="number")then return{__slot="f:"..rX}end end
end if bR=="string"then if bu.crate and aL==bu.crate then return{__slot="crate"}end if bu.title and aL==bu.title then return{__slot="title"}end
if bu.rar and aL==bu.rar then return{__slot="rarity"}end return aL end if bR=="number"or bR=="boolean"or bR=="nil"then return aL end
if bR=="table"then local rY={}for BT,rZ in pairs(aL)do if type(rZ)=="table"then return nil,"nested table"end local BU,r0=j.slot(rZ,bu)
if r0 then return nil,r0 end rY[BT]=BU end return rY end local BV,BW=pcall(function()return aL:IsA("Instance")end)
if BV and BW then if aL==K then return{__slot="player"}end if c.plot and aL==c.plot then return{__slot="plot"}end
local hf=c.plot and c.plot:FindFirstChild("CrateStand")if hf and aL==hf then return{__slot="stand"}end if hf and aL.Parent==hf then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..bR..")"end function j.resolve(hg)if type(hg)~="table"then return hg end
local aZ=hg.__slot if aZ and aZ:sub(1,2)=="f:"then return j.data and j.data[aZ:sub(3)]end if aZ=="crate"then return j.data and j.data.name end
if aZ=="title"then return(j.data and j.data.title)or j.title end if aZ=="rarity"then return j.data and j.data.rarity end
if aZ=="player"then return K end if aZ=="plot"then return c.plot end if aZ=="stand"or aZ=="model"then local kZ=c.plot and c.plot:FindFirstChild("CrateStand")
if aZ=="stand"or not kZ then return kZ end for K0,r1 in ipairs(kZ:GetChildren())do if rr(r1 .Name)then return r1 end end
return nil end local r2={}for BX,BY in pairs(hg)do r2[BX]=j.resolve(BY)end return r2 end function j.classify(k0)
if j.directOff then return end local hh={}for K1,k1 in ipairs(j.calls)do if k1 .t<=k0+0.05 and k0-k1 .t<=6 then hh[#hh+1]=k1 end
end if#hh==0 then return end if not ao(function()return(j.heldAt or 0)>=k0-1 end,2.5)then return end local eH={}
for K2,eI in ipairs(hh)do local r3={}for r4=1,eI.n do local BZ,r5=j.slot(eI.args[r4],eI)if r5 then D("crate call has "..r5 .." - keeping the button method")
return end r3[r4]=BZ end eH[#eH+1]={m=eI.m,n=eI.n,args=r3}end local k2=j.learned j.learned={seq=eH,mode=k2 and k2 .mode or nil}
al.dirty=true if not k2 then D(("learned how to open crates directly (%d call%s)"):format(#eH,#eH==1 and""or"s"))end
end function j.replay()local r6=j.learned local r7=ag:FindFirstChild("Remotes")local k3=r7 and r7:FindFirstChild("CrateAction")
if not(r6 and k3)then return false end local r8=table.unpack or unpack j.replaying=true for K3,eJ in ipairs(r6 .seq)do
local k4={}for r9=1,eJ.n do k4[r9]=j.resolve(eJ.args[r9])end task.spawn(function()pcall(function()if eJ.m=="InvokeServer"then k3:InvokeServer(r8(k4,1,eJ.n))
else k3:FireServer(r8(k4,1,eJ.n))end end)end)task.wait(0.2)end j.replaying=false return true end function j.esc(B0)return(B0:gsub("[%%|;=,\n]",function(B1)return("%%%02X"):format(B1:byte())end))end
function j.enc(cz)local hi=type(cz)if hi=="string"then return"s"..j.esc(cz)end if hi=="number"then return"n"..tostring(cz)end
if hi=="boolean"then return cz and"b1"or"b0"end if hi=="nil"then return"z"end if cz.__slot then return"k"..cz.__slot end
local k5={}for B2,B3 in pairs(cz)do k5[#k5+1]=j.enc(B2).."="..j.enc(B3)end return"t"..table.concat(k5,",")end
function j.dec(r_)local eK,eL=r_:sub(1,1),r_:sub(2)local function B4(B5)return(B5:gsub("%%(%x%x)",function(B6)return string.char(tonumber(B6,16))end))end
if eK=="s"then return B4(eL)end if eK=="n"then return tonumber(eL)end if eK=="b"then return eL=="1"end if eK=="k"then return{__slot=eL}end
if eK=="t"then local sa={}for B7 in eL:gmatch("[^,]+")do local sb,B8=B7:match("^(.-)=(.*)$")if sb then local sc=j.dec(sb)
if sc~=nil then sa[sc]=j.dec(B8)end end end return sa end return nil end function j.goneOrNew(B9)return function()
if not j.waiting then return true end local sd=ad()return sd~=nil and sd~=B9 end end function j.near()local se=ag:FindFirstChild("Remotes")
local k6=se and se:FindFirstChild("CrateAction")local hj=aq()local k7=c.plot and c.plot:FindFirstChild("CrateStand")
local k8=k7 and k7:FindFirstChild("Spot")if not(k6 and hj and k8)then D(("crate: cannot open %s right now (%s)"):format(tostring(j.title),
not k6 and"no CrateAction remote"or not hj and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local k9=hj.HumanoidRootPart local hk=k9 .CFrame local sf,k_=j.title,"no answer"local B_=ad()local sh=k7:FindFirstChild("Holder")
local function sj()if not sh then return j.waiting or j.on end for K4,Ca in ipairs(sh:GetChildren())do if Ca:IsA("Model")then return true end end
return false end for Cb=1,3 do if not(j.waiting or j.on)or not sj()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end if(k9 .Position-k8 .Position).Magnitude>8 then cw(k8,j.prompt)end ah(0.12+0.15*Cb)
local ba={}j.replaying=true task.spawn(function()ba.ok,ba.v=pcall(function()return k6:InvokeServer("open")end)
ba.done=true end)ao(function()return ba.done end,6)j.replaying=false local cA=ba.v if ba.done and ba.ok and type(cA)=="table"and cA.ok then
c.crates,j.fails,j.nearFails=c.crates+1,0,0 j.waiting,j.on,j.quietUntil=false,false,z()+4 D(("OPENED %s -> %s (no window)"):format(sf,cA.prize and am(T(tostring(cA.prize)))or"?"))
ao(function()local sk=ad()return sk~=nil and sk~=B_ end,1.5)if(k9 .Position-hk.Position).Magnitude>8 then pcall(function()aG(hj,hk.Position,hk.Position+hk.LookVector)end)end
return true,"opened"end k_=(ba.done and ba.ok and type(cA)=="table")and tostring(cA.reason or"refused, no reason given")
or(ba.done and("error: "..tostring(cA))or"no answer in 6s")ah(0.3)if not sj()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end end j.nearFails=(j.nearFails or 0)+1 D(("crate: the server would not open %s next to the stand (%s)"):format(sf,k_))
return false,k_ end j.GIVEUP=600 function j.drop()local sl=ag:FindFirstChild("Remotes")local sm=sl and sl:FindFirstChild("CrateAction")
local sn=c.plot and c.plot:FindFirstChild("CrateStand")local la=sn and sn:FindFirstChild("Spot")local so=aq()
if la and so and(so.HumanoidRootPart.Position-la.Position).Magnitude>8 then cw(la,j.prompt)ah(0.3)end local lb,bv=false,nil
if sm then lb,bv=pcall(function()return sm:InvokeServer("discard")end)end D(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(j.title),math.floor(j.GIVEUP/60),(lb and type(bv)=="table"and bv.ok)and"done"or("answer: "..tostring(type(bv)=="table"and(bv.reason or bv.ok)or bv))))
j.waiting,j.on,j.quietUntil=false,false,z()+4 j.summonFails,j.nearFails,j.lastFail,j.at,j.prompt=0,0,0,nil,nil
if not(lb and type(bv)=="table"and bv.ok)then eG(false)end end function j.smart()local lc=j.title if(j.nearFails or 0)<3 then
local Cc=j.near()if Cc then return true end if j.nearFails>=3 then D("opening next to the stand failed 3 times - trying the older ways")end
end local cB=j.learned if cB then local ld=ad()if j.on then j.replay()if ao(j.goneOrNew(ld),3.5)then c.crates=c.crates+1
D("OPENED "..lc.." (direct)")return true end else if cB.mode~="window"then j.replay()if ao(j.goneOrNew(ld),3.5)then
c.crates,j.fails=c.crates+1,0 if cB.mode~="direct"then cB.mode,al.dirty="direct",true D("crates now open directly - the window never comes up")
end D("OPENED "..lc.." (direct, no window)")return true end end if kT()then j.replay()if ao(j.goneOrNew(ld),3.5)then
c.crates,j.fails=c.crates+1,0 if cB.mode~="window"then cB.mode,al.dirty="window",true D("crates need their window up first - it shows briefly")
end D("OPENED "..lc.." (direct, window up)")return true end end end j.fails=(j.fails or 0)+1 j.lastBad,j.learned,al.dirty=cB,nil,true
if j.fails>=3 then j.directOff=true D("direct crate opening failed 3 times - using the button for now")else D("the learned crate call did not work - back to pressing Open")
end end return eG(true)end function E.snap()return{rules=K:GetAttribute("AutoRollRules"),stop=K:GetAttribute("AutoRollStop"),
on=K:GetAttribute("AutoRollOn"),main=K:GetAttribute("AutoRoll")}end E.cache={}function E.watchCache()E.cache=E.snap()
for Cd,sp in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do W(K:GetAttributeChangedSignal(sp):Connect(function()E.cache[Cd]=K:GetAttribute(sp)end))
end end function E.isOn()return K:GetAttribute("AutoRollOn")==true end function E.saw(Ce,...)local hl=E.cache
local Cf={m=Ce,n=select("#",...),args={...},before={rules=hl.rules,stop=hl.stop,on=hl.on,main=hl.main}}task.delay(1.5,function()
if c.alive then pcall(E.learnOne,Cf)end end)end function E.learnOne(eM)local aD,eN=E.snap(),eM.before local hm=(aD.rules~=eN.rules)or(aD.stop~=eN.stop)
local sq=(aD.on~=eN.on)or(aD.main~=eN.main)if not hm and not sq then return end local sr={}for ss=1,eM.n do local aS=eM.args[ss]
local cC=type(aS)if cC=="string"and aS~=""and aS==aD.rules then aS={__slot="rules"}elseif cC=="string"and aS~=""and hm and aS==aD.stop and aD.stop~=eN.stop then aS={__slot="stop"}
elseif cC=="table"then local su={}for Cg,dn in pairs(aS)do if type(dn)=="table"or(type(dn)=="userdata")then E.msg="Auto Roll sends something I cannot repeat"return
end su[Cg]=(type(dn)=="string"and dn~=""and dn==aD.rules)and{__slot="rules"}or dn end aS=su elseif cC~="string"and cC~="number"and cC~="boolean"and cC~="nil"then
if aS==K then aS={__slot="player"}else E.msg="Auto Roll sends something I cannot repeat"return end end sr[ss]=aS
end local dp={m=eM.m,n=eM.n,args=sr}if hm then local le=false for Ch=1,dp.n do local eO=dp.args[Ch]if type(eO)=="table"and eO.__slot=="rules"then le=true end
if type(eO)=="table"and not eO.__slot then for K5,sv in pairs(eO)do if type(sv)=="table"and sv.__slot=="rules"then le=true end end
end end if le then E.rec.rules={dp}else table.insert(E.rec.rules,dp)if#E.rec.rules>60 then table.remove(E.rec.rules,1)end
end end if sq then if aD.on==true then E.rec.on=dp else E.rec.off=dp end e.AutoRoll=(aD.on==true)end if aD.rules and aD.rules~=""then e.ARrules,e.ARstop=aD.rules,aD.stop or""end
al.dirty=true E.msg=""D(("learned an Auto Roll %s message"):format(hm and"choices"or(aD.on and"on"or"off")))end
function E.resolve(dq)if type(dq)~="table"then return dq end if dq.__slot=="rules"then return e.ARrules~=""and e.ARrules or K:GetAttribute("AutoRollRules")end
if dq.__slot=="stop"then return e.ARstop~=""and e.ARstop or K:GetAttribute("AutoRollStop")end if dq.__slot=="player"then return K end
local sx={}for Ci,Cj in pairs(dq)do sx[Ci]=E.resolve(Cj)end return sx end function E.replay(sy,Ck)local sz=table.unpack or unpack
for K6,eP in ipairs(Ck)do local lf={}for sA=1,eP.n do lf[sA]=E.resolve(eP.args[sA])end E.replaying=true pcall(function()
if eP.m=="InvokeServer"then task.spawn(function()pcall(function()sy:InvokeServer(sz(lf,1,eP.n))end)end)else sy:FireServer(sz(lf,1,eP.n))end
end)E.replaying=false task.wait(0.25)end end function E.apply(sB,Cl)if E.busy or not c.alive then return end E.busy=true
pcall(function()local sC=ag:FindFirstChild("Remotes")local lg=sC and sC:FindFirstChild("AutoRollAction")if not lg then E.msg="this game has no AutoRollAction"return end
local bS=e.AutoRoll if bS and e.ARrules~=""and K:GetAttribute("AutoRollRules")~=e.ARrules then if#E.rec.rules==0 then
E.msg="pick your Auto Roll choices once in the game's menu so I can learn them"D(E.msg)else E.replay(lg,E.rec.rules)
if ao(function()return K:GetAttribute("AutoRollRules")==e.ARrules end,4)then D("Auto Roll choices put back")else
E.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"D(E.msg)end end end if bS==E.isOn()or(not bS and not Cl)then return end
local hn=bS and E.rec.on or E.rec.off if not hn then local eQ=bS and E.rec.off or E.rec.on local sD=eQ~=nil for Cm=1,eQ and eQ.n or 0 do
if type(eQ.args[Cm])=="boolean"then sD=false end end if sD then hn=eQ end end if not hn then E.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(bS and"on"or"off")
D(E.msg)return end E.replay(lg,{hn})if ao(function()return E.isOn()==bS end,4)then E.msg=""D(("Auto Roll switched %s%s"):format(bS and"ON"or"OFF",sB and(" ("..sB..")")or""))
else E.msg="Auto Roll did not switch - do it once in the game so I can relearn it"D(E.msg)end end)E.busy=false
end o.HS=game:GetService("HttpService")o.uid=(function()local Cn,Co=pcall(function()return K.UserId end)return Cn and Co or 0 end)()
o.buyMsg,o.wishMsg,o.wishN="","",0 function o.info()if o.I then return o.I end local Cp,lh=pcall(function()return require(ag:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if Cp and type(lh)=="table"and type(lh.Pets)=="table"then o.I=lh end return o.I end function o.order()if o.list then return o.list end
local bT=o.info()if not bT then return{}end local cD={}if type(bT.Order)=="table"and#bT.Order>0 then for K7,sE in ipairs(bT.Order)do if bT.Pets[sE]then cD[#cD+1]=sE end end
else for Cq in pairs(bT.Pets)do cD[#cD+1]=Cq end table.sort(cD,function(Cr,Cs)return(bT.Pets[Cr].price or 0)<(bT.Pets[Cs].price or 0)end)
end o.list=cD return cD end function o.nice(sF,li)local sG=o.info()local sH=sG and sG.Pets[sF]return((li and li~="")and(li.." ")or"")..(sH and sH.displayName or tostring(sF))
end function o.data()local ho=K:GetAttribute("PetsData")if type(ho)~="string"then return nil end if ho==o.rawD then return o.lastD end
local Ct,eR=pcall(function()return o.HS:JSONDecode(ho)end)eR=(Ct and type(eR)=="table")and eR or nil o.rawD,o.lastD=ho,eR
return eR end function o.pen()return ag:FindFirstChild("PetMeadowSpawns")end function o.srv()return ak:GetServerTimeNow()end
function o.money()local lj=K:FindFirstChild("MoneyValue")if lj and type(lj.Value)=="number"then return lj.Value end
return bn()or 0 end function o.wishes()local sI=o.pen()local sJ=sI and sI:GetAttribute("Wishes")local lk,sK={},o.srv()
if type(sJ)~="string"then return lk end local Cu,sL=pcall(function()return o.HS:JSONDecode(sJ)end)if Cu and type(sL)=="table"then
for Cv,ll in pairs(sL)do if type(ll)=="number"and ll>sK then lk[Cv]=ll-sK end end end return lk end function o.call(...)
local sM=ag:FindFirstChild("Remotes")local sN=sM and sM:FindFirstChild("PetRequest")if not sN then return nil end
local sO=table.pack(...)local cE={}task.spawn(function()cE.ok,cE.v=pcall(function()return sN:InvokeServer(table.unpack(sO,1,sO.n))end)
cE.done=true end)local Cw=z()while not cE.done and z()-Cw<6 do task.wait(0.05)end if cE.done and cE.ok then return cE.v end
return nil end function o.want(Cx)return e.Pets[Cx]end function o.closeNaming(lm)local sQ=pcall(function()local sP=K:FindFirstChild("PlayerScripts")
local Cy=sP and sP:FindFirstChild("Naming",true)require(Cy).close()end)ah(0.5)if lm.Visible then pcall(function()local sR=lm:FindFirstChild("NameBox",true)if sR then sR:ReleaseFocus()end end)
lm.Visible=false sQ=false end return sQ end function o.skipNaming()o.namingUntil=z()+10 if o.namingOn then return end
o.namingOn=true task.spawn(function()while c.alive and z()<o.namingUntil do local sS=K:FindFirstChildOfClass("PlayerGui")
local sT=sS and sS:FindFirstChild("MainGui")local hp=sT and sT:FindFirstChild("PetNameGui")if hp and hp.Visible then
ah(0.4)if hp.Visible then o.namingShut=(o.namingShut or 0)+1 pcall(o.closeNaming,hp)break end end ah(0.25)end
o.namingOn=false end)end function o.buyTick()if not e.PetBuy then o.buyMsg="auto adopt is off"return end local ln,sU,hq=o.info(),o.pen(),o.data()
if not(ln and sU and hq)then o.buyMsg="pet data not loaded yet"return end o.tryAt=o.tryAt or{}local eS,lo=#(hq.pets or{}),tonumber(hq.maxOwned)or 60
local Cz,sV,eT=o.srv(),{},nil for K8,a0 in ipairs(sU:GetChildren())do sV[a0 .Name]=true local cF,hr=a0:GetAttribute("Pet"),a0:GetAttribute("Variant")or""
local lp=cF and o.want(cF)if lp and lp.b and ln.Pets[cF]and(not lp.g or hr=="Big")and y.wantMore(cF,hr,hq)and not a0:GetAttribute("A_"..o.uid)
and(tonumber(a0:GetAttribute("ExpiresAt"))or 0)>Cz+1 and z()>=(o.tryAt[a0 .Name]or 0)then local eU,sW=o.nice(cF,hr),ln.Pets[cF].price or 0
if eS>=lo then eT=("%s is in the pen, but you have %d/%d pets"):format(eU,eS,lo)o.tryAt[a0 .Name]=z()+15 elseif o.money()<sW then
eT=("%s is in the pen - need $%s"):format(eU,av(sW))o.tryAt[a0 .Name]=z()+5 else o.tryAt[a0 .Name]=z()+8 local bU=o.call("adopt",a0 .Name)
if type(bU)=="table"and bU.ok then eS=eS+1 o.buys=(o.buys or 0)+1 o.recent=o.recent or{}local CA=type(bU.pet)=="table"and bU.pet or{}
table.insert(o.recent,{id=tostring(CA.id or("?"..z())),name=cF,variant=hr,at=z()})if#o.recent>30 then table.remove(o.recent,1)end
D("ADOPTED "..eU)o.skipNaming()eT="adopted "..eU else local sX=type(bU)=="table"and tostring(bU.reason or"no reason given")or"no answer"
D(("adopt %s failed: %s"):format(eU,sX))eT="adopt failed: "..sX if type(bU)=="table"and bU.bagFull then o.tryAt[a0 .Name]=z()+60 end
end end end end for sY in pairs(o.tryAt)do if not sV[sY]then o.tryAt[sY]=nil end end o.buyMsg=eT or("watching the pen (%d/%d pets)"):format(eS,lo)
end function o.stacks()local sZ=o.pen()local CB=sZ and sZ:GetAttribute("WishStacks")local CC,s0=pcall(function()return o.HS:JSONDecode(CB)end)
return(CC and type(s0)=="table")and s0 or{}end function o.stackTick(CD,CE)local hs=o.info()local s1=(type(hs.Wish)=="table"and tonumber(hs.Wish.maxStacks))or 1
if s1<=1 then return end local CG=o.stacks()o.stackTry=o.stackTry or{}for K9,a1 in ipairs(o.order())do local s2=o.want(a1)
local ht=tonumber(CG[a1])or 1 if s2 and s2 .w and CD[a1]and ht<s1 and y.wantMore(a1,"",CE)and z()>=(o.stackTry[a1]or 0)then
local CH,hu=pcall(hs.wishPrice,a1,ht+1)hu=CH and tonumber(hu)or((hs.Pets[a1].price or 0)*2*3^ht)o.stackTry[a1]=z()+5
if hu<=o.money()*0.01 then local s3=o.call("wish",a1)if type(s3)=="table"and s3 .ok then o.wishN=o.wishN+1 D(("WISH x%d on %s ($%s)"):format(ht+1,o.nice(a1),av(hu)))
else o.stackTry[a1]=z()+60 end return end end end end function o.wishTick()if not e.PetWish then o.wishMsg="auto wish is off"return end
local hv=o.info()if not(hv and o.pen())then o.wishMsg="pet data not loaded yet"return end o.wishTry,o.wishWhy=o.wishTry or{},o.wishWhy or{}
local bV,lq,bW=o.wishes(),0,nil local CI=(type(hv.Wish)=="table"and hv.Wish.cashShare)or 2 local s4=o.data()for K_,aH in ipairs(o.order())do
local s5=o.want(aH)if s5 and s5 .w and y.wantMore(aH,"",s4)then lq=lq+1 if not bV[aH]and z()>=(o.wishTry[aH]or 0)then
local lr=tonumber(K:GetAttribute("PetWishCredits"))or 0 local ls=math.floor((hv.Pets[aH].price or 0)*CI)if lr<=0 and o.money()<ls then
o.wishTry[aH]=z()+10 bW=("need $%s to wish for %s"):format(av(ls),o.nice(aH))o.wishWhy[aH]=bW else o.wishTry[aH]=z()+3
local CJ=lr>0 and"wishCredit"or"wish"local hw=o.call(CJ,aH)if type(hw)=="table"and hw.ok then o.wishN,o.wishWhy[aH]=o.wishN+1,nil
D(("WISHED for %s (%s)"):format(o.nice(aH),lr>0 and"free wish"or("$"..av(ls))))else local lt=type(hw)=="table"and tostring(hw.reason or"no reason given")or"no answer"
if lt:lower():find("already",1,true)then o.wishTry[aH]=z()+2 else D(("wish %s failed: %s"):format(o.nice(aH),lt))bW="wish failed: "..lt end
end end end end end pcall(o.stackTick,bV,s4)if not bW then for La,hx in ipairs(o.order())do local s6=o.want(hx)
if s6 and s6 .w and not bV[hx]and o.wishWhy[hx]then bW=o.wishWhy[hx]break end end end if not bW then local dr={}
for Lb,eV in ipairs(o.order())do local s7=o.want(eV)local s8=tonumber(o.stacks()[eV])or 1 if s7 and s7 .w and bV[eV]then dr[#dr+1]=("%s%s %dm"):format(o.nice(eV),s8>1 and(" x"..s8)or"",math.ceil(bV[eV]/60))end
end local hy for Lc,hz in ipairs(o.order())do local s9=o.want(hz)if s9 and s9 .w and bV[hz]and(not hy or bV[hz]<hy)then hy=bV[hz]end
end bW=lq==0 and"no pet has WISH ticked"or(#dr==0 and"running: none yet")or(#dr<=3 and("running: "..table.concat(dr,", ")))
or("%d running, the next one ends in %dm"):format(#dr,math.ceil((hy or 0)/60))end o.wishMsg=bW end A.switches,A.glazed,A.finished=0,0,0
A.done,A.doneN,A.later={},0,{}function A.teams()local lu=o.data()return(lu and lu.teams)or{},lu end function A.current(ds,s_)
ds=ds or o.data()if not ds then return""end local lv local ta={}for Ld,CK in ipairs(ds.equipped or{})do ta[tostring(CK)]=true end
for Le,hA in ipairs(ds.teams or{})do local tb=hA.pets or{}local lw=#tb==#(ds.equipped or{})if lw then for Lf,CL in ipairs(tb)do if not ta[tostring(CL)]then lw=false break end end end
if lw then if s_==nil or hA.name==s_ then return hA.name end lv=lv or hA.name end end return lv or""end function A.equip(hB)
local CM,CN=A.teams()local lx for CO,CP in ipairs(CM)do if CP.name==hB then lx=CO break end end if not lx then A.msg="no saved team called "..tostring(hB)return false end
if A.current(CN,hB)==hB then return true end for Lg=1,4 do local td=o.call("teamEquip",lx)if type(td)=="table"and td.ok then
A.switches=A.switches+1 return true end task.wait(0.4)end return false end function A.left(CQ)local te=CQ:FindFirstChild("SquishyPlaceHolder")
local tf=te and te:FindFirstChild("TimerGui")local th=tf and tf:FindFirstChildWhichIsA("TextLabel",true)local ly=th and th.Text
if type(ly)~="string"or ly:find("-",1,true)then return nil end local lz,ti,tj=ly:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not lz then return nil end local tk=tj~=""and(tonumber(lz)*3600+tonumber(ti)*60+tonumber(tj))or(tonumber(lz)*60+tonumber(ti))
return tk>0 and tk or nil end function A.waxes()local eW={}local tl=c.plot and c.plot:FindFirstChild("WaxStations")
if not tl then return eW end local tm=o.srv()for Lh,bc in ipairs(tl:GetChildren())do local lA=tonumber(bc:GetAttribute("PourEnd"))
local tn=bc:GetAttribute("PourOwner")if bc:GetAttribute("HasSquishy")and bc:GetAttribute("PourId")and(tn==nil or tn==o.uid)then
local lB=A.left(bc)local to=lB and(tm+lB)or((lA and lA>tm)and lA or nil)if to then local tp,tq=bc:FindFirstChild("SquishyPlaceHolder"),"?"
if tp then for Li,tr in ipairs(tp:GetChildren())do if tr:IsA("Model")then tq=tr.Name break end end end local CS=tostring(bc:GetAttribute("Helpers")or"")
local lC=0 for Lj in CS:gmatch("%d+")do lC=lC+1 end eW[#eW+1]={st=bc,ends=to,sure=lB~=nil,id=bc:GetAttribute("PourId"),name=tq,helps=lC,
long=bc:GetAttribute("PourLong")==true}end end end table.sort(eW,function(CT,CU)return CT.ends<CU.ends end)return eW
end function A.glazeCount()local ts=ag:FindFirstChild("Remotes")local tt=ts and ts:FindFirstChild("EditStack")
if not tt then return nil end local CV,eX=pcall(function()return tt:InvokeServer("State",nil)end)if not(CV and type(eX)=="table"and type(eX.state)=="table")then return nil end
local lD,lE=0,{}for Lk,hC in ipairs(eX.state.entries or{})do if hC.glaze and hC.glaze~=""then lD=lD+1 lE[hC.glaze]=(lE[hC.glaze]or 0)+1 end
end return lD,lE,#(eX.state.entries or{}),eX.state.capacity end function A.finishedOne(hD,tu)A.finished=A.finished+1
task.wait(6)local lF,CW,tv,CX=A.glazeCount()if lF and tu and lF>tu then A.glazed=A.glazed+1 local lG={}for CY,CZ in pairs(CW)do lG[#lG+1]=CY.." "..CZ end
D(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(am(T(hD.name)),hD.st.Name,lF,table.concat(lG,", ")))
else D(("wax done on station %s: %s, no glaze%s"):format(hD.st.Name,am(T(hD.name)),tv and(" (stack "..tv.."/"..tostring(CX)..")")or""))
end end function A.placeTeam()if az.SAB_GLAZEPLACE==true and e.TeamGlaze~=""then return e.TeamGlaze end return e.TeamWax
end function A.lead()local tw=az.SAB_GLAZELEAD if tw==false then return e.GlazeLead end return math.min(e.GlazeLead,tonumber(tw)or 20)
end function A.tick()A.list=A.waxes()if A.editing and z()-(A.editingSince or z())>120 then A.editing=false end
if A.editing then A.msg="rebuilding teams..."return end if not e.Teams then A.want,A.msg="","auto teams is off"return end
local cG=o.srv()local aM=A.glazeFor if aM then local eY=aM.st local tx=eY.Parent and eY:GetAttribute("HasSquishy")and eY:GetAttribute("PourId")==aM.id
local ty=tx and A.left(eY)if ty then aM.ends=cG+ty end if not tx then A.glazeFor,A.afterUntil=nil,z()+(tonumber(az.SAB_GLAZETAIL)or 7)
if not A.done[aM.id or"?"]then A.done[aM.id or"?"],A.doneN=true,A.doneN+1 if A.doneN>400 then A.done,A.doneN={[aM.id or"?"]=true},1 end
local C0=aM.before task.spawn(function()pcall(A.finishedOne,aM,C0)end)end elseif aM.ends-cG>A.lead()*3+60 or cG>aM.ends+90 then
A.glazeFor,A.afterUntil=nil,z()+1.5 A.later[aM.id or"?"]=z()+120 D(("station %s is not finishing yet (%s left) - glaze team off again"):format(eY.Name,A.clock(aM.ends-cG)))
end end if e.TeamGlaze~=""and not A.glazeFor then local C1=A.speedRatio(e.TeamGlaze)for Ll,cH in ipairs(A.list)do
if cH.sure and(cH.ends-cG)*C1[cH.long and 2 or 1]<=A.lead()and z()>=(A.later[cH.id or"?"]or 0)and not A.done[cH.id or"?"]then
A.glazeFor=cH task.spawn(function()cH.before=A.glazeCount()end)break end end end local aE,eZ="",""local dt=e.SnapGlaze~=false and q.snapAt and(q.snapAt-cG)
if dt and dt<-8 then q.snapAt,dt=nil,nil end if e.TeamGlaze~=""and dt and dt<=20 then aE,eZ=e.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(dt)))
elseif e.TeamGlaze~=""and(A.glazeFor or z()<(A.afterUntil or 0))then aE,eZ=e.TeamGlaze,A.glazeFor and(" - station "..A.glazeFor.st.Name.." finishes soon")or""
elseif A.placeTeam()~=""and(A.placing or A.aboutToPlace())then aE,eZ=A.placeTeam()," - placing a butter"elseif e.TeamFull~=""and A.allBusy()then
aE,eZ=e.TeamFull," - every station is busy"else aE=e.TeamNormal end A.want=aE local e0=A.current(nil,aE~=""and aE or nil)
A.cur=e0 if aE~=""and e0~=aE and z()>=(A.nextTry or 0)then A.nextTry=z()+1.1 if A.equip(aE)then D("team: "..aE..eZ)
else A.nextTry=z()+3 end end local lH=A.list[1]A.msg=("on: %s%s | next wax done %s"):format(e0~=""and e0 or"(not a saved team)",(aE~=""and aE~=e0)and(" -> "..aE)or"",
lH and("in "..A.clock(lH.ends-cG).." (st "..lH.st.Name..")")or"- none running")end function A.clock(bX)bX=math.max(0,math.floor(bX))
if bX>=3600 then return("%d:%02d:%02d"):format(math.floor(bX/3600),math.floor((bX%3600)/60),bX%60)end return("%d:%02d"):format(math.floor(bX/60),bX%60)
end function A.allBusy()local C2,C3=gp()return C3>0 and C2==0 end function A.aboutToPlace()if not c.running then return false end
local cI=ad()if not cI and c.matchSince and az.SAB_EARLYWAX~=false then local tz=bK()cI=tz and tz.name or nil
end if not(cI and aR(cI))then return false end if(e.NoWax and not q.isLimited(cI)and not(type(e.WaxOk)=="table"and e.WaxOk[T(cI)]))or(q.isLimited(cI)and not q.limitedHere())then return false end
local C4=gp()return C4>0 end function A.mult(tA,C5,tB)return{(1+tA)*(1+tB),(1+tA+C5)*(1+tB)}end function A.speedNow()
local function lI(C6)return tonumber(K:GetAttribute(C6))or 0 end return A.mult(lI("PetWaxSpeed"),lI("PetLongWax"),lI("PetSocialWax"))
end function A.speedOf(C7)local C8,tC=A.teams()if not tC then return nil end for Lm,tD in ipairs(C8)do if tD.name==C7 then
local lJ={}for Ln,C9 in ipairs(tD.pets or{})do for Lo,tE in ipairs(tC.pets or{})do if tostring(tE.id)==tostring(C9)then lJ[#lJ+1]=tE break end end
end local tF=y.caps()local tG,C_=y.stats(lJ)return A.mult(math.min(tG.waxSpeed or 0,tF.waxSpeed or 0.25),math.min(tG.longWax or 0,tF.longWax or 0.3),C_.socialWax or 0)
end end return nil end function A.speedRatio(Da)local tH,lK=A.speedNow(),A.speedOf(Da)if not lK then return{1,1}end
return{tH[1]/lK[1],tH[2]/lK[2]}end function A.glazeSoon()return e.Teams and e.TeamGlaze~=""and(A.glazeFor~=nil or z()<(A.afterUntil or 0))
end y.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
y.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}y.buildMsg,y.fuseMsg,y.fused,y.builds="","",0,0
function y.needFor(Db)local lL=o.info()if lL and type(lL.fuseNeed)=="function"then local Dc,lM=pcall(lL.fuseNeed,K,Db or"")
if Dc and tonumber(lM)and tonumber(lM)>=2 then return tonumber(lM)end end if K:GetAttribute("FusePass")==true or K:GetAttribute("FusePass4")==true then return 3 end
if K:GetAttribute("FusePass5")==true then return 5 end return 7 end function y.need()return y.needFor("")end function y.unit(tI)
if tI=="Huge"then return y.needFor("")*y.needFor("Big")end if tI=="Big"then return y.needFor("")end return 1 end
function y.nextOf(tJ)return(tJ==""and"Big")or(tJ=="Big"and"Huge")or nil end y.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}y.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function y.hcaps()local lN=o.info()return(lN and type(lN.HugeCaps)=="table")and lN.HugeCaps or y.HCAPS end function y.cosmic()local lO=o.info()return(lO and type(lO.CosmicCaps)=="table")and lO.CosmicCaps or{StarWhale=0.1}end
function y.slots()local tK=o.data()return tonumber(tK and tK.slots)or(3+(tonumber(K:GetAttribute("PetEquipBought"))or 0))
end function y.caps()local lP=o.info()return(lP and type(lP.Caps)=="table")and lP.Caps or y.CAPS end function y.value(tL,cJ)
local hE=o.info()local cK=hE and hE.Pets[tL]if not(cK and type(cK.boost)=="table")then return nil end local cL
if type(hE.boostValue)=="function"then local Dd,De=pcall(hE.boostValue,tL,(cJ~=""and cJ)or nil)cL=Dd and tonumber(De)or nil
end if not cL then local e1=cK.boost.value or 0 cL=e1 if cJ=="Big"or cJ=="Huge"then local tM=e1*(cJ=="Huge"and 1.75 or 1.5)
cL=y.ROUND[cK.boost.kind]and math.max(e1+(cJ=="Huge"and 2 or 1),math.floor(tM+0.5))or tM if cJ=="Huge"and y.ROUND[cK.boost.kind]then cL=math.max(cL,math.max(e1+1,math.floor(e1*1.5+0.5))+1)end
end end return cK.boost.kind,cL,cK.boost.every end function y.stats(Df)local cM,lQ,tN,e2={},{},{},{}local Dg=y.cosmic()
for Lp,du in ipairs(Df)do local aw,e3,tO=y.value(du.name,du.variant or"")if aw then if du.variant=="Huge"then tN[y.CAPKEY[aw]or aw]=true end
if aw:sub(1,6)=="social"then lQ[aw]=math.max(lQ[aw]or 0,e3)elseif aw=="waxStir"or aw=="cashGift"then cM[aw]=(cM[aw]or 0)+e3*60/(tO or 60)
elseif aw=="luckyPull"then cM.luckyPull=(cM.luckyPull or 0)+e3/(tO or 10)else cM[aw]=(cM[aw]or 0)+e3 if Dg[du.name]then e2[aw]=e2[aw]or{}e2[aw][du.name]=(e2[aw][du.name]or 0)+e3 end
end end end return cM,lQ,tN,e2 end function y.glazeGain(Dh,hF)local e4,lR,Lq={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local Di=e4[1]+e4[2]+e4[3]local Dj=tonumber(K:GetAttribute("GuildUpGlaze"))or 0 local dv={}for hG=1,3 do dv[hG]=e4[hG]+Dh*e4[hG]/Di+(hG==1 and Dj or 0)end
local lS={dv[1]*(1-hF),dv[2]*(1-hF)+dv[1]*hF,dv[3]+dv[2]*hF}return lS[1]*(lR[1]-1)+lS[2]*(lR[2]-1)+lS[3]*(lR[3]-1)
end function y.score(hH,Dk)local Dl,Dm,Dn=y.caps(),y.hcaps(),y.cosmic()local hI,hJ,Do,tP=y.stats(Dk)local function lT(lU)return(Do[lU]and Dm[lU])or Dl[lU]or math.huge end
local function bw(hK)local lV,lW=hI[hK]or 0,lT(hK)local lX=math.min(lV,lW)if tP[hK]and lV>lW then local lY=0 for Dp,Dq in pairs(tP[hK])do lY=lY+math.min(Dq,Dn[Dp]or 0)end
lX=lX+math.min(lV-lW,lY)end return lX end local Dr=(1+bw("income"))*(1+(hJ.socialIncome or 0))*(1+math.min(hI.cashGift or 0,lT("cashGiftPerMinute"))/60)
local Ds=1+bw("luck")+(hI.luckyPull or 0)+(hJ.socialLuck or 0)local tQ=Ds*(1+bw("newFind"))*(1+bw("rollSpeed"))
local e5=math.log(Dr)local Dt=math.max(tonumber(K:GetAttribute("WaxStations"))or 18,1)local lZ=(1+bw("waxSpeed")+bw("longWax"))*(1+(hJ.socialWax or 0))
+math.min(hI.waxStir or 0,lT("waxStirPerMinute"))/60/Dt local Du=1-(1-bw("headStart"))*(1-(hJ.socialHeadStart or 0))
if hH=="farm"then return e5+0.7*math.log(tQ)+(tonumber(e.FarmSpeed)or 0.1)*math.log(lZ)end if hH=="full"then return e5+0.4*math.log(lZ)+0.02*math.log(tQ)end
if hH=="glaze"then return y.glazeGain(bw("glaze"),bw("glazeUp"))+0.001*e5 end if hH=="wax"then return-math.log(1-0.5*Du)+0.001*e5+0.001*math.log(lZ)end
return e5 end function y.kinds(Dv)local tR,l0={},{}for Lr,e6 in ipairs(Dv)do local tS=e6 .name.."|"..(e6 .variant or"")
local bY=tR[tS]if not bY then bY={name=e6 .name,variant=e6 .variant or"",n=0,ids={}}tR[tS]=bY l0[#l0+1]=bY end
bY.n=bY.n+1 bY.ids[#bY.ids+1]=e6 .id end return l0 end y.SIZE={[""]=0,Big=1,Huge=2}function y.sizeSum(Dw)local l1=0 for Ls,Dx in ipairs(Dw)do l1=l1+(y.SIZE[Dx.variant or""]or 0)end return l1 end
function y.bestKinds(tT,bx,Dy,tU,l2)local aF,bZ={},{}local Dz=not l2 and e.HugeFirst~=false local function l3(DA)
local tV,e7={},{}for DB,l4 in ipairs(DA)do tV[DB]=bx[l4]e7[l4]=(e7[l4]or 0)+1 end local cN=y.score(tT,tV)if tU then for DC,DD in pairs(e7)do cN=cN+1e-7*math.min(DD,tU[DC]or 0)end end
if Dz then for DE,DF in pairs(e7)do cN=cN+3e-7*DF*(y.SIZE[bx[DE].variant]or 0)end end if l2 then for DG,DH in pairs(e7)do cN=cN-1e-8*DH*l2[bx[DG].variant]end end
return cN end for Lt=1,Dy do local e8,l5 for hL=1,#bx do if(bZ[hL]or 0)<bx[hL].n then aF[#aF+1]=hL local tW=l3(aF)
aF[#aF]=nil if not l5 or tW>l5+1e-12 then e8,l5=hL,tW end end end if not e8 then break end bZ[e8]=(bZ[e8]or 0)+1
aF[#aF+1]=e8 if#bx>40 then task.wait()end end for Lu=1,6 do task.wait()local tX,tY=false,l3(aF)for l6=1,#aF do
for dw=1,#bx do local hM=aF[l6]if dw~=hM and(bZ[dw]or 0)<bx[dw].n then aF[l6]=dw local tZ=l3(aF)if tZ>tY+1e-9 then bZ[hM],bZ[dw],tY,tX=bZ[hM]-1,(bZ[dw]or 0)+1,tZ,true
else aF[l6]=hM end end end end if not tX then break end end local t0={}for DI,DJ in ipairs(aF)do t0[DI]=bx[DJ]end
return aF,y.score(tT,t0)end function y.best(DK,DL,DM,hN)hN=hN or{}local l7=y.kinds(DL)local l8={}for t1,DN in ipairs(l7)do for Lv,DO in ipairs(DN.ids)do if hN[tostring(DO)]then l8[t1]=(l8[t1]or 0)+1 end end end
local DP,DQ=y.bestKinds(DK,l7,DM,l8)local l9,l_={},{}for Lw,DR in ipairs(DP)do local t2,e9=l7[DR],nil for Lx,ma in ipairs(t2 .ids)do if hN[tostring(ma)]and not l9[ma]then e9=ma break end end
if not e9 then for Ly,t3 in ipairs(t2 .ids)do if not l9[t3]then e9=t3 break end end end l9[e9]=true l_[#l_+1]=tostring(e9)
end return l_,DQ end function y.dream()local t4=o.info()if not(t4 and type(t4 .Pets)=="table")then return nil end
local mb=y.slots()local t5=y.needFor("").."|"..y.needFor("Big").."|"..mb.."|"..e.TeamNormal..e.TeamFull..e.TeamGlaze..e.TeamWax..tostring(e.DreamAllHuge).."|"..tostring(e.FarmSpeed)
if y.dreamSig==t5 and y.dreamT then return y.dreamT end if y.dreaming then return y.dreamT end y.dreaming=true
local DX=pcall(function()local hO={}for Lz,DS in ipairs(o.order())do for LA,DT in ipairs(e.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do hO[#hO+1]={name=DS,variant=DT,n=mb,ids={}}end
end local e_,mc={},{}for LB,hP in ipairs(y.ROLES)do if e[hP[1]]~=""then local DU,DV=y.bestKinds(hP[2],hO,mb,nil,{[""]=1,Big=y.unit("Big"),Huge=y.unit("Huge")})
local md,hQ={},{}for LC,t6 in ipairs(DU)do md[t6]=(md[t6]or 0)+1 end for DW,me in pairs(md)do local b0=hO[DW]
e_[b0 .name]=e_[b0 .name]or{[""]=0,Big=0,Huge=0}e_[b0 .name][b0 .variant]=math.max(e_[b0 .name][b0 .variant],me)
hQ[#hQ+1]=(me>1 and(me.."x ")or"")..o.nice(b0 .name,b0 .variant)end table.sort(hQ)mc[#mc+1]={role=hP[2],team=e[hP[1]],names=hQ,score=DV}
end end y.dreamT,y.dreamTeams,y.dreamSig=e_,mc,t5 end)y.dreaming=false if not DX then y.dreamSig=nil end return y.dreamT
end function y.owned(hR)local t7,mf={},{}for LD,DY in ipairs(hR and hR.arriving or{})do t7[tostring(DY)]=true end
for LE,b1 in ipairs(hR and hR.pets or{})do if not t7[tostring(b1 .id)]then mf[#mf+1]={id=tostring(b1 .id),name=b1 .name,variant=b1 .variant or"",named=b1 .named or b1 .locked or(b1 .nickname and b1 .nickname~="")}
end end return mf end function y.have(t8,DZ,D0)local bd={[""]=0,Big=0,Huge=0}local t9={}for LF,fa in ipairs(y.owned(DZ))do
t9[fa.id]=true if fa.name==t8 and bd[fa.variant]then bd[fa.variant]=bd[fa.variant]+1 end end if D0 then for LG,dx in ipairs(o.recent or{})do
if dx.name==t8 and not t9[dx.id]and z()-dx.at<20 and bd[dx.variant or""]then bd[dx.variant or""]=bd[dx.variant or""]+1 end
end end return bd,bd[""]+bd.Big*y.unit("Big")+bd.Huge*y.unit("Huge")end function y.goal(t_)local ua=e.Pets[t_]
if ua and tonumber(ua.f)==-1 then return nil,0 end local ub=y.dream()local fb=ub and ub[t_]if not fb then return nil,0 end
return fb,fb[""]+fb.Big*y.unit("Big")+fb.Huge*y.unit("Huge")end function y.wantMore(mg,LH,uc)if not uc then return true end
local mh=e.Pets[mg]if mh and(tonumber(mh.f)==-1 or mh.s)then return true end local D1,D2=y.goal(mg)if not D1 then return true end
local LI,D3=y.have(mg,uc,true)return D3<D2+y.need()end function y.status(fc,ud)if not ud then return nil end local ue=e.Pets[fc]
if ue and tonumber(ue.f)==-1 then return"KEEP: never fused"end local cO,uf=y.goal(fc)if not cO then return y.dream()and"in no best team: bought as ticked"or nil end
local mi,D4=y.have(fc,ud)local cP={}if cO.Huge>0 then cP[#cP+1]=("Huge %d/%d"):format(mi.Huge,cO.Huge)end if cO.Big>0 then cP[#cP+1]=("Big %d/%d"):format(mi.Big,cO.Big)end
if cO[""]>0 then cP[#cP+1]=("plain %d/%d"):format(mi[""],cO[""])end local D5=y.blocked and y.blocked[fc]and(" | "..y.blocked[fc])or""
return("%s | %d/%d copies%s"):format(table.concat(cP," "),math.min(D4,uf),uf,D5)end function y.wear(mj)local ml={}
for LJ,D6 in ipairs(mj)do ml[tostring(D6)]=true end for LK=1,3 do local dy=o.data()if not dy then return false end
for LL,ug in ipairs(dy.equipped or{})do if not ml[tostring(ug)]then o.call("unequip",ug)task.wait(0.3)end end
dy=o.data()local uh={}for LM,D7 in ipairs(dy.equipped or{})do uh[tostring(D7)]=true end for LN,ui in ipairs(mj)do
if not uh[tostring(ui)]then o.call("equip",ui)task.wait(0.3)end end task.wait(0.4)dy=o.data()local mm,uj=0,true
for LO,D8 in ipairs(dy.equipped or{})do mm=mm+1 if not ml[tostring(D8)]then uj=false end end if uj and mm==#mj then return true end
end return false end function y.saveTeam(uk,ul)if not y.wear(ul)then return false,"could not put the pets on"end
local D9=A.teams()local cQ for D_,Ea in ipairs(D9)do if Ea.name==uk then cQ=D_ break end end local dz if cQ then
dz=o.call("teamSave",cQ)else dz=o.call("teamNew")if type(dz)=="table"and dz.ok and dz.index then cQ=dz.index task.wait(0.3)
o.call("teamRename",{index=cQ,name=uk})end end task.wait(0.4)local mn=o.data()local um=mn and mn.teams and cQ and mn.teams[cQ]
if not um then return false,"the game did not save it"end local uo={}for LP,Eb in ipairs(um.pets or{})do uo[tostring(Eb)]=true end
for LQ,Ec in ipairs(ul)do if not uo[tostring(Ec)]then return false,"saved, but not with these pets"end end return true
end y.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function y.quiet()
if A.placing or A.glazeSoon()then return false end local Ed=o.srv()for LR,Ee in ipairs(A.list or{})do if Ee.ends-Ed<(e.GlazeLead or 45)+90 then return false end end
return true end function y.plan()local fd=o.data()if not fd then return{}end local up={}for LS,Ef in ipairs(fd.arriving or{})do up[tostring(Ef)]=true end
local fe={}for LT,hS in ipairs(fd.pets or{})do if not up[tostring(hS.id)]then fe[#fe+1]={id=tostring(hS.id),name=hS.name,variant=hS.variant or""}end
end local mo={}for LU,uq in ipairs(fe)do mo[uq.id]=uq end local ur=tonumber(fd.slots)or 3 local mp,us={},{}for LV,hT in ipairs(y.ROLES)do
local ff=e[hT[1]]if ff~=""and not us[ff]then us[ff]=true local mq,dA,ut={},{},false for LW,uu in ipairs(fd.teams or{})do
if uu.name==ff then for LX,Eg in ipairs(uu.pets or{})do local mr=mo[tostring(Eg)]if mr then mq[mr.id]=true dA[#dA+1]=mr else ut=true end
end end end local hU,ms=y.best(hT[2],fe,ur,mq)local mt=y.score(hT[2],dA)local uv=#hU==#dA for LY,Eh in ipairs(hU)do if not mq[Eh]then uv=false end end
local mu={}for LZ,Ei in ipairs(hU)do mu[#mu+1]=mo[tostring(Ei)]end local Ej=e.HugeFirst~=false and y.sizeSum(mu)>y.sizeSum(dA)and ms>=mt-1e-6
if not uv and(ut or#dA<math.min(ur,#fe)or ms>mt+1e-4 or Ej)then mp[#mp+1]={team=ff,role=hT[2],ids=hU,gain=ms-mt}
end end end return mp end function y.rebuild(Ek)local uw=y.plan()if#uw==0 then y.buildMsg="teams are already the best your pets allow"return true end
if not y.quiet()then y.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end A.editing,A.editingSince=true,z()
local hV=true local Eo,Ep=pcall(function()for L0,fg in ipairs(uw)do local El,Em=y.saveTeam(fg.team,fg.ids)local ux=o.data()
local mv={}for L1,En in ipairs(fg.ids)do for L2,mw in ipairs(ux and ux.pets or{})do if tostring(mw.id)==En then mv[#mv+1]=o.nice(mw.name,mw.variant)end
end end if El then D(("TEAM %s rebuilt (%s): %s"):format(fg.team,Ek or"pets changed",table.concat(mv,", ")))else hV=false D(("TEAM %s: %s"):format(fg.team,tostring(Em)))end
end end)A.editing,A.nextTry=false,0 if not Eo then hV=false D("TEAM BUILD ERR "..tostring(Ep))end y.builds=y.builds+1
y.buildMsg=hV and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return hV end
function y.roleScores(uy)local b2={}for L3,uz in ipairs(uy)do b2[#b2+1]=uz.name..uz.variant end table.sort(b2)
b2=table.concat(b2,",")y.rsCache=y.rsCache or{}if y.rsCache[b2]then return y.rsCache[b2]end local Eq,Er,mx=y.kinds(uy),y.slots(),{}
for L4,my in ipairs(y.ROLES)do if e[my[1]]~=""then local L5,Es=y.bestKinds(my[2],Eq,Er)mx[my[2]]=Es end end y.rsN=(y.rsN or 0)+1
if y.rsN>40 then y.rsCache,y.rsN={},0 end y.rsCache[b2]=mx return mx end function y.noLoss(uA,Et,Eu,Ev)local uB,fh={},{}
for L6,Ew in ipairs(Et)do uB[Ew]=true end for L7,uC in ipairs(uA)do if not uB[uC.id]then fh[#fh+1]=uC end end
fh[#fh+1]={id="new",name=Eu,variant=Ev}local Ex,uD=y.roleScores(uA),y.roleScores(fh)local uE=false for mz,uF in pairs(Ex)do
if(uD[mz]or-math.huge)<uF-1e-6 then return false,mz end if(uD[mz]or 0)>uF+1e-6 then uE=true end end return true,uE
end y.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function y.fuseTick()if not e.AutoFuse or A.editing then return end
local fi=o.data()if not fi then return end local uG=y.owned(fi)local hW,fj={},{}for L8,Ey in ipairs(fi.teams or{})do for L9,Ez in ipairs(Ey.pets or{})do hW[tostring(Ez)]=true end end
for L_,EA in ipairs(fi.equipped or{})do fj[tostring(EA)]=true end y.failUntil,y.blocked=y.failUntil or{},{}for Ma,aN in ipairs(o.order())do
local hX=y.goal(aN)if hX then local mA=y.have(aN,fi)for Mb,by in ipairs({"Big",""})do local dB,mB=y.nextOf(by),y.needFor(by)
local EB=(by=="Big"and mA.Huge<hX.Huge)or(by==""and mA.Big<hX.Big+y.needFor("Big")*math.max(0,hX.Huge-mA.Huge))
local fk={}for Mc,mC in ipairs(uG)do if mC.name==aN and mC.variant==by then fk[#fk+1]=mC end end if EB and#fk>=mB and z()>=(y.failUntil[aN..by]or 0)then
table.sort(fk,function(hY,hZ)local uH=(fj[hY.id]and 4 or 0)+(hW[hY.id]and 2 or 0)+(hY.named and 1 or 0)local uI=(fj[hZ.id]and 4 or 0)+(hW[hZ.id]and 2 or 0)+(hZ.named and 1 or 0)
if uH~=uI then return uH<uI end return hY.id<hZ.id end)local cR,mD,uJ={},{},false for dC=1,mB do cR[dC]=fk[dC].id
if fj[cR[dC]]then mD[#mD+1]=cR[dC]end if fj[cR[dC]]or hW[cR[dC]]then uJ=true end end local EC,uK=y.noLoss(uG,cR,aN,dB)
if not EC then y.blocked[aN]=("%s waits: it would weaken the %s team now"):format(dB,y.ROLENAME[uK]or tostring(uK))
elseif uJ and not y.quiet()then y.blocked[aN]=dB.." fuse waits for a quiet moment"y.fuseMsg=("%s %s waits: a wax finishes soon"):format(dB,o.nice(aN))
return else A.editing,A.editingSince=true,z()for Md,ED in ipairs(mD)do o.call("unequip",ED)task.wait(0.3)end local h0=o.call("fuse",{ids=cR})
A.editing,A.nextTry=false,0 if type(h0)=="table"and h0 .ok then y.fused=y.fused+1 y.dirtyAt=z()D(("FUSED %d %s -> %s"):format(mB,o.nice(aN,by),o.nice(aN,dB)))
y.fuseMsg=("fused a %s %s"):format(o.nice(aN,dB),os.date("%H:%M"))else y.failUntil[aN..by]=z()+120 D(("fuse %s failed: %s"):format(o.nice(aN,by),type(h0)=="table"and tostring(h0 .reason or"no reason given")or"no answer"))
end return end end end end end end function y.tick()pcall(y.fuseTick)if not e.AutoBuild or not e.Teams then return end
local uL=o.data()if not uL then return end local cS={}for Me,EE in ipairs(uL.pets or{})do cS[#cS+1]=tostring(EE.id)end
table.sort(cS)cS=table.concat(cS,",")if cS~=y.sig then y.sig,y.dirtyAt=cS,z()end local EF=(y.dirtyAt and z()-y.dirtyAt>8)or z()-(y.lastBuild or 0)>900
if EF and not A.editing then local EG=y.rebuild(y.dirtyAt and"pets changed"or"check")if EG then y.dirtyAt,y.lastBuild=nil,z()end
end end d.bb,d.fx,d.post,d.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}d.watch=setmetatable({},{__mode="k"})
d.mem,d.memPeak,d.fps=0,0,0 function d.isFx(cT)return cT:IsA("ParticleEmitter")or cT:IsA("Trail")or cT:IsA("Beam")or cT:IsA("Fire")or cT:IsA("Smoke")
or cT:IsA("Sparkles")or cT:IsA("Light")end function d.muteOne(bz)if not e.Lite or not bz.Parent then return end
local h1=(bz:IsA("BillboardGui")and d.bb)or(d.isFx(bz)and d.fx)or nil if not h1 or h1[bz]~=nil then return end
if h1==d.fx and d.gameLow and not bz:IsA("Beam")then return end h1[bz]=bz.Enabled if bz.Enabled then bz.Enabled=false end
end function d.sweep()if d.sweeping then return end d.sweeping=true pcall(d.sweepRun)d.sweeping=false end function d.sweepRun()
local mE={}for Mf,EH in ipairs({d.bb,d.fx})do for EI in pairs(EH)do mE[#mE+1]=EI end end local uM=os.clock()for EJ,fl in ipairs(mE)do
if e.Lite and fl.Parent and fl.Enabled then local EK=d.bb[fl]~=nil and d.bb or d.fx EK[fl]=true fl.Enabled=false
end if EJ%200==0 and os.clock()-uM>0.002 then task.wait()uM=os.clock()end end end function d.lite(uN)e.Lite=uN
if uN then task.spawn(function()for EL,EM in ipairs(ak:GetDescendants())do if not e.Lite then return end pcall(d.muteOne,EM)
if EL%600==0 then task.wait()end end end)if not d.addConn then d.queue,d.muteI={},1 d.addConn=W(ak.DescendantAdded:Connect(function(mF)
if e.Lite and(mF:IsA("BillboardGui")or d.isFx(mF))then d.queue[#d.queue+1]=mF end end))end local mG=game:GetService("Lighting")
for Mg,fm in ipairs(mG:GetChildren())do if fm:IsA("PostEffect")and fm.Enabled and d.post[fm]==nil then d.post[fm]=true fm.Enabled=false end
end pcall(function()d.oldShadows=d.oldShadows==nil and mG.GlobalShadows or d.oldShadows mG.GlobalShadows=false end)
pcall(function()d.oldDeco=d.oldDeco==nil and ak.Terrain.Decoration or d.oldDeco ak.Terrain.Decoration=false end)
task.spawn(d.extras,true)else d.extras(false)for Mh,EN in pairs(d.watch)do pcall(function()EN:Disconnect()end)end
for uO,EO in pairs(d.bb)do pcall(function()if uO.Parent then uO.Enabled=EO end end)end for uP,EP in pairs(d.fx)do pcall(function()if uP.Parent then uP.Enabled=EP end end)end
for uQ in pairs(d.post)do pcall(function()if uQ.Parent then uQ.Enabled=true end end)end d.bb,d.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
d.watch,d.post,d.queue,d.muteI=setmetatable({},{__mode="k"}),{},{},1 local EQ=game:GetService("Lighting")if d.oldShadows~=nil then pcall(function()EQ.GlobalShadows=d.oldShadows end)d.oldShadows=nil end
if d.oldDeco~=nil then pcall(function()ak.Terrain.Decoration=d.oldDeco end)d.oldDeco=nil end end end function d.fxPatch(uR)
local ER,mH=pcall(function()return require(ag:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not ER or type(mH)~="table"then return end if uR and not d.ceOld then d.ceOld={}for Mi,uS in ipairs({"Fireworks","Confetti"})do
local h2=mH[uS]if type(h2)=="table"and type(h2 .Play)=="function"then d.ceOld[uS]=h2 .Play pcall(function()h2 .Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not uR and d.ceOld then for ES,ET in pairs(d.ceOld)do pcall(function()mH[ES].Play=ET end)end d.ceOld=nil
end end function d.topsFind()if d.tc then return d.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local mI,h3 for Mj,fn in ipairs(getgc(false))do if type(fn)=="function"and(type(islclosure)~="function"or islclosure(fn))then
local EU,uT,uU=pcall(debug.info,fn,"sn")if EU and type(uT)=="string"and uT:find("ToppingCullHandler",1,true)then
if uU=="poll"then mI=fn elseif uU=="retarget"then h3=fn end end end end if not(mI and h3)then return nil end local EW,h4=pcall(debug.getupvalues,h3)
local uV=EW and type(h4)=="table"and h4[3]if type(uV)~="function"or debug.info(uV,"n")~="targetFor"or(h4[1]~=nil and type(h4[1])~="number")then return nil end
d.tc={poll=mI,re=h3}return d.tc end function d.tops(uW)local aT=d.topsFind()if not aT then return false end if uW and not aT.old then
local EX,EY=pcall(hookfunction,aT.poll,function()end)if not EX then return false end aT.old=EY pcall(debug.setupvalue,aT.re,1,-1000)
pcall(aT.re)elseif not uW and aT.old then local EZ=type(restorefunction)=="function"and pcall(restorefunction,aT.poll)
if not EZ then pcall(hookfunction,aT.poll,aT.old)end aT.old=nil pcall(aT.poll)end return true end d.lit,d.boardsOff={},{}
function d.lights(E0)local uX=ak:FindFirstChild("Plots")local uY=os.clock()if E0 then for Mk,E1 in ipairs(uX and uX:GetChildren()or{})do
local uZ=E1:FindFirstChild("SkinProps")local u0=uZ and uZ:FindFirstChild("FairyLights")for Ml,u1 in ipairs(u0 and u0:GetChildren()or{})do
for Mm,fo in ipairs(u1:GetChildren())do if fo:IsA("BasePart")and(fo.Name=="Bulb"or fo.Name=="Wire")then d.lit[fo]=u1 fo.Parent=nil end
end if os.clock()-uY>0.002 then task.wait()uY=os.clock()end end end for Mn,E2 in ipairs({"Leaderboards","ClanBoard"})do
local mJ=ak:FindFirstChild(E2)if mJ then d.boardsOff[mJ]=true mJ.Parent=nil end end else for E3,u2 in pairs(d.lit)do pcall(function()if u2 .Parent then E3 .Parent=u2 end end)end
for u3 in pairs(d.boardsOff)do pcall(function()if not u3 .Parent then u3 .Parent=ak end end)end d.lit,d.boardsOff={},{}
end end d.reel={}function d.rollFx(E4)if E4 then local u4=ag:FindFirstChild("Remotes")if not u4 or type(getconnections)~="function"then return end
for Mo,E5 in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local u5=u4:FindFirstChild(E5)local u6,u7=false,nil
if u5 then u6,u7=pcall(getconnections,u5 .OnClientEvent)end for Mp,h5 in ipairs(u6 and u7 or{})do local mK=""
pcall(function()mK=debug.info(h5 .Function,"s")end)if type(mK)=="string"and mK:find("SquishyHandler",1,true)and not d.reel[h5]then
if pcall(function()h5:Disable()end)then d.reel[h5]=true end end end end else for E6 in pairs(d.reel)do pcall(function()E6:Enable()end)end
d.reel={}end end d.quiet={}function d.quietPlots(E7)if not E7 then for Mq,E8 in pairs(d.quiet)do pcall(function()E8:Enable()end)end
d.quiet={}return end if type(getconnections)~="function"then return end local function mL(E9,E_)local Fa,Fb=pcall(getconnections,E9)
for Mr,h6 in ipairs(Fa and Fb or{})do local mM=""pcall(function()mM=debug.info(h6 .Function,"s")end)local mN=h6 .Function
if mN and type(mM)=="string"and mM:find(E_,1,true)and not d.quiet[mN]then if pcall(function()h6:Disable()end)then d.quiet[mN]=h6 end
end end end local u8=ak:FindFirstChild("Plots")for Ms,h7 in ipairs(u8 and u8:GetChildren()or{})do if h7~=c.plot then
mL(h7:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local u9,u_=h7:FindFirstChild("WaxStations"),h7:FindFirstChild("SquishyStack")
if u9 then mL(u9 .DescendantAdded,"LocalToppingsHandler")end if u_ then mL(u_.ChildAdded,"LocalToppingsHandler")end
end end end function d.litPrune()for va,Fc in pairs(d.lit)do if not Fc:IsDescendantOf(game)then d.lit[va]=nil pcall(function()va:Destroy()end)end
end end function d.passText()local ax=function(Fd)return K:GetAttribute(Fd)end local mO={}local function b3(Fe,Ff)mO[#mO+1]=(Fe and"[x] "or"[  ] ")..Ff end
b3(ax("VIP")==true,"VIP: money x1.5, offline +50%")b3(ax("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(ax("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local Fg=ax("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(ax("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
b3(ax("FastWax")==true or ax("SuperFastWax")==true,Fg.." (the farm times by the game's own timers)")local vb=(ax("FusePass")==true and"Fuse Pass")or(ax("FusePass4")==true and"Fuse Pass 4")or(ax("FusePass5")==true and"Fuse Pass 5")or nil
b3(vb~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(vb or"Fuse pass",y.needFor(""),y.needFor("Big")))local h8=o.data()
local Fh=tonumber(h8 and h8 .maxOwned)or 60 b3(ax("PetInventory50")==true or ax("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(h8 and#(h8 .pets or{})or 0,Fh,(ax("PetInventory50")==true and ax("PetInventory100")==true)and" (both bag passes)"or""))
local vc=tonumber(ax("PetEquipBought"))or 0 b3(vc>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(y.slots(),vc))
local vd=tonumber(ax("PetWishCredits"))or 0 if vd>0 then b3(true,("%d free wishes: used before cash"):format(vd))end
local ve=tonumber(ax("FinishAllCredits"))or 0 if ve>0 then b3(true,("%d finish-all credits (yours to use)"):format(ve))end
return table.concat(mO,"\n")end function d.extras(h9)pcall(d.quietPlots,h9 and c.plot~=nil)pcall(d.fxPatch,h9)
pcall(d.tops,h9)pcall(d.lights,h9)end d.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function d.hideHud(vf)e.HideHud=vf local mP=K:FindFirstChildOfClass("PlayerGui")if not mP then return end if vf then
for Mt,fp in ipairs(mP:GetChildren())do if fp:IsA("ScreenGui")and not d.MINE[fp.Name]and fp.Enabled then d.hud[fp]=true fp.Enabled=false end
end if not d.hudConn then d.hudConn=W(mP.ChildAdded:Connect(function(fq)if e.HideHud and fq:IsA("ScreenGui")and not d.MINE[fq.Name]then
task.defer(function()if e.HideHud and fq.Enabled then d.hud[fq]=true fq.Enabled=false end end)end end))end else
for vg in pairs(d.hud)do pcall(function()if vg.Parent then vg.Enabled=true end end)end d.hud={}end end d.CAPS={0,30,15,10}
function d.cap(mQ)e.FpsCap=mQ local vh=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not vh then return false end return pcall(vh,mQ==0 and 60 or mQ)end d.unseen=setmetatable({},{__mode="k"})
function d.hideOne(ap)if ap:IsA("BasePart")or ap:IsA("Decal")or ap:IsA("Texture")then if ap.Transparency<1 then d.unseen[ap]=ap.Transparency ap.Transparency=1 end
elseif ap:IsA("BillboardGui")or ap:IsA("SurfaceGui")or ap:IsA("ParticleEmitter")or ap:IsA("Beam")or ap:IsA("Trail")or ap:IsA("Light")or ap:IsA("Fire")or ap:IsA("Smoke")or ap:IsA("Sparkles")then
if ap.Enabled then d.unseen[ap]=true ap.Enabled=false end end end function d.notMine(Fi)return e.HideMine or(c.plot and not Fi:IsDescendantOf(c.plot))end
d.hideQ,d.hideI={},1 d.dropQ,d.dropI,d.dropped,d.dropSeen={},1,0,setmetatable({},{__mode="k"})function d.dropIt(h_)
local mR=h_.Parent local mS=mR and mR.Name=="SquishyStack"and mR.Parent if mS and mS~=c.plot and c.plot and mS.Parent==c.plot.Parent and not d.dropSeen[h_]then
d.dropSeen[h_]=true d.dropQ[#d.dropQ+1]={h_,z()+3}end end function d.dropScan()local vi=c.plot and c.plot.Parent
if not(e.HideBases and vi)then return end for Mu,vj in ipairs(vi:GetChildren())do local vk=vj~=c.plot and vj:FindFirstChild("SquishyStack")
for Mv,Fj in ipairs(vk and vk:GetChildren()or{})do d.dropIt(Fj)end end end function d.dropStep(Fk)local mT=d.dropQ
while d.dropI<=#mT and os.clock()-Fk<0.003 do local mU=mT[d.dropI]if mU[2]>z()then break end d.dropI=d.dropI+1
if e.HideBases and mU[1].Parent then pcall(function()mU[1]:Destroy()end)d.dropped=d.dropped+1 end end if d.dropI>#mT then d.dropQ,d.dropI={},1 end
end function d.hideStep()local mV=os.clock()local fr=d.queue if e.Lite and fr and#fr>0 then d.muteI=d.muteI or 1
while d.muteI<=#fr and os.clock()-mV<0.0015 do pcall(d.muteOne,fr[d.muteI])d.muteI=d.muteI+1 end if d.muteI>#fr then d.queue,d.muteI={},1 end
end if d.dropI<=#d.dropQ then pcall(d.dropStep,mV)end local ia=d.hideQ if d.hideI>#ia then return end while d.hideI<=#ia and os.clock()-mV<0.004 do
local mW=ia[d.hideI]d.hideI=d.hideI+1 if e.HideBases and mW.Parent and d.notMine(mW)then pcall(d.hideOne,mW)end
end if d.hideI>#ia then d.hideQ,d.hideI={},1 end end d.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function d.basesMode()return e.HideBases and(e.HideMine and 2 or 1)or 0 end function d.setBases(vl)if e.HideBases then d.bases(false)end
e.HideMine=vl==2 if vl>0 then d.bases(true)end end function d.bases(vm)e.HideBases=vm local mX=ak:FindFirstChild("Plots")
if not mX then return end if vm then task.spawn(function()local mY=0 for Mw,ib in ipairs(mX:GetChildren())do local vn=ib~=c.plot and c.plot and ib:FindFirstChild("SquishyStack")
for Mx,Fl in ipairs(vn and vn:GetChildren()or{})do d.dropIt(Fl)end if ib~=c.plot or e.HideMine then for My,Fm in ipairs(ib:GetDescendants())do
if not e.HideBases then return end pcall(d.hideOne,Fm)mY=mY+1 if mY%600==0 then task.wait()end end end end end)
if not d.basesConn then d.basesConn=W(mX.DescendantAdded:Connect(function(dD)if e.HideBases and d.notMine(dD)then
pcall(d.hideOne,dD)d.hideQ[#d.hideQ+1]=dD if dD.Parent and dD.Parent.Name=="SquishyStack"then d.dropIt(dD)end
end end))end else for mZ,vo in pairs(d.unseen)do pcall(function()if not mZ.Parent then return end if type(vo)=="number"then mZ.Transparency=vo else mZ.Enabled=true end
end)end d.unseen=setmetatable({},{__mode="k"})end end function d.blackOn(Fn)local m0=K:FindFirstChildOfClass("PlayerGui")
local be=m0 and m0:FindFirstChild("SABBlack")if not Fn then if be then be:Destroy()end return end if be then return end
be=Instance.new("ScreenGui")be.Name,be.ResetOnSpawn,be.IgnoreGuiInset,be.DisplayOrder="SABBlack",false,true,-1000
local dE=Instance.new("Frame")dE.Name,dE.Size,dE.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 dE.BackgroundColor3,dE.BackgroundTransparency=Color3 .new(0,0,0),0
dE.Parent=be be.Parent=m0 end function d.render(m1)e.NoRender=m1 pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not m1)end)
pcall(d.blackOn,m1 and e.RenderBlack~=false)end d.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
d.calmed,d.calmedF={},setmetatable({},{__mode="k"})function d.calmScan()if not e.Calm or type(getconnections)~="function"then return 0 end
local Fo=game:GetService("RunService")local m2=0 for Mz,Fp in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local Fq,vp=pcall(function()return Fo[Fp]end)local vq,m3=false,nil if Fq and vp then vq,m3=pcall(getconnections,vp)end
if vq and type(m3)=="table"then for MA,ic in ipairs(m3)do local m4=""pcall(function()local vr=getfenv(ic.Function).script m4=vr and vr:GetFullName()or""end)
if m4~=""then for MB,Fr in ipairs(d.CALM)do if m4:find(Fr,1,true)then local m5=ic.Function if m5 and not d.calmedF[m5]and pcall(function()ic:Disable()end)then
d.calmedF[m5]=true d.calmed[#d.calmed+1]=ic m2=m2+1 end break end end end end end end if#d.calmed>200 then local m6={}for Fs=#d.calmed-49,#d.calmed do m6[#m6+1]=d.calmed[Fs]end d.calmed=m6
end return m2 end function d.walker()local Ft,m7=pcall(function()return require(K.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(Ft and type(m7)=="table"and type(m7 .walkTo)=="function")and m7 or nil end function d.walkers(Fu)local vs={}
local Fv,Fw=pcall(debug.getupvalues,Fu.destroy)for MC,vt in ipairs(Fv and Fw or{})do if type(vt)=="table"then
for ie in pairs(vt)do if type(ie)=="table"and rawget(ie,"model")~=nil and rawget(ie,"position")~=nil then vs[ie]=true end end
end end return vs end function d.walkPatch(vu)local fs=d.walker()if not fs then return 0 end if vu and not d.wkOld then
local vv=fs.walkTo d.wkOld=vv fs.walkTo=function(ft,fu,Fx,m8)local Fy=fu~=nil and pcall(function()return fu.X+fu.Z end)
if not e.Calm or not Fy then return vv(ft,fu,Fx,m8)end ft.target,ft.onArrive=nil,nil pcall(function()ft:teleport(fu)ft:render(0)end)
if m8 then task.spawn(m8)end end elseif not vu then if d.wkOld then fs.walkTo,d.wkOld=d.wkOld,nil end return 0
end local m9=0 for aO in pairs(d.walkers(fs))do if aO.target and not aO.destroyed then local vw=aO.model and aO.model:FindFirstChild("Body")and aO.model.Body:FindFirstChild("PetBillboard")
local vx=vw and vw:FindFirstChild("TimerLabel",true)if vx and tostring(vx.Text):find("'s plot!",1,true)then pcall(function()aO:destroy()end)
pcall(function()aO.model:Destroy()end)else local Fz,vy=aO.target,aO.onArrive aO.target,aO.onArrive=nil,nil pcall(function()aO:teleport(Fz)aO:render(0)end)
if vy then task.spawn(vy)end end m9=m9+1 end end return m9 end function d.calm(vz)e.Calm=vz if vz then local FA=d.calmScan()
local m_=0 pcall(function()m_=d.walkPatch(true)end)D(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(FA,m_>0 and(", "..m_.." stuck pet walks cleared")or""))
else for MD,FB in ipairs(d.calmed)do pcall(function()FB:Enable()end)end d.calmed,d.calmedF={},setmetatable({},{__mode="k"})
pcall(d.walkPatch,false)end end function d.restoreAll()pcall(d.unpin)pcall(d.calm,false)if e.HideBases then pcall(d.bases,false)end
if J.arPaused then pcall(J.resume,"script stopped")end pcall(d.lite,false)pcall(d.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(d.blackOn,false)if(e.FpsCap or 0)~=0 then pcall(d.cap,0)end end function d.rejoinSame(vA)if c.rejoining then return end
D("REJOIN this server ("..vA..")")pcall(gs)if c.autoload then pcall(eo,c.autoload)end qS()local FC=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,K)end)task.delay(25,function()if c.alive then ep(vA..", same server failed")end end)
return FC end function d.tick()if e.Lite then task.spawn(d.sweep)end if e.HideBases and z()-(d.dropAt or 0)>5 then d.dropAt=z()pcall(d.dropScan)end
if e.Lite and z()-(d.extraAt or 0)>5 then d.extraAt=z()d.gameLow=K:GetAttribute("GraphicsLow")==true pcall(d.litPrune)
pcall(d.lights,true)pcall(d.fxPatch,true)if c.plot then pcall(d.quietPlots,true)end if not next(d.reel)then pcall(d.rollFx,true)end
if not(d.tc and d.tc.old)and z()-(d.topsTry or-100)>60 then d.topsTry=z()pcall(d.tops,true)end end local vB=e.Lite and c.plot and c.plot:FindFirstChild("WaxStations")
if vB then for ME,FD in ipairs(vB:GetChildren())do local vC=FD:FindFirstChild("SquishyPlaceHolder")local cU=vC and vC:FindFirstChild("TimerGui")
if cU and cU:IsA("BillboardGui")then if d.bb[cU]==nil then pcall(d.muteOne,cU)elseif cU.Enabled then d.bb[cU]=true cU.Enabled=false end
end end end local FE,dF=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if FE and type(dF)=="number"then
d.mem=dF d.memPeak=math.max(d.memPeak,dF)if(e.MemLimit or 0)>0 and dF>e.MemLimit then d.over=(d.over or 0)+((dF>e.MemLimit+250)and 20 or 1)
if d.over>=20 and not c.busy then d.over=-600 d.rejoinSame(("memory %d MB > %d MB"):format(dF,e.MemLimit))end
elseif(d.over or 0)>0 then d.over=0 end end if z()-(d.noteAt or 0)>1800 then d.noteAt=z()D(("health: %d fps, %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
end end c.sellWords={"sell","trash","discard","dispose","bin"}local function na(ig)if type(ig)~="string"then return false end
ig=ig:lower()for MF,FF in ipairs(c.sellWords)do if ig:find(FF,1,true)then return true end end return false end
local function FG()local vD=ag:FindFirstChild("Remotes")local nb=vD and vD:FindFirstChild("SellSquishy")if not(nb and nb:IsA("RemoteEvent"))then return false end
if not pcall(function()nb:FireServer()end)then return false end return ao(function()return ad()==nil end,1.5)
end local function FH()if c.sellSpot and c.sellSpot.Parent then return c.sellSpot end if z()-c.sellSearchAt<20 then return nil end
c.sellSearchAt=z()local vE=aq()local vF=vE and vE.HumanoidRootPart.Position local fv,vG for MG,dG in ipairs((c.plot or ak):GetDescendants())do
if dG:IsA("ProximityPrompt")and(na(dG.ActionText)or na(dG.ObjectText)or na(dG.Name))then local vH=pP(dG)local nc=(vH and vF)and(vH-vF).Magnitude or 1e9
if nc<=400 and(not fv or nc<vG)then fv,vG=dG,nc end end end c.sellSpot=fv c.noSellSpot=(fv==nil)return fv end
local function vI()local ih=ad()if not ih then c.holding=false return false end if aR(ih)then return false end
if q.isLimited(ih)then return false end local nd=am(T(ih))if FG()then c.sold,c.holding,c.sellFails=c.sold+1,false,0
c.carryBlind,c.attrStale=z()+2.5,0 D("SOLD "..nd)return true end local dH=FH()if dH then local vJ=ec(dH)if vJ then
cw(vJ,dH)local vK=ad()if vK and not aR(vK)then local FI,FJ=ev(dH,function()return ad()==nil end,function()return dH.Enabled end)
if FI then c.sold,c.holding,c.sellFails=c.sold+1,false,0 D(("SOLD %s at %s via %s"):format(nd,gn(dH),FJ))return true
end end end end c.sellFails=c.sellFails+1 D("could not sell "..nd.." ("..c.sellFails..")")return false end local FK={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function FL(dI)local ii=gn(dI):lower()for MH,FM in ipairs(FK)do if ii:find(FM,1,true)then return 0 end end
local bf,as=dI.Name:lower(),0 local function a2(FN,FO)return FN:find(FO,1,true)~=nil end if a2(bf,"collect")then as=as+60 end
if a2(bf,"cash")or a2(bf,"money")then as=as+45 end if a2(bf,"income")or a2(bf,"claim")then as=as+35 end if a2(bf,"coin")or a2(bf,"earn")or a2(bf,"green")then as=as+20 end
if bf=="pad"or bf=="touch"then as=as+25 end if as==0 and(a2(ii,"collect")or a2(ii,"cash")or a2(ii,"money"))then as=25 end
if as==0 then return 0 end local fw=dI.Color if fw.G>0.5 and fw.G>fw.R*1.4 and fw.G>fw.B*1.4 then as=as+15 end
if math.min(dI.Size.X,dI.Size.Y,dI.Size.Z)<2 then as=as+5 end return as end local function FP()if c.padPart and c.padPart.Parent then return c.padPart end
if not c.plot or z()-c.padSearchAt<20 then return nil end c.padSearchAt=z()local ij,fy,ne={},nil,29 for MI,ik in ipairs(c.plot:GetDescendants())do
if ik:IsA("BasePart")then local il=FL(ik)if il>0 then ij[#ij+1]={s=il,p=ik}if il>ne then fy,ne=ik,il end end end
end table.sort(ij,function(FQ,FR)return FQ.s>FR.s end)c.padCands,c.padPart=ij,fy if fy then D("collect pad: "..gn(fy).." (score "..ne..")")end
return fy end local nf="SAB_pad_v1.txt"local function FS(FV)if type(writefile)=="function"then pcall(writefile,nf,table.concat({FV:GetComponents()},","))end
end local function FW()if type(isfile)~="function"or type(readfile)~="function"then return nil end local FX,vL=pcall(function()if isfile(nf)then return readfile(nf)end end)
if not FX or type(vL)~="string"then return nil end local im={}for FY in vL:gmatch("[^,]+")do im[#im+1]=tonumber(FY)end
if#im==12 then return CFrame.new(unpack(im))end end local function FZ(ng,io,F0)local F1=di(ng)local nh=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
local a3=(nh and nh:IsA("BasePart"))and(nh.Position-io)or Vector3 .new(1,0,0)a3=Vector3 .new(a3 .X,0,a3 .Z)if a3 .Magnitude<0.05 then a3=Vector3 .new(1,0,0)end
a3=a3 .Unit for F2=0,7 do local ip=F2*math.pi/4 local F3=Vector3 .new(a3 .X*math.cos(ip)-a3 .Z*math.sin(ip),0,a3 .X*math.sin(ip)+a3 .Z*math.cos(ip))
local iq=io+F3*(F0+5)local ni=g2(iq.X,io.Y,iq.Z)if ni and math.abs(ni.Y-io.Y)<8 then aG(ng,Vector3 .new(iq.X,ni.Y+F1,iq.Z))
if kA(ng,0.7)then return true end end end return false end local function F4()c.lastCollect=z()local fz=aq()if not fz then return end
local vM,F5=fz.HumanoidRootPart,di(fz)local fA,vN,fB,nj=nil,4,nil,"?"local nk=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if c.manualPad and nk and nk:IsA("BasePart")then fA,nj=(nk.CFrame*c.manualPad).Position,"manual pad"else local bA=FP()
if bA then fA=Vector3 .new(bA.Position.X,bA.Position.Y+bA.Size.Y/2+F5,bA.Position.Z)vN,fB,nj=math.max(bA.Size.X,bA.Size.Z)/2,bA,bA.Name
end end if not fA then D("COLLECT: pad not found - stand on it and tap SET PAD")return end local nl=bn()aG(fz,fA)
if fB and type(firetouchinterest)=="function"then pcall(firetouchinterest,vM,fB,0)end ah(e.PadDwell)if fB and type(firetouchinterest)=="function"then pcall(firetouchinterest,vM,fB,1)end
ah(0.5)c.collected=c.collected+1 local nm=bn()D(("COLLECTED (%s) %s"):format(nj,(nl and nm and nm>nl)and("+$"..av(nm-nl))or"no cash change seen"))
FZ(fz,fA,vN)end q.disc,q.need,q.best,q.waxing,q.order,q.placedAt=nil,{},{},{},{},{}q.discAt,q.modAt,q.sentAt,q.msg,q.nNeed,q.nWax,q.fails=-100,-100,-100,"",0,0,0
function q.on()return e.AutoIndex or(e.Best or 0)>0 or e.BestCrate end q.limNames={pecanpie=true,turkey=true}
function q.isLimited(vO)if type(vO)~="string"then return false end local nn=T(vO)if q.limNames[nn]or ae.rar[nn]=="Limited"then return true end
pcall(q.mods)for F6,vP in pairs(q.si or{})do if type(vP)=="table"and vP.rarity=="Limited"and T(F6)==nn then return true end
end return false end function q.limitedHere()local no=e.MainAccount return type(no)~="string"or no==""or no:lower()==K.Name:lower()
end function q.mods()if q.si and z()-q.modAt<120 then return true end local np=ag:FindFirstChild("Modules")if not np then return false end
local function ir(F7)local vQ=np:FindFirstChild(F7)if not vQ then return nil end local F8,vR=pcall(require,vQ)
return(F8 and type(vR)=="table")and vR or nil end q.si,q.arm,q.ci=ir("SquishyInfo"),ir("AutoRollRules"),ir("CrateInfo")
q.modAt=z()pcall(function()for MJ,nq in ipairs(np:GetChildren())do if nq:IsA("ModuleScript")and nq.Name:match("^%u%a+Config$")then
local is=ir(nq.Name)for MK,nr in ipairs({"freeButter","paidButter"})do if is and type(is[nr])=="string"and is[nr]~=""then q.limNames[T(is[nr])]=true end
end end end end)if not q.si then return false end local ns={}if q.arm and type(q.arm.tierOf)=="table"then for nt in pairs(q.arm.tierOf)do
local it=q.si[nt]if type(it)=="table"and it.rarity~="Limited"and not it.incomeType and not it.hiddenAfter then ns[T(nt)]=nt end
end end q.roll=ns local iu={}for F9,F_ in pairs(ns)do local fC=q.si[F_]if type(fC)=="table"and type(fC.income)=="number"and not fC.incomeType then
iu[#iu+1]={k=F9,inc=fC.income,pr=tonumber(fC.price)or 0}end end table.sort(iu,function(nu,nv)if nu.inc~=nv.inc then return nu.inc>nv.inc end return nu.pr>nv.pr end)
q.order=iu local iv,nw,nx local Ga=(q.ci and type(q.ci.crates)=="table")and q.ci.crates or{}for Gb,ny in pairs(Ga)do
local nz=type(ny)=="table"and tonumber(ny.price)if nz and(not nw or nz>nw)then iv,nw,nx=Gb,nz,ny.title end end
q.bestCrate,q.bestCrateName=iv and N.key(iv),iv q.bestCrateTitle=nx and N.key(nx)or nil return true end function q.rank(Gc)
local Gd,Ge=pcall(function()return q.arm.rankOf(Gc)end)return(Gd and tonumber(Ge))or 0 end function q.loadDisc(vS)
if type(vS)~="table"then return end local vT={}for Gf,Gg in pairs(vS)do if Gg then vT[T(tostring(Gf))]=true end end
q.disc,q.discAt=vT,z()end function q.fetch()q.discAt=z()local vU=ag:FindFirstChild("Remotes")local vV=vU and vU:FindFirstChild("GetSquishiesDiscovered")
if not vV then return end local Gh,Gi=pcall(function()return vV:InvokeServer()end)if Gh then q.loadDisc(Gi)end
end function q.scanWax()local nA={}local vW=c.plot and c.plot:FindFirstChild("WaxStations")if vW then for ML,vX in ipairs(vW:GetChildren())do
local vY=vX:FindFirstChild("SquishyPlaceHolder")if vY and vX:GetAttribute("HasSquishy")then for MM,vZ in ipairs(vY:GetChildren())do if vZ:IsA("Model")then nA[T(vZ.Name)]=true end end
end end end for v0,Gj in pairs(q.placedAt)do if z()-Gj<20 then nA[v0]=true else q.placedAt[v0]=nil end end q.waxing=nA
end function q.compute()local v1,nB,nC={},0,0 if q.disc then for nD in pairs(q.roll or{})do if not q.disc[nD]then
if q.waxing[nD]then nC=nC+1 else v1[nD],nB=true,nB+1 end end end end q.need,q.nNeed,q.nWax=v1,nB,nC local v2,nE={},e.Best or 0
local nF=(nE==4)and q.stackMin or nil for Gk,v3 in ipairs(q.order)do if(nF and v3 .inc>nF)or(not nF and Gk<=(nE==4 and 1 or nE))then v2[v3 .k]=true end
end q.best=v2 end function q.readStack()q.stackAt=z()local v4=ag:FindFirstChild("Remotes")local v5=v4 and v4:FindFirstChild("EditStack")
if not v5 then return end local Gl,dJ=pcall(function()return v5:InvokeServer("State",nil)end)if not(Gl and type(dJ)=="table"and type(dJ.state)=="table"and type(dJ.state.entries)=="table")then return end
local iw for MN,v6 in ipairs(dJ.state.entries)do local fD=type(v6)=="table"and q.si and q.si[tostring(v6 .name)]
if type(fD)=="table"and type(fD.income)=="number"and not fD.incomeType and(not iw or fD.income<iw)then iw=fD.income end
end q.stackMin=iw q.stackFull=#dJ.state.entries>=(tonumber(dJ.state.capacity)or 100)end function q.want(nG)if(e.Best or 0)>0 and(next(q.best)or(e.Best==4 and q.stackMin))then
if q.best[nG]then return true end elseif e.Targets[nG]then return true end return e.AutoIndex==true and q.need[nG]==true
end function q.any()return next(e.Targets)~=nil or((e.Best or 0)>0 and next(q.best)~=nil)or(e.AutoIndex and next(q.need)~=nil)
or e.Best==4 end function q.placed(Gm)local fE=T(Gm)q.placedAt[fE],q.waxing[fE]=z(),true if q.need[fE]then q.need[fE],q.nNeed,q.nWax=nil,math.max(0,q.nNeed-1),q.nWax+1
D(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(am(fE)))if q.on()then task.spawn(pcall,q.sync,true)end
end end function q.rulesNow()local dK,fF={},{}for Gn,Go in pairs(q.roll or{})do if q.want(Gn)then dK[Go]=true end end
local Gp=type(getgenv)=="function"and getgenv()or _G local Gq=e.Campfire and next(dK)~=nil and Gp.SAB_CAMP_CRATES~=true and H.seat()~=nil
for v7,nH in pairs((not Gq and q.ci and type(q.ci.crates)=="table")and q.ci.crates or{})do if N.wanted(v7)or(type(nH)=="table"and type(nH.title)=="string"and N.wanted(nH.title))then fF[v7]=true end
end if not next(dK)and not next(fF)then return nil end if q.arm and type(q.arm.encode)=="function"then local Gr,v8=pcall(q.arm.encode,{rarities={},butters=dK,crates=fF,index=false})
if Gr and type(v8)=="string"then return v8 end end local function v9(Gs)local ix={}for Gt in pairs(Gs)do ix[#ix+1]=Gt end table.sort(ix)return table.concat(ix,",")end
local fG="adv:"if next(dK)then fG=fG..";butters:"..v9(dK)end if next(fF)then fG=fG..";crates:"..v9(fF)end return fG
end function q.canon(Gu)local iy={}for v_ in tostring(Gu or""):gmatch("[^;]+")do local nI,wa=v_:match("^(%a+):(.*)$")
if not nI then nI,wa="r",v_:gsub("^adv:","")end for Gv in wa:gmatch("[^,]+")do iy[#iy+1]=nI.."="..Gv end end table.sort(iy)
return table.concat(iy,"|")end function q.sync(Gw)if K:GetAttribute("AutoRoll")~=true then return end if z()<(q.pauseUntil or 0)then return end
local cV=q.rulesNow()if not cV or#cV>1900 then return end if q.canon(K:GetAttribute("AutoRollRules"))==q.canon(cV)then q.fails=0 return end
if not Gw and z()-q.sentAt<4 then return end local wb=ag:FindFirstChild("Remotes")local wc=wb and wb:FindFirstChild("AutoRollAction")
if not wc then return end q.fails=q.fails+1 if q.fails>4 then q.fails,q.pauseUntil=0,z()+300 D("the game did not take the Auto Roll choices - trying again in 5 min")
return end q.sentAt=z()E.replaying=true pcall(function()wc:FireServer("Rules",cV)end)E.replaying=false e.ARrules=cV
local iz,iA=0,0 for MO in(cV:match("butters:([^;]*)")or""):gmatch("[^,]+")do iz=iz+1 end for MP in(cV:match("crates:([^;]*)")or""):gmatch("[^,]+")do iA=iA+1 end
local wd=iz.."/"..iA if q.told~=wd then q.told=wd D(("auto roll now stops on %d butters and %d crates"):format(iz,iA))end
end function q.tick()if not q.mods()then q.msg="index: the game's butter list cannot be read"return end if z()-q.discAt>30 then q.fetch()end
q.scanWax()if e.Best==4 and z()-(q.stackAt or-100)>60 then q.readStack()end q.compute()if q.on()then q.sync(false)end
local aU={}if e.AutoIndex then aU[#aU+1]=not q.disc and"index: reading..."or(q.nNeed+q.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(q.nNeed,q.nWax))end if e.Best==4 then local fH=0 for MQ in pairs(q.best)do fH=fH+1 end
aU[#aU+1]=fH==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(fH,fH==1 and""or"s")
elseif(e.Best or 0)>0 and q.order[1]then aU[#aU+1]="best: "..am(q.order[1].k)end if e.BestCrate and q.bestCrateName then aU[#aU+1]="crate: "..q.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if P.got>0 then aU[#aU+1]="shower: "..P.got end q.msg=#aU>0 and table.concat(aU," | ")or"index / best: off"end
q.heard={}q.feed={}function q.feedAdd(Gx)q.feed[#q.feed+1]=os.date("%H:%M ")..Gx if#q.feed>40 then table.remove(q.feed,1)end
end function q.admin(we,aA,iB)if we~="Effect"then q.feedAdd(tostring(we)..(aA~=nil and(": "..tostring(aA):sub(1,80))or""))
return end if aA~="ShowerTaken"and aA~="GoalPoint"then q.feedAdd(tostring(aA))end if aA=="Shower"then P.add(iB)return end
if aA=="ShowerTaken"then P.gone(iB)return end if aA=="ShowerClear"then P.drops={}return end if aA=="WaxGlow"then
local nJ=type(iB)=="table"and tonumber(iB.SnapAt)if nJ then q.snapAt=nJ D(("ADMIN: every wax finishes in %ds%s"):format(math.floor(nJ-o.srv()),(e.SnapGlaze~=false and e.Teams and e.TeamGlaze~="")and" - glaze team on for it"or""))
end return end aA=tostring(aA)cs("Admin "..aA)if aA~="GoalPoint"and z()-(q.heard[aA]or-100)>30 then q.heard[aA]=z()
D("ADMIN: "..aA)end end P.drops,P.tried,P.got,P.miss={},{},0,0 function P.add(nK)if type(nK)~="table"or type(nK.Pieces)~="table"then return end
for MR,a4 in pairs(nK.Pieces)do if type(a4)=="table"and a4 .Id~=nil and a4 .Position~=nil then P.drops[a4 .Id]={id=a4 .Id,butter=tostring(a4 .Butter or"?"),rar=tostring(a4 .Rarity or"?"),star=a4 .Star==true,
pos=a4 .Position,opens=tonumber(a4 .OpensAt)or 0,ends=tonumber(a4 .ExpiresAt)or 0}end end end function P.gone(fI)
if type(fI)~="table"or fI.Id==nil then return end P.drops[fI.Id]=nil if tonumber(fI.UserId)==o.uid then P.mine=fI.Id end
end function P.pick()local nL=o.srv()local nM,wf for wg,cW in pairs(P.drops)do if nL>=cW.ends-0.3 then P.drops[wg]=nil
elseif nL>=cW.opens-0.2 and(P.tried[wg]or 0)<3 then local wh=(aR(cW.butter)and 1e6 or 0)+(cW.star and 1e5 or 0)+q.rank(cW.rar)*100-(cW.ends-nL)
if not nM or wh>wf then nM,wf=cW,wh end end end return nM end function P.due()return e.Shower and c.running and next(P.drops)~=nil and not ad()and P.pick()~=nil
end function P.grab()local aV,nN=P.pick(),aq()if not(aV and nN)then return end P.tried[aV.id]=(P.tried[aV.id]or 0)+1
if d.hold then pcall(d.unpin,true)end aG(nN,aV.pos+Vector3 .new(0,di(nN)+0.5,0))ao(function()return P.mine==aV.id or ad()~=nil or not P.drops[aV.id]end,1.5)
if P.mine==aV.id or ad()then P.got,P.drops[aV.id]=P.got+1,nil D(("GRABBED %s [%s]%s from the admin shower"):format(am(T(aV.butter)),aV.rar,aV.star and" (star)"or""))
elseif not P.drops[aV.id]then P.miss=P.miss+1 end end local fJ local function wi()if c.capHit then if e.AutoStart and z()-(c.capAt or 0)>300 then
c.capHit,c.placeFails=false,0 D("trying again after being stopped for 5 minutes")fJ(true,true)else return nil,c.capMsg,"bad"
end end if c.busy then return nil,c.busyText,"ok"end if not aq()then return nil,"waiting for character","wait"end
if not c.plot or not c.plot.Parent then c.plot,c.padPart,c.sellSpot=bI(),nil,nil if not c.plot then return nil,"own plot not found yet","wait"end
end if not q.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local nO,wj=gp()
local cX=ad()if cX then local b4=am(T(cX))if q.isLimited(cX)and not q.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(b4,e.MainAccount),"wait"
end if not aR(cX)and not q.isLimited(cX)then local nP=(ab.gift and T(ab.gift)==T(cX)and z()-ab.giftAt<600)and"gift"or"not ticked"
if not e.SellJunk then return nil,("holding %s (%s) - selling is off"):format(b4,nP),"bad"end if c.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(b4,nP),"bad"end return"sell",("selling %s (%s)"):format(b4,nP),"warn"
end if e.NoWax and not(type(e.WaxOk)=="table"and e.WaxOk[T(cX)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(b4),"wait"end
if nO<1 then return nil,("holding %s - 0 free stations"):format(b4),"wait"end if A.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(b4),"wait"end
return"place",("waxing %s (%d free)"):format(b4,nO),"ok"end c.holding=false if e.Crates and not j.waiting and z()-(j.scanAt or 0)>1 and z()>(j.quietUntil or 0)then
j.scanAt=z()local nQ=c.plot:FindFirstChild("CrateStand")if nQ then for MS,fK in ipairs(nQ:GetDescendants())do
if fK:IsA("ProximityPrompt")and fK.Enabled and kR(fK)then local bB=fK.ObjectText if bB==""then bB=db(nQ,"TitleLabel")or""end
if bB~=""and N.wanted(bB)then local Gy=gl(bB):gsub("crate$","")local wk for wl in pairs(ae.members)do if gl(wl)==Gy then wk=wl end end
j.waiting,j.at,j.title,j.prompt=true,z(),bB,fK j.data={name=(bB:gsub("%s","")),rarity=wk,title=bB}D(bB.." found waiting on your stand")
end break end end end end local wm=N.wanted(j.data and j.data.name)or N.wanted(j.title)if e.Crates and(j.on or j.waiting)and wm then
local a5=j.title if z()<(j.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(a5),"bad"
end if j.on then if c.crateFails>=3 then j.ignoreUntil,c.crateFails=z()+120,0 D("could not press the "..a5 .." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(a5),"bad"end if z()-j.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(a5),"bad"
end if j.byYou and z()-j.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
a5,math.ceil(60-(z()-j.openedAt))),"idle"end return"cratesmart",("opening %s"):format(a5),"ok"end if j.at and z()-j.at>j.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(a5,math.floor(j.GIVEUP/60)),"bad"
end if j.summonFails>=3 then if z()-j.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(a5,
math.ceil(45-(z()-j.lastFail))),"bad"end j.summonFails,j.nearFails,j.prompt=0,0,nil D("trying the "..a5 .." again")
end if z()-j.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(a5),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(a5,(j.learned and j.learned.mode~="window")and" directly"or""),"ok"
end if(j.on or j.waiting)and not wm then local wn=j.title..tostring(j.rolledAt)if j.told~=wn then j.told=wn D(j.title.." is not ticked - leaving it to the game")
end end if j.rolled and not j.waiting and z()-j.rolledAt<6 and N.wanted(j.rolled)then return nil,j.rolled.." rolled - waiting for it to land","wait"
end if nO<1 then c.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(wj,wj),"wait"
end local nR=p3()if not nR then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local dL=bK()
if dL and rr(dL.name)then c.matchSince=nil if not e.Crates then return nil,("%s on the pad - crate opening is off"):format(dL.name),"idle"end
if z()-j.lastFail<8 then return nil,("%s on the pad - could not open it"):format(dL.name),"bad"end if not rK()then return nil,("%s rolled - waiting for it to land on the stand"):format(dL.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(dL.name),"ok"end local b5=ky()if b5 .state~="match"then
c.matchSince=nil if b5 .state=="skip"and not nR.Enabled then return nil,b5 .text.." (sold out)","idle"end return nil,b5 .text,b5 .level
end if not nR.Enabled then c.matchSince=nil return nil,"target on pad but Buy is off","wait"end local dM=z()if dM<c.noCashUntil then
local wo,Gz=cr()if wo then return nil,("cash short: have $%s, price ~$%s"):format(av(wo),av(Gz)),"bad"end return nil,(cr()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
av(bn()),math.ceil(c.noCashUntil-dM)),cr()and"bad"or"wait"end if dM-c.lastBuyAt<e.BuyGap then return nil,"cooldown after last buy","wait"end
do local wp,wq=cr()if wp then c.noCashUntil=dM+8 return nil,("cash short: have $%s, price %s - not buying"):format(av(wp),wq==math.huge and"unreadable"or("~$"..av(wq))),"bad"
end end c.matchSince=c.matchSince or dM local wr=dM-c.matchSince if wr<e.Confirm then return nil,("confirming %s (%.2fs)"):format(b5 .shown,wr),"ok"end
return"buy",("buying %s via %s"):format(b5 .shown,b5 .src),"ok"end d.DEPTH=11 function d.pinTick()local ws=d.hold
if not ws then return end local nS=K.Character local nT=nS and nS:FindFirstChild("HumanoidRootPart")if not nT then return end
nT.CFrame=ws nT.AssemblyLinearVelocity=Vector3 .new(0,0,0)for MT,iC in ipairs(nS:GetChildren())do if iC:IsA("BasePart")and iC.CanCollide then d.noclip[iC]=true iC.CanCollide=false end
end end d.noclip=setmetatable({},{__mode="k"})function d.pin(GA,wt)d.hold=GA if wt then d.surface=wt end end function d.unpin(GB)
if not d.hold then return end d.hold=nil for wu in pairs(d.noclip)do pcall(function()if wu.Parent then wu.CanCollide=true end end)end
d.noclip=setmetatable({},{__mode="k"})local wv=aq()if wv and d.surface and not GB then aG(wv,d.surface.Position,d.surface.Position+d.surface.LookVector)
ah(0.1)end end function d.home()local bC,ww=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder"),aq()
if not(bC and bC:IsA("BasePart")and ww)then return nil end local wx=pS()or bC.Position local iD=Vector3 .new(wx.X-bC.Position.X,0,wx.Z-bC.Position.Z)
iD=iD.Magnitude>0.1 and iD.Unit or Vector3 .new(0,0,1)local iE=bC.Position+iD*6 local wy=g2(iE.X,bC.Position.Y,iE.Z,{bC})
return CFrame.new(iE.X,(wy and wy.Y or bC.Position.Y)+di(ww),iE.Z)end function d.ground(GC,wz,GD)local nU,nV={K.Character},nil
for MU=1,12 do local nW=RaycastParams.new()nW.FilterType=Enum.RaycastFilterType.Exclude nW.FilterDescendantsInstances=nU
local iF=ak:Raycast(Vector3 .new(GC,wz,GD),Vector3 .new(0,-2000,0),nW)if not iF then break end nV,wz=iF,iF.Position.Y-0.05
nU[#nU+1]=iF.Instance end return nV and nV.Position.Y end function d.parkHome()local nX=d.home()if not nX then return false end
local dN=nX.Position local GE=d.ground(dN.X,dN.Y+300,dN.Z)or(dN.Y-3)d.pin(CFrame.new(dN.X,GE-8,dN.Z),nX)return true
end d.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function d.ghostMode()return e.Ghost and 2 or(e.GhostHelps and 1 or 0)end
function d.setGhost(iG)e.Ghost,e.GhostHelps=iG==2,iG==1 if iG<2 then task.spawn(function()while c.busy do ah(0.1)end
if d.ghostMode()<2 and d.hold and not F.home then pcall(d.unpin)end end)end d.paintGhost()D("ghost: "..d.GHOST[iG][1]:sub(8):lower())
end function d.cycleGhost()d.setGhost((d.ghostMode()+1)%3)end function d.parkTick()if not(e.Ghost and c.running)or d.hold or c.busy then return end
local GF=aq()if not GF or H.seat()then return end d.parkHome()end H.n,H.fails,H.nextAt,H.msg,H.lost=0,0,0,"no campfire right now",0
function H.uid()local GG,GH=pcall(function()return K.UserId end)return GG and GH or 0 end function H.seat()local wA=ak:FindFirstChild("NightSeats")
if wA then for MV,nY in ipairs(wA:GetChildren())do if nY.Name=="LogSeat"and nY:GetAttribute("Occupant")==H.uid()then return nY end
end end local wB=K.Character local wC=wB and wB:FindFirstChildOfClass("Humanoid")local nZ=wC and wC.SeatPart return(nZ and nZ.Name=="LogSeat")and nZ or nil
end function H.logs()local wD=ak:FindFirstChild("NightSeats")local n0,n1={},{}for MW,cY in ipairs(wD and wD:GetChildren()or{})do
local n2=cY.Name=="LogSeat"and cY:FindFirstChildOfClass("ProximityPrompt")if n2 then n0[#n0+1]=cY local n3=cY:GetAttribute("Occupant")
local GI=(n3~=nil and n3~=0 and n3~="")or(cY:IsA("Seat")and cY.Occupant~=nil)if not GI and n2 .Enabled then n1[#n1+1]={st=cY,p=n2}end
end end return n0,n1 end function H.due()if not(e.Campfire and c.running)or z()<H.nextAt then return false end
local GJ=ak:FindFirstChild("NightSeats")if not GJ then if H.wasOn then H.wasOn,H.fails,H.lost=false,0,0 end H.msg="no campfire now (weather events)"
return false end H.wasOn=true if H.seat()then H.sitAt=H.sitAt or z()H.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(K:GetAttribute("CampfireBoost")or"?"))
return false end if H.sitAt then H.lost,H.sitAt=H.lost+1,nil if H.lost>=4 then H.nextAt,H.msg=z()+600,"kept losing the seat - leaving the campfire for 10 min"
D(H.msg)return false end end return true end function H.sit()local GK,fL=ak:FindFirstChild("NightSeats"),aq()
if not GK or not fL then return end local iH,fM=H.logs()if#iH==0 then local GL=ak:FindFirstChild("NightCampfire")
local GM,n4=pcall(function()return GL:GetPivot().Position end)if not GM then H.nextAt,H.msg=z()+10,"the campfire is not loaded yet"return end
d.unpin(true)pcall(function()K:RequestStreamAroundAsync(n4,3)end)aG(fL,n4+Vector3 .new(0,3,9),n4)ao(function()iH,fM=H.logs()return#iH>0 end,6)
if#iH==0 then H.nextAt,H.msg=z()+15,"the campfire's logs did not load - trying again soon"return end end local wE=fL.HumanoidRootPart.Position
if#fM==0 then H.nextAt,H.msg=z()+10,"the campfire is full - waiting for a log"return end table.sort(fM,function(GN,GO)return(GN.st.Position-wE).Magnitude<(GO.st.Position-wE).Magnitude end)
local n5,GP=fM[1].st,fM[1].p d.unpin(true)local dO=n5:IsA("BasePart")and n5 .CFrame or CFrame.new(n5:GetPivot().Position)
aG(fL,dO.Position+dO.LookVector*2+Vector3 .new(0,2.5,0),dO.Position)ah(0.25)local GQ=ev(GP,function()return H.seat()~=nil end)
if not GQ then aG(fL,dO.Position+Vector3 .new(0,2,0),dO.Position+dO.LookVector)ao(function()return H.seat()~=nil end,1.5)
end if H.seat()then H.n,H.fails,H.sitAt=H.n+1,0,z()D(("SAT at the campfire (+%s%% cash)"):format(tostring(K:GetAttribute("CampfireBoost")or"?")))
else H.fails=H.fails+1 H.nextAt=z()+(H.fails>=3 and 60 or 5)H.msg="could not sit at the campfire"..(H.fails>=3 and" - trying again in a minute"or"")
if H.fails<=3 then D(H.msg)end end end J.msg,J.nextAt,J.at,J.pulls,J.claims,J.pullLeft,J.collectLeft,J.events="",0,0,0,0,0,0,{}
function J.refresh()J.at=z()local n6=ag:FindFirstChild("Remotes")if not n6 then return end local fN,n7,dP=0,0,{}
local wF,dQ=pcall(function()return n6 .ClanRequest:InvokeServer("state")end)if wF and type(dQ)=="table"and type(dQ.data)=="table"then dQ=dQ.data end
local wG=wF and type(dQ)=="table"and dQ.tasks for MX,b6 in ipairs(wG and wG.list or{})do if not b6 .done and b6 .kind=="pull"then fN=math.max(fN,(b6 .goal or 0)-(b6 .progress or 0))end
if not b6 .done then dP[#dP+1]=("%s %d/%d"):format(tostring(b6 .text),b6 .progress or 0,b6 .goal or 0)end end
J.events={}for MY,dR in ipairs(n6:GetChildren())do if dR:IsA("RemoteFunction")and dR.Name:match("^%u%a+Action$")and dR.Name~="CrateAction"and dR.Name~="AutoRollAction"then
local GR,fO=pcall(function()return dR:InvokeServer("state")end)if GR and type(fO)=="table"and fO.live==true and type(fO.quests)=="table"then
J.events[#J.events+1]={r=dR,st=fO}for MZ,aW in ipairs(fO.quests)do if not aW.done and aW.kind=="pull"then fN=math.max(fN,(aW.goal or 0)-(aW.progress or 0))end
if not aW.done and aW.kind=="collect"then n7=math.max(n7,(aW.goal or 0)-(aW.progress or 0))end if not aW.done then dP[#dP+1]=("%s %d/%d"):format(tostring(aW.text),aW.progress or 0,aW.goal or 0)end
end end end end J.pullLeft,J.collectLeft=fN,n7 J.msg=#dP>0 and("open: "..table.concat(dP,", "))or"all quests done for today"
end function J.claim()for M0,fP in ipairs(J.events)do local wH=fP.r.Name:gsub("Action$","")for M1,dS in ipairs(fP.st.quests)do
if dS.done and not dS.claimed then local GS,wI=pcall(function()return fP.r:InvokeServer("claimQuest",dS.id)end)
if GS and not(type(wI)=="table"and wI.ok==false)then J.claims=J.claims+1 D(("CLAIMED %s quest: %s (+%s)"):format(wH,tostring(dS.text),tostring(dS.points or dS.treats or"?")))
end ah(0.4)end end if fP.st.bonusReady==true then local GT=pcall(function()return fP.r:InvokeServer("claimBonus")end)
if GT then D(("CLAIMED %s daily quest bonus"):format(wH))end ah(0.4)end end end function J.tick()if not(e.Quests and c.running)then
if J.arPaused then J.resume("quests switched off")end return end if z()-J.at<(J.pullLeft>0 and 20 or 90)then return end
J.refresh()pcall(J.claim)if J.pullLeft<=0 and J.arPaused then J.resume("lever quests done")end end function J.pullDue()
return e.Quests and c.running and J.pullLeft>0 and z()>=J.nextAt and not E.busy end function J.lever()local wJ=c.plot and c.plot:FindFirstChild("Lever")
local n8=wJ and wJ:FindFirstChild("Wheel")return n8 and n8:FindFirstChildWhichIsA("ProximityPrompt"),n8 end function J.resume(GU)
J.arPaused=false if J.arWas then J.arWas=false e.AutoRoll=true task.spawn(E.apply,GU)end end function J.pull()
local fQ,n9=J.lever()if not fQ or not n9 or not n9:IsA("BasePart")then J.nextAt,J.msg=z()+300,"your lever was not found"return end
if not J.arPaused then J.arPaused=true J.arWas=e.AutoRoll if e.AutoRoll then e.AutoRoll=false E.apply("pulling the lever for a quest",true)
if E.isOn()then J.nextAt=z()+30 return end end D(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(J.pullLeft))
end if not fQ.Enabled then J.nextAt=z()+1 return end cw(n9,fQ)J.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,fQ))then rd(fQ)end
J.pulls=J.pulls+1 J.pullLeft=J.pullLeft-1 ah(0.6)if J.asked then J.nextAt=z()+600 D(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(J.asked)))
J.resume("a butter the game wants kept is on the pad")return end J.nextAt=z()+2.5 if J.pullLeft<=0 then J.at=0 end
end F.skip,F.skipN,F.n,F.calls,F.fails,F.nextAt,F.msg,F.tries={},0,0,0,0,0,"off",{}function F.can(b7,GV)local n_=b7:GetAttribute("PourOwner")
if type(n_)~="number"or n_==o.uid or not b7:GetAttribute("HasSquishy")then return false end if b7:GetAttribute("PourLong")~=true or b7:GetAttribute("PourFull")==true then return false end
local oa=b7:GetAttribute("PourId")if oa==nil or F.skip[oa]then return false end local wK,ob,GW=b7:GetAttribute("Helpers"),0,tostring(o.uid)
if type(wK)=="string"then for GX in wK:gmatch("[^,%s]+")do ob=ob+1 if GX==GW then return false end end end if ob>=6 then return false end
local iI=A.left(b7)if not iI then local wL=tonumber(b7:GetAttribute("PourEnd"))iI=wL and(wL-GV)end if not iI or iI<=75 then return false end
local oc=game:GetService("Players"):GetPlayerByUserId(n_)if not oc or oc:GetAttribute("WaxHelpOff")==true then return false end
return true,oc,oa end function F.list()local od,GY={},o.srv()local wM=ak:FindFirstChild("Plots")for M2,wN in ipairs(wM and wM:GetChildren()or{})do
local wO=wN~=c.plot and wN:FindFirstChild("WaxStations")for M3,oe in ipairs(wO and wO:GetChildren()or{})do local GZ,G0,G1=F.can(oe,GY)
local of=GZ and oe:FindFirstChild("SquishyPlaceHolder")if of and of:IsA("BasePart")then od[#od+1]={st=oe,p=G0,id=G1,part=of}end
end end return od end function F.due()local wP=(e.MemLimit or 0)>0 and math.floor(e.MemLimit*0.72)or 900 if e.Help and c.running and z()>=F.nextAt and(d.mem or 0)>wP then
F.nextAt,F.msg=z()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(d.mem,wP)return false
end return e.Help and c.running and z()>=F.nextAt end function F.skipIt(wQ,wR)F.skip[wQ],F.skipN=wR,F.skipN+1
if F.skipN>600 then F.skip,F.skipN,F.tries={[wQ]=wR},1,{}end end function F.goHome()local iJ,b8=aq(),F.home F.home=nil
if not(iJ and b8)then return end if e.Ghost and not H.seat()then d.unpin(true)if not d.parkHome()then pcall(aG,iJ,b8 .Position,b8 .Position+b8 .LookVector)end
elseif d.hold or(iJ.HumanoidRootPart.Position-b8 .Position).Magnitude>20 then d.unpin(true)pcall(aG,iJ,b8 .Position,b8 .Position+b8 .LookVector)
end end function F.step()local og,fR=F.list(),aq()if#og==0 or not fR then F.nextAt=z()+15 F.msg=("helped %d waxes here%s | none to help right now"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")
F.goHome()return end local wS=fR.HumanoidRootPart local wT=wS.Position table.sort(og,function(G2,G3)return(G2 .part.Position-wT).Magnitude<(G3 .part.Position-wT).Magnitude end)
local a6=og[1]F.home=F.home or(d.hold and d.surface)or wS.CFrame local b9=a6 .part local fS=(b9 .Position+a6 .st:GetPivot().Position)/2
local iK=F.tries[a6 .id]or 0 if(e.Ghost or e.GhostHelps)and iK==0 and not H.seat()then d.pin(b9 .CFrame,F.home)
else d.unpin(true)local oh=iK==0 and g2(fS.X,b9 .Position.Y,fS.Z,{b9})if oh and math.abs(oh.Y-b9 .Position.Y)<8 then
aG(fR,Vector3 .new(fS.X,oh.Y+di(fR),fS.Z),b9 .Position)else aG(fR,b9 .Position+Vector3 .new(0,b9 .Size.Y/2+3,0),fS)
end end ah(0.3)local fT=ag:FindFirstChild("Remotes")fT=fT and fT:FindFirstChild("ClanRequest")if not fT then F.nextAt,F.msg=z()+60,"the game's help remote is missing"return end
local iL,bD=pcall(function()return fT:InvokeServer("help",a6 .st:GetAttribute("PourOwner"),tonumber(a6 .st.Name))end)
if iL and type(bD)=="table"and bD.ok then F.n,F.fails=F.n+1,0 F.skipIt(a6 .id,"helped")D(("HELPED %s's wax (station %s)"):format(a6 .p.DisplayName,a6 .st.Name))
F.msg=("helped %d waxes here%s"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")elseif iL and type(bD)=="table"and tostring(bD.reason or""):lower():find("walk up",1,true)and iK<2 then
F.tries[a6 .id]=iK+1 F.nextAt=z()+0.3 elseif iL and type(bD)=="table"and tostring(bD.reason or""):lower():find("moment",1,true)then
F.waits=(F.waits or 0)+1 F.nextAt=z()+1.6 else local wU=(iL and type(bD)=="table"and tostring(bD.reason or"refused"))or("error: "..tostring(bD))
F.skipIt(a6 .id,wU)F.fails=F.fails+1 if F.fails<=3 then D(("help refused for %s's wax: %s"):format(a6 .p.DisplayName,wU))end
if F.fails>=5 then F.fails,F.nextAt,F.msg=0,z()+60,"the server keeps refusing helps - trying again in a minute"
F.goHome()end end F.nextAt=math.max(F.nextAt,z()+1.2)end function F.onCall(bE)if not e.HelpGuild or type(bE)~="table"or bE.p~="help"or bE.mine or bE.u==o.uid or not bE.u then return end
task.delay(1+math.random()*2,function()if not(c.alive and e.HelpGuild)then return end local fU=ag:FindFirstChild("Remotes")
fU=fU and fU:FindFirstChild("ClanRequest")if not fU then return end local wV,fV=pcall(function()return fU:InvokeServer("callHelp",bE.u)end)
local wW=tostring(bE.n or bE.un or bE.u)if wV and type(fV)=="table"and fV.ok then F.calls=F.calls+1 D(("HELPED guildmate %s's wax from here (their call)"):format(wW))
else D(("guild call from %s: %s"):format(wW,(wV and type(fV)=="table"and tostring(fV.reason or"refused"))or tostring(fV)))
end end)end local function au(G4,wX,...)if c.busy then return end c.busy,c.busyText=true,G4 if d.hold and wX~=F.step then pcall(d.unpin)end
local G5=c.gen local G6,wY=pcall(wX,...)if c.gen~=G5 then return end c.busy,c.busyText=false,""if not G6 and wY~=jK then D("ERR "..tostring(wY))end
end local function G7()if e.Campfire and H.seat()then if j.at and H.tickAt then j.at=j.at+(z()-H.tickAt)end H.tickAt=z()
H.due()c.reason,c.level=H.msg,"ok"return end H.tickAt=nil local aX,G8,G9=wi()c.reason,c.level=G8,G9 if aX=="place"then au("waxing...",A.place)
elseif aX=="crate"then au("opening crate...",eG,true)elseif aX=="cratesmart"then au("opening crate...",j.smart)
elseif aX=="cratewin"then au("opening the crate window...",kT)elseif aX=="nocrate"then au("discarding crate...",eG,false)
elseif aX=="cratedrop"then au("discarding a crate that would not open...",j.drop)elseif aX=="sell"then au("selling...",vI)
elseif aX=="buy"then au("buying...",rh,false)elseif not aX and not c.matchSince and P.due()then au("grabbing a butter from the admin shower...",P.grab)
elseif not aX and not c.matchSince and H.due()then au("sitting at the campfire...",H.sit)elseif not aX and not c.matchSince and J.pullDue()and not ad()and not(bK()and aR(bK().name))then
au("pulling the lever for a quest...",J.pull)elseif e.Collect and not c.matchSince and z()-c.lastCollect>=(J.collectLeft>0 and e.Quests and math.min(e.Every,15)or e.Every)then
au("collecting money...",F4)elseif not aX and not c.matchSince and F.due()then au("helping a wax...",F.step)elseif F.home and not e.Help then
au("coming back...",F.goHome)elseif not c.busy then d.parkTick()end end function fJ(iM,G_)if iM==c.running then return end
c.running=iM if not G_ then e.AutoStart=iM end if iM then c.capHit,c.placeFails,c.cashFails,c.sellFails,c.crateFails=false,0,0,0,0
j.lastFail,j.summonFails,j.ignoreUntil=0,0,0 c.noCashUntil,c.matchSince=0,nil c.lastCollect=z()c.plot=bI()or c.plot
D("START")else c.reason="stopped"D("STOP")end end do local bh=el(ar.auto)if bh==nil then bh=el(ar.autoOld)end
if type(bh)=="string"then bh=bh:gsub("%s+$","")if bh~=""then c.autoload=bh local Ha=kr(bh)D(Ha and("loaded config "..bh)or("config "..bh.." could not be loaded"))
end end end local l={bg=Color3 .fromRGB(12,13,18),panel=Color3 .fromRGB(19,21,28),panel2=Color3 .fromRGB(36,39,51),
raise=Color3 .fromRGB(26,29,38),lit=Color3 .fromRGB(42,36,24),line=Color3 .fromRGB(44,48,62),text=Color3 .fromRGB(240,242,248),dim=Color3 .fromRGB(140,147,166),faint=Color3 .fromRGB(86,92,110),
accent=Color3 .fromRGB(255,193,77),accent2=Color3 .fromRGB(255,128,60),ink=Color3 .fromRGB(30,21,6),good=Color3 .fromRGB(56,214,136),warn=Color3 .fromRGB(255,178,74),bad=Color3 .fromRGB(255,94,110),
info=Color3 .fromRGB(112,152,255),white=Color3 .fromRGB(255,255,255),}local Hb={ok=l.good,wait=l.warn,warn=l.warn,bad=l.bad,idle=l.dim}
local oi={Common=Color3 .fromRGB(176,182,194),Rare=Color3 .fromRGB(86,156,255),Epic=Color3 .fromRGB(182,104,255),
Legendary=Color3 .fromRGB(255,200,64),Mythic=Color3 .fromRGB(255,84,150),Celestial=Color3 .fromRGB(128,158,255),
Divine=Color3 .fromRGB(255,140,64),Dream=Color3 .fromRGB(232,208,128),["Sugar Rush"]=Color3 .fromRGB(255,118,216),
Picnic=Color3 .fromRGB(255,108,96),Dotonbori=Color3 .fromRGB(80,226,255),Limited=Color3 .fromRGB(255,84,96),}
local af={x=Enum.Font.GothamBlack,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
pcall(function()local wZ,w0,w1,w2=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if wZ and w0 and w1 and w2 then af.x,af.b,af.m,af.r=wZ,w0,w1,w2 end end)pcall(function()local w3=Enum.Font.RobotoMono if w3 then af.mono=w3 end end)
local function L(Hc,Hd,He)local Hf,oj=pcall(Instance.new,Hc)if not Hf then c.uiErrs=c.uiErrs+1 return nil end
for Hg,Hh in pairs(Hd)do if not pcall(function()oj[Hg]=Hh end)then c.uiErrs=c.uiErrs+1 end end oj.Parent=He return oj
end local function aa(Hi,Hj)L("UICorner",{CornerRadius=UDim.new(0,Hj or 8)},Hi)end local a={shown=setmetatable({},{__mode="k"}),lit=setmetatable({},{__mode="k"}),
sw=setmetatable({},{__mode="k"}),ord=setmetatable({},{__mode="k"}),tabsAll={}}function a.put(iN,ol)if iN and a.shown[iN]~=ol then a.shown[iN]=ol iN.Text=ol end
end function a.stroke(Hk,Hl,Hm)return L("UIStroke",{Color=Hl or l.line,Thickness=1,Transparency=Hm or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},Hk)
end function a.grad(Hn,Ho,Hp,Hq)local Hr,w4=pcall(function()return ColorSequence.new(Ho,Hp)end)if Hr and w4 then return L("UIGradient",{Color=w4,Rotation=Hq or 0},Hn)end
end function a.pad(Hs,w5,w6,Ht,Hu)L("UIPadding",{PaddingLeft=UDim.new(0,w5 or 0),PaddingTop=UDim.new(0,w6 or 0),
PaddingRight=UDim.new(0,Ht or w5 or 0),PaddingBottom=UDim.new(0,Hu or w6 or 0)},Hs)end function a.list(Hv,Hw,Hx)
return L("UIListLayout",{Padding=UDim.new(0,Hw or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Hx and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical},Hv)
end function a.ink(om)local Hy,Hz=pcall(function()return 0.299*om.R+0.587*om.G+0.114*om.B end)return(Hy and Hz>0.55)and l.ink or l.text
end function a.nextIn(w7)local w8=(a.ord[w7]or 0)+1 a.ord[w7]=w8 return w8 end local oo=K:FindFirstChildOfClass("PlayerGui")or K:WaitForChild("PlayerGui")
local w9=oo:FindFirstChild("SABFarmGui")if w9 then w9:Destroy()end local op=L("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},oo)local V={w=340,h=300,head=38,status=30,rail=44}pcall(function()
local iO=ak.CurrentCamera.ViewportSize if iO.X>100 and iO.Y>100 then V.w=math.clamp(math.floor(iO.X*0.48),320,400)
V.h=math.clamp(math.floor(iO.Y*0.86),250,360)end end)a.root=L("Frame",{Name="Root",Size=UDim2 .new(0,V.w,0,V.h),
Position=UDim2 .new(0,c.winPos and c.winPos[1]or 10,0,c.winPos and c.winPos[2]or 44),BackgroundColor3=l.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true},op)
aa(a.root,14)a.stroke(a.root,l.line,0)a.grad(a.root,l.white,Color3 .fromRGB(205,208,222),90)local w_=UDim2 .new(1,0,1,0)
local function M4(xa,xb)return UDim2 .new(xa,0,0,0),UDim2 .new(xb,(xa+xb>0.99)and 0 or-4,1,0)end local function aj(HA,HB,fW,HC,HD,HE)
local oq=L("TextButton",{Text=HB,Position=HD,Size=HE,BackgroundColor3=fW,BorderSizePixel=0,Font=af.b,TextSize=HC,TextColor3=a.ink(fW),AutoButtonColor=true},HA)
aa(oq,8)if fW==l.panel2 or fW==l.raise or fW==l.panel then a.stroke(oq,l.line,0.4)end return oq end local function iP(HF,HG,HH,HI,HJ)
local iQ=L("TextBox",{Text=HG,PlaceholderText=HH,Position=HI,Size=HJ,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.m,TextSize=12,TextColor3=l.text,PlaceholderColor3=l.faint,
ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},HF)aa(iQ,8)a.stroke(iQ,l.line,0)a.pad(iQ,9,0,6,0)
return iQ end local iR=ak.CurrentCamera local function HK()local HL,iS=pcall(function()return iR and iR.ViewportSize end)
if HL and iS and iS.X>50 and iS.Y>50 then return iS end end local function b_(fX)local ot=HK()if not(ot and fX and fX.Parent)then return end
local HM=pcall(function()local iT,xc=fX.AbsolutePosition,fX.AbsoluteSize local ou=70 local xd=math.clamp(iT.X,ou-xc.X,ot.X-ou)
local xe=math.clamp(iT.Y,0,ot.Y-math.min(xc.Y,ou))if math.abs(xd-iT.X)>0.5 or math.abs(xe-iT.Y)>0.5 then fX.Position=UDim2 .new(0,math.floor(xd),0,math.floor(xe))
end end)return HM end local function iU(HN)local HO,ov=pcall(function()return HN.AbsolutePosition end)if HO and ov then return{math.floor(ov.X),math.floor(ov.Y)}end
end local dT={}c.dragMoved={}local function xf(fY,xg,ow)W(fY.InputBegan:Connect(function(dU)if dU.UserInputType~=Enum.UserInputType.MouseButton1 and dU.UserInputType~=Enum.UserInputType.Touch then return end
local ox={start=dU.Position,from=xg.Position,moved=0,target=xg,input=dU,onDrop=ow}dT[fY],c.dragMoved[fY]=ox,0
local oy oy=dU.Changed:Connect(function()if dU.UserInputState==Enum.UserInputState.End and dT[fY]==ox then dT[fY]=nil
if oy then oy:Disconnect()end if ow then ow(ox.moved)end end end)end))end W(pC.InputChanged:Connect(function(iV)
if iV.UserInputType~=Enum.UserInputType.MouseMovement and iV.UserInputType~=Enum.UserInputType.Touch then return end
for HP,bi in pairs(dT)do local oz=bi.target if oz and oz.Parent then local xh,xi=iV.Position.X-bi.start.X,iV.Position.Y-bi.start.Y
bi.moved=math.max(bi.moved,math.abs(xh)+math.abs(xi))c.dragMoved[HP]=bi.moved oz.Position=UDim2 .new(bi.from.X.Scale,bi.from.X.Offset+xh,bi.from.Y.Scale,bi.from.Y.Offset+xi)
end end end))W(pC.InputEnded:Connect(function(iW)if iW.UserInputType~=Enum.UserInputType.MouseButton1 and iW.UserInputType~=Enum.UserInputType.Touch then return end
for HQ,iX in pairs(dT)do if iX.input==iW or iW.UserInputType==Enum.UserInputType.MouseButton1 then dT[HQ]=nil
if iX.onDrop then iX.onDrop(iX.moved)end end end end))local function Q(HR,HT,HU,HV,HW,HY,HZ)return L("TextLabel",{Text=HT,Position=HY or UDim2 .new(0,0,0,0),Size=HZ or w_,BackgroundTransparency=1,
Font=HW and af.b or af.m,TextSize=HU,TextColor3=HV,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true},HR)
end function a.row(xj,H0)return L("Frame",{Size=UDim2 .new(1,0,0,H0),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=a.nextIn(xj)},xj)end function a.card(xk,xl,xm)local dV=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(xk)},xk)aa(dV,11)a.stroke(dV,l.line,0.25)a.list(dV,5)a.pad(dV,8,8,8,9)
if xl then local oA=a.row(dV,14)L("Frame",{Size=UDim2 .new(0,3,0,10),Position=UDim2 .new(0,0,0.5,-5),BackgroundColor3=l.accent,
BorderSizePixel=0},oA)Q(oA,xl:upper(),9,l.dim,true,UDim2 .new(0,8,0,0),UDim2 .new(1,-8,1,0))if xm then local H1=Q(oA,xm,9,l.faint,false,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0))
H1 .TextXAlignment=Enum.TextXAlignment.Right end end return dV end function a.heading(H2,H3,oB)local oC=a.row(H2,oB and 34 or 22)
Q(oC,H3,16,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,20)).Font=af.x if oB then Q(oC,oB,10,l.dim,false,UDim2 .new(0,2,0,19),UDim2 .new(1,-4,0,14)).TextTruncate=Enum.TextTruncate.AtEnd end
return oC end a.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function a.skin(oD)local aP=a.sw[oD]if not aP then return end
local dW=tostring(oD.Text or""):match(":%s*(.-)%s*$")or""local ca=dW~=""and not a.OFF[dW]local oE=not aP.chips and(dW=="ON"or dW=="OFF")
aP.pill.Visible,aP.chip.Visible=oE,not oE if oE then aP.pill.BackgroundColor3=ca and l.accent or l.panel2 aP.knob.Position=ca and UDim2 .new(1,-16,0.5,-7)or UDim2 .new(0,2,0.5,-7)
aP.knob.BackgroundColor3=ca and l.white or l.dim else aP.chip.Text=dW~=""and dW or"-"aP.chip.BackgroundColor3=ca and l.accent or l.panel2
aP.chip.TextColor3=ca and l.ink or l.dim end oD.BackgroundColor3=ca and l.lit or l.raise if aP.edge then aP.edge.Color=ca and l.accent or l.line aP.edge.Transparency=ca and 0.55 or 0.45 end
end function a.switch(xn,H4,H5,fZ)local a7=L("TextButton",{Name="Switch",Text=H4,TextTransparency=1,TextSize=8,Font=af.b,
Size=UDim2 .new(1,0,0,fZ and 36 or 28),BackgroundColor3=l.raise,BorderSizePixel=0,AutoButtonColor=true,LayoutOrder=a.nextIn(xn)},xn)
aa(a7,9)local ay={edge=a.stroke(a7,l.line,0.45)}ay.title=Q(a7,H5,11,l.text,true,UDim2 .new(0,10,0,fZ and 4 or 0),UDim2 .new(1,-100,0,fZ and 15 or 28))
ay.title.TextWrapped,ay.title.TextTruncate=false,Enum.TextTruncate.AtEnd if fZ then ay.sub=Q(a7,fZ,9,l.dim,false,UDim2 .new(0,10,0,19),UDim2 .new(1,-100,0,13))
ay.sub.TextWrapped,ay.sub.TextTruncate=false,Enum.TextTruncate.AtEnd end ay.pill=L("Frame",{Size=UDim2 .new(0,34,0,18),Position=UDim2 .new(1,-42,0.5,-9),BackgroundColor3=l.panel2,
BorderSizePixel=0},a7)aa(ay.pill,9)ay.knob=L("Frame",{Size=UDim2 .new(0,14,0,14),Position=UDim2 .new(0,2,0.5,-7),BackgroundColor3=l.dim,
BorderSizePixel=0},ay.pill)aa(ay.knob,7)ay.chip=L("TextLabel",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-8,0.5,0),Size=UDim2 .new(0,0,0,18),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=l.panel2,BorderSizePixel=0,Font=af.b,TextSize=9,TextColor3=l.dim,Text=""},a7)
aa(ay.chip,9)a.pad(ay.chip,10,0,10,0)L("UISizeConstraint",{MinSize=Vector2 .new(42,18),MaxSize=Vector2 .new(130,18)},ay.chip)
ay.chip.TextTruncate=Enum.TextTruncate.AtEnd a.sw[a7]=ay W(a7:GetPropertyChangedSignal("Text"):Connect(function()a.skin(a7)end))
a.skin(a7)return a7 end function a.chips(oF)if a.sw[oF]then a.sw[oF].chips=true a.skin(oF)end end function a.line(H6,H7)
local xo=a.row(H6,15)local xp=L("Frame",{Size=UDim2 .new(0,6,0,6),Position=UDim2 .new(0,1,0.5,-3),BackgroundColor3=H7 or l.dim,
BorderSizePixel=0},xo)aa(xp,3)local oG=Q(xo,"",10,l.dim,false,UDim2 .new(0,12,0,0),UDim2 .new(1,-12,1,0))oG.TextWrapped,oG.TextTruncate=false,Enum.TextTruncate.AtEnd
return oG,xp end function a.grow(xq,H8,H9)local iY=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=af.m,TextSize=H8 or 10,TextColor3=H9 or l.dim,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",Visible=false,LayoutOrder=a.nextIn(xq)},xq)
W(iY:GetPropertyChangedSignal("Text"):Connect(function()iY.Visible=iY.Text~=""end))return iY end function a.note(H_,Ia)
local xr=a.grow(H_,9,l.dim)xr.Text=Ia return xr end function a.actions(Ib,xs)local Ic=a.row(Ib,28)local xt,oH={},#xs
for f0,xu in ipairs(xs)do xt[f0]=aj(Ic,xu[1],xu[2]or l.panel2,10,UDim2 .new((f0-1)/oH,f0>1 and 3 or 0,0,0),UDim2 .new(1/oH,(f0>1 and-3 or 0)+(f0<oH and-3 or 0),1,0))
end return table.unpack(xt)end local function M(cZ,iZ,Ie,If)a.put(cZ,iZ and Ie or If)if not a.sw[cZ]and a.lit[cZ]~=iZ then
a.lit[cZ]=iZ cZ.BackgroundColor3=iZ and l.accent or l.panel2 cZ.TextColor3=a.ink(cZ.BackgroundColor3)end end a.title=L("Frame",{Size=UDim2 .new(1,0,0,V.head),BackgroundColor3=l.panel,BorderSizePixel=0,Active=true},a.root)
aa(a.title,14)L("Frame",{Size=UDim2 .new(1,0,0,14),Position=UDim2 .new(0,0,1,-14),BackgroundColor3=l.panel,BorderSizePixel=0},a.title)
L("Frame",{Size=UDim2 .new(1,0,0,1),Position=UDim2 .new(0,0,1,-1),BackgroundColor3=l.line,BorderSizePixel=0,ZIndex=2},a.title)
do local oI=L("Frame",{Size=UDim2 .new(0,26,0,26),Position=UDim2 .new(0,9,0.5,-13),BackgroundColor3=l.white,BorderSizePixel=0},a.title)
aa(oI,8)a.grad(oI,l.accent,l.accent2,45)local xv=Q(oI,"C",16,l.ink,true)xv.Font,xv.TextXAlignment=af.x,Enum.TextXAlignment.Center
local Ig=Q(a.title,"CHURN",15,l.text,true,UDim2 .new(0,42,0,4),UDim2 .new(0,120,0,18))Ig.Font=af.x Q(a.title,"butter farm  "..cm,9,l.dim,false,UDim2 .new(0,42,0,21),UDim2 .new(0,120,0,12))
end a.pill=L("Frame",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-66,0.5,0),Size=UDim2 .new(0,78,0,22),
BackgroundColor3=l.raise,BorderSizePixel=0},a.title)aa(a.pill,11)a.pillEdge=a.stroke(a.pill,l.line,0.2)a.dot=L("Frame",{Size=UDim2 .new(0,8,0,8),Position=UDim2 .new(0,9,0.5,-4),BackgroundColor3=l.dim,BorderSizePixel=0},a.pill)
aa(a.dot,4)a.runL=Q(a.pill,"STOPPED",9,l.dim,true,UDim2 .new(0,22,0,0),UDim2 .new(1,-26,1,0))a.minB=aj(a.title,"-",l.raise,14,UDim2 .new(1,-60,0.5,-12),UDim2 .new(0,24,0,24))
a.xB=aj(a.title,"X",l.raise,11,UDim2 .new(1,-32,0.5,-12),UDim2 .new(0,24,0,24))a.xB.TextColor3=l.bad a.strip=L("Frame",{Position=UDim2 .new(0,V.rail+8,0,V.head+6),Size=UDim2 .new(1,-(V.rail+16),0,V.status),
BackgroundColor3=l.raise,BorderSizePixel=0},a.root)aa(a.strip,9)a.stroke(a.strip,l.line,0.3)a.bar=L("Frame",{Size=UDim2 .new(0,3,1,-12),Position=UDim2 .new(0,7,0,6),BackgroundColor3=l.warn,BorderSizePixel=0},a.strip)
aa(a.bar,2)a.reason=Q(a.strip,"starting",10,l.text,false,UDim2 .new(0,16,0,1),UDim2 .new(1,-22,1,-2))a.reason.TextTruncate=Enum.TextTruncate.AtEnd
a.railBg=L("Frame",{Position=UDim2 .new(0,0,0,V.head),Size=UDim2 .new(0,V.rail,1,-V.head),BackgroundColor3=l.panel,
BorderSizePixel=0},a.root)aa(a.railBg,14)L("Frame",{Size=UDim2 .new(1,0,0,14),BackgroundColor3=l.panel,BorderSizePixel=0},a.railBg)
L("Frame",{Size=UDim2 .new(0,14,1,0),Position=UDim2 .new(1,-14,0,0),BackgroundColor3=l.panel,BorderSizePixel=0},a.railBg)
a.tabs=L("Frame",{Position=UDim2 .new(0,0,0,V.head),Size=UDim2 .new(0,V.rail,1,-V.head),BackgroundTransparency=1,
BorderSizePixel=0},a.root)a.railLine=L("Frame",{Size=UDim2 .new(0,1,1,-V.head),Position=UDim2 .new(0,V.rail-1,0,V.head),BackgroundColor3=l.line,
BorderSizePixel=0},a.root)do local Ih=a.list(a.tabs,3)pcall(function()Ih.HorizontalAlignment=Enum.HorizontalAlignment.Center end)
a.pad(a.tabs,5,6,6,6)end a.railH=math.clamp(math.floor((V.h-V.head-12)/10)-3,20,34)local function bj(Ii,Ij,Ik)
local i0=L("TextButton",{Text=Ii,Font=af.b,TextSize=15,TextColor3=l.text,TextTransparency=0.45,Size=UDim2 .new(1,0,0,a.railH),BackgroundColor3=l.raise,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,LayoutOrder=#a.tabsAll+1},a.tabs)aa(i0,9)local xw=L("Frame",{Size=UDim2 .new(0,3,0.56,0),Position=UDim2 .new(0,-5,0.22,0),BackgroundColor3=l.accent,
BorderSizePixel=0,Visible=false},i0)aa(xw,2)a.tabsAll[#a.tabsAll+1]={b=i0,bar=xw,name=Ij,sub=Ik}return i0 end
a.tabFarm=bj("🏠","Home","what the farm is doing")a.tabRun=bj("🌾","Farm","the buy - wax - collect loop")a.tabBut=bj("🧈","Butters","what gets bought and waxed")
a.tabCrt=bj("📦","Crates","which crates get opened")a.tabPet=bj("🐾","Pets","adopt, wish, fuse")a.tabTeam=bj("👥","Teams","the right pets at the right moment")
a.tabSrv=bj("🤝","Server","helping, campfire, ghost")a.tabAdm=bj("⚡","Admin","admin abuse and its boosts")a.tabSet=bj("⚙","Settings","configs, startup, performance")
a.tabAlt=bj("🔗","Alts","several accounts working together")local function bk()local oJ=L("ScrollingFrame",{Position=UDim2 .new(0,V.rail,0,V.head+V.status+10),
Size=UDim2 .new(1,-V.rail,1,-(V.head+V.status+10)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=l.accent,ScrollBarImageTransparency=0.35,
CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},a.root)
a.list(oJ,8)a.pad(oJ,8,2,10,12)return oJ end a.farm,a.run,a.but,a.crt,a.pet,a.team,a.srv,a.adm,a.set=bk(),bk(),bk(),bk(),bk(),bk(),bk(),bk(),bk()
a.farm.Visible=true a.alt=bk()do local f1=a.farm local xx=a.row(f1,34)a.startB=aj(xx,"START",l.good,14,UDim2 .new(0,0,0,0),UDim2 .new(0.7,-3,1,0))
a.startB.Font=af.x a.grad(a.startB,l.white,Color3 .fromRGB(215,215,215),90)a.killB=aj(xx,"KILL",l.raise,12,UDim2 .new(0.7,3,0,0),UDim2 .new(0.3,-3,1,0))
a.killB.TextColor3=l.bad a.stroke(a.killB,l.bad,0.5)local Il=a.row(f1,44)local function f2(xy,Im,xz)local i1=L("Frame",{Position=UDim2 .new((xy-1)/xz,xy>1 and 2 or 0,0,0),Size=UDim2 .new(1/xz,-4,1,0),
BackgroundColor3=l.panel,BorderSizePixel=0},Il)aa(i1,9)a.stroke(i1,l.line,0.3)local i2=Q(i1,"0",14,l.text,true,UDim2 .new(0,0,0,5),UDim2 .new(1,0,0,18))
i2 .Font,i2 .TextXAlignment,i2 .TextWrapped=af.x,Enum.TextXAlignment.Center,false local In=Q(i1,Im,8,l.dim,true,UDim2 .new(0,0,0,25),UDim2 .new(1,0,0,12))
In.TextXAlignment=Enum.TextXAlignment.Center return i2 end a.sBought,a.sPlaced,a.sSold,a.sColl,a.sFree=f2(1,"BOUGHT",5),f2(2,"WAXED",5),f2(3,"SOLD",5),f2(4,"MONEY",5),f2(5,"FREE",5)
local xA=a.card(f1,"Right now")a.info=Q(a.row(xA,40),"",10,l.text,false)a.info.TextYAlignment=Enum.TextYAlignment.Top
a.tgt=Q(a.row(xA,14),"",10,l.good,true)a.tgt.TextWrapped,a.tgt.TextTruncate=false,Enum.TextTruncate.AtEnd local f3=a.card(f1,"Systems")
a.helpL=a.line(f3,l.info)a.campL=a.line(f3,l.accent2)a.questL=a.line(f3,l.good)a.arL=a.line(f3,l.accent)a.ixL=a.line(f3,oi.Dotonbori)
local xC=a.card(f1,"Activity")a.log=L("TextLabel",{Size=UDim2 .new(1,0,0,86),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",LayoutOrder=a.nextIn(xC)},xC)
aa(a.log,7)a.pad(a.log,7,5,7,5)end local function M5(Io,Ip)return a.row(Ip or a.farm,Io)end local an do local oK=a.run
a.heading(oK,"Farm","buy what rolls, wax it, collect the cash")local f4=a.card(oK,"Loop")a.colT=a.switch(f4,"COLLECT: ON","Collect cash","step on the collector by itself")
an=a.row(f4,26)Q(an,"collect every",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.45,-10,1,0))a.secB=iP(an,tostring(e.Every),"60",UDim2 .new(0.45,0,0,0),UDim2 .new(0.25,-4,1,0))
Q(an,"s",10,l.dim,false,UDim2 .new(0.7,-2,0,0),UDim2 .new(0,10,1,0))a.secSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
a.sellT=a.switch(f4,"SELL THEM: ON","Sell junk","anything not ticked is sold, never waxed")a.arT=a.switch(f4,"AUTO ROLL: OFF","Auto Roll","keep the game's Auto Roll pass running")
a.questT=a.switch(f4,"QUESTS: OFF","Event quests","claim them, pull or collect when asked")local oL=a.card(oK,"By hand")
a.buyB,a.plB=a.actions(oL,{{"BUY THE PAD",l.warn},{"WAX WHAT I HOLD",l.good}})a.sellB,a.crateB=a.actions(oL,{{"SELL WHAT I HOLD",l.panel2},{"OPEN CRATE NOW",l.panel2}})
an=a.row(oL,28)a.padB=aj(an,"SET PAD (stand on it)",l.panel2,10,UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))a.padL=Q(an,"",10,l.dim,false,UDim2 .new(0.5,10,0,0),UDim2 .new(0.5,-10,1,0))
end do local i3=a.but a.heading(i3,"Butters","what gets bought and waxed")local xD=a.card(i3,"Strategy")a.ixT=a.switch(xD,"AUTO INDEX: OFF","Auto Index","wax each butter missing from your Index")
a.bestT=a.switch(xD,"BEST BUTTER: OFF","Best butter","TOP 1-3 of the game, or UPGRADES")a.butList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i3)},i3)a.list(a.butList,5)end do local i4=a.crt a.heading(i4,"Crates","only ticked crates are opened")
local xE=a.card(i4,"Opening")a.crateT=a.switch(xE,"OPEN CRATES: ON","Open ticked crates","the rest are left for the game")
a.bcT=a.switch(xE,"BEST CRATE: OFF","Best crate too","the game's dearest one, new ones too")a.crtList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i4)},i4)a.list(a.crtList,5)end do local f5=a.pet a.heading(f5,"Pets","adopt, wish, fuse Bigs and Huges")
local f6=a.card(f5,"Automatic")a.pbT=a.switch(f6,"AUTO ADOPT: OFF","Auto adopt","pets marked BUY, from the pen")
a.pwT=a.switch(f6,"AUTO WISH: OFF","Auto wish","WISH pets, stacked to x5")a.pfT=a.switch(f6,"AUTO FUSE: OFF","Auto fuse","Bigs and Huges, never weakening a team")
a.pInfo=a.grow(f6,10,l.dim)a.note(f6,"BUY adopt it  -  ANY / BIG only its Big  -  WISH keep a wish going  -  AUTO fuse it as the plan says  /  KEEP never fuse it")
local xF=a.card(f5,"The plan","best teams with every pet")a.planInfo=a.grow(xF,10,l.text)a.note(xF,"Copies are bought and wished for until you have what these teams need. A fuse only happens when every team is at least as good after it, so nothing gets weaker on the way.")
a.petList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=a.nextIn(f5)},f5)
a.list(a.petList,4)end do a.heading(a.team,"Teams","the right pets at the right moment")a.teamList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(a.team)},a.team)a.list(a.teamList,8)end do local i5=a.srv a.heading(i5,"Server","other players, the campfire, staying hidden")
local i6=a.card(i5,"Helping")a.helpT=a.switch(i6,"HELP WAXES: OFF","Help waxes","other players' waxes in this server")
a.helpGT=a.switch(i6,"GUILD CALLS: OFF","Guild calls","answer guildmates' \"need help\" calls")a.gxpT=a.switch(i6,"GUILD XP BUYS: OFF","Guild XP buys","spend guild points on Guild XP gifts (shop)")
a.srvHelp=a.line(i6,l.info)local xG=a.card(i5,"Campfire")a.campT=a.switch(xG,"CAMPFIRE: OFF","Sit at the campfire","+50% cash for each camper")
a.srvCamp=a.line(xG,l.accent2)local oM=a.card(i5,"Ghost")a.ghostT=a.switch(oM,"GHOST: OFF","Ghost mode","HELP: hidden helps  FULL: underground")
a.srvGhost=a.line(oM,l.dim)a.note(oM,"The round C button's small chip switches ghost too, without opening this window.",24)
end do local f7=a.adm a.heading(f7,"Admin abuse","the show, its boosts and the farm in it")local xH=a.card(f7,"When")
a.admBig=Q(a.row(xH,22),"-",15,l.text,true)a.admBig.Font=af.x a.admSub=Q(a.row(xH,14),"",10,l.dim,false)local Iq=a.card(f7,"Boosts now")
a.admBoost=a.grow(Iq,11,l.text)local oN=a.card(f7,"What the farm does")a.shT=a.switch(oN,"GRAB SHOWER: ON","Grab the butter shower","wanted pieces first, then the rarest")
a.snapT=a.switch(oN,"SNAP GLAZE: ON","Glaze team for the snap","every wax finishes at once")a.admStat=a.line(oN,l.accent)
local xI=a.card(f7,"Show feed")a.admFeed=L("TextLabel",{Size=UDim2 .new(1,0,0,70),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="nothing yet",LayoutOrder=a.nextIn(xI)},xI)
aa(a.admFeed,7)a.pad(a.admFeed,7,5,7,5)end do local c0=a.set a.heading(c0,"Settings","kept on your phone, per config")
local i7=a.card(c0,"Config")an=a.row(i7,28)a.cfgName=iP(an,"default","config name",UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))
a.cfgSave=aj(an,"SAVE",l.good,11,UDim2 .new(0.5,3,0,0),UDim2 .new(0.25,-6,1,0))a.cfgLoad=aj(an,"LOAD",l.accent,11,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
an=a.row(i7,26)a.cfgPrev=aj(an,"<",l.panel2,12,UDim2 .new(0,0,0,0),UDim2 .new(0,30,1,0))a.cfgPick=aj(an,"(none saved)",l.raise,10,UDim2 .new(0,34,0,0),UDim2 .new(1,-68,1,0))
a.cfgNext=aj(an,">",l.panel2,12,UDim2 .new(1,-30,0,0),UDim2 .new(0,30,1,0))a.cfgAuto=a.switch(i7,"LOAD IT ON LAUNCH: OFF","Load on launch","this config comes back every start")
a.cfgMsg=a.grow(i7,10,l.dim)local oO=a.card(c0,"Starting")a.startT=a.switch(oO,"START FARMING ON LOAD: ON","Start farming on load","START / STOP also sets this")
a.autoB=a.actions(oO,{{"INSTALL AUTOEXEC LOADER",l.panel2}})a.autoMsg=a.grow(oO,9,l.dim)local oP=a.card(c0,"If the game drops me")
a.rejT=a.switch(oP,"AUTO REJOIN: ON","Auto rejoin","after a disconnect or a restart")a.rejB=a.actions(oP,{{"REJOIN NOW",l.panel2}})
a.rejMsg=a.grow(oP,9,l.dim)local bF=a.card(c0,"Performance")a.pfCalm=a.switch(bF,"NO ANIMATIONS: OFF","No animations","stack squish, rainbows, pets walking")
a.pfLite=a.switch(bF,"LITE MODE: OFF","Lite mode","roll show, fireworks, toppings, labels off")a.pfBases=a.switch(bF,"BASES: ALL DRAWN","Bases","hidden bases' stacks also leave memory")
a.pfFps=a.switch(bF,"FPS CAP: GAME","FPS cap","lower keeps the phone cooler")a.pfHud=a.switch(bF,"HIDE GAME HUD: OFF","Hide the game's menus")
a.pfRender=a.switch(bF,"STOP 3D: OFF","Stop 3D","blank the world behind this window")an=a.row(bF,28)Q(an,"rejoin above",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.36,-10,1,0))
a.pfMem=iP(an,tostring(e.MemLimit),"1250",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))Q(an,"MB",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,22,1,0))
a.pfMemSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))a.pfInfo=a.line(bF,l.good)a.note(bF,"Everything here is undone when switched off or on KILL. Rejoin above: this phone struggles past ~1 GB; 0 = never.",24)
local Ir=a.card(c0,"Your game passes","read from the game")a.passInfo=a.grow(Ir,10,l.text)local Is=a.card(c0,"About")
a.note(Is,"CHURN "..cm.." for Stack A Butter Squishy. The round C button hides or shows this window - hold and drag it anywhere. Drag this window by its top bar. The farm keeps running either way.",40)
end for M6,It in ipairs({a.ghostT,a.bestT,a.pfBases,a.pfFps,a.cfgAuto})do a.chips(It)end local xJ=L("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true},oo)
a.tgRoot=L("Frame",{Size=UDim2 .new(0,42,0,42),Position=c.togPos and UDim2 .new(0,c.togPos[1],0,c.togPos[2])or UDim2 .new(0,10,0.45,-20),
BackgroundColor3=l.accent,BorderSizePixel=0,Active=true},xJ)aa(a.tgRoot,21)a.stroke(a.tgRoot,l.white,0.75)a.grad(a.tgRoot,l.white,Color3 .fromRGB(255,170,120),45)
a.tgBtn=L("TextButton",{Text="C",Size=w_,BackgroundTransparency=1,Font=af.x,TextSize=19,TextColor3=l.ink,AutoButtonColor=false},a.tgRoot)
a.tgDot=L("Frame",{Size=UDim2 .new(0,10,0,10),Position=UDim2 .new(1,-10,0,0),BackgroundColor3=l.dim,BorderSizePixel=0},a.tgRoot)
aa(a.tgDot,5)a.stroke(a.tgDot,l.bg,0)a.tgGhost=L("TextButton",{Text="G: OFF",Size=UDim2 .new(0,50,0,18),Position=UDim2 .new(0.5,-25,1,5),
BackgroundColor3=l.panel,Font=af.b,TextSize=9,TextColor3=l.dim,AutoButtonColor=false,BorderSizePixel=0},a.tgRoot)
aa(a.tgGhost,9)a.stroke(a.tgGhost,l.line,0)a.tgGhost.MouseButton1Click:Connect(function()d.cycleGhost()end)function d.paintGhost()
local f8=d.ghostMode()if a.ghostT then a.put(a.ghostT,d.GHOST[f8][1])end if a.tgGhost then a.tgGhost.Text=d.GHOST[f8][2]
a.tgGhost.BackgroundColor3=f8==2 and l.accent or(f8==1 and l.warn or l.panel)a.tgGhost.TextColor3=f8>0 and l.ink or l.dim
end end local bG={built=false,boxes={},at=0}function a.check(i8,oQ)i8 .Text=oQ and"✓"or""i8 .BackgroundColor3=oQ and l.accent or l.bg
i8 .TextColor3=l.ink local oR=i8 .Parent if oR and oR:IsA("TextButton")then oR.BackgroundColor3=oQ and l.lit or l.raise end
end local function xK(xL,xM)e.Targets[xL]=xM or nil local xN=bG.boxes[xL]if xN then a.check(xN,xM)end end local function oS()
for Iu,Iv in pairs(bG.boxes)do a.check(Iv,e.Targets[Iu]==true)end end function a.tickBox(Iw)local oT=L("TextButton",{Text="",Size=UDim2 .new(0,20,0,20),Position=UDim2 .new(1,-27,0.5,-10),
BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.x,TextSize=13,TextColor3=l.ink,AutoButtonColor=false},Iw)aa(oT,6)
a.stroke(oT,l.line,0)return oT end local f9 local function Ix()local Iy=a.card(a.butList,"Butter list")local oU=a.row(Iy,26)
a.butInfo=Q(oU,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))local Iz=aj(oU,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))
local IA=aj(oU,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))Iz.MouseButton1Click:Connect(function()
for IB in pairs(e.Targets)do e.Targets[IB]=nil end oS()end)IA.MouseButton1Click:Connect(function()ae.at=0 kl()
f9(true)end)end f9=function(IC)if not kl()then if not a.butEmpty then a.butEmpty=Q(a.row(a.butList,40),"butter list not loaded yet - open this tab again in a moment",11,l.warn,false)
end return end if bG.built and not IC and bG.at==ae.at then return end for M7,i9 in ipairs(a.butList:GetChildren())do
if i9:IsA("Frame")or i9:IsA("TextButton")or i9:IsA("TextLabel")then i9:Destroy()end end bG.boxes,a.butEmpty={},nil
Ix()for M8,i_ in ipairs(ae.rarOrder)do local oV=oi[i_]or l.text local c1=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(a.butList)},a.butList)aa(c1,11)a.stroke(c1,oV,0.7)a.list(c1,4)a.pad(c1,7,7,7,8)
local oW=a.row(c1,22)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=oV,BorderSizePixel=0},oW)
local ID=Q(oW,i_:upper(),11,oV,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-74,1,0))ID.Font=af.x local IE=aj(oW,"ALL",l.panel2,9,UDim2 .new(1,-54,0.5,-10),UDim2 .new(0,54,0,20))
local IF=i_ IE.MouseButton1Click:Connect(function()local xO=ae.members[IF]or{}local xP=false for M9,IG in ipairs(xO)do if not e.Targets[IG]then xP=true break end end
for M_,IH in ipairs(xO)do xK(IH,xP)end end)for Na,oX in ipairs(ae.members[i_]or{})do local ja=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,26),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(c1)},c1)aa(ja,8)local xQ=Q(ja,am(oX),11,l.text,false,UDim2 .new(0,10,0,0),UDim2 .new(1,-44,1,0))
xQ.TextWrapped,xQ.TextTruncate=false,Enum.TextTruncate.AtEnd local xR=a.tickBox(ja)bG.boxes[oX]=xR local xS=oX
local function xT()xK(xS,not e.Targets[xS])end ja.MouseButton1Click:Connect(xT)xR.MouseButton1Click:Connect(xT)
end end oS()bG.built,bG.at=true,ae.at end function N.paint()for II,IJ in pairs(N.boxes)do a.check(IJ,e.CrateTicks[II]==true)end
if a.crtInfo then local oY,oZ=0,0 for Nb in pairs(N.boxes)do oY=oY+1 end for Nc,IK in pairs(e.CrateTicks)do if IK then oZ=oZ+1 end end
a.put(a.crtInfo,("%d crates, %d ticked"):format(oY,oZ))end if a.crateT then M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end
end function N.build()for Nd,jb in ipairs(a.crtList:GetChildren())do if jb:IsA("Frame")or jb:IsA("TextButton")or jb:IsA("TextLabel")then jb:Destroy()end
end N.boxes={}local o0=a.card(a.crtList,"All of them","worst first")local o1=a.row(o0,26)a.crtInfo=Q(o1,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))
local IL=aj(o1,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))local IM=aj(o1,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
W(IL.MouseButton1Click:Connect(function()e.CrateTicks={}N.paint()end))W(IM.MouseButton1Click:Connect(function()N.build()end))
for Ne,bH in ipairs(N.list())do local xU=oi[bH.rar or""]or l.text local dX=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,28),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(o0)},o0)aa(dX,8)L("Frame",{Size=UDim2 .new(0,3,0,14),Position=UDim2 .new(0,6,0.5,-7),BackgroundColor3=xU,BorderSizePixel=0},dX)
local xV=Q(dX,(bH.title or bH.name)..(bH.guess and"  (?)"or""),11,xU,true,UDim2 .new(0,15,0,0),UDim2 .new(0.62,-15,1,0))
xV.TextWrapped,xV.TextTruncate=false,Enum.TextTruncate.AtEnd local IN=Q(dX,bH.price and("$"..av(bH.price))or(bH.rar or""),10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0.38,-34,1,0))
IN.TextXAlignment=Enum.TextXAlignment.Right local xW=a.tickBox(dX)N.boxes[bH.k]=xW local xX=bH.k local function xY()
e.CrateTicks[xX]=(not e.CrateTicks[xX])or nil N.paint()end W(dX.MouseButton1Click:Connect(xY))W(xW.MouseButton1Click:Connect(xY))
end N.built=N.at N.paint()end local xZ="farm"a.tabKeys={"farm","run","but","crt","pet","team","srv","adm","set","alt"}
local function aY(c2)xZ=c2 for IO,o2 in ipairs(a.tabKeys)do a[o2].Visible=(o2==c2)local jc=a.tabsAll[IO]if jc then
local o3=o2==c2 jc.b.BackgroundTransparency,jc.b.TextTransparency,jc.bar.Visible=o3 and 0 or 1,o3 and 0 or 0.45,o3
end end if c2=="pet"and not o.built then pcall(o.build)end if c2=="team"and not A.built then pcall(A.build)end
if c2=="crt"and(N.built~=N.at or not next(N.boxes))then N.build()end if c2=="but"then f9(false)end end o.RC={Common=Color3 .fromRGB(120,220,120),Rare=Color3 .fromRGB(90,170,255),Epic=Color3 .fromRGB(190,110,255),
Legendary=Color3 .fromRGB(255,210,70),Mythic=Color3 .fromRGB(255,90,150),Exotic=Color3 .fromRGB(90,235,215),Cosmic=Color3 .fromRGB(150,130,255)}
function a.flag(o4,x0,x1,x2)if x2 then o4 .Text=x2 end o4 .BackgroundColor3=x0 and x1 or l.bg o4 .TextColor3=x0 and a.ink(x1)or l.dim
end function o.paintRow(x3)local c3=o.rows and o.rows[x3]if not c3 then return end local c4=e.Pets[x3]or{}local x4=tonumber(c4 .f)==-1
a.flag(c3 .b,c4 .b,l.good)a.flag(c3 .g,c4 .g,l.accent,c4 .g and"BIG"or"ANY")a.flag(c3 .w,c4 .w,l.warn)a.flag(c3 .f,not x4,l.good,x4 and"KEEP"or"AUTO")
if c3 .row then c3 .row.BackgroundColor3=(c4 .b or c4 .w)and l.lit or l.raise end end function o.flag(o5,jd)local bl=e.Pets[o5]or{}
if jd=="f"then bl.f=tonumber(bl.f)~=-1 and-1 or nil elseif bl[jd]then bl[jd]=nil else bl[jd]=true end e.Pets[o5]=(bl.b or bl.g or bl.w or bl.f)and bl or nil
o.paintRow(o5)end function o.paintAll()for IP in pairs(o.rows or{})do o.paintRow(IP)end if a.pbT then M(a.pbT,e.PetBuy,"AUTO ADOPT: ON","AUTO ADOPT: OFF")
M(a.pwT,e.PetWish,"AUTO WISH: ON","AUTO WISH: OFF")M(a.pfT,e.AutoFuse,"AUTO FUSE: ON","AUTO FUSE: OFF")end end
function y.planText(IQ)local x5=y.dreamT if not x5 then return"working the plan out..."end local IR,IS=y.needFor(""),y.needFor("Big")
local c5={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(IR,IS,y.slots())}for Nf,x6 in ipairs(y.dreamTeams or{})do c5[#c5+1]=x6 .team:upper()..": "..table.concat(x6 .names,", ")end
local je,jf,jg=0,0,0 for x7,x8 in pairs(x5)do local x9,IT=y.have(x7,IQ)local Ng,IU=y.goal(x7)je=je+math.max(0,x8 .Huge-x9 .Huge)
jf=jf+math.max(0,x8 .Big-x9 .Big)jg=jg+math.max(0,IU-IT)end c5[#c5+1]=(je+jf+jg==0)and"every planned pet is there"
or("to go: %d Huge, %d Big | %d more copies to find"):format(je,jf,jg)if y.fuseMsg~=""then c5[#c5+1]=y.fuseMsg end
return table.concat(c5,"\n")end function o.live()if not o.built then o.build()return end if z()-(o.liveAt or 0)<1 then return end
o.liveAt=z()local o6=o.wishes()local dY=o.data()for jh,o7 in pairs(o.rows)do local x_=y.status(jh,dY)o7 .desc.Text=(o6[jh]and("wishing %dm | "):format(math.ceil(o6[jh]/60))or"")..(x_ and(x_.." | ")or"")..o7 .boostText
o7 .desc.TextColor3=o6[jh]and l.text or l.dim end if a.planInfo then a.put(a.planInfo,y.planText(dY))end local ya=tonumber(K:GetAttribute("PetWishCredits"))or 0
a.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(dY and#(dY.pets or{})or 0,dY and tonumber(dY.maxOwned)or 60,
av(o.money()),ya>0 and(" | free wishes "..ya)or"",o.buyMsg~=""and o.buyMsg or"-",o.wishMsg~=""and o.wishMsg or"-")
end function o.build()local ji=o.info()for Nh,jj in ipairs(a.petList:GetChildren())do if jj:IsA("Frame")or jj:IsA("TextLabel")or jj:IsA("TextButton")then jj:Destroy()end
end o.rows={}if not ji then Q(a.row(a.petList,30),"pet list not loaded yet - open this tab again in a moment",11,l.warn,false)
o.built=false return end local dZ={}for Ni,yb in ipairs(o.order())do local o8=ji.Pets[yb].rarity or"?"dZ[o8]=dZ[o8]or{}
table.insert(dZ[o8],yb)end local d0={}for Nj,yc in ipairs(ji.Rarities or{})do if dZ[yc]then d0[#d0+1]=yc end end
for yd in pairs(dZ)do if not table.find(d0,yd)then d0[#d0+1]=yd end end for Nk,o9 in ipairs(d0)do local jk=o.RC[o9]or l.text
local c6=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,BorderSizePixel=0,LayoutOrder=a.nextIn(a.petList)},a.petList)
aa(c6,11)a.stroke(c6,jk,0.7)a.list(c6,4)a.pad(c6,7,7,7,8)local ye=a.row(c6,18)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=jk,BorderSizePixel=0},ye)
local IV=Q(ye,o9:upper(),11,jk,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-11,1,0))IV.Font=af.x for Nl,jl in ipairs(dZ[o9])do
local f_=L("Frame",{Size=UDim2 .new(1,0,0,54),BackgroundColor3=l.raise,BorderSizePixel=0,LayoutOrder=a.nextIn(c6)},c6)
aa(f_,8)local o_=Q(f_,o.nice(jl),11,jk,true,UDim2 .new(0,9,0,5),UDim2 .new(1,-172,0,22))o_.TextWrapped,o_.TextTruncate=false,Enum.TextTruncate.AtEnd
local IW,IY=pcall(function()return ji.describe(jl)end)local yf=IW and tostring(IY)or""local pa=Q(f_,yf,9,l.dim,false,UDim2 .new(0,9,0,31),UDim2 .new(1,-18,0,19))
pa.TextYAlignment,pa.TextTruncate=Enum.TextYAlignment.Top,Enum.TextTruncate.AtEnd local function jm(IZ,I0,I1)
local yg=aj(f_,IZ,l.bg,8,UDim2 .new(1,I0,0,5),UDim2 .new(0,I1,0,22))yg.AutoButtonColor=true return yg end local yh,yi,yj,yk=jm("BUY",-164,30),jm("ANY",-131,30),jm("WISH",-98,34),jm("AUTO",-61,56)
local jn=jl yh.MouseButton1Click:Connect(function()o.flag(jn,"b")end)yi.MouseButton1Click:Connect(function()o.flag(jn,"g")end)
yj.MouseButton1Click:Connect(function()o.flag(jn,"w")end)yk.MouseButton1Click:Connect(function()o.flag(jn,"f")end)
o.rows[jl]={b=yh,g=yi,w=yj,f=yk,name=o_,desc=pa,boostText=yf,row=f_}end end o.built=true o.paintAll()end function d.paint()
M(a.pfLite,e.Lite,"LITE MODE: ON","LITE MODE: OFF")M(a.pfCalm,e.Calm,"NO ANIMATIONS: ON","NO ANIMATIONS: OFF")
M(a.pfHud,e.HideHud,"HIDE GAME HUD: ON","HIDE GAME HUD: OFF")M(a.pfRender,e.NoRender,"STOP 3D: ON","STOP 3D: OFF")
M(a.pfBases,e.HideBases,d.BASES[d.basesMode()],d.BASES[0])M(a.pfFps,(e.FpsCap or 0)~=0,"FPS CAP: "..tostring(e.FpsCap),"FPS CAP: GAME")
if not a.pfMem:IsFocused()then a.pfMem.Text=tostring(e.MemLimit)end end function d.applyAll()if e.Lite then d.lite(true)end
if e.Calm then d.calm(true)end if e.HideHud then d.hideHud(true)end if e.NoRender then d.render(true)end if e.HideBases then d.bases(true)end
if(e.FpsCap or 0)~=0 then d.cap(e.FpsCap)end d.paint()end W(a.pfLite.MouseButton1Click:Connect(function()d.lite(not e.Lite)d.paint()end))
W(a.pfCalm.MouseButton1Click:Connect(function()d.calm(not e.Calm)d.paint()end))W(a.pfHud.MouseButton1Click:Connect(function()d.hideHud(not e.HideHud)d.paint()end))
W(a.pfRender.MouseButton1Click:Connect(function()d.render(not e.NoRender)d.paint()end))W(a.pfBases.MouseButton1Click:Connect(function()d.setBases((d.basesMode()+1)%3)d.paint()end))
W(a.pfFps.MouseButton1Click:Connect(function()local I2=table.find(d.CAPS,e.FpsCap or 0)or 1 local yl=d.CAPS[(I2%#d.CAPS)+1]
if not d.cap(yl)and yl~=0 then D("this executor cannot cap fps")end d.paint()end))W(a.pfMemSet.MouseButton1Click:Connect(function()
local pb=tonumber(a.pfMem.Text)if pb and pb>=0 then e.MemLimit=math.floor(pb)end d.paint()end))function A.names()
local pc={"(none)"}for Nm,I3 in ipairs((A.teams()))do pc[#pc+1]=I3 .name end return pc end function A.cycle(pd,I4)
local jo=A.names()local I5=e[pd]~=""and e[pd]or"(none)"local jp=table.find(jo,I5)or 1 jp=((jp-1+I4)%#jo)+1 e[pd]=jo[jp]=="(none)"and""or jo[jp]
A.paint()end function A.paint()if not A.built then return end M(a.tmT,e.Teams,"AUTO TEAMS: ON","AUTO TEAMS: OFF")
M(a.tmBuild,e.AutoBuild,"AUTO BUILD TEAMS: ON","AUTO BUILD TEAMS: OFF")local pe={}for Nn,I6 in ipairs((A.teams()))do pe[I6 .name]=true end
for I7,ym in pairs(A.pick)do local d1=e[I7]ym.Text=d1==""and"(none)"or(pe[d1]and d1 or(d1 .." (missing)"))ym.TextColor3=(d1~=""and not pe[d1])and l.bad or l.text
end if not a.tmLead:IsFocused()then a.tmLead.Text=tostring(e.GlazeLead)end a.tmInfo.Text=(A.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(A.switches,A.finished,A.glazed,y.fused)
..(y.buildMsg~=""and("\n"..y.buildMsg)or"")local I8,jq=o.srv(),{}for No,jr in ipairs(A.list or{})do jq[#jq+1]=("st %-2s %-22s %9s  helps %d"):format(jr.st.Name,am(T(jr.name)):sub(1,22),A.clock(jr.ends-I8),jr.helps)
end a.tmList.Text=#jq>0 and table.concat(jq,"\n")or"no waxes running"end function A.build()for Np,js in ipairs(a.teamList:GetChildren())do
if js:IsA("Frame")or js:IsA("TextLabel")or js:IsA("TextButton")then js:Destroy()end end A.pick={}local jt=a.card(a.teamList,"Automatic")
a.tmT=a.switch(jt,"AUTO TEAMS: OFF","Auto teams","the right saved team for each moment")a.tmT.MouseButton1Click:Connect(function()
e.Teams=not e.Teams if e.Teams and e.TeamNormal==""then e.TeamNormal=A.current()end A.paint()end)a.tmBuild=a.switch(jt,"AUTO BUILD TEAMS: OFF","Auto build teams","again after new pets or fuses")
a.tmBuild.MouseButton1Click:Connect(function()e.AutoBuild=not e.AutoBuild A.paint()end)a.tmBuildNow=a.actions(jt,{{"BUILD TEAMS NOW",l.warn}})
a.tmBuildNow.MouseButton1Click:Connect(function()if A.editing then return end y.buildMsg="building..."task.spawn(function()local I9,I_=pcall(y.rebuild,"you asked")if not I9 then D("BUILD ERR "..tostring(I_))end end)
end)a.tmInfo=a.grow(jt,10,l.dim)local yn=a.card(a.teamList,"Which team when")local function ju(jv,Ja,Jb)local ga=a.row(yn,54)
Q(ga,Ja,11,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,15))local yo=Q(ga,Jb,9,l.dim,false,UDim2 .new(0,2,0,14),UDim2 .new(1,-4,0,13))
yo.TextWrapped,yo.TextTruncate=false,Enum.TextTruncate.AtEnd local Jc=aj(ga,"<",l.panel2,12,UDim2 .new(0,0,0,29),UDim2 .new(0,30,0,24))
local yp=aj(ga,"(none)",l.bg,10,UDim2 .new(0,34,0,29),UDim2 .new(1,-68,0,24))local Jd=aj(ga,">",l.panel2,12,UDim2 .new(1,-30,0,29),UDim2 .new(0,30,0,24))
Jc.MouseButton1Click:Connect(function()A.cycle(jv,-1)end)Jd.MouseButton1Click:Connect(function()A.cycle(jv,1)end)
yp.MouseButton1Click:Connect(function()A.cycle(jv,1)end)A.pick[jv]=yp end ju("TeamNormal","Normal","the rest of the time: money + luck")
ju("TeamFull","Full","every station busy: money + wax speed")ju("TeamGlaze","Glaze","worn just before a wax finishes")
local jw=a.row(yn,26)Q(jw,"glaze lead",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.36,-2,1,0))a.tmLead=iP(jw,tostring(e.GlazeLead),"45",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))
Q(jw,"s",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,12,1,0))local Je=aj(jw,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
Je.MouseButton1Click:Connect(function()local jx=tonumber(a.tmLead.Text)if jx and jx>=5 and jx<=600 then e.GlazeLead=math.floor(jx)else a.tmLead.Text=tostring(e.GlazeLead)end
A.paint()end)ju("TeamWax","Wax","while a butter is placed: head starts")local yq=a.card(a.teamList,"Your waxes","time left, helps")
a.tmList=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=false,Text="",LayoutOrder=a.nextIn(yq)},yq)aa(a.tmList,7)a.pad(a.tmList,7,5,7,6)
local Jf=a.card(a.teamList,"How it works")a.note(Jf,"Every running wax goes at the speed of the pets you wear right now (the times above are the stations' own countdowns), head starts are decided when a butter is placed, and the glaze is rolled when a wax finishes. So: WAX team while placing, GLAZE team at a finish, FULL while every station is busy, NORMAL while stations wait. The lead counts in glaze-team time.",84)
A.built=true A.paint()end local function Jg()a.secB.Text=tostring(e.Every)M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")if not e.Ghost then task.spawn(function()while c.busy do ah(0.1)end if not F.home then pcall(d.unpin)end end)end
M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
if e.AutoStart~=c.running then fJ(e.AutoStart,true)end if c.winPos then a.root.Position=UDim2 .new(0,c.winPos[1],0,c.winPos[2])end
if c.togPos then a.tgRoot.Position=UDim2 .new(0,c.togPos[1],0,c.togPos[2])end b_(a.root)b_(a.tgRoot)c.lastCollect=z()
oS()N.paint()pcall(o.paintAll)pcall(A.paint)pcall(d.applyAll)end local function Jh(yr)task.spawn(function()yr.TextColor3=l.bad
task.wait(0.8)if c.alive then yr.TextColor3=l.text end end)end local function ys()local yt=a.secB.Text:match("^%s*(%d+)%s*$")
local gb=yt and tonumber(yt)if not gb or gb<1 then a.secB.Text=tostring(e.Every)Jh(a.secB)D("interval must be a whole number >= 1")
return end if gb==e.Every then return end e.Every,c.lastCollect=gb,z()D("collect every "..gb.."s")end local function O(Ji,Jj)W(Ji.MouseButton1Click:Connect(Jj))end
O(a.secSet,ys)W(a.secB.FocusLost:Connect(ys))O(a.colT,function()e.Collect,c.lastCollect=not e.Collect,z()M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
end)O(a.sellT,function()e.SellJunk=not e.SellJunk M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")end)O(a.sellB,function()
c.sellFails=0 task.spawn(au,"selling...",vI)end)O(a.arT,function()e.AutoRoll=not e.AutoRoll task.spawn(E.apply,"you asked",true)
end)O(a.crateT,function()e.Crates=not e.Crates M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end)O(a.helpT,function()
e.Help=not e.Help F.nextAt,F.msg=0,e.Help and"looking for waxes to help"or"off"M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")
end)O(a.helpGT,function()e.HelpGuild=not e.HelpGuild M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
end)O(a.gxpT,function()e.GuildXpBuy=not e.GuildXpBuy M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")
end)O(a.questT,function()e.Quests=not e.Quests J.at=0 M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")end)O(a.campT,function()
e.Campfire=not e.Campfire H.nextAt,H.fails,H.lost=0,0,0 M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")end)
O(a.ghostT,d.cycleGhost)function q.paint()M(a.snapT,e.SnapGlaze~=false,"SNAP GLAZE: ON","SNAP GLAZE: OFF")M(a.ixT,e.AutoIndex,"AUTO INDEX: ON","AUTO INDEX: OFF")
M(a.bestT,(e.Best or 0)>0,e.Best==4 and"BEST: UPGRADES"or("BEST: TOP "..tostring(e.Best)),"BEST BUTTER: OFF")
M(a.bcT,e.BestCrate,"BEST CRATE: ON","BEST CRATE: OFF")M(a.shT,e.Shower,"GRAB SHOWER: ON","GRAB SHOWER: OFF")
end function q.changed(Jk)task.spawn(function()pcall(q.tick)if Jk and not q.on()then q.fails,q.pauseUntil=0,0 pcall(q.sync,true)end
end)q.paint()end O(a.ixT,function()local Jl=q.on()e.AutoIndex=not e.AutoIndex q.discAt=-100 q.changed(Jl)end)
O(a.bestT,function()local Jm=q.on()e.Best=((e.Best or 0)+1)%5 q.stackAt=-100 q.changed(Jm)end)O(a.bcT,function()
local Jn=q.on()e.BestCrate=not e.BestCrate q.changed(Jn)end)O(a.shT,function()e.Shower=not e.Shower q.paint()
end)O(a.snapT,function()e.SnapGlaze=e.SnapGlaze==false q.paint()end)O(a.pbT,function()e.PetBuy=not e.PetBuy o.paintAll()end)
O(a.pwT,function()e.PetWish=not e.PetWish o.paintAll()end)O(a.pfT,function()e.AutoFuse=not e.AutoFuse o.paintAll()end)
function q.admPaint()local cb=o.srv()local cc pcall(function()q.aac=q.aac or require(ag:FindFirstChild("AdminAbuseClient"))
cc=q.aac:GetState()end)local d2,cd="nothing scheduled","the game has not announced one"if type(cc)=="table"then
local gc,a8,ce=tostring(cc.Phase or""),tonumber(cc.StartsAt),tonumber(cc.EndsAt)if a8 and a8<1e9 then a8=nil end
if ce and ce<1e9 then ce=nil end if gc=="Countdown"and a8 then d2,cd="starts in "..A.clock(a8-cb),os.date("%a %H:%M",math.floor(a8)).." your time"
elseif gc=="Live"and ce then d2,cd="LIVE  -  "..A.clock(ce-cb).." left","the farm is grabbing, waxing and glazing through it"
elseif gc~=""and gc~="Idle"and ce and ce>cb then d2,cd=gc:lower().."  -  "..A.clock(ce-cb).." left","after the show"
elseif a8 and a8>cb then d2,cd="next: "..os.date("%a %H:%M",math.floor(a8)),"your time"elseif a8 then d2,cd="no show coming","last one: "..os.date("%a %d %b, %H:%M",math.floor(a8)).." your time"
end if type(cc.Kind)=="string"and cc.Kind~=""then cd=cd.."  |  "..cc.Kind end end a.put(a.admBig,d2)a.put(a.admSub,cd)
local d3,pf={},ag:FindFirstChild("AdminShow")if pf then local Jo,Jp=pcall(function()return pf:GetAttributes()end)
for yu,d4 in pairs(Jo and Jp or{})do local jy=type(yu)=="string"and yu:match("^(.-)Mult$")local pg=jy and tonumber(pf:GetAttribute(jy.."Until"))
if jy and type(d4)=="number"and d4~=1 and d4~=0 and pg and pg>cb then d3[#d3+1]=("%s  x%s   %s left"):format(jy:gsub("(%l)(%u)","%1 %2"),(d4%1==0)and tostring(d4)or("%.2f"):format(d4),
A.clock(pg-cb))end end end table.sort(d3)a.put(a.admBoost,#d3>0 and table.concat(d3,"\n")or"no admin boost running right now")
a.admBoost.TextColor3=#d3>0 and l.accent or l.dim local jz=0 for Nq in pairs(P.drops)do jz=jz+1 end local yv=q.snapAt and(q.snapAt-cb)
a.put(a.admStat,("shower %d grabbed, %d missed%s  |  snap %s"):format(P.got,P.miss,jz>0 and(", "..jz.." falling")or"",
yv and("in "..math.max(0,math.floor(yv)).."s")or"none coming"))a.put(a.admFeed,#q.feed>0 and table.concat(q.feed,"\n",math.max(1,#q.feed-6))
or"nothing yet - the show's effects appear here as they happen")end O(a.crateB,function()j.lastFail,j.summonFails,j.ignoreUntil,c.crateFails=0,0,0,0
task.spawn(au,"opening crate...",eG,true)end)O(a.padB,function()c.plot=bI()or c.plot local yw,ph=aq(),c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(yw and ph and ph:IsA("BasePart"))then D("SET PAD: need character and plot")return end c.manualPad=ph.CFrame:ToObjectSpace(yw.HumanoidRootPart.CFrame)
FS(c.manualPad)D("collect pad saved at your position")end)O(a.startB,function()fJ(not c.running)end)O(a.buyB,function()
c.plot=bI()or c.plot task.spawn(au,"buying (manual)...",rh,true)end)O(a.plB,function()c.plot=bI()or c.plot task.spawn(au,"waxing (manual)...",rn)
end)O(a.tabFarm,function()aY("farm")end)O(a.tabRun,function()aY("run")end)O(a.tabSrv,function()aY("srv")end)O(a.tabAdm,function()aY("adm")end)
O(a.tabBut,function()aY("but")end)O(a.tabSet,function()aY("set")end)O(a.tabCrt,function()aY("crt")end)O(a.tabPet,function()aY("pet")end)
O(a.tabTeam,function()aY("team")end)O(a.tabAlt,function()aY("alt")if type(a.altShown)=="function"then pcall(a.altShown)end end)
a.mk,a.lbl,a.button,a.round,a.C,a.FT,a.click=L,Q,aj,aa,l,af,O do local Jq=a.card(a.alt,"Alts","several accounts in one server")
a.altNote=Q(a.row(Jq,40),"The team module is not running on this account. Load the farm with altboot.lua to use it.",10,l.dim,false)
a.altNote.TextWrapped,a.altNote.TextYAlignment=true,Enum.TextYAlignment.Top end local function Jr(pj)c.hidden=pj
a.root.Visible=not pj a.tgBtn.TextColor3=pj and l.text or l.ink end xf(a.tgBtn,a.tgRoot,function()b_(a.tgRoot)
c.togPos=iU(a.tgRoot)or c.togPos end)O(a.tgBtn,function()if(c.dragMoved[a.tgBtn]or 0)<8 then Jr(not c.hidden)end
c.dragMoved[a.tgBtn]=0 end)local aQ,aB={},0 local function cf()aQ=qG()if#aQ==0 then a.cfgPick.Text="(none saved)"
aB=0 return end if aB<1 or aB>#aQ then aB=1 end a.cfgPick.Text=aQ[aB]..("  (%d/%d)"):format(aB,#aQ)end local function yx()
local yy=c.autoload~=nil a.cfgAuto.Text=yy and("LOAD IT ON LAUNCH: "..c.autoload)or"LOAD IT ON LAUNCH: OFF"a.cfgAuto.BackgroundColor3=yy and l.accent or l.panel2
end local function pk()local yz=a.cfgName.Text:gsub("^%s+",""):gsub("%s+$","")if yz~=""then return yz end return(aB>0 and aQ[aB])or""
end O(a.cfgSave,function()c.winPos=iU(a.root)or c.winPos c.togPos=iU(a.tgRoot)or c.togPos local yA,yB=eo(pk())
a.cfgMsg.Text=yA and("saved as "..yB)or("could not save: "..yB)a.cfgMsg.TextColor3=yA and l.good or l.bad cf()
D(a.cfgMsg.Text)end)local function Js(pl)local pm,yC=kr(pl)a.cfgMsg.Text=pm and("loaded "..yC)or("could not load: "..yC)
a.cfgMsg.TextColor3=pm and l.good or l.bad if pm then a.cfgName.Text=pl Jg()task.spawn(E.apply,"config "..pl)
end D(a.cfgMsg.Text)end O(a.cfgLoad,function()Js(pk())end)O(a.cfgPick,function()cf()if aB>0 then a.cfgName.Text=aQ[aB]end
end)O(a.cfgPrev,function()if#aQ==0 then cf()return end aB=(aB-2)%#aQ+1 cf()a.cfgName.Text=aQ[aB]end)O(a.cfgNext,function()
if#aQ==0 then cf()return end aB=aB%#aQ+1 cf()a.cfgName.Text=aQ[aB]end)O(a.cfgAuto,function()if c.autoload then
ks(nil)a.cfgMsg.Text="it will not load a config on launch"else local gd=pk()local yD=false for Nr,Jt in ipairs(qG())do if Jt==gd then yD=true end end
local Ju=yD or eo(gd)if Ju and gd~=""then ks(gd)cf()a.cfgMsg.Text=gd.." will load every time the script starts"
else a.cfgMsg.Text="name the config and save it first"end end a.cfgMsg.TextColor3=l.dim yx()end)O(a.autoB,function()
local yE,yF=AF()a.autoMsg.Text=yE and("installed. "..yF)or("failed: "..yF)a.autoMsg.TextColor3=yE and l.good or l.bad
D(a.autoMsg.Text)end)O(a.startT,function()e.AutoStart=not e.AutoStart M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
end)O(a.rejT,function()e.Rejoin=not e.Rejoin M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")end)O(a.rejB,function()ep("you asked")end)
local bm=false O(a.minB,function()bm=not bm a.tabs.Visible,a.railLine.Visible,a.railBg.Visible=not bm,not bm,not bm
if bm then for Ns,Jv in ipairs(a.tabKeys)do a[Jv].Visible=false end a.strip.Position,a.strip.Size=UDim2 .new(0,8,0,V.head+6),UDim2 .new(1,-16,0,V.status)
else a.strip.Position,a.strip.Size=UDim2 .new(0,V.rail+8,0,V.head+6),UDim2 .new(1,-(V.rail+16),0,V.status)aY(xZ)
end a.root.Size=UDim2 .new(0,V.w,0,bm and(V.head+V.status+12)or V.h)a.minB.Text=bm and"+"or"-"end)local function jA()
if not c.alive then return end c.alive,c.running=false,false pcall(d.restoreAll)pcall(gs)for Nt,Jw in ipairs(jL)do pcall(function()Jw:Disconnect()end)end
pcall(function()if type(az.SAB_NC)=="table"and az.SAB_NC.h==c.ncH then az.SAB_NC.h=nil end end)if c.hidPurchaseApp then pcall(function()c.hidPurchaseApp.Enabled=true end)end
pcall(function()op:Destroy()end)pcall(function()xJ:Destroy()end)if az.SAB_KILL==jA then az.SAB_KILL=nil end end
az.SAB_KILL=jA O(a.killB,jA)O(a.xB,jA)xf(a.title,a.root,function()b_(a.root)c.winPos=iU(a.root)or c.winPos end)
local function yG()local ge,c7=c.reason,c.level if c.busy then ge,c7=c.busyText,"ok"elseif not c.running then
local Nu,yH,Jx=wi()if c.capHit then ge,c7=yH,"bad"else ge,c7="[stopped] "..yH,(Jx=="bad")and"bad"or"idle"end c.reason,c.level=ge,c7
end local d5=c.running and l.good or(c.capHit and l.bad or l.dim)if a.lit.dot~=d5 then a.lit.dot=d5 a.dot.BackgroundColor3,a.tgDot.BackgroundColor3,a.runL.TextColor3,a.pillEdge.Color=d5,d5,d5,d5
a.runL.Text=c.running and"RUNNING"or(c.capHit and"BLOCKED"or"STOPPED")end if a.lit.tg~=c.hidden then a.lit.tg=c.hidden a.tgRoot.BackgroundColor3=c.hidden and l.panel2 or l.accent end
if c.hidden then return end a.put(a.reason,ge)if a.lit.bar~=c7 then a.lit.bar=c7 a.bar.BackgroundColor3=Hb[c7]or l.dim end
if bm then return end if a.lit.run~=c.running then a.lit.run=c.running a.startB.Text,a.startB.BackgroundColor3=c.running and"STOP"or"START",c.running and l.warn or l.good
a.startB.TextColor3=l.ink end M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")
local cg=Af()if a.farm.Visible then local Jy,Jz=gp()a.put(a.sBought,tostring(c.bought))a.put(a.sPlaced,tostring(c.placed))a.put(a.sSold,tostring(c.sold))
a.put(a.sColl,tostring(c.collected))a.put(a.sFree,Jy.."/"..Jz)local yI=(c.running and e.Collect)and math.max(0,math.ceil(e.Every-(z()-c.lastCollect)))or nil
local yJ=ad()a.put(a.info,("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(
av(bn()),c.rolls,c.gifts,c.crates,yJ and am(T(yJ))or"nothing",j.on and("   ["..j.title.." window open]")or"",
yI and("in "..yI.."s")or"off"))a.put(a.tgt,(#cg==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#cg<=3)and table.concat(cg,", ")or(#cg.." butters ticked"))))
if a.lit.tgt~=(#cg==0)then a.lit.tgt=(#cg==0)a.tgt.TextColor3=(#cg==0)and l.bad or l.good end if a.logN~=c.logN then a.logN=c.logN a.log.Text=table.concat(gj,"\n")end
end if a.run.Visible then a.put(a.padL,c.manualPad and"pad: saved"or(c.padPart and("auto: "..c.padPart.Name)or"pad: not found"))
end if a.srv.Visible then a.put(a.srvHelp,(e.Help or e.HelpGuild)and F.msg or"helping is off")a.put(a.srvCamp,e.Campfire and H.msg or"campfire is off")
a.put(a.srvGhost,d.ghostMode()>0 and(d.hold and"hidden right now"or"up right now")or"you are visible as normal")
end if a.adm.Visible then pcall(q.admPaint)end if a.butInfo and a.but.Visible then a.put(a.butInfo,("%d butters, %d rarities\n%d ticked"):format(ae.n,#ae.rarOrder,#cg))
end if a.but.Visible and bG.at~=ae.at then f9(false)end if a.crt.Visible then if N.built~=N.at then N.build()else N.paint()end
end if a.pet.Visible then o.live()end if a.set.Visible then a.put(a.pfInfo,("%d fps  |  memory %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
if a.passInfo then a.put(a.passInfo,d.passText())end end if a.team.Visible then A.paint()end if a.farm.Visible then
a.put(a.helpL,"help  "..((e.Help or e.HelpGuild)and F.msg or"off"))a.put(a.campL,"camp  "..(e.Campfire and H.msg or"off")..(d.ghostMode()>0 and(d.hold and" | ghost: hidden"or" | ghost: up")or""))
a.put(a.questL,"quests  "..(e.Quests and(J.msg~=""and J.msg or"checking...")or"off"))a.put(a.ixL,q.msg)local yK=(E.rec.on and"on"or"")..(E.rec.off and((E.rec.on and"/"or"").."off")or"")
a.put(a.arL,E.msg~=""and E.msg or("auto roll  %s | knows %s%s"):format(E.isOn()and"running"or"stopped",yK~=""and yK or"nothing yet",#E.rec.rules>0 and" + choices"or""))
if a.lit.arL~=(E.msg~="")then a.lit.arL=(E.msg~="")a.arL.TextColor3=E.msg~=""and l.warn or l.dim end end end az.SAB={S=c,CFG=e,EV=ab,U=a,sg=op,CAT=ae,LEARN=al,buildList=f9,
logAll=d8,evAll=d9,AR=E,CR=N,PF=d,PX=o,TM=A,CRATE=j,FU=y,HX=F,CF=H,QX=J,IX=q,SH=P,saveConfig=eo,loadConfig=kr,setAutoload=ks}
D(cm.." loaded")if c.uiErrs>0 then D("UI: "..c.uiErrs.." properties skipped")end aY("farm")b_(a.root)b_(a.tgRoot)
if iR then pcall(function()W(iR:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)b_(a.root)
b_(a.tgRoot)end))end)end cf()yx()if c.config and c.config~=""then a.cfgName.Text=c.config end M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()pcall(o.paintAll)M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")
M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")a.secB.Text=tostring(e.Every)
pcall(d.applyAll)pcall(yG)task.spawn(function()local yL=AD()a.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(yL and("\n(backup: "..yL..")")or"")
local yM=el(ar.exec)if yM and not yM:find("SAB autoloader v2",1,true)then gM(ar.exec,ar.stub)D("autoexec updated: it now loads the newest version from GitHub")
end a.autoMsg.Text=(el(ar.exec)~=nil)and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(AL)end)task.spawn(function()while c.alive do local JA,JB=pcall(yG)if not JA then D("UI ERR "..tostring(JB))end
task.wait((c.hidden or bm)and 1.5 or 0.4)end end)task.spawn(function()local JC,JD=pcall(AU)if not JC then D("HOOK ERR "..tostring(JD))end
end)task.spawn(function()pcall(zC)if j.loadSeq and not j.learned then local jB={}for yN=1,20 do if j.loadSeq[yN]then jB[#jB+1]=j.loadSeq[yN]end end
if#jB>0 then j.learned={seq=jB,mode=j.loadMode}D("remembered how to open crates directly")end end if kl()then D(("catalog: %d butters in %d rarities"):format(ae.n,#ae.rarOrder))end
local JE,yO=pcall(FW)if JE and yO and c.alive and not c.manualPad then c.manualPad=yO end end)task.spawn(function()
while c.alive do local pn,po=pcall(o.buyTick)if not pn then D("PET ERR "..tostring(po))task.wait(5)end pn,po=pcall(o.wishTick)
if not pn then D("WISH ERR "..tostring(po))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local jC,yP=0,z()
W(game:GetService("RunService").Heartbeat:Connect(function()jC=jC+1 if d.hideI<=#d.hideQ or d.dropI<=#d.dropQ or(d.queue and#d.queue>0)then pcall(d.hideStep)end end))
W(game:GetService("RunService").Heartbeat:Connect(function()if d.hold then pcall(d.pinTick)end end))d.noteAt=z()
while c.alive do task.wait(1)local yQ=z()d.fps,jC,yP=jC/math.max(yQ-yP,0.001),0,yQ local JF,JG=pcall(d.tick)if not JF then D("PERF ERR "..tostring(JG))task.wait(5)end
end end)task.spawn(function()task.wait(10)while c.alive do local JH,JI=pcall(y.tick)if not JH then D("FUSE ERR "..tostring(JI))task.wait(10)end
task.wait(4)end end)task.spawn(function()while c.alive do local JJ,JK=pcall(A.tick)if not JJ then D("TEAM ERR "..tostring(JK))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local jD=ag:WaitForChild("Remotes",30)local yR=jD and jD:WaitForChild("ClanEvent",30)
if yR and c.alive then W(yR.OnClientEvent:Connect(function(JL,JM)if JL=="call"then pcall(F.onCall,JM)end end))
end local yS=jD and jD:FindFirstChild("RollConfirmAsk")if yS and c.alive then W(yS.OnClientEvent:Connect(function(JN)J.asked=JN or"butter"end))end
end)task.spawn(function()while c.alive do task.wait(20)if e.Calm then pcall(d.calmScan)pcall(d.walkPatch,true)end
end end)task.spawn(function()local pp=ag:WaitForChild("Remotes",30)if not(pp and c.alive)then return end local function jE(JO,JP)
local pq=pp:FindFirstChild(JO)if pq and pq:IsA("RemoteEvent")then W(pq.OnClientEvent:Connect(function(...)pcall(JP,...)end))end
end jE("NewSquishyDiscovered",function(ps,yT)if type(ps)~="string"then return end q.disc=q.disc or{}q.disc[T(ps)]=true
D(("INDEX: %s%s is in your Index now"):format(am(T(ps)),yT and(" ("..tostring(yT)..")")or""))end)jE("IndexRefresh",q.loadDisc)
jE("IndexRowComplete",function(JQ)D("INDEX: the whole "..tostring(JQ).." row is complete")end)jE("AdminShow",q.admin)
local yU=pp:FindFirstChild("AdminShowSync")if yU then local JR,yV=pcall(function()return yU:InvokeServer()end)
if JR and type(yV)=="table"then for Nv,JS in pairs(yV)do pcall(P.add,JS)end end end while c.alive do local JT,JU=pcall(q.tick)
if not JT then q.msg="index error: "..tostring(JU)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while c.alive do local JV,JW=pcall(J.tick)if not JV then D("QUEST ERR "..tostring(JW))task.wait(30)end task.wait(3)
end end)task.spawn(function()while c.alive do task.wait(20)pcall(gs)end end)pcall(E.watchCache)c.ncRec=function(JX,jF,...)
if c.alive and(jF=="InvokeServer"or jF=="FireServer")then local yW,yX=pcall(function()return JX.Name end)if yW and yX=="CrateAction"and not j.replaying then pcall(j.saw,jF,...)
elseif yW and yX=="AutoRollAction"and not E.replaying then pcall(E.saw,jF,...)end end end function c.ncInstall()
local pt=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local cj=pt.SAB_NC if type(cj)=="table"and cj.old then return true end cj={BLOCK={}}pt.SAB_NC=cj local y2=pcall(function()
local JZ=(type(newcclosure)=="function")and newcclosure or function(JY)return JY end local yY=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
cj.old=hookmetamethod(game,"__namecall",JZ(function(yZ,...)local y0=cj.h if y0 then local y1=getnamecallmethod()
local J0,J1=pcall(y0,yZ,y1,...)if J0 and J1==cj.BLOCK then return nil end if yY then yY(y1)end end return cj.old(yZ,...)
end))end)if not y2 then pt.SAB_NC=nil end return y2 end if e.NcHook then pcall(c.ncInstall)end pcall(function()
local pu=(type(getgenv)=="function"and getgenv())or _G if type(pu.SAB_NC)=="table"then pu.SAB_NC.h=function(J2,J3,...)if c.alive then pcall(c.ncRec,J2,J3,...)end return nil end
c.ncH=pu.SAB_NC.h end end)pcall(function()local ck=getgenv and getgenv()or _G c.robuxBlocked=0 ck.SAB_NOROBUX=ck.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local aI=ck.SAB_NOROBUX local c8=game:GetService("MarketplaceService")
local J4={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local gf=ck.SAB_NC if type(gf)~="table"then return end gf.h=function(pv,d6,...)if not c.alive then return nil end
pcall(c.ncRec,pv,d6,...)if pv==c8 and type(d6)=="string"and d6:sub(1,6)=="Prompt"then aI.n,aI.last=aI.n+1,d6 return gf.BLOCK
end if d6=="FireServer"or d6=="InvokeServer"then local pw,cl=pcall(function()return pv.Name end)local jG,Nw,J5=...
if pw and cl=="ClanRequest"and(jG=="refresh"or(jG=="create"and J5=="robux"))then cl="ClanRequest "..jG end if pw and cl=="DiceAction"and jG=="buy"then cl="ClanRequest refresh"end
if pw and(J4[cl]or cl=="ClanRequest refresh"or cl=="ClanRequest create")and c.alive then aI.n,aI.last=aI.n+1,cl
return gf.BLOCK end end return nil end c.ncH=gf.h end)aI.on,aI.err=0,nil local y3=setthreadidentity or setidentity
local function gg(px,J6)task.spawn(function()if y3 then pcall(y3,8)end local J8,J9=pcall(function()W(c8[px]:Connect(function(J7,py)
aI.n,aI.last=aI.n+1,px..(py~=nil and(" #"..tostring(py))or"")pcall(J6,J7,py)end))end)if J8 then aI.on=aI.on+1 else aI.err=px..": "..tostring(J9)end
end)end gg("PromptProductPurchaseRequested",function(pz,J_)c8:SignalPromptProductPurchaseFinished(typeof(pz)=="Instance"and pz.UserId or pz,J_,false)
end)gg("PromptGamePassPurchaseRequested",function(Ka,Kb)c8:SignalPromptGamePassPurchaseFinished(Ka,Kb,false)end)
gg("PromptPurchaseRequested",function(Kc,Kd)c8:SignalPromptPurchaseFinished(Kc,Kd,false)end)gg("PromptBundlePurchaseRequested",function(Ke,Kf)c8:SignalPromptBundlePurchaseFinished(Ke,Kf,false)end)
gg("PromptPremiumPurchaseRequested",function()c8:SignalPromptPremiumPurchaseFinished(false)end)end local function y4()
local Kg,Kh=pcall(function()local gh=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if gh and gh:IsA("ScreenGui")then
c.hidPurchaseApp=gh if gh.Enabled then gh.Enabled=false end end end)if not Kg then c.hideErr=tostring(Kh)end end
task.spawn(function()local y5=setthreadidentity or setidentity if y5 then pcall(y5,8)end y4()local y6=ck.SAB_NOROBUX.n
task.delay(20,function()if c.alive and ck.SAB_NOROBUX.err then D("ROBUX GUARD: a purchase event is not watched - "..ck.SAB_NOROBUX.err:sub(1,100))end end)
while c.alive do task.wait(5)y4()local d7=ck.SAB_NOROBUX if d7 and d7 .n>y6 then c.robuxBlocked,y6=d7 .n,d7 .n
D(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(d7 .last,d7 .n))end end end)end)if jJ then W(K.Idled:Connect(function()pcall(function()jJ:CaptureController()jJ:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for Nx=1,90 do if not c.alive then return end if K:GetAttribute("AutoRollOn")~=nil and aq()and(c.plot or bI())then break end
task.wait(1)end task.wait(2)if e.AutoRoll then E.apply("joined")end while c.alive do task.wait(30)local jH=bK()
if jH and q.on()and not aR(jH.name)then jH=nil end if c.alive and e.AutoRoll and c.running and not E.isOn()and not jH and not ad()
and not j.waiting and not j.on and not c.busy then E.apply("it was off")end end end)task.spawn(function()if not e.AutoStart then return end
c.reason,c.level="waiting for the game to load, then starting","wait"for Ny=1,120 do if not c.alive then return end
if c.running then return end c.plot=c.plot or bI()if aq()and c.plot and q.any()then fJ(true,true)D("started by itself")
return end task.wait(1)end if c.alive and not c.running then D("gave up waiting to start - tap START")end end)
function c.farmLoop()c.gen=(c.gen or 0)+1 local Ki=c.gen while c.alive and c.gen==Ki do c.loopAt=z()if c.running then
local Kj,y7=pcall(G7)if not Kj and y7~=jK then D("LOOP ERR "..tostring(y7))end end task.wait(0.1)end end task.spawn(function()
c.plot=bI()c.lastCollect=z()c.farmLoop()end)task.spawn(function()while c.alive do task.wait(10)if c.alive and c.loopAt and z()-c.loopAt>240 and az.SAB_LOOPDOG~=false then
c.hangs=(c.hangs or 0)+1 D(("the farm loop hung in \"%s\" for 4 min - started again"):format(c.busyText~=""and c.busyText or"a step"))
c.busy,c.busyText=false,""task.spawn(c.farmLoop)end end end)jI("ready - the window is at the top left")end local Kl,pA=xpcall(za,function(Kk)return tostring(Kk).."\n"..debug.traceback()end)
if not Kl then pcall(function()warn("SAB "..cm.." ERROR: "..tostring(pA))end)jI("ERROR while starting - see the red box")
pcall(function()setclipboard("SAB "..cm.." ERROR: "..tostring(pA))end)pcall(function()local y8=(type(getgenv)=="function"and getgenv())or _G
if type(y8 .SAB_KILL)=="function"then y8 .SAB_KILL()end for Nz,Km in ipairs({"SABFarmGui","SABToggle"})do local y9=K.PlayerGui:FindFirstChild(Km)
if y9 then y9:Destroy()end end end)pcall(function()local gi=Instance.new("ScreenGui")gi.Name="SABError"gi.ResetOnSpawn=false
gi.DisplayOrder=1000 local a9=Instance.new("TextBox")a9 .Size=UDim2 .new(0,340,0,170)a9 .Position=UDim2 .new(0,10,0,50)
a9 .BackgroundColor3=Color3 .fromRGB(90,20,20)a9 .TextColor3=Color3 .new(1,1,1)a9 .TextSize=11 a9 .TextWrapped=true
a9 .ClearTextOnFocus=false a9 .TextXAlignment=Enum.TextXAlignment.Left a9 .TextYAlignment=Enum.TextYAlignment.Top
a9 .Text="SAB "..cm.." failed to start. Send this text:\n"..tostring(pA)a9 .Parent=gi gi.Parent=K:WaitForChild("PlayerGui")
end)end

local cm="v44"local pF=game:GetService("Players")local K=pF.LocalPlayer or pF.PlayerAdded:Wait()local function jN(zd)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="CHURN "..cm,Text=zd,Duration=6})
end)end jN("script started")local function ze()local ag=game:GetService("ReplicatedStorage")local ak=game:GetService("Workspace")
local pG=game:GetService("UserInputService")local av=(type(getgenv)=="function"and getgenv())or _G if type(av.SAB_KILL)=="function"then pcall(av.SAB_KILL)end
local A=(type(tick)=="function")and tick or os.clock local jO=(function()local zf,zg=pcall(function()return game:GetService("VirtualUser")end)return zf and zg or nil end)()
local e={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,BuyGap=1.2,PlaceTries=3,PadDwell=0.7,
PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,
DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,RenderBlack=true,NcHook=av.SAB_NCHOOK==true,
FarmSpeed=0.1,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,GuildXpBuy=false,
Campfire=true,Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,
}local c={alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=A(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,}local ab={name=nil,rar=nil,at=A(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}
local E={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}local j={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,
rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,ours=false,byYou=false,openedAt=0,win=nil}
local o,z,d,y,F,H,J={},{},{},{},{},{},{}local q,P={},{}local jP={}local jQ,gm,d8,d9={},{},{},{}local function W(pH)jQ[#jQ+1]=pH return pH end
local function ah(zh)task.wait(zh)if not c.alive then error(jP,0)end end local function D(gn)gn=os.date("%H:%M:%S").." "..tostring(gn)
table.insert(gm,1,gn)if#gm>6 then table.remove(gm)end c.logN=(c.logN or 0)+1 d8[#d8+1]=gn if#d8>80 then table.remove(d8,1)end
end local function go(pI)if type(pI)~="string"then return""end return(pI:lower():gsub("[^%w]",""))end local function T(zi)
local pJ=go(zi)local jR=pJ:gsub("butter$","")if jR==""then jR=pJ end return jR end local function aR(jS)if type(jS)~="string"then return false end
local jT=T(jS)if jT==""then return false end if q.isLimited and q.isLimited(jS)then return q.limitedHere()end
if q.want then return q.want(jT)end return e.Targets[jT]==true end local function zj(d_)d_=d_:lower()return d_:find("squishy",1,true)~=nil or d_:match("butter$")~=nil or d_:match("butter[^%a]")~=nil
end local jU={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function aw(ea)if type(ea)~="number"then return"?"end
local gp=1 while math.abs(ea)>=1000 and gp<#jU do ea=ea/1000 gp=gp+1 end local zk=string.format("%.2f",ea):gsub("%.?0+$","")
return zk..jU[gp]end local function zl(pK)if type(pK)~="string"then return nil end local zm,eb=pK:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local jV=tonumber(zm)if not jV then return nil end if eb==""then return jV end local zn={qd="qa",qn="qi"}eb=zn[eb:lower()]or eb
for zo,zp in ipairs(jU)do if zp:lower()==eb:lower()then return jV*1000^(zo-1)end end return nil end local function bn()
local jW=K:FindFirstChild("MoneyValue")if jW and type(jW.Value)=="number"then return jW.Value end local pL=K:GetAttribute("BoardValueMoney")
if type(pL)=="number"then return pL end local pM=K:FindFirstChild("leaderstats")if pM then for Kr,zq in ipairs({"Cash","Money","Coins"})do
local jX=pM:FindFirstChild(zq)if jX and type(jX.Value)=="number"then return jX.Value end end end end local function gq(zr)
local jY=zr:GetFullName()if c.plot then local jZ=c.plot:GetFullName()if jY:sub(1,#jZ)==jZ then return jY:sub(#jZ+2)end
end return jY end local function aq()local gr=K.Character if gr and gr:FindFirstChild("HumanoidRootPart")then
local pN=gr:FindFirstChildOfClass("Humanoid")if pN and pN.Health>0 then return gr end end end local function bI()
local j0=ak:FindFirstChild("Plots")if not j0 then return nil end local function pO(zs)local pP=zs:FindFirstChild("Plate")
return pP~=nil and pP:FindFirstChild("EditStackAttachment",true)~=nil end local pQ=K:GetAttribute("PlotNumber")
if pQ~=nil then local j1=j0:FindFirstChild(tostring(pQ))if j1 and pO(j1)then return j1 end end for Ks,pR in ipairs(j0:GetChildren())do
if pO(pR)then return pR end end end local function ec(pS)local bJ=pS and pS.Parent for Kt=1,6 do if not bJ then return nil end
if bJ:IsA("BasePart")then return bJ end if bJ:IsA("Model")then return bJ.PrimaryPart or bJ:FindFirstChildWhichIsA("BasePart",true)end
bJ=bJ.Parent end end local function pT(pU)local j2=pU.Parent if j2 and j2:IsA("Attachment")then return j2 .WorldPosition end
local pV=ec(pU)return pV and pV.Position end local function pW()local c9=c.plot and c.plot:FindFirstChild("Plate")
if not c9 then return nil end if c9:IsA("BasePart")then return c9 .Position end if c9:IsA("Model")then return c9:GetPivot().Position end
local pX=c9:FindFirstChildWhichIsA("BasePart",true)return pX and pX.Position end local function pY()local j3={}
local pZ=c.plot and c.plot:FindFirstChild("WaxStations")if pZ then for Ku,zt in ipairs(pZ:GetChildren())do local p0=zt:FindFirstChild("SquishyPlaceHolder")
local j4=p0 and p0:FindFirstChild("PlacePrompt")if j4 and j4:IsA("ProximityPrompt")then j3[#j3+1]=j4 end end end
return j3 end local function gs()local p1,j5=pY(),0 for Kv,zu in ipairs(p1)do if zu.Enabled then j5=j5+1 end end
local j6=#p1 local j7=K:GetAttribute("WaxStations")if type(j7)=="number"and j7>j6 then j6=j7 end return j5,j6
end local function zv()local p2=aq()local p3=p2 and p2 .HumanoidRootPart.Position local j8,p4 for Kw,j9 in ipairs(pY())do
if j9 .Enabled then local p5=pT(j9)local p6=(p5 and p3)and(p5-p3).Magnitude or 1e9 if not j8 or p6<p4 then j8,p4=j9,p6 end
end end return j8 end local function p7()local gt=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not gt then return nil end local p8=gt:FindFirstChild("BuyPromptAttachment")local gu=(p8 and p8:FindFirstChild("BuyPrompt"))or gt:FindFirstChild("BuyPrompt",true)
if gu and gu:IsA("ProximityPrompt")and gu:IsDescendantOf(gt)then return gu end end local p9={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local zw={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local al={order={},price={},dirty=false}local N={seen={},at=0,boxes={},built=0}local ae={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local j_="SAB_order.txt"local function gv()if not al.dirty or type(writefile)~="function"then return end local aJ={}
for zx,zy in pairs(al.price)do aJ[#aJ+1]="P|"..zx.."|"..string.format("%.0f",zy)end for zz,zA in pairs(al.order)do aJ[#aJ+1]="O|"..zz.."|"..table.concat(zA,",")end
if j.learned and j.enc then aJ[#aJ+1]="M|mode|"..tostring(j.learned.mode or"")for zB,gw in ipairs(j.learned.seq)do
local p_={}for qa=1,gw.n do p_[qa]=j.enc(gw.args[qa])end aJ[#aJ+1]=("A|%d|%s|%d|%s"):format(zB,gw.m,gw.n,table.concat(p_,";"))
end end local function ka(zC,zD,gx)local qb={}for qc=1,gx.n do qb[qc]=j.enc(gx.args[qc])end aJ[#aJ+1]=("R|%d|%s|%s|%d|%s"):format(zD,zC,gx.m,gx.n,table.concat(qb,";"))
end if j.enc then for zE,zF in ipairs(E.rec.rules)do ka("rules",zE,zF)end if E.rec.on then ka("on",0,E.rec.on)end
if E.rec.off then ka("off",0,E.rec.off)end end for Kx,ed in pairs(N.seen)do aJ[#aJ+1]=("K|%s|%s|%s|%s"):format(ed.name,ed.title or"",ed.rar or"",ed.price and string.format("%.0f",ed.price)or"")
end if pcall(writefile,j_,table.concat(aJ,"\n"))then al.dirty=false end end local function zG()if type(isfile)~="function"or type(readfile)~="function"then return end
local zH,zI=pcall(isfile,j_)if not(zH and zI)then return end local zJ,qe=pcall(readfile,j_)if not(zJ and type(qe)=="string")then return end
for zK in qe:gmatch("[^\n]+")do local c_,da,bo=zK:match("^(%a)|([^|]+)|(.*)$")if c_=="P"then al.price[da]=tonumber(bo)
elseif c_=="M"then j.loadMode=(bo~=""and bo~="nil")and bo or nil elseif c_=="A"and j.dec then local qf=tonumber(da)
local qg,gy,zL=bo:match("^([^|]+)|(%d+)|(.*)$")if qf and qg then gy=tonumber(gy)local qh,gz={},0 for zM in(zL..";"):gmatch("([^;]*);")do
gz=gz+1 if gz<=gy then qh[gz]=j.dec(zM)end end j.loadSeq=j.loadSeq or{}j.loadSeq[qf]={m=qg,n=gy,args=qh}end elseif c_=="R"and j.dec then
local qi=tonumber(da)local gA,zN,gB,zO=bo:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if qi and gA then gB=tonumber(gB)
local qj,gC={},0 for zP in(zO..";"):gmatch("([^;]*);")do gC=gC+1 if gC<=gB then qj[gC]=j.dec(zP)end end local kb={m=zN,n=gB,args=qj}
if gA=="rules"then E.rec.rules[qi]=kb elseif gA=="on"then E.rec.on=kb elseif gA=="off"then E.rec.off=kb end end
elseif c_=="K"then local qk,ql,zQ=bo:match("^([^|]*)|([^|]*)|(.*)$")N.seen[N.key(da)]={name=da,title=qk~=""and qk or nil,
rar=ql~=""and ql or nil,price=tonumber(zQ)}elseif c_=="O"and bo~=""then local gD={}for zR in bo:gmatch("[^,]+")do gD[#gD+1]=zR end
if#gD>0 then al.order[da]=gD end end end end local function zS(gE)if type(gE)~="table"then return end local cn,qm=gE.rarity,gE.contents
if type(cn)~="string"or cn==""or type(qm)~="table"then return end local ee={}for Ky,gF in ipairs(qm)do if type(gF)=="table"and type(gF.butter)=="string"then
ee[#ee+1]={n=gF.butter,ch=tonumber(gF.chance)or 0}end end if#ee==0 then return end table.sort(ee,function(zT,zU)return zT.ch>zU.ch end)
local ef,eg={},false for zV,zW in ipairs(ee)do ef[zV]=zW.n end local kc=al.order[cn]if not kc or#kc~=#ef then eg=true end
if not eg then for qo=1,#ef do if kc[qo]~=ef[qo]then eg=true break end end end al.order[cn]=ef local kd=tonumber(gE.price)
if kd and al.price[cn]~=kd then al.price[cn]=kd eg=true end if eg then al.dirty=true ae.at=0 D("learned the "..cn.." order from its crate")
end end local function db(zX,zY)local zZ=zX:FindFirstChild(zY,true)local z0,ke=pcall(function()return zZ.Text end)
return(z0 and type(ke)=="string"and ke~="")and ke or nil end local function am(qp)return ae.pretty[qp]or qp end
N.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function N.key(z1)return go(z1 or"")end
function N.learn(bp)if type(bp)~="table"or type(bp.name)~="string"then return end local kf=N.key(bp.name)local bq=N.seen[kf]or{}
local z2=(N.seen[kf]==nil)or(tonumber(bp.price)and bq.price~=tonumber(bp.price))bq.name,bq.title=bp.name,bp.title or bq.title
bq.rar,bq.price=bp.rarity or bq.rar,tonumber(bp.price)or bq.price N.seen[kf]=bq if z2 then N.at,al.dirty=A(),true end
end function N.wanted(qq)if qq==nil then return false end local kg=N.key(qq)return e.CrateTicks[kg]==true or(e.BestCrate and q.bestCrate~=nil and(kg==q.bestCrate or kg==q.bestCrateTitle))
end function N.list()local dc={}for z3,gG in ipairs(N.base)do dc[N.key(gG[1])]={name=gG[1],title=gG[2],rar=gG[3],i=z3}end
for Kz,eh in ipairs(ae.rarOrder)do local qr=false for KA,z4 in pairs(dc)do if z4 .rar==eh then qr=true break end end
if not qr and eh~="?"then local qs=eh:gsub("[^%w]","").."Crate"dc[N.key(qs)]={name=qs,title=eh.." Crate",rar=eh,i=50,guess=true}
end end for qt,gH in pairs(N.seen)do local a_=dc[qt]or{i=100}a_.name,a_.title,a_.rar=gH.name or a_.name,gH.title or a_.title,gH.rar or a_.rar
a_.price,a_.guess=gH.price or a_.price,nil dc[qt]=a_ end local ei,gI={},{}for z5,z6 in ipairs(p9)do ei[z6]=z5 end
for z7,qu in ipairs(ae.rarOrder)do ei[qu]=ei[qu]or(20+z7)end for z8,ej in pairs(dc)do ej.k=z8 ej.price=ej.price or al.price[ej.rar or""]
gI[#gI+1]=ej end table.sort(gI,function(co,cp)if co.price and cp.price and co.price~=cp.price then return co.price<cp.price end
local qv,qw=ei[co.rar or""]or 99,ei[cp.rar or""]or 99 if qv~=qw then return qv<qw end if(co.i or 100)~=(cp.i or 100)then return(co.i or 100)<(cp.i or 100)end
return co.k<cp.k end)return gI end local function z9()local qx=ag:FindFirstChild("Assets")local qy=qx and qx:FindFirstChild("Squishies")
if not qy then return false end local kh,qz,dd={},{},{}local gJ=0 for KB,gK in ipairs(qy:GetChildren())do local ek=T(gK.Name)
if ek~=""and not kh[ek]then local gL=db(gK,"RarityText")or"?"kh[ek]=gL qz[ek]=db(gK,"NameText")or gK.Name dd[gL]=dd[gL]or{}
table.insert(dd[gL],ek)gJ=gJ+1 end end if gJ==0 then return false end for qA,z_ in pairs(dd)do local qB=al.order[qA]or zw[qA]
local ki={}if qB then for Aa,Ab in ipairs(qB)do ki[T(Ab)]=Aa end end table.sort(z_,function(qC,qD)local kj,kk=ki[qC],ki[qD]
if kj and kk then return kj<kk end if kj then return true end if kk then return false end return am(qC)<am(qD)
end)end local kl={}for Ac,Ad in ipairs(p9)do kl[Ad]=Ac end local gM,cq={},{}for Ae in pairs(dd)do gM[#gM+1]=Ae end
pcall(function()for Af,Ag in ipairs(require(ag.Modules.SquishyRNG).Keys)do cq[Ag]=Af end end)table.sort(gM,function(de,df)
if cq[de]and cq[df]and cq[de]~=cq[df]then return cq[de]<cq[df]end local km,kn=al.price[de],al.price[df]if km and kn and km~=kn then return km<kn end
local ko,kp=kl[de],kl[df]if ko and kp then return ko<kp end if ko then return true end if kp then return false end
return de<df end)ae.rar,ae.pretty,ae.members,ae.rarOrder,ae.n,ae.at=kh,qz,dd,gM,gJ,A()return true end local function kq()
if ae.at==0 or(A()-ae.at)>120 then pcall(z9)end return ae.n>0 end local function Ah(Ai)local qE=T(Ai)return ae.rar[qE]or(ab.name and T(ab.name)==qE and ab.rar)or"?"
end local function Aj()local gN={}local Ak=((e.Best or 0)>0 and next(q.best or{}))and q.best or e.Targets for Al,Am in pairs(Ak)do if Am then gN[#gN+1]=am(Al)end end
table.sort(gN)return gN end local ar={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..K.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function qF()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function gO(qG)if type(makefolder)~="function"then return end local An,Ao=pcall(isfolder,qG)if not(An and Ao)then pcall(makefolder,qG)end
end local function el(qH)if type(isfile)~="function"or type(readfile)~="function"then return nil end local Ap,Aq=pcall(isfile,qH)
if not(Ap and Aq)then return nil end local Ar,As=pcall(readfile,qH)return Ar and As or nil end local function gP(At,Au)
if type(writefile)~="function"then return false end return(pcall(writefile,At,Au))end local function qI(Av)local em={}
if type(listfiles)~="function"then return em end local Aw,qJ=pcall(listfiles,Av)if not Aw or type(qJ)~="table"then return em end
for KC,Ax in ipairs(qJ)do em[#em+1]=tostring(Ax)end return em end local function qK()local gQ={}for KD,Ay in ipairs(qI(ar.cfg))do
local qL=Ay:match("([^/\\]+)%.txt$")if qL then gQ[#gQ+1]=qL end end table.sort(gQ)return gQ end local function Az()
local ac={"V|1"}ac[#ac+1]="N|Every|"..tostring(e.Every)ac[#ac+1]="N|GlazeLead|"..tostring(e.GlazeLead)ac[#ac+1]="N|FpsCap|"..tostring(e.FpsCap)
ac[#ac+1]="N|MemLimit|"..tostring(e.MemLimit)ac[#ac+1]="N|Best|"..tostring(e.Best or 0)for KE,qM in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ac[#ac+1]="S|"..qM.."|"..e[qM]end
do local gR={}for AA,gS in pairs(e.Pets)do local qN=(gS.b and"b"or"")..(gS.g and"g"or"")..(gS.w and"w"or"")..(tonumber(gS.f)==-1 and"k"or"")
if qN~=""then gR[#gR+1]=AA.."|"..qN end end table.sort(gR)ac[#ac+1]="P|-"for KF,AB in ipairs(gR)do ac[#ac+1]="P|"..AB end
end for KG,qO in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ac[#ac+1]="B|"..qO.."|"..(e[qO]and"1"or"0")end local kr=K:GetAttribute("AutoRollRules")if type(kr)=="string"and kr~=""then e.ARrules,e.ARstop=kr,tostring(K:GetAttribute("AutoRollStop")or"")end
if e.ARrules~=""then ac[#ac+1]="S|rules|"..e.ARrules ac[#ac+1]="S|stop|"..e.ARstop end if c.winPos then ac[#ac+1]=("W|%d|%d"):format(c.winPos[1],c.winPos[2])end
if c.togPos then ac[#ac+1]=("G|%d|%d"):format(c.togPos[1],c.togPos[2])end for KH,ks in ipairs({{"T",e.Targets},{"K",e.CrateTicks}})do
local gT={}for AC,AD in pairs(ks[2])do if AD then gT[#gT+1]=AC end end table.sort(gT)ac[#ac+1]=ks[1].."|-"for KI,AE in ipairs(gT)do ac[#ac+1]=ks[1].."|"..AE end
end return table.concat(ac,"\n")end local function AF(kt)if type(kt)~="string"or kt==""then return false end local qP,qQ,qR,qS,en={},false,{},false,nil
for AG in kt:gmatch("[^\n]+")do local aK,ai,aC=AG:match("^(%a)|([^|]*)|?(.*)$")if aK=="N"and ai=="Every"then local ku=tonumber(aC)
if ku and ku>=1 then e.Every=math.floor(ku)end elseif aK=="N"and(ai=="FpsCap"or ai=="MemLimit")then local kv=tonumber(aC)
if kv and kv>=0 then e[ai]=math.floor(kv)end elseif aK=="N"and ai=="Best"then local gU=tonumber(aC)if gU and gU>=0 and gU<=4 then e.Best=math.floor(gU)end
elseif aK=="N"and ai=="GlazeLead"then local gV=tonumber(aC)if gV and gV>=5 and gV<=600 then e.GlazeLead=math.floor(gV)end
elseif aK=="S"and(ai=="TeamNormal"or ai=="TeamFull"or ai=="TeamGlaze"or ai=="TeamWax")then e[ai]=aC elseif aK=="P"and ai~=""then
if not en then en={}end if ai~="-"and aC~=""then en[ai]={b=aC:find("b",1,true)and true or nil,g=aC:find("g",1,true)and true or nil,
w=aC:find("w",1,true)and true or nil,f=aC:find("k",1,true)and-1 or nil}end elseif aK=="B"then if e[ai]~=nil then e[ai]=(aC=="1")end
elseif aK=="S"and ai=="rules"then e.ARrules=aC elseif aK=="S"and ai=="stop"then e.ARstop=aC elseif aK=="W"then
c.winPos={tonumber(ai)or 10,tonumber(aC)or 44}elseif aK=="G"then c.togPos={tonumber(ai)or 10,tonumber(aC)or 300}
elseif aK=="T"and ai~=""then if ai~="-"then qP[ai]=true end qQ=true elseif aK=="K"and ai~=""then if ai~="-"then qR[ai]=true end
qS=true end end if qQ then e.Targets=qP end if qS then e.CrateTicks=qR end if en then e.Pets=en end return true
end local function eo(dg)if not qF()then return false,"this executor cannot write files"end dg=(dg or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")
if dg==""then return false,"give the config a name"end gO(ar.dir)gO(ar.cfg)if not gP(ar.cfg.."/"..dg..".txt",Az())then return false,"could not write the file"end
c.config=dg return true,dg end local function kw(gW)local qT=el(ar.cfg.."/"..gW..".txt")if not qT then return false,"no config called "..tostring(gW)end
if not AF(qT)then return false,"that config looks empty"end c.config=gW return true,gW end local function kx(qU)
gO(ar.dir)gP(ar.auto,qU or"")c.autoload=qU end local function AH()if c.selfPath then return c.selfPath end local gX
for KJ,AI in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",ar.dir})do for KK,qV in ipairs(qI(AI))do local ky=qV:lower()
if ky:sub(-4)==".lua"and(ky:find("sab_farm",1,true)or ky:find("sab farm",1,true))then gX=gX or qV end end end
c.selfPath=gX return gX end ar.stub=[[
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
local function AJ()if not qF()then return false,"this executor cannot write files"end gO("autoexec")if not gP(ar.exec,ar.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local gY=(function()local AK,AL=pcall(function()return game:GetService("TeleportService")end)return AK and AL or nil end)()
local function qW()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local AM=queueonteleport or queue_on_teleport return(pcall(AM,ar.stub))end local function ep(AN)if c.rejoining then return end
c.rejoining=true D("REJOIN ("..AN..")")pcall(gv)if c.autoload then pcall(eo,c.autoload)end local AO=qW()D(AO and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for KL=1,30 do if not gY then break end pcall(function()gY:Teleport(game.PlaceId,K)end)task.wait(10)
end end)end local function AP()local AQ,qX=pcall(function()return game:GetService("GuiService")end)if AQ and qX then
pcall(function()W(qX.ErrorMessageChanged:Connect(function()if e.Rejoin then ep("roblox error message")end end))
end)end pcall(function()local qY=game:GetService("CoreGui")local qZ=qY and qY:WaitForChild("RobloxPromptGui",15)
local q0=qZ and qZ:WaitForChild("promptOverlay",15)if q0 then W(q0 .ChildAdded:Connect(function(AS)if e.Rejoin and tostring(AS.Name):lower():find("errorprompt",1,true)then ep("disconnect prompt")end
end))end end)if gY then pcall(function()W(gY.TeleportInitFailed:Connect(function()c.rejoining=false if e.Rejoin then task.delay(5,function()ep("teleport retry")end)end
end))end)end end local function q1(AT)local q2=c.plot and c.plot:FindFirstChild(AT)if not q2 then return nil,false end
for KM,kz in ipairs(q2:GetChildren())do if kz:IsA("Model")or kz:IsA("BasePart")then return kz,true end end return nil,true
end local function bK()local bL=q1("RolledSquishy")if not bL then return nil end return{model=bL,name=bL.Name,pretty=db(bL,"NameText")or am(T(bL.Name)),
rar=db(bL,"RarityText")or Ah(bL.Name),price=db(bL,"PriceText")}end local function q3(kA)return type(kA)=="string"and(ae.rar[T(kA)]~=nil or zj(kA))
end local function ad()local kB=q1("SquishyEquipped")if kB then c.carrySrc,j.heldAt="model",A()return kB.Name,kB end
local q4=K.Character if q4 then for KN,eq in ipairs(q4:GetDescendants())do if(eq:IsA("Model")or eq:IsA("Tool"))and q3(eq.Name)then
c.carrySrc,j.heldAt="character",A()return eq.Name,eq end end end local gZ=K:GetAttribute("SquishyEquipped")if type(gZ)=="string"and gZ~=""and q3(gZ)and A()>=(c.carryBlind or 0)then
c.carrySrc="attribute"return gZ,nil end c.carrySrc=nil end local function KO()local KP,AU=ad()return AU end local function cr()
local er=bK()local g0=er and zl(er.price)local g1=bn()if g0 and g1 and g1<g0 then return g1,g0 end if er and type(er.price)=="string"and er.price:find("%d")and not g0 then return g1 or 0,math.huge end
end local function cs(AV)d9[#d9+1]=os.date("%H:%M:%S").." "..AV if#d9>40 then table.remove(d9,1)end end local function AW(ct,g2)
if type(ct)~="string"then return end cs(("Roll(%s,%s)"):format(ct,tostring(g2)))if ct:lower():find("crate",1,true)then
j.rolled,j.rolledAt=ct,A()return end ab.seq=ab.seq+1 ab.name,ab.at=ct,A()ab.rar=type(g2)=="string"and g2 or nil
c.rolls=c.rolls+1 if aR(ct)then D(("ROLL %s [%s] = TARGET"):format(ct,tostring(g2)))end end local function AX(cu)
if type(cu)~="table"then return end local g3=cu.butter or cu.itemName if type(g3)~="string"then return end c.gifts=c.gifts+1
ab.gift,ab.giftAt=g3,A()if type(cu.giftId)=="string"then local q5=ag:FindFirstChild("Remotes")local q6=q5 and q5:FindFirstChild("GiftThanks")
if q6 then pcall(function()q6:FireServer(cu.giftId)end)end end cs("Gift("..g3 .." from "..tostring(cu.fromName)..")")
D(("GIFT from %s: %s - it will not be waxed"):format(tostring(cu.fromName),g3))end local function AY()local q7=ag:WaitForChild("Remotes",30)
if not c.alive then return end if not q7 then D("Remotes folder missing - no roll events")return end W(K:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local q8=K:GetAttribute("SquishyEquipped")if type(q8)=="string"and q8~=""then j.heldAt=A()end end))local A4={
SquishyRollAnimation=AW,InitSquishy=function(q9)ab.init,ab.initAt=tostring(q9),A()cs("Init("..tostring(q9)..")")end,
CrateUpdate=function(dh,q_)pcall(zS,dh)pcall(N.learn,dh)if type(dh)=="table"then local AZ=q_==true or(j.rolled~=nil and A()-j.rolledAt<15)or j.waiting
if not AZ then return end local A0=not j.waiting local A1=j.on j.waiting,j.data,j.at=true,dh,A()j.on=(q_==true)
j.title=tostring(dh.title or dh.name or"crate")if j.on and not A1 then j.openedAt,j.byYou=A(),not j.ours if j.onShow then task.spawn(j.onShow)end
end if j.on then cs("CrateWindow open("..j.title..")")elseif A0 then cs("Crate waiting("..j.title..")")D(j.title.." is waiting on your stand")
end else if j.waiting then cs("Crate gone")end j.on,j.waiting,j.data,j.prompt=false,false,nil,nil local A2=j.byYou
j.summonFails,j.ours,j.byYou=0,false,false if j.onGone then task.spawn(j.onGone,A2)end if j.classify then local A3=A()
task.spawn(function()pcall(j.classify,A3)end)end end end,GiftReceived=AX,}for g4,A5 in pairs(A4)do local kC=q7:FindFirstChild(g4)
if kC and kC:IsA("RemoteEvent")then W(kC.OnClientEvent:Connect(A5))elseif g4~="CrateUpdate"and g4~="GiftReceived"then D("remote "..g4 .." missing")end
end end local function kD()local cv=bK()if cv then if aR(cv.name)then return{state="match",shown=cv.pretty,src="pad",info=cv}
end return{state="skip",info=cv,level="idle",text=("on pad: %s [%s] - not ticked"):format(cv.pretty,tostring(cv.rar))}
end if ab.name and(A()-ab.at)<4 then if aR(ab.name)then return{state="match",shown=am(T(ab.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(am(T(ab.name)),tostring(ab.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function g5(A6,A7,A8,A9)
local g6=RaycastParams.new()g6 .FilterType=Enum.RaycastFilterType.Exclude local kE={K.Character}for KQ,A_ in ipairs(A9 or{})do kE[#kE+1]=A_ end
g6 .FilterDescendantsInstances=kE pcall(function()g6 .RespectCanCollide=true end)local ra=ak:Raycast(Vector3 .new(A6,A7+4,A8),Vector3 .new(0,-30,0),g6)
return ra and ra.Position or nil end local function di(rb)local rc=rb:FindFirstChildOfClass("Humanoid")return((rc and rc.HipHeight)or 2)+rb.HumanoidRootPart.Size.Y/2+0.2
end local function kF(Ba,Bb)local kG=Ba:FindFirstChildOfClass("Humanoid")local Bc=A()while A()-Bc<Bb do if kG and(kG.FloorMaterial~=Enum.Material.Air or kG.SeatPart)then return true end
ah(0.05)end return false end local function aG(Bd,kH,kI)local rd=Bd.HumanoidRootPart rd.AssemblyLinearVelocity=Vector3 .new(0,0,0)
rd.CFrame=kI and CFrame.new(kH,Vector3 .new(kI.X,kH.Y,kI.Z))or CFrame.new(kH)end local function cw(br,rf)local cx=aq()
if not cx or not br then return false end local bM=br.Position local g7=math.clamp(math.max(br.Size.X,br.Size.Z)/2+2.2,3,7)
local rg=(rf and rf.MaxActivationDistance)or 10 if g7>rg-2 then g7=math.max(2.5,rg-2)end local es={}local function cy(et)
et=Vector3 .new(et.X,0,et.Z)if et.Magnitude>0.05 then es[#es+1]=et.Unit end end local rh=pW()if rh then cy(rh-bM)end
cy(br.CFrame.LookVector)cy(-br.CFrame.LookVector)cy(br.CFrame.RightVector)cy(-br.CFrame.RightVector)cy(cx.HumanoidRootPart.Position-bM)
if#es==0 then cy(Vector3 .new(0,0,1))end local Be,g8=di(cx),false for KR,Bf in ipairs(es)do local g9=bM+Bf*g7
local kJ=g5(g9 .X,bM.Y,g9 .Z,{br})if kJ and math.abs(kJ.Y-bM.Y)<14 then aG(cx,Vector3 .new(g9 .X,kJ.Y+Be,g9 .Z),bM)
if kF(cx,0.7)then g8=true break end end end if not g8 then aG(cx,bM+es[1]*g7+Vector3 .new(0,3,0),bM)g8=kF(cx,1)
end ah(0.12)return g8 end local function ri(eu)if not eu.Parent or not eu.Enabled then return false end pcall(function()eu:InputHoldBegin()end)
ah(math.max(eu.HoldDuration,0)+0.08)pcall(function()eu:InputHoldEnd()end)return true end local function ao(rj,Bg)
local Bh=A()while A()-Bh<Bg do if rj()then return true end ah(0.05)end return rj()end local function ev(dj,Bi,rk,Bj)
local Bk=c.zapFirst and{"zap","hold"}or{"hold","zap"}for Bl,kK in ipairs(Bk)do if Bl==2 and(Bj or not(dj.Parent and dj.Enabled and(not rk or rk())))then break end
local kL if kK=="hold"then kL=ri(dj)else kL=type(fireproximityprompt)=="function"and dj.Parent~=nil and dj.Enabled and pcall(fireproximityprompt,dj)end
if kL and ao(Bi,1.2)then c.zapFirst=(kK=="zap")return true,kK end end return false end local function rl(kM)local bN=p7()
if not bN or not bN.Enabled then D("buy: nothing on the pad")return false end do local rm,rn=cr()if rm then c.cashFails=(c.cashFails or 0)+1
c.noCashUntil=A()+math.min(8*2^(c.cashFails-1),60)D(("not buying: have $%s, price %s"):format(aw(rm),rn==math.huge and"unreadable"or("$"..aw(rn))))
return false end end local kN=ec(bN)if not kN then D("buy: pad part missing")return false end c.lastBuyAt=A()
local Bm,ro=ab.seq,bn()local rp=aq()local Bn=rp and(rp.HumanoidRootPart.Position-kN.Position).Magnitude>12 cw(kN,bN)
if Bn then ah(0.4)end if not bN.Enabled then D("buy aborted: pad emptied")return false end local dk=kD()if not kM and dk.state~="match"then
D("buy aborted: "..(dk.text or"pad changed"))c.matchSince=nil return false end local kO=dk.info and dk.info.name or(dk.state=="match"and ab.name)or nil
local function Bo()return bN.Enabled and ad()==nil and(kM or kD().state=="match")end local Bp,Bq=ev(bN,function()
return ad()~=nil or((not bN.Enabled)and(kM or ab.seq==Bm))end,Bo,cr()~=nil)if Bp then ao(function()return ad()~=nil end,0.8)
local ew=ad()local rq=bn()c.holding,c.bought,c.cashFails,c.buyMiss=true,c.bought+1,0,0 c.matchSince=nil ab.name,ab.rar,ab.at=nil,nil,A()
D(("BOUGHT %s%s via %s"):format(ew and am(T(ew))or(dk.shown or"?"),(ro and rq)and(" for $"..aw(ro-rq))or"",Bq))
if ew and kO and T(ew)~=T(kO)then D(("note: picked up %s, not %s"):format(ew,kO))end return true end local g_=bK()
if cr()then c.cashFails=c.cashFails+1 c.noCashUntil=A()+math.min(8*2^(c.cashFails-1),60)D(("BUY REFUSED: cash short - have $%s, price %s"):format(aw(bn()),(g_ and g_.price)or"?"))
else c.buyMiss=(c.buyMiss or 0)+1 c.noCashUntil=A()+(c.buyMiss<=3 and 1 or 6)D(("buy did not go through (%s, try %d) - again in %ds"):format(g_ and g_.price or"?",c.buyMiss,c.buyMiss<=3 and 1 or 6))
end return false end local function rr()local ex=ad()if not ex then c.holding=false D("place: hands are empty")
return false end if not aR(ex)then D(("REFUSED TO WAX %s - it is not ticked"):format(am(T(ex))))return false end
for KS=1,e.PlaceTries do local bO=zv()if not bO then D("place: no free station")break end local rs=ec(bO)if rs then
cw(rs,bO)local rt=ad()if not rt then c.holding=false D("place: hands emptied on the way")return false end if not aR(rt)then D("place: what I carry changed, not waxing it")return false end
if bO.Enabled then local Br,Bs=ev(bO,function()return not bO.Enabled end,function()return bO.Enabled end)if Br then
c.holding,c.placed,c.placeFails=false,c.placed+1,0 c.carryBlind,c.attrStale=A()+2.5,0 ab.name,ab.rar,ab.at=nil,nil,A()
D(("WAXED %s #%d at %s via %s"):format(am(T(ex)),c.placed,bO.Parent.Parent.Name,Bs))if q.placed then pcall(q.placed,ex)end
return true end end end ah(0.25)end c.placeFails=c.placeFails+1 if ad()==nil then c.holding=false end D("PLACE FAILED ("..c.placeFails..")")
if c.placeFails>=2 then c.capHit,c.running,c.capAt=true,false,A()c.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(ad()))D(c.capMsg)end return false end function z.place()local Bt=A()while c.alive and z.editing and A()-Bt<25 do ah(0.2)end
if e.Teams and z.placeTeam()~=""then z.placing=true local Bu=A()local Bv=z.current(nil,z.placeTeam())==z.placeTeam()
while c.alive and z.current(nil,z.placeTeam())~=z.placeTeam()and A()-Bu<5 do ah(0.1)end if z.current(nil,z.placeTeam())==z.placeTeam()then
if not(Bv and av.SAB_EARLYWAX~=false)then ah(0.3)end else D("wax team did not come on in time - placing anyway")
end end local Bw,ru=pcall(rr)z.placing=false if not Bw then error(ru,0)end return ru end local function rv(rw)
return type(rw)=="string"and rw:lower():find("crate",1,true)~=nil end local Bx={SABFarmGui=1,SABToggle=1,SABError=1}
local function kP(By)local bP=By while bP do if Bx[bP.Name]then return false end if bP:IsA("ScreenGui")then local Bz,BA=pcall(function()return bP.Enabled end)
return(not Bz)or BA~=false end if bP:IsA("GuiObject")and not bP.Visible then return false end bP=bP.Parent end
return false end local function ha(hb)local dl=""pcall(function()if hb:IsA("TextButton")then dl=hb.Text end end)
if not dl:find("%a")then for KT,hc in ipairs(hb:GetDescendants())do if(hc:IsA("TextLabel")or hc:IsA("TextButton"))and hc.Text:find("%a")then dl=hc.Text break end
end end if not dl:find("%a")then dl=hb.Name end return(dl:lower():gsub("[^%a]",""))end local function BB()local ey,ez
local rx=K:FindFirstChildOfClass("PlayerGui")if not rx then return nil,nil end for KU,eA in ipairs(rx:GetDescendants())do
if eA:IsA("GuiButton")and kP(eA)then local kQ=ha(eA)if kQ:sub(1,4)=="open"and not kQ:find("shop",1,true)then ey=ey or eA end
if kQ:sub(1,7)=="discard"then ez=ez or eA end end end if ey and ez then return ey,ez end if j.on then return ey,ez end
return nil,nil end local kR=(function()local BC,BD=pcall(function()return game:GetService("VirtualInputManager")end)return BC and BD or nil end)()
local function ry(bs,kS)local kT={}local function rz(BE)kT[#kT+1]=BE end if c.tapWay then rz(c.tapWay)end for KV,rA in ipairs({"touch","conn","signal"})do
if rA~=c.tapWay then rz(rA)end end local function rB(BF,...)local BG,kU=pcall(getconnections,BF)if not(BG and type(kU)=="table"and#kU>0)then return false end
local rC,BH,BI=false,{...},select("#",...)for KW,BJ in ipairs(kU)do if pcall(function()BJ:Fire(table.unpack(BH,1,BI))end)then rC=true end
end return rC end local function rD()local rE=Vector3 .new(0,0,0)pcall(function()local rF,rG=bs.AbsolutePosition,bs.AbsoluteSize
rE=Vector3 .new(rF.X+rG.X/2,rF.Y+rG.Y/2,0)end)local kV={Position=rE,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()kV.UserInputType=Enum.UserInputType.Touch end)pcall(function()kV.UserInputState=Enum.UserInputState.End end)
return kV end for KX,bt in ipairs(kT)do local eB=false if bt=="conn"and type(getconnections)=="function"then if rB(bs.MouseButton1Click)then
eB=true if ao(kS,1.5)then c.tapWay=bt return true,bt end end eB=rB(bs.Activated,rD(),1)elseif bt=="signal"and type(firesignal)=="function"then
if pcall(firesignal,bs.MouseButton1Click)then if ao(kS,1.5)then c.tapWay=bt return true,bt end end eB=pcall(firesignal,bs.Activated,rD(),1)
elseif bt=="touch"and kR then eB=pcall(function()local rH,rI=bs.AbsolutePosition,bs.AbsoluteSize local rJ=0 local rK=bs:FindFirstAncestorWhichIsA("ScreenGui")
local BK,BL=pcall(function()return rK and rK.IgnoreGuiInset end)if not(BK and BL)then pcall(function()rJ=game:GetService("GuiService"):GetGuiInset().Y end)
end local rL,rM=rH.X+rI.X/2,rH.Y+rI.Y/2+rJ kR:SendMouseButtonEvent(rL,rM,0,true,game,1)task.wait(0.06)kR:SendMouseButtonEvent(rL,rM,0,false,game,1)
end)end if eB and ao(kS,1.5)then c.tapWay=bt return true,bt end end return false end j.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function kW(rN)local eC=rN.Parent while eC and eC~=c.plot do if j.NOT[eC.Name]then return false end eC=eC.Parent
end local kX=(rN.ActionText or""):lower()if kX:find("roll",1,true)or kX:find("place",1,true)or kX:find("sell",1,true)then return false end
return true end local function rO()if j.prompt and j.prompt.Parent and j.prompt.Enabled then return j.prompt end
if not c.plot then return nil end local rP=c.plot:FindFirstChild("CrateStand")local eD if rP then for KY,hd in ipairs(rP:GetDescendants())do
if hd:IsA("ProximityPrompt")and hd.Enabled and kW(hd)then eD=hd break end end end if not eD then for KZ,bQ in ipairs(c.plot:GetDescendants())do
if bQ:IsA("ProximityPrompt")and bQ.Enabled and kW(bQ)then local rQ=bQ:FindFirstAncestorWhichIsA("Model")local BM=((bQ.ActionText or"").." "..(bQ.ObjectText or"").." "..bQ.Name.." "..(rQ and rQ.Name or"")):lower()
if BM:find("crate",1,true)then eD=bQ break end end end end j.prompt=eD return eD end local function kY()if j.on then return true end
local eE=rO()if not eE then j.summonFails=j.summonFails+1 j.lastFail=A()D("crate: cannot find where to open "..j.title.." - open it once by hand")
return false end local rR=ec(eE)if rR then cw(rR,eE)end j.ours=true ev(eE,function()return j.on end)if ao(function()return j.on end,3)then
j.summonFails=0 return true end j.ours=false j.summonFails=j.summonFails+1 j.lastFail=A()D("crate: pressed "..gq(eE).." but no window came up")
return false end do local function BN(rS)local dm=rS.Parent while dm and dm:IsA("GuiObject")do local rT,rU=false,false
for K0,eF in ipairs(dm:GetDescendants())do if eF~=rS and eF:IsA("GuiButton")and ha(eF):sub(1,7)=="discard"then rT=true end
if eF:IsA("TextLabel")then local kZ=eF.Text:lower()if kZ:find("crate",1,true)or kZ:find("can contain",1,true)or kZ:find("cost",1,true)then rU=true end
end if rT and rU then return dm end end dm=dm.Parent end end function j.findWin()if j.win and j.win.Parent then return j.win end
local rV=K:FindFirstChildOfClass("PlayerGui")if not rV then return nil end for K1,he in ipairs(rV:GetDescendants())do
if he:IsA("GuiButton")and not he:FindFirstAncestor("SABFarmGui")and ha(he):sub(1,4)=="open"then local k0=BN(he)
if k0 then j.win=k0 return k0 end end end end local function BO(BP)for K2,hf in ipairs(BP:GetDescendants())do
if hf:IsA("GuiButton")then local rW,k1=ha(hf),hf.Name:lower()if rW=="x"or rW=="close"or k1=="x"or k1:find("close",1,true)or k1:find("exit",1,true)then return hf end
end end end j.onShow=function()j.win=nil j.findWin()end j.onGone=function(BQ)task.wait(BQ and 4 or 1.2)if j.on or j.waiting then return end
local hg=j.findWin()if not hg or not kP(hg)then return end local rX=BO(hg)if rX and ry(rX,function()return not kP(hg)end)then return end
D("the crate window is still open - tap its X")end end local function eG(hh)if not kY()then return false end local rY=A()-(j.openedAt or 0)
if rY<0.6 then ah(0.6-rY)end local k2=j.title local BR,BS=BB()local rZ=hh and BR or BS if not rZ then j.lastFail=A()
c.crateFails=c.crateFails+1 D(("crate: no %s button found in %s"):format(hh and"Open"or"Discard",k2))return false
end local BT=ad()local BU,K3=ry(rZ,function()return(not j.on)or(ad()~=nil and ad()~=BT)end)if not BU then j.lastFail=A()
c.crateFails=c.crateFails+1 D("crate: could not press "..(hh and"Open"or"Discard").." (no working tap method)")
return false end c.crateFails=0 if hh then c.crates=c.crates+1 ao(function()return ad()~=nil end,1.5)local r0=ad()
D(("OPENED %s -> %s"):format(k2,r0 and am(T(r0))or"?"))else D("discarded "..k2 .." (nothing ticked in it)")end
return true end j.calls={}function j.saw(BV,...)local BW=select("#",...)j.calls[#j.calls+1]={t=A(),m=BV,n=BW,args={...},data=j.data,
crate=j.data and j.data.name,title=j.title,rar=j.data and j.data.rarity}if#j.calls>12 then table.remove(j.calls,1)end
end function j.slot(aL,bu)local bR=type(aL)if(bR=="string"or bR=="number")and type(bu.data)=="table"then for r1,k3 in pairs(bu.data)do
if k3==aL and type(r1)=="string"and(type(k3)=="string"or type(k3)=="number")then return{__slot="f:"..r1}end end
end if bR=="string"then if bu.crate and aL==bu.crate then return{__slot="crate"}end if bu.title and aL==bu.title then return{__slot="title"}end
if bu.rar and aL==bu.rar then return{__slot="rarity"}end return aL end if bR=="number"or bR=="boolean"or bR=="nil"then return aL end
if bR=="table"then local r2={}for BX,r3 in pairs(aL)do if type(r3)=="table"then return nil,"nested table"end local BY,r4=j.slot(r3,bu)
if r4 then return nil,r4 end r2[BX]=BY end return r2 end local BZ,B0=pcall(function()return aL:IsA("Instance")end)
if BZ and B0 then if aL==K then return{__slot="player"}end if c.plot and aL==c.plot then return{__slot="plot"}end
local hi=c.plot and c.plot:FindFirstChild("CrateStand")if hi and aL==hi then return{__slot="stand"}end if hi and aL.Parent==hi then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..bR..")"end function j.resolve(hj)if type(hj)~="table"then return hj end
local aZ=hj.__slot if aZ and aZ:sub(1,2)=="f:"then return j.data and j.data[aZ:sub(3)]end if aZ=="crate"then return j.data and j.data.name end
if aZ=="title"then return(j.data and j.data.title)or j.title end if aZ=="rarity"then return j.data and j.data.rarity end
if aZ=="player"then return K end if aZ=="plot"then return c.plot end if aZ=="stand"or aZ=="model"then local k4=c.plot and c.plot:FindFirstChild("CrateStand")
if aZ=="stand"or not k4 then return k4 end for K4,r5 in ipairs(k4:GetChildren())do if rv(r5 .Name)then return r5 end end
return nil end local r6={}for B1,B2 in pairs(hj)do r6[B1]=j.resolve(B2)end return r6 end function j.classify(k5)
if j.directOff then return end local hk={}for K5,k6 in ipairs(j.calls)do if k6 .t<=k5+0.05 and k5-k6 .t<=6 then hk[#hk+1]=k6 end
end if#hk==0 then return end if not ao(function()return(j.heldAt or 0)>=k5-1 end,2.5)then return end local eH={}
for K6,eI in ipairs(hk)do local r7={}for r8=1,eI.n do local B3,r9=j.slot(eI.args[r8],eI)if r9 then D("crate call has "..r9 .." - keeping the button method")
return end r7[r8]=B3 end eH[#eH+1]={m=eI.m,n=eI.n,args=r7}end local k7=j.learned j.learned={seq=eH,mode=k7 and k7 .mode or nil}
al.dirty=true if not k7 then D(("learned how to open crates directly (%d call%s)"):format(#eH,#eH==1 and""or"s"))end
end function j.replay()local r_=j.learned local sa=ag:FindFirstChild("Remotes")local k8=sa and sa:FindFirstChild("CrateAction")
if not(r_ and k8)then return false end local sb=table.unpack or unpack j.replaying=true for K7,eJ in ipairs(r_.seq)do
local k9={}for sc=1,eJ.n do k9[sc]=j.resolve(eJ.args[sc])end task.spawn(function()pcall(function()if eJ.m=="InvokeServer"then k8:InvokeServer(sb(k9,1,eJ.n))
else k8:FireServer(sb(k9,1,eJ.n))end end)end)task.wait(0.2)end j.replaying=false return true end function j.esc(B4)return(B4:gsub("[%%|;=,\n]",function(B5)return("%%%02X"):format(B5:byte())end))end
function j.enc(cz)local hl=type(cz)if hl=="string"then return"s"..j.esc(cz)end if hl=="number"then return"n"..tostring(cz)end
if hl=="boolean"then return cz and"b1"or"b0"end if hl=="nil"then return"z"end if cz.__slot then return"k"..cz.__slot end
local k_={}for B6,B7 in pairs(cz)do k_[#k_+1]=j.enc(B6).."="..j.enc(B7)end return"t"..table.concat(k_,",")end
function j.dec(sd)local eK,eL=sd:sub(1,1),sd:sub(2)local function B8(B9)return(B9:gsub("%%(%x%x)",function(B_)return string.char(tonumber(B_,16))end))end
if eK=="s"then return B8(eL)end if eK=="n"then return tonumber(eL)end if eK=="b"then return eL=="1"end if eK=="k"then return{__slot=eL}end
if eK=="t"then local se={}for Ca in eL:gmatch("[^,]+")do local sf,Cb=Ca:match("^(.-)=(.*)$")if sf then local sh=j.dec(sf)
if sh~=nil then se[sh]=j.dec(Cb)end end end return se end return nil end function j.goneOrNew(Cc)return function()
if not j.waiting then return true end local sj=ad()return sj~=nil and sj~=Cc end end function j.near()local sk=ag:FindFirstChild("Remotes")
local la=sk and sk:FindFirstChild("CrateAction")local hm=aq()local lb=c.plot and c.plot:FindFirstChild("CrateStand")
local lc=lb and lb:FindFirstChild("Spot")if not(la and hm and lc)then D(("crate: cannot open %s right now (%s)"):format(tostring(j.title),
not la and"no CrateAction remote"or not hm and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local ld=hm.HumanoidRootPart local hn=ld.CFrame local sl,le=j.title,"no answer"local Cd=ad()local sm=lb:FindFirstChild("Holder")
local function sn()if not sm then return j.waiting or j.on end for K8,Ce in ipairs(sm:GetChildren())do if Ce:IsA("Model")then return true end end
return false end for Cf=1,3 do if not(j.waiting or j.on)or not sn()then j.waiting,j.on,j.quietUntil=false,false,A()+4
return true,"already gone"end if(ld.Position-lc.Position).Magnitude>8 then cw(lc,j.prompt)end ah(0.12+0.15*Cf)
local ba={}j.replaying=true task.spawn(function()ba.ok,ba.v=pcall(function()return la:InvokeServer("open")end)
ba.done=true end)ao(function()return ba.done end,6)j.replaying=false local cA=ba.v if ba.done and ba.ok and type(cA)=="table"and cA.ok then
c.crates,j.fails,j.nearFails=c.crates+1,0,0 j.waiting,j.on,j.quietUntil=false,false,A()+4 D(("OPENED %s -> %s (no window)"):format(sl,cA.prize and am(T(tostring(cA.prize)))or"?"))
ao(function()local so=ad()return so~=nil and so~=Cd end,1.5)if(ld.Position-hn.Position).Magnitude>8 then pcall(function()aG(hm,hn.Position,hn.Position+hn.LookVector)end)end
return true,"opened"end le=(ba.done and ba.ok and type(cA)=="table")and tostring(cA.reason or"refused, no reason given")
or(ba.done and("error: "..tostring(cA))or"no answer in 6s")ah(0.3)if not sn()then j.waiting,j.on,j.quietUntil=false,false,A()+4
return true,"already gone"end end j.nearFails=(j.nearFails or 0)+1 D(("crate: the server would not open %s next to the stand (%s)"):format(sl,le))
return false,le end j.GIVEUP=600 function j.drop()local sp=ag:FindFirstChild("Remotes")local sq=sp and sp:FindFirstChild("CrateAction")
local sr=c.plot and c.plot:FindFirstChild("CrateStand")local lf=sr and sr:FindFirstChild("Spot")local ss=aq()
if lf and ss and(ss.HumanoidRootPart.Position-lf.Position).Magnitude>8 then cw(lf,j.prompt)ah(0.3)end local lg,bv=false,nil
if sq then lg,bv=pcall(function()return sq:InvokeServer("discard")end)end D(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(j.title),math.floor(j.GIVEUP/60),(lg and type(bv)=="table"and bv.ok)and"done"or("answer: "..tostring(type(bv)=="table"and(bv.reason or bv.ok)or bv))))
j.waiting,j.on,j.quietUntil=false,false,A()+4 j.summonFails,j.nearFails,j.lastFail,j.at,j.prompt=0,0,0,nil,nil
if not(lg and type(bv)=="table"and bv.ok)then eG(false)end end function j.smart()local lh=j.title if(j.nearFails or 0)<3 then
local Cg=j.near()if Cg then return true end if j.nearFails>=3 then D("opening next to the stand failed 3 times - trying the older ways")end
end local cB=j.learned if cB then local li=ad()if j.on then j.replay()if ao(j.goneOrNew(li),3.5)then c.crates=c.crates+1
D("OPENED "..lh.." (direct)")return true end else if cB.mode~="window"then j.replay()if ao(j.goneOrNew(li),3.5)then
c.crates,j.fails=c.crates+1,0 if cB.mode~="direct"then cB.mode,al.dirty="direct",true D("crates now open directly - the window never comes up")
end D("OPENED "..lh.." (direct, no window)")return true end end if kY()then j.replay()if ao(j.goneOrNew(li),3.5)then
c.crates,j.fails=c.crates+1,0 if cB.mode~="window"then cB.mode,al.dirty="window",true D("crates need their window up first - it shows briefly")
end D("OPENED "..lh.." (direct, window up)")return true end end end j.fails=(j.fails or 0)+1 j.lastBad,j.learned,al.dirty=cB,nil,true
if j.fails>=3 then j.directOff=true D("direct crate opening failed 3 times - using the button for now")else D("the learned crate call did not work - back to pressing Open")
end end return eG(true)end function E.snap()return{rules=K:GetAttribute("AutoRollRules"),stop=K:GetAttribute("AutoRollStop"),
on=K:GetAttribute("AutoRollOn"),main=K:GetAttribute("AutoRoll")}end E.cache={}function E.watchCache()E.cache=E.snap()
for Ch,su in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do W(K:GetAttributeChangedSignal(su):Connect(function()E.cache[Ch]=K:GetAttribute(su)end))
end end function E.isOn()return K:GetAttribute("AutoRollOn")==true end function E.saw(Ci,...)local ho=E.cache
local Cj={m=Ci,n=select("#",...),args={...},before={rules=ho.rules,stop=ho.stop,on=ho.on,main=ho.main}}task.delay(1.5,function()
if c.alive then pcall(E.learnOne,Cj)end end)end function E.learnOne(eM)local aD,eN=E.snap(),eM.before local hp=(aD.rules~=eN.rules)or(aD.stop~=eN.stop)
local sv=(aD.on~=eN.on)or(aD.main~=eN.main)if not hp and not sv then return end local sx={}for sy=1,eM.n do local aS=eM.args[sy]
local cC=type(aS)if cC=="string"and aS~=""and aS==aD.rules then aS={__slot="rules"}elseif cC=="string"and aS~=""and hp and aS==aD.stop and aD.stop~=eN.stop then aS={__slot="stop"}
elseif cC=="table"then local sz={}for Ck,dn in pairs(aS)do if type(dn)=="table"or(type(dn)=="userdata")then E.msg="Auto Roll sends something I cannot repeat"return
end sz[Ck]=(type(dn)=="string"and dn~=""and dn==aD.rules)and{__slot="rules"}or dn end aS=sz elseif cC~="string"and cC~="number"and cC~="boolean"and cC~="nil"then
if aS==K then aS={__slot="player"}else E.msg="Auto Roll sends something I cannot repeat"return end end sx[sy]=aS
end local dp={m=eM.m,n=eM.n,args=sx}if hp then local lj=false for Cl=1,dp.n do local eO=dp.args[Cl]if type(eO)=="table"and eO.__slot=="rules"then lj=true end
if type(eO)=="table"and not eO.__slot then for K9,sA in pairs(eO)do if type(sA)=="table"and sA.__slot=="rules"then lj=true end end
end end if lj then E.rec.rules={dp}else table.insert(E.rec.rules,dp)if#E.rec.rules>60 then table.remove(E.rec.rules,1)end
end end if sv then if aD.on==true then E.rec.on=dp else E.rec.off=dp end e.AutoRoll=(aD.on==true)end if aD.rules and aD.rules~=""then e.ARrules,e.ARstop=aD.rules,aD.stop or""end
al.dirty=true E.msg=""D(("learned an Auto Roll %s message"):format(hp and"choices"or(aD.on and"on"or"off")))end
function E.resolve(dq)if type(dq)~="table"then return dq end if dq.__slot=="rules"then return e.ARrules~=""and e.ARrules or K:GetAttribute("AutoRollRules")end
if dq.__slot=="stop"then return e.ARstop~=""and e.ARstop or K:GetAttribute("AutoRollStop")end if dq.__slot=="player"then return K end
local sB={}for Cm,Cn in pairs(dq)do sB[Cm]=E.resolve(Cn)end return sB end function E.replay(sC,Co)local sD=table.unpack or unpack
for K_,eP in ipairs(Co)do local lk={}for sE=1,eP.n do lk[sE]=E.resolve(eP.args[sE])end E.replaying=true pcall(function()
if eP.m=="InvokeServer"then task.spawn(function()pcall(function()sC:InvokeServer(sD(lk,1,eP.n))end)end)else sC:FireServer(sD(lk,1,eP.n))end
end)E.replaying=false task.wait(0.25)end end function E.apply(sF,Cp)if E.busy or not c.alive then return end E.busy=true
pcall(function()local sG=ag:FindFirstChild("Remotes")local ll=sG and sG:FindFirstChild("AutoRollAction")if not ll then E.msg="this game has no AutoRollAction"return end
local bS=e.AutoRoll if bS and e.ARrules~=""and K:GetAttribute("AutoRollRules")~=e.ARrules then if#E.rec.rules==0 then
E.msg="pick your Auto Roll choices once in the game's menu so I can learn them"D(E.msg)else E.replay(ll,E.rec.rules)
if ao(function()return K:GetAttribute("AutoRollRules")==e.ARrules end,4)then D("Auto Roll choices put back")else
E.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"D(E.msg)end end end if bS==E.isOn()or(not bS and not Cp)then return end
local hq=bS and E.rec.on or E.rec.off if not hq then local eQ=bS and E.rec.off or E.rec.on local sH=eQ~=nil for Cq=1,eQ and eQ.n or 0 do
if type(eQ.args[Cq])=="boolean"then sH=false end end if sH then hq=eQ end end if not hq then E.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(bS and"on"or"off")
D(E.msg)return end E.replay(ll,{hq})if ao(function()return E.isOn()==bS end,4)then E.msg=""D(("Auto Roll switched %s%s"):format(bS and"ON"or"OFF",sF and(" ("..sF..")")or""))
else E.msg="Auto Roll did not switch - do it once in the game so I can relearn it"D(E.msg)end end)E.busy=false
end o.HS=game:GetService("HttpService")o.uid=(function()local Cr,Cs=pcall(function()return K.UserId end)return Cr and Cs or 0 end)()
o.buyMsg,o.wishMsg,o.wishN="","",0 function o.info()if o.I then return o.I end local Ct,lm=pcall(function()return require(ag:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if Ct and type(lm)=="table"and type(lm.Pets)=="table"then o.I=lm end return o.I end function o.order()if o.list then return o.list end
local bT=o.info()if not bT then return{}end local cD={}if type(bT.Order)=="table"and#bT.Order>0 then for La,sI in ipairs(bT.Order)do if bT.Pets[sI]then cD[#cD+1]=sI end end
else for Cu in pairs(bT.Pets)do cD[#cD+1]=Cu end table.sort(cD,function(Cv,Cw)return(bT.Pets[Cv].price or 0)<(bT.Pets[Cw].price or 0)end)
end o.list=cD return cD end function o.nice(sJ,ln)local sK=o.info()local sL=sK and sK.Pets[sJ]return((ln and ln~="")and(ln.." ")or"")..(sL and sL.displayName or tostring(sJ))
end function o.data()local hr=K:GetAttribute("PetsData")if type(hr)~="string"then return nil end if hr==o.rawD then return o.lastD end
local Cx,eR=pcall(function()return o.HS:JSONDecode(hr)end)eR=(Cx and type(eR)=="table")and eR or nil o.rawD,o.lastD=hr,eR
return eR end function o.pen()return ag:FindFirstChild("PetMeadowSpawns")end function o.srv()return ak:GetServerTimeNow()end
function o.money()local lo=K:FindFirstChild("MoneyValue")if lo and type(lo.Value)=="number"then return lo.Value end
return bn()or 0 end function o.wishes()local sM=o.pen()local sN=sM and sM:GetAttribute("Wishes")local lp,sO={},o.srv()
if type(sN)~="string"then return lp end local Cy,sP=pcall(function()return o.HS:JSONDecode(sN)end)if Cy and type(sP)=="table"then
for Cz,lq in pairs(sP)do if type(lq)=="number"and lq>sO then lp[Cz]=lq-sO end end end return lp end function o.call(...)
local sQ=ag:FindFirstChild("Remotes")local sR=sQ and sQ:FindFirstChild("PetRequest")if not sR then return nil end
local sS=table.pack(...)local cE={}task.spawn(function()cE.ok,cE.v=pcall(function()return sR:InvokeServer(table.unpack(sS,1,sS.n))end)
cE.done=true end)local CA=A()while not cE.done and A()-CA<6 do task.wait(0.05)end if cE.done and cE.ok then return cE.v end
return nil end function o.want(CB)return e.Pets[CB]end function o.closeNaming(lr)local sU=pcall(function()local sT=K:FindFirstChild("PlayerScripts")
local CC=sT and sT:FindFirstChild("Naming",true)require(CC).close()end)ah(0.5)if lr.Visible then pcall(function()local sV=lr:FindFirstChild("NameBox",true)if sV then sV:ReleaseFocus()end end)
lr.Visible=false sU=false end return sU end function o.skipNaming()o.namingUntil=A()+10 if o.namingOn then return end
o.namingOn=true task.spawn(function()while c.alive and A()<o.namingUntil do local sW=K:FindFirstChildOfClass("PlayerGui")
local sX=sW and sW:FindFirstChild("MainGui")local hs=sX and sX:FindFirstChild("PetNameGui")if hs and hs.Visible then
ah(0.4)if hs.Visible then o.namingShut=(o.namingShut or 0)+1 pcall(o.closeNaming,hs)break end end ah(0.25)end
o.namingOn=false end)end function o.buyTick()if not e.PetBuy then o.buyMsg="auto adopt is off"return end local ls,sY,ht=o.info(),o.pen(),o.data()
if not(ls and sY and ht)then o.buyMsg="pet data not loaded yet"return end o.tryAt=o.tryAt or{}local eS,lt=#(ht.pets or{}),tonumber(ht.maxOwned)or 60
local CD,sZ,eT=o.srv(),{},nil for Lb,a0 in ipairs(sY:GetChildren())do sZ[a0 .Name]=true local cF,hu=a0:GetAttribute("Pet"),a0:GetAttribute("Variant")or""
local lu=cF and o.want(cF)if lu and lu.b and ls.Pets[cF]and(not lu.g or hu=="Big")and y.wantMore(cF,hu,ht)and not a0:GetAttribute("A_"..o.uid)
and(tonumber(a0:GetAttribute("ExpiresAt"))or 0)>CD+1 and A()>=(o.tryAt[a0 .Name]or 0)then local eU,s0=o.nice(cF,hu),ls.Pets[cF].price or 0
if eS>=lt then eT=("%s is in the pen, but you have %d/%d pets"):format(eU,eS,lt)o.tryAt[a0 .Name]=A()+15 elseif o.money()<s0 then
eT=("%s is in the pen - need $%s"):format(eU,aw(s0))o.tryAt[a0 .Name]=A()+5 else o.tryAt[a0 .Name]=A()+8 local bU=o.call("adopt",a0 .Name)
if type(bU)=="table"and bU.ok then eS=eS+1 o.buys=(o.buys or 0)+1 o.recent=o.recent or{}local CE=type(bU.pet)=="table"and bU.pet or{}
table.insert(o.recent,{id=tostring(CE.id or("?"..A())),name=cF,variant=hu,at=A()})if#o.recent>30 then table.remove(o.recent,1)end
D("ADOPTED "..eU)o.skipNaming()eT="adopted "..eU else local s1=type(bU)=="table"and tostring(bU.reason or"no reason given")or"no answer"
D(("adopt %s failed: %s"):format(eU,s1))eT="adopt failed: "..s1 if type(bU)=="table"and bU.bagFull then o.tryAt[a0 .Name]=A()+60 end
end end end end for s2 in pairs(o.tryAt)do if not sZ[s2]then o.tryAt[s2]=nil end end o.buyMsg=eT or("watching the pen (%d/%d pets)"):format(eS,lt)
end function o.stacks()local s3=o.pen()local CG=s3 and s3:GetAttribute("WishStacks")local CH,s4=pcall(function()return o.HS:JSONDecode(CG)end)
return(CH and type(s4)=="table")and s4 or{}end function o.stackTick(CI,CJ)local hv=o.info()local s5=(type(hv.Wish)=="table"and tonumber(hv.Wish.maxStacks))or 1
if s5<=1 then return end local CK=o.stacks()o.stackTry=o.stackTry or{}for Lc,a1 in ipairs(o.order())do local s6=o.want(a1)
local hw=tonumber(CK[a1])or 1 if s6 and s6 .w and CI[a1]and hw<s5 and y.wantMore(a1,"",CJ)and A()>=(o.stackTry[a1]or 0)then
local CL,hx=pcall(hv.wishPrice,a1,hw+1)hx=CL and tonumber(hx)or((hv.Pets[a1].price or 0)*2*3^hw)o.stackTry[a1]=A()+5
if hx<=o.money()*0.01 then local s7=o.call("wish",a1)if type(s7)=="table"and s7 .ok then o.wishN=o.wishN+1 D(("WISH x%d on %s ($%s)"):format(hw+1,o.nice(a1),aw(hx)))
else o.stackTry[a1]=A()+60 end return end end end end function o.wishTick()if not e.PetWish then o.wishMsg="auto wish is off"return end
local hy=o.info()if not(hy and o.pen())then o.wishMsg="pet data not loaded yet"return end o.wishTry,o.wishWhy=o.wishTry or{},o.wishWhy or{}
local bV,lv,bW=o.wishes(),0,nil local CM=(type(hy.Wish)=="table"and hy.Wish.cashShare)or 2 local s8=o.data()for Ld,aH in ipairs(o.order())do
local s9=o.want(aH)if s9 and s9 .w and y.wantMore(aH,"",s8)then lv=lv+1 if not bV[aH]and A()>=(o.wishTry[aH]or 0)then
local lw=tonumber(K:GetAttribute("PetWishCredits"))or 0 local lx=math.floor((hy.Pets[aH].price or 0)*CM)if lw<=0 and o.money()<lx then
o.wishTry[aH]=A()+10 bW=("need $%s to wish for %s"):format(aw(lx),o.nice(aH))o.wishWhy[aH]=bW else o.wishTry[aH]=A()+3
local CN=lw>0 and"wishCredit"or"wish"local hz=o.call(CN,aH)if type(hz)=="table"and hz.ok then o.wishN,o.wishWhy[aH]=o.wishN+1,nil
D(("WISHED for %s (%s)"):format(o.nice(aH),lw>0 and"free wish"or("$"..aw(lx))))else local ly=type(hz)=="table"and tostring(hz.reason or"no reason given")or"no answer"
if ly:lower():find("already",1,true)then o.wishTry[aH]=A()+2 else D(("wish %s failed: %s"):format(o.nice(aH),ly))bW="wish failed: "..ly end
end end end end end pcall(o.stackTick,bV,s8)if not bW then for Le,hA in ipairs(o.order())do local s_=o.want(hA)
if s_ and s_.w and not bV[hA]and o.wishWhy[hA]then bW=o.wishWhy[hA]break end end end if not bW then local dr={}
for Lf,eV in ipairs(o.order())do local ta=o.want(eV)local tb=tonumber(o.stacks()[eV])or 1 if ta and ta.w and bV[eV]then dr[#dr+1]=("%s%s %dm"):format(o.nice(eV),tb>1 and(" x"..tb)or"",math.ceil(bV[eV]/60))end
end local hB for Lg,hC in ipairs(o.order())do local td=o.want(hC)if td and td.w and bV[hC]and(not hB or bV[hC]<hB)then hB=bV[hC]end
end bW=lv==0 and"no pet has WISH ticked"or(#dr==0 and"running: none yet")or(#dr<=3 and("running: "..table.concat(dr,", ")))
or("%d running, the next one ends in %dm"):format(#dr,math.ceil((hB or 0)/60))end o.wishMsg=bW end z.switches,z.glazed,z.finished=0,0,0
z.done,z.doneN,z.later={},0,{}function z.teams()local lz=o.data()return(lz and lz.teams)or{},lz end function z.current(ds,te)
ds=ds or o.data()if not ds then return""end local lA local tf={}for Lh,CO in ipairs(ds.equipped or{})do tf[tostring(CO)]=true end
for Li,hD in ipairs(ds.teams or{})do local th=hD.pets or{}local lB=#th==#(ds.equipped or{})if lB then for Lj,CP in ipairs(th)do if not tf[tostring(CP)]then lB=false break end end end
if lB then if te==nil or hD.name==te then return hD.name end lA=lA or hD.name end end return lA or""end function z.equip(hE)
local CQ,CS=z.teams()local lC for CT,CU in ipairs(CQ)do if CU.name==hE then lC=CT break end end if not lC then z.msg="no saved team called "..tostring(hE)return false end
if z.current(CS,hE)==hE then return true end for Lk=1,4 do local ti=o.call("teamEquip",lC)if type(ti)=="table"and ti.ok then
z.switches=z.switches+1 return true end task.wait(0.4)end return false end function z.left(CV)local tj=CV:FindFirstChild("SquishyPlaceHolder")
local tk=tj and tj:FindFirstChild("TimerGui")local tl=tk and tk:FindFirstChildWhichIsA("TextLabel",true)local lD=tl and tl.Text
if type(lD)~="string"or lD:find("-",1,true)then return nil end local lE,tm,tn=lD:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not lE then return nil end local to=tn~=""and(tonumber(lE)*3600+tonumber(tm)*60+tonumber(tn))or(tonumber(lE)*60+tonumber(tm))
return to>0 and to or nil end function z.waxes()local eW={}local tp=c.plot and c.plot:FindFirstChild("WaxStations")
if not tp then return eW end local tq=o.srv()for Ll,bc in ipairs(tp:GetChildren())do local lF=tonumber(bc:GetAttribute("PourEnd"))
local tr=bc:GetAttribute("PourOwner")if bc:GetAttribute("HasSquishy")and bc:GetAttribute("PourId")and(tr==nil or tr==o.uid)then
local lG=z.left(bc)local ts=lG and(tq+lG)or((lF and lF>tq)and lF or nil)if ts then local tt,tu=bc:FindFirstChild("SquishyPlaceHolder"),"?"
if tt then for Lm,tv in ipairs(tt:GetChildren())do if tv:IsA("Model")then tu=tv.Name break end end end local CW=tostring(bc:GetAttribute("Helpers")or"")
local lH=0 for Ln in CW:gmatch("%d+")do lH=lH+1 end eW[#eW+1]={st=bc,ends=ts,sure=lG~=nil,id=bc:GetAttribute("PourId"),name=tu,helps=lH,
long=bc:GetAttribute("PourLong")==true}end end end table.sort(eW,function(CX,CY)return CX.ends<CY.ends end)return eW
end function z.glazeCount()local tw=ag:FindFirstChild("Remotes")local tx=tw and tw:FindFirstChild("EditStack")
if not tx then return nil end local CZ,eX=pcall(function()return tx:InvokeServer("State",nil)end)if not(CZ and type(eX)=="table"and type(eX.state)=="table")then return nil end
local lI,lJ=0,{}for Lo,hF in ipairs(eX.state.entries or{})do if hF.glaze and hF.glaze~=""then lI=lI+1 lJ[hF.glaze]=(lJ[hF.glaze]or 0)+1 end
end return lI,lJ,#(eX.state.entries or{}),eX.state.capacity end function z.finishedOne(hG,eY)z.finished=z.finished+1
task.wait(6)local eZ,C0,ty,C1=z.glazeCount()if eY and z.gSeen and z.gSeen>eY then eY=z.gSeen end if eZ then z.gSeen=eZ end
if eZ and eY and eZ>eY then z.glazed=z.glazed+1 local lK={}for C2,C3 in pairs(C0)do lK[#lK+1]=C2 .." "..C3 end
D(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(am(T(hG.name)),hG.st.Name,eZ,table.concat(lK,", ")))
else D(("wax done on station %s: %s, no glaze%s"):format(hG.st.Name,am(T(hG.name)),ty and(" (stack "..ty.."/"..tostring(C1)..")")or""))
end end function z.tail()return tonumber(av.SAB_GLAZETAIL)or 7 end function z.placeTeam()if av.SAB_GLAZEPLACE==true and e.TeamGlaze~=""then return e.TeamGlaze end
return e.TeamWax end function z.lead()local tz=av.SAB_GLAZELEAD if tz==false then return e.GlazeLead end return math.min(e.GlazeLead,tonumber(tz)or 4)
end function z.tick()z.list=z.waxes()if z.editing and A()-(z.editingSince or A())>120 then z.editing=false end
if z.editing then z.msg="rebuilding teams..."return end if not e.Teams then z.want,z.msg="","auto teams is off"return end
local cG=o.srv()local aM=z.glazeFor if aM then local e0=aM.st local tA=e0 .Parent and e0:GetAttribute("HasSquishy")and e0:GetAttribute("PourId")==aM.id
local tB=tA and z.left(e0)if tB then aM.ends=cG+tB end if not tA then z.glazeFor,z.afterUntil=nil,A()+z.tail()
if not z.done[aM.id or"?"]then z.done[aM.id or"?"],z.doneN=true,z.doneN+1 if z.doneN>400 then z.done,z.doneN={[aM.id or"?"]=true},1 end
local C4=aM.before task.spawn(function()pcall(z.finishedOne,aM,C4)end)end elseif aM.ends-cG>z.lead()*3+60 or cG>aM.ends+90 then
z.glazeFor,z.afterUntil=nil,A()+1.5 z.later[aM.id or"?"]=A()+120 D(("station %s is not finishing yet (%s left) - glaze team off again"):format(e0 .Name,z.clock(aM.ends-cG)))
end end if e.TeamGlaze~=""and av.SAB_GLAZEANY~=false then local e1={}for Lp,tC in ipairs(z.list)do e1[tC.id or"?"]=tC.st end
for hH,hI in pairs(z.running or{})do if not e1[hH]and hI.Parent and hI:GetAttribute("PourId")==hH then e1[hH]=hI
elseif not e1[hH]and hI.Parent then z.afterUntil=math.max(z.afterUntil or 0,A()+z.tail())end end z.running=e1
end if e.TeamGlaze~=""and not z.glazeFor then local C5=z.speedRatio(e.TeamGlaze)for Lq,cH in ipairs(z.list)do
if cH.sure and(cH.ends-cG)*C5[cH.long and 2 or 1]<=z.lead()and A()>=(z.later[cH.id or"?"]or 0)and not z.done[cH.id or"?"]then
z.glazeFor=cH task.spawn(function()cH.before=z.glazeCount()end)break end end end local aE,e2="",""local dt=e.SnapGlaze~=false and q.snapAt and(q.snapAt-cG)
if dt and dt<-8 then q.snapAt,dt=nil,nil end if e.TeamGlaze~=""and dt and dt<=20 then aE,e2=e.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(dt)))
elseif e.TeamGlaze~=""and(z.glazeFor or A()<(z.afterUntil or 0))then aE,e2=e.TeamGlaze,z.glazeFor and(" - station "..z.glazeFor.st.Name.." finishes soon")or""
elseif z.placeTeam()~=""and(z.placing or z.aboutToPlace())then aE,e2=z.placeTeam()," - placing a butter"elseif e.TeamFull~=""and z.allBusy()then
aE,e2=e.TeamFull," - every station is busy"else aE=e.TeamNormal end z.want=aE local e3=z.current(nil,aE~=""and aE or nil)
z.cur=e3 if aE~=""and e3~=aE and A()>=(z.nextTry or 0)then z.nextTry=A()+1.1 if z.equip(aE)then D("team: "..aE..e2)
else z.nextTry=A()+3 end end local lL=z.list[1]z.msg=("on: %s%s | next wax done %s"):format(e3~=""and e3 or"(not a saved team)",(aE~=""and aE~=e3)and(" -> "..aE)or"",
lL and("in "..z.clock(lL.ends-cG).." (st "..lL.st.Name..")")or"- none running")end function z.clock(bX)bX=math.max(0,math.floor(bX))
if bX>=3600 then return("%d:%02d:%02d"):format(math.floor(bX/3600),math.floor((bX%3600)/60),bX%60)end return("%d:%02d"):format(math.floor(bX/60),bX%60)
end function z.allBusy()local C6,C7=gs()return C7>0 and C6==0 end function z.aboutToPlace()if not c.running then return false end
local cI=ad()if not cI and c.matchSince and av.SAB_EARLYWAX~=false then local tD=bK()cI=tD and tD.name or nil
end if not(cI and aR(cI))then return false end if(e.NoWax and not q.isLimited(cI)and not(type(e.WaxOk)=="table"and e.WaxOk[T(cI)]))or(q.isLimited(cI)and not q.limitedHere())then return false end
local C8=gs()return C8>0 end function z.mult(tE,C9,tF)return{(1+tE)*(1+tF),(1+tE+C9)*(1+tF)}end function z.speedNow()
local function lM(C_)return tonumber(K:GetAttribute(C_))or 0 end return z.mult(lM("PetWaxSpeed"),lM("PetLongWax"),lM("PetSocialWax"))
end function z.speedOf(Da)local Db,tG=z.teams()if not tG then return nil end for Lr,tH in ipairs(Db)do if tH.name==Da then
local lN={}for Ls,Dc in ipairs(tH.pets or{})do for Lt,tI in ipairs(tG.pets or{})do if tostring(tI.id)==tostring(Dc)then lN[#lN+1]=tI break end end
end local tJ=y.caps()local tK,Dd=y.stats(lN)return z.mult(math.min(tK.waxSpeed or 0,tJ.waxSpeed or 0.25),math.min(tK.longWax or 0,tJ.longWax or 0.3),Dd.socialWax or 0)
end end return nil end function z.speedRatio(De)local tL,lO=z.speedNow(),z.speedOf(De)if not lO then return{1,1}end
return{tL[1]/lO[1],tL[2]/lO[2]}end function z.glazeSoon()return e.Teams and e.TeamGlaze~=""and(z.glazeFor~=nil or A()<(z.afterUntil or 0))
end y.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
y.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}y.buildMsg,y.fuseMsg,y.fused,y.builds="","",0,0
function y.needFor(Df)local lP=o.info()if lP and type(lP.fuseNeed)=="function"then local Dg,lQ=pcall(lP.fuseNeed,K,Df or"")
if Dg and tonumber(lQ)and tonumber(lQ)>=2 then return tonumber(lQ)end end if K:GetAttribute("FusePass")==true or K:GetAttribute("FusePass4")==true then return 3 end
if K:GetAttribute("FusePass5")==true then return 5 end return 7 end function y.need()return y.needFor("")end function y.unit(tM)
if tM=="Huge"then return y.needFor("")*y.needFor("Big")end if tM=="Big"then return y.needFor("")end return 1 end
function y.nextOf(tN)return(tN==""and"Big")or(tN=="Big"and"Huge")or nil end y.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}y.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function y.hcaps()local lR=o.info()return(lR and type(lR.HugeCaps)=="table")and lR.HugeCaps or y.HCAPS end function y.cosmic()local lS=o.info()return(lS and type(lS.CosmicCaps)=="table")and lS.CosmicCaps or{StarWhale=0.1}end
function y.slots()local tO=o.data()return tonumber(tO and tO.slots)or(3+(tonumber(K:GetAttribute("PetEquipBought"))or 0))
end function y.caps()local lT=o.info()return(lT and type(lT.Caps)=="table")and lT.Caps or y.CAPS end function y.value(tP,cJ)
local hJ=o.info()local cK=hJ and hJ.Pets[tP]if not(cK and type(cK.boost)=="table")then return nil end local cL
if type(hJ.boostValue)=="function"then local Dh,Di=pcall(hJ.boostValue,tP,(cJ~=""and cJ)or nil)cL=Dh and tonumber(Di)or nil
end if not cL then local e4=cK.boost.value or 0 cL=e4 if cJ=="Big"or cJ=="Huge"then local tQ=e4*(cJ=="Huge"and 1.75 or 1.5)
cL=y.ROUND[cK.boost.kind]and math.max(e4+(cJ=="Huge"and 2 or 1),math.floor(tQ+0.5))or tQ if cJ=="Huge"and y.ROUND[cK.boost.kind]then cL=math.max(cL,math.max(e4+1,math.floor(e4*1.5+0.5))+1)end
end end return cK.boost.kind,cL,cK.boost.every end function y.stats(Dj)local cM,lU,tR,e5={},{},{},{}local Dk=y.cosmic()
for Lu,du in ipairs(Dj)do local ax,e6,tS=y.value(du.name,du.variant or"")if ax then if du.variant=="Huge"then tR[y.CAPKEY[ax]or ax]=true end
if ax:sub(1,6)=="social"then lU[ax]=math.max(lU[ax]or 0,e6)elseif ax=="waxStir"or ax=="cashGift"then cM[ax]=(cM[ax]or 0)+e6*60/(tS or 60)
elseif ax=="luckyPull"then cM.luckyPull=(cM.luckyPull or 0)+e6/(tS or 10)else cM[ax]=(cM[ax]or 0)+e6 if Dk[du.name]then e5[ax]=e5[ax]or{}e5[ax][du.name]=(e5[ax][du.name]or 0)+e6 end
end end end return cM,lU,tR,e5 end function y.glazeGain(Dl,hK)local e7,lV,Lv={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local Dm=e7[1]+e7[2]+e7[3]local Dn=tonumber(K:GetAttribute("GuildUpGlaze"))or 0 local dv={}for hL=1,3 do dv[hL]=e7[hL]+Dl*e7[hL]/Dm+(hL==1 and Dn or 0)end
local lW={dv[1]*(1-hK),dv[2]*(1-hK)+dv[1]*hK,dv[3]+dv[2]*hK}return lW[1]*(lV[1]-1)+lW[2]*(lV[2]-1)+lW[3]*(lV[3]-1)
end function y.score(hM,Do)local Dp,Dq,Dr=y.caps(),y.hcaps(),y.cosmic()local hN,hO,Ds,tT=y.stats(Do)local function lX(lY)return(Ds[lY]and Dq[lY])or Dp[lY]or math.huge end
local function bw(hP)local lZ,l0=hN[hP]or 0,lX(hP)local l1=math.min(lZ,l0)if tT[hP]and lZ>l0 then local l2=0 for Dt,Du in pairs(tT[hP])do l2=l2+math.min(Du,Dr[Dt]or 0)end
l1=l1+math.min(lZ-l0,l2)end return l1 end local Dv=(1+bw("income"))*(1+(hO.socialIncome or 0))*(1+math.min(hN.cashGift or 0,lX("cashGiftPerMinute"))/60)
local Dw=1+bw("luck")+(hN.luckyPull or 0)+(hO.socialLuck or 0)local tU=Dw*(1+bw("newFind"))*(1+bw("rollSpeed"))
local e8=math.log(Dv)local Dx=math.max(tonumber(K:GetAttribute("WaxStations"))or 18,1)local l3=(1+bw("waxSpeed")+bw("longWax"))*(1+(hO.socialWax or 0))
+math.min(hN.waxStir or 0,lX("waxStirPerMinute"))/60/Dx local Dy=1-(1-bw("headStart"))*(1-(hO.socialHeadStart or 0))
if hM=="farm"then return e8+0.7*math.log(tU)+(tonumber(e.FarmSpeed)or 0.1)*math.log(l3)end if hM=="full"then return e8+0.4*math.log(l3)+0.02*math.log(tU)end
if hM=="glaze"then return y.glazeGain(bw("glaze"),bw("glazeUp"))+0.001*e8 end if hM=="wax"then return-math.log(1-0.5*Dy)+0.001*e8+0.001*math.log(l3)end
return e8 end function y.kinds(Dz)local tV,l4={},{}for Lw,e9 in ipairs(Dz)do local tW=e9 .name.."|"..(e9 .variant or"")
local bY=tV[tW]if not bY then bY={name=e9 .name,variant=e9 .variant or"",n=0,ids={}}tV[tW]=bY l4[#l4+1]=bY end
bY.n=bY.n+1 bY.ids[#bY.ids+1]=e9 .id end return l4 end y.SIZE={[""]=0,Big=1,Huge=2}function y.sizeSum(DA)local l5=0 for Lx,DB in ipairs(DA)do l5=l5+(y.SIZE[DB.variant or""]or 0)end return l5 end
function y.bestKinds(tX,bx,DC,tY,l6)local aF,bZ={},{}local DD=not l6 and e.HugeFirst~=false local function l7(DE)
local tZ,e_={},{}for DF,l8 in ipairs(DE)do tZ[DF]=bx[l8]e_[l8]=(e_[l8]or 0)+1 end local cN=y.score(tX,tZ)if tY then for DG,DH in pairs(e_)do cN=cN+1e-7*math.min(DH,tY[DG]or 0)end end
if DD then for DI,DJ in pairs(e_)do cN=cN+3e-7*DJ*(y.SIZE[bx[DI].variant]or 0)end end if l6 then for DK,DL in pairs(e_)do cN=cN-1e-8*DL*l6[bx[DK].variant]end end
return cN end for Ly=1,DC do local fa,l9 for hQ=1,#bx do if(bZ[hQ]or 0)<bx[hQ].n then aF[#aF+1]=hQ local t0=l7(aF)
aF[#aF]=nil if not l9 or t0>l9+1e-12 then fa,l9=hQ,t0 end end end if not fa then break end bZ[fa]=(bZ[fa]or 0)+1
aF[#aF+1]=fa if#bx>40 then task.wait()end end for Lz=1,6 do task.wait()local t1,t2=false,l7(aF)for l_=1,#aF do
for dw=1,#bx do local hR=aF[l_]if dw~=hR and(bZ[dw]or 0)<bx[dw].n then aF[l_]=dw local t3=l7(aF)if t3>t2+1e-9 then bZ[hR],bZ[dw],t2,t1=bZ[hR]-1,(bZ[dw]or 0)+1,t3,true
else aF[l_]=hR end end end end if not t1 then break end end local t4={}for DM,DN in ipairs(aF)do t4[DM]=bx[DN]end
return aF,y.score(tX,t4)end function y.best(DO,DP,DQ,hS)hS=hS or{}local ma=y.kinds(DP)local mb={}for t5,DR in ipairs(ma)do for LA,DS in ipairs(DR.ids)do if hS[tostring(DS)]then mb[t5]=(mb[t5]or 0)+1 end end end
local DT,DU=y.bestKinds(DO,ma,DQ,mb)local mc,md={},{}for LB,DV in ipairs(DT)do local t6,fb=ma[DV],nil for LC,me in ipairs(t6 .ids)do if hS[tostring(me)]and not mc[me]then fb=me break end end
if not fb then for LD,t7 in ipairs(t6 .ids)do if not mc[t7]then fb=t7 break end end end mc[fb]=true md[#md+1]=tostring(fb)
end return md,DU end function y.dream()local t8=o.info()if not(t8 and type(t8 .Pets)=="table")then return nil end
local mf=y.slots()local t9=y.needFor("").."|"..y.needFor("Big").."|"..mf.."|"..e.TeamNormal..e.TeamFull..e.TeamGlaze..e.TeamWax..tostring(e.DreamAllHuge).."|"..tostring(e.FarmSpeed)
if y.dreamSig==t9 and y.dreamT then return y.dreamT end if y.dreaming then return y.dreamT end y.dreaming=true
local D1=pcall(function()local hT={}for LE,DW in ipairs(o.order())do for LF,DX in ipairs(e.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do hT[#hT+1]={name=DW,variant=DX,n=mf,ids={}}end
end local fc,mg={},{}for LG,hU in ipairs(y.ROLES)do if e[hU[1]]~=""then local DY,DZ=y.bestKinds(hU[2],hT,mf,nil,{[""]=1,Big=y.unit("Big"),Huge=y.unit("Huge")})
local mh,hV={},{}for LH,t_ in ipairs(DY)do mh[t_]=(mh[t_]or 0)+1 end for D0,mi in pairs(mh)do local b0=hT[D0]
fc[b0 .name]=fc[b0 .name]or{[""]=0,Big=0,Huge=0}fc[b0 .name][b0 .variant]=math.max(fc[b0 .name][b0 .variant],mi)
hV[#hV+1]=(mi>1 and(mi.."x ")or"")..o.nice(b0 .name,b0 .variant)end table.sort(hV)mg[#mg+1]={role=hU[2],team=e[hU[1]],names=hV,score=DZ}
end end y.dreamT,y.dreamTeams,y.dreamSig=fc,mg,t9 end)y.dreaming=false if not D1 then y.dreamSig=nil end return y.dreamT
end function y.owned(hW)local ua,mj={},{}for LI,D2 in ipairs(hW and hW.arriving or{})do ua[tostring(D2)]=true end
for LJ,b1 in ipairs(hW and hW.pets or{})do if not ua[tostring(b1 .id)]then mj[#mj+1]={id=tostring(b1 .id),name=b1 .name,variant=b1 .variant or"",named=b1 .named or b1 .locked or(b1 .nickname and b1 .nickname~="")}
end end return mj end function y.have(ub,D3,D4)local bd={[""]=0,Big=0,Huge=0}local uc={}for LK,fd in ipairs(y.owned(D3))do
uc[fd.id]=true if fd.name==ub and bd[fd.variant]then bd[fd.variant]=bd[fd.variant]+1 end end if D4 then for LL,dx in ipairs(o.recent or{})do
if dx.name==ub and not uc[dx.id]and A()-dx.at<20 and bd[dx.variant or""]then bd[dx.variant or""]=bd[dx.variant or""]+1 end
end end return bd,bd[""]+bd.Big*y.unit("Big")+bd.Huge*y.unit("Huge")end function y.goal(ud)local ue=e.Pets[ud]
if ue and tonumber(ue.f)==-1 then return nil,0 end local uf=y.dream()local fe=uf and uf[ud]if not fe then return nil,0 end
return fe,fe[""]+fe.Big*y.unit("Big")+fe.Huge*y.unit("Huge")end function y.wantMore(ml,LM,ug)if not ug then return true end
local mm=e.Pets[ml]if mm and(tonumber(mm.f)==-1 or mm.s)then return true end local D5,D6=y.goal(ml)if not D5 then return true end
local LN,D7=y.have(ml,ug,true)return D7<D6+y.need()end function y.status(ff,uh)if not uh then return nil end local ui=e.Pets[ff]
if ui and tonumber(ui.f)==-1 then return"KEEP: never fused"end local cO,uj=y.goal(ff)if not cO then return y.dream()and"in no best team: bought as ticked"or nil end
local mn,D8=y.have(ff,uh)local cP={}if cO.Huge>0 then cP[#cP+1]=("Huge %d/%d"):format(mn.Huge,cO.Huge)end if cO.Big>0 then cP[#cP+1]=("Big %d/%d"):format(mn.Big,cO.Big)end
if cO[""]>0 then cP[#cP+1]=("plain %d/%d"):format(mn[""],cO[""])end local D9=y.blocked and y.blocked[ff]and(" | "..y.blocked[ff])or""
return("%s | %d/%d copies%s"):format(table.concat(cP," "),math.min(D8,uj),uj,D9)end function y.wear(mo)local mp={}
for LO,D_ in ipairs(mo)do mp[tostring(D_)]=true end for LP=1,3 do local dy=o.data()if not dy then return false end
for LQ,uk in ipairs(dy.equipped or{})do if not mp[tostring(uk)]then o.call("unequip",uk)task.wait(0.3)end end
dy=o.data()local ul={}for LR,Ea in ipairs(dy.equipped or{})do ul[tostring(Ea)]=true end for LS,um in ipairs(mo)do
if not ul[tostring(um)]then o.call("equip",um)task.wait(0.3)end end task.wait(0.4)dy=o.data()local mq,uo=0,true
for LT,Eb in ipairs(dy.equipped or{})do mq=mq+1 if not mp[tostring(Eb)]then uo=false end end if uo and mq==#mo then return true end
end return false end function y.saveTeam(up,uq)if not y.wear(uq)then return false,"could not put the pets on"end
local Ec=z.teams()local cQ for Ed,Ee in ipairs(Ec)do if Ee.name==up then cQ=Ed break end end local dz if cQ then
dz=o.call("teamSave",cQ)else dz=o.call("teamNew")if type(dz)=="table"and dz.ok and dz.index then cQ=dz.index task.wait(0.3)
o.call("teamRename",{index=cQ,name=up})end end task.wait(0.4)local mr=o.data()local ur=mr and mr.teams and cQ and mr.teams[cQ]
if not ur then return false,"the game did not save it"end local us={}for LU,Ef in ipairs(ur.pets or{})do us[tostring(Ef)]=true end
for LV,Eg in ipairs(uq)do if not us[tostring(Eg)]then return false,"saved, but not with these pets"end end return true
end y.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function y.quiet()
if z.placing or z.glazeSoon()then return false end local Eh=o.srv()for LW,Ei in ipairs(z.list or{})do if Ei.ends-Eh<(e.GlazeLead or 45)+90 then return false end end
return true end function y.plan()local fg=o.data()if not fg then return{}end local ut={}for LX,Ej in ipairs(fg.arriving or{})do ut[tostring(Ej)]=true end
local fh={}for LY,hX in ipairs(fg.pets or{})do if not ut[tostring(hX.id)]then fh[#fh+1]={id=tostring(hX.id),name=hX.name,variant=hX.variant or""}end
end local ms={}for LZ,uu in ipairs(fh)do ms[uu.id]=uu end local uv=tonumber(fg.slots)or 3 local mt,uw={},{}for L0,hY in ipairs(y.ROLES)do
local fi=e[hY[1]]if fi~=""and not uw[fi]then uw[fi]=true local mu,dA,ux={},{},false for L1,uy in ipairs(fg.teams or{})do
if uy.name==fi then for L2,Ek in ipairs(uy.pets or{})do local mv=ms[tostring(Ek)]if mv then mu[mv.id]=true dA[#dA+1]=mv else ux=true end
end end end local hZ,mw=y.best(hY[2],fh,uv,mu)local mx=y.score(hY[2],dA)local uz=#hZ==#dA for L3,El in ipairs(hZ)do if not mu[El]then uz=false end end
local my={}for L4,Em in ipairs(hZ)do my[#my+1]=ms[tostring(Em)]end local En=e.HugeFirst~=false and y.sizeSum(my)>y.sizeSum(dA)and mw>=mx-1e-6
if not uz and(ux or#dA<math.min(uv,#fh)or mw>mx+1e-4 or En)then mt[#mt+1]={team=fi,role=hY[2],ids=hZ,gain=mw-mx}
end end end return mt end function y.rebuild(Eo)local uA=y.plan()if#uA==0 then y.buildMsg="teams are already the best your pets allow"return true end
if not y.quiet()then y.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end z.editing,z.editingSince=true,A()
local h0=true local Es,Et=pcall(function()for L5,fj in ipairs(uA)do local Ep,Eq=y.saveTeam(fj.team,fj.ids)local uB=o.data()
local mz={}for L6,Er in ipairs(fj.ids)do for L7,mA in ipairs(uB and uB.pets or{})do if tostring(mA.id)==Er then mz[#mz+1]=o.nice(mA.name,mA.variant)end
end end if Ep then D(("TEAM %s rebuilt (%s): %s"):format(fj.team,Eo or"pets changed",table.concat(mz,", ")))else h0=false D(("TEAM %s: %s"):format(fj.team,tostring(Eq)))end
end end)z.editing,z.nextTry=false,0 if not Es then h0=false D("TEAM BUILD ERR "..tostring(Et))end y.builds=y.builds+1
y.buildMsg=h0 and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return h0 end
function y.roleScores(uC)local b2={}for L8,uD in ipairs(uC)do b2[#b2+1]=uD.name..uD.variant end table.sort(b2)
b2=table.concat(b2,",")y.rsCache=y.rsCache or{}if y.rsCache[b2]then return y.rsCache[b2]end local Eu,Ev,mB=y.kinds(uC),y.slots(),{}
for L9,mC in ipairs(y.ROLES)do if e[mC[1]]~=""then local L_,Ew=y.bestKinds(mC[2],Eu,Ev)mB[mC[2]]=Ew end end y.rsN=(y.rsN or 0)+1
if y.rsN>40 then y.rsCache,y.rsN={},0 end y.rsCache[b2]=mB return mB end function y.noLoss(uE,Ex,Ey,Ez)local uF,fk={},{}
for Ma,EA in ipairs(Ex)do uF[EA]=true end for Mb,uG in ipairs(uE)do if not uF[uG.id]then fk[#fk+1]=uG end end
fk[#fk+1]={id="new",name=Ey,variant=Ez}local EB,uH=y.roleScores(uE),y.roleScores(fk)local uI=false for mD,uJ in pairs(EB)do
if(uH[mD]or-math.huge)<uJ-1e-6 then return false,mD end if(uH[mD]or 0)>uJ+1e-6 then uI=true end end return true,uI
end y.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function y.fuseTick()if not e.AutoFuse or z.editing then return end
local fl=o.data()if not fl then return end local uK=y.owned(fl)local h1,fm={},{}for Mc,EC in ipairs(fl.teams or{})do for Md,ED in ipairs(EC.pets or{})do h1[tostring(ED)]=true end end
for Me,EE in ipairs(fl.equipped or{})do fm[tostring(EE)]=true end y.failUntil,y.blocked=y.failUntil or{},{}for Mf,aN in ipairs(o.order())do
local h2=y.goal(aN)if h2 then local mE=y.have(aN,fl)for Mg,by in ipairs({"Big",""})do local dB,mF=y.nextOf(by),y.needFor(by)
local EF=(by=="Big"and mE.Huge<h2 .Huge)or(by==""and mE.Big<h2 .Big+y.needFor("Big")*math.max(0,h2 .Huge-mE.Huge))
local fn={}for Mh,mG in ipairs(uK)do if mG.name==aN and mG.variant==by then fn[#fn+1]=mG end end if EF and#fn>=mF and A()>=(y.failUntil[aN..by]or 0)then
table.sort(fn,function(h3,h4)local uL=(fm[h3 .id]and 4 or 0)+(h1[h3 .id]and 2 or 0)+(h3 .named and 1 or 0)local uM=(fm[h4 .id]and 4 or 0)+(h1[h4 .id]and 2 or 0)+(h4 .named and 1 or 0)
if uL~=uM then return uL<uM end return h3 .id<h4 .id end)local cR,mH,uN={},{},false for dC=1,mF do cR[dC]=fn[dC].id
if fm[cR[dC]]then mH[#mH+1]=cR[dC]end if fm[cR[dC]]or h1[cR[dC]]then uN=true end end local EG,uO=y.noLoss(uK,cR,aN,dB)
if not EG then y.blocked[aN]=("%s waits: it would weaken the %s team now"):format(dB,y.ROLENAME[uO]or tostring(uO))
elseif uN and not y.quiet()then y.blocked[aN]=dB.." fuse waits for a quiet moment"y.fuseMsg=("%s %s waits: a wax finishes soon"):format(dB,o.nice(aN))
return else z.editing,z.editingSince=true,A()for Mi,EH in ipairs(mH)do o.call("unequip",EH)task.wait(0.3)end local h5=o.call("fuse",{ids=cR})
z.editing,z.nextTry=false,0 if type(h5)=="table"and h5 .ok then y.fused=y.fused+1 y.dirtyAt=A()D(("FUSED %d %s -> %s"):format(mF,o.nice(aN,by),o.nice(aN,dB)))
y.fuseMsg=("fused a %s %s"):format(o.nice(aN,dB),os.date("%H:%M"))else y.failUntil[aN..by]=A()+120 D(("fuse %s failed: %s"):format(o.nice(aN,by),type(h5)=="table"and tostring(h5 .reason or"no reason given")or"no answer"))
end return end end end end end end function y.tick()pcall(y.fuseTick)if not e.AutoBuild or not e.Teams then return end
local uP=o.data()if not uP then return end local cS={}for Mj,EI in ipairs(uP.pets or{})do cS[#cS+1]=tostring(EI.id)end
table.sort(cS)cS=table.concat(cS,",")if cS~=y.sig then y.sig,y.dirtyAt=cS,A()end local EJ=(y.dirtyAt and A()-y.dirtyAt>8)or A()-(y.lastBuild or 0)>900
if EJ and not z.editing then local EK=y.rebuild(y.dirtyAt and"pets changed"or"check")if EK then y.dirtyAt,y.lastBuild=nil,A()end
end end d.bb,d.fx,d.post,d.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}d.watch=setmetatable({},{__mode="k"})
d.mem,d.memPeak,d.fps=0,0,0 function d.isFx(cT)return cT:IsA("ParticleEmitter")or cT:IsA("Trail")or cT:IsA("Beam")or cT:IsA("Fire")or cT:IsA("Smoke")
or cT:IsA("Sparkles")or cT:IsA("Light")end function d.muteOne(bz)if not e.Lite or not bz.Parent then return end
local h6=(bz:IsA("BillboardGui")and d.bb)or(d.isFx(bz)and d.fx)or nil if not h6 or h6[bz]~=nil then return end
if h6==d.fx and d.gameLow and not bz:IsA("Beam")then return end h6[bz]=bz.Enabled if bz.Enabled then bz.Enabled=false end
end function d.sweep()if d.sweeping then return end d.sweeping=true pcall(d.sweepRun)d.sweeping=false end function d.sweepRun()
local mI={}for Mk,EL in ipairs({d.bb,d.fx})do for EM in pairs(EL)do mI[#mI+1]=EM end end local uQ=os.clock()for EN,fo in ipairs(mI)do
if e.Lite and fo.Parent and fo.Enabled then local EO=d.bb[fo]~=nil and d.bb or d.fx EO[fo]=true fo.Enabled=false
end if EN%200==0 and os.clock()-uQ>0.002 then task.wait()uQ=os.clock()end end end function d.lite(uR)e.Lite=uR
if uR then task.spawn(function()for EP,EQ in ipairs(ak:GetDescendants())do if not e.Lite then return end pcall(d.muteOne,EQ)
if EP%600==0 then task.wait()end end end)if not d.addConn then d.queue,d.muteI={},1 d.addConn=W(ak.DescendantAdded:Connect(function(mJ)
if e.Lite and(mJ:IsA("BillboardGui")or d.isFx(mJ))then d.queue[#d.queue+1]=mJ end end))end local mK=game:GetService("Lighting")
for Ml,fp in ipairs(mK:GetChildren())do if fp:IsA("PostEffect")and fp.Enabled and d.post[fp]==nil then d.post[fp]=true fp.Enabled=false end
end pcall(function()d.oldShadows=d.oldShadows==nil and mK.GlobalShadows or d.oldShadows mK.GlobalShadows=false end)
pcall(function()d.oldDeco=d.oldDeco==nil and ak.Terrain.Decoration or d.oldDeco ak.Terrain.Decoration=false end)
task.spawn(d.extras,true)else d.extras(false)for Mm,ER in pairs(d.watch)do pcall(function()ER:Disconnect()end)end
for uS,ES in pairs(d.bb)do pcall(function()if uS.Parent then uS.Enabled=ES end end)end for uT,ET in pairs(d.fx)do pcall(function()if uT.Parent then uT.Enabled=ET end end)end
for uU in pairs(d.post)do pcall(function()if uU.Parent then uU.Enabled=true end end)end d.bb,d.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
d.watch,d.post,d.queue,d.muteI=setmetatable({},{__mode="k"}),{},{},1 local EU=game:GetService("Lighting")if d.oldShadows~=nil then pcall(function()EU.GlobalShadows=d.oldShadows end)d.oldShadows=nil end
if d.oldDeco~=nil then pcall(function()ak.Terrain.Decoration=d.oldDeco end)d.oldDeco=nil end end end function d.fxPatch(uV)
local EW,mL=pcall(function()return require(ag:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not EW or type(mL)~="table"then return end if uV and not d.ceOld then d.ceOld={}for Mn,uW in ipairs({"Fireworks","Confetti"})do
local h7=mL[uW]if type(h7)=="table"and type(h7 .Play)=="function"then d.ceOld[uW]=h7 .Play pcall(function()h7 .Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not uV and d.ceOld then for EX,EY in pairs(d.ceOld)do pcall(function()mL[EX].Play=EY end)end d.ceOld=nil
end end function d.topsFind()if d.tc then return d.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local mM,h8 for Mo,fq in ipairs(getgc(false))do if type(fq)=="function"and(type(islclosure)~="function"or islclosure(fq))then
local EZ,uX,uY=pcall(debug.info,fq,"sn")if EZ and type(uX)=="string"and uX:find("ToppingCullHandler",1,true)then
if uY=="poll"then mM=fq elseif uY=="retarget"then h8=fq end end end end if not(mM and h8)then return nil end local E0,h9=pcall(debug.getupvalues,h8)
local uZ=E0 and type(h9)=="table"and h9[3]if type(uZ)~="function"or debug.info(uZ,"n")~="targetFor"or(h9[1]~=nil and type(h9[1])~="number")then return nil end
d.tc={poll=mM,re=h8}return d.tc end function d.tops(u0)local aT=d.topsFind()if not aT then return false end if u0 and not aT.old then
local E1,E2=pcall(hookfunction,aT.poll,function()end)if not E1 then return false end aT.old=E2 pcall(debug.setupvalue,aT.re,1,-1000)
pcall(aT.re)elseif not u0 and aT.old then local E3=type(restorefunction)=="function"and pcall(restorefunction,aT.poll)
if not E3 then pcall(hookfunction,aT.poll,aT.old)end aT.old=nil pcall(aT.poll)end return true end d.lit,d.boardsOff={},{}
function d.lights(E4)local u1=ak:FindFirstChild("Plots")local u2=os.clock()if E4 then for Mp,E5 in ipairs(u1 and u1:GetChildren()or{})do
local u3=E5:FindFirstChild("SkinProps")local u4=u3 and u3:FindFirstChild("FairyLights")for Mq,u5 in ipairs(u4 and u4:GetChildren()or{})do
for Mr,fr in ipairs(u5:GetChildren())do if fr:IsA("BasePart")and(fr.Name=="Bulb"or fr.Name=="Wire")then d.lit[fr]=u5 fr.Parent=nil end
end if os.clock()-u2>0.002 then task.wait()u2=os.clock()end end end for Ms,E6 in ipairs({"Leaderboards","ClanBoard"})do
local mN=ak:FindFirstChild(E6)if mN then d.boardsOff[mN]=true mN.Parent=nil end end else for E7,u6 in pairs(d.lit)do pcall(function()if u6 .Parent then E7 .Parent=u6 end end)end
for u7 in pairs(d.boardsOff)do pcall(function()if not u7 .Parent then u7 .Parent=ak end end)end d.lit,d.boardsOff={},{}
end end d.reel={}function d.rollFx(E8)if E8 then local u8=ag:FindFirstChild("Remotes")if not u8 or type(getconnections)~="function"then return end
for Mt,E9 in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local u9=u8:FindFirstChild(E9)local u_,va=false,nil
if u9 then u_,va=pcall(getconnections,u9 .OnClientEvent)end for Mu,h_ in ipairs(u_ and va or{})do local mO=""
pcall(function()mO=debug.info(h_.Function,"s")end)if type(mO)=="string"and mO:find("SquishyHandler",1,true)and not d.reel[h_]then
if pcall(function()h_:Disable()end)then d.reel[h_]=true end end end end else for E_ in pairs(d.reel)do pcall(function()E_:Enable()end)end
d.reel={}end end d.quiet={}function d.quietPlots(Fa)if not Fa then for Mv,Fb in pairs(d.quiet)do pcall(function()Fb:Enable()end)end
d.quiet={}return end if type(getconnections)~="function"then return end local function mP(Fc,Fd)local Fe,Ff=pcall(getconnections,Fc)
for Mw,ia in ipairs(Fe and Ff or{})do local mQ=""pcall(function()mQ=debug.info(ia.Function,"s")end)local mR=ia.Function
if mR and type(mQ)=="string"and mQ:find(Fd,1,true)and not d.quiet[mR]then if pcall(function()ia:Disable()end)then d.quiet[mR]=ia end
end end end local vb=ak:FindFirstChild("Plots")for Mx,ib in ipairs(vb and vb:GetChildren()or{})do if ib~=c.plot then
mP(ib:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local vc,vd=ib:FindFirstChild("WaxStations"),ib:FindFirstChild("SquishyStack")
if vc then mP(vc.DescendantAdded,"LocalToppingsHandler")end if vd then mP(vd.ChildAdded,"LocalToppingsHandler")end
end end end function d.litPrune()for ve,Fg in pairs(d.lit)do if not Fg:IsDescendantOf(game)then d.lit[ve]=nil pcall(function()ve:Destroy()end)end
end end function d.passText()local ay=function(Fh)return K:GetAttribute(Fh)end local mS={}local function b3(Fi,Fj)mS[#mS+1]=(Fi and"[x] "or"[  ] ")..Fj end
b3(ay("VIP")==true,"VIP: money x1.5, offline +50%")b3(ay("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(ay("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local Fk=ay("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(ay("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
b3(ay("FastWax")==true or ay("SuperFastWax")==true,Fk.." (the farm times by the game's own timers)")local vf=(ay("FusePass")==true and"Fuse Pass")or(ay("FusePass4")==true and"Fuse Pass 4")or(ay("FusePass5")==true and"Fuse Pass 5")or nil
b3(vf~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(vf or"Fuse pass",y.needFor(""),y.needFor("Big")))local ic=o.data()
local Fl=tonumber(ic and ic.maxOwned)or 60 b3(ay("PetInventory50")==true or ay("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(ic and#(ic.pets or{})or 0,Fl,(ay("PetInventory50")==true and ay("PetInventory100")==true)and" (both bag passes)"or""))
local vg=tonumber(ay("PetEquipBought"))or 0 b3(vg>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(y.slots(),vg))
local vh=tonumber(ay("PetWishCredits"))or 0 if vh>0 then b3(true,("%d free wishes: used before cash"):format(vh))end
local vi=tonumber(ay("FinishAllCredits"))or 0 if vi>0 then b3(true,("%d finish-all credits (yours to use)"):format(vi))end
return table.concat(mS,"\n")end function d.extras(ie)pcall(d.quietPlots,ie and c.plot~=nil)pcall(d.fxPatch,ie)
pcall(d.tops,ie)pcall(d.lights,ie)end d.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function d.hideHud(vj)e.HideHud=vj local mT=K:FindFirstChildOfClass("PlayerGui")if not mT then return end if vj then
for My,fs in ipairs(mT:GetChildren())do if fs:IsA("ScreenGui")and not d.MINE[fs.Name]and fs.Enabled then d.hud[fs]=true fs.Enabled=false end
end if not d.hudConn then d.hudConn=W(mT.ChildAdded:Connect(function(ft)if e.HideHud and ft:IsA("ScreenGui")and not d.MINE[ft.Name]then
task.defer(function()if e.HideHud and ft.Enabled then d.hud[ft]=true ft.Enabled=false end end)end end))end else
for vk in pairs(d.hud)do pcall(function()if vk.Parent then vk.Enabled=true end end)end d.hud={}end end d.CAPS={0,30,15,10}
function d.cap(mU)e.FpsCap=mU local vl=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not vl then return false end return pcall(vl,mU==0 and 60 or mU)end d.unseen=setmetatable({},{__mode="k"})
function d.hideOne(ap)if ap:IsA("BasePart")or ap:IsA("Decal")or ap:IsA("Texture")then if ap.Transparency<1 then d.unseen[ap]=ap.Transparency ap.Transparency=1 end
elseif ap:IsA("BillboardGui")or ap:IsA("SurfaceGui")or ap:IsA("ParticleEmitter")or ap:IsA("Beam")or ap:IsA("Trail")or ap:IsA("Light")or ap:IsA("Fire")or ap:IsA("Smoke")or ap:IsA("Sparkles")then
if ap.Enabled then d.unseen[ap]=true ap.Enabled=false end end end function d.notMine(Fm)return e.HideMine or(c.plot and not Fm:IsDescendantOf(c.plot))end
d.hideQ,d.hideI={},1 d.dropQ,d.dropI,d.dropped,d.dropSeen={},1,0,setmetatable({},{__mode="k"})function d.dropIt(ig)
local mV=ig.Parent local mW=mV and mV.Name=="SquishyStack"and mV.Parent if mW and mW~=c.plot and c.plot and mW.Parent==c.plot.Parent and not d.dropSeen[ig]then
d.dropSeen[ig]=true d.dropQ[#d.dropQ+1]={ig,A()+3}end end function d.dropScan()local vm=c.plot and c.plot.Parent
if not(e.HideBases and vm)then return end for Mz,vn in ipairs(vm:GetChildren())do local vo=vn~=c.plot and vn:FindFirstChild("SquishyStack")
for MA,Fn in ipairs(vo and vo:GetChildren()or{})do d.dropIt(Fn)end end end function d.dropStep(Fo)local mX=d.dropQ
while d.dropI<=#mX and os.clock()-Fo<0.003 do local mY=mX[d.dropI]if mY[2]>A()then break end d.dropI=d.dropI+1
if e.HideBases and mY[1].Parent then pcall(function()mY[1]:Destroy()end)d.dropped=d.dropped+1 end end if d.dropI>#mX then d.dropQ,d.dropI={},1 end
end function d.hideStep()local mZ=os.clock()local fu=d.queue if e.Lite and fu and#fu>0 then d.muteI=d.muteI or 1
while d.muteI<=#fu and os.clock()-mZ<0.0015 do pcall(d.muteOne,fu[d.muteI])d.muteI=d.muteI+1 end if d.muteI>#fu then d.queue,d.muteI={},1 end
end if d.dropI<=#d.dropQ then pcall(d.dropStep,mZ)end local ih=d.hideQ if d.hideI>#ih then return end while d.hideI<=#ih and os.clock()-mZ<0.004 do
local m0=ih[d.hideI]d.hideI=d.hideI+1 if e.HideBases and m0 .Parent and d.notMine(m0)then pcall(d.hideOne,m0)end
end if d.hideI>#ih then d.hideQ,d.hideI={},1 end end d.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function d.basesMode()return e.HideBases and(e.HideMine and 2 or 1)or 0 end function d.setBases(vp)if e.HideBases then d.bases(false)end
e.HideMine=vp==2 if vp>0 then d.bases(true)end end function d.bases(vq)e.HideBases=vq local m1=ak:FindFirstChild("Plots")
if not m1 then return end if vq then task.spawn(function()local m2=0 for MB,ii in ipairs(m1:GetChildren())do local vr=ii~=c.plot and c.plot and ii:FindFirstChild("SquishyStack")
for MC,Fp in ipairs(vr and vr:GetChildren()or{})do d.dropIt(Fp)end if ii~=c.plot or e.HideMine then for MD,Fq in ipairs(ii:GetDescendants())do
if not e.HideBases then return end pcall(d.hideOne,Fq)m2=m2+1 if m2%600==0 then task.wait()end end end end end)
if not d.basesConn then d.basesConn=W(m1 .DescendantAdded:Connect(function(dD)if e.HideBases and d.notMine(dD)then
pcall(d.hideOne,dD)d.hideQ[#d.hideQ+1]=dD if dD.Parent and dD.Parent.Name=="SquishyStack"then d.dropIt(dD)end
end end))end else for m3,vs in pairs(d.unseen)do pcall(function()if not m3 .Parent then return end if type(vs)=="number"then m3 .Transparency=vs else m3 .Enabled=true end
end)end d.unseen=setmetatable({},{__mode="k"})end end function d.blackOn(Fr)local m4=K:FindFirstChildOfClass("PlayerGui")
local be=m4 and m4:FindFirstChild("SABBlack")if not Fr then if be then be:Destroy()end return end if be then return end
be=Instance.new("ScreenGui")be.Name,be.ResetOnSpawn,be.IgnoreGuiInset,be.DisplayOrder="SABBlack",false,true,-1000
local dE=Instance.new("Frame")dE.Name,dE.Size,dE.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 dE.BackgroundColor3,dE.BackgroundTransparency=Color3 .new(0,0,0),0
dE.Parent=be be.Parent=m4 end function d.render(m5)e.NoRender=m5 pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not m5)end)
pcall(d.blackOn,m5 and e.RenderBlack~=false)end d.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
d.calmed,d.calmedF={},setmetatable({},{__mode="k"})function d.calmScan()if not e.Calm or type(getconnections)~="function"then return 0 end
local Fs=game:GetService("RunService")local m6=0 for ME,Ft in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local Fu,vt=pcall(function()return Fs[Ft]end)local vu,m7=false,nil if Fu and vt then vu,m7=pcall(getconnections,vt)end
if vu and type(m7)=="table"then for MF,ij in ipairs(m7)do local m8=""pcall(function()local vv=getfenv(ij.Function).script m8=vv and vv:GetFullName()or""end)
if m8~=""then for MG,Fv in ipairs(d.CALM)do if m8:find(Fv,1,true)then local m9=ij.Function if m9 and not d.calmedF[m9]and pcall(function()ij:Disable()end)then
d.calmedF[m9]=true d.calmed[#d.calmed+1]=ij m6=m6+1 end break end end end end end end if#d.calmed>200 then local m_={}for Fw=#d.calmed-49,#d.calmed do m_[#m_+1]=d.calmed[Fw]end d.calmed=m_
end return m6 end function d.walker()local Fx,na=pcall(function()return require(K.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(Fx and type(na)=="table"and type(na.walkTo)=="function")and na or nil end function d.walkers(Fy)local vw={}
local Fz,FA=pcall(debug.getupvalues,Fy.destroy)for MH,vx in ipairs(Fz and FA or{})do if type(vx)=="table"then
for ik in pairs(vx)do if type(ik)=="table"and rawget(ik,"model")~=nil and rawget(ik,"position")~=nil then vw[ik]=true end end
end end return vw end function d.walkPatch(vy)local fv=d.walker()if not fv then return 0 end if vy and not d.wkOld then
local vz=fv.walkTo d.wkOld=vz fv.walkTo=function(fw,fy,FB,nb)local FC=fy~=nil and pcall(function()return fy.X+fy.Z end)
if not e.Calm or not FC then return vz(fw,fy,FB,nb)end fw.target,fw.onArrive=nil,nil pcall(function()fw:teleport(fy)fw:render(0)end)
if nb then task.spawn(nb)end end elseif not vy then if d.wkOld then fv.walkTo,d.wkOld=d.wkOld,nil end return 0
end local nc=0 for aO in pairs(d.walkers(fv))do if aO.target and not aO.destroyed then local vA=aO.model and aO.model:FindFirstChild("Body")and aO.model.Body:FindFirstChild("PetBillboard")
local vB=vA and vA:FindFirstChild("TimerLabel",true)if vB and tostring(vB.Text):find("'s plot!",1,true)then pcall(function()aO:destroy()end)
pcall(function()aO.model:Destroy()end)else local FD,vC=aO.target,aO.onArrive aO.target,aO.onArrive=nil,nil pcall(function()aO:teleport(FD)aO:render(0)end)
if vC then task.spawn(vC)end end nc=nc+1 end end return nc end function d.calm(vD)e.Calm=vD if vD then local FE=d.calmScan()
local nd=0 pcall(function()nd=d.walkPatch(true)end)D(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(FE,nd>0 and(", "..nd.." stuck pet walks cleared")or""))
else for MI,FF in ipairs(d.calmed)do pcall(function()FF:Enable()end)end d.calmed,d.calmedF={},setmetatable({},{__mode="k"})
pcall(d.walkPatch,false)end end function d.restoreAll()pcall(d.unpin)pcall(d.calm,false)if e.HideBases then pcall(d.bases,false)end
if J.arPaused then pcall(J.resume,"script stopped")end pcall(d.lite,false)pcall(d.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(d.blackOn,false)if(e.FpsCap or 0)~=0 then pcall(d.cap,0)end end function d.rejoinSame(vE)if c.rejoining then return end
D("REJOIN this server ("..vE..")")pcall(gv)if c.autoload then pcall(eo,c.autoload)end qW()local FG=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,K)end)task.delay(25,function()if c.alive then ep(vE..", same server failed")end end)
return FG end function d.tick()if e.Lite then task.spawn(d.sweep)end if e.HideBases and A()-(d.dropAt or 0)>5 then d.dropAt=A()pcall(d.dropScan)end
if e.Lite and A()-(d.extraAt or 0)>5 then d.extraAt=A()d.gameLow=K:GetAttribute("GraphicsLow")==true pcall(d.litPrune)
pcall(d.lights,true)pcall(d.fxPatch,true)if c.plot then pcall(d.quietPlots,true)end if not next(d.reel)then pcall(d.rollFx,true)end
if not(d.tc and d.tc.old)and A()-(d.topsTry or-100)>60 then d.topsTry=A()pcall(d.tops,true)end end local vF=e.Lite and c.plot and c.plot:FindFirstChild("WaxStations")
if vF then for MJ,FH in ipairs(vF:GetChildren())do local vG=FH:FindFirstChild("SquishyPlaceHolder")local cU=vG and vG:FindFirstChild("TimerGui")
if cU and cU:IsA("BillboardGui")then if d.bb[cU]==nil then pcall(d.muteOne,cU)elseif cU.Enabled then d.bb[cU]=true cU.Enabled=false end
end end end local FI,dF=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if FI and type(dF)=="number"then
d.mem=dF d.memPeak=math.max(d.memPeak,dF)if(e.MemLimit or 0)>0 and dF>e.MemLimit then d.over=(d.over or 0)+((dF>e.MemLimit+250)and 20 or 1)
if d.over>=20 and not c.busy then d.over=-600 d.rejoinSame(("memory %d MB > %d MB"):format(dF,e.MemLimit))end
elseif(d.over or 0)>0 then d.over=0 end end if A()-(d.noteAt or 0)>1800 then d.noteAt=A()D(("health: %d fps, %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
end end c.sellWords={"sell","trash","discard","dispose","bin"}local function ne(il)if type(il)~="string"then return false end
il=il:lower()for MK,FJ in ipairs(c.sellWords)do if il:find(FJ,1,true)then return true end end return false end
local function FK()local vH=ag:FindFirstChild("Remotes")local nf=vH and vH:FindFirstChild("SellSquishy")if not(nf and nf:IsA("RemoteEvent"))then return false end
if not pcall(function()nf:FireServer()end)then return false end return ao(function()return ad()==nil end,1.5)
end local function FL()if c.sellSpot and c.sellSpot.Parent then return c.sellSpot end if A()-c.sellSearchAt<20 then return nil end
c.sellSearchAt=A()local vI=aq()local vJ=vI and vI.HumanoidRootPart.Position local fz,vK for ML,dG in ipairs((c.plot or ak):GetDescendants())do
if dG:IsA("ProximityPrompt")and(ne(dG.ActionText)or ne(dG.ObjectText)or ne(dG.Name))then local vL=pT(dG)local ng=(vL and vJ)and(vL-vJ).Magnitude or 1e9
if ng<=400 and(not fz or ng<vK)then fz,vK=dG,ng end end end c.sellSpot=fz c.noSellSpot=(fz==nil)return fz end
local function vM()local im=ad()if not im then c.holding=false return false end if aR(im)then return false end
if q.isLimited(im)then return false end local nh=am(T(im))if FK()then c.sold,c.holding,c.sellFails=c.sold+1,false,0
c.carryBlind,c.attrStale=A()+2.5,0 D("SOLD "..nh)return true end local dH=FL()if dH then local vN=ec(dH)if vN then
cw(vN,dH)local vO=ad()if vO and not aR(vO)then local FM,FN=ev(dH,function()return ad()==nil end,function()return dH.Enabled end)
if FM then c.sold,c.holding,c.sellFails=c.sold+1,false,0 D(("SOLD %s at %s via %s"):format(nh,gq(dH),FN))return true
end end end end c.sellFails=c.sellFails+1 D("could not sell "..nh.." ("..c.sellFails..")")return false end local FO={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function FP(dI)local io=gq(dI):lower()for MM,FQ in ipairs(FO)do if io:find(FQ,1,true)then return 0 end end
local bf,as=dI.Name:lower(),0 local function a2(FR,FS)return FR:find(FS,1,true)~=nil end if a2(bf,"collect")then as=as+60 end
if a2(bf,"cash")or a2(bf,"money")then as=as+45 end if a2(bf,"income")or a2(bf,"claim")then as=as+35 end if a2(bf,"coin")or a2(bf,"earn")or a2(bf,"green")then as=as+20 end
if bf=="pad"or bf=="touch"then as=as+25 end if as==0 and(a2(io,"collect")or a2(io,"cash")or a2(io,"money"))then as=25 end
if as==0 then return 0 end local fA=dI.Color if fA.G>0.5 and fA.G>fA.R*1.4 and fA.G>fA.B*1.4 then as=as+15 end
if math.min(dI.Size.X,dI.Size.Y,dI.Size.Z)<2 then as=as+5 end return as end local function FV()if c.padPart and c.padPart.Parent then return c.padPart end
if not c.plot or A()-c.padSearchAt<20 then return nil end c.padSearchAt=A()local ip,fB,ni={},nil,29 for MN,iq in ipairs(c.plot:GetDescendants())do
if iq:IsA("BasePart")then local ir=FP(iq)if ir>0 then ip[#ip+1]={s=ir,p=iq}if ir>ni then fB,ni=iq,ir end end end
end table.sort(ip,function(FW,FX)return FW.s>FX.s end)c.padCands,c.padPart=ip,fB if fB then D("collect pad: "..gq(fB).." (score "..ni..")")end
return fB end local nj="SAB_pad_v1.txt"local function FY(FZ)if type(writefile)=="function"then pcall(writefile,nj,table.concat({FZ:GetComponents()},","))end
end local function F0()if type(isfile)~="function"or type(readfile)~="function"then return nil end local F1,vP=pcall(function()if isfile(nj)then return readfile(nj)end end)
if not F1 or type(vP)~="string"then return nil end local is={}for F2 in vP:gmatch("[^,]+")do is[#is+1]=tonumber(F2)end
if#is==12 then return CFrame.new(unpack(is))end end local function F3(nk,it,F4)local F5=di(nk)local nl=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
local a3=(nl and nl:IsA("BasePart"))and(nl.Position-it)or Vector3 .new(1,0,0)a3=Vector3 .new(a3 .X,0,a3 .Z)if a3 .Magnitude<0.05 then a3=Vector3 .new(1,0,0)end
a3=a3 .Unit for F6=0,7 do local iu=F6*math.pi/4 local F7=Vector3 .new(a3 .X*math.cos(iu)-a3 .Z*math.sin(iu),0,a3 .X*math.sin(iu)+a3 .Z*math.cos(iu))
local iv=it+F7*(F4+5)local nm=g5(iv.X,it.Y,iv.Z)if nm and math.abs(nm.Y-it.Y)<8 then aG(nk,Vector3 .new(iv.X,nm.Y+F5,iv.Z))
if kF(nk,0.7)then return true end end end return false end local function F8()c.lastCollect=A()local fC=aq()if not fC then return end
local vQ,F9=fC.HumanoidRootPart,di(fC)local fD,vR,fE,nn=nil,4,nil,"?"local no=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if c.manualPad and no and no:IsA("BasePart")then fD,nn=(no.CFrame*c.manualPad).Position,"manual pad"else local bA=FV()
if bA then fD=Vector3 .new(bA.Position.X,bA.Position.Y+bA.Size.Y/2+F9,bA.Position.Z)vR,fE,nn=math.max(bA.Size.X,bA.Size.Z)/2,bA,bA.Name
end end if not fD then D("COLLECT: pad not found - stand on it and tap SET PAD")return end local np=bn()aG(fC,fD)
if fE and type(firetouchinterest)=="function"then pcall(firetouchinterest,vQ,fE,0)end ah(e.PadDwell)if fE and type(firetouchinterest)=="function"then pcall(firetouchinterest,vQ,fE,1)end
ah(0.5)c.collected=c.collected+1 local nq=bn()D(("COLLECTED (%s) %s"):format(nn,(np and nq and nq>np)and("+$"..aw(nq-np))or"no cash change seen"))
F3(fC,fD,vR)end q.disc,q.need,q.best,q.waxing,q.order,q.placedAt=nil,{},{},{},{},{}q.discAt,q.modAt,q.sentAt,q.msg,q.nNeed,q.nWax,q.fails=-100,-100,-100,"",0,0,0
function q.on()return e.AutoIndex or(e.Best or 0)>0 or e.BestCrate end q.limNames={pecanpie=true,turkey=true}
function q.isLimited(vS)if type(vS)~="string"then return false end local nr=T(vS)if q.limNames[nr]or ae.rar[nr]=="Limited"then return true end
pcall(q.mods)for F_,vT in pairs(q.si or{})do if type(vT)=="table"and vT.rarity=="Limited"and T(F_)==nr then return true end
end return false end function q.limitedHere()local ns=e.MainAccount return type(ns)~="string"or ns==""or ns:lower()==K.Name:lower()
end function q.mods()if q.si and A()-q.modAt<120 then return true end local nt=ag:FindFirstChild("Modules")if not nt then return false end
local function iw(Ga)local vU=nt:FindFirstChild(Ga)if not vU then return nil end local Gb,vV=pcall(require,vU)
return(Gb and type(vV)=="table")and vV or nil end q.si,q.arm,q.ci=iw("SquishyInfo"),iw("AutoRollRules"),iw("CrateInfo")
q.modAt=A()pcall(function()for MO,nu in ipairs(nt:GetChildren())do if nu:IsA("ModuleScript")and nu.Name:match("^%u%a+Config$")then
local ix=iw(nu.Name)for MP,nv in ipairs({"freeButter","paidButter"})do if ix and type(ix[nv])=="string"and ix[nv]~=""then q.limNames[T(ix[nv])]=true end
end end end end)if not q.si then return false end local nw={}if q.arm and type(q.arm.tierOf)=="table"then for nx in pairs(q.arm.tierOf)do
local iy=q.si[nx]if type(iy)=="table"and iy.rarity~="Limited"and not iy.incomeType and not iy.hiddenAfter then nw[T(nx)]=nx end
end end q.roll=nw local iz={}for Gc,Gd in pairs(nw)do local fF=q.si[Gd]if type(fF)=="table"and type(fF.income)=="number"and not fF.incomeType then
iz[#iz+1]={k=Gc,inc=fF.income,pr=tonumber(fF.price)or 0}end end table.sort(iz,function(ny,nz)if ny.inc~=nz.inc then return ny.inc>nz.inc end return ny.pr>nz.pr end)
q.order=iz local iA,nA,nB local Ge=(q.ci and type(q.ci.crates)=="table")and q.ci.crates or{}for Gf,nC in pairs(Ge)do
local nD=type(nC)=="table"and tonumber(nC.price)if nD and(not nA or nD>nA)then iA,nA,nB=Gf,nD,nC.title end end
q.bestCrate,q.bestCrateName=iA and N.key(iA),iA q.bestCrateTitle=nB and N.key(nB)or nil return true end function q.rank(Gg)
local Gh,Gi=pcall(function()return q.arm.rankOf(Gg)end)return(Gh and tonumber(Gi))or 0 end function q.loadDisc(vW)
if type(vW)~="table"then return end local vX={}for Gj,Gk in pairs(vW)do if Gk then vX[T(tostring(Gj))]=true end end
q.disc,q.discAt=vX,A()end function q.fetch()q.discAt=A()local vY=ag:FindFirstChild("Remotes")local vZ=vY and vY:FindFirstChild("GetSquishiesDiscovered")
if not vZ then return end local Gl,Gm=pcall(function()return vZ:InvokeServer()end)if Gl then q.loadDisc(Gm)end
end function q.scanWax()local nE={}local v0=c.plot and c.plot:FindFirstChild("WaxStations")if v0 then for MQ,v1 in ipairs(v0:GetChildren())do
local v2=v1:FindFirstChild("SquishyPlaceHolder")if v2 and v1:GetAttribute("HasSquishy")then for MR,v3 in ipairs(v2:GetChildren())do if v3:IsA("Model")then nE[T(v3 .Name)]=true end end
end end end for v4,Gn in pairs(q.placedAt)do if A()-Gn<20 then nE[v4]=true else q.placedAt[v4]=nil end end q.waxing=nE
end function q.compute()local v5,nF,nG={},0,0 if q.disc then for nH in pairs(q.roll or{})do if not q.disc[nH]then
if q.waxing[nH]then nG=nG+1 else v5[nH],nF=true,nF+1 end end end end q.need,q.nNeed,q.nWax=v5,nF,nG local v6,nI={},e.Best or 0
local nJ=(nI==4)and q.stackMin or nil for Go,v7 in ipairs(q.order)do if(nJ and v7 .inc>nJ)or(not nJ and Go<=(nI==4 and 1 or nI))then v6[v7 .k]=true end
end q.best=v6 end function q.readStack()q.stackAt=A()local v8=ag:FindFirstChild("Remotes")local v9=v8 and v8:FindFirstChild("EditStack")
if not v9 then return end local Gp,dJ=pcall(function()return v9:InvokeServer("State",nil)end)if not(Gp and type(dJ)=="table"and type(dJ.state)=="table"and type(dJ.state.entries)=="table")then return end
local iB for MS,v_ in ipairs(dJ.state.entries)do local fG=type(v_)=="table"and q.si and q.si[tostring(v_.name)]
if type(fG)=="table"and type(fG.income)=="number"and not fG.incomeType and(not iB or fG.income<iB)then iB=fG.income end
end q.stackMin=iB q.stackFull=#dJ.state.entries>=(tonumber(dJ.state.capacity)or 100)end function q.want(nK)if(e.Best or 0)>0 and(next(q.best)or(e.Best==4 and q.stackMin))then
if q.best[nK]then return true end elseif e.Targets[nK]then return true end return e.AutoIndex==true and q.need[nK]==true
end function q.any()return next(e.Targets)~=nil or((e.Best or 0)>0 and next(q.best)~=nil)or(e.AutoIndex and next(q.need)~=nil)
or e.Best==4 end function q.placed(Gq)local fH=T(Gq)q.placedAt[fH],q.waxing[fH]=A(),true if q.need[fH]then q.need[fH],q.nNeed,q.nWax=nil,math.max(0,q.nNeed-1),q.nWax+1
D(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(am(fH)))if q.on()then task.spawn(pcall,q.sync,true)end
end end function q.rulesNow()local dK,fI={},{}for Gr,Gs in pairs(q.roll or{})do if q.want(Gr)then dK[Gs]=true end end
local Gt=type(getgenv)=="function"and getgenv()or _G local Gu=e.Campfire and next(dK)~=nil and Gt.SAB_CAMP_CRATES~=true and H.seat()~=nil
for wa,nL in pairs((not Gu and q.ci and type(q.ci.crates)=="table")and q.ci.crates or{})do if N.wanted(wa)or(type(nL)=="table"and type(nL.title)=="string"and N.wanted(nL.title))then fI[wa]=true end
end if not next(dK)and not next(fI)then return nil end if q.arm and type(q.arm.encode)=="function"then local Gv,wb=pcall(q.arm.encode,{rarities={},butters=dK,crates=fI,index=false})
if Gv and type(wb)=="string"then return wb end end local function wc(Gw)local iC={}for Gx in pairs(Gw)do iC[#iC+1]=Gx end table.sort(iC)return table.concat(iC,",")end
local fJ="adv:"if next(dK)then fJ=fJ..";butters:"..wc(dK)end if next(fI)then fJ=fJ..";crates:"..wc(fI)end return fJ
end function q.canon(Gy)local iD={}for wd in tostring(Gy or""):gmatch("[^;]+")do local nM,we=wd:match("^(%a+):(.*)$")
if not nM then nM,we="r",wd:gsub("^adv:","")end for Gz in we:gmatch("[^,]+")do iD[#iD+1]=nM.."="..Gz end end table.sort(iD)
return table.concat(iD,"|")end function q.sync(GA)if K:GetAttribute("AutoRoll")~=true then return end if A()<(q.pauseUntil or 0)then return end
local cV=q.rulesNow()if not cV or#cV>1900 then return end if q.canon(K:GetAttribute("AutoRollRules"))==q.canon(cV)then q.fails=0 return end
if not GA and A()-q.sentAt<4 then return end local wf=ag:FindFirstChild("Remotes")local wg=wf and wf:FindFirstChild("AutoRollAction")
if not wg then return end q.fails=q.fails+1 if q.fails>4 then q.fails,q.pauseUntil=0,A()+300 D("the game did not take the Auto Roll choices - trying again in 5 min")
return end q.sentAt=A()E.replaying=true pcall(function()wg:FireServer("Rules",cV)end)E.replaying=false e.ARrules=cV
local iE,iF=0,0 for MT in(cV:match("butters:([^;]*)")or""):gmatch("[^,]+")do iE=iE+1 end for MU in(cV:match("crates:([^;]*)")or""):gmatch("[^,]+")do iF=iF+1 end
local wh=iE.."/"..iF if q.told~=wh then q.told=wh D(("auto roll now stops on %d butters and %d crates"):format(iE,iF))end
end function q.tick()if not q.mods()then q.msg="index: the game's butter list cannot be read"return end if A()-q.discAt>30 then q.fetch()end
q.scanWax()if e.Best==4 and A()-(q.stackAt or-100)>60 then q.readStack()end q.compute()if q.on()then q.sync(false)end
local aU={}if e.AutoIndex then aU[#aU+1]=not q.disc and"index: reading..."or(q.nNeed+q.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(q.nNeed,q.nWax))end if e.Best==4 then local fK=0 for MV in pairs(q.best)do fK=fK+1 end
aU[#aU+1]=fK==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(fK,fK==1 and""or"s")
elseif(e.Best or 0)>0 and q.order[1]then aU[#aU+1]="best: "..am(q.order[1].k)end if e.BestCrate and q.bestCrateName then aU[#aU+1]="crate: "..q.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if P.got>0 then aU[#aU+1]="shower: "..P.got end q.msg=#aU>0 and table.concat(aU," | ")or"index / best: off"end
q.heard={}q.feed={}function q.feedAdd(GB)q.feed[#q.feed+1]=os.date("%H:%M ")..GB if#q.feed>40 then table.remove(q.feed,1)end
end function q.admin(wi,aA,iG)if wi~="Effect"then q.feedAdd(tostring(wi)..(aA~=nil and(": "..tostring(aA):sub(1,80))or""))
return end if aA~="ShowerTaken"and aA~="GoalPoint"then q.feedAdd(tostring(aA))end if aA=="Shower"then P.add(iG)return end
if aA=="ShowerTaken"then P.gone(iG)return end if aA=="ShowerClear"then P.drops={}return end if aA=="WaxGlow"then
local nN=type(iG)=="table"and tonumber(iG.SnapAt)if nN then q.snapAt=nN D(("ADMIN: every wax finishes in %ds%s"):format(math.floor(nN-o.srv()),(e.SnapGlaze~=false and e.Teams and e.TeamGlaze~="")and" - glaze team on for it"or""))
end return end aA=tostring(aA)cs("Admin "..aA)if aA~="GoalPoint"and A()-(q.heard[aA]or-100)>30 then q.heard[aA]=A()
D("ADMIN: "..aA)end end P.drops,P.tried,P.got,P.miss={},{},0,0 function P.add(nO)if type(nO)~="table"or type(nO.Pieces)~="table"then return end
for MW,a4 in pairs(nO.Pieces)do if type(a4)=="table"and a4 .Id~=nil and a4 .Position~=nil then P.drops[a4 .Id]={id=a4 .Id,butter=tostring(a4 .Butter or"?"),rar=tostring(a4 .Rarity or"?"),star=a4 .Star==true,
pos=a4 .Position,opens=tonumber(a4 .OpensAt)or 0,ends=tonumber(a4 .ExpiresAt)or 0}end end end function P.gone(fL)
if type(fL)~="table"or fL.Id==nil then return end P.drops[fL.Id]=nil if tonumber(fL.UserId)==o.uid then P.mine=fL.Id end
end function P.pick()local nP=o.srv()local nQ,wj for wk,cW in pairs(P.drops)do if nP>=cW.ends-0.3 then P.drops[wk]=nil
elseif nP>=cW.opens-0.2 and(P.tried[wk]or 0)<3 then local wl=(aR(cW.butter)and 1e6 or 0)+(cW.star and 1e5 or 0)+q.rank(cW.rar)*100-(cW.ends-nP)
if not nQ or wl>wj then nQ,wj=cW,wl end end end return nQ end function P.due()return e.Shower and c.running and next(P.drops)~=nil and not ad()and P.pick()~=nil
end function P.grab()local aV,nR=P.pick(),aq()if not(aV and nR)then return end P.tried[aV.id]=(P.tried[aV.id]or 0)+1
if d.hold then pcall(d.unpin,true)end aG(nR,aV.pos+Vector3 .new(0,di(nR)+0.5,0))ao(function()return P.mine==aV.id or ad()~=nil or not P.drops[aV.id]end,1.5)
if P.mine==aV.id or ad()then P.got,P.drops[aV.id]=P.got+1,nil D(("GRABBED %s [%s]%s from the admin shower"):format(am(T(aV.butter)),aV.rar,aV.star and" (star)"or""))
elseif not P.drops[aV.id]then P.miss=P.miss+1 end end local fM local function wm()if c.capHit then if e.AutoStart and A()-(c.capAt or 0)>300 then
c.capHit,c.placeFails=false,0 D("trying again after being stopped for 5 minutes")fM(true,true)else return nil,c.capMsg,"bad"
end end if c.busy then return nil,c.busyText,"ok"end if not aq()then return nil,"waiting for character","wait"end
if not c.plot or not c.plot.Parent then c.plot,c.padPart,c.sellSpot=bI(),nil,nil if not c.plot then return nil,"own plot not found yet","wait"end
end if not q.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local nS,wn=gs()
local cX=ad()if cX then local b4=am(T(cX))if q.isLimited(cX)and not q.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(b4,e.MainAccount),"wait"
end if not aR(cX)and not q.isLimited(cX)then local nT=(ab.gift and T(ab.gift)==T(cX)and A()-ab.giftAt<600)and"gift"or"not ticked"
if not e.SellJunk then return nil,("holding %s (%s) - selling is off"):format(b4,nT),"bad"end if c.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(b4,nT),"bad"end return"sell",("selling %s (%s)"):format(b4,nT),"warn"
end if e.NoWax and not(type(e.WaxOk)=="table"and e.WaxOk[T(cX)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(b4),"wait"end
if nS<1 then return nil,("holding %s - 0 free stations"):format(b4),"wait"end if z.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(b4),"wait"end
return"place",("waxing %s (%d free)"):format(b4,nS),"ok"end c.holding=false if e.Crates and not j.waiting and A()-(j.scanAt or 0)>1 and A()>(j.quietUntil or 0)then
j.scanAt=A()local nU=c.plot:FindFirstChild("CrateStand")if nU then for MX,fN in ipairs(nU:GetDescendants())do
if fN:IsA("ProximityPrompt")and fN.Enabled and kW(fN)then local bB=fN.ObjectText if bB==""then bB=db(nU,"TitleLabel")or""end
if bB~=""and N.wanted(bB)then local GC=go(bB):gsub("crate$","")local wo for wp in pairs(ae.members)do if go(wp)==GC then wo=wp end end
j.waiting,j.at,j.title,j.prompt=true,A(),bB,fN j.data={name=(bB:gsub("%s","")),rarity=wo,title=bB}D(bB.." found waiting on your stand")
end break end end end end local wq=N.wanted(j.data and j.data.name)or N.wanted(j.title)if e.Crates and(j.on or j.waiting)and wq then
local a5=j.title if A()<(j.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(a5),"bad"
end if j.on then if c.crateFails>=3 then j.ignoreUntil,c.crateFails=A()+120,0 D("could not press the "..a5 .." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(a5),"bad"end if A()-j.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(a5),"bad"
end if j.byYou and A()-j.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
a5,math.ceil(60-(A()-j.openedAt))),"idle"end return"cratesmart",("opening %s"):format(a5),"ok"end if j.at and A()-j.at>j.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(a5,math.floor(j.GIVEUP/60)),"bad"
end if j.summonFails>=3 then if A()-j.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(a5,
math.ceil(45-(A()-j.lastFail))),"bad"end j.summonFails,j.nearFails,j.prompt=0,0,nil D("trying the "..a5 .." again")
end if A()-j.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(a5),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(a5,(j.learned and j.learned.mode~="window")and" directly"or""),"ok"
end if(j.on or j.waiting)and not wq then local wr=j.title..tostring(j.rolledAt)if j.told~=wr then j.told=wr D(j.title.." is not ticked - leaving it to the game")
end end if j.rolled and not j.waiting and A()-j.rolledAt<6 and N.wanted(j.rolled)then return nil,j.rolled.." rolled - waiting for it to land","wait"
end if nS<1 then c.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(wn,wn),"wait"
end local nV=p7()if not nV then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local dL=bK()
if dL and rv(dL.name)then c.matchSince=nil if not e.Crates then return nil,("%s on the pad - crate opening is off"):format(dL.name),"idle"end
if A()-j.lastFail<8 then return nil,("%s on the pad - could not open it"):format(dL.name),"bad"end if not rO()then return nil,("%s rolled - waiting for it to land on the stand"):format(dL.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(dL.name),"ok"end local b5=kD()if b5 .state~="match"then
c.matchSince=nil if b5 .state=="skip"and not nV.Enabled then return nil,b5 .text.." (sold out)","idle"end return nil,b5 .text,b5 .level
end if not nV.Enabled then c.matchSince=nil return nil,"target on pad but Buy is off","wait"end local dM=A()if dM<c.noCashUntil then
local ws,GD=cr()if ws then return nil,("cash short: have $%s, price ~$%s"):format(aw(ws),aw(GD)),"bad"end return nil,(cr()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
aw(bn()),math.ceil(c.noCashUntil-dM)),cr()and"bad"or"wait"end if dM-c.lastBuyAt<e.BuyGap then return nil,"cooldown after last buy","wait"end
do local wt,wu=cr()if wt then c.noCashUntil=dM+8 return nil,("cash short: have $%s, price %s - not buying"):format(aw(wt),wu==math.huge and"unreadable"or("~$"..aw(wu))),"bad"
end end c.matchSince=c.matchSince or dM local wv=dM-c.matchSince if wv<e.Confirm then return nil,("confirming %s (%.2fs)"):format(b5 .shown,wv),"ok"end
return"buy",("buying %s via %s"):format(b5 .shown,b5 .src),"ok"end d.DEPTH=11 function d.pinTick()local ww=d.hold
if not ww then return end local nW=K.Character local nX=nW and nW:FindFirstChild("HumanoidRootPart")if not nX then return end
nX.CFrame=ww nX.AssemblyLinearVelocity=Vector3 .new(0,0,0)for MY,iH in ipairs(nW:GetChildren())do if iH:IsA("BasePart")and iH.CanCollide then d.noclip[iH]=true iH.CanCollide=false end
end end d.noclip=setmetatable({},{__mode="k"})function d.pin(GE,wx)d.hold=GE if wx then d.surface=wx end end function d.unpin(GF)
if not d.hold then return end d.hold=nil for wy in pairs(d.noclip)do pcall(function()if wy.Parent then wy.CanCollide=true end end)end
d.noclip=setmetatable({},{__mode="k"})local wz=aq()if wz and d.surface and not GF then aG(wz,d.surface.Position,d.surface.Position+d.surface.LookVector)
ah(0.1)end end function d.home()local bC,wA=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder"),aq()
if not(bC and bC:IsA("BasePart")and wA)then return nil end local wB=pW()or bC.Position local iI=Vector3 .new(wB.X-bC.Position.X,0,wB.Z-bC.Position.Z)
iI=iI.Magnitude>0.1 and iI.Unit or Vector3 .new(0,0,1)local iJ=bC.Position+iI*6 local wC=g5(iJ.X,bC.Position.Y,iJ.Z,{bC})
return CFrame.new(iJ.X,(wC and wC.Y or bC.Position.Y)+di(wA),iJ.Z)end function d.ground(GG,wD,GH)local nY,nZ={K.Character},nil
for MZ=1,12 do local n0=RaycastParams.new()n0 .FilterType=Enum.RaycastFilterType.Exclude n0 .FilterDescendantsInstances=nY
local iK=ak:Raycast(Vector3 .new(GG,wD,GH),Vector3 .new(0,-2000,0),n0)if not iK then break end nZ,wD=iK,iK.Position.Y-0.05
nY[#nY+1]=iK.Instance end return nZ and nZ.Position.Y end function d.parkHome()local n1=d.home()if not n1 then return false end
local dN=n1 .Position local GI=d.ground(dN.X,dN.Y+300,dN.Z)or(dN.Y-3)d.pin(CFrame.new(dN.X,GI-8,dN.Z),n1)return true
end d.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function d.ghostMode()return e.Ghost and 2 or(e.GhostHelps and 1 or 0)end
function d.setGhost(iL)e.Ghost,e.GhostHelps=iL==2,iL==1 if iL<2 then task.spawn(function()while c.busy do ah(0.1)end
if d.ghostMode()<2 and d.hold and not F.home then pcall(d.unpin)end end)end d.paintGhost()D("ghost: "..d.GHOST[iL][1]:sub(8):lower())
end function d.cycleGhost()d.setGhost((d.ghostMode()+1)%3)end function d.parkTick()if not(e.Ghost and c.running)or d.hold or c.busy then return end
local GJ=aq()if not GJ or H.seat()then return end d.parkHome()end H.n,H.fails,H.nextAt,H.msg,H.lost=0,0,0,"no campfire right now",0
function H.uid()local GK,GL=pcall(function()return K.UserId end)return GK and GL or 0 end function H.seat()local wE=ak:FindFirstChild("NightSeats")
if wE then for M0,n2 in ipairs(wE:GetChildren())do if n2 .Name=="LogSeat"and n2:GetAttribute("Occupant")==H.uid()then return n2 end
end end local wF=K.Character local wG=wF and wF:FindFirstChildOfClass("Humanoid")local n3=wG and wG.SeatPart return(n3 and n3 .Name=="LogSeat")and n3 or nil
end function H.logs()local wH=ak:FindFirstChild("NightSeats")local n4,n5={},{}for M1,cY in ipairs(wH and wH:GetChildren()or{})do
local n6=cY.Name=="LogSeat"and cY:FindFirstChildOfClass("ProximityPrompt")if n6 then n4[#n4+1]=cY local n7=cY:GetAttribute("Occupant")
local GM=(n7~=nil and n7~=0 and n7~="")or(cY:IsA("Seat")and cY.Occupant~=nil)if not GM and n6 .Enabled then n5[#n5+1]={st=cY,p=n6}end
end end return n4,n5 end function H.due()if not(e.Campfire and c.running)or A()<H.nextAt then return false end
local GN=ak:FindFirstChild("NightSeats")if not GN then if H.wasOn then H.wasOn,H.fails,H.lost=false,0,0 end H.msg="no campfire now (weather events)"
return false end H.wasOn=true if H.seat()then H.sitAt=H.sitAt or A()H.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(K:GetAttribute("CampfireBoost")or"?"))
return false end if H.sitAt then H.lost,H.sitAt=H.lost+1,nil if H.lost>=4 then H.nextAt,H.msg=A()+600,"kept losing the seat - leaving the campfire for 10 min"
D(H.msg)return false end end return true end function H.sit()local GO,fO=ak:FindFirstChild("NightSeats"),aq()
if not GO or not fO then return end local iM,fP=H.logs()if#iM==0 then local GP=ak:FindFirstChild("NightCampfire")
local GQ,n8=pcall(function()return GP:GetPivot().Position end)if not GQ then H.nextAt,H.msg=A()+10,"the campfire is not loaded yet"return end
d.unpin(true)pcall(function()K:RequestStreamAroundAsync(n8,3)end)aG(fO,n8+Vector3 .new(0,3,9),n8)ao(function()iM,fP=H.logs()return#iM>0 end,6)
if#iM==0 then H.nextAt,H.msg=A()+15,"the campfire's logs did not load - trying again soon"return end end local wI=fO.HumanoidRootPart.Position
if#fP==0 then H.nextAt,H.msg=A()+10,"the campfire is full - waiting for a log"return end table.sort(fP,function(GR,GS)return(GR.st.Position-wI).Magnitude<(GS.st.Position-wI).Magnitude end)
local n9,GT=fP[1].st,fP[1].p d.unpin(true)local dO=n9:IsA("BasePart")and n9 .CFrame or CFrame.new(n9:GetPivot().Position)
aG(fO,dO.Position+dO.LookVector*2+Vector3 .new(0,2.5,0),dO.Position)ah(0.25)local GU=ev(GT,function()return H.seat()~=nil end)
if not GU then aG(fO,dO.Position+Vector3 .new(0,2,0),dO.Position+dO.LookVector)ao(function()return H.seat()~=nil end,1.5)
end if H.seat()then H.n,H.fails,H.sitAt=H.n+1,0,A()D(("SAT at the campfire (+%s%% cash)"):format(tostring(K:GetAttribute("CampfireBoost")or"?")))
else H.fails=H.fails+1 H.nextAt=A()+(H.fails>=3 and 60 or 5)H.msg="could not sit at the campfire"..(H.fails>=3 and" - trying again in a minute"or"")
if H.fails<=3 then D(H.msg)end end end J.msg,J.nextAt,J.at,J.pulls,J.claims,J.pullLeft,J.collectLeft,J.events="",0,0,0,0,0,0,{}
function J.refresh()J.at=A()local n_=ag:FindFirstChild("Remotes")if not n_ then return end local fQ,oa,dP=0,0,{}
local wJ,dQ=pcall(function()return n_.ClanRequest:InvokeServer("state")end)if wJ and type(dQ)=="table"and type(dQ.data)=="table"then dQ=dQ.data end
local wK=wJ and type(dQ)=="table"and dQ.tasks for M2,b6 in ipairs(wK and wK.list or{})do if not b6 .done and b6 .kind=="pull"then fQ=math.max(fQ,(b6 .goal or 0)-(b6 .progress or 0))end
if not b6 .done then dP[#dP+1]=("%s %d/%d"):format(tostring(b6 .text),b6 .progress or 0,b6 .goal or 0)end end
J.events={}for M3,dR in ipairs(n_:GetChildren())do if dR:IsA("RemoteFunction")and dR.Name:match("^%u%a+Action$")and dR.Name~="CrateAction"and dR.Name~="AutoRollAction"then
local GV,fR=pcall(function()return dR:InvokeServer("state")end)if GV and type(fR)=="table"and fR.live==true and type(fR.quests)=="table"then
J.events[#J.events+1]={r=dR,st=fR}for M4,aW in ipairs(fR.quests)do if not aW.done and aW.kind=="pull"then fQ=math.max(fQ,(aW.goal or 0)-(aW.progress or 0))end
if not aW.done and aW.kind=="collect"then oa=math.max(oa,(aW.goal or 0)-(aW.progress or 0))end if not aW.done then dP[#dP+1]=("%s %d/%d"):format(tostring(aW.text),aW.progress or 0,aW.goal or 0)end
end end end end J.pullLeft,J.collectLeft=fQ,oa J.msg=#dP>0 and("open: "..table.concat(dP,", "))or"all quests done for today"
end function J.claim()for M5,fS in ipairs(J.events)do local wL=fS.r.Name:gsub("Action$","")for M6,dS in ipairs(fS.st.quests)do
if dS.done and not dS.claimed then local GW,wM=pcall(function()return fS.r:InvokeServer("claimQuest",dS.id)end)
if GW and not(type(wM)=="table"and wM.ok==false)then J.claims=J.claims+1 D(("CLAIMED %s quest: %s (+%s)"):format(wL,tostring(dS.text),tostring(dS.points or dS.treats or"?")))
end ah(0.4)end end if fS.st.bonusReady==true then local GX=pcall(function()return fS.r:InvokeServer("claimBonus")end)
if GX then D(("CLAIMED %s daily quest bonus"):format(wL))end ah(0.4)end end end function J.tick()if not(e.Quests and c.running)then
if J.arPaused then J.resume("quests switched off")end return end if A()-J.at<(J.pullLeft>0 and 20 or 90)then return end
J.refresh()pcall(J.claim)if J.pullLeft<=0 and J.arPaused then J.resume("lever quests done")end end function J.pullDue()
return e.Quests and c.running and J.pullLeft>0 and A()>=J.nextAt and not E.busy end function J.lever()local wN=c.plot and c.plot:FindFirstChild("Lever")
local ob=wN and wN:FindFirstChild("Wheel")return ob and ob:FindFirstChildWhichIsA("ProximityPrompt"),ob end function J.resume(GY)
J.arPaused=false if J.arWas then J.arWas=false e.AutoRoll=true task.spawn(E.apply,GY)end end function J.pull()
local fT,oc=J.lever()if not fT or not oc or not oc:IsA("BasePart")then J.nextAt,J.msg=A()+300,"your lever was not found"return end
if not J.arPaused then J.arPaused=true J.arWas=e.AutoRoll if e.AutoRoll then e.AutoRoll=false E.apply("pulling the lever for a quest",true)
if E.isOn()then J.nextAt=A()+30 return end end D(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(J.pullLeft))
end if not fT.Enabled then J.nextAt=A()+1 return end cw(oc,fT)J.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,fT))then ri(fT)end
J.pulls=J.pulls+1 J.pullLeft=J.pullLeft-1 ah(0.6)if J.asked then J.nextAt=A()+600 D(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(J.asked)))
J.resume("a butter the game wants kept is on the pad")return end J.nextAt=A()+2.5 if J.pullLeft<=0 then J.at=0 end
end F.skip,F.skipN,F.n,F.calls,F.fails,F.nextAt,F.msg,F.tries={},0,0,0,0,0,"off",{}function F.can(b7,GZ)local od=b7:GetAttribute("PourOwner")
if type(od)~="number"or od==o.uid or not b7:GetAttribute("HasSquishy")then return false end if b7:GetAttribute("PourLong")~=true or b7:GetAttribute("PourFull")==true then return false end
local oe=b7:GetAttribute("PourId")if oe==nil or F.skip[oe]then return false end local wO,of,G0=b7:GetAttribute("Helpers"),0,tostring(o.uid)
if type(wO)=="string"then for G1 in wO:gmatch("[^,%s]+")do of=of+1 if G1==G0 then return false end end end if of>=6 then return false end
local iN=z.left(b7)if not iN then local wP=tonumber(b7:GetAttribute("PourEnd"))iN=wP and(wP-GZ)end if not iN or iN<=75 then return false end
local og=game:GetService("Players"):GetPlayerByUserId(od)if not og or og:GetAttribute("WaxHelpOff")==true then return false end
return true,og,oe end function F.list()local oh,G2={},o.srv()local wQ=ak:FindFirstChild("Plots")for M7,wR in ipairs(wQ and wQ:GetChildren()or{})do
local wS=wR~=c.plot and wR:FindFirstChild("WaxStations")for M8,oi in ipairs(wS and wS:GetChildren()or{})do local G3,G4,G5=F.can(oi,G2)
local oj=G3 and oi:FindFirstChild("SquishyPlaceHolder")if oj and oj:IsA("BasePart")then oh[#oh+1]={st=oi,p=G4,id=G5,part=oj}end
end end return oh end function F.due()local wT=(e.MemLimit or 0)>0 and math.floor(e.MemLimit*0.72)or 900 if e.Help and c.running and A()>=F.nextAt and(d.mem or 0)>wT then
F.nextAt,F.msg=A()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(d.mem,wT)return false
end return e.Help and c.running and A()>=F.nextAt end function F.skipIt(wU,wV)F.skip[wU],F.skipN=wV,F.skipN+1
if F.skipN>600 then F.skip,F.skipN,F.tries={[wU]=wV},1,{}end end function F.goHome()local iO,b8=aq(),F.home F.home=nil
if not(iO and b8)then return end if e.Ghost and not H.seat()then d.unpin(true)if not d.parkHome()then pcall(aG,iO,b8 .Position,b8 .Position+b8 .LookVector)end
elseif d.hold or(iO.HumanoidRootPart.Position-b8 .Position).Magnitude>20 then d.unpin(true)pcall(aG,iO,b8 .Position,b8 .Position+b8 .LookVector)
end end function F.step()local ol,fU=F.list(),aq()if#ol==0 or not fU then F.nextAt=A()+15 F.msg=("helped %d waxes here%s | none to help right now"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")
F.goHome()return end local wW=fU.HumanoidRootPart local wX=wW.Position table.sort(ol,function(G6,G7)return(G6 .part.Position-wX).Magnitude<(G7 .part.Position-wX).Magnitude end)
local a6=ol[1]F.home=F.home or(d.hold and d.surface)or wW.CFrame local b9=a6 .part local fV=(b9 .Position+a6 .st:GetPivot().Position)/2
local iP=F.tries[a6 .id]or 0 if(e.Ghost or e.GhostHelps)and iP==0 and not H.seat()then d.pin(b9 .CFrame,F.home)
else d.unpin(true)local om=iP==0 and g5(fV.X,b9 .Position.Y,fV.Z,{b9})if om and math.abs(om.Y-b9 .Position.Y)<8 then
aG(fU,Vector3 .new(fV.X,om.Y+di(fU),fV.Z),b9 .Position)else aG(fU,b9 .Position+Vector3 .new(0,b9 .Size.Y/2+3,0),fV)
end end ah(0.3)local fW=ag:FindFirstChild("Remotes")fW=fW and fW:FindFirstChild("ClanRequest")if not fW then F.nextAt,F.msg=A()+60,"the game's help remote is missing"return end
local iQ,bD=pcall(function()return fW:InvokeServer("help",a6 .st:GetAttribute("PourOwner"),tonumber(a6 .st.Name))end)
if iQ and type(bD)=="table"and bD.ok then F.n,F.fails=F.n+1,0 F.skipIt(a6 .id,"helped")D(("HELPED %s's wax (station %s)"):format(a6 .p.DisplayName,a6 .st.Name))
F.msg=("helped %d waxes here%s"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")elseif iQ and type(bD)=="table"and tostring(bD.reason or""):lower():find("walk up",1,true)and iP<2 then
F.tries[a6 .id]=iP+1 F.nextAt=A()+0.3 elseif iQ and type(bD)=="table"and tostring(bD.reason or""):lower():find("moment",1,true)then
F.waits=(F.waits or 0)+1 F.nextAt=A()+1.6 else local wY=(iQ and type(bD)=="table"and tostring(bD.reason or"refused"))or("error: "..tostring(bD))
F.skipIt(a6 .id,wY)F.fails=F.fails+1 if F.fails<=3 then D(("help refused for %s's wax: %s"):format(a6 .p.DisplayName,wY))end
if F.fails>=5 then F.fails,F.nextAt,F.msg=0,A()+60,"the server keeps refusing helps - trying again in a minute"
F.goHome()end end F.nextAt=math.max(F.nextAt,A()+1.2)end function F.onCall(bE)if not e.HelpGuild or type(bE)~="table"or bE.p~="help"or bE.mine or bE.u==o.uid or not bE.u then return end
task.delay(1+math.random()*2,function()if not(c.alive and e.HelpGuild)then return end local fX=ag:FindFirstChild("Remotes")
fX=fX and fX:FindFirstChild("ClanRequest")if not fX then return end local wZ,fY=pcall(function()return fX:InvokeServer("callHelp",bE.u)end)
local w0=tostring(bE.n or bE.un or bE.u)if wZ and type(fY)=="table"and fY.ok then F.calls=F.calls+1 D(("HELPED guildmate %s's wax from here (their call)"):format(w0))
else D(("guild call from %s: %s"):format(w0,(wZ and type(fY)=="table"and tostring(fY.reason or"refused"))or tostring(fY)))
end end)end local function au(G8,w1,...)if c.busy then return end c.busy,c.busyText=true,G8 if d.hold and w1~=F.step then pcall(d.unpin)end
local G9=c.gen local G_,w2=pcall(w1,...)if c.gen~=G9 then return end c.busy,c.busyText=false,""if not G_ and w2~=jP then D("ERR "..tostring(w2))end
end local function Ha()if e.Campfire and H.seat()then if j.at and H.tickAt then j.at=j.at+(A()-H.tickAt)end H.tickAt=A()
H.due()c.reason,c.level=H.msg,"ok"return end H.tickAt=nil local aX,Hb,Hc=wm()c.reason,c.level=Hb,Hc if aX=="place"then au("waxing...",z.place)
elseif aX=="crate"then au("opening crate...",eG,true)elseif aX=="cratesmart"then au("opening crate...",j.smart)
elseif aX=="cratewin"then au("opening the crate window...",kY)elseif aX=="nocrate"then au("discarding crate...",eG,false)
elseif aX=="cratedrop"then au("discarding a crate that would not open...",j.drop)elseif aX=="sell"then au("selling...",vM)
elseif aX=="buy"then au("buying...",rl,false)elseif not aX and not c.matchSince and P.due()then au("grabbing a butter from the admin shower...",P.grab)
elseif not aX and not c.matchSince and H.due()then au("sitting at the campfire...",H.sit)elseif not aX and not c.matchSince and J.pullDue()and not ad()and not(bK()and aR(bK().name))then
au("pulling the lever for a quest...",J.pull)elseif e.Collect and not c.matchSince and A()-c.lastCollect>=(J.collectLeft>0 and e.Quests and math.min(e.Every,15)or e.Every)then
au("collecting money...",F8)elseif not aX and not c.matchSince and F.due()then au("helping a wax...",F.step)elseif F.home and not e.Help then
au("coming back...",F.goHome)elseif not c.busy then d.parkTick()end end function fM(iR,Hd)if iR==c.running then return end
c.running=iR if not Hd then e.AutoStart=iR end if iR then c.capHit,c.placeFails,c.cashFails,c.sellFails,c.crateFails=false,0,0,0,0
j.lastFail,j.summonFails,j.ignoreUntil=0,0,0 c.noCashUntil,c.matchSince=0,nil c.lastCollect=A()c.plot=bI()or c.plot
D("START")else c.reason="stopped"D("STOP")end end do local bh=el(ar.auto)if bh==nil then bh=el(ar.autoOld)end
if type(bh)=="string"then bh=bh:gsub("%s+$","")if bh~=""then c.autoload=bh local He=kw(bh)D(He and("loaded config "..bh)or("config "..bh.." could not be loaded"))
end end end local l={bg=Color3 .fromRGB(12,13,18),panel=Color3 .fromRGB(19,21,28),panel2=Color3 .fromRGB(36,39,51),
raise=Color3 .fromRGB(26,29,38),lit=Color3 .fromRGB(42,36,24),line=Color3 .fromRGB(44,48,62),text=Color3 .fromRGB(240,242,248),dim=Color3 .fromRGB(140,147,166),faint=Color3 .fromRGB(86,92,110),
accent=Color3 .fromRGB(255,193,77),accent2=Color3 .fromRGB(255,128,60),ink=Color3 .fromRGB(30,21,6),good=Color3 .fromRGB(56,214,136),warn=Color3 .fromRGB(255,178,74),bad=Color3 .fromRGB(255,94,110),
info=Color3 .fromRGB(112,152,255),white=Color3 .fromRGB(255,255,255),}local Hf={ok=l.good,wait=l.warn,warn=l.warn,bad=l.bad,idle=l.dim}
local oo={Common=Color3 .fromRGB(176,182,194),Rare=Color3 .fromRGB(86,156,255),Epic=Color3 .fromRGB(182,104,255),
Legendary=Color3 .fromRGB(255,200,64),Mythic=Color3 .fromRGB(255,84,150),Celestial=Color3 .fromRGB(128,158,255),
Divine=Color3 .fromRGB(255,140,64),Dream=Color3 .fromRGB(232,208,128),["Sugar Rush"]=Color3 .fromRGB(255,118,216),
Picnic=Color3 .fromRGB(255,108,96),Dotonbori=Color3 .fromRGB(80,226,255),Limited=Color3 .fromRGB(255,84,96),}
local af={x=Enum.Font.GothamBlack,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
pcall(function()local w3,w4,w5,w6=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if w3 and w4 and w5 and w6 then af.x,af.b,af.m,af.r=w3,w4,w5,w6 end end)pcall(function()local w7=Enum.Font.RobotoMono if w7 then af.mono=w7 end end)
local function L(Hg,Hh,Hi)local Hj,op=pcall(Instance.new,Hg)if not Hj then c.uiErrs=c.uiErrs+1 return nil end
for Hk,Hl in pairs(Hh)do if not pcall(function()op[Hk]=Hl end)then c.uiErrs=c.uiErrs+1 end end op.Parent=Hi return op
end local function aa(Hm,Hn)L("UICorner",{CornerRadius=UDim.new(0,Hn or 8)},Hm)end local a={shown=setmetatable({},{__mode="k"}),lit=setmetatable({},{__mode="k"}),
sw=setmetatable({},{__mode="k"}),ord=setmetatable({},{__mode="k"}),tabsAll={}}function a.put(iS,oq)if iS and a.shown[iS]~=oq then a.shown[iS]=oq iS.Text=oq end
end function a.stroke(Ho,Hp,Hq)return L("UIStroke",{Color=Hp or l.line,Thickness=1,Transparency=Hq or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},Ho)
end function a.grad(Hr,Hs,Ht,Hu)local Hv,w8=pcall(function()return ColorSequence.new(Hs,Ht)end)if Hv and w8 then return L("UIGradient",{Color=w8,Rotation=Hu or 0},Hr)end
end function a.pad(Hw,w9,w_,Hx,Hy)L("UIPadding",{PaddingLeft=UDim.new(0,w9 or 0),PaddingTop=UDim.new(0,w_ or 0),
PaddingRight=UDim.new(0,Hx or w9 or 0),PaddingBottom=UDim.new(0,Hy or w_ or 0)},Hw)end function a.list(Hz,HA,HB)
return L("UIListLayout",{Padding=UDim.new(0,HA or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=HB and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical},Hz)
end function a.ink(ot)local HC,HD=pcall(function()return 0.299*ot.R+0.587*ot.G+0.114*ot.B end)return(HC and HD>0.55)and l.ink or l.text
end function a.nextIn(xa)local xb=(a.ord[xa]or 0)+1 a.ord[xa]=xb return xb end local ou=K:FindFirstChildOfClass("PlayerGui")or K:WaitForChild("PlayerGui")
local xc=ou:FindFirstChild("SABFarmGui")if xc then xc:Destroy()end local ov=L("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},ou)local V={w=340,h=300,head=38,status=30,rail=44}pcall(function()
local iT=ak.CurrentCamera.ViewportSize if iT.X>100 and iT.Y>100 then V.w=math.clamp(math.floor(iT.X*0.48),320,400)
V.h=math.clamp(math.floor(iT.Y*0.86),250,360)end end)a.root=L("Frame",{Name="Root",Size=UDim2 .new(0,V.w,0,V.h),
Position=UDim2 .new(0,c.winPos and c.winPos[1]or 10,0,c.winPos and c.winPos[2]or 44),BackgroundColor3=l.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true},ov)
aa(a.root,14)a.stroke(a.root,l.line,0)a.grad(a.root,l.white,Color3 .fromRGB(205,208,222),90)local xd=UDim2 .new(1,0,1,0)
local function M9(xe,xf)return UDim2 .new(xe,0,0,0),UDim2 .new(xf,(xe+xf>0.99)and 0 or-4,1,0)end local function aj(HE,HF,fZ,HG,HH,HI)
local ow=L("TextButton",{Text=HF,Position=HH,Size=HI,BackgroundColor3=fZ,BorderSizePixel=0,Font=af.b,TextSize=HG,TextColor3=a.ink(fZ),AutoButtonColor=true},HE)
aa(ow,8)if fZ==l.panel2 or fZ==l.raise or fZ==l.panel then a.stroke(ow,l.line,0.4)end return ow end local function iU(HJ,HK,HL,HM,HN)
local iV=L("TextBox",{Text=HK,PlaceholderText=HL,Position=HM,Size=HN,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.m,TextSize=12,TextColor3=l.text,PlaceholderColor3=l.faint,
ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},HJ)aa(iV,8)a.stroke(iV,l.line,0)a.pad(iV,9,0,6,0)
return iV end local iW=ak.CurrentCamera local function HO()local HP,iX=pcall(function()return iW and iW.ViewportSize end)
if HP and iX and iX.X>50 and iX.Y>50 then return iX end end local function b_(f0)local ox=HO()if not(ox and f0 and f0 .Parent)then return end
local HQ=pcall(function()local iY,xg=f0 .AbsolutePosition,f0 .AbsoluteSize local oy=70 local xh=math.clamp(iY.X,oy-xg.X,ox.X-oy)
local xi=math.clamp(iY.Y,0,ox.Y-math.min(xg.Y,oy))if math.abs(xh-iY.X)>0.5 or math.abs(xi-iY.Y)>0.5 then f0 .Position=UDim2 .new(0,math.floor(xh),0,math.floor(xi))
end end)return HQ end local function iZ(HR)local HT,oz=pcall(function()return HR.AbsolutePosition end)if HT and oz then return{math.floor(oz.X),math.floor(oz.Y)}end
end local dT={}c.dragMoved={}local function xj(f1,xk,oA)W(f1 .InputBegan:Connect(function(dU)if dU.UserInputType~=Enum.UserInputType.MouseButton1 and dU.UserInputType~=Enum.UserInputType.Touch then return end
local oB={start=dU.Position,from=xk.Position,moved=0,target=xk,input=dU,onDrop=oA}dT[f1],c.dragMoved[f1]=oB,0
local oC oC=dU.Changed:Connect(function()if dU.UserInputState==Enum.UserInputState.End and dT[f1]==oB then dT[f1]=nil
if oC then oC:Disconnect()end if oA then oA(oB.moved)end end end)end))end W(pG.InputChanged:Connect(function(i0)
if i0 .UserInputType~=Enum.UserInputType.MouseMovement and i0 .UserInputType~=Enum.UserInputType.Touch then return end
for HU,bi in pairs(dT)do local oD=bi.target if oD and oD.Parent then local xl,xm=i0 .Position.X-bi.start.X,i0 .Position.Y-bi.start.Y
bi.moved=math.max(bi.moved,math.abs(xl)+math.abs(xm))c.dragMoved[HU]=bi.moved oD.Position=UDim2 .new(bi.from.X.Scale,bi.from.X.Offset+xl,bi.from.Y.Scale,bi.from.Y.Offset+xm)
end end end))W(pG.InputEnded:Connect(function(i1)if i1 .UserInputType~=Enum.UserInputType.MouseButton1 and i1 .UserInputType~=Enum.UserInputType.Touch then return end
for HV,i2 in pairs(dT)do if i2 .input==i1 or i1 .UserInputType==Enum.UserInputType.MouseButton1 then dT[HV]=nil
if i2 .onDrop then i2 .onDrop(i2 .moved)end end end end))local function Q(HW,HY,HZ,H0,H1,H2,H3)return L("TextLabel",{Text=HY,Position=H2 or UDim2 .new(0,0,0,0),Size=H3 or xd,BackgroundTransparency=1,
Font=H1 and af.b or af.m,TextSize=HZ,TextColor3=H0,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true},HW)
end function a.row(xn,H4)return L("Frame",{Size=UDim2 .new(1,0,0,H4),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=a.nextIn(xn)},xn)end function a.card(xo,xp,xq)local dV=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(xo)},xo)aa(dV,11)a.stroke(dV,l.line,0.25)a.list(dV,5)a.pad(dV,8,8,8,9)
if xp then local oE=a.row(dV,14)L("Frame",{Size=UDim2 .new(0,3,0,10),Position=UDim2 .new(0,0,0.5,-5),BackgroundColor3=l.accent,
BorderSizePixel=0},oE)Q(oE,xp:upper(),9,l.dim,true,UDim2 .new(0,8,0,0),UDim2 .new(1,-8,1,0))if xq then local H5=Q(oE,xq,9,l.faint,false,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0))
H5 .TextXAlignment=Enum.TextXAlignment.Right end end return dV end function a.heading(H6,H7,oF)local oG=a.row(H6,oF and 34 or 22)
Q(oG,H7,16,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,20)).Font=af.x if oF then Q(oG,oF,10,l.dim,false,UDim2 .new(0,2,0,19),UDim2 .new(1,-4,0,14)).TextTruncate=Enum.TextTruncate.AtEnd end
return oG end a.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function a.skin(oH)local aP=a.sw[oH]if not aP then return end
local dW=tostring(oH.Text or""):match(":%s*(.-)%s*$")or""local ca=dW~=""and not a.OFF[dW]local oI=not aP.chips and(dW=="ON"or dW=="OFF")
aP.pill.Visible,aP.chip.Visible=oI,not oI if oI then aP.pill.BackgroundColor3=ca and l.accent or l.panel2 aP.knob.Position=ca and UDim2 .new(1,-16,0.5,-7)or UDim2 .new(0,2,0.5,-7)
aP.knob.BackgroundColor3=ca and l.white or l.dim else aP.chip.Text=dW~=""and dW or"-"aP.chip.BackgroundColor3=ca and l.accent or l.panel2
aP.chip.TextColor3=ca and l.ink or l.dim end oH.BackgroundColor3=ca and l.lit or l.raise if aP.edge then aP.edge.Color=ca and l.accent or l.line aP.edge.Transparency=ca and 0.55 or 0.45 end
end function a.switch(xr,H8,H9,f2)local a7=L("TextButton",{Name="Switch",Text=H8,TextTransparency=1,TextSize=8,Font=af.b,
Size=UDim2 .new(1,0,0,f2 and 36 or 28),BackgroundColor3=l.raise,BorderSizePixel=0,AutoButtonColor=true,LayoutOrder=a.nextIn(xr)},xr)
aa(a7,9)local az={edge=a.stroke(a7,l.line,0.45)}az.title=Q(a7,H9,11,l.text,true,UDim2 .new(0,10,0,f2 and 4 or 0),UDim2 .new(1,-100,0,f2 and 15 or 28))
az.title.TextWrapped,az.title.TextTruncate=false,Enum.TextTruncate.AtEnd if f2 then az.sub=Q(a7,f2,9,l.dim,false,UDim2 .new(0,10,0,19),UDim2 .new(1,-100,0,13))
az.sub.TextWrapped,az.sub.TextTruncate=false,Enum.TextTruncate.AtEnd end az.pill=L("Frame",{Size=UDim2 .new(0,34,0,18),Position=UDim2 .new(1,-42,0.5,-9),BackgroundColor3=l.panel2,
BorderSizePixel=0},a7)aa(az.pill,9)az.knob=L("Frame",{Size=UDim2 .new(0,14,0,14),Position=UDim2 .new(0,2,0.5,-7),BackgroundColor3=l.dim,
BorderSizePixel=0},az.pill)aa(az.knob,7)az.chip=L("TextLabel",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-8,0.5,0),Size=UDim2 .new(0,0,0,18),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=l.panel2,BorderSizePixel=0,Font=af.b,TextSize=9,TextColor3=l.dim,Text=""},a7)
aa(az.chip,9)a.pad(az.chip,10,0,10,0)L("UISizeConstraint",{MinSize=Vector2 .new(42,18),MaxSize=Vector2 .new(130,18)},az.chip)
az.chip.TextTruncate=Enum.TextTruncate.AtEnd a.sw[a7]=az W(a7:GetPropertyChangedSignal("Text"):Connect(function()a.skin(a7)end))
a.skin(a7)return a7 end function a.chips(oJ)if a.sw[oJ]then a.sw[oJ].chips=true a.skin(oJ)end end function a.line(H_,Ia)
local xs=a.row(H_,15)local xt=L("Frame",{Size=UDim2 .new(0,6,0,6),Position=UDim2 .new(0,1,0.5,-3),BackgroundColor3=Ia or l.dim,
BorderSizePixel=0},xs)aa(xt,3)local oK=Q(xs,"",10,l.dim,false,UDim2 .new(0,12,0,0),UDim2 .new(1,-12,1,0))oK.TextWrapped,oK.TextTruncate=false,Enum.TextTruncate.AtEnd
return oK,xt end function a.grow(xu,Ib,Ic)local i3=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=af.m,TextSize=Ib or 10,TextColor3=Ic or l.dim,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",Visible=false,LayoutOrder=a.nextIn(xu)},xu)
W(i3:GetPropertyChangedSignal("Text"):Connect(function()i3 .Visible=i3 .Text~=""end))return i3 end function a.note(Ie,If)
local xv=a.grow(Ie,9,l.dim)xv.Text=If return xv end function a.actions(Ig,xw)local Ih=a.row(Ig,28)local xx,oL={},#xw
for f3,xy in ipairs(xw)do xx[f3]=aj(Ih,xy[1],xy[2]or l.panel2,10,UDim2 .new((f3-1)/oL,f3>1 and 3 or 0,0,0),UDim2 .new(1/oL,(f3>1 and-3 or 0)+(f3<oL and-3 or 0),1,0))
end return table.unpack(xx)end local function M(cZ,i4,Ii,Ij)a.put(cZ,i4 and Ii or Ij)if not a.sw[cZ]and a.lit[cZ]~=i4 then
a.lit[cZ]=i4 cZ.BackgroundColor3=i4 and l.accent or l.panel2 cZ.TextColor3=a.ink(cZ.BackgroundColor3)end end a.title=L("Frame",{Size=UDim2 .new(1,0,0,V.head),BackgroundColor3=l.panel,BorderSizePixel=0,Active=true},a.root)
aa(a.title,14)L("Frame",{Size=UDim2 .new(1,0,0,14),Position=UDim2 .new(0,0,1,-14),BackgroundColor3=l.panel,BorderSizePixel=0},a.title)
L("Frame",{Size=UDim2 .new(1,0,0,1),Position=UDim2 .new(0,0,1,-1),BackgroundColor3=l.line,BorderSizePixel=0,ZIndex=2},a.title)
do local oM=L("Frame",{Size=UDim2 .new(0,26,0,26),Position=UDim2 .new(0,9,0.5,-13),BackgroundColor3=l.white,BorderSizePixel=0},a.title)
aa(oM,8)a.grad(oM,l.accent,l.accent2,45)local xz=Q(oM,"C",16,l.ink,true)xz.Font,xz.TextXAlignment=af.x,Enum.TextXAlignment.Center
local Ik=Q(a.title,"CHURN",15,l.text,true,UDim2 .new(0,42,0,4),UDim2 .new(0,120,0,18))Ik.Font=af.x Q(a.title,"butter farm  "..cm,9,l.dim,false,UDim2 .new(0,42,0,21),UDim2 .new(0,120,0,12))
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
BorderSizePixel=0},a.root)do local Il=a.list(a.tabs,3)pcall(function()Il.HorizontalAlignment=Enum.HorizontalAlignment.Center end)
a.pad(a.tabs,5,6,6,6)end a.railH=math.clamp(math.floor((V.h-V.head-12)/10)-3,20,34)local function bj(Im,In,Io)
local i5=L("TextButton",{Text=Im,Font=af.b,TextSize=15,TextColor3=l.text,TextTransparency=0.45,Size=UDim2 .new(1,0,0,a.railH),BackgroundColor3=l.raise,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,LayoutOrder=#a.tabsAll+1},a.tabs)aa(i5,9)local xA=L("Frame",{Size=UDim2 .new(0,3,0.56,0),Position=UDim2 .new(0,-5,0.22,0),BackgroundColor3=l.accent,
BorderSizePixel=0,Visible=false},i5)aa(xA,2)a.tabsAll[#a.tabsAll+1]={b=i5,bar=xA,name=In,sub=Io}return i5 end
a.tabFarm=bj("🏠","Home","what the farm is doing")a.tabRun=bj("🌾","Farm","the buy - wax - collect loop")a.tabBut=bj("🧈","Butters","what gets bought and waxed")
a.tabCrt=bj("📦","Crates","which crates get opened")a.tabPet=bj("🐾","Pets","adopt, wish, fuse")a.tabTeam=bj("👥","Teams","the right pets at the right moment")
a.tabSrv=bj("🤝","Server","helping, campfire, ghost")a.tabAdm=bj("⚡","Admin","admin abuse and its boosts")a.tabSet=bj("⚙","Settings","configs, startup, performance")
a.tabAlt=bj("🔗","Alts","several accounts working together")local function bk()local oN=L("ScrollingFrame",{Position=UDim2 .new(0,V.rail,0,V.head+V.status+10),
Size=UDim2 .new(1,-V.rail,1,-(V.head+V.status+10)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=l.accent,ScrollBarImageTransparency=0.35,
CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},a.root)
a.list(oN,8)a.pad(oN,8,2,10,12)return oN end a.farm,a.run,a.but,a.crt,a.pet,a.team,a.srv,a.adm,a.set=bk(),bk(),bk(),bk(),bk(),bk(),bk(),bk(),bk()
a.farm.Visible=true a.alt=bk()do local f4=a.farm local xC=a.row(f4,34)a.startB=aj(xC,"START",l.good,14,UDim2 .new(0,0,0,0),UDim2 .new(0.7,-3,1,0))
a.startB.Font=af.x a.grad(a.startB,l.white,Color3 .fromRGB(215,215,215),90)a.killB=aj(xC,"KILL",l.raise,12,UDim2 .new(0.7,3,0,0),UDim2 .new(0.3,-3,1,0))
a.killB.TextColor3=l.bad a.stroke(a.killB,l.bad,0.5)local Ip=a.row(f4,44)local function f5(xD,Iq,xE)local i6=L("Frame",{Position=UDim2 .new((xD-1)/xE,xD>1 and 2 or 0,0,0),Size=UDim2 .new(1/xE,-4,1,0),
BackgroundColor3=l.panel,BorderSizePixel=0},Ip)aa(i6,9)a.stroke(i6,l.line,0.3)local i7=Q(i6,"0",14,l.text,true,UDim2 .new(0,0,0,5),UDim2 .new(1,0,0,18))
i7 .Font,i7 .TextXAlignment,i7 .TextWrapped=af.x,Enum.TextXAlignment.Center,false local Ir=Q(i6,Iq,8,l.dim,true,UDim2 .new(0,0,0,25),UDim2 .new(1,0,0,12))
Ir.TextXAlignment=Enum.TextXAlignment.Center return i7 end a.sBought,a.sPlaced,a.sSold,a.sColl,a.sFree=f5(1,"BOUGHT",5),f5(2,"WAXED",5),f5(3,"SOLD",5),f5(4,"MONEY",5),f5(5,"FREE",5)
local xF=a.card(f4,"Right now")a.info=Q(a.row(xF,40),"",10,l.text,false)a.info.TextYAlignment=Enum.TextYAlignment.Top
a.tgt=Q(a.row(xF,14),"",10,l.good,true)a.tgt.TextWrapped,a.tgt.TextTruncate=false,Enum.TextTruncate.AtEnd local f6=a.card(f4,"Systems")
a.helpL=a.line(f6,l.info)a.campL=a.line(f6,l.accent2)a.questL=a.line(f6,l.good)a.arL=a.line(f6,l.accent)a.ixL=a.line(f6,oo.Dotonbori)
local xG=a.card(f4,"Activity")a.log=L("TextLabel",{Size=UDim2 .new(1,0,0,86),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",LayoutOrder=a.nextIn(xG)},xG)
aa(a.log,7)a.pad(a.log,7,5,7,5)end local function M_(Is,It)return a.row(It or a.farm,Is)end local an do local oO=a.run
a.heading(oO,"Farm","buy what rolls, wax it, collect the cash")local f7=a.card(oO,"Loop")a.colT=a.switch(f7,"COLLECT: ON","Collect cash","step on the collector by itself")
an=a.row(f7,26)Q(an,"collect every",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.45,-10,1,0))a.secB=iU(an,tostring(e.Every),"60",UDim2 .new(0.45,0,0,0),UDim2 .new(0.25,-4,1,0))
Q(an,"s",10,l.dim,false,UDim2 .new(0.7,-2,0,0),UDim2 .new(0,10,1,0))a.secSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
a.sellT=a.switch(f7,"SELL THEM: ON","Sell junk","anything not ticked is sold, never waxed")a.arT=a.switch(f7,"AUTO ROLL: OFF","Auto Roll","keep the game's Auto Roll pass running")
a.questT=a.switch(f7,"QUESTS: OFF","Event quests","claim them, pull or collect when asked")local oP=a.card(oO,"By hand")
a.buyB,a.plB=a.actions(oP,{{"BUY THE PAD",l.warn},{"WAX WHAT I HOLD",l.good}})a.sellB,a.crateB=a.actions(oP,{{"SELL WHAT I HOLD",l.panel2},{"OPEN CRATE NOW",l.panel2}})
an=a.row(oP,28)a.padB=aj(an,"SET PAD (stand on it)",l.panel2,10,UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))a.padL=Q(an,"",10,l.dim,false,UDim2 .new(0.5,10,0,0),UDim2 .new(0.5,-10,1,0))
end do local i8=a.but a.heading(i8,"Butters","what gets bought and waxed")local xH=a.card(i8,"Strategy")a.ixT=a.switch(xH,"AUTO INDEX: OFF","Auto Index","wax each butter missing from your Index")
a.bestT=a.switch(xH,"BEST BUTTER: OFF","Best butter","TOP 1-3 of the game, or UPGRADES")a.butList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i8)},i8)a.list(a.butList,5)end do local i9=a.crt a.heading(i9,"Crates","only ticked crates are opened")
local xI=a.card(i9,"Opening")a.crateT=a.switch(xI,"OPEN CRATES: ON","Open ticked crates","the rest are left for the game")
a.bcT=a.switch(xI,"BEST CRATE: OFF","Best crate too","the game's dearest one, new ones too")a.crtList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i9)},i9)a.list(a.crtList,5)end do local f8=a.pet a.heading(f8,"Pets","adopt, wish, fuse Bigs and Huges")
local f9=a.card(f8,"Automatic")a.pbT=a.switch(f9,"AUTO ADOPT: OFF","Auto adopt","pets marked BUY, from the pen")
a.pwT=a.switch(f9,"AUTO WISH: OFF","Auto wish","WISH pets, stacked to x5")a.pfT=a.switch(f9,"AUTO FUSE: OFF","Auto fuse","Bigs and Huges, never weakening a team")
a.pInfo=a.grow(f9,10,l.dim)a.note(f9,"BUY adopt it  -  ANY / BIG only its Big  -  WISH keep a wish going  -  AUTO fuse it as the plan says  /  KEEP never fuse it")
local xJ=a.card(f8,"The plan","best teams with every pet")a.planInfo=a.grow(xJ,10,l.text)a.note(xJ,"Copies are bought and wished for until you have what these teams need. A fuse only happens when every team is at least as good after it, so nothing gets weaker on the way.")
a.petList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=a.nextIn(f8)},f8)
a.list(a.petList,4)end do a.heading(a.team,"Teams","the right pets at the right moment")a.teamList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(a.team)},a.team)a.list(a.teamList,8)end do local i_=a.srv a.heading(i_,"Server","other players, the campfire, staying hidden")
local ja=a.card(i_,"Helping")a.helpT=a.switch(ja,"HELP WAXES: OFF","Help waxes","other players' waxes in this server")
a.helpGT=a.switch(ja,"GUILD CALLS: OFF","Guild calls","answer guildmates' \"need help\" calls")a.gxpT=a.switch(ja,"GUILD XP BUYS: OFF","Guild XP buys","spend guild points on Guild XP gifts (shop)")
a.srvHelp=a.line(ja,l.info)local xK=a.card(i_,"Campfire")a.campT=a.switch(xK,"CAMPFIRE: OFF","Sit at the campfire","+50% cash for each camper")
a.srvCamp=a.line(xK,l.accent2)local oQ=a.card(i_,"Ghost")a.ghostT=a.switch(oQ,"GHOST: OFF","Ghost mode","HELP: hidden helps  FULL: underground")
a.srvGhost=a.line(oQ,l.dim)a.note(oQ,"The round C button's small chip switches ghost too, without opening this window.",24)
end do local f_=a.adm a.heading(f_,"Admin abuse","the show, its boosts and the farm in it")local xL=a.card(f_,"When")
a.admBig=Q(a.row(xL,22),"-",15,l.text,true)a.admBig.Font=af.x a.admSub=Q(a.row(xL,14),"",10,l.dim,false)local Iu=a.card(f_,"Boosts now")
a.admBoost=a.grow(Iu,11,l.text)local oR=a.card(f_,"What the farm does")a.shT=a.switch(oR,"GRAB SHOWER: ON","Grab the butter shower","wanted pieces first, then the rarest")
a.snapT=a.switch(oR,"SNAP GLAZE: ON","Glaze team for the snap","every wax finishes at once")a.admStat=a.line(oR,l.accent)
local xM=a.card(f_,"Show feed")a.admFeed=L("TextLabel",{Size=UDim2 .new(1,0,0,70),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="nothing yet",LayoutOrder=a.nextIn(xM)},xM)
aa(a.admFeed,7)a.pad(a.admFeed,7,5,7,5)end do local c0=a.set a.heading(c0,"Settings","kept on your phone, per config")
local jb=a.card(c0,"Config")an=a.row(jb,28)a.cfgName=iU(an,"default","config name",UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))
a.cfgSave=aj(an,"SAVE",l.good,11,UDim2 .new(0.5,3,0,0),UDim2 .new(0.25,-6,1,0))a.cfgLoad=aj(an,"LOAD",l.accent,11,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
an=a.row(jb,26)a.cfgPrev=aj(an,"<",l.panel2,12,UDim2 .new(0,0,0,0),UDim2 .new(0,30,1,0))a.cfgPick=aj(an,"(none saved)",l.raise,10,UDim2 .new(0,34,0,0),UDim2 .new(1,-68,1,0))
a.cfgNext=aj(an,">",l.panel2,12,UDim2 .new(1,-30,0,0),UDim2 .new(0,30,1,0))a.cfgAuto=a.switch(jb,"LOAD IT ON LAUNCH: OFF","Load on launch","this config comes back every start")
a.cfgMsg=a.grow(jb,10,l.dim)local oS=a.card(c0,"Starting")a.startT=a.switch(oS,"START FARMING ON LOAD: ON","Start farming on load","START / STOP also sets this")
a.autoB=a.actions(oS,{{"INSTALL AUTOEXEC LOADER",l.panel2}})a.autoMsg=a.grow(oS,9,l.dim)local oT=a.card(c0,"If the game drops me")
a.rejT=a.switch(oT,"AUTO REJOIN: ON","Auto rejoin","after a disconnect or a restart")a.rejB=a.actions(oT,{{"REJOIN NOW",l.panel2}})
a.rejMsg=a.grow(oT,9,l.dim)local bF=a.card(c0,"Performance")a.pfCalm=a.switch(bF,"NO ANIMATIONS: OFF","No animations","stack squish, rainbows, pets walking")
a.pfLite=a.switch(bF,"LITE MODE: OFF","Lite mode","roll show, fireworks, toppings, labels off")a.pfBases=a.switch(bF,"BASES: ALL DRAWN","Bases","hidden bases' stacks also leave memory")
a.pfFps=a.switch(bF,"FPS CAP: GAME","FPS cap","lower keeps the phone cooler")a.pfHud=a.switch(bF,"HIDE GAME HUD: OFF","Hide the game's menus")
a.pfRender=a.switch(bF,"STOP 3D: OFF","Stop 3D","blank the world behind this window")an=a.row(bF,28)Q(an,"rejoin above",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.36,-10,1,0))
a.pfMem=iU(an,tostring(e.MemLimit),"1250",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))Q(an,"MB",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,22,1,0))
a.pfMemSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))a.pfInfo=a.line(bF,l.good)a.note(bF,"Everything here is undone when switched off or on KILL. Rejoin above: this phone struggles past ~1 GB; 0 = never.",24)
local Iv=a.card(c0,"Your game passes","read from the game")a.passInfo=a.grow(Iv,10,l.text)local Iw=a.card(c0,"About")
a.note(Iw,"CHURN "..cm.." for Stack A Butter Squishy. The round C button hides or shows this window - hold and drag it anywhere. Drag this window by its top bar. The farm keeps running either way.",40)
end for Na,Ix in ipairs({a.ghostT,a.bestT,a.pfBases,a.pfFps,a.cfgAuto})do a.chips(Ix)end local xN=L("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true},ou)
a.tgRoot=L("Frame",{Size=UDim2 .new(0,42,0,42),Position=c.togPos and UDim2 .new(0,c.togPos[1],0,c.togPos[2])or UDim2 .new(0,10,0.45,-20),
BackgroundColor3=l.accent,BorderSizePixel=0,Active=true},xN)aa(a.tgRoot,21)a.stroke(a.tgRoot,l.white,0.75)a.grad(a.tgRoot,l.white,Color3 .fromRGB(255,170,120),45)
a.tgBtn=L("TextButton",{Text="C",Size=xd,BackgroundTransparency=1,Font=af.x,TextSize=19,TextColor3=l.ink,AutoButtonColor=false},a.tgRoot)
a.tgDot=L("Frame",{Size=UDim2 .new(0,10,0,10),Position=UDim2 .new(1,-10,0,0),BackgroundColor3=l.dim,BorderSizePixel=0},a.tgRoot)
aa(a.tgDot,5)a.stroke(a.tgDot,l.bg,0)a.tgGhost=L("TextButton",{Text="G: OFF",Size=UDim2 .new(0,50,0,18),Position=UDim2 .new(0.5,-25,1,5),
BackgroundColor3=l.panel,Font=af.b,TextSize=9,TextColor3=l.dim,AutoButtonColor=false,BorderSizePixel=0},a.tgRoot)
aa(a.tgGhost,9)a.stroke(a.tgGhost,l.line,0)a.tgGhost.MouseButton1Click:Connect(function()d.cycleGhost()end)function d.paintGhost()
local ga=d.ghostMode()if a.ghostT then a.put(a.ghostT,d.GHOST[ga][1])end if a.tgGhost then a.tgGhost.Text=d.GHOST[ga][2]
a.tgGhost.BackgroundColor3=ga==2 and l.accent or(ga==1 and l.warn or l.panel)a.tgGhost.TextColor3=ga>0 and l.ink or l.dim
end end local bG={built=false,boxes={},at=0}function a.check(jc,oU)jc.Text=oU and"✓"or""jc.BackgroundColor3=oU and l.accent or l.bg
jc.TextColor3=l.ink local oV=jc.Parent if oV and oV:IsA("TextButton")then oV.BackgroundColor3=oU and l.lit or l.raise end
end local function xO(xP,xQ)e.Targets[xP]=xQ or nil local xR=bG.boxes[xP]if xR then a.check(xR,xQ)end end local function oW()
for Iy,Iz in pairs(bG.boxes)do a.check(Iz,e.Targets[Iy]==true)end end function a.tickBox(IA)local oX=L("TextButton",{Text="",Size=UDim2 .new(0,20,0,20),Position=UDim2 .new(1,-27,0.5,-10),
BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.x,TextSize=13,TextColor3=l.ink,AutoButtonColor=false},IA)aa(oX,6)
a.stroke(oX,l.line,0)return oX end local gb local function IB()local IC=a.card(a.butList,"Butter list")local oY=a.row(IC,26)
a.butInfo=Q(oY,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))local ID=aj(oY,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))
local IE=aj(oY,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))ID.MouseButton1Click:Connect(function()
for IF in pairs(e.Targets)do e.Targets[IF]=nil end oW()end)IE.MouseButton1Click:Connect(function()ae.at=0 kq()
gb(true)end)end gb=function(IG)if not kq()then if not a.butEmpty then a.butEmpty=Q(a.row(a.butList,40),"butter list not loaded yet - open this tab again in a moment",11,l.warn,false)
end return end if bG.built and not IG and bG.at==ae.at then return end for Nb,jd in ipairs(a.butList:GetChildren())do
if jd:IsA("Frame")or jd:IsA("TextButton")or jd:IsA("TextLabel")then jd:Destroy()end end bG.boxes,a.butEmpty={},nil
IB()for Nc,je in ipairs(ae.rarOrder)do local oZ=oo[je]or l.text local c1=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(a.butList)},a.butList)aa(c1,11)a.stroke(c1,oZ,0.7)a.list(c1,4)a.pad(c1,7,7,7,8)
local o0=a.row(c1,22)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=oZ,BorderSizePixel=0},o0)
local IH=Q(o0,je:upper(),11,oZ,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-74,1,0))IH.Font=af.x local II=aj(o0,"ALL",l.panel2,9,UDim2 .new(1,-54,0.5,-10),UDim2 .new(0,54,0,20))
local IJ=je II.MouseButton1Click:Connect(function()local xS=ae.members[IJ]or{}local xT=false for Nd,IK in ipairs(xS)do if not e.Targets[IK]then xT=true break end end
for Ne,IL in ipairs(xS)do xO(IL,xT)end end)for Nf,o1 in ipairs(ae.members[je]or{})do local jf=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,26),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(c1)},c1)aa(jf,8)local xU=Q(jf,am(o1),11,l.text,false,UDim2 .new(0,10,0,0),UDim2 .new(1,-44,1,0))
xU.TextWrapped,xU.TextTruncate=false,Enum.TextTruncate.AtEnd local xV=a.tickBox(jf)bG.boxes[o1]=xV local xW=o1
local function xX()xO(xW,not e.Targets[xW])end jf.MouseButton1Click:Connect(xX)xV.MouseButton1Click:Connect(xX)
end end oW()bG.built,bG.at=true,ae.at end function N.paint()for IM,IN in pairs(N.boxes)do a.check(IN,e.CrateTicks[IM]==true)end
if a.crtInfo then local o2,o3=0,0 for Ng in pairs(N.boxes)do o2=o2+1 end for Nh,IO in pairs(e.CrateTicks)do if IO then o3=o3+1 end end
a.put(a.crtInfo,("%d crates, %d ticked"):format(o2,o3))end if a.crateT then M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end
end function N.build()for Ni,jg in ipairs(a.crtList:GetChildren())do if jg:IsA("Frame")or jg:IsA("TextButton")or jg:IsA("TextLabel")then jg:Destroy()end
end N.boxes={}local o4=a.card(a.crtList,"All of them","worst first")local o5=a.row(o4,26)a.crtInfo=Q(o5,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))
local IP=aj(o5,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))local IQ=aj(o5,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
W(IP.MouseButton1Click:Connect(function()e.CrateTicks={}N.paint()end))W(IQ.MouseButton1Click:Connect(function()N.build()end))
for Nj,bH in ipairs(N.list())do local xY=oo[bH.rar or""]or l.text local dX=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,28),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(o4)},o4)aa(dX,8)L("Frame",{Size=UDim2 .new(0,3,0,14),Position=UDim2 .new(0,6,0.5,-7),BackgroundColor3=xY,BorderSizePixel=0},dX)
local xZ=Q(dX,(bH.title or bH.name)..(bH.guess and"  (?)"or""),11,xY,true,UDim2 .new(0,15,0,0),UDim2 .new(0.62,-15,1,0))
xZ.TextWrapped,xZ.TextTruncate=false,Enum.TextTruncate.AtEnd local IR=Q(dX,bH.price and("$"..aw(bH.price))or(bH.rar or""),10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0.38,-34,1,0))
IR.TextXAlignment=Enum.TextXAlignment.Right local x0=a.tickBox(dX)N.boxes[bH.k]=x0 local x1=bH.k local function x2()
e.CrateTicks[x1]=(not e.CrateTicks[x1])or nil N.paint()end W(dX.MouseButton1Click:Connect(x2))W(x0 .MouseButton1Click:Connect(x2))
end N.built=N.at N.paint()end local x3="farm"a.tabKeys={"farm","run","but","crt","pet","team","srv","adm","set","alt"}
local function aY(c2)x3=c2 for IS,o6 in ipairs(a.tabKeys)do a[o6].Visible=(o6==c2)local jh=a.tabsAll[IS]if jh then
local o7=o6==c2 jh.b.BackgroundTransparency,jh.b.TextTransparency,jh.bar.Visible=o7 and 0 or 1,o7 and 0 or 0.45,o7
end end if c2=="pet"and not o.built then pcall(o.build)end if c2=="team"and not z.built then pcall(z.build)end
if c2=="crt"and(N.built~=N.at or not next(N.boxes))then N.build()end if c2=="but"then gb(false)end end o.RC={Common=Color3 .fromRGB(120,220,120),Rare=Color3 .fromRGB(90,170,255),Epic=Color3 .fromRGB(190,110,255),
Legendary=Color3 .fromRGB(255,210,70),Mythic=Color3 .fromRGB(255,90,150),Exotic=Color3 .fromRGB(90,235,215),Cosmic=Color3 .fromRGB(150,130,255)}
function a.flag(o8,x4,x5,x6)if x6 then o8 .Text=x6 end o8 .BackgroundColor3=x4 and x5 or l.bg o8 .TextColor3=x4 and a.ink(x5)or l.dim
end function o.paintRow(x7)local c3=o.rows and o.rows[x7]if not c3 then return end local c4=e.Pets[x7]or{}local x8=tonumber(c4 .f)==-1
a.flag(c3 .b,c4 .b,l.good)a.flag(c3 .g,c4 .g,l.accent,c4 .g and"BIG"or"ANY")a.flag(c3 .w,c4 .w,l.warn)a.flag(c3 .f,not x8,l.good,x8 and"KEEP"or"AUTO")
if c3 .row then c3 .row.BackgroundColor3=(c4 .b or c4 .w)and l.lit or l.raise end end function o.flag(o9,ji)local bl=e.Pets[o9]or{}
if ji=="f"then bl.f=tonumber(bl.f)~=-1 and-1 or nil elseif bl[ji]then bl[ji]=nil else bl[ji]=true end e.Pets[o9]=(bl.b or bl.g or bl.w or bl.f)and bl or nil
o.paintRow(o9)end function o.paintAll()for IT in pairs(o.rows or{})do o.paintRow(IT)end if a.pbT then M(a.pbT,e.PetBuy,"AUTO ADOPT: ON","AUTO ADOPT: OFF")
M(a.pwT,e.PetWish,"AUTO WISH: ON","AUTO WISH: OFF")M(a.pfT,e.AutoFuse,"AUTO FUSE: ON","AUTO FUSE: OFF")end end
function y.planText(IU)local x9=y.dreamT if not x9 then return"working the plan out..."end local IV,IW=y.needFor(""),y.needFor("Big")
local c5={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(IV,IW,y.slots())}for Nk,x_ in ipairs(y.dreamTeams or{})do c5[#c5+1]=x_.team:upper()..": "..table.concat(x_.names,", ")end
local jj,jk,jl=0,0,0 for ya,yb in pairs(x9)do local yc,IY=y.have(ya,IU)local Nl,IZ=y.goal(ya)jj=jj+math.max(0,yb.Huge-yc.Huge)
jk=jk+math.max(0,yb.Big-yc.Big)jl=jl+math.max(0,IZ-IY)end c5[#c5+1]=(jj+jk+jl==0)and"every planned pet is there"
or("to go: %d Huge, %d Big | %d more copies to find"):format(jj,jk,jl)if y.fuseMsg~=""then c5[#c5+1]=y.fuseMsg end
return table.concat(c5,"\n")end function o.live()if not o.built then o.build()return end if A()-(o.liveAt or 0)<1 then return end
o.liveAt=A()local o_=o.wishes()local dY=o.data()for jm,pa in pairs(o.rows)do local yd=y.status(jm,dY)pa.desc.Text=(o_[jm]and("wishing %dm | "):format(math.ceil(o_[jm]/60))or"")..(yd and(yd.." | ")or"")..pa.boostText
pa.desc.TextColor3=o_[jm]and l.text or l.dim end if a.planInfo then a.put(a.planInfo,y.planText(dY))end local ye=tonumber(K:GetAttribute("PetWishCredits"))or 0
a.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(dY and#(dY.pets or{})or 0,dY and tonumber(dY.maxOwned)or 60,
aw(o.money()),ye>0 and(" | free wishes "..ye)or"",o.buyMsg~=""and o.buyMsg or"-",o.wishMsg~=""and o.wishMsg or"-")
end function o.build()local jn=o.info()for Nm,jo in ipairs(a.petList:GetChildren())do if jo:IsA("Frame")or jo:IsA("TextLabel")or jo:IsA("TextButton")then jo:Destroy()end
end o.rows={}if not jn then Q(a.row(a.petList,30),"pet list not loaded yet - open this tab again in a moment",11,l.warn,false)
o.built=false return end local dZ={}for Nn,yf in ipairs(o.order())do local pb=jn.Pets[yf].rarity or"?"dZ[pb]=dZ[pb]or{}
table.insert(dZ[pb],yf)end local d0={}for No,yg in ipairs(jn.Rarities or{})do if dZ[yg]then d0[#d0+1]=yg end end
for yh in pairs(dZ)do if not table.find(d0,yh)then d0[#d0+1]=yh end end for Np,pc in ipairs(d0)do local jp=o.RC[pc]or l.text
local c6=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,BorderSizePixel=0,LayoutOrder=a.nextIn(a.petList)},a.petList)
aa(c6,11)a.stroke(c6,jp,0.7)a.list(c6,4)a.pad(c6,7,7,7,8)local yi=a.row(c6,18)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=jp,BorderSizePixel=0},yi)
local I0=Q(yi,pc:upper(),11,jp,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-11,1,0))I0 .Font=af.x for Nq,jq in ipairs(dZ[pc])do
local gc=L("Frame",{Size=UDim2 .new(1,0,0,54),BackgroundColor3=l.raise,BorderSizePixel=0,LayoutOrder=a.nextIn(c6)},c6)
aa(gc,8)local pd=Q(gc,o.nice(jq),11,jp,true,UDim2 .new(0,9,0,5),UDim2 .new(1,-172,0,22))pd.TextWrapped,pd.TextTruncate=false,Enum.TextTruncate.AtEnd
local I1,I2=pcall(function()return jn.describe(jq)end)local yj=I1 and tostring(I2)or""local pe=Q(gc,yj,9,l.dim,false,UDim2 .new(0,9,0,31),UDim2 .new(1,-18,0,19))
pe.TextYAlignment,pe.TextTruncate=Enum.TextYAlignment.Top,Enum.TextTruncate.AtEnd local function jr(I3,I4,I5)
local yk=aj(gc,I3,l.bg,8,UDim2 .new(1,I4,0,5),UDim2 .new(0,I5,0,22))yk.AutoButtonColor=true return yk end local yl,ym,yn,yo=jr("BUY",-164,30),jr("ANY",-131,30),jr("WISH",-98,34),jr("AUTO",-61,56)
local js=jq yl.MouseButton1Click:Connect(function()o.flag(js,"b")end)ym.MouseButton1Click:Connect(function()o.flag(js,"g")end)
yn.MouseButton1Click:Connect(function()o.flag(js,"w")end)yo.MouseButton1Click:Connect(function()o.flag(js,"f")end)
o.rows[jq]={b=yl,g=ym,w=yn,f=yo,name=pd,desc=pe,boostText=yj,row=gc}end end o.built=true o.paintAll()end function d.paint()
M(a.pfLite,e.Lite,"LITE MODE: ON","LITE MODE: OFF")M(a.pfCalm,e.Calm,"NO ANIMATIONS: ON","NO ANIMATIONS: OFF")
M(a.pfHud,e.HideHud,"HIDE GAME HUD: ON","HIDE GAME HUD: OFF")M(a.pfRender,e.NoRender,"STOP 3D: ON","STOP 3D: OFF")
M(a.pfBases,e.HideBases,d.BASES[d.basesMode()],d.BASES[0])M(a.pfFps,(e.FpsCap or 0)~=0,"FPS CAP: "..tostring(e.FpsCap),"FPS CAP: GAME")
if not a.pfMem:IsFocused()then a.pfMem.Text=tostring(e.MemLimit)end end function d.applyAll()if e.Lite then d.lite(true)end
if e.Calm then d.calm(true)end if e.HideHud then d.hideHud(true)end if e.NoRender then d.render(true)end if e.HideBases then d.bases(true)end
if(e.FpsCap or 0)~=0 then d.cap(e.FpsCap)end d.paint()end W(a.pfLite.MouseButton1Click:Connect(function()d.lite(not e.Lite)d.paint()end))
W(a.pfCalm.MouseButton1Click:Connect(function()d.calm(not e.Calm)d.paint()end))W(a.pfHud.MouseButton1Click:Connect(function()d.hideHud(not e.HideHud)d.paint()end))
W(a.pfRender.MouseButton1Click:Connect(function()d.render(not e.NoRender)d.paint()end))W(a.pfBases.MouseButton1Click:Connect(function()d.setBases((d.basesMode()+1)%3)d.paint()end))
W(a.pfFps.MouseButton1Click:Connect(function()local I6=table.find(d.CAPS,e.FpsCap or 0)or 1 local yp=d.CAPS[(I6%#d.CAPS)+1]
if not d.cap(yp)and yp~=0 then D("this executor cannot cap fps")end d.paint()end))W(a.pfMemSet.MouseButton1Click:Connect(function()
local pf=tonumber(a.pfMem.Text)if pf and pf>=0 then e.MemLimit=math.floor(pf)end d.paint()end))function z.names()
local pg={"(none)"}for Nr,I7 in ipairs((z.teams()))do pg[#pg+1]=I7 .name end return pg end function z.cycle(ph,I8)
local jt=z.names()local I9=e[ph]~=""and e[ph]or"(none)"local ju=table.find(jt,I9)or 1 ju=((ju-1+I8)%#jt)+1 e[ph]=jt[ju]=="(none)"and""or jt[ju]
z.paint()end function z.paint()if not z.built then return end M(a.tmT,e.Teams,"AUTO TEAMS: ON","AUTO TEAMS: OFF")
M(a.tmBuild,e.AutoBuild,"AUTO BUILD TEAMS: ON","AUTO BUILD TEAMS: OFF")local pj={}for Ns,I_ in ipairs((z.teams()))do pj[I_.name]=true end
for Ja,yq in pairs(z.pick)do local d1=e[Ja]yq.Text=d1==""and"(none)"or(pj[d1]and d1 or(d1 .." (missing)"))yq.TextColor3=(d1~=""and not pj[d1])and l.bad or l.text
end if not a.tmLead:IsFocused()then a.tmLead.Text=tostring(e.GlazeLead)end a.tmInfo.Text=(z.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(z.switches,z.finished,z.glazed,y.fused)
..(y.buildMsg~=""and("\n"..y.buildMsg)or"")local Jb,jv=o.srv(),{}for Nt,jw in ipairs(z.list or{})do jv[#jv+1]=("st %-2s %-22s %9s  helps %d"):format(jw.st.Name,am(T(jw.name)):sub(1,22),z.clock(jw.ends-Jb),jw.helps)
end a.tmList.Text=#jv>0 and table.concat(jv,"\n")or"no waxes running"end function z.build()for Nu,jx in ipairs(a.teamList:GetChildren())do
if jx:IsA("Frame")or jx:IsA("TextLabel")or jx:IsA("TextButton")then jx:Destroy()end end z.pick={}local jy=a.card(a.teamList,"Automatic")
a.tmT=a.switch(jy,"AUTO TEAMS: OFF","Auto teams","the right saved team for each moment")a.tmT.MouseButton1Click:Connect(function()
e.Teams=not e.Teams if e.Teams and e.TeamNormal==""then e.TeamNormal=z.current()end z.paint()end)a.tmBuild=a.switch(jy,"AUTO BUILD TEAMS: OFF","Auto build teams","again after new pets or fuses")
a.tmBuild.MouseButton1Click:Connect(function()e.AutoBuild=not e.AutoBuild z.paint()end)a.tmBuildNow=a.actions(jy,{{"BUILD TEAMS NOW",l.warn}})
a.tmBuildNow.MouseButton1Click:Connect(function()if z.editing then return end y.buildMsg="building..."task.spawn(function()local Jc,Jd=pcall(y.rebuild,"you asked")if not Jc then D("BUILD ERR "..tostring(Jd))end end)
end)a.tmInfo=a.grow(jy,10,l.dim)local yr=a.card(a.teamList,"Which team when")local function jz(jA,Je,Jf)local gd=a.row(yr,54)
Q(gd,Je,11,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,15))local ys=Q(gd,Jf,9,l.dim,false,UDim2 .new(0,2,0,14),UDim2 .new(1,-4,0,13))
ys.TextWrapped,ys.TextTruncate=false,Enum.TextTruncate.AtEnd local Jg=aj(gd,"<",l.panel2,12,UDim2 .new(0,0,0,29),UDim2 .new(0,30,0,24))
local yt=aj(gd,"(none)",l.bg,10,UDim2 .new(0,34,0,29),UDim2 .new(1,-68,0,24))local Jh=aj(gd,">",l.panel2,12,UDim2 .new(1,-30,0,29),UDim2 .new(0,30,0,24))
Jg.MouseButton1Click:Connect(function()z.cycle(jA,-1)end)Jh.MouseButton1Click:Connect(function()z.cycle(jA,1)end)
yt.MouseButton1Click:Connect(function()z.cycle(jA,1)end)z.pick[jA]=yt end jz("TeamNormal","Normal","the rest of the time: money + luck")
jz("TeamFull","Full","every station busy: money + wax speed")jz("TeamGlaze","Glaze","worn just before a wax finishes")
local jB=a.row(yr,26)Q(jB,"glaze lead",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.36,-2,1,0))a.tmLead=iU(jB,tostring(e.GlazeLead),"45",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))
Q(jB,"s",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,12,1,0))local Ji=aj(jB,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
Ji.MouseButton1Click:Connect(function()local jC=tonumber(a.tmLead.Text)if jC and jC>=5 and jC<=600 then e.GlazeLead=math.floor(jC)else a.tmLead.Text=tostring(e.GlazeLead)end
z.paint()end)jz("TeamWax","Wax","while a butter is placed: head starts")local yu=a.card(a.teamList,"Your waxes","time left, helps")
a.tmList=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=false,Text="",LayoutOrder=a.nextIn(yu)},yu)aa(a.tmList,7)a.pad(a.tmList,7,5,7,6)
local Jj=a.card(a.teamList,"How it works")a.note(Jj,"Every running wax goes at the speed of the pets you wear right now (the times above are the stations' own countdowns), head starts are decided when a butter is placed, and the glaze is rolled when a wax finishes. So: WAX team while placing, GLAZE team at a finish, FULL while every station is busy, NORMAL while stations wait. The lead counts in glaze-team time.",84)
z.built=true z.paint()end local function Jk()a.secB.Text=tostring(e.Every)M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")if not e.Ghost then task.spawn(function()while c.busy do ah(0.1)end if not F.home then pcall(d.unpin)end end)end
M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
if e.AutoStart~=c.running then fM(e.AutoStart,true)end if c.winPos then a.root.Position=UDim2 .new(0,c.winPos[1],0,c.winPos[2])end
if c.togPos then a.tgRoot.Position=UDim2 .new(0,c.togPos[1],0,c.togPos[2])end b_(a.root)b_(a.tgRoot)c.lastCollect=A()
oW()N.paint()pcall(o.paintAll)pcall(z.paint)pcall(d.applyAll)end local function Jl(yv)task.spawn(function()yv.TextColor3=l.bad
task.wait(0.8)if c.alive then yv.TextColor3=l.text end end)end local function yw()local yx=a.secB.Text:match("^%s*(%d+)%s*$")
local ge=yx and tonumber(yx)if not ge or ge<1 then a.secB.Text=tostring(e.Every)Jl(a.secB)D("interval must be a whole number >= 1")
return end if ge==e.Every then return end e.Every,c.lastCollect=ge,A()D("collect every "..ge.."s")end local function O(Jm,Jn)W(Jm.MouseButton1Click:Connect(Jn))end
O(a.secSet,yw)W(a.secB.FocusLost:Connect(yw))O(a.colT,function()e.Collect,c.lastCollect=not e.Collect,A()M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
end)O(a.sellT,function()e.SellJunk=not e.SellJunk M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")end)O(a.sellB,function()
c.sellFails=0 task.spawn(au,"selling...",vM)end)O(a.arT,function()e.AutoRoll=not e.AutoRoll task.spawn(E.apply,"you asked",true)
end)O(a.crateT,function()e.Crates=not e.Crates M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end)O(a.helpT,function()
e.Help=not e.Help F.nextAt,F.msg=0,e.Help and"looking for waxes to help"or"off"M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")
end)O(a.helpGT,function()e.HelpGuild=not e.HelpGuild M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
end)O(a.gxpT,function()e.GuildXpBuy=not e.GuildXpBuy M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")
end)O(a.questT,function()e.Quests=not e.Quests J.at=0 M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")end)O(a.campT,function()
e.Campfire=not e.Campfire H.nextAt,H.fails,H.lost=0,0,0 M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")end)
O(a.ghostT,d.cycleGhost)function q.paint()M(a.snapT,e.SnapGlaze~=false,"SNAP GLAZE: ON","SNAP GLAZE: OFF")M(a.ixT,e.AutoIndex,"AUTO INDEX: ON","AUTO INDEX: OFF")
M(a.bestT,(e.Best or 0)>0,e.Best==4 and"BEST: UPGRADES"or("BEST: TOP "..tostring(e.Best)),"BEST BUTTER: OFF")
M(a.bcT,e.BestCrate,"BEST CRATE: ON","BEST CRATE: OFF")M(a.shT,e.Shower,"GRAB SHOWER: ON","GRAB SHOWER: OFF")
end function q.changed(Jo)task.spawn(function()pcall(q.tick)if Jo and not q.on()then q.fails,q.pauseUntil=0,0 pcall(q.sync,true)end
end)q.paint()end O(a.ixT,function()local Jp=q.on()e.AutoIndex=not e.AutoIndex q.discAt=-100 q.changed(Jp)end)
O(a.bestT,function()local Jq=q.on()e.Best=((e.Best or 0)+1)%5 q.stackAt=-100 q.changed(Jq)end)O(a.bcT,function()
local Jr=q.on()e.BestCrate=not e.BestCrate q.changed(Jr)end)O(a.shT,function()e.Shower=not e.Shower q.paint()
end)O(a.snapT,function()e.SnapGlaze=e.SnapGlaze==false q.paint()end)O(a.pbT,function()e.PetBuy=not e.PetBuy o.paintAll()end)
O(a.pwT,function()e.PetWish=not e.PetWish o.paintAll()end)O(a.pfT,function()e.AutoFuse=not e.AutoFuse o.paintAll()end)
function q.admPaint()local cb=o.srv()local cc pcall(function()q.aac=q.aac or require(ag:FindFirstChild("AdminAbuseClient"))
cc=q.aac:GetState()end)local d2,cd="nothing scheduled","the game has not announced one"if type(cc)=="table"then
local gf,a8,ce=tostring(cc.Phase or""),tonumber(cc.StartsAt),tonumber(cc.EndsAt)if a8 and a8<1e9 then a8=nil end
if ce and ce<1e9 then ce=nil end if gf=="Countdown"and a8 then d2,cd="starts in "..z.clock(a8-cb),os.date("%a %H:%M",math.floor(a8)).." your time"
elseif gf=="Live"and ce then d2,cd="LIVE  -  "..z.clock(ce-cb).." left","the farm is grabbing, waxing and glazing through it"
elseif gf~=""and gf~="Idle"and ce and ce>cb then d2,cd=gf:lower().."  -  "..z.clock(ce-cb).." left","after the show"
elseif a8 and a8>cb then d2,cd="next: "..os.date("%a %H:%M",math.floor(a8)),"your time"elseif a8 then d2,cd="no show coming","last one: "..os.date("%a %d %b, %H:%M",math.floor(a8)).." your time"
end if type(cc.Kind)=="string"and cc.Kind~=""then cd=cd.."  |  "..cc.Kind end end a.put(a.admBig,d2)a.put(a.admSub,cd)
local d3,pk={},ag:FindFirstChild("AdminShow")if pk then local Js,Jt=pcall(function()return pk:GetAttributes()end)
for yy,d4 in pairs(Js and Jt or{})do local jD=type(yy)=="string"and yy:match("^(.-)Mult$")local pl=jD and tonumber(pk:GetAttribute(jD.."Until"))
if jD and type(d4)=="number"and d4~=1 and d4~=0 and pl and pl>cb then d3[#d3+1]=("%s  x%s   %s left"):format(jD:gsub("(%l)(%u)","%1 %2"),(d4%1==0)and tostring(d4)or("%.2f"):format(d4),
z.clock(pl-cb))end end end table.sort(d3)a.put(a.admBoost,#d3>0 and table.concat(d3,"\n")or"no admin boost running right now")
a.admBoost.TextColor3=#d3>0 and l.accent or l.dim local jE=0 for Nv in pairs(P.drops)do jE=jE+1 end local yz=q.snapAt and(q.snapAt-cb)
a.put(a.admStat,("shower %d grabbed, %d missed%s  |  snap %s"):format(P.got,P.miss,jE>0 and(", "..jE.." falling")or"",
yz and("in "..math.max(0,math.floor(yz)).."s")or"none coming"))a.put(a.admFeed,#q.feed>0 and table.concat(q.feed,"\n",math.max(1,#q.feed-6))
or"nothing yet - the show's effects appear here as they happen")end O(a.crateB,function()j.lastFail,j.summonFails,j.ignoreUntil,c.crateFails=0,0,0,0
task.spawn(au,"opening crate...",eG,true)end)O(a.padB,function()c.plot=bI()or c.plot local yA,pm=aq(),c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(yA and pm and pm:IsA("BasePart"))then D("SET PAD: need character and plot")return end c.manualPad=pm.CFrame:ToObjectSpace(yA.HumanoidRootPart.CFrame)
FY(c.manualPad)D("collect pad saved at your position")end)O(a.startB,function()fM(not c.running)end)O(a.buyB,function()
c.plot=bI()or c.plot task.spawn(au,"buying (manual)...",rl,true)end)O(a.plB,function()c.plot=bI()or c.plot task.spawn(au,"waxing (manual)...",rr)
end)O(a.tabFarm,function()aY("farm")end)O(a.tabRun,function()aY("run")end)O(a.tabSrv,function()aY("srv")end)O(a.tabAdm,function()aY("adm")end)
O(a.tabBut,function()aY("but")end)O(a.tabSet,function()aY("set")end)O(a.tabCrt,function()aY("crt")end)O(a.tabPet,function()aY("pet")end)
O(a.tabTeam,function()aY("team")end)O(a.tabAlt,function()aY("alt")if type(a.altShown)=="function"then pcall(a.altShown)end end)
a.mk,a.lbl,a.button,a.round,a.C,a.FT,a.click=L,Q,aj,aa,l,af,O do local Ju=a.card(a.alt,"Alts","several accounts in one server")
a.altNote=Q(a.row(Ju,40),"The team module is not running on this account. Load the farm with altboot.lua to use it.",10,l.dim,false)
a.altNote.TextWrapped,a.altNote.TextYAlignment=true,Enum.TextYAlignment.Top end local function Jv(pn)c.hidden=pn
a.root.Visible=not pn a.tgBtn.TextColor3=pn and l.text or l.ink end xj(a.tgBtn,a.tgRoot,function()b_(a.tgRoot)
c.togPos=iZ(a.tgRoot)or c.togPos end)O(a.tgBtn,function()if(c.dragMoved[a.tgBtn]or 0)<8 then Jv(not c.hidden)end
c.dragMoved[a.tgBtn]=0 end)local aQ,aB={},0 local function cf()aQ=qK()if#aQ==0 then a.cfgPick.Text="(none saved)"
aB=0 return end if aB<1 or aB>#aQ then aB=1 end a.cfgPick.Text=aQ[aB]..("  (%d/%d)"):format(aB,#aQ)end local function yB()
local yC=c.autoload~=nil a.cfgAuto.Text=yC and("LOAD IT ON LAUNCH: "..c.autoload)or"LOAD IT ON LAUNCH: OFF"a.cfgAuto.BackgroundColor3=yC and l.accent or l.panel2
end local function po()local yD=a.cfgName.Text:gsub("^%s+",""):gsub("%s+$","")if yD~=""then return yD end return(aB>0 and aQ[aB])or""
end O(a.cfgSave,function()c.winPos=iZ(a.root)or c.winPos c.togPos=iZ(a.tgRoot)or c.togPos local yE,yF=eo(po())
a.cfgMsg.Text=yE and("saved as "..yF)or("could not save: "..yF)a.cfgMsg.TextColor3=yE and l.good or l.bad cf()
D(a.cfgMsg.Text)end)local function Jw(pp)local pq,yG=kw(pp)a.cfgMsg.Text=pq and("loaded "..yG)or("could not load: "..yG)
a.cfgMsg.TextColor3=pq and l.good or l.bad if pq then a.cfgName.Text=pp Jk()task.spawn(E.apply,"config "..pp)
end D(a.cfgMsg.Text)end O(a.cfgLoad,function()Jw(po())end)O(a.cfgPick,function()cf()if aB>0 then a.cfgName.Text=aQ[aB]end
end)O(a.cfgPrev,function()if#aQ==0 then cf()return end aB=(aB-2)%#aQ+1 cf()a.cfgName.Text=aQ[aB]end)O(a.cfgNext,function()
if#aQ==0 then cf()return end aB=aB%#aQ+1 cf()a.cfgName.Text=aQ[aB]end)O(a.cfgAuto,function()if c.autoload then
kx(nil)a.cfgMsg.Text="it will not load a config on launch"else local gg=po()local yH=false for Nw,Jx in ipairs(qK())do if Jx==gg then yH=true end end
local Jy=yH or eo(gg)if Jy and gg~=""then kx(gg)cf()a.cfgMsg.Text=gg.." will load every time the script starts"
else a.cfgMsg.Text="name the config and save it first"end end a.cfgMsg.TextColor3=l.dim yB()end)O(a.autoB,function()
local yI,yJ=AJ()a.autoMsg.Text=yI and("installed. "..yJ)or("failed: "..yJ)a.autoMsg.TextColor3=yI and l.good or l.bad
D(a.autoMsg.Text)end)O(a.startT,function()e.AutoStart=not e.AutoStart M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
end)O(a.rejT,function()e.Rejoin=not e.Rejoin M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")end)O(a.rejB,function()ep("you asked")end)
local bm=false O(a.minB,function()bm=not bm a.tabs.Visible,a.railLine.Visible,a.railBg.Visible=not bm,not bm,not bm
if bm then for Nx,Jz in ipairs(a.tabKeys)do a[Jz].Visible=false end a.strip.Position,a.strip.Size=UDim2 .new(0,8,0,V.head+6),UDim2 .new(1,-16,0,V.status)
else a.strip.Position,a.strip.Size=UDim2 .new(0,V.rail+8,0,V.head+6),UDim2 .new(1,-(V.rail+16),0,V.status)aY(x3)
end a.root.Size=UDim2 .new(0,V.w,0,bm and(V.head+V.status+12)or V.h)a.minB.Text=bm and"+"or"-"end)local function jF()
if not c.alive then return end c.alive,c.running=false,false pcall(d.restoreAll)pcall(gv)for Ny,JA in ipairs(jQ)do pcall(function()JA:Disconnect()end)end
pcall(function()if type(av.SAB_NC)=="table"and av.SAB_NC.h==c.ncH then av.SAB_NC.h=nil end end)if c.hidPurchaseApp then pcall(function()c.hidPurchaseApp.Enabled=true end)end
pcall(function()ov:Destroy()end)pcall(function()xN:Destroy()end)if av.SAB_KILL==jF then av.SAB_KILL=nil end end
av.SAB_KILL=jF O(a.killB,jF)O(a.xB,jF)xj(a.title,a.root,function()b_(a.root)c.winPos=iZ(a.root)or c.winPos end)
local function yK()local gh,c7=c.reason,c.level if c.busy then gh,c7=c.busyText,"ok"elseif not c.running then
local Nz,yL,JB=wm()if c.capHit then gh,c7=yL,"bad"else gh,c7="[stopped] "..yL,(JB=="bad")and"bad"or"idle"end c.reason,c.level=gh,c7
end local d5=c.running and l.good or(c.capHit and l.bad or l.dim)if a.lit.dot~=d5 then a.lit.dot=d5 a.dot.BackgroundColor3,a.tgDot.BackgroundColor3,a.runL.TextColor3,a.pillEdge.Color=d5,d5,d5,d5
a.runL.Text=c.running and"RUNNING"or(c.capHit and"BLOCKED"or"STOPPED")end if a.lit.tg~=c.hidden then a.lit.tg=c.hidden a.tgRoot.BackgroundColor3=c.hidden and l.panel2 or l.accent end
if c.hidden then return end a.put(a.reason,gh)if a.lit.bar~=c7 then a.lit.bar=c7 a.bar.BackgroundColor3=Hf[c7]or l.dim end
if bm then return end if a.lit.run~=c.running then a.lit.run=c.running a.startB.Text,a.startB.BackgroundColor3=c.running and"STOP"or"START",c.running and l.warn or l.good
a.startB.TextColor3=l.ink end M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")
local cg=Aj()if a.farm.Visible then local JC,JD=gs()a.put(a.sBought,tostring(c.bought))a.put(a.sPlaced,tostring(c.placed))a.put(a.sSold,tostring(c.sold))
a.put(a.sColl,tostring(c.collected))a.put(a.sFree,JC.."/"..JD)local yM=(c.running and e.Collect)and math.max(0,math.ceil(e.Every-(A()-c.lastCollect)))or nil
local yN=ad()a.put(a.info,("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(
aw(bn()),c.rolls,c.gifts,c.crates,yN and am(T(yN))or"nothing",j.on and("   ["..j.title.." window open]")or"",
yM and("in "..yM.."s")or"off"))a.put(a.tgt,(#cg==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#cg<=3)and table.concat(cg,", ")or(#cg.." butters ticked"))))
if a.lit.tgt~=(#cg==0)then a.lit.tgt=(#cg==0)a.tgt.TextColor3=(#cg==0)and l.bad or l.good end if a.logN~=c.logN then a.logN=c.logN a.log.Text=table.concat(gm,"\n")end
end if a.run.Visible then a.put(a.padL,c.manualPad and"pad: saved"or(c.padPart and("auto: "..c.padPart.Name)or"pad: not found"))
end if a.srv.Visible then a.put(a.srvHelp,(e.Help or e.HelpGuild)and F.msg or"helping is off")a.put(a.srvCamp,e.Campfire and H.msg or"campfire is off")
a.put(a.srvGhost,d.ghostMode()>0 and(d.hold and"hidden right now"or"up right now")or"you are visible as normal")
end if a.adm.Visible then pcall(q.admPaint)end if a.butInfo and a.but.Visible then a.put(a.butInfo,("%d butters, %d rarities\n%d ticked"):format(ae.n,#ae.rarOrder,#cg))
end if a.but.Visible and bG.at~=ae.at then gb(false)end if a.crt.Visible then if N.built~=N.at then N.build()else N.paint()end
end if a.pet.Visible then o.live()end if a.set.Visible then a.put(a.pfInfo,("%d fps  |  memory %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
if a.passInfo then a.put(a.passInfo,d.passText())end end if a.team.Visible then z.paint()end if a.farm.Visible then
a.put(a.helpL,"help  "..((e.Help or e.HelpGuild)and F.msg or"off"))a.put(a.campL,"camp  "..(e.Campfire and H.msg or"off")..(d.ghostMode()>0 and(d.hold and" | ghost: hidden"or" | ghost: up")or""))
a.put(a.questL,"quests  "..(e.Quests and(J.msg~=""and J.msg or"checking...")or"off"))a.put(a.ixL,q.msg)local yO=(E.rec.on and"on"or"")..(E.rec.off and((E.rec.on and"/"or"").."off")or"")
a.put(a.arL,E.msg~=""and E.msg or("auto roll  %s | knows %s%s"):format(E.isOn()and"running"or"stopped",yO~=""and yO or"nothing yet",#E.rec.rules>0 and" + choices"or""))
if a.lit.arL~=(E.msg~="")then a.lit.arL=(E.msg~="")a.arL.TextColor3=E.msg~=""and l.warn or l.dim end end end av.SAB={S=c,CFG=e,EV=ab,U=a,sg=ov,CAT=ae,LEARN=al,buildList=gb,
logAll=d8,evAll=d9,AR=E,CR=N,PF=d,PX=o,TM=z,CRATE=j,FU=y,HX=F,CF=H,QX=J,IX=q,SH=P,saveConfig=eo,loadConfig=kw,setAutoload=kx}
D(cm.." loaded")if c.uiErrs>0 then D("UI: "..c.uiErrs.." properties skipped")end aY("farm")b_(a.root)b_(a.tgRoot)
if iW then pcall(function()W(iW:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)b_(a.root)
b_(a.tgRoot)end))end)end cf()yB()if c.config and c.config~=""then a.cfgName.Text=c.config end M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()pcall(o.paintAll)M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")
M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")a.secB.Text=tostring(e.Every)
pcall(d.applyAll)pcall(yK)task.spawn(function()local yP=AH()a.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(yP and("\n(backup: "..yP..")")or"")
local yQ=el(ar.exec)if yQ and not yQ:find("SAB autoloader v2",1,true)then gP(ar.exec,ar.stub)D("autoexec updated: it now loads the newest version from GitHub")
end a.autoMsg.Text=(el(ar.exec)~=nil)and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(AP)end)task.spawn(function()while c.alive do local JE,JF=pcall(yK)if not JE then D("UI ERR "..tostring(JF))end
task.wait((c.hidden or bm)and 1.5 or 0.4)end end)task.spawn(function()local JG,JH=pcall(AY)if not JG then D("HOOK ERR "..tostring(JH))end
end)task.spawn(function()pcall(zG)if j.loadSeq and not j.learned then local jG={}for yR=1,20 do if j.loadSeq[yR]then jG[#jG+1]=j.loadSeq[yR]end end
if#jG>0 then j.learned={seq=jG,mode=j.loadMode}D("remembered how to open crates directly")end end if kq()then D(("catalog: %d butters in %d rarities"):format(ae.n,#ae.rarOrder))end
local JI,yS=pcall(F0)if JI and yS and c.alive and not c.manualPad then c.manualPad=yS end end)task.spawn(function()
while c.alive do local ps,pt=pcall(o.buyTick)if not ps then D("PET ERR "..tostring(pt))task.wait(5)end ps,pt=pcall(o.wishTick)
if not ps then D("WISH ERR "..tostring(pt))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local jH,yT=0,A()
W(game:GetService("RunService").Heartbeat:Connect(function()jH=jH+1 if d.hideI<=#d.hideQ or d.dropI<=#d.dropQ or(d.queue and#d.queue>0)then pcall(d.hideStep)end end))
W(game:GetService("RunService").Heartbeat:Connect(function()if d.hold then pcall(d.pinTick)end end))d.noteAt=A()
while c.alive do task.wait(1)local yU=A()d.fps,jH,yT=jH/math.max(yU-yT,0.001),0,yU local JJ,JK=pcall(d.tick)if not JJ then D("PERF ERR "..tostring(JK))task.wait(5)end
end end)task.spawn(function()task.wait(10)while c.alive do local JL,JM=pcall(y.tick)if not JL then D("FUSE ERR "..tostring(JM))task.wait(10)end
task.wait(4)end end)task.spawn(function()while c.alive do local JN,JO=pcall(z.tick)if not JN then D("TEAM ERR "..tostring(JO))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local jI=ag:WaitForChild("Remotes",30)local yV=jI and jI:WaitForChild("ClanEvent",30)
if yV and c.alive then W(yV.OnClientEvent:Connect(function(JP,JQ)if JP=="call"then pcall(F.onCall,JQ)end end))
end local yW=jI and jI:FindFirstChild("RollConfirmAsk")if yW and c.alive then W(yW.OnClientEvent:Connect(function(JR)J.asked=JR or"butter"end))end
end)task.spawn(function()while c.alive do task.wait(20)if e.Calm then pcall(d.calmScan)pcall(d.walkPatch,true)end
end end)task.spawn(function()local pu=ag:WaitForChild("Remotes",30)if not(pu and c.alive)then return end local function jJ(JS,JT)
local pv=pu:FindFirstChild(JS)if pv and pv:IsA("RemoteEvent")then W(pv.OnClientEvent:Connect(function(...)pcall(JT,...)end))end
end jJ("NewSquishyDiscovered",function(pw,yX)if type(pw)~="string"then return end q.disc=q.disc or{}q.disc[T(pw)]=true
D(("INDEX: %s%s is in your Index now"):format(am(T(pw)),yX and(" ("..tostring(yX)..")")or""))end)jJ("IndexRefresh",q.loadDisc)
jJ("IndexRowComplete",function(JU)D("INDEX: the whole "..tostring(JU).." row is complete")end)jJ("AdminShow",q.admin)
local yY=pu:FindFirstChild("AdminShowSync")if yY then local JV,yZ=pcall(function()return yY:InvokeServer()end)
if JV and type(yZ)=="table"then for NA,JW in pairs(yZ)do pcall(P.add,JW)end end end while c.alive do local JX,JY=pcall(q.tick)
if not JX then q.msg="index error: "..tostring(JY)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while c.alive do local JZ,J0=pcall(J.tick)if not JZ then D("QUEST ERR "..tostring(J0))task.wait(30)end task.wait(3)
end end)task.spawn(function()while c.alive do task.wait(20)pcall(gv)end end)pcall(E.watchCache)c.ncRec=function(J1,jK,...)
if c.alive and(jK=="InvokeServer"or jK=="FireServer")then local y0,y1=pcall(function()return J1 .Name end)if y0 and y1=="CrateAction"and not j.replaying then pcall(j.saw,jK,...)
elseif y0 and y1=="AutoRollAction"and not E.replaying then pcall(E.saw,jK,...)end end end function c.ncInstall()
local px=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local cj=px.SAB_NC if type(cj)=="table"and cj.old then return true end cj={BLOCK={}}px.SAB_NC=cj local y6=pcall(function()
local J3=(type(newcclosure)=="function")and newcclosure or function(J2)return J2 end local y2=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
cj.old=hookmetamethod(game,"__namecall",J3(function(y3,...)local y4=cj.h if y4 then local y5=getnamecallmethod()
local J4,J5=pcall(y4,y3,y5,...)if J4 and J5==cj.BLOCK then return nil end if y2 then y2(y5)end end return cj.old(y3,...)
end))end)if not y6 then px.SAB_NC=nil end return y6 end if e.NcHook then pcall(c.ncInstall)end pcall(function()
local py=(type(getgenv)=="function"and getgenv())or _G if type(py.SAB_NC)=="table"then py.SAB_NC.h=function(J6,J7,...)if c.alive then pcall(c.ncRec,J6,J7,...)end return nil end
c.ncH=py.SAB_NC.h end end)pcall(function()local ck=getgenv and getgenv()or _G c.robuxBlocked=0 ck.SAB_NOROBUX=ck.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local aI=ck.SAB_NOROBUX local c8=game:GetService("MarketplaceService")
local J8={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local gi=ck.SAB_NC if type(gi)~="table"then return end gi.h=function(pz,d6,...)if not c.alive then return nil end
pcall(c.ncRec,pz,d6,...)if pz==c8 and type(d6)=="string"and d6:sub(1,6)=="Prompt"then aI.n,aI.last=aI.n+1,d6 return gi.BLOCK
end if d6=="FireServer"or d6=="InvokeServer"then local pA,cl=pcall(function()return pz.Name end)local jL,NB,J9=...
if pA and cl=="ClanRequest"and(jL=="refresh"or(jL=="create"and J9=="robux"))then cl="ClanRequest "..jL end if pA and cl=="DiceAction"and jL=="buy"then cl="ClanRequest refresh"end
if pA and(J8[cl]or cl=="ClanRequest refresh"or cl=="ClanRequest create")and c.alive then aI.n,aI.last=aI.n+1,cl
return gi.BLOCK end end return nil end c.ncH=gi.h end)aI.on,aI.err=0,nil local y7=setthreadidentity or setidentity
local function gj(pB,J_)task.spawn(function()if y7 then pcall(y7,8)end local Kb,Kc=pcall(function()W(c8[pB]:Connect(function(Ka,pC)
aI.n,aI.last=aI.n+1,pB..(pC~=nil and(" #"..tostring(pC))or"")pcall(J_,Ka,pC)end))end)if Kb then aI.on=aI.on+1 else aI.err=pB..": "..tostring(Kc)end
end)end gj("PromptProductPurchaseRequested",function(pD,Kd)c8:SignalPromptProductPurchaseFinished(typeof(pD)=="Instance"and pD.UserId or pD,Kd,false)
end)gj("PromptGamePassPurchaseRequested",function(Ke,Kf)c8:SignalPromptGamePassPurchaseFinished(Ke,Kf,false)end)
gj("PromptPurchaseRequested",function(Kg,Kh)c8:SignalPromptPurchaseFinished(Kg,Kh,false)end)gj("PromptBundlePurchaseRequested",function(Ki,Kj)c8:SignalPromptBundlePurchaseFinished(Ki,Kj,false)end)
gj("PromptPremiumPurchaseRequested",function()c8:SignalPromptPremiumPurchaseFinished(false)end)end local function y8()
local Kk,Kl=pcall(function()local gk=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if gk and gk:IsA("ScreenGui")then
c.hidPurchaseApp=gk if gk.Enabled then gk.Enabled=false end end end)if not Kk then c.hideErr=tostring(Kl)end end
task.spawn(function()local y9=setthreadidentity or setidentity if y9 then pcall(y9,8)end y8()local y_=ck.SAB_NOROBUX.n
task.delay(20,function()if c.alive and ck.SAB_NOROBUX.err then D("ROBUX GUARD: a purchase event is not watched - "..ck.SAB_NOROBUX.err:sub(1,100))end end)
while c.alive do task.wait(5)y8()local d7=ck.SAB_NOROBUX if d7 and d7 .n>y_ then c.robuxBlocked,y_=d7 .n,d7 .n
D(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(d7 .last,d7 .n))end end end)end)if jO then W(K.Idled:Connect(function()pcall(function()jO:CaptureController()jO:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for NC=1,90 do if not c.alive then return end if K:GetAttribute("AutoRollOn")~=nil and aq()and(c.plot or bI())then break end
task.wait(1)end task.wait(2)if e.AutoRoll then E.apply("joined")end while c.alive do task.wait(30)local jM=bK()
if jM and q.on()and not aR(jM.name)then jM=nil end if c.alive and e.AutoRoll and c.running and not E.isOn()and not jM and not ad()
and not j.waiting and not j.on and not c.busy then E.apply("it was off")end end end)task.spawn(function()if not e.AutoStart then return end
c.reason,c.level="waiting for the game to load, then starting","wait"for ND=1,120 do if not c.alive then return end
if c.running then return end c.plot=c.plot or bI()if aq()and c.plot and q.any()then fM(true,true)D("started by itself")
return end task.wait(1)end if c.alive and not c.running then D("gave up waiting to start - tap START")end end)
function c.farmLoop()c.gen=(c.gen or 0)+1 local Km=c.gen while c.alive and c.gen==Km do c.loopAt=A()if c.running then
local Kn,za=pcall(Ha)if not Kn and za~=jP then D("LOOP ERR "..tostring(za))end end task.wait(0.1)end end task.spawn(function()
c.plot=bI()c.lastCollect=A()c.farmLoop()end)task.spawn(function()while c.alive do task.wait(10)if c.alive and c.loopAt and A()-c.loopAt>240 and av.SAB_LOOPDOG~=false then
c.hangs=(c.hangs or 0)+1 D(("the farm loop hung in \"%s\" for 4 min - started again"):format(c.busyText~=""and c.busyText or"a step"))
c.busy,c.busyText=false,""task.spawn(c.farmLoop)end end end)jN("ready - the window is at the top left")end local Kp,pE=xpcall(ze,function(Ko)return tostring(Ko).."\n"..debug.traceback()end)
if not Kp then pcall(function()warn("SAB "..cm.." ERROR: "..tostring(pE))end)jN("ERROR while starting - see the red box")
pcall(function()setclipboard("SAB "..cm.." ERROR: "..tostring(pE))end)pcall(function()local zb=(type(getgenv)=="function"and getgenv())or _G
if type(zb.SAB_KILL)=="function"then zb.SAB_KILL()end for NE,Kq in ipairs({"SABFarmGui","SABToggle"})do local zc=K.PlayerGui:FindFirstChild(Kq)
if zc then zc:Destroy()end end end)pcall(function()local gl=Instance.new("ScreenGui")gl.Name="SABError"gl.ResetOnSpawn=false
gl.DisplayOrder=1000 local a9=Instance.new("TextBox")a9 .Size=UDim2 .new(0,340,0,170)a9 .Position=UDim2 .new(0,10,0,50)
a9 .BackgroundColor3=Color3 .fromRGB(90,20,20)a9 .TextColor3=Color3 .new(1,1,1)a9 .TextSize=11 a9 .TextWrapped=true
a9 .ClearTextOnFocus=false a9 .TextXAlignment=Enum.TextXAlignment.Left a9 .TextYAlignment=Enum.TextYAlignment.Top
a9 .Text="SAB "..cm.." failed to start. Send this text:\n"..tostring(pE)a9 .Parent=gl gl.Parent=K:WaitForChild("PlayerGui")
end)end

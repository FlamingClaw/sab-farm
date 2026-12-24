local cl="v40"local pB=game:GetService("Players")local K=pB.LocalPlayer or pB.PlayerAdded:Wait()local function jI(y8)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="CHURN "..cl,Text=y8,Duration=6})
end)end jI("script started")local function y9()local ag=game:GetService("ReplicatedStorage")local ak=game:GetService("Workspace")
local pC=game:GetService("UserInputService")local a9=(type(getgenv)=="function"and getgenv())or _G if type(a9 .SAB_KILL)=="function"then pcall(a9 .SAB_KILL)end
local z=(type(tick)=="function")and tick or os.clock local jJ=(function()local y_,za=pcall(function()return game:GetService("VirtualUser")end)return y_ and za or nil end)()
local e={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,BuyGap=1.2,PlaceTries=3,PadDwell=0.7,
PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,
DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,RenderBlack=true,NcHook=a9 .SAB_NCHOOK==true,
FarmSpeed=0.1,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,GuildXpBuy=false,
Campfire=true,Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,
}local c={alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=z(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,}local ab={name=nil,rar=nil,at=z(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}
local E={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}local j={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,
rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,ours=false,byYou=false,openedAt=0,win=nil}
local o,A,d,y,F,H,J={},{},{},{},{},{},{}local q,P={},{}local jK={}local jL,gj,d7,d8={},{},{},{}local function W(pD)jL[#jL+1]=pD return pD end
local function ah(zb)task.wait(zb)if not c.alive then error(jK,0)end end local function D(gk)gk=os.date("%H:%M:%S").." "..tostring(gk)
table.insert(gj,1,gk)if#gj>6 then table.remove(gj)end c.logN=(c.logN or 0)+1 d7[#d7+1]=gk if#d7>80 then table.remove(d7,1)end
end local function gl(pE)if type(pE)~="string"then return""end return(pE:lower():gsub("[^%w]",""))end local function T(zc)
local pF=gl(zc)local jM=pF:gsub("butter$","")if jM==""then jM=pF end return jM end local function aQ(jN)if type(jN)~="string"then return false end
local jO=T(jN)if jO==""then return false end if q.isLimited and q.isLimited(jN)then return q.limitedHere()end
if q.want then return q.want(jO)end return e.Targets[jO]==true end local function zd(d9)d9=d9:lower()return d9:find("squishy",1,true)~=nil or d9:match("butter$")~=nil or d9:match("butter[^%a]")~=nil
end local jP={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function av(d_)if type(d_)~="number"then return"?"end
local gm=1 while math.abs(d_)>=1000 and gm<#jP do d_=d_/1000 gm=gm+1 end local ze=string.format("%.2f",d_):gsub("%.?0+$","")
return ze..jP[gm]end local function zf(pG)if type(pG)~="string"then return nil end local zg,ea=pG:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local jQ=tonumber(zg)if not jQ then return nil end if ea==""then return jQ end local zh={qd="qa",qn="qi"}ea=zh[ea:lower()]or ea
for zi,zj in ipairs(jP)do if zj:lower()==ea:lower()then return jQ*1000^(zi-1)end end return nil end local function bn()
local jR=K:FindFirstChild("MoneyValue")if jR and type(jR.Value)=="number"then return jR.Value end local pH=K:GetAttribute("BoardValueMoney")
if type(pH)=="number"then return pH end local pI=K:FindFirstChild("leaderstats")if pI then for Ki,zk in ipairs({"Cash","Money","Coins"})do
local jS=pI:FindFirstChild(zk)if jS and type(jS.Value)=="number"then return jS.Value end end end end local function gn(zl)
local jT=zl:GetFullName()if c.plot then local jU=c.plot:GetFullName()if jT:sub(1,#jU)==jU then return jT:sub(#jU+2)end
end return jT end local function aq()local go=K.Character if go and go:FindFirstChild("HumanoidRootPart")then
local pJ=go:FindFirstChildOfClass("Humanoid")if pJ and pJ.Health>0 then return go end end end local function bI()
local jV=ak:FindFirstChild("Plots")if not jV then return nil end local function pK(zm)local pL=zm:FindFirstChild("Plate")
return pL~=nil and pL:FindFirstChild("EditStackAttachment",true)~=nil end local pM=K:GetAttribute("PlotNumber")
if pM~=nil then local jW=jV:FindFirstChild(tostring(pM))if jW and pK(jW)then return jW end end for Kj,pN in ipairs(jV:GetChildren())do
if pK(pN)then return pN end end end local function eb(pO)local bJ=pO and pO.Parent for Kk=1,6 do if not bJ then return nil end
if bJ:IsA("BasePart")then return bJ end if bJ:IsA("Model")then return bJ.PrimaryPart or bJ:FindFirstChildWhichIsA("BasePart",true)end
bJ=bJ.Parent end end local function pP(pQ)local jX=pQ.Parent if jX and jX:IsA("Attachment")then return jX.WorldPosition end
local pR=eb(pQ)return pR and pR.Position end local function pS()local c8=c.plot and c.plot:FindFirstChild("Plate")
if not c8 then return nil end if c8:IsA("BasePart")then return c8 .Position end if c8:IsA("Model")then return c8:GetPivot().Position end
local pT=c8:FindFirstChildWhichIsA("BasePart",true)return pT and pT.Position end local function pU()local jY={}
local pV=c.plot and c.plot:FindFirstChild("WaxStations")if pV then for Kl,zn in ipairs(pV:GetChildren())do local pW=zn:FindFirstChild("SquishyPlaceHolder")
local jZ=pW and pW:FindFirstChild("PlacePrompt")if jZ and jZ:IsA("ProximityPrompt")then jY[#jY+1]=jZ end end end
return jY end local function gp()local pX,j0=pU(),0 for Km,zo in ipairs(pX)do if zo.Enabled then j0=j0+1 end end
local j1=#pX local j2=K:GetAttribute("WaxStations")if type(j2)=="number"and j2>j1 then j1=j2 end return j0,j1
end local function zp()local pY=aq()local pZ=pY and pY.HumanoidRootPart.Position local j3,p0 for Kn,j4 in ipairs(pU())do
if j4 .Enabled then local p1=pP(j4)local p2=(p1 and pZ)and(p1-pZ).Magnitude or 1e9 if not j3 or p2<p0 then j3,p0=j4,p2 end
end end return j3 end local function p3()local gq=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not gq then return nil end local p4=gq:FindFirstChild("BuyPromptAttachment")local gr=(p4 and p4:FindFirstChild("BuyPrompt"))or gq:FindFirstChild("BuyPrompt",true)
if gr and gr:IsA("ProximityPrompt")and gr:IsDescendantOf(gq)then return gr end end local p5={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local zq={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local al={order={},price={},dirty=false}local N={seen={},at=0,boxes={},built=0}local ae={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local j5="SAB_order.txt"local function gs()if not al.dirty or type(writefile)~="function"then return end local aI={}
for zr,zs in pairs(al.price)do aI[#aI+1]="P|"..zr.."|"..string.format("%.0f",zs)end for zt,zu in pairs(al.order)do aI[#aI+1]="O|"..zt.."|"..table.concat(zu,",")end
if j.learned and j.enc then aI[#aI+1]="M|mode|"..tostring(j.learned.mode or"")for zv,gt in ipairs(j.learned.seq)do
local p6={}for p7=1,gt.n do p6[p7]=j.enc(gt.args[p7])end aI[#aI+1]=("A|%d|%s|%d|%s"):format(zv,gt.m,gt.n,table.concat(p6,";"))
end end local function j6(zw,zx,gu)local p8={}for p9=1,gu.n do p8[p9]=j.enc(gu.args[p9])end aI[#aI+1]=("R|%d|%s|%s|%d|%s"):format(zx,zw,gu.m,gu.n,table.concat(p8,";"))
end if j.enc then for zy,zz in ipairs(E.rec.rules)do j6("rules",zy,zz)end if E.rec.on then j6("on",0,E.rec.on)end
if E.rec.off then j6("off",0,E.rec.off)end end for Ko,ec in pairs(N.seen)do aI[#aI+1]=("K|%s|%s|%s|%s"):format(ec.name,ec.title or"",ec.rar or"",ec.price and string.format("%.0f",ec.price)or"")
end if pcall(writefile,j5,table.concat(aI,"\n"))then al.dirty=false end end local function zA()if type(isfile)~="function"or type(readfile)~="function"then return end
local zB,zC=pcall(isfile,j5)if not(zB and zC)then return end local zD,p_=pcall(readfile,j5)if not(zD and type(p_)=="string")then return end
for zE in p_:gmatch("[^\n]+")do local c9,c_,bo=zE:match("^(%a)|([^|]+)|(.*)$")if c9=="P"then al.price[c_]=tonumber(bo)
elseif c9=="M"then j.loadMode=(bo~=""and bo~="nil")and bo or nil elseif c9=="A"and j.dec then local qa=tonumber(c_)
local qb,gv,zF=bo:match("^([^|]+)|(%d+)|(.*)$")if qa and qb then gv=tonumber(gv)local qc,gw={},0 for zG in(zF..";"):gmatch("([^;]*);")do
gw=gw+1 if gw<=gv then qc[gw]=j.dec(zG)end end j.loadSeq=j.loadSeq or{}j.loadSeq[qa]={m=qb,n=gv,args=qc}end elseif c9=="R"and j.dec then
local qe=tonumber(c_)local gx,zH,gy,zI=bo:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if qe and gx then gy=tonumber(gy)
local qf,gz={},0 for zJ in(zI..";"):gmatch("([^;]*);")do gz=gz+1 if gz<=gy then qf[gz]=j.dec(zJ)end end local j7={m=zH,n=gy,args=qf}
if gx=="rules"then E.rec.rules[qe]=j7 elseif gx=="on"then E.rec.on=j7 elseif gx=="off"then E.rec.off=j7 end end
elseif c9=="K"then local qg,qh,zK=bo:match("^([^|]*)|([^|]*)|(.*)$")N.seen[N.key(c_)]={name=c_,title=qg~=""and qg or nil,
rar=qh~=""and qh or nil,price=tonumber(zK)}elseif c9=="O"and bo~=""then local gA={}for zL in bo:gmatch("[^,]+")do gA[#gA+1]=zL end
if#gA>0 then al.order[c_]=gA end end end end local function zM(gB)if type(gB)~="table"then return end local cm,qi=gB.rarity,gB.contents
if type(cm)~="string"or cm==""or type(qi)~="table"then return end local ed={}for Kp,gC in ipairs(qi)do if type(gC)=="table"and type(gC.butter)=="string"then
ed[#ed+1]={n=gC.butter,ch=tonumber(gC.chance)or 0}end end if#ed==0 then return end table.sort(ed,function(zN,zO)return zN.ch>zO.ch end)
local ee,ef={},false for zP,zQ in ipairs(ed)do ee[zP]=zQ.n end local j8=al.order[cm]if not j8 or#j8~=#ee then ef=true end
if not ef then for qj=1,#ee do if j8[qj]~=ee[qj]then ef=true break end end end al.order[cm]=ee local j9=tonumber(gB.price)
if j9 and al.price[cm]~=j9 then al.price[cm]=j9 ef=true end if ef then al.dirty=true ae.at=0 D("learned the "..cm.." order from its crate")
end end local function da(zR,zS)local zT=zR:FindFirstChild(zS,true)local zU,j_=pcall(function()return zT.Text end)
return(zU and type(j_)=="string"and j_~="")and j_ or nil end local function am(qk)return ae.pretty[qk]or qk end
N.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function N.key(zV)return gl(zV or"")end
function N.learn(bp)if type(bp)~="table"or type(bp.name)~="string"then return end local ka=N.key(bp.name)local bq=N.seen[ka]or{}
local zW=(N.seen[ka]==nil)or(tonumber(bp.price)and bq.price~=tonumber(bp.price))bq.name,bq.title=bp.name,bp.title or bq.title
bq.rar,bq.price=bp.rarity or bq.rar,tonumber(bp.price)or bq.price N.seen[ka]=bq if zW then N.at,al.dirty=z(),true end
end function N.wanted(ql)if ql==nil then return false end local kb=N.key(ql)return e.CrateTicks[kb]==true or(e.BestCrate and q.bestCrate~=nil and(kb==q.bestCrate or kb==q.bestCrateTitle))
end function N.list()local db={}for zX,gD in ipairs(N.base)do db[N.key(gD[1])]={name=gD[1],title=gD[2],rar=gD[3],i=zX}end
for Kq,eg in ipairs(ae.rarOrder)do local qm=false for Kr,zY in pairs(db)do if zY.rar==eg then qm=true break end end
if not qm and eg~="?"then local qo=eg:gsub("[^%w]","").."Crate"db[N.key(qo)]={name=qo,title=eg.." Crate",rar=eg,i=50,guess=true}
end end for qp,gE in pairs(N.seen)do local a_=db[qp]or{i=100}a_.name,a_.title,a_.rar=gE.name or a_.name,gE.title or a_.title,gE.rar or a_.rar
a_.price,a_.guess=gE.price or a_.price,nil db[qp]=a_ end local eh,gF={},{}for zZ,z0 in ipairs(p5)do eh[z0]=zZ end
for z1,qq in ipairs(ae.rarOrder)do eh[qq]=eh[qq]or(20+z1)end for z2,ei in pairs(db)do ei.k=z2 ei.price=ei.price or al.price[ei.rar or""]
gF[#gF+1]=ei end table.sort(gF,function(cn,co)if cn.price and co.price and cn.price~=co.price then return cn.price<co.price end
local qr,qs=eh[cn.rar or""]or 99,eh[co.rar or""]or 99 if qr~=qs then return qr<qs end if(cn.i or 100)~=(co.i or 100)then return(cn.i or 100)<(co.i or 100)end
return cn.k<co.k end)return gF end local function z3()local qt=ag:FindFirstChild("Assets")local qu=qt and qt:FindFirstChild("Squishies")
if not qu then return false end local kc,qv,dc={},{},{}local gG=0 for Ks,gH in ipairs(qu:GetChildren())do local ej=T(gH.Name)
if ej~=""and not kc[ej]then local gI=da(gH,"RarityText")or"?"kc[ej]=gI qv[ej]=da(gH,"NameText")or gH.Name dc[gI]=dc[gI]or{}
table.insert(dc[gI],ej)gG=gG+1 end end if gG==0 then return false end for qw,z4 in pairs(dc)do local qx=al.order[qw]or zq[qw]
local kd={}if qx then for z5,z6 in ipairs(qx)do kd[T(z6)]=z5 end end table.sort(z4,function(qy,qz)local ke,kf=kd[qy],kd[qz]
if ke and kf then return ke<kf end if ke then return true end if kf then return false end return am(qy)<am(qz)
end)end local kg={}for z7,z8 in ipairs(p5)do kg[z8]=z7 end local gJ,cp={},{}for z9 in pairs(dc)do gJ[#gJ+1]=z9 end
pcall(function()for z_,Aa in ipairs(require(ag.Modules.SquishyRNG).Keys)do cp[Aa]=z_ end end)table.sort(gJ,function(dd,de)
if cp[dd]and cp[de]and cp[dd]~=cp[de]then return cp[dd]<cp[de]end local kh,ki=al.price[dd],al.price[de]if kh and ki and kh~=ki then return kh<ki end
local kj,kk=kg[dd],kg[de]if kj and kk then return kj<kk end if kj then return true end if kk then return false end
return dd<de end)ae.rar,ae.pretty,ae.members,ae.rarOrder,ae.n,ae.at=kc,qv,dc,gJ,gG,z()return true end local function kl()
if ae.at==0 or(z()-ae.at)>120 then pcall(z3)end return ae.n>0 end local function Ab(Ac)local qA=T(Ac)return ae.rar[qA]or(ab.name and T(ab.name)==qA and ab.rar)or"?"
end local function Ad()local gK={}local Ae=((e.Best or 0)>0 and next(q.best or{}))and q.best or e.Targets for Af,Ag in pairs(Ae)do if Ag then gK[#gK+1]=am(Af)end end
table.sort(gK)return gK end local ar={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..K.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function qB()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function gL(qC)if type(makefolder)~="function"then return end local Ah,Ai=pcall(isfolder,qC)if not(Ah and Ai)then pcall(makefolder,qC)end
end local function ek(qD)if type(isfile)~="function"or type(readfile)~="function"then return nil end local Aj,Ak=pcall(isfile,qD)
if not(Aj and Ak)then return nil end local Al,Am=pcall(readfile,qD)return Al and Am or nil end local function gM(An,Ao)
if type(writefile)~="function"then return false end return(pcall(writefile,An,Ao))end local function qE(Ap)local el={}
if type(listfiles)~="function"then return el end local Aq,qF=pcall(listfiles,Ap)if not Aq or type(qF)~="table"then return el end
for Kt,Ar in ipairs(qF)do el[#el+1]=tostring(Ar)end return el end local function qG()local gN={}for Ku,As in ipairs(qE(ar.cfg))do
local qH=As:match("([^/\\]+)%.txt$")if qH then gN[#gN+1]=qH end end table.sort(gN)return gN end local function At()
local ac={"V|1"}ac[#ac+1]="N|Every|"..tostring(e.Every)ac[#ac+1]="N|GlazeLead|"..tostring(e.GlazeLead)ac[#ac+1]="N|FpsCap|"..tostring(e.FpsCap)
ac[#ac+1]="N|MemLimit|"..tostring(e.MemLimit)ac[#ac+1]="N|Best|"..tostring(e.Best or 0)for Kv,qI in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ac[#ac+1]="S|"..qI.."|"..e[qI]end
do local gO={}for Au,gP in pairs(e.Pets)do local qJ=(gP.b and"b"or"")..(gP.g and"g"or"")..(gP.w and"w"or"")..(tonumber(gP.f)==-1 and"k"or"")
if qJ~=""then gO[#gO+1]=Au.."|"..qJ end end table.sort(gO)ac[#ac+1]="P|-"for Kw,Av in ipairs(gO)do ac[#ac+1]="P|"..Av end
end for Kx,qK in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ac[#ac+1]="B|"..qK.."|"..(e[qK]and"1"or"0")end local km=K:GetAttribute("AutoRollRules")if type(km)=="string"and km~=""then e.ARrules,e.ARstop=km,tostring(K:GetAttribute("AutoRollStop")or"")end
if e.ARrules~=""then ac[#ac+1]="S|rules|"..e.ARrules ac[#ac+1]="S|stop|"..e.ARstop end if c.winPos then ac[#ac+1]=("W|%d|%d"):format(c.winPos[1],c.winPos[2])end
if c.togPos then ac[#ac+1]=("G|%d|%d"):format(c.togPos[1],c.togPos[2])end for Ky,kn in ipairs({{"T",e.Targets},{"K",e.CrateTicks}})do
local gQ={}for Aw,Ax in pairs(kn[2])do if Ax then gQ[#gQ+1]=Aw end end table.sort(gQ)ac[#ac+1]=kn[1].."|-"for Kz,Ay in ipairs(gQ)do ac[#ac+1]=kn[1].."|"..Ay end
end return table.concat(ac,"\n")end local function Az(ko)if type(ko)~="string"or ko==""then return false end local qL,qM,qN,qO,em={},false,{},false,nil
for AA in ko:gmatch("[^\n]+")do local aJ,ai,aB=AA:match("^(%a)|([^|]*)|?(.*)$")if aJ=="N"and ai=="Every"then local kp=tonumber(aB)
if kp and kp>=1 then e.Every=math.floor(kp)end elseif aJ=="N"and(ai=="FpsCap"or ai=="MemLimit")then local kq=tonumber(aB)
if kq and kq>=0 then e[ai]=math.floor(kq)end elseif aJ=="N"and ai=="Best"then local gR=tonumber(aB)if gR and gR>=0 and gR<=4 then e.Best=math.floor(gR)end
elseif aJ=="N"and ai=="GlazeLead"then local gS=tonumber(aB)if gS and gS>=5 and gS<=600 then e.GlazeLead=math.floor(gS)end
elseif aJ=="S"and(ai=="TeamNormal"or ai=="TeamFull"or ai=="TeamGlaze"or ai=="TeamWax")then e[ai]=aB elseif aJ=="P"and ai~=""then
if not em then em={}end if ai~="-"and aB~=""then em[ai]={b=aB:find("b",1,true)and true or nil,g=aB:find("g",1,true)and true or nil,
w=aB:find("w",1,true)and true or nil,f=aB:find("k",1,true)and-1 or nil}end elseif aJ=="B"then if e[ai]~=nil then e[ai]=(aB=="1")end
elseif aJ=="S"and ai=="rules"then e.ARrules=aB elseif aJ=="S"and ai=="stop"then e.ARstop=aB elseif aJ=="W"then
c.winPos={tonumber(ai)or 10,tonumber(aB)or 44}elseif aJ=="G"then c.togPos={tonumber(ai)or 10,tonumber(aB)or 300}
elseif aJ=="T"and ai~=""then if ai~="-"then qL[ai]=true end qM=true elseif aJ=="K"and ai~=""then if ai~="-"then qN[ai]=true end
qO=true end end if qM then e.Targets=qL end if qO then e.CrateTicks=qN end if em then e.Pets=em end return true
end local function en(df)if not qB()then return false,"this executor cannot write files"end df=(df or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")
if df==""then return false,"give the config a name"end gL(ar.dir)gL(ar.cfg)if not gM(ar.cfg.."/"..df..".txt",At())then return false,"could not write the file"end
c.config=df return true,df end local function kr(gT)local qP=ek(ar.cfg.."/"..gT..".txt")if not qP then return false,"no config called "..tostring(gT)end
if not Az(qP)then return false,"that config looks empty"end c.config=gT return true,gT end local function ks(qQ)
gL(ar.dir)gM(ar.auto,qQ or"")c.autoload=qQ end local function AB()if c.selfPath then return c.selfPath end local gU
for KA,AC in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",ar.dir})do for KB,qR in ipairs(qE(AC))do local kt=qR:lower()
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
local function AD()if not qB()then return false,"this executor cannot write files"end gL("autoexec")if not gM(ar.exec,ar.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local gV=(function()local AE,AF=pcall(function()return game:GetService("TeleportService")end)return AE and AF or nil end)()
local function qS()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local AG=queueonteleport or queue_on_teleport return(pcall(AG,ar.stub))end local function eo(AH)if c.rejoining then return end
c.rejoining=true D("REJOIN ("..AH..")")pcall(gs)if c.autoload then pcall(en,c.autoload)end local AI=qS()D(AI and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for KC=1,30 do if not gV then break end pcall(function()gV:Teleport(game.PlaceId,K)end)task.wait(10)
end end)end local function AJ()local AK,qT=pcall(function()return game:GetService("GuiService")end)if AK and qT then
pcall(function()W(qT.ErrorMessageChanged:Connect(function()if e.Rejoin then eo("roblox error message")end end))
end)end pcall(function()local qU=game:GetService("CoreGui")local qV=qU and qU:WaitForChild("RobloxPromptGui",15)
local qW=qV and qV:WaitForChild("promptOverlay",15)if qW then W(qW.ChildAdded:Connect(function(AL)if e.Rejoin and tostring(AL.Name):lower():find("errorprompt",1,true)then eo("disconnect prompt")end
end))end end)if gV then pcall(function()W(gV.TeleportInitFailed:Connect(function()c.rejoining=false if e.Rejoin then task.delay(5,function()eo("teleport retry")end)end
end))end)end end local function qX(AM)local qY=c.plot and c.plot:FindFirstChild(AM)if not qY then return nil,false end
for KD,ku in ipairs(qY:GetChildren())do if ku:IsA("Model")or ku:IsA("BasePart")then return ku,true end end return nil,true
end local function cq()local bK=qX("RolledSquishy")if not bK then return nil end return{model=bK,name=bK.Name,pretty=da(bK,"NameText")or am(T(bK.Name)),
rar=da(bK,"RarityText")or Ab(bK.Name),price=da(bK,"PriceText")}end local function qZ(kv)return type(kv)=="string"and(ae.rar[T(kv)]~=nil or zd(kv))
end local function ad()local kw=qX("SquishyEquipped")if kw then c.carrySrc,j.heldAt="model",z()return kw.Name,kw end
local q0=K.Character if q0 then for KE,ep in ipairs(q0:GetDescendants())do if(ep:IsA("Model")or ep:IsA("Tool"))and qZ(ep.Name)then
c.carrySrc,j.heldAt="character",z()return ep.Name,ep end end end local gW=K:GetAttribute("SquishyEquipped")if type(gW)=="string"and gW~=""and qZ(gW)and z()>=(c.carryBlind or 0)then
c.carrySrc="attribute"return gW,nil end c.carrySrc=nil end local function KF()local KG,AN=ad()return AN end local function cr()
local eq=cq()local gX=eq and zf(eq.price)local gY=bn()if gX and gY and gY<gX then return gY,gX end if eq and type(eq.price)=="string"and eq.price:find("%d")and not gX then return gY or 0,math.huge end
end local function cs(AO)d8[#d8+1]=os.date("%H:%M:%S").." "..AO if#d8>40 then table.remove(d8,1)end end local function AP(ct,gZ)
if type(ct)~="string"then return end cs(("Roll(%s,%s)"):format(ct,tostring(gZ)))if ct:lower():find("crate",1,true)then
j.rolled,j.rolledAt=ct,z()return end ab.seq=ab.seq+1 ab.name,ab.at=ct,z()ab.rar=type(gZ)=="string"and gZ or nil
c.rolls=c.rolls+1 if aQ(ct)then D(("ROLL %s [%s] = TARGET"):format(ct,tostring(gZ)))end end local function AQ(cu)
if type(cu)~="table"then return end local g0=cu.butter or cu.itemName if type(g0)~="string"then return end c.gifts=c.gifts+1
ab.gift,ab.giftAt=g0,z()if type(cu.giftId)=="string"then local q1=ag:FindFirstChild("Remotes")local q2=q1 and q1:FindFirstChild("GiftThanks")
if q2 then pcall(function()q2:FireServer(cu.giftId)end)end end cs("Gift("..g0 .." from "..tostring(cu.fromName)..")")
D(("GIFT from %s: %s - it will not be waxed"):format(tostring(cu.fromName),g0))end local function AS()local q3=ag:WaitForChild("Remotes",30)
if not c.alive then return end if not q3 then D("Remotes folder missing - no roll events")return end W(K:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local q4=K:GetAttribute("SquishyEquipped")if type(q4)=="string"and q4~=""then j.heldAt=z()end end))local AY={
SquishyRollAnimation=AP,InitSquishy=function(q5)ab.init,ab.initAt=tostring(q5),z()cs("Init("..tostring(q5)..")")end,
CrateUpdate=function(dg,q6)pcall(zM,dg)pcall(N.learn,dg)if type(dg)=="table"then local AT=q6==true or(j.rolled~=nil and z()-j.rolledAt<15)or j.waiting
if not AT then return end local AU=not j.waiting local AV=j.on j.waiting,j.data,j.at=true,dg,z()j.on=(q6==true)
j.title=tostring(dg.title or dg.name or"crate")if j.on and not AV then j.openedAt,j.byYou=z(),not j.ours if j.onShow then task.spawn(j.onShow)end
end if j.on then cs("CrateWindow open("..j.title..")")elseif AU then cs("Crate waiting("..j.title..")")D(j.title.." is waiting on your stand")
end else if j.waiting then cs("Crate gone")end j.on,j.waiting,j.data,j.prompt=false,false,nil,nil local AW=j.byYou
j.summonFails,j.ours,j.byYou=0,false,false if j.onGone then task.spawn(j.onGone,AW)end if j.classify then local AX=z()
task.spawn(function()pcall(j.classify,AX)end)end end end,GiftReceived=AQ,}for g1,AZ in pairs(AY)do local kx=q3:FindFirstChild(g1)
if kx and kx:IsA("RemoteEvent")then W(kx.OnClientEvent:Connect(AZ))elseif g1~="CrateUpdate"and g1~="GiftReceived"then D("remote "..g1 .." missing")end
end end local function ky()local cv=cq()if cv then if aQ(cv.name)then return{state="match",shown=cv.pretty,src="pad",info=cv}
end return{state="skip",info=cv,level="idle",text=("on pad: %s [%s] - not ticked"):format(cv.pretty,tostring(cv.rar))}
end if ab.name and(z()-ab.at)<4 then if aQ(ab.name)then return{state="match",shown=am(T(ab.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(am(T(ab.name)),tostring(ab.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function g2(A0,A1,A2,A3)
local g3=RaycastParams.new()g3 .FilterType=Enum.RaycastFilterType.Exclude local kz={K.Character}for KH,A4 in ipairs(A3 or{})do kz[#kz+1]=A4 end
g3 .FilterDescendantsInstances=kz pcall(function()g3 .RespectCanCollide=true end)local q7=ak:Raycast(Vector3 .new(A0,A1+4,A2),Vector3 .new(0,-30,0),g3)
return q7 and q7 .Position or nil end local function dh(q8)local q9=q8:FindFirstChildOfClass("Humanoid")return((q9 and q9 .HipHeight)or 2)+q8 .HumanoidRootPart.Size.Y/2+0.2
end local function kA(A5,A6)local kB=A5:FindFirstChildOfClass("Humanoid")local A7=z()while z()-A7<A6 do if kB and(kB.FloorMaterial~=Enum.Material.Air or kB.SeatPart)then return true end
ah(0.05)end return false end local function aF(A8,kC,kD)local q_=A8 .HumanoidRootPart q_.AssemblyLinearVelocity=Vector3 .new(0,0,0)
q_.CFrame=kD and CFrame.new(kC,Vector3 .new(kD.X,kC.Y,kD.Z))or CFrame.new(kC)end local function cw(br,ra)local cx=aq()
if not cx or not br then return false end local bL=br.Position local g4=math.clamp(math.max(br.Size.X,br.Size.Z)/2+2.2,3,7)
local rb=(ra and ra.MaxActivationDistance)or 10 if g4>rb-2 then g4=math.max(2.5,rb-2)end local er={}local function cy(es)
es=Vector3 .new(es.X,0,es.Z)if es.Magnitude>0.05 then er[#er+1]=es.Unit end end local rc=pS()if rc then cy(rc-bL)end
cy(br.CFrame.LookVector)cy(-br.CFrame.LookVector)cy(br.CFrame.RightVector)cy(-br.CFrame.RightVector)cy(cx.HumanoidRootPart.Position-bL)
if#er==0 then cy(Vector3 .new(0,0,1))end local A9,g5=dh(cx),false for KI,A_ in ipairs(er)do local g6=bL+A_*g4
local kE=g2(g6 .X,bL.Y,g6 .Z,{br})if kE and math.abs(kE.Y-bL.Y)<14 then aF(cx,Vector3 .new(g6 .X,kE.Y+A9,g6 .Z),bL)
if kA(cx,0.7)then g5=true break end end end if not g5 then aF(cx,bL+er[1]*g4+Vector3 .new(0,3,0),bL)g5=kA(cx,1)
end ah(0.12)return g5 end local function rd(et)if not et.Parent or not et.Enabled then return false end pcall(function()et:InputHoldBegin()end)
ah(math.max(et.HoldDuration,0)+0.08)pcall(function()et:InputHoldEnd()end)return true end local function ao(rf,Ba)
local Bb=z()while z()-Bb<Ba do if rf()then return true end ah(0.05)end return rf()end local function eu(di,Bc,rg,Bd)
local Be=c.zapFirst and{"zap","hold"}or{"hold","zap"}for Bf,kF in ipairs(Be)do if Bf==2 and(Bd or not(di.Parent and di.Enabled and(not rg or rg())))then break end
local kG if kF=="hold"then kG=rd(di)else kG=type(fireproximityprompt)=="function"and di.Parent~=nil and di.Enabled and pcall(fireproximityprompt,di)end
if kG and ao(Bc,1.2)then c.zapFirst=(kF=="zap")return true,kF end end return false end local function rh(kH)local bM=p3()
if not bM or not bM.Enabled then D("buy: nothing on the pad")return false end do local ri,rj=cr()if ri then c.cashFails=(c.cashFails or 0)+1
c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("not buying: have $%s, price %s"):format(av(ri),rj==math.huge and"unreadable"or("$"..av(rj))))
return false end end local kI=eb(bM)if not kI then D("buy: pad part missing")return false end c.lastBuyAt=z()
local Bg,rk=ab.seq,bn()local rl=aq()local Bh=rl and(rl.HumanoidRootPart.Position-kI.Position).Magnitude>12 cw(kI,bM)
if Bh then ah(0.4)end if not bM.Enabled then D("buy aborted: pad emptied")return false end local dj=ky()if not kH and dj.state~="match"then
D("buy aborted: "..(dj.text or"pad changed"))c.matchSince=nil return false end local kJ=dj.info and dj.info.name or(dj.state=="match"and ab.name)or nil
local function Bi()return bM.Enabled and ad()==nil and(kH or ky().state=="match")end local Bj,Bk=eu(bM,function()
return ad()~=nil or((not bM.Enabled)and(kH or ab.seq==Bg))end,Bi,cr()~=nil)if Bj then ao(function()return ad()~=nil end,0.8)
local ev=ad()local rm=bn()c.holding,c.bought,c.cashFails,c.buyMiss=true,c.bought+1,0,0 c.matchSince=nil ab.name,ab.rar,ab.at=nil,nil,z()
D(("BOUGHT %s%s via %s"):format(ev and am(T(ev))or(dj.shown or"?"),(rk and rm)and(" for $"..av(rk-rm))or"",Bk))
if ev and kJ and T(ev)~=T(kJ)then D(("note: picked up %s, not %s"):format(ev,kJ))end return true end local g7=cq()
if cr()then c.cashFails=c.cashFails+1 c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("BUY REFUSED: cash short - have $%s, price %s"):format(av(bn()),(g7 and g7 .price)or"?"))
else c.buyMiss=(c.buyMiss or 0)+1 c.noCashUntil=z()+(c.buyMiss<=3 and 1 or 6)D(("buy did not go through (%s, try %d) - again in %ds"):format(g7 and g7 .price or"?",c.buyMiss,c.buyMiss<=3 and 1 or 6))
end return false end local function rn()local ew=ad()if not ew then c.holding=false D("place: hands are empty")
return false end if not aQ(ew)then D(("REFUSED TO WAX %s - it is not ticked"):format(am(T(ew))))return false end
for KJ=1,e.PlaceTries do local bN=zp()if not bN then D("place: no free station")break end local ro=eb(bN)if ro then
cw(ro,bN)local rp=ad()if not rp then c.holding=false D("place: hands emptied on the way")return false end if not aQ(rp)then D("place: what I carry changed, not waxing it")return false end
if bN.Enabled then local Bl,Bm=eu(bN,function()return not bN.Enabled end,function()return bN.Enabled end)if Bl then
c.holding,c.placed,c.placeFails=false,c.placed+1,0 c.carryBlind,c.attrStale=z()+2.5,0 ab.name,ab.rar,ab.at=nil,nil,z()
D(("WAXED %s #%d at %s via %s"):format(am(T(ew)),c.placed,bN.Parent.Parent.Name,Bm))if q.placed then pcall(q.placed,ew)end
return true end end end ah(0.25)end c.placeFails=c.placeFails+1 if ad()==nil then c.holding=false end D("PLACE FAILED ("..c.placeFails..")")
if c.placeFails>=2 then c.capHit,c.running,c.capAt=true,false,z()c.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(ad()))D(c.capMsg)end return false end function A.place()local Bn=z()while c.alive and A.editing and z()-Bn<25 do ah(0.2)end
if e.Teams and e.TeamWax~=""then A.placing=true local Bo=z()while c.alive and A.current(nil,e.TeamWax)~=e.TeamWax and z()-Bo<5 do ah(0.1)end
if A.current(nil,e.TeamWax)==e.TeamWax then ah(0.3)else D("wax team did not come on in time - placing anyway")
end end local Bp,rq=pcall(rn)A.placing=false if not Bp then error(rq,0)end return rq end local function rr(rs)
return type(rs)=="string"and rs:lower():find("crate",1,true)~=nil end local Bq={SABFarmGui=1,SABToggle=1,SABError=1}
local function kK(Br)local bO=Br while bO do if Bq[bO.Name]then return false end if bO:IsA("ScreenGui")then local Bs,Bt=pcall(function()return bO.Enabled end)
return(not Bs)or Bt~=false end if bO:IsA("GuiObject")and not bO.Visible then return false end bO=bO.Parent end
return false end local function g8(g9)local dk=""pcall(function()if g9:IsA("TextButton")then dk=g9 .Text end end)
if not dk:find("%a")then for KK,g_ in ipairs(g9:GetDescendants())do if(g_:IsA("TextLabel")or g_:IsA("TextButton"))and g_.Text:find("%a")then dk=g_.Text break end
end end if not dk:find("%a")then dk=g9 .Name end return(dk:lower():gsub("[^%a]",""))end local function Bu()local ex,ey
local rt=K:FindFirstChildOfClass("PlayerGui")if not rt then return nil,nil end for KL,ez in ipairs(rt:GetDescendants())do
if ez:IsA("GuiButton")and kK(ez)then local kL=g8(ez)if kL:sub(1,4)=="open"and not kL:find("shop",1,true)then ex=ex or ez end
if kL:sub(1,7)=="discard"then ey=ey or ez end end end if ex and ey then return ex,ey end if j.on then return ex,ey end
return nil,nil end local kM=(function()local Bv,Bw=pcall(function()return game:GetService("VirtualInputManager")end)return Bv and Bw or nil end)()
local function ru(bs,kN)local kO={}local function rv(Bx)kO[#kO+1]=Bx end if c.tapWay then rv(c.tapWay)end for KM,rw in ipairs({"touch","conn","signal"})do
if rw~=c.tapWay then rv(rw)end end local function rx(By,...)local Bz,kP=pcall(getconnections,By)if not(Bz and type(kP)=="table"and#kP>0)then return false end
local ry,BA,BB=false,{...},select("#",...)for KN,BC in ipairs(kP)do if pcall(function()BC:Fire(table.unpack(BA,1,BB))end)then ry=true end
end return ry end local function rz()local rA=Vector3 .new(0,0,0)pcall(function()local rB,rC=bs.AbsolutePosition,bs.AbsoluteSize
rA=Vector3 .new(rB.X+rC.X/2,rB.Y+rC.Y/2,0)end)local kQ={Position=rA,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()kQ.UserInputType=Enum.UserInputType.Touch end)pcall(function()kQ.UserInputState=Enum.UserInputState.End end)
return kQ end for KO,bt in ipairs(kO)do local eA=false if bt=="conn"and type(getconnections)=="function"then if rx(bs.MouseButton1Click)then
eA=true if ao(kN,1.5)then c.tapWay=bt return true,bt end end eA=rx(bs.Activated,rz(),1)elseif bt=="signal"and type(firesignal)=="function"then
if pcall(firesignal,bs.MouseButton1Click)then if ao(kN,1.5)then c.tapWay=bt return true,bt end end eA=pcall(firesignal,bs.Activated,rz(),1)
elseif bt=="touch"and kM then eA=pcall(function()local rD,rE=bs.AbsolutePosition,bs.AbsoluteSize local rF=0 local rG=bs:FindFirstAncestorWhichIsA("ScreenGui")
local BD,BE=pcall(function()return rG and rG.IgnoreGuiInset end)if not(BD and BE)then pcall(function()rF=game:GetService("GuiService"):GetGuiInset().Y end)
end local rH,rI=rD.X+rE.X/2,rD.Y+rE.Y/2+rF kM:SendMouseButtonEvent(rH,rI,0,true,game,1)task.wait(0.06)kM:SendMouseButtonEvent(rH,rI,0,false,game,1)
end)end if eA and ao(kN,1.5)then c.tapWay=bt return true,bt end end return false end j.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function kR(rJ)local eB=rJ.Parent while eB and eB~=c.plot do if j.NOT[eB.Name]then return false end eB=eB.Parent
end local kS=(rJ.ActionText or""):lower()if kS:find("roll",1,true)or kS:find("place",1,true)or kS:find("sell",1,true)then return false end
return true end local function rK()if j.prompt and j.prompt.Parent and j.prompt.Enabled then return j.prompt end
if not c.plot then return nil end local rL=c.plot:FindFirstChild("CrateStand")local eC if rL then for KP,ha in ipairs(rL:GetDescendants())do
if ha:IsA("ProximityPrompt")and ha.Enabled and kR(ha)then eC=ha break end end end if not eC then for KQ,bP in ipairs(c.plot:GetDescendants())do
if bP:IsA("ProximityPrompt")and bP.Enabled and kR(bP)then local rM=bP:FindFirstAncestorWhichIsA("Model")local BF=((bP.ActionText or"").." "..(bP.ObjectText or"").." "..bP.Name.." "..(rM and rM.Name or"")):lower()
if BF:find("crate",1,true)then eC=bP break end end end end j.prompt=eC return eC end local function kT()if j.on then return true end
local eD=rK()if not eD then j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: cannot find where to open "..j.title.." - open it once by hand")
return false end local rN=eb(eD)if rN then cw(rN,eD)end j.ours=true eu(eD,function()return j.on end)if ao(function()return j.on end,3)then
j.summonFails=0 return true end j.ours=false j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: pressed "..gn(eD).." but no window came up")
return false end do local function BG(rO)local dl=rO.Parent while dl and dl:IsA("GuiObject")do local rP,rQ=false,false
for KR,eE in ipairs(dl:GetDescendants())do if eE~=rO and eE:IsA("GuiButton")and g8(eE):sub(1,7)=="discard"then rP=true end
if eE:IsA("TextLabel")then local kU=eE.Text:lower()if kU:find("crate",1,true)or kU:find("can contain",1,true)or kU:find("cost",1,true)then rQ=true end
end if rP and rQ then return dl end end dl=dl.Parent end end function j.findWin()if j.win and j.win.Parent then return j.win end
local rR=K:FindFirstChildOfClass("PlayerGui")if not rR then return nil end for KS,hb in ipairs(rR:GetDescendants())do
if hb:IsA("GuiButton")and not hb:FindFirstAncestor("SABFarmGui")and g8(hb):sub(1,4)=="open"then local kV=BG(hb)
if kV then j.win=kV return kV end end end end local function BH(BI)for KT,hc in ipairs(BI:GetDescendants())do
if hc:IsA("GuiButton")then local rS,kW=g8(hc),hc.Name:lower()if rS=="x"or rS=="close"or kW=="x"or kW:find("close",1,true)or kW:find("exit",1,true)then return hc end
end end end j.onShow=function()j.win=nil j.findWin()end j.onGone=function(BJ)task.wait(BJ and 4 or 1.2)if j.on or j.waiting then return end
local hd=j.findWin()if not hd or not kK(hd)then return end local rT=BH(hd)if rT and ru(rT,function()return not kK(hd)end)then return end
D("the crate window is still open - tap its X")end end local function eF(he)if not kT()then return false end local rU=z()-(j.openedAt or 0)
if rU<0.6 then ah(0.6-rU)end local kX=j.title local BK,BL=Bu()local rV=he and BK or BL if not rV then j.lastFail=z()
c.crateFails=c.crateFails+1 D(("crate: no %s button found in %s"):format(he and"Open"or"Discard",kX))return false
end local BM=ad()local BN,KU=ru(rV,function()return(not j.on)or(ad()~=nil and ad()~=BM)end)if not BN then j.lastFail=z()
c.crateFails=c.crateFails+1 D("crate: could not press "..(he and"Open"or"Discard").." (no working tap method)")
return false end c.crateFails=0 if he then c.crates=c.crates+1 ao(function()return ad()~=nil end,1.5)local rW=ad()
D(("OPENED %s -> %s"):format(kX,rW and am(T(rW))or"?"))else D("discarded "..kX.." (nothing ticked in it)")end
return true end j.calls={}function j.saw(BO,...)local BP=select("#",...)j.calls[#j.calls+1]={t=z(),m=BO,n=BP,args={...},data=j.data,
crate=j.data and j.data.name,title=j.title,rar=j.data and j.data.rarity}if#j.calls>12 then table.remove(j.calls,1)end
end function j.slot(aK,bu)local bQ=type(aK)if(bQ=="string"or bQ=="number")and type(bu.data)=="table"then for rX,kY in pairs(bu.data)do
if kY==aK and type(rX)=="string"and(type(kY)=="string"or type(kY)=="number")then return{__slot="f:"..rX}end end
end if bQ=="string"then if bu.crate and aK==bu.crate then return{__slot="crate"}end if bu.title and aK==bu.title then return{__slot="title"}end
if bu.rar and aK==bu.rar then return{__slot="rarity"}end return aK end if bQ=="number"or bQ=="boolean"or bQ=="nil"then return aK end
if bQ=="table"then local rY={}for BQ,rZ in pairs(aK)do if type(rZ)=="table"then return nil,"nested table"end local BR,r0=j.slot(rZ,bu)
if r0 then return nil,r0 end rY[BQ]=BR end return rY end local BS,BT=pcall(function()return aK:IsA("Instance")end)
if BS and BT then if aK==K then return{__slot="player"}end if c.plot and aK==c.plot then return{__slot="plot"}end
local hf=c.plot and c.plot:FindFirstChild("CrateStand")if hf and aK==hf then return{__slot="stand"}end if hf and aK.Parent==hf then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..bQ..")"end function j.resolve(hg)if type(hg)~="table"then return hg end
local aY=hg.__slot if aY and aY:sub(1,2)=="f:"then return j.data and j.data[aY:sub(3)]end if aY=="crate"then return j.data and j.data.name end
if aY=="title"then return(j.data and j.data.title)or j.title end if aY=="rarity"then return j.data and j.data.rarity end
if aY=="player"then return K end if aY=="plot"then return c.plot end if aY=="stand"or aY=="model"then local kZ=c.plot and c.plot:FindFirstChild("CrateStand")
if aY=="stand"or not kZ then return kZ end for KV,r1 in ipairs(kZ:GetChildren())do if rr(r1 .Name)then return r1 end end
return nil end local r2={}for BU,BV in pairs(hg)do r2[BU]=j.resolve(BV)end return r2 end function j.classify(k0)
if j.directOff then return end local hh={}for KW,k1 in ipairs(j.calls)do if k1 .t<=k0+0.05 and k0-k1 .t<=6 then hh[#hh+1]=k1 end
end if#hh==0 then return end if not ao(function()return(j.heldAt or 0)>=k0-1 end,2.5)then return end local eG={}
for KX,eH in ipairs(hh)do local r3={}for r4=1,eH.n do local BW,r5=j.slot(eH.args[r4],eH)if r5 then D("crate call has "..r5 .." - keeping the button method")
return end r3[r4]=BW end eG[#eG+1]={m=eH.m,n=eH.n,args=r3}end local k2=j.learned j.learned={seq=eG,mode=k2 and k2 .mode or nil}
al.dirty=true if not k2 then D(("learned how to open crates directly (%d call%s)"):format(#eG,#eG==1 and""or"s"))end
end function j.replay()local r6=j.learned local r7=ag:FindFirstChild("Remotes")local k3=r7 and r7:FindFirstChild("CrateAction")
if not(r6 and k3)then return false end local r8=table.unpack or unpack j.replaying=true for KY,eI in ipairs(r6 .seq)do
local k4={}for r9=1,eI.n do k4[r9]=j.resolve(eI.args[r9])end task.spawn(function()pcall(function()if eI.m=="InvokeServer"then k3:InvokeServer(r8(k4,1,eI.n))
else k3:FireServer(r8(k4,1,eI.n))end end)end)task.wait(0.2)end j.replaying=false return true end function j.esc(BX)return(BX:gsub("[%%|;=,\n]",function(BY)return("%%%02X"):format(BY:byte())end))end
function j.enc(cz)local hi=type(cz)if hi=="string"then return"s"..j.esc(cz)end if hi=="number"then return"n"..tostring(cz)end
if hi=="boolean"then return cz and"b1"or"b0"end if hi=="nil"then return"z"end if cz.__slot then return"k"..cz.__slot end
local k5={}for BZ,B0 in pairs(cz)do k5[#k5+1]=j.enc(BZ).."="..j.enc(B0)end return"t"..table.concat(k5,",")end
function j.dec(r_)local eJ,eK=r_:sub(1,1),r_:sub(2)local function B1(B2)return(B2:gsub("%%(%x%x)",function(B3)return string.char(tonumber(B3,16))end))end
if eJ=="s"then return B1(eK)end if eJ=="n"then return tonumber(eK)end if eJ=="b"then return eK=="1"end if eJ=="k"then return{__slot=eK}end
if eJ=="t"then local sa={}for B4 in eK:gmatch("[^,]+")do local sb,B5=B4:match("^(.-)=(.*)$")if sb then local sc=j.dec(sb)
if sc~=nil then sa[sc]=j.dec(B5)end end end return sa end return nil end function j.goneOrNew(B6)return function()
if not j.waiting then return true end local sd=ad()return sd~=nil and sd~=B6 end end function j.near()local se=ag:FindFirstChild("Remotes")
local k6=se and se:FindFirstChild("CrateAction")local hj=aq()local k7=c.plot and c.plot:FindFirstChild("CrateStand")
local k8=k7 and k7:FindFirstChild("Spot")if not(k6 and hj and k8)then D(("crate: cannot open %s right now (%s)"):format(tostring(j.title),
not k6 and"no CrateAction remote"or not hj and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local k9=hj.HumanoidRootPart local hk=k9 .CFrame local sf,k_=j.title,"no answer"local B7=ad()local sh=k7:FindFirstChild("Holder")
local function sj()if not sh then return j.waiting or j.on end for KZ,B8 in ipairs(sh:GetChildren())do if B8:IsA("Model")then return true end end
return false end for B9=1,3 do if not(j.waiting or j.on)or not sj()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end if(k9 .Position-k8 .Position).Magnitude>8 then cw(k8,j.prompt)end ah(0.12+0.15*B9)
local ba={}j.replaying=true task.spawn(function()ba.ok,ba.v=pcall(function()return k6:InvokeServer("open")end)
ba.done=true end)ao(function()return ba.done end,6)j.replaying=false local cA=ba.v if ba.done and ba.ok and type(cA)=="table"and cA.ok then
c.crates,j.fails,j.nearFails=c.crates+1,0,0 j.waiting,j.on,j.quietUntil=false,false,z()+4 D(("OPENED %s -> %s (no window)"):format(sf,cA.prize and am(T(tostring(cA.prize)))or"?"))
ao(function()local sk=ad()return sk~=nil and sk~=B7 end,1.5)if(k9 .Position-hk.Position).Magnitude>8 then pcall(function()aF(hj,hk.Position,hk.Position+hk.LookVector)end)end
return true,"opened"end k_=(ba.done and ba.ok and type(cA)=="table")and tostring(cA.reason or"refused, no reason given")
or(ba.done and("error: "..tostring(cA))or"no answer in 6s")ah(0.3)if not sj()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end end j.nearFails=(j.nearFails or 0)+1 D(("crate: the server would not open %s next to the stand (%s)"):format(sf,k_))
return false,k_ end j.GIVEUP=600 function j.drop()local sl=ag:FindFirstChild("Remotes")local sm=sl and sl:FindFirstChild("CrateAction")
local sn=c.plot and c.plot:FindFirstChild("CrateStand")local la=sn and sn:FindFirstChild("Spot")local so=aq()
if la and so and(so.HumanoidRootPart.Position-la.Position).Magnitude>8 then cw(la,j.prompt)ah(0.3)end local lb,bv=false,nil
if sm then lb,bv=pcall(function()return sm:InvokeServer("discard")end)end D(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(j.title),math.floor(j.GIVEUP/60),(lb and type(bv)=="table"and bv.ok)and"done"or("answer: "..tostring(type(bv)=="table"and(bv.reason or bv.ok)or bv))))
j.waiting,j.on,j.quietUntil=false,false,z()+4 j.summonFails,j.nearFails,j.lastFail,j.at,j.prompt=0,0,0,nil,nil
if not(lb and type(bv)=="table"and bv.ok)then eF(false)end end function j.smart()local lc=j.title if(j.nearFails or 0)<3 then
local B_=j.near()if B_ then return true end if j.nearFails>=3 then D("opening next to the stand failed 3 times - trying the older ways")end
end local cB=j.learned if cB then local ld=ad()if j.on then j.replay()if ao(j.goneOrNew(ld),3.5)then c.crates=c.crates+1
D("OPENED "..lc.." (direct)")return true end else if cB.mode~="window"then j.replay()if ao(j.goneOrNew(ld),3.5)then
c.crates,j.fails=c.crates+1,0 if cB.mode~="direct"then cB.mode,al.dirty="direct",true D("crates now open directly - the window never comes up")
end D("OPENED "..lc.." (direct, no window)")return true end end if kT()then j.replay()if ao(j.goneOrNew(ld),3.5)then
c.crates,j.fails=c.crates+1,0 if cB.mode~="window"then cB.mode,al.dirty="window",true D("crates need their window up first - it shows briefly")
end D("OPENED "..lc.." (direct, window up)")return true end end end j.fails=(j.fails or 0)+1 j.lastBad,j.learned,al.dirty=cB,nil,true
if j.fails>=3 then j.directOff=true D("direct crate opening failed 3 times - using the button for now")else D("the learned crate call did not work - back to pressing Open")
end end return eF(true)end function E.snap()return{rules=K:GetAttribute("AutoRollRules"),stop=K:GetAttribute("AutoRollStop"),
on=K:GetAttribute("AutoRollOn"),main=K:GetAttribute("AutoRoll")}end E.cache={}function E.watchCache()E.cache=E.snap()
for Ca,sp in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do W(K:GetAttributeChangedSignal(sp):Connect(function()E.cache[Ca]=K:GetAttribute(sp)end))
end end function E.isOn()return K:GetAttribute("AutoRollOn")==true end function E.saw(Cb,...)local hl=E.cache
local Cc={m=Cb,n=select("#",...),args={...},before={rules=hl.rules,stop=hl.stop,on=hl.on,main=hl.main}}task.delay(1.5,function()
if c.alive then pcall(E.learnOne,Cc)end end)end function E.learnOne(eL)local aC,eM=E.snap(),eL.before local hm=(aC.rules~=eM.rules)or(aC.stop~=eM.stop)
local sq=(aC.on~=eM.on)or(aC.main~=eM.main)if not hm and not sq then return end local sr={}for ss=1,eL.n do local aR=eL.args[ss]
local cC=type(aR)if cC=="string"and aR~=""and aR==aC.rules then aR={__slot="rules"}elseif cC=="string"and aR~=""and hm and aR==aC.stop and aC.stop~=eM.stop then aR={__slot="stop"}
elseif cC=="table"then local su={}for Cd,dm in pairs(aR)do if type(dm)=="table"or(type(dm)=="userdata")then E.msg="Auto Roll sends something I cannot repeat"return
end su[Cd]=(type(dm)=="string"and dm~=""and dm==aC.rules)and{__slot="rules"}or dm end aR=su elseif cC~="string"and cC~="number"and cC~="boolean"and cC~="nil"then
if aR==K then aR={__slot="player"}else E.msg="Auto Roll sends something I cannot repeat"return end end sr[ss]=aR
end local dn={m=eL.m,n=eL.n,args=sr}if hm then local le=false for Ce=1,dn.n do local eN=dn.args[Ce]if type(eN)=="table"and eN.__slot=="rules"then le=true end
if type(eN)=="table"and not eN.__slot then for K0,sv in pairs(eN)do if type(sv)=="table"and sv.__slot=="rules"then le=true end end
end end if le then E.rec.rules={dn}else table.insert(E.rec.rules,dn)if#E.rec.rules>60 then table.remove(E.rec.rules,1)end
end end if sq then if aC.on==true then E.rec.on=dn else E.rec.off=dn end e.AutoRoll=(aC.on==true)end if aC.rules and aC.rules~=""then e.ARrules,e.ARstop=aC.rules,aC.stop or""end
al.dirty=true E.msg=""D(("learned an Auto Roll %s message"):format(hm and"choices"or(aC.on and"on"or"off")))end
function E.resolve(dp)if type(dp)~="table"then return dp end if dp.__slot=="rules"then return e.ARrules~=""and e.ARrules or K:GetAttribute("AutoRollRules")end
if dp.__slot=="stop"then return e.ARstop~=""and e.ARstop or K:GetAttribute("AutoRollStop")end if dp.__slot=="player"then return K end
local sx={}for Cf,Cg in pairs(dp)do sx[Cf]=E.resolve(Cg)end return sx end function E.replay(sy,Ch)local sz=table.unpack or unpack
for K1,eO in ipairs(Ch)do local lf={}for sA=1,eO.n do lf[sA]=E.resolve(eO.args[sA])end E.replaying=true pcall(function()
if eO.m=="InvokeServer"then task.spawn(function()pcall(function()sy:InvokeServer(sz(lf,1,eO.n))end)end)else sy:FireServer(sz(lf,1,eO.n))end
end)E.replaying=false task.wait(0.25)end end function E.apply(sB,Ci)if E.busy or not c.alive then return end E.busy=true
pcall(function()local sC=ag:FindFirstChild("Remotes")local lg=sC and sC:FindFirstChild("AutoRollAction")if not lg then E.msg="this game has no AutoRollAction"return end
local bR=e.AutoRoll if bR and e.ARrules~=""and K:GetAttribute("AutoRollRules")~=e.ARrules then if#E.rec.rules==0 then
E.msg="pick your Auto Roll choices once in the game's menu so I can learn them"D(E.msg)else E.replay(lg,E.rec.rules)
if ao(function()return K:GetAttribute("AutoRollRules")==e.ARrules end,4)then D("Auto Roll choices put back")else
E.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"D(E.msg)end end end if bR==E.isOn()or(not bR and not Ci)then return end
local hn=bR and E.rec.on or E.rec.off if not hn then local eP=bR and E.rec.off or E.rec.on local sD=eP~=nil for Cj=1,eP and eP.n or 0 do
if type(eP.args[Cj])=="boolean"then sD=false end end if sD then hn=eP end end if not hn then E.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(bR and"on"or"off")
D(E.msg)return end E.replay(lg,{hn})if ao(function()return E.isOn()==bR end,4)then E.msg=""D(("Auto Roll switched %s%s"):format(bR and"ON"or"OFF",sB and(" ("..sB..")")or""))
else E.msg="Auto Roll did not switch - do it once in the game so I can relearn it"D(E.msg)end end)E.busy=false
end o.HS=game:GetService("HttpService")o.uid=(function()local Ck,Cl=pcall(function()return K.UserId end)return Ck and Cl or 0 end)()
o.buyMsg,o.wishMsg,o.wishN="","",0 function o.info()if o.I then return o.I end local Cm,lh=pcall(function()return require(ag:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if Cm and type(lh)=="table"and type(lh.Pets)=="table"then o.I=lh end return o.I end function o.order()if o.list then return o.list end
local bS=o.info()if not bS then return{}end local cD={}if type(bS.Order)=="table"and#bS.Order>0 then for K2,sE in ipairs(bS.Order)do if bS.Pets[sE]then cD[#cD+1]=sE end end
else for Cn in pairs(bS.Pets)do cD[#cD+1]=Cn end table.sort(cD,function(Co,Cp)return(bS.Pets[Co].price or 0)<(bS.Pets[Cp].price or 0)end)
end o.list=cD return cD end function o.nice(sF,li)local sG=o.info()local sH=sG and sG.Pets[sF]return((li and li~="")and(li.." ")or"")..(sH and sH.displayName or tostring(sF))
end function o.data()local ho=K:GetAttribute("PetsData")if type(ho)~="string"then return nil end if ho==o.rawD then return o.lastD end
local Cq,eQ=pcall(function()return o.HS:JSONDecode(ho)end)eQ=(Cq and type(eQ)=="table")and eQ or nil o.rawD,o.lastD=ho,eQ
return eQ end function o.pen()return ag:FindFirstChild("PetMeadowSpawns")end function o.srv()return ak:GetServerTimeNow()end
function o.money()local lj=K:FindFirstChild("MoneyValue")if lj and type(lj.Value)=="number"then return lj.Value end
return bn()or 0 end function o.wishes()local sI=o.pen()local sJ=sI and sI:GetAttribute("Wishes")local lk,sK={},o.srv()
if type(sJ)~="string"then return lk end local Cr,sL=pcall(function()return o.HS:JSONDecode(sJ)end)if Cr and type(sL)=="table"then
for Cs,ll in pairs(sL)do if type(ll)=="number"and ll>sK then lk[Cs]=ll-sK end end end return lk end function o.call(...)
local sM=ag:FindFirstChild("Remotes")local sN=sM and sM:FindFirstChild("PetRequest")if not sN then return nil end
local sO=table.pack(...)local cE={}task.spawn(function()cE.ok,cE.v=pcall(function()return sN:InvokeServer(table.unpack(sO,1,sO.n))end)
cE.done=true end)local Ct=z()while not cE.done and z()-Ct<6 do task.wait(0.05)end if cE.done and cE.ok then return cE.v end
return nil end function o.want(Cu)return e.Pets[Cu]end function o.closeNaming(lm)local sQ=pcall(function()local sP=K:FindFirstChild("PlayerScripts")
local Cv=sP and sP:FindFirstChild("Naming",true)require(Cv).close()end)ah(0.5)if lm.Visible then pcall(function()local sR=lm:FindFirstChild("NameBox",true)if sR then sR:ReleaseFocus()end end)
lm.Visible=false sQ=false end return sQ end function o.skipNaming()o.namingUntil=z()+10 if o.namingOn then return end
o.namingOn=true task.spawn(function()while c.alive and z()<o.namingUntil do local sS=K:FindFirstChildOfClass("PlayerGui")
local sT=sS and sS:FindFirstChild("MainGui")local hp=sT and sT:FindFirstChild("PetNameGui")if hp and hp.Visible then
ah(0.4)if hp.Visible then o.namingShut=(o.namingShut or 0)+1 pcall(o.closeNaming,hp)break end end ah(0.25)end
o.namingOn=false end)end function o.buyTick()if not e.PetBuy then o.buyMsg="auto adopt is off"return end local ln,sU,hq=o.info(),o.pen(),o.data()
if not(ln and sU and hq)then o.buyMsg="pet data not loaded yet"return end o.tryAt=o.tryAt or{}local eR,lo=#(hq.pets or{}),tonumber(hq.maxOwned)or 60
local Cw,sV,eS=o.srv(),{},nil for K3,aZ in ipairs(sU:GetChildren())do sV[aZ.Name]=true local cF,hr=aZ:GetAttribute("Pet"),aZ:GetAttribute("Variant")or""
local lp=cF and o.want(cF)if lp and lp.b and ln.Pets[cF]and(not lp.g or hr=="Big")and y.wantMore(cF,hr,hq)and not aZ:GetAttribute("A_"..o.uid)
and(tonumber(aZ:GetAttribute("ExpiresAt"))or 0)>Cw+1 and z()>=(o.tryAt[aZ.Name]or 0)then local eT,sW=o.nice(cF,hr),ln.Pets[cF].price or 0
if eR>=lo then eS=("%s is in the pen, but you have %d/%d pets"):format(eT,eR,lo)o.tryAt[aZ.Name]=z()+15 elseif o.money()<sW then
eS=("%s is in the pen - need $%s"):format(eT,av(sW))o.tryAt[aZ.Name]=z()+5 else o.tryAt[aZ.Name]=z()+8 local bT=o.call("adopt",aZ.Name)
if type(bT)=="table"and bT.ok then eR=eR+1 o.buys=(o.buys or 0)+1 o.recent=o.recent or{}local Cx=type(bT.pet)=="table"and bT.pet or{}
table.insert(o.recent,{id=tostring(Cx.id or("?"..z())),name=cF,variant=hr,at=z()})if#o.recent>30 then table.remove(o.recent,1)end
D("ADOPTED "..eT)o.skipNaming()eS="adopted "..eT else local sX=type(bT)=="table"and tostring(bT.reason or"no reason given")or"no answer"
D(("adopt %s failed: %s"):format(eT,sX))eS="adopt failed: "..sX if type(bT)=="table"and bT.bagFull then o.tryAt[aZ.Name]=z()+60 end
end end end end for sY in pairs(o.tryAt)do if not sV[sY]then o.tryAt[sY]=nil end end o.buyMsg=eS or("watching the pen (%d/%d pets)"):format(eR,lo)
end function o.stacks()local sZ=o.pen()local Cy=sZ and sZ:GetAttribute("WishStacks")local Cz,s0=pcall(function()return o.HS:JSONDecode(Cy)end)
return(Cz and type(s0)=="table")and s0 or{}end function o.stackTick(CA,CB)local hs=o.info()local s1=(type(hs.Wish)=="table"and tonumber(hs.Wish.maxStacks))or 1
if s1<=1 then return end local CC=o.stacks()o.stackTry=o.stackTry or{}for K4,a0 in ipairs(o.order())do local s2=o.want(a0)
local ht=tonumber(CC[a0])or 1 if s2 and s2 .w and CA[a0]and ht<s1 and y.wantMore(a0,"",CB)and z()>=(o.stackTry[a0]or 0)then
local CD,hu=pcall(hs.wishPrice,a0,ht+1)hu=CD and tonumber(hu)or((hs.Pets[a0].price or 0)*2*3^ht)o.stackTry[a0]=z()+5
if hu<=o.money()*0.01 then local s3=o.call("wish",a0)if type(s3)=="table"and s3 .ok then o.wishN=o.wishN+1 D(("WISH x%d on %s ($%s)"):format(ht+1,o.nice(a0),av(hu)))
else o.stackTry[a0]=z()+60 end return end end end end function o.wishTick()if not e.PetWish then o.wishMsg="auto wish is off"return end
local hv=o.info()if not(hv and o.pen())then o.wishMsg="pet data not loaded yet"return end o.wishTry,o.wishWhy=o.wishTry or{},o.wishWhy or{}
local bU,lq,bV=o.wishes(),0,nil local CE=(type(hv.Wish)=="table"and hv.Wish.cashShare)or 2 local s4=o.data()for K5,aG in ipairs(o.order())do
local s5=o.want(aG)if s5 and s5 .w and y.wantMore(aG,"",s4)then lq=lq+1 if not bU[aG]and z()>=(o.wishTry[aG]or 0)then
local lr=tonumber(K:GetAttribute("PetWishCredits"))or 0 local ls=math.floor((hv.Pets[aG].price or 0)*CE)if lr<=0 and o.money()<ls then
o.wishTry[aG]=z()+10 bV=("need $%s to wish for %s"):format(av(ls),o.nice(aG))o.wishWhy[aG]=bV else o.wishTry[aG]=z()+3
local CG=lr>0 and"wishCredit"or"wish"local hw=o.call(CG,aG)if type(hw)=="table"and hw.ok then o.wishN,o.wishWhy[aG]=o.wishN+1,nil
D(("WISHED for %s (%s)"):format(o.nice(aG),lr>0 and"free wish"or("$"..av(ls))))else local lt=type(hw)=="table"and tostring(hw.reason or"no reason given")or"no answer"
if lt:lower():find("already",1,true)then o.wishTry[aG]=z()+2 else D(("wish %s failed: %s"):format(o.nice(aG),lt))bV="wish failed: "..lt end
end end end end end pcall(o.stackTick,bU,s4)if not bV then for K6,hx in ipairs(o.order())do local s6=o.want(hx)
if s6 and s6 .w and not bU[hx]and o.wishWhy[hx]then bV=o.wishWhy[hx]break end end end if not bV then local dq={}
for K7,eU in ipairs(o.order())do local s7=o.want(eU)local s8=tonumber(o.stacks()[eU])or 1 if s7 and s7 .w and bU[eU]then dq[#dq+1]=("%s%s %dm"):format(o.nice(eU),s8>1 and(" x"..s8)or"",math.ceil(bU[eU]/60))end
end local hy for K8,hz in ipairs(o.order())do local s9=o.want(hz)if s9 and s9 .w and bU[hz]and(not hy or bU[hz]<hy)then hy=bU[hz]end
end bV=lq==0 and"no pet has WISH ticked"or(#dq==0 and"running: none yet")or(#dq<=3 and("running: "..table.concat(dq,", ")))
or("%d running, the next one ends in %dm"):format(#dq,math.ceil((hy or 0)/60))end o.wishMsg=bV end A.switches,A.glazed,A.finished=0,0,0
A.done,A.doneN,A.later={},0,{}function A.teams()local lu=o.data()return(lu and lu.teams)or{},lu end function A.current(dr,s_)
dr=dr or o.data()if not dr then return""end local lv local ta={}for K9,CH in ipairs(dr.equipped or{})do ta[tostring(CH)]=true end
for K_,hA in ipairs(dr.teams or{})do local tb=hA.pets or{}local lw=#tb==#(dr.equipped or{})if lw then for La,CI in ipairs(tb)do if not ta[tostring(CI)]then lw=false break end end end
if lw then if s_==nil or hA.name==s_ then return hA.name end lv=lv or hA.name end end return lv or""end function A.equip(hB)
local CJ,CK=A.teams()local lx for CL,CM in ipairs(CJ)do if CM.name==hB then lx=CL break end end if not lx then A.msg="no saved team called "..tostring(hB)return false end
if A.current(CK,hB)==hB then return true end for Lb=1,4 do local td=o.call("teamEquip",lx)if type(td)=="table"and td.ok then
A.switches=A.switches+1 return true end task.wait(0.4)end return false end function A.left(CN)local te=CN:FindFirstChild("SquishyPlaceHolder")
local tf=te and te:FindFirstChild("TimerGui")local th=tf and tf:FindFirstChildWhichIsA("TextLabel",true)local ly=th and th.Text
if type(ly)~="string"or ly:find("-",1,true)then return nil end local lz,ti,tj=ly:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not lz then return nil end local tk=tj~=""and(tonumber(lz)*3600+tonumber(ti)*60+tonumber(tj))or(tonumber(lz)*60+tonumber(ti))
return tk>0 and tk or nil end function A.waxes()local eV={}local tl=c.plot and c.plot:FindFirstChild("WaxStations")
if not tl then return eV end local tm=o.srv()for Lc,bc in ipairs(tl:GetChildren())do local lA=tonumber(bc:GetAttribute("PourEnd"))
local tn=bc:GetAttribute("PourOwner")if bc:GetAttribute("HasSquishy")and bc:GetAttribute("PourId")and(tn==nil or tn==o.uid)then
local lB=A.left(bc)local to=lB and(tm+lB)or((lA and lA>tm)and lA or nil)if to then local tp,tq=bc:FindFirstChild("SquishyPlaceHolder"),"?"
if tp then for Ld,tr in ipairs(tp:GetChildren())do if tr:IsA("Model")then tq=tr.Name break end end end local CO=tostring(bc:GetAttribute("Helpers")or"")
local lC=0 for Le in CO:gmatch("%d+")do lC=lC+1 end eV[#eV+1]={st=bc,ends=to,sure=lB~=nil,id=bc:GetAttribute("PourId"),name=tq,helps=lC,
long=bc:GetAttribute("PourLong")==true}end end end table.sort(eV,function(CP,CQ)return CP.ends<CQ.ends end)return eV
end function A.glazeCount()local ts=ag:FindFirstChild("Remotes")local tt=ts and ts:FindFirstChild("EditStack")
if not tt then return nil end local CS,eW=pcall(function()return tt:InvokeServer("State",nil)end)if not(CS and type(eW)=="table"and type(eW.state)=="table")then return nil end
local lD,lE=0,{}for Lf,hC in ipairs(eW.state.entries or{})do if hC.glaze and hC.glaze~=""then lD=lD+1 lE[hC.glaze]=(lE[hC.glaze]or 0)+1 end
end return lD,lE,#(eW.state.entries or{}),eW.state.capacity end function A.finishedOne(hD,tu)A.finished=A.finished+1
task.wait(2)local lF,CT,tv,CU=A.glazeCount()if lF and tu and lF>tu then A.glazed=A.glazed+1 local lG={}for CV,CW in pairs(CT)do lG[#lG+1]=CV.." "..CW end
D(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(am(T(hD.name)),hD.st.Name,lF,table.concat(lG,", ")))
else D(("wax done on station %s: %s, no glaze%s"):format(hD.st.Name,am(T(hD.name)),tv and(" (stack "..tv.."/"..tostring(CU)..")")or""))
end end function A.tick()A.list=A.waxes()if A.editing and z()-(A.editingSince or z())>120 then A.editing=false end
if A.editing then A.msg="rebuilding teams..."return end if not e.Teams then A.want,A.msg="","auto teams is off"return end
local cG=o.srv()local aL=A.glazeFor if aL then local eX=aL.st local tw=eX.Parent and eX:GetAttribute("HasSquishy")and eX:GetAttribute("PourId")==aL.id
local tx=tw and A.left(eX)if tx then aL.ends=cG+tx end if not tw then A.glazeFor,A.afterUntil=nil,z()+1.5 if not A.done[aL.id or"?"]then
A.done[aL.id or"?"],A.doneN=true,A.doneN+1 if A.doneN>400 then A.done,A.doneN={[aL.id or"?"]=true},1 end local CX=aL.before
task.spawn(function()pcall(A.finishedOne,aL,CX)end)end elseif aL.ends-cG>e.GlazeLead*3+60 or cG>aL.ends+90 then
A.glazeFor,A.afterUntil=nil,z()+1.5 A.later[aL.id or"?"]=z()+120 D(("station %s is not finishing yet (%s left) - glaze team off again"):format(eX.Name,A.clock(aL.ends-cG)))
end end if e.TeamGlaze~=""and not A.glazeFor then local CY=A.speedRatio(e.TeamGlaze)for Lg,cH in ipairs(A.list)do
if cH.sure and(cH.ends-cG)*CY[cH.long and 2 or 1]<=e.GlazeLead and z()>=(A.later[cH.id or"?"]or 0)and not A.done[cH.id or"?"]then
A.glazeFor=cH task.spawn(function()cH.before=A.glazeCount()end)break end end end local aD,eY="",""local ds=e.SnapGlaze~=false and q.snapAt and(q.snapAt-cG)
if ds and ds<-8 then q.snapAt,ds=nil,nil end if e.TeamGlaze~=""and ds and ds<=20 then aD,eY=e.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(ds)))
elseif e.TeamGlaze~=""and(A.glazeFor or z()<(A.afterUntil or 0))then aD,eY=e.TeamGlaze,A.glazeFor and(" - station "..A.glazeFor.st.Name.." finishes soon")or""
elseif e.TeamWax~=""and(A.placing or A.aboutToPlace())then aD,eY=e.TeamWax," - placing a butter"elseif e.TeamFull~=""and A.allBusy()then
aD,eY=e.TeamFull," - every station is busy"else aD=e.TeamNormal end A.want=aD local eZ=A.current(nil,aD~=""and aD or nil)
A.cur=eZ if aD~=""and eZ~=aD and z()>=(A.nextTry or 0)then A.nextTry=z()+1.1 if A.equip(aD)then D("team: "..aD..eY)
else A.nextTry=z()+3 end end local lH=A.list[1]A.msg=("on: %s%s | next wax done %s"):format(eZ~=""and eZ or"(not a saved team)",(aD~=""and aD~=eZ)and(" -> "..aD)or"",
lH and("in "..A.clock(lH.ends-cG).." (st "..lH.st.Name..")")or"- none running")end function A.clock(bW)bW=math.max(0,math.floor(bW))
if bW>=3600 then return("%d:%02d:%02d"):format(math.floor(bW/3600),math.floor((bW%3600)/60),bW%60)end return("%d:%02d"):format(math.floor(bW/60),bW%60)
end function A.allBusy()local CZ,C0=gp()return C0>0 and CZ==0 end function A.aboutToPlace()if not c.running then return false end
local e0=ad()if not(e0 and aQ(e0))then return false end if(e.NoWax and not q.isLimited(e0)and not(type(e.WaxOk)=="table"and e.WaxOk[T(e0)]))or(q.isLimited(e0)and not q.limitedHere())then return false end
local C1=gp()return C1>0 end function A.mult(ty,C2,tz)return{(1+ty)*(1+tz),(1+ty+C2)*(1+tz)}end function A.speedNow()
local function lI(C3)return tonumber(K:GetAttribute(C3))or 0 end return A.mult(lI("PetWaxSpeed"),lI("PetLongWax"),lI("PetSocialWax"))
end function A.speedOf(C4)local C5,tA=A.teams()if not tA then return nil end for Lh,tB in ipairs(C5)do if tB.name==C4 then
local lJ={}for Li,C6 in ipairs(tB.pets or{})do for Lj,tC in ipairs(tA.pets or{})do if tostring(tC.id)==tostring(C6)then lJ[#lJ+1]=tC break end end
end local tD=y.caps()local tE,C7=y.stats(lJ)return A.mult(math.min(tE.waxSpeed or 0,tD.waxSpeed or 0.25),math.min(tE.longWax or 0,tD.longWax or 0.3),C7 .socialWax or 0)
end end return nil end function A.speedRatio(C8)local tF,lK=A.speedNow(),A.speedOf(C8)if not lK then return{1,1}end
return{tF[1]/lK[1],tF[2]/lK[2]}end function A.glazeSoon()return e.Teams and e.TeamGlaze~=""and(A.glazeFor~=nil or z()<(A.afterUntil or 0))
end y.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
y.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}y.buildMsg,y.fuseMsg,y.fused,y.builds="","",0,0
function y.needFor(C9)local lL=o.info()if lL and type(lL.fuseNeed)=="function"then local C_,lM=pcall(lL.fuseNeed,K,C9 or"")
if C_ and tonumber(lM)and tonumber(lM)>=2 then return tonumber(lM)end end if K:GetAttribute("FusePass")==true or K:GetAttribute("FusePass4")==true then return 3 end
if K:GetAttribute("FusePass5")==true then return 5 end return 7 end function y.need()return y.needFor("")end function y.unit(tG)
if tG=="Huge"then return y.needFor("")*y.needFor("Big")end if tG=="Big"then return y.needFor("")end return 1 end
function y.nextOf(tH)return(tH==""and"Big")or(tH=="Big"and"Huge")or nil end y.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}y.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function y.hcaps()local lN=o.info()return(lN and type(lN.HugeCaps)=="table")and lN.HugeCaps or y.HCAPS end function y.cosmic()local lO=o.info()return(lO and type(lO.CosmicCaps)=="table")and lO.CosmicCaps or{StarWhale=0.1}end
function y.slots()local tI=o.data()return tonumber(tI and tI.slots)or(3+(tonumber(K:GetAttribute("PetEquipBought"))or 0))
end function y.caps()local lP=o.info()return(lP and type(lP.Caps)=="table")and lP.Caps or y.CAPS end function y.value(tJ,cI)
local hE=o.info()local cJ=hE and hE.Pets[tJ]if not(cJ and type(cJ.boost)=="table")then return nil end local cK
if type(hE.boostValue)=="function"then local Da,Db=pcall(hE.boostValue,tJ,(cI~=""and cI)or nil)cK=Da and tonumber(Db)or nil
end if not cK then local e1=cJ.boost.value or 0 cK=e1 if cI=="Big"or cI=="Huge"then local tK=e1*(cI=="Huge"and 1.75 or 1.5)
cK=y.ROUND[cJ.boost.kind]and math.max(e1+(cI=="Huge"and 2 or 1),math.floor(tK+0.5))or tK if cI=="Huge"and y.ROUND[cJ.boost.kind]then cK=math.max(cK,math.max(e1+1,math.floor(e1*1.5+0.5))+1)end
end end return cJ.boost.kind,cK,cJ.boost.every end function y.stats(Dc)local cL,lQ,tL,e2={},{},{},{}local Dd=y.cosmic()
for Lk,dt in ipairs(Dc)do local aw,e3,tM=y.value(dt.name,dt.variant or"")if aw then if dt.variant=="Huge"then tL[y.CAPKEY[aw]or aw]=true end
if aw:sub(1,6)=="social"then lQ[aw]=math.max(lQ[aw]or 0,e3)elseif aw=="waxStir"or aw=="cashGift"then cL[aw]=(cL[aw]or 0)+e3*60/(tM or 60)
elseif aw=="luckyPull"then cL.luckyPull=(cL.luckyPull or 0)+e3/(tM or 10)else cL[aw]=(cL[aw]or 0)+e3 if Dd[dt.name]then e2[aw]=e2[aw]or{}e2[aw][dt.name]=(e2[aw][dt.name]or 0)+e3 end
end end end return cL,lQ,tL,e2 end function y.glazeGain(De,hF)local e4,lR,Ll={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local Df=e4[1]+e4[2]+e4[3]local Dg=tonumber(K:GetAttribute("GuildUpGlaze"))or 0 local du={}for hG=1,3 do du[hG]=e4[hG]+De*e4[hG]/Df+(hG==1 and Dg or 0)end
local lS={du[1]*(1-hF),du[2]*(1-hF)+du[1]*hF,du[3]+du[2]*hF}return lS[1]*(lR[1]-1)+lS[2]*(lR[2]-1)+lS[3]*(lR[3]-1)
end function y.score(hH,Dh)local Di,Dj,Dk=y.caps(),y.hcaps(),y.cosmic()local hI,hJ,Dl,tN=y.stats(Dh)local function lT(lU)return(Dl[lU]and Dj[lU])or Di[lU]or math.huge end
local function bw(hK)local lV,lW=hI[hK]or 0,lT(hK)local lX=math.min(lV,lW)if tN[hK]and lV>lW then local lY=0 for Dm,Dn in pairs(tN[hK])do lY=lY+math.min(Dn,Dk[Dm]or 0)end
lX=lX+math.min(lV-lW,lY)end return lX end local Do=(1+bw("income"))*(1+(hJ.socialIncome or 0))*(1+math.min(hI.cashGift or 0,lT("cashGiftPerMinute"))/60)
local Dp=1+bw("luck")+(hI.luckyPull or 0)+(hJ.socialLuck or 0)local tO=Dp*(1+bw("newFind"))*(1+bw("rollSpeed"))
local e5=math.log(Do)local Dq=math.max(tonumber(K:GetAttribute("WaxStations"))or 18,1)local lZ=(1+bw("waxSpeed")+bw("longWax"))*(1+(hJ.socialWax or 0))
+math.min(hI.waxStir or 0,lT("waxStirPerMinute"))/60/Dq local Dr=1-(1-bw("headStart"))*(1-(hJ.socialHeadStart or 0))
if hH=="farm"then return e5+0.7*math.log(tO)+(tonumber(e.FarmSpeed)or 0.1)*math.log(lZ)end if hH=="full"then return e5+0.4*math.log(lZ)+0.02*math.log(tO)end
if hH=="glaze"then return y.glazeGain(bw("glaze"),bw("glazeUp"))+0.001*e5 end if hH=="wax"then return-math.log(1-0.5*Dr)+0.001*e5+0.001*math.log(lZ)end
return e5 end function y.kinds(Ds)local tP,l0={},{}for Lm,e6 in ipairs(Ds)do local tQ=e6 .name.."|"..(e6 .variant or"")
local bX=tP[tQ]if not bX then bX={name=e6 .name,variant=e6 .variant or"",n=0,ids={}}tP[tQ]=bX l0[#l0+1]=bX end
bX.n=bX.n+1 bX.ids[#bX.ids+1]=e6 .id end return l0 end y.SIZE={[""]=0,Big=1,Huge=2}function y.sizeSum(Dt)local l1=0 for Ln,Du in ipairs(Dt)do l1=l1+(y.SIZE[Du.variant or""]or 0)end return l1 end
function y.bestKinds(tR,bx,Dv,tS,l2)local aE,bY={},{}local Dw=not l2 and e.HugeFirst~=false local function l3(Dx)
local tT,e7={},{}for Dy,l4 in ipairs(Dx)do tT[Dy]=bx[l4]e7[l4]=(e7[l4]or 0)+1 end local cM=y.score(tR,tT)if tS then for Dz,DA in pairs(e7)do cM=cM+1e-7*math.min(DA,tS[Dz]or 0)end end
if Dw then for DB,DC in pairs(e7)do cM=cM+3e-7*DC*(y.SIZE[bx[DB].variant]or 0)end end if l2 then for DD,DE in pairs(e7)do cM=cM-1e-8*DE*l2[bx[DD].variant]end end
return cM end for Lo=1,Dv do local e8,l5 for hL=1,#bx do if(bY[hL]or 0)<bx[hL].n then aE[#aE+1]=hL local tU=l3(aE)
aE[#aE]=nil if not l5 or tU>l5+1e-12 then e8,l5=hL,tU end end end if not e8 then break end bY[e8]=(bY[e8]or 0)+1
aE[#aE+1]=e8 if#bx>40 then task.wait()end end for Lp=1,6 do task.wait()local tV,tW=false,l3(aE)for l6=1,#aE do
for dv=1,#bx do local hM=aE[l6]if dv~=hM and(bY[dv]or 0)<bx[dv].n then aE[l6]=dv local tX=l3(aE)if tX>tW+1e-9 then bY[hM],bY[dv],tW,tV=bY[hM]-1,(bY[dv]or 0)+1,tX,true
else aE[l6]=hM end end end end if not tV then break end end local tY={}for DF,DG in ipairs(aE)do tY[DF]=bx[DG]end
return aE,y.score(tR,tY)end function y.best(DH,DI,DJ,hN)hN=hN or{}local l7=y.kinds(DI)local l8={}for tZ,DK in ipairs(l7)do for Lq,DL in ipairs(DK.ids)do if hN[tostring(DL)]then l8[tZ]=(l8[tZ]or 0)+1 end end end
local DM,DN=y.bestKinds(DH,l7,DJ,l8)local l9,l_={},{}for Lr,DO in ipairs(DM)do local t0,e9=l7[DO],nil for Ls,ma in ipairs(t0 .ids)do if hN[tostring(ma)]and not l9[ma]then e9=ma break end end
if not e9 then for Lt,t1 in ipairs(t0 .ids)do if not l9[t1]then e9=t1 break end end end l9[e9]=true l_[#l_+1]=tostring(e9)
end return l_,DN end function y.dream()local t2=o.info()if not(t2 and type(t2 .Pets)=="table")then return nil end
local mb=y.slots()local t3=y.needFor("").."|"..y.needFor("Big").."|"..mb.."|"..e.TeamNormal..e.TeamFull..e.TeamGlaze..e.TeamWax..tostring(e.DreamAllHuge).."|"..tostring(e.FarmSpeed)
if y.dreamSig==t3 and y.dreamT then return y.dreamT end if y.dreaming then return y.dreamT end y.dreaming=true
local DU=pcall(function()local hO={}for Lu,DP in ipairs(o.order())do for Lv,DQ in ipairs(e.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do hO[#hO+1]={name=DP,variant=DQ,n=mb,ids={}}end
end local e_,mc={},{}for Lw,hP in ipairs(y.ROLES)do if e[hP[1]]~=""then local DR,DS=y.bestKinds(hP[2],hO,mb,nil,{[""]=1,Big=y.unit("Big"),Huge=y.unit("Huge")})
local md,hQ={},{}for Lx,t4 in ipairs(DR)do md[t4]=(md[t4]or 0)+1 end for DT,me in pairs(md)do local bZ=hO[DT]
e_[bZ.name]=e_[bZ.name]or{[""]=0,Big=0,Huge=0}e_[bZ.name][bZ.variant]=math.max(e_[bZ.name][bZ.variant],me)hQ[#hQ+1]=(me>1 and(me.."x ")or"")..o.nice(bZ.name,bZ.variant)
end table.sort(hQ)mc[#mc+1]={role=hP[2],team=e[hP[1]],names=hQ,score=DS}end end y.dreamT,y.dreamTeams,y.dreamSig=e_,mc,t3
end)y.dreaming=false if not DU then y.dreamSig=nil end return y.dreamT end function y.owned(hR)local t5,mf={},{}
for Ly,DV in ipairs(hR and hR.arriving or{})do t5[tostring(DV)]=true end for Lz,b0 in ipairs(hR and hR.pets or{})do
if not t5[tostring(b0 .id)]then mf[#mf+1]={id=tostring(b0 .id),name=b0 .name,variant=b0 .variant or"",named=b0 .named or b0 .locked or(b0 .nickname and b0 .nickname~="")}
end end return mf end function y.have(t6,DW,DX)local bd={[""]=0,Big=0,Huge=0}local t7={}for LA,fa in ipairs(y.owned(DW))do
t7[fa.id]=true if fa.name==t6 and bd[fa.variant]then bd[fa.variant]=bd[fa.variant]+1 end end if DX then for LB,dw in ipairs(o.recent or{})do
if dw.name==t6 and not t7[dw.id]and z()-dw.at<20 and bd[dw.variant or""]then bd[dw.variant or""]=bd[dw.variant or""]+1 end
end end return bd,bd[""]+bd.Big*y.unit("Big")+bd.Huge*y.unit("Huge")end function y.goal(t8)local t9=e.Pets[t8]
if t9 and tonumber(t9 .f)==-1 then return nil,0 end local t_=y.dream()local fb=t_ and t_[t8]if not fb then return nil,0 end
return fb,fb[""]+fb.Big*y.unit("Big")+fb.Huge*y.unit("Huge")end function y.wantMore(mg,LC,ua)if not ua then return true end
local mh=e.Pets[mg]if mh and(tonumber(mh.f)==-1 or mh.s)then return true end local DY,DZ=y.goal(mg)if not DY then return true end
local LD,D0=y.have(mg,ua,true)return D0<DZ+y.need()end function y.status(fc,ub)if not ub then return nil end local uc=e.Pets[fc]
if uc and tonumber(uc.f)==-1 then return"KEEP: never fused"end local cN,ud=y.goal(fc)if not cN then return y.dream()and"in no best team: bought as ticked"or nil end
local mi,D1=y.have(fc,ub)local cO={}if cN.Huge>0 then cO[#cO+1]=("Huge %d/%d"):format(mi.Huge,cN.Huge)end if cN.Big>0 then cO[#cO+1]=("Big %d/%d"):format(mi.Big,cN.Big)end
if cN[""]>0 then cO[#cO+1]=("plain %d/%d"):format(mi[""],cN[""])end local D2=y.blocked and y.blocked[fc]and(" | "..y.blocked[fc])or""
return("%s | %d/%d copies%s"):format(table.concat(cO," "),math.min(D1,ud),ud,D2)end function y.wear(mj)local ml={}
for LE,D3 in ipairs(mj)do ml[tostring(D3)]=true end for LF=1,3 do local dx=o.data()if not dx then return false end
for LG,ue in ipairs(dx.equipped or{})do if not ml[tostring(ue)]then o.call("unequip",ue)task.wait(0.3)end end
dx=o.data()local uf={}for LH,D4 in ipairs(dx.equipped or{})do uf[tostring(D4)]=true end for LI,ug in ipairs(mj)do
if not uf[tostring(ug)]then o.call("equip",ug)task.wait(0.3)end end task.wait(0.4)dx=o.data()local mm,uh=0,true
for LJ,D5 in ipairs(dx.equipped or{})do mm=mm+1 if not ml[tostring(D5)]then uh=false end end if uh and mm==#mj then return true end
end return false end function y.saveTeam(ui,uj)if not y.wear(uj)then return false,"could not put the pets on"end
local D6=A.teams()local cP for D7,D8 in ipairs(D6)do if D8 .name==ui then cP=D7 break end end local dy if cP then
dy=o.call("teamSave",cP)else dy=o.call("teamNew")if type(dy)=="table"and dy.ok and dy.index then cP=dy.index task.wait(0.3)
o.call("teamRename",{index=cP,name=ui})end end task.wait(0.4)local mn=o.data()local uk=mn and mn.teams and cP and mn.teams[cP]
if not uk then return false,"the game did not save it"end local ul={}for LK,D9 in ipairs(uk.pets or{})do ul[tostring(D9)]=true end
for LL,D_ in ipairs(uj)do if not ul[tostring(D_)]then return false,"saved, but not with these pets"end end return true
end y.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function y.quiet()
if A.placing or A.glazeSoon()then return false end local Ea=o.srv()for LM,Eb in ipairs(A.list or{})do if Eb.ends-Ea<(e.GlazeLead or 45)+90 then return false end end
return true end function y.plan()local fd=o.data()if not fd then return{}end local um={}for LN,Ec in ipairs(fd.arriving or{})do um[tostring(Ec)]=true end
local fe={}for LO,hS in ipairs(fd.pets or{})do if not um[tostring(hS.id)]then fe[#fe+1]={id=tostring(hS.id),name=hS.name,variant=hS.variant or""}end
end local mo={}for LP,uo in ipairs(fe)do mo[uo.id]=uo end local up=tonumber(fd.slots)or 3 local mp,uq={},{}for LQ,hT in ipairs(y.ROLES)do
local ff=e[hT[1]]if ff~=""and not uq[ff]then uq[ff]=true local mq,dz,ur={},{},false for LR,us in ipairs(fd.teams or{})do
if us.name==ff then for LS,Ed in ipairs(us.pets or{})do local mr=mo[tostring(Ed)]if mr then mq[mr.id]=true dz[#dz+1]=mr else ur=true end
end end end local hU,ms=y.best(hT[2],fe,up,mq)local mt=y.score(hT[2],dz)local ut=#hU==#dz for LT,Ee in ipairs(hU)do if not mq[Ee]then ut=false end end
local mu={}for LU,Ef in ipairs(hU)do mu[#mu+1]=mo[tostring(Ef)]end local Eg=e.HugeFirst~=false and y.sizeSum(mu)>y.sizeSum(dz)and ms>=mt-1e-6
if not ut and(ur or#dz<math.min(up,#fe)or ms>mt+1e-4 or Eg)then mp[#mp+1]={team=ff,role=hT[2],ids=hU,gain=ms-mt}
end end end return mp end function y.rebuild(Eh)local uu=y.plan()if#uu==0 then y.buildMsg="teams are already the best your pets allow"return true end
if not y.quiet()then y.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end A.editing,A.editingSince=true,z()
local hV=true local El,Em=pcall(function()for LV,fg in ipairs(uu)do local Ei,Ej=y.saveTeam(fg.team,fg.ids)local uv=o.data()
local mv={}for LW,Ek in ipairs(fg.ids)do for LX,mw in ipairs(uv and uv.pets or{})do if tostring(mw.id)==Ek then mv[#mv+1]=o.nice(mw.name,mw.variant)end
end end if Ei then D(("TEAM %s rebuilt (%s): %s"):format(fg.team,Eh or"pets changed",table.concat(mv,", ")))else hV=false D(("TEAM %s: %s"):format(fg.team,tostring(Ej)))end
end end)A.editing,A.nextTry=false,0 if not El then hV=false D("TEAM BUILD ERR "..tostring(Em))end y.builds=y.builds+1
y.buildMsg=hV and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return hV end
function y.roleScores(uw)local b1={}for LY,ux in ipairs(uw)do b1[#b1+1]=ux.name..ux.variant end table.sort(b1)
b1=table.concat(b1,",")y.rsCache=y.rsCache or{}if y.rsCache[b1]then return y.rsCache[b1]end local En,Eo,mx=y.kinds(uw),y.slots(),{}
for LZ,my in ipairs(y.ROLES)do if e[my[1]]~=""then local L0,Ep=y.bestKinds(my[2],En,Eo)mx[my[2]]=Ep end end y.rsN=(y.rsN or 0)+1
if y.rsN>40 then y.rsCache,y.rsN={},0 end y.rsCache[b1]=mx return mx end function y.noLoss(uy,Eq,Er,Es)local uz,fh={},{}
for L1,Et in ipairs(Eq)do uz[Et]=true end for L2,uA in ipairs(uy)do if not uz[uA.id]then fh[#fh+1]=uA end end
fh[#fh+1]={id="new",name=Er,variant=Es}local Eu,uB=y.roleScores(uy),y.roleScores(fh)local uC=false for mz,uD in pairs(Eu)do
if(uB[mz]or-math.huge)<uD-1e-6 then return false,mz end if(uB[mz]or 0)>uD+1e-6 then uC=true end end return true,uC
end y.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function y.fuseTick()if not e.AutoFuse or A.editing then return end
local fi=o.data()if not fi then return end local uE=y.owned(fi)local hW,fj={},{}for L3,Ev in ipairs(fi.teams or{})do for L4,Ew in ipairs(Ev.pets or{})do hW[tostring(Ew)]=true end end
for L5,Ex in ipairs(fi.equipped or{})do fj[tostring(Ex)]=true end y.failUntil,y.blocked=y.failUntil or{},{}for L6,aM in ipairs(o.order())do
local hX=y.goal(aM)if hX then local mA=y.have(aM,fi)for L7,by in ipairs({"Big",""})do local dA,mB=y.nextOf(by),y.needFor(by)
local Ey=(by=="Big"and mA.Huge<hX.Huge)or(by==""and mA.Big<hX.Big+y.needFor("Big")*math.max(0,hX.Huge-mA.Huge))
local fk={}for L8,mC in ipairs(uE)do if mC.name==aM and mC.variant==by then fk[#fk+1]=mC end end if Ey and#fk>=mB and z()>=(y.failUntil[aM..by]or 0)then
table.sort(fk,function(hY,hZ)local uF=(fj[hY.id]and 4 or 0)+(hW[hY.id]and 2 or 0)+(hY.named and 1 or 0)local uG=(fj[hZ.id]and 4 or 0)+(hW[hZ.id]and 2 or 0)+(hZ.named and 1 or 0)
if uF~=uG then return uF<uG end return hY.id<hZ.id end)local cQ,mD,uH={},{},false for dB=1,mB do cQ[dB]=fk[dB].id
if fj[cQ[dB]]then mD[#mD+1]=cQ[dB]end if fj[cQ[dB]]or hW[cQ[dB]]then uH=true end end local Ez,uI=y.noLoss(uE,cQ,aM,dA)
if not Ez then y.blocked[aM]=("%s waits: it would weaken the %s team now"):format(dA,y.ROLENAME[uI]or tostring(uI))
elseif uH and not y.quiet()then y.blocked[aM]=dA.." fuse waits for a quiet moment"y.fuseMsg=("%s %s waits: a wax finishes soon"):format(dA,o.nice(aM))
return else A.editing,A.editingSince=true,z()for L9,EA in ipairs(mD)do o.call("unequip",EA)task.wait(0.3)end local h0=o.call("fuse",{ids=cQ})
A.editing,A.nextTry=false,0 if type(h0)=="table"and h0 .ok then y.fused=y.fused+1 y.dirtyAt=z()D(("FUSED %d %s -> %s"):format(mB,o.nice(aM,by),o.nice(aM,dA)))
y.fuseMsg=("fused a %s %s"):format(o.nice(aM,dA),os.date("%H:%M"))else y.failUntil[aM..by]=z()+120 D(("fuse %s failed: %s"):format(o.nice(aM,by),type(h0)=="table"and tostring(h0 .reason or"no reason given")or"no answer"))
end return end end end end end end function y.tick()pcall(y.fuseTick)if not e.AutoBuild or not e.Teams then return end
local uJ=o.data()if not uJ then return end local cR={}for L_,EB in ipairs(uJ.pets or{})do cR[#cR+1]=tostring(EB.id)end
table.sort(cR)cR=table.concat(cR,",")if cR~=y.sig then y.sig,y.dirtyAt=cR,z()end local EC=(y.dirtyAt and z()-y.dirtyAt>8)or z()-(y.lastBuild or 0)>900
if EC and not A.editing then local ED=y.rebuild(y.dirtyAt and"pets changed"or"check")if ED then y.dirtyAt,y.lastBuild=nil,z()end
end end d.bb,d.fx,d.post,d.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}d.watch=setmetatable({},{__mode="k"})
d.mem,d.memPeak,d.fps=0,0,0 function d.isFx(cS)return cS:IsA("ParticleEmitter")or cS:IsA("Trail")or cS:IsA("Beam")or cS:IsA("Fire")or cS:IsA("Smoke")
or cS:IsA("Sparkles")or cS:IsA("Light")end function d.muteOne(bz)if not e.Lite or not bz.Parent then return end
local h1=(bz:IsA("BillboardGui")and d.bb)or(d.isFx(bz)and d.fx)or nil if not h1 or h1[bz]~=nil then return end
if h1==d.fx and d.gameLow and not bz:IsA("Beam")then return end h1[bz]=bz.Enabled if bz.Enabled then bz.Enabled=false end
end function d.sweep()if d.sweeping then return end d.sweeping=true pcall(d.sweepRun)d.sweeping=false end function d.sweepRun()
local mE={}for Ma,EE in ipairs({d.bb,d.fx})do for EF in pairs(EE)do mE[#mE+1]=EF end end local uK=os.clock()for EG,fl in ipairs(mE)do
if e.Lite and fl.Parent and fl.Enabled then local EH=d.bb[fl]~=nil and d.bb or d.fx EH[fl]=true fl.Enabled=false
end if EG%200==0 and os.clock()-uK>0.002 then task.wait()uK=os.clock()end end end function d.lite(uL)e.Lite=uL
if uL then task.spawn(function()for EI,EJ in ipairs(ak:GetDescendants())do if not e.Lite then return end pcall(d.muteOne,EJ)
if EI%600==0 then task.wait()end end end)if not d.addConn then d.queue,d.muteI={},1 d.addConn=W(ak.DescendantAdded:Connect(function(mF)
if e.Lite and(mF:IsA("BillboardGui")or d.isFx(mF))then d.queue[#d.queue+1]=mF end end))end local mG=game:GetService("Lighting")
for Mb,fm in ipairs(mG:GetChildren())do if fm:IsA("PostEffect")and fm.Enabled and d.post[fm]==nil then d.post[fm]=true fm.Enabled=false end
end pcall(function()d.oldShadows=d.oldShadows==nil and mG.GlobalShadows or d.oldShadows mG.GlobalShadows=false end)
pcall(function()d.oldDeco=d.oldDeco==nil and ak.Terrain.Decoration or d.oldDeco ak.Terrain.Decoration=false end)
task.spawn(d.extras,true)else d.extras(false)for Mc,EK in pairs(d.watch)do pcall(function()EK:Disconnect()end)end
for uM,EL in pairs(d.bb)do pcall(function()if uM.Parent then uM.Enabled=EL end end)end for uN,EM in pairs(d.fx)do pcall(function()if uN.Parent then uN.Enabled=EM end end)end
for uO in pairs(d.post)do pcall(function()if uO.Parent then uO.Enabled=true end end)end d.bb,d.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
d.watch,d.post,d.queue,d.muteI=setmetatable({},{__mode="k"}),{},{},1 local EN=game:GetService("Lighting")if d.oldShadows~=nil then pcall(function()EN.GlobalShadows=d.oldShadows end)d.oldShadows=nil end
if d.oldDeco~=nil then pcall(function()ak.Terrain.Decoration=d.oldDeco end)d.oldDeco=nil end end end function d.fxPatch(uP)
local EO,mH=pcall(function()return require(ag:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not EO or type(mH)~="table"then return end if uP and not d.ceOld then d.ceOld={}for Md,uQ in ipairs({"Fireworks","Confetti"})do
local h2=mH[uQ]if type(h2)=="table"and type(h2 .Play)=="function"then d.ceOld[uQ]=h2 .Play pcall(function()h2 .Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not uP and d.ceOld then for EP,EQ in pairs(d.ceOld)do pcall(function()mH[EP].Play=EQ end)end d.ceOld=nil
end end function d.topsFind()if d.tc then return d.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local mI,h3 for Me,fn in ipairs(getgc(false))do if type(fn)=="function"and(type(islclosure)~="function"or islclosure(fn))then
local ER,uR,uS=pcall(debug.info,fn,"sn")if ER and type(uR)=="string"and uR:find("ToppingCullHandler",1,true)then
if uS=="poll"then mI=fn elseif uS=="retarget"then h3=fn end end end end if not(mI and h3)then return nil end local ES,h4=pcall(debug.getupvalues,h3)
local uT=ES and type(h4)=="table"and h4[3]if type(uT)~="function"or debug.info(uT,"n")~="targetFor"or(h4[1]~=nil and type(h4[1])~="number")then return nil end
d.tc={poll=mI,re=h3}return d.tc end function d.tops(uU)local aS=d.topsFind()if not aS then return false end if uU and not aS.old then
local ET,EU=pcall(hookfunction,aS.poll,function()end)if not ET then return false end aS.old=EU pcall(debug.setupvalue,aS.re,1,-1000)
pcall(aS.re)elseif not uU and aS.old then local EW=type(restorefunction)=="function"and pcall(restorefunction,aS.poll)
if not EW then pcall(hookfunction,aS.poll,aS.old)end aS.old=nil pcall(aS.poll)end return true end d.lit,d.boardsOff={},{}
function d.lights(EX)local uV=ak:FindFirstChild("Plots")local uW=os.clock()if EX then for Mf,EY in ipairs(uV and uV:GetChildren()or{})do
local uX=EY:FindFirstChild("SkinProps")local uY=uX and uX:FindFirstChild("FairyLights")for Mg,uZ in ipairs(uY and uY:GetChildren()or{})do
for Mh,fo in ipairs(uZ:GetChildren())do if fo:IsA("BasePart")and(fo.Name=="Bulb"or fo.Name=="Wire")then d.lit[fo]=uZ fo.Parent=nil end
end if os.clock()-uW>0.002 then task.wait()uW=os.clock()end end end for Mi,EZ in ipairs({"Leaderboards","ClanBoard"})do
local mJ=ak:FindFirstChild(EZ)if mJ then d.boardsOff[mJ]=true mJ.Parent=nil end end else for E0,u0 in pairs(d.lit)do pcall(function()if u0 .Parent then E0 .Parent=u0 end end)end
for u1 in pairs(d.boardsOff)do pcall(function()if not u1 .Parent then u1 .Parent=ak end end)end d.lit,d.boardsOff={},{}
end end d.reel={}function d.rollFx(E1)if E1 then local u2=ag:FindFirstChild("Remotes")if not u2 or type(getconnections)~="function"then return end
for Mj,E2 in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local u3=u2:FindFirstChild(E2)local u4,u5=false,nil
if u3 then u4,u5=pcall(getconnections,u3 .OnClientEvent)end for Mk,h5 in ipairs(u4 and u5 or{})do local mK=""
pcall(function()mK=debug.info(h5 .Function,"s")end)if type(mK)=="string"and mK:find("SquishyHandler",1,true)and not d.reel[h5]then
if pcall(function()h5:Disable()end)then d.reel[h5]=true end end end end else for E3 in pairs(d.reel)do pcall(function()E3:Enable()end)end
d.reel={}end end d.quiet={}function d.quietPlots(E4)if not E4 then for Ml,E5 in pairs(d.quiet)do pcall(function()E5:Enable()end)end
d.quiet={}return end if type(getconnections)~="function"then return end local function mL(E6,E7)local E8,E9=pcall(getconnections,E6)
for Mm,h6 in ipairs(E8 and E9 or{})do local mM=""pcall(function()mM=debug.info(h6 .Function,"s")end)local mN=h6 .Function
if mN and type(mM)=="string"and mM:find(E7,1,true)and not d.quiet[mN]then if pcall(function()h6:Disable()end)then d.quiet[mN]=h6 end
end end end local u6=ak:FindFirstChild("Plots")for Mn,h7 in ipairs(u6 and u6:GetChildren()or{})do if h7~=c.plot then
mL(h7:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local u7,u8=h7:FindFirstChild("WaxStations"),h7:FindFirstChild("SquishyStack")
if u7 then mL(u7 .DescendantAdded,"LocalToppingsHandler")end if u8 then mL(u8 .ChildAdded,"LocalToppingsHandler")end
end end end function d.litPrune()for u9,E_ in pairs(d.lit)do if not E_:IsDescendantOf(game)then d.lit[u9]=nil pcall(function()u9:Destroy()end)end
end end function d.passText()local ax=function(Fa)return K:GetAttribute(Fa)end local mO={}local function b2(Fb,Fc)mO[#mO+1]=(Fb and"[x] "or"[  ] ")..Fc end
b2(ax("VIP")==true,"VIP: money x1.5, offline +50%")b2(ax("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(ax("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local Fd=ax("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(ax("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
b2(ax("FastWax")==true or ax("SuperFastWax")==true,Fd.." (the farm times by the game's own timers)")local u_=(ax("FusePass")==true and"Fuse Pass")or(ax("FusePass4")==true and"Fuse Pass 4")or(ax("FusePass5")==true and"Fuse Pass 5")or nil
b2(u_~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(u_ or"Fuse pass",y.needFor(""),y.needFor("Big")))local h8=o.data()
local Fe=tonumber(h8 and h8 .maxOwned)or 60 b2(ax("PetInventory50")==true or ax("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(h8 and#(h8 .pets or{})or 0,Fe,(ax("PetInventory50")==true and ax("PetInventory100")==true)and" (both bag passes)"or""))
local va=tonumber(ax("PetEquipBought"))or 0 b2(va>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(y.slots(),va))
local vb=tonumber(ax("PetWishCredits"))or 0 if vb>0 then b2(true,("%d free wishes: used before cash"):format(vb))end
local vc=tonumber(ax("FinishAllCredits"))or 0 if vc>0 then b2(true,("%d finish-all credits (yours to use)"):format(vc))end
return table.concat(mO,"\n")end function d.extras(h9)pcall(d.quietPlots,h9 and c.plot~=nil)pcall(d.fxPatch,h9)
pcall(d.tops,h9)pcall(d.lights,h9)end d.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function d.hideHud(vd)e.HideHud=vd local mP=K:FindFirstChildOfClass("PlayerGui")if not mP then return end if vd then
for Mo,fp in ipairs(mP:GetChildren())do if fp:IsA("ScreenGui")and not d.MINE[fp.Name]and fp.Enabled then d.hud[fp]=true fp.Enabled=false end
end if not d.hudConn then d.hudConn=W(mP.ChildAdded:Connect(function(fq)if e.HideHud and fq:IsA("ScreenGui")and not d.MINE[fq.Name]then
task.defer(function()if e.HideHud and fq.Enabled then d.hud[fq]=true fq.Enabled=false end end)end end))end else
for ve in pairs(d.hud)do pcall(function()if ve.Parent then ve.Enabled=true end end)end d.hud={}end end d.CAPS={0,30,15,10}
function d.cap(mQ)e.FpsCap=mQ local vf=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not vf then return false end return pcall(vf,mQ==0 and 60 or mQ)end d.unseen=setmetatable({},{__mode="k"})
function d.hideOne(ap)if ap:IsA("BasePart")or ap:IsA("Decal")or ap:IsA("Texture")then if ap.Transparency<1 then d.unseen[ap]=ap.Transparency ap.Transparency=1 end
elseif ap:IsA("BillboardGui")or ap:IsA("SurfaceGui")or ap:IsA("ParticleEmitter")or ap:IsA("Beam")or ap:IsA("Trail")or ap:IsA("Light")or ap:IsA("Fire")or ap:IsA("Smoke")or ap:IsA("Sparkles")then
if ap.Enabled then d.unseen[ap]=true ap.Enabled=false end end end function d.notMine(Ff)return e.HideMine or(c.plot and not Ff:IsDescendantOf(c.plot))end
d.hideQ,d.hideI={},1 d.dropQ,d.dropI,d.dropped,d.dropSeen={},1,0,setmetatable({},{__mode="k"})function d.dropIt(h_)
local mR=h_.Parent local mS=mR and mR.Name=="SquishyStack"and mR.Parent if mS and mS~=c.plot and c.plot and mS.Parent==c.plot.Parent and not d.dropSeen[h_]then
d.dropSeen[h_]=true d.dropQ[#d.dropQ+1]={h_,z()+3}end end function d.dropScan()local vg=c.plot and c.plot.Parent
if not(e.HideBases and vg)then return end for Mp,vh in ipairs(vg:GetChildren())do local vi=vh~=c.plot and vh:FindFirstChild("SquishyStack")
for Mq,Fg in ipairs(vi and vi:GetChildren()or{})do d.dropIt(Fg)end end end function d.dropStep(Fh)local mT=d.dropQ
while d.dropI<=#mT and os.clock()-Fh<0.003 do local mU=mT[d.dropI]if mU[2]>z()then break end d.dropI=d.dropI+1
if e.HideBases and mU[1].Parent then pcall(function()mU[1]:Destroy()end)d.dropped=d.dropped+1 end end if d.dropI>#mT then d.dropQ,d.dropI={},1 end
end function d.hideStep()local mV=os.clock()local fr=d.queue if e.Lite and fr and#fr>0 then d.muteI=d.muteI or 1
while d.muteI<=#fr and os.clock()-mV<0.0015 do pcall(d.muteOne,fr[d.muteI])d.muteI=d.muteI+1 end if d.muteI>#fr then d.queue,d.muteI={},1 end
end if d.dropI<=#d.dropQ then pcall(d.dropStep,mV)end local ia=d.hideQ if d.hideI>#ia then return end while d.hideI<=#ia and os.clock()-mV<0.004 do
local mW=ia[d.hideI]d.hideI=d.hideI+1 if e.HideBases and mW.Parent and d.notMine(mW)then pcall(d.hideOne,mW)end
end if d.hideI>#ia then d.hideQ,d.hideI={},1 end end d.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function d.basesMode()return e.HideBases and(e.HideMine and 2 or 1)or 0 end function d.setBases(vj)if e.HideBases then d.bases(false)end
e.HideMine=vj==2 if vj>0 then d.bases(true)end end function d.bases(vk)e.HideBases=vk local mX=ak:FindFirstChild("Plots")
if not mX then return end if vk then task.spawn(function()local mY=0 for Mr,ib in ipairs(mX:GetChildren())do local vl=ib~=c.plot and c.plot and ib:FindFirstChild("SquishyStack")
for Ms,Fi in ipairs(vl and vl:GetChildren()or{})do d.dropIt(Fi)end if ib~=c.plot or e.HideMine then for Mt,Fj in ipairs(ib:GetDescendants())do
if not e.HideBases then return end pcall(d.hideOne,Fj)mY=mY+1 if mY%600==0 then task.wait()end end end end end)
if not d.basesConn then d.basesConn=W(mX.DescendantAdded:Connect(function(dC)if e.HideBases and d.notMine(dC)then
pcall(d.hideOne,dC)d.hideQ[#d.hideQ+1]=dC if dC.Parent and dC.Parent.Name=="SquishyStack"then d.dropIt(dC)end
end end))end else for mZ,vm in pairs(d.unseen)do pcall(function()if not mZ.Parent then return end if type(vm)=="number"then mZ.Transparency=vm else mZ.Enabled=true end
end)end d.unseen=setmetatable({},{__mode="k"})end end function d.blackOn(Fk)local m0=K:FindFirstChildOfClass("PlayerGui")
local be=m0 and m0:FindFirstChild("SABBlack")if not Fk then if be then be:Destroy()end return end if be then return end
be=Instance.new("ScreenGui")be.Name,be.ResetOnSpawn,be.IgnoreGuiInset,be.DisplayOrder="SABBlack",false,true,-1000
local dD=Instance.new("Frame")dD.Name,dD.Size,dD.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 dD.BackgroundColor3,dD.BackgroundTransparency=Color3 .new(0,0,0),0
dD.Parent=be be.Parent=m0 end function d.render(m1)e.NoRender=m1 pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not m1)end)
pcall(d.blackOn,m1 and e.RenderBlack~=false)end d.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
d.calmed,d.calmedF={},setmetatable({},{__mode="k"})function d.calmScan()if not e.Calm or type(getconnections)~="function"then return 0 end
local Fl=game:GetService("RunService")local m2=0 for Mu,Fm in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local Fn,vn=pcall(function()return Fl[Fm]end)local vo,m3=false,nil if Fn and vn then vo,m3=pcall(getconnections,vn)end
if vo and type(m3)=="table"then for Mv,ic in ipairs(m3)do local m4=""pcall(function()local vp=getfenv(ic.Function).script m4=vp and vp:GetFullName()or""end)
if m4~=""then for Mw,Fo in ipairs(d.CALM)do if m4:find(Fo,1,true)then local m5=ic.Function if m5 and not d.calmedF[m5]and pcall(function()ic:Disable()end)then
d.calmedF[m5]=true d.calmed[#d.calmed+1]=ic m2=m2+1 end break end end end end end end if#d.calmed>200 then local m6={}for Fp=#d.calmed-49,#d.calmed do m6[#m6+1]=d.calmed[Fp]end d.calmed=m6
end return m2 end function d.walker()local Fq,m7=pcall(function()return require(K.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(Fq and type(m7)=="table"and type(m7 .walkTo)=="function")and m7 or nil end function d.walkers(Fr)local vq={}
local Fs,Ft=pcall(debug.getupvalues,Fr.destroy)for Mx,vr in ipairs(Fs and Ft or{})do if type(vr)=="table"then
for ie in pairs(vr)do if type(ie)=="table"and rawget(ie,"model")~=nil and rawget(ie,"position")~=nil then vq[ie]=true end end
end end return vq end function d.walkPatch(vs)local fs=d.walker()if not fs then return 0 end if vs and not d.wkOld then
local vt=fs.walkTo d.wkOld=vt fs.walkTo=function(ft,fu,Fu,m8)local Fv=fu~=nil and pcall(function()return fu.X+fu.Z end)
if not e.Calm or not Fv then return vt(ft,fu,Fu,m8)end ft.target,ft.onArrive=nil,nil pcall(function()ft:teleport(fu)ft:render(0)end)
if m8 then task.spawn(m8)end end elseif not vs then if d.wkOld then fs.walkTo,d.wkOld=d.wkOld,nil end return 0
end local m9=0 for aN in pairs(d.walkers(fs))do if aN.target and not aN.destroyed then local vu=aN.model and aN.model:FindFirstChild("Body")and aN.model.Body:FindFirstChild("PetBillboard")
local vv=vu and vu:FindFirstChild("TimerLabel",true)if vv and tostring(vv.Text):find("'s plot!",1,true)then pcall(function()aN:destroy()end)
pcall(function()aN.model:Destroy()end)else local Fw,vw=aN.target,aN.onArrive aN.target,aN.onArrive=nil,nil pcall(function()aN:teleport(Fw)aN:render(0)end)
if vw then task.spawn(vw)end end m9=m9+1 end end return m9 end function d.calm(vx)e.Calm=vx if vx then local Fx=d.calmScan()
local m_=0 pcall(function()m_=d.walkPatch(true)end)D(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(Fx,m_>0 and(", "..m_.." stuck pet walks cleared")or""))
else for My,Fy in ipairs(d.calmed)do pcall(function()Fy:Enable()end)end d.calmed,d.calmedF={},setmetatable({},{__mode="k"})
pcall(d.walkPatch,false)end end function d.restoreAll()pcall(d.unpin)pcall(d.calm,false)if e.HideBases then pcall(d.bases,false)end
if J.arPaused then pcall(J.resume,"script stopped")end pcall(d.lite,false)pcall(d.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(d.blackOn,false)if(e.FpsCap or 0)~=0 then pcall(d.cap,0)end end function d.rejoinSame(vy)if c.rejoining then return end
D("REJOIN this server ("..vy..")")pcall(gs)if c.autoload then pcall(en,c.autoload)end qS()local Fz=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,K)end)task.delay(25,function()if c.alive then eo(vy..", same server failed")end end)
return Fz end function d.tick()if e.Lite then task.spawn(d.sweep)end if e.HideBases and z()-(d.dropAt or 0)>5 then d.dropAt=z()pcall(d.dropScan)end
if e.Lite and z()-(d.extraAt or 0)>5 then d.extraAt=z()d.gameLow=K:GetAttribute("GraphicsLow")==true pcall(d.litPrune)
pcall(d.lights,true)pcall(d.fxPatch,true)if c.plot then pcall(d.quietPlots,true)end if not next(d.reel)then pcall(d.rollFx,true)end
if not(d.tc and d.tc.old)and z()-(d.topsTry or-100)>60 then d.topsTry=z()pcall(d.tops,true)end end local vz=e.Lite and c.plot and c.plot:FindFirstChild("WaxStations")
if vz then for Mz,FA in ipairs(vz:GetChildren())do local vA=FA:FindFirstChild("SquishyPlaceHolder")local cT=vA and vA:FindFirstChild("TimerGui")
if cT and cT:IsA("BillboardGui")then if d.bb[cT]==nil then pcall(d.muteOne,cT)elseif cT.Enabled then d.bb[cT]=true cT.Enabled=false end
end end end local FB,dE=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if FB and type(dE)=="number"then
d.mem=dE d.memPeak=math.max(d.memPeak,dE)if(e.MemLimit or 0)>0 and dE>e.MemLimit then d.over=(d.over or 0)+((dE>e.MemLimit+250)and 20 or 1)
if d.over>=20 and not c.busy then d.over=-600 d.rejoinSame(("memory %d MB > %d MB"):format(dE,e.MemLimit))end
elseif(d.over or 0)>0 then d.over=0 end end if z()-(d.noteAt or 0)>1800 then d.noteAt=z()D(("health: %d fps, %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
end end c.sellWords={"sell","trash","discard","dispose","bin"}local function na(ig)if type(ig)~="string"then return false end
ig=ig:lower()for MA,FC in ipairs(c.sellWords)do if ig:find(FC,1,true)then return true end end return false end
local function FD()local vB=ag:FindFirstChild("Remotes")local nb=vB and vB:FindFirstChild("SellSquishy")if not(nb and nb:IsA("RemoteEvent"))then return false end
if not pcall(function()nb:FireServer()end)then return false end return ao(function()return ad()==nil end,1.5)
end local function FE()if c.sellSpot and c.sellSpot.Parent then return c.sellSpot end if z()-c.sellSearchAt<20 then return nil end
c.sellSearchAt=z()local vC=aq()local vD=vC and vC.HumanoidRootPart.Position local fv,vE for MB,dF in ipairs((c.plot or ak):GetDescendants())do
if dF:IsA("ProximityPrompt")and(na(dF.ActionText)or na(dF.ObjectText)or na(dF.Name))then local vF=pP(dF)local nc=(vF and vD)and(vF-vD).Magnitude or 1e9
if nc<=400 and(not fv or nc<vE)then fv,vE=dF,nc end end end c.sellSpot=fv c.noSellSpot=(fv==nil)return fv end
local function vG()local ih=ad()if not ih then c.holding=false return false end if aQ(ih)then return false end
if q.isLimited(ih)then return false end local nd=am(T(ih))if FD()then c.sold,c.holding,c.sellFails=c.sold+1,false,0
c.carryBlind,c.attrStale=z()+2.5,0 D("SOLD "..nd)return true end local dG=FE()if dG then local vH=eb(dG)if vH then
cw(vH,dG)local vI=ad()if vI and not aQ(vI)then local FF,FG=eu(dG,function()return ad()==nil end,function()return dG.Enabled end)
if FF then c.sold,c.holding,c.sellFails=c.sold+1,false,0 D(("SOLD %s at %s via %s"):format(nd,gn(dG),FG))return true
end end end end c.sellFails=c.sellFails+1 D("could not sell "..nd.." ("..c.sellFails..")")return false end local FH={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function FI(dH)local ii=gn(dH):lower()for MC,FJ in ipairs(FH)do if ii:find(FJ,1,true)then return 0 end end
local bf,as=dH.Name:lower(),0 local function a1(FK,FL)return FK:find(FL,1,true)~=nil end if a1(bf,"collect")then as=as+60 end
if a1(bf,"cash")or a1(bf,"money")then as=as+45 end if a1(bf,"income")or a1(bf,"claim")then as=as+35 end if a1(bf,"coin")or a1(bf,"earn")or a1(bf,"green")then as=as+20 end
if bf=="pad"or bf=="touch"then as=as+25 end if as==0 and(a1(ii,"collect")or a1(ii,"cash")or a1(ii,"money"))then as=25 end
if as==0 then return 0 end local fw=dH.Color if fw.G>0.5 and fw.G>fw.R*1.4 and fw.G>fw.B*1.4 then as=as+15 end
if math.min(dH.Size.X,dH.Size.Y,dH.Size.Z)<2 then as=as+5 end return as end local function FM()if c.padPart and c.padPart.Parent then return c.padPart end
if not c.plot or z()-c.padSearchAt<20 then return nil end c.padSearchAt=z()local ij,fy,ne={},nil,29 for MD,ik in ipairs(c.plot:GetDescendants())do
if ik:IsA("BasePart")then local il=FI(ik)if il>0 then ij[#ij+1]={s=il,p=ik}if il>ne then fy,ne=ik,il end end end
end table.sort(ij,function(FN,FO)return FN.s>FO.s end)c.padCands,c.padPart=ij,fy if fy then D("collect pad: "..gn(fy).." (score "..ne..")")end
return fy end local nf="SAB_pad_v1.txt"local function FP(FQ)if type(writefile)=="function"then pcall(writefile,nf,table.concat({FQ:GetComponents()},","))end
end local function FR()if type(isfile)~="function"or type(readfile)~="function"then return nil end local FS,vJ=pcall(function()if isfile(nf)then return readfile(nf)end end)
if not FS or type(vJ)~="string"then return nil end local im={}for FV in vJ:gmatch("[^,]+")do im[#im+1]=tonumber(FV)end
if#im==12 then return CFrame.new(unpack(im))end end local function FW(ng,io,FX)local FY=dh(ng)local nh=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
local a2=(nh and nh:IsA("BasePart"))and(nh.Position-io)or Vector3 .new(1,0,0)a2=Vector3 .new(a2 .X,0,a2 .Z)if a2 .Magnitude<0.05 then a2=Vector3 .new(1,0,0)end
a2=a2 .Unit for FZ=0,7 do local ip=FZ*math.pi/4 local F0=Vector3 .new(a2 .X*math.cos(ip)-a2 .Z*math.sin(ip),0,a2 .X*math.sin(ip)+a2 .Z*math.cos(ip))
local iq=io+F0*(FX+5)local ni=g2(iq.X,io.Y,iq.Z)if ni and math.abs(ni.Y-io.Y)<8 then aF(ng,Vector3 .new(iq.X,ni.Y+FY,iq.Z))
if kA(ng,0.7)then return true end end end return false end local function F1()c.lastCollect=z()local fz=aq()if not fz then return end
local vK,F2=fz.HumanoidRootPart,dh(fz)local fA,vL,fB,nj=nil,4,nil,"?"local nk=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if c.manualPad and nk and nk:IsA("BasePart")then fA,nj=(nk.CFrame*c.manualPad).Position,"manual pad"else local bA=FM()
if bA then fA=Vector3 .new(bA.Position.X,bA.Position.Y+bA.Size.Y/2+F2,bA.Position.Z)vL,fB,nj=math.max(bA.Size.X,bA.Size.Z)/2,bA,bA.Name
end end if not fA then D("COLLECT: pad not found - stand on it and tap SET PAD")return end local nl=bn()aF(fz,fA)
if fB and type(firetouchinterest)=="function"then pcall(firetouchinterest,vK,fB,0)end ah(e.PadDwell)if fB and type(firetouchinterest)=="function"then pcall(firetouchinterest,vK,fB,1)end
ah(0.5)c.collected=c.collected+1 local nm=bn()D(("COLLECTED (%s) %s"):format(nj,(nl and nm and nm>nl)and("+$"..av(nm-nl))or"no cash change seen"))
FW(fz,fA,vL)end q.disc,q.need,q.best,q.waxing,q.order,q.placedAt=nil,{},{},{},{},{}q.discAt,q.modAt,q.sentAt,q.msg,q.nNeed,q.nWax,q.fails=-100,-100,-100,"",0,0,0
function q.on()return e.AutoIndex or(e.Best or 0)>0 or e.BestCrate end q.limNames={pecanpie=true,turkey=true}
function q.isLimited(vM)if type(vM)~="string"then return false end local nn=T(vM)if q.limNames[nn]or ae.rar[nn]=="Limited"then return true end
pcall(q.mods)for F3,vN in pairs(q.si or{})do if type(vN)=="table"and vN.rarity=="Limited"and T(F3)==nn then return true end
end return false end function q.limitedHere()local no=e.MainAccount return type(no)~="string"or no==""or no:lower()==K.Name:lower()
end function q.mods()if q.si and z()-q.modAt<120 then return true end local np=ag:FindFirstChild("Modules")if not np then return false end
local function ir(F4)local vO=np:FindFirstChild(F4)if not vO then return nil end local F5,vP=pcall(require,vO)
return(F5 and type(vP)=="table")and vP or nil end q.si,q.arm,q.ci=ir("SquishyInfo"),ir("AutoRollRules"),ir("CrateInfo")
q.modAt=z()pcall(function()for ME,nq in ipairs(np:GetChildren())do if nq:IsA("ModuleScript")and nq.Name:match("^%u%a+Config$")then
local is=ir(nq.Name)for MF,nr in ipairs({"freeButter","paidButter"})do if is and type(is[nr])=="string"and is[nr]~=""then q.limNames[T(is[nr])]=true end
end end end end)if not q.si then return false end local ns={}if q.arm and type(q.arm.tierOf)=="table"then for nt in pairs(q.arm.tierOf)do
local it=q.si[nt]if type(it)=="table"and it.rarity~="Limited"and not it.incomeType and not it.hiddenAfter then ns[T(nt)]=nt end
end end q.roll=ns local iu={}for F6,F7 in pairs(ns)do local fC=q.si[F7]if type(fC)=="table"and type(fC.income)=="number"and not fC.incomeType then
iu[#iu+1]={k=F6,inc=fC.income,pr=tonumber(fC.price)or 0}end end table.sort(iu,function(nu,nv)if nu.inc~=nv.inc then return nu.inc>nv.inc end return nu.pr>nv.pr end)
q.order=iu local iv,nw,nx local F8=(q.ci and type(q.ci.crates)=="table")and q.ci.crates or{}for F9,ny in pairs(F8)do
local nz=type(ny)=="table"and tonumber(ny.price)if nz and(not nw or nz>nw)then iv,nw,nx=F9,nz,ny.title end end
q.bestCrate,q.bestCrateName=iv and N.key(iv),iv q.bestCrateTitle=nx and N.key(nx)or nil return true end function q.rank(F_)
local Ga,Gb=pcall(function()return q.arm.rankOf(F_)end)return(Ga and tonumber(Gb))or 0 end function q.loadDisc(vQ)
if type(vQ)~="table"then return end local vR={}for Gc,Gd in pairs(vQ)do if Gd then vR[T(tostring(Gc))]=true end end
q.disc,q.discAt=vR,z()end function q.fetch()q.discAt=z()local vS=ag:FindFirstChild("Remotes")local vT=vS and vS:FindFirstChild("GetSquishiesDiscovered")
if not vT then return end local Ge,Gf=pcall(function()return vT:InvokeServer()end)if Ge then q.loadDisc(Gf)end
end function q.scanWax()local nA={}local vU=c.plot and c.plot:FindFirstChild("WaxStations")if vU then for MG,vV in ipairs(vU:GetChildren())do
local vW=vV:FindFirstChild("SquishyPlaceHolder")if vW and vV:GetAttribute("HasSquishy")then for MH,vX in ipairs(vW:GetChildren())do if vX:IsA("Model")then nA[T(vX.Name)]=true end end
end end end for vY,Gg in pairs(q.placedAt)do if z()-Gg<20 then nA[vY]=true else q.placedAt[vY]=nil end end q.waxing=nA
end function q.compute()local vZ,nB,nC={},0,0 if q.disc then for nD in pairs(q.roll or{})do if not q.disc[nD]then
if q.waxing[nD]then nC=nC+1 else vZ[nD],nB=true,nB+1 end end end end q.need,q.nNeed,q.nWax=vZ,nB,nC local v0,nE={},e.Best or 0
local nF=(nE==4)and q.stackMin or nil for Gh,v1 in ipairs(q.order)do if(nF and v1 .inc>nF)or(not nF and Gh<=(nE==4 and 1 or nE))then v0[v1 .k]=true end
end q.best=v0 end function q.readStack()q.stackAt=z()local v2=ag:FindFirstChild("Remotes")local v3=v2 and v2:FindFirstChild("EditStack")
if not v3 then return end local Gi,dI=pcall(function()return v3:InvokeServer("State",nil)end)if not(Gi and type(dI)=="table"and type(dI.state)=="table"and type(dI.state.entries)=="table")then return end
local iw for MI,v4 in ipairs(dI.state.entries)do local fD=type(v4)=="table"and q.si and q.si[tostring(v4 .name)]
if type(fD)=="table"and type(fD.income)=="number"and not fD.incomeType and(not iw or fD.income<iw)then iw=fD.income end
end q.stackMin=iw q.stackFull=#dI.state.entries>=(tonumber(dI.state.capacity)or 100)end function q.want(nG)if(e.Best or 0)>0 and(next(q.best)or(e.Best==4 and q.stackMin))then
if q.best[nG]then return true end elseif e.Targets[nG]then return true end return e.AutoIndex==true and q.need[nG]==true
end function q.any()return next(e.Targets)~=nil or((e.Best or 0)>0 and next(q.best)~=nil)or(e.AutoIndex and next(q.need)~=nil)
or e.Best==4 end function q.placed(Gj)local fE=T(Gj)q.placedAt[fE],q.waxing[fE]=z(),true if q.need[fE]then q.need[fE],q.nNeed,q.nWax=nil,math.max(0,q.nNeed-1),q.nWax+1
D(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(am(fE)))if q.on()then task.spawn(pcall,q.sync,true)end
end end function q.rulesNow()local dJ,fF={},{}for Gk,Gl in pairs(q.roll or{})do if q.want(Gk)then dJ[Gl]=true end end
local Gm=type(getgenv)=="function"and getgenv()or _G local Gn=e.Campfire and next(dJ)~=nil and Gm.SAB_CAMP_CRATES~=true and H.seat()~=nil
for v5,nH in pairs((not Gn and q.ci and type(q.ci.crates)=="table")and q.ci.crates or{})do if N.wanted(v5)or(type(nH)=="table"and type(nH.title)=="string"and N.wanted(nH.title))then fF[v5]=true end
end if not next(dJ)and not next(fF)then return nil end if q.arm and type(q.arm.encode)=="function"then local Go,v6=pcall(q.arm.encode,{rarities={},butters=dJ,crates=fF,index=false})
if Go and type(v6)=="string"then return v6 end end local function v7(Gp)local ix={}for Gq in pairs(Gp)do ix[#ix+1]=Gq end table.sort(ix)return table.concat(ix,",")end
local fG="adv:"if next(dJ)then fG=fG..";butters:"..v7(dJ)end if next(fF)then fG=fG..";crates:"..v7(fF)end return fG
end function q.canon(Gr)local iy={}for v8 in tostring(Gr or""):gmatch("[^;]+")do local nI,v9=v8:match("^(%a+):(.*)$")
if not nI then nI,v9="r",v8:gsub("^adv:","")end for Gs in v9:gmatch("[^,]+")do iy[#iy+1]=nI.."="..Gs end end table.sort(iy)
return table.concat(iy,"|")end function q.sync(Gt)if K:GetAttribute("AutoRoll")~=true then return end if z()<(q.pauseUntil or 0)then return end
local cU=q.rulesNow()if not cU or#cU>1900 then return end if q.canon(K:GetAttribute("AutoRollRules"))==q.canon(cU)then q.fails=0 return end
if not Gt and z()-q.sentAt<4 then return end local v_=ag:FindFirstChild("Remotes")local wa=v_ and v_:FindFirstChild("AutoRollAction")
if not wa then return end q.fails=q.fails+1 if q.fails>4 then q.fails,q.pauseUntil=0,z()+300 D("the game did not take the Auto Roll choices - trying again in 5 min")
return end q.sentAt=z()E.replaying=true pcall(function()wa:FireServer("Rules",cU)end)E.replaying=false e.ARrules=cU
local iz,iA=0,0 for MJ in(cU:match("butters:([^;]*)")or""):gmatch("[^,]+")do iz=iz+1 end for MK in(cU:match("crates:([^;]*)")or""):gmatch("[^,]+")do iA=iA+1 end
local wb=iz.."/"..iA if q.told~=wb then q.told=wb D(("auto roll now stops on %d butters and %d crates"):format(iz,iA))end
end function q.tick()if not q.mods()then q.msg="index: the game's butter list cannot be read"return end if z()-q.discAt>30 then q.fetch()end
q.scanWax()if e.Best==4 and z()-(q.stackAt or-100)>60 then q.readStack()end q.compute()if q.on()then q.sync(false)end
local aT={}if e.AutoIndex then aT[#aT+1]=not q.disc and"index: reading..."or(q.nNeed+q.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(q.nNeed,q.nWax))end if e.Best==4 then local fH=0 for ML in pairs(q.best)do fH=fH+1 end
aT[#aT+1]=fH==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(fH,fH==1 and""or"s")
elseif(e.Best or 0)>0 and q.order[1]then aT[#aT+1]="best: "..am(q.order[1].k)end if e.BestCrate and q.bestCrateName then aT[#aT+1]="crate: "..q.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if P.got>0 then aT[#aT+1]="shower: "..P.got end q.msg=#aT>0 and table.concat(aT," | ")or"index / best: off"end
q.heard={}q.feed={}function q.feedAdd(Gu)q.feed[#q.feed+1]=os.date("%H:%M ")..Gu if#q.feed>40 then table.remove(q.feed,1)end
end function q.admin(wc,az,iB)if wc~="Effect"then q.feedAdd(tostring(wc)..(az~=nil and(": "..tostring(az):sub(1,80))or""))
return end if az~="ShowerTaken"and az~="GoalPoint"then q.feedAdd(tostring(az))end if az=="Shower"then P.add(iB)return end
if az=="ShowerTaken"then P.gone(iB)return end if az=="ShowerClear"then P.drops={}return end if az=="WaxGlow"then
local nJ=type(iB)=="table"and tonumber(iB.SnapAt)if nJ then q.snapAt=nJ D(("ADMIN: every wax finishes in %ds%s"):format(math.floor(nJ-o.srv()),(e.SnapGlaze~=false and e.Teams and e.TeamGlaze~="")and" - glaze team on for it"or""))
end return end az=tostring(az)cs("Admin "..az)if az~="GoalPoint"and z()-(q.heard[az]or-100)>30 then q.heard[az]=z()
D("ADMIN: "..az)end end P.drops,P.tried,P.got,P.miss={},{},0,0 function P.add(nK)if type(nK)~="table"or type(nK.Pieces)~="table"then return end
for MM,a3 in pairs(nK.Pieces)do if type(a3)=="table"and a3 .Id~=nil and a3 .Position~=nil then P.drops[a3 .Id]={id=a3 .Id,butter=tostring(a3 .Butter or"?"),rar=tostring(a3 .Rarity or"?"),star=a3 .Star==true,
pos=a3 .Position,opens=tonumber(a3 .OpensAt)or 0,ends=tonumber(a3 .ExpiresAt)or 0}end end end function P.gone(fI)
if type(fI)~="table"or fI.Id==nil then return end P.drops[fI.Id]=nil if tonumber(fI.UserId)==o.uid then P.mine=fI.Id end
end function P.pick()local nL=o.srv()local nM,wd for we,cV in pairs(P.drops)do if nL>=cV.ends-0.3 then P.drops[we]=nil
elseif nL>=cV.opens-0.2 and(P.tried[we]or 0)<3 then local wf=(aQ(cV.butter)and 1e6 or 0)+(cV.star and 1e5 or 0)+q.rank(cV.rar)*100-(cV.ends-nL)
if not nM or wf>wd then nM,wd=cV,wf end end end return nM end function P.due()return e.Shower and c.running and next(P.drops)~=nil and not ad()and P.pick()~=nil
end function P.grab()local aU,nN=P.pick(),aq()if not(aU and nN)then return end P.tried[aU.id]=(P.tried[aU.id]or 0)+1
if d.hold then pcall(d.unpin,true)end aF(nN,aU.pos+Vector3 .new(0,dh(nN)+0.5,0))ao(function()return P.mine==aU.id or ad()~=nil or not P.drops[aU.id]end,1.5)
if P.mine==aU.id or ad()then P.got,P.drops[aU.id]=P.got+1,nil D(("GRABBED %s [%s]%s from the admin shower"):format(am(T(aU.butter)),aU.rar,aU.star and" (star)"or""))
elseif not P.drops[aU.id]then P.miss=P.miss+1 end end local fJ local function wg()if c.capHit then if e.AutoStart and z()-(c.capAt or 0)>300 then
c.capHit,c.placeFails=false,0 D("trying again after being stopped for 5 minutes")fJ(true,true)else return nil,c.capMsg,"bad"
end end if c.busy then return nil,c.busyText,"ok"end if not aq()then return nil,"waiting for character","wait"end
if not c.plot or not c.plot.Parent then c.plot,c.padPart,c.sellSpot=bI(),nil,nil if not c.plot then return nil,"own plot not found yet","wait"end
end if not q.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local nO,wh=gp()
local cW=ad()if cW then local b3=am(T(cW))if q.isLimited(cW)and not q.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(b3,e.MainAccount),"wait"
end if not aQ(cW)and not q.isLimited(cW)then local nP=(ab.gift and T(ab.gift)==T(cW)and z()-ab.giftAt<600)and"gift"or"not ticked"
if not e.SellJunk then return nil,("holding %s (%s) - selling is off"):format(b3,nP),"bad"end if c.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(b3,nP),"bad"end return"sell",("selling %s (%s)"):format(b3,nP),"warn"
end if e.NoWax and not(type(e.WaxOk)=="table"and e.WaxOk[T(cW)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(b3),"wait"end
if nO<1 then return nil,("holding %s - 0 free stations"):format(b3),"wait"end if A.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(b3),"wait"end
return"place",("waxing %s (%d free)"):format(b3,nO),"ok"end c.holding=false if e.Crates and not j.waiting and z()-(j.scanAt or 0)>1 and z()>(j.quietUntil or 0)then
j.scanAt=z()local nQ=c.plot:FindFirstChild("CrateStand")if nQ then for MN,fK in ipairs(nQ:GetDescendants())do
if fK:IsA("ProximityPrompt")and fK.Enabled and kR(fK)then local bB=fK.ObjectText if bB==""then bB=da(nQ,"TitleLabel")or""end
if bB~=""and N.wanted(bB)then local Gv=gl(bB):gsub("crate$","")local wi for wj in pairs(ae.members)do if gl(wj)==Gv then wi=wj end end
j.waiting,j.at,j.title,j.prompt=true,z(),bB,fK j.data={name=(bB:gsub("%s","")),rarity=wi,title=bB}D(bB.." found waiting on your stand")
end break end end end end local wk=N.wanted(j.data and j.data.name)or N.wanted(j.title)if e.Crates and(j.on or j.waiting)and wk then
local a4=j.title if z()<(j.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(a4),"bad"
end if j.on then if c.crateFails>=3 then j.ignoreUntil,c.crateFails=z()+120,0 D("could not press the "..a4 .." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(a4),"bad"end if z()-j.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(a4),"bad"
end if j.byYou and z()-j.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
a4,math.ceil(60-(z()-j.openedAt))),"idle"end return"cratesmart",("opening %s"):format(a4),"ok"end if j.at and z()-j.at>j.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(a4,math.floor(j.GIVEUP/60)),"bad"
end if j.summonFails>=3 then if z()-j.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(a4,
math.ceil(45-(z()-j.lastFail))),"bad"end j.summonFails,j.nearFails,j.prompt=0,0,nil D("trying the "..a4 .." again")
end if z()-j.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(a4),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(a4,(j.learned and j.learned.mode~="window")and" directly"or""),"ok"
end if(j.on or j.waiting)and not wk then local wl=j.title..tostring(j.rolledAt)if j.told~=wl then j.told=wl D(j.title.." is not ticked - leaving it to the game")
end end if j.rolled and not j.waiting and z()-j.rolledAt<6 and N.wanted(j.rolled)then return nil,j.rolled.." rolled - waiting for it to land","wait"
end if nO<1 then c.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(wh,wh),"wait"
end local nR=p3()if not nR then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local dK=cq()
if dK and rr(dK.name)then c.matchSince=nil if not e.Crates then return nil,("%s on the pad - crate opening is off"):format(dK.name),"idle"end
if z()-j.lastFail<8 then return nil,("%s on the pad - could not open it"):format(dK.name),"bad"end if not rK()then return nil,("%s rolled - waiting for it to land on the stand"):format(dK.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(dK.name),"ok"end local b4=ky()if b4 .state~="match"then
c.matchSince=nil if b4 .state=="skip"and not nR.Enabled then return nil,b4 .text.." (sold out)","idle"end return nil,b4 .text,b4 .level
end if not nR.Enabled then c.matchSince=nil return nil,"target on pad but Buy is off","wait"end local dL=z()if dL<c.noCashUntil then
local wm,Gw=cr()if wm then return nil,("cash short: have $%s, price ~$%s"):format(av(wm),av(Gw)),"bad"end return nil,(cr()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
av(bn()),math.ceil(c.noCashUntil-dL)),cr()and"bad"or"wait"end if dL-c.lastBuyAt<e.BuyGap then return nil,"cooldown after last buy","wait"end
do local wn,wo=cr()if wn then c.noCashUntil=dL+8 return nil,("cash short: have $%s, price %s - not buying"):format(av(wn),wo==math.huge and"unreadable"or("~$"..av(wo))),"bad"
end end c.matchSince=c.matchSince or dL local wp=dL-c.matchSince if wp<e.Confirm then return nil,("confirming %s (%.2fs)"):format(b4 .shown,wp),"ok"end
return"buy",("buying %s via %s"):format(b4 .shown,b4 .src),"ok"end d.DEPTH=11 function d.pinTick()local wq=d.hold
if not wq then return end local nS=K.Character local nT=nS and nS:FindFirstChild("HumanoidRootPart")if not nT then return end
nT.CFrame=wq nT.AssemblyLinearVelocity=Vector3 .new(0,0,0)for MO,iC in ipairs(nS:GetChildren())do if iC:IsA("BasePart")and iC.CanCollide then d.noclip[iC]=true iC.CanCollide=false end
end end d.noclip=setmetatable({},{__mode="k"})function d.pin(Gx,wr)d.hold=Gx if wr then d.surface=wr end end function d.unpin(Gy)
if not d.hold then return end d.hold=nil for ws in pairs(d.noclip)do pcall(function()if ws.Parent then ws.CanCollide=true end end)end
d.noclip=setmetatable({},{__mode="k"})local wt=aq()if wt and d.surface and not Gy then aF(wt,d.surface.Position,d.surface.Position+d.surface.LookVector)
ah(0.1)end end function d.home()local bC,wu=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder"),aq()
if not(bC and bC:IsA("BasePart")and wu)then return nil end local wv=pS()or bC.Position local iD=Vector3 .new(wv.X-bC.Position.X,0,wv.Z-bC.Position.Z)
iD=iD.Magnitude>0.1 and iD.Unit or Vector3 .new(0,0,1)local iE=bC.Position+iD*6 local ww=g2(iE.X,bC.Position.Y,iE.Z,{bC})
return CFrame.new(iE.X,(ww and ww.Y or bC.Position.Y)+dh(wu),iE.Z)end function d.ground(Gz,wx,GA)local nU,nV={K.Character},nil
for MP=1,12 do local nW=RaycastParams.new()nW.FilterType=Enum.RaycastFilterType.Exclude nW.FilterDescendantsInstances=nU
local iF=ak:Raycast(Vector3 .new(Gz,wx,GA),Vector3 .new(0,-2000,0),nW)if not iF then break end nV,wx=iF,iF.Position.Y-0.05
nU[#nU+1]=iF.Instance end return nV and nV.Position.Y end function d.parkHome()local nX=d.home()if not nX then return false end
local dM=nX.Position local GB=d.ground(dM.X,dM.Y+300,dM.Z)or(dM.Y-3)d.pin(CFrame.new(dM.X,GB-8,dM.Z),nX)return true
end d.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function d.ghostMode()return e.Ghost and 2 or(e.GhostHelps and 1 or 0)end
function d.setGhost(iG)e.Ghost,e.GhostHelps=iG==2,iG==1 if iG<2 then task.spawn(function()while c.busy do ah(0.1)end
if d.ghostMode()<2 and d.hold and not F.home then pcall(d.unpin)end end)end d.paintGhost()D("ghost: "..d.GHOST[iG][1]:sub(8):lower())
end function d.cycleGhost()d.setGhost((d.ghostMode()+1)%3)end function d.parkTick()if not(e.Ghost and c.running)or d.hold or c.busy then return end
local GC=aq()if not GC or H.seat()then return end d.parkHome()end H.n,H.fails,H.nextAt,H.msg,H.lost=0,0,0,"no campfire right now",0
function H.uid()local GD,GE=pcall(function()return K.UserId end)return GD and GE or 0 end function H.seat()local wy=ak:FindFirstChild("NightSeats")
if wy then for MQ,nY in ipairs(wy:GetChildren())do if nY.Name=="LogSeat"and nY:GetAttribute("Occupant")==H.uid()then return nY end
end end local wz=K.Character local wA=wz and wz:FindFirstChildOfClass("Humanoid")local nZ=wA and wA.SeatPart return(nZ and nZ.Name=="LogSeat")and nZ or nil
end function H.logs()local wB=ak:FindFirstChild("NightSeats")local n0,n1={},{}for MR,cX in ipairs(wB and wB:GetChildren()or{})do
local n2=cX.Name=="LogSeat"and cX:FindFirstChildOfClass("ProximityPrompt")if n2 then n0[#n0+1]=cX local n3=cX:GetAttribute("Occupant")
local GF=(n3~=nil and n3~=0 and n3~="")or(cX:IsA("Seat")and cX.Occupant~=nil)if not GF and n2 .Enabled then n1[#n1+1]={st=cX,p=n2}end
end end return n0,n1 end function H.due()if not(e.Campfire and c.running)or z()<H.nextAt then return false end
local GG=ak:FindFirstChild("NightSeats")if not GG then if H.wasOn then H.wasOn,H.fails,H.lost=false,0,0 end H.msg="no campfire now (weather events)"
return false end H.wasOn=true if H.seat()then H.sitAt=H.sitAt or z()H.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(K:GetAttribute("CampfireBoost")or"?"))
return false end if H.sitAt then H.lost,H.sitAt=H.lost+1,nil if H.lost>=4 then H.nextAt,H.msg=z()+600,"kept losing the seat - leaving the campfire for 10 min"
D(H.msg)return false end end return true end function H.sit()local GH,fL=ak:FindFirstChild("NightSeats"),aq()
if not GH or not fL then return end local iH,fM=H.logs()if#iH==0 then local GI=ak:FindFirstChild("NightCampfire")
local GJ,n4=pcall(function()return GI:GetPivot().Position end)if not GJ then H.nextAt,H.msg=z()+10,"the campfire is not loaded yet"return end
d.unpin(true)pcall(function()K:RequestStreamAroundAsync(n4,3)end)aF(fL,n4+Vector3 .new(0,3,9),n4)ao(function()iH,fM=H.logs()return#iH>0 end,6)
if#iH==0 then H.nextAt,H.msg=z()+15,"the campfire's logs did not load - trying again soon"return end end local wC=fL.HumanoidRootPart.Position
if#fM==0 then H.nextAt,H.msg=z()+10,"the campfire is full - waiting for a log"return end table.sort(fM,function(GK,GL)return(GK.st.Position-wC).Magnitude<(GL.st.Position-wC).Magnitude end)
local n5,GM=fM[1].st,fM[1].p d.unpin(true)local dN=n5:IsA("BasePart")and n5 .CFrame or CFrame.new(n5:GetPivot().Position)
aF(fL,dN.Position+dN.LookVector*2+Vector3 .new(0,2.5,0),dN.Position)ah(0.25)local GN=eu(GM,function()return H.seat()~=nil end)
if not GN then aF(fL,dN.Position+Vector3 .new(0,2,0),dN.Position+dN.LookVector)ao(function()return H.seat()~=nil end,1.5)
end if H.seat()then H.n,H.fails,H.sitAt=H.n+1,0,z()D(("SAT at the campfire (+%s%% cash)"):format(tostring(K:GetAttribute("CampfireBoost")or"?")))
else H.fails=H.fails+1 H.nextAt=z()+(H.fails>=3 and 60 or 5)H.msg="could not sit at the campfire"..(H.fails>=3 and" - trying again in a minute"or"")
if H.fails<=3 then D(H.msg)end end end J.msg,J.nextAt,J.at,J.pulls,J.claims,J.pullLeft,J.collectLeft,J.events="",0,0,0,0,0,0,{}
function J.refresh()J.at=z()local n6=ag:FindFirstChild("Remotes")if not n6 then return end local fN,n7,dO=0,0,{}
local wD,dP=pcall(function()return n6 .ClanRequest:InvokeServer("state")end)if wD and type(dP)=="table"and type(dP.data)=="table"then dP=dP.data end
local wE=wD and type(dP)=="table"and dP.tasks for MS,b5 in ipairs(wE and wE.list or{})do if not b5 .done and b5 .kind=="pull"then fN=math.max(fN,(b5 .goal or 0)-(b5 .progress or 0))end
if not b5 .done then dO[#dO+1]=("%s %d/%d"):format(tostring(b5 .text),b5 .progress or 0,b5 .goal or 0)end end
J.events={}for MT,dQ in ipairs(n6:GetChildren())do if dQ:IsA("RemoteFunction")and dQ.Name:match("^%u%a+Action$")and dQ.Name~="CrateAction"and dQ.Name~="AutoRollAction"then
local GO,fO=pcall(function()return dQ:InvokeServer("state")end)if GO and type(fO)=="table"and fO.live==true and type(fO.quests)=="table"then
J.events[#J.events+1]={r=dQ,st=fO}for MU,aV in ipairs(fO.quests)do if not aV.done and aV.kind=="pull"then fN=math.max(fN,(aV.goal or 0)-(aV.progress or 0))end
if not aV.done and aV.kind=="collect"then n7=math.max(n7,(aV.goal or 0)-(aV.progress or 0))end if not aV.done then dO[#dO+1]=("%s %d/%d"):format(tostring(aV.text),aV.progress or 0,aV.goal or 0)end
end end end end J.pullLeft,J.collectLeft=fN,n7 J.msg=#dO>0 and("open: "..table.concat(dO,", "))or"all quests done for today"
end function J.claim()for MV,fP in ipairs(J.events)do local wF=fP.r.Name:gsub("Action$","")for MW,dR in ipairs(fP.st.quests)do
if dR.done and not dR.claimed then local GP,wG=pcall(function()return fP.r:InvokeServer("claimQuest",dR.id)end)
if GP and not(type(wG)=="table"and wG.ok==false)then J.claims=J.claims+1 D(("CLAIMED %s quest: %s (+%s)"):format(wF,tostring(dR.text),tostring(dR.points or dR.treats or"?")))
end ah(0.4)end end if fP.st.bonusReady==true then local GQ=pcall(function()return fP.r:InvokeServer("claimBonus")end)
if GQ then D(("CLAIMED %s daily quest bonus"):format(wF))end ah(0.4)end end end function J.tick()if not(e.Quests and c.running)then
if J.arPaused then J.resume("quests switched off")end return end if z()-J.at<(J.pullLeft>0 and 20 or 90)then return end
J.refresh()pcall(J.claim)if J.pullLeft<=0 and J.arPaused then J.resume("lever quests done")end end function J.pullDue()
return e.Quests and c.running and J.pullLeft>0 and z()>=J.nextAt and not E.busy end function J.lever()local wH=c.plot and c.plot:FindFirstChild("Lever")
local n8=wH and wH:FindFirstChild("Wheel")return n8 and n8:FindFirstChildWhichIsA("ProximityPrompt"),n8 end function J.resume(GR)
J.arPaused=false if J.arWas then J.arWas=false e.AutoRoll=true task.spawn(E.apply,GR)end end function J.pull()
local fQ,n9=J.lever()if not fQ or not n9 or not n9:IsA("BasePart")then J.nextAt,J.msg=z()+300,"your lever was not found"return end
if not J.arPaused then J.arPaused=true J.arWas=e.AutoRoll if e.AutoRoll then e.AutoRoll=false E.apply("pulling the lever for a quest",true)
if E.isOn()then J.nextAt=z()+30 return end end D(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(J.pullLeft))
end if not fQ.Enabled then J.nextAt=z()+1 return end cw(n9,fQ)J.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,fQ))then rd(fQ)end
J.pulls=J.pulls+1 J.pullLeft=J.pullLeft-1 ah(0.6)if J.asked then J.nextAt=z()+600 D(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(J.asked)))
J.resume("a butter the game wants kept is on the pad")return end J.nextAt=z()+2.5 if J.pullLeft<=0 then J.at=0 end
end F.skip,F.skipN,F.n,F.calls,F.fails,F.nextAt,F.msg,F.tries={},0,0,0,0,0,"off",{}function F.can(b6,GS)local n_=b6:GetAttribute("PourOwner")
if type(n_)~="number"or n_==o.uid or not b6:GetAttribute("HasSquishy")then return false end if b6:GetAttribute("PourLong")~=true or b6:GetAttribute("PourFull")==true then return false end
local oa=b6:GetAttribute("PourId")if oa==nil or F.skip[oa]then return false end local wI,ob,GT=b6:GetAttribute("Helpers"),0,tostring(o.uid)
if type(wI)=="string"then for GU in wI:gmatch("[^,%s]+")do ob=ob+1 if GU==GT then return false end end end if ob>=6 then return false end
local iI=A.left(b6)if not iI then local wJ=tonumber(b6:GetAttribute("PourEnd"))iI=wJ and(wJ-GS)end if not iI or iI<=75 then return false end
local oc=game:GetService("Players"):GetPlayerByUserId(n_)if not oc or oc:GetAttribute("WaxHelpOff")==true then return false end
return true,oc,oa end function F.list()local od,GV={},o.srv()local wK=ak:FindFirstChild("Plots")for MX,wL in ipairs(wK and wK:GetChildren()or{})do
local wM=wL~=c.plot and wL:FindFirstChild("WaxStations")for MY,oe in ipairs(wM and wM:GetChildren()or{})do local GW,GX,GY=F.can(oe,GV)
local of=GW and oe:FindFirstChild("SquishyPlaceHolder")if of and of:IsA("BasePart")then od[#od+1]={st=oe,p=GX,id=GY,part=of}end
end end return od end function F.due()local wN=(e.MemLimit or 0)>0 and math.floor(e.MemLimit*0.72)or 900 if e.Help and c.running and z()>=F.nextAt and(d.mem or 0)>wN then
F.nextAt,F.msg=z()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(d.mem,wN)return false
end return e.Help and c.running and z()>=F.nextAt end function F.skipIt(wO,wP)F.skip[wO],F.skipN=wP,F.skipN+1
if F.skipN>600 then F.skip,F.skipN,F.tries={[wO]=wP},1,{}end end function F.goHome()local iJ,b7=aq(),F.home F.home=nil
if not(iJ and b7)then return end if e.Ghost and not H.seat()then d.unpin(true)if not d.parkHome()then pcall(aF,iJ,b7 .Position,b7 .Position+b7 .LookVector)end
elseif d.hold or(iJ.HumanoidRootPart.Position-b7 .Position).Magnitude>20 then d.unpin(true)pcall(aF,iJ,b7 .Position,b7 .Position+b7 .LookVector)
end end function F.step()local og,fR=F.list(),aq()if#og==0 or not fR then F.nextAt=z()+15 F.msg=("helped %d waxes here%s | none to help right now"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")
F.goHome()return end local wQ=fR.HumanoidRootPart local wR=wQ.Position table.sort(og,function(GZ,G0)return(GZ.part.Position-wR).Magnitude<(G0 .part.Position-wR).Magnitude end)
local a5=og[1]F.home=F.home or(d.hold and d.surface)or wQ.CFrame local b8=a5 .part local fS=(b8 .Position+a5 .st:GetPivot().Position)/2
local iK=F.tries[a5 .id]or 0 if(e.Ghost or e.GhostHelps)and iK==0 and not H.seat()then d.pin(b8 .CFrame,F.home)
else d.unpin(true)local oh=iK==0 and g2(fS.X,b8 .Position.Y,fS.Z,{b8})if oh and math.abs(oh.Y-b8 .Position.Y)<8 then
aF(fR,Vector3 .new(fS.X,oh.Y+dh(fR),fS.Z),b8 .Position)else aF(fR,b8 .Position+Vector3 .new(0,b8 .Size.Y/2+3,0),fS)
end end ah(0.3)local fT=ag:FindFirstChild("Remotes")fT=fT and fT:FindFirstChild("ClanRequest")if not fT then F.nextAt,F.msg=z()+60,"the game's help remote is missing"return end
local iL,bD=pcall(function()return fT:InvokeServer("help",a5 .st:GetAttribute("PourOwner"),tonumber(a5 .st.Name))end)
if iL and type(bD)=="table"and bD.ok then F.n,F.fails=F.n+1,0 F.skipIt(a5 .id,"helped")D(("HELPED %s's wax (station %s)"):format(a5 .p.DisplayName,a5 .st.Name))
F.msg=("helped %d waxes here%s"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")elseif iL and type(bD)=="table"and tostring(bD.reason or""):lower():find("walk up",1,true)and iK<2 then
F.tries[a5 .id]=iK+1 F.nextAt=z()+0.3 elseif iL and type(bD)=="table"and tostring(bD.reason or""):lower():find("moment",1,true)then
F.waits=(F.waits or 0)+1 F.nextAt=z()+1.6 else local wS=(iL and type(bD)=="table"and tostring(bD.reason or"refused"))or("error: "..tostring(bD))
F.skipIt(a5 .id,wS)F.fails=F.fails+1 if F.fails<=3 then D(("help refused for %s's wax: %s"):format(a5 .p.DisplayName,wS))end
if F.fails>=5 then F.fails,F.nextAt,F.msg=0,z()+60,"the server keeps refusing helps - trying again in a minute"
F.goHome()end end F.nextAt=math.max(F.nextAt,z()+1.2)end function F.onCall(bE)if not e.HelpGuild or type(bE)~="table"or bE.p~="help"or bE.mine or bE.u==o.uid or not bE.u then return end
task.delay(1+math.random()*2,function()if not(c.alive and e.HelpGuild)then return end local fU=ag:FindFirstChild("Remotes")
fU=fU and fU:FindFirstChild("ClanRequest")if not fU then return end local wT,fV=pcall(function()return fU:InvokeServer("callHelp",bE.u)end)
local wU=tostring(bE.n or bE.un or bE.u)if wT and type(fV)=="table"and fV.ok then F.calls=F.calls+1 D(("HELPED guildmate %s's wax from here (their call)"):format(wU))
else D(("guild call from %s: %s"):format(wU,(wT and type(fV)=="table"and tostring(fV.reason or"refused"))or tostring(fV)))
end end)end local function au(G1,wV,...)if c.busy then return end c.busy,c.busyText=true,G1 if d.hold and wV~=F.step then pcall(d.unpin)end
local G2,wW=pcall(wV,...)c.busy,c.busyText=false,""if not G2 and wW~=jK then D("ERR "..tostring(wW))end end local function G3()
if e.Campfire and H.seat()then if j.at and H.tickAt then j.at=j.at+(z()-H.tickAt)end H.tickAt=z()H.due()c.reason,c.level=H.msg,"ok"
return end H.tickAt=nil local aW,G4,G5=wg()c.reason,c.level=G4,G5 if aW=="place"then au("waxing...",A.place)elseif aW=="crate"then au("opening crate...",eF,true)
elseif aW=="cratesmart"then au("opening crate...",j.smart)elseif aW=="cratewin"then au("opening the crate window...",kT)
elseif aW=="nocrate"then au("discarding crate...",eF,false)elseif aW=="cratedrop"then au("discarding a crate that would not open...",j.drop)
elseif aW=="sell"then au("selling...",vG)elseif aW=="buy"then au("buying...",rh,false)elseif not aW and not c.matchSince and P.due()then
au("grabbing a butter from the admin shower...",P.grab)elseif not aW and not c.matchSince and H.due()then au("sitting at the campfire...",H.sit)
elseif not aW and not c.matchSince and J.pullDue()and not ad()and not(cq()and aQ(cq().name))then au("pulling the lever for a quest...",J.pull)
elseif e.Collect and not c.matchSince and z()-c.lastCollect>=(J.collectLeft>0 and e.Quests and math.min(e.Every,15)or e.Every)then
au("collecting money...",F1)elseif not aW and not c.matchSince and F.due()then au("helping a wax...",F.step)elseif F.home and not e.Help then
au("coming back...",F.goHome)elseif not c.busy then d.parkTick()end end function fJ(iM,G6)if iM==c.running then return end
c.running=iM if not G6 then e.AutoStart=iM end if iM then c.capHit,c.placeFails,c.cashFails,c.sellFails,c.crateFails=false,0,0,0,0
j.lastFail,j.summonFails,j.ignoreUntil=0,0,0 c.noCashUntil,c.matchSince=0,nil c.lastCollect=z()c.plot=bI()or c.plot
D("START")else c.reason="stopped"D("STOP")end end do local bh=ek(ar.auto)if bh==nil then bh=ek(ar.autoOld)end
if type(bh)=="string"then bh=bh:gsub("%s+$","")if bh~=""then c.autoload=bh local G7=kr(bh)D(G7 and("loaded config "..bh)or("config "..bh.." could not be loaded"))
end end end local l={bg=Color3 .fromRGB(12,13,18),panel=Color3 .fromRGB(19,21,28),panel2=Color3 .fromRGB(36,39,51),
raise=Color3 .fromRGB(26,29,38),lit=Color3 .fromRGB(42,36,24),line=Color3 .fromRGB(44,48,62),text=Color3 .fromRGB(240,242,248),dim=Color3 .fromRGB(140,147,166),faint=Color3 .fromRGB(86,92,110),
accent=Color3 .fromRGB(255,193,77),accent2=Color3 .fromRGB(255,128,60),ink=Color3 .fromRGB(30,21,6),good=Color3 .fromRGB(56,214,136),warn=Color3 .fromRGB(255,178,74),bad=Color3 .fromRGB(255,94,110),
info=Color3 .fromRGB(112,152,255),white=Color3 .fromRGB(255,255,255),}local G8={ok=l.good,wait=l.warn,warn=l.warn,bad=l.bad,idle=l.dim}
local oi={Common=Color3 .fromRGB(176,182,194),Rare=Color3 .fromRGB(86,156,255),Epic=Color3 .fromRGB(182,104,255),
Legendary=Color3 .fromRGB(255,200,64),Mythic=Color3 .fromRGB(255,84,150),Celestial=Color3 .fromRGB(128,158,255),
Divine=Color3 .fromRGB(255,140,64),Dream=Color3 .fromRGB(232,208,128),["Sugar Rush"]=Color3 .fromRGB(255,118,216),
Picnic=Color3 .fromRGB(255,108,96),Dotonbori=Color3 .fromRGB(80,226,255),Limited=Color3 .fromRGB(255,84,96),}
local af={x=Enum.Font.GothamBlack,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
pcall(function()local wX,wY,wZ,w0=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if wX and wY and wZ and w0 then af.x,af.b,af.m,af.r=wX,wY,wZ,w0 end end)pcall(function()local w1=Enum.Font.RobotoMono if w1 then af.mono=w1 end end)
local function L(G9,G_,Ha)local Hb,oj=pcall(Instance.new,G9)if not Hb then c.uiErrs=c.uiErrs+1 return nil end
for Hc,Hd in pairs(G_)do if not pcall(function()oj[Hc]=Hd end)then c.uiErrs=c.uiErrs+1 end end oj.Parent=Ha return oj
end local function aa(He,Hf)L("UICorner",{CornerRadius=UDim.new(0,Hf or 8)},He)end local a={shown=setmetatable({},{__mode="k"}),lit=setmetatable({},{__mode="k"}),
sw=setmetatable({},{__mode="k"}),ord=setmetatable({},{__mode="k"}),tabsAll={}}function a.put(iN,ol)if iN and a.shown[iN]~=ol then a.shown[iN]=ol iN.Text=ol end
end function a.stroke(Hg,Hh,Hi)return L("UIStroke",{Color=Hh or l.line,Thickness=1,Transparency=Hi or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},Hg)
end function a.grad(Hj,Hk,Hl,Hm)local Hn,w2=pcall(function()return ColorSequence.new(Hk,Hl)end)if Hn and w2 then return L("UIGradient",{Color=w2,Rotation=Hm or 0},Hj)end
end function a.pad(Ho,w3,w4,Hp,Hq)L("UIPadding",{PaddingLeft=UDim.new(0,w3 or 0),PaddingTop=UDim.new(0,w4 or 0),
PaddingRight=UDim.new(0,Hp or w3 or 0),PaddingBottom=UDim.new(0,Hq or w4 or 0)},Ho)end function a.list(Hr,Hs,Ht)
return L("UIListLayout",{Padding=UDim.new(0,Hs or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Ht and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical},Hr)
end function a.ink(om)local Hu,Hv=pcall(function()return 0.299*om.R+0.587*om.G+0.114*om.B end)return(Hu and Hv>0.55)and l.ink or l.text
end function a.nextIn(w5)local w6=(a.ord[w5]or 0)+1 a.ord[w5]=w6 return w6 end local oo=K:FindFirstChildOfClass("PlayerGui")or K:WaitForChild("PlayerGui")
local w7=oo:FindFirstChild("SABFarmGui")if w7 then w7:Destroy()end local op=L("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},oo)local V={w=340,h=300,head=38,status=30,rail=44}pcall(function()
local iO=ak.CurrentCamera.ViewportSize if iO.X>100 and iO.Y>100 then V.w=math.clamp(math.floor(iO.X*0.48),320,400)
V.h=math.clamp(math.floor(iO.Y*0.86),250,360)end end)a.root=L("Frame",{Name="Root",Size=UDim2 .new(0,V.w,0,V.h),
Position=UDim2 .new(0,c.winPos and c.winPos[1]or 10,0,c.winPos and c.winPos[2]or 44),BackgroundColor3=l.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true},op)
aa(a.root,14)a.stroke(a.root,l.line,0)a.grad(a.root,l.white,Color3 .fromRGB(205,208,222),90)local w8=UDim2 .new(1,0,1,0)
local function MZ(w9,w_)return UDim2 .new(w9,0,0,0),UDim2 .new(w_,(w9+w_>0.99)and 0 or-4,1,0)end local function aj(Hw,Hx,fW,Hy,Hz,HA)
local oq=L("TextButton",{Text=Hx,Position=Hz,Size=HA,BackgroundColor3=fW,BorderSizePixel=0,Font=af.b,TextSize=Hy,TextColor3=a.ink(fW),AutoButtonColor=true},Hw)
aa(oq,8)if fW==l.panel2 or fW==l.raise or fW==l.panel then a.stroke(oq,l.line,0.4)end return oq end local function iP(HB,HC,HD,HE,HF)
local iQ=L("TextBox",{Text=HC,PlaceholderText=HD,Position=HE,Size=HF,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.m,TextSize=12,TextColor3=l.text,PlaceholderColor3=l.faint,
ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},HB)aa(iQ,8)a.stroke(iQ,l.line,0)a.pad(iQ,9,0,6,0)
return iQ end local iR=ak.CurrentCamera local function HG()local HH,iS=pcall(function()return iR and iR.ViewportSize end)
if HH and iS and iS.X>50 and iS.Y>50 then return iS end end local function b9(fX)local ot=HG()if not(ot and fX and fX.Parent)then return end
local HI=pcall(function()local iT,xa=fX.AbsolutePosition,fX.AbsoluteSize local ou=70 local xb=math.clamp(iT.X,ou-xa.X,ot.X-ou)
local xc=math.clamp(iT.Y,0,ot.Y-math.min(xa.Y,ou))if math.abs(xb-iT.X)>0.5 or math.abs(xc-iT.Y)>0.5 then fX.Position=UDim2 .new(0,math.floor(xb),0,math.floor(xc))
end end)return HI end local function iU(HJ)local HK,ov=pcall(function()return HJ.AbsolutePosition end)if HK and ov then return{math.floor(ov.X),math.floor(ov.Y)}end
end local dS={}c.dragMoved={}local function xd(fY,xe,ow)W(fY.InputBegan:Connect(function(dT)if dT.UserInputType~=Enum.UserInputType.MouseButton1 and dT.UserInputType~=Enum.UserInputType.Touch then return end
local ox={start=dT.Position,from=xe.Position,moved=0,target=xe,input=dT,onDrop=ow}dS[fY],c.dragMoved[fY]=ox,0
local oy oy=dT.Changed:Connect(function()if dT.UserInputState==Enum.UserInputState.End and dS[fY]==ox then dS[fY]=nil
if oy then oy:Disconnect()end if ow then ow(ox.moved)end end end)end))end W(pC.InputChanged:Connect(function(iV)
if iV.UserInputType~=Enum.UserInputType.MouseMovement and iV.UserInputType~=Enum.UserInputType.Touch then return end
for HL,bi in pairs(dS)do local oz=bi.target if oz and oz.Parent then local xf,xg=iV.Position.X-bi.start.X,iV.Position.Y-bi.start.Y
bi.moved=math.max(bi.moved,math.abs(xf)+math.abs(xg))c.dragMoved[HL]=bi.moved oz.Position=UDim2 .new(bi.from.X.Scale,bi.from.X.Offset+xf,bi.from.Y.Scale,bi.from.Y.Offset+xg)
end end end))W(pC.InputEnded:Connect(function(iW)if iW.UserInputType~=Enum.UserInputType.MouseButton1 and iW.UserInputType~=Enum.UserInputType.Touch then return end
for HM,iX in pairs(dS)do if iX.input==iW or iW.UserInputType==Enum.UserInputType.MouseButton1 then dS[HM]=nil
if iX.onDrop then iX.onDrop(iX.moved)end end end end))local function Q(HN,HO,HP,HQ,HR,HT,HU)return L("TextLabel",{Text=HO,Position=HT or UDim2 .new(0,0,0,0),Size=HU or w8,BackgroundTransparency=1,
Font=HR and af.b or af.m,TextSize=HP,TextColor3=HQ,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true},HN)
end function a.row(xh,HV)return L("Frame",{Size=UDim2 .new(1,0,0,HV),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=a.nextIn(xh)},xh)end function a.card(xi,xj,xk)local dU=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(xi)},xi)aa(dU,11)a.stroke(dU,l.line,0.25)a.list(dU,5)a.pad(dU,8,8,8,9)
if xj then local oA=a.row(dU,14)L("Frame",{Size=UDim2 .new(0,3,0,10),Position=UDim2 .new(0,0,0.5,-5),BackgroundColor3=l.accent,
BorderSizePixel=0},oA)Q(oA,xj:upper(),9,l.dim,true,UDim2 .new(0,8,0,0),UDim2 .new(1,-8,1,0))if xk then local HW=Q(oA,xk,9,l.faint,false,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0))
HW.TextXAlignment=Enum.TextXAlignment.Right end end return dU end function a.heading(HY,HZ,oB)local oC=a.row(HY,oB and 34 or 22)
Q(oC,HZ,16,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,20)).Font=af.x if oB then Q(oC,oB,10,l.dim,false,UDim2 .new(0,2,0,19),UDim2 .new(1,-4,0,14)).TextTruncate=Enum.TextTruncate.AtEnd end
return oC end a.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function a.skin(oD)local aO=a.sw[oD]if not aO then return end
local dV=tostring(oD.Text or""):match(":%s*(.-)%s*$")or""local b_=dV~=""and not a.OFF[dV]local oE=not aO.chips and(dV=="ON"or dV=="OFF")
aO.pill.Visible,aO.chip.Visible=oE,not oE if oE then aO.pill.BackgroundColor3=b_ and l.accent or l.panel2 aO.knob.Position=b_ and UDim2 .new(1,-16,0.5,-7)or UDim2 .new(0,2,0.5,-7)
aO.knob.BackgroundColor3=b_ and l.white or l.dim else aO.chip.Text=dV~=""and dV or"-"aO.chip.BackgroundColor3=b_ and l.accent or l.panel2
aO.chip.TextColor3=b_ and l.ink or l.dim end oD.BackgroundColor3=b_ and l.lit or l.raise if aO.edge then aO.edge.Color=b_ and l.accent or l.line aO.edge.Transparency=b_ and 0.55 or 0.45 end
end function a.switch(xl,H0,H1,fZ)local a6=L("TextButton",{Name="Switch",Text=H0,TextTransparency=1,TextSize=8,Font=af.b,
Size=UDim2 .new(1,0,0,fZ and 36 or 28),BackgroundColor3=l.raise,BorderSizePixel=0,AutoButtonColor=true,LayoutOrder=a.nextIn(xl)},xl)
aa(a6,9)local ay={edge=a.stroke(a6,l.line,0.45)}ay.title=Q(a6,H1,11,l.text,true,UDim2 .new(0,10,0,fZ and 4 or 0),UDim2 .new(1,-100,0,fZ and 15 or 28))
ay.title.TextWrapped,ay.title.TextTruncate=false,Enum.TextTruncate.AtEnd if fZ then ay.sub=Q(a6,fZ,9,l.dim,false,UDim2 .new(0,10,0,19),UDim2 .new(1,-100,0,13))
ay.sub.TextWrapped,ay.sub.TextTruncate=false,Enum.TextTruncate.AtEnd end ay.pill=L("Frame",{Size=UDim2 .new(0,34,0,18),Position=UDim2 .new(1,-42,0.5,-9),BackgroundColor3=l.panel2,
BorderSizePixel=0},a6)aa(ay.pill,9)ay.knob=L("Frame",{Size=UDim2 .new(0,14,0,14),Position=UDim2 .new(0,2,0.5,-7),BackgroundColor3=l.dim,
BorderSizePixel=0},ay.pill)aa(ay.knob,7)ay.chip=L("TextLabel",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-8,0.5,0),Size=UDim2 .new(0,0,0,18),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=l.panel2,BorderSizePixel=0,Font=af.b,TextSize=9,TextColor3=l.dim,Text=""},a6)
aa(ay.chip,9)a.pad(ay.chip,10,0,10,0)L("UISizeConstraint",{MinSize=Vector2 .new(42,18),MaxSize=Vector2 .new(130,18)},ay.chip)
ay.chip.TextTruncate=Enum.TextTruncate.AtEnd a.sw[a6]=ay W(a6:GetPropertyChangedSignal("Text"):Connect(function()a.skin(a6)end))
a.skin(a6)return a6 end function a.chips(oF)if a.sw[oF]then a.sw[oF].chips=true a.skin(oF)end end function a.line(H2,H3)
local xm=a.row(H2,15)local xn=L("Frame",{Size=UDim2 .new(0,6,0,6),Position=UDim2 .new(0,1,0.5,-3),BackgroundColor3=H3 or l.dim,
BorderSizePixel=0},xm)aa(xn,3)local oG=Q(xm,"",10,l.dim,false,UDim2 .new(0,12,0,0),UDim2 .new(1,-12,1,0))oG.TextWrapped,oG.TextTruncate=false,Enum.TextTruncate.AtEnd
return oG,xn end function a.grow(xo,H4,H5)local iY=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=af.m,TextSize=H4 or 10,TextColor3=H5 or l.dim,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",Visible=false,LayoutOrder=a.nextIn(xo)},xo)
W(iY:GetPropertyChangedSignal("Text"):Connect(function()iY.Visible=iY.Text~=""end))return iY end function a.note(H6,H7)
local xp=a.grow(H6,9,l.dim)xp.Text=H7 return xp end function a.actions(H8,xq)local H9=a.row(H8,28)local xr,oH={},#xq
for f0,xs in ipairs(xq)do xr[f0]=aj(H9,xs[1],xs[2]or l.panel2,10,UDim2 .new((f0-1)/oH,f0>1 and 3 or 0,0,0),UDim2 .new(1/oH,(f0>1 and-3 or 0)+(f0<oH and-3 or 0),1,0))
end return table.unpack(xr)end local function M(cY,iZ,H_,Ia)a.put(cY,iZ and H_ or Ia)if not a.sw[cY]and a.lit[cY]~=iZ then
a.lit[cY]=iZ cY.BackgroundColor3=iZ and l.accent or l.panel2 cY.TextColor3=a.ink(cY.BackgroundColor3)end end a.title=L("Frame",{Size=UDim2 .new(1,0,0,V.head),BackgroundColor3=l.panel,BorderSizePixel=0,Active=true},a.root)
aa(a.title,14)L("Frame",{Size=UDim2 .new(1,0,0,14),Position=UDim2 .new(0,0,1,-14),BackgroundColor3=l.panel,BorderSizePixel=0},a.title)
L("Frame",{Size=UDim2 .new(1,0,0,1),Position=UDim2 .new(0,0,1,-1),BackgroundColor3=l.line,BorderSizePixel=0,ZIndex=2},a.title)
do local oI=L("Frame",{Size=UDim2 .new(0,26,0,26),Position=UDim2 .new(0,9,0.5,-13),BackgroundColor3=l.white,BorderSizePixel=0},a.title)
aa(oI,8)a.grad(oI,l.accent,l.accent2,45)local xt=Q(oI,"C",16,l.ink,true)xt.Font,xt.TextXAlignment=af.x,Enum.TextXAlignment.Center
local Ib=Q(a.title,"CHURN",15,l.text,true,UDim2 .new(0,42,0,4),UDim2 .new(0,120,0,18))Ib.Font=af.x Q(a.title,"butter farm  "..cl,9,l.dim,false,UDim2 .new(0,42,0,21),UDim2 .new(0,120,0,12))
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
BorderSizePixel=0},a.root)do local Ic=a.list(a.tabs,3)pcall(function()Ic.HorizontalAlignment=Enum.HorizontalAlignment.Center end)
a.pad(a.tabs,5,6,6,6)end a.railH=math.clamp(math.floor((V.h-V.head-12)/10)-3,20,34)local function bj(Ie,If,Ig)
local i0=L("TextButton",{Text=Ie,Font=af.b,TextSize=15,TextColor3=l.text,TextTransparency=0.45,Size=UDim2 .new(1,0,0,a.railH),BackgroundColor3=l.raise,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,LayoutOrder=#a.tabsAll+1},a.tabs)aa(i0,9)local xu=L("Frame",{Size=UDim2 .new(0,3,0.56,0),Position=UDim2 .new(0,-5,0.22,0),BackgroundColor3=l.accent,
BorderSizePixel=0,Visible=false},i0)aa(xu,2)a.tabsAll[#a.tabsAll+1]={b=i0,bar=xu,name=If,sub=Ig}return i0 end
a.tabFarm=bj("🏠","Home","what the farm is doing")a.tabRun=bj("🌾","Farm","the buy - wax - collect loop")a.tabBut=bj("🧈","Butters","what gets bought and waxed")
a.tabCrt=bj("📦","Crates","which crates get opened")a.tabPet=bj("🐾","Pets","adopt, wish, fuse")a.tabTeam=bj("👥","Teams","the right pets at the right moment")
a.tabSrv=bj("🤝","Server","helping, campfire, ghost")a.tabAdm=bj("⚡","Admin","admin abuse and its boosts")a.tabSet=bj("⚙","Settings","configs, startup, performance")
a.tabAlt=bj("🔗","Alts","several accounts working together")local function bk()local oJ=L("ScrollingFrame",{Position=UDim2 .new(0,V.rail,0,V.head+V.status+10),
Size=UDim2 .new(1,-V.rail,1,-(V.head+V.status+10)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=l.accent,ScrollBarImageTransparency=0.35,
CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},a.root)
a.list(oJ,8)a.pad(oJ,8,2,10,12)return oJ end a.farm,a.run,a.but,a.crt,a.pet,a.team,a.srv,a.adm,a.set=bk(),bk(),bk(),bk(),bk(),bk(),bk(),bk(),bk()
a.farm.Visible=true a.alt=bk()do local f1=a.farm local xv=a.row(f1,34)a.startB=aj(xv,"START",l.good,14,UDim2 .new(0,0,0,0),UDim2 .new(0.7,-3,1,0))
a.startB.Font=af.x a.grad(a.startB,l.white,Color3 .fromRGB(215,215,215),90)a.killB=aj(xv,"KILL",l.raise,12,UDim2 .new(0.7,3,0,0),UDim2 .new(0.3,-3,1,0))
a.killB.TextColor3=l.bad a.stroke(a.killB,l.bad,0.5)local Ih=a.row(f1,44)local function f2(xw,Ii,xx)local i1=L("Frame",{Position=UDim2 .new((xw-1)/xx,xw>1 and 2 or 0,0,0),Size=UDim2 .new(1/xx,-4,1,0),
BackgroundColor3=l.panel,BorderSizePixel=0},Ih)aa(i1,9)a.stroke(i1,l.line,0.3)local i2=Q(i1,"0",14,l.text,true,UDim2 .new(0,0,0,5),UDim2 .new(1,0,0,18))
i2 .Font,i2 .TextXAlignment,i2 .TextWrapped=af.x,Enum.TextXAlignment.Center,false local Ij=Q(i1,Ii,8,l.dim,true,UDim2 .new(0,0,0,25),UDim2 .new(1,0,0,12))
Ij.TextXAlignment=Enum.TextXAlignment.Center return i2 end a.sBought,a.sPlaced,a.sSold,a.sColl,a.sFree=f2(1,"BOUGHT",5),f2(2,"WAXED",5),f2(3,"SOLD",5),f2(4,"MONEY",5),f2(5,"FREE",5)
local xy=a.card(f1,"Right now")a.info=Q(a.row(xy,40),"",10,l.text,false)a.info.TextYAlignment=Enum.TextYAlignment.Top
a.tgt=Q(a.row(xy,14),"",10,l.good,true)a.tgt.TextWrapped,a.tgt.TextTruncate=false,Enum.TextTruncate.AtEnd local f3=a.card(f1,"Systems")
a.helpL=a.line(f3,l.info)a.campL=a.line(f3,l.accent2)a.questL=a.line(f3,l.good)a.arL=a.line(f3,l.accent)a.ixL=a.line(f3,oi.Dotonbori)
local xz=a.card(f1,"Activity")a.log=L("TextLabel",{Size=UDim2 .new(1,0,0,86),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",LayoutOrder=a.nextIn(xz)},xz)
aa(a.log,7)a.pad(a.log,7,5,7,5)end local function M0(Ik,Il)return a.row(Il or a.farm,Ik)end local an do local oK=a.run
a.heading(oK,"Farm","buy what rolls, wax it, collect the cash")local f4=a.card(oK,"Loop")a.colT=a.switch(f4,"COLLECT: ON","Collect cash","step on the collector by itself")
an=a.row(f4,26)Q(an,"collect every",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.45,-10,1,0))a.secB=iP(an,tostring(e.Every),"60",UDim2 .new(0.45,0,0,0),UDim2 .new(0.25,-4,1,0))
Q(an,"s",10,l.dim,false,UDim2 .new(0.7,-2,0,0),UDim2 .new(0,10,1,0))a.secSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
a.sellT=a.switch(f4,"SELL THEM: ON","Sell junk","anything not ticked is sold, never waxed")a.arT=a.switch(f4,"AUTO ROLL: OFF","Auto Roll","keep the game's Auto Roll pass running")
a.questT=a.switch(f4,"QUESTS: OFF","Event quests","claim them, pull or collect when asked")local oL=a.card(oK,"By hand")
a.buyB,a.plB=a.actions(oL,{{"BUY THE PAD",l.warn},{"WAX WHAT I HOLD",l.good}})a.sellB,a.crateB=a.actions(oL,{{"SELL WHAT I HOLD",l.panel2},{"OPEN CRATE NOW",l.panel2}})
an=a.row(oL,28)a.padB=aj(an,"SET PAD (stand on it)",l.panel2,10,UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))a.padL=Q(an,"",10,l.dim,false,UDim2 .new(0.5,10,0,0),UDim2 .new(0.5,-10,1,0))
end do local i3=a.but a.heading(i3,"Butters","what gets bought and waxed")local xA=a.card(i3,"Strategy")a.ixT=a.switch(xA,"AUTO INDEX: OFF","Auto Index","wax each butter missing from your Index")
a.bestT=a.switch(xA,"BEST BUTTER: OFF","Best butter","TOP 1-3 of the game, or UPGRADES")a.butList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i3)},i3)a.list(a.butList,5)end do local i4=a.crt a.heading(i4,"Crates","only ticked crates are opened")
local xC=a.card(i4,"Opening")a.crateT=a.switch(xC,"OPEN CRATES: ON","Open ticked crates","the rest are left for the game")
a.bcT=a.switch(xC,"BEST CRATE: OFF","Best crate too","the game's dearest one, new ones too")a.crtList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i4)},i4)a.list(a.crtList,5)end do local f5=a.pet a.heading(f5,"Pets","adopt, wish, fuse Bigs and Huges")
local f6=a.card(f5,"Automatic")a.pbT=a.switch(f6,"AUTO ADOPT: OFF","Auto adopt","pets marked BUY, from the pen")
a.pwT=a.switch(f6,"AUTO WISH: OFF","Auto wish","WISH pets, stacked to x5")a.pfT=a.switch(f6,"AUTO FUSE: OFF","Auto fuse","Bigs and Huges, never weakening a team")
a.pInfo=a.grow(f6,10,l.dim)a.note(f6,"BUY adopt it  -  ANY / BIG only its Big  -  WISH keep a wish going  -  AUTO fuse it as the plan says  /  KEEP never fuse it")
local xD=a.card(f5,"The plan","best teams with every pet")a.planInfo=a.grow(xD,10,l.text)a.note(xD,"Copies are bought and wished for until you have what these teams need. A fuse only happens when every team is at least as good after it, so nothing gets weaker on the way.")
a.petList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=a.nextIn(f5)},f5)
a.list(a.petList,4)end do a.heading(a.team,"Teams","the right pets at the right moment")a.teamList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(a.team)},a.team)a.list(a.teamList,8)end do local i5=a.srv a.heading(i5,"Server","other players, the campfire, staying hidden")
local i6=a.card(i5,"Helping")a.helpT=a.switch(i6,"HELP WAXES: OFF","Help waxes","other players' waxes in this server")
a.helpGT=a.switch(i6,"GUILD CALLS: OFF","Guild calls","answer guildmates' \"need help\" calls")a.gxpT=a.switch(i6,"GUILD XP BUYS: OFF","Guild XP buys","spend guild points on Guild XP gifts (shop)")
a.srvHelp=a.line(i6,l.info)local xE=a.card(i5,"Campfire")a.campT=a.switch(xE,"CAMPFIRE: OFF","Sit at the campfire","+50% cash for each camper")
a.srvCamp=a.line(xE,l.accent2)local oM=a.card(i5,"Ghost")a.ghostT=a.switch(oM,"GHOST: OFF","Ghost mode","HELP: hidden helps  FULL: underground")
a.srvGhost=a.line(oM,l.dim)a.note(oM,"The round C button's small chip switches ghost too, without opening this window.",24)
end do local f7=a.adm a.heading(f7,"Admin abuse","the show, its boosts and the farm in it")local xF=a.card(f7,"When")
a.admBig=Q(a.row(xF,22),"-",15,l.text,true)a.admBig.Font=af.x a.admSub=Q(a.row(xF,14),"",10,l.dim,false)local Im=a.card(f7,"Boosts now")
a.admBoost=a.grow(Im,11,l.text)local oN=a.card(f7,"What the farm does")a.shT=a.switch(oN,"GRAB SHOWER: ON","Grab the butter shower","wanted pieces first, then the rarest")
a.snapT=a.switch(oN,"SNAP GLAZE: ON","Glaze team for the snap","every wax finishes at once")a.admStat=a.line(oN,l.accent)
local xG=a.card(f7,"Show feed")a.admFeed=L("TextLabel",{Size=UDim2 .new(1,0,0,70),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="nothing yet",LayoutOrder=a.nextIn(xG)},xG)
aa(a.admFeed,7)a.pad(a.admFeed,7,5,7,5)end do local cZ=a.set a.heading(cZ,"Settings","kept on your phone, per config")
local i7=a.card(cZ,"Config")an=a.row(i7,28)a.cfgName=iP(an,"default","config name",UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))
a.cfgSave=aj(an,"SAVE",l.good,11,UDim2 .new(0.5,3,0,0),UDim2 .new(0.25,-6,1,0))a.cfgLoad=aj(an,"LOAD",l.accent,11,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
an=a.row(i7,26)a.cfgPrev=aj(an,"<",l.panel2,12,UDim2 .new(0,0,0,0),UDim2 .new(0,30,1,0))a.cfgPick=aj(an,"(none saved)",l.raise,10,UDim2 .new(0,34,0,0),UDim2 .new(1,-68,1,0))
a.cfgNext=aj(an,">",l.panel2,12,UDim2 .new(1,-30,0,0),UDim2 .new(0,30,1,0))a.cfgAuto=a.switch(i7,"LOAD IT ON LAUNCH: OFF","Load on launch","this config comes back every start")
a.cfgMsg=a.grow(i7,10,l.dim)local oO=a.card(cZ,"Starting")a.startT=a.switch(oO,"START FARMING ON LOAD: ON","Start farming on load","START / STOP also sets this")
a.autoB=a.actions(oO,{{"INSTALL AUTOEXEC LOADER",l.panel2}})a.autoMsg=a.grow(oO,9,l.dim)local oP=a.card(cZ,"If the game drops me")
a.rejT=a.switch(oP,"AUTO REJOIN: ON","Auto rejoin","after a disconnect or a restart")a.rejB=a.actions(oP,{{"REJOIN NOW",l.panel2}})
a.rejMsg=a.grow(oP,9,l.dim)local bF=a.card(cZ,"Performance")a.pfCalm=a.switch(bF,"NO ANIMATIONS: OFF","No animations","stack squish, rainbows, pets walking")
a.pfLite=a.switch(bF,"LITE MODE: OFF","Lite mode","roll show, fireworks, toppings, labels off")a.pfBases=a.switch(bF,"BASES: ALL DRAWN","Bases","hidden bases' stacks also leave memory")
a.pfFps=a.switch(bF,"FPS CAP: GAME","FPS cap","lower keeps the phone cooler")a.pfHud=a.switch(bF,"HIDE GAME HUD: OFF","Hide the game's menus")
a.pfRender=a.switch(bF,"STOP 3D: OFF","Stop 3D","blank the world behind this window")an=a.row(bF,28)Q(an,"rejoin above",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.36,-10,1,0))
a.pfMem=iP(an,tostring(e.MemLimit),"1250",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))Q(an,"MB",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,22,1,0))
a.pfMemSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))a.pfInfo=a.line(bF,l.good)a.note(bF,"Everything here is undone when switched off or on KILL. Rejoin above: this phone struggles past ~1 GB; 0 = never.",24)
local In=a.card(cZ,"Your game passes","read from the game")a.passInfo=a.grow(In,10,l.text)local Io=a.card(cZ,"About")
a.note(Io,"CHURN "..cl.." for Stack A Butter Squishy. The round C button hides or shows this window - hold and drag it anywhere. Drag this window by its top bar. The farm keeps running either way.",40)
end for M1,Ip in ipairs({a.ghostT,a.bestT,a.pfBases,a.pfFps,a.cfgAuto})do a.chips(Ip)end local xH=L("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true},oo)
a.tgRoot=L("Frame",{Size=UDim2 .new(0,42,0,42),Position=c.togPos and UDim2 .new(0,c.togPos[1],0,c.togPos[2])or UDim2 .new(0,10,0.45,-20),
BackgroundColor3=l.accent,BorderSizePixel=0,Active=true},xH)aa(a.tgRoot,21)a.stroke(a.tgRoot,l.white,0.75)a.grad(a.tgRoot,l.white,Color3 .fromRGB(255,170,120),45)
a.tgBtn=L("TextButton",{Text="C",Size=w8,BackgroundTransparency=1,Font=af.x,TextSize=19,TextColor3=l.ink,AutoButtonColor=false},a.tgRoot)
a.tgDot=L("Frame",{Size=UDim2 .new(0,10,0,10),Position=UDim2 .new(1,-10,0,0),BackgroundColor3=l.dim,BorderSizePixel=0},a.tgRoot)
aa(a.tgDot,5)a.stroke(a.tgDot,l.bg,0)a.tgGhost=L("TextButton",{Text="G: OFF",Size=UDim2 .new(0,50,0,18),Position=UDim2 .new(0.5,-25,1,5),
BackgroundColor3=l.panel,Font=af.b,TextSize=9,TextColor3=l.dim,AutoButtonColor=false,BorderSizePixel=0},a.tgRoot)
aa(a.tgGhost,9)a.stroke(a.tgGhost,l.line,0)a.tgGhost.MouseButton1Click:Connect(function()d.cycleGhost()end)function d.paintGhost()
local f8=d.ghostMode()if a.ghostT then a.put(a.ghostT,d.GHOST[f8][1])end if a.tgGhost then a.tgGhost.Text=d.GHOST[f8][2]
a.tgGhost.BackgroundColor3=f8==2 and l.accent or(f8==1 and l.warn or l.panel)a.tgGhost.TextColor3=f8>0 and l.ink or l.dim
end end local bG={built=false,boxes={},at=0}function a.check(i8,oQ)i8 .Text=oQ and"✓"or""i8 .BackgroundColor3=oQ and l.accent or l.bg
i8 .TextColor3=l.ink local oR=i8 .Parent if oR and oR:IsA("TextButton")then oR.BackgroundColor3=oQ and l.lit or l.raise end
end local function xI(xJ,xK)e.Targets[xJ]=xK or nil local xL=bG.boxes[xJ]if xL then a.check(xL,xK)end end local function oS()
for Iq,Ir in pairs(bG.boxes)do a.check(Ir,e.Targets[Iq]==true)end end function a.tickBox(Is)local oT=L("TextButton",{Text="",Size=UDim2 .new(0,20,0,20),Position=UDim2 .new(1,-27,0.5,-10),
BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.x,TextSize=13,TextColor3=l.ink,AutoButtonColor=false},Is)aa(oT,6)
a.stroke(oT,l.line,0)return oT end local f9 local function It()local Iu=a.card(a.butList,"Butter list")local oU=a.row(Iu,26)
a.butInfo=Q(oU,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))local Iv=aj(oU,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))
local Iw=aj(oU,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))Iv.MouseButton1Click:Connect(function()
for Ix in pairs(e.Targets)do e.Targets[Ix]=nil end oS()end)Iw.MouseButton1Click:Connect(function()ae.at=0 kl()
f9(true)end)end f9=function(Iy)if not kl()then if not a.butEmpty then a.butEmpty=Q(a.row(a.butList,40),"butter list not loaded yet - open this tab again in a moment",11,l.warn,false)
end return end if bG.built and not Iy and bG.at==ae.at then return end for M2,i9 in ipairs(a.butList:GetChildren())do
if i9:IsA("Frame")or i9:IsA("TextButton")or i9:IsA("TextLabel")then i9:Destroy()end end bG.boxes,a.butEmpty={},nil
It()for M3,i_ in ipairs(ae.rarOrder)do local oV=oi[i_]or l.text local c0=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(a.butList)},a.butList)aa(c0,11)a.stroke(c0,oV,0.7)a.list(c0,4)a.pad(c0,7,7,7,8)
local oW=a.row(c0,22)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=oV,BorderSizePixel=0},oW)
local Iz=Q(oW,i_:upper(),11,oV,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-74,1,0))Iz.Font=af.x local IA=aj(oW,"ALL",l.panel2,9,UDim2 .new(1,-54,0.5,-10),UDim2 .new(0,54,0,20))
local IB=i_ IA.MouseButton1Click:Connect(function()local xM=ae.members[IB]or{}local xN=false for M4,IC in ipairs(xM)do if not e.Targets[IC]then xN=true break end end
for M5,ID in ipairs(xM)do xI(ID,xN)end end)for M6,oX in ipairs(ae.members[i_]or{})do local ja=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,26),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(c0)},c0)aa(ja,8)local xO=Q(ja,am(oX),11,l.text,false,UDim2 .new(0,10,0,0),UDim2 .new(1,-44,1,0))
xO.TextWrapped,xO.TextTruncate=false,Enum.TextTruncate.AtEnd local xP=a.tickBox(ja)bG.boxes[oX]=xP local xQ=oX
local function xR()xI(xQ,not e.Targets[xQ])end ja.MouseButton1Click:Connect(xR)xP.MouseButton1Click:Connect(xR)
end end oS()bG.built,bG.at=true,ae.at end function N.paint()for IE,IF in pairs(N.boxes)do a.check(IF,e.CrateTicks[IE]==true)end
if a.crtInfo then local oY,oZ=0,0 for M7 in pairs(N.boxes)do oY=oY+1 end for M8,IG in pairs(e.CrateTicks)do if IG then oZ=oZ+1 end end
a.put(a.crtInfo,("%d crates, %d ticked"):format(oY,oZ))end if a.crateT then M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end
end function N.build()for M9,jb in ipairs(a.crtList:GetChildren())do if jb:IsA("Frame")or jb:IsA("TextButton")or jb:IsA("TextLabel")then jb:Destroy()end
end N.boxes={}local o0=a.card(a.crtList,"All of them","worst first")local o1=a.row(o0,26)a.crtInfo=Q(o1,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))
local IH=aj(o1,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))local II=aj(o1,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
W(IH.MouseButton1Click:Connect(function()e.CrateTicks={}N.paint()end))W(II.MouseButton1Click:Connect(function()N.build()end))
for M_,bH in ipairs(N.list())do local xS=oi[bH.rar or""]or l.text local dW=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,28),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(o0)},o0)aa(dW,8)L("Frame",{Size=UDim2 .new(0,3,0,14),Position=UDim2 .new(0,6,0.5,-7),BackgroundColor3=xS,BorderSizePixel=0},dW)
local xT=Q(dW,(bH.title or bH.name)..(bH.guess and"  (?)"or""),11,xS,true,UDim2 .new(0,15,0,0),UDim2 .new(0.62,-15,1,0))
xT.TextWrapped,xT.TextTruncate=false,Enum.TextTruncate.AtEnd local IJ=Q(dW,bH.price and("$"..av(bH.price))or(bH.rar or""),10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0.38,-34,1,0))
IJ.TextXAlignment=Enum.TextXAlignment.Right local xU=a.tickBox(dW)N.boxes[bH.k]=xU local xV=bH.k local function xW()
e.CrateTicks[xV]=(not e.CrateTicks[xV])or nil N.paint()end W(dW.MouseButton1Click:Connect(xW))W(xU.MouseButton1Click:Connect(xW))
end N.built=N.at N.paint()end local xX="farm"a.tabKeys={"farm","run","but","crt","pet","team","srv","adm","set","alt"}
local function aX(c1)xX=c1 for IK,o2 in ipairs(a.tabKeys)do a[o2].Visible=(o2==c1)local jc=a.tabsAll[IK]if jc then
local o3=o2==c1 jc.b.BackgroundTransparency,jc.b.TextTransparency,jc.bar.Visible=o3 and 0 or 1,o3 and 0 or 0.45,o3
end end if c1=="pet"and not o.built then pcall(o.build)end if c1=="team"and not A.built then pcall(A.build)end
if c1=="crt"and(N.built~=N.at or not next(N.boxes))then N.build()end if c1=="but"then f9(false)end end o.RC={Common=Color3 .fromRGB(120,220,120),Rare=Color3 .fromRGB(90,170,255),Epic=Color3 .fromRGB(190,110,255),
Legendary=Color3 .fromRGB(255,210,70),Mythic=Color3 .fromRGB(255,90,150),Exotic=Color3 .fromRGB(90,235,215),Cosmic=Color3 .fromRGB(150,130,255)}
function a.flag(o4,xY,xZ,x0)if x0 then o4 .Text=x0 end o4 .BackgroundColor3=xY and xZ or l.bg o4 .TextColor3=xY and a.ink(xZ)or l.dim
end function o.paintRow(x1)local c2=o.rows and o.rows[x1]if not c2 then return end local c3=e.Pets[x1]or{}local x2=tonumber(c3 .f)==-1
a.flag(c2 .b,c3 .b,l.good)a.flag(c2 .g,c3 .g,l.accent,c3 .g and"BIG"or"ANY")a.flag(c2 .w,c3 .w,l.warn)a.flag(c2 .f,not x2,l.good,x2 and"KEEP"or"AUTO")
if c2 .row then c2 .row.BackgroundColor3=(c3 .b or c3 .w)and l.lit or l.raise end end function o.flag(o5,jd)local bl=e.Pets[o5]or{}
if jd=="f"then bl.f=tonumber(bl.f)~=-1 and-1 or nil elseif bl[jd]then bl[jd]=nil else bl[jd]=true end e.Pets[o5]=(bl.b or bl.g or bl.w or bl.f)and bl or nil
o.paintRow(o5)end function o.paintAll()for IL in pairs(o.rows or{})do o.paintRow(IL)end if a.pbT then M(a.pbT,e.PetBuy,"AUTO ADOPT: ON","AUTO ADOPT: OFF")
M(a.pwT,e.PetWish,"AUTO WISH: ON","AUTO WISH: OFF")M(a.pfT,e.AutoFuse,"AUTO FUSE: ON","AUTO FUSE: OFF")end end
function y.planText(IM)local x3=y.dreamT if not x3 then return"working the plan out..."end local IN,IO=y.needFor(""),y.needFor("Big")
local c4={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(IN,IO,y.slots())}for Na,x4 in ipairs(y.dreamTeams or{})do c4[#c4+1]=x4 .team:upper()..": "..table.concat(x4 .names,", ")end
local je,jf,jg=0,0,0 for x5,x6 in pairs(x3)do local x7,IP=y.have(x5,IM)local Nb,IQ=y.goal(x5)je=je+math.max(0,x6 .Huge-x7 .Huge)
jf=jf+math.max(0,x6 .Big-x7 .Big)jg=jg+math.max(0,IQ-IP)end c4[#c4+1]=(je+jf+jg==0)and"every planned pet is there"
or("to go: %d Huge, %d Big | %d more copies to find"):format(je,jf,jg)if y.fuseMsg~=""then c4[#c4+1]=y.fuseMsg end
return table.concat(c4,"\n")end function o.live()if not o.built then o.build()return end if z()-(o.liveAt or 0)<1 then return end
o.liveAt=z()local o6=o.wishes()local dX=o.data()for jh,o7 in pairs(o.rows)do local x8=y.status(jh,dX)o7 .desc.Text=(o6[jh]and("wishing %dm | "):format(math.ceil(o6[jh]/60))or"")..(x8 and(x8 .." | ")or"")..o7 .boostText
o7 .desc.TextColor3=o6[jh]and l.text or l.dim end if a.planInfo then a.put(a.planInfo,y.planText(dX))end local x9=tonumber(K:GetAttribute("PetWishCredits"))or 0
a.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(dX and#(dX.pets or{})or 0,dX and tonumber(dX.maxOwned)or 60,
av(o.money()),x9>0 and(" | free wishes "..x9)or"",o.buyMsg~=""and o.buyMsg or"-",o.wishMsg~=""and o.wishMsg or"-")
end function o.build()local ji=o.info()for Nc,jj in ipairs(a.petList:GetChildren())do if jj:IsA("Frame")or jj:IsA("TextLabel")or jj:IsA("TextButton")then jj:Destroy()end
end o.rows={}if not ji then Q(a.row(a.petList,30),"pet list not loaded yet - open this tab again in a moment",11,l.warn,false)
o.built=false return end local dY={}for Nd,x_ in ipairs(o.order())do local o8=ji.Pets[x_].rarity or"?"dY[o8]=dY[o8]or{}
table.insert(dY[o8],x_)end local dZ={}for Ne,ya in ipairs(ji.Rarities or{})do if dY[ya]then dZ[#dZ+1]=ya end end
for yb in pairs(dY)do if not table.find(dZ,yb)then dZ[#dZ+1]=yb end end for Nf,o9 in ipairs(dZ)do local jk=o.RC[o9]or l.text
local c5=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,BorderSizePixel=0,LayoutOrder=a.nextIn(a.petList)},a.petList)
aa(c5,11)a.stroke(c5,jk,0.7)a.list(c5,4)a.pad(c5,7,7,7,8)local yc=a.row(c5,18)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=jk,BorderSizePixel=0},yc)
local IR=Q(yc,o9:upper(),11,jk,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-11,1,0))IR.Font=af.x for Ng,jl in ipairs(dY[o9])do
local f_=L("Frame",{Size=UDim2 .new(1,0,0,54),BackgroundColor3=l.raise,BorderSizePixel=0,LayoutOrder=a.nextIn(c5)},c5)
aa(f_,8)local o_=Q(f_,o.nice(jl),11,jk,true,UDim2 .new(0,9,0,5),UDim2 .new(1,-172,0,22))o_.TextWrapped,o_.TextTruncate=false,Enum.TextTruncate.AtEnd
local IS,IT=pcall(function()return ji.describe(jl)end)local yd=IS and tostring(IT)or""local pa=Q(f_,yd,9,l.dim,false,UDim2 .new(0,9,0,31),UDim2 .new(1,-18,0,19))
pa.TextYAlignment,pa.TextTruncate=Enum.TextYAlignment.Top,Enum.TextTruncate.AtEnd local function jm(IU,IV,IW)
local ye=aj(f_,IU,l.bg,8,UDim2 .new(1,IV,0,5),UDim2 .new(0,IW,0,22))ye.AutoButtonColor=true return ye end local yf,yg,yh,yi=jm("BUY",-164,30),jm("ANY",-131,30),jm("WISH",-98,34),jm("AUTO",-61,56)
local jn=jl yf.MouseButton1Click:Connect(function()o.flag(jn,"b")end)yg.MouseButton1Click:Connect(function()o.flag(jn,"g")end)
yh.MouseButton1Click:Connect(function()o.flag(jn,"w")end)yi.MouseButton1Click:Connect(function()o.flag(jn,"f")end)
o.rows[jl]={b=yf,g=yg,w=yh,f=yi,name=o_,desc=pa,boostText=yd,row=f_}end end o.built=true o.paintAll()end function d.paint()
M(a.pfLite,e.Lite,"LITE MODE: ON","LITE MODE: OFF")M(a.pfCalm,e.Calm,"NO ANIMATIONS: ON","NO ANIMATIONS: OFF")
M(a.pfHud,e.HideHud,"HIDE GAME HUD: ON","HIDE GAME HUD: OFF")M(a.pfRender,e.NoRender,"STOP 3D: ON","STOP 3D: OFF")
M(a.pfBases,e.HideBases,d.BASES[d.basesMode()],d.BASES[0])M(a.pfFps,(e.FpsCap or 0)~=0,"FPS CAP: "..tostring(e.FpsCap),"FPS CAP: GAME")
if not a.pfMem:IsFocused()then a.pfMem.Text=tostring(e.MemLimit)end end function d.applyAll()if e.Lite then d.lite(true)end
if e.Calm then d.calm(true)end if e.HideHud then d.hideHud(true)end if e.NoRender then d.render(true)end if e.HideBases then d.bases(true)end
if(e.FpsCap or 0)~=0 then d.cap(e.FpsCap)end d.paint()end W(a.pfLite.MouseButton1Click:Connect(function()d.lite(not e.Lite)d.paint()end))
W(a.pfCalm.MouseButton1Click:Connect(function()d.calm(not e.Calm)d.paint()end))W(a.pfHud.MouseButton1Click:Connect(function()d.hideHud(not e.HideHud)d.paint()end))
W(a.pfRender.MouseButton1Click:Connect(function()d.render(not e.NoRender)d.paint()end))W(a.pfBases.MouseButton1Click:Connect(function()d.setBases((d.basesMode()+1)%3)d.paint()end))
W(a.pfFps.MouseButton1Click:Connect(function()local IY=table.find(d.CAPS,e.FpsCap or 0)or 1 local yj=d.CAPS[(IY%#d.CAPS)+1]
if not d.cap(yj)and yj~=0 then D("this executor cannot cap fps")end d.paint()end))W(a.pfMemSet.MouseButton1Click:Connect(function()
local pb=tonumber(a.pfMem.Text)if pb and pb>=0 then e.MemLimit=math.floor(pb)end d.paint()end))function A.names()
local pc={"(none)"}for Nh,IZ in ipairs((A.teams()))do pc[#pc+1]=IZ.name end return pc end function A.cycle(pd,I0)
local jo=A.names()local I1=e[pd]~=""and e[pd]or"(none)"local jp=table.find(jo,I1)or 1 jp=((jp-1+I0)%#jo)+1 e[pd]=jo[jp]=="(none)"and""or jo[jp]
A.paint()end function A.paint()if not A.built then return end M(a.tmT,e.Teams,"AUTO TEAMS: ON","AUTO TEAMS: OFF")
M(a.tmBuild,e.AutoBuild,"AUTO BUILD TEAMS: ON","AUTO BUILD TEAMS: OFF")local pe={}for Ni,I2 in ipairs((A.teams()))do pe[I2 .name]=true end
for I3,yk in pairs(A.pick)do local d0=e[I3]yk.Text=d0==""and"(none)"or(pe[d0]and d0 or(d0 .." (missing)"))yk.TextColor3=(d0~=""and not pe[d0])and l.bad or l.text
end if not a.tmLead:IsFocused()then a.tmLead.Text=tostring(e.GlazeLead)end a.tmInfo.Text=(A.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(A.switches,A.finished,A.glazed,y.fused)
..(y.buildMsg~=""and("\n"..y.buildMsg)or"")local I4,jq=o.srv(),{}for Nj,jr in ipairs(A.list or{})do jq[#jq+1]=("st %-2s %-22s %9s  helps %d"):format(jr.st.Name,am(T(jr.name)):sub(1,22),A.clock(jr.ends-I4),jr.helps)
end a.tmList.Text=#jq>0 and table.concat(jq,"\n")or"no waxes running"end function A.build()for Nk,js in ipairs(a.teamList:GetChildren())do
if js:IsA("Frame")or js:IsA("TextLabel")or js:IsA("TextButton")then js:Destroy()end end A.pick={}local jt=a.card(a.teamList,"Automatic")
a.tmT=a.switch(jt,"AUTO TEAMS: OFF","Auto teams","the right saved team for each moment")a.tmT.MouseButton1Click:Connect(function()
e.Teams=not e.Teams if e.Teams and e.TeamNormal==""then e.TeamNormal=A.current()end A.paint()end)a.tmBuild=a.switch(jt,"AUTO BUILD TEAMS: OFF","Auto build teams","again after new pets or fuses")
a.tmBuild.MouseButton1Click:Connect(function()e.AutoBuild=not e.AutoBuild A.paint()end)a.tmBuildNow=a.actions(jt,{{"BUILD TEAMS NOW",l.warn}})
a.tmBuildNow.MouseButton1Click:Connect(function()if A.editing then return end y.buildMsg="building..."task.spawn(function()local I5,I6=pcall(y.rebuild,"you asked")if not I5 then D("BUILD ERR "..tostring(I6))end end)
end)a.tmInfo=a.grow(jt,10,l.dim)local yl=a.card(a.teamList,"Which team when")local function ju(jv,I7,I8)local ga=a.row(yl,54)
Q(ga,I7,11,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,15))local ym=Q(ga,I8,9,l.dim,false,UDim2 .new(0,2,0,14),UDim2 .new(1,-4,0,13))
ym.TextWrapped,ym.TextTruncate=false,Enum.TextTruncate.AtEnd local I9=aj(ga,"<",l.panel2,12,UDim2 .new(0,0,0,29),UDim2 .new(0,30,0,24))
local yn=aj(ga,"(none)",l.bg,10,UDim2 .new(0,34,0,29),UDim2 .new(1,-68,0,24))local I_=aj(ga,">",l.panel2,12,UDim2 .new(1,-30,0,29),UDim2 .new(0,30,0,24))
I9 .MouseButton1Click:Connect(function()A.cycle(jv,-1)end)I_.MouseButton1Click:Connect(function()A.cycle(jv,1)end)
yn.MouseButton1Click:Connect(function()A.cycle(jv,1)end)A.pick[jv]=yn end ju("TeamNormal","Normal","the rest of the time: money + luck")
ju("TeamFull","Full","every station busy: money + wax speed")ju("TeamGlaze","Glaze","worn just before a wax finishes")
local jw=a.row(yl,26)Q(jw,"glaze lead",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.36,-2,1,0))a.tmLead=iP(jw,tostring(e.GlazeLead),"45",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))
Q(jw,"s",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,12,1,0))local Ja=aj(jw,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
Ja.MouseButton1Click:Connect(function()local jx=tonumber(a.tmLead.Text)if jx and jx>=5 and jx<=600 then e.GlazeLead=math.floor(jx)else a.tmLead.Text=tostring(e.GlazeLead)end
A.paint()end)ju("TeamWax","Wax","while a butter is placed: head starts")local yo=a.card(a.teamList,"Your waxes","time left, helps")
a.tmList=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=false,Text="",LayoutOrder=a.nextIn(yo)},yo)aa(a.tmList,7)a.pad(a.tmList,7,5,7,6)
local Jb=a.card(a.teamList,"How it works")a.note(Jb,"Every running wax goes at the speed of the pets you wear right now (the times above are the stations' own countdowns), head starts are decided when a butter is placed, and the glaze is rolled when a wax finishes. So: WAX team while placing, GLAZE team at a finish, FULL while every station is busy, NORMAL while stations wait. The lead counts in glaze-team time.",84)
A.built=true A.paint()end local function Jc()a.secB.Text=tostring(e.Every)M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")if not e.Ghost then task.spawn(function()while c.busy do ah(0.1)end if not F.home then pcall(d.unpin)end end)end
M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
if e.AutoStart~=c.running then fJ(e.AutoStart,true)end if c.winPos then a.root.Position=UDim2 .new(0,c.winPos[1],0,c.winPos[2])end
if c.togPos then a.tgRoot.Position=UDim2 .new(0,c.togPos[1],0,c.togPos[2])end b9(a.root)b9(a.tgRoot)c.lastCollect=z()
oS()N.paint()pcall(o.paintAll)pcall(A.paint)pcall(d.applyAll)end local function Jd(yp)task.spawn(function()yp.TextColor3=l.bad
task.wait(0.8)if c.alive then yp.TextColor3=l.text end end)end local function yq()local yr=a.secB.Text:match("^%s*(%d+)%s*$")
local gb=yr and tonumber(yr)if not gb or gb<1 then a.secB.Text=tostring(e.Every)Jd(a.secB)D("interval must be a whole number >= 1")
return end if gb==e.Every then return end e.Every,c.lastCollect=gb,z()D("collect every "..gb.."s")end local function O(Je,Jf)W(Je.MouseButton1Click:Connect(Jf))end
O(a.secSet,yq)W(a.secB.FocusLost:Connect(yq))O(a.colT,function()e.Collect,c.lastCollect=not e.Collect,z()M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
end)O(a.sellT,function()e.SellJunk=not e.SellJunk M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")end)O(a.sellB,function()
c.sellFails=0 task.spawn(au,"selling...",vG)end)O(a.arT,function()e.AutoRoll=not e.AutoRoll task.spawn(E.apply,"you asked",true)
end)O(a.crateT,function()e.Crates=not e.Crates M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end)O(a.helpT,function()
e.Help=not e.Help F.nextAt,F.msg=0,e.Help and"looking for waxes to help"or"off"M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")
end)O(a.helpGT,function()e.HelpGuild=not e.HelpGuild M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
end)O(a.gxpT,function()e.GuildXpBuy=not e.GuildXpBuy M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")
end)O(a.questT,function()e.Quests=not e.Quests J.at=0 M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")end)O(a.campT,function()
e.Campfire=not e.Campfire H.nextAt,H.fails,H.lost=0,0,0 M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")end)
O(a.ghostT,d.cycleGhost)function q.paint()M(a.snapT,e.SnapGlaze~=false,"SNAP GLAZE: ON","SNAP GLAZE: OFF")M(a.ixT,e.AutoIndex,"AUTO INDEX: ON","AUTO INDEX: OFF")
M(a.bestT,(e.Best or 0)>0,e.Best==4 and"BEST: UPGRADES"or("BEST: TOP "..tostring(e.Best)),"BEST BUTTER: OFF")
M(a.bcT,e.BestCrate,"BEST CRATE: ON","BEST CRATE: OFF")M(a.shT,e.Shower,"GRAB SHOWER: ON","GRAB SHOWER: OFF")
end function q.changed(Jg)task.spawn(function()pcall(q.tick)if Jg and not q.on()then q.fails,q.pauseUntil=0,0 pcall(q.sync,true)end
end)q.paint()end O(a.ixT,function()local Jh=q.on()e.AutoIndex=not e.AutoIndex q.discAt=-100 q.changed(Jh)end)
O(a.bestT,function()local Ji=q.on()e.Best=((e.Best or 0)+1)%5 q.stackAt=-100 q.changed(Ji)end)O(a.bcT,function()
local Jj=q.on()e.BestCrate=not e.BestCrate q.changed(Jj)end)O(a.shT,function()e.Shower=not e.Shower q.paint()
end)O(a.snapT,function()e.SnapGlaze=e.SnapGlaze==false q.paint()end)O(a.pbT,function()e.PetBuy=not e.PetBuy o.paintAll()end)
O(a.pwT,function()e.PetWish=not e.PetWish o.paintAll()end)O(a.pfT,function()e.AutoFuse=not e.AutoFuse o.paintAll()end)
function q.admPaint()local ca=o.srv()local cb pcall(function()q.aac=q.aac or require(ag:FindFirstChild("AdminAbuseClient"))
cb=q.aac:GetState()end)local d1,cc="nothing scheduled","the game has not announced one"if type(cb)=="table"then
local gc,a7,cd=tostring(cb.Phase or""),tonumber(cb.StartsAt),tonumber(cb.EndsAt)if a7 and a7<1e9 then a7=nil end
if cd and cd<1e9 then cd=nil end if gc=="Countdown"and a7 then d1,cc="starts in "..A.clock(a7-ca),os.date("%a %H:%M",math.floor(a7)).." your time"
elseif gc=="Live"and cd then d1,cc="LIVE  -  "..A.clock(cd-ca).." left","the farm is grabbing, waxing and glazing through it"
elseif gc~=""and gc~="Idle"and cd and cd>ca then d1,cc=gc:lower().."  -  "..A.clock(cd-ca).." left","after the show"
elseif a7 and a7>ca then d1,cc="next: "..os.date("%a %H:%M",math.floor(a7)),"your time"elseif a7 then d1,cc="no show coming","last one: "..os.date("%a %d %b, %H:%M",math.floor(a7)).." your time"
end if type(cb.Kind)=="string"and cb.Kind~=""then cc=cc.."  |  "..cb.Kind end end a.put(a.admBig,d1)a.put(a.admSub,cc)
local d2,pf={},ag:FindFirstChild("AdminShow")if pf then local Jk,Jl=pcall(function()return pf:GetAttributes()end)
for ys,d3 in pairs(Jk and Jl or{})do local jy=type(ys)=="string"and ys:match("^(.-)Mult$")local pg=jy and tonumber(pf:GetAttribute(jy.."Until"))
if jy and type(d3)=="number"and d3~=1 and d3~=0 and pg and pg>ca then d2[#d2+1]=("%s  x%s   %s left"):format(jy:gsub("(%l)(%u)","%1 %2"),(d3%1==0)and tostring(d3)or("%.2f"):format(d3),
A.clock(pg-ca))end end end table.sort(d2)a.put(a.admBoost,#d2>0 and table.concat(d2,"\n")or"no admin boost running right now")
a.admBoost.TextColor3=#d2>0 and l.accent or l.dim local jz=0 for Nl in pairs(P.drops)do jz=jz+1 end local yt=q.snapAt and(q.snapAt-ca)
a.put(a.admStat,("shower %d grabbed, %d missed%s  |  snap %s"):format(P.got,P.miss,jz>0 and(", "..jz.." falling")or"",
yt and("in "..math.max(0,math.floor(yt)).."s")or"none coming"))a.put(a.admFeed,#q.feed>0 and table.concat(q.feed,"\n",math.max(1,#q.feed-6))
or"nothing yet - the show's effects appear here as they happen")end O(a.crateB,function()j.lastFail,j.summonFails,j.ignoreUntil,c.crateFails=0,0,0,0
task.spawn(au,"opening crate...",eF,true)end)O(a.padB,function()c.plot=bI()or c.plot local yu,ph=aq(),c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(yu and ph and ph:IsA("BasePart"))then D("SET PAD: need character and plot")return end c.manualPad=ph.CFrame:ToObjectSpace(yu.HumanoidRootPart.CFrame)
FP(c.manualPad)D("collect pad saved at your position")end)O(a.startB,function()fJ(not c.running)end)O(a.buyB,function()
c.plot=bI()or c.plot task.spawn(au,"buying (manual)...",rh,true)end)O(a.plB,function()c.plot=bI()or c.plot task.spawn(au,"waxing (manual)...",rn)
end)O(a.tabFarm,function()aX("farm")end)O(a.tabRun,function()aX("run")end)O(a.tabSrv,function()aX("srv")end)O(a.tabAdm,function()aX("adm")end)
O(a.tabBut,function()aX("but")end)O(a.tabSet,function()aX("set")end)O(a.tabCrt,function()aX("crt")end)O(a.tabPet,function()aX("pet")end)
O(a.tabTeam,function()aX("team")end)O(a.tabAlt,function()aX("alt")if type(a.altShown)=="function"then pcall(a.altShown)end end)
a.mk,a.lbl,a.button,a.round,a.C,a.FT,a.click=L,Q,aj,aa,l,af,O do local Jm=a.card(a.alt,"Alts","several accounts in one server")
a.altNote=Q(a.row(Jm,40),"The team module is not running on this account. Load the farm with altboot.lua to use it.",10,l.dim,false)
a.altNote.TextWrapped,a.altNote.TextYAlignment=true,Enum.TextYAlignment.Top end local function Jn(pj)c.hidden=pj
a.root.Visible=not pj a.tgBtn.TextColor3=pj and l.text or l.ink end xd(a.tgBtn,a.tgRoot,function()b9(a.tgRoot)
c.togPos=iU(a.tgRoot)or c.togPos end)O(a.tgBtn,function()if(c.dragMoved[a.tgBtn]or 0)<8 then Jn(not c.hidden)end
c.dragMoved[a.tgBtn]=0 end)local aP,aA={},0 local function ce()aP=qG()if#aP==0 then a.cfgPick.Text="(none saved)"
aA=0 return end if aA<1 or aA>#aP then aA=1 end a.cfgPick.Text=aP[aA]..("  (%d/%d)"):format(aA,#aP)end local function yv()
local yw=c.autoload~=nil a.cfgAuto.Text=yw and("LOAD IT ON LAUNCH: "..c.autoload)or"LOAD IT ON LAUNCH: OFF"a.cfgAuto.BackgroundColor3=yw and l.accent or l.panel2
end local function pk()local yx=a.cfgName.Text:gsub("^%s+",""):gsub("%s+$","")if yx~=""then return yx end return(aA>0 and aP[aA])or""
end O(a.cfgSave,function()c.winPos=iU(a.root)or c.winPos c.togPos=iU(a.tgRoot)or c.togPos local yy,yz=en(pk())
a.cfgMsg.Text=yy and("saved as "..yz)or("could not save: "..yz)a.cfgMsg.TextColor3=yy and l.good or l.bad ce()
D(a.cfgMsg.Text)end)local function Jo(pl)local pm,yA=kr(pl)a.cfgMsg.Text=pm and("loaded "..yA)or("could not load: "..yA)
a.cfgMsg.TextColor3=pm and l.good or l.bad if pm then a.cfgName.Text=pl Jc()task.spawn(E.apply,"config "..pl)
end D(a.cfgMsg.Text)end O(a.cfgLoad,function()Jo(pk())end)O(a.cfgPick,function()ce()if aA>0 then a.cfgName.Text=aP[aA]end
end)O(a.cfgPrev,function()if#aP==0 then ce()return end aA=(aA-2)%#aP+1 ce()a.cfgName.Text=aP[aA]end)O(a.cfgNext,function()
if#aP==0 then ce()return end aA=aA%#aP+1 ce()a.cfgName.Text=aP[aA]end)O(a.cfgAuto,function()if c.autoload then
ks(nil)a.cfgMsg.Text="it will not load a config on launch"else local gd=pk()local yB=false for Nm,Jp in ipairs(qG())do if Jp==gd then yB=true end end
local Jq=yB or en(gd)if Jq and gd~=""then ks(gd)ce()a.cfgMsg.Text=gd.." will load every time the script starts"
else a.cfgMsg.Text="name the config and save it first"end end a.cfgMsg.TextColor3=l.dim yv()end)O(a.autoB,function()
local yC,yD=AD()a.autoMsg.Text=yC and("installed. "..yD)or("failed: "..yD)a.autoMsg.TextColor3=yC and l.good or l.bad
D(a.autoMsg.Text)end)O(a.startT,function()e.AutoStart=not e.AutoStart M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
end)O(a.rejT,function()e.Rejoin=not e.Rejoin M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")end)O(a.rejB,function()eo("you asked")end)
local bm=false O(a.minB,function()bm=not bm a.tabs.Visible,a.railLine.Visible,a.railBg.Visible=not bm,not bm,not bm
if bm then for Nn,Jr in ipairs(a.tabKeys)do a[Jr].Visible=false end a.strip.Position,a.strip.Size=UDim2 .new(0,8,0,V.head+6),UDim2 .new(1,-16,0,V.status)
else a.strip.Position,a.strip.Size=UDim2 .new(0,V.rail+8,0,V.head+6),UDim2 .new(1,-(V.rail+16),0,V.status)aX(xX)
end a.root.Size=UDim2 .new(0,V.w,0,bm and(V.head+V.status+12)or V.h)a.minB.Text=bm and"+"or"-"end)local function jA()
if not c.alive then return end c.alive,c.running=false,false pcall(d.restoreAll)pcall(gs)for No,Js in ipairs(jL)do pcall(function()Js:Disconnect()end)end
pcall(function()if type(a9 .SAB_NC)=="table"and a9 .SAB_NC.h==c.ncH then a9 .SAB_NC.h=nil end end)if c.hidPurchaseApp then pcall(function()c.hidPurchaseApp.Enabled=true end)end
pcall(function()op:Destroy()end)pcall(function()xH:Destroy()end)if a9 .SAB_KILL==jA then a9 .SAB_KILL=nil end
end a9 .SAB_KILL=jA O(a.killB,jA)O(a.xB,jA)xd(a.title,a.root,function()b9(a.root)c.winPos=iU(a.root)or c.winPos
end)local function yE()local ge,c6=c.reason,c.level if c.busy then ge,c6=c.busyText,"ok"elseif not c.running then
local Np,yF,Jt=wg()if c.capHit then ge,c6=yF,"bad"else ge,c6="[stopped] "..yF,(Jt=="bad")and"bad"or"idle"end c.reason,c.level=ge,c6
end local d4=c.running and l.good or(c.capHit and l.bad or l.dim)if a.lit.dot~=d4 then a.lit.dot=d4 a.dot.BackgroundColor3,a.tgDot.BackgroundColor3,a.runL.TextColor3,a.pillEdge.Color=d4,d4,d4,d4
a.runL.Text=c.running and"RUNNING"or(c.capHit and"BLOCKED"or"STOPPED")end if a.lit.tg~=c.hidden then a.lit.tg=c.hidden a.tgRoot.BackgroundColor3=c.hidden and l.panel2 or l.accent end
if c.hidden then return end a.put(a.reason,ge)if a.lit.bar~=c6 then a.lit.bar=c6 a.bar.BackgroundColor3=G8[c6]or l.dim end
if bm then return end if a.lit.run~=c.running then a.lit.run=c.running a.startB.Text,a.startB.BackgroundColor3=c.running and"STOP"or"START",c.running and l.warn or l.good
a.startB.TextColor3=l.ink end M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")
local cf=Ad()if a.farm.Visible then local Ju,Jv=gp()a.put(a.sBought,tostring(c.bought))a.put(a.sPlaced,tostring(c.placed))a.put(a.sSold,tostring(c.sold))
a.put(a.sColl,tostring(c.collected))a.put(a.sFree,Ju.."/"..Jv)local yG=(c.running and e.Collect)and math.max(0,math.ceil(e.Every-(z()-c.lastCollect)))or nil
local yH=ad()a.put(a.info,("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(
av(bn()),c.rolls,c.gifts,c.crates,yH and am(T(yH))or"nothing",j.on and("   ["..j.title.." window open]")or"",
yG and("in "..yG.."s")or"off"))a.put(a.tgt,(#cf==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#cf<=3)and table.concat(cf,", ")or(#cf.." butters ticked"))))
if a.lit.tgt~=(#cf==0)then a.lit.tgt=(#cf==0)a.tgt.TextColor3=(#cf==0)and l.bad or l.good end if a.logN~=c.logN then a.logN=c.logN a.log.Text=table.concat(gj,"\n")end
end if a.run.Visible then a.put(a.padL,c.manualPad and"pad: saved"or(c.padPart and("auto: "..c.padPart.Name)or"pad: not found"))
end if a.srv.Visible then a.put(a.srvHelp,(e.Help or e.HelpGuild)and F.msg or"helping is off")a.put(a.srvCamp,e.Campfire and H.msg or"campfire is off")
a.put(a.srvGhost,d.ghostMode()>0 and(d.hold and"hidden right now"or"up right now")or"you are visible as normal")
end if a.adm.Visible then pcall(q.admPaint)end if a.butInfo and a.but.Visible then a.put(a.butInfo,("%d butters, %d rarities\n%d ticked"):format(ae.n,#ae.rarOrder,#cf))
end if a.but.Visible and bG.at~=ae.at then f9(false)end if a.crt.Visible then if N.built~=N.at then N.build()else N.paint()end
end if a.pet.Visible then o.live()end if a.set.Visible then a.put(a.pfInfo,("%d fps  |  memory %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
if a.passInfo then a.put(a.passInfo,d.passText())end end if a.team.Visible then A.paint()end if a.farm.Visible then
a.put(a.helpL,"help  "..((e.Help or e.HelpGuild)and F.msg or"off"))a.put(a.campL,"camp  "..(e.Campfire and H.msg or"off")..(d.ghostMode()>0 and(d.hold and" | ghost: hidden"or" | ghost: up")or""))
a.put(a.questL,"quests  "..(e.Quests and(J.msg~=""and J.msg or"checking...")or"off"))a.put(a.ixL,q.msg)local yI=(E.rec.on and"on"or"")..(E.rec.off and((E.rec.on and"/"or"").."off")or"")
a.put(a.arL,E.msg~=""and E.msg or("auto roll  %s | knows %s%s"):format(E.isOn()and"running"or"stopped",yI~=""and yI or"nothing yet",#E.rec.rules>0 and" + choices"or""))
if a.lit.arL~=(E.msg~="")then a.lit.arL=(E.msg~="")a.arL.TextColor3=E.msg~=""and l.warn or l.dim end end end a9 .SAB={S=c,CFG=e,EV=ab,U=a,sg=op,CAT=ae,LEARN=al,buildList=f9,
logAll=d7,evAll=d8,AR=E,CR=N,PF=d,PX=o,TM=A,CRATE=j,FU=y,HX=F,CF=H,QX=J,IX=q,SH=P,saveConfig=en,loadConfig=kr,setAutoload=ks}
D(cl.." loaded")if c.uiErrs>0 then D("UI: "..c.uiErrs.." properties skipped")end aX("farm")b9(a.root)b9(a.tgRoot)
if iR then pcall(function()W(iR:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)b9(a.root)
b9(a.tgRoot)end))end)end ce()yv()if c.config and c.config~=""then a.cfgName.Text=c.config end M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()pcall(o.paintAll)M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")
M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")a.secB.Text=tostring(e.Every)
pcall(d.applyAll)pcall(yE)task.spawn(function()local yJ=AB()a.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(yJ and("\n(backup: "..yJ..")")or"")
local yK=ek(ar.exec)if yK and not yK:find("SAB autoloader v2",1,true)then gM(ar.exec,ar.stub)D("autoexec updated: it now loads the newest version from GitHub")
end a.autoMsg.Text=(ek(ar.exec)~=nil)and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(AJ)end)task.spawn(function()while c.alive do local Jw,Jx=pcall(yE)if not Jw then D("UI ERR "..tostring(Jx))end
task.wait((c.hidden or bm)and 1.5 or 0.4)end end)task.spawn(function()local Jy,Jz=pcall(AS)if not Jy then D("HOOK ERR "..tostring(Jz))end
end)task.spawn(function()pcall(zA)if j.loadSeq and not j.learned then local jB={}for yL=1,20 do if j.loadSeq[yL]then jB[#jB+1]=j.loadSeq[yL]end end
if#jB>0 then j.learned={seq=jB,mode=j.loadMode}D("remembered how to open crates directly")end end if kl()then D(("catalog: %d butters in %d rarities"):format(ae.n,#ae.rarOrder))end
local JA,yM=pcall(FR)if JA and yM and c.alive and not c.manualPad then c.manualPad=yM end end)task.spawn(function()
while c.alive do local pn,po=pcall(o.buyTick)if not pn then D("PET ERR "..tostring(po))task.wait(5)end pn,po=pcall(o.wishTick)
if not pn then D("WISH ERR "..tostring(po))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local jC,yN=0,z()
W(game:GetService("RunService").Heartbeat:Connect(function()jC=jC+1 if d.hideI<=#d.hideQ or d.dropI<=#d.dropQ or(d.queue and#d.queue>0)then pcall(d.hideStep)end end))
W(game:GetService("RunService").Heartbeat:Connect(function()if d.hold then pcall(d.pinTick)end end))d.noteAt=z()
while c.alive do task.wait(1)local yO=z()d.fps,jC,yN=jC/math.max(yO-yN,0.001),0,yO local JB,JC=pcall(d.tick)if not JB then D("PERF ERR "..tostring(JC))task.wait(5)end
end end)task.spawn(function()task.wait(10)while c.alive do local JD,JE=pcall(y.tick)if not JD then D("FUSE ERR "..tostring(JE))task.wait(10)end
task.wait(4)end end)task.spawn(function()while c.alive do local JF,JG=pcall(A.tick)if not JF then D("TEAM ERR "..tostring(JG))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local jD=ag:WaitForChild("Remotes",30)local yP=jD and jD:WaitForChild("ClanEvent",30)
if yP and c.alive then W(yP.OnClientEvent:Connect(function(JH,JI)if JH=="call"then pcall(F.onCall,JI)end end))
end local yQ=jD and jD:FindFirstChild("RollConfirmAsk")if yQ and c.alive then W(yQ.OnClientEvent:Connect(function(JJ)J.asked=JJ or"butter"end))end
end)task.spawn(function()while c.alive do task.wait(20)if e.Calm then pcall(d.calmScan)pcall(d.walkPatch,true)end
end end)task.spawn(function()local pp=ag:WaitForChild("Remotes",30)if not(pp and c.alive)then return end local function jE(JK,JL)
local pq=pp:FindFirstChild(JK)if pq and pq:IsA("RemoteEvent")then W(pq.OnClientEvent:Connect(function(...)pcall(JL,...)end))end
end jE("NewSquishyDiscovered",function(ps,yR)if type(ps)~="string"then return end q.disc=q.disc or{}q.disc[T(ps)]=true
D(("INDEX: %s%s is in your Index now"):format(am(T(ps)),yR and(" ("..tostring(yR)..")")or""))end)jE("IndexRefresh",q.loadDisc)
jE("IndexRowComplete",function(JM)D("INDEX: the whole "..tostring(JM).." row is complete")end)jE("AdminShow",q.admin)
local yS=pp:FindFirstChild("AdminShowSync")if yS then local JN,yT=pcall(function()return yS:InvokeServer()end)
if JN and type(yT)=="table"then for Nq,JO in pairs(yT)do pcall(P.add,JO)end end end while c.alive do local JP,JQ=pcall(q.tick)
if not JP then q.msg="index error: "..tostring(JQ)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while c.alive do local JR,JS=pcall(J.tick)if not JR then D("QUEST ERR "..tostring(JS))task.wait(30)end task.wait(3)
end end)task.spawn(function()while c.alive do task.wait(20)pcall(gs)end end)pcall(E.watchCache)c.ncRec=function(JT,jF,...)
if c.alive and(jF=="InvokeServer"or jF=="FireServer")then local yU,yV=pcall(function()return JT.Name end)if yU and yV=="CrateAction"and not j.replaying then pcall(j.saw,jF,...)
elseif yU and yV=="AutoRollAction"and not E.replaying then pcall(E.saw,jF,...)end end end function c.ncInstall()
local pt=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local cg=pt.SAB_NC if type(cg)=="table"and cg.old then return true end cg={BLOCK={}}pt.SAB_NC=cg local y0=pcall(function()
local JV=(type(newcclosure)=="function")and newcclosure or function(JU)return JU end local yW=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
cg.old=hookmetamethod(game,"__namecall",JV(function(yX,...)local yY=cg.h if yY then local yZ=getnamecallmethod()
local JW,JX=pcall(yY,yX,yZ,...)if JW and JX==cg.BLOCK then return nil end if yW then yW(yZ)end end return cg.old(yX,...)
end))end)if not y0 then pt.SAB_NC=nil end return y0 end if e.NcHook then pcall(c.ncInstall)end pcall(function()
local pu=(type(getgenv)=="function"and getgenv())or _G if type(pu.SAB_NC)=="table"then pu.SAB_NC.h=function(JY,JZ,...)if c.alive then pcall(c.ncRec,JY,JZ,...)end return nil end
c.ncH=pu.SAB_NC.h end end)pcall(function()local cj=getgenv and getgenv()or _G c.robuxBlocked=0 cj.SAB_NOROBUX=cj.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local aH=cj.SAB_NOROBUX local c7=game:GetService("MarketplaceService")
local J0={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local gf=cj.SAB_NC if type(gf)~="table"then return end gf.h=function(pv,d5,...)if not c.alive then return nil end
pcall(c.ncRec,pv,d5,...)if pv==c7 and type(d5)=="string"and d5:sub(1,6)=="Prompt"then aH.n,aH.last=aH.n+1,d5 return gf.BLOCK
end if d5=="FireServer"or d5=="InvokeServer"then local pw,ck=pcall(function()return pv.Name end)local jG,Nr,J1=...
if pw and ck=="ClanRequest"and(jG=="refresh"or(jG=="create"and J1=="robux"))then ck="ClanRequest "..jG end if pw and ck=="DiceAction"and jG=="buy"then ck="ClanRequest refresh"end
if pw and(J0[ck]or ck=="ClanRequest refresh"or ck=="ClanRequest create")and c.alive then aH.n,aH.last=aH.n+1,ck
return gf.BLOCK end end return nil end c.ncH=gf.h end)aH.on,aH.err=0,nil local y1=setthreadidentity or setidentity
local function gg(px,J2)task.spawn(function()if y1 then pcall(y1,8)end local J4,J5=pcall(function()W(c7[px]:Connect(function(J3,py)
aH.n,aH.last=aH.n+1,px..(py~=nil and(" #"..tostring(py))or"")pcall(J2,J3,py)end))end)if J4 then aH.on=aH.on+1 else aH.err=px..": "..tostring(J5)end
end)end gg("PromptProductPurchaseRequested",function(pz,J6)c7:SignalPromptProductPurchaseFinished(typeof(pz)=="Instance"and pz.UserId or pz,J6,false)
end)gg("PromptGamePassPurchaseRequested",function(J7,J8)c7:SignalPromptGamePassPurchaseFinished(J7,J8,false)end)
gg("PromptPurchaseRequested",function(J9,J_)c7:SignalPromptPurchaseFinished(J9,J_,false)end)gg("PromptBundlePurchaseRequested",function(Ka,Kb)c7:SignalPromptBundlePurchaseFinished(Ka,Kb,false)end)
gg("PromptPremiumPurchaseRequested",function()c7:SignalPromptPremiumPurchaseFinished(false)end)end local function y2()
local Kc,Kd=pcall(function()local gh=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if gh and gh:IsA("ScreenGui")then
c.hidPurchaseApp=gh if gh.Enabled then gh.Enabled=false end end end)if not Kc then c.hideErr=tostring(Kd)end end
task.spawn(function()local y3=setthreadidentity or setidentity if y3 then pcall(y3,8)end y2()local y4=cj.SAB_NOROBUX.n
task.delay(20,function()if c.alive and cj.SAB_NOROBUX.err then D("ROBUX GUARD: a purchase event is not watched - "..cj.SAB_NOROBUX.err:sub(1,100))end end)
while c.alive do task.wait(5)y2()local d6=cj.SAB_NOROBUX if d6 and d6 .n>y4 then c.robuxBlocked,y4=d6 .n,d6 .n
D(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(d6 .last,d6 .n))end end end)end)if jJ then W(K.Idled:Connect(function()pcall(function()jJ:CaptureController()jJ:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for Ns=1,90 do if not c.alive then return end if K:GetAttribute("AutoRollOn")~=nil and aq()and(c.plot or bI())then break end
task.wait(1)end task.wait(2)if e.AutoRoll then E.apply("joined")end while c.alive do task.wait(30)local jH=cq()
if jH and q.on()and not aQ(jH.name)then jH=nil end if c.alive and e.AutoRoll and c.running and not E.isOn()and not jH and not ad()
and not j.waiting and not j.on and not c.busy then E.apply("it was off")end end end)task.spawn(function()if not e.AutoStart then return end
c.reason,c.level="waiting for the game to load, then starting","wait"for Nt=1,120 do if not c.alive then return end
if c.running then return end c.plot=c.plot or bI()if aq()and c.plot and q.any()then fJ(true,true)D("started by itself")
return end task.wait(1)end if c.alive and not c.running then D("gave up waiting to start - tap START")end end)
task.spawn(function()c.plot=bI()c.lastCollect=z()while c.alive do if c.running then local Ke,y5=pcall(G3)if not Ke and y5~=jK then D("LOOP ERR "..tostring(y5))end
end task.wait(0.1)end end)jI("ready - the window is at the top left")end local Kg,pA=xpcall(y9,function(Kf)return tostring(Kf).."\n"..debug.traceback()end)
if not Kg then pcall(function()warn("SAB "..cl.." ERROR: "..tostring(pA))end)jI("ERROR while starting - see the red box")
pcall(function()setclipboard("SAB "..cl.." ERROR: "..tostring(pA))end)pcall(function()local y6=(type(getgenv)=="function"and getgenv())or _G
if type(y6 .SAB_KILL)=="function"then y6 .SAB_KILL()end for Nu,Kh in ipairs({"SABFarmGui","SABToggle"})do local y7=K.PlayerGui:FindFirstChild(Kh)
if y7 then y7:Destroy()end end end)pcall(function()local gi=Instance.new("ScreenGui")gi.Name="SABError"gi.ResetOnSpawn=false
gi.DisplayOrder=1000 local a8=Instance.new("TextBox")a8 .Size=UDim2 .new(0,340,0,170)a8 .Position=UDim2 .new(0,10,0,50)
a8 .BackgroundColor3=Color3 .fromRGB(90,20,20)a8 .TextColor3=Color3 .new(1,1,1)a8 .TextSize=11 a8 .TextWrapped=true
a8 .ClearTextOnFocus=false a8 .TextXAlignment=Enum.TextXAlignment.Left a8 .TextYAlignment=Enum.TextYAlignment.Top
a8 .Text="SAB "..cl.." failed to start. Send this text:\n"..tostring(pA)a8 .Parent=gi gi.Parent=K:WaitForChild("PlayerGui")
end)end

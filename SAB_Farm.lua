local cg="v37"local px=game:GetService("Players")local K=px.LocalPlayer or px.PlayerAdded:Wait()local function jF(y2)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="CHURN "..cg,Text=y2,Duration=6})
end)end jF("script started")local function y3()local ag=game:GetService("ReplicatedStorage")local ak=game:GetService("Workspace")
local py=game:GetService("UserInputService")local a8=(type(getgenv)=="function"and getgenv())or _G if type(a8 .SAB_KILL)=="function"then pcall(a8 .SAB_KILL)end
local z=(type(tick)=="function")and tick or os.clock local jG=(function()local y4,y5=pcall(function()return game:GetService("VirtualUser")end)return y4 and y5 or nil end)()
local e={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={picniccrate=true},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,
BuyGap=1.2,PlaceTries=3,PadDwell=0.7,PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,
TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,
RenderBlack=true,NcHook=a8 .SAB_NCHOOK==true,FarmSpeed=0.1,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,
Help=false,HelpGuild=false,GuildXpBuy=false,Campfire=true,Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,
Best=0,BestCrate=false,Shower=true,SnapGlaze=true,}local c={alive=true,running=false,busy=false,busyText="",holding=false,
bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=z(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,}local ab={name=nil,rar=nil,at=z(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}
local E={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}local j={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,
rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,ours=false,byYou=false,openedAt=0,win=nil}
local o,A,d,y,F,H,J={},{},{},{},{},{},{}local q,P={},{}local jH={}local jI,gj,d6,d7={},{},{},{}local function W(pz)jI[#jI+1]=pz return pz end
local function ah(y6)task.wait(y6)if not c.alive then error(jH,0)end end local function D(gk)gk=os.date("%H:%M:%S").." "..tostring(gk)
table.insert(gj,1,gk)if#gj>6 then table.remove(gj)end c.logN=(c.logN or 0)+1 d6[#d6+1]=gk if#d6>80 then table.remove(d6,1)end
end local function gl(pA)if type(pA)~="string"then return""end return(pA:lower():gsub("[^%w]",""))end local function T(y7)
local pB=gl(y7)local jJ=pB:gsub("butter$","")if jJ==""then jJ=pB end return jJ end local function aP(jK)if type(jK)~="string"then return false end
local jL=T(jK)if jL==""then return false end if q.isLimited and q.isLimited(jK)then return q.limitedHere()end
if q.want then return q.want(jL)end return e.Targets[jL]==true end local function y8(d8)d8=d8:lower()return d8:find("squishy",1,true)~=nil or d8:match("butter$")~=nil or d8:match("butter[^%a]")~=nil
end local jM={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function av(d9)if type(d9)~="number"then return"?"end
local gm=1 while math.abs(d9)>=1000 and gm<#jM do d9=d9/1000 gm=gm+1 end local y9=string.format("%.2f",d9):gsub("%.?0+$","")
return y9 ..jM[gm]end local function y_(pC)if type(pC)~="string"then return nil end local za,d_=pC:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local jN=tonumber(za)if not jN then return nil end if d_==""then return jN end local zb={qd="qa",qn="qi"}d_=zb[d_:lower()]or d_
for zc,zd in ipairs(jM)do if zd:lower()==d_:lower()then return jN*1000^(zc-1)end end return nil end local function bm()
local jO=K:FindFirstChild("MoneyValue")if jO and type(jO.Value)=="number"then return jO.Value end local pD=K:GetAttribute("BoardValueMoney")
if type(pD)=="number"then return pD end local pE=K:FindFirstChild("leaderstats")if pE then for J_,ze in ipairs({"Cash","Money","Coins"})do
local jP=pE:FindFirstChild(ze)if jP and type(jP.Value)=="number"then return jP.Value end end end end local function gn(zf)
local jQ=zf:GetFullName()if c.plot then local jR=c.plot:GetFullName()if jQ:sub(1,#jR)==jR then return jQ:sub(#jR+2)end
end return jQ end local function aq()local go=K.Character if go and go:FindFirstChild("HumanoidRootPart")then
local pF=go:FindFirstChildOfClass("Humanoid")if pF and pF.Health>0 then return go end end end local function bI()
local jS=ak:FindFirstChild("Plots")if not jS then return nil end local function pG(zg)local pH=zg:FindFirstChild("Plate")
return pH~=nil and pH:FindFirstChild("EditStackAttachment",true)~=nil end local pI=K:GetAttribute("PlotNumber")
if pI~=nil then local jT=jS:FindFirstChild(tostring(pI))if jT and pG(jT)then return jT end end for Ka,pJ in ipairs(jS:GetChildren())do
if pG(pJ)then return pJ end end end local function ea(pK)local bJ=pK and pK.Parent for Kb=1,6 do if not bJ then return nil end
if bJ:IsA("BasePart")then return bJ end if bJ:IsA("Model")then return bJ.PrimaryPart or bJ:FindFirstChildWhichIsA("BasePart",true)end
bJ=bJ.Parent end end local function pL(pM)local jU=pM.Parent if jU and jU:IsA("Attachment")then return jU.WorldPosition end
local pN=ea(pM)return pN and pN.Position end local function pO()local c6=c.plot and c.plot:FindFirstChild("Plate")
if not c6 then return nil end if c6:IsA("BasePart")then return c6 .Position end if c6:IsA("Model")then return c6:GetPivot().Position end
local pP=c6:FindFirstChildWhichIsA("BasePart",true)return pP and pP.Position end local function pQ()local jV={}
local pR=c.plot and c.plot:FindFirstChild("WaxStations")if pR then for Kc,zh in ipairs(pR:GetChildren())do local pS=zh:FindFirstChild("SquishyPlaceHolder")
local jW=pS and pS:FindFirstChild("PlacePrompt")if jW and jW:IsA("ProximityPrompt")then jV[#jV+1]=jW end end end
return jV end local function gp()local pT,jX=pQ(),0 for Kd,zi in ipairs(pT)do if zi.Enabled then jX=jX+1 end end
local jY=#pT local jZ=K:GetAttribute("WaxStations")if type(jZ)=="number"and jZ>jY then jY=jZ end return jX,jY
end local function zj()local pU=aq()local pV=pU and pU.HumanoidRootPart.Position local j0,pW for Ke,j1 in ipairs(pQ())do
if j1 .Enabled then local pX=pL(j1)local pY=(pX and pV)and(pX-pV).Magnitude or 1e9 if not j0 or pY<pW then j0,pW=j1,pY end
end end return j0 end local function pZ()local gq=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not gq then return nil end local p0=gq:FindFirstChild("BuyPromptAttachment")local gr=(p0 and p0:FindFirstChild("BuyPrompt"))or gq:FindFirstChild("BuyPrompt",true)
if gr and gr:IsA("ProximityPrompt")and gr:IsDescendantOf(gq)then return gr end end local p1={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local zk={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local al={order={},price={},dirty=false}local N={seen={},at=0,boxes={},built=0}local ae={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local j2="SAB_order.txt"local function gs()if not al.dirty or type(writefile)~="function"then return end local aG={}
for zl,zm in pairs(al.price)do aG[#aG+1]="P|"..zl.."|"..string.format("%.0f",zm)end for zn,zo in pairs(al.order)do aG[#aG+1]="O|"..zn.."|"..table.concat(zo,",")end
if j.learned and j.enc then aG[#aG+1]="M|mode|"..tostring(j.learned.mode or"")for zp,gt in ipairs(j.learned.seq)do
local p2={}for p3=1,gt.n do p2[p3]=j.enc(gt.args[p3])end aG[#aG+1]=("A|%d|%s|%d|%s"):format(zp,gt.m,gt.n,table.concat(p2,";"))
end end local function j3(zq,zr,gu)local p4={}for p5=1,gu.n do p4[p5]=j.enc(gu.args[p5])end aG[#aG+1]=("R|%d|%s|%s|%d|%s"):format(zr,zq,gu.m,gu.n,table.concat(p4,";"))
end if j.enc then for zs,zt in ipairs(E.rec.rules)do j3("rules",zs,zt)end if E.rec.on then j3("on",0,E.rec.on)end
if E.rec.off then j3("off",0,E.rec.off)end end for Kf,eb in pairs(N.seen)do aG[#aG+1]=("K|%s|%s|%s|%s"):format(eb.name,eb.title or"",eb.rar or"",eb.price and string.format("%.0f",eb.price)or"")
end if pcall(writefile,j2,table.concat(aG,"\n"))then al.dirty=false end end local function zu()if type(isfile)~="function"or type(readfile)~="function"then return end
local zv,zw=pcall(isfile,j2)if not(zv and zw)then return end local zx,p6=pcall(readfile,j2)if not(zx and type(p6)=="string")then return end
for zy in p6:gmatch("[^\n]+")do local c7,c8,bn=zy:match("^(%a)|([^|]+)|(.*)$")if c7=="P"then al.price[c8]=tonumber(bn)
elseif c7=="M"then j.loadMode=(bn~=""and bn~="nil")and bn or nil elseif c7=="A"and j.dec then local p7=tonumber(c8)
local p8,gv,zz=bn:match("^([^|]+)|(%d+)|(.*)$")if p7 and p8 then gv=tonumber(gv)local p9,gw={},0 for zA in(zz..";"):gmatch("([^;]*);")do
gw=gw+1 if gw<=gv then p9[gw]=j.dec(zA)end end j.loadSeq=j.loadSeq or{}j.loadSeq[p7]={m=p8,n=gv,args=p9}end elseif c7=="R"and j.dec then
local p_=tonumber(c8)local gx,zB,gy,zC=bn:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if p_ and gx then gy=tonumber(gy)
local qa,gz={},0 for zD in(zC..";"):gmatch("([^;]*);")do gz=gz+1 if gz<=gy then qa[gz]=j.dec(zD)end end local j4={m=zB,n=gy,args=qa}
if gx=="rules"then E.rec.rules[p_]=j4 elseif gx=="on"then E.rec.on=j4 elseif gx=="off"then E.rec.off=j4 end end
elseif c7=="K"then local qb,qc,zE=bn:match("^([^|]*)|([^|]*)|(.*)$")N.seen[N.key(c8)]={name=c8,title=qb~=""and qb or nil,
rar=qc~=""and qc or nil,price=tonumber(zE)}elseif c7=="O"and bn~=""then local gA={}for zF in bn:gmatch("[^,]+")do gA[#gA+1]=zF end
if#gA>0 then al.order[c8]=gA end end end end local function zG(gB)if type(gB)~="table"then return end local cj,qe=gB.rarity,gB.contents
if type(cj)~="string"or cj==""or type(qe)~="table"then return end local ec={}for Kg,gC in ipairs(qe)do if type(gC)=="table"and type(gC.butter)=="string"then
ec[#ec+1]={n=gC.butter,ch=tonumber(gC.chance)or 0}end end if#ec==0 then return end table.sort(ec,function(zH,zI)return zH.ch>zI.ch end)
local ed,ee={},false for zJ,zK in ipairs(ec)do ed[zJ]=zK.n end local j5=al.order[cj]if not j5 or#j5~=#ed then ee=true end
if not ee then for qf=1,#ed do if j5[qf]~=ed[qf]then ee=true break end end end al.order[cj]=ed local j6=tonumber(gB.price)
if j6 and al.price[cj]~=j6 then al.price[cj]=j6 ee=true end if ee then al.dirty=true ae.at=0 D("learned the "..cj.." order from its crate")
end end local function c9(zL,zM)local zN=zL:FindFirstChild(zM,true)local zO,j7=pcall(function()return zN.Text end)
return(zO and type(j7)=="string"and j7~="")and j7 or nil end local function am(qg)return ae.pretty[qg]or qg end
N.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function N.key(zP)return gl(zP or"")end
function N.learn(bo)if type(bo)~="table"or type(bo.name)~="string"then return end local j8=N.key(bo.name)local bp=N.seen[j8]or{}
local zQ=(N.seen[j8]==nil)or(tonumber(bo.price)and bp.price~=tonumber(bo.price))bp.name,bp.title=bo.name,bo.title or bp.title
bp.rar,bp.price=bo.rarity or bp.rar,tonumber(bo.price)or bp.price N.seen[j8]=bp if zQ then N.at,al.dirty=z(),true end
end function N.wanted(qh)if qh==nil then return false end local j9=N.key(qh)return e.CrateTicks[j9]==true or(e.BestCrate and q.bestCrate~=nil and(j9==q.bestCrate or j9==q.bestCrateTitle))
end function N.list()local c_={}for zR,gD in ipairs(N.base)do c_[N.key(gD[1])]={name=gD[1],title=gD[2],rar=gD[3],i=zR}end
for Kh,ef in ipairs(ae.rarOrder)do local qi=false for Ki,zS in pairs(c_)do if zS.rar==ef then qi=true break end end
if not qi and ef~="?"then local qj=ef:gsub("[^%w]","").."Crate"c_[N.key(qj)]={name=qj,title=ef.." Crate",rar=ef,i=50,guess=true}
end end for qk,gE in pairs(N.seen)do local a9=c_[qk]or{i=100}a9 .name,a9 .title,a9 .rar=gE.name or a9 .name,gE.title or a9 .title,gE.rar or a9 .rar
a9 .price,a9 .guess=gE.price or a9 .price,nil c_[qk]=a9 end local eg,gF={},{}for zT,zU in ipairs(p1)do eg[zU]=zT end
for zV,ql in ipairs(ae.rarOrder)do eg[ql]=eg[ql]or(20+zV)end for zW,eh in pairs(c_)do eh.k=zW eh.price=eh.price or al.price[eh.rar or""]
gF[#gF+1]=eh end table.sort(gF,function(ck,cl)if ck.price and cl.price and ck.price~=cl.price then return ck.price<cl.price end
local qm,qo=eg[ck.rar or""]or 99,eg[cl.rar or""]or 99 if qm~=qo then return qm<qo end if(ck.i or 100)~=(cl.i or 100)then return(ck.i or 100)<(cl.i or 100)end
return ck.k<cl.k end)return gF end local function zX()local qp=ag:FindFirstChild("Assets")local qq=qp and qp:FindFirstChild("Squishies")
if not qq then return false end local j_,qr,da={},{},{}local gG=0 for Kj,gH in ipairs(qq:GetChildren())do local ei=T(gH.Name)
if ei~=""and not j_[ei]then local gI=c9(gH,"RarityText")or"?"j_[ei]=gI qr[ei]=c9(gH,"NameText")or gH.Name da[gI]=da[gI]or{}
table.insert(da[gI],ei)gG=gG+1 end end if gG==0 then return false end for qs,zY in pairs(da)do local qt=al.order[qs]or zk[qs]
local ka={}if qt then for zZ,z0 in ipairs(qt)do ka[T(z0)]=zZ end end table.sort(zY,function(qu,qv)local kb,kc=ka[qu],ka[qv]
if kb and kc then return kb<kc end if kb then return true end if kc then return false end return am(qu)<am(qv)
end)end local kd={}for z1,z2 in ipairs(p1)do kd[z2]=z1 end local gJ,cm={},{}for z3 in pairs(da)do gJ[#gJ+1]=z3 end
pcall(function()for z4,z5 in ipairs(require(ag.Modules.SquishyRNG).Keys)do cm[z5]=z4 end end)table.sort(gJ,function(db,dc)
if cm[db]and cm[dc]and cm[db]~=cm[dc]then return cm[db]<cm[dc]end local ke,kf=al.price[db],al.price[dc]if ke and kf and ke~=kf then return ke<kf end
local kg,kh=kd[db],kd[dc]if kg and kh then return kg<kh end if kg then return true end if kh then return false end
return db<dc end)ae.rar,ae.pretty,ae.members,ae.rarOrder,ae.n,ae.at=j_,qr,da,gJ,gG,z()return true end local function ki()
if ae.at==0 or(z()-ae.at)>120 then pcall(zX)end return ae.n>0 end local function z6(z7)local qw=T(z7)return ae.rar[qw]or(ab.name and T(ab.name)==qw and ab.rar)or"?"
end local function z8()local gK={}local z9=((e.Best or 0)>0 and next(q.best or{}))and q.best or e.Targets for z_,Aa in pairs(z9)do if Aa then gK[#gK+1]=am(z_)end end
table.sort(gK)return gK end local ar={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..K.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function qx()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function gL(qy)if type(makefolder)~="function"then return end local Ab,Ac=pcall(isfolder,qy)if not(Ab and Ac)then pcall(makefolder,qy)end
end local function ej(qz)if type(isfile)~="function"or type(readfile)~="function"then return nil end local Ad,Ae=pcall(isfile,qz)
if not(Ad and Ae)then return nil end local Af,Ag=pcall(readfile,qz)return Af and Ag or nil end local function gM(Ah,Ai)
if type(writefile)~="function"then return false end return(pcall(writefile,Ah,Ai))end local function qA(Aj)local ek={}
if type(listfiles)~="function"then return ek end local Ak,qB=pcall(listfiles,Aj)if not Ak or type(qB)~="table"then return ek end
for Kk,Al in ipairs(qB)do ek[#ek+1]=tostring(Al)end return ek end local function qC()local gN={}for Kl,Am in ipairs(qA(ar.cfg))do
local qD=Am:match("([^/\\]+)%.txt$")if qD then gN[#gN+1]=qD end end table.sort(gN)return gN end local function An()
local ac={"V|1"}ac[#ac+1]="N|Every|"..tostring(e.Every)ac[#ac+1]="N|GlazeLead|"..tostring(e.GlazeLead)ac[#ac+1]="N|FpsCap|"..tostring(e.FpsCap)
ac[#ac+1]="N|MemLimit|"..tostring(e.MemLimit)ac[#ac+1]="N|Best|"..tostring(e.Best or 0)for Km,qE in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ac[#ac+1]="S|"..qE.."|"..e[qE]end
do local gO={}for Ao,gP in pairs(e.Pets)do local qF=(gP.b and"b"or"")..(gP.g and"g"or"")..(gP.w and"w"or"")..(tonumber(gP.f)==-1 and"k"or"")
if qF~=""then gO[#gO+1]=Ao.."|"..qF end end table.sort(gO)ac[#ac+1]="P|-"for Kn,Ap in ipairs(gO)do ac[#ac+1]="P|"..Ap end
end for Ko,qG in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ac[#ac+1]="B|"..qG.."|"..(e[qG]and"1"or"0")end local kj=K:GetAttribute("AutoRollRules")if type(kj)=="string"and kj~=""then e.ARrules,e.ARstop=kj,tostring(K:GetAttribute("AutoRollStop")or"")end
if e.ARrules~=""then ac[#ac+1]="S|rules|"..e.ARrules ac[#ac+1]="S|stop|"..e.ARstop end if c.winPos then ac[#ac+1]=("W|%d|%d"):format(c.winPos[1],c.winPos[2])end
if c.togPos then ac[#ac+1]=("G|%d|%d"):format(c.togPos[1],c.togPos[2])end for Kp,kk in ipairs({{"T",e.Targets},{"K",e.CrateTicks}})do
local gQ={}for Aq,Ar in pairs(kk[2])do if Ar then gQ[#gQ+1]=Aq end end table.sort(gQ)ac[#ac+1]=kk[1].."|-"for Kq,As in ipairs(gQ)do ac[#ac+1]=kk[1].."|"..As end
end return table.concat(ac,"\n")end local function At(kl)if type(kl)~="string"or kl==""then return false end local qH,qI,qJ,qK,el={},false,{},false,nil
for Au in kl:gmatch("[^\n]+")do local aH,ai,aB=Au:match("^(%a)|([^|]*)|?(.*)$")if aH=="N"and ai=="Every"then local km=tonumber(aB)
if km and km>=1 then e.Every=math.floor(km)end elseif aH=="N"and(ai=="FpsCap"or ai=="MemLimit")then local kn=tonumber(aB)
if kn and kn>=0 then e[ai]=math.floor(kn)end elseif aH=="N"and ai=="Best"then local gR=tonumber(aB)if gR and gR>=0 and gR<=4 then e.Best=math.floor(gR)end
elseif aH=="N"and ai=="GlazeLead"then local gS=tonumber(aB)if gS and gS>=5 and gS<=600 then e.GlazeLead=math.floor(gS)end
elseif aH=="S"and(ai=="TeamNormal"or ai=="TeamFull"or ai=="TeamGlaze"or ai=="TeamWax")then e[ai]=aB elseif aH=="P"and ai~=""then
if not el then el={}end if ai~="-"and aB~=""then el[ai]={b=aB:find("b",1,true)and true or nil,g=aB:find("g",1,true)and true or nil,
w=aB:find("w",1,true)and true or nil,f=aB:find("k",1,true)and-1 or nil}end elseif aH=="B"then if e[ai]~=nil then e[ai]=(aB=="1")end
elseif aH=="S"and ai=="rules"then e.ARrules=aB elseif aH=="S"and ai=="stop"then e.ARstop=aB elseif aH=="W"then
c.winPos={tonumber(ai)or 10,tonumber(aB)or 44}elseif aH=="G"then c.togPos={tonumber(ai)or 10,tonumber(aB)or 300}
elseif aH=="T"and ai~=""then if ai~="-"then qH[ai]=true end qI=true elseif aH=="K"and ai~=""then if ai~="-"then qJ[ai]=true end
qK=true end end if qI then e.Targets=qH end if qK then e.CrateTicks=qJ end if el then e.Pets=el end return true
end local function em(dd)if not qx()then return false,"this executor cannot write files"end dd=(dd or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")
if dd==""then return false,"give the config a name"end gL(ar.dir)gL(ar.cfg)if not gM(ar.cfg.."/"..dd..".txt",An())then return false,"could not write the file"end
c.config=dd return true,dd end local function ko(gT)local qL=ej(ar.cfg.."/"..gT..".txt")if not qL then return false,"no config called "..tostring(gT)end
if not At(qL)then return false,"that config looks empty"end c.config=gT return true,gT end local function kp(qM)
gL(ar.dir)gM(ar.auto,qM or"")c.autoload=qM end local function Av()if c.selfPath then return c.selfPath end local gU
for Kr,Aw in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",ar.dir})do for Ks,qN in ipairs(qA(Aw))do local kq=qN:lower()
if kq:sub(-4)==".lua"and(kq:find("sab_farm",1,true)or kq:find("sab farm",1,true))then gU=gU or qN end end end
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
local function Ax()if not qx()then return false,"this executor cannot write files"end gL("autoexec")if not gM(ar.exec,ar.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local gV=(function()local Ay,Az=pcall(function()return game:GetService("TeleportService")end)return Ay and Az or nil end)()
local function qO()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local AA=queueonteleport or queue_on_teleport return(pcall(AA,ar.stub))end local function en(AB)if c.rejoining then return end
c.rejoining=true D("REJOIN ("..AB..")")pcall(gs)if c.autoload then pcall(em,c.autoload)end local AC=qO()D(AC and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for Kt=1,30 do if not gV then break end pcall(function()gV:Teleport(game.PlaceId,K)end)task.wait(10)
end end)end local function AD()local AE,qP=pcall(function()return game:GetService("GuiService")end)if AE and qP then
pcall(function()W(qP.ErrorMessageChanged:Connect(function()if e.Rejoin then en("roblox error message")end end))
end)end pcall(function()local qQ=game:GetService("CoreGui")local qR=qQ and qQ:WaitForChild("RobloxPromptGui",15)
local qS=qR and qR:WaitForChild("promptOverlay",15)if qS then W(qS.ChildAdded:Connect(function(AF)if e.Rejoin and tostring(AF.Name):lower():find("errorprompt",1,true)then en("disconnect prompt")end
end))end end)if gV then pcall(function()W(gV.TeleportInitFailed:Connect(function()c.rejoining=false if e.Rejoin then task.delay(5,function()en("teleport retry")end)end
end))end)end end local function qT(AG)local qU=c.plot and c.plot:FindFirstChild(AG)if not qU then return nil,false end
for Ku,kr in ipairs(qU:GetChildren())do if kr:IsA("Model")or kr:IsA("BasePart")then return kr,true end end return nil,true
end local function cn()local bK=qT("RolledSquishy")if not bK then return nil end return{model=bK,name=bK.Name,pretty=c9(bK,"NameText")or am(T(bK.Name)),
rar=c9(bK,"RarityText")or z6(bK.Name),price=c9(bK,"PriceText")}end local function qV(ks)return type(ks)=="string"and(ae.rar[T(ks)]~=nil or y8(ks))
end local function ad()local kt=qT("SquishyEquipped")if kt then c.carrySrc,j.heldAt="model",z()return kt.Name,kt end
local qW=K.Character if qW then for Kv,eo in ipairs(qW:GetDescendants())do if(eo:IsA("Model")or eo:IsA("Tool"))and qV(eo.Name)then
c.carrySrc,j.heldAt="character",z()return eo.Name,eo end end end local gW=K:GetAttribute("SquishyEquipped")if type(gW)=="string"and gW~=""and qV(gW)and z()>=(c.carryBlind or 0)then
c.carrySrc="attribute"return gW,nil end c.carrySrc=nil end local function Kw()local Kx,AH=ad()return AH end local function co()
local ep=cn()local gX=ep and y_(ep.price)local gY=bm()if gX and gY and gY<gX then return gY,gX end if ep and type(ep.price)=="string"and ep.price:find("%d")and not gX then return gY or 0,math.huge end
end local function cp(AI)d7[#d7+1]=os.date("%H:%M:%S").." "..AI if#d7>40 then table.remove(d7,1)end end local function AJ(cq,gZ)
if type(cq)~="string"then return end cp(("Roll(%s,%s)"):format(cq,tostring(gZ)))if cq:lower():find("crate",1,true)then
j.rolled,j.rolledAt=cq,z()return end ab.seq=ab.seq+1 ab.name,ab.at=cq,z()ab.rar=type(gZ)=="string"and gZ or nil
c.rolls=c.rolls+1 if aP(cq)then D(("ROLL %s [%s] = TARGET"):format(cq,tostring(gZ)))end end local function AK(cr)
if type(cr)~="table"then return end local g0=cr.butter or cr.itemName if type(g0)~="string"then return end c.gifts=c.gifts+1
ab.gift,ab.giftAt=g0,z()if type(cr.giftId)=="string"then local qX=ag:FindFirstChild("Remotes")local qY=qX and qX:FindFirstChild("GiftThanks")
if qY then pcall(function()qY:FireServer(cr.giftId)end)end end cp("Gift("..g0 .." from "..tostring(cr.fromName)..")")
D(("GIFT from %s: %s - it will not be waxed"):format(tostring(cr.fromName),g0))end local function AL()local qZ=ag:WaitForChild("Remotes",30)
if not c.alive then return end if not qZ then D("Remotes folder missing - no roll events")return end W(K:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local q0=K:GetAttribute("SquishyEquipped")if type(q0)=="string"and q0~=""then j.heldAt=z()end end))local AS={
SquishyRollAnimation=AJ,InitSquishy=function(q1)ab.init,ab.initAt=tostring(q1),z()cp("Init("..tostring(q1)..")")end,
CrateUpdate=function(de,q2)pcall(zG,de)pcall(N.learn,de)if type(de)=="table"then local AM=q2==true or(j.rolled~=nil and z()-j.rolledAt<15)or j.waiting
if not AM then return end local AN=not j.waiting local AO=j.on j.waiting,j.data,j.at=true,de,z()j.on=(q2==true)
j.title=tostring(de.title or de.name or"crate")if j.on and not AO then j.openedAt,j.byYou=z(),not j.ours if j.onShow then task.spawn(j.onShow)end
end if j.on then cp("CrateWindow open("..j.title..")")elseif AN then cp("Crate waiting("..j.title..")")D(j.title.." is waiting on your stand")
end else if j.waiting then cp("Crate gone")end j.on,j.waiting,j.data,j.prompt=false,false,nil,nil local AP=j.byYou
j.summonFails,j.ours,j.byYou=0,false,false if j.onGone then task.spawn(j.onGone,AP)end if j.classify then local AQ=z()
task.spawn(function()pcall(j.classify,AQ)end)end end end,GiftReceived=AK,}for g1,AT in pairs(AS)do local ku=qZ:FindFirstChild(g1)
if ku and ku:IsA("RemoteEvent")then W(ku.OnClientEvent:Connect(AT))elseif g1~="CrateUpdate"and g1~="GiftReceived"then D("remote "..g1 .." missing")end
end end local function kv()local cs=cn()if cs then if aP(cs.name)then return{state="match",shown=cs.pretty,src="pad",info=cs}
end return{state="skip",info=cs,level="idle",text=("on pad: %s [%s] - not ticked"):format(cs.pretty,tostring(cs.rar))}
end if ab.name and(z()-ab.at)<4 then if aP(ab.name)then return{state="match",shown=am(T(ab.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(am(T(ab.name)),tostring(ab.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function g2(AU,AV,AW,AX)
local g3=RaycastParams.new()g3 .FilterType=Enum.RaycastFilterType.Exclude local kw={K.Character}for Ky,AY in ipairs(AX or{})do kw[#kw+1]=AY end
g3 .FilterDescendantsInstances=kw pcall(function()g3 .RespectCanCollide=true end)local q3=ak:Raycast(Vector3 .new(AU,AV+4,AW),Vector3 .new(0,-30,0),g3)
return q3 and q3 .Position or nil end local function df(q4)local q5=q4:FindFirstChildOfClass("Humanoid")return((q5 and q5 .HipHeight)or 2)+q4 .HumanoidRootPart.Size.Y/2+0.2
end local function kx(AZ,A0)local ky=AZ:FindFirstChildOfClass("Humanoid")local A1=z()while z()-A1<A0 do if ky and(ky.FloorMaterial~=Enum.Material.Air or ky.SeatPart)then return true end
ah(0.05)end return false end local function aE(A2,kz,kA)local q6=A2 .HumanoidRootPart q6 .AssemblyLinearVelocity=Vector3 .new(0,0,0)
q6 .CFrame=kA and CFrame.new(kz,Vector3 .new(kA.X,kz.Y,kA.Z))or CFrame.new(kz)end local function ct(bq,q7)local cu=aq()
if not cu or not bq then return false end local bL=bq.Position local g4=math.clamp(math.max(bq.Size.X,bq.Size.Z)/2+2.2,3,7)
local q8=(q7 and q7 .MaxActivationDistance)or 10 if g4>q8-2 then g4=math.max(2.5,q8-2)end local eq={}local function cv(er)
er=Vector3 .new(er.X,0,er.Z)if er.Magnitude>0.05 then eq[#eq+1]=er.Unit end end local q9=pO()if q9 then cv(q9-bL)end
cv(bq.CFrame.LookVector)cv(-bq.CFrame.LookVector)cv(bq.CFrame.RightVector)cv(-bq.CFrame.RightVector)cv(cu.HumanoidRootPart.Position-bL)
if#eq==0 then cv(Vector3 .new(0,0,1))end local A3,g5=df(cu),false for Kz,A4 in ipairs(eq)do local g6=bL+A4*g4
local kB=g2(g6 .X,bL.Y,g6 .Z,{bq})if kB and math.abs(kB.Y-bL.Y)<14 then aE(cu,Vector3 .new(g6 .X,kB.Y+A3,g6 .Z),bL)
if kx(cu,0.7)then g5=true break end end end if not g5 then aE(cu,bL+eq[1]*g4+Vector3 .new(0,3,0),bL)g5=kx(cu,1)
end ah(0.12)return g5 end local function q_(es)if not es.Parent or not es.Enabled then return false end pcall(function()es:InputHoldBegin()end)
ah(math.max(es.HoldDuration,0)+0.08)pcall(function()es:InputHoldEnd()end)return true end local function ao(ra,A5)
local A6=z()while z()-A6<A5 do if ra()then return true end ah(0.05)end return ra()end local function et(dg,A7,rb,A8)
local A9=c.zapFirst and{"zap","hold"}or{"hold","zap"}for A_,kC in ipairs(A9)do if A_==2 and(A8 or not(dg.Parent and dg.Enabled and(not rb or rb())))then break end
local kD if kC=="hold"then kD=q_(dg)else kD=type(fireproximityprompt)=="function"and dg.Parent~=nil and dg.Enabled and pcall(fireproximityprompt,dg)end
if kD and ao(A7,1.2)then c.zapFirst=(kC=="zap")return true,kC end end return false end local function rc(kE)local bM=pZ()
if not bM or not bM.Enabled then D("buy: nothing on the pad")return false end do local rd,rf=co()if rd then c.cashFails=(c.cashFails or 0)+1
c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("not buying: have $%s, price %s"):format(av(rd),rf==math.huge and"unreadable"or("$"..av(rf))))
return false end end local kF=ea(bM)if not kF then D("buy: pad part missing")return false end c.lastBuyAt=z()
local Ba,rg=ab.seq,bm()local rh=aq()local Bb=rh and(rh.HumanoidRootPart.Position-kF.Position).Magnitude>12 ct(kF,bM)
if Bb then ah(0.4)end if not bM.Enabled then D("buy aborted: pad emptied")return false end local dh=kv()if not kE and dh.state~="match"then
D("buy aborted: "..(dh.text or"pad changed"))c.matchSince=nil return false end local kG=dh.info and dh.info.name or(dh.state=="match"and ab.name)or nil
local function Bc()return bM.Enabled and ad()==nil and(kE or kv().state=="match")end local Bd,Be=et(bM,function()
return ad()~=nil or((not bM.Enabled)and(kE or ab.seq==Ba))end,Bc,co()~=nil)if Bd then ao(function()return ad()~=nil end,0.8)
local eu=ad()local ri=bm()c.holding,c.bought,c.cashFails,c.buyMiss=true,c.bought+1,0,0 c.matchSince=nil ab.name,ab.rar,ab.at=nil,nil,z()
D(("BOUGHT %s%s via %s"):format(eu and am(T(eu))or(dh.shown or"?"),(rg and ri)and(" for $"..av(rg-ri))or"",Be))
if eu and kG and T(eu)~=T(kG)then D(("note: picked up %s, not %s"):format(eu,kG))end return true end local g7=cn()
if co()then c.cashFails=c.cashFails+1 c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("BUY REFUSED: cash short - have $%s, price %s"):format(av(bm()),(g7 and g7 .price)or"?"))
else c.buyMiss=(c.buyMiss or 0)+1 c.noCashUntil=z()+(c.buyMiss<=3 and 1 or 6)D(("buy did not go through (%s, try %d) - again in %ds"):format(g7 and g7 .price or"?",c.buyMiss,c.buyMiss<=3 and 1 or 6))
end return false end local function rj()local ev=ad()if not ev then c.holding=false D("place: hands are empty")
return false end if not aP(ev)then D(("REFUSED TO WAX %s - it is not ticked"):format(am(T(ev))))return false end
for KA=1,e.PlaceTries do local bN=zj()if not bN then D("place: no free station")break end local rk=ea(bN)if rk then
ct(rk,bN)local rl=ad()if not rl then c.holding=false D("place: hands emptied on the way")return false end if not aP(rl)then D("place: what I carry changed, not waxing it")return false end
if bN.Enabled then local Bf,Bg=et(bN,function()return not bN.Enabled end,function()return bN.Enabled end)if Bf then
c.holding,c.placed,c.placeFails=false,c.placed+1,0 c.carryBlind,c.attrStale=z()+2.5,0 ab.name,ab.rar,ab.at=nil,nil,z()
D(("WAXED %s #%d at %s via %s"):format(am(T(ev)),c.placed,bN.Parent.Parent.Name,Bg))if q.placed then pcall(q.placed,ev)end
return true end end end ah(0.25)end c.placeFails=c.placeFails+1 if ad()==nil then c.holding=false end D("PLACE FAILED ("..c.placeFails..")")
if c.placeFails>=2 then c.capHit,c.running,c.capAt=true,false,z()c.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(ad()))D(c.capMsg)end return false end function A.place()local Bh=z()while c.alive and A.editing and z()-Bh<25 do ah(0.2)end
if e.Teams and e.TeamWax~=""then A.placing=true local Bi=z()while c.alive and A.current()~=e.TeamWax and z()-Bi<5 do ah(0.1)end
if A.current()==e.TeamWax then ah(0.3)else D("wax team did not come on in time - placing anyway")end end local Bj,rm=pcall(rj)
A.placing=false if not Bj then error(rm,0)end return rm end local function rn(ro)return type(ro)=="string"and ro:lower():find("crate",1,true)~=nil
end local Bk={SABFarmGui=1,SABToggle=1,SABError=1}local function kH(Bl)local bO=Bl while bO do if Bk[bO.Name]then return false end
if bO:IsA("ScreenGui")then local Bm,Bn=pcall(function()return bO.Enabled end)return(not Bm)or Bn~=false end if bO:IsA("GuiObject")and not bO.Visible then return false end
bO=bO.Parent end return false end local function g8(g9)local di=""pcall(function()if g9:IsA("TextButton")then di=g9 .Text end end)
if not di:find("%a")then for KB,g_ in ipairs(g9:GetDescendants())do if(g_:IsA("TextLabel")or g_:IsA("TextButton"))and g_.Text:find("%a")then di=g_.Text break end
end end if not di:find("%a")then di=g9 .Name end return(di:lower():gsub("[^%a]",""))end local function Bo()local ew,ex
local rp=K:FindFirstChildOfClass("PlayerGui")if not rp then return nil,nil end for KC,ey in ipairs(rp:GetDescendants())do
if ey:IsA("GuiButton")and kH(ey)then local kI=g8(ey)if kI:sub(1,4)=="open"and not kI:find("shop",1,true)then ew=ew or ey end
if kI:sub(1,7)=="discard"then ex=ex or ey end end end if ew and ex then return ew,ex end if j.on then return ew,ex end
return nil,nil end local kJ=(function()local Bp,Bq=pcall(function()return game:GetService("VirtualInputManager")end)return Bp and Bq or nil end)()
local function rq(br,kK)local kL={}local function rr(Br)kL[#kL+1]=Br end if c.tapWay then rr(c.tapWay)end for KD,rs in ipairs({"touch","conn","signal"})do
if rs~=c.tapWay then rr(rs)end end local function rt(Bs,...)local Bt,kM=pcall(getconnections,Bs)if not(Bt and type(kM)=="table"and#kM>0)then return false end
local ru,Bu,Bv=false,{...},select("#",...)for KE,Bw in ipairs(kM)do if pcall(function()Bw:Fire(table.unpack(Bu,1,Bv))end)then ru=true end
end return ru end local function rv()local rw=Vector3 .new(0,0,0)pcall(function()local rx,ry=br.AbsolutePosition,br.AbsoluteSize
rw=Vector3 .new(rx.X+ry.X/2,rx.Y+ry.Y/2,0)end)local kN={Position=rw,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()kN.UserInputType=Enum.UserInputType.Touch end)pcall(function()kN.UserInputState=Enum.UserInputState.End end)
return kN end for KF,bs in ipairs(kL)do local ez=false if bs=="conn"and type(getconnections)=="function"then if rt(br.MouseButton1Click)then
ez=true if ao(kK,1.5)then c.tapWay=bs return true,bs end end ez=rt(br.Activated,rv(),1)elseif bs=="signal"and type(firesignal)=="function"then
if pcall(firesignal,br.MouseButton1Click)then if ao(kK,1.5)then c.tapWay=bs return true,bs end end ez=pcall(firesignal,br.Activated,rv(),1)
elseif bs=="touch"and kJ then ez=pcall(function()local rz,rA=br.AbsolutePosition,br.AbsoluteSize local rB=0 local rC=br:FindFirstAncestorWhichIsA("ScreenGui")
local Bx,By=pcall(function()return rC and rC.IgnoreGuiInset end)if not(Bx and By)then pcall(function()rB=game:GetService("GuiService"):GetGuiInset().Y end)
end local rD,rE=rz.X+rA.X/2,rz.Y+rA.Y/2+rB kJ:SendMouseButtonEvent(rD,rE,0,true,game,1)task.wait(0.06)kJ:SendMouseButtonEvent(rD,rE,0,false,game,1)
end)end if ez and ao(kK,1.5)then c.tapWay=bs return true,bs end end return false end j.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function kO(rF)local eA=rF.Parent while eA and eA~=c.plot do if j.NOT[eA.Name]then return false end eA=eA.Parent
end local kP=(rF.ActionText or""):lower()if kP:find("roll",1,true)or kP:find("place",1,true)or kP:find("sell",1,true)then return false end
return true end local function rG()if j.prompt and j.prompt.Parent and j.prompt.Enabled then return j.prompt end
if not c.plot then return nil end local rH=c.plot:FindFirstChild("CrateStand")local eB if rH then for KG,ha in ipairs(rH:GetDescendants())do
if ha:IsA("ProximityPrompt")and ha.Enabled and kO(ha)then eB=ha break end end end if not eB then for KH,bP in ipairs(c.plot:GetDescendants())do
if bP:IsA("ProximityPrompt")and bP.Enabled and kO(bP)then local rI=bP:FindFirstAncestorWhichIsA("Model")local Bz=((bP.ActionText or"").." "..(bP.ObjectText or"").." "..bP.Name.." "..(rI and rI.Name or"")):lower()
if Bz:find("crate",1,true)then eB=bP break end end end end j.prompt=eB return eB end local function kQ()if j.on then return true end
local eC=rG()if not eC then j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: cannot find where to open "..j.title.." - open it once by hand")
return false end local rJ=ea(eC)if rJ then ct(rJ,eC)end j.ours=true et(eC,function()return j.on end)if ao(function()return j.on end,3)then
j.summonFails=0 return true end j.ours=false j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: pressed "..gn(eC).." but no window came up")
return false end do local function BA(rK)local dj=rK.Parent while dj and dj:IsA("GuiObject")do local rL,rM=false,false
for KI,eD in ipairs(dj:GetDescendants())do if eD~=rK and eD:IsA("GuiButton")and g8(eD):sub(1,7)=="discard"then rL=true end
if eD:IsA("TextLabel")then local kR=eD.Text:lower()if kR:find("crate",1,true)or kR:find("can contain",1,true)or kR:find("cost",1,true)then rM=true end
end if rL and rM then return dj end end dj=dj.Parent end end function j.findWin()if j.win and j.win.Parent then return j.win end
local rN=K:FindFirstChildOfClass("PlayerGui")if not rN then return nil end for KJ,hb in ipairs(rN:GetDescendants())do
if hb:IsA("GuiButton")and not hb:FindFirstAncestor("SABFarmGui")and g8(hb):sub(1,4)=="open"then local kS=BA(hb)
if kS then j.win=kS return kS end end end end local function BB(BC)for KK,hc in ipairs(BC:GetDescendants())do
if hc:IsA("GuiButton")then local rO,kT=g8(hc),hc.Name:lower()if rO=="x"or rO=="close"or kT=="x"or kT:find("close",1,true)or kT:find("exit",1,true)then return hc end
end end end j.onShow=function()j.win=nil j.findWin()end j.onGone=function(BD)task.wait(BD and 4 or 1.2)if j.on or j.waiting then return end
local hd=j.findWin()if not hd or not kH(hd)then return end local rP=BB(hd)if rP and rq(rP,function()return not kH(hd)end)then return end
D("the crate window is still open - tap its X")end end local function eE(he)if not kQ()then return false end local rQ=z()-(j.openedAt or 0)
if rQ<0.6 then ah(0.6-rQ)end local kU=j.title local BE,BF=Bo()local rR=he and BE or BF if not rR then j.lastFail=z()
c.crateFails=c.crateFails+1 D(("crate: no %s button found in %s"):format(he and"Open"or"Discard",kU))return false
end local BG=ad()local BH,KL=rq(rR,function()return(not j.on)or(ad()~=nil and ad()~=BG)end)if not BH then j.lastFail=z()
c.crateFails=c.crateFails+1 D("crate: could not press "..(he and"Open"or"Discard").." (no working tap method)")
return false end c.crateFails=0 if he then c.crates=c.crates+1 ao(function()return ad()~=nil end,1.5)local rS=ad()
D(("OPENED %s -> %s"):format(kU,rS and am(T(rS))or"?"))else D("discarded "..kU.." (nothing ticked in it)")end
return true end j.calls={}function j.saw(BI,...)local BJ=select("#",...)j.calls[#j.calls+1]={t=z(),m=BI,n=BJ,args={...},data=j.data,
crate=j.data and j.data.name,title=j.title,rar=j.data and j.data.rarity}if#j.calls>12 then table.remove(j.calls,1)end
end function j.slot(aI,bt)local bQ=type(aI)if(bQ=="string"or bQ=="number")and type(bt.data)=="table"then for rT,kV in pairs(bt.data)do
if kV==aI and type(rT)=="string"and(type(kV)=="string"or type(kV)=="number")then return{__slot="f:"..rT}end end
end if bQ=="string"then if bt.crate and aI==bt.crate then return{__slot="crate"}end if bt.title and aI==bt.title then return{__slot="title"}end
if bt.rar and aI==bt.rar then return{__slot="rarity"}end return aI end if bQ=="number"or bQ=="boolean"or bQ=="nil"then return aI end
if bQ=="table"then local rU={}for BK,rV in pairs(aI)do if type(rV)=="table"then return nil,"nested table"end local BL,rW=j.slot(rV,bt)
if rW then return nil,rW end rU[BK]=BL end return rU end local BM,BN=pcall(function()return aI:IsA("Instance")end)
if BM and BN then if aI==K then return{__slot="player"}end if c.plot and aI==c.plot then return{__slot="plot"}end
local hf=c.plot and c.plot:FindFirstChild("CrateStand")if hf and aI==hf then return{__slot="stand"}end if hf and aI.Parent==hf then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..bQ..")"end function j.resolve(hg)if type(hg)~="table"then return hg end
local aX=hg.__slot if aX and aX:sub(1,2)=="f:"then return j.data and j.data[aX:sub(3)]end if aX=="crate"then return j.data and j.data.name end
if aX=="title"then return(j.data and j.data.title)or j.title end if aX=="rarity"then return j.data and j.data.rarity end
if aX=="player"then return K end if aX=="plot"then return c.plot end if aX=="stand"or aX=="model"then local kW=c.plot and c.plot:FindFirstChild("CrateStand")
if aX=="stand"or not kW then return kW end for KM,rX in ipairs(kW:GetChildren())do if rn(rX.Name)then return rX end end
return nil end local rY={}for BO,BP in pairs(hg)do rY[BO]=j.resolve(BP)end return rY end function j.classify(kX)
if j.directOff then return end local hh={}for KN,kY in ipairs(j.calls)do if kY.t<=kX+0.05 and kX-kY.t<=6 then hh[#hh+1]=kY end
end if#hh==0 then return end if not ao(function()return(j.heldAt or 0)>=kX-1 end,2.5)then return end local eF={}
for KO,eG in ipairs(hh)do local rZ={}for r0=1,eG.n do local BQ,r1=j.slot(eG.args[r0],eG)if r1 then D("crate call has "..r1 .." - keeping the button method")
return end rZ[r0]=BQ end eF[#eF+1]={m=eG.m,n=eG.n,args=rZ}end local kZ=j.learned j.learned={seq=eF,mode=kZ and kZ.mode or nil}
al.dirty=true if not kZ then D(("learned how to open crates directly (%d call%s)"):format(#eF,#eF==1 and""or"s"))end
end function j.replay()local r2=j.learned local r3=ag:FindFirstChild("Remotes")local k0=r3 and r3:FindFirstChild("CrateAction")
if not(r2 and k0)then return false end local r4=table.unpack or unpack j.replaying=true for KP,eH in ipairs(r2 .seq)do
local k1={}for r5=1,eH.n do k1[r5]=j.resolve(eH.args[r5])end task.spawn(function()pcall(function()if eH.m=="InvokeServer"then k0:InvokeServer(r4(k1,1,eH.n))
else k0:FireServer(r4(k1,1,eH.n))end end)end)task.wait(0.2)end j.replaying=false return true end function j.esc(BR)return(BR:gsub("[%%|;=,\n]",function(BS)return("%%%02X"):format(BS:byte())end))end
function j.enc(cw)local hi=type(cw)if hi=="string"then return"s"..j.esc(cw)end if hi=="number"then return"n"..tostring(cw)end
if hi=="boolean"then return cw and"b1"or"b0"end if hi=="nil"then return"z"end if cw.__slot then return"k"..cw.__slot end
local k2={}for BT,BU in pairs(cw)do k2[#k2+1]=j.enc(BT).."="..j.enc(BU)end return"t"..table.concat(k2,",")end
function j.dec(r6)local eI,eJ=r6:sub(1,1),r6:sub(2)local function BV(BW)return(BW:gsub("%%(%x%x)",function(BX)return string.char(tonumber(BX,16))end))end
if eI=="s"then return BV(eJ)end if eI=="n"then return tonumber(eJ)end if eI=="b"then return eJ=="1"end if eI=="k"then return{__slot=eJ}end
if eI=="t"then local r7={}for BY in eJ:gmatch("[^,]+")do local r8,BZ=BY:match("^(.-)=(.*)$")if r8 then local r9=j.dec(r8)
if r9~=nil then r7[r9]=j.dec(BZ)end end end return r7 end return nil end function j.goneOrNew(B0)return function()
if not j.waiting then return true end local r_=ad()return r_~=nil and r_~=B0 end end function j.near()local sa=ag:FindFirstChild("Remotes")
local k3=sa and sa:FindFirstChild("CrateAction")local hj=aq()local k4=c.plot and c.plot:FindFirstChild("CrateStand")
local k5=k4 and k4:FindFirstChild("Spot")if not(k3 and hj and k5)then D(("crate: cannot open %s right now (%s)"):format(tostring(j.title),
not k3 and"no CrateAction remote"or not hj and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local k6=hj.HumanoidRootPart local hk=k6 .CFrame local sb,k7=j.title,"no answer"local B1=ad()local sc=k4:FindFirstChild("Holder")
local function sd()if not sc then return j.waiting or j.on end for KQ,B2 in ipairs(sc:GetChildren())do if B2:IsA("Model")then return true end end
return false end for B3=1,3 do if not(j.waiting or j.on)or not sd()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end if(k6 .Position-k5 .Position).Magnitude>8 then ct(k5,j.prompt)end ah(0.12+0.15*B3)
local a_={}j.replaying=true task.spawn(function()a_.ok,a_.v=pcall(function()return k3:InvokeServer("open")end)
a_.done=true end)ao(function()return a_.done end,6)j.replaying=false local cx=a_.v if a_.done and a_.ok and type(cx)=="table"and cx.ok then
c.crates,j.fails,j.nearFails=c.crates+1,0,0 j.waiting,j.on,j.quietUntil=false,false,z()+4 D(("OPENED %s -> %s (no window)"):format(sb,cx.prize and am(T(tostring(cx.prize)))or"?"))
ao(function()local se=ad()return se~=nil and se~=B1 end,1.5)if(k6 .Position-hk.Position).Magnitude>8 then pcall(function()aE(hj,hk.Position,hk.Position+hk.LookVector)end)end
return true,"opened"end k7=(a_.done and a_.ok and type(cx)=="table")and tostring(cx.reason or"refused, no reason given")
or(a_.done and("error: "..tostring(cx))or"no answer in 6s")ah(0.3)if not sd()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end end j.nearFails=(j.nearFails or 0)+1 D(("crate: the server would not open %s next to the stand (%s)"):format(sb,k7))
return false,k7 end j.GIVEUP=600 function j.drop()local sf=ag:FindFirstChild("Remotes")local sh=sf and sf:FindFirstChild("CrateAction")
local sj=c.plot and c.plot:FindFirstChild("CrateStand")local k8=sj and sj:FindFirstChild("Spot")local sk=aq()
if k8 and sk and(sk.HumanoidRootPart.Position-k8 .Position).Magnitude>8 then ct(k8,j.prompt)ah(0.3)end local k9,bu=false,nil
if sh then k9,bu=pcall(function()return sh:InvokeServer("discard")end)end D(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(j.title),math.floor(j.GIVEUP/60),(k9 and type(bu)=="table"and bu.ok)and"done"or("answer: "..tostring(type(bu)=="table"and(bu.reason or bu.ok)or bu))))
j.waiting,j.on,j.quietUntil=false,false,z()+4 j.summonFails,j.nearFails,j.lastFail,j.at,j.prompt=0,0,0,nil,nil
if not(k9 and type(bu)=="table"and bu.ok)then eE(false)end end function j.smart()local k_=j.title if(j.nearFails or 0)<3 then
local B4=j.near()if B4 then return true end if j.nearFails>=3 then D("opening next to the stand failed 3 times - trying the older ways")end
end local cy=j.learned if cy then local la=ad()if j.on then j.replay()if ao(j.goneOrNew(la),3.5)then c.crates=c.crates+1
D("OPENED "..k_.." (direct)")return true end else if cy.mode~="window"then j.replay()if ao(j.goneOrNew(la),3.5)then
c.crates,j.fails=c.crates+1,0 if cy.mode~="direct"then cy.mode,al.dirty="direct",true D("crates now open directly - the window never comes up")
end D("OPENED "..k_.." (direct, no window)")return true end end if kQ()then j.replay()if ao(j.goneOrNew(la),3.5)then
c.crates,j.fails=c.crates+1,0 if cy.mode~="window"then cy.mode,al.dirty="window",true D("crates need their window up first - it shows briefly")
end D("OPENED "..k_.." (direct, window up)")return true end end end j.fails=(j.fails or 0)+1 j.lastBad,j.learned,al.dirty=cy,nil,true
if j.fails>=3 then j.directOff=true D("direct crate opening failed 3 times - using the button for now")else D("the learned crate call did not work - back to pressing Open")
end end return eE(true)end function E.snap()return{rules=K:GetAttribute("AutoRollRules"),stop=K:GetAttribute("AutoRollStop"),
on=K:GetAttribute("AutoRollOn"),main=K:GetAttribute("AutoRoll")}end E.cache={}function E.watchCache()E.cache=E.snap()
for B5,sl in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do W(K:GetAttributeChangedSignal(sl):Connect(function()E.cache[B5]=K:GetAttribute(sl)end))
end end function E.isOn()return K:GetAttribute("AutoRollOn")==true end function E.saw(B6,...)local hl=E.cache
local B7={m=B6,n=select("#",...),args={...},before={rules=hl.rules,stop=hl.stop,on=hl.on,main=hl.main}}task.delay(1.5,function()
if c.alive then pcall(E.learnOne,B7)end end)end function E.learnOne(eK)local aC,eL=E.snap(),eK.before local hm=(aC.rules~=eL.rules)or(aC.stop~=eL.stop)
local sm=(aC.on~=eL.on)or(aC.main~=eL.main)if not hm and not sm then return end local sn={}for so=1,eK.n do local aQ=eK.args[so]
local cz=type(aQ)if cz=="string"and aQ~=""and aQ==aC.rules then aQ={__slot="rules"}elseif cz=="string"and aQ~=""and hm and aQ==aC.stop and aC.stop~=eL.stop then aQ={__slot="stop"}
elseif cz=="table"then local sp={}for B8,dk in pairs(aQ)do if type(dk)=="table"or(type(dk)=="userdata")then E.msg="Auto Roll sends something I cannot repeat"return
end sp[B8]=(type(dk)=="string"and dk~=""and dk==aC.rules)and{__slot="rules"}or dk end aQ=sp elseif cz~="string"and cz~="number"and cz~="boolean"and cz~="nil"then
if aQ==K then aQ={__slot="player"}else E.msg="Auto Roll sends something I cannot repeat"return end end sn[so]=aQ
end local dl={m=eK.m,n=eK.n,args=sn}if hm then local lb=false for B9=1,dl.n do local eM=dl.args[B9]if type(eM)=="table"and eM.__slot=="rules"then lb=true end
if type(eM)=="table"and not eM.__slot then for KR,sq in pairs(eM)do if type(sq)=="table"and sq.__slot=="rules"then lb=true end end
end end if lb then E.rec.rules={dl}else table.insert(E.rec.rules,dl)if#E.rec.rules>60 then table.remove(E.rec.rules,1)end
end end if sm then if aC.on==true then E.rec.on=dl else E.rec.off=dl end e.AutoRoll=(aC.on==true)end if aC.rules and aC.rules~=""then e.ARrules,e.ARstop=aC.rules,aC.stop or""end
al.dirty=true E.msg=""D(("learned an Auto Roll %s message"):format(hm and"choices"or(aC.on and"on"or"off")))end
function E.resolve(dm)if type(dm)~="table"then return dm end if dm.__slot=="rules"then return e.ARrules~=""and e.ARrules or K:GetAttribute("AutoRollRules")end
if dm.__slot=="stop"then return e.ARstop~=""and e.ARstop or K:GetAttribute("AutoRollStop")end if dm.__slot=="player"then return K end
local sr={}for B_,Ca in pairs(dm)do sr[B_]=E.resolve(Ca)end return sr end function E.replay(ss,Cb)local su=table.unpack or unpack
for KS,eN in ipairs(Cb)do local lc={}for sv=1,eN.n do lc[sv]=E.resolve(eN.args[sv])end E.replaying=true pcall(function()
if eN.m=="InvokeServer"then task.spawn(function()pcall(function()ss:InvokeServer(su(lc,1,eN.n))end)end)else ss:FireServer(su(lc,1,eN.n))end
end)E.replaying=false task.wait(0.25)end end function E.apply(sx,Cc)if E.busy or not c.alive then return end E.busy=true
pcall(function()local sy=ag:FindFirstChild("Remotes")local ld=sy and sy:FindFirstChild("AutoRollAction")if not ld then E.msg="this game has no AutoRollAction"return end
local bR=e.AutoRoll if bR and e.ARrules~=""and K:GetAttribute("AutoRollRules")~=e.ARrules then if#E.rec.rules==0 then
E.msg="pick your Auto Roll choices once in the game's menu so I can learn them"D(E.msg)else E.replay(ld,E.rec.rules)
if ao(function()return K:GetAttribute("AutoRollRules")==e.ARrules end,4)then D("Auto Roll choices put back")else
E.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"D(E.msg)end end end if bR==E.isOn()or(not bR and not Cc)then return end
local hn=bR and E.rec.on or E.rec.off if not hn then local eO=bR and E.rec.off or E.rec.on local sz=eO~=nil for Cd=1,eO and eO.n or 0 do
if type(eO.args[Cd])=="boolean"then sz=false end end if sz then hn=eO end end if not hn then E.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(bR and"on"or"off")
D(E.msg)return end E.replay(ld,{hn})if ao(function()return E.isOn()==bR end,4)then E.msg=""D(("Auto Roll switched %s%s"):format(bR and"ON"or"OFF",sx and(" ("..sx..")")or""))
else E.msg="Auto Roll did not switch - do it once in the game so I can relearn it"D(E.msg)end end)E.busy=false
end o.HS=game:GetService("HttpService")o.uid=(function()local Ce,Cf=pcall(function()return K.UserId end)return Ce and Cf or 0 end)()
o.buyMsg,o.wishMsg,o.wishN="","",0 function o.info()if o.I then return o.I end local Cg,le=pcall(function()return require(ag:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if Cg and type(le)=="table"and type(le.Pets)=="table"then o.I=le end return o.I end function o.order()if o.list then return o.list end
local bS=o.info()if not bS then return{}end local cA={}if type(bS.Order)=="table"and#bS.Order>0 then for KT,sA in ipairs(bS.Order)do if bS.Pets[sA]then cA[#cA+1]=sA end end
else for Ch in pairs(bS.Pets)do cA[#cA+1]=Ch end table.sort(cA,function(Ci,Cj)return(bS.Pets[Ci].price or 0)<(bS.Pets[Cj].price or 0)end)
end o.list=cA return cA end function o.nice(sB,lf)local sC=o.info()local sD=sC and sC.Pets[sB]return((lf and lf~="")and(lf.." ")or"")..(sD and sD.displayName or tostring(sB))
end function o.data()local ho=K:GetAttribute("PetsData")if type(ho)~="string"then return nil end if ho==o.rawD then return o.lastD end
local Ck,eP=pcall(function()return o.HS:JSONDecode(ho)end)eP=(Ck and type(eP)=="table")and eP or nil o.rawD,o.lastD=ho,eP
return eP end function o.pen()return ag:FindFirstChild("PetMeadowSpawns")end function o.srv()return ak:GetServerTimeNow()end
function o.money()local lg=K:FindFirstChild("MoneyValue")if lg and type(lg.Value)=="number"then return lg.Value end
return bm()or 0 end function o.wishes()local sE=o.pen()local sF=sE and sE:GetAttribute("Wishes")local lh,sG={},o.srv()
if type(sF)~="string"then return lh end local Cl,sH=pcall(function()return o.HS:JSONDecode(sF)end)if Cl and type(sH)=="table"then
for Cm,li in pairs(sH)do if type(li)=="number"and li>sG then lh[Cm]=li-sG end end end return lh end function o.call(...)
local sI=ag:FindFirstChild("Remotes")local sJ=sI and sI:FindFirstChild("PetRequest")if not sJ then return nil end
local sK=table.pack(...)local cB={}task.spawn(function()cB.ok,cB.v=pcall(function()return sJ:InvokeServer(table.unpack(sK,1,sK.n))end)
cB.done=true end)local Cn=z()while not cB.done and z()-Cn<6 do task.wait(0.05)end if cB.done and cB.ok then return cB.v end
return nil end function o.want(Co)return e.Pets[Co]end function o.closeNaming(lj)local sM=pcall(function()local sL=K:FindFirstChild("PlayerScripts")
local Cp=sL and sL:FindFirstChild("Naming",true)require(Cp).close()end)ah(0.5)if lj.Visible then pcall(function()local sN=lj:FindFirstChild("NameBox",true)if sN then sN:ReleaseFocus()end end)
lj.Visible=false sM=false end return sM end function o.skipNaming()o.namingUntil=z()+10 if o.namingOn then return end
o.namingOn=true task.spawn(function()while c.alive and z()<o.namingUntil do local sO=K:FindFirstChildOfClass("PlayerGui")
local sP=sO and sO:FindFirstChild("MainGui")local hp=sP and sP:FindFirstChild("PetNameGui")if hp and hp.Visible then
ah(0.4)if hp.Visible then o.namingShut=(o.namingShut or 0)+1 pcall(o.closeNaming,hp)break end end ah(0.25)end
o.namingOn=false end)end function o.buyTick()if not e.PetBuy then o.buyMsg="auto adopt is off"return end local lk,sQ,hq=o.info(),o.pen(),o.data()
if not(lk and sQ and hq)then o.buyMsg="pet data not loaded yet"return end o.tryAt=o.tryAt or{}local eQ,ll=#(hq.pets or{}),tonumber(hq.maxOwned)or 60
local Cq,sR,eR=o.srv(),{},nil for KU,aY in ipairs(sQ:GetChildren())do sR[aY.Name]=true local cC,hr=aY:GetAttribute("Pet"),aY:GetAttribute("Variant")or""
local lm=cC and o.want(cC)if lm and lm.b and lk.Pets[cC]and(not lm.g or hr=="Big")and y.wantMore(cC,hr,hq)and not aY:GetAttribute("A_"..o.uid)
and(tonumber(aY:GetAttribute("ExpiresAt"))or 0)>Cq+1 and z()>=(o.tryAt[aY.Name]or 0)then local eS,sS=o.nice(cC,hr),lk.Pets[cC].price or 0
if eQ>=ll then eR=("%s is in the pen, but you have %d/%d pets"):format(eS,eQ,ll)o.tryAt[aY.Name]=z()+15 elseif o.money()<sS then
eR=("%s is in the pen - need $%s"):format(eS,av(sS))o.tryAt[aY.Name]=z()+5 else o.tryAt[aY.Name]=z()+8 local bT=o.call("adopt",aY.Name)
if type(bT)=="table"and bT.ok then eQ=eQ+1 o.buys=(o.buys or 0)+1 o.recent=o.recent or{}local Cr=type(bT.pet)=="table"and bT.pet or{}
table.insert(o.recent,{id=tostring(Cr.id or("?"..z())),name=cC,variant=hr,at=z()})if#o.recent>30 then table.remove(o.recent,1)end
D("ADOPTED "..eS)o.skipNaming()eR="adopted "..eS else local sT=type(bT)=="table"and tostring(bT.reason or"no reason given")or"no answer"
D(("adopt %s failed: %s"):format(eS,sT))eR="adopt failed: "..sT if type(bT)=="table"and bT.bagFull then o.tryAt[aY.Name]=z()+60 end
end end end end for sU in pairs(o.tryAt)do if not sR[sU]then o.tryAt[sU]=nil end end o.buyMsg=eR or("watching the pen (%d/%d pets)"):format(eQ,ll)
end function o.stacks()local sV=o.pen()local Cs=sV and sV:GetAttribute("WishStacks")local Ct,sW=pcall(function()return o.HS:JSONDecode(Cs)end)
return(Ct and type(sW)=="table")and sW or{}end function o.stackTick(Cu,Cv)local hs=o.info()local sX=(type(hs.Wish)=="table"and tonumber(hs.Wish.maxStacks))or 1
if sX<=1 then return end local Cw=o.stacks()o.stackTry=o.stackTry or{}for KV,aZ in ipairs(o.order())do local sY=o.want(aZ)
local ht=tonumber(Cw[aZ])or 1 if sY and sY.w and Cu[aZ]and ht<sX and y.wantMore(aZ,"",Cv)and z()>=(o.stackTry[aZ]or 0)then
local Cx,hu=pcall(hs.wishPrice,aZ,ht+1)hu=Cx and tonumber(hu)or((hs.Pets[aZ].price or 0)*2*3^ht)o.stackTry[aZ]=z()+5
if hu<=o.money()*0.01 then local sZ=o.call("wish",aZ)if type(sZ)=="table"and sZ.ok then o.wishN=o.wishN+1 D(("WISH x%d on %s ($%s)"):format(ht+1,o.nice(aZ),av(hu)))
else o.stackTry[aZ]=z()+60 end return end end end end function o.wishTick()if not e.PetWish then o.wishMsg="auto wish is off"return end
local hv=o.info()if not(hv and o.pen())then o.wishMsg="pet data not loaded yet"return end o.wishTry,o.wishWhy=o.wishTry or{},o.wishWhy or{}
local bU,ln,bV=o.wishes(),0,nil local Cy=(type(hv.Wish)=="table"and hv.Wish.cashShare)or 2 local s0=o.data()for KW,aF in ipairs(o.order())do
local s1=o.want(aF)if s1 and s1 .w and y.wantMore(aF,"",s0)then ln=ln+1 if not bU[aF]and z()>=(o.wishTry[aF]or 0)then
local lo=tonumber(K:GetAttribute("PetWishCredits"))or 0 local lp=math.floor((hv.Pets[aF].price or 0)*Cy)if lo<=0 and o.money()<lp then
o.wishTry[aF]=z()+10 bV=("need $%s to wish for %s"):format(av(lp),o.nice(aF))o.wishWhy[aF]=bV else o.wishTry[aF]=z()+3
local Cz=lo>0 and"wishCredit"or"wish"local hw=o.call(Cz,aF)if type(hw)=="table"and hw.ok then o.wishN,o.wishWhy[aF]=o.wishN+1,nil
D(("WISHED for %s (%s)"):format(o.nice(aF),lo>0 and"free wish"or("$"..av(lp))))else local lq=type(hw)=="table"and tostring(hw.reason or"no reason given")or"no answer"
if lq:lower():find("already",1,true)then o.wishTry[aF]=z()+2 else D(("wish %s failed: %s"):format(o.nice(aF),lq))bV="wish failed: "..lq end
end end end end end pcall(o.stackTick,bU,s0)if not bV then for KX,hx in ipairs(o.order())do local s2=o.want(hx)
if s2 and s2 .w and not bU[hx]and o.wishWhy[hx]then bV=o.wishWhy[hx]break end end end if not bV then local dn={}
for KY,eT in ipairs(o.order())do local s3=o.want(eT)local s4=tonumber(o.stacks()[eT])or 1 if s3 and s3 .w and bU[eT]then dn[#dn+1]=("%s%s %dm"):format(o.nice(eT),s4>1 and(" x"..s4)or"",math.ceil(bU[eT]/60))end
end local hy for KZ,hz in ipairs(o.order())do local s5=o.want(hz)if s5 and s5 .w and bU[hz]and(not hy or bU[hz]<hy)then hy=bU[hz]end
end bV=ln==0 and"no pet has WISH ticked"or(#dn==0 and"running: none yet")or(#dn<=3 and("running: "..table.concat(dn,", ")))
or("%d running, the next one ends in %dm"):format(#dn,math.ceil((hy or 0)/60))end o.wishMsg=bV end A.switches,A.glazed,A.finished=0,0,0
A.done,A.doneN,A.later={},0,{}function A.teams()local lr=o.data()return(lr and lr.teams)or{},lr end function A.current(dp)
dp=dp or o.data()if not dp then return""end local s6={}for K0,CA in ipairs(dp.equipped or{})do s6[tostring(CA)]=true end
for K1,s7 in ipairs(dp.teams or{})do local s8=s7 .pets or{}local ls=#s8==#(dp.equipped or{})if ls then for K2,CB in ipairs(s8)do if not s6[tostring(CB)]then ls=false break end end end
if ls then return s7 .name end end return""end function A.equip(lt)local CC,CD=A.teams()local lu for CE,CG in ipairs(CC)do if CG.name==lt then lu=CE break end end
if not lu then A.msg="no saved team called "..tostring(lt)return false end if A.current(CD)==lt then return true end
for K3=1,4 do local s9=o.call("teamEquip",lu)if type(s9)=="table"and s9 .ok then A.switches=A.switches+1 return true
end task.wait(0.4)end return false end function A.left(CH)local s_=CH:FindFirstChild("SquishyPlaceHolder")local ta=s_ and s_:FindFirstChild("TimerGui")
local tb=ta and ta:FindFirstChildWhichIsA("TextLabel",true)local lv=tb and tb.Text if type(lv)~="string"or lv:find("-",1,true)then return nil end
local lw,td,te=lv:match("^%s*(%d+):(%d+):?(%d*)%s*$")if not lw then return nil end local tf=te~=""and(tonumber(lw)*3600+tonumber(td)*60+tonumber(te))or(tonumber(lw)*60+tonumber(td))
return tf>0 and tf or nil end function A.waxes()local eU={}local th=c.plot and c.plot:FindFirstChild("WaxStations")
if not th then return eU end local ti=o.srv()for K4,ba in ipairs(th:GetChildren())do local lx=tonumber(ba:GetAttribute("PourEnd"))
local tj=ba:GetAttribute("PourOwner")if ba:GetAttribute("HasSquishy")and ba:GetAttribute("PourId")and(tj==nil or tj==o.uid)then
local ly=A.left(ba)local tk=ly and(ti+ly)or((lx and lx>ti)and lx or nil)if tk then local tl,tm=ba:FindFirstChild("SquishyPlaceHolder"),"?"
if tl then for K5,tn in ipairs(tl:GetChildren())do if tn:IsA("Model")then tm=tn.Name break end end end local CI=tostring(ba:GetAttribute("Helpers")or"")
local lz=0 for K6 in CI:gmatch("%d+")do lz=lz+1 end eU[#eU+1]={st=ba,ends=tk,sure=ly~=nil,id=ba:GetAttribute("PourId"),name=tm,helps=lz,
long=ba:GetAttribute("PourLong")==true}end end end table.sort(eU,function(CJ,CK)return CJ.ends<CK.ends end)return eU
end function A.glazeCount()local to=ag:FindFirstChild("Remotes")local tp=to and to:FindFirstChild("EditStack")
if not tp then return nil end local CL,eV=pcall(function()return tp:InvokeServer("State",nil)end)if not(CL and type(eV)=="table"and type(eV.state)=="table")then return nil end
local lA,lB=0,{}for K7,hA in ipairs(eV.state.entries or{})do if hA.glaze and hA.glaze~=""then lA=lA+1 lB[hA.glaze]=(lB[hA.glaze]or 0)+1 end
end return lA,lB,#(eV.state.entries or{}),eV.state.capacity end function A.finishedOne(hB,tq)A.finished=A.finished+1
task.wait(2)local lC,CM,tr,CN=A.glazeCount()if lC and tq and lC>tq then A.glazed=A.glazed+1 local lD={}for CO,CP in pairs(CM)do lD[#lD+1]=CO.." "..CP end
D(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(am(T(hB.name)),hB.st.Name,lC,table.concat(lD,", ")))
else D(("wax done on station %s: %s, no glaze%s"):format(hB.st.Name,am(T(hB.name)),tr and(" (stack "..tr.."/"..tostring(CN)..")")or""))
end end function A.tick()A.list=A.waxes()if A.editing and z()-(A.editingSince or z())>120 then A.editing=false end
if A.editing then A.msg="rebuilding teams..."return end if not e.Teams then A.want,A.msg="","auto teams is off"return end
local cD=o.srv()local aJ=A.glazeFor if aJ then local eW=aJ.st local ts=eW.Parent and eW:GetAttribute("HasSquishy")and eW:GetAttribute("PourId")==aJ.id
local tt=ts and A.left(eW)if tt then aJ.ends=cD+tt end if not ts then A.glazeFor,A.afterUntil=nil,z()+1.5 if not A.done[aJ.id or"?"]then
A.done[aJ.id or"?"],A.doneN=true,A.doneN+1 if A.doneN>400 then A.done,A.doneN={[aJ.id or"?"]=true},1 end local CQ=aJ.before
task.spawn(function()pcall(A.finishedOne,aJ,CQ)end)end elseif aJ.ends-cD>e.GlazeLead*3+60 or cD>aJ.ends+90 then
A.glazeFor,A.afterUntil=nil,z()+1.5 A.later[aJ.id or"?"]=z()+120 D(("station %s is not finishing yet (%s left) - glaze team off again"):format(eW.Name,A.clock(aJ.ends-cD)))
end end if e.TeamGlaze~=""and not A.glazeFor then local CS=A.speedRatio(e.TeamGlaze)for K8,cE in ipairs(A.list)do
if cE.sure and(cE.ends-cD)*CS[cE.long and 2 or 1]<=e.GlazeLead and z()>=(A.later[cE.id or"?"]or 0)and not A.done[cE.id or"?"]then
A.glazeFor=cE task.spawn(function()cE.before=A.glazeCount()end)break end end end local aK,eX="",""local dq=e.SnapGlaze~=false and q.snapAt and(q.snapAt-cD)
if dq and dq<-8 then q.snapAt,dq=nil,nil end if e.TeamGlaze~=""and dq and dq<=20 then aK,eX=e.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(dq)))
elseif e.TeamGlaze~=""and(A.glazeFor or z()<(A.afterUntil or 0))then aK,eX=e.TeamGlaze,A.glazeFor and(" - station "..A.glazeFor.st.Name.." finishes soon")or""
elseif e.TeamWax~=""and(A.placing or A.aboutToPlace())then aK,eX=e.TeamWax," - placing a butter"elseif e.TeamFull~=""and A.allBusy()then
aK,eX=e.TeamFull," - every station is busy"else aK=e.TeamNormal end A.want=aK local eY=A.current()A.cur=eY if aK~=""and eY~=aK and z()>=(A.nextTry or 0)then
A.nextTry=z()+1.1 if A.equip(aK)then D("team: "..aK..eX)else A.nextTry=z()+3 end end local lE=A.list[1]A.msg=("on: %s%s | next wax done %s"):format(eY~=""and eY or"(not a saved team)",(aK~=""and aK~=eY)and(" -> "..aK)or"",
lE and("in "..A.clock(lE.ends-cD).." (st "..lE.st.Name..")")or"- none running")end function A.clock(bW)bW=math.max(0,math.floor(bW))
if bW>=3600 then return("%d:%02d:%02d"):format(math.floor(bW/3600),math.floor((bW%3600)/60),bW%60)end return("%d:%02d"):format(math.floor(bW/60),bW%60)
end function A.allBusy()local CT,CU=gp()return CU>0 and CT==0 end function A.aboutToPlace()if not c.running then return false end
local eZ=ad()if not(eZ and aP(eZ))then return false end if(e.NoWax and not q.isLimited(eZ)and not(type(e.WaxOk)=="table"and e.WaxOk[T(eZ)]))or(q.isLimited(eZ)and not q.limitedHere())then return false end
local CV=gp()return CV>0 end function A.mult(tu,CW,tv)return{(1+tu)*(1+tv),(1+tu+CW)*(1+tv)}end function A.speedNow()
local function lF(CX)return tonumber(K:GetAttribute(CX))or 0 end return A.mult(lF("PetWaxSpeed"),lF("PetLongWax"),lF("PetSocialWax"))
end function A.speedOf(CY)local CZ,tw=A.teams()if not tw then return nil end for K9,tx in ipairs(CZ)do if tx.name==CY then
local lG={}for K_,C0 in ipairs(tx.pets or{})do for La,ty in ipairs(tw.pets or{})do if tostring(ty.id)==tostring(C0)then lG[#lG+1]=ty break end end
end local tz=y.caps()local tA,C1=y.stats(lG)return A.mult(math.min(tA.waxSpeed or 0,tz.waxSpeed or 0.25),math.min(tA.longWax or 0,tz.longWax or 0.3),C1 .socialWax or 0)
end end return nil end function A.speedRatio(C2)local tB,lH=A.speedNow(),A.speedOf(C2)if not lH then return{1,1}end
return{tB[1]/lH[1],tB[2]/lH[2]}end function A.glazeSoon()return e.Teams and e.TeamGlaze~=""and(A.glazeFor~=nil or z()<(A.afterUntil or 0))
end y.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
y.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}y.buildMsg,y.fuseMsg,y.fused,y.builds="","",0,0
function y.needFor(C3)local lI=o.info()if lI and type(lI.fuseNeed)=="function"then local C4,lJ=pcall(lI.fuseNeed,K,C3 or"")
if C4 and tonumber(lJ)and tonumber(lJ)>=2 then return tonumber(lJ)end end if K:GetAttribute("FusePass")==true or K:GetAttribute("FusePass4")==true then return 3 end
if K:GetAttribute("FusePass5")==true then return 5 end return 7 end function y.need()return y.needFor("")end function y.unit(tC)
if tC=="Huge"then return y.needFor("")*y.needFor("Big")end if tC=="Big"then return y.needFor("")end return 1 end
function y.nextOf(tD)return(tD==""and"Big")or(tD=="Big"and"Huge")or nil end y.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}y.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function y.hcaps()local lK=o.info()return(lK and type(lK.HugeCaps)=="table")and lK.HugeCaps or y.HCAPS end function y.cosmic()local lL=o.info()return(lL and type(lL.CosmicCaps)=="table")and lL.CosmicCaps or{StarWhale=0.1}end
function y.slots()local tE=o.data()return tonumber(tE and tE.slots)or(3+(tonumber(K:GetAttribute("PetEquipBought"))or 0))
end function y.caps()local lM=o.info()return(lM and type(lM.Caps)=="table")and lM.Caps or y.CAPS end function y.value(tF,cF)
local hC=o.info()local cG=hC and hC.Pets[tF]if not(cG and type(cG.boost)=="table")then return nil end local cH
if type(hC.boostValue)=="function"then local C5,C6=pcall(hC.boostValue,tF,(cF~=""and cF)or nil)cH=C5 and tonumber(C6)or nil
end if not cH then local e0=cG.boost.value or 0 cH=e0 if cF=="Big"or cF=="Huge"then local tG=e0*(cF=="Huge"and 1.75 or 1.5)
cH=y.ROUND[cG.boost.kind]and math.max(e0+(cF=="Huge"and 2 or 1),math.floor(tG+0.5))or tG if cF=="Huge"and y.ROUND[cG.boost.kind]then cH=math.max(cH,math.max(e0+1,math.floor(e0*1.5+0.5))+1)end
end end return cG.boost.kind,cH,cG.boost.every end function y.stats(C7)local cI,lN,tH,e1={},{},{},{}local C8=y.cosmic()
for Lb,dr in ipairs(C7)do local aw,e2,tI=y.value(dr.name,dr.variant or"")if aw then if dr.variant=="Huge"then tH[y.CAPKEY[aw]or aw]=true end
if aw:sub(1,6)=="social"then lN[aw]=math.max(lN[aw]or 0,e2)elseif aw=="waxStir"or aw=="cashGift"then cI[aw]=(cI[aw]or 0)+e2*60/(tI or 60)
elseif aw=="luckyPull"then cI.luckyPull=(cI.luckyPull or 0)+e2/(tI or 10)else cI[aw]=(cI[aw]or 0)+e2 if C8[dr.name]then e1[aw]=e1[aw]or{}e1[aw][dr.name]=(e1[aw][dr.name]or 0)+e2 end
end end end return cI,lN,tH,e1 end function y.glazeGain(C9,hD)local e3,lO,Lc={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local C_=e3[1]+e3[2]+e3[3]local Da=tonumber(K:GetAttribute("GuildUpGlaze"))or 0 local ds={}for hE=1,3 do ds[hE]=e3[hE]+C9*e3[hE]/C_+(hE==1 and Da or 0)end
local lP={ds[1]*(1-hD),ds[2]*(1-hD)+ds[1]*hD,ds[3]+ds[2]*hD}return lP[1]*(lO[1]-1)+lP[2]*(lO[2]-1)+lP[3]*(lO[3]-1)
end function y.score(hF,Db)local Dc,Dd,De=y.caps(),y.hcaps(),y.cosmic()local hG,hH,Df,tJ=y.stats(Db)local function lQ(lR)return(Df[lR]and Dd[lR])or Dc[lR]or math.huge end
local function bv(hI)local lS,lT=hG[hI]or 0,lQ(hI)local lU=math.min(lS,lT)if tJ[hI]and lS>lT then local lV=0 for Dg,Dh in pairs(tJ[hI])do lV=lV+math.min(Dh,De[Dg]or 0)end
lU=lU+math.min(lS-lT,lV)end return lU end local Di=(1+bv("income"))*(1+(hH.socialIncome or 0))*(1+math.min(hG.cashGift or 0,lQ("cashGiftPerMinute"))/60)
local Dj=1+bv("luck")+(hG.luckyPull or 0)+(hH.socialLuck or 0)local tK=Dj*(1+bv("newFind"))*(1+bv("rollSpeed"))
local e4=math.log(Di)local Dk=math.max(tonumber(K:GetAttribute("WaxStations"))or 18,1)local lW=(1+bv("waxSpeed")+bv("longWax"))*(1+(hH.socialWax or 0))
+math.min(hG.waxStir or 0,lQ("waxStirPerMinute"))/60/Dk local Dl=1-(1-bv("headStart"))*(1-(hH.socialHeadStart or 0))
if hF=="farm"then return e4+0.7*math.log(tK)+(tonumber(e.FarmSpeed)or 0.1)*math.log(lW)end if hF=="full"then return e4+0.4*math.log(lW)+0.02*math.log(tK)end
if hF=="glaze"then return y.glazeGain(bv("glaze"),bv("glazeUp"))+0.001*e4 end if hF=="wax"then return-math.log(1-0.5*Dl)+0.001*e4+0.001*math.log(lW)end
return e4 end function y.kinds(Dm)local tL,lX={},{}for Ld,e5 in ipairs(Dm)do local tM=e5 .name.."|"..(e5 .variant or"")
local bX=tL[tM]if not bX then bX={name=e5 .name,variant=e5 .variant or"",n=0,ids={}}tL[tM]=bX lX[#lX+1]=bX end
bX.n=bX.n+1 bX.ids[#bX.ids+1]=e5 .id end return lX end y.SIZE={[""]=0,Big=1,Huge=2}function y.sizeSum(Dn)local lY=0 for Le,Do in ipairs(Dn)do lY=lY+(y.SIZE[Do.variant or""]or 0)end return lY end
function y.bestKinds(tN,bw,Dp,tO,lZ)local aD,bY={},{}local Dq=not lZ and e.HugeFirst~=false local function l0(Dr)
local tP,e6={},{}for Ds,l1 in ipairs(Dr)do tP[Ds]=bw[l1]e6[l1]=(e6[l1]or 0)+1 end local cJ=y.score(tN,tP)if tO then for Dt,Du in pairs(e6)do cJ=cJ+1e-7*math.min(Du,tO[Dt]or 0)end end
if Dq then for Dv,Dw in pairs(e6)do cJ=cJ+3e-7*Dw*(y.SIZE[bw[Dv].variant]or 0)end end if lZ then for Dx,Dy in pairs(e6)do cJ=cJ-1e-8*Dy*lZ[bw[Dx].variant]end end
return cJ end for Lf=1,Dp do local e7,l2 for hJ=1,#bw do if(bY[hJ]or 0)<bw[hJ].n then aD[#aD+1]=hJ local tQ=l0(aD)
aD[#aD]=nil if not l2 or tQ>l2+1e-12 then e7,l2=hJ,tQ end end end if not e7 then break end bY[e7]=(bY[e7]or 0)+1
aD[#aD+1]=e7 if#bw>40 then task.wait()end end for Lg=1,6 do task.wait()local tR,tS=false,l0(aD)for l3=1,#aD do
for dt=1,#bw do local hK=aD[l3]if dt~=hK and(bY[dt]or 0)<bw[dt].n then aD[l3]=dt local tT=l0(aD)if tT>tS+1e-9 then bY[hK],bY[dt],tS,tR=bY[hK]-1,(bY[dt]or 0)+1,tT,true
else aD[l3]=hK end end end end if not tR then break end end local tU={}for Dz,DA in ipairs(aD)do tU[Dz]=bw[DA]end
return aD,y.score(tN,tU)end function y.best(DB,DC,DD,hL)hL=hL or{}local l4=y.kinds(DC)local l5={}for tV,DE in ipairs(l4)do for Lh,DF in ipairs(DE.ids)do if hL[tostring(DF)]then l5[tV]=(l5[tV]or 0)+1 end end end
local DG,DH=y.bestKinds(DB,l4,DD,l5)local l6,l7={},{}for Li,DI in ipairs(DG)do local tW,e8=l4[DI],nil for Lj,l8 in ipairs(tW.ids)do if hL[tostring(l8)]and not l6[l8]then e8=l8 break end end
if not e8 then for Lk,tX in ipairs(tW.ids)do if not l6[tX]then e8=tX break end end end l6[e8]=true l7[#l7+1]=tostring(e8)
end return l7,DH end function y.dream()local tY=o.info()if not(tY and type(tY.Pets)=="table")then return nil end
local l9=y.slots()local tZ=y.needFor("").."|"..y.needFor("Big").."|"..l9 .."|"..e.TeamNormal..e.TeamFull..e.TeamGlaze..e.TeamWax..tostring(e.DreamAllHuge).."|"..tostring(e.FarmSpeed)
if y.dreamSig==tZ and y.dreamT then return y.dreamT end if y.dreaming then return y.dreamT end y.dreaming=true
local DO=pcall(function()local hM={}for Ll,DJ in ipairs(o.order())do for Lm,DK in ipairs(e.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do hM[#hM+1]={name=DJ,variant=DK,n=l9,ids={}}end
end local e9,l_={},{}for Ln,hN in ipairs(y.ROLES)do if e[hN[1]]~=""then local DL,DM=y.bestKinds(hN[2],hM,l9,nil,{[""]=1,Big=y.unit("Big"),Huge=y.unit("Huge")})
local ma,hO={},{}for Lo,t0 in ipairs(DL)do ma[t0]=(ma[t0]or 0)+1 end for DN,mb in pairs(ma)do local bZ=hM[DN]
e9[bZ.name]=e9[bZ.name]or{[""]=0,Big=0,Huge=0}e9[bZ.name][bZ.variant]=math.max(e9[bZ.name][bZ.variant],mb)hO[#hO+1]=(mb>1 and(mb.."x ")or"")..o.nice(bZ.name,bZ.variant)
end table.sort(hO)l_[#l_+1]={role=hN[2],team=e[hN[1]],names=hO,score=DM}end end y.dreamT,y.dreamTeams,y.dreamSig=e9,l_,tZ
end)y.dreaming=false if not DO then y.dreamSig=nil end return y.dreamT end function y.owned(hP)local t1,mc={},{}
for Lp,DP in ipairs(hP and hP.arriving or{})do t1[tostring(DP)]=true end for Lq,cK in ipairs(hP and hP.pets or{})do
if not t1[tostring(cK.id)]then mc[#mc+1]={id=tostring(cK.id),name=cK.name,variant=cK.variant or"",named=cK.named or(cK.nickname and cK.nickname~="")}
end end return mc end function y.have(t2,DQ,DR)local bc={[""]=0,Big=0,Huge=0}local t3={}for Lr,e_ in ipairs(y.owned(DQ))do
t3[e_.id]=true if e_.name==t2 and bc[e_.variant]then bc[e_.variant]=bc[e_.variant]+1 end end if DR then for Ls,du in ipairs(o.recent or{})do
if du.name==t2 and not t3[du.id]and z()-du.at<20 and bc[du.variant or""]then bc[du.variant or""]=bc[du.variant or""]+1 end
end end return bc,bc[""]+bc.Big*y.unit("Big")+bc.Huge*y.unit("Huge")end function y.goal(t4)local t5=e.Pets[t4]
if t5 and tonumber(t5 .f)==-1 then return nil,0 end local t6=y.dream()local fa=t6 and t6[t4]if not fa then return nil,0 end
return fa,fa[""]+fa.Big*y.unit("Big")+fa.Huge*y.unit("Huge")end function y.wantMore(md,Lt,t7)if not t7 then return true end
local me=e.Pets[md]if me and(tonumber(me.f)==-1 or me.s)then return true end local DS,DT=y.goal(md)if not DS then return true end
local Lu,DU=y.have(md,t7,true)return DU<DT+y.need()end function y.status(fb,t8)if not t8 then return nil end local t9=e.Pets[fb]
if t9 and tonumber(t9 .f)==-1 then return"KEEP: never fused"end local cL,t_=y.goal(fb)if not cL then return y.dream()and"in no best team: bought as ticked"or nil end
local mf,DV=y.have(fb,t8)local cM={}if cL.Huge>0 then cM[#cM+1]=("Huge %d/%d"):format(mf.Huge,cL.Huge)end if cL.Big>0 then cM[#cM+1]=("Big %d/%d"):format(mf.Big,cL.Big)end
if cL[""]>0 then cM[#cM+1]=("plain %d/%d"):format(mf[""],cL[""])end local DW=y.blocked and y.blocked[fb]and(" | "..y.blocked[fb])or""
return("%s | %d/%d copies%s"):format(table.concat(cM," "),math.min(DV,t_),t_,DW)end function y.wear(mg)local mh={}
for Lv,DX in ipairs(mg)do mh[tostring(DX)]=true end for Lw=1,3 do local dv=o.data()if not dv then return false end
for Lx,ua in ipairs(dv.equipped or{})do if not mh[tostring(ua)]then o.call("unequip",ua)task.wait(0.3)end end
dv=o.data()local ub={}for Ly,DY in ipairs(dv.equipped or{})do ub[tostring(DY)]=true end for Lz,uc in ipairs(mg)do
if not ub[tostring(uc)]then o.call("equip",uc)task.wait(0.3)end end task.wait(0.4)dv=o.data()local mi,ud=0,true
for LA,DZ in ipairs(dv.equipped or{})do mi=mi+1 if not mh[tostring(DZ)]then ud=false end end if ud and mi==#mg then return true end
end return false end function y.saveTeam(ue,uf)if not y.wear(uf)then return false,"could not put the pets on"end
local D0=A.teams()local cN for D1,D2 in ipairs(D0)do if D2 .name==ue then cN=D1 break end end local dw if cN then
dw=o.call("teamSave",cN)else dw=o.call("teamNew")if type(dw)=="table"and dw.ok and dw.index then cN=dw.index task.wait(0.3)
o.call("teamRename",{index=cN,name=ue})end end task.wait(0.4)local mj=o.data()local ug=mj and mj.teams and cN and mj.teams[cN]
if not ug then return false,"the game did not save it"end local uh={}for LB,D3 in ipairs(ug.pets or{})do uh[tostring(D3)]=true end
for LC,D4 in ipairs(uf)do if not uh[tostring(D4)]then return false,"saved, but not with these pets"end end return true
end y.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function y.quiet()
if A.placing or A.glazeSoon()then return false end local D5=o.srv()for LD,D6 in ipairs(A.list or{})do if D6 .ends-D5<(e.GlazeLead or 45)+90 then return false end end
return true end function y.plan()local fc=o.data()if not fc then return{}end local ui={}for LE,D7 in ipairs(fc.arriving or{})do ui[tostring(D7)]=true end
local fd={}for LF,hQ in ipairs(fc.pets or{})do if not ui[tostring(hQ.id)]then fd[#fd+1]={id=tostring(hQ.id),name=hQ.name,variant=hQ.variant or""}end
end local ml={}for LG,uj in ipairs(fd)do ml[uj.id]=uj end local uk=tonumber(fc.slots)or 3 local mm,ul={},{}for LH,hR in ipairs(y.ROLES)do
local fe=e[hR[1]]if fe~=""and not ul[fe]then ul[fe]=true local mn,dx,um={},{},false for LI,uo in ipairs(fc.teams or{})do
if uo.name==fe then for LJ,D8 in ipairs(uo.pets or{})do local mo=ml[tostring(D8)]if mo then mn[mo.id]=true dx[#dx+1]=mo else um=true end
end end end local hS,mp=y.best(hR[2],fd,uk,mn)local mq=y.score(hR[2],dx)local up=#hS==#dx for LK,D9 in ipairs(hS)do if not mn[D9]then up=false end end
local mr={}for LL,D_ in ipairs(hS)do mr[#mr+1]=ml[tostring(D_)]end local Ea=e.HugeFirst~=false and y.sizeSum(mr)>y.sizeSum(dx)and mp>=mq-1e-6
if not up and(um or#dx<math.min(uk,#fd)or mp>mq+1e-4 or Ea)then mm[#mm+1]={team=fe,role=hR[2],ids=hS,gain=mp-mq}
end end end return mm end function y.rebuild(Eb)local uq=y.plan()if#uq==0 then y.buildMsg="teams are already the best your pets allow"return true end
if not y.quiet()then y.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end A.editing,A.editingSince=true,z()
local hT=true local Ef,Eg=pcall(function()for LM,ff in ipairs(uq)do local Ec,Ed=y.saveTeam(ff.team,ff.ids)local ur=o.data()
local ms={}for LN,Ee in ipairs(ff.ids)do for LO,mt in ipairs(ur and ur.pets or{})do if tostring(mt.id)==Ee then ms[#ms+1]=o.nice(mt.name,mt.variant)end
end end if Ec then D(("TEAM %s rebuilt (%s): %s"):format(ff.team,Eb or"pets changed",table.concat(ms,", ")))else hT=false D(("TEAM %s: %s"):format(ff.team,tostring(Ed)))end
end end)A.editing,A.nextTry=false,0 if not Ef then hT=false D("TEAM BUILD ERR "..tostring(Eg))end y.builds=y.builds+1
y.buildMsg=hT and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return hT end
function y.roleScores(us)local b0={}for LP,ut in ipairs(us)do b0[#b0+1]=ut.name..ut.variant end table.sort(b0)
b0=table.concat(b0,",")y.rsCache=y.rsCache or{}if y.rsCache[b0]then return y.rsCache[b0]end local Eh,Ei,mu=y.kinds(us),y.slots(),{}
for LQ,mv in ipairs(y.ROLES)do if e[mv[1]]~=""then local LR,Ej=y.bestKinds(mv[2],Eh,Ei)mu[mv[2]]=Ej end end y.rsN=(y.rsN or 0)+1
if y.rsN>40 then y.rsCache,y.rsN={},0 end y.rsCache[b0]=mu return mu end function y.noLoss(uu,Ek,El,Em)local uv,fg={},{}
for LS,En in ipairs(Ek)do uv[En]=true end for LT,uw in ipairs(uu)do if not uv[uw.id]then fg[#fg+1]=uw end end
fg[#fg+1]={id="new",name=El,variant=Em}local Eo,ux=y.roleScores(uu),y.roleScores(fg)local uy=false for mw,uz in pairs(Eo)do
if(ux[mw]or-math.huge)<uz-1e-6 then return false,mw end if(ux[mw]or 0)>uz+1e-6 then uy=true end end return true,uy
end y.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function y.fuseTick()if not e.AutoFuse or A.editing then return end
local fh=o.data()if not fh then return end local uA=y.owned(fh)local hU,fi={},{}for LU,Ep in ipairs(fh.teams or{})do for LV,Eq in ipairs(Ep.pets or{})do hU[tostring(Eq)]=true end end
for LW,Er in ipairs(fh.equipped or{})do fi[tostring(Er)]=true end y.failUntil,y.blocked=y.failUntil or{},{}for LX,aL in ipairs(o.order())do
local hV=y.goal(aL)if hV then local mx=y.have(aL,fh)for LY,bx in ipairs({"Big",""})do local dy,my=y.nextOf(bx),y.needFor(bx)
local Es=(bx=="Big"and mx.Huge<hV.Huge)or(bx==""and mx.Big<hV.Big+y.needFor("Big")*math.max(0,hV.Huge-mx.Huge))
local fj={}for LZ,mz in ipairs(uA)do if mz.name==aL and mz.variant==bx then fj[#fj+1]=mz end end if Es and#fj>=my and z()>=(y.failUntil[aL..bx]or 0)then
table.sort(fj,function(hW,hX)local uB=(fi[hW.id]and 4 or 0)+(hU[hW.id]and 2 or 0)+(hW.named and 1 or 0)local uC=(fi[hX.id]and 4 or 0)+(hU[hX.id]and 2 or 0)+(hX.named and 1 or 0)
if uB~=uC then return uB<uC end return hW.id<hX.id end)local cO,mA,uD={},{},false for dz=1,my do cO[dz]=fj[dz].id
if fi[cO[dz]]then mA[#mA+1]=cO[dz]end if fi[cO[dz]]or hU[cO[dz]]then uD=true end end local Et,uE=y.noLoss(uA,cO,aL,dy)
if not Et then y.blocked[aL]=("%s waits: it would weaken the %s team now"):format(dy,y.ROLENAME[uE]or tostring(uE))
elseif uD and not y.quiet()then y.blocked[aL]=dy.." fuse waits for a quiet moment"y.fuseMsg=("%s %s waits: a wax finishes soon"):format(dy,o.nice(aL))
return else A.editing,A.editingSince=true,z()for L0,Eu in ipairs(mA)do o.call("unequip",Eu)task.wait(0.3)end local hY=o.call("fuse",{ids=cO})
A.editing,A.nextTry=false,0 if type(hY)=="table"and hY.ok then y.fused=y.fused+1 y.dirtyAt=z()D(("FUSED %d %s -> %s"):format(my,o.nice(aL,bx),o.nice(aL,dy)))
y.fuseMsg=("fused a %s %s"):format(o.nice(aL,dy),os.date("%H:%M"))else y.failUntil[aL..bx]=z()+120 D(("fuse %s failed: %s"):format(o.nice(aL,bx),type(hY)=="table"and tostring(hY.reason or"no reason given")or"no answer"))
end return end end end end end end function y.tick()pcall(y.fuseTick)if not e.AutoBuild or not e.Teams then return end
local uF=o.data()if not uF then return end local cP={}for L1,Ev in ipairs(uF.pets or{})do cP[#cP+1]=tostring(Ev.id)end
table.sort(cP)cP=table.concat(cP,",")if cP~=y.sig then y.sig,y.dirtyAt=cP,z()end local Ew=(y.dirtyAt and z()-y.dirtyAt>8)or z()-(y.lastBuild or 0)>900
if Ew and not A.editing then local Ex=y.rebuild(y.dirtyAt and"pets changed"or"check")if Ex then y.dirtyAt,y.lastBuild=nil,z()end
end end d.bb,d.fx,d.post,d.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}d.watch=setmetatable({},{__mode="k"})
d.mem,d.memPeak,d.fps=0,0,0 function d.isFx(cQ)return cQ:IsA("ParticleEmitter")or cQ:IsA("Trail")or cQ:IsA("Beam")or cQ:IsA("Fire")or cQ:IsA("Smoke")
or cQ:IsA("Sparkles")or cQ:IsA("Light")end function d.muteOne(by)if not e.Lite or not by.Parent then return end
local hZ=(by:IsA("BillboardGui")and d.bb)or(d.isFx(by)and d.fx)or nil if not hZ or hZ[by]~=nil then return end
if hZ==d.fx and d.gameLow and not by:IsA("Beam")then return end hZ[by]=by.Enabled if by.Enabled then by.Enabled=false end
end function d.sweep()if d.sweeping then return end d.sweeping=true pcall(d.sweepRun)d.sweeping=false end function d.sweepRun()
local mB={}for L2,Ey in ipairs({d.bb,d.fx})do for Ez in pairs(Ey)do mB[#mB+1]=Ez end end local uG=os.clock()for EA,fk in ipairs(mB)do
if e.Lite and fk.Parent and fk.Enabled then local EB=d.bb[fk]~=nil and d.bb or d.fx EB[fk]=true fk.Enabled=false
end if EA%200==0 and os.clock()-uG>0.002 then task.wait()uG=os.clock()end end end function d.lite(uH)e.Lite=uH
if uH then task.spawn(function()for EC,ED in ipairs(ak:GetDescendants())do if not e.Lite then return end pcall(d.muteOne,ED)
if EC%600==0 then task.wait()end end end)if not d.addConn then d.queue,d.muteI={},1 d.addConn=W(ak.DescendantAdded:Connect(function(mC)
if e.Lite and(mC:IsA("BillboardGui")or d.isFx(mC))then d.queue[#d.queue+1]=mC end end))end local mD=game:GetService("Lighting")
for L3,fl in ipairs(mD:GetChildren())do if fl:IsA("PostEffect")and fl.Enabled and d.post[fl]==nil then d.post[fl]=true fl.Enabled=false end
end pcall(function()d.oldShadows=d.oldShadows==nil and mD.GlobalShadows or d.oldShadows mD.GlobalShadows=false end)
pcall(function()d.oldDeco=d.oldDeco==nil and ak.Terrain.Decoration or d.oldDeco ak.Terrain.Decoration=false end)
task.spawn(d.extras,true)else d.extras(false)for L4,EE in pairs(d.watch)do pcall(function()EE:Disconnect()end)end
for uI,EF in pairs(d.bb)do pcall(function()if uI.Parent then uI.Enabled=EF end end)end for uJ,EG in pairs(d.fx)do pcall(function()if uJ.Parent then uJ.Enabled=EG end end)end
for uK in pairs(d.post)do pcall(function()if uK.Parent then uK.Enabled=true end end)end d.bb,d.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
d.watch,d.post,d.queue,d.muteI=setmetatable({},{__mode="k"}),{},{},1 local EH=game:GetService("Lighting")if d.oldShadows~=nil then pcall(function()EH.GlobalShadows=d.oldShadows end)d.oldShadows=nil end
if d.oldDeco~=nil then pcall(function()ak.Terrain.Decoration=d.oldDeco end)d.oldDeco=nil end end end function d.fxPatch(uL)
local EI,mE=pcall(function()return require(ag:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not EI or type(mE)~="table"then return end if uL and not d.ceOld then d.ceOld={}for L5,uM in ipairs({"Fireworks","Confetti"})do
local h0=mE[uM]if type(h0)=="table"and type(h0 .Play)=="function"then d.ceOld[uM]=h0 .Play pcall(function()h0 .Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not uL and d.ceOld then for EJ,EK in pairs(d.ceOld)do pcall(function()mE[EJ].Play=EK end)end d.ceOld=nil
end end function d.topsFind()if d.tc then return d.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local mF,h1 for L6,fm in ipairs(getgc(false))do if type(fm)=="function"and(type(islclosure)~="function"or islclosure(fm))then
local EL,uN,uO=pcall(debug.info,fm,"sn")if EL and type(uN)=="string"and uN:find("ToppingCullHandler",1,true)then
if uO=="poll"then mF=fm elseif uO=="retarget"then h1=fm end end end end if not(mF and h1)then return nil end local EM,h2=pcall(debug.getupvalues,h1)
local uP=EM and type(h2)=="table"and h2[3]if type(uP)~="function"or debug.info(uP,"n")~="targetFor"or(h2[1]~=nil and type(h2[1])~="number")then return nil end
d.tc={poll=mF,re=h1}return d.tc end function d.tops(uQ)local aR=d.topsFind()if not aR then return false end if uQ and not aR.old then
local EN,EO=pcall(hookfunction,aR.poll,function()end)if not EN then return false end aR.old=EO pcall(debug.setupvalue,aR.re,1,-1000)
pcall(aR.re)elseif not uQ and aR.old then local EP=type(restorefunction)=="function"and pcall(restorefunction,aR.poll)
if not EP then pcall(hookfunction,aR.poll,aR.old)end aR.old=nil pcall(aR.poll)end return true end d.lit,d.boardsOff={},{}
function d.lights(EQ)local uR=ak:FindFirstChild("Plots")local uS=os.clock()if EQ then for L7,ER in ipairs(uR and uR:GetChildren()or{})do
local uT=ER:FindFirstChild("SkinProps")local uU=uT and uT:FindFirstChild("FairyLights")for L8,uV in ipairs(uU and uU:GetChildren()or{})do
for L9,fn in ipairs(uV:GetChildren())do if fn:IsA("BasePart")and(fn.Name=="Bulb"or fn.Name=="Wire")then d.lit[fn]=uV fn.Parent=nil end
end if os.clock()-uS>0.002 then task.wait()uS=os.clock()end end end for L_,ES in ipairs({"Leaderboards","ClanBoard"})do
local mG=ak:FindFirstChild(ES)if mG then d.boardsOff[mG]=true mG.Parent=nil end end else for ET,uW in pairs(d.lit)do pcall(function()if uW.Parent then ET.Parent=uW end end)end
for uX in pairs(d.boardsOff)do pcall(function()if not uX.Parent then uX.Parent=ak end end)end d.lit,d.boardsOff={},{}
end end d.reel={}function d.rollFx(EU)if EU then local uY=ag:FindFirstChild("Remotes")local uZ=uY and uY:FindFirstChild("SquishyRollAnimation")
if not uZ or type(getconnections)~="function"then return end local EW,EX=pcall(getconnections,uZ.OnClientEvent)
for Ma,h3 in ipairs(EW and EX or{})do local mH=""pcall(function()mH=debug.info(h3 .Function,"s")end)if type(mH)=="string"and mH:find("SquishyHandler",1,true)and not d.reel[h3]then
if pcall(function()h3:Disable()end)then d.reel[h3]=true end end end else for EY in pairs(d.reel)do pcall(function()EY:Enable()end)end
d.reel={}end end d.quiet={}function d.quietPlots(EZ)if not EZ then for Mb,E0 in pairs(d.quiet)do pcall(function()E0:Enable()end)end
d.quiet={}return end if type(getconnections)~="function"then return end local function mI(E1,E2)local E3,E4=pcall(getconnections,E1)
for Mc,h4 in ipairs(E3 and E4 or{})do local mJ=""pcall(function()mJ=debug.info(h4 .Function,"s")end)local mK=h4 .Function
if mK and type(mJ)=="string"and mJ:find(E2,1,true)and not d.quiet[mK]then if pcall(function()h4:Disable()end)then d.quiet[mK]=h4 end
end end end local u0=ak:FindFirstChild("Plots")for Md,h5 in ipairs(u0 and u0:GetChildren()or{})do if h5~=c.plot then
mI(h5:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local u1,u2=h5:FindFirstChild("WaxStations"),h5:FindFirstChild("SquishyStack")
if u1 then mI(u1 .DescendantAdded,"LocalToppingsHandler")end if u2 then mI(u2 .ChildAdded,"LocalToppingsHandler")end
end end end function d.litPrune()for u3,E5 in pairs(d.lit)do if not E5:IsDescendantOf(game)then d.lit[u3]=nil pcall(function()u3:Destroy()end)end
end end function d.passText()local ax=function(E6)return K:GetAttribute(E6)end local mL={}local function b1(E7,E8)mL[#mL+1]=(E7 and"[x] "or"[  ] ")..E8 end
b1(ax("VIP")==true,"VIP: money x1.5, offline +50%")b1(ax("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(ax("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local E9=ax("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(ax("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
b1(ax("FastWax")==true or ax("SuperFastWax")==true,E9 .." (the farm times by the game's own timers)")local u4=(ax("FusePass")==true and"Fuse Pass")or(ax("FusePass4")==true and"Fuse Pass 4")or(ax("FusePass5")==true and"Fuse Pass 5")or nil
b1(u4~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(u4 or"Fuse pass",y.needFor(""),y.needFor("Big")))local h6=o.data()
local E_=tonumber(h6 and h6 .maxOwned)or 60 b1(ax("PetInventory50")==true or ax("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(h6 and#(h6 .pets or{})or 0,E_,(ax("PetInventory50")==true and ax("PetInventory100")==true)and" (both bag passes)"or""))
local u5=tonumber(ax("PetEquipBought"))or 0 b1(u5>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(y.slots(),u5))
local u6=tonumber(ax("PetWishCredits"))or 0 if u6>0 then b1(true,("%d free wishes: used before cash"):format(u6))end
local u7=tonumber(ax("FinishAllCredits"))or 0 if u7>0 then b1(true,("%d finish-all credits (yours to use)"):format(u7))end
return table.concat(mL,"\n")end function d.extras(h7)pcall(d.quietPlots,h7 and c.plot~=nil)pcall(d.fxPatch,h7)
pcall(d.tops,h7)pcall(d.lights,h7)end d.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function d.hideHud(u8)e.HideHud=u8 local mM=K:FindFirstChildOfClass("PlayerGui")if not mM then return end if u8 then
for Me,fo in ipairs(mM:GetChildren())do if fo:IsA("ScreenGui")and not d.MINE[fo.Name]and fo.Enabled then d.hud[fo]=true fo.Enabled=false end
end if not d.hudConn then d.hudConn=W(mM.ChildAdded:Connect(function(fp)if e.HideHud and fp:IsA("ScreenGui")and not d.MINE[fp.Name]then
task.defer(function()if e.HideHud and fp.Enabled then d.hud[fp]=true fp.Enabled=false end end)end end))end else
for u9 in pairs(d.hud)do pcall(function()if u9 .Parent then u9 .Enabled=true end end)end d.hud={}end end d.CAPS={0,30,15,10}
function d.cap(mN)e.FpsCap=mN local u_=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not u_ then return false end return pcall(u_,mN==0 and 60 or mN)end d.unseen=setmetatable({},{__mode="k"})
function d.hideOne(ap)if ap:IsA("BasePart")or ap:IsA("Decal")or ap:IsA("Texture")then if ap.Transparency<1 then d.unseen[ap]=ap.Transparency ap.Transparency=1 end
elseif ap:IsA("BillboardGui")or ap:IsA("SurfaceGui")or ap:IsA("ParticleEmitter")or ap:IsA("Beam")or ap:IsA("Trail")or ap:IsA("Light")or ap:IsA("Fire")or ap:IsA("Smoke")or ap:IsA("Sparkles")then
if ap.Enabled then d.unseen[ap]=true ap.Enabled=false end end end function d.notMine(Fa)return e.HideMine or(c.plot and not Fa:IsDescendantOf(c.plot))end
d.hideQ,d.hideI={},1 d.dropQ,d.dropI,d.dropped,d.dropSeen={},1,0,setmetatable({},{__mode="k"})function d.dropIt(h8)
local mO=h8 .Parent local mP=mO and mO.Name=="SquishyStack"and mO.Parent if mP and mP~=c.plot and c.plot and mP.Parent==c.plot.Parent and not d.dropSeen[h8]then
d.dropSeen[h8]=true d.dropQ[#d.dropQ+1]={h8,z()+3}end end function d.dropScan()local va=c.plot and c.plot.Parent
if not(e.HideBases and va)then return end for Mf,vb in ipairs(va:GetChildren())do local vc=vb~=c.plot and vb:FindFirstChild("SquishyStack")
for Mg,Fb in ipairs(vc and vc:GetChildren()or{})do d.dropIt(Fb)end end end function d.dropStep(Fc)local mQ=d.dropQ
while d.dropI<=#mQ and os.clock()-Fc<0.003 do local mR=mQ[d.dropI]if mR[2]>z()then break end d.dropI=d.dropI+1
if e.HideBases and mR[1].Parent then pcall(function()mR[1]:Destroy()end)d.dropped=d.dropped+1 end end if d.dropI>#mQ then d.dropQ,d.dropI={},1 end
end function d.hideStep()local mS=os.clock()local fq=d.queue if e.Lite and fq and#fq>0 then d.muteI=d.muteI or 1
while d.muteI<=#fq and os.clock()-mS<0.0015 do pcall(d.muteOne,fq[d.muteI])d.muteI=d.muteI+1 end if d.muteI>#fq then d.queue,d.muteI={},1 end
end if d.dropI<=#d.dropQ then pcall(d.dropStep,mS)end local h9=d.hideQ if d.hideI>#h9 then return end while d.hideI<=#h9 and os.clock()-mS<0.004 do
local mT=h9[d.hideI]d.hideI=d.hideI+1 if e.HideBases and mT.Parent and d.notMine(mT)then pcall(d.hideOne,mT)end
end if d.hideI>#h9 then d.hideQ,d.hideI={},1 end end d.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function d.basesMode()return e.HideBases and(e.HideMine and 2 or 1)or 0 end function d.setBases(vd)if e.HideBases then d.bases(false)end
e.HideMine=vd==2 if vd>0 then d.bases(true)end end function d.bases(ve)e.HideBases=ve local mU=ak:FindFirstChild("Plots")
if not mU then return end if ve then task.spawn(function()local mV=0 for Mh,h_ in ipairs(mU:GetChildren())do local vf=h_~=c.plot and c.plot and h_:FindFirstChild("SquishyStack")
for Mi,Fd in ipairs(vf and vf:GetChildren()or{})do d.dropIt(Fd)end if h_~=c.plot or e.HideMine then for Mj,Fe in ipairs(h_:GetDescendants())do
if not e.HideBases then return end pcall(d.hideOne,Fe)mV=mV+1 if mV%600==0 then task.wait()end end end end end)
if not d.basesConn then d.basesConn=W(mU.DescendantAdded:Connect(function(dA)if e.HideBases and d.notMine(dA)then
pcall(d.hideOne,dA)d.hideQ[#d.hideQ+1]=dA if dA.Parent and dA.Parent.Name=="SquishyStack"then d.dropIt(dA)end
end end))end else for mW,vg in pairs(d.unseen)do pcall(function()if not mW.Parent then return end if type(vg)=="number"then mW.Transparency=vg else mW.Enabled=true end
end)end d.unseen=setmetatable({},{__mode="k"})end end function d.blackOn(Ff)local mX=K:FindFirstChildOfClass("PlayerGui")
local bd=mX and mX:FindFirstChild("SABBlack")if not Ff then if bd then bd:Destroy()end return end if bd then return end
bd=Instance.new("ScreenGui")bd.Name,bd.ResetOnSpawn,bd.IgnoreGuiInset,bd.DisplayOrder="SABBlack",false,true,-1000
local dB=Instance.new("Frame")dB.Name,dB.Size,dB.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 dB.BackgroundColor3,dB.BackgroundTransparency=Color3 .new(0,0,0),0
dB.Parent=bd bd.Parent=mX end function d.render(mY)e.NoRender=mY pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not mY)end)
pcall(d.blackOn,mY and e.RenderBlack~=false)end d.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
d.calmed,d.calmedF={},setmetatable({},{__mode="k"})function d.calmScan()if not e.Calm or type(getconnections)~="function"then return 0 end
local Fg=game:GetService("RunService")local mZ=0 for Mk,Fh in ipairs({"RenderStepped","Heartbeat","Stepped"})do
local Fi,vh=pcall(function()return Fg[Fh]end)local vi,m0=false,nil if Fi and vh then vi,m0=pcall(getconnections,vh)end
if vi and type(m0)=="table"then for Ml,ia in ipairs(m0)do local m1=""pcall(function()local vj=getfenv(ia.Function).script m1=vj and vj:GetFullName()or""end)
if m1~=""then for Mm,Fj in ipairs(d.CALM)do if m1:find(Fj,1,true)then local m2=ia.Function if m2 and not d.calmedF[m2]and pcall(function()ia:Disable()end)then
d.calmedF[m2]=true d.calmed[#d.calmed+1]=ia mZ=mZ+1 end break end end end end end end if#d.calmed>200 then local m3={}for Fk=#d.calmed-49,#d.calmed do m3[#m3+1]=d.calmed[Fk]end d.calmed=m3
end return mZ end function d.walker()local Fl,m4=pcall(function()return require(K.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(Fl and type(m4)=="table"and type(m4 .walkTo)=="function")and m4 or nil end function d.walkers(Fm)local vk={}
local Fn,Fo=pcall(debug.getupvalues,Fm.destroy)for Mn,vl in ipairs(Fn and Fo or{})do if type(vl)=="table"then
for ib in pairs(vl)do if type(ib)=="table"and rawget(ib,"model")~=nil and rawget(ib,"position")~=nil then vk[ib]=true end end
end end return vk end function d.walkPatch(vm)local fr=d.walker()if not fr then return 0 end if vm and not d.wkOld then
local vn=fr.walkTo d.wkOld=vn fr.walkTo=function(fs,ft,Fp,m5)local Fq=ft~=nil and pcall(function()return ft.X+ft.Z end)
if not e.Calm or not Fq then return vn(fs,ft,Fp,m5)end fs.target,fs.onArrive=nil,nil pcall(function()fs:teleport(ft)fs:render(0)end)
if m5 then task.spawn(m5)end end elseif not vm then if d.wkOld then fr.walkTo,d.wkOld=d.wkOld,nil end return 0
end local m6=0 for aM in pairs(d.walkers(fr))do if aM.target and not aM.destroyed then local vo=aM.model and aM.model:FindFirstChild("Body")and aM.model.Body:FindFirstChild("PetBillboard")
local vp=vo and vo:FindFirstChild("TimerLabel",true)if vp and tostring(vp.Text):find("'s plot!",1,true)then pcall(function()aM:destroy()end)
pcall(function()aM.model:Destroy()end)else local Fr,vq=aM.target,aM.onArrive aM.target,aM.onArrive=nil,nil pcall(function()aM:teleport(Fr)aM:render(0)end)
if vq then task.spawn(vq)end end m6=m6+1 end end return m6 end function d.calm(vr)e.Calm=vr if vr then local Fs=d.calmScan()
local m7=0 pcall(function()m7=d.walkPatch(true)end)D(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(Fs,m7>0 and(", "..m7 .." stuck pet walks cleared")or""))
else for Mo,Ft in ipairs(d.calmed)do pcall(function()Ft:Enable()end)end d.calmed,d.calmedF={},setmetatable({},{__mode="k"})
pcall(d.walkPatch,false)end end function d.restoreAll()pcall(d.unpin)pcall(d.calm,false)if e.HideBases then pcall(d.bases,false)end
if J.arPaused then pcall(J.resume,"script stopped")end pcall(d.lite,false)pcall(d.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(d.blackOn,false)if(e.FpsCap or 0)~=0 then pcall(d.cap,0)end end function d.rejoinSame(vs)if c.rejoining then return end
D("REJOIN this server ("..vs..")")pcall(gs)if c.autoload then pcall(em,c.autoload)end qO()local Fu=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,K)end)task.delay(25,function()if c.alive then en(vs..", same server failed")end end)
return Fu end function d.tick()if e.Lite then task.spawn(d.sweep)end if e.HideBases and z()-(d.dropAt or 0)>5 then d.dropAt=z()pcall(d.dropScan)end
if e.Lite and z()-(d.extraAt or 0)>5 then d.extraAt=z()d.gameLow=K:GetAttribute("GraphicsLow")==true pcall(d.litPrune)
pcall(d.lights,true)pcall(d.fxPatch,true)if c.plot then pcall(d.quietPlots,true)end if not next(d.reel)then pcall(d.rollFx,true)end
if not(d.tc and d.tc.old)and z()-(d.topsTry or-100)>60 then d.topsTry=z()pcall(d.tops,true)end end local vt=e.Lite and c.plot and c.plot:FindFirstChild("WaxStations")
if vt then for Mp,Fv in ipairs(vt:GetChildren())do local vu=Fv:FindFirstChild("SquishyPlaceHolder")local cR=vu and vu:FindFirstChild("TimerGui")
if cR and cR:IsA("BillboardGui")then if d.bb[cR]==nil then pcall(d.muteOne,cR)elseif cR.Enabled then d.bb[cR]=true cR.Enabled=false end
end end end local Fw,dC=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if Fw and type(dC)=="number"then
d.mem=dC d.memPeak=math.max(d.memPeak,dC)if(e.MemLimit or 0)>0 and dC>e.MemLimit then d.over=(d.over or 0)+((dC>e.MemLimit+250)and 20 or 1)
if d.over>=20 and not c.busy then d.over=-600 d.rejoinSame(("memory %d MB > %d MB"):format(dC,e.MemLimit))end
elseif(d.over or 0)>0 then d.over=0 end end if z()-(d.noteAt or 0)>1800 then d.noteAt=z()D(("health: %d fps, %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
end end c.sellWords={"sell","trash","discard","dispose","bin"}local function m8(ic)if type(ic)~="string"then return false end
ic=ic:lower()for Mq,Fx in ipairs(c.sellWords)do if ic:find(Fx,1,true)then return true end end return false end
local function Fy()local vv=ag:FindFirstChild("Remotes")local m9=vv and vv:FindFirstChild("SellSquishy")if not(m9 and m9:IsA("RemoteEvent"))then return false end
if not pcall(function()m9:FireServer()end)then return false end return ao(function()return ad()==nil end,1.5)
end local function Fz()if c.sellSpot and c.sellSpot.Parent then return c.sellSpot end if z()-c.sellSearchAt<20 then return nil end
c.sellSearchAt=z()local vw=aq()local vx=vw and vw.HumanoidRootPart.Position local fu,vy for Mr,dD in ipairs((c.plot or ak):GetDescendants())do
if dD:IsA("ProximityPrompt")and(m8(dD.ActionText)or m8(dD.ObjectText)or m8(dD.Name))then local vz=pL(dD)local m_=(vz and vx)and(vz-vx).Magnitude or 1e9
if m_<=400 and(not fu or m_<vy)then fu,vy=dD,m_ end end end c.sellSpot=fu c.noSellSpot=(fu==nil)return fu end
local function vA()local ie=ad()if not ie then c.holding=false return false end if aP(ie)then return false end
if q.isLimited(ie)then return false end local na=am(T(ie))if Fy()then c.sold,c.holding,c.sellFails=c.sold+1,false,0
c.carryBlind,c.attrStale=z()+2.5,0 D("SOLD "..na)return true end local dE=Fz()if dE then local vB=ea(dE)if vB then
ct(vB,dE)local vC=ad()if vC and not aP(vC)then local FA,FB=et(dE,function()return ad()==nil end,function()return dE.Enabled end)
if FA then c.sold,c.holding,c.sellFails=c.sold+1,false,0 D(("SOLD %s at %s via %s"):format(na,gn(dE),FB))return true
end end end end c.sellFails=c.sellFails+1 D("could not sell "..na.." ("..c.sellFails..")")return false end local FC={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function FD(dF)local ig=gn(dF):lower()for Ms,FE in ipairs(FC)do if ig:find(FE,1,true)then return 0 end end
local be,as=dF.Name:lower(),0 local function a0(FF,FG)return FF:find(FG,1,true)~=nil end if a0(be,"collect")then as=as+60 end
if a0(be,"cash")or a0(be,"money")then as=as+45 end if a0(be,"income")or a0(be,"claim")then as=as+35 end if a0(be,"coin")or a0(be,"earn")or a0(be,"green")then as=as+20 end
if be=="pad"or be=="touch"then as=as+25 end if as==0 and(a0(ig,"collect")or a0(ig,"cash")or a0(ig,"money"))then as=25 end
if as==0 then return 0 end local fv=dF.Color if fv.G>0.5 and fv.G>fv.R*1.4 and fv.G>fv.B*1.4 then as=as+15 end
if math.min(dF.Size.X,dF.Size.Y,dF.Size.Z)<2 then as=as+5 end return as end local function FH()if c.padPart and c.padPart.Parent then return c.padPart end
if not c.plot or z()-c.padSearchAt<20 then return nil end c.padSearchAt=z()local ih,fw,nb={},nil,29 for Mt,ii in ipairs(c.plot:GetDescendants())do
if ii:IsA("BasePart")then local ij=FD(ii)if ij>0 then ih[#ih+1]={s=ij,p=ii}if ij>nb then fw,nb=ii,ij end end end
end table.sort(ih,function(FI,FJ)return FI.s>FJ.s end)c.padCands,c.padPart=ih,fw if fw then D("collect pad: "..gn(fw).." (score "..nb..")")end
return fw end local nc="SAB_pad_v1.txt"local function FK(FL)if type(writefile)=="function"then pcall(writefile,nc,table.concat({FL:GetComponents()},","))end
end local function FM()if type(isfile)~="function"or type(readfile)~="function"then return nil end local FN,vD=pcall(function()if isfile(nc)then return readfile(nc)end end)
if not FN or type(vD)~="string"then return nil end local ik={}for FO in vD:gmatch("[^,]+")do ik[#ik+1]=tonumber(FO)end
if#ik==12 then return CFrame.new(unpack(ik))end end local function FP(nd,il,FQ)local FR=df(nd)local ne=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
local a1=(ne and ne:IsA("BasePart"))and(ne.Position-il)or Vector3 .new(1,0,0)a1=Vector3 .new(a1 .X,0,a1 .Z)if a1 .Magnitude<0.05 then a1=Vector3 .new(1,0,0)end
a1=a1 .Unit for FS=0,7 do local im=FS*math.pi/4 local FV=Vector3 .new(a1 .X*math.cos(im)-a1 .Z*math.sin(im),0,a1 .X*math.sin(im)+a1 .Z*math.cos(im))
local io=il+FV*(FQ+5)local nf=g2(io.X,il.Y,io.Z)if nf and math.abs(nf.Y-il.Y)<8 then aE(nd,Vector3 .new(io.X,nf.Y+FR,io.Z))
if kx(nd,0.7)then return true end end end return false end local function FW()c.lastCollect=z()local fy=aq()if not fy then return end
local vE,FX=fy.HumanoidRootPart,df(fy)local fz,vF,fA,ng=nil,4,nil,"?"local nh=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if c.manualPad and nh and nh:IsA("BasePart")then fz,ng=(nh.CFrame*c.manualPad).Position,"manual pad"else local bz=FH()
if bz then fz=Vector3 .new(bz.Position.X,bz.Position.Y+bz.Size.Y/2+FX,bz.Position.Z)vF,fA,ng=math.max(bz.Size.X,bz.Size.Z)/2,bz,bz.Name
end end if not fz then D("COLLECT: pad not found - stand on it and tap SET PAD")return end local ni=bm()aE(fy,fz)
if fA and type(firetouchinterest)=="function"then pcall(firetouchinterest,vE,fA,0)end ah(e.PadDwell)if fA and type(firetouchinterest)=="function"then pcall(firetouchinterest,vE,fA,1)end
ah(0.5)c.collected=c.collected+1 local nj=bm()D(("COLLECTED (%s) %s"):format(ng,(ni and nj and nj>ni)and("+$"..av(nj-ni))or"no cash change seen"))
FP(fy,fz,vF)end q.disc,q.need,q.best,q.waxing,q.order,q.placedAt=nil,{},{},{},{},{}q.discAt,q.modAt,q.sentAt,q.msg,q.nNeed,q.nWax,q.fails=-100,-100,-100,"",0,0,0
function q.on()return e.AutoIndex or(e.Best or 0)>0 or e.BestCrate end q.limNames={pecanpie=true,turkey=true}
function q.isLimited(vG)if type(vG)~="string"then return false end local nk=T(vG)if q.limNames[nk]or ae.rar[nk]=="Limited"then return true end
pcall(q.mods)for FY,vH in pairs(q.si or{})do if type(vH)=="table"and vH.rarity=="Limited"and T(FY)==nk then return true end
end return false end function q.limitedHere()local nl=e.MainAccount return type(nl)~="string"or nl==""or nl:lower()==K.Name:lower()
end function q.mods()if q.si and z()-q.modAt<120 then return true end local nm=ag:FindFirstChild("Modules")if not nm then return false end
local function ip(FZ)local vI=nm:FindFirstChild(FZ)if not vI then return nil end local F0,vJ=pcall(require,vI)
return(F0 and type(vJ)=="table")and vJ or nil end q.si,q.arm,q.ci=ip("SquishyInfo"),ip("AutoRollRules"),ip("CrateInfo")
q.modAt=z()pcall(function()for Mu,nn in ipairs(nm:GetChildren())do if nn:IsA("ModuleScript")and nn.Name:match("^%u%a+Config$")then
local iq=ip(nn.Name)for Mv,no in ipairs({"freeButter","paidButter"})do if iq and type(iq[no])=="string"and iq[no]~=""then q.limNames[T(iq[no])]=true end
end end end end)if not q.si then return false end local np={}if q.arm and type(q.arm.tierOf)=="table"then for nq in pairs(q.arm.tierOf)do
local ir=q.si[nq]if type(ir)=="table"and ir.rarity~="Limited"and not ir.incomeType and not ir.hiddenAfter then np[T(nq)]=nq end
end end q.roll=np local is={}for F1,F2 in pairs(np)do local fB=q.si[F2]if type(fB)=="table"and type(fB.income)=="number"and not fB.incomeType then
is[#is+1]={k=F1,inc=fB.income,pr=tonumber(fB.price)or 0}end end table.sort(is,function(nr,ns)if nr.inc~=ns.inc then return nr.inc>ns.inc end return nr.pr>ns.pr end)
q.order=is local it,nt,nu local F3=(q.ci and type(q.ci.crates)=="table")and q.ci.crates or{}for F4,nv in pairs(F3)do
local nw=type(nv)=="table"and tonumber(nv.price)if nw and(not nt or nw>nt)then it,nt,nu=F4,nw,nv.title end end
q.bestCrate,q.bestCrateName=it and N.key(it),it q.bestCrateTitle=nu and N.key(nu)or nil return true end function q.rank(F5)
local F6,F7=pcall(function()return q.arm.rankOf(F5)end)return(F6 and tonumber(F7))or 0 end function q.loadDisc(vK)
if type(vK)~="table"then return end local vL={}for F8,F9 in pairs(vK)do if F9 then vL[T(tostring(F8))]=true end end
q.disc,q.discAt=vL,z()end function q.fetch()q.discAt=z()local vM=ag:FindFirstChild("Remotes")local vN=vM and vM:FindFirstChild("GetSquishiesDiscovered")
if not vN then return end local F_,Ga=pcall(function()return vN:InvokeServer()end)if F_ then q.loadDisc(Ga)end
end function q.scanWax()local nx={}local vO=c.plot and c.plot:FindFirstChild("WaxStations")if vO then for Mw,vP in ipairs(vO:GetChildren())do
local vQ=vP:FindFirstChild("SquishyPlaceHolder")if vQ and vP:GetAttribute("HasSquishy")then for Mx,vR in ipairs(vQ:GetChildren())do if vR:IsA("Model")then nx[T(vR.Name)]=true end end
end end end for vS,Gb in pairs(q.placedAt)do if z()-Gb<20 then nx[vS]=true else q.placedAt[vS]=nil end end q.waxing=nx
end function q.compute()local vT,ny,nz={},0,0 if q.disc then for nA in pairs(q.roll or{})do if not q.disc[nA]then
if q.waxing[nA]then nz=nz+1 else vT[nA],ny=true,ny+1 end end end end q.need,q.nNeed,q.nWax=vT,ny,nz local vU,nB={},e.Best or 0
local nC=(nB==4)and q.stackMin or nil for Gc,vV in ipairs(q.order)do if(nC and vV.inc>nC)or(not nC and Gc<=(nB==4 and 1 or nB))then vU[vV.k]=true end
end q.best=vU end function q.readStack()q.stackAt=z()local vW=ag:FindFirstChild("Remotes")local vX=vW and vW:FindFirstChild("EditStack")
if not vX then return end local Gd,dG=pcall(function()return vX:InvokeServer("State",nil)end)if not(Gd and type(dG)=="table"and type(dG.state)=="table"and type(dG.state.entries)=="table")then return end
local iu for My,vY in ipairs(dG.state.entries)do local fC=type(vY)=="table"and q.si and q.si[tostring(vY.name)]
if type(fC)=="table"and type(fC.income)=="number"and not fC.incomeType and(not iu or fC.income<iu)then iu=fC.income end
end q.stackMin=iu q.stackFull=#dG.state.entries>=(tonumber(dG.state.capacity)or 100)end function q.want(nD)if(e.Best or 0)>0 and(next(q.best)or(e.Best==4 and q.stackMin))then
if q.best[nD]then return true end elseif e.Targets[nD]then return true end return e.AutoIndex==true and q.need[nD]==true
end function q.any()return next(e.Targets)~=nil or((e.Best or 0)>0 and next(q.best)~=nil)or(e.AutoIndex and next(q.need)~=nil)
or e.Best==4 end function q.placed(Ge)local fD=T(Ge)q.placedAt[fD],q.waxing[fD]=z(),true if q.need[fD]then q.need[fD],q.nNeed,q.nWax=nil,math.max(0,q.nNeed-1),q.nWax+1
D(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(am(fD)))if q.on()then task.spawn(pcall,q.sync,true)end
end end function q.rulesNow()local fE,fF={},{}for Gf,Gg in pairs(q.roll or{})do if q.want(Gf)then fE[Gg]=true end end
for vZ,nE in pairs((q.ci and type(q.ci.crates)=="table")and q.ci.crates or{})do if N.wanted(vZ)or(type(nE)=="table"and type(nE.title)=="string"and N.wanted(nE.title))then fF[vZ]=true end
end if not next(fE)and not next(fF)then return nil end if q.arm and type(q.arm.encode)=="function"then local Gh,v0=pcall(q.arm.encode,{rarities={},butters=fE,crates=fF,index=false})
if Gh and type(v0)=="string"then return v0 end end local function v1(Gi)local iv={}for Gj in pairs(Gi)do iv[#iv+1]=Gj end table.sort(iv)return table.concat(iv,",")end
local fG="adv:"if next(fE)then fG=fG..";butters:"..v1(fE)end if next(fF)then fG=fG..";crates:"..v1(fF)end return fG
end function q.canon(Gk)local iw={}for v2 in tostring(Gk or""):gmatch("[^;]+")do local nF,v3=v2:match("^(%a+):(.*)$")
if not nF then nF,v3="r",v2:gsub("^adv:","")end for Gl in v3:gmatch("[^,]+")do iw[#iw+1]=nF.."="..Gl end end table.sort(iw)
return table.concat(iw,"|")end function q.sync(Gm)if K:GetAttribute("AutoRoll")~=true then return end if z()<(q.pauseUntil or 0)then return end
local cS=q.rulesNow()if not cS or#cS>1900 then return end if q.canon(K:GetAttribute("AutoRollRules"))==q.canon(cS)then q.fails=0 return end
if not Gm and z()-q.sentAt<4 then return end local v4=ag:FindFirstChild("Remotes")local v5=v4 and v4:FindFirstChild("AutoRollAction")
if not v5 then return end q.fails=q.fails+1 if q.fails>4 then q.fails,q.pauseUntil=0,z()+300 D("the game did not take the Auto Roll choices - trying again in 5 min")
return end q.sentAt=z()E.replaying=true pcall(function()v5:FireServer("Rules",cS)end)E.replaying=false e.ARrules=cS
local ix,iy=0,0 for Mz in(cS:match("butters:([^;]*)")or""):gmatch("[^,]+")do ix=ix+1 end for MA in(cS:match("crates:([^;]*)")or""):gmatch("[^,]+")do iy=iy+1 end
local v6=ix.."/"..iy if q.told~=v6 then q.told=v6 D(("auto roll now stops on %d butters and %d crates"):format(ix,iy))end
end function q.tick()if not q.mods()then q.msg="index: the game's butter list cannot be read"return end if z()-q.discAt>30 then q.fetch()end
q.scanWax()if e.Best==4 and z()-(q.stackAt or-100)>60 then q.readStack()end q.compute()if q.on()then q.sync(false)end
local aS={}if e.AutoIndex then aS[#aS+1]=not q.disc and"index: reading..."or(q.nNeed+q.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(q.nNeed,q.nWax))end if e.Best==4 then local fH=0 for MB in pairs(q.best)do fH=fH+1 end
aS[#aS+1]=fH==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(fH,fH==1 and""or"s")
elseif(e.Best or 0)>0 and q.order[1]then aS[#aS+1]="best: "..am(q.order[1].k)end if e.BestCrate and q.bestCrateName then aS[#aS+1]="crate: "..q.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if P.got>0 then aS[#aS+1]="shower: "..P.got end q.msg=#aS>0 and table.concat(aS," | ")or"index / best: off"end
q.heard={}q.feed={}function q.feedAdd(Gn)q.feed[#q.feed+1]=os.date("%H:%M ")..Gn if#q.feed>40 then table.remove(q.feed,1)end
end function q.admin(v7,az,iz)if v7~="Effect"then q.feedAdd(tostring(v7)..(az~=nil and(": "..tostring(az):sub(1,80))or""))
return end if az~="ShowerTaken"and az~="GoalPoint"then q.feedAdd(tostring(az))end if az=="Shower"then P.add(iz)return end
if az=="ShowerTaken"then P.gone(iz)return end if az=="ShowerClear"then P.drops={}return end if az=="WaxGlow"then
local nG=type(iz)=="table"and tonumber(iz.SnapAt)if nG then q.snapAt=nG D(("ADMIN: every wax finishes in %ds%s"):format(math.floor(nG-o.srv()),(e.SnapGlaze~=false and e.Teams and e.TeamGlaze~="")and" - glaze team on for it"or""))
end return end az=tostring(az)cp("Admin "..az)if az~="GoalPoint"and z()-(q.heard[az]or-100)>30 then q.heard[az]=z()
D("ADMIN: "..az)end end P.drops,P.tried,P.got,P.miss={},{},0,0 function P.add(nH)if type(nH)~="table"or type(nH.Pieces)~="table"then return end
for MC,a2 in pairs(nH.Pieces)do if type(a2)=="table"and a2 .Id~=nil and a2 .Position~=nil then P.drops[a2 .Id]={id=a2 .Id,butter=tostring(a2 .Butter or"?"),rar=tostring(a2 .Rarity or"?"),star=a2 .Star==true,
pos=a2 .Position,opens=tonumber(a2 .OpensAt)or 0,ends=tonumber(a2 .ExpiresAt)or 0}end end end function P.gone(fI)
if type(fI)~="table"or fI.Id==nil then return end P.drops[fI.Id]=nil if tonumber(fI.UserId)==o.uid then P.mine=fI.Id end
end function P.pick()local nI=o.srv()local nJ,v8 for v9,cT in pairs(P.drops)do if nI>=cT.ends-0.3 then P.drops[v9]=nil
elseif nI>=cT.opens-0.2 and(P.tried[v9]or 0)<3 then local v_=(aP(cT.butter)and 1e6 or 0)+(cT.star and 1e5 or 0)+q.rank(cT.rar)*100-(cT.ends-nI)
if not nJ or v_>v8 then nJ,v8=cT,v_ end end end return nJ end function P.due()return e.Shower and c.running and next(P.drops)~=nil and not ad()and P.pick()~=nil
end function P.grab()local aT,nK=P.pick(),aq()if not(aT and nK)then return end P.tried[aT.id]=(P.tried[aT.id]or 0)+1
if d.hold then pcall(d.unpin,true)end aE(nK,aT.pos+Vector3 .new(0,df(nK)+0.5,0))ao(function()return P.mine==aT.id or ad()~=nil or not P.drops[aT.id]end,1.5)
if P.mine==aT.id or ad()then P.got,P.drops[aT.id]=P.got+1,nil D(("GRABBED %s [%s]%s from the admin shower"):format(am(T(aT.butter)),aT.rar,aT.star and" (star)"or""))
elseif not P.drops[aT.id]then P.miss=P.miss+1 end end local fJ local function wa()if c.capHit then if e.AutoStart and z()-(c.capAt or 0)>300 then
c.capHit,c.placeFails=false,0 D("trying again after being stopped for 5 minutes")fJ(true,true)else return nil,c.capMsg,"bad"
end end if c.busy then return nil,c.busyText,"ok"end if not aq()then return nil,"waiting for character","wait"end
if not c.plot or not c.plot.Parent then c.plot,c.padPart,c.sellSpot=bI(),nil,nil if not c.plot then return nil,"own plot not found yet","wait"end
end if not q.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local nL,wb=gp()
local cU=ad()if cU then local b2=am(T(cU))if q.isLimited(cU)and not q.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(b2,e.MainAccount),"wait"
end if not aP(cU)and not q.isLimited(cU)then local nM=(ab.gift and T(ab.gift)==T(cU)and z()-ab.giftAt<600)and"gift"or"not ticked"
if not e.SellJunk then return nil,("holding %s (%s) - selling is off"):format(b2,nM),"bad"end if c.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(b2,nM),"bad"end return"sell",("selling %s (%s)"):format(b2,nM),"warn"
end if e.NoWax and not(type(e.WaxOk)=="table"and e.WaxOk[T(cU)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(b2),"wait"end
if nL<1 then return nil,("holding %s - 0 free stations"):format(b2),"wait"end if A.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(b2),"wait"end
return"place",("waxing %s (%d free)"):format(b2,nL),"ok"end c.holding=false if e.Crates and not j.waiting and z()-(j.scanAt or 0)>1 and z()>(j.quietUntil or 0)then
j.scanAt=z()local nN=c.plot:FindFirstChild("CrateStand")if nN then for MD,fK in ipairs(nN:GetDescendants())do
if fK:IsA("ProximityPrompt")and fK.Enabled and kO(fK)then local bA=fK.ObjectText if bA==""then bA=c9(nN,"TitleLabel")or""end
if bA~=""and N.wanted(bA)then local Go=gl(bA):gsub("crate$","")local wc for wd in pairs(ae.members)do if gl(wd)==Go then wc=wd end end
j.waiting,j.at,j.title,j.prompt=true,z(),bA,fK j.data={name=(bA:gsub("%s","")),rarity=wc,title=bA}D(bA.." found waiting on your stand")
end break end end end end local we=N.wanted(j.data and j.data.name)or N.wanted(j.title)if e.Crates and(j.on or j.waiting)and we then
local a3=j.title if z()<(j.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(a3),"bad"
end if j.on then if c.crateFails>=3 then j.ignoreUntil,c.crateFails=z()+120,0 D("could not press the "..a3 .." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(a3),"bad"end if z()-j.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(a3),"bad"
end if j.byYou and z()-j.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
a3,math.ceil(60-(z()-j.openedAt))),"idle"end return"cratesmart",("opening %s"):format(a3),"ok"end if j.at and z()-j.at>j.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(a3,math.floor(j.GIVEUP/60)),"bad"
end if j.summonFails>=3 then if z()-j.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(a3,
math.ceil(45-(z()-j.lastFail))),"bad"end j.summonFails,j.nearFails,j.prompt=0,0,nil D("trying the "..a3 .." again")
end if z()-j.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(a3),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(a3,(j.learned and j.learned.mode~="window")and" directly"or""),"ok"
end if(j.on or j.waiting)and not we then local wf=j.title..tostring(j.rolledAt)if j.told~=wf then j.told=wf D(j.title.." is not ticked - leaving it to the game")
end end if j.rolled and not j.waiting and z()-j.rolledAt<6 and N.wanted(j.rolled)then return nil,j.rolled.." rolled - waiting for it to land","wait"
end if nL<1 then c.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(wb,wb),"wait"
end local nO=pZ()if not nO then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local dH=cn()
if dH and rn(dH.name)then c.matchSince=nil if not e.Crates then return nil,("%s on the pad - crate opening is off"):format(dH.name),"idle"end
if z()-j.lastFail<8 then return nil,("%s on the pad - could not open it"):format(dH.name),"bad"end if not rG()then return nil,("%s rolled - waiting for it to land on the stand"):format(dH.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(dH.name),"ok"end local b3=kv()if b3 .state~="match"then
c.matchSince=nil if b3 .state=="skip"and not nO.Enabled then return nil,b3 .text.." (sold out)","idle"end return nil,b3 .text,b3 .level
end if not nO.Enabled then c.matchSince=nil return nil,"target on pad but Buy is off","wait"end local dI=z()if dI<c.noCashUntil then
local wg,Gp=co()if wg then return nil,("cash short: have $%s, price ~$%s"):format(av(wg),av(Gp)),"bad"end return nil,(co()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
av(bm()),math.ceil(c.noCashUntil-dI)),co()and"bad"or"wait"end if dI-c.lastBuyAt<e.BuyGap then return nil,"cooldown after last buy","wait"end
do local wh,wi=co()if wh then c.noCashUntil=dI+8 return nil,("cash short: have $%s, price %s - not buying"):format(av(wh),wi==math.huge and"unreadable"or("~$"..av(wi))),"bad"
end end c.matchSince=c.matchSince or dI local wj=dI-c.matchSince if wj<e.Confirm then return nil,("confirming %s (%.2fs)"):format(b3 .shown,wj),"ok"end
return"buy",("buying %s via %s"):format(b3 .shown,b3 .src),"ok"end d.DEPTH=11 function d.pinTick()local wk=d.hold
if not wk then return end local nP=K.Character local nQ=nP and nP:FindFirstChild("HumanoidRootPart")if not nQ then return end
nQ.CFrame=wk nQ.AssemblyLinearVelocity=Vector3 .new(0,0,0)for ME,iA in ipairs(nP:GetChildren())do if iA:IsA("BasePart")and iA.CanCollide then d.noclip[iA]=true iA.CanCollide=false end
end end d.noclip=setmetatable({},{__mode="k"})function d.pin(Gq,wl)d.hold=Gq if wl then d.surface=wl end end function d.unpin(Gr)
if not d.hold then return end d.hold=nil for wm in pairs(d.noclip)do pcall(function()if wm.Parent then wm.CanCollide=true end end)end
d.noclip=setmetatable({},{__mode="k"})local wn=aq()if wn and d.surface and not Gr then aE(wn,d.surface.Position,d.surface.Position+d.surface.LookVector)
ah(0.1)end end function d.home()local bB,wo=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder"),aq()
if not(bB and bB:IsA("BasePart")and wo)then return nil end local wp=pO()or bB.Position local iB=Vector3 .new(wp.X-bB.Position.X,0,wp.Z-bB.Position.Z)
iB=iB.Magnitude>0.1 and iB.Unit or Vector3 .new(0,0,1)local iC=bB.Position+iB*6 local wq=g2(iC.X,bB.Position.Y,iC.Z,{bB})
return CFrame.new(iC.X,(wq and wq.Y or bB.Position.Y)+df(wo),iC.Z)end function d.ground(Gs,wr,Gt)local nR,nS={K.Character},nil
for MF=1,12 do local nT=RaycastParams.new()nT.FilterType=Enum.RaycastFilterType.Exclude nT.FilterDescendantsInstances=nR
local iD=ak:Raycast(Vector3 .new(Gs,wr,Gt),Vector3 .new(0,-2000,0),nT)if not iD then break end nS,wr=iD,iD.Position.Y-0.05
nR[#nR+1]=iD.Instance end return nS and nS.Position.Y end function d.parkHome()local nU=d.home()if not nU then return false end
local dJ=nU.Position local Gu=d.ground(dJ.X,dJ.Y+300,dJ.Z)or(dJ.Y-3)d.pin(CFrame.new(dJ.X,Gu-8,dJ.Z),nU)return true
end d.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function d.ghostMode()return e.Ghost and 2 or(e.GhostHelps and 1 or 0)end
function d.setGhost(iE)e.Ghost,e.GhostHelps=iE==2,iE==1 if iE<2 then task.spawn(function()while c.busy do ah(0.1)end
if d.ghostMode()<2 and d.hold and not F.home then pcall(d.unpin)end end)end d.paintGhost()D("ghost: "..d.GHOST[iE][1]:sub(8):lower())
end function d.cycleGhost()d.setGhost((d.ghostMode()+1)%3)end function d.parkTick()if not(e.Ghost and c.running)or d.hold or c.busy then return end
local Gv=aq()if not Gv or H.seat()then return end d.parkHome()end H.n,H.fails,H.nextAt,H.msg,H.lost=0,0,0,"no campfire right now",0
function H.uid()local Gw,Gx=pcall(function()return K.UserId end)return Gw and Gx or 0 end function H.seat()local ws=ak:FindFirstChild("NightSeats")
if ws then for MG,nV in ipairs(ws:GetChildren())do if nV.Name=="LogSeat"and nV:GetAttribute("Occupant")==H.uid()then return nV end
end end local wt=K.Character local wu=wt and wt:FindFirstChildOfClass("Humanoid")local nW=wu and wu.SeatPart return(nW and nW.Name=="LogSeat")and nW or nil
end function H.logs()local wv=ak:FindFirstChild("NightSeats")local nX,nY={},{}for MH,cV in ipairs(wv and wv:GetChildren()or{})do
local nZ=cV.Name=="LogSeat"and cV:FindFirstChildOfClass("ProximityPrompt")if nZ then nX[#nX+1]=cV local n0=cV:GetAttribute("Occupant")
local Gy=(n0~=nil and n0~=0 and n0~="")or(cV:IsA("Seat")and cV.Occupant~=nil)if not Gy and nZ.Enabled then nY[#nY+1]={st=cV,p=nZ}end
end end return nX,nY end function H.due()if not(e.Campfire and c.running)or z()<H.nextAt then return false end
local Gz=ak:FindFirstChild("NightSeats")if not Gz then if H.wasOn then H.wasOn,H.fails,H.lost=false,0,0 end H.msg="no campfire now (weather events)"
return false end H.wasOn=true if H.seat()then H.sitAt=H.sitAt or z()H.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(K:GetAttribute("CampfireBoost")or"?"))
return false end if H.sitAt then H.lost,H.sitAt=H.lost+1,nil if H.lost>=4 then H.nextAt,H.msg=z()+600,"kept losing the seat - leaving the campfire for 10 min"
D(H.msg)return false end end return true end function H.sit()local GA,fL=ak:FindFirstChild("NightSeats"),aq()
if not GA or not fL then return end local iF,fM=H.logs()if#iF==0 then local GB=ak:FindFirstChild("NightCampfire")
local GC,n1=pcall(function()return GB:GetPivot().Position end)if not GC then H.nextAt,H.msg=z()+10,"the campfire is not loaded yet"return end
d.unpin(true)pcall(function()K:RequestStreamAroundAsync(n1,3)end)aE(fL,n1+Vector3 .new(0,3,9),n1)ao(function()iF,fM=H.logs()return#iF>0 end,6)
if#iF==0 then H.nextAt,H.msg=z()+15,"the campfire's logs did not load - trying again soon"return end end local ww=fL.HumanoidRootPart.Position
if#fM==0 then H.nextAt,H.msg=z()+10,"the campfire is full - waiting for a log"return end table.sort(fM,function(GD,GE)return(GD.st.Position-ww).Magnitude<(GE.st.Position-ww).Magnitude end)
local n2,GF=fM[1].st,fM[1].p d.unpin(true)local dK=n2:IsA("BasePart")and n2 .CFrame or CFrame.new(n2:GetPivot().Position)
aE(fL,dK.Position+dK.LookVector*2+Vector3 .new(0,2.5,0),dK.Position)ah(0.25)local GG=et(GF,function()return H.seat()~=nil end)
if not GG then aE(fL,dK.Position+Vector3 .new(0,2,0),dK.Position+dK.LookVector)ao(function()return H.seat()~=nil end,1.5)
end if H.seat()then H.n,H.fails,H.sitAt=H.n+1,0,z()D(("SAT at the campfire (+%s%% cash)"):format(tostring(K:GetAttribute("CampfireBoost")or"?")))
else H.fails=H.fails+1 H.nextAt=z()+(H.fails>=3 and 60 or 5)H.msg="could not sit at the campfire"..(H.fails>=3 and" - trying again in a minute"or"")
if H.fails<=3 then D(H.msg)end end end J.msg,J.nextAt,J.at,J.pulls,J.claims,J.pullLeft,J.collectLeft,J.events="",0,0,0,0,0,0,{}
function J.refresh()J.at=z()local n3=ag:FindFirstChild("Remotes")if not n3 then return end local fN,n4,dL=0,0,{}
local wx,dM=pcall(function()return n3 .ClanRequest:InvokeServer("state")end)if wx and type(dM)=="table"and type(dM.data)=="table"then dM=dM.data end
local wy=wx and type(dM)=="table"and dM.tasks for MI,b4 in ipairs(wy and wy.list or{})do if not b4 .done and b4 .kind=="pull"then fN=math.max(fN,(b4 .goal or 0)-(b4 .progress or 0))end
if not b4 .done then dL[#dL+1]=("%s %d/%d"):format(tostring(b4 .text),b4 .progress or 0,b4 .goal or 0)end end
J.events={}for MJ,dN in ipairs(n3:GetChildren())do if dN:IsA("RemoteFunction")and dN.Name:match("^%u%a+Action$")and dN.Name~="CrateAction"and dN.Name~="AutoRollAction"then
local GH,fO=pcall(function()return dN:InvokeServer("state")end)if GH and type(fO)=="table"and fO.live==true and type(fO.quests)=="table"then
J.events[#J.events+1]={r=dN,st=fO}for MK,aU in ipairs(fO.quests)do if not aU.done and aU.kind=="pull"then fN=math.max(fN,(aU.goal or 0)-(aU.progress or 0))end
if not aU.done and aU.kind=="collect"then n4=math.max(n4,(aU.goal or 0)-(aU.progress or 0))end if not aU.done then dL[#dL+1]=("%s %d/%d"):format(tostring(aU.text),aU.progress or 0,aU.goal or 0)end
end end end end J.pullLeft,J.collectLeft=fN,n4 J.msg=#dL>0 and("open: "..table.concat(dL,", "))or"all quests done for today"
end function J.claim()for ML,fP in ipairs(J.events)do local wz=fP.r.Name:gsub("Action$","")for MM,dO in ipairs(fP.st.quests)do
if dO.done and not dO.claimed then local GI,wA=pcall(function()return fP.r:InvokeServer("claimQuest",dO.id)end)
if GI and not(type(wA)=="table"and wA.ok==false)then J.claims=J.claims+1 D(("CLAIMED %s quest: %s (+%s)"):format(wz,tostring(dO.text),tostring(dO.points or dO.treats or"?")))
end ah(0.4)end end if fP.st.bonusReady==true then local GJ=pcall(function()return fP.r:InvokeServer("claimBonus")end)
if GJ then D(("CLAIMED %s daily quest bonus"):format(wz))end ah(0.4)end end end function J.tick()if not(e.Quests and c.running)then
if J.arPaused then J.resume("quests switched off")end return end if z()-J.at<(J.pullLeft>0 and 20 or 90)then return end
J.refresh()pcall(J.claim)if J.pullLeft<=0 and J.arPaused then J.resume("lever quests done")end end function J.pullDue()
return e.Quests and c.running and J.pullLeft>0 and z()>=J.nextAt and not E.busy end function J.lever()local wB=c.plot and c.plot:FindFirstChild("Lever")
local n5=wB and wB:FindFirstChild("Wheel")return n5 and n5:FindFirstChildWhichIsA("ProximityPrompt"),n5 end function J.resume(GK)
J.arPaused=false if J.arWas then J.arWas=false e.AutoRoll=true task.spawn(E.apply,GK)end end function J.pull()
local fQ,n6=J.lever()if not fQ or not n6 or not n6:IsA("BasePart")then J.nextAt,J.msg=z()+300,"your lever was not found"return end
if not J.arPaused then J.arPaused=true J.arWas=e.AutoRoll if e.AutoRoll then e.AutoRoll=false E.apply("pulling the lever for a quest",true)
if E.isOn()then J.nextAt=z()+30 return end end D(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(J.pullLeft))
end if not fQ.Enabled then J.nextAt=z()+1 return end ct(n6,fQ)J.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,fQ))then q_(fQ)end
J.pulls=J.pulls+1 J.pullLeft=J.pullLeft-1 ah(0.6)if J.asked then J.nextAt=z()+600 D(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(J.asked)))
J.resume("a butter the game wants kept is on the pad")return end J.nextAt=z()+2.5 if J.pullLeft<=0 then J.at=0 end
end F.skip,F.skipN,F.n,F.calls,F.fails,F.nextAt,F.msg,F.tries={},0,0,0,0,0,"off",{}function F.can(b5,GL)local n7=b5:GetAttribute("PourOwner")
if type(n7)~="number"or n7==o.uid or not b5:GetAttribute("HasSquishy")then return false end if b5:GetAttribute("PourLong")~=true or b5:GetAttribute("PourFull")==true then return false end
local n8=b5:GetAttribute("PourId")if n8==nil or F.skip[n8]then return false end local wC,n9,GM=b5:GetAttribute("Helpers"),0,tostring(o.uid)
if type(wC)=="string"then for GN in wC:gmatch("[^,%s]+")do n9=n9+1 if GN==GM then return false end end end if n9>=6 then return false end
local iG=A.left(b5)if not iG then local wD=tonumber(b5:GetAttribute("PourEnd"))iG=wD and(wD-GL)end if not iG or iG<=75 then return false end
local n_=game:GetService("Players"):GetPlayerByUserId(n7)if not n_ or n_:GetAttribute("WaxHelpOff")==true then return false end
return true,n_,n8 end function F.list()local oa,GO={},o.srv()local wE=ak:FindFirstChild("Plots")for MN,wF in ipairs(wE and wE:GetChildren()or{})do
local wG=wF~=c.plot and wF:FindFirstChild("WaxStations")for MO,ob in ipairs(wG and wG:GetChildren()or{})do local GP,GQ,GR=F.can(ob,GO)
local oc=GP and ob:FindFirstChild("SquishyPlaceHolder")if oc and oc:IsA("BasePart")then oa[#oa+1]={st=ob,p=GQ,id=GR,part=oc}end
end end return oa end function F.due()local wH=(e.MemLimit or 0)>0 and math.floor(e.MemLimit*0.72)or 900 if e.Help and c.running and z()>=F.nextAt and(d.mem or 0)>wH then
F.nextAt,F.msg=z()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(d.mem,wH)return false
end return e.Help and c.running and z()>=F.nextAt end function F.skipIt(wI,wJ)F.skip[wI],F.skipN=wJ,F.skipN+1
if F.skipN>600 then F.skip,F.skipN,F.tries={[wI]=wJ},1,{}end end function F.goHome()local iH,b6=aq(),F.home F.home=nil
if not(iH and b6)then return end if e.Ghost and not H.seat()then d.unpin(true)if not d.parkHome()then pcall(aE,iH,b6 .Position,b6 .Position+b6 .LookVector)end
elseif d.hold or(iH.HumanoidRootPart.Position-b6 .Position).Magnitude>20 then d.unpin(true)pcall(aE,iH,b6 .Position,b6 .Position+b6 .LookVector)
end end function F.step()local od,fR=F.list(),aq()if#od==0 or not fR then F.nextAt=z()+15 F.msg=("helped %d waxes here%s | none to help right now"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")
F.goHome()return end local wK=fR.HumanoidRootPart local wL=wK.Position table.sort(od,function(GS,GT)return(GS.part.Position-wL).Magnitude<(GT.part.Position-wL).Magnitude end)
local a4=od[1]F.home=F.home or(d.hold and d.surface)or wK.CFrame local b7=a4 .part local fS=(b7 .Position+a4 .st:GetPivot().Position)/2
local iI=F.tries[a4 .id]or 0 if(e.Ghost or e.GhostHelps)and iI==0 and not H.seat()then d.pin(b7 .CFrame,F.home)
else d.unpin(true)local oe=iI==0 and g2(fS.X,b7 .Position.Y,fS.Z,{b7})if oe and math.abs(oe.Y-b7 .Position.Y)<8 then
aE(fR,Vector3 .new(fS.X,oe.Y+df(fR),fS.Z),b7 .Position)else aE(fR,b7 .Position+Vector3 .new(0,b7 .Size.Y/2+3,0),fS)
end end ah(0.3)local fT=ag:FindFirstChild("Remotes")fT=fT and fT:FindFirstChild("ClanRequest")if not fT then F.nextAt,F.msg=z()+60,"the game's help remote is missing"return end
local iJ,bC=pcall(function()return fT:InvokeServer("help",a4 .st:GetAttribute("PourOwner"),tonumber(a4 .st.Name))end)
if iJ and type(bC)=="table"and bC.ok then F.n,F.fails=F.n+1,0 F.skipIt(a4 .id,"helped")D(("HELPED %s's wax (station %s)"):format(a4 .p.DisplayName,a4 .st.Name))
F.msg=("helped %d waxes here%s"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")elseif iJ and type(bC)=="table"and tostring(bC.reason or""):lower():find("walk up",1,true)and iI<2 then
F.tries[a4 .id]=iI+1 F.nextAt=z()+0.3 elseif iJ and type(bC)=="table"and tostring(bC.reason or""):lower():find("moment",1,true)then
F.waits=(F.waits or 0)+1 F.nextAt=z()+1.6 else local wM=(iJ and type(bC)=="table"and tostring(bC.reason or"refused"))or("error: "..tostring(bC))
F.skipIt(a4 .id,wM)F.fails=F.fails+1 if F.fails<=3 then D(("help refused for %s's wax: %s"):format(a4 .p.DisplayName,wM))end
if F.fails>=5 then F.fails,F.nextAt,F.msg=0,z()+60,"the server keeps refusing helps - trying again in a minute"
F.goHome()end end F.nextAt=math.max(F.nextAt,z()+1.2)end function F.onCall(bD)if not e.HelpGuild or type(bD)~="table"or bD.p~="help"or bD.mine or bD.u==o.uid or not bD.u then return end
task.delay(1+math.random()*2,function()if not(c.alive and e.HelpGuild)then return end local fU=ag:FindFirstChild("Remotes")
fU=fU and fU:FindFirstChild("ClanRequest")if not fU then return end local wN,fV=pcall(function()return fU:InvokeServer("callHelp",bD.u)end)
local wO=tostring(bD.n or bD.un or bD.u)if wN and type(fV)=="table"and fV.ok then F.calls=F.calls+1 D(("HELPED guildmate %s's wax from here (their call)"):format(wO))
else D(("guild call from %s: %s"):format(wO,(wN and type(fV)=="table"and tostring(fV.reason or"refused"))or tostring(fV)))
end end)end local function au(GU,wP,...)if c.busy then return end c.busy,c.busyText=true,GU if d.hold and wP~=F.step then pcall(d.unpin)end
local GV,wQ=pcall(wP,...)c.busy,c.busyText=false,""if not GV and wQ~=jH then D("ERR "..tostring(wQ))end end local function GW()
if e.Campfire and H.seat()then if j.at and H.tickAt then j.at=j.at+(z()-H.tickAt)end H.tickAt=z()H.due()c.reason,c.level=H.msg,"ok"
return end H.tickAt=nil local aV,GX,GY=wa()c.reason,c.level=GX,GY if aV=="place"then au("waxing...",A.place)elseif aV=="crate"then au("opening crate...",eE,true)
elseif aV=="cratesmart"then au("opening crate...",j.smart)elseif aV=="cratewin"then au("opening the crate window...",kQ)
elseif aV=="nocrate"then au("discarding crate...",eE,false)elseif aV=="cratedrop"then au("discarding a crate that would not open...",j.drop)
elseif aV=="sell"then au("selling...",vA)elseif aV=="buy"then au("buying...",rc,false)elseif not aV and not c.matchSince and P.due()then
au("grabbing a butter from the admin shower...",P.grab)elseif not aV and not c.matchSince and H.due()then au("sitting at the campfire...",H.sit)
elseif not aV and not c.matchSince and J.pullDue()and not ad()and not(cn()and aP(cn().name))then au("pulling the lever for a quest...",J.pull)
elseif e.Collect and not c.matchSince and z()-c.lastCollect>=(J.collectLeft>0 and e.Quests and math.min(e.Every,15)or e.Every)then
au("collecting money...",FW)elseif not aV and not c.matchSince and F.due()then au("helping a wax...",F.step)elseif F.home and not e.Help then
au("coming back...",F.goHome)elseif not c.busy then d.parkTick()end end function fJ(iK,GZ)if iK==c.running then return end
c.running=iK if not GZ then e.AutoStart=iK end if iK then c.capHit,c.placeFails,c.cashFails,c.sellFails,c.crateFails=false,0,0,0,0
j.lastFail,j.summonFails,j.ignoreUntil=0,0,0 c.noCashUntil,c.matchSince=0,nil c.lastCollect=z()c.plot=bI()or c.plot
D("START")else c.reason="stopped"D("STOP")end end do local bf=ej(ar.auto)if bf==nil then bf=ej(ar.autoOld)end
if type(bf)=="string"then bf=bf:gsub("%s+$","")if bf~=""then c.autoload=bf local G0=ko(bf)D(G0 and("loaded config "..bf)or("config "..bf.." could not be loaded"))
end end end local l={bg=Color3 .fromRGB(12,13,18),panel=Color3 .fromRGB(19,21,28),panel2=Color3 .fromRGB(36,39,51),
raise=Color3 .fromRGB(26,29,38),lit=Color3 .fromRGB(42,36,24),line=Color3 .fromRGB(44,48,62),text=Color3 .fromRGB(240,242,248),dim=Color3 .fromRGB(140,147,166),faint=Color3 .fromRGB(86,92,110),
accent=Color3 .fromRGB(255,193,77),accent2=Color3 .fromRGB(255,128,60),ink=Color3 .fromRGB(30,21,6),good=Color3 .fromRGB(56,214,136),warn=Color3 .fromRGB(255,178,74),bad=Color3 .fromRGB(255,94,110),
info=Color3 .fromRGB(112,152,255),white=Color3 .fromRGB(255,255,255),}local G1={ok=l.good,wait=l.warn,warn=l.warn,bad=l.bad,idle=l.dim}
local of={Common=Color3 .fromRGB(176,182,194),Rare=Color3 .fromRGB(86,156,255),Epic=Color3 .fromRGB(182,104,255),
Legendary=Color3 .fromRGB(255,200,64),Mythic=Color3 .fromRGB(255,84,150),Celestial=Color3 .fromRGB(128,158,255),
Divine=Color3 .fromRGB(255,140,64),Dream=Color3 .fromRGB(232,208,128),["Sugar Rush"]=Color3 .fromRGB(255,118,216),
Picnic=Color3 .fromRGB(255,108,96),Dotonbori=Color3 .fromRGB(80,226,255),Limited=Color3 .fromRGB(255,84,96),}
local af={x=Enum.Font.GothamBlack,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
pcall(function()local wR,wS,wT,wU=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if wR and wS and wT and wU then af.x,af.b,af.m,af.r=wR,wS,wT,wU end end)pcall(function()local wV=Enum.Font.RobotoMono if wV then af.mono=wV end end)
local function L(G2,G3,G4)local G5,og=pcall(Instance.new,G2)if not G5 then c.uiErrs=c.uiErrs+1 return nil end
for G6,G7 in pairs(G3)do if not pcall(function()og[G6]=G7 end)then c.uiErrs=c.uiErrs+1 end end og.Parent=G4 return og
end local function aa(G8,G9)L("UICorner",{CornerRadius=UDim.new(0,G9 or 8)},G8)end local a={shown=setmetatable({},{__mode="k"}),lit=setmetatable({},{__mode="k"}),
sw=setmetatable({},{__mode="k"}),ord=setmetatable({},{__mode="k"}),tabsAll={}}function a.put(iL,oh)if iL and a.shown[iL]~=oh then a.shown[iL]=oh iL.Text=oh end
end function a.stroke(G_,Ha,Hb)return L("UIStroke",{Color=Ha or l.line,Thickness=1,Transparency=Hb or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},G_)
end function a.grad(Hc,Hd,He,Hf)local Hg,wW=pcall(function()return ColorSequence.new(Hd,He)end)if Hg and wW then return L("UIGradient",{Color=wW,Rotation=Hf or 0},Hc)end
end function a.pad(Hh,wX,wY,Hi,Hj)L("UIPadding",{PaddingLeft=UDim.new(0,wX or 0),PaddingTop=UDim.new(0,wY or 0),
PaddingRight=UDim.new(0,Hi or wX or 0),PaddingBottom=UDim.new(0,Hj or wY or 0)},Hh)end function a.list(Hk,Hl,Hm)
return L("UIListLayout",{Padding=UDim.new(0,Hl or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Hm and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical},Hk)
end function a.ink(oi)local Hn,Ho=pcall(function()return 0.299*oi.R+0.587*oi.G+0.114*oi.B end)return(Hn and Ho>0.55)and l.ink or l.text
end function a.nextIn(wZ)local w0=(a.ord[wZ]or 0)+1 a.ord[wZ]=w0 return w0 end local oj=K:FindFirstChildOfClass("PlayerGui")or K:WaitForChild("PlayerGui")
local w1=oj:FindFirstChild("SABFarmGui")if w1 then w1:Destroy()end local ol=L("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},oj)local V={w=340,h=300,head=38,status=30,rail=44}pcall(function()
local iM=ak.CurrentCamera.ViewportSize if iM.X>100 and iM.Y>100 then V.w=math.clamp(math.floor(iM.X*0.48),320,400)
V.h=math.clamp(math.floor(iM.Y*0.86),250,360)end end)a.root=L("Frame",{Name="Root",Size=UDim2 .new(0,V.w,0,V.h),
Position=UDim2 .new(0,c.winPos and c.winPos[1]or 10,0,c.winPos and c.winPos[2]or 44),BackgroundColor3=l.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true},ol)
aa(a.root,14)a.stroke(a.root,l.line,0)a.grad(a.root,l.white,Color3 .fromRGB(205,208,222),90)local w2=UDim2 .new(1,0,1,0)
local function MP(w3,w4)return UDim2 .new(w3,0,0,0),UDim2 .new(w4,(w3+w4>0.99)and 0 or-4,1,0)end local function aj(Hp,Hq,fW,Hr,Hs,Ht)
local om=L("TextButton",{Text=Hq,Position=Hs,Size=Ht,BackgroundColor3=fW,BorderSizePixel=0,Font=af.b,TextSize=Hr,TextColor3=a.ink(fW),AutoButtonColor=true},Hp)
aa(om,8)if fW==l.panel2 or fW==l.raise or fW==l.panel then a.stroke(om,l.line,0.4)end return om end local function iN(Hu,Hv,Hw,Hx,Hy)
local iO=L("TextBox",{Text=Hv,PlaceholderText=Hw,Position=Hx,Size=Hy,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.m,TextSize=12,TextColor3=l.text,PlaceholderColor3=l.faint,
ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},Hu)aa(iO,8)a.stroke(iO,l.line,0)a.pad(iO,9,0,6,0)
return iO end local iP=ak.CurrentCamera local function Hz()local HA,iQ=pcall(function()return iP and iP.ViewportSize end)
if HA and iQ and iQ.X>50 and iQ.Y>50 then return iQ end end local function b8(fX)local oo=Hz()if not(oo and fX and fX.Parent)then return end
local HB=pcall(function()local iR,w5=fX.AbsolutePosition,fX.AbsoluteSize local op=70 local w6=math.clamp(iR.X,op-w5 .X,oo.X-op)
local w7=math.clamp(iR.Y,0,oo.Y-math.min(w5 .Y,op))if math.abs(w6-iR.X)>0.5 or math.abs(w7-iR.Y)>0.5 then fX.Position=UDim2 .new(0,math.floor(w6),0,math.floor(w7))
end end)return HB end local function iS(HC)local HD,oq=pcall(function()return HC.AbsolutePosition end)if HD and oq then return{math.floor(oq.X),math.floor(oq.Y)}end
end local dP={}c.dragMoved={}local function w8(fY,w9,ot)W(fY.InputBegan:Connect(function(dQ)if dQ.UserInputType~=Enum.UserInputType.MouseButton1 and dQ.UserInputType~=Enum.UserInputType.Touch then return end
local ou={start=dQ.Position,from=w9 .Position,moved=0,target=w9,input=dQ,onDrop=ot}dP[fY],c.dragMoved[fY]=ou,0
local ov ov=dQ.Changed:Connect(function()if dQ.UserInputState==Enum.UserInputState.End and dP[fY]==ou then dP[fY]=nil
if ov then ov:Disconnect()end if ot then ot(ou.moved)end end end)end))end W(py.InputChanged:Connect(function(iT)
if iT.UserInputType~=Enum.UserInputType.MouseMovement and iT.UserInputType~=Enum.UserInputType.Touch then return end
for HE,bh in pairs(dP)do local ow=bh.target if ow and ow.Parent then local w_,xa=iT.Position.X-bh.start.X,iT.Position.Y-bh.start.Y
bh.moved=math.max(bh.moved,math.abs(w_)+math.abs(xa))c.dragMoved[HE]=bh.moved ow.Position=UDim2 .new(bh.from.X.Scale,bh.from.X.Offset+w_,bh.from.Y.Scale,bh.from.Y.Offset+xa)
end end end))W(py.InputEnded:Connect(function(iU)if iU.UserInputType~=Enum.UserInputType.MouseButton1 and iU.UserInputType~=Enum.UserInputType.Touch then return end
for HF,iV in pairs(dP)do if iV.input==iU or iU.UserInputType==Enum.UserInputType.MouseButton1 then dP[HF]=nil
if iV.onDrop then iV.onDrop(iV.moved)end end end end))local function Q(HG,HH,HI,HJ,HK,HL,HM)return L("TextLabel",{Text=HH,Position=HL or UDim2 .new(0,0,0,0),Size=HM or w2,BackgroundTransparency=1,
Font=HK and af.b or af.m,TextSize=HI,TextColor3=HJ,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true},HG)
end function a.row(xb,HN)return L("Frame",{Size=UDim2 .new(1,0,0,HN),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=a.nextIn(xb)},xb)end function a.card(xc,xd,xe)local dR=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(xc)},xc)aa(dR,11)a.stroke(dR,l.line,0.25)a.list(dR,5)a.pad(dR,8,8,8,9)
if xd then local ox=a.row(dR,14)L("Frame",{Size=UDim2 .new(0,3,0,10),Position=UDim2 .new(0,0,0.5,-5),BackgroundColor3=l.accent,
BorderSizePixel=0},ox)Q(ox,xd:upper(),9,l.dim,true,UDim2 .new(0,8,0,0),UDim2 .new(1,-8,1,0))if xe then local HO=Q(ox,xe,9,l.faint,false,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0))
HO.TextXAlignment=Enum.TextXAlignment.Right end end return dR end function a.heading(HP,HQ,oy)local oz=a.row(HP,oy and 34 or 22)
Q(oz,HQ,16,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,20)).Font=af.x if oy then Q(oz,oy,10,l.dim,false,UDim2 .new(0,2,0,19),UDim2 .new(1,-4,0,14)).TextTruncate=Enum.TextTruncate.AtEnd end
return oz end a.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function a.skin(oA)local aN=a.sw[oA]if not aN then return end
local dS=tostring(oA.Text or""):match(":%s*(.-)%s*$")or""local b9=dS~=""and not a.OFF[dS]local oB=not aN.chips and(dS=="ON"or dS=="OFF")
aN.pill.Visible,aN.chip.Visible=oB,not oB if oB then aN.pill.BackgroundColor3=b9 and l.accent or l.panel2 aN.knob.Position=b9 and UDim2 .new(1,-16,0.5,-7)or UDim2 .new(0,2,0.5,-7)
aN.knob.BackgroundColor3=b9 and l.white or l.dim else aN.chip.Text=dS~=""and dS or"-"aN.chip.BackgroundColor3=b9 and l.accent or l.panel2
aN.chip.TextColor3=b9 and l.ink or l.dim end oA.BackgroundColor3=b9 and l.lit or l.raise if aN.edge then aN.edge.Color=b9 and l.accent or l.line aN.edge.Transparency=b9 and 0.55 or 0.45 end
end function a.switch(xf,HR,HT,fZ)local a5=L("TextButton",{Name="Switch",Text=HR,TextTransparency=1,TextSize=8,Font=af.b,
Size=UDim2 .new(1,0,0,fZ and 36 or 28),BackgroundColor3=l.raise,BorderSizePixel=0,AutoButtonColor=true,LayoutOrder=a.nextIn(xf)},xf)
aa(a5,9)local ay={edge=a.stroke(a5,l.line,0.45)}ay.title=Q(a5,HT,11,l.text,true,UDim2 .new(0,10,0,fZ and 4 or 0),UDim2 .new(1,-100,0,fZ and 15 or 28))
ay.title.TextWrapped,ay.title.TextTruncate=false,Enum.TextTruncate.AtEnd if fZ then ay.sub=Q(a5,fZ,9,l.dim,false,UDim2 .new(0,10,0,19),UDim2 .new(1,-100,0,13))
ay.sub.TextWrapped,ay.sub.TextTruncate=false,Enum.TextTruncate.AtEnd end ay.pill=L("Frame",{Size=UDim2 .new(0,34,0,18),Position=UDim2 .new(1,-42,0.5,-9),BackgroundColor3=l.panel2,
BorderSizePixel=0},a5)aa(ay.pill,9)ay.knob=L("Frame",{Size=UDim2 .new(0,14,0,14),Position=UDim2 .new(0,2,0.5,-7),BackgroundColor3=l.dim,
BorderSizePixel=0},ay.pill)aa(ay.knob,7)ay.chip=L("TextLabel",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-8,0.5,0),Size=UDim2 .new(0,0,0,18),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=l.panel2,BorderSizePixel=0,Font=af.b,TextSize=9,TextColor3=l.dim,Text=""},a5)
aa(ay.chip,9)a.pad(ay.chip,10,0,10,0)L("UISizeConstraint",{MinSize=Vector2 .new(42,18),MaxSize=Vector2 .new(130,18)},ay.chip)
ay.chip.TextTruncate=Enum.TextTruncate.AtEnd a.sw[a5]=ay W(a5:GetPropertyChangedSignal("Text"):Connect(function()a.skin(a5)end))
a.skin(a5)return a5 end function a.chips(oC)if a.sw[oC]then a.sw[oC].chips=true a.skin(oC)end end function a.line(HU,HV)
local xg=a.row(HU,15)local xh=L("Frame",{Size=UDim2 .new(0,6,0,6),Position=UDim2 .new(0,1,0.5,-3),BackgroundColor3=HV or l.dim,
BorderSizePixel=0},xg)aa(xh,3)local oD=Q(xg,"",10,l.dim,false,UDim2 .new(0,12,0,0),UDim2 .new(1,-12,1,0))oD.TextWrapped,oD.TextTruncate=false,Enum.TextTruncate.AtEnd
return oD,xh end function a.grow(xi,HW,HY)local iW=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=af.m,TextSize=HW or 10,TextColor3=HY or l.dim,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",Visible=false,LayoutOrder=a.nextIn(xi)},xi)
W(iW:GetPropertyChangedSignal("Text"):Connect(function()iW.Visible=iW.Text~=""end))return iW end function a.note(HZ,H0)
local xj=a.grow(HZ,9,l.dim)xj.Text=H0 return xj end function a.actions(H1,xk)local H2=a.row(H1,28)local xl,oE={},#xk
for f0,xm in ipairs(xk)do xl[f0]=aj(H2,xm[1],xm[2]or l.panel2,10,UDim2 .new((f0-1)/oE,f0>1 and 3 or 0,0,0),UDim2 .new(1/oE,(f0>1 and-3 or 0)+(f0<oE and-3 or 0),1,0))
end return table.unpack(xl)end local function M(cW,iX,H3,H4)a.put(cW,iX and H3 or H4)if not a.sw[cW]and a.lit[cW]~=iX then
a.lit[cW]=iX cW.BackgroundColor3=iX and l.accent or l.panel2 cW.TextColor3=a.ink(cW.BackgroundColor3)end end a.title=L("Frame",{Size=UDim2 .new(1,0,0,V.head),BackgroundColor3=l.panel,BorderSizePixel=0,Active=true},a.root)
aa(a.title,14)L("Frame",{Size=UDim2 .new(1,0,0,14),Position=UDim2 .new(0,0,1,-14),BackgroundColor3=l.panel,BorderSizePixel=0},a.title)
L("Frame",{Size=UDim2 .new(1,0,0,1),Position=UDim2 .new(0,0,1,-1),BackgroundColor3=l.line,BorderSizePixel=0,ZIndex=2},a.title)
do local oF=L("Frame",{Size=UDim2 .new(0,26,0,26),Position=UDim2 .new(0,9,0.5,-13),BackgroundColor3=l.white,BorderSizePixel=0},a.title)
aa(oF,8)a.grad(oF,l.accent,l.accent2,45)local xn=Q(oF,"C",16,l.ink,true)xn.Font,xn.TextXAlignment=af.x,Enum.TextXAlignment.Center
local H5=Q(a.title,"CHURN",15,l.text,true,UDim2 .new(0,42,0,4),UDim2 .new(0,120,0,18))H5 .Font=af.x Q(a.title,"butter farm  "..cg,9,l.dim,false,UDim2 .new(0,42,0,21),UDim2 .new(0,120,0,12))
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
BorderSizePixel=0},a.root)do local H6=a.list(a.tabs,3)pcall(function()H6 .HorizontalAlignment=Enum.HorizontalAlignment.Center end)
a.pad(a.tabs,5,6,6,6)end a.railH=math.clamp(math.floor((V.h-V.head-12)/10)-3,20,34)local function bi(H7,H8,H9)
local iY=L("TextButton",{Text=H7,Font=af.b,TextSize=15,TextColor3=l.text,TextTransparency=0.45,Size=UDim2 .new(1,0,0,a.railH),BackgroundColor3=l.raise,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,LayoutOrder=#a.tabsAll+1},a.tabs)aa(iY,9)local xo=L("Frame",{Size=UDim2 .new(0,3,0.56,0),Position=UDim2 .new(0,-5,0.22,0),BackgroundColor3=l.accent,
BorderSizePixel=0,Visible=false},iY)aa(xo,2)a.tabsAll[#a.tabsAll+1]={b=iY,bar=xo,name=H8,sub=H9}return iY end
a.tabFarm=bi("🏠","Home","what the farm is doing")a.tabRun=bi("🌾","Farm","the buy - wax - collect loop")a.tabBut=bi("🧈","Butters","what gets bought and waxed")
a.tabCrt=bi("📦","Crates","which crates get opened")a.tabPet=bi("🐾","Pets","adopt, wish, fuse")a.tabTeam=bi("👥","Teams","the right pets at the right moment")
a.tabSrv=bi("🤝","Server","helping, campfire, ghost")a.tabAdm=bi("⚡","Admin","admin abuse and its boosts")a.tabSet=bi("⚙","Settings","configs, startup, performance")
a.tabAlt=bi("🔗","Alts","several accounts working together")local function bj()local oG=L("ScrollingFrame",{Position=UDim2 .new(0,V.rail,0,V.head+V.status+10),
Size=UDim2 .new(1,-V.rail,1,-(V.head+V.status+10)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=l.accent,ScrollBarImageTransparency=0.35,
CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},a.root)
a.list(oG,8)a.pad(oG,8,2,10,12)return oG end a.farm,a.run,a.but,a.crt,a.pet,a.team,a.srv,a.adm,a.set=bj(),bj(),bj(),bj(),bj(),bj(),bj(),bj(),bj()
a.farm.Visible=true a.alt=bj()do local f1=a.farm local xp=a.row(f1,34)a.startB=aj(xp,"START",l.good,14,UDim2 .new(0,0,0,0),UDim2 .new(0.7,-3,1,0))
a.startB.Font=af.x a.grad(a.startB,l.white,Color3 .fromRGB(215,215,215),90)a.killB=aj(xp,"KILL",l.raise,12,UDim2 .new(0.7,3,0,0),UDim2 .new(0.3,-3,1,0))
a.killB.TextColor3=l.bad a.stroke(a.killB,l.bad,0.5)local H_=a.row(f1,44)local function f2(xq,Ia,xr)local iZ=L("Frame",{Position=UDim2 .new((xq-1)/xr,xq>1 and 2 or 0,0,0),Size=UDim2 .new(1/xr,-4,1,0),
BackgroundColor3=l.panel,BorderSizePixel=0},H_)aa(iZ,9)a.stroke(iZ,l.line,0.3)local i0=Q(iZ,"0",14,l.text,true,UDim2 .new(0,0,0,5),UDim2 .new(1,0,0,18))
i0 .Font,i0 .TextXAlignment,i0 .TextWrapped=af.x,Enum.TextXAlignment.Center,false local Ib=Q(iZ,Ia,8,l.dim,true,UDim2 .new(0,0,0,25),UDim2 .new(1,0,0,12))
Ib.TextXAlignment=Enum.TextXAlignment.Center return i0 end a.sBought,a.sPlaced,a.sSold,a.sColl,a.sFree=f2(1,"BOUGHT",5),f2(2,"WAXED",5),f2(3,"SOLD",5),f2(4,"MONEY",5),f2(5,"FREE",5)
local xs=a.card(f1,"Right now")a.info=Q(a.row(xs,40),"",10,l.text,false)a.info.TextYAlignment=Enum.TextYAlignment.Top
a.tgt=Q(a.row(xs,14),"",10,l.good,true)a.tgt.TextWrapped,a.tgt.TextTruncate=false,Enum.TextTruncate.AtEnd local f3=a.card(f1,"Systems")
a.helpL=a.line(f3,l.info)a.campL=a.line(f3,l.accent2)a.questL=a.line(f3,l.good)a.arL=a.line(f3,l.accent)a.ixL=a.line(f3,of.Dotonbori)
local xt=a.card(f1,"Activity")a.log=L("TextLabel",{Size=UDim2 .new(1,0,0,86),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",LayoutOrder=a.nextIn(xt)},xt)
aa(a.log,7)a.pad(a.log,7,5,7,5)end local function MQ(Ic,Ie)return a.row(Ie or a.farm,Ic)end local an do local oH=a.run
a.heading(oH,"Farm","buy what rolls, wax it, collect the cash")local f4=a.card(oH,"Loop")a.colT=a.switch(f4,"COLLECT: ON","Collect cash","step on the collector by itself")
an=a.row(f4,26)Q(an,"collect every",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.45,-10,1,0))a.secB=iN(an,tostring(e.Every),"60",UDim2 .new(0.45,0,0,0),UDim2 .new(0.25,-4,1,0))
Q(an,"s",10,l.dim,false,UDim2 .new(0.7,-2,0,0),UDim2 .new(0,10,1,0))a.secSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
a.sellT=a.switch(f4,"SELL THEM: ON","Sell junk","anything not ticked is sold, never waxed")a.arT=a.switch(f4,"AUTO ROLL: OFF","Auto Roll","keep the game's Auto Roll pass running")
a.questT=a.switch(f4,"QUESTS: OFF","Event quests","claim them, pull or collect when asked")local oI=a.card(oH,"By hand")
a.buyB,a.plB=a.actions(oI,{{"BUY THE PAD",l.warn},{"WAX WHAT I HOLD",l.good}})a.sellB,a.crateB=a.actions(oI,{{"SELL WHAT I HOLD",l.panel2},{"OPEN CRATE NOW",l.panel2}})
an=a.row(oI,28)a.padB=aj(an,"SET PAD (stand on it)",l.panel2,10,UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))a.padL=Q(an,"",10,l.dim,false,UDim2 .new(0.5,10,0,0),UDim2 .new(0.5,-10,1,0))
end do local i1=a.but a.heading(i1,"Butters","what gets bought and waxed")local xu=a.card(i1,"Strategy")a.ixT=a.switch(xu,"AUTO INDEX: OFF","Auto Index","wax each butter missing from your Index")
a.bestT=a.switch(xu,"BEST BUTTER: OFF","Best butter","TOP 1-3 of the game, or UPGRADES")a.butList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i1)},i1)a.list(a.butList,5)end do local i2=a.crt a.heading(i2,"Crates","only ticked crates are opened")
local xv=a.card(i2,"Opening")a.crateT=a.switch(xv,"OPEN CRATES: ON","Open ticked crates","the rest are left for the game")
a.bcT=a.switch(xv,"BEST CRATE: OFF","Best crate too","the game's dearest one, new ones too")a.crtList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i2)},i2)a.list(a.crtList,5)end do local f5=a.pet a.heading(f5,"Pets","adopt, wish, fuse Bigs and Huges")
local f6=a.card(f5,"Automatic")a.pbT=a.switch(f6,"AUTO ADOPT: OFF","Auto adopt","pets marked BUY, from the pen")
a.pwT=a.switch(f6,"AUTO WISH: OFF","Auto wish","WISH pets, stacked to x5")a.pfT=a.switch(f6,"AUTO FUSE: OFF","Auto fuse","Bigs and Huges, never weakening a team")
a.pInfo=a.grow(f6,10,l.dim)a.note(f6,"BUY adopt it  -  ANY / BIG only its Big  -  WISH keep a wish going  -  AUTO fuse it as the plan says  /  KEEP never fuse it")
local xw=a.card(f5,"The plan","best teams with every pet")a.planInfo=a.grow(xw,10,l.text)a.note(xw,"Copies are bought and wished for until you have what these teams need. A fuse only happens when every team is at least as good after it, so nothing gets weaker on the way.")
a.petList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=a.nextIn(f5)},f5)
a.list(a.petList,4)end do a.heading(a.team,"Teams","the right pets at the right moment")a.teamList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(a.team)},a.team)a.list(a.teamList,8)end do local i3=a.srv a.heading(i3,"Server","other players, the campfire, staying hidden")
local i4=a.card(i3,"Helping")a.helpT=a.switch(i4,"HELP WAXES: OFF","Help waxes","other players' waxes in this server")
a.helpGT=a.switch(i4,"GUILD CALLS: OFF","Guild calls","answer guildmates' \"need help\" calls")a.gxpT=a.switch(i4,"GUILD XP BUYS: OFF","Guild XP buys","spend guild points on Guild XP gifts (shop)")
a.srvHelp=a.line(i4,l.info)local xx=a.card(i3,"Campfire")a.campT=a.switch(xx,"CAMPFIRE: OFF","Sit at the campfire","+50% cash for each camper")
a.srvCamp=a.line(xx,l.accent2)local oJ=a.card(i3,"Ghost")a.ghostT=a.switch(oJ,"GHOST: OFF","Ghost mode","HELP: hidden helps  FULL: underground")
a.srvGhost=a.line(oJ,l.dim)a.note(oJ,"The round C button's small chip switches ghost too, without opening this window.",24)
end do local f7=a.adm a.heading(f7,"Admin abuse","the show, its boosts and the farm in it")local xy=a.card(f7,"When")
a.admBig=Q(a.row(xy,22),"-",15,l.text,true)a.admBig.Font=af.x a.admSub=Q(a.row(xy,14),"",10,l.dim,false)local If=a.card(f7,"Boosts now")
a.admBoost=a.grow(If,11,l.text)local oK=a.card(f7,"What the farm does")a.shT=a.switch(oK,"GRAB SHOWER: ON","Grab the butter shower","wanted pieces first, then the rarest")
a.snapT=a.switch(oK,"SNAP GLAZE: ON","Glaze team for the snap","every wax finishes at once")a.admStat=a.line(oK,l.accent)
local xz=a.card(f7,"Show feed")a.admFeed=L("TextLabel",{Size=UDim2 .new(1,0,0,70),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="nothing yet",LayoutOrder=a.nextIn(xz)},xz)
aa(a.admFeed,7)a.pad(a.admFeed,7,5,7,5)end do local cX=a.set a.heading(cX,"Settings","kept on your phone, per config")
local i5=a.card(cX,"Config")an=a.row(i5,28)a.cfgName=iN(an,"default","config name",UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))
a.cfgSave=aj(an,"SAVE",l.good,11,UDim2 .new(0.5,3,0,0),UDim2 .new(0.25,-6,1,0))a.cfgLoad=aj(an,"LOAD",l.accent,11,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
an=a.row(i5,26)a.cfgPrev=aj(an,"<",l.panel2,12,UDim2 .new(0,0,0,0),UDim2 .new(0,30,1,0))a.cfgPick=aj(an,"(none saved)",l.raise,10,UDim2 .new(0,34,0,0),UDim2 .new(1,-68,1,0))
a.cfgNext=aj(an,">",l.panel2,12,UDim2 .new(1,-30,0,0),UDim2 .new(0,30,1,0))a.cfgAuto=a.switch(i5,"LOAD IT ON LAUNCH: OFF","Load on launch","this config comes back every start")
a.cfgMsg=a.grow(i5,10,l.dim)local oL=a.card(cX,"Starting")a.startT=a.switch(oL,"START FARMING ON LOAD: ON","Start farming on load","START / STOP also sets this")
a.autoB=a.actions(oL,{{"INSTALL AUTOEXEC LOADER",l.panel2}})a.autoMsg=a.grow(oL,9,l.dim)local oM=a.card(cX,"If the game drops me")
a.rejT=a.switch(oM,"AUTO REJOIN: ON","Auto rejoin","after a disconnect or a restart")a.rejB=a.actions(oM,{{"REJOIN NOW",l.panel2}})
a.rejMsg=a.grow(oM,9,l.dim)local bE=a.card(cX,"Performance")a.pfCalm=a.switch(bE,"NO ANIMATIONS: OFF","No animations","stack squish, rainbows, pets walking")
a.pfLite=a.switch(bE,"LITE MODE: OFF","Lite mode","roll show, fireworks, toppings, labels off")a.pfBases=a.switch(bE,"BASES: ALL DRAWN","Bases","hidden bases' stacks also leave memory")
a.pfFps=a.switch(bE,"FPS CAP: GAME","FPS cap","lower keeps the phone cooler")a.pfHud=a.switch(bE,"HIDE GAME HUD: OFF","Hide the game's menus")
a.pfRender=a.switch(bE,"STOP 3D: OFF","Stop 3D","blank the world behind this window")an=a.row(bE,28)Q(an,"rejoin above",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.36,-10,1,0))
a.pfMem=iN(an,tostring(e.MemLimit),"1250",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))Q(an,"MB",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,22,1,0))
a.pfMemSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))a.pfInfo=a.line(bE,l.good)a.note(bE,"Everything here is undone when switched off or on KILL. Rejoin above: this phone struggles past ~1 GB; 0 = never.",24)
local Ig=a.card(cX,"Your game passes","read from the game")a.passInfo=a.grow(Ig,10,l.text)local Ih=a.card(cX,"About")
a.note(Ih,"CHURN "..cg.." for Stack A Butter Squishy. The round C button hides or shows this window - hold and drag it anywhere. Drag this window by its top bar. The farm keeps running either way.",40)
end for MR,Ii in ipairs({a.ghostT,a.bestT,a.pfBases,a.pfFps,a.cfgAuto})do a.chips(Ii)end local xA=L("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true},oj)
a.tgRoot=L("Frame",{Size=UDim2 .new(0,42,0,42),Position=c.togPos and UDim2 .new(0,c.togPos[1],0,c.togPos[2])or UDim2 .new(0,10,0.45,-20),
BackgroundColor3=l.accent,BorderSizePixel=0,Active=true},xA)aa(a.tgRoot,21)a.stroke(a.tgRoot,l.white,0.75)a.grad(a.tgRoot,l.white,Color3 .fromRGB(255,170,120),45)
a.tgBtn=L("TextButton",{Text="C",Size=w2,BackgroundTransparency=1,Font=af.x,TextSize=19,TextColor3=l.ink,AutoButtonColor=false},a.tgRoot)
a.tgDot=L("Frame",{Size=UDim2 .new(0,10,0,10),Position=UDim2 .new(1,-10,0,0),BackgroundColor3=l.dim,BorderSizePixel=0},a.tgRoot)
aa(a.tgDot,5)a.stroke(a.tgDot,l.bg,0)a.tgGhost=L("TextButton",{Text="G: OFF",Size=UDim2 .new(0,50,0,18),Position=UDim2 .new(0.5,-25,1,5),
BackgroundColor3=l.panel,Font=af.b,TextSize=9,TextColor3=l.dim,AutoButtonColor=false,BorderSizePixel=0},a.tgRoot)
aa(a.tgGhost,9)a.stroke(a.tgGhost,l.line,0)a.tgGhost.MouseButton1Click:Connect(function()d.cycleGhost()end)function d.paintGhost()
local f8=d.ghostMode()if a.ghostT then a.put(a.ghostT,d.GHOST[f8][1])end if a.tgGhost then a.tgGhost.Text=d.GHOST[f8][2]
a.tgGhost.BackgroundColor3=f8==2 and l.accent or(f8==1 and l.warn or l.panel)a.tgGhost.TextColor3=f8>0 and l.ink or l.dim
end end local bF={built=false,boxes={},at=0}function a.check(i6,oN)i6 .Text=oN and"✓"or""i6 .BackgroundColor3=oN and l.accent or l.bg
i6 .TextColor3=l.ink local oO=i6 .Parent if oO and oO:IsA("TextButton")then oO.BackgroundColor3=oN and l.lit or l.raise end
end local function xC(xD,xE)e.Targets[xD]=xE or nil local xF=bF.boxes[xD]if xF then a.check(xF,xE)end end local function oP()
for Ij,Ik in pairs(bF.boxes)do a.check(Ik,e.Targets[Ij]==true)end end function a.tickBox(Il)local oQ=L("TextButton",{Text="",Size=UDim2 .new(0,20,0,20),Position=UDim2 .new(1,-27,0.5,-10),
BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.x,TextSize=13,TextColor3=l.ink,AutoButtonColor=false},Il)aa(oQ,6)
a.stroke(oQ,l.line,0)return oQ end local f9 local function Im()local In=a.card(a.butList,"Butter list")local oR=a.row(In,26)
a.butInfo=Q(oR,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))local Io=aj(oR,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))
local Ip=aj(oR,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))Io.MouseButton1Click:Connect(function()
for Iq in pairs(e.Targets)do e.Targets[Iq]=nil end oP()end)Ip.MouseButton1Click:Connect(function()ae.at=0 ki()
f9(true)end)end f9=function(Ir)if not ki()then if not a.butEmpty then a.butEmpty=Q(a.row(a.butList,40),"butter list not loaded yet - open this tab again in a moment",11,l.warn,false)
end return end if bF.built and not Ir and bF.at==ae.at then return end for MS,i7 in ipairs(a.butList:GetChildren())do
if i7:IsA("Frame")or i7:IsA("TextButton")or i7:IsA("TextLabel")then i7:Destroy()end end bF.boxes,a.butEmpty={},nil
Im()for MT,i8 in ipairs(ae.rarOrder)do local oS=of[i8]or l.text local cY=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(a.butList)},a.butList)aa(cY,11)a.stroke(cY,oS,0.7)a.list(cY,4)a.pad(cY,7,7,7,8)
local oT=a.row(cY,22)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=oS,BorderSizePixel=0},oT)
local Is=Q(oT,i8:upper(),11,oS,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-74,1,0))Is.Font=af.x local It=aj(oT,"ALL",l.panel2,9,UDim2 .new(1,-54,0.5,-10),UDim2 .new(0,54,0,20))
local Iu=i8 It.MouseButton1Click:Connect(function()local xG=ae.members[Iu]or{}local xH=false for MU,Iv in ipairs(xG)do if not e.Targets[Iv]then xH=true break end end
for MV,Iw in ipairs(xG)do xC(Iw,xH)end end)for MW,oU in ipairs(ae.members[i8]or{})do local i9=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,26),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(cY)},cY)aa(i9,8)local xI=Q(i9,am(oU),11,l.text,false,UDim2 .new(0,10,0,0),UDim2 .new(1,-44,1,0))
xI.TextWrapped,xI.TextTruncate=false,Enum.TextTruncate.AtEnd local xJ=a.tickBox(i9)bF.boxes[oU]=xJ local xK=oU
local function xL()xC(xK,not e.Targets[xK])end i9 .MouseButton1Click:Connect(xL)xJ.MouseButton1Click:Connect(xL)
end end oP()bF.built,bF.at=true,ae.at end function N.paint()for Ix,Iy in pairs(N.boxes)do a.check(Iy,e.CrateTicks[Ix]==true)end
if a.crtInfo then local oV,oW=0,0 for MX in pairs(N.boxes)do oV=oV+1 end for MY,Iz in pairs(e.CrateTicks)do if Iz then oW=oW+1 end end
a.put(a.crtInfo,("%d crates, %d ticked"):format(oV,oW))end if a.crateT then M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end
end function N.build()for MZ,i_ in ipairs(a.crtList:GetChildren())do if i_:IsA("Frame")or i_:IsA("TextButton")or i_:IsA("TextLabel")then i_:Destroy()end
end N.boxes={}local oX=a.card(a.crtList,"All of them","worst first")local oY=a.row(oX,26)a.crtInfo=Q(oY,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))
local IA=aj(oY,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))local IB=aj(oY,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
W(IA.MouseButton1Click:Connect(function()e.CrateTicks={}N.paint()end))W(IB.MouseButton1Click:Connect(function()N.build()end))
for M0,bG in ipairs(N.list())do local xM=of[bG.rar or""]or l.text local dT=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,28),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(oX)},oX)aa(dT,8)L("Frame",{Size=UDim2 .new(0,3,0,14),Position=UDim2 .new(0,6,0.5,-7),BackgroundColor3=xM,BorderSizePixel=0},dT)
local xN=Q(dT,(bG.title or bG.name)..(bG.guess and"  (?)"or""),11,xM,true,UDim2 .new(0,15,0,0),UDim2 .new(0.62,-15,1,0))
xN.TextWrapped,xN.TextTruncate=false,Enum.TextTruncate.AtEnd local IC=Q(dT,bG.price and("$"..av(bG.price))or(bG.rar or""),10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0.38,-34,1,0))
IC.TextXAlignment=Enum.TextXAlignment.Right local xO=a.tickBox(dT)N.boxes[bG.k]=xO local xP=bG.k local function xQ()
e.CrateTicks[xP]=(not e.CrateTicks[xP])or nil N.paint()end W(dT.MouseButton1Click:Connect(xQ))W(xO.MouseButton1Click:Connect(xQ))
end N.built=N.at N.paint()end local xR="farm"a.tabKeys={"farm","run","but","crt","pet","team","srv","adm","set","alt"}
local function aW(cZ)xR=cZ for ID,oZ in ipairs(a.tabKeys)do a[oZ].Visible=(oZ==cZ)local ja=a.tabsAll[ID]if ja then
local o0=oZ==cZ ja.b.BackgroundTransparency,ja.b.TextTransparency,ja.bar.Visible=o0 and 0 or 1,o0 and 0 or 0.45,o0
end end if cZ=="pet"and not o.built then pcall(o.build)end if cZ=="team"and not A.built then pcall(A.build)end
if cZ=="crt"and(N.built~=N.at or not next(N.boxes))then N.build()end if cZ=="but"then f9(false)end end o.RC={Common=Color3 .fromRGB(120,220,120),Rare=Color3 .fromRGB(90,170,255),Epic=Color3 .fromRGB(190,110,255),
Legendary=Color3 .fromRGB(255,210,70),Mythic=Color3 .fromRGB(255,90,150),Exotic=Color3 .fromRGB(90,235,215),Cosmic=Color3 .fromRGB(150,130,255)}
function a.flag(o1,xS,xT,xU)if xU then o1 .Text=xU end o1 .BackgroundColor3=xS and xT or l.bg o1 .TextColor3=xS and a.ink(xT)or l.dim
end function o.paintRow(xV)local c0=o.rows and o.rows[xV]if not c0 then return end local c1=e.Pets[xV]or{}local xW=tonumber(c1 .f)==-1
a.flag(c0 .b,c1 .b,l.good)a.flag(c0 .g,c1 .g,l.accent,c1 .g and"BIG"or"ANY")a.flag(c0 .w,c1 .w,l.warn)a.flag(c0 .f,not xW,l.good,xW and"KEEP"or"AUTO")
if c0 .row then c0 .row.BackgroundColor3=(c1 .b or c1 .w)and l.lit or l.raise end end function o.flag(o2,jb)local bk=e.Pets[o2]or{}
if jb=="f"then bk.f=tonumber(bk.f)~=-1 and-1 or nil elseif bk[jb]then bk[jb]=nil else bk[jb]=true end e.Pets[o2]=(bk.b or bk.g or bk.w or bk.f)and bk or nil
o.paintRow(o2)end function o.paintAll()for IE in pairs(o.rows or{})do o.paintRow(IE)end if a.pbT then M(a.pbT,e.PetBuy,"AUTO ADOPT: ON","AUTO ADOPT: OFF")
M(a.pwT,e.PetWish,"AUTO WISH: ON","AUTO WISH: OFF")M(a.pfT,e.AutoFuse,"AUTO FUSE: ON","AUTO FUSE: OFF")end end
function y.planText(IF)local xX=y.dreamT if not xX then return"working the plan out..."end local IG,IH=y.needFor(""),y.needFor("Big")
local c2={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(IG,IH,y.slots())}for M1,xY in ipairs(y.dreamTeams or{})do c2[#c2+1]=xY.team:upper()..": "..table.concat(xY.names,", ")end
local jc,jd,je=0,0,0 for xZ,x0 in pairs(xX)do local x1,II=y.have(xZ,IF)local M2,IJ=y.goal(xZ)jc=jc+math.max(0,x0 .Huge-x1 .Huge)
jd=jd+math.max(0,x0 .Big-x1 .Big)je=je+math.max(0,IJ-II)end c2[#c2+1]=(jc+jd+je==0)and"every planned pet is there"
or("to go: %d Huge, %d Big | %d more copies to find"):format(jc,jd,je)if y.fuseMsg~=""then c2[#c2+1]=y.fuseMsg end
return table.concat(c2,"\n")end function o.live()if not o.built then o.build()return end if z()-(o.liveAt or 0)<1 then return end
o.liveAt=z()local o3=o.wishes()local dU=o.data()for jf,o4 in pairs(o.rows)do local x2=y.status(jf,dU)o4 .desc.Text=(o3[jf]and("wishing %dm | "):format(math.ceil(o3[jf]/60))or"")..(x2 and(x2 .." | ")or"")..o4 .boostText
o4 .desc.TextColor3=o3[jf]and l.text or l.dim end if a.planInfo then a.put(a.planInfo,y.planText(dU))end local x3=tonumber(K:GetAttribute("PetWishCredits"))or 0
a.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(dU and#(dU.pets or{})or 0,dU and tonumber(dU.maxOwned)or 60,
av(o.money()),x3>0 and(" | free wishes "..x3)or"",o.buyMsg~=""and o.buyMsg or"-",o.wishMsg~=""and o.wishMsg or"-")
end function o.build()local jg=o.info()for M3,jh in ipairs(a.petList:GetChildren())do if jh:IsA("Frame")or jh:IsA("TextLabel")or jh:IsA("TextButton")then jh:Destroy()end
end o.rows={}if not jg then Q(a.row(a.petList,30),"pet list not loaded yet - open this tab again in a moment",11,l.warn,false)
o.built=false return end local dV={}for M4,x4 in ipairs(o.order())do local o5=jg.Pets[x4].rarity or"?"dV[o5]=dV[o5]or{}
table.insert(dV[o5],x4)end local dW={}for M5,x5 in ipairs(jg.Rarities or{})do if dV[x5]then dW[#dW+1]=x5 end end
for x6 in pairs(dV)do if not table.find(dW,x6)then dW[#dW+1]=x6 end end for M6,o6 in ipairs(dW)do local ji=o.RC[o6]or l.text
local c3=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,BorderSizePixel=0,LayoutOrder=a.nextIn(a.petList)},a.petList)
aa(c3,11)a.stroke(c3,ji,0.7)a.list(c3,4)a.pad(c3,7,7,7,8)local x7=a.row(c3,18)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=ji,BorderSizePixel=0},x7)
local IK=Q(x7,o6:upper(),11,ji,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-11,1,0))IK.Font=af.x for M7,jj in ipairs(dV[o6])do
local f_=L("Frame",{Size=UDim2 .new(1,0,0,54),BackgroundColor3=l.raise,BorderSizePixel=0,LayoutOrder=a.nextIn(c3)},c3)
aa(f_,8)local o7=Q(f_,o.nice(jj),11,ji,true,UDim2 .new(0,9,0,5),UDim2 .new(1,-172,0,22))o7 .TextWrapped,o7 .TextTruncate=false,Enum.TextTruncate.AtEnd
local IL,IM=pcall(function()return jg.describe(jj)end)local x8=IL and tostring(IM)or""local o8=Q(f_,x8,9,l.dim,false,UDim2 .new(0,9,0,31),UDim2 .new(1,-18,0,19))
o8 .TextYAlignment,o8 .TextTruncate=Enum.TextYAlignment.Top,Enum.TextTruncate.AtEnd local function jk(IN,IO,IP)
local x9=aj(f_,IN,l.bg,8,UDim2 .new(1,IO,0,5),UDim2 .new(0,IP,0,22))x9 .AutoButtonColor=true return x9 end local x_,ya,yb,yc=jk("BUY",-164,30),jk("ANY",-131,30),jk("WISH",-98,34),jk("AUTO",-61,56)
local jl=jj x_.MouseButton1Click:Connect(function()o.flag(jl,"b")end)ya.MouseButton1Click:Connect(function()o.flag(jl,"g")end)
yb.MouseButton1Click:Connect(function()o.flag(jl,"w")end)yc.MouseButton1Click:Connect(function()o.flag(jl,"f")end)
o.rows[jj]={b=x_,g=ya,w=yb,f=yc,name=o7,desc=o8,boostText=x8,row=f_}end end o.built=true o.paintAll()end function d.paint()
M(a.pfLite,e.Lite,"LITE MODE: ON","LITE MODE: OFF")M(a.pfCalm,e.Calm,"NO ANIMATIONS: ON","NO ANIMATIONS: OFF")
M(a.pfHud,e.HideHud,"HIDE GAME HUD: ON","HIDE GAME HUD: OFF")M(a.pfRender,e.NoRender,"STOP 3D: ON","STOP 3D: OFF")
M(a.pfBases,e.HideBases,d.BASES[d.basesMode()],d.BASES[0])M(a.pfFps,(e.FpsCap or 0)~=0,"FPS CAP: "..tostring(e.FpsCap),"FPS CAP: GAME")
if not a.pfMem:IsFocused()then a.pfMem.Text=tostring(e.MemLimit)end end function d.applyAll()if e.Lite then d.lite(true)end
if e.Calm then d.calm(true)end if e.HideHud then d.hideHud(true)end if e.NoRender then d.render(true)end if e.HideBases then d.bases(true)end
if(e.FpsCap or 0)~=0 then d.cap(e.FpsCap)end d.paint()end W(a.pfLite.MouseButton1Click:Connect(function()d.lite(not e.Lite)d.paint()end))
W(a.pfCalm.MouseButton1Click:Connect(function()d.calm(not e.Calm)d.paint()end))W(a.pfHud.MouseButton1Click:Connect(function()d.hideHud(not e.HideHud)d.paint()end))
W(a.pfRender.MouseButton1Click:Connect(function()d.render(not e.NoRender)d.paint()end))W(a.pfBases.MouseButton1Click:Connect(function()d.setBases((d.basesMode()+1)%3)d.paint()end))
W(a.pfFps.MouseButton1Click:Connect(function()local IQ=table.find(d.CAPS,e.FpsCap or 0)or 1 local yd=d.CAPS[(IQ%#d.CAPS)+1]
if not d.cap(yd)and yd~=0 then D("this executor cannot cap fps")end d.paint()end))W(a.pfMemSet.MouseButton1Click:Connect(function()
local o9=tonumber(a.pfMem.Text)if o9 and o9>=0 then e.MemLimit=math.floor(o9)end d.paint()end))function A.names()
local o_={"(none)"}for M8,IR in ipairs((A.teams()))do o_[#o_+1]=IR.name end return o_ end function A.cycle(pa,IS)
local jm=A.names()local IT=e[pa]~=""and e[pa]or"(none)"local jn=table.find(jm,IT)or 1 jn=((jn-1+IS)%#jm)+1 e[pa]=jm[jn]=="(none)"and""or jm[jn]
A.paint()end function A.paint()if not A.built then return end M(a.tmT,e.Teams,"AUTO TEAMS: ON","AUTO TEAMS: OFF")
M(a.tmBuild,e.AutoBuild,"AUTO BUILD TEAMS: ON","AUTO BUILD TEAMS: OFF")local pb={}for M9,IU in ipairs((A.teams()))do pb[IU.name]=true end
for IV,ye in pairs(A.pick)do local dX=e[IV]ye.Text=dX==""and"(none)"or(pb[dX]and dX or(dX.." (missing)"))ye.TextColor3=(dX~=""and not pb[dX])and l.bad or l.text
end if not a.tmLead:IsFocused()then a.tmLead.Text=tostring(e.GlazeLead)end a.tmInfo.Text=(A.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(A.switches,A.finished,A.glazed,y.fused)
..(y.buildMsg~=""and("\n"..y.buildMsg)or"")local IW,jo=o.srv(),{}for M_,jp in ipairs(A.list or{})do jo[#jo+1]=("st %-2s %-22s %9s  helps %d"):format(jp.st.Name,am(T(jp.name)):sub(1,22),A.clock(jp.ends-IW),jp.helps)
end a.tmList.Text=#jo>0 and table.concat(jo,"\n")or"no waxes running"end function A.build()for Na,jq in ipairs(a.teamList:GetChildren())do
if jq:IsA("Frame")or jq:IsA("TextLabel")or jq:IsA("TextButton")then jq:Destroy()end end A.pick={}local jr=a.card(a.teamList,"Automatic")
a.tmT=a.switch(jr,"AUTO TEAMS: OFF","Auto teams","the right saved team for each moment")a.tmT.MouseButton1Click:Connect(function()
e.Teams=not e.Teams if e.Teams and e.TeamNormal==""then e.TeamNormal=A.current()end A.paint()end)a.tmBuild=a.switch(jr,"AUTO BUILD TEAMS: OFF","Auto build teams","again after new pets or fuses")
a.tmBuild.MouseButton1Click:Connect(function()e.AutoBuild=not e.AutoBuild A.paint()end)a.tmBuildNow=a.actions(jr,{{"BUILD TEAMS NOW",l.warn}})
a.tmBuildNow.MouseButton1Click:Connect(function()if A.editing then return end y.buildMsg="building..."task.spawn(function()local IY,IZ=pcall(y.rebuild,"you asked")if not IY then D("BUILD ERR "..tostring(IZ))end end)
end)a.tmInfo=a.grow(jr,10,l.dim)local yf=a.card(a.teamList,"Which team when")local function js(jt,I0,I1)local ga=a.row(yf,54)
Q(ga,I0,11,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,15))local yg=Q(ga,I1,9,l.dim,false,UDim2 .new(0,2,0,14),UDim2 .new(1,-4,0,13))
yg.TextWrapped,yg.TextTruncate=false,Enum.TextTruncate.AtEnd local I2=aj(ga,"<",l.panel2,12,UDim2 .new(0,0,0,29),UDim2 .new(0,30,0,24))
local yh=aj(ga,"(none)",l.bg,10,UDim2 .new(0,34,0,29),UDim2 .new(1,-68,0,24))local I3=aj(ga,">",l.panel2,12,UDim2 .new(1,-30,0,29),UDim2 .new(0,30,0,24))
I2 .MouseButton1Click:Connect(function()A.cycle(jt,-1)end)I3 .MouseButton1Click:Connect(function()A.cycle(jt,1)end)
yh.MouseButton1Click:Connect(function()A.cycle(jt,1)end)A.pick[jt]=yh end js("TeamNormal","Normal","the rest of the time: money + luck")
js("TeamFull","Full","every station busy: money + wax speed")js("TeamGlaze","Glaze","worn just before a wax finishes")
local ju=a.row(yf,26)Q(ju,"glaze lead",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.36,-2,1,0))a.tmLead=iN(ju,tostring(e.GlazeLead),"45",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))
Q(ju,"s",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,12,1,0))local I4=aj(ju,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
I4 .MouseButton1Click:Connect(function()local jv=tonumber(a.tmLead.Text)if jv and jv>=5 and jv<=600 then e.GlazeLead=math.floor(jv)else a.tmLead.Text=tostring(e.GlazeLead)end
A.paint()end)js("TeamWax","Wax","while a butter is placed: head starts")local yi=a.card(a.teamList,"Your waxes","time left, helps")
a.tmList=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=false,Text="",LayoutOrder=a.nextIn(yi)},yi)aa(a.tmList,7)a.pad(a.tmList,7,5,7,6)
local I5=a.card(a.teamList,"How it works")a.note(I5,"Every running wax goes at the speed of the pets you wear right now (the times above are the stations' own countdowns), head starts are decided when a butter is placed, and the glaze is rolled when a wax finishes. So: WAX team while placing, GLAZE team at a finish, FULL while every station is busy, NORMAL while stations wait. The lead counts in glaze-team time.",84)
A.built=true A.paint()end local function I6()a.secB.Text=tostring(e.Every)M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")if not e.Ghost then task.spawn(function()while c.busy do ah(0.1)end if not F.home then pcall(d.unpin)end end)end
M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
if e.AutoStart~=c.running then fJ(e.AutoStart,true)end if c.winPos then a.root.Position=UDim2 .new(0,c.winPos[1],0,c.winPos[2])end
if c.togPos then a.tgRoot.Position=UDim2 .new(0,c.togPos[1],0,c.togPos[2])end b8(a.root)b8(a.tgRoot)c.lastCollect=z()
oP()N.paint()pcall(o.paintAll)pcall(A.paint)pcall(d.applyAll)end local function I7(yj)task.spawn(function()yj.TextColor3=l.bad
task.wait(0.8)if c.alive then yj.TextColor3=l.text end end)end local function yk()local yl=a.secB.Text:match("^%s*(%d+)%s*$")
local gb=yl and tonumber(yl)if not gb or gb<1 then a.secB.Text=tostring(e.Every)I7(a.secB)D("interval must be a whole number >= 1")
return end if gb==e.Every then return end e.Every,c.lastCollect=gb,z()D("collect every "..gb.."s")end local function O(I8,I9)W(I8 .MouseButton1Click:Connect(I9))end
O(a.secSet,yk)W(a.secB.FocusLost:Connect(yk))O(a.colT,function()e.Collect,c.lastCollect=not e.Collect,z()M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
end)O(a.sellT,function()e.SellJunk=not e.SellJunk M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")end)O(a.sellB,function()
c.sellFails=0 task.spawn(au,"selling...",vA)end)O(a.arT,function()e.AutoRoll=not e.AutoRoll task.spawn(E.apply,"you asked",true)
end)O(a.crateT,function()e.Crates=not e.Crates M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end)O(a.helpT,function()
e.Help=not e.Help F.nextAt,F.msg=0,e.Help and"looking for waxes to help"or"off"M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")
end)O(a.helpGT,function()e.HelpGuild=not e.HelpGuild M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
end)O(a.gxpT,function()e.GuildXpBuy=not e.GuildXpBuy M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")
end)O(a.questT,function()e.Quests=not e.Quests J.at=0 M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")end)O(a.campT,function()
e.Campfire=not e.Campfire H.nextAt,H.fails,H.lost=0,0,0 M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")end)
O(a.ghostT,d.cycleGhost)function q.paint()M(a.snapT,e.SnapGlaze~=false,"SNAP GLAZE: ON","SNAP GLAZE: OFF")M(a.ixT,e.AutoIndex,"AUTO INDEX: ON","AUTO INDEX: OFF")
M(a.bestT,(e.Best or 0)>0,e.Best==4 and"BEST: UPGRADES"or("BEST: TOP "..tostring(e.Best)),"BEST BUTTER: OFF")
M(a.bcT,e.BestCrate,"BEST CRATE: ON","BEST CRATE: OFF")M(a.shT,e.Shower,"GRAB SHOWER: ON","GRAB SHOWER: OFF")
end function q.changed(I_)task.spawn(function()pcall(q.tick)if I_ and not q.on()then q.fails,q.pauseUntil=0,0 pcall(q.sync,true)end
end)q.paint()end O(a.ixT,function()local Ja=q.on()e.AutoIndex=not e.AutoIndex q.discAt=-100 q.changed(Ja)end)
O(a.bestT,function()local Jb=q.on()e.Best=((e.Best or 0)+1)%5 q.stackAt=-100 q.changed(Jb)end)O(a.bcT,function()
local Jc=q.on()e.BestCrate=not e.BestCrate q.changed(Jc)end)O(a.shT,function()e.Shower=not e.Shower q.paint()
end)O(a.snapT,function()e.SnapGlaze=e.SnapGlaze==false q.paint()end)O(a.pbT,function()e.PetBuy=not e.PetBuy o.paintAll()end)
O(a.pwT,function()e.PetWish=not e.PetWish o.paintAll()end)O(a.pfT,function()e.AutoFuse=not e.AutoFuse o.paintAll()end)
function q.admPaint()local b_=o.srv()local ca pcall(function()q.aac=q.aac or require(ag:FindFirstChild("AdminAbuseClient"))
ca=q.aac:GetState()end)local dY,cb="nothing scheduled","the game has not announced one"if type(ca)=="table"then
local gc,a6,cc=tostring(ca.Phase or""),tonumber(ca.StartsAt),tonumber(ca.EndsAt)if a6 and a6<1e9 then a6=nil end
if cc and cc<1e9 then cc=nil end if gc=="Countdown"and a6 then dY,cb="starts in "..A.clock(a6-b_),os.date("%a %H:%M",math.floor(a6)).." your time"
elseif gc=="Live"and cc then dY,cb="LIVE  -  "..A.clock(cc-b_).." left","the farm is grabbing, waxing and glazing through it"
elseif gc~=""and gc~="Idle"and cc and cc>b_ then dY,cb=gc:lower().."  -  "..A.clock(cc-b_).." left","after the show"
elseif a6 and a6>b_ then dY,cb="next: "..os.date("%a %H:%M",math.floor(a6)),"your time"elseif a6 then dY,cb="no show coming","last one: "..os.date("%a %d %b, %H:%M",math.floor(a6)).." your time"
end if type(ca.Kind)=="string"and ca.Kind~=""then cb=cb.."  |  "..ca.Kind end end a.put(a.admBig,dY)a.put(a.admSub,cb)
local dZ,pc={},ag:FindFirstChild("AdminShow")if pc then local Jd,Je=pcall(function()return pc:GetAttributes()end)
for ym,d0 in pairs(Jd and Je or{})do local jw=type(ym)=="string"and ym:match("^(.-)Mult$")local pd=jw and tonumber(pc:GetAttribute(jw.."Until"))
if jw and type(d0)=="number"and d0~=1 and d0~=0 and pd and pd>b_ then dZ[#dZ+1]=("%s  x%s   %s left"):format(jw:gsub("(%l)(%u)","%1 %2"),(d0%1==0)and tostring(d0)or("%.2f"):format(d0),
A.clock(pd-b_))end end end table.sort(dZ)a.put(a.admBoost,#dZ>0 and table.concat(dZ,"\n")or"no admin boost running right now")
a.admBoost.TextColor3=#dZ>0 and l.accent or l.dim local jx=0 for Nb in pairs(P.drops)do jx=jx+1 end local yn=q.snapAt and(q.snapAt-b_)
a.put(a.admStat,("shower %d grabbed, %d missed%s  |  snap %s"):format(P.got,P.miss,jx>0 and(", "..jx.." falling")or"",
yn and("in "..math.max(0,math.floor(yn)).."s")or"none coming"))a.put(a.admFeed,#q.feed>0 and table.concat(q.feed,"\n",math.max(1,#q.feed-6))
or"nothing yet - the show's effects appear here as they happen")end O(a.crateB,function()j.lastFail,j.summonFails,j.ignoreUntil,c.crateFails=0,0,0,0
task.spawn(au,"opening crate...",eE,true)end)O(a.padB,function()c.plot=bI()or c.plot local yo,pe=aq(),c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(yo and pe and pe:IsA("BasePart"))then D("SET PAD: need character and plot")return end c.manualPad=pe.CFrame:ToObjectSpace(yo.HumanoidRootPart.CFrame)
FK(c.manualPad)D("collect pad saved at your position")end)O(a.startB,function()fJ(not c.running)end)O(a.buyB,function()
c.plot=bI()or c.plot task.spawn(au,"buying (manual)...",rc,true)end)O(a.plB,function()c.plot=bI()or c.plot task.spawn(au,"waxing (manual)...",rj)
end)O(a.tabFarm,function()aW("farm")end)O(a.tabRun,function()aW("run")end)O(a.tabSrv,function()aW("srv")end)O(a.tabAdm,function()aW("adm")end)
O(a.tabBut,function()aW("but")end)O(a.tabSet,function()aW("set")end)O(a.tabCrt,function()aW("crt")end)O(a.tabPet,function()aW("pet")end)
O(a.tabTeam,function()aW("team")end)O(a.tabAlt,function()aW("alt")if type(a.altShown)=="function"then pcall(a.altShown)end end)
a.mk,a.lbl,a.button,a.round,a.C,a.FT,a.click=L,Q,aj,aa,l,af,O do local Jf=a.card(a.alt,"Alts","several accounts in one server")
a.altNote=Q(a.row(Jf,40),"The team module is not running on this account. Load the farm with altboot.lua to use it.",10,l.dim,false)
a.altNote.TextWrapped,a.altNote.TextYAlignment=true,Enum.TextYAlignment.Top end local function Jg(pf)c.hidden=pf
a.root.Visible=not pf a.tgBtn.TextColor3=pf and l.text or l.ink end w8(a.tgBtn,a.tgRoot,function()b8(a.tgRoot)
c.togPos=iS(a.tgRoot)or c.togPos end)O(a.tgBtn,function()if(c.dragMoved[a.tgBtn]or 0)<8 then Jg(not c.hidden)end
c.dragMoved[a.tgBtn]=0 end)local aO,aA={},0 local function cd()aO=qC()if#aO==0 then a.cfgPick.Text="(none saved)"
aA=0 return end if aA<1 or aA>#aO then aA=1 end a.cfgPick.Text=aO[aA]..("  (%d/%d)"):format(aA,#aO)end local function yp()
local yq=c.autoload~=nil a.cfgAuto.Text=yq and("LOAD IT ON LAUNCH: "..c.autoload)or"LOAD IT ON LAUNCH: OFF"a.cfgAuto.BackgroundColor3=yq and l.accent or l.panel2
end local function pg()local yr=a.cfgName.Text:gsub("^%s+",""):gsub("%s+$","")if yr~=""then return yr end return(aA>0 and aO[aA])or""
end O(a.cfgSave,function()c.winPos=iS(a.root)or c.winPos c.togPos=iS(a.tgRoot)or c.togPos local ys,yt=em(pg())
a.cfgMsg.Text=ys and("saved as "..yt)or("could not save: "..yt)a.cfgMsg.TextColor3=ys and l.good or l.bad cd()
D(a.cfgMsg.Text)end)local function Jh(ph)local pj,yu=ko(ph)a.cfgMsg.Text=pj and("loaded "..yu)or("could not load: "..yu)
a.cfgMsg.TextColor3=pj and l.good or l.bad if pj then a.cfgName.Text=ph I6()task.spawn(E.apply,"config "..ph)
end D(a.cfgMsg.Text)end O(a.cfgLoad,function()Jh(pg())end)O(a.cfgPick,function()cd()if aA>0 then a.cfgName.Text=aO[aA]end
end)O(a.cfgPrev,function()if#aO==0 then cd()return end aA=(aA-2)%#aO+1 cd()a.cfgName.Text=aO[aA]end)O(a.cfgNext,function()
if#aO==0 then cd()return end aA=aA%#aO+1 cd()a.cfgName.Text=aO[aA]end)O(a.cfgAuto,function()if c.autoload then
kp(nil)a.cfgMsg.Text="it will not load a config on launch"else local gd=pg()local yv=false for Nc,Ji in ipairs(qC())do if Ji==gd then yv=true end end
local Jj=yv or em(gd)if Jj and gd~=""then kp(gd)cd()a.cfgMsg.Text=gd.." will load every time the script starts"
else a.cfgMsg.Text="name the config and save it first"end end a.cfgMsg.TextColor3=l.dim yp()end)O(a.autoB,function()
local yw,yx=Ax()a.autoMsg.Text=yw and("installed. "..yx)or("failed: "..yx)a.autoMsg.TextColor3=yw and l.good or l.bad
D(a.autoMsg.Text)end)O(a.startT,function()e.AutoStart=not e.AutoStart M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
end)O(a.rejT,function()e.Rejoin=not e.Rejoin M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")end)O(a.rejB,function()en("you asked")end)
local bl=false O(a.minB,function()bl=not bl a.tabs.Visible,a.railLine.Visible,a.railBg.Visible=not bl,not bl,not bl
if bl then for Nd,Jk in ipairs(a.tabKeys)do a[Jk].Visible=false end a.strip.Position,a.strip.Size=UDim2 .new(0,8,0,V.head+6),UDim2 .new(1,-16,0,V.status)
else a.strip.Position,a.strip.Size=UDim2 .new(0,V.rail+8,0,V.head+6),UDim2 .new(1,-(V.rail+16),0,V.status)aW(xR)
end a.root.Size=UDim2 .new(0,V.w,0,bl and(V.head+V.status+12)or V.h)a.minB.Text=bl and"+"or"-"end)local function jy()
if not c.alive then return end c.alive,c.running=false,false pcall(d.restoreAll)pcall(gs)for Ne,Jl in ipairs(jI)do pcall(function()Jl:Disconnect()end)end
pcall(function()if type(a8 .SAB_NC)=="table"and a8 .SAB_NC.h==c.ncH then a8 .SAB_NC.h=nil end end)if c.hidPurchaseApp then pcall(function()c.hidPurchaseApp.Enabled=true end)end
pcall(function()ol:Destroy()end)pcall(function()xA:Destroy()end)if a8 .SAB_KILL==jy then a8 .SAB_KILL=nil end
end a8 .SAB_KILL=jy O(a.killB,jy)O(a.xB,jy)w8(a.title,a.root,function()b8(a.root)c.winPos=iS(a.root)or c.winPos
end)local function yy()local ge,c4=c.reason,c.level if c.busy then ge,c4=c.busyText,"ok"elseif not c.running then
local Nf,yz,Jm=wa()if c.capHit then ge,c4=yz,"bad"else ge,c4="[stopped] "..yz,(Jm=="bad")and"bad"or"idle"end c.reason,c.level=ge,c4
end local d1=c.running and l.good or(c.capHit and l.bad or l.dim)if a.lit.dot~=d1 then a.lit.dot=d1 a.dot.BackgroundColor3,a.tgDot.BackgroundColor3,a.runL.TextColor3,a.pillEdge.Color=d1,d1,d1,d1
a.runL.Text=c.running and"RUNNING"or(c.capHit and"BLOCKED"or"STOPPED")end if a.lit.tg~=c.hidden then a.lit.tg=c.hidden a.tgRoot.BackgroundColor3=c.hidden and l.panel2 or l.accent end
if c.hidden then return end a.put(a.reason,ge)if a.lit.bar~=c4 then a.lit.bar=c4 a.bar.BackgroundColor3=G1[c4]or l.dim end
if bl then return end if a.lit.run~=c.running then a.lit.run=c.running a.startB.Text,a.startB.BackgroundColor3=c.running and"STOP"or"START",c.running and l.warn or l.good
a.startB.TextColor3=l.ink end M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")M(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")
local ce=z8()if a.farm.Visible then local Jn,Jo=gp()a.put(a.sBought,tostring(c.bought))a.put(a.sPlaced,tostring(c.placed))a.put(a.sSold,tostring(c.sold))
a.put(a.sColl,tostring(c.collected))a.put(a.sFree,Jn.."/"..Jo)local yA=(c.running and e.Collect)and math.max(0,math.ceil(e.Every-(z()-c.lastCollect)))or nil
local yB=ad()a.put(a.info,("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(
av(bm()),c.rolls,c.gifts,c.crates,yB and am(T(yB))or"nothing",j.on and("   ["..j.title.." window open]")or"",
yA and("in "..yA.."s")or"off"))a.put(a.tgt,(#ce==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#ce<=3)and table.concat(ce,", ")or(#ce.." butters ticked"))))
if a.lit.tgt~=(#ce==0)then a.lit.tgt=(#ce==0)a.tgt.TextColor3=(#ce==0)and l.bad or l.good end if a.logN~=c.logN then a.logN=c.logN a.log.Text=table.concat(gj,"\n")end
end if a.run.Visible then a.put(a.padL,c.manualPad and"pad: saved"or(c.padPart and("auto: "..c.padPart.Name)or"pad: not found"))
end if a.srv.Visible then a.put(a.srvHelp,(e.Help or e.HelpGuild)and F.msg or"helping is off")a.put(a.srvCamp,e.Campfire and H.msg or"campfire is off")
a.put(a.srvGhost,d.ghostMode()>0 and(d.hold and"hidden right now"or"up right now")or"you are visible as normal")
end if a.adm.Visible then pcall(q.admPaint)end if a.butInfo and a.but.Visible then a.put(a.butInfo,("%d butters, %d rarities\n%d ticked"):format(ae.n,#ae.rarOrder,#ce))
end if a.but.Visible and bF.at~=ae.at then f9(false)end if a.crt.Visible then if N.built~=N.at then N.build()else N.paint()end
end if a.pet.Visible then o.live()end if a.set.Visible then a.put(a.pfInfo,("%d fps  |  memory %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
if a.passInfo then a.put(a.passInfo,d.passText())end end if a.team.Visible then A.paint()end if a.farm.Visible then
a.put(a.helpL,"help  "..((e.Help or e.HelpGuild)and F.msg or"off"))a.put(a.campL,"camp  "..(e.Campfire and H.msg or"off")..(d.ghostMode()>0 and(d.hold and" | ghost: hidden"or" | ghost: up")or""))
a.put(a.questL,"quests  "..(e.Quests and(J.msg~=""and J.msg or"checking...")or"off"))a.put(a.ixL,q.msg)local yC=(E.rec.on and"on"or"")..(E.rec.off and((E.rec.on and"/"or"").."off")or"")
a.put(a.arL,E.msg~=""and E.msg or("auto roll  %s | knows %s%s"):format(E.isOn()and"running"or"stopped",yC~=""and yC or"nothing yet",#E.rec.rules>0 and" + choices"or""))
if a.lit.arL~=(E.msg~="")then a.lit.arL=(E.msg~="")a.arL.TextColor3=E.msg~=""and l.warn or l.dim end end end a8 .SAB={S=c,CFG=e,EV=ab,U=a,sg=ol,CAT=ae,LEARN=al,buildList=f9,
logAll=d6,evAll=d7,AR=E,CR=N,PF=d,PX=o,TM=A,CRATE=j,FU=y,HX=F,CF=H,QX=J,IX=q,SH=P,saveConfig=em,loadConfig=ko,setAutoload=kp}
D(cg.." loaded")if c.uiErrs>0 then D("UI: "..c.uiErrs.." properties skipped")end aW("farm")b8(a.root)b8(a.tgRoot)
if iP then pcall(function()W(iP:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)b8(a.root)
b8(a.tgRoot)end))end)end cd()yp()if c.config and c.config~=""then a.cfgName.Text=c.config end M(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
M(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")M(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
M(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")M(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
M(a.gxpT,e.GuildXpBuy,"GUILD XP BUYS: ON","GUILD XP BUYS: OFF")M(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")
d.paintGhost()q.paint()pcall(o.paintAll)M(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")M(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")
M(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")a.secB.Text=tostring(e.Every)
pcall(d.applyAll)pcall(yy)task.spawn(function()local yD=Av()a.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(yD and("\n(backup: "..yD..")")or"")
local yE=ej(ar.exec)if yE and not yE:find("SAB autoloader v2",1,true)then gM(ar.exec,ar.stub)D("autoexec updated: it now loads the newest version from GitHub")
end a.autoMsg.Text=(ej(ar.exec)~=nil)and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(AD)end)task.spawn(function()while c.alive do local Jp,Jq=pcall(yy)if not Jp then D("UI ERR "..tostring(Jq))end
task.wait((c.hidden or bl)and 1.5 or 0.4)end end)task.spawn(function()local Jr,Js=pcall(AL)if not Jr then D("HOOK ERR "..tostring(Js))end
end)task.spawn(function()pcall(zu)if j.loadSeq and not j.learned then local jz={}for yF=1,20 do if j.loadSeq[yF]then jz[#jz+1]=j.loadSeq[yF]end end
if#jz>0 then j.learned={seq=jz,mode=j.loadMode}D("remembered how to open crates directly")end end if ki()then D(("catalog: %d butters in %d rarities"):format(ae.n,#ae.rarOrder))end
local Jt,yG=pcall(FM)if Jt and yG and c.alive and not c.manualPad then c.manualPad=yG end end)task.spawn(function()
while c.alive do local pk,pl=pcall(o.buyTick)if not pk then D("PET ERR "..tostring(pl))task.wait(5)end pk,pl=pcall(o.wishTick)
if not pk then D("WISH ERR "..tostring(pl))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local jA,yH=0,z()
W(game:GetService("RunService").Heartbeat:Connect(function()jA=jA+1 if d.hideI<=#d.hideQ or d.dropI<=#d.dropQ or(d.queue and#d.queue>0)then pcall(d.hideStep)end end))
W(game:GetService("RunService").Heartbeat:Connect(function()if d.hold then pcall(d.pinTick)end end))d.noteAt=z()
while c.alive do task.wait(1)local yI=z()d.fps,jA,yH=jA/math.max(yI-yH,0.001),0,yI local Ju,Jv=pcall(d.tick)if not Ju then D("PERF ERR "..tostring(Jv))task.wait(5)end
end end)task.spawn(function()task.wait(10)while c.alive do local Jw,Jx=pcall(y.tick)if not Jw then D("FUSE ERR "..tostring(Jx))task.wait(10)end
task.wait(4)end end)task.spawn(function()while c.alive do local Jy,Jz=pcall(A.tick)if not Jy then D("TEAM ERR "..tostring(Jz))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local jB=ag:WaitForChild("Remotes",30)local yJ=jB and jB:WaitForChild("ClanEvent",30)
if yJ and c.alive then W(yJ.OnClientEvent:Connect(function(JA,JB)if JA=="call"then pcall(F.onCall,JB)end end))
end local yK=jB and jB:FindFirstChild("RollConfirmAsk")if yK and c.alive then W(yK.OnClientEvent:Connect(function(JC)J.asked=JC or"butter"end))end
end)task.spawn(function()while c.alive do task.wait(20)if e.Calm then pcall(d.calmScan)pcall(d.walkPatch,true)end
end end)task.spawn(function()local pm=ag:WaitForChild("Remotes",30)if not(pm and c.alive)then return end local function jC(JD,JE)
local pn=pm:FindFirstChild(JD)if pn and pn:IsA("RemoteEvent")then W(pn.OnClientEvent:Connect(function(...)pcall(JE,...)end))end
end jC("NewSquishyDiscovered",function(po,yL)if type(po)~="string"then return end q.disc=q.disc or{}q.disc[T(po)]=true
D(("INDEX: %s%s is in your Index now"):format(am(T(po)),yL and(" ("..tostring(yL)..")")or""))end)jC("IndexRefresh",q.loadDisc)
jC("IndexRowComplete",function(JF)D("INDEX: the whole "..tostring(JF).." row is complete")end)jC("AdminShow",q.admin)
local yM=pm:FindFirstChild("AdminShowSync")if yM then local JG,yN=pcall(function()return yM:InvokeServer()end)
if JG and type(yN)=="table"then for Ng,JH in pairs(yN)do pcall(P.add,JH)end end end while c.alive do local JI,JJ=pcall(q.tick)
if not JI then q.msg="index error: "..tostring(JJ)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while c.alive do local JK,JL=pcall(J.tick)if not JK then D("QUEST ERR "..tostring(JL))task.wait(30)end task.wait(3)
end end)task.spawn(function()while c.alive do task.wait(20)pcall(gs)end end)pcall(E.watchCache)c.ncRec=function(JM,jD,...)
if c.alive and(jD=="InvokeServer"or jD=="FireServer")then local yO,yP=pcall(function()return JM.Name end)if yO and yP=="CrateAction"and not j.replaying then pcall(j.saw,jD,...)
elseif yO and yP=="AutoRollAction"and not E.replaying then pcall(E.saw,jD,...)end end end function c.ncInstall()
local pp=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local cf=pp.SAB_NC if type(cf)=="table"and cf.old then return true end cf={BLOCK={}}pp.SAB_NC=cf local yU=pcall(function()
local JO=(type(newcclosure)=="function")and newcclosure or function(JN)return JN end local yQ=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
cf.old=hookmetamethod(game,"__namecall",JO(function(yR,...)local yS=cf.h if yS then local yT=getnamecallmethod()
local JP,JQ=pcall(yS,yR,yT,...)if JP and JQ==cf.BLOCK then return nil end if yQ then yQ(yT)end end return cf.old(yR,...)
end))end)if not yU then pp.SAB_NC=nil end return yU end if e.NcHook then pcall(c.ncInstall)end pcall(function()
local pq=(type(getgenv)=="function"and getgenv())or _G if type(pq.SAB_NC)=="table"then pq.SAB_NC.h=function(JR,JS,...)if c.alive then pcall(c.ncRec,JR,JS,...)end return nil end
c.ncH=pq.SAB_NC.h end end)pcall(function()local d2=getgenv and getgenv()or _G c.robuxBlocked=0 d2 .SAB_NOROBUX=d2 .SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local bH=d2 .SAB_NOROBUX local c5=game:GetService("MarketplaceService")
local JT={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local gf=d2 .SAB_NC if type(gf)~="table"then return end gf.h=function(ps,d3,...)if not c.alive then return nil end
pcall(c.ncRec,ps,d3,...)if ps==c5 and type(d3)=="string"and d3:sub(1,6)=="Prompt"then bH.n,bH.last=bH.n+1,d3 return gf.BLOCK
end if d3=="FireServer"or d3=="InvokeServer"then local yV,d4=pcall(function()return ps.Name end)local pt,Nh,JU=...
if yV and d4=="ClanRequest"and(pt=="refresh"or(pt=="create"and JU=="robux"))then d4="ClanRequest "..pt end if yV and(JT[d4]or d4=="ClanRequest refresh"or d4=="ClanRequest create")and c.alive then
bH.n,bH.last=bH.n+1,d4 return gf.BLOCK end end return nil end c.ncH=gf.h end)local function gg(yW,JV)pcall(function()
W(c5[yW]:Connect(function(JW,pu)bH.n,bH.last=bH.n+1,yW..(pu~=nil and(" #"..tostring(pu))or"")pcall(JV,JW,pu)end))
end)end gg("PromptProductPurchaseRequested",function(pv,JX)c5:SignalPromptProductPurchaseFinished(typeof(pv)=="Instance"and pv.UserId or pv,JX,false)
end)gg("PromptGamePassPurchaseRequested",function(JY,JZ)c5:SignalPromptGamePassPurchaseFinished(JY,JZ,false)end)
gg("PromptPurchaseRequested",function(J0,J1)c5:SignalPromptPurchaseFinished(J0,J1,false)end)gg("PromptBundlePurchaseRequested",function(J2,J3)c5:SignalPromptBundlePurchaseFinished(J2,J3,false)end)
gg("PromptPremiumPurchaseRequested",function()c5:SignalPromptPremiumPurchaseFinished(false)end)end local function yX()
local J4,J5=pcall(function()local gh=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if gh and gh:IsA("ScreenGui")then
c.hidPurchaseApp=gh if gh.Enabled then gh.Enabled=false end end end)if not J4 then c.hideErr=tostring(J5)end end
yX()task.spawn(function()local yY=d2 .SAB_NOROBUX.n while c.alive do task.wait(5)yX()local d5=d2 .SAB_NOROBUX
if d5 and d5 .n>yY then c.robuxBlocked,yY=d5 .n,d5 .n D(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(d5 .last,d5 .n))
end end end)end)if jG then W(K.Idled:Connect(function()pcall(function()jG:CaptureController()jG:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for Ni=1,90 do if not c.alive then return end if K:GetAttribute("AutoRollOn")~=nil and aq()and(c.plot or bI())then break end
task.wait(1)end task.wait(2)if e.AutoRoll then E.apply("joined")end while c.alive do task.wait(30)local jE=cn()
if jE and q.on()and not aP(jE.name)then jE=nil end if c.alive and e.AutoRoll and c.running and not E.isOn()and not jE and not ad()
and not j.waiting and not j.on and not c.busy then E.apply("it was off")end end end)task.spawn(function()if not e.AutoStart then return end
c.reason,c.level="waiting for the game to load, then starting","wait"for Nj=1,120 do if not c.alive then return end
if c.running then return end c.plot=c.plot or bI()if aq()and c.plot and q.any()then fJ(true,true)D("started by itself")
return end task.wait(1)end if c.alive and not c.running then D("gave up waiting to start - tap START")end end)
task.spawn(function()c.plot=bI()c.lastCollect=z()while c.alive do if c.running then local J6,yZ=pcall(GW)if not J6 and yZ~=jH then D("LOOP ERR "..tostring(yZ))end
end task.wait(0.1)end end)jF("ready - the window is at the top left")end local J8,pw=xpcall(y3,function(J7)return tostring(J7).."\n"..debug.traceback()end)
if not J8 then pcall(function()warn("SAB "..cg.." ERROR: "..tostring(pw))end)jF("ERROR while starting - see the red box")
pcall(function()setclipboard("SAB "..cg.." ERROR: "..tostring(pw))end)pcall(function()local y0=(type(getgenv)=="function"and getgenv())or _G
if type(y0 .SAB_KILL)=="function"then y0 .SAB_KILL()end for Nk,J9 in ipairs({"SABFarmGui","SABToggle"})do local y1=K.PlayerGui:FindFirstChild(J9)
if y1 then y1:Destroy()end end end)pcall(function()local gi=Instance.new("ScreenGui")gi.Name="SABError"gi.ResetOnSpawn=false
gi.DisplayOrder=1000 local a7=Instance.new("TextBox")a7 .Size=UDim2 .new(0,340,0,170)a7 .Position=UDim2 .new(0,10,0,50)
a7 .BackgroundColor3=Color3 .fromRGB(90,20,20)a7 .TextColor3=Color3 .new(1,1,1)a7 .TextSize=11 a7 .TextWrapped=true
a7 .ClearTextOnFocus=false a7 .TextXAlignment=Enum.TextXAlignment.Left a7 .TextYAlignment=Enum.TextYAlignment.Top
a7 .Text="SAB "..cg.." failed to start. Send this text:\n"..tostring(pw)a7 .Parent=gi gi.Parent=K:WaitForChild("PlayerGui")
end)end

local ce="v33"local pu=game:GetService("Players")local K=pu.LocalPlayer or pu.PlayerAdded:Wait()local function jC(yX)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="CHURN "..ce,Text=yX,Duration=6})
end)end jC("script started")local function yY()local ag=game:GetService("ReplicatedStorage")local ak=game:GetService("Workspace")
local pv=game:GetService("UserInputService")local c4=(type(getgenv)=="function"and getgenv())or _G if type(c4 .SAB_KILL)=="function"then pcall(c4 .SAB_KILL)end
local z=(type(tick)=="function")and tick or os.clock local jD=(function()local yZ,y0=pcall(function()return game:GetService("VirtualUser")end)return yZ and y0 or nil end)()
local e={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={picniccrate=true},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,
BuyGap=1.2,PlaceTries=3,PadDwell=0.7,PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,
TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,
RenderBlack=true,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,Campfire=true,
Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,}local c={
alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=z(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,}local ab={name=nil,rar=nil,at=z(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}
local E={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}local j={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,
rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,ours=false,byYou=false,openedAt=0,win=nil}
local o,A,d,y,F,H,J={},{},{},{},{},{},{}local q,P={},{}local jE={}local jF,gi,d3,d4={},{},{},{}local function W(pw)jF[#jF+1]=pw return pw end
local function ah(y1)task.wait(y1)if not c.alive then error(jE,0)end end local function D(gj)gj=os.date("%H:%M:%S").." "..tostring(gj)
table.insert(gi,1,gj)if#gi>6 then table.remove(gi)end c.logN=(c.logN or 0)+1 d3[#d3+1]=gj if#d3>80 then table.remove(d3,1)end
end local function gk(px)if type(px)~="string"then return""end return(px:lower():gsub("[^%w]",""))end local function T(y2)
local py=gk(y2)local jG=py:gsub("butter$","")if jG==""then jG=py end return jG end local function aP(jH)if type(jH)~="string"then return false end
local jI=T(jH)if jI==""then return false end if q.isLimited and q.isLimited(jH)then return q.limitedHere()end
if q.want then return q.want(jI)end return e.Targets[jI]==true end local function y3(d5)d5=d5:lower()return d5:find("squishy",1,true)~=nil or d5:match("butter$")~=nil or d5:match("butter[^%a]")~=nil
end local jJ={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function av(d6)if type(d6)~="number"then return"?"end
local gl=1 while math.abs(d6)>=1000 and gl<#jJ do d6=d6/1000 gl=gl+1 end local y4=string.format("%.2f",d6):gsub("%.?0+$","")
return y4 ..jJ[gl]end local function y5(pz)if type(pz)~="string"then return nil end local y6,d7=pz:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local jK=tonumber(y6)if not jK then return nil end if d7==""then return jK end local y7={qd="qa",qn="qi"}d7=y7[d7:lower()]or d7
for y8,y9 in ipairs(jJ)do if y9:lower()==d7:lower()then return jK*1000^(y8-1)end end return nil end local function bl()
local jL=K:FindFirstChild("MoneyValue")if jL and type(jL.Value)=="number"then return jL.Value end local pA=K:GetAttribute("BoardValueMoney")
if type(pA)=="number"then return pA end local pB=K:FindFirstChild("leaderstats")if pB then for J2,y_ in ipairs({"Cash","Money","Coins"})do
local jM=pB:FindFirstChild(y_)if jM and type(jM.Value)=="number"then return jM.Value end end end end local function gm(za)
local jN=za:GetFullName()if c.plot then local jO=c.plot:GetFullName()if jN:sub(1,#jO)==jO then return jN:sub(#jO+2)end
end return jN end local function aq()local gn=K.Character if gn and gn:FindFirstChild("HumanoidRootPart")then
local pC=gn:FindFirstChildOfClass("Humanoid")if pC and pC.Health>0 then return gn end end end local function bH()
local jP=ak:FindFirstChild("Plots")if not jP then return nil end local function pD(zb)local pE=zb:FindFirstChild("Plate")
return pE~=nil and pE:FindFirstChild("EditStackAttachment",true)~=nil end local pF=K:GetAttribute("PlotNumber")
if pF~=nil then local jQ=jP:FindFirstChild(tostring(pF))if jQ and pD(jQ)then return jQ end end for J3,pG in ipairs(jP:GetChildren())do
if pD(pG)then return pG end end end local function d8(pH)local bI=pH and pH.Parent for J4=1,6 do if not bI then return nil end
if bI:IsA("BasePart")then return bI end if bI:IsA("Model")then return bI.PrimaryPart or bI:FindFirstChildWhichIsA("BasePart",true)end
bI=bI.Parent end end local function pI(pJ)local jR=pJ.Parent if jR and jR:IsA("Attachment")then return jR.WorldPosition end
local pK=d8(pJ)return pK and pK.Position end local function pL()local c5=c.plot and c.plot:FindFirstChild("Plate")
if not c5 then return nil end if c5:IsA("BasePart")then return c5 .Position end if c5:IsA("Model")then return c5:GetPivot().Position end
local pM=c5:FindFirstChildWhichIsA("BasePart",true)return pM and pM.Position end local function pN()local jS={}
local pO=c.plot and c.plot:FindFirstChild("WaxStations")if pO then for J5,zc in ipairs(pO:GetChildren())do local pP=zc:FindFirstChild("SquishyPlaceHolder")
local jT=pP and pP:FindFirstChild("PlacePrompt")if jT and jT:IsA("ProximityPrompt")then jS[#jS+1]=jT end end end
return jS end local function go()local pQ,jU=pN(),0 for J6,zd in ipairs(pQ)do if zd.Enabled then jU=jU+1 end end
local jV=#pQ local jW=K:GetAttribute("WaxStations")if type(jW)=="number"and jW>jV then jV=jW end return jU,jV
end local function ze()local pR=aq()local pS=pR and pR.HumanoidRootPart.Position local jX,pT for J7,jY in ipairs(pN())do
if jY.Enabled then local pU=pI(jY)local pV=(pU and pS)and(pU-pS).Magnitude or 1e9 if not jX or pV<pT then jX,pT=jY,pV end
end end return jX end local function pW()local gp=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not gp then return nil end local pX=gp:FindFirstChild("BuyPromptAttachment")local gq=(pX and pX:FindFirstChild("BuyPrompt"))or gp:FindFirstChild("BuyPrompt",true)
if gq and gq:IsA("ProximityPrompt")and gq:IsDescendantOf(gp)then return gq end end local pY={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local zf={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local al={order={},price={},dirty=false}local M={seen={},at=0,boxes={},built=0}local ae={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local jZ="SAB_order.txt"local function gr()if not al.dirty or type(writefile)~="function"then return end local aG={}
for zg,zh in pairs(al.price)do aG[#aG+1]="P|"..zg.."|"..string.format("%.0f",zh)end for zi,zj in pairs(al.order)do aG[#aG+1]="O|"..zi.."|"..table.concat(zj,",")end
if j.learned and j.enc then aG[#aG+1]="M|mode|"..tostring(j.learned.mode or"")for zk,gs in ipairs(j.learned.seq)do
local pZ={}for p0=1,gs.n do pZ[p0]=j.enc(gs.args[p0])end aG[#aG+1]=("A|%d|%s|%d|%s"):format(zk,gs.m,gs.n,table.concat(pZ,";"))
end end local function j0(zl,zm,gt)local p1={}for p2=1,gt.n do p1[p2]=j.enc(gt.args[p2])end aG[#aG+1]=("R|%d|%s|%s|%d|%s"):format(zm,zl,gt.m,gt.n,table.concat(p1,";"))
end if j.enc then for zn,zo in ipairs(E.rec.rules)do j0("rules",zn,zo)end if E.rec.on then j0("on",0,E.rec.on)end
if E.rec.off then j0("off",0,E.rec.off)end end for J8,d9 in pairs(M.seen)do aG[#aG+1]=("K|%s|%s|%s|%s"):format(d9 .name,d9 .title or"",d9 .rar or"",d9 .price and string.format("%.0f",d9 .price)or"")
end if pcall(writefile,jZ,table.concat(aG,"\n"))then al.dirty=false end end local function zp()if type(isfile)~="function"or type(readfile)~="function"then return end
local zq,zr=pcall(isfile,jZ)if not(zq and zr)then return end local zs,p3=pcall(readfile,jZ)if not(zs and type(p3)=="string")then return end
for zt in p3:gmatch("[^\n]+")do local c6,c7,bm=zt:match("^(%a)|([^|]+)|(.*)$")if c6=="P"then al.price[c7]=tonumber(bm)
elseif c6=="M"then j.loadMode=(bm~=""and bm~="nil")and bm or nil elseif c6=="A"and j.dec then local p4=tonumber(c7)
local p5,gu,zu=bm:match("^([^|]+)|(%d+)|(.*)$")if p4 and p5 then gu=tonumber(gu)local p6,gv={},0 for zv in(zu..";"):gmatch("([^;]*);")do
gv=gv+1 if gv<=gu then p6[gv]=j.dec(zv)end end j.loadSeq=j.loadSeq or{}j.loadSeq[p4]={m=p5,n=gu,args=p6}end elseif c6=="R"and j.dec then
local p7=tonumber(c7)local gw,zw,gx,zx=bm:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if p7 and gw then gx=tonumber(gx)
local p8,gy={},0 for zy in(zx..";"):gmatch("([^;]*);")do gy=gy+1 if gy<=gx then p8[gy]=j.dec(zy)end end local j1={m=zw,n=gx,args=p8}
if gw=="rules"then E.rec.rules[p7]=j1 elseif gw=="on"then E.rec.on=j1 elseif gw=="off"then E.rec.off=j1 end end
elseif c6=="K"then local p9,p_,zz=bm:match("^([^|]*)|([^|]*)|(.*)$")M.seen[M.key(c7)]={name=c7,title=p9~=""and p9 or nil,
rar=p_~=""and p_ or nil,price=tonumber(zz)}elseif c6=="O"and bm~=""then local gz={}for zA in bm:gmatch("[^,]+")do gz[#gz+1]=zA end
if#gz>0 then al.order[c7]=gz end end end end local function zB(gA)if type(gA)~="table"then return end local cf,qa=gA.rarity,gA.contents
if type(cf)~="string"or cf==""or type(qa)~="table"then return end local d_={}for J9,gB in ipairs(qa)do if type(gB)=="table"and type(gB.butter)=="string"then
d_[#d_+1]={n=gB.butter,ch=tonumber(gB.chance)or 0}end end if#d_==0 then return end table.sort(d_,function(zC,zD)return zC.ch>zD.ch end)
local ea,eb={},false for zE,zF in ipairs(d_)do ea[zE]=zF.n end local j2=al.order[cf]if not j2 or#j2~=#ea then eb=true end
if not eb then for qb=1,#ea do if j2[qb]~=ea[qb]then eb=true break end end end al.order[cf]=ea local j3=tonumber(gA.price)
if j3 and al.price[cf]~=j3 then al.price[cf]=j3 eb=true end if eb then al.dirty=true ae.at=0 D("learned the "..cf.." order from its crate")
end end local function c8(zG,zH)local zI=zG:FindFirstChild(zH,true)local zJ,j4=pcall(function()return zI.Text end)
return(zJ and type(j4)=="string"and j4~="")and j4 or nil end local function am(qc)return ae.pretty[qc]or qc end
M.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function M.key(zK)return gk(zK or"")end
function M.learn(bn)if type(bn)~="table"or type(bn.name)~="string"then return end local j5=M.key(bn.name)local bo=M.seen[j5]or{}
local zL=(M.seen[j5]==nil)or(tonumber(bn.price)and bo.price~=tonumber(bn.price))bo.name,bo.title=bn.name,bn.title or bo.title
bo.rar,bo.price=bn.rarity or bo.rar,tonumber(bn.price)or bo.price M.seen[j5]=bo if zL then M.at,al.dirty=z(),true end
end function M.wanted(qe)if qe==nil then return false end local j6=M.key(qe)return e.CrateTicks[j6]==true or(e.BestCrate and q.bestCrate~=nil and(j6==q.bestCrate or j6==q.bestCrateTitle))
end function M.list()local c9={}for zM,gC in ipairs(M.base)do c9[M.key(gC[1])]={name=gC[1],title=gC[2],rar=gC[3],i=zM}end
for J_,ec in ipairs(ae.rarOrder)do local qf=false for Ka,zN in pairs(c9)do if zN.rar==ec then qf=true break end end
if not qf and ec~="?"then local qg=ec:gsub("[^%w]","").."Crate"c9[M.key(qg)]={name=qg,title=ec.." Crate",rar=ec,i=50,guess=true}
end end for qh,gD in pairs(M.seen)do local a8=c9[qh]or{i=100}a8 .name,a8 .title,a8 .rar=gD.name or a8 .name,gD.title or a8 .title,gD.rar or a8 .rar
a8 .price,a8 .guess=gD.price or a8 .price,nil c9[qh]=a8 end local ed,gE={},{}for zO,zP in ipairs(pY)do ed[zP]=zO end
for zQ,qi in ipairs(ae.rarOrder)do ed[qi]=ed[qi]or(20+zQ)end for zR,ee in pairs(c9)do ee.k=zR ee.price=ee.price or al.price[ee.rar or""]
gE[#gE+1]=ee end table.sort(gE,function(cg,cj)if cg.price and cj.price and cg.price~=cj.price then return cg.price<cj.price end
local qj,qk=ed[cg.rar or""]or 99,ed[cj.rar or""]or 99 if qj~=qk then return qj<qk end if(cg.i or 100)~=(cj.i or 100)then return(cg.i or 100)<(cj.i or 100)end
return cg.k<cj.k end)return gE end local function zS()local ql=ag:FindFirstChild("Assets")local qm=ql and ql:FindFirstChild("Squishies")
if not qm then return false end local j7,qo,c_={},{},{}local gF=0 for Kb,gG in ipairs(qm:GetChildren())do local ef=T(gG.Name)
if ef~=""and not j7[ef]then local gH=c8(gG,"RarityText")or"?"j7[ef]=gH qo[ef]=c8(gG,"NameText")or gG.Name c_[gH]=c_[gH]or{}
table.insert(c_[gH],ef)gF=gF+1 end end if gF==0 then return false end for qp,zT in pairs(c_)do local qq=al.order[qp]or zf[qp]
local j8={}if qq then for zU,zV in ipairs(qq)do j8[T(zV)]=zU end end table.sort(zT,function(qr,qs)local j9,j_=j8[qr],j8[qs]
if j9 and j_ then return j9<j_ end if j9 then return true end if j_ then return false end return am(qr)<am(qs)
end)end local ka={}for zW,zX in ipairs(pY)do ka[zX]=zW end local gI,ck={},{}for zY in pairs(c_)do gI[#gI+1]=zY end
pcall(function()for zZ,z0 in ipairs(require(ag.Modules.SquishyRNG).Keys)do ck[z0]=zZ end end)table.sort(gI,function(da,db)
if ck[da]and ck[db]and ck[da]~=ck[db]then return ck[da]<ck[db]end local kb,kc=al.price[da],al.price[db]if kb and kc and kb~=kc then return kb<kc end
local kd,ke=ka[da],ka[db]if kd and ke then return kd<ke end if kd then return true end if ke then return false end
return da<db end)ae.rar,ae.pretty,ae.members,ae.rarOrder,ae.n,ae.at=j7,qo,c_,gI,gF,z()return true end local function kf()
if ae.at==0 or(z()-ae.at)>120 then pcall(zS)end return ae.n>0 end local function z1(z2)local qt=T(z2)return ae.rar[qt]or(ab.name and T(ab.name)==qt and ab.rar)or"?"
end local function z3()local gJ={}local z4=((e.Best or 0)>0 and next(q.best or{}))and q.best or e.Targets for z5,z6 in pairs(z4)do if z6 then gJ[#gJ+1]=am(z5)end end
table.sort(gJ)return gJ end local ar={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..K.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function qu()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function gK(qv)if type(makefolder)~="function"then return end local z7,z8=pcall(isfolder,qv)if not(z7 and z8)then pcall(makefolder,qv)end
end local function eg(qw)if type(isfile)~="function"or type(readfile)~="function"then return nil end local z9,z_=pcall(isfile,qw)
if not(z9 and z_)then return nil end local Aa,Ab=pcall(readfile,qw)return Aa and Ab or nil end local function gL(Ac,Ad)
if type(writefile)~="function"then return false end return(pcall(writefile,Ac,Ad))end local function qx(Ae)local eh={}
if type(listfiles)~="function"then return eh end local Af,qy=pcall(listfiles,Ae)if not Af or type(qy)~="table"then return eh end
for Kc,Ag in ipairs(qy)do eh[#eh+1]=tostring(Ag)end return eh end local function qz()local gM={}for Kd,Ah in ipairs(qx(ar.cfg))do
local qA=Ah:match("([^/\\]+)%.txt$")if qA then gM[#gM+1]=qA end end table.sort(gM)return gM end local function Ai()
local ac={"V|1"}ac[#ac+1]="N|Every|"..tostring(e.Every)ac[#ac+1]="N|GlazeLead|"..tostring(e.GlazeLead)ac[#ac+1]="N|FpsCap|"..tostring(e.FpsCap)
ac[#ac+1]="N|MemLimit|"..tostring(e.MemLimit)ac[#ac+1]="N|Best|"..tostring(e.Best or 0)for Ke,qB in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ac[#ac+1]="S|"..qB.."|"..e[qB]end
do local gN={}for Aj,gO in pairs(e.Pets)do local qC=(gO.b and"b"or"")..(gO.g and"g"or"")..(gO.w and"w"or"")..(tonumber(gO.f)==-1 and"k"or"")
if qC~=""then gN[#gN+1]=Aj.."|"..qC end end table.sort(gN)ac[#ac+1]="P|-"for Kf,Ak in ipairs(gN)do ac[#ac+1]="P|"..Ak end
end for Kg,qD in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ac[#ac+1]="B|"..qD.."|"..(e[qD]and"1"or"0")end local kg=K:GetAttribute("AutoRollRules")if type(kg)=="string"and kg~=""then e.ARrules,e.ARstop=kg,tostring(K:GetAttribute("AutoRollStop")or"")end
if e.ARrules~=""then ac[#ac+1]="S|rules|"..e.ARrules ac[#ac+1]="S|stop|"..e.ARstop end if c.winPos then ac[#ac+1]=("W|%d|%d"):format(c.winPos[1],c.winPos[2])end
if c.togPos then ac[#ac+1]=("G|%d|%d"):format(c.togPos[1],c.togPos[2])end for Kh,kh in ipairs({{"T",e.Targets},{"K",e.CrateTicks}})do
local gP={}for Al,Am in pairs(kh[2])do if Am then gP[#gP+1]=Al end end table.sort(gP)ac[#ac+1]=kh[1].."|-"for Ki,An in ipairs(gP)do ac[#ac+1]=kh[1].."|"..An end
end return table.concat(ac,"\n")end local function Ao(ki)if type(ki)~="string"or ki==""then return false end local qE,qF,qG,qH,ei={},false,{},false,nil
for Ap in ki:gmatch("[^\n]+")do local aH,ai,aB=Ap:match("^(%a)|([^|]*)|?(.*)$")if aH=="N"and ai=="Every"then local kj=tonumber(aB)
if kj and kj>=1 then e.Every=math.floor(kj)end elseif aH=="N"and(ai=="FpsCap"or ai=="MemLimit")then local kk=tonumber(aB)
if kk and kk>=0 then e[ai]=math.floor(kk)end elseif aH=="N"and ai=="Best"then local gQ=tonumber(aB)if gQ and gQ>=0 and gQ<=4 then e.Best=math.floor(gQ)end
elseif aH=="N"and ai=="GlazeLead"then local gR=tonumber(aB)if gR and gR>=5 and gR<=600 then e.GlazeLead=math.floor(gR)end
elseif aH=="S"and(ai=="TeamNormal"or ai=="TeamFull"or ai=="TeamGlaze"or ai=="TeamWax")then e[ai]=aB elseif aH=="P"and ai~=""then
if not ei then ei={}end if ai~="-"and aB~=""then ei[ai]={b=aB:find("b",1,true)and true or nil,g=aB:find("g",1,true)and true or nil,
w=aB:find("w",1,true)and true or nil,f=aB:find("k",1,true)and-1 or nil}end elseif aH=="B"then if e[ai]~=nil then e[ai]=(aB=="1")end
elseif aH=="S"and ai=="rules"then e.ARrules=aB elseif aH=="S"and ai=="stop"then e.ARstop=aB elseif aH=="W"then
c.winPos={tonumber(ai)or 10,tonumber(aB)or 44}elseif aH=="G"then c.togPos={tonumber(ai)or 10,tonumber(aB)or 300}
elseif aH=="T"and ai~=""then if ai~="-"then qE[ai]=true end qF=true elseif aH=="K"and ai~=""then if ai~="-"then qG[ai]=true end
qH=true end end if qF then e.Targets=qE end if qH then e.CrateTicks=qG end if ei then e.Pets=ei end return true
end local function ej(dc)if not qu()then return false,"this executor cannot write files"end dc=(dc or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")
if dc==""then return false,"give the config a name"end gK(ar.dir)gK(ar.cfg)if not gL(ar.cfg.."/"..dc..".txt",Ai())then return false,"could not write the file"end
c.config=dc return true,dc end local function kl(gS)local qI=eg(ar.cfg.."/"..gS..".txt")if not qI then return false,"no config called "..tostring(gS)end
if not Ao(qI)then return false,"that config looks empty"end c.config=gS return true,gS end local function km(qJ)
gK(ar.dir)gL(ar.auto,qJ or"")c.autoload=qJ end local function Aq()if c.selfPath then return c.selfPath end local gT
for Kj,Ar in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",ar.dir})do for Kk,qK in ipairs(qx(Ar))do local kn=qK:lower()
if kn:sub(-4)==".lua"and(kn:find("sab_farm",1,true)or kn:find("sab farm",1,true))then gT=gT or qK end end end
c.selfPath=gT return gT end ar.stub=[[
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
local function As()if not qu()then return false,"this executor cannot write files"end gK("autoexec")if not gL(ar.exec,ar.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local gU=(function()local At,Au=pcall(function()return game:GetService("TeleportService")end)return At and Au or nil end)()
local function qL()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local Av=queueonteleport or queue_on_teleport return(pcall(Av,ar.stub))end local function ek(Aw)if c.rejoining then return end
c.rejoining=true D("REJOIN ("..Aw..")")pcall(gr)if c.autoload then pcall(ej,c.autoload)end local Ax=qL()D(Ax and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for Kl=1,30 do if not gU then break end pcall(function()gU:Teleport(game.PlaceId,K)end)task.wait(10)
end end)end local function Ay()local Az,qM=pcall(function()return game:GetService("GuiService")end)if Az and qM then
pcall(function()W(qM.ErrorMessageChanged:Connect(function()if e.Rejoin then ek("roblox error message")end end))
end)end pcall(function()local qN=game:GetService("CoreGui")local qO=qN and qN:WaitForChild("RobloxPromptGui",15)
local qP=qO and qO:WaitForChild("promptOverlay",15)if qP then W(qP.ChildAdded:Connect(function(AA)if e.Rejoin and tostring(AA.Name):lower():find("errorprompt",1,true)then ek("disconnect prompt")end
end))end end)if gU then pcall(function()W(gU.TeleportInitFailed:Connect(function()c.rejoining=false if e.Rejoin then task.delay(5,function()ek("teleport retry")end)end
end))end)end end local function qQ(AB)local qR=c.plot and c.plot:FindFirstChild(AB)if not qR then return nil,false end
for Km,ko in ipairs(qR:GetChildren())do if ko:IsA("Model")or ko:IsA("BasePart")then return ko,true end end return nil,true
end local function cl()local bJ=qQ("RolledSquishy")if not bJ then return nil end return{model=bJ,name=bJ.Name,pretty=c8(bJ,"NameText")or am(T(bJ.Name)),
rar=c8(bJ,"RarityText")or z1(bJ.Name),price=c8(bJ,"PriceText")}end local function qS(kp)return type(kp)=="string"and(ae.rar[T(kp)]~=nil or y3(kp))
end local function ad()local kq=qQ("SquishyEquipped")if kq then c.carrySrc,j.heldAt="model",z()return kq.Name,kq end
local qT=K.Character if qT then for Kn,el in ipairs(qT:GetDescendants())do if(el:IsA("Model")or el:IsA("Tool"))and qS(el.Name)then
c.carrySrc,j.heldAt="character",z()return el.Name,el end end end local gV=K:GetAttribute("SquishyEquipped")if type(gV)=="string"and gV~=""and qS(gV)and z()>=(c.carryBlind or 0)then
c.carrySrc="attribute"return gV,nil end c.carrySrc=nil end local function Ko()local Kp,AC=ad()return AC end local function cm()
local em=cl()local gW=em and y5(em.price)local gX=bl()if gW and gX and gX<gW then return gX,gW end if em and type(em.price)=="string"and em.price:find("%d")and not gW then return gX or 0,math.huge end
end local function cn(AD)d4[#d4+1]=os.date("%H:%M:%S").." "..AD if#d4>40 then table.remove(d4,1)end end local function AE(co,gY)
if type(co)~="string"then return end cn(("Roll(%s,%s)"):format(co,tostring(gY)))if co:lower():find("crate",1,true)then
j.rolled,j.rolledAt=co,z()return end ab.seq=ab.seq+1 ab.name,ab.at=co,z()ab.rar=type(gY)=="string"and gY or nil
c.rolls=c.rolls+1 if aP(co)then D(("ROLL %s [%s] = TARGET"):format(co,tostring(gY)))end end local function AF(cp)
if type(cp)~="table"then return end local gZ=cp.butter or cp.itemName if type(gZ)~="string"then return end c.gifts=c.gifts+1
ab.gift,ab.giftAt=gZ,z()if type(cp.giftId)=="string"then local qU=ag:FindFirstChild("Remotes")local qV=qU and qU:FindFirstChild("GiftThanks")
if qV then pcall(function()qV:FireServer(cp.giftId)end)end end cn("Gift("..gZ.." from "..tostring(cp.fromName)..")")
D(("GIFT from %s: %s - it will not be waxed"):format(tostring(cp.fromName),gZ))end local function AG()local qW=ag:WaitForChild("Remotes",30)
if not c.alive then return end if not qW then D("Remotes folder missing - no roll events")return end W(K:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local qX=K:GetAttribute("SquishyEquipped")if type(qX)=="string"and qX~=""then j.heldAt=z()end end))local AM={
SquishyRollAnimation=AE,InitSquishy=function(qY)ab.init,ab.initAt=tostring(qY),z()cn("Init("..tostring(qY)..")")end,
CrateUpdate=function(dd,qZ)pcall(zB,dd)pcall(M.learn,dd)if type(dd)=="table"then local AH=qZ==true or(j.rolled~=nil and z()-j.rolledAt<15)or j.waiting
if not AH then return end local AI=not j.waiting local AJ=j.on j.waiting,j.data,j.at=true,dd,z()j.on=(qZ==true)
j.title=tostring(dd.title or dd.name or"crate")if j.on and not AJ then j.openedAt,j.byYou=z(),not j.ours if j.onShow then task.spawn(j.onShow)end
end if j.on then cn("CrateWindow open("..j.title..")")elseif AI then cn("Crate waiting("..j.title..")")D(j.title.." is waiting on your stand")
end else if j.waiting then cn("Crate gone")end j.on,j.waiting,j.data,j.prompt=false,false,nil,nil local AK=j.byYou
j.summonFails,j.ours,j.byYou=0,false,false if j.onGone then task.spawn(j.onGone,AK)end if j.classify then local AL=z()
task.spawn(function()pcall(j.classify,AL)end)end end end,GiftReceived=AF,}for g0,AN in pairs(AM)do local kr=qW:FindFirstChild(g0)
if kr and kr:IsA("RemoteEvent")then W(kr.OnClientEvent:Connect(AN))elseif g0~="CrateUpdate"and g0~="GiftReceived"then D("remote "..g0 .." missing")end
end end local function ks()local cq=cl()if cq then if aP(cq.name)then return{state="match",shown=cq.pretty,src="pad",info=cq}
end return{state="skip",info=cq,level="idle",text=("on pad: %s [%s] - not ticked"):format(cq.pretty,tostring(cq.rar))}
end if ab.name and(z()-ab.at)<4 then if aP(ab.name)then return{state="match",shown=am(T(ab.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(am(T(ab.name)),tostring(ab.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function g1(AO,AP,AQ,AS)
local g2=RaycastParams.new()g2 .FilterType=Enum.RaycastFilterType.Exclude local kt={K.Character}for Kq,AT in ipairs(AS or{})do kt[#kt+1]=AT end
g2 .FilterDescendantsInstances=kt pcall(function()g2 .RespectCanCollide=true end)local q0=ak:Raycast(Vector3 .new(AO,AP+4,AQ),Vector3 .new(0,-30,0),g2)
return q0 and q0 .Position or nil end local function de(q1)local q2=q1:FindFirstChildOfClass("Humanoid")return((q2 and q2 .HipHeight)or 2)+q1 .HumanoidRootPart.Size.Y/2+0.2
end local function ku(AU,AV)local kv=AU:FindFirstChildOfClass("Humanoid")local AW=z()while z()-AW<AV do if kv and(kv.FloorMaterial~=Enum.Material.Air or kv.SeatPart)then return true end
ah(0.05)end return false end local function aE(AX,kw,kx)local q3=AX.HumanoidRootPart q3 .AssemblyLinearVelocity=Vector3 .new(0,0,0)
q3 .CFrame=kx and CFrame.new(kw,Vector3 .new(kx.X,kw.Y,kx.Z))or CFrame.new(kw)end local function cr(bp,q4)local cs=aq()
if not cs or not bp then return false end local bK=bp.Position local g3=math.clamp(math.max(bp.Size.X,bp.Size.Z)/2+2.2,3,7)
local q5=(q4 and q4 .MaxActivationDistance)or 10 if g3>q5-2 then g3=math.max(2.5,q5-2)end local en={}local function ct(eo)
eo=Vector3 .new(eo.X,0,eo.Z)if eo.Magnitude>0.05 then en[#en+1]=eo.Unit end end local q6=pL()if q6 then ct(q6-bK)end
ct(bp.CFrame.LookVector)ct(-bp.CFrame.LookVector)ct(bp.CFrame.RightVector)ct(-bp.CFrame.RightVector)ct(cs.HumanoidRootPart.Position-bK)
if#en==0 then ct(Vector3 .new(0,0,1))end local AY,g4=de(cs),false for Kr,AZ in ipairs(en)do local g5=bK+AZ*g3
local ky=g1(g5 .X,bK.Y,g5 .Z,{bp})if ky and math.abs(ky.Y-bK.Y)<14 then aE(cs,Vector3 .new(g5 .X,ky.Y+AY,g5 .Z),bK)
if ku(cs,0.7)then g4=true break end end end if not g4 then aE(cs,bK+en[1]*g3+Vector3 .new(0,3,0),bK)g4=ku(cs,1)
end ah(0.12)return g4 end local function q7(ep)if not ep.Parent or not ep.Enabled then return false end pcall(function()ep:InputHoldBegin()end)
ah(math.max(ep.HoldDuration,0)+0.08)pcall(function()ep:InputHoldEnd()end)return true end local function ao(q8,A0)
local A1=z()while z()-A1<A0 do if q8()then return true end ah(0.05)end return q8()end local function eq(df,A2,q9,A3)
local A4=c.zapFirst and{"zap","hold"}or{"hold","zap"}for A5,kz in ipairs(A4)do if A5==2 and(A3 or not(df.Parent and df.Enabled and(not q9 or q9())))then break end
local kA if kz=="hold"then kA=q7(df)else kA=type(fireproximityprompt)=="function"and df.Parent~=nil and df.Enabled and pcall(fireproximityprompt,df)end
if kA and ao(A2,1.2)then c.zapFirst=(kz=="zap")return true,kz end end return false end local function q_(kB)local bL=pW()
if not bL or not bL.Enabled then D("buy: nothing on the pad")return false end do local ra,rb=cm()if ra then c.cashFails=(c.cashFails or 0)+1
c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("not buying: have $%s, price %s"):format(av(ra),rb==math.huge and"unreadable"or("$"..av(rb))))
return false end end local kC=d8(bL)if not kC then D("buy: pad part missing")return false end c.lastBuyAt=z()
local A6,rc=ab.seq,bl()local rd=aq()local A7=rd and(rd.HumanoidRootPart.Position-kC.Position).Magnitude>12 cr(kC,bL)
if A7 then ah(0.4)end if not bL.Enabled then D("buy aborted: pad emptied")return false end local dg=ks()if not kB and dg.state~="match"then
D("buy aborted: "..(dg.text or"pad changed"))c.matchSince=nil return false end local kD=dg.info and dg.info.name or(dg.state=="match"and ab.name)or nil
local function A8()return bL.Enabled and ad()==nil and(kB or ks().state=="match")end local A9,A_=eq(bL,function()
return ad()~=nil or((not bL.Enabled)and(kB or ab.seq==A6))end,A8,cm()~=nil)if A9 then ao(function()return ad()~=nil end,0.8)
local er=ad()local rf=bl()c.holding,c.bought,c.cashFails,c.buyMiss=true,c.bought+1,0,0 c.matchSince=nil ab.name,ab.rar,ab.at=nil,nil,z()
D(("BOUGHT %s%s via %s"):format(er and am(T(er))or(dg.shown or"?"),(rc and rf)and(" for $"..av(rc-rf))or"",A_))
if er and kD and T(er)~=T(kD)then D(("note: picked up %s, not %s"):format(er,kD))end return true end local g6=cl()
if cm()then c.cashFails=c.cashFails+1 c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("BUY REFUSED: cash short - have $%s, price %s"):format(av(bl()),(g6 and g6 .price)or"?"))
else c.buyMiss=(c.buyMiss or 0)+1 c.noCashUntil=z()+(c.buyMiss<=3 and 1 or 6)D(("buy did not go through (%s, try %d) - again in %ds"):format(g6 and g6 .price or"?",c.buyMiss,c.buyMiss<=3 and 1 or 6))
end return false end local function rg()local es=ad()if not es then c.holding=false D("place: hands are empty")
return false end if not aP(es)then D(("REFUSED TO WAX %s - it is not ticked"):format(am(T(es))))return false end
for Ks=1,e.PlaceTries do local bM=ze()if not bM then D("place: no free station")break end local rh=d8(bM)if rh then
cr(rh,bM)local ri=ad()if not ri then c.holding=false D("place: hands emptied on the way")return false end if not aP(ri)then D("place: what I carry changed, not waxing it")return false end
if bM.Enabled then local Ba,Bb=eq(bM,function()return not bM.Enabled end,function()return bM.Enabled end)if Ba then
c.holding,c.placed,c.placeFails=false,c.placed+1,0 c.carryBlind,c.attrStale=z()+2.5,0 ab.name,ab.rar,ab.at=nil,nil,z()
D(("WAXED %s #%d at %s via %s"):format(am(T(es)),c.placed,bM.Parent.Parent.Name,Bb))if q.placed then pcall(q.placed,es)end
return true end end end ah(0.25)end c.placeFails=c.placeFails+1 if ad()==nil then c.holding=false end D("PLACE FAILED ("..c.placeFails..")")
if c.placeFails>=2 then c.capHit,c.running,c.capAt=true,false,z()c.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(ad()))D(c.capMsg)end return false end function A.place()local Bc=z()while c.alive and A.editing and z()-Bc<25 do ah(0.2)end
if e.Teams and e.TeamWax~=""then A.placing=true local Bd=z()while c.alive and A.current()~=e.TeamWax and z()-Bd<5 do ah(0.1)end
if A.current()==e.TeamWax then ah(0.3)else D("wax team did not come on in time - placing anyway")end end local Be,rj=pcall(rg)
A.placing=false if not Be then error(rj,0)end return rj end local function rk(rl)return type(rl)=="string"and rl:lower():find("crate",1,true)~=nil
end local Bf={SABFarmGui=1,SABToggle=1,SABError=1}local function kE(Bg)local bN=Bg while bN do if Bf[bN.Name]then return false end
if bN:IsA("ScreenGui")then local Bh,Bi=pcall(function()return bN.Enabled end)return(not Bh)or Bi~=false end if bN:IsA("GuiObject")and not bN.Visible then return false end
bN=bN.Parent end return false end local function g7(g8)local dh=""pcall(function()if g8:IsA("TextButton")then dh=g8 .Text end end)
if not dh:find("%a")then for Kt,g9 in ipairs(g8:GetDescendants())do if(g9:IsA("TextLabel")or g9:IsA("TextButton"))and g9 .Text:find("%a")then dh=g9 .Text break end
end end if not dh:find("%a")then dh=g8 .Name end return(dh:lower():gsub("[^%a]",""))end local function Bj()local et,eu
local rm=K:FindFirstChildOfClass("PlayerGui")if not rm then return nil,nil end for Ku,ev in ipairs(rm:GetDescendants())do
if ev:IsA("GuiButton")and kE(ev)then local kF=g7(ev)if kF:sub(1,4)=="open"and not kF:find("shop",1,true)then et=et or ev end
if kF:sub(1,7)=="discard"then eu=eu or ev end end end if et and eu then return et,eu end if j.on then return et,eu end
return nil,nil end local kG=(function()local Bk,Bl=pcall(function()return game:GetService("VirtualInputManager")end)return Bk and Bl or nil end)()
local function rn(bq,kH)local kI={}local function ro(Bm)kI[#kI+1]=Bm end if c.tapWay then ro(c.tapWay)end for Kv,rp in ipairs({"touch","conn","signal"})do
if rp~=c.tapWay then ro(rp)end end local function rq(Bn,...)local Bo,kJ=pcall(getconnections,Bn)if not(Bo and type(kJ)=="table"and#kJ>0)then return false end
local rr,Bp,Bq=false,{...},select("#",...)for Kw,Br in ipairs(kJ)do if pcall(function()Br:Fire(table.unpack(Bp,1,Bq))end)then rr=true end
end return rr end local function rs()local rt=Vector3 .new(0,0,0)pcall(function()local ru,rv=bq.AbsolutePosition,bq.AbsoluteSize
rt=Vector3 .new(ru.X+rv.X/2,ru.Y+rv.Y/2,0)end)local kK={Position=rt,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()kK.UserInputType=Enum.UserInputType.Touch end)pcall(function()kK.UserInputState=Enum.UserInputState.End end)
return kK end for Kx,br in ipairs(kI)do local ew=false if br=="conn"and type(getconnections)=="function"then if rq(bq.MouseButton1Click)then
ew=true if ao(kH,1.5)then c.tapWay=br return true,br end end ew=rq(bq.Activated,rs(),1)elseif br=="signal"and type(firesignal)=="function"then
if pcall(firesignal,bq.MouseButton1Click)then if ao(kH,1.5)then c.tapWay=br return true,br end end ew=pcall(firesignal,bq.Activated,rs(),1)
elseif br=="touch"and kG then ew=pcall(function()local rw,rx=bq.AbsolutePosition,bq.AbsoluteSize local ry=0 local rz=bq:FindFirstAncestorWhichIsA("ScreenGui")
local Bs,Bt=pcall(function()return rz and rz.IgnoreGuiInset end)if not(Bs and Bt)then pcall(function()ry=game:GetService("GuiService"):GetGuiInset().Y end)
end local rA,rB=rw.X+rx.X/2,rw.Y+rx.Y/2+ry kG:SendMouseButtonEvent(rA,rB,0,true,game,1)task.wait(0.06)kG:SendMouseButtonEvent(rA,rB,0,false,game,1)
end)end if ew and ao(kH,1.5)then c.tapWay=br return true,br end end return false end j.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function kL(rC)local ex=rC.Parent while ex and ex~=c.plot do if j.NOT[ex.Name]then return false end ex=ex.Parent
end local kM=(rC.ActionText or""):lower()if kM:find("roll",1,true)or kM:find("place",1,true)or kM:find("sell",1,true)then return false end
return true end local function rD()if j.prompt and j.prompt.Parent and j.prompt.Enabled then return j.prompt end
if not c.plot then return nil end local rE=c.plot:FindFirstChild("CrateStand")local ey if rE then for Ky,g_ in ipairs(rE:GetDescendants())do
if g_:IsA("ProximityPrompt")and g_.Enabled and kL(g_)then ey=g_ break end end end if not ey then for Kz,bO in ipairs(c.plot:GetDescendants())do
if bO:IsA("ProximityPrompt")and bO.Enabled and kL(bO)then local rF=bO:FindFirstAncestorWhichIsA("Model")local Bu=((bO.ActionText or"").." "..(bO.ObjectText or"").." "..bO.Name.." "..(rF and rF.Name or"")):lower()
if Bu:find("crate",1,true)then ey=bO break end end end end j.prompt=ey return ey end local function kN()if j.on then return true end
local ez=rD()if not ez then j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: cannot find where to open "..j.title.." - open it once by hand")
return false end local rG=d8(ez)if rG then cr(rG,ez)end j.ours=true eq(ez,function()return j.on end)if ao(function()return j.on end,3)then
j.summonFails=0 return true end j.ours=false j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: pressed "..gm(ez).." but no window came up")
return false end do local function Bv(rH)local di=rH.Parent while di and di:IsA("GuiObject")do local rI,rJ=false,false
for KA,eA in ipairs(di:GetDescendants())do if eA~=rH and eA:IsA("GuiButton")and g7(eA):sub(1,7)=="discard"then rI=true end
if eA:IsA("TextLabel")then local kO=eA.Text:lower()if kO:find("crate",1,true)or kO:find("can contain",1,true)or kO:find("cost",1,true)then rJ=true end
end if rI and rJ then return di end end di=di.Parent end end function j.findWin()if j.win and j.win.Parent then return j.win end
local rK=K:FindFirstChildOfClass("PlayerGui")if not rK then return nil end for KB,ha in ipairs(rK:GetDescendants())do
if ha:IsA("GuiButton")and not ha:FindFirstAncestor("SABFarmGui")and g7(ha):sub(1,4)=="open"then local kP=Bv(ha)
if kP then j.win=kP return kP end end end end local function Bw(Bx)for KC,hb in ipairs(Bx:GetDescendants())do
if hb:IsA("GuiButton")then local rL,kQ=g7(hb),hb.Name:lower()if rL=="x"or rL=="close"or kQ=="x"or kQ:find("close",1,true)or kQ:find("exit",1,true)then return hb end
end end end j.onShow=function()j.win=nil j.findWin()end j.onGone=function(By)task.wait(By and 4 or 1.2)if j.on or j.waiting then return end
local hc=j.findWin()if not hc or not kE(hc)then return end local rM=Bw(hc)if rM and rn(rM,function()return not kE(hc)end)then return end
D("the crate window is still open - tap its X")end end local function eB(hd)if not kN()then return false end local rN=z()-(j.openedAt or 0)
if rN<0.6 then ah(0.6-rN)end local kR=j.title local Bz,BA=Bj()local rO=hd and Bz or BA if not rO then j.lastFail=z()
c.crateFails=c.crateFails+1 D(("crate: no %s button found in %s"):format(hd and"Open"or"Discard",kR))return false
end local BB=ad()local BC,KD=rn(rO,function()return(not j.on)or(ad()~=nil and ad()~=BB)end)if not BC then j.lastFail=z()
c.crateFails=c.crateFails+1 D("crate: could not press "..(hd and"Open"or"Discard").." (no working tap method)")
return false end c.crateFails=0 if hd then c.crates=c.crates+1 ao(function()return ad()~=nil end,1.5)local rP=ad()
D(("OPENED %s -> %s"):format(kR,rP and am(T(rP))or"?"))else D("discarded "..kR.." (nothing ticked in it)")end
return true end j.calls={}function j.saw(BD,...)local BE=select("#",...)j.calls[#j.calls+1]={t=z(),m=BD,n=BE,args={...},data=j.data,
crate=j.data and j.data.name,title=j.title,rar=j.data and j.data.rarity}if#j.calls>12 then table.remove(j.calls,1)end
end function j.slot(aI,bs)local bP=type(aI)if(bP=="string"or bP=="number")and type(bs.data)=="table"then for rQ,kS in pairs(bs.data)do
if kS==aI and type(rQ)=="string"and(type(kS)=="string"or type(kS)=="number")then return{__slot="f:"..rQ}end end
end if bP=="string"then if bs.crate and aI==bs.crate then return{__slot="crate"}end if bs.title and aI==bs.title then return{__slot="title"}end
if bs.rar and aI==bs.rar then return{__slot="rarity"}end return aI end if bP=="number"or bP=="boolean"or bP=="nil"then return aI end
if bP=="table"then local rR={}for BF,rS in pairs(aI)do if type(rS)=="table"then return nil,"nested table"end local BG,rT=j.slot(rS,bs)
if rT then return nil,rT end rR[BF]=BG end return rR end local BH,BI=pcall(function()return aI:IsA("Instance")end)
if BH and BI then if aI==K then return{__slot="player"}end if c.plot and aI==c.plot then return{__slot="plot"}end
local he=c.plot and c.plot:FindFirstChild("CrateStand")if he and aI==he then return{__slot="stand"}end if he and aI.Parent==he then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..bP..")"end function j.resolve(hf)if type(hf)~="table"then return hf end
local aX=hf.__slot if aX and aX:sub(1,2)=="f:"then return j.data and j.data[aX:sub(3)]end if aX=="crate"then return j.data and j.data.name end
if aX=="title"then return(j.data and j.data.title)or j.title end if aX=="rarity"then return j.data and j.data.rarity end
if aX=="player"then return K end if aX=="plot"then return c.plot end if aX=="stand"or aX=="model"then local kT=c.plot and c.plot:FindFirstChild("CrateStand")
if aX=="stand"or not kT then return kT end for KE,rU in ipairs(kT:GetChildren())do if rk(rU.Name)then return rU end end
return nil end local rV={}for BJ,BK in pairs(hf)do rV[BJ]=j.resolve(BK)end return rV end function j.classify(kU)
if j.directOff then return end local hg={}for KF,kV in ipairs(j.calls)do if kV.t<=kU+0.05 and kU-kV.t<=6 then hg[#hg+1]=kV end
end if#hg==0 then return end if not ao(function()return(j.heldAt or 0)>=kU-1 end,2.5)then return end local eC={}
for KG,eD in ipairs(hg)do local rW={}for rX=1,eD.n do local BL,rY=j.slot(eD.args[rX],eD)if rY then D("crate call has "..rY.." - keeping the button method")
return end rW[rX]=BL end eC[#eC+1]={m=eD.m,n=eD.n,args=rW}end local kW=j.learned j.learned={seq=eC,mode=kW and kW.mode or nil}
al.dirty=true if not kW then D(("learned how to open crates directly (%d call%s)"):format(#eC,#eC==1 and""or"s"))end
end function j.replay()local rZ=j.learned local r0=ag:FindFirstChild("Remotes")local kX=r0 and r0:FindFirstChild("CrateAction")
if not(rZ and kX)then return false end local r1=table.unpack or unpack j.replaying=true for KH,eE in ipairs(rZ.seq)do
local kY={}for r2=1,eE.n do kY[r2]=j.resolve(eE.args[r2])end task.spawn(function()pcall(function()if eE.m=="InvokeServer"then kX:InvokeServer(r1(kY,1,eE.n))
else kX:FireServer(r1(kY,1,eE.n))end end)end)task.wait(0.2)end j.replaying=false return true end function j.esc(BM)return(BM:gsub("[%%|;=,\n]",function(BN)return("%%%02X"):format(BN:byte())end))end
function j.enc(cu)local hh=type(cu)if hh=="string"then return"s"..j.esc(cu)end if hh=="number"then return"n"..tostring(cu)end
if hh=="boolean"then return cu and"b1"or"b0"end if hh=="nil"then return"z"end if cu.__slot then return"k"..cu.__slot end
local kZ={}for BO,BP in pairs(cu)do kZ[#kZ+1]=j.enc(BO).."="..j.enc(BP)end return"t"..table.concat(kZ,",")end
function j.dec(r3)local eF,eG=r3:sub(1,1),r3:sub(2)local function BQ(BR)return(BR:gsub("%%(%x%x)",function(BS)return string.char(tonumber(BS,16))end))end
if eF=="s"then return BQ(eG)end if eF=="n"then return tonumber(eG)end if eF=="b"then return eG=="1"end if eF=="k"then return{__slot=eG}end
if eF=="t"then local r4={}for BT in eG:gmatch("[^,]+")do local r5,BU=BT:match("^(.-)=(.*)$")if r5 then local r6=j.dec(r5)
if r6~=nil then r4[r6]=j.dec(BU)end end end return r4 end return nil end function j.goneOrNew(BV)return function()
if not j.waiting then return true end local r7=ad()return r7~=nil and r7~=BV end end function j.near()local r8=ag:FindFirstChild("Remotes")
local k0=r8 and r8:FindFirstChild("CrateAction")local hi=aq()local k1=c.plot and c.plot:FindFirstChild("CrateStand")
local k2=k1 and k1:FindFirstChild("Spot")if not(k0 and hi and k2)then D(("crate: cannot open %s right now (%s)"):format(tostring(j.title),
not k0 and"no CrateAction remote"or not hi and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local k3=hi.HumanoidRootPart local hj=k3 .CFrame local r9,k4=j.title,"no answer"local BW=ad()local r_=k1:FindFirstChild("Holder")
local function sa()if not r_ then return j.waiting or j.on end for KI,BX in ipairs(r_:GetChildren())do if BX:IsA("Model")then return true end end
return false end for BY=1,3 do if not(j.waiting or j.on)or not sa()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end if(k3 .Position-k2 .Position).Magnitude>8 then cr(k2,j.prompt)end ah(0.12+0.15*BY)
local a9={}j.replaying=true task.spawn(function()a9 .ok,a9 .v=pcall(function()return k0:InvokeServer("open")end)
a9 .done=true end)ao(function()return a9 .done end,6)j.replaying=false local cv=a9 .v if a9 .done and a9 .ok and type(cv)=="table"and cv.ok then
c.crates,j.fails,j.nearFails=c.crates+1,0,0 j.waiting,j.on,j.quietUntil=false,false,z()+4 D(("OPENED %s -> %s (no window)"):format(r9,cv.prize and am(T(tostring(cv.prize)))or"?"))
ao(function()local sb=ad()return sb~=nil and sb~=BW end,1.5)if(k3 .Position-hj.Position).Magnitude>8 then pcall(function()aE(hi,hj.Position,hj.Position+hj.LookVector)end)end
return true,"opened"end k4=(a9 .done and a9 .ok and type(cv)=="table")and tostring(cv.reason or"refused, no reason given")
or(a9 .done and("error: "..tostring(cv))or"no answer in 6s")ah(0.3)if not sa()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end end j.nearFails=(j.nearFails or 0)+1 D(("crate: the server would not open %s next to the stand (%s)"):format(r9,k4))
return false,k4 end j.GIVEUP=600 function j.drop()local sc=ag:FindFirstChild("Remotes")local sd=sc and sc:FindFirstChild("CrateAction")
local se=c.plot and c.plot:FindFirstChild("CrateStand")local k5=se and se:FindFirstChild("Spot")local sf=aq()
if k5 and sf and(sf.HumanoidRootPart.Position-k5 .Position).Magnitude>8 then cr(k5,j.prompt)ah(0.3)end local k6,bt=false,nil
if sd then k6,bt=pcall(function()return sd:InvokeServer("discard")end)end D(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(j.title),math.floor(j.GIVEUP/60),(k6 and type(bt)=="table"and bt.ok)and"done"or("answer: "..tostring(type(bt)=="table"and(bt.reason or bt.ok)or bt))))
j.waiting,j.on,j.quietUntil=false,false,z()+4 j.summonFails,j.nearFails,j.lastFail,j.at,j.prompt=0,0,0,nil,nil
if not(k6 and type(bt)=="table"and bt.ok)then eB(false)end end function j.smart()local k7=j.title if(j.nearFails or 0)<3 then
local BZ=j.near()if BZ then return true end if j.nearFails>=3 then D("opening next to the stand failed 3 times - trying the older ways")end
end local cw=j.learned if cw then local k8=ad()if j.on then j.replay()if ao(j.goneOrNew(k8),3.5)then c.crates=c.crates+1
D("OPENED "..k7 .." (direct)")return true end else if cw.mode~="window"then j.replay()if ao(j.goneOrNew(k8),3.5)then
c.crates,j.fails=c.crates+1,0 if cw.mode~="direct"then cw.mode,al.dirty="direct",true D("crates now open directly - the window never comes up")
end D("OPENED "..k7 .." (direct, no window)")return true end end if kN()then j.replay()if ao(j.goneOrNew(k8),3.5)then
c.crates,j.fails=c.crates+1,0 if cw.mode~="window"then cw.mode,al.dirty="window",true D("crates need their window up first - it shows briefly")
end D("OPENED "..k7 .." (direct, window up)")return true end end end j.fails=(j.fails or 0)+1 j.lastBad,j.learned,al.dirty=cw,nil,true
if j.fails>=3 then j.directOff=true D("direct crate opening failed 3 times - using the button for now")else D("the learned crate call did not work - back to pressing Open")
end end return eB(true)end function E.snap()return{rules=K:GetAttribute("AutoRollRules"),stop=K:GetAttribute("AutoRollStop"),
on=K:GetAttribute("AutoRollOn"),main=K:GetAttribute("AutoRoll")}end E.cache={}function E.watchCache()E.cache=E.snap()
for B0,sh in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do W(K:GetAttributeChangedSignal(sh):Connect(function()E.cache[B0]=K:GetAttribute(sh)end))
end end function E.isOn()return K:GetAttribute("AutoRollOn")==true end function E.saw(B1,...)local hk=E.cache
local B2={m=B1,n=select("#",...),args={...},before={rules=hk.rules,stop=hk.stop,on=hk.on,main=hk.main}}task.delay(1.5,function()
if c.alive then pcall(E.learnOne,B2)end end)end function E.learnOne(eH)local aC,eI=E.snap(),eH.before local hl=(aC.rules~=eI.rules)or(aC.stop~=eI.stop)
local sj=(aC.on~=eI.on)or(aC.main~=eI.main)if not hl and not sj then return end local sk={}for sl=1,eH.n do local aQ=eH.args[sl]
local cx=type(aQ)if cx=="string"and aQ~=""and aQ==aC.rules then aQ={__slot="rules"}elseif cx=="string"and aQ~=""and hl and aQ==aC.stop and aC.stop~=eI.stop then aQ={__slot="stop"}
elseif cx=="table"then local sm={}for B3,dj in pairs(aQ)do if type(dj)=="table"or(type(dj)=="userdata")then E.msg="Auto Roll sends something I cannot repeat"return
end sm[B3]=(type(dj)=="string"and dj~=""and dj==aC.rules)and{__slot="rules"}or dj end aQ=sm elseif cx~="string"and cx~="number"and cx~="boolean"and cx~="nil"then
if aQ==K then aQ={__slot="player"}else E.msg="Auto Roll sends something I cannot repeat"return end end sk[sl]=aQ
end local dk={m=eH.m,n=eH.n,args=sk}if hl then local k9=false for B4=1,dk.n do local eJ=dk.args[B4]if type(eJ)=="table"and eJ.__slot=="rules"then k9=true end
if type(eJ)=="table"and not eJ.__slot then for KJ,sn in pairs(eJ)do if type(sn)=="table"and sn.__slot=="rules"then k9=true end end
end end if k9 then E.rec.rules={dk}else table.insert(E.rec.rules,dk)if#E.rec.rules>60 then table.remove(E.rec.rules,1)end
end end if sj then if aC.on==true then E.rec.on=dk else E.rec.off=dk end e.AutoRoll=(aC.on==true)end if aC.rules and aC.rules~=""then e.ARrules,e.ARstop=aC.rules,aC.stop or""end
al.dirty=true E.msg=""D(("learned an Auto Roll %s message"):format(hl and"choices"or(aC.on and"on"or"off")))end
function E.resolve(dl)if type(dl)~="table"then return dl end if dl.__slot=="rules"then return e.ARrules~=""and e.ARrules or K:GetAttribute("AutoRollRules")end
if dl.__slot=="stop"then return e.ARstop~=""and e.ARstop or K:GetAttribute("AutoRollStop")end if dl.__slot=="player"then return K end
local so={}for B5,B6 in pairs(dl)do so[B5]=E.resolve(B6)end return so end function E.replay(sp,B7)local sq=table.unpack or unpack
for KK,eK in ipairs(B7)do local k_={}for sr=1,eK.n do k_[sr]=E.resolve(eK.args[sr])end E.replaying=true pcall(function()
if eK.m=="InvokeServer"then task.spawn(function()pcall(function()sp:InvokeServer(sq(k_,1,eK.n))end)end)else sp:FireServer(sq(k_,1,eK.n))end
end)E.replaying=false task.wait(0.25)end end function E.apply(ss,B8)if E.busy or not c.alive then return end E.busy=true
pcall(function()local su=ag:FindFirstChild("Remotes")local la=su and su:FindFirstChild("AutoRollAction")if not la then E.msg="this game has no AutoRollAction"return end
local bQ=e.AutoRoll if bQ and e.ARrules~=""and K:GetAttribute("AutoRollRules")~=e.ARrules then if#E.rec.rules==0 then
E.msg="pick your Auto Roll choices once in the game's menu so I can learn them"D(E.msg)else E.replay(la,E.rec.rules)
if ao(function()return K:GetAttribute("AutoRollRules")==e.ARrules end,4)then D("Auto Roll choices put back")else
E.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"D(E.msg)end end end if bQ==E.isOn()or(not bQ and not B8)then return end
local hm=bQ and E.rec.on or E.rec.off if not hm then local eL=bQ and E.rec.off or E.rec.on local sv=eL~=nil for B9=1,eL and eL.n or 0 do
if type(eL.args[B9])=="boolean"then sv=false end end if sv then hm=eL end end if not hm then E.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(bQ and"on"or"off")
D(E.msg)return end E.replay(la,{hm})if ao(function()return E.isOn()==bQ end,4)then E.msg=""D(("Auto Roll switched %s%s"):format(bQ and"ON"or"OFF",ss and(" ("..ss..")")or""))
else E.msg="Auto Roll did not switch - do it once in the game so I can relearn it"D(E.msg)end end)E.busy=false
end o.HS=game:GetService("HttpService")o.uid=(function()local B_,Ca=pcall(function()return K.UserId end)return B_ and Ca or 0 end)()
o.buyMsg,o.wishMsg,o.wishN="","",0 function o.info()if o.I then return o.I end local Cb,lb=pcall(function()return require(ag:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if Cb and type(lb)=="table"and type(lb.Pets)=="table"then o.I=lb end return o.I end function o.order()if o.list then return o.list end
local bR=o.info()if not bR then return{}end local cy={}if type(bR.Order)=="table"and#bR.Order>0 then for KL,sx in ipairs(bR.Order)do if bR.Pets[sx]then cy[#cy+1]=sx end end
else for Cc in pairs(bR.Pets)do cy[#cy+1]=Cc end table.sort(cy,function(Cd,Ce)return(bR.Pets[Cd].price or 0)<(bR.Pets[Ce].price or 0)end)
end o.list=cy return cy end function o.nice(sy,lc)local sz=o.info()local sA=sz and sz.Pets[sy]return((lc and lc~="")and(lc.." ")or"")..(sA and sA.displayName or tostring(sy))
end function o.data()local hn=K:GetAttribute("PetsData")if type(hn)~="string"then return nil end if hn==o.rawD then return o.lastD end
local Cf,eM=pcall(function()return o.HS:JSONDecode(hn)end)eM=(Cf and type(eM)=="table")and eM or nil o.rawD,o.lastD=hn,eM
return eM end function o.pen()return ag:FindFirstChild("PetMeadowSpawns")end function o.srv()return ak:GetServerTimeNow()end
function o.money()local ld=K:FindFirstChild("MoneyValue")if ld and type(ld.Value)=="number"then return ld.Value end
return bl()or 0 end function o.wishes()local sB=o.pen()local sC=sB and sB:GetAttribute("Wishes")local le,sD={},o.srv()
if type(sC)~="string"then return le end local Cg,sE=pcall(function()return o.HS:JSONDecode(sC)end)if Cg and type(sE)=="table"then
for Ch,lf in pairs(sE)do if type(lf)=="number"and lf>sD then le[Ch]=lf-sD end end end return le end function o.call(...)
local sF=ag:FindFirstChild("Remotes")local sG=sF and sF:FindFirstChild("PetRequest")if not sG then return nil end
local sH=table.pack(...)local cz={}task.spawn(function()cz.ok,cz.v=pcall(function()return sG:InvokeServer(table.unpack(sH,1,sH.n))end)
cz.done=true end)local Ci=z()while not cz.done and z()-Ci<6 do task.wait(0.05)end if cz.done and cz.ok then return cz.v end
return nil end function o.want(Cj)return e.Pets[Cj]end function o.closeNaming(lg)local sJ=pcall(function()local sI=K:FindFirstChild("PlayerScripts")
local Ck=sI and sI:FindFirstChild("Naming",true)require(Ck).close()end)ah(0.5)if lg.Visible then pcall(function()local sK=lg:FindFirstChild("NameBox",true)if sK then sK:ReleaseFocus()end end)
lg.Visible=false sJ=false end return sJ end function o.skipNaming()o.namingUntil=z()+10 if o.namingOn then return end
o.namingOn=true task.spawn(function()while c.alive and z()<o.namingUntil do local sL=K:FindFirstChildOfClass("PlayerGui")
local sM=sL and sL:FindFirstChild("MainGui")local ho=sM and sM:FindFirstChild("PetNameGui")if ho and ho.Visible then
ah(0.4)if ho.Visible then o.namingShut=(o.namingShut or 0)+1 pcall(o.closeNaming,ho)break end end ah(0.25)end
o.namingOn=false end)end function o.buyTick()if not e.PetBuy then o.buyMsg="auto adopt is off"return end local lh,sN,hp=o.info(),o.pen(),o.data()
if not(lh and sN and hp)then o.buyMsg="pet data not loaded yet"return end o.tryAt=o.tryAt or{}local eN,li=#(hp.pets or{}),tonumber(hp.maxOwned)or 60
local Cl,sO,eO=o.srv(),{},nil for KM,aY in ipairs(sN:GetChildren())do sO[aY.Name]=true local cA,hq=aY:GetAttribute("Pet"),aY:GetAttribute("Variant")or""
local lj=cA and o.want(cA)if lj and lj.b and lh.Pets[cA]and(not lj.g or hq=="Big")and y.wantMore(cA,hq,hp)and not aY:GetAttribute("A_"..o.uid)
and(tonumber(aY:GetAttribute("ExpiresAt"))or 0)>Cl+1 and z()>=(o.tryAt[aY.Name]or 0)then local eP,sP=o.nice(cA,hq),lh.Pets[cA].price or 0
if eN>=li then eO=("%s is in the pen, but you have %d/%d pets"):format(eP,eN,li)o.tryAt[aY.Name]=z()+15 elseif o.money()<sP then
eO=("%s is in the pen - need $%s"):format(eP,av(sP))o.tryAt[aY.Name]=z()+5 else o.tryAt[aY.Name]=z()+8 local bS=o.call("adopt",aY.Name)
if type(bS)=="table"and bS.ok then eN=eN+1 o.buys=(o.buys or 0)+1 o.recent=o.recent or{}local Cm=type(bS.pet)=="table"and bS.pet or{}
table.insert(o.recent,{id=tostring(Cm.id or("?"..z())),name=cA,variant=hq,at=z()})if#o.recent>30 then table.remove(o.recent,1)end
D("ADOPTED "..eP)o.skipNaming()eO="adopted "..eP else local sQ=type(bS)=="table"and tostring(bS.reason or"no reason given")or"no answer"
D(("adopt %s failed: %s"):format(eP,sQ))eO="adopt failed: "..sQ if type(bS)=="table"and bS.bagFull then o.tryAt[aY.Name]=z()+60 end
end end end end for sR in pairs(o.tryAt)do if not sO[sR]then o.tryAt[sR]=nil end end o.buyMsg=eO or("watching the pen (%d/%d pets)"):format(eN,li)
end function o.stacks()local sS=o.pen()local Cn=sS and sS:GetAttribute("WishStacks")local Co,sT=pcall(function()return o.HS:JSONDecode(Cn)end)
return(Co and type(sT)=="table")and sT or{}end function o.stackTick(Cp,Cq)local hr=o.info()local sU=(type(hr.Wish)=="table"and tonumber(hr.Wish.maxStacks))or 1
if sU<=1 then return end local Cr=o.stacks()o.stackTry=o.stackTry or{}for KN,aZ in ipairs(o.order())do local sV=o.want(aZ)
local hs=tonumber(Cr[aZ])or 1 if sV and sV.w and Cp[aZ]and hs<sU and y.wantMore(aZ,"",Cq)and z()>=(o.stackTry[aZ]or 0)then
local Cs,ht=pcall(hr.wishPrice,aZ,hs+1)ht=Cs and tonumber(ht)or((hr.Pets[aZ].price or 0)*2*3^hs)o.stackTry[aZ]=z()+5
if ht<=o.money()*0.01 then local sW=o.call("wish",aZ)if type(sW)=="table"and sW.ok then o.wishN=o.wishN+1 D(("WISH x%d on %s ($%s)"):format(hs+1,o.nice(aZ),av(ht)))
else o.stackTry[aZ]=z()+60 end return end end end end function o.wishTick()if not e.PetWish then o.wishMsg="auto wish is off"return end
local hu=o.info()if not(hu and o.pen())then o.wishMsg="pet data not loaded yet"return end o.wishTry,o.wishWhy=o.wishTry or{},o.wishWhy or{}
local bT,lk,bU=o.wishes(),0,nil local Ct=(type(hu.Wish)=="table"and hu.Wish.cashShare)or 2 local sX=o.data()for KO,aF in ipairs(o.order())do
local sY=o.want(aF)if sY and sY.w and y.wantMore(aF,"",sX)then lk=lk+1 if not bT[aF]and z()>=(o.wishTry[aF]or 0)then
local ll=tonumber(K:GetAttribute("PetWishCredits"))or 0 local lm=math.floor((hu.Pets[aF].price or 0)*Ct)if ll<=0 and o.money()<lm then
o.wishTry[aF]=z()+10 bU=("need $%s to wish for %s"):format(av(lm),o.nice(aF))o.wishWhy[aF]=bU else o.wishTry[aF]=z()+3
local Cu=ll>0 and"wishCredit"or"wish"local hv=o.call(Cu,aF)if type(hv)=="table"and hv.ok then o.wishN,o.wishWhy[aF]=o.wishN+1,nil
D(("WISHED for %s (%s)"):format(o.nice(aF),ll>0 and"free wish"or("$"..av(lm))))else local ln=type(hv)=="table"and tostring(hv.reason or"no reason given")or"no answer"
if ln:lower():find("already",1,true)then o.wishTry[aF]=z()+2 else D(("wish %s failed: %s"):format(o.nice(aF),ln))bU="wish failed: "..ln end
end end end end end pcall(o.stackTick,bT,sX)if not bU then for KP,hw in ipairs(o.order())do local sZ=o.want(hw)
if sZ and sZ.w and not bT[hw]and o.wishWhy[hw]then bU=o.wishWhy[hw]break end end end if not bU then local dm={}
for KQ,eQ in ipairs(o.order())do local s0=o.want(eQ)local s1=tonumber(o.stacks()[eQ])or 1 if s0 and s0 .w and bT[eQ]then dm[#dm+1]=("%s%s %dm"):format(o.nice(eQ),s1>1 and(" x"..s1)or"",math.ceil(bT[eQ]/60))end
end local hx for KR,hy in ipairs(o.order())do local s2=o.want(hy)if s2 and s2 .w and bT[hy]and(not hx or bT[hy]<hx)then hx=bT[hy]end
end bU=lk==0 and"no pet has WISH ticked"or(#dm==0 and"running: none yet")or(#dm<=3 and("running: "..table.concat(dm,", ")))
or("%d running, the next one ends in %dm"):format(#dm,math.ceil((hx or 0)/60))end o.wishMsg=bU end A.switches,A.glazed,A.finished=0,0,0
A.done,A.doneN,A.later={},0,{}function A.teams()local lo=o.data()return(lo and lo.teams)or{},lo end function A.current(dn)
dn=dn or o.data()if not dn then return""end local s3={}for KS,Cv in ipairs(dn.equipped or{})do s3[tostring(Cv)]=true end
for KT,s4 in ipairs(dn.teams or{})do local s5=s4 .pets or{}local lp=#s5==#(dn.equipped or{})if lp then for KU,Cw in ipairs(s5)do if not s3[tostring(Cw)]then lp=false break end end end
if lp then return s4 .name end end return""end function A.equip(lq)local Cx,Cy=A.teams()local lr for Cz,CA in ipairs(Cx)do if CA.name==lq then lr=Cz break end end
if not lr then A.msg="no saved team called "..tostring(lq)return false end if A.current(Cy)==lq then return true end
for KV=1,4 do local s6=o.call("teamEquip",lr)if type(s6)=="table"and s6 .ok then A.switches=A.switches+1 return true
end task.wait(0.4)end return false end function A.left(CB)local s7=CB:FindFirstChild("SquishyPlaceHolder")local s8=s7 and s7:FindFirstChild("TimerGui")
local s9=s8 and s8:FindFirstChildWhichIsA("TextLabel",true)local ls=s9 and s9 .Text if type(ls)~="string"or ls:find("-",1,true)then return nil end
local lt,s_,ta=ls:match("^%s*(%d+):(%d+):?(%d*)%s*$")if not lt then return nil end local tb=ta~=""and(tonumber(lt)*3600+tonumber(s_)*60+tonumber(ta))or(tonumber(lt)*60+tonumber(s_))
return tb>0 and tb or nil end function A.waxes()local eR={}local td=c.plot and c.plot:FindFirstChild("WaxStations")
if not td then return eR end local te=o.srv()for KW,a_ in ipairs(td:GetChildren())do local lu=tonumber(a_:GetAttribute("PourEnd"))
local tf=a_:GetAttribute("PourOwner")if a_:GetAttribute("HasSquishy")and a_:GetAttribute("PourId")and(tf==nil or tf==o.uid)then
local lv=A.left(a_)local th=lv and(te+lv)or((lu and lu>te)and lu or nil)if th then local ti,tj=a_:FindFirstChild("SquishyPlaceHolder"),"?"
if ti then for KX,tk in ipairs(ti:GetChildren())do if tk:IsA("Model")then tj=tk.Name break end end end local CC=tostring(a_:GetAttribute("Helpers")or"")
local lw=0 for KY in CC:gmatch("%d+")do lw=lw+1 end eR[#eR+1]={st=a_,ends=th,sure=lv~=nil,id=a_:GetAttribute("PourId"),name=tj,helps=lw,
long=a_:GetAttribute("PourLong")==true}end end end table.sort(eR,function(CD,CE)return CD.ends<CE.ends end)return eR
end function A.glazeCount()local tl=ag:FindFirstChild("Remotes")local tm=tl and tl:FindFirstChild("EditStack")
if not tm then return nil end local CG,eS=pcall(function()return tm:InvokeServer("State",nil)end)if not(CG and type(eS)=="table"and type(eS.state)=="table")then return nil end
local lx,ly=0,{}for KZ,hz in ipairs(eS.state.entries or{})do if hz.glaze and hz.glaze~=""then lx=lx+1 ly[hz.glaze]=(ly[hz.glaze]or 0)+1 end
end return lx,ly,#(eS.state.entries or{}),eS.state.capacity end function A.finishedOne(hA,tn)A.finished=A.finished+1
task.wait(2)local lz,CH,to,CI=A.glazeCount()if lz and tn and lz>tn then A.glazed=A.glazed+1 local lA={}for CJ,CK in pairs(CH)do lA[#lA+1]=CJ.." "..CK end
D(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(am(T(hA.name)),hA.st.Name,lz,table.concat(lA,", ")))
else D(("wax done on station %s: %s, no glaze%s"):format(hA.st.Name,am(T(hA.name)),to and(" (stack "..to.."/"..tostring(CI)..")")or""))
end end function A.tick()A.list=A.waxes()if A.editing and z()-(A.editingSince or z())>120 then A.editing=false end
if A.editing then A.msg="rebuilding teams..."return end if not e.Teams then A.want,A.msg="","auto teams is off"return end
local cB=o.srv()local aJ=A.glazeFor if aJ then local eT=aJ.st local tp=eT.Parent and eT:GetAttribute("HasSquishy")and eT:GetAttribute("PourId")==aJ.id
local tq=tp and A.left(eT)if tq then aJ.ends=cB+tq end if not tp then A.glazeFor,A.afterUntil=nil,z()+1.5 if not A.done[aJ.id or"?"]then
A.done[aJ.id or"?"],A.doneN=true,A.doneN+1 if A.doneN>400 then A.done,A.doneN={[aJ.id or"?"]=true},1 end local CL=aJ.before
task.spawn(function()pcall(A.finishedOne,aJ,CL)end)end elseif aJ.ends-cB>e.GlazeLead*3+60 or cB>aJ.ends+90 then
A.glazeFor,A.afterUntil=nil,z()+1.5 A.later[aJ.id or"?"]=z()+120 D(("station %s is not finishing yet (%s left) - glaze team off again"):format(eT.Name,A.clock(aJ.ends-cB)))
end end if e.TeamGlaze~=""and not A.glazeFor then local CM=A.speedRatio(e.TeamGlaze)for K0,cC in ipairs(A.list)do
if cC.sure and(cC.ends-cB)*CM[cC.long and 2 or 1]<=e.GlazeLead and z()>=(A.later[cC.id or"?"]or 0)and not A.done[cC.id or"?"]then
A.glazeFor=cC task.spawn(function()cC.before=A.glazeCount()end)break end end end local aK,eU="",""local dp=e.SnapGlaze~=false and q.snapAt and(q.snapAt-cB)
if dp and dp<-8 then q.snapAt,dp=nil,nil end if e.TeamGlaze~=""and dp and dp<=20 then aK,eU=e.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(dp)))
elseif e.TeamGlaze~=""and(A.glazeFor or z()<(A.afterUntil or 0))then aK,eU=e.TeamGlaze,A.glazeFor and(" - station "..A.glazeFor.st.Name.." finishes soon")or""
elseif e.TeamWax~=""and(A.placing or A.aboutToPlace())then aK,eU=e.TeamWax," - placing a butter"elseif e.TeamFull~=""and A.allBusy()then
aK,eU=e.TeamFull," - every station is busy"else aK=e.TeamNormal end A.want=aK local eV=A.current()A.cur=eV if aK~=""and eV~=aK and z()>=(A.nextTry or 0)then
A.nextTry=z()+1.1 if A.equip(aK)then D("team: "..aK..eU)else A.nextTry=z()+3 end end local lB=A.list[1]A.msg=("on: %s%s | next wax done %s"):format(eV~=""and eV or"(not a saved team)",(aK~=""and aK~=eV)and(" -> "..aK)or"",
lB and("in "..A.clock(lB.ends-cB).." (st "..lB.st.Name..")")or"- none running")end function A.clock(bV)bV=math.max(0,math.floor(bV))
if bV>=3600 then return("%d:%02d:%02d"):format(math.floor(bV/3600),math.floor((bV%3600)/60),bV%60)end return("%d:%02d"):format(math.floor(bV/60),bV%60)
end function A.allBusy()local CN,CO=go()return CO>0 and CN==0 end function A.aboutToPlace()if not c.running then return false end
local eW=ad()if not(eW and aP(eW))then return false end if(e.NoWax and not q.isLimited(eW)and not(type(e.WaxOk)=="table"and e.WaxOk[T(eW)]))or(q.isLimited(eW)and not q.limitedHere())then return false end
local CP=go()return CP>0 end function A.mult(tr,CQ,ts)return{(1+tr)*(1+ts),(1+tr+CQ)*(1+ts)}end function A.speedNow()
local function lC(CS)return tonumber(K:GetAttribute(CS))or 0 end return A.mult(lC("PetWaxSpeed"),lC("PetLongWax"),lC("PetSocialWax"))
end function A.speedOf(CT)local CU,tt=A.teams()if not tt then return nil end for K1,tu in ipairs(CU)do if tu.name==CT then
local lD={}for K2,CV in ipairs(tu.pets or{})do for K3,tv in ipairs(tt.pets or{})do if tostring(tv.id)==tostring(CV)then lD[#lD+1]=tv break end end
end local tw=y.caps()local tx,CW=y.stats(lD)return A.mult(math.min(tx.waxSpeed or 0,tw.waxSpeed or 0.25),math.min(tx.longWax or 0,tw.longWax or 0.3),CW.socialWax or 0)
end end return nil end function A.speedRatio(CX)local ty,lE=A.speedNow(),A.speedOf(CX)if not lE then return{1,1}end
return{ty[1]/lE[1],ty[2]/lE[2]}end function A.glazeSoon()return e.Teams and e.TeamGlaze~=""and(A.glazeFor~=nil or z()<(A.afterUntil or 0))
end y.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
y.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}y.buildMsg,y.fuseMsg,y.fused,y.builds="","",0,0
function y.needFor(CY)local lF=o.info()if lF and type(lF.fuseNeed)=="function"then local CZ,lG=pcall(lF.fuseNeed,K,CY or"")
if CZ and tonumber(lG)and tonumber(lG)>=2 then return tonumber(lG)end end if K:GetAttribute("FusePass")==true or K:GetAttribute("FusePass4")==true then return 3 end
if K:GetAttribute("FusePass5")==true then return 5 end return 7 end function y.need()return y.needFor("")end function y.unit(tz)
if tz=="Huge"then return y.needFor("")*y.needFor("Big")end if tz=="Big"then return y.needFor("")end return 1 end
function y.nextOf(tA)return(tA==""and"Big")or(tA=="Big"and"Huge")or nil end y.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}y.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function y.hcaps()local lH=o.info()return(lH and type(lH.HugeCaps)=="table")and lH.HugeCaps or y.HCAPS end function y.cosmic()local lI=o.info()return(lI and type(lI.CosmicCaps)=="table")and lI.CosmicCaps or{StarWhale=0.1}end
function y.slots()local tB=o.data()return tonumber(tB and tB.slots)or(3+(tonumber(K:GetAttribute("PetEquipBought"))or 0))
end function y.caps()local lJ=o.info()return(lJ and type(lJ.Caps)=="table")and lJ.Caps or y.CAPS end function y.value(tC,cD)
local hB=o.info()local cE=hB and hB.Pets[tC]if not(cE and type(cE.boost)=="table")then return nil end local cF
if type(hB.boostValue)=="function"then local C0,C1=pcall(hB.boostValue,tC,(cD~=""and cD)or nil)cF=C0 and tonumber(C1)or nil
end if not cF then local eX=cE.boost.value or 0 cF=eX if cD=="Big"or cD=="Huge"then local tD=eX*(cD=="Huge"and 1.75 or 1.5)
cF=y.ROUND[cE.boost.kind]and math.max(eX+(cD=="Huge"and 2 or 1),math.floor(tD+0.5))or tD if cD=="Huge"and y.ROUND[cE.boost.kind]then cF=math.max(cF,math.max(eX+1,math.floor(eX*1.5+0.5))+1)end
end end return cE.boost.kind,cF,cE.boost.every end function y.stats(C2)local cG,lK,tE,eY={},{},{},{}local C3=y.cosmic()
for K4,dq in ipairs(C2)do local aw,eZ,tF=y.value(dq.name,dq.variant or"")if aw then if dq.variant=="Huge"then tE[y.CAPKEY[aw]or aw]=true end
if aw:sub(1,6)=="social"then lK[aw]=math.max(lK[aw]or 0,eZ)elseif aw=="waxStir"or aw=="cashGift"then cG[aw]=(cG[aw]or 0)+eZ*60/(tF or 60)
elseif aw=="luckyPull"then cG.luckyPull=(cG.luckyPull or 0)+eZ/(tF or 10)else cG[aw]=(cG[aw]or 0)+eZ if C3[dq.name]then eY[aw]=eY[aw]or{}eY[aw][dq.name]=(eY[aw][dq.name]or 0)+eZ end
end end end return cG,lK,tE,eY end function y.glazeGain(C4,hC)local e0,lL,K5={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local C5=e0[1]+e0[2]+e0[3]local C6=tonumber(K:GetAttribute("GuildUpGlaze"))or 0 local dr={}for hD=1,3 do dr[hD]=e0[hD]+C4*e0[hD]/C5+(hD==1 and C6 or 0)end
local lM={dr[1]*(1-hC),dr[2]*(1-hC)+dr[1]*hC,dr[3]+dr[2]*hC}return lM[1]*(lL[1]-1)+lM[2]*(lL[2]-1)+lM[3]*(lL[3]-1)
end function y.score(hE,C7)local C8,C9,C_=y.caps(),y.hcaps(),y.cosmic()local hF,hG,Da,tG=y.stats(C7)local function lN(lO)return(Da[lO]and C9[lO])or C8[lO]or math.huge end
local function bu(hH)local lP,lQ=hF[hH]or 0,lN(hH)local lR=math.min(lP,lQ)if tG[hH]and lP>lQ then local lS=0 for Db,Dc in pairs(tG[hH])do lS=lS+math.min(Dc,C_[Db]or 0)end
lR=lR+math.min(lP-lQ,lS)end return lR end local Dd=(1+bu("income"))*(1+(hG.socialIncome or 0))*(1+math.min(hF.cashGift or 0,lN("cashGiftPerMinute"))/60)
local De=1+bu("luck")+(hF.luckyPull or 0)+(hG.socialLuck or 0)local tH=De*(1+bu("newFind"))*(1+bu("rollSpeed"))
local e1=math.log(Dd)local Df=math.max(tonumber(K:GetAttribute("WaxStations"))or 18,1)local lT=(1+bu("waxSpeed")+bu("longWax"))*(1+(hG.socialWax or 0))
+math.min(hF.waxStir or 0,lN("waxStirPerMinute"))/60/Df local Dg=1-(1-bu("headStart"))*(1-(hG.socialHeadStart or 0))
if hE=="farm"then return e1+0.7*math.log(tH)+0.1*math.log(lT)end if hE=="full"then return e1+0.4*math.log(lT)+0.02*math.log(tH)end
if hE=="glaze"then return y.glazeGain(bu("glaze"),bu("glazeUp"))+0.001*e1 end if hE=="wax"then return-math.log(1-0.5*Dg)+0.001*e1+0.001*math.log(lT)end
return e1 end function y.kinds(Dh)local tI,lU={},{}for K6,e2 in ipairs(Dh)do local tJ=e2 .name.."|"..(e2 .variant or"")
local bW=tI[tJ]if not bW then bW={name=e2 .name,variant=e2 .variant or"",n=0,ids={}}tI[tJ]=bW lU[#lU+1]=bW end
bW.n=bW.n+1 bW.ids[#bW.ids+1]=e2 .id end return lU end y.SIZE={[""]=0,Big=1,Huge=2}function y.sizeSum(Di)local lV=0 for K7,Dj in ipairs(Di)do lV=lV+(y.SIZE[Dj.variant or""]or 0)end return lV end
function y.bestKinds(tK,bv,Dk,tL,lW)local aD,bX={},{}local Dl=not lW and e.HugeFirst~=false local function lX(Dm)
local tM,e3={},{}for Dn,lY in ipairs(Dm)do tM[Dn]=bv[lY]e3[lY]=(e3[lY]or 0)+1 end local cH=y.score(tK,tM)if tL then for Do,Dp in pairs(e3)do cH=cH+1e-7*math.min(Dp,tL[Do]or 0)end end
if Dl then for Dq,Dr in pairs(e3)do cH=cH+3e-7*Dr*(y.SIZE[bv[Dq].variant]or 0)end end if lW then for Ds,Dt in pairs(e3)do cH=cH-1e-8*Dt*lW[bv[Ds].variant]end end
return cH end for K8=1,Dk do local e4,lZ for hI=1,#bv do if(bX[hI]or 0)<bv[hI].n then aD[#aD+1]=hI local tN=lX(aD)
aD[#aD]=nil if not lZ or tN>lZ+1e-12 then e4,lZ=hI,tN end end end if not e4 then break end bX[e4]=(bX[e4]or 0)+1
aD[#aD+1]=e4 if#bv>40 then task.wait()end end for K9=1,6 do task.wait()local tO,tP=false,lX(aD)for l0=1,#aD do
for ds=1,#bv do local hJ=aD[l0]if ds~=hJ and(bX[ds]or 0)<bv[ds].n then aD[l0]=ds local tQ=lX(aD)if tQ>tP+1e-9 then bX[hJ],bX[ds],tP,tO=bX[hJ]-1,(bX[ds]or 0)+1,tQ,true
else aD[l0]=hJ end end end end if not tO then break end end local tR={}for Du,Dv in ipairs(aD)do tR[Du]=bv[Dv]end
return aD,y.score(tK,tR)end function y.best(Dw,Dx,Dy,hK)hK=hK or{}local l1=y.kinds(Dx)local l2={}for tS,Dz in ipairs(l1)do for K_,DA in ipairs(Dz.ids)do if hK[tostring(DA)]then l2[tS]=(l2[tS]or 0)+1 end end end
local DB,DC=y.bestKinds(Dw,l1,Dy,l2)local l3,l4={},{}for La,DD in ipairs(DB)do local tT,e5=l1[DD],nil for Lb,l5 in ipairs(tT.ids)do if hK[tostring(l5)]and not l3[l5]then e5=l5 break end end
if not e5 then for Lc,tU in ipairs(tT.ids)do if not l3[tU]then e5=tU break end end end l3[e5]=true l4[#l4+1]=tostring(e5)
end return l4,DC end function y.dream()local tV=o.info()if not(tV and type(tV.Pets)=="table")then return nil end
local l6=y.slots()local tW=y.needFor("").."|"..y.needFor("Big").."|"..l6 .."|"..e.TeamNormal..e.TeamFull..e.TeamGlaze..e.TeamWax..tostring(e.DreamAllHuge)
if y.dreamSig==tW and y.dreamT then return y.dreamT end if y.dreaming then return y.dreamT end y.dreaming=true
local DJ=pcall(function()local hL={}for Ld,DE in ipairs(o.order())do for Le,DF in ipairs(e.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do hL[#hL+1]={name=DE,variant=DF,n=l6,ids={}}end
end local e6,l7={},{}for Lf,hM in ipairs(y.ROLES)do if e[hM[1]]~=""then local DG,DH=y.bestKinds(hM[2],hL,l6,nil,{[""]=1,Big=y.unit("Big"),Huge=y.unit("Huge")})
local l8,hN={},{}for Lg,tX in ipairs(DG)do l8[tX]=(l8[tX]or 0)+1 end for DI,l9 in pairs(l8)do local bY=hL[DI]
e6[bY.name]=e6[bY.name]or{[""]=0,Big=0,Huge=0}e6[bY.name][bY.variant]=math.max(e6[bY.name][bY.variant],l9)hN[#hN+1]=(l9>1 and(l9 .."x ")or"")..o.nice(bY.name,bY.variant)
end table.sort(hN)l7[#l7+1]={role=hM[2],team=e[hM[1]],names=hN,score=DH}end end y.dreamT,y.dreamTeams,y.dreamSig=e6,l7,tW
end)y.dreaming=false if not DJ then y.dreamSig=nil end return y.dreamT end function y.owned(hO)local tY,l_={},{}
for Lh,DK in ipairs(hO and hO.arriving or{})do tY[tostring(DK)]=true end for Li,cI in ipairs(hO and hO.pets or{})do
if not tY[tostring(cI.id)]then l_[#l_+1]={id=tostring(cI.id),name=cI.name,variant=cI.variant or"",named=cI.named or(cI.nickname and cI.nickname~="")}
end end return l_ end function y.have(tZ,DL,DM)local ba={[""]=0,Big=0,Huge=0}local t0={}for Lj,e7 in ipairs(y.owned(DL))do
t0[e7 .id]=true if e7 .name==tZ and ba[e7 .variant]then ba[e7 .variant]=ba[e7 .variant]+1 end end if DM then for Lk,dt in ipairs(o.recent or{})do
if dt.name==tZ and not t0[dt.id]and z()-dt.at<20 and ba[dt.variant or""]then ba[dt.variant or""]=ba[dt.variant or""]+1 end
end end return ba,ba[""]+ba.Big*y.unit("Big")+ba.Huge*y.unit("Huge")end function y.goal(t1)local t2=e.Pets[t1]
if t2 and tonumber(t2 .f)==-1 then return nil,0 end local t3=y.dream()local e8=t3 and t3[t1]if not e8 then return nil,0 end
return e8,e8[""]+e8 .Big*y.unit("Big")+e8 .Huge*y.unit("Huge")end function y.wantMore(ma,Ll,t4)if not t4 then return true end
local mb=e.Pets[ma]if mb and(tonumber(mb.f)==-1 or mb.s)then return true end local DN,DO=y.goal(ma)if not DN then return true end
local Lm,DP=y.have(ma,t4,true)return DP<DO+y.need()end function y.status(e9,t5)if not t5 then return nil end local t6=e.Pets[e9]
if t6 and tonumber(t6 .f)==-1 then return"KEEP: never fused"end local cJ,t7=y.goal(e9)if not cJ then return y.dream()and"in no best team: bought as ticked"or nil end
local mc,DQ=y.have(e9,t5)local cK={}if cJ.Huge>0 then cK[#cK+1]=("Huge %d/%d"):format(mc.Huge,cJ.Huge)end if cJ.Big>0 then cK[#cK+1]=("Big %d/%d"):format(mc.Big,cJ.Big)end
if cJ[""]>0 then cK[#cK+1]=("plain %d/%d"):format(mc[""],cJ[""])end local DR=y.blocked and y.blocked[e9]and(" | "..y.blocked[e9])or""
return("%s | %d/%d copies%s"):format(table.concat(cK," "),math.min(DQ,t7),t7,DR)end function y.wear(md)local me={}
for Ln,DS in ipairs(md)do me[tostring(DS)]=true end for Lo=1,3 do local du=o.data()if not du then return false end
for Lp,t8 in ipairs(du.equipped or{})do if not me[tostring(t8)]then o.call("unequip",t8)task.wait(0.3)end end
du=o.data()local t9={}for Lq,DT in ipairs(du.equipped or{})do t9[tostring(DT)]=true end for Lr,t_ in ipairs(md)do
if not t9[tostring(t_)]then o.call("equip",t_)task.wait(0.3)end end task.wait(0.4)du=o.data()local mf,ua=0,true
for Ls,DU in ipairs(du.equipped or{})do mf=mf+1 if not me[tostring(DU)]then ua=false end end if ua and mf==#md then return true end
end return false end function y.saveTeam(ub,uc)if not y.wear(uc)then return false,"could not put the pets on"end
local DV=A.teams()local cL for DW,DX in ipairs(DV)do if DX.name==ub then cL=DW break end end local dv if cL then
dv=o.call("teamSave",cL)else dv=o.call("teamNew")if type(dv)=="table"and dv.ok and dv.index then cL=dv.index task.wait(0.3)
o.call("teamRename",{index=cL,name=ub})end end task.wait(0.4)local mg=o.data()local ud=mg and mg.teams and cL and mg.teams[cL]
if not ud then return false,"the game did not save it"end local ue={}for Lt,DY in ipairs(ud.pets or{})do ue[tostring(DY)]=true end
for Lu,DZ in ipairs(uc)do if not ue[tostring(DZ)]then return false,"saved, but not with these pets"end end return true
end y.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function y.quiet()
if A.placing or A.glazeSoon()then return false end local D0=o.srv()for Lv,D1 in ipairs(A.list or{})do if D1 .ends-D0<(e.GlazeLead or 45)+90 then return false end end
return true end function y.plan()local e_=o.data()if not e_ then return{}end local uf={}for Lw,D2 in ipairs(e_.arriving or{})do uf[tostring(D2)]=true end
local fa={}for Lx,hP in ipairs(e_.pets or{})do if not uf[tostring(hP.id)]then fa[#fa+1]={id=tostring(hP.id),name=hP.name,variant=hP.variant or""}end
end local mh={}for Ly,ug in ipairs(fa)do mh[ug.id]=ug end local uh=tonumber(e_.slots)or 3 local mi,ui={},{}for Lz,hQ in ipairs(y.ROLES)do
local fb=e[hQ[1]]if fb~=""and not ui[fb]then ui[fb]=true local mj,dw,uj={},{},false for LA,uk in ipairs(e_.teams or{})do
if uk.name==fb then for LB,D3 in ipairs(uk.pets or{})do local ml=mh[tostring(D3)]if ml then mj[ml.id]=true dw[#dw+1]=ml else uj=true end
end end end local hR,mm=y.best(hQ[2],fa,uh,mj)local mn=y.score(hQ[2],dw)local ul=#hR==#dw for LC,D4 in ipairs(hR)do if not mj[D4]then ul=false end end
local mo={}for LD,D5 in ipairs(hR)do mo[#mo+1]=mh[tostring(D5)]end local D6=e.HugeFirst~=false and y.sizeSum(mo)>y.sizeSum(dw)and mm>=mn-1e-6
if not ul and(uj or#dw<math.min(uh,#fa)or mm>mn+1e-4 or D6)then mi[#mi+1]={team=fb,role=hQ[2],ids=hR,gain=mm-mn}
end end end return mi end function y.rebuild(D7)local um=y.plan()if#um==0 then y.buildMsg="teams are already the best your pets allow"return true end
if not y.quiet()then y.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end A.editing,A.editingSince=true,z()
local hS=true local Ea,Eb=pcall(function()for LE,fc in ipairs(um)do local D8,D9=y.saveTeam(fc.team,fc.ids)local uo=o.data()
local mp={}for LF,D_ in ipairs(fc.ids)do for LG,mq in ipairs(uo and uo.pets or{})do if tostring(mq.id)==D_ then mp[#mp+1]=o.nice(mq.name,mq.variant)end
end end if D8 then D(("TEAM %s rebuilt (%s): %s"):format(fc.team,D7 or"pets changed",table.concat(mp,", ")))else hS=false D(("TEAM %s: %s"):format(fc.team,tostring(D9)))end
end end)A.editing,A.nextTry=false,0 if not Ea then hS=false D("TEAM BUILD ERR "..tostring(Eb))end y.builds=y.builds+1
y.buildMsg=hS and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return hS end
function y.roleScores(up)local bZ={}for LH,uq in ipairs(up)do bZ[#bZ+1]=uq.name..uq.variant end table.sort(bZ)
bZ=table.concat(bZ,",")y.rsCache=y.rsCache or{}if y.rsCache[bZ]then return y.rsCache[bZ]end local Ec,Ed,mr=y.kinds(up),y.slots(),{}
for LI,ms in ipairs(y.ROLES)do if e[ms[1]]~=""then local LJ,Ee=y.bestKinds(ms[2],Ec,Ed)mr[ms[2]]=Ee end end y.rsN=(y.rsN or 0)+1
if y.rsN>40 then y.rsCache,y.rsN={},0 end y.rsCache[bZ]=mr return mr end function y.noLoss(ur,Ef,Eg,Eh)local us,fd={},{}
for LK,Ei in ipairs(Ef)do us[Ei]=true end for LL,ut in ipairs(ur)do if not us[ut.id]then fd[#fd+1]=ut end end
fd[#fd+1]={id="new",name=Eg,variant=Eh}local Ej,uu=y.roleScores(ur),y.roleScores(fd)local uv=false for mt,uw in pairs(Ej)do
if(uu[mt]or-math.huge)<uw-1e-6 then return false,mt end if(uu[mt]or 0)>uw+1e-6 then uv=true end end return true,uv
end y.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function y.fuseTick()if not e.AutoFuse or A.editing then return end
local fe=o.data()if not fe then return end local ux=y.owned(fe)local hT,ff={},{}for LM,Ek in ipairs(fe.teams or{})do for LN,El in ipairs(Ek.pets or{})do hT[tostring(El)]=true end end
for LO,Em in ipairs(fe.equipped or{})do ff[tostring(Em)]=true end y.failUntil,y.blocked=y.failUntil or{},{}for LP,aL in ipairs(o.order())do
local hU=y.goal(aL)if hU then local mu=y.have(aL,fe)for LQ,bw in ipairs({"Big",""})do local dx,mv=y.nextOf(bw),y.needFor(bw)
local En=(bw=="Big"and mu.Huge<hU.Huge)or(bw==""and mu.Big<hU.Big+y.needFor("Big")*math.max(0,hU.Huge-mu.Huge))
local fg={}for LR,mw in ipairs(ux)do if mw.name==aL and mw.variant==bw then fg[#fg+1]=mw end end if En and#fg>=mv and z()>=(y.failUntil[aL..bw]or 0)then
table.sort(fg,function(hV,hW)local uy=(ff[hV.id]and 4 or 0)+(hT[hV.id]and 2 or 0)+(hV.named and 1 or 0)local uz=(ff[hW.id]and 4 or 0)+(hT[hW.id]and 2 or 0)+(hW.named and 1 or 0)
if uy~=uz then return uy<uz end return hV.id<hW.id end)local cM,mx,uA={},{},false for dy=1,mv do cM[dy]=fg[dy].id
if ff[cM[dy]]then mx[#mx+1]=cM[dy]end if ff[cM[dy]]or hT[cM[dy]]then uA=true end end local Eo,uB=y.noLoss(ux,cM,aL,dx)
if not Eo then y.blocked[aL]=("%s waits: it would weaken the %s team now"):format(dx,y.ROLENAME[uB]or tostring(uB))
elseif uA and not y.quiet()then y.blocked[aL]=dx.." fuse waits for a quiet moment"y.fuseMsg=("%s %s waits: a wax finishes soon"):format(dx,o.nice(aL))
return else A.editing,A.editingSince=true,z()for LS,Ep in ipairs(mx)do o.call("unequip",Ep)task.wait(0.3)end local hX=o.call("fuse",{ids=cM})
A.editing,A.nextTry=false,0 if type(hX)=="table"and hX.ok then y.fused=y.fused+1 y.dirtyAt=z()D(("FUSED %d %s -> %s"):format(mv,o.nice(aL,bw),o.nice(aL,dx)))
y.fuseMsg=("fused a %s %s"):format(o.nice(aL,dx),os.date("%H:%M"))else y.failUntil[aL..bw]=z()+120 D(("fuse %s failed: %s"):format(o.nice(aL,bw),type(hX)=="table"and tostring(hX.reason or"no reason given")or"no answer"))
end return end end end end end end function y.tick()pcall(y.fuseTick)if not e.AutoBuild or not e.Teams then return end
local uC=o.data()if not uC then return end local cN={}for LT,Eq in ipairs(uC.pets or{})do cN[#cN+1]=tostring(Eq.id)end
table.sort(cN)cN=table.concat(cN,",")if cN~=y.sig then y.sig,y.dirtyAt=cN,z()end local Er=(y.dirtyAt and z()-y.dirtyAt>8)or z()-(y.lastBuild or 0)>900
if Er and not A.editing then local Es=y.rebuild(y.dirtyAt and"pets changed"or"check")if Es then y.dirtyAt,y.lastBuild=nil,z()end
end end d.bb,d.fx,d.post,d.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}d.watch=setmetatable({},{__mode="k"})
d.mem,d.memPeak,d.fps=0,0,0 function d.isFx(cO)return cO:IsA("ParticleEmitter")or cO:IsA("Trail")or cO:IsA("Beam")or cO:IsA("Fire")or cO:IsA("Smoke")
or cO:IsA("Sparkles")or cO:IsA("Light")end function d.muteOne(bx)if not e.Lite or not bx.Parent then return end
local hY=(bx:IsA("BillboardGui")and d.bb)or(d.isFx(bx)and d.fx)or nil if not hY or hY[bx]~=nil then return end
if hY==d.fx and d.gameLow and not bx:IsA("Beam")then return end hY[bx]=bx.Enabled if bx.Enabled then bx.Enabled=false end
end function d.sweep()if d.sweeping then return end d.sweeping=true pcall(d.sweepRun)d.sweeping=false end function d.sweepRun()
local my={}for LU,Et in ipairs({d.bb,d.fx})do for Eu in pairs(Et)do my[#my+1]=Eu end end local uD=os.clock()for Ev,fh in ipairs(my)do
if e.Lite and fh.Parent and fh.Enabled then local Ew=d.bb[fh]~=nil and d.bb or d.fx Ew[fh]=true fh.Enabled=false
end if Ev%200==0 and os.clock()-uD>0.002 then task.wait()uD=os.clock()end end end function d.lite(uE)e.Lite=uE
if uE then task.spawn(function()for Ex,Ey in ipairs(ak:GetDescendants())do if not e.Lite then return end pcall(d.muteOne,Ey)
if Ex%600==0 then task.wait()end end end)if not d.addConn then d.queue,d.muteI={},1 d.addConn=W(ak.DescendantAdded:Connect(function(mz)
if e.Lite and(mz:IsA("BillboardGui")or d.isFx(mz))then d.queue[#d.queue+1]=mz end end))end local mA=game:GetService("Lighting")
for LV,fi in ipairs(mA:GetChildren())do if fi:IsA("PostEffect")and fi.Enabled and d.post[fi]==nil then d.post[fi]=true fi.Enabled=false end
end pcall(function()d.oldShadows=d.oldShadows==nil and mA.GlobalShadows or d.oldShadows mA.GlobalShadows=false end)
pcall(function()d.oldDeco=d.oldDeco==nil and ak.Terrain.Decoration or d.oldDeco ak.Terrain.Decoration=false end)
task.spawn(d.extras,true)else d.extras(false)for LW,Ez in pairs(d.watch)do pcall(function()Ez:Disconnect()end)end
for uF,EA in pairs(d.bb)do pcall(function()if uF.Parent then uF.Enabled=EA end end)end for uG,EB in pairs(d.fx)do pcall(function()if uG.Parent then uG.Enabled=EB end end)end
for uH in pairs(d.post)do pcall(function()if uH.Parent then uH.Enabled=true end end)end d.bb,d.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
d.watch,d.post,d.queue,d.muteI=setmetatable({},{__mode="k"}),{},{},1 local EC=game:GetService("Lighting")if d.oldShadows~=nil then pcall(function()EC.GlobalShadows=d.oldShadows end)d.oldShadows=nil end
if d.oldDeco~=nil then pcall(function()ak.Terrain.Decoration=d.oldDeco end)d.oldDeco=nil end end end function d.fxPatch(uI)
local ED,mB=pcall(function()return require(ag:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not ED or type(mB)~="table"then return end if uI and not d.ceOld then d.ceOld={}for LX,uJ in ipairs({"Fireworks","Confetti"})do
local hZ=mB[uJ]if type(hZ)=="table"and type(hZ.Play)=="function"then d.ceOld[uJ]=hZ.Play pcall(function()hZ.Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not uI and d.ceOld then for EE,EF in pairs(d.ceOld)do pcall(function()mB[EE].Play=EF end)end d.ceOld=nil
end end function d.topsFind()if d.tc then return d.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local mC,h0 for LY,fj in ipairs(getgc(false))do if type(fj)=="function"and(type(islclosure)~="function"or islclosure(fj))then
local EG,uK,uL=pcall(debug.info,fj,"sn")if EG and type(uK)=="string"and uK:find("ToppingCullHandler",1,true)then
if uL=="poll"then mC=fj elseif uL=="retarget"then h0=fj end end end end if not(mC and h0)then return nil end local EH,h1=pcall(debug.getupvalues,h0)
local uM=EH and type(h1)=="table"and h1[3]if type(uM)~="function"or debug.info(uM,"n")~="targetFor"or(h1[1]~=nil and type(h1[1])~="number")then return nil end
d.tc={poll=mC,re=h0}return d.tc end function d.tops(uN)local aR=d.topsFind()if not aR then return false end if uN and not aR.old then
local EI,EJ=pcall(hookfunction,aR.poll,function()end)if not EI then return false end aR.old=EJ pcall(debug.setupvalue,aR.re,1,-1000)
pcall(aR.re)elseif not uN and aR.old then local EK=type(restorefunction)=="function"and pcall(restorefunction,aR.poll)
if not EK then pcall(hookfunction,aR.poll,aR.old)end aR.old=nil pcall(aR.poll)end return true end d.lit,d.boardsOff={},{}
function d.lights(EL)local uO=ak:FindFirstChild("Plots")local uP=os.clock()if EL then for LZ,EM in ipairs(uO and uO:GetChildren()or{})do
local uQ=EM:FindFirstChild("SkinProps")local uR=uQ and uQ:FindFirstChild("FairyLights")for L0,uS in ipairs(uR and uR:GetChildren()or{})do
for L1,fk in ipairs(uS:GetChildren())do if fk:IsA("BasePart")and(fk.Name=="Bulb"or fk.Name=="Wire")then d.lit[fk]=uS fk.Parent=nil end
end if os.clock()-uP>0.002 then task.wait()uP=os.clock()end end end for L2,EN in ipairs({"Leaderboards","ClanBoard"})do
local mD=ak:FindFirstChild(EN)if mD then d.boardsOff[mD]=true mD.Parent=nil end end else for EO,uT in pairs(d.lit)do pcall(function()if uT.Parent then EO.Parent=uT end end)end
for uU in pairs(d.boardsOff)do pcall(function()if not uU.Parent then uU.Parent=ak end end)end d.lit,d.boardsOff={},{}
end end d.reel={}function d.rollFx(EP)if EP then local uV=ag:FindFirstChild("Remotes")local uW=uV and uV:FindFirstChild("SquishyRollAnimation")
if not uW or type(getconnections)~="function"then return end local EQ,ER=pcall(getconnections,uW.OnClientEvent)
for L3,h2 in ipairs(EQ and ER or{})do local mE=""pcall(function()mE=debug.info(h2 .Function,"s")end)if type(mE)=="string"and mE:find("SquishyHandler",1,true)and not d.reel[h2]then
if pcall(function()h2:Disable()end)then d.reel[h2]=true end end end else for ES in pairs(d.reel)do pcall(function()ES:Enable()end)end
d.reel={}end end d.quiet={}function d.quietPlots(ET)if not ET then for L4,EU in pairs(d.quiet)do pcall(function()EU:Enable()end)end
d.quiet={}return end if type(getconnections)~="function"then return end local function mF(EW,EX)local EY,EZ=pcall(getconnections,EW)
for L5,h3 in ipairs(EY and EZ or{})do local mG=""pcall(function()mG=debug.info(h3 .Function,"s")end)local mH=h3 .Function
if mH and type(mG)=="string"and mG:find(EX,1,true)and not d.quiet[mH]then if pcall(function()h3:Disable()end)then d.quiet[mH]=h3 end
end end end local uX=ak:FindFirstChild("Plots")for L6,h4 in ipairs(uX and uX:GetChildren()or{})do if h4~=c.plot then
mF(h4:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local uY,uZ=h4:FindFirstChild("WaxStations"),h4:FindFirstChild("SquishyStack")
if uY then mF(uY.DescendantAdded,"LocalToppingsHandler")end if uZ then mF(uZ.ChildAdded,"LocalToppingsHandler")end
end end end function d.litPrune()for u0,E0 in pairs(d.lit)do if not E0:IsDescendantOf(game)then d.lit[u0]=nil pcall(function()u0:Destroy()end)end
end end function d.passText()local ax=function(E1)return K:GetAttribute(E1)end local mI={}local function b0(E2,E3)mI[#mI+1]=(E2 and"[x] "or"[  ] ")..E3 end
b0(ax("VIP")==true,"VIP: money x1.5, offline +50%")b0(ax("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(ax("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local E4=ax("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(ax("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
b0(ax("FastWax")==true or ax("SuperFastWax")==true,E4 .." (the farm times by the game's own timers)")local u1=(ax("FusePass")==true and"Fuse Pass")or(ax("FusePass4")==true and"Fuse Pass 4")or(ax("FusePass5")==true and"Fuse Pass 5")or nil
b0(u1~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(u1 or"Fuse pass",y.needFor(""),y.needFor("Big")))local h5=o.data()
local E5=tonumber(h5 and h5 .maxOwned)or 60 b0(ax("PetInventory50")==true or ax("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(h5 and#(h5 .pets or{})or 0,E5,(ax("PetInventory50")==true and ax("PetInventory100")==true)and" (both bag passes)"or""))
local u2=tonumber(ax("PetEquipBought"))or 0 b0(u2>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(y.slots(),u2))
local u3=tonumber(ax("PetWishCredits"))or 0 if u3>0 then b0(true,("%d free wishes: used before cash"):format(u3))end
local u4=tonumber(ax("FinishAllCredits"))or 0 if u4>0 then b0(true,("%d finish-all credits (yours to use)"):format(u4))end
return table.concat(mI,"\n")end function d.extras(h6)pcall(d.quietPlots,h6 and c.plot~=nil)pcall(d.fxPatch,h6)
pcall(d.tops,h6)pcall(d.lights,h6)end d.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function d.hideHud(u5)e.HideHud=u5 local mJ=K:FindFirstChildOfClass("PlayerGui")if not mJ then return end if u5 then
for L7,fl in ipairs(mJ:GetChildren())do if fl:IsA("ScreenGui")and not d.MINE[fl.Name]and fl.Enabled then d.hud[fl]=true fl.Enabled=false end
end if not d.hudConn then d.hudConn=W(mJ.ChildAdded:Connect(function(fm)if e.HideHud and fm:IsA("ScreenGui")and not d.MINE[fm.Name]then
task.defer(function()if e.HideHud and fm.Enabled then d.hud[fm]=true fm.Enabled=false end end)end end))end else
for u6 in pairs(d.hud)do pcall(function()if u6 .Parent then u6 .Enabled=true end end)end d.hud={}end end d.CAPS={0,30,15,10}
function d.cap(mK)e.FpsCap=mK local u7=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not u7 then return false end return pcall(u7,mK==0 and 60 or mK)end d.unseen=setmetatable({},{__mode="k"})
function d.hideOne(ap)if ap:IsA("BasePart")or ap:IsA("Decal")or ap:IsA("Texture")then if ap.Transparency<1 then d.unseen[ap]=ap.Transparency ap.Transparency=1 end
elseif ap:IsA("BillboardGui")or ap:IsA("SurfaceGui")or ap:IsA("ParticleEmitter")or ap:IsA("Beam")or ap:IsA("Trail")or ap:IsA("Light")or ap:IsA("Fire")or ap:IsA("Smoke")or ap:IsA("Sparkles")then
if ap.Enabled then d.unseen[ap]=true ap.Enabled=false end end end function d.notMine(E6)return e.HideMine or(c.plot and not E6:IsDescendantOf(c.plot))end
d.hideQ,d.hideI={},1 d.dropQ,d.dropI,d.dropped,d.dropSeen={},1,0,setmetatable({},{__mode="k"})function d.dropIt(h7)
local mL=h7 .Parent local mM=mL and mL.Name=="SquishyStack"and mL.Parent if mM and mM~=c.plot and c.plot and mM.Parent==c.plot.Parent and not d.dropSeen[h7]then
d.dropSeen[h7]=true d.dropQ[#d.dropQ+1]={h7,z()+3}end end function d.dropScan()local u8=c.plot and c.plot.Parent
if not(e.HideBases and u8)then return end for L8,u9 in ipairs(u8:GetChildren())do local u_=u9~=c.plot and u9:FindFirstChild("SquishyStack")
for L9,E7 in ipairs(u_ and u_:GetChildren()or{})do d.dropIt(E7)end end end function d.dropStep(E8)local mN=d.dropQ
while d.dropI<=#mN and os.clock()-E8<0.003 do local mO=mN[d.dropI]if mO[2]>z()then break end d.dropI=d.dropI+1
if e.HideBases and mO[1].Parent then pcall(function()mO[1]:Destroy()end)d.dropped=d.dropped+1 end end if d.dropI>#mN then d.dropQ,d.dropI={},1 end
end function d.hideStep()local mP=os.clock()local fn=d.queue if e.Lite and fn and#fn>0 then d.muteI=d.muteI or 1
while d.muteI<=#fn and os.clock()-mP<0.0015 do pcall(d.muteOne,fn[d.muteI])d.muteI=d.muteI+1 end if d.muteI>#fn then d.queue,d.muteI={},1 end
end if d.dropI<=#d.dropQ then pcall(d.dropStep,mP)end local h8=d.hideQ if d.hideI>#h8 then return end while d.hideI<=#h8 and os.clock()-mP<0.004 do
local mQ=h8[d.hideI]d.hideI=d.hideI+1 if e.HideBases and mQ.Parent and d.notMine(mQ)then pcall(d.hideOne,mQ)end
end if d.hideI>#h8 then d.hideQ,d.hideI={},1 end end d.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function d.basesMode()return e.HideBases and(e.HideMine and 2 or 1)or 0 end function d.setBases(va)if e.HideBases then d.bases(false)end
e.HideMine=va==2 if va>0 then d.bases(true)end end function d.bases(vb)e.HideBases=vb local mR=ak:FindFirstChild("Plots")
if not mR then return end if vb then task.spawn(function()local mS=0 for L_,h9 in ipairs(mR:GetChildren())do local vc=h9~=c.plot and c.plot and h9:FindFirstChild("SquishyStack")
for Ma,E9 in ipairs(vc and vc:GetChildren()or{})do d.dropIt(E9)end if h9~=c.plot or e.HideMine then for Mb,E_ in ipairs(h9:GetDescendants())do
if not e.HideBases then return end pcall(d.hideOne,E_)mS=mS+1 if mS%600==0 then task.wait()end end end end end)
if not d.basesConn then d.basesConn=W(mR.DescendantAdded:Connect(function(dz)if e.HideBases and d.notMine(dz)then
pcall(d.hideOne,dz)d.hideQ[#d.hideQ+1]=dz if dz.Parent and dz.Parent.Name=="SquishyStack"then d.dropIt(dz)end
end end))end else for mT,vd in pairs(d.unseen)do pcall(function()if not mT.Parent then return end if type(vd)=="number"then mT.Transparency=vd else mT.Enabled=true end
end)end d.unseen=setmetatable({},{__mode="k"})end end function d.blackOn(Fa)local mU=K:FindFirstChildOfClass("PlayerGui")
local bc=mU and mU:FindFirstChild("SABBlack")if not Fa then if bc then bc:Destroy()end return end if bc then return end
bc=Instance.new("ScreenGui")bc.Name,bc.ResetOnSpawn,bc.IgnoreGuiInset,bc.DisplayOrder="SABBlack",false,true,-1000
local dA=Instance.new("Frame")dA.Name,dA.Size,dA.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 dA.BackgroundColor3,dA.BackgroundTransparency=Color3 .new(0,0,0),0
dA.Parent=bc bc.Parent=mU end function d.render(mV)e.NoRender=mV pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not mV)end)
pcall(d.blackOn,mV and e.RenderBlack~=false)end d.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
d.calmed,d.calmedF={},setmetatable({},{__mode="k"})function d.calmScan()if not e.Calm or type(getconnections)~="function"then return 0 end
local Fb=game:GetService("RunService")local mW=0 for Mc,Fc in ipairs({"RenderStepped","Heartbeat","Stepped"})do
local Fd,ve=pcall(function()return Fb[Fc]end)local vf,mX=false,nil if Fd and ve then vf,mX=pcall(getconnections,ve)end
if vf and type(mX)=="table"then for Md,h_ in ipairs(mX)do local mY=""pcall(function()local vg=getfenv(h_.Function).script mY=vg and vg:GetFullName()or""end)
if mY~=""then for Me,Fe in ipairs(d.CALM)do if mY:find(Fe,1,true)then local mZ=h_.Function if mZ and not d.calmedF[mZ]and pcall(function()h_:Disable()end)then
d.calmedF[mZ]=true d.calmed[#d.calmed+1]=h_ mW=mW+1 end break end end end end end end if#d.calmed>200 then local m0={}for Ff=#d.calmed-49,#d.calmed do m0[#m0+1]=d.calmed[Ff]end d.calmed=m0
end return mW end function d.walker()local Fg,m1=pcall(function()return require(K.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(Fg and type(m1)=="table"and type(m1 .walkTo)=="function")and m1 or nil end function d.walkers(Fh)local vh={}
local Fi,Fj=pcall(debug.getupvalues,Fh.destroy)for Mf,vi in ipairs(Fi and Fj or{})do if type(vi)=="table"then
for ia in pairs(vi)do if type(ia)=="table"and rawget(ia,"model")~=nil and rawget(ia,"position")~=nil then vh[ia]=true end end
end end return vh end function d.walkPatch(vj)local fo=d.walker()if not fo then return 0 end if vj and not d.wkOld then
local vk=fo.walkTo d.wkOld=vk fo.walkTo=function(fp,fq,Fk,m2)local Fl=fq~=nil and pcall(function()return fq.X+fq.Z end)
if not e.Calm or not Fl then return vk(fp,fq,Fk,m2)end fp.target,fp.onArrive=nil,nil pcall(function()fp:teleport(fq)fp:render(0)end)
if m2 then task.spawn(m2)end end elseif not vj then if d.wkOld then fo.walkTo,d.wkOld=d.wkOld,nil end return 0
end local m3=0 for aM in pairs(d.walkers(fo))do if aM.target and not aM.destroyed then local vl=aM.model and aM.model:FindFirstChild("Body")and aM.model.Body:FindFirstChild("PetBillboard")
local vm=vl and vl:FindFirstChild("TimerLabel",true)if vm and tostring(vm.Text):find("'s plot!",1,true)then pcall(function()aM:destroy()end)
pcall(function()aM.model:Destroy()end)else local Fm,vn=aM.target,aM.onArrive aM.target,aM.onArrive=nil,nil pcall(function()aM:teleport(Fm)aM:render(0)end)
if vn then task.spawn(vn)end end m3=m3+1 end end return m3 end function d.calm(vo)e.Calm=vo if vo then local Fn=d.calmScan()
local m4=0 pcall(function()m4=d.walkPatch(true)end)D(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(Fn,m4>0 and(", "..m4 .." stuck pet walks cleared")or""))
else for Mg,Fo in ipairs(d.calmed)do pcall(function()Fo:Enable()end)end d.calmed,d.calmedF={},setmetatable({},{__mode="k"})
pcall(d.walkPatch,false)end end function d.restoreAll()pcall(d.unpin)pcall(d.calm,false)if e.HideBases then pcall(d.bases,false)end
if J.arPaused then pcall(J.resume,"script stopped")end pcall(d.lite,false)pcall(d.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(d.blackOn,false)if(e.FpsCap or 0)~=0 then pcall(d.cap,0)end end function d.rejoinSame(vp)if c.rejoining then return end
D("REJOIN this server ("..vp..")")pcall(gr)if c.autoload then pcall(ej,c.autoload)end qL()local Fp=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,K)end)task.delay(25,function()if c.alive then ek(vp..", same server failed")end end)
return Fp end function d.tick()if e.Lite then task.spawn(d.sweep)end if e.HideBases and z()-(d.dropAt or 0)>5 then d.dropAt=z()pcall(d.dropScan)end
if e.Lite and z()-(d.extraAt or 0)>5 then d.extraAt=z()d.gameLow=K:GetAttribute("GraphicsLow")==true pcall(d.litPrune)
pcall(d.lights,true)pcall(d.fxPatch,true)if c.plot then pcall(d.quietPlots,true)end if not next(d.reel)then pcall(d.rollFx,true)end
if not(d.tc and d.tc.old)and z()-(d.topsTry or-100)>60 then d.topsTry=z()pcall(d.tops,true)end end local vq=e.Lite and c.plot and c.plot:FindFirstChild("WaxStations")
if vq then for Mh,Fq in ipairs(vq:GetChildren())do local vr=Fq:FindFirstChild("SquishyPlaceHolder")local cP=vr and vr:FindFirstChild("TimerGui")
if cP and cP:IsA("BillboardGui")then if d.bb[cP]==nil then pcall(d.muteOne,cP)elseif cP.Enabled then d.bb[cP]=true cP.Enabled=false end
end end end local Fr,dB=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if Fr and type(dB)=="number"then
d.mem=dB d.memPeak=math.max(d.memPeak,dB)if(e.MemLimit or 0)>0 and dB>e.MemLimit then d.over=(d.over or 0)+((dB>e.MemLimit+250)and 20 or 1)
if d.over>=20 and not c.busy then d.over=-600 d.rejoinSame(("memory %d MB > %d MB"):format(dB,e.MemLimit))end
elseif(d.over or 0)>0 then d.over=0 end end if z()-(d.noteAt or 0)>1800 then d.noteAt=z()D(("health: %d fps, %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
end end c.sellWords={"sell","trash","discard","dispose","bin"}local function m5(ib)if type(ib)~="string"then return false end
ib=ib:lower()for Mi,Fs in ipairs(c.sellWords)do if ib:find(Fs,1,true)then return true end end return false end
local function Ft()local vs=ag:FindFirstChild("Remotes")local m6=vs and vs:FindFirstChild("SellSquishy")if not(m6 and m6:IsA("RemoteEvent"))then return false end
if not pcall(function()m6:FireServer()end)then return false end return ao(function()return ad()==nil end,1.5)
end local function Fu()if c.sellSpot and c.sellSpot.Parent then return c.sellSpot end if z()-c.sellSearchAt<20 then return nil end
c.sellSearchAt=z()local vt=aq()local vu=vt and vt.HumanoidRootPart.Position local fr,vv for Mj,dC in ipairs((c.plot or ak):GetDescendants())do
if dC:IsA("ProximityPrompt")and(m5(dC.ActionText)or m5(dC.ObjectText)or m5(dC.Name))then local vw=pI(dC)local m7=(vw and vu)and(vw-vu).Magnitude or 1e9
if m7<=400 and(not fr or m7<vv)then fr,vv=dC,m7 end end end c.sellSpot=fr c.noSellSpot=(fr==nil)return fr end
local function vx()local ic=ad()if not ic then c.holding=false return false end if aP(ic)then return false end
if q.isLimited(ic)then return false end local m8=am(T(ic))if Ft()then c.sold,c.holding,c.sellFails=c.sold+1,false,0
c.carryBlind,c.attrStale=z()+2.5,0 D("SOLD "..m8)return true end local dD=Fu()if dD then local vy=d8(dD)if vy then
cr(vy,dD)local vz=ad()if vz and not aP(vz)then local Fv,Fw=eq(dD,function()return ad()==nil end,function()return dD.Enabled end)
if Fv then c.sold,c.holding,c.sellFails=c.sold+1,false,0 D(("SOLD %s at %s via %s"):format(m8,gm(dD),Fw))return true
end end end end c.sellFails=c.sellFails+1 D("could not sell "..m8 .." ("..c.sellFails..")")return false end local Fx={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function Fy(dE)local ie=gm(dE):lower()for Mk,Fz in ipairs(Fx)do if ie:find(Fz,1,true)then return 0 end end
local bd,as=dE.Name:lower(),0 local function a0(FA,FB)return FA:find(FB,1,true)~=nil end if a0(bd,"collect")then as=as+60 end
if a0(bd,"cash")or a0(bd,"money")then as=as+45 end if a0(bd,"income")or a0(bd,"claim")then as=as+35 end if a0(bd,"coin")or a0(bd,"earn")or a0(bd,"green")then as=as+20 end
if bd=="pad"or bd=="touch"then as=as+25 end if as==0 and(a0(ie,"collect")or a0(ie,"cash")or a0(ie,"money"))then as=25 end
if as==0 then return 0 end local fs=dE.Color if fs.G>0.5 and fs.G>fs.R*1.4 and fs.G>fs.B*1.4 then as=as+15 end
if math.min(dE.Size.X,dE.Size.Y,dE.Size.Z)<2 then as=as+5 end return as end local function FC()if c.padPart and c.padPart.Parent then return c.padPart end
if not c.plot or z()-c.padSearchAt<20 then return nil end c.padSearchAt=z()local ig,ft,m9={},nil,29 for Ml,ih in ipairs(c.plot:GetDescendants())do
if ih:IsA("BasePart")then local ii=Fy(ih)if ii>0 then ig[#ig+1]={s=ii,p=ih}if ii>m9 then ft,m9=ih,ii end end end
end table.sort(ig,function(FD,FE)return FD.s>FE.s end)c.padCands,c.padPart=ig,ft if ft then D("collect pad: "..gm(ft).." (score "..m9 ..")")end
return ft end local m_="SAB_pad_v1.txt"local function FF(FG)if type(writefile)=="function"then pcall(writefile,m_,table.concat({FG:GetComponents()},","))end
end local function FH()if type(isfile)~="function"or type(readfile)~="function"then return nil end local FI,vA=pcall(function()if isfile(m_)then return readfile(m_)end end)
if not FI or type(vA)~="string"then return nil end local ij={}for FJ in vA:gmatch("[^,]+")do ij[#ij+1]=tonumber(FJ)end
if#ij==12 then return CFrame.new(unpack(ij))end end local function FK(na,ik,FL)local FM=de(na)local nb=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
local a1=(nb and nb:IsA("BasePart"))and(nb.Position-ik)or Vector3 .new(1,0,0)a1=Vector3 .new(a1 .X,0,a1 .Z)if a1 .Magnitude<0.05 then a1=Vector3 .new(1,0,0)end
a1=a1 .Unit for FN=0,7 do local il=FN*math.pi/4 local FO=Vector3 .new(a1 .X*math.cos(il)-a1 .Z*math.sin(il),0,a1 .X*math.sin(il)+a1 .Z*math.cos(il))
local im=ik+FO*(FL+5)local nc=g1(im.X,ik.Y,im.Z)if nc and math.abs(nc.Y-ik.Y)<8 then aE(na,Vector3 .new(im.X,nc.Y+FM,im.Z))
if ku(na,0.7)then return true end end end return false end local function FP()c.lastCollect=z()local fu=aq()if not fu then return end
local vB,FQ=fu.HumanoidRootPart,de(fu)local fv,vC,fw,nd=nil,4,nil,"?"local ne=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if c.manualPad and ne and ne:IsA("BasePart")then fv,nd=(ne.CFrame*c.manualPad).Position,"manual pad"else local by=FC()
if by then fv=Vector3 .new(by.Position.X,by.Position.Y+by.Size.Y/2+FQ,by.Position.Z)vC,fw,nd=math.max(by.Size.X,by.Size.Z)/2,by,by.Name
end end if not fv then D("COLLECT: pad not found - stand on it and tap SET PAD")return end local nf=bl()aE(fu,fv)
if fw and type(firetouchinterest)=="function"then pcall(firetouchinterest,vB,fw,0)end ah(e.PadDwell)if fw and type(firetouchinterest)=="function"then pcall(firetouchinterest,vB,fw,1)end
ah(0.5)c.collected=c.collected+1 local ng=bl()D(("COLLECTED (%s) %s"):format(nd,(nf and ng and ng>nf)and("+$"..av(ng-nf))or"no cash change seen"))
FK(fu,fv,vC)end q.disc,q.need,q.best,q.waxing,q.order,q.placedAt=nil,{},{},{},{},{}q.discAt,q.modAt,q.sentAt,q.msg,q.nNeed,q.nWax,q.fails=-100,-100,-100,"",0,0,0
function q.on()return e.AutoIndex or(e.Best or 0)>0 or e.BestCrate end q.limNames={pecanpie=true,turkey=true}
function q.isLimited(vD)if type(vD)~="string"then return false end local nh=T(vD)if q.limNames[nh]or ae.rar[nh]=="Limited"then return true end
pcall(q.mods)for FR,vE in pairs(q.si or{})do if type(vE)=="table"and vE.rarity=="Limited"and T(FR)==nh then return true end
end return false end function q.limitedHere()local ni=e.MainAccount return type(ni)~="string"or ni==""or ni:lower()==K.Name:lower()
end function q.mods()if q.si and z()-q.modAt<120 then return true end local nj=ag:FindFirstChild("Modules")if not nj then return false end
local function io(FS)local vF=nj:FindFirstChild(FS)if not vF then return nil end local FV,vG=pcall(require,vF)
return(FV and type(vG)=="table")and vG or nil end q.si,q.arm,q.ci=io("SquishyInfo"),io("AutoRollRules"),io("CrateInfo")
q.modAt=z()pcall(function()for Mm,nk in ipairs(nj:GetChildren())do if nk:IsA("ModuleScript")and nk.Name:match("^%u%a+Config$")then
local ip=io(nk.Name)for Mn,nl in ipairs({"freeButter","paidButter"})do if ip and type(ip[nl])=="string"and ip[nl]~=""then q.limNames[T(ip[nl])]=true end
end end end end)if not q.si then return false end local nm={}if q.arm and type(q.arm.tierOf)=="table"then for nn in pairs(q.arm.tierOf)do
local iq=q.si[nn]if type(iq)=="table"and iq.rarity~="Limited"and not iq.incomeType and not iq.hiddenAfter then nm[T(nn)]=nn end
end end q.roll=nm local ir={}for FW,FX in pairs(nm)do local fy=q.si[FX]if type(fy)=="table"and type(fy.income)=="number"and not fy.incomeType then
ir[#ir+1]={k=FW,inc=fy.income,pr=tonumber(fy.price)or 0}end end table.sort(ir,function(no,np)if no.inc~=np.inc then return no.inc>np.inc end return no.pr>np.pr end)
q.order=ir local is,nq,nr local FY=(q.ci and type(q.ci.crates)=="table")and q.ci.crates or{}for FZ,ns in pairs(FY)do
local nt=type(ns)=="table"and tonumber(ns.price)if nt and(not nq or nt>nq)then is,nq,nr=FZ,nt,ns.title end end
q.bestCrate,q.bestCrateName=is and M.key(is),is q.bestCrateTitle=nr and M.key(nr)or nil return true end function q.rank(F0)
local F1,F2=pcall(function()return q.arm.rankOf(F0)end)return(F1 and tonumber(F2))or 0 end function q.loadDisc(vH)
if type(vH)~="table"then return end local vI={}for F3,F4 in pairs(vH)do if F4 then vI[T(tostring(F3))]=true end end
q.disc,q.discAt=vI,z()end function q.fetch()q.discAt=z()local vJ=ag:FindFirstChild("Remotes")local vK=vJ and vJ:FindFirstChild("GetSquishiesDiscovered")
if not vK then return end local F5,F6=pcall(function()return vK:InvokeServer()end)if F5 then q.loadDisc(F6)end
end function q.scanWax()local nu={}local vL=c.plot and c.plot:FindFirstChild("WaxStations")if vL then for Mo,vM in ipairs(vL:GetChildren())do
local vN=vM:FindFirstChild("SquishyPlaceHolder")if vN and vM:GetAttribute("HasSquishy")then for Mp,vO in ipairs(vN:GetChildren())do if vO:IsA("Model")then nu[T(vO.Name)]=true end end
end end end for vP,F7 in pairs(q.placedAt)do if z()-F7<20 then nu[vP]=true else q.placedAt[vP]=nil end end q.waxing=nu
end function q.compute()local vQ,nv,nw={},0,0 if q.disc then for nx in pairs(q.roll or{})do if not q.disc[nx]then
if q.waxing[nx]then nw=nw+1 else vQ[nx],nv=true,nv+1 end end end end q.need,q.nNeed,q.nWax=vQ,nv,nw local vR,ny={},e.Best or 0
local nz=(ny==4)and q.stackMin or nil for F8,vS in ipairs(q.order)do if(nz and vS.inc>nz)or(not nz and F8<=(ny==4 and 1 or ny))then vR[vS.k]=true end
end q.best=vR end function q.readStack()q.stackAt=z()local vT=ag:FindFirstChild("Remotes")local vU=vT and vT:FindFirstChild("EditStack")
if not vU then return end local F9,dF=pcall(function()return vU:InvokeServer("State",nil)end)if not(F9 and type(dF)=="table"and type(dF.state)=="table"and type(dF.state.entries)=="table")then return end
local it for Mq,vV in ipairs(dF.state.entries)do local fz=type(vV)=="table"and q.si and q.si[tostring(vV.name)]
if type(fz)=="table"and type(fz.income)=="number"and not fz.incomeType and(not it or fz.income<it)then it=fz.income end
end q.stackMin=it q.stackFull=#dF.state.entries>=(tonumber(dF.state.capacity)or 100)end function q.want(nA)if(e.Best or 0)>0 and(next(q.best)or(e.Best==4 and q.stackMin))then
if q.best[nA]then return true end elseif e.Targets[nA]then return true end return e.AutoIndex==true and q.need[nA]==true
end function q.any()return next(e.Targets)~=nil or((e.Best or 0)>0 and next(q.best)~=nil)or(e.AutoIndex and next(q.need)~=nil)
or e.Best==4 end function q.placed(F_)local fA=T(F_)q.placedAt[fA],q.waxing[fA]=z(),true if q.need[fA]then q.need[fA],q.nNeed,q.nWax=nil,math.max(0,q.nNeed-1),q.nWax+1
D(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(am(fA)))if q.on()then task.spawn(pcall,q.sync,true)end
end end function q.rulesNow()local fB,fC={},{}for Ga,Gb in pairs(q.roll or{})do if q.want(Ga)then fB[Gb]=true end end
for vW,nB in pairs((q.ci and type(q.ci.crates)=="table")and q.ci.crates or{})do if M.wanted(vW)or(type(nB)=="table"and type(nB.title)=="string"and M.wanted(nB.title))then fC[vW]=true end
end if not next(fB)and not next(fC)then return nil end if q.arm and type(q.arm.encode)=="function"then local Gc,vX=pcall(q.arm.encode,{rarities={},butters=fB,crates=fC,index=false})
if Gc and type(vX)=="string"then return vX end end local function vY(Gd)local iu={}for Ge in pairs(Gd)do iu[#iu+1]=Ge end table.sort(iu)return table.concat(iu,",")end
local fD="adv:"if next(fB)then fD=fD..";butters:"..vY(fB)end if next(fC)then fD=fD..";crates:"..vY(fC)end return fD
end function q.canon(Gf)local iv={}for vZ in tostring(Gf or""):gmatch("[^;]+")do local nC,v0=vZ:match("^(%a+):(.*)$")
if not nC then nC,v0="r",vZ:gsub("^adv:","")end for Gg in v0:gmatch("[^,]+")do iv[#iv+1]=nC.."="..Gg end end table.sort(iv)
return table.concat(iv,"|")end function q.sync(Gh)if K:GetAttribute("AutoRoll")~=true then return end if z()<(q.pauseUntil or 0)then return end
local cQ=q.rulesNow()if not cQ or#cQ>1900 then return end if q.canon(K:GetAttribute("AutoRollRules"))==q.canon(cQ)then q.fails=0 return end
if not Gh and z()-q.sentAt<4 then return end local v1=ag:FindFirstChild("Remotes")local v2=v1 and v1:FindFirstChild("AutoRollAction")
if not v2 then return end q.fails=q.fails+1 if q.fails>4 then q.fails,q.pauseUntil=0,z()+300 D("the game did not take the Auto Roll choices - trying again in 5 min")
return end q.sentAt=z()E.replaying=true pcall(function()v2:FireServer("Rules",cQ)end)E.replaying=false e.ARrules=cQ
local iw,ix=0,0 for Mr in(cQ:match("butters:([^;]*)")or""):gmatch("[^,]+")do iw=iw+1 end for Ms in(cQ:match("crates:([^;]*)")or""):gmatch("[^,]+")do ix=ix+1 end
local v3=iw.."/"..ix if q.told~=v3 then q.told=v3 D(("auto roll now stops on %d butters and %d crates"):format(iw,ix))end
end function q.tick()if not q.mods()then q.msg="index: the game's butter list cannot be read"return end if z()-q.discAt>30 then q.fetch()end
q.scanWax()if e.Best==4 and z()-(q.stackAt or-100)>60 then q.readStack()end q.compute()if q.on()then q.sync(false)end
local aS={}if e.AutoIndex then aS[#aS+1]=not q.disc and"index: reading..."or(q.nNeed+q.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(q.nNeed,q.nWax))end if e.Best==4 then local fE=0 for Mt in pairs(q.best)do fE=fE+1 end
aS[#aS+1]=fE==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(fE,fE==1 and""or"s")
elseif(e.Best or 0)>0 and q.order[1]then aS[#aS+1]="best: "..am(q.order[1].k)end if e.BestCrate and q.bestCrateName then aS[#aS+1]="crate: "..q.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if P.got>0 then aS[#aS+1]="shower: "..P.got end q.msg=#aS>0 and table.concat(aS," | ")or"index / best: off"end
q.heard={}q.feed={}function q.feedAdd(Gi)q.feed[#q.feed+1]=os.date("%H:%M ")..Gi if#q.feed>40 then table.remove(q.feed,1)end
end function q.admin(v4,az,iy)if v4~="Effect"then q.feedAdd(tostring(v4)..(az~=nil and(": "..tostring(az):sub(1,80))or""))
return end if az~="ShowerTaken"and az~="GoalPoint"then q.feedAdd(tostring(az))end if az=="Shower"then P.add(iy)return end
if az=="ShowerTaken"then P.gone(iy)return end if az=="ShowerClear"then P.drops={}return end if az=="WaxGlow"then
local nD=type(iy)=="table"and tonumber(iy.SnapAt)if nD then q.snapAt=nD D(("ADMIN: every wax finishes in %ds%s"):format(math.floor(nD-o.srv()),(e.SnapGlaze~=false and e.Teams and e.TeamGlaze~="")and" - glaze team on for it"or""))
end return end az=tostring(az)cn("Admin "..az)if az~="GoalPoint"and z()-(q.heard[az]or-100)>30 then q.heard[az]=z()
D("ADMIN: "..az)end end P.drops,P.tried,P.got,P.miss={},{},0,0 function P.add(nE)if type(nE)~="table"or type(nE.Pieces)~="table"then return end
for Mu,a2 in pairs(nE.Pieces)do if type(a2)=="table"and a2 .Id~=nil and a2 .Position~=nil then P.drops[a2 .Id]={id=a2 .Id,butter=tostring(a2 .Butter or"?"),rar=tostring(a2 .Rarity or"?"),star=a2 .Star==true,
pos=a2 .Position,opens=tonumber(a2 .OpensAt)or 0,ends=tonumber(a2 .ExpiresAt)or 0}end end end function P.gone(fF)
if type(fF)~="table"or fF.Id==nil then return end P.drops[fF.Id]=nil if tonumber(fF.UserId)==o.uid then P.mine=fF.Id end
end function P.pick()local nF=o.srv()local nG,v5 for v6,cR in pairs(P.drops)do if nF>=cR.ends-0.3 then P.drops[v6]=nil
elseif nF>=cR.opens-0.2 and(P.tried[v6]or 0)<3 then local v7=(aP(cR.butter)and 1e6 or 0)+(cR.star and 1e5 or 0)+q.rank(cR.rar)*100-(cR.ends-nF)
if not nG or v7>v5 then nG,v5=cR,v7 end end end return nG end function P.due()return e.Shower and c.running and next(P.drops)~=nil and not ad()and P.pick()~=nil
end function P.grab()local aT,nH=P.pick(),aq()if not(aT and nH)then return end P.tried[aT.id]=(P.tried[aT.id]or 0)+1
if d.hold then pcall(d.unpin,true)end aE(nH,aT.pos+Vector3 .new(0,de(nH)+0.5,0))ao(function()return P.mine==aT.id or ad()~=nil or not P.drops[aT.id]end,1.5)
if P.mine==aT.id or ad()then P.got,P.drops[aT.id]=P.got+1,nil D(("GRABBED %s [%s]%s from the admin shower"):format(am(T(aT.butter)),aT.rar,aT.star and" (star)"or""))
elseif not P.drops[aT.id]then P.miss=P.miss+1 end end local fG local function v8()if c.capHit then if e.AutoStart and z()-(c.capAt or 0)>300 then
c.capHit,c.placeFails=false,0 D("trying again after being stopped for 5 minutes")fG(true,true)else return nil,c.capMsg,"bad"
end end if c.busy then return nil,c.busyText,"ok"end if not aq()then return nil,"waiting for character","wait"end
if not c.plot or not c.plot.Parent then c.plot,c.padPart,c.sellSpot=bH(),nil,nil if not c.plot then return nil,"own plot not found yet","wait"end
end if not q.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local nI,v9=go()
local cS=ad()if cS then local b1=am(T(cS))if q.isLimited(cS)and not q.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(b1,e.MainAccount),"wait"
end if not aP(cS)and not q.isLimited(cS)then local nJ=(ab.gift and T(ab.gift)==T(cS)and z()-ab.giftAt<600)and"gift"or"not ticked"
if not e.SellJunk then return nil,("holding %s (%s) - selling is off"):format(b1,nJ),"bad"end if c.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(b1,nJ),"bad"end return"sell",("selling %s (%s)"):format(b1,nJ),"warn"
end if e.NoWax and not(type(e.WaxOk)=="table"and e.WaxOk[T(cS)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(b1),"wait"end
if nI<1 then return nil,("holding %s - 0 free stations"):format(b1),"wait"end if A.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(b1),"wait"end
return"place",("waxing %s (%d free)"):format(b1,nI),"ok"end c.holding=false if e.Crates and not j.waiting and z()-(j.scanAt or 0)>1 and z()>(j.quietUntil or 0)then
j.scanAt=z()local nK=c.plot:FindFirstChild("CrateStand")if nK then for Mv,fH in ipairs(nK:GetDescendants())do
if fH:IsA("ProximityPrompt")and fH.Enabled and kL(fH)then local bz=fH.ObjectText if bz==""then bz=c8(nK,"TitleLabel")or""end
if bz~=""and M.wanted(bz)then local Gj=gk(bz):gsub("crate$","")local v_ for wa in pairs(ae.members)do if gk(wa)==Gj then v_=wa end end
j.waiting,j.at,j.title,j.prompt=true,z(),bz,fH j.data={name=(bz:gsub("%s","")),rarity=v_,title=bz}D(bz.." found waiting on your stand")
end break end end end end local wb=M.wanted(j.data and j.data.name)or M.wanted(j.title)if e.Crates and(j.on or j.waiting)and wb then
local a3=j.title if z()<(j.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(a3),"bad"
end if j.on then if c.crateFails>=3 then j.ignoreUntil,c.crateFails=z()+120,0 D("could not press the "..a3 .." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(a3),"bad"end if z()-j.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(a3),"bad"
end if j.byYou and z()-j.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
a3,math.ceil(60-(z()-j.openedAt))),"idle"end return"cratesmart",("opening %s"):format(a3),"ok"end if j.at and z()-j.at>j.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(a3,math.floor(j.GIVEUP/60)),"bad"
end if j.summonFails>=3 then if z()-j.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(a3,
math.ceil(45-(z()-j.lastFail))),"bad"end j.summonFails,j.nearFails,j.prompt=0,0,nil D("trying the "..a3 .." again")
end if z()-j.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(a3),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(a3,(j.learned and j.learned.mode~="window")and" directly"or""),"ok"
end if(j.on or j.waiting)and not wb then local wc=j.title..tostring(j.rolledAt)if j.told~=wc then j.told=wc D(j.title.." is not ticked - leaving it to the game")
end end if j.rolled and not j.waiting and z()-j.rolledAt<6 and M.wanted(j.rolled)then return nil,j.rolled.." rolled - waiting for it to land","wait"
end if nI<1 then c.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(v9,v9),"wait"
end local nL=pW()if not nL then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local dG=cl()
if dG and rk(dG.name)then c.matchSince=nil if not e.Crates then return nil,("%s on the pad - crate opening is off"):format(dG.name),"idle"end
if z()-j.lastFail<8 then return nil,("%s on the pad - could not open it"):format(dG.name),"bad"end if not rD()then return nil,("%s rolled - waiting for it to land on the stand"):format(dG.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(dG.name),"ok"end local b2=ks()if b2 .state~="match"then
c.matchSince=nil if b2 .state=="skip"and not nL.Enabled then return nil,b2 .text.." (sold out)","idle"end return nil,b2 .text,b2 .level
end if not nL.Enabled then c.matchSince=nil return nil,"target on pad but Buy is off","wait"end local dH=z()if dH<c.noCashUntil then
local wd,Gk=cm()if wd then return nil,("cash short: have $%s, price ~$%s"):format(av(wd),av(Gk)),"bad"end return nil,(cm()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
av(bl()),math.ceil(c.noCashUntil-dH)),cm()and"bad"or"wait"end if dH-c.lastBuyAt<e.BuyGap then return nil,"cooldown after last buy","wait"end
do local we,wf=cm()if we then c.noCashUntil=dH+8 return nil,("cash short: have $%s, price %s - not buying"):format(av(we),wf==math.huge and"unreadable"or("~$"..av(wf))),"bad"
end end c.matchSince=c.matchSince or dH local wg=dH-c.matchSince if wg<e.Confirm then return nil,("confirming %s (%.2fs)"):format(b2 .shown,wg),"ok"end
return"buy",("buying %s via %s"):format(b2 .shown,b2 .src),"ok"end d.DEPTH=11 function d.pinTick()local wh=d.hold
if not wh then return end local nM=K.Character local nN=nM and nM:FindFirstChild("HumanoidRootPart")if not nN then return end
nN.CFrame=wh nN.AssemblyLinearVelocity=Vector3 .new(0,0,0)for Mw,iz in ipairs(nM:GetChildren())do if iz:IsA("BasePart")and iz.CanCollide then d.noclip[iz]=true iz.CanCollide=false end
end end d.noclip=setmetatable({},{__mode="k"})function d.pin(Gl,wi)d.hold=Gl if wi then d.surface=wi end end function d.unpin(Gm)
if not d.hold then return end d.hold=nil for wj in pairs(d.noclip)do pcall(function()if wj.Parent then wj.CanCollide=true end end)end
d.noclip=setmetatable({},{__mode="k"})local wk=aq()if wk and d.surface and not Gm then aE(wk,d.surface.Position,d.surface.Position+d.surface.LookVector)
ah(0.1)end end function d.home()local bA,wl=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder"),aq()
if not(bA and bA:IsA("BasePart")and wl)then return nil end local wm=pL()or bA.Position local iA=Vector3 .new(wm.X-bA.Position.X,0,wm.Z-bA.Position.Z)
iA=iA.Magnitude>0.1 and iA.Unit or Vector3 .new(0,0,1)local iB=bA.Position+iA*6 local wn=g1(iB.X,bA.Position.Y,iB.Z,{bA})
return CFrame.new(iB.X,(wn and wn.Y or bA.Position.Y)+de(wl),iB.Z)end function d.ground(Gn,wo,Go)local nO,nP={K.Character},nil
for Mx=1,12 do local nQ=RaycastParams.new()nQ.FilterType=Enum.RaycastFilterType.Exclude nQ.FilterDescendantsInstances=nO
local iC=ak:Raycast(Vector3 .new(Gn,wo,Go),Vector3 .new(0,-2000,0),nQ)if not iC then break end nP,wo=iC,iC.Position.Y-0.05
nO[#nO+1]=iC.Instance end return nP and nP.Position.Y end function d.parkHome()local nR=d.home()if not nR then return false end
local dI=nR.Position local Gp=d.ground(dI.X,dI.Y+300,dI.Z)or(dI.Y-3)d.pin(CFrame.new(dI.X,Gp-8,dI.Z),nR)return true
end d.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function d.ghostMode()return e.Ghost and 2 or(e.GhostHelps and 1 or 0)end
function d.setGhost(iD)e.Ghost,e.GhostHelps=iD==2,iD==1 if iD<2 then task.spawn(function()while c.busy do ah(0.1)end
if d.ghostMode()<2 and d.hold and not F.home then pcall(d.unpin)end end)end d.paintGhost()D("ghost: "..d.GHOST[iD][1]:sub(8):lower())
end function d.cycleGhost()d.setGhost((d.ghostMode()+1)%3)end function d.parkTick()if not(e.Ghost and c.running)or d.hold or c.busy then return end
local Gq=aq()if not Gq or H.seat()then return end d.parkHome()end H.n,H.fails,H.nextAt,H.msg,H.lost=0,0,0,"no campfire right now",0
function H.uid()local Gr,Gs=pcall(function()return K.UserId end)return Gr and Gs or 0 end function H.seat()local wp=ak:FindFirstChild("NightSeats")
if wp then for My,nS in ipairs(wp:GetChildren())do if nS.Name=="LogSeat"and nS:GetAttribute("Occupant")==H.uid()then return nS end
end end local wq=K.Character local wr=wq and wq:FindFirstChildOfClass("Humanoid")local nT=wr and wr.SeatPart return(nT and nT.Name=="LogSeat")and nT or nil
end function H.logs()local ws=ak:FindFirstChild("NightSeats")local nU,nV={},{}for Mz,cT in ipairs(ws and ws:GetChildren()or{})do
local nW=cT.Name=="LogSeat"and cT:FindFirstChildOfClass("ProximityPrompt")if nW then nU[#nU+1]=cT local nX=cT:GetAttribute("Occupant")
local Gt=(nX~=nil and nX~=0 and nX~="")or(cT:IsA("Seat")and cT.Occupant~=nil)if not Gt and nW.Enabled then nV[#nV+1]={st=cT,p=nW}end
end end return nU,nV end function H.due()if not(e.Campfire and c.running)or z()<H.nextAt then return false end
local Gu=ak:FindFirstChild("NightSeats")if not Gu then if H.wasOn then H.wasOn,H.fails,H.lost=false,0,0 end H.msg="no campfire now (weather events)"
return false end H.wasOn=true if H.seat()then H.sitAt=H.sitAt or z()H.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(K:GetAttribute("CampfireBoost")or"?"))
return false end if H.sitAt then H.lost,H.sitAt=H.lost+1,nil if H.lost>=4 then H.nextAt,H.msg=z()+600,"kept losing the seat - leaving the campfire for 10 min"
D(H.msg)return false end end return true end function H.sit()local Gv,fI=ak:FindFirstChild("NightSeats"),aq()
if not Gv or not fI then return end local iE,fJ=H.logs()if#iE==0 then local Gw=ak:FindFirstChild("NightCampfire")
local Gx,nY=pcall(function()return Gw:GetPivot().Position end)if not Gx then H.nextAt,H.msg=z()+10,"the campfire is not loaded yet"return end
d.unpin(true)pcall(function()K:RequestStreamAroundAsync(nY,3)end)aE(fI,nY+Vector3 .new(0,3,9),nY)ao(function()iE,fJ=H.logs()return#iE>0 end,6)
if#iE==0 then H.nextAt,H.msg=z()+15,"the campfire's logs did not load - trying again soon"return end end local wt=fI.HumanoidRootPart.Position
if#fJ==0 then H.nextAt,H.msg=z()+10,"the campfire is full - waiting for a log"return end table.sort(fJ,function(Gy,Gz)return(Gy.st.Position-wt).Magnitude<(Gz.st.Position-wt).Magnitude end)
local nZ,GA=fJ[1].st,fJ[1].p d.unpin(true)local dJ=nZ:IsA("BasePart")and nZ.CFrame or CFrame.new(nZ:GetPivot().Position)
aE(fI,dJ.Position+dJ.LookVector*2+Vector3 .new(0,2.5,0),dJ.Position)ah(0.25)local GB=eq(GA,function()return H.seat()~=nil end)
if not GB then aE(fI,dJ.Position+Vector3 .new(0,2,0),dJ.Position+dJ.LookVector)ao(function()return H.seat()~=nil end,1.5)
end if H.seat()then H.n,H.fails,H.sitAt=H.n+1,0,z()D(("SAT at the campfire (+%s%% cash)"):format(tostring(K:GetAttribute("CampfireBoost")or"?")))
else H.fails=H.fails+1 H.nextAt=z()+(H.fails>=3 and 60 or 5)H.msg="could not sit at the campfire"..(H.fails>=3 and" - trying again in a minute"or"")
if H.fails<=3 then D(H.msg)end end end J.msg,J.nextAt,J.at,J.pulls,J.claims,J.pullLeft,J.collectLeft,J.events="",0,0,0,0,0,0,{}
function J.refresh()J.at=z()local n0=ag:FindFirstChild("Remotes")if not n0 then return end local fK,n1,dK=0,0,{}
local wu,dL=pcall(function()return n0 .ClanRequest:InvokeServer("state")end)if wu and type(dL)=="table"and type(dL.data)=="table"then dL=dL.data end
local wv=wu and type(dL)=="table"and dL.tasks for MA,b3 in ipairs(wv and wv.list or{})do if not b3 .done and b3 .kind=="pull"then fK=math.max(fK,(b3 .goal or 0)-(b3 .progress or 0))end
if not b3 .done then dK[#dK+1]=("%s %d/%d"):format(tostring(b3 .text),b3 .progress or 0,b3 .goal or 0)end end
J.events={}for MB,dM in ipairs(n0:GetChildren())do if dM:IsA("RemoteFunction")and dM.Name:match("^%u%a+Action$")and dM.Name~="CrateAction"and dM.Name~="AutoRollAction"then
local GC,fL=pcall(function()return dM:InvokeServer("state")end)if GC and type(fL)=="table"and fL.live==true and type(fL.quests)=="table"then
J.events[#J.events+1]={r=dM,st=fL}for MC,aU in ipairs(fL.quests)do if not aU.done and aU.kind=="pull"then fK=math.max(fK,(aU.goal or 0)-(aU.progress or 0))end
if not aU.done and aU.kind=="collect"then n1=math.max(n1,(aU.goal or 0)-(aU.progress or 0))end if not aU.done then dK[#dK+1]=("%s %d/%d"):format(tostring(aU.text),aU.progress or 0,aU.goal or 0)end
end end end end J.pullLeft,J.collectLeft=fK,n1 J.msg=#dK>0 and("open: "..table.concat(dK,", "))or"all quests done for today"
end function J.claim()for MD,fM in ipairs(J.events)do local ww=fM.r.Name:gsub("Action$","")for ME,dN in ipairs(fM.st.quests)do
if dN.done and not dN.claimed then local GD,wx=pcall(function()return fM.r:InvokeServer("claimQuest",dN.id)end)
if GD and not(type(wx)=="table"and wx.ok==false)then J.claims=J.claims+1 D(("CLAIMED %s quest: %s (+%s)"):format(ww,tostring(dN.text),tostring(dN.points or dN.treats or"?")))
end ah(0.4)end end if fM.st.bonusReady==true then local GE=pcall(function()return fM.r:InvokeServer("claimBonus")end)
if GE then D(("CLAIMED %s daily quest bonus"):format(ww))end ah(0.4)end end end function J.tick()if not(e.Quests and c.running)then
if J.arPaused then J.resume("quests switched off")end return end if z()-J.at<(J.pullLeft>0 and 20 or 90)then return end
J.refresh()pcall(J.claim)if J.pullLeft<=0 and J.arPaused then J.resume("lever quests done")end end function J.pullDue()
return e.Quests and c.running and J.pullLeft>0 and z()>=J.nextAt and not E.busy end function J.lever()local wy=c.plot and c.plot:FindFirstChild("Lever")
local n2=wy and wy:FindFirstChild("Wheel")return n2 and n2:FindFirstChildWhichIsA("ProximityPrompt"),n2 end function J.resume(GF)
J.arPaused=false if J.arWas then J.arWas=false e.AutoRoll=true task.spawn(E.apply,GF)end end function J.pull()
local fN,n3=J.lever()if not fN or not n3 or not n3:IsA("BasePart")then J.nextAt,J.msg=z()+300,"your lever was not found"return end
if not J.arPaused then J.arPaused=true J.arWas=e.AutoRoll if e.AutoRoll then e.AutoRoll=false E.apply("pulling the lever for a quest",true)
if E.isOn()then J.nextAt=z()+30 return end end D(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(J.pullLeft))
end if not fN.Enabled then J.nextAt=z()+1 return end cr(n3,fN)J.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,fN))then q7(fN)end
J.pulls=J.pulls+1 J.pullLeft=J.pullLeft-1 ah(0.6)if J.asked then J.nextAt=z()+600 D(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(J.asked)))
J.resume("a butter the game wants kept is on the pad")return end J.nextAt=z()+2.5 if J.pullLeft<=0 then J.at=0 end
end F.skip,F.skipN,F.n,F.calls,F.fails,F.nextAt,F.msg,F.tries={},0,0,0,0,0,"off",{}function F.can(b4,GG)local n4=b4:GetAttribute("PourOwner")
if type(n4)~="number"or n4==o.uid or not b4:GetAttribute("HasSquishy")then return false end if b4:GetAttribute("PourLong")~=true or b4:GetAttribute("PourFull")==true then return false end
local n5=b4:GetAttribute("PourId")if n5==nil or F.skip[n5]then return false end local wz,n6,GH=b4:GetAttribute("Helpers"),0,tostring(o.uid)
if type(wz)=="string"then for GI in wz:gmatch("[^,%s]+")do n6=n6+1 if GI==GH then return false end end end if n6>=6 then return false end
local iF=A.left(b4)if not iF then local wA=tonumber(b4:GetAttribute("PourEnd"))iF=wA and(wA-GG)end if not iF or iF<=75 then return false end
local n7=game:GetService("Players"):GetPlayerByUserId(n4)if not n7 or n7:GetAttribute("WaxHelpOff")==true then return false end
return true,n7,n5 end function F.list()local n8,GJ={},o.srv()local wB=ak:FindFirstChild("Plots")for MF,wC in ipairs(wB and wB:GetChildren()or{})do
local wD=wC~=c.plot and wC:FindFirstChild("WaxStations")for MG,n9 in ipairs(wD and wD:GetChildren()or{})do local GK,GL,GM=F.can(n9,GJ)
local n_=GK and n9:FindFirstChild("SquishyPlaceHolder")if n_ and n_:IsA("BasePart")then n8[#n8+1]={st=n9,p=GL,id=GM,part=n_}end
end end return n8 end function F.due()local wE=(e.MemLimit or 0)>0 and math.floor(e.MemLimit*0.72)or 900 if e.Help and c.running and z()>=F.nextAt and(d.mem or 0)>wE then
F.nextAt,F.msg=z()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(d.mem,wE)return false
end return e.Help and c.running and z()>=F.nextAt end function F.skipIt(wF,wG)F.skip[wF],F.skipN=wG,F.skipN+1
if F.skipN>600 then F.skip,F.skipN,F.tries={[wF]=wG},1,{}end end function F.goHome()local iG,b5=aq(),F.home F.home=nil
if not(iG and b5)then return end if e.Ghost and not H.seat()then d.unpin(true)if not d.parkHome()then pcall(aE,iG,b5 .Position,b5 .Position+b5 .LookVector)end
elseif d.hold or(iG.HumanoidRootPart.Position-b5 .Position).Magnitude>20 then d.unpin(true)pcall(aE,iG,b5 .Position,b5 .Position+b5 .LookVector)
end end function F.step()local oa,fO=F.list(),aq()if#oa==0 or not fO then F.nextAt=z()+15 F.msg=("helped %d waxes here%s | none to help right now"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")
F.goHome()return end local wH=fO.HumanoidRootPart local wI=wH.Position table.sort(oa,function(GN,GO)return(GN.part.Position-wI).Magnitude<(GO.part.Position-wI).Magnitude end)
local a4=oa[1]F.home=F.home or(d.hold and d.surface)or wH.CFrame local b6=a4 .part local fP=(b6 .Position+a4 .st:GetPivot().Position)/2
local iH=F.tries[a4 .id]or 0 if(e.Ghost or e.GhostHelps)and iH==0 and not H.seat()then d.pin(b6 .CFrame,F.home)
else d.unpin(true)local ob=iH==0 and g1(fP.X,b6 .Position.Y,fP.Z,{b6})if ob and math.abs(ob.Y-b6 .Position.Y)<8 then
aE(fO,Vector3 .new(fP.X,ob.Y+de(fO),fP.Z),b6 .Position)else aE(fO,b6 .Position+Vector3 .new(0,b6 .Size.Y/2+3,0),fP)
end end ah(0.3)local fQ=ag:FindFirstChild("Remotes")fQ=fQ and fQ:FindFirstChild("ClanRequest")if not fQ then F.nextAt,F.msg=z()+60,"the game's help remote is missing"return end
local iI,bB=pcall(function()return fQ:InvokeServer("help",a4 .st:GetAttribute("PourOwner"),tonumber(a4 .st.Name))end)
if iI and type(bB)=="table"and bB.ok then F.n,F.fails=F.n+1,0 F.skipIt(a4 .id,"helped")D(("HELPED %s's wax (station %s)"):format(a4 .p.DisplayName,a4 .st.Name))
F.msg=("helped %d waxes here%s"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")elseif iI and type(bB)=="table"and tostring(bB.reason or""):lower():find("walk up",1,true)and iH<2 then
F.tries[a4 .id]=iH+1 F.nextAt=z()+0.3 elseif iI and type(bB)=="table"and tostring(bB.reason or""):lower():find("moment",1,true)then
F.waits=(F.waits or 0)+1 F.nextAt=z()+1.6 else local wJ=(iI and type(bB)=="table"and tostring(bB.reason or"refused"))or("error: "..tostring(bB))
F.skipIt(a4 .id,wJ)F.fails=F.fails+1 if F.fails<=3 then D(("help refused for %s's wax: %s"):format(a4 .p.DisplayName,wJ))end
if F.fails>=5 then F.fails,F.nextAt,F.msg=0,z()+60,"the server keeps refusing helps - trying again in a minute"
F.goHome()end end F.nextAt=math.max(F.nextAt,z()+1.2)end function F.onCall(bC)if not e.HelpGuild or type(bC)~="table"or bC.p~="help"or bC.mine or bC.u==o.uid or not bC.u then return end
task.delay(1+math.random()*2,function()if not(c.alive and e.HelpGuild)then return end local fR=ag:FindFirstChild("Remotes")
fR=fR and fR:FindFirstChild("ClanRequest")if not fR then return end local wK,fS=pcall(function()return fR:InvokeServer("callHelp",bC.u)end)
local wL=tostring(bC.n or bC.un or bC.u)if wK and type(fS)=="table"and fS.ok then F.calls=F.calls+1 D(("HELPED guildmate %s's wax from here (their call)"):format(wL))
else D(("guild call from %s: %s"):format(wL,(wK and type(fS)=="table"and tostring(fS.reason or"refused"))or tostring(fS)))
end end)end local function au(GP,wM,...)if c.busy then return end c.busy,c.busyText=true,GP if d.hold and wM~=F.step then pcall(d.unpin)end
local GQ,wN=pcall(wM,...)c.busy,c.busyText=false,""if not GQ and wN~=jE then D("ERR "..tostring(wN))end end local function GR()
if e.Campfire and H.seat()then if j.at and H.tickAt then j.at=j.at+(z()-H.tickAt)end H.tickAt=z()H.due()c.reason,c.level=H.msg,"ok"
return end H.tickAt=nil local aV,GS,GT=v8()c.reason,c.level=GS,GT if aV=="place"then au("waxing...",A.place)elseif aV=="crate"then au("opening crate...",eB,true)
elseif aV=="cratesmart"then au("opening crate...",j.smart)elseif aV=="cratewin"then au("opening the crate window...",kN)
elseif aV=="nocrate"then au("discarding crate...",eB,false)elseif aV=="cratedrop"then au("discarding a crate that would not open...",j.drop)
elseif aV=="sell"then au("selling...",vx)elseif aV=="buy"then au("buying...",q_,false)elseif not aV and not c.matchSince and P.due()then
au("grabbing a butter from the admin shower...",P.grab)elseif not aV and not c.matchSince and H.due()then au("sitting at the campfire...",H.sit)
elseif not aV and not c.matchSince and J.pullDue()and not ad()and not(cl()and aP(cl().name))then au("pulling the lever for a quest...",J.pull)
elseif e.Collect and not c.matchSince and z()-c.lastCollect>=(J.collectLeft>0 and e.Quests and math.min(e.Every,15)or e.Every)then
au("collecting money...",FP)elseif not aV and not c.matchSince and F.due()then au("helping a wax...",F.step)elseif F.home and not e.Help then
au("coming back...",F.goHome)elseif not c.busy then d.parkTick()end end function fG(iJ,GU)if iJ==c.running then return end
c.running=iJ if not GU then e.AutoStart=iJ end if iJ then c.capHit,c.placeFails,c.cashFails,c.sellFails,c.crateFails=false,0,0,0,0
j.lastFail,j.summonFails,j.ignoreUntil=0,0,0 c.noCashUntil,c.matchSince=0,nil c.lastCollect=z()c.plot=bH()or c.plot
D("START")else c.reason="stopped"D("STOP")end end do local be=eg(ar.auto)if be==nil then be=eg(ar.autoOld)end
if type(be)=="string"then be=be:gsub("%s+$","")if be~=""then c.autoload=be local GV=kl(be)D(GV and("loaded config "..be)or("config "..be.." could not be loaded"))
end end end local l={bg=Color3 .fromRGB(12,13,18),panel=Color3 .fromRGB(19,21,28),panel2=Color3 .fromRGB(36,39,51),
raise=Color3 .fromRGB(26,29,38),lit=Color3 .fromRGB(42,36,24),line=Color3 .fromRGB(44,48,62),text=Color3 .fromRGB(240,242,248),dim=Color3 .fromRGB(140,147,166),faint=Color3 .fromRGB(86,92,110),
accent=Color3 .fromRGB(255,193,77),accent2=Color3 .fromRGB(255,128,60),ink=Color3 .fromRGB(30,21,6),good=Color3 .fromRGB(56,214,136),warn=Color3 .fromRGB(255,178,74),bad=Color3 .fromRGB(255,94,110),
info=Color3 .fromRGB(112,152,255),white=Color3 .fromRGB(255,255,255),}local GW={ok=l.good,wait=l.warn,warn=l.warn,bad=l.bad,idle=l.dim}
local oc={Common=Color3 .fromRGB(176,182,194),Rare=Color3 .fromRGB(86,156,255),Epic=Color3 .fromRGB(182,104,255),
Legendary=Color3 .fromRGB(255,200,64),Mythic=Color3 .fromRGB(255,84,150),Celestial=Color3 .fromRGB(128,158,255),
Divine=Color3 .fromRGB(255,140,64),Dream=Color3 .fromRGB(232,208,128),["Sugar Rush"]=Color3 .fromRGB(255,118,216),
Picnic=Color3 .fromRGB(255,108,96),Dotonbori=Color3 .fromRGB(80,226,255),Limited=Color3 .fromRGB(255,84,96),}
local af={x=Enum.Font.GothamBlack,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
pcall(function()local wO,wP,wQ,wR=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if wO and wP and wQ and wR then af.x,af.b,af.m,af.r=wO,wP,wQ,wR end end)pcall(function()local wS=Enum.Font.RobotoMono if wS then af.mono=wS end end)
local function L(GX,GY,GZ)local G0,od=pcall(Instance.new,GX)if not G0 then c.uiErrs=c.uiErrs+1 return nil end
for G1,G2 in pairs(GY)do if not pcall(function()od[G1]=G2 end)then c.uiErrs=c.uiErrs+1 end end od.Parent=GZ return od
end local function aa(G3,G4)L("UICorner",{CornerRadius=UDim.new(0,G4 or 8)},G3)end local a={shown=setmetatable({},{__mode="k"}),lit=setmetatable({},{__mode="k"}),
sw=setmetatable({},{__mode="k"}),ord=setmetatable({},{__mode="k"}),tabsAll={}}function a.put(iK,oe)if iK and a.shown[iK]~=oe then a.shown[iK]=oe iK.Text=oe end
end function a.stroke(G5,G6,G7)return L("UIStroke",{Color=G6 or l.line,Thickness=1,Transparency=G7 or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},G5)
end function a.grad(G8,G9,G_,Ha)local Hb,wT=pcall(function()return ColorSequence.new(G9,G_)end)if Hb and wT then return L("UIGradient",{Color=wT,Rotation=Ha or 0},G8)end
end function a.pad(Hc,wU,wV,Hd,He)L("UIPadding",{PaddingLeft=UDim.new(0,wU or 0),PaddingTop=UDim.new(0,wV or 0),
PaddingRight=UDim.new(0,Hd or wU or 0),PaddingBottom=UDim.new(0,He or wV or 0)},Hc)end function a.list(Hf,Hg,Hh)
return L("UIListLayout",{Padding=UDim.new(0,Hg or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Hh and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical},Hf)
end function a.ink(of)local Hi,Hj=pcall(function()return 0.299*of.R+0.587*of.G+0.114*of.B end)return(Hi and Hj>0.55)and l.ink or l.text
end function a.nextIn(wW)local wX=(a.ord[wW]or 0)+1 a.ord[wW]=wX return wX end local og=K:FindFirstChildOfClass("PlayerGui")or K:WaitForChild("PlayerGui")
local wY=og:FindFirstChild("SABFarmGui")if wY then wY:Destroy()end local oh=L("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},og)local V={w=340,h=300,head=38,status=30,rail=44}pcall(function()
local iL=ak.CurrentCamera.ViewportSize if iL.X>100 and iL.Y>100 then V.w=math.clamp(math.floor(iL.X*0.48),320,400)
V.h=math.clamp(math.floor(iL.Y*0.86),250,360)end end)a.root=L("Frame",{Name="Root",Size=UDim2 .new(0,V.w,0,V.h),
Position=UDim2 .new(0,c.winPos and c.winPos[1]or 10,0,c.winPos and c.winPos[2]or 44),BackgroundColor3=l.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true},oh)
aa(a.root,14)a.stroke(a.root,l.line,0)a.grad(a.root,l.white,Color3 .fromRGB(205,208,222),90)local wZ=UDim2 .new(1,0,1,0)
local function MH(w0,w1)return UDim2 .new(w0,0,0,0),UDim2 .new(w1,(w0+w1>0.99)and 0 or-4,1,0)end local function aj(Hk,Hl,fT,Hm,Hn,Ho)
local oi=L("TextButton",{Text=Hl,Position=Hn,Size=Ho,BackgroundColor3=fT,BorderSizePixel=0,Font=af.b,TextSize=Hm,TextColor3=a.ink(fT),AutoButtonColor=true},Hk)
aa(oi,8)if fT==l.panel2 or fT==l.raise or fT==l.panel then a.stroke(oi,l.line,0.4)end return oi end local function iM(Hp,Hq,Hr,Hs,Ht)
local iN=L("TextBox",{Text=Hq,PlaceholderText=Hr,Position=Hs,Size=Ht,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.m,TextSize=12,TextColor3=l.text,PlaceholderColor3=l.faint,
ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},Hp)aa(iN,8)a.stroke(iN,l.line,0)a.pad(iN,9,0,6,0)
return iN end local iO=ak.CurrentCamera local function Hu()local Hv,iP=pcall(function()return iO and iO.ViewportSize end)
if Hv and iP and iP.X>50 and iP.Y>50 then return iP end end local function b7(fU)local oj=Hu()if not(oj and fU and fU.Parent)then return end
local Hw=pcall(function()local iQ,w2=fU.AbsolutePosition,fU.AbsoluteSize local ol=70 local w3=math.clamp(iQ.X,ol-w2 .X,oj.X-ol)
local w4=math.clamp(iQ.Y,0,oj.Y-math.min(w2 .Y,ol))if math.abs(w3-iQ.X)>0.5 or math.abs(w4-iQ.Y)>0.5 then fU.Position=UDim2 .new(0,math.floor(w3),0,math.floor(w4))
end end)return Hw end local function iR(Hx)local Hy,om=pcall(function()return Hx.AbsolutePosition end)if Hy and om then return{math.floor(om.X),math.floor(om.Y)}end
end local dO={}c.dragMoved={}local function w5(fV,w6,oo)W(fV.InputBegan:Connect(function(dP)if dP.UserInputType~=Enum.UserInputType.MouseButton1 and dP.UserInputType~=Enum.UserInputType.Touch then return end
local op={start=dP.Position,from=w6 .Position,moved=0,target=w6,input=dP,onDrop=oo}dO[fV],c.dragMoved[fV]=op,0
local oq oq=dP.Changed:Connect(function()if dP.UserInputState==Enum.UserInputState.End and dO[fV]==op then dO[fV]=nil
if oq then oq:Disconnect()end if oo then oo(op.moved)end end end)end))end W(pv.InputChanged:Connect(function(iS)
if iS.UserInputType~=Enum.UserInputType.MouseMovement and iS.UserInputType~=Enum.UserInputType.Touch then return end
for Hz,bf in pairs(dO)do local ot=bf.target if ot and ot.Parent then local w7,w8=iS.Position.X-bf.start.X,iS.Position.Y-bf.start.Y
bf.moved=math.max(bf.moved,math.abs(w7)+math.abs(w8))c.dragMoved[Hz]=bf.moved ot.Position=UDim2 .new(bf.from.X.Scale,bf.from.X.Offset+w7,bf.from.Y.Scale,bf.from.Y.Offset+w8)
end end end))W(pv.InputEnded:Connect(function(iT)if iT.UserInputType~=Enum.UserInputType.MouseButton1 and iT.UserInputType~=Enum.UserInputType.Touch then return end
for HA,iU in pairs(dO)do if iU.input==iT or iT.UserInputType==Enum.UserInputType.MouseButton1 then dO[HA]=nil
if iU.onDrop then iU.onDrop(iU.moved)end end end end))local function Q(HB,HC,HD,HE,HF,HG,HH)return L("TextLabel",{Text=HC,Position=HG or UDim2 .new(0,0,0,0),Size=HH or wZ,BackgroundTransparency=1,
Font=HF and af.b or af.m,TextSize=HD,TextColor3=HE,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true},HB)
end function a.row(w9,HI)return L("Frame",{Size=UDim2 .new(1,0,0,HI),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=a.nextIn(w9)},w9)end function a.card(w_,xa,xb)local dQ=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(w_)},w_)aa(dQ,11)a.stroke(dQ,l.line,0.25)a.list(dQ,5)a.pad(dQ,8,8,8,9)
if xa then local ou=a.row(dQ,14)L("Frame",{Size=UDim2 .new(0,3,0,10),Position=UDim2 .new(0,0,0.5,-5),BackgroundColor3=l.accent,
BorderSizePixel=0},ou)Q(ou,xa:upper(),9,l.dim,true,UDim2 .new(0,8,0,0),UDim2 .new(1,-8,1,0))if xb then local HJ=Q(ou,xb,9,l.faint,false,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0))
HJ.TextXAlignment=Enum.TextXAlignment.Right end end return dQ end function a.heading(HK,HL,ov)local ow=a.row(HK,ov and 34 or 22)
Q(ow,HL,16,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,20)).Font=af.x if ov then Q(ow,ov,10,l.dim,false,UDim2 .new(0,2,0,19),UDim2 .new(1,-4,0,14)).TextTruncate=Enum.TextTruncate.AtEnd end
return ow end a.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function a.skin(ox)local aN=a.sw[ox]if not aN then return end
local dR=tostring(ox.Text or""):match(":%s*(.-)%s*$")or""local b8=dR~=""and not a.OFF[dR]local oy=not aN.chips and(dR=="ON"or dR=="OFF")
aN.pill.Visible,aN.chip.Visible=oy,not oy if oy then aN.pill.BackgroundColor3=b8 and l.accent or l.panel2 aN.knob.Position=b8 and UDim2 .new(1,-16,0.5,-7)or UDim2 .new(0,2,0.5,-7)
aN.knob.BackgroundColor3=b8 and l.white or l.dim else aN.chip.Text=dR~=""and dR or"-"aN.chip.BackgroundColor3=b8 and l.accent or l.panel2
aN.chip.TextColor3=b8 and l.ink or l.dim end ox.BackgroundColor3=b8 and l.lit or l.raise if aN.edge then aN.edge.Color=b8 and l.accent or l.line aN.edge.Transparency=b8 and 0.55 or 0.45 end
end function a.switch(xc,HM,HN,fW)local a5=L("TextButton",{Name="Switch",Text=HM,TextTransparency=1,TextSize=8,Font=af.b,
Size=UDim2 .new(1,0,0,fW and 36 or 28),BackgroundColor3=l.raise,BorderSizePixel=0,AutoButtonColor=true,LayoutOrder=a.nextIn(xc)},xc)
aa(a5,9)local ay={edge=a.stroke(a5,l.line,0.45)}ay.title=Q(a5,HN,11,l.text,true,UDim2 .new(0,10,0,fW and 4 or 0),UDim2 .new(1,-100,0,fW and 15 or 28))
ay.title.TextWrapped,ay.title.TextTruncate=false,Enum.TextTruncate.AtEnd if fW then ay.sub=Q(a5,fW,9,l.dim,false,UDim2 .new(0,10,0,19),UDim2 .new(1,-100,0,13))
ay.sub.TextWrapped,ay.sub.TextTruncate=false,Enum.TextTruncate.AtEnd end ay.pill=L("Frame",{Size=UDim2 .new(0,34,0,18),Position=UDim2 .new(1,-42,0.5,-9),BackgroundColor3=l.panel2,
BorderSizePixel=0},a5)aa(ay.pill,9)ay.knob=L("Frame",{Size=UDim2 .new(0,14,0,14),Position=UDim2 .new(0,2,0.5,-7),BackgroundColor3=l.dim,
BorderSizePixel=0},ay.pill)aa(ay.knob,7)ay.chip=L("TextLabel",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-8,0.5,0),Size=UDim2 .new(0,0,0,18),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=l.panel2,BorderSizePixel=0,Font=af.b,TextSize=9,TextColor3=l.dim,Text=""},a5)
aa(ay.chip,9)a.pad(ay.chip,10,0,10,0)L("UISizeConstraint",{MinSize=Vector2 .new(42,18),MaxSize=Vector2 .new(130,18)},ay.chip)
ay.chip.TextTruncate=Enum.TextTruncate.AtEnd a.sw[a5]=ay W(a5:GetPropertyChangedSignal("Text"):Connect(function()a.skin(a5)end))
a.skin(a5)return a5 end function a.chips(oz)if a.sw[oz]then a.sw[oz].chips=true a.skin(oz)end end function a.line(HO,HP)
local xd=a.row(HO,15)local xe=L("Frame",{Size=UDim2 .new(0,6,0,6),Position=UDim2 .new(0,1,0.5,-3),BackgroundColor3=HP or l.dim,
BorderSizePixel=0},xd)aa(xe,3)local oA=Q(xd,"",10,l.dim,false,UDim2 .new(0,12,0,0),UDim2 .new(1,-12,1,0))oA.TextWrapped,oA.TextTruncate=false,Enum.TextTruncate.AtEnd
return oA,xe end function a.grow(xf,HQ,HR)local iV=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=af.m,TextSize=HQ or 10,TextColor3=HR or l.dim,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",Visible=false,LayoutOrder=a.nextIn(xf)},xf)
W(iV:GetPropertyChangedSignal("Text"):Connect(function()iV.Visible=iV.Text~=""end))return iV end function a.note(HT,HU)
local xg=a.grow(HT,9,l.dim)xg.Text=HU return xg end function a.actions(HV,xh)local HW=a.row(HV,28)local xi,oB={},#xh
for fX,xj in ipairs(xh)do xi[fX]=aj(HW,xj[1],xj[2]or l.panel2,10,UDim2 .new((fX-1)/oB,fX>1 and 3 or 0,0,0),UDim2 .new(1/oB,(fX>1 and-3 or 0)+(fX<oB and-3 or 0),1,0))
end return table.unpack(xi)end local function O(cU,iW,HY,HZ)a.put(cU,iW and HY or HZ)if not a.sw[cU]and a.lit[cU]~=iW then
a.lit[cU]=iW cU.BackgroundColor3=iW and l.accent or l.panel2 cU.TextColor3=a.ink(cU.BackgroundColor3)end end a.title=L("Frame",{Size=UDim2 .new(1,0,0,V.head),BackgroundColor3=l.panel,BorderSizePixel=0,Active=true},a.root)
aa(a.title,14)L("Frame",{Size=UDim2 .new(1,0,0,14),Position=UDim2 .new(0,0,1,-14),BackgroundColor3=l.panel,BorderSizePixel=0},a.title)
L("Frame",{Size=UDim2 .new(1,0,0,1),Position=UDim2 .new(0,0,1,-1),BackgroundColor3=l.line,BorderSizePixel=0,ZIndex=2},a.title)
do local oC=L("Frame",{Size=UDim2 .new(0,26,0,26),Position=UDim2 .new(0,9,0.5,-13),BackgroundColor3=l.white,BorderSizePixel=0},a.title)
aa(oC,8)a.grad(oC,l.accent,l.accent2,45)local xk=Q(oC,"C",16,l.ink,true)xk.Font,xk.TextXAlignment=af.x,Enum.TextXAlignment.Center
local H0=Q(a.title,"CHURN",15,l.text,true,UDim2 .new(0,42,0,4),UDim2 .new(0,120,0,18))H0 .Font=af.x Q(a.title,"butter farm  "..ce,9,l.dim,false,UDim2 .new(0,42,0,21),UDim2 .new(0,120,0,12))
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
BorderSizePixel=0},a.root)do local H1=a.list(a.tabs,3)pcall(function()H1 .HorizontalAlignment=Enum.HorizontalAlignment.Center end)
a.pad(a.tabs,5,6,6,6)end a.railH=math.clamp(math.floor((V.h-V.head-12)/10)-3,20,34)local function bh(H2,H3,H4)
local iX=L("TextButton",{Text=H2,Font=af.b,TextSize=15,TextColor3=l.text,TextTransparency=0.45,Size=UDim2 .new(1,0,0,a.railH),BackgroundColor3=l.raise,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,LayoutOrder=#a.tabsAll+1},a.tabs)aa(iX,9)local xl=L("Frame",{Size=UDim2 .new(0,3,0.56,0),Position=UDim2 .new(0,-5,0.22,0),BackgroundColor3=l.accent,
BorderSizePixel=0,Visible=false},iX)aa(xl,2)a.tabsAll[#a.tabsAll+1]={b=iX,bar=xl,name=H3,sub=H4}return iX end
a.tabFarm=bh("🏠","Home","what the farm is doing")a.tabRun=bh("🌾","Farm","the buy - wax - collect loop")a.tabBut=bh("🧈","Butters","what gets bought and waxed")
a.tabCrt=bh("📦","Crates","which crates get opened")a.tabPet=bh("🐾","Pets","adopt, wish, fuse")a.tabTeam=bh("👥","Teams","the right pets at the right moment")
a.tabSrv=bh("🤝","Server","helping, campfire, ghost")a.tabAdm=bh("⚡","Admin","admin abuse and its boosts")a.tabSet=bh("⚙","Settings","configs, startup, performance")
a.tabAlt=bh("🔗","Alts","several accounts working together")local function bi()local oD=L("ScrollingFrame",{Position=UDim2 .new(0,V.rail,0,V.head+V.status+10),
Size=UDim2 .new(1,-V.rail,1,-(V.head+V.status+10)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=l.accent,ScrollBarImageTransparency=0.35,
CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},a.root)
a.list(oD,8)a.pad(oD,8,2,10,12)return oD end a.farm,a.run,a.but,a.crt,a.pet,a.team,a.srv,a.adm,a.set=bi(),bi(),bi(),bi(),bi(),bi(),bi(),bi(),bi()
a.farm.Visible=true a.alt=bi()do local fY=a.farm local xm=a.row(fY,34)a.startB=aj(xm,"START",l.good,14,UDim2 .new(0,0,0,0),UDim2 .new(0.7,-3,1,0))
a.startB.Font=af.x a.grad(a.startB,l.white,Color3 .fromRGB(215,215,215),90)a.killB=aj(xm,"KILL",l.raise,12,UDim2 .new(0.7,3,0,0),UDim2 .new(0.3,-3,1,0))
a.killB.TextColor3=l.bad a.stroke(a.killB,l.bad,0.5)local H5=a.row(fY,44)local function fZ(xn,H6,xo)local iY=L("Frame",{Position=UDim2 .new((xn-1)/xo,xn>1 and 2 or 0,0,0),Size=UDim2 .new(1/xo,-4,1,0),
BackgroundColor3=l.panel,BorderSizePixel=0},H5)aa(iY,9)a.stroke(iY,l.line,0.3)local iZ=Q(iY,"0",14,l.text,true,UDim2 .new(0,0,0,5),UDim2 .new(1,0,0,18))
iZ.Font,iZ.TextXAlignment,iZ.TextWrapped=af.x,Enum.TextXAlignment.Center,false local H7=Q(iY,H6,8,l.dim,true,UDim2 .new(0,0,0,25),UDim2 .new(1,0,0,12))
H7 .TextXAlignment=Enum.TextXAlignment.Center return iZ end a.sBought,a.sPlaced,a.sSold,a.sColl,a.sFree=fZ(1,"BOUGHT",5),fZ(2,"WAXED",5),fZ(3,"SOLD",5),fZ(4,"MONEY",5),fZ(5,"FREE",5)
local xp=a.card(fY,"Right now")a.info=Q(a.row(xp,40),"",10,l.text,false)a.info.TextYAlignment=Enum.TextYAlignment.Top
a.tgt=Q(a.row(xp,14),"",10,l.good,true)a.tgt.TextWrapped,a.tgt.TextTruncate=false,Enum.TextTruncate.AtEnd local f0=a.card(fY,"Systems")
a.helpL=a.line(f0,l.info)a.campL=a.line(f0,l.accent2)a.questL=a.line(f0,l.good)a.arL=a.line(f0,l.accent)a.ixL=a.line(f0,oc.Dotonbori)
local xq=a.card(fY,"Activity")a.log=L("TextLabel",{Size=UDim2 .new(1,0,0,86),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",LayoutOrder=a.nextIn(xq)},xq)
aa(a.log,7)a.pad(a.log,7,5,7,5)end local function MI(H8,H9)return a.row(H9 or a.farm,H8)end local an do local oE=a.run
a.heading(oE,"Farm","buy what rolls, wax it, collect the cash")local f1=a.card(oE,"Loop")a.colT=a.switch(f1,"COLLECT: ON","Collect cash","step on the collector by itself")
an=a.row(f1,26)Q(an,"collect every",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.45,-10,1,0))a.secB=iM(an,tostring(e.Every),"60",UDim2 .new(0.45,0,0,0),UDim2 .new(0.25,-4,1,0))
Q(an,"s",10,l.dim,false,UDim2 .new(0.7,-2,0,0),UDim2 .new(0,10,1,0))a.secSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
a.sellT=a.switch(f1,"SELL THEM: ON","Sell junk","anything not ticked is sold, never waxed")a.arT=a.switch(f1,"AUTO ROLL: OFF","Auto Roll","keep the game's Auto Roll pass running")
a.questT=a.switch(f1,"QUESTS: OFF","Event quests","claim them, pull or collect when asked")local oF=a.card(oE,"By hand")
a.buyB,a.plB=a.actions(oF,{{"BUY THE PAD",l.warn},{"WAX WHAT I HOLD",l.good}})a.sellB,a.crateB=a.actions(oF,{{"SELL WHAT I HOLD",l.panel2},{"OPEN CRATE NOW",l.panel2}})
an=a.row(oF,28)a.padB=aj(an,"SET PAD (stand on it)",l.panel2,10,UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))a.padL=Q(an,"",10,l.dim,false,UDim2 .new(0.5,10,0,0),UDim2 .new(0.5,-10,1,0))
end do local i0=a.but a.heading(i0,"Butters","what gets bought and waxed")local xr=a.card(i0,"Strategy")a.ixT=a.switch(xr,"AUTO INDEX: OFF","Auto Index","wax each butter missing from your Index")
a.bestT=a.switch(xr,"BEST BUTTER: OFF","Best butter","TOP 1-3 of the game, or UPGRADES")a.butList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i0)},i0)a.list(a.butList,5)end do local i1=a.crt a.heading(i1,"Crates","only ticked crates are opened")
local xs=a.card(i1,"Opening")a.crateT=a.switch(xs,"OPEN CRATES: ON","Open ticked crates","the rest are left for the game")
a.bcT=a.switch(xs,"BEST CRATE: OFF","Best crate too","the game's dearest one, new ones too")a.crtList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i1)},i1)a.list(a.crtList,5)end do local f2=a.pet a.heading(f2,"Pets","adopt, wish, fuse Bigs and Huges")
local f3=a.card(f2,"Automatic")a.pbT=a.switch(f3,"AUTO ADOPT: OFF","Auto adopt","pets marked BUY, from the pen")
a.pwT=a.switch(f3,"AUTO WISH: OFF","Auto wish","WISH pets, stacked to x5")a.pfT=a.switch(f3,"AUTO FUSE: OFF","Auto fuse","Bigs and Huges, never weakening a team")
a.pInfo=a.grow(f3,10,l.dim)a.note(f3,"BUY adopt it  -  ANY / BIG only its Big  -  WISH keep a wish going  -  AUTO fuse it as the plan says  /  KEEP never fuse it")
local xt=a.card(f2,"The plan","best teams with every pet")a.planInfo=a.grow(xt,10,l.text)a.note(xt,"Copies are bought and wished for until you have what these teams need. A fuse only happens when every team is at least as good after it, so nothing gets weaker on the way.")
a.petList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=a.nextIn(f2)},f2)
a.list(a.petList,4)end do a.heading(a.team,"Teams","the right pets at the right moment")a.teamList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(a.team)},a.team)a.list(a.teamList,8)end do local i2=a.srv a.heading(i2,"Server","other players, the campfire, staying hidden")
local oG=a.card(i2,"Helping")a.helpT=a.switch(oG,"HELP WAXES: OFF","Help waxes","other players' waxes in this server")
a.helpGT=a.switch(oG,"GUILD CALLS: OFF","Guild calls","answer guildmates' \"need help\" calls")a.srvHelp=a.line(oG,l.info)
local xu=a.card(i2,"Campfire")a.campT=a.switch(xu,"CAMPFIRE: OFF","Sit at the campfire","+50% cash for each camper")
a.srvCamp=a.line(xu,l.accent2)local oH=a.card(i2,"Ghost")a.ghostT=a.switch(oH,"GHOST: OFF","Ghost mode","HELP: hidden helps  FULL: underground")
a.srvGhost=a.line(oH,l.dim)a.note(oH,"The round C button's small chip switches ghost too, without opening this window.",24)
end do local f4=a.adm a.heading(f4,"Admin abuse","the show, its boosts and the farm in it")local xv=a.card(f4,"When")
a.admBig=Q(a.row(xv,22),"-",15,l.text,true)a.admBig.Font=af.x a.admSub=Q(a.row(xv,14),"",10,l.dim,false)local H_=a.card(f4,"Boosts now")
a.admBoost=a.grow(H_,11,l.text)local oI=a.card(f4,"What the farm does")a.shT=a.switch(oI,"GRAB SHOWER: ON","Grab the butter shower","wanted pieces first, then the rarest")
a.snapT=a.switch(oI,"SNAP GLAZE: ON","Glaze team for the snap","every wax finishes at once")a.admStat=a.line(oI,l.accent)
local xw=a.card(f4,"Show feed")a.admFeed=L("TextLabel",{Size=UDim2 .new(1,0,0,70),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="nothing yet",LayoutOrder=a.nextIn(xw)},xw)
aa(a.admFeed,7)a.pad(a.admFeed,7,5,7,5)end do local cV=a.set a.heading(cV,"Settings","kept on your phone, per config")
local i3=a.card(cV,"Config")an=a.row(i3,28)a.cfgName=iM(an,"default","config name",UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))
a.cfgSave=aj(an,"SAVE",l.good,11,UDim2 .new(0.5,3,0,0),UDim2 .new(0.25,-6,1,0))a.cfgLoad=aj(an,"LOAD",l.accent,11,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
an=a.row(i3,26)a.cfgPrev=aj(an,"<",l.panel2,12,UDim2 .new(0,0,0,0),UDim2 .new(0,30,1,0))a.cfgPick=aj(an,"(none saved)",l.raise,10,UDim2 .new(0,34,0,0),UDim2 .new(1,-68,1,0))
a.cfgNext=aj(an,">",l.panel2,12,UDim2 .new(1,-30,0,0),UDim2 .new(0,30,1,0))a.cfgAuto=a.switch(i3,"LOAD IT ON LAUNCH: OFF","Load on launch","this config comes back every start")
a.cfgMsg=a.grow(i3,10,l.dim)local oJ=a.card(cV,"Starting")a.startT=a.switch(oJ,"START FARMING ON LOAD: ON","Start farming on load","START / STOP also sets this")
a.autoB=a.actions(oJ,{{"INSTALL AUTOEXEC LOADER",l.panel2}})a.autoMsg=a.grow(oJ,9,l.dim)local oK=a.card(cV,"If the game drops me")
a.rejT=a.switch(oK,"AUTO REJOIN: ON","Auto rejoin","after a disconnect or a restart")a.rejB=a.actions(oK,{{"REJOIN NOW",l.panel2}})
a.rejMsg=a.grow(oK,9,l.dim)local bD=a.card(cV,"Performance")a.pfCalm=a.switch(bD,"NO ANIMATIONS: OFF","No animations","stack squish, rainbows, pets walking")
a.pfLite=a.switch(bD,"LITE MODE: OFF","Lite mode","roll show, fireworks, toppings, labels off")a.pfBases=a.switch(bD,"BASES: ALL DRAWN","Bases","hidden bases' stacks also leave memory")
a.pfFps=a.switch(bD,"FPS CAP: GAME","FPS cap","lower keeps the phone cooler")a.pfHud=a.switch(bD,"HIDE GAME HUD: OFF","Hide the game's menus")
a.pfRender=a.switch(bD,"STOP 3D: OFF","Stop 3D","blank the world behind this window")an=a.row(bD,28)Q(an,"rejoin above",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.36,-10,1,0))
a.pfMem=iM(an,tostring(e.MemLimit),"1250",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))Q(an,"MB",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,22,1,0))
a.pfMemSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))a.pfInfo=a.line(bD,l.good)a.note(bD,"Everything here is undone when switched off or on KILL. Rejoin above: this phone struggles past ~1 GB; 0 = never.",24)
local Ia=a.card(cV,"Your game passes","read from the game")a.passInfo=a.grow(Ia,10,l.text)local Ib=a.card(cV,"About")
a.note(Ib,"CHURN "..ce.." for Stack A Butter Squishy. The round C button hides or shows this window - hold and drag it anywhere. Drag this window by its top bar. The farm keeps running either way.",40)
end for MJ,Ic in ipairs({a.ghostT,a.bestT,a.pfBases,a.pfFps,a.cfgAuto})do a.chips(Ic)end local xx=L("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true},og)
a.tgRoot=L("Frame",{Size=UDim2 .new(0,42,0,42),Position=c.togPos and UDim2 .new(0,c.togPos[1],0,c.togPos[2])or UDim2 .new(0,10,0.45,-20),
BackgroundColor3=l.accent,BorderSizePixel=0,Active=true},xx)aa(a.tgRoot,21)a.stroke(a.tgRoot,l.white,0.75)a.grad(a.tgRoot,l.white,Color3 .fromRGB(255,170,120),45)
a.tgBtn=L("TextButton",{Text="C",Size=wZ,BackgroundTransparency=1,Font=af.x,TextSize=19,TextColor3=l.ink,AutoButtonColor=false},a.tgRoot)
a.tgDot=L("Frame",{Size=UDim2 .new(0,10,0,10),Position=UDim2 .new(1,-10,0,0),BackgroundColor3=l.dim,BorderSizePixel=0},a.tgRoot)
aa(a.tgDot,5)a.stroke(a.tgDot,l.bg,0)a.tgGhost=L("TextButton",{Text="G: OFF",Size=UDim2 .new(0,50,0,18),Position=UDim2 .new(0.5,-25,1,5),
BackgroundColor3=l.panel,Font=af.b,TextSize=9,TextColor3=l.dim,AutoButtonColor=false,BorderSizePixel=0},a.tgRoot)
aa(a.tgGhost,9)a.stroke(a.tgGhost,l.line,0)a.tgGhost.MouseButton1Click:Connect(function()d.cycleGhost()end)function d.paintGhost()
local f5=d.ghostMode()if a.ghostT then a.put(a.ghostT,d.GHOST[f5][1])end if a.tgGhost then a.tgGhost.Text=d.GHOST[f5][2]
a.tgGhost.BackgroundColor3=f5==2 and l.accent or(f5==1 and l.warn or l.panel)a.tgGhost.TextColor3=f5>0 and l.ink or l.dim
end end local bE={built=false,boxes={},at=0}function a.check(i4,oL)i4 .Text=oL and"✓"or""i4 .BackgroundColor3=oL and l.accent or l.bg
i4 .TextColor3=l.ink local oM=i4 .Parent if oM and oM:IsA("TextButton")then oM.BackgroundColor3=oL and l.lit or l.raise end
end local function xy(xz,xA)e.Targets[xz]=xA or nil local xC=bE.boxes[xz]if xC then a.check(xC,xA)end end local function oN()
for Ie,If in pairs(bE.boxes)do a.check(If,e.Targets[Ie]==true)end end function a.tickBox(Ig)local oO=L("TextButton",{Text="",Size=UDim2 .new(0,20,0,20),Position=UDim2 .new(1,-27,0.5,-10),
BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.x,TextSize=13,TextColor3=l.ink,AutoButtonColor=false},Ig)aa(oO,6)
a.stroke(oO,l.line,0)return oO end local f6 local function Ih()local Ii=a.card(a.butList,"Butter list")local oP=a.row(Ii,26)
a.butInfo=Q(oP,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))local Ij=aj(oP,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))
local Ik=aj(oP,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))Ij.MouseButton1Click:Connect(function()
for Il in pairs(e.Targets)do e.Targets[Il]=nil end oN()end)Ik.MouseButton1Click:Connect(function()ae.at=0 kf()
f6(true)end)end f6=function(Im)if not kf()then if not a.butEmpty then a.butEmpty=Q(a.row(a.butList,40),"butter list not loaded yet - open this tab again in a moment",11,l.warn,false)
end return end if bE.built and not Im and bE.at==ae.at then return end for MK,i5 in ipairs(a.butList:GetChildren())do
if i5:IsA("Frame")or i5:IsA("TextButton")or i5:IsA("TextLabel")then i5:Destroy()end end bE.boxes,a.butEmpty={},nil
Ih()for ML,i6 in ipairs(ae.rarOrder)do local oQ=oc[i6]or l.text local cW=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(a.butList)},a.butList)aa(cW,11)a.stroke(cW,oQ,0.7)a.list(cW,4)a.pad(cW,7,7,7,8)
local oR=a.row(cW,22)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=oQ,BorderSizePixel=0},oR)
local In=Q(oR,i6:upper(),11,oQ,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-74,1,0))In.Font=af.x local Io=aj(oR,"ALL",l.panel2,9,UDim2 .new(1,-54,0.5,-10),UDim2 .new(0,54,0,20))
local Ip=i6 Io.MouseButton1Click:Connect(function()local xD=ae.members[Ip]or{}local xE=false for MM,Iq in ipairs(xD)do if not e.Targets[Iq]then xE=true break end end
for MN,Ir in ipairs(xD)do xy(Ir,xE)end end)for MO,oS in ipairs(ae.members[i6]or{})do local i7=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,26),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(cW)},cW)aa(i7,8)local xF=Q(i7,am(oS),11,l.text,false,UDim2 .new(0,10,0,0),UDim2 .new(1,-44,1,0))
xF.TextWrapped,xF.TextTruncate=false,Enum.TextTruncate.AtEnd local xG=a.tickBox(i7)bE.boxes[oS]=xG local xH=oS
local function xI()xy(xH,not e.Targets[xH])end i7 .MouseButton1Click:Connect(xI)xG.MouseButton1Click:Connect(xI)
end end oN()bE.built,bE.at=true,ae.at end function M.paint()for Is,It in pairs(M.boxes)do a.check(It,e.CrateTicks[Is]==true)end
if a.crtInfo then local oT,oU=0,0 for MP in pairs(M.boxes)do oT=oT+1 end for MQ,Iu in pairs(e.CrateTicks)do if Iu then oU=oU+1 end end
a.put(a.crtInfo,("%d crates, %d ticked"):format(oT,oU))end if a.crateT then O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end
end function M.build()for MR,i8 in ipairs(a.crtList:GetChildren())do if i8:IsA("Frame")or i8:IsA("TextButton")or i8:IsA("TextLabel")then i8:Destroy()end
end M.boxes={}local oV=a.card(a.crtList,"All of them","worst first")local oW=a.row(oV,26)a.crtInfo=Q(oW,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))
local Iv=aj(oW,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))local Iw=aj(oW,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
W(Iv.MouseButton1Click:Connect(function()e.CrateTicks={}M.paint()end))W(Iw.MouseButton1Click:Connect(function()M.build()end))
for MS,bF in ipairs(M.list())do local xJ=oc[bF.rar or""]or l.text local dS=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,28),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(oV)},oV)aa(dS,8)L("Frame",{Size=UDim2 .new(0,3,0,14),Position=UDim2 .new(0,6,0.5,-7),BackgroundColor3=xJ,BorderSizePixel=0},dS)
local xK=Q(dS,(bF.title or bF.name)..(bF.guess and"  (?)"or""),11,xJ,true,UDim2 .new(0,15,0,0),UDim2 .new(0.62,-15,1,0))
xK.TextWrapped,xK.TextTruncate=false,Enum.TextTruncate.AtEnd local Ix=Q(dS,bF.price and("$"..av(bF.price))or(bF.rar or""),10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0.38,-34,1,0))
Ix.TextXAlignment=Enum.TextXAlignment.Right local xL=a.tickBox(dS)M.boxes[bF.k]=xL local xM=bF.k local function xN()
e.CrateTicks[xM]=(not e.CrateTicks[xM])or nil M.paint()end W(dS.MouseButton1Click:Connect(xN))W(xL.MouseButton1Click:Connect(xN))
end M.built=M.at M.paint()end local xO="farm"a.tabKeys={"farm","run","but","crt","pet","team","srv","adm","set","alt"}
local function aW(cX)xO=cX for Iy,oX in ipairs(a.tabKeys)do a[oX].Visible=(oX==cX)local i9=a.tabsAll[Iy]if i9 then
local oY=oX==cX i9 .b.BackgroundTransparency,i9 .b.TextTransparency,i9 .bar.Visible=oY and 0 or 1,oY and 0 or 0.45,oY
end end if cX=="pet"and not o.built then pcall(o.build)end if cX=="team"and not A.built then pcall(A.build)end
if cX=="crt"and(M.built~=M.at or not next(M.boxes))then M.build()end if cX=="but"then f6(false)end end o.RC={Common=Color3 .fromRGB(120,220,120),Rare=Color3 .fromRGB(90,170,255),Epic=Color3 .fromRGB(190,110,255),
Legendary=Color3 .fromRGB(255,210,70),Mythic=Color3 .fromRGB(255,90,150),Exotic=Color3 .fromRGB(90,235,215),Cosmic=Color3 .fromRGB(150,130,255)}
function a.flag(oZ,xP,xQ,xR)if xR then oZ.Text=xR end oZ.BackgroundColor3=xP and xQ or l.bg oZ.TextColor3=xP and a.ink(xQ)or l.dim
end function o.paintRow(xS)local cY=o.rows and o.rows[xS]if not cY then return end local cZ=e.Pets[xS]or{}local xT=tonumber(cZ.f)==-1
a.flag(cY.b,cZ.b,l.good)a.flag(cY.g,cZ.g,l.accent,cZ.g and"BIG"or"ANY")a.flag(cY.w,cZ.w,l.warn)a.flag(cY.f,not xT,l.good,xT and"KEEP"or"AUTO")
if cY.row then cY.row.BackgroundColor3=(cZ.b or cZ.w)and l.lit or l.raise end end function o.flag(o0,i_)local bj=e.Pets[o0]or{}
if i_=="f"then bj.f=tonumber(bj.f)~=-1 and-1 or nil elseif bj[i_]then bj[i_]=nil else bj[i_]=true end e.Pets[o0]=(bj.b or bj.g or bj.w or bj.f)and bj or nil
o.paintRow(o0)end function o.paintAll()for Iz in pairs(o.rows or{})do o.paintRow(Iz)end if a.pbT then O(a.pbT,e.PetBuy,"AUTO ADOPT: ON","AUTO ADOPT: OFF")
O(a.pwT,e.PetWish,"AUTO WISH: ON","AUTO WISH: OFF")O(a.pfT,e.AutoFuse,"AUTO FUSE: ON","AUTO FUSE: OFF")end end
function y.planText(IA)local xU=y.dreamT if not xU then return"working the plan out..."end local IB,IC=y.needFor(""),y.needFor("Big")
local c0={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(IB,IC,y.slots())}for MT,xV in ipairs(y.dreamTeams or{})do c0[#c0+1]=xV.team:upper()..": "..table.concat(xV.names,", ")end
local ja,jb,jc=0,0,0 for xW,xX in pairs(xU)do local xY,ID=y.have(xW,IA)local MU,IE=y.goal(xW)ja=ja+math.max(0,xX.Huge-xY.Huge)
jb=jb+math.max(0,xX.Big-xY.Big)jc=jc+math.max(0,IE-ID)end c0[#c0+1]=(ja+jb+jc==0)and"every planned pet is there"
or("to go: %d Huge, %d Big | %d more copies to find"):format(ja,jb,jc)if y.fuseMsg~=""then c0[#c0+1]=y.fuseMsg end
return table.concat(c0,"\n")end function o.live()if not o.built then o.build()return end if z()-(o.liveAt or 0)<1 then return end
o.liveAt=z()local o1=o.wishes()local dT=o.data()for jd,o2 in pairs(o.rows)do local xZ=y.status(jd,dT)o2 .desc.Text=(o1[jd]and("wishing %dm | "):format(math.ceil(o1[jd]/60))or"")..(xZ and(xZ.." | ")or"")..o2 .boostText
o2 .desc.TextColor3=o1[jd]and l.text or l.dim end if a.planInfo then a.put(a.planInfo,y.planText(dT))end local x0=tonumber(K:GetAttribute("PetWishCredits"))or 0
a.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(dT and#(dT.pets or{})or 0,dT and tonumber(dT.maxOwned)or 60,
av(o.money()),x0>0 and(" | free wishes "..x0)or"",o.buyMsg~=""and o.buyMsg or"-",o.wishMsg~=""and o.wishMsg or"-")
end function o.build()local je=o.info()for MV,jf in ipairs(a.petList:GetChildren())do if jf:IsA("Frame")or jf:IsA("TextLabel")or jf:IsA("TextButton")then jf:Destroy()end
end o.rows={}if not je then Q(a.row(a.petList,30),"pet list not loaded yet - open this tab again in a moment",11,l.warn,false)
o.built=false return end local dU={}for MW,x1 in ipairs(o.order())do local o3=je.Pets[x1].rarity or"?"dU[o3]=dU[o3]or{}
table.insert(dU[o3],x1)end local dV={}for MX,x2 in ipairs(je.Rarities or{})do if dU[x2]then dV[#dV+1]=x2 end end
for x3 in pairs(dU)do if not table.find(dV,x3)then dV[#dV+1]=x3 end end for MY,o4 in ipairs(dV)do local jg=o.RC[o4]or l.text
local c1=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,BorderSizePixel=0,LayoutOrder=a.nextIn(a.petList)},a.petList)
aa(c1,11)a.stroke(c1,jg,0.7)a.list(c1,4)a.pad(c1,7,7,7,8)local x4=a.row(c1,18)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=jg,BorderSizePixel=0},x4)
local IF=Q(x4,o4:upper(),11,jg,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-11,1,0))IF.Font=af.x for MZ,jh in ipairs(dU[o4])do
local f7=L("Frame",{Size=UDim2 .new(1,0,0,54),BackgroundColor3=l.raise,BorderSizePixel=0,LayoutOrder=a.nextIn(c1)},c1)
aa(f7,8)local o5=Q(f7,o.nice(jh),11,jg,true,UDim2 .new(0,9,0,5),UDim2 .new(1,-172,0,22))o5 .TextWrapped,o5 .TextTruncate=false,Enum.TextTruncate.AtEnd
local IG,IH=pcall(function()return je.describe(jh)end)local x5=IG and tostring(IH)or""local o6=Q(f7,x5,9,l.dim,false,UDim2 .new(0,9,0,31),UDim2 .new(1,-18,0,19))
o6 .TextYAlignment,o6 .TextTruncate=Enum.TextYAlignment.Top,Enum.TextTruncate.AtEnd local function ji(II,IJ,IK)
local x6=aj(f7,II,l.bg,8,UDim2 .new(1,IJ,0,5),UDim2 .new(0,IK,0,22))x6 .AutoButtonColor=true return x6 end local x7,x8,x9,x_=ji("BUY",-164,30),ji("ANY",-131,30),ji("WISH",-98,34),ji("AUTO",-61,56)
local jj=jh x7 .MouseButton1Click:Connect(function()o.flag(jj,"b")end)x8 .MouseButton1Click:Connect(function()o.flag(jj,"g")end)
x9 .MouseButton1Click:Connect(function()o.flag(jj,"w")end)x_.MouseButton1Click:Connect(function()o.flag(jj,"f")end)
o.rows[jh]={b=x7,g=x8,w=x9,f=x_,name=o5,desc=o6,boostText=x5,row=f7}end end o.built=true o.paintAll()end function d.paint()
O(a.pfLite,e.Lite,"LITE MODE: ON","LITE MODE: OFF")O(a.pfCalm,e.Calm,"NO ANIMATIONS: ON","NO ANIMATIONS: OFF")
O(a.pfHud,e.HideHud,"HIDE GAME HUD: ON","HIDE GAME HUD: OFF")O(a.pfRender,e.NoRender,"STOP 3D: ON","STOP 3D: OFF")
O(a.pfBases,e.HideBases,d.BASES[d.basesMode()],d.BASES[0])O(a.pfFps,(e.FpsCap or 0)~=0,"FPS CAP: "..tostring(e.FpsCap),"FPS CAP: GAME")
if not a.pfMem:IsFocused()then a.pfMem.Text=tostring(e.MemLimit)end end function d.applyAll()if e.Lite then d.lite(true)end
if e.Calm then d.calm(true)end if e.HideHud then d.hideHud(true)end if e.NoRender then d.render(true)end if e.HideBases then d.bases(true)end
if(e.FpsCap or 0)~=0 then d.cap(e.FpsCap)end d.paint()end W(a.pfLite.MouseButton1Click:Connect(function()d.lite(not e.Lite)d.paint()end))
W(a.pfCalm.MouseButton1Click:Connect(function()d.calm(not e.Calm)d.paint()end))W(a.pfHud.MouseButton1Click:Connect(function()d.hideHud(not e.HideHud)d.paint()end))
W(a.pfRender.MouseButton1Click:Connect(function()d.render(not e.NoRender)d.paint()end))W(a.pfBases.MouseButton1Click:Connect(function()d.setBases((d.basesMode()+1)%3)d.paint()end))
W(a.pfFps.MouseButton1Click:Connect(function()local IL=table.find(d.CAPS,e.FpsCap or 0)or 1 local ya=d.CAPS[(IL%#d.CAPS)+1]
if not d.cap(ya)and ya~=0 then D("this executor cannot cap fps")end d.paint()end))W(a.pfMemSet.MouseButton1Click:Connect(function()
local o7=tonumber(a.pfMem.Text)if o7 and o7>=0 then e.MemLimit=math.floor(o7)end d.paint()end))function A.names()
local o8={"(none)"}for M0,IM in ipairs((A.teams()))do o8[#o8+1]=IM.name end return o8 end function A.cycle(o9,IN)
local jk=A.names()local IO=e[o9]~=""and e[o9]or"(none)"local jl=table.find(jk,IO)or 1 jl=((jl-1+IN)%#jk)+1 e[o9]=jk[jl]=="(none)"and""or jk[jl]
A.paint()end function A.paint()if not A.built then return end O(a.tmT,e.Teams,"AUTO TEAMS: ON","AUTO TEAMS: OFF")
O(a.tmBuild,e.AutoBuild,"AUTO BUILD TEAMS: ON","AUTO BUILD TEAMS: OFF")local o_={}for M1,IP in ipairs((A.teams()))do o_[IP.name]=true end
for IQ,yb in pairs(A.pick)do local dW=e[IQ]yb.Text=dW==""and"(none)"or(o_[dW]and dW or(dW.." (missing)"))yb.TextColor3=(dW~=""and not o_[dW])and l.bad or l.text
end if not a.tmLead:IsFocused()then a.tmLead.Text=tostring(e.GlazeLead)end a.tmInfo.Text=(A.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(A.switches,A.finished,A.glazed,y.fused)
..(y.buildMsg~=""and("\n"..y.buildMsg)or"")local IR,jm=o.srv(),{}for M2,jn in ipairs(A.list or{})do jm[#jm+1]=("st %-2s %-22s %9s  helps %d"):format(jn.st.Name,am(T(jn.name)):sub(1,22),A.clock(jn.ends-IR),jn.helps)
end a.tmList.Text=#jm>0 and table.concat(jm,"\n")or"no waxes running"end function A.build()for M3,jo in ipairs(a.teamList:GetChildren())do
if jo:IsA("Frame")or jo:IsA("TextLabel")or jo:IsA("TextButton")then jo:Destroy()end end A.pick={}local jp=a.card(a.teamList,"Automatic")
a.tmT=a.switch(jp,"AUTO TEAMS: OFF","Auto teams","the right saved team for each moment")a.tmT.MouseButton1Click:Connect(function()
e.Teams=not e.Teams if e.Teams and e.TeamNormal==""then e.TeamNormal=A.current()end A.paint()end)a.tmBuild=a.switch(jp,"AUTO BUILD TEAMS: OFF","Auto build teams","again after new pets or fuses")
a.tmBuild.MouseButton1Click:Connect(function()e.AutoBuild=not e.AutoBuild A.paint()end)a.tmBuildNow=a.actions(jp,{{"BUILD TEAMS NOW",l.warn}})
a.tmBuildNow.MouseButton1Click:Connect(function()if A.editing then return end y.buildMsg="building..."task.spawn(function()local IS,IT=pcall(y.rebuild,"you asked")if not IS then D("BUILD ERR "..tostring(IT))end end)
end)a.tmInfo=a.grow(jp,10,l.dim)local yc=a.card(a.teamList,"Which team when")local function jq(jr,IU,IV)local f8=a.row(yc,54)
Q(f8,IU,11,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,15))local yd=Q(f8,IV,9,l.dim,false,UDim2 .new(0,2,0,14),UDim2 .new(1,-4,0,13))
yd.TextWrapped,yd.TextTruncate=false,Enum.TextTruncate.AtEnd local IW=aj(f8,"<",l.panel2,12,UDim2 .new(0,0,0,29),UDim2 .new(0,30,0,24))
local ye=aj(f8,"(none)",l.bg,10,UDim2 .new(0,34,0,29),UDim2 .new(1,-68,0,24))local IY=aj(f8,">",l.panel2,12,UDim2 .new(1,-30,0,29),UDim2 .new(0,30,0,24))
IW.MouseButton1Click:Connect(function()A.cycle(jr,-1)end)IY.MouseButton1Click:Connect(function()A.cycle(jr,1)end)
ye.MouseButton1Click:Connect(function()A.cycle(jr,1)end)A.pick[jr]=ye end jq("TeamNormal","Normal","the rest of the time: money + luck")
jq("TeamFull","Full","every station busy: money + wax speed")jq("TeamGlaze","Glaze","worn just before a wax finishes")
local js=a.row(yc,26)Q(js,"glaze lead",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.36,-2,1,0))a.tmLead=iM(js,tostring(e.GlazeLead),"45",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))
Q(js,"s",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,12,1,0))local IZ=aj(js,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
IZ.MouseButton1Click:Connect(function()local jt=tonumber(a.tmLead.Text)if jt and jt>=5 and jt<=600 then e.GlazeLead=math.floor(jt)else a.tmLead.Text=tostring(e.GlazeLead)end
A.paint()end)jq("TeamWax","Wax","while a butter is placed: head starts")local yf=a.card(a.teamList,"Your waxes","time left, helps")
a.tmList=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=false,Text="",LayoutOrder=a.nextIn(yf)},yf)aa(a.tmList,7)a.pad(a.tmList,7,5,7,6)
local I0=a.card(a.teamList,"How it works")a.note(I0,"Every running wax goes at the speed of the pets you wear right now (the times above are the stations' own countdowns), head starts are decided when a butter is placed, and the glaze is rolled when a wax finishes. So: WAX team while placing, GLAZE team at a finish, FULL while every station is busy, NORMAL while stations wait. The lead counts in glaze-team time.",84)
A.built=true A.paint()end local function I1()a.secB.Text=tostring(e.Every)O(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
O(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
O(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")O(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
O(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")d.paintGhost()q.paint()O(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")
if not e.Ghost then task.spawn(function()while c.busy do ah(0.1)end if not F.home then pcall(d.unpin)end end)end
O(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")O(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
if e.AutoStart~=c.running then fG(e.AutoStart,true)end if c.winPos then a.root.Position=UDim2 .new(0,c.winPos[1],0,c.winPos[2])end
if c.togPos then a.tgRoot.Position=UDim2 .new(0,c.togPos[1],0,c.togPos[2])end b7(a.root)b7(a.tgRoot)c.lastCollect=z()
oN()M.paint()pcall(o.paintAll)pcall(A.paint)pcall(d.applyAll)end local function I2(yg)task.spawn(function()yg.TextColor3=l.bad
task.wait(0.8)if c.alive then yg.TextColor3=l.text end end)end local function yh()local yi=a.secB.Text:match("^%s*(%d+)%s*$")
local f9=yi and tonumber(yi)if not f9 or f9<1 then a.secB.Text=tostring(e.Every)I2(a.secB)D("interval must be a whole number >= 1")
return end if f9==e.Every then return end e.Every,c.lastCollect=f9,z()D("collect every "..f9 .."s")end local function N(I3,I4)W(I3 .MouseButton1Click:Connect(I4))end
N(a.secSet,yh)W(a.secB.FocusLost:Connect(yh))N(a.colT,function()e.Collect,c.lastCollect=not e.Collect,z()O(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
end)N(a.sellT,function()e.SellJunk=not e.SellJunk O(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")end)N(a.sellB,function()
c.sellFails=0 task.spawn(au,"selling...",vx)end)N(a.arT,function()e.AutoRoll=not e.AutoRoll task.spawn(E.apply,"you asked",true)
end)N(a.crateT,function()e.Crates=not e.Crates O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end)N(a.helpT,function()
e.Help=not e.Help F.nextAt,F.msg=0,e.Help and"looking for waxes to help"or"off"O(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")
end)N(a.helpGT,function()e.HelpGuild=not e.HelpGuild O(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
end)N(a.questT,function()e.Quests=not e.Quests J.at=0 O(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")end)N(a.campT,function()
e.Campfire=not e.Campfire H.nextAt,H.fails,H.lost=0,0,0 O(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")end)
N(a.ghostT,d.cycleGhost)function q.paint()O(a.snapT,e.SnapGlaze~=false,"SNAP GLAZE: ON","SNAP GLAZE: OFF")O(a.ixT,e.AutoIndex,"AUTO INDEX: ON","AUTO INDEX: OFF")
O(a.bestT,(e.Best or 0)>0,e.Best==4 and"BEST: UPGRADES"or("BEST: TOP "..tostring(e.Best)),"BEST BUTTER: OFF")
O(a.bcT,e.BestCrate,"BEST CRATE: ON","BEST CRATE: OFF")O(a.shT,e.Shower,"GRAB SHOWER: ON","GRAB SHOWER: OFF")
end function q.changed(I5)task.spawn(function()pcall(q.tick)if I5 and not q.on()then q.fails,q.pauseUntil=0,0 pcall(q.sync,true)end
end)q.paint()end N(a.ixT,function()local I6=q.on()e.AutoIndex=not e.AutoIndex q.discAt=-100 q.changed(I6)end)
N(a.bestT,function()local I7=q.on()e.Best=((e.Best or 0)+1)%5 q.stackAt=-100 q.changed(I7)end)N(a.bcT,function()
local I8=q.on()e.BestCrate=not e.BestCrate q.changed(I8)end)N(a.shT,function()e.Shower=not e.Shower q.paint()
end)N(a.snapT,function()e.SnapGlaze=e.SnapGlaze==false q.paint()end)N(a.pbT,function()e.PetBuy=not e.PetBuy o.paintAll()end)
N(a.pwT,function()e.PetWish=not e.PetWish o.paintAll()end)N(a.pfT,function()e.AutoFuse=not e.AutoFuse o.paintAll()end)
function q.admPaint()local b9=o.srv()local b_ pcall(function()q.aac=q.aac or require(ag:FindFirstChild("AdminAbuseClient"))
b_=q.aac:GetState()end)local dX,ca="nothing scheduled","the game has not announced one"if type(b_)=="table"then
local f_,a6,cb=tostring(b_.Phase or""),tonumber(b_.StartsAt),tonumber(b_.EndsAt)if a6 and a6<1e9 then a6=nil end
if cb and cb<1e9 then cb=nil end if f_=="Countdown"and a6 then dX,ca="starts in "..A.clock(a6-b9),os.date("%a %H:%M",math.floor(a6)).." your time"
elseif f_=="Live"and cb then dX,ca="LIVE  -  "..A.clock(cb-b9).." left","the farm is grabbing, waxing and glazing through it"
elseif f_~=""and f_~="Idle"and cb and cb>b9 then dX,ca=f_:lower().."  -  "..A.clock(cb-b9).." left","after the show"
elseif a6 and a6>b9 then dX,ca="next: "..os.date("%a %H:%M",math.floor(a6)),"your time"elseif a6 then dX,ca="no show coming","last one: "..os.date("%a %d %b, %H:%M",math.floor(a6)).." your time"
end if type(b_.Kind)=="string"and b_.Kind~=""then ca=ca.."  |  "..b_.Kind end end a.put(a.admBig,dX)a.put(a.admSub,ca)
local dY,pa={},ag:FindFirstChild("AdminShow")if pa then local I9,I_=pcall(function()return pa:GetAttributes()end)
for yj,dZ in pairs(I9 and I_ or{})do local ju=type(yj)=="string"and yj:match("^(.-)Mult$")local pb=ju and tonumber(pa:GetAttribute(ju.."Until"))
if ju and type(dZ)=="number"and dZ~=1 and dZ~=0 and pb and pb>b9 then dY[#dY+1]=("%s  x%s   %s left"):format(ju:gsub("(%l)(%u)","%1 %2"),(dZ%1==0)and tostring(dZ)or("%.2f"):format(dZ),
A.clock(pb-b9))end end end table.sort(dY)a.put(a.admBoost,#dY>0 and table.concat(dY,"\n")or"no admin boost running right now")
a.admBoost.TextColor3=#dY>0 and l.accent or l.dim local jv=0 for M4 in pairs(P.drops)do jv=jv+1 end local yk=q.snapAt and(q.snapAt-b9)
a.put(a.admStat,("shower %d grabbed, %d missed%s  |  snap %s"):format(P.got,P.miss,jv>0 and(", "..jv.." falling")or"",
yk and("in "..math.max(0,math.floor(yk)).."s")or"none coming"))a.put(a.admFeed,#q.feed>0 and table.concat(q.feed,"\n",math.max(1,#q.feed-6))
or"nothing yet - the show's effects appear here as they happen")end N(a.crateB,function()j.lastFail,j.summonFails,j.ignoreUntil,c.crateFails=0,0,0,0
task.spawn(au,"opening crate...",eB,true)end)N(a.padB,function()c.plot=bH()or c.plot local yl,pc=aq(),c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(yl and pc and pc:IsA("BasePart"))then D("SET PAD: need character and plot")return end c.manualPad=pc.CFrame:ToObjectSpace(yl.HumanoidRootPart.CFrame)
FF(c.manualPad)D("collect pad saved at your position")end)N(a.startB,function()fG(not c.running)end)N(a.buyB,function()
c.plot=bH()or c.plot task.spawn(au,"buying (manual)...",q_,true)end)N(a.plB,function()c.plot=bH()or c.plot task.spawn(au,"waxing (manual)...",rg)
end)N(a.tabFarm,function()aW("farm")end)N(a.tabRun,function()aW("run")end)N(a.tabSrv,function()aW("srv")end)N(a.tabAdm,function()aW("adm")end)
N(a.tabBut,function()aW("but")end)N(a.tabSet,function()aW("set")end)N(a.tabCrt,function()aW("crt")end)N(a.tabPet,function()aW("pet")end)
N(a.tabTeam,function()aW("team")end)N(a.tabAlt,function()aW("alt")if type(a.altShown)=="function"then pcall(a.altShown)end end)
a.mk,a.lbl,a.button,a.round,a.C,a.FT,a.click=L,Q,aj,aa,l,af,N do local Ja=a.card(a.alt,"Alts","several accounts in one server")
a.altNote=Q(a.row(Ja,40),"The team module is not running on this account. Load the farm with altboot.lua to use it.",10,l.dim,false)
a.altNote.TextWrapped,a.altNote.TextYAlignment=true,Enum.TextYAlignment.Top end local function Jb(pd)c.hidden=pd
a.root.Visible=not pd a.tgBtn.TextColor3=pd and l.text or l.ink end w5(a.tgBtn,a.tgRoot,function()b7(a.tgRoot)
c.togPos=iR(a.tgRoot)or c.togPos end)N(a.tgBtn,function()if(c.dragMoved[a.tgBtn]or 0)<8 then Jb(not c.hidden)end
c.dragMoved[a.tgBtn]=0 end)local aO,aA={},0 local function cc()aO=qz()if#aO==0 then a.cfgPick.Text="(none saved)"
aA=0 return end if aA<1 or aA>#aO then aA=1 end a.cfgPick.Text=aO[aA]..("  (%d/%d)"):format(aA,#aO)end local function ym()
local yn=c.autoload~=nil a.cfgAuto.Text=yn and("LOAD IT ON LAUNCH: "..c.autoload)or"LOAD IT ON LAUNCH: OFF"a.cfgAuto.BackgroundColor3=yn and l.accent or l.panel2
end local function pe()local yo=a.cfgName.Text:gsub("^%s+",""):gsub("%s+$","")if yo~=""then return yo end return(aA>0 and aO[aA])or""
end N(a.cfgSave,function()c.winPos=iR(a.root)or c.winPos c.togPos=iR(a.tgRoot)or c.togPos local yp,yq=ej(pe())
a.cfgMsg.Text=yp and("saved as "..yq)or("could not save: "..yq)a.cfgMsg.TextColor3=yp and l.good or l.bad cc()
D(a.cfgMsg.Text)end)local function Jc(pf)local pg,yr=kl(pf)a.cfgMsg.Text=pg and("loaded "..yr)or("could not load: "..yr)
a.cfgMsg.TextColor3=pg and l.good or l.bad if pg then a.cfgName.Text=pf I1()task.spawn(E.apply,"config "..pf)
end D(a.cfgMsg.Text)end N(a.cfgLoad,function()Jc(pe())end)N(a.cfgPick,function()cc()if aA>0 then a.cfgName.Text=aO[aA]end
end)N(a.cfgPrev,function()if#aO==0 then cc()return end aA=(aA-2)%#aO+1 cc()a.cfgName.Text=aO[aA]end)N(a.cfgNext,function()
if#aO==0 then cc()return end aA=aA%#aO+1 cc()a.cfgName.Text=aO[aA]end)N(a.cfgAuto,function()if c.autoload then
km(nil)a.cfgMsg.Text="it will not load a config on launch"else local ga=pe()local ys=false for M5,Jd in ipairs(qz())do if Jd==ga then ys=true end end
local Je=ys or ej(ga)if Je and ga~=""then km(ga)cc()a.cfgMsg.Text=ga.." will load every time the script starts"
else a.cfgMsg.Text="name the config and save it first"end end a.cfgMsg.TextColor3=l.dim ym()end)N(a.autoB,function()
local yt,yu=As()a.autoMsg.Text=yt and("installed. "..yu)or("failed: "..yu)a.autoMsg.TextColor3=yt and l.good or l.bad
D(a.autoMsg.Text)end)N(a.startT,function()e.AutoStart=not e.AutoStart O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
end)N(a.rejT,function()e.Rejoin=not e.Rejoin O(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")end)N(a.rejB,function()ek("you asked")end)
local bk=false N(a.minB,function()bk=not bk a.tabs.Visible,a.railLine.Visible,a.railBg.Visible=not bk,not bk,not bk
if bk then for M6,Jf in ipairs(a.tabKeys)do a[Jf].Visible=false end a.strip.Position,a.strip.Size=UDim2 .new(0,8,0,V.head+6),UDim2 .new(1,-16,0,V.status)
else a.strip.Position,a.strip.Size=UDim2 .new(0,V.rail+8,0,V.head+6),UDim2 .new(1,-(V.rail+16),0,V.status)aW(xO)
end a.root.Size=UDim2 .new(0,V.w,0,bk and(V.head+V.status+12)or V.h)a.minB.Text=bk and"+"or"-"end)local function jw()
if not c.alive then return end c.alive,c.running=false,false pcall(d.restoreAll)pcall(gr)for M7,Jg in ipairs(jF)do pcall(function()Jg:Disconnect()end)end
if j.oldNC then pcall(function()hookmetamethod(game,"__namecall",j.oldNC)end)end if c.hidPurchaseApp then pcall(function()c.hidPurchaseApp.Enabled=true end)end
pcall(function()oh:Destroy()end)pcall(function()xx:Destroy()end)if c4 .SAB_KILL==jw then c4 .SAB_KILL=nil end
end c4 .SAB_KILL=jw N(a.killB,jw)N(a.xB,jw)w5(a.title,a.root,function()b7(a.root)c.winPos=iR(a.root)or c.winPos
end)local function yv()local gb,c2=c.reason,c.level if c.busy then gb,c2=c.busyText,"ok"elseif not c.running then
local M8,yw,Jh=v8()if c.capHit then gb,c2=yw,"bad"else gb,c2="[stopped] "..yw,(Jh=="bad")and"bad"or"idle"end c.reason,c.level=gb,c2
end local d0=c.running and l.good or(c.capHit and l.bad or l.dim)if a.lit.dot~=d0 then a.lit.dot=d0 a.dot.BackgroundColor3,a.tgDot.BackgroundColor3,a.runL.TextColor3,a.pillEdge.Color=d0,d0,d0,d0
a.runL.Text=c.running and"RUNNING"or(c.capHit and"BLOCKED"or"STOPPED")end if a.lit.tg~=c.hidden then a.lit.tg=c.hidden a.tgRoot.BackgroundColor3=c.hidden and l.panel2 or l.accent end
if c.hidden then return end a.put(a.reason,gb)if a.lit.bar~=c2 then a.lit.bar=c2 a.bar.BackgroundColor3=GW[c2]or l.dim end
if bk then return end if a.lit.run~=c.running then a.lit.run=c.running a.startB.Text,a.startB.BackgroundColor3=c.running and"STOP"or"START",c.running and l.warn or l.good
a.startB.TextColor3=l.ink end O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")O(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")
local cd=z3()if a.farm.Visible then local Ji,Jj=go()a.put(a.sBought,tostring(c.bought))a.put(a.sPlaced,tostring(c.placed))a.put(a.sSold,tostring(c.sold))
a.put(a.sColl,tostring(c.collected))a.put(a.sFree,Ji.."/"..Jj)local yx=(c.running and e.Collect)and math.max(0,math.ceil(e.Every-(z()-c.lastCollect)))or nil
local yy=ad()a.put(a.info,("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(
av(bl()),c.rolls,c.gifts,c.crates,yy and am(T(yy))or"nothing",j.on and("   ["..j.title.." window open]")or"",
yx and("in "..yx.."s")or"off"))a.put(a.tgt,(#cd==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#cd<=3)and table.concat(cd,", ")or(#cd.." butters ticked"))))
if a.lit.tgt~=(#cd==0)then a.lit.tgt=(#cd==0)a.tgt.TextColor3=(#cd==0)and l.bad or l.good end if a.logN~=c.logN then a.logN=c.logN a.log.Text=table.concat(gi,"\n")end
end if a.run.Visible then a.put(a.padL,c.manualPad and"pad: saved"or(c.padPart and("auto: "..c.padPart.Name)or"pad: not found"))
end if a.srv.Visible then a.put(a.srvHelp,(e.Help or e.HelpGuild)and F.msg or"helping is off")a.put(a.srvCamp,e.Campfire and H.msg or"campfire is off")
a.put(a.srvGhost,d.ghostMode()>0 and(d.hold and"hidden right now"or"up right now")or"you are visible as normal")
end if a.adm.Visible then pcall(q.admPaint)end if a.butInfo and a.but.Visible then a.put(a.butInfo,("%d butters, %d rarities\n%d ticked"):format(ae.n,#ae.rarOrder,#cd))
end if a.but.Visible and bE.at~=ae.at then f6(false)end if a.crt.Visible then if M.built~=M.at then M.build()else M.paint()end
end if a.pet.Visible then o.live()end if a.set.Visible then a.put(a.pfInfo,("%d fps  |  memory %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
if a.passInfo then a.put(a.passInfo,d.passText())end end if a.team.Visible then A.paint()end if a.farm.Visible then
a.put(a.helpL,"help  "..((e.Help or e.HelpGuild)and F.msg or"off"))a.put(a.campL,"camp  "..(e.Campfire and H.msg or"off")..(d.ghostMode()>0 and(d.hold and" | ghost: hidden"or" | ghost: up")or""))
a.put(a.questL,"quests  "..(e.Quests and(J.msg~=""and J.msg or"checking...")or"off"))a.put(a.ixL,q.msg)local yz=(E.rec.on and"on"or"")..(E.rec.off and((E.rec.on and"/"or"").."off")or"")
a.put(a.arL,E.msg~=""and E.msg or("auto roll  %s | knows %s%s"):format(E.isOn()and"running"or"stopped",yz~=""and yz or"nothing yet",#E.rec.rules>0 and" + choices"or""))
if a.lit.arL~=(E.msg~="")then a.lit.arL=(E.msg~="")a.arL.TextColor3=E.msg~=""and l.warn or l.dim end end end c4 .SAB={S=c,CFG=e,EV=ab,U=a,sg=oh,CAT=ae,LEARN=al,buildList=f6,
logAll=d3,evAll=d4,AR=E,CR=M,PF=d,PX=o,TM=A,CRATE=j,FU=y,HX=F,CF=H,QX=J,IX=q,SH=P,saveConfig=ej,loadConfig=kl,setAutoload=km}
D(ce.." loaded")if c.uiErrs>0 then D("UI: "..c.uiErrs.." properties skipped")end aW("farm")b7(a.root)b7(a.tgRoot)
if iO then pcall(function()W(iO:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)b7(a.root)
b7(a.tgRoot)end))end)end cc()ym()if c.config and c.config~=""then a.cfgName.Text=c.config end O(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
O(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
O(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")O(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
O(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")d.paintGhost()q.paint()pcall(o.paintAll)O(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")
O(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
a.secB.Text=tostring(e.Every)pcall(d.applyAll)pcall(yv)task.spawn(function()local yA=Aq()a.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(yA and("\n(backup: "..yA..")")or"")
local yB=eg(ar.exec)if yB and not yB:find("SAB autoloader v2",1,true)then gL(ar.exec,ar.stub)D("autoexec updated: it now loads the newest version from GitHub")
end a.autoMsg.Text=(eg(ar.exec)~=nil)and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(Ay)end)task.spawn(function()while c.alive do local Jk,Jl=pcall(yv)if not Jk then D("UI ERR "..tostring(Jl))end
task.wait((c.hidden or bk)and 1.5 or 0.4)end end)task.spawn(function()local Jm,Jn=pcall(AG)if not Jm then D("HOOK ERR "..tostring(Jn))end
end)task.spawn(function()pcall(zp)if j.loadSeq and not j.learned then local jx={}for yC=1,20 do if j.loadSeq[yC]then jx[#jx+1]=j.loadSeq[yC]end end
if#jx>0 then j.learned={seq=jx,mode=j.loadMode}D("remembered how to open crates directly")end end if kf()then D(("catalog: %d butters in %d rarities"):format(ae.n,#ae.rarOrder))end
local Jo,yD=pcall(FH)if Jo and yD and c.alive and not c.manualPad then c.manualPad=yD end end)task.spawn(function()
while c.alive do local ph,pj=pcall(o.buyTick)if not ph then D("PET ERR "..tostring(pj))task.wait(5)end ph,pj=pcall(o.wishTick)
if not ph then D("WISH ERR "..tostring(pj))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local jy,yE=0,z()
W(game:GetService("RunService").Heartbeat:Connect(function()jy=jy+1 if d.hideI<=#d.hideQ or d.dropI<=#d.dropQ or(d.queue and#d.queue>0)then pcall(d.hideStep)end end))
W(game:GetService("RunService").Heartbeat:Connect(function()if d.hold then pcall(d.pinTick)end end))d.noteAt=z()
while c.alive do task.wait(1)local yF=z()d.fps,jy,yE=jy/math.max(yF-yE,0.001),0,yF local Jp,Jq=pcall(d.tick)if not Jp then D("PERF ERR "..tostring(Jq))task.wait(5)end
end end)task.spawn(function()task.wait(10)while c.alive do local Jr,Js=pcall(y.tick)if not Jr then D("FUSE ERR "..tostring(Js))task.wait(10)end
task.wait(4)end end)task.spawn(function()while c.alive do local Jt,Ju=pcall(A.tick)if not Jt then D("TEAM ERR "..tostring(Ju))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local jz=ag:WaitForChild("Remotes",30)local yG=jz and jz:WaitForChild("ClanEvent",30)
if yG and c.alive then W(yG.OnClientEvent:Connect(function(Jv,Jw)if Jv=="call"then pcall(F.onCall,Jw)end end))
end local yH=jz and jz:FindFirstChild("RollConfirmAsk")if yH and c.alive then W(yH.OnClientEvent:Connect(function(Jx)J.asked=Jx or"butter"end))end
end)task.spawn(function()while c.alive do task.wait(20)if e.Calm then pcall(d.calmScan)pcall(d.walkPatch,true)end
end end)task.spawn(function()local pk=ag:WaitForChild("Remotes",30)if not(pk and c.alive)then return end local function jA(Jy,Jz)
local pl=pk:FindFirstChild(Jy)if pl and pl:IsA("RemoteEvent")then W(pl.OnClientEvent:Connect(function(...)pcall(Jz,...)end))end
end jA("NewSquishyDiscovered",function(pm,yI)if type(pm)~="string"then return end q.disc=q.disc or{}q.disc[T(pm)]=true
D(("INDEX: %s%s is in your Index now"):format(am(T(pm)),yI and(" ("..tostring(yI)..")")or""))end)jA("IndexRefresh",q.loadDisc)
jA("IndexRowComplete",function(JA)D("INDEX: the whole "..tostring(JA).." row is complete")end)jA("AdminShow",q.admin)
local yJ=pk:FindFirstChild("AdminShowSync")if yJ then local JB,yK=pcall(function()return yJ:InvokeServer()end)
if JB and type(yK)=="table"then for M9,JC in pairs(yK)do pcall(P.add,JC)end end end while c.alive do local JD,JE=pcall(q.tick)
if not JD then q.msg="index error: "..tostring(JE)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while c.alive do local JF,JG=pcall(J.tick)if not JF then D("QUEST ERR "..tostring(JG))task.wait(30)end task.wait(3)
end end)task.spawn(function()while c.alive do task.wait(20)pcall(gr)end end)pcall(E.watchCache)if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then
pcall(function()local JI=(type(newcclosure)=="function")and newcclosure or function(JH)return JH end local pn
local yL=(type(setnamecallmethod)=="function")and setnamecallmethod or nil pn=hookmetamethod(game,"__namecall",JI(function(yM,...)
local gc=getnamecallmethod()if c.alive and(gc=="InvokeServer"or gc=="FireServer")then local yN,yO=pcall(function()return yM.Name end)
if yN and yO=="CrateAction"and not j.replaying then pcall(j.saw,gc,...)elseif yN and yO=="AutoRollAction"and not E.replaying then pcall(E.saw,gc,...)end
if yL then yL(gc)end end return pn(yM,...)end))j.oldNC=pn end)end pcall(function()local gd=getgenv and getgenv()or _G
c.robuxBlocked=0 gd.SAB_NOROBUX=gd.SAB_NOROBUX or{n=0,last=""}if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then
local bG=gd.SAB_NOROBUX local c3=game:GetService("MarketplaceService")local JJ={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,
PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}pcall(function()
local JL=(type(newcclosure)=="function")and newcclosure or function(JK)return JK end local yP yP=hookmetamethod(game,"__namecall",JL(function(po,...)
local ge=getnamecallmethod()if c.alive and po==c3 and type(ge)=="string"and ge:sub(1,6)=="Prompt"then bG.n,bG.last=bG.n+1,ge
return nil end if ge=="FireServer"or ge=="InvokeServer"then local yQ,d1=pcall(function()return po.Name end)local pp,M_,JM=...
if yQ and d1=="ClanRequest"and(pp=="refresh"or(pp=="create"and JM=="robux"))then d1="ClanRequest "..pp end if yQ and(JJ[d1]or d1=="ClanRequest refresh"or d1=="ClanRequest create")and c.alive then
bG.n,bG.last=bG.n+1,d1 return nil end end return yP(po,...)end))end)local function gf(yR,JN)pcall(function()W(c3[yR]:Connect(function(JO,pq)
bG.n,bG.last=bG.n+1,yR..(pq~=nil and(" #"..tostring(pq))or"")pcall(JN,JO,pq)end))end)end gf("PromptProductPurchaseRequested",function(ps,JP)
c3:SignalPromptProductPurchaseFinished(typeof(ps)=="Instance"and ps.UserId or ps,JP,false)end)gf("PromptGamePassPurchaseRequested",function(JQ,JR)c3:SignalPromptGamePassPurchaseFinished(JQ,JR,false)end)
gf("PromptPurchaseRequested",function(JS,JT)c3:SignalPromptPurchaseFinished(JS,JT,false)end)gf("PromptBundlePurchaseRequested",function(JU,JV)c3:SignalPromptBundlePurchaseFinished(JU,JV,false)end)
gf("PromptPremiumPurchaseRequested",function()c3:SignalPromptPremiumPurchaseFinished(false)end)end local function yS()
local JW,JX=pcall(function()local gg=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if gg and gg:IsA("ScreenGui")then
c.hidPurchaseApp=gg if gg.Enabled then gg.Enabled=false end end end)if not JW then c.hideErr=tostring(JX)end end
yS()task.spawn(function()local yT=gd.SAB_NOROBUX.n while c.alive do task.wait(5)yS()local d2=gd.SAB_NOROBUX if d2 and d2 .n>yT then
c.robuxBlocked,yT=d2 .n,d2 .n D(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(d2 .last,d2 .n))end end end)
end)if jD then W(K.Idled:Connect(function()pcall(function()jD:CaptureController()jD:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for Na=1,90 do if not c.alive then return end if K:GetAttribute("AutoRollOn")~=nil and aq()and(c.plot or bH())then break end
task.wait(1)end task.wait(2)if e.AutoRoll then E.apply("joined")end while c.alive do task.wait(30)local jB=cl()
if jB and q.on()and not aP(jB.name)then jB=nil end if c.alive and e.AutoRoll and c.running and not E.isOn()and not jB and not ad()
and not j.waiting and not j.on and not c.busy then E.apply("it was off")end end end)task.spawn(function()if not e.AutoStart then return end
c.reason,c.level="waiting for the game to load, then starting","wait"for Nb=1,120 do if not c.alive then return end
if c.running then return end c.plot=c.plot or bH()if aq()and c.plot and q.any()then fG(true,true)D("started by itself")
return end task.wait(1)end if c.alive and not c.running then D("gave up waiting to start - tap START")end end)
task.spawn(function()c.plot=bH()c.lastCollect=z()while c.alive do if c.running then local JY,yU=pcall(GR)if not JY and yU~=jE then D("LOOP ERR "..tostring(yU))end
end task.wait(0.1)end end)jC("ready - the window is at the top left")end local J0,pt=xpcall(yY,function(JZ)return tostring(JZ).."\n"..debug.traceback()end)
if not J0 then pcall(function()warn("SAB "..ce.." ERROR: "..tostring(pt))end)jC("ERROR while starting - see the red box")
pcall(function()setclipboard("SAB "..ce.." ERROR: "..tostring(pt))end)pcall(function()local yV=(type(getgenv)=="function"and getgenv())or _G
if type(yV.SAB_KILL)=="function"then yV.SAB_KILL()end for Nc,J1 in ipairs({"SABFarmGui","SABToggle"})do local yW=K.PlayerGui:FindFirstChild(J1)
if yW then yW:Destroy()end end end)pcall(function()local gh=Instance.new("ScreenGui")gh.Name="SABError"gh.ResetOnSpawn=false
gh.DisplayOrder=1000 local a7=Instance.new("TextBox")a7 .Size=UDim2 .new(0,340,0,170)a7 .Position=UDim2 .new(0,10,0,50)
a7 .BackgroundColor3=Color3 .fromRGB(90,20,20)a7 .TextColor3=Color3 .new(1,1,1)a7 .TextSize=11 a7 .TextWrapped=true
a7 .ClearTextOnFocus=false a7 .TextXAlignment=Enum.TextXAlignment.Left a7 .TextYAlignment=Enum.TextYAlignment.Top
a7 .Text="SAB "..ce.." failed to start. Send this text:\n"..tostring(pt)a7 .Parent=gh gh.Parent=K:WaitForChild("PlayerGui")
end)end

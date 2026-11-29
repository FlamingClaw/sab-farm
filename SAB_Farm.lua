local ce="v32"local pn=game:GetService("Players")local K=pn.LocalPlayer or pn.PlayerAdded:Wait()local function jB(yV)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="CHURN "..ce,Text=yV,Duration=6})
end)end jB("script started")local function yW()local ag=game:GetService("ReplicatedStorage")local ak=game:GetService("Workspace")
local po=game:GetService("UserInputService")local c3=(type(getgenv)=="function"and getgenv())or _G if type(c3 .SAB_KILL)=="function"then pcall(c3 .SAB_KILL)end
local z=(type(tick)=="function")and tick or os.clock local jC=(function()local yX,yY=pcall(function()return game:GetService("VirtualUser")end)return yX and yY or nil end)()
local e={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={picniccrate=true},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,
BuyGap=1.2,PlaceTries=3,PadDwell=0.7,PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,
TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,DreamAllHuge=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,
RenderBlack=true,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,Campfire=true,
Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,}local c={
alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=z(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,}local ab={name=nil,rar=nil,at=z(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}
local E={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}local j={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,
rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,ours=false,byYou=false,openedAt=0,win=nil}
local o,A,d,y,F,H,J={},{},{},{},{},{},{}local q,P={},{}local jD={}local jE,gh,d1,d2={},{},{},{}local function W(pp)jE[#jE+1]=pp return pp end
local function ah(yZ)task.wait(yZ)if not c.alive then error(jD,0)end end local function D(gi)gi=os.date("%H:%M:%S").." "..tostring(gi)
table.insert(gh,1,gi)if#gh>6 then table.remove(gh)end c.logN=(c.logN or 0)+1 d1[#d1+1]=gi if#d1>80 then table.remove(d1,1)end
end local function gj(pq)if type(pq)~="string"then return""end return(pq:lower():gsub("[^%w]",""))end local function T(y0)
local ps=gj(y0)local jF=ps:gsub("butter$","")if jF==""then jF=ps end return jF end local function aP(jG)if type(jG)~="string"then return false end
local jH=T(jG)if jH==""then return false end if q.isLimited and q.isLimited(jG)then return q.limitedHere()end
if q.want then return q.want(jH)end return e.Targets[jH]==true end local function y1(d3)d3=d3:lower()return d3:find("squishy",1,true)~=nil or d3:match("butter$")~=nil or d3:match("butter[^%a]")~=nil
end local jI={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function av(d4)if type(d4)~="number"then return"?"end
local gk=1 while math.abs(d4)>=1000 and gk<#jI do d4=d4/1000 gk=gk+1 end local y2=string.format("%.2f",d4):gsub("%.?0+$","")
return y2 ..jI[gk]end local function y3(pt)if type(pt)~="string"then return nil end local y4,d5=pt:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local jJ=tonumber(y4)if not jJ then return nil end if d5==""then return jJ end local y5={qd="qa",qn="qi"}d5=y5[d5:lower()]or d5
for y6,y7 in ipairs(jI)do if y7:lower()==d5:lower()then return jJ*1000^(y6-1)end end return nil end local function bl()
local jK=K:FindFirstChild("MoneyValue")if jK and type(jK.Value)=="number"then return jK.Value end local pu=K:GetAttribute("BoardValueMoney")
if type(pu)=="number"then return pu end local pv=K:FindFirstChild("leaderstats")if pv then for JT,y8 in ipairs({"Cash","Money","Coins"})do
local jL=pv:FindFirstChild(y8)if jL and type(jL.Value)=="number"then return jL.Value end end end end local function gl(y9)
local jM=y9:GetFullName()if c.plot then local jN=c.plot:GetFullName()if jM:sub(1,#jN)==jN then return jM:sub(#jN+2)end
end return jM end local function aq()local gm=K.Character if gm and gm:FindFirstChild("HumanoidRootPart")then
local pw=gm:FindFirstChildOfClass("Humanoid")if pw and pw.Health>0 then return gm end end end local function bG()
local jO=ak:FindFirstChild("Plots")if not jO then return nil end local function px(y_)local py=y_:FindFirstChild("Plate")
return py~=nil and py:FindFirstChild("EditStackAttachment",true)~=nil end local pz=K:GetAttribute("PlotNumber")
if pz~=nil then local jP=jO:FindFirstChild(tostring(pz))if jP and px(jP)then return jP end end for JU,pA in ipairs(jO:GetChildren())do
if px(pA)then return pA end end end local function d6(pB)local bH=pB and pB.Parent for JV=1,6 do if not bH then return nil end
if bH:IsA("BasePart")then return bH end if bH:IsA("Model")then return bH.PrimaryPart or bH:FindFirstChildWhichIsA("BasePart",true)end
bH=bH.Parent end end local function pC(pD)local jQ=pD.Parent if jQ and jQ:IsA("Attachment")then return jQ.WorldPosition end
local pE=d6(pD)return pE and pE.Position end local function pF()local c4=c.plot and c.plot:FindFirstChild("Plate")
if not c4 then return nil end if c4:IsA("BasePart")then return c4 .Position end if c4:IsA("Model")then return c4:GetPivot().Position end
local pG=c4:FindFirstChildWhichIsA("BasePart",true)return pG and pG.Position end local function pH()local jR={}
local pI=c.plot and c.plot:FindFirstChild("WaxStations")if pI then for JW,za in ipairs(pI:GetChildren())do local pJ=za:FindFirstChild("SquishyPlaceHolder")
local jS=pJ and pJ:FindFirstChild("PlacePrompt")if jS and jS:IsA("ProximityPrompt")then jR[#jR+1]=jS end end end
return jR end local function gn()local pK,jT=pH(),0 for JX,zb in ipairs(pK)do if zb.Enabled then jT=jT+1 end end
local jU=#pK local jV=K:GetAttribute("WaxStations")if type(jV)=="number"and jV>jU then jU=jV end return jT,jU
end local function zc()local pL=aq()local pM=pL and pL.HumanoidRootPart.Position local jW,pN for JY,jX in ipairs(pH())do
if jX.Enabled then local pO=pC(jX)local pP=(pO and pM)and(pO-pM).Magnitude or 1e9 if not jW or pP<pN then jW,pN=jX,pP end
end end return jW end local function pQ()local go=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not go then return nil end local pR=go:FindFirstChild("BuyPromptAttachment")local gp=(pR and pR:FindFirstChild("BuyPrompt"))or go:FindFirstChild("BuyPrompt",true)
if gp and gp:IsA("ProximityPrompt")and gp:IsDescendantOf(go)then return gp end end local pS={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local zd={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local al={order={},price={},dirty=false}local M={seen={},at=0,boxes={},built=0}local ae={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local jY="SAB_order.txt"local function gq()if not al.dirty or type(writefile)~="function"then return end local aG={}
for ze,zf in pairs(al.price)do aG[#aG+1]="P|"..ze.."|"..string.format("%.0f",zf)end for zg,zh in pairs(al.order)do aG[#aG+1]="O|"..zg.."|"..table.concat(zh,",")end
if j.learned and j.enc then aG[#aG+1]="M|mode|"..tostring(j.learned.mode or"")for zi,gr in ipairs(j.learned.seq)do
local pT={}for pU=1,gr.n do pT[pU]=j.enc(gr.args[pU])end aG[#aG+1]=("A|%d|%s|%d|%s"):format(zi,gr.m,gr.n,table.concat(pT,";"))
end end local function jZ(zj,zk,gs)local pV={}for pW=1,gs.n do pV[pW]=j.enc(gs.args[pW])end aG[#aG+1]=("R|%d|%s|%s|%d|%s"):format(zk,zj,gs.m,gs.n,table.concat(pV,";"))
end if j.enc then for zl,zm in ipairs(E.rec.rules)do jZ("rules",zl,zm)end if E.rec.on then jZ("on",0,E.rec.on)end
if E.rec.off then jZ("off",0,E.rec.off)end end for JZ,d7 in pairs(M.seen)do aG[#aG+1]=("K|%s|%s|%s|%s"):format(d7 .name,d7 .title or"",d7 .rar or"",d7 .price and string.format("%.0f",d7 .price)or"")
end if pcall(writefile,jY,table.concat(aG,"\n"))then al.dirty=false end end local function zn()if type(isfile)~="function"or type(readfile)~="function"then return end
local zo,zp=pcall(isfile,jY)if not(zo and zp)then return end local zq,pX=pcall(readfile,jY)if not(zq and type(pX)=="string")then return end
for zr in pX:gmatch("[^\n]+")do local c5,c6,bm=zr:match("^(%a)|([^|]+)|(.*)$")if c5=="P"then al.price[c6]=tonumber(bm)
elseif c5=="M"then j.loadMode=(bm~=""and bm~="nil")and bm or nil elseif c5=="A"and j.dec then local pY=tonumber(c6)
local pZ,gt,zs=bm:match("^([^|]+)|(%d+)|(.*)$")if pY and pZ then gt=tonumber(gt)local p0,gu={},0 for zt in(zs..";"):gmatch("([^;]*);")do
gu=gu+1 if gu<=gt then p0[gu]=j.dec(zt)end end j.loadSeq=j.loadSeq or{}j.loadSeq[pY]={m=pZ,n=gt,args=p0}end elseif c5=="R"and j.dec then
local p1=tonumber(c6)local gv,zu,gw,zv=bm:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if p1 and gv then gw=tonumber(gw)
local p2,gx={},0 for zw in(zv..";"):gmatch("([^;]*);")do gx=gx+1 if gx<=gw then p2[gx]=j.dec(zw)end end local j0={m=zu,n=gw,args=p2}
if gv=="rules"then E.rec.rules[p1]=j0 elseif gv=="on"then E.rec.on=j0 elseif gv=="off"then E.rec.off=j0 end end
elseif c5=="K"then local p3,p4,zx=bm:match("^([^|]*)|([^|]*)|(.*)$")M.seen[M.key(c6)]={name=c6,title=p3~=""and p3 or nil,
rar=p4~=""and p4 or nil,price=tonumber(zx)}elseif c5=="O"and bm~=""then local gy={}for zy in bm:gmatch("[^,]+")do gy[#gy+1]=zy end
if#gy>0 then al.order[c6]=gy end end end end local function zz(gz)if type(gz)~="table"then return end local cf,p5=gz.rarity,gz.contents
if type(cf)~="string"or cf==""or type(p5)~="table"then return end local d8={}for J0,gA in ipairs(p5)do if type(gA)=="table"and type(gA.butter)=="string"then
d8[#d8+1]={n=gA.butter,ch=tonumber(gA.chance)or 0}end end if#d8==0 then return end table.sort(d8,function(zA,zB)return zA.ch>zB.ch end)
local d9,d_={},false for zC,zD in ipairs(d8)do d9[zC]=zD.n end local j1=al.order[cf]if not j1 or#j1~=#d9 then d_=true end
if not d_ then for p6=1,#d9 do if j1[p6]~=d9[p6]then d_=true break end end end al.order[cf]=d9 local j2=tonumber(gz.price)
if j2 and al.price[cf]~=j2 then al.price[cf]=j2 d_=true end if d_ then al.dirty=true ae.at=0 D("learned the "..cf.." order from its crate")
end end local function c7(zE,zF)local zG=zE:FindFirstChild(zF,true)local zH,j3=pcall(function()return zG.Text end)
return(zH and type(j3)=="string"and j3~="")and j3 or nil end local function am(p7)return ae.pretty[p7]or p7 end
M.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function M.key(zI)return gj(zI or"")end
function M.learn(bn)if type(bn)~="table"or type(bn.name)~="string"then return end local j4=M.key(bn.name)local bo=M.seen[j4]or{}
local zJ=(M.seen[j4]==nil)or(tonumber(bn.price)and bo.price~=tonumber(bn.price))bo.name,bo.title=bn.name,bn.title or bo.title
bo.rar,bo.price=bn.rarity or bo.rar,tonumber(bn.price)or bo.price M.seen[j4]=bo if zJ then M.at,al.dirty=z(),true end
end function M.wanted(p8)if p8==nil then return false end local j5=M.key(p8)return e.CrateTicks[j5]==true or(e.BestCrate and q.bestCrate~=nil and(j5==q.bestCrate or j5==q.bestCrateTitle))
end function M.list()local c8={}for zK,gB in ipairs(M.base)do c8[M.key(gB[1])]={name=gB[1],title=gB[2],rar=gB[3],i=zK}end
for J1,ea in ipairs(ae.rarOrder)do local p9=false for J2,zL in pairs(c8)do if zL.rar==ea then p9=true break end end
if not p9 and ea~="?"then local p_=ea:gsub("[^%w]","").."Crate"c8[M.key(p_)]={name=p_,title=ea.." Crate",rar=ea,i=50,guess=true}
end end for qa,gC in pairs(M.seen)do local a8=c8[qa]or{i=100}a8 .name,a8 .title,a8 .rar=gC.name or a8 .name,gC.title or a8 .title,gC.rar or a8 .rar
a8 .price,a8 .guess=gC.price or a8 .price,nil c8[qa]=a8 end local eb,gD={},{}for zM,zN in ipairs(pS)do eb[zN]=zM end
for zO,qb in ipairs(ae.rarOrder)do eb[qb]=eb[qb]or(20+zO)end for zP,ec in pairs(c8)do ec.k=zP ec.price=ec.price or al.price[ec.rar or""]
gD[#gD+1]=ec end table.sort(gD,function(cg,cj)if cg.price and cj.price and cg.price~=cj.price then return cg.price<cj.price end
local qc,qe=eb[cg.rar or""]or 99,eb[cj.rar or""]or 99 if qc~=qe then return qc<qe end if(cg.i or 100)~=(cj.i or 100)then return(cg.i or 100)<(cj.i or 100)end
return cg.k<cj.k end)return gD end local function zQ()local qf=ag:FindFirstChild("Assets")local qg=qf and qf:FindFirstChild("Squishies")
if not qg then return false end local j6,qh,c9={},{},{}local gE=0 for J3,gF in ipairs(qg:GetChildren())do local ed=T(gF.Name)
if ed~=""and not j6[ed]then local gG=c7(gF,"RarityText")or"?"j6[ed]=gG qh[ed]=c7(gF,"NameText")or gF.Name c9[gG]=c9[gG]or{}
table.insert(c9[gG],ed)gE=gE+1 end end if gE==0 then return false end for qi,zR in pairs(c9)do local qj=al.order[qi]or zd[qi]
local j7={}if qj then for zS,zT in ipairs(qj)do j7[T(zT)]=zS end end table.sort(zR,function(qk,ql)local j8,j9=j7[qk],j7[ql]
if j8 and j9 then return j8<j9 end if j8 then return true end if j9 then return false end return am(qk)<am(ql)
end)end local j_={}for zU,zV in ipairs(pS)do j_[zV]=zU end local gH,ck={},{}for zW in pairs(c9)do gH[#gH+1]=zW end
pcall(function()for zX,zY in ipairs(require(ag.Modules.SquishyRNG).Keys)do ck[zY]=zX end end)table.sort(gH,function(c_,da)
if ck[c_]and ck[da]and ck[c_]~=ck[da]then return ck[c_]<ck[da]end local ka,kb=al.price[c_],al.price[da]if ka and kb and ka~=kb then return ka<kb end
local kc,kd=j_[c_],j_[da]if kc and kd then return kc<kd end if kc then return true end if kd then return false end
return c_<da end)ae.rar,ae.pretty,ae.members,ae.rarOrder,ae.n,ae.at=j6,qh,c9,gH,gE,z()return true end local function ke()
if ae.at==0 or(z()-ae.at)>120 then pcall(zQ)end return ae.n>0 end local function zZ(z0)local qm=T(z0)return ae.rar[qm]or(ab.name and T(ab.name)==qm and ab.rar)or"?"
end local function z1()local gI={}local z2=((e.Best or 0)>0 and next(q.best or{}))and q.best or e.Targets for z3,z4 in pairs(z2)do if z4 then gI[#gI+1]=am(z3)end end
table.sort(gI)return gI end local ar={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..K.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function qo()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function gJ(qp)if type(makefolder)~="function"then return end local z5,z6=pcall(isfolder,qp)if not(z5 and z6)then pcall(makefolder,qp)end
end local function ee(qq)if type(isfile)~="function"or type(readfile)~="function"then return nil end local z7,z8=pcall(isfile,qq)
if not(z7 and z8)then return nil end local z9,z_=pcall(readfile,qq)return z9 and z_ or nil end local function gK(Aa,Ab)
if type(writefile)~="function"then return false end return(pcall(writefile,Aa,Ab))end local function qr(Ac)local ef={}
if type(listfiles)~="function"then return ef end local Ad,qs=pcall(listfiles,Ac)if not Ad or type(qs)~="table"then return ef end
for J4,Ae in ipairs(qs)do ef[#ef+1]=tostring(Ae)end return ef end local function qt()local gL={}for J5,Af in ipairs(qr(ar.cfg))do
local qu=Af:match("([^/\\]+)%.txt$")if qu then gL[#gL+1]=qu end end table.sort(gL)return gL end local function Ag()
local ac={"V|1"}ac[#ac+1]="N|Every|"..tostring(e.Every)ac[#ac+1]="N|GlazeLead|"..tostring(e.GlazeLead)ac[#ac+1]="N|FpsCap|"..tostring(e.FpsCap)
ac[#ac+1]="N|MemLimit|"..tostring(e.MemLimit)ac[#ac+1]="N|Best|"..tostring(e.Best or 0)for J6,qv in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ac[#ac+1]="S|"..qv.."|"..e[qv]end
do local gM={}for Ah,gN in pairs(e.Pets)do local qw=(gN.b and"b"or"")..(gN.g and"g"or"")..(gN.w and"w"or"")..(tonumber(gN.f)==-1 and"k"or"")
if qw~=""then gM[#gM+1]=Ah.."|"..qw end end table.sort(gM)ac[#ac+1]="P|-"for J7,Ai in ipairs(gM)do ac[#ac+1]="P|"..Ai end
end for J8,qx in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ac[#ac+1]="B|"..qx.."|"..(e[qx]and"1"or"0")end local kf=K:GetAttribute("AutoRollRules")if type(kf)=="string"and kf~=""then e.ARrules,e.ARstop=kf,tostring(K:GetAttribute("AutoRollStop")or"")end
if e.ARrules~=""then ac[#ac+1]="S|rules|"..e.ARrules ac[#ac+1]="S|stop|"..e.ARstop end if c.winPos then ac[#ac+1]=("W|%d|%d"):format(c.winPos[1],c.winPos[2])end
if c.togPos then ac[#ac+1]=("G|%d|%d"):format(c.togPos[1],c.togPos[2])end for J9,kg in ipairs({{"T",e.Targets},{"K",e.CrateTicks}})do
local gO={}for Aj,Ak in pairs(kg[2])do if Ak then gO[#gO+1]=Aj end end table.sort(gO)ac[#ac+1]=kg[1].."|-"for J_,Al in ipairs(gO)do ac[#ac+1]=kg[1].."|"..Al end
end return table.concat(ac,"\n")end local function Am(kh)if type(kh)~="string"or kh==""then return false end local qy,qz,qA,qB,eg={},false,{},false,nil
for An in kh:gmatch("[^\n]+")do local aH,ai,aB=An:match("^(%a)|([^|]*)|?(.*)$")if aH=="N"and ai=="Every"then local ki=tonumber(aB)
if ki and ki>=1 then e.Every=math.floor(ki)end elseif aH=="N"and(ai=="FpsCap"or ai=="MemLimit")then local kj=tonumber(aB)
if kj and kj>=0 then e[ai]=math.floor(kj)end elseif aH=="N"and ai=="Best"then local gP=tonumber(aB)if gP and gP>=0 and gP<=4 then e.Best=math.floor(gP)end
elseif aH=="N"and ai=="GlazeLead"then local gQ=tonumber(aB)if gQ and gQ>=5 and gQ<=600 then e.GlazeLead=math.floor(gQ)end
elseif aH=="S"and(ai=="TeamNormal"or ai=="TeamFull"or ai=="TeamGlaze"or ai=="TeamWax")then e[ai]=aB elseif aH=="P"and ai~=""then
if not eg then eg={}end if ai~="-"and aB~=""then eg[ai]={b=aB:find("b",1,true)and true or nil,g=aB:find("g",1,true)and true or nil,
w=aB:find("w",1,true)and true or nil,f=aB:find("k",1,true)and-1 or nil}end elseif aH=="B"then if e[ai]~=nil then e[ai]=(aB=="1")end
elseif aH=="S"and ai=="rules"then e.ARrules=aB elseif aH=="S"and ai=="stop"then e.ARstop=aB elseif aH=="W"then
c.winPos={tonumber(ai)or 10,tonumber(aB)or 44}elseif aH=="G"then c.togPos={tonumber(ai)or 10,tonumber(aB)or 300}
elseif aH=="T"and ai~=""then if ai~="-"then qy[ai]=true end qz=true elseif aH=="K"and ai~=""then if ai~="-"then qA[ai]=true end
qB=true end end if qz then e.Targets=qy end if qB then e.CrateTicks=qA end if eg then e.Pets=eg end return true
end local function eh(db)if not qo()then return false,"this executor cannot write files"end db=(db or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")
if db==""then return false,"give the config a name"end gJ(ar.dir)gJ(ar.cfg)if not gK(ar.cfg.."/"..db..".txt",Ag())then return false,"could not write the file"end
c.config=db return true,db end local function kk(gR)local qC=ee(ar.cfg.."/"..gR..".txt")if not qC then return false,"no config called "..tostring(gR)end
if not Am(qC)then return false,"that config looks empty"end c.config=gR return true,gR end local function kl(qD)
gJ(ar.dir)gK(ar.auto,qD or"")c.autoload=qD end local function Ao()if c.selfPath then return c.selfPath end local gS
for Ka,Ap in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",ar.dir})do for Kb,qE in ipairs(qr(Ap))do local km=qE:lower()
if km:sub(-4)==".lua"and(km:find("sab_farm",1,true)or km:find("sab farm",1,true))then gS=gS or qE end end end
c.selfPath=gS return gS end ar.stub=[[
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
local function Aq()if not qo()then return false,"this executor cannot write files"end gJ("autoexec")if not gK(ar.exec,ar.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local gT=(function()local Ar,As=pcall(function()return game:GetService("TeleportService")end)return Ar and As or nil end)()
local function qF()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local At=queueonteleport or queue_on_teleport return(pcall(At,ar.stub))end local function ei(Au)if c.rejoining then return end
c.rejoining=true D("REJOIN ("..Au..")")pcall(gq)if c.autoload then pcall(eh,c.autoload)end local Av=qF()D(Av and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for Kc=1,30 do if not gT then break end pcall(function()gT:Teleport(game.PlaceId,K)end)task.wait(10)
end end)end local function Aw()local Ax,qG=pcall(function()return game:GetService("GuiService")end)if Ax and qG then
pcall(function()W(qG.ErrorMessageChanged:Connect(function()if e.Rejoin then ei("roblox error message")end end))
end)end pcall(function()local qH=game:GetService("CoreGui")local qI=qH and qH:WaitForChild("RobloxPromptGui",15)
local qJ=qI and qI:WaitForChild("promptOverlay",15)if qJ then W(qJ.ChildAdded:Connect(function(Ay)if e.Rejoin and tostring(Ay.Name):lower():find("errorprompt",1,true)then ei("disconnect prompt")end
end))end end)if gT then pcall(function()W(gT.TeleportInitFailed:Connect(function()c.rejoining=false if e.Rejoin then task.delay(5,function()ei("teleport retry")end)end
end))end)end end local function qK(Az)local qL=c.plot and c.plot:FindFirstChild(Az)if not qL then return nil,false end
for Kd,kn in ipairs(qL:GetChildren())do if kn:IsA("Model")or kn:IsA("BasePart")then return kn,true end end return nil,true
end local function cl()local bI=qK("RolledSquishy")if not bI then return nil end return{model=bI,name=bI.Name,pretty=c7(bI,"NameText")or am(T(bI.Name)),
rar=c7(bI,"RarityText")or zZ(bI.Name),price=c7(bI,"PriceText")}end local function qM(ko)return type(ko)=="string"and(ae.rar[T(ko)]~=nil or y1(ko))
end local function ad()local kp=qK("SquishyEquipped")if kp then c.carrySrc,j.heldAt="model",z()return kp.Name,kp end
local qN=K.Character if qN then for Ke,ej in ipairs(qN:GetDescendants())do if(ej:IsA("Model")or ej:IsA("Tool"))and qM(ej.Name)then
c.carrySrc,j.heldAt="character",z()return ej.Name,ej end end end local gU=K:GetAttribute("SquishyEquipped")if type(gU)=="string"and gU~=""and qM(gU)and z()>=(c.carryBlind or 0)then
c.carrySrc="attribute"return gU,nil end c.carrySrc=nil end local function Kf()local Kg,AA=ad()return AA end local function cm()
local ek=cl()local gV=ek and y3(ek.price)local gW=bl()if gV and gW and gW<gV then return gW,gV end if ek and type(ek.price)=="string"and ek.price:find("%d")and not gV then return gW or 0,math.huge end
end local function cn(AB)d2[#d2+1]=os.date("%H:%M:%S").." "..AB if#d2>40 then table.remove(d2,1)end end local function AC(co,gX)
if type(co)~="string"then return end cn(("Roll(%s,%s)"):format(co,tostring(gX)))if co:lower():find("crate",1,true)then
j.rolled,j.rolledAt=co,z()return end ab.seq=ab.seq+1 ab.name,ab.at=co,z()ab.rar=type(gX)=="string"and gX or nil
c.rolls=c.rolls+1 if aP(co)then D(("ROLL %s [%s] = TARGET"):format(co,tostring(gX)))end end local function AD(cp)
if type(cp)~="table"then return end local gY=cp.butter or cp.itemName if type(gY)~="string"then return end c.gifts=c.gifts+1
ab.gift,ab.giftAt=gY,z()if type(cp.giftId)=="string"then local qO=ag:FindFirstChild("Remotes")local qP=qO and qO:FindFirstChild("GiftThanks")
if qP then pcall(function()qP:FireServer(cp.giftId)end)end end cn("Gift("..gY.." from "..tostring(cp.fromName)..")")
D(("GIFT from %s: %s - it will not be waxed"):format(tostring(cp.fromName),gY))end local function AE()local qQ=ag:WaitForChild("Remotes",30)
if not c.alive then return end if not qQ then D("Remotes folder missing - no roll events")return end W(K:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local qR=K:GetAttribute("SquishyEquipped")if type(qR)=="string"and qR~=""then j.heldAt=z()end end))local AK={
SquishyRollAnimation=AC,InitSquishy=function(qS)ab.init,ab.initAt=tostring(qS),z()cn("Init("..tostring(qS)..")")end,
CrateUpdate=function(dc,qT)pcall(zz,dc)pcall(M.learn,dc)if type(dc)=="table"then local AF=qT==true or(j.rolled~=nil and z()-j.rolledAt<15)or j.waiting
if not AF then return end local AG=not j.waiting local AH=j.on j.waiting,j.data,j.at=true,dc,z()j.on=(qT==true)
j.title=tostring(dc.title or dc.name or"crate")if j.on and not AH then j.openedAt,j.byYou=z(),not j.ours if j.onShow then task.spawn(j.onShow)end
end if j.on then cn("CrateWindow open("..j.title..")")elseif AG then cn("Crate waiting("..j.title..")")D(j.title.." is waiting on your stand")
end else if j.waiting then cn("Crate gone")end j.on,j.waiting,j.data,j.prompt=false,false,nil,nil local AI=j.byYou
j.summonFails,j.ours,j.byYou=0,false,false if j.onGone then task.spawn(j.onGone,AI)end if j.classify then local AJ=z()
task.spawn(function()pcall(j.classify,AJ)end)end end end,GiftReceived=AD,}for gZ,AL in pairs(AK)do local kq=qQ:FindFirstChild(gZ)
if kq and kq:IsA("RemoteEvent")then W(kq.OnClientEvent:Connect(AL))elseif gZ~="CrateUpdate"and gZ~="GiftReceived"then D("remote "..gZ.." missing")end
end end local function kr()local cq=cl()if cq then if aP(cq.name)then return{state="match",shown=cq.pretty,src="pad",info=cq}
end return{state="skip",info=cq,level="idle",text=("on pad: %s [%s] - not ticked"):format(cq.pretty,tostring(cq.rar))}
end if ab.name and(z()-ab.at)<4 then if aP(ab.name)then return{state="match",shown=am(T(ab.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(am(T(ab.name)),tostring(ab.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function g0(AM,AN,AO,AP)
local g1=RaycastParams.new()g1 .FilterType=Enum.RaycastFilterType.Exclude local ks={K.Character}for Kh,AQ in ipairs(AP or{})do ks[#ks+1]=AQ end
g1 .FilterDescendantsInstances=ks pcall(function()g1 .RespectCanCollide=true end)local qU=ak:Raycast(Vector3 .new(AM,AN+4,AO),Vector3 .new(0,-30,0),g1)
return qU and qU.Position or nil end local function dd(qV)local qW=qV:FindFirstChildOfClass("Humanoid")return((qW and qW.HipHeight)or 2)+qV.HumanoidRootPart.Size.Y/2+0.2
end local function kt(AS,AT)local ku=AS:FindFirstChildOfClass("Humanoid")local AU=z()while z()-AU<AT do if ku and(ku.FloorMaterial~=Enum.Material.Air or ku.SeatPart)then return true end
ah(0.05)end return false end local function aE(AV,kv,kw)local qX=AV.HumanoidRootPart qX.AssemblyLinearVelocity=Vector3 .new(0,0,0)
qX.CFrame=kw and CFrame.new(kv,Vector3 .new(kw.X,kv.Y,kw.Z))or CFrame.new(kv)end local function cr(bp,qY)local cs=aq()
if not cs or not bp then return false end local bJ=bp.Position local g2=math.clamp(math.max(bp.Size.X,bp.Size.Z)/2+2.2,3,7)
local qZ=(qY and qY.MaxActivationDistance)or 10 if g2>qZ-2 then g2=math.max(2.5,qZ-2)end local el={}local function ct(em)
em=Vector3 .new(em.X,0,em.Z)if em.Magnitude>0.05 then el[#el+1]=em.Unit end end local q0=pF()if q0 then ct(q0-bJ)end
ct(bp.CFrame.LookVector)ct(-bp.CFrame.LookVector)ct(bp.CFrame.RightVector)ct(-bp.CFrame.RightVector)ct(cs.HumanoidRootPart.Position-bJ)
if#el==0 then ct(Vector3 .new(0,0,1))end local AW,g3=dd(cs),false for Ki,AX in ipairs(el)do local g4=bJ+AX*g2
local kx=g0(g4 .X,bJ.Y,g4 .Z,{bp})if kx and math.abs(kx.Y-bJ.Y)<14 then aE(cs,Vector3 .new(g4 .X,kx.Y+AW,g4 .Z),bJ)
if kt(cs,0.7)then g3=true break end end end if not g3 then aE(cs,bJ+el[1]*g2+Vector3 .new(0,3,0),bJ)g3=kt(cs,1)
end ah(0.12)return g3 end local function q1(en)if not en.Parent or not en.Enabled then return false end pcall(function()en:InputHoldBegin()end)
ah(math.max(en.HoldDuration,0)+0.08)pcall(function()en:InputHoldEnd()end)return true end local function ao(q2,AY)
local AZ=z()while z()-AZ<AY do if q2()then return true end ah(0.05)end return q2()end local function eo(de,A0,q3,A1)
local A2=c.zapFirst and{"zap","hold"}or{"hold","zap"}for A3,ky in ipairs(A2)do if A3==2 and(A1 or not(de.Parent and de.Enabled and(not q3 or q3())))then break end
local kz if ky=="hold"then kz=q1(de)else kz=type(fireproximityprompt)=="function"and de.Parent~=nil and de.Enabled and pcall(fireproximityprompt,de)end
if kz and ao(A0,1.2)then c.zapFirst=(ky=="zap")return true,ky end end return false end local function q4(kA)local bK=pQ()
if not bK or not bK.Enabled then D("buy: nothing on the pad")return false end do local q5,q6=cm()if q5 then c.cashFails=(c.cashFails or 0)+1
c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("not buying: have $%s, price %s"):format(av(q5),q6==math.huge and"unreadable"or("$"..av(q6))))
return false end end local kB=d6(bK)if not kB then D("buy: pad part missing")return false end c.lastBuyAt=z()
local A4,q7=ab.seq,bl()local q8=aq()local A5=q8 and(q8 .HumanoidRootPart.Position-kB.Position).Magnitude>12 cr(kB,bK)
if A5 then ah(0.4)end if not bK.Enabled then D("buy aborted: pad emptied")return false end local df=kr()if not kA and df.state~="match"then
D("buy aborted: "..(df.text or"pad changed"))c.matchSince=nil return false end local kC=df.info and df.info.name or(df.state=="match"and ab.name)or nil
local function A6()return bK.Enabled and ad()==nil and(kA or kr().state=="match")end local A7,A8=eo(bK,function()
return ad()~=nil or((not bK.Enabled)and(kA or ab.seq==A4))end,A6,cm()~=nil)if A7 then ao(function()return ad()~=nil end,0.8)
local ep=ad()local q9=bl()c.holding,c.bought,c.cashFails,c.buyMiss=true,c.bought+1,0,0 c.matchSince=nil ab.name,ab.rar,ab.at=nil,nil,z()
D(("BOUGHT %s%s via %s"):format(ep and am(T(ep))or(df.shown or"?"),(q7 and q9)and(" for $"..av(q7-q9))or"",A8))
if ep and kC and T(ep)~=T(kC)then D(("note: picked up %s, not %s"):format(ep,kC))end return true end local g5=cl()
if cm()then c.cashFails=c.cashFails+1 c.noCashUntil=z()+math.min(8*2^(c.cashFails-1),60)D(("BUY REFUSED: cash short - have $%s, price %s"):format(av(bl()),(g5 and g5 .price)or"?"))
else c.buyMiss=(c.buyMiss or 0)+1 c.noCashUntil=z()+(c.buyMiss<=3 and 1 or 6)D(("buy did not go through (%s, try %d) - again in %ds"):format(g5 and g5 .price or"?",c.buyMiss,c.buyMiss<=3 and 1 or 6))
end return false end local function q_()local eq=ad()if not eq then c.holding=false D("place: hands are empty")
return false end if not aP(eq)then D(("REFUSED TO WAX %s - it is not ticked"):format(am(T(eq))))return false end
for Kj=1,e.PlaceTries do local bL=zc()if not bL then D("place: no free station")break end local ra=d6(bL)if ra then
cr(ra,bL)local rb=ad()if not rb then c.holding=false D("place: hands emptied on the way")return false end if not aP(rb)then D("place: what I carry changed, not waxing it")return false end
if bL.Enabled then local A9,A_=eo(bL,function()return not bL.Enabled end,function()return bL.Enabled end)if A9 then
c.holding,c.placed,c.placeFails=false,c.placed+1,0 c.carryBlind,c.attrStale=z()+2.5,0 ab.name,ab.rar,ab.at=nil,nil,z()
D(("WAXED %s #%d at %s via %s"):format(am(T(eq)),c.placed,bL.Parent.Parent.Name,A_))if q.placed then pcall(q.placed,eq)end
return true end end end ah(0.25)end c.placeFails=c.placeFails+1 if ad()==nil then c.holding=false end D("PLACE FAILED ("..c.placeFails..")")
if c.placeFails>=2 then c.capHit,c.running,c.capAt=true,false,z()c.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(ad()))D(c.capMsg)end return false end function A.place()local Ba=z()while c.alive and A.editing and z()-Ba<25 do ah(0.2)end
if e.Teams and e.TeamWax~=""then A.placing=true local Bb=z()while c.alive and A.current()~=e.TeamWax and z()-Bb<5 do ah(0.1)end
if A.current()==e.TeamWax then ah(0.3)else D("wax team did not come on in time - placing anyway")end end local Bc,rc=pcall(q_)
A.placing=false if not Bc then error(rc,0)end return rc end local function rd(rf)return type(rf)=="string"and rf:lower():find("crate",1,true)~=nil
end local Bd={SABFarmGui=1,SABToggle=1,SABError=1}local function kD(Be)local bM=Be while bM do if Bd[bM.Name]then return false end
if bM:IsA("ScreenGui")then local Bf,Bg=pcall(function()return bM.Enabled end)return(not Bf)or Bg~=false end if bM:IsA("GuiObject")and not bM.Visible then return false end
bM=bM.Parent end return false end local function g6(g7)local dg=""pcall(function()if g7:IsA("TextButton")then dg=g7 .Text end end)
if not dg:find("%a")then for Kk,g8 in ipairs(g7:GetDescendants())do if(g8:IsA("TextLabel")or g8:IsA("TextButton"))and g8 .Text:find("%a")then dg=g8 .Text break end
end end if not dg:find("%a")then dg=g7 .Name end return(dg:lower():gsub("[^%a]",""))end local function Bh()local er,es
local rg=K:FindFirstChildOfClass("PlayerGui")if not rg then return nil,nil end for Kl,et in ipairs(rg:GetDescendants())do
if et:IsA("GuiButton")and kD(et)then local kE=g6(et)if kE:sub(1,4)=="open"and not kE:find("shop",1,true)then er=er or et end
if kE:sub(1,7)=="discard"then es=es or et end end end if er and es then return er,es end if j.on then return er,es end
return nil,nil end local kF=(function()local Bi,Bj=pcall(function()return game:GetService("VirtualInputManager")end)return Bi and Bj or nil end)()
local function rh(bq,kG)local kH={}local function ri(Bk)kH[#kH+1]=Bk end if c.tapWay then ri(c.tapWay)end for Km,rj in ipairs({"touch","conn","signal"})do
if rj~=c.tapWay then ri(rj)end end local function rk(Bl,...)local Bm,kI=pcall(getconnections,Bl)if not(Bm and type(kI)=="table"and#kI>0)then return false end
local rl,Bn,Bo=false,{...},select("#",...)for Kn,Bp in ipairs(kI)do if pcall(function()Bp:Fire(table.unpack(Bn,1,Bo))end)then rl=true end
end return rl end local function rm()local rn=Vector3 .new(0,0,0)pcall(function()local ro,rp=bq.AbsolutePosition,bq.AbsoluteSize
rn=Vector3 .new(ro.X+rp.X/2,ro.Y+rp.Y/2,0)end)local kJ={Position=rn,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()kJ.UserInputType=Enum.UserInputType.Touch end)pcall(function()kJ.UserInputState=Enum.UserInputState.End end)
return kJ end for Ko,br in ipairs(kH)do local eu=false if br=="conn"and type(getconnections)=="function"then if rk(bq.MouseButton1Click)then
eu=true if ao(kG,1.5)then c.tapWay=br return true,br end end eu=rk(bq.Activated,rm(),1)elseif br=="signal"and type(firesignal)=="function"then
if pcall(firesignal,bq.MouseButton1Click)then if ao(kG,1.5)then c.tapWay=br return true,br end end eu=pcall(firesignal,bq.Activated,rm(),1)
elseif br=="touch"and kF then eu=pcall(function()local rq,rr=bq.AbsolutePosition,bq.AbsoluteSize local rs=0 local rt=bq:FindFirstAncestorWhichIsA("ScreenGui")
local Bq,Br=pcall(function()return rt and rt.IgnoreGuiInset end)if not(Bq and Br)then pcall(function()rs=game:GetService("GuiService"):GetGuiInset().Y end)
end local ru,rv=rq.X+rr.X/2,rq.Y+rr.Y/2+rs kF:SendMouseButtonEvent(ru,rv,0,true,game,1)task.wait(0.06)kF:SendMouseButtonEvent(ru,rv,0,false,game,1)
end)end if eu and ao(kG,1.5)then c.tapWay=br return true,br end end return false end j.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function kK(rw)local ev=rw.Parent while ev and ev~=c.plot do if j.NOT[ev.Name]then return false end ev=ev.Parent
end local kL=(rw.ActionText or""):lower()if kL:find("roll",1,true)or kL:find("place",1,true)or kL:find("sell",1,true)then return false end
return true end local function rx()if j.prompt and j.prompt.Parent and j.prompt.Enabled then return j.prompt end
if not c.plot then return nil end local ry=c.plot:FindFirstChild("CrateStand")local ew if ry then for Kp,g9 in ipairs(ry:GetDescendants())do
if g9:IsA("ProximityPrompt")and g9 .Enabled and kK(g9)then ew=g9 break end end end if not ew then for Kq,bN in ipairs(c.plot:GetDescendants())do
if bN:IsA("ProximityPrompt")and bN.Enabled and kK(bN)then local rz=bN:FindFirstAncestorWhichIsA("Model")local Bs=((bN.ActionText or"").." "..(bN.ObjectText or"").." "..bN.Name.." "..(rz and rz.Name or"")):lower()
if Bs:find("crate",1,true)then ew=bN break end end end end j.prompt=ew return ew end local function kM()if j.on then return true end
local ex=rx()if not ex then j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: cannot find where to open "..j.title.." - open it once by hand")
return false end local rA=d6(ex)if rA then cr(rA,ex)end j.ours=true eo(ex,function()return j.on end)if ao(function()return j.on end,3)then
j.summonFails=0 return true end j.ours=false j.summonFails=j.summonFails+1 j.lastFail=z()D("crate: pressed "..gl(ex).." but no window came up")
return false end do local function Bt(rB)local dh=rB.Parent while dh and dh:IsA("GuiObject")do local rC,rD=false,false
for Kr,ey in ipairs(dh:GetDescendants())do if ey~=rB and ey:IsA("GuiButton")and g6(ey):sub(1,7)=="discard"then rC=true end
if ey:IsA("TextLabel")then local kN=ey.Text:lower()if kN:find("crate",1,true)or kN:find("can contain",1,true)or kN:find("cost",1,true)then rD=true end
end if rC and rD then return dh end end dh=dh.Parent end end function j.findWin()if j.win and j.win.Parent then return j.win end
local rE=K:FindFirstChildOfClass("PlayerGui")if not rE then return nil end for Ks,g_ in ipairs(rE:GetDescendants())do
if g_:IsA("GuiButton")and not g_:FindFirstAncestor("SABFarmGui")and g6(g_):sub(1,4)=="open"then local kO=Bt(g_)
if kO then j.win=kO return kO end end end end local function Bu(Bv)for Kt,ha in ipairs(Bv:GetDescendants())do
if ha:IsA("GuiButton")then local rF,kP=g6(ha),ha.Name:lower()if rF=="x"or rF=="close"or kP=="x"or kP:find("close",1,true)or kP:find("exit",1,true)then return ha end
end end end j.onShow=function()j.win=nil j.findWin()end j.onGone=function(Bw)task.wait(Bw and 4 or 1.2)if j.on or j.waiting then return end
local hb=j.findWin()if not hb or not kD(hb)then return end local rG=Bu(hb)if rG and rh(rG,function()return not kD(hb)end)then return end
D("the crate window is still open - tap its X")end end local function ez(hc)if not kM()then return false end local rH=z()-(j.openedAt or 0)
if rH<0.6 then ah(0.6-rH)end local kQ=j.title local Bx,By=Bh()local rI=hc and Bx or By if not rI then j.lastFail=z()
c.crateFails=c.crateFails+1 D(("crate: no %s button found in %s"):format(hc and"Open"or"Discard",kQ))return false
end local Bz=ad()local BA,Ku=rh(rI,function()return(not j.on)or(ad()~=nil and ad()~=Bz)end)if not BA then j.lastFail=z()
c.crateFails=c.crateFails+1 D("crate: could not press "..(hc and"Open"or"Discard").." (no working tap method)")
return false end c.crateFails=0 if hc then c.crates=c.crates+1 ao(function()return ad()~=nil end,1.5)local rJ=ad()
D(("OPENED %s -> %s"):format(kQ,rJ and am(T(rJ))or"?"))else D("discarded "..kQ.." (nothing ticked in it)")end
return true end j.calls={}function j.saw(BB,...)local BC=select("#",...)j.calls[#j.calls+1]={t=z(),m=BB,n=BC,args={...},data=j.data,
crate=j.data and j.data.name,title=j.title,rar=j.data and j.data.rarity}if#j.calls>12 then table.remove(j.calls,1)end
end function j.slot(aI,bs)local bO=type(aI)if(bO=="string"or bO=="number")and type(bs.data)=="table"then for rK,kR in pairs(bs.data)do
if kR==aI and type(rK)=="string"and(type(kR)=="string"or type(kR)=="number")then return{__slot="f:"..rK}end end
end if bO=="string"then if bs.crate and aI==bs.crate then return{__slot="crate"}end if bs.title and aI==bs.title then return{__slot="title"}end
if bs.rar and aI==bs.rar then return{__slot="rarity"}end return aI end if bO=="number"or bO=="boolean"or bO=="nil"then return aI end
if bO=="table"then local rL={}for BD,rM in pairs(aI)do if type(rM)=="table"then return nil,"nested table"end local BE,rN=j.slot(rM,bs)
if rN then return nil,rN end rL[BD]=BE end return rL end local BF,BG=pcall(function()return aI:IsA("Instance")end)
if BF and BG then if aI==K then return{__slot="player"}end if c.plot and aI==c.plot then return{__slot="plot"}end
local hd=c.plot and c.plot:FindFirstChild("CrateStand")if hd and aI==hd then return{__slot="stand"}end if hd and aI.Parent==hd then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..bO..")"end function j.resolve(he)if type(he)~="table"then return he end
local aX=he.__slot if aX and aX:sub(1,2)=="f:"then return j.data and j.data[aX:sub(3)]end if aX=="crate"then return j.data and j.data.name end
if aX=="title"then return(j.data and j.data.title)or j.title end if aX=="rarity"then return j.data and j.data.rarity end
if aX=="player"then return K end if aX=="plot"then return c.plot end if aX=="stand"or aX=="model"then local kS=c.plot and c.plot:FindFirstChild("CrateStand")
if aX=="stand"or not kS then return kS end for Kv,rO in ipairs(kS:GetChildren())do if rd(rO.Name)then return rO end end
return nil end local rP={}for BH,BI in pairs(he)do rP[BH]=j.resolve(BI)end return rP end function j.classify(kT)
if j.directOff then return end local hf={}for Kw,kU in ipairs(j.calls)do if kU.t<=kT+0.05 and kT-kU.t<=6 then hf[#hf+1]=kU end
end if#hf==0 then return end if not ao(function()return(j.heldAt or 0)>=kT-1 end,2.5)then return end local eA={}
for Kx,eB in ipairs(hf)do local rQ={}for rR=1,eB.n do local BJ,rS=j.slot(eB.args[rR],eB)if rS then D("crate call has "..rS.." - keeping the button method")
return end rQ[rR]=BJ end eA[#eA+1]={m=eB.m,n=eB.n,args=rQ}end local kV=j.learned j.learned={seq=eA,mode=kV and kV.mode or nil}
al.dirty=true if not kV then D(("learned how to open crates directly (%d call%s)"):format(#eA,#eA==1 and""or"s"))end
end function j.replay()local rT=j.learned local rU=ag:FindFirstChild("Remotes")local kW=rU and rU:FindFirstChild("CrateAction")
if not(rT and kW)then return false end local rV=table.unpack or unpack j.replaying=true for Ky,eC in ipairs(rT.seq)do
local kX={}for rW=1,eC.n do kX[rW]=j.resolve(eC.args[rW])end task.spawn(function()pcall(function()if eC.m=="InvokeServer"then kW:InvokeServer(rV(kX,1,eC.n))
else kW:FireServer(rV(kX,1,eC.n))end end)end)task.wait(0.2)end j.replaying=false return true end function j.esc(BK)return(BK:gsub("[%%|;=,\n]",function(BL)return("%%%02X"):format(BL:byte())end))end
function j.enc(cu)local hg=type(cu)if hg=="string"then return"s"..j.esc(cu)end if hg=="number"then return"n"..tostring(cu)end
if hg=="boolean"then return cu and"b1"or"b0"end if hg=="nil"then return"z"end if cu.__slot then return"k"..cu.__slot end
local kY={}for BM,BN in pairs(cu)do kY[#kY+1]=j.enc(BM).."="..j.enc(BN)end return"t"..table.concat(kY,",")end
function j.dec(rX)local eD,eE=rX:sub(1,1),rX:sub(2)local function BO(BP)return(BP:gsub("%%(%x%x)",function(BQ)return string.char(tonumber(BQ,16))end))end
if eD=="s"then return BO(eE)end if eD=="n"then return tonumber(eE)end if eD=="b"then return eE=="1"end if eD=="k"then return{__slot=eE}end
if eD=="t"then local rY={}for BR in eE:gmatch("[^,]+")do local rZ,BS=BR:match("^(.-)=(.*)$")if rZ then local r0=j.dec(rZ)
if r0~=nil then rY[r0]=j.dec(BS)end end end return rY end return nil end function j.goneOrNew(BT)return function()
if not j.waiting then return true end local r1=ad()return r1~=nil and r1~=BT end end function j.near()local r2=ag:FindFirstChild("Remotes")
local kZ=r2 and r2:FindFirstChild("CrateAction")local hh=aq()local k0=c.plot and c.plot:FindFirstChild("CrateStand")
local k1=k0 and k0:FindFirstChild("Spot")if not(kZ and hh and k1)then D(("crate: cannot open %s right now (%s)"):format(tostring(j.title),
not kZ and"no CrateAction remote"or not hh and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local k2=hh.HumanoidRootPart local hi=k2 .CFrame local r3,k3=j.title,"no answer"local BU=ad()local r4=k0:FindFirstChild("Holder")
local function r5()if not r4 then return j.waiting or j.on end for Kz,BV in ipairs(r4:GetChildren())do if BV:IsA("Model")then return true end end
return false end for BW=1,3 do if not(j.waiting or j.on)or not r5()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end if(k2 .Position-k1 .Position).Magnitude>8 then cr(k1,j.prompt)end ah(0.12+0.15*BW)
local a9={}j.replaying=true task.spawn(function()a9 .ok,a9 .v=pcall(function()return kZ:InvokeServer("open")end)
a9 .done=true end)ao(function()return a9 .done end,6)j.replaying=false local cv=a9 .v if a9 .done and a9 .ok and type(cv)=="table"and cv.ok then
c.crates,j.fails,j.nearFails=c.crates+1,0,0 j.waiting,j.on,j.quietUntil=false,false,z()+4 D(("OPENED %s -> %s (no window)"):format(r3,cv.prize and am(T(tostring(cv.prize)))or"?"))
ao(function()local r6=ad()return r6~=nil and r6~=BU end,1.5)if(k2 .Position-hi.Position).Magnitude>8 then pcall(function()aE(hh,hi.Position,hi.Position+hi.LookVector)end)end
return true,"opened"end k3=(a9 .done and a9 .ok and type(cv)=="table")and tostring(cv.reason or"refused, no reason given")
or(a9 .done and("error: "..tostring(cv))or"no answer in 6s")ah(0.3)if not r5()then j.waiting,j.on,j.quietUntil=false,false,z()+4
return true,"already gone"end end j.nearFails=(j.nearFails or 0)+1 D(("crate: the server would not open %s next to the stand (%s)"):format(r3,k3))
return false,k3 end j.GIVEUP=600 function j.drop()local r7=ag:FindFirstChild("Remotes")local r8=r7 and r7:FindFirstChild("CrateAction")
local r9=c.plot and c.plot:FindFirstChild("CrateStand")local k4=r9 and r9:FindFirstChild("Spot")local r_=aq()
if k4 and r_ and(r_.HumanoidRootPart.Position-k4 .Position).Magnitude>8 then cr(k4,j.prompt)ah(0.3)end local k5,bt=false,nil
if r8 then k5,bt=pcall(function()return r8:InvokeServer("discard")end)end D(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(j.title),math.floor(j.GIVEUP/60),(k5 and type(bt)=="table"and bt.ok)and"done"or("answer: "..tostring(type(bt)=="table"and(bt.reason or bt.ok)or bt))))
j.waiting,j.on,j.quietUntil=false,false,z()+4 j.summonFails,j.nearFails,j.lastFail,j.at,j.prompt=0,0,0,nil,nil
if not(k5 and type(bt)=="table"and bt.ok)then ez(false)end end function j.smart()local k6=j.title if(j.nearFails or 0)<3 then
local BX=j.near()if BX then return true end if j.nearFails>=3 then D("opening next to the stand failed 3 times - trying the older ways")end
end local cw=j.learned if cw then local k7=ad()if j.on then j.replay()if ao(j.goneOrNew(k7),3.5)then c.crates=c.crates+1
D("OPENED "..k6 .." (direct)")return true end else if cw.mode~="window"then j.replay()if ao(j.goneOrNew(k7),3.5)then
c.crates,j.fails=c.crates+1,0 if cw.mode~="direct"then cw.mode,al.dirty="direct",true D("crates now open directly - the window never comes up")
end D("OPENED "..k6 .." (direct, no window)")return true end end if kM()then j.replay()if ao(j.goneOrNew(k7),3.5)then
c.crates,j.fails=c.crates+1,0 if cw.mode~="window"then cw.mode,al.dirty="window",true D("crates need their window up first - it shows briefly")
end D("OPENED "..k6 .." (direct, window up)")return true end end end j.fails=(j.fails or 0)+1 j.lastBad,j.learned,al.dirty=cw,nil,true
if j.fails>=3 then j.directOff=true D("direct crate opening failed 3 times - using the button for now")else D("the learned crate call did not work - back to pressing Open")
end end return ez(true)end function E.snap()return{rules=K:GetAttribute("AutoRollRules"),stop=K:GetAttribute("AutoRollStop"),
on=K:GetAttribute("AutoRollOn"),main=K:GetAttribute("AutoRoll")}end E.cache={}function E.watchCache()E.cache=E.snap()
for BY,sa in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do W(K:GetAttributeChangedSignal(sa):Connect(function()E.cache[BY]=K:GetAttribute(sa)end))
end end function E.isOn()return K:GetAttribute("AutoRollOn")==true end function E.saw(BZ,...)local hj=E.cache
local B0={m=BZ,n=select("#",...),args={...},before={rules=hj.rules,stop=hj.stop,on=hj.on,main=hj.main}}task.delay(1.5,function()
if c.alive then pcall(E.learnOne,B0)end end)end function E.learnOne(eF)local aC,eG=E.snap(),eF.before local hk=(aC.rules~=eG.rules)or(aC.stop~=eG.stop)
local sb=(aC.on~=eG.on)or(aC.main~=eG.main)if not hk and not sb then return end local sc={}for sd=1,eF.n do local aQ=eF.args[sd]
local cx=type(aQ)if cx=="string"and aQ~=""and aQ==aC.rules then aQ={__slot="rules"}elseif cx=="string"and aQ~=""and hk and aQ==aC.stop and aC.stop~=eG.stop then aQ={__slot="stop"}
elseif cx=="table"then local se={}for B1,di in pairs(aQ)do if type(di)=="table"or(type(di)=="userdata")then E.msg="Auto Roll sends something I cannot repeat"return
end se[B1]=(type(di)=="string"and di~=""and di==aC.rules)and{__slot="rules"}or di end aQ=se elseif cx~="string"and cx~="number"and cx~="boolean"and cx~="nil"then
if aQ==K then aQ={__slot="player"}else E.msg="Auto Roll sends something I cannot repeat"return end end sc[sd]=aQ
end local dj={m=eF.m,n=eF.n,args=sc}if hk then local k8=false for B2=1,dj.n do local eH=dj.args[B2]if type(eH)=="table"and eH.__slot=="rules"then k8=true end
if type(eH)=="table"and not eH.__slot then for KA,sf in pairs(eH)do if type(sf)=="table"and sf.__slot=="rules"then k8=true end end
end end if k8 then E.rec.rules={dj}else table.insert(E.rec.rules,dj)if#E.rec.rules>60 then table.remove(E.rec.rules,1)end
end end if sb then if aC.on==true then E.rec.on=dj else E.rec.off=dj end e.AutoRoll=(aC.on==true)end if aC.rules and aC.rules~=""then e.ARrules,e.ARstop=aC.rules,aC.stop or""end
al.dirty=true E.msg=""D(("learned an Auto Roll %s message"):format(hk and"choices"or(aC.on and"on"or"off")))end
function E.resolve(dk)if type(dk)~="table"then return dk end if dk.__slot=="rules"then return e.ARrules~=""and e.ARrules or K:GetAttribute("AutoRollRules")end
if dk.__slot=="stop"then return e.ARstop~=""and e.ARstop or K:GetAttribute("AutoRollStop")end if dk.__slot=="player"then return K end
local sh={}for B3,B4 in pairs(dk)do sh[B3]=E.resolve(B4)end return sh end function E.replay(sj,B5)local sk=table.unpack or unpack
for KB,eI in ipairs(B5)do local k9={}for sl=1,eI.n do k9[sl]=E.resolve(eI.args[sl])end E.replaying=true pcall(function()
if eI.m=="InvokeServer"then task.spawn(function()pcall(function()sj:InvokeServer(sk(k9,1,eI.n))end)end)else sj:FireServer(sk(k9,1,eI.n))end
end)E.replaying=false task.wait(0.25)end end function E.apply(sm,B6)if E.busy or not c.alive then return end E.busy=true
pcall(function()local sn=ag:FindFirstChild("Remotes")local k_=sn and sn:FindFirstChild("AutoRollAction")if not k_ then E.msg="this game has no AutoRollAction"return end
local bP=e.AutoRoll if bP and e.ARrules~=""and K:GetAttribute("AutoRollRules")~=e.ARrules then if#E.rec.rules==0 then
E.msg="pick your Auto Roll choices once in the game's menu so I can learn them"D(E.msg)else E.replay(k_,E.rec.rules)
if ao(function()return K:GetAttribute("AutoRollRules")==e.ARrules end,4)then D("Auto Roll choices put back")else
E.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"D(E.msg)end end end if bP==E.isOn()or(not bP and not B6)then return end
local hl=bP and E.rec.on or E.rec.off if not hl then local eJ=bP and E.rec.off or E.rec.on local so=eJ~=nil for B7=1,eJ and eJ.n or 0 do
if type(eJ.args[B7])=="boolean"then so=false end end if so then hl=eJ end end if not hl then E.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(bP and"on"or"off")
D(E.msg)return end E.replay(k_,{hl})if ao(function()return E.isOn()==bP end,4)then E.msg=""D(("Auto Roll switched %s%s"):format(bP and"ON"or"OFF",sm and(" ("..sm..")")or""))
else E.msg="Auto Roll did not switch - do it once in the game so I can relearn it"D(E.msg)end end)E.busy=false
end o.HS=game:GetService("HttpService")o.uid=(function()local B8,B9=pcall(function()return K.UserId end)return B8 and B9 or 0 end)()
o.buyMsg,o.wishMsg,o.wishN="","",0 function o.info()if o.I then return o.I end local B_,la=pcall(function()return require(ag:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if B_ and type(la)=="table"and type(la.Pets)=="table"then o.I=la end return o.I end function o.order()if o.list then return o.list end
local bQ=o.info()if not bQ then return{}end local cy={}if type(bQ.Order)=="table"and#bQ.Order>0 then for KC,sp in ipairs(bQ.Order)do if bQ.Pets[sp]then cy[#cy+1]=sp end end
else for Ca in pairs(bQ.Pets)do cy[#cy+1]=Ca end table.sort(cy,function(Cb,Cc)return(bQ.Pets[Cb].price or 0)<(bQ.Pets[Cc].price or 0)end)
end o.list=cy return cy end function o.nice(sq,lb)local sr=o.info()local ss=sr and sr.Pets[sq]return((lb and lb~="")and(lb.." ")or"")..(ss and ss.displayName or tostring(sq))
end function o.data()local hm=K:GetAttribute("PetsData")if type(hm)~="string"then return nil end if hm==o.rawD then return o.lastD end
local Cd,eK=pcall(function()return o.HS:JSONDecode(hm)end)eK=(Cd and type(eK)=="table")and eK or nil o.rawD,o.lastD=hm,eK
return eK end function o.pen()return ag:FindFirstChild("PetMeadowSpawns")end function o.srv()return ak:GetServerTimeNow()end
function o.money()local lc=K:FindFirstChild("MoneyValue")if lc and type(lc.Value)=="number"then return lc.Value end
return bl()or 0 end function o.wishes()local su=o.pen()local sv=su and su:GetAttribute("Wishes")local ld,sx={},o.srv()
if type(sv)~="string"then return ld end local Ce,sy=pcall(function()return o.HS:JSONDecode(sv)end)if Ce and type(sy)=="table"then
for Cf,le in pairs(sy)do if type(le)=="number"and le>sx then ld[Cf]=le-sx end end end return ld end function o.call(...)
local sz=ag:FindFirstChild("Remotes")local sA=sz and sz:FindFirstChild("PetRequest")if not sA then return nil end
local sB=table.pack(...)local cz={}task.spawn(function()cz.ok,cz.v=pcall(function()return sA:InvokeServer(table.unpack(sB,1,sB.n))end)
cz.done=true end)local Cg=z()while not cz.done and z()-Cg<6 do task.wait(0.05)end if cz.done and cz.ok then return cz.v end
return nil end function o.want(Ch)return e.Pets[Ch]end function o.closeNaming(lf)local sD=pcall(function()local sC=K:FindFirstChild("PlayerScripts")
local Ci=sC and sC:FindFirstChild("Naming",true)require(Ci).close()end)ah(0.5)if lf.Visible then pcall(function()local sE=lf:FindFirstChild("NameBox",true)if sE then sE:ReleaseFocus()end end)
lf.Visible=false sD=false end return sD end function o.skipNaming()o.namingUntil=z()+10 if o.namingOn then return end
o.namingOn=true task.spawn(function()while c.alive and z()<o.namingUntil do local sF=K:FindFirstChildOfClass("PlayerGui")
local sG=sF and sF:FindFirstChild("MainGui")local hn=sG and sG:FindFirstChild("PetNameGui")if hn and hn.Visible then
ah(0.4)if hn.Visible then o.namingShut=(o.namingShut or 0)+1 pcall(o.closeNaming,hn)break end end ah(0.25)end
o.namingOn=false end)end function o.buyTick()if not e.PetBuy then o.buyMsg="auto adopt is off"return end local lg,sH,ho=o.info(),o.pen(),o.data()
if not(lg and sH and ho)then o.buyMsg="pet data not loaded yet"return end o.tryAt=o.tryAt or{}local eL,lh=#(ho.pets or{}),tonumber(ho.maxOwned)or 60
local Cj,sI,eM=o.srv(),{},nil for KD,aY in ipairs(sH:GetChildren())do sI[aY.Name]=true local cA,hp=aY:GetAttribute("Pet"),aY:GetAttribute("Variant")or""
local li=cA and o.want(cA)if li and li.b and lg.Pets[cA]and(not li.g or hp=="Big")and y.wantMore(cA,hp,ho)and not aY:GetAttribute("A_"..o.uid)
and(tonumber(aY:GetAttribute("ExpiresAt"))or 0)>Cj+1 and z()>=(o.tryAt[aY.Name]or 0)then local eN,sJ=o.nice(cA,hp),lg.Pets[cA].price or 0
if eL>=lh then eM=("%s is in the pen, but you have %d/%d pets"):format(eN,eL,lh)o.tryAt[aY.Name]=z()+15 elseif o.money()<sJ then
eM=("%s is in the pen - need $%s"):format(eN,av(sJ))o.tryAt[aY.Name]=z()+5 else o.tryAt[aY.Name]=z()+8 local bR=o.call("adopt",aY.Name)
if type(bR)=="table"and bR.ok then eL=eL+1 o.buys=(o.buys or 0)+1 o.recent=o.recent or{}local Ck=type(bR.pet)=="table"and bR.pet or{}
table.insert(o.recent,{id=tostring(Ck.id or("?"..z())),name=cA,variant=hp,at=z()})if#o.recent>30 then table.remove(o.recent,1)end
D("ADOPTED "..eN)o.skipNaming()eM="adopted "..eN else local sK=type(bR)=="table"and tostring(bR.reason or"no reason given")or"no answer"
D(("adopt %s failed: %s"):format(eN,sK))eM="adopt failed: "..sK if type(bR)=="table"and bR.bagFull then o.tryAt[aY.Name]=z()+60 end
end end end end for sL in pairs(o.tryAt)do if not sI[sL]then o.tryAt[sL]=nil end end o.buyMsg=eM or("watching the pen (%d/%d pets)"):format(eL,lh)
end function o.stacks()local sM=o.pen()local Cl=sM and sM:GetAttribute("WishStacks")local Cm,sN=pcall(function()return o.HS:JSONDecode(Cl)end)
return(Cm and type(sN)=="table")and sN or{}end function o.stackTick(Cn,Co)local hq=o.info()local sO=(type(hq.Wish)=="table"and tonumber(hq.Wish.maxStacks))or 1
if sO<=1 then return end local Cp=o.stacks()o.stackTry=o.stackTry or{}for KE,aZ in ipairs(o.order())do local sP=o.want(aZ)
local hr=tonumber(Cp[aZ])or 1 if sP and sP.w and Cn[aZ]and hr<sO and y.wantMore(aZ,"",Co)and z()>=(o.stackTry[aZ]or 0)then
local Cq,hs=pcall(hq.wishPrice,aZ,hr+1)hs=Cq and tonumber(hs)or((hq.Pets[aZ].price or 0)*2*3^hr)o.stackTry[aZ]=z()+5
if hs<=o.money()*0.01 then local sQ=o.call("wish",aZ)if type(sQ)=="table"and sQ.ok then o.wishN=o.wishN+1 D(("WISH x%d on %s ($%s)"):format(hr+1,o.nice(aZ),av(hs)))
else o.stackTry[aZ]=z()+60 end return end end end end function o.wishTick()if not e.PetWish then o.wishMsg="auto wish is off"return end
local ht=o.info()if not(ht and o.pen())then o.wishMsg="pet data not loaded yet"return end o.wishTry,o.wishWhy=o.wishTry or{},o.wishWhy or{}
local bS,lj,bT=o.wishes(),0,nil local Cr=(type(ht.Wish)=="table"and ht.Wish.cashShare)or 2 local sR=o.data()for KF,aF in ipairs(o.order())do
local sS=o.want(aF)if sS and sS.w and y.wantMore(aF,"",sR)then lj=lj+1 if not bS[aF]and z()>=(o.wishTry[aF]or 0)then
local lk=tonumber(K:GetAttribute("PetWishCredits"))or 0 local ll=math.floor((ht.Pets[aF].price or 0)*Cr)if lk<=0 and o.money()<ll then
o.wishTry[aF]=z()+10 bT=("need $%s to wish for %s"):format(av(ll),o.nice(aF))o.wishWhy[aF]=bT else o.wishTry[aF]=z()+3
local Cs=lk>0 and"wishCredit"or"wish"local hu=o.call(Cs,aF)if type(hu)=="table"and hu.ok then o.wishN,o.wishWhy[aF]=o.wishN+1,nil
D(("WISHED for %s (%s)"):format(o.nice(aF),lk>0 and"free wish"or("$"..av(ll))))else local lm=type(hu)=="table"and tostring(hu.reason or"no reason given")or"no answer"
if lm:lower():find("already",1,true)then o.wishTry[aF]=z()+2 else D(("wish %s failed: %s"):format(o.nice(aF),lm))bT="wish failed: "..lm end
end end end end end pcall(o.stackTick,bS,sR)if not bT then for KG,hv in ipairs(o.order())do local sT=o.want(hv)
if sT and sT.w and not bS[hv]and o.wishWhy[hv]then bT=o.wishWhy[hv]break end end end if not bT then local dl={}
for KH,eO in ipairs(o.order())do local sU=o.want(eO)local sV=tonumber(o.stacks()[eO])or 1 if sU and sU.w and bS[eO]then dl[#dl+1]=("%s%s %dm"):format(o.nice(eO),sV>1 and(" x"..sV)or"",math.ceil(bS[eO]/60))end
end local hw for KI,hx in ipairs(o.order())do local sW=o.want(hx)if sW and sW.w and bS[hx]and(not hw or bS[hx]<hw)then hw=bS[hx]end
end bT=lj==0 and"no pet has WISH ticked"or(#dl==0 and"running: none yet")or(#dl<=3 and("running: "..table.concat(dl,", ")))
or("%d running, the next one ends in %dm"):format(#dl,math.ceil((hw or 0)/60))end o.wishMsg=bT end A.switches,A.glazed,A.finished=0,0,0
A.done,A.doneN,A.later={},0,{}function A.teams()local ln=o.data()return(ln and ln.teams)or{},ln end function A.current(dm)
dm=dm or o.data()if not dm then return""end local sX={}for KJ,Ct in ipairs(dm.equipped or{})do sX[tostring(Ct)]=true end
for KK,sY in ipairs(dm.teams or{})do local sZ=sY.pets or{}local lo=#sZ==#(dm.equipped or{})if lo then for KL,Cu in ipairs(sZ)do if not sX[tostring(Cu)]then lo=false break end end end
if lo then return sY.name end end return""end function A.equip(lp)local Cv,Cw=A.teams()local lq for Cx,Cy in ipairs(Cv)do if Cy.name==lp then lq=Cx break end end
if not lq then A.msg="no saved team called "..tostring(lp)return false end if A.current(Cw)==lp then return true end
for KM=1,4 do local s0=o.call("teamEquip",lq)if type(s0)=="table"and s0 .ok then A.switches=A.switches+1 return true
end task.wait(0.4)end return false end function A.left(Cz)local s1=Cz:FindFirstChild("SquishyPlaceHolder")local s2=s1 and s1:FindFirstChild("TimerGui")
local s3=s2 and s2:FindFirstChildWhichIsA("TextLabel",true)local lr=s3 and s3 .Text if type(lr)~="string"or lr:find("-",1,true)then return nil end
local ls,s4,s5=lr:match("^%s*(%d+):(%d+):?(%d*)%s*$")if not ls then return nil end local s6=s5~=""and(tonumber(ls)*3600+tonumber(s4)*60+tonumber(s5))or(tonumber(ls)*60+tonumber(s4))
return s6>0 and s6 or nil end function A.waxes()local eP={}local s7=c.plot and c.plot:FindFirstChild("WaxStations")
if not s7 then return eP end local s8=o.srv()for KN,a_ in ipairs(s7:GetChildren())do local lt=tonumber(a_:GetAttribute("PourEnd"))
local s9=a_:GetAttribute("PourOwner")if a_:GetAttribute("HasSquishy")and a_:GetAttribute("PourId")and(s9==nil or s9==o.uid)then
local lu=A.left(a_)local s_=lu and(s8+lu)or((lt and lt>s8)and lt or nil)if s_ then local ta,tb=a_:FindFirstChild("SquishyPlaceHolder"),"?"
if ta then for KO,td in ipairs(ta:GetChildren())do if td:IsA("Model")then tb=td.Name break end end end local CA=tostring(a_:GetAttribute("Helpers")or"")
local lv=0 for KP in CA:gmatch("%d+")do lv=lv+1 end eP[#eP+1]={st=a_,ends=s_,sure=lu~=nil,id=a_:GetAttribute("PourId"),name=tb,helps=lv,
long=a_:GetAttribute("PourLong")==true}end end end table.sort(eP,function(CB,CC)return CB.ends<CC.ends end)return eP
end function A.glazeCount()local te=ag:FindFirstChild("Remotes")local tf=te and te:FindFirstChild("EditStack")
if not tf then return nil end local CD,eQ=pcall(function()return tf:InvokeServer("State",nil)end)if not(CD and type(eQ)=="table"and type(eQ.state)=="table")then return nil end
local lw,lx=0,{}for KQ,hy in ipairs(eQ.state.entries or{})do if hy.glaze and hy.glaze~=""then lw=lw+1 lx[hy.glaze]=(lx[hy.glaze]or 0)+1 end
end return lw,lx,#(eQ.state.entries or{}),eQ.state.capacity end function A.finishedOne(hz,th)A.finished=A.finished+1
task.wait(2)local ly,CE,ti,CG=A.glazeCount()if ly and th and ly>th then A.glazed=A.glazed+1 local lz={}for CH,CI in pairs(CE)do lz[#lz+1]=CH.." "..CI end
D(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(am(T(hz.name)),hz.st.Name,ly,table.concat(lz,", ")))
else D(("wax done on station %s: %s, no glaze%s"):format(hz.st.Name,am(T(hz.name)),ti and(" (stack "..ti.."/"..tostring(CG)..")")or""))
end end function A.tick()A.list=A.waxes()if A.editing and z()-(A.editingSince or z())>120 then A.editing=false end
if A.editing then A.msg="rebuilding teams..."return end if not e.Teams then A.want,A.msg="","auto teams is off"return end
local cB=o.srv()local aJ=A.glazeFor if aJ then local eR=aJ.st local tj=eR.Parent and eR:GetAttribute("HasSquishy")and eR:GetAttribute("PourId")==aJ.id
local tk=tj and A.left(eR)if tk then aJ.ends=cB+tk end if not tj then A.glazeFor,A.afterUntil=nil,z()+1.5 if not A.done[aJ.id or"?"]then
A.done[aJ.id or"?"],A.doneN=true,A.doneN+1 if A.doneN>400 then A.done,A.doneN={[aJ.id or"?"]=true},1 end local CJ=aJ.before
task.spawn(function()pcall(A.finishedOne,aJ,CJ)end)end elseif aJ.ends-cB>e.GlazeLead*3+60 or cB>aJ.ends+90 then
A.glazeFor,A.afterUntil=nil,z()+1.5 A.later[aJ.id or"?"]=z()+120 D(("station %s is not finishing yet (%s left) - glaze team off again"):format(eR.Name,A.clock(aJ.ends-cB)))
end end if e.TeamGlaze~=""and not A.glazeFor then local CK=A.speedRatio(e.TeamGlaze)for KR,cC in ipairs(A.list)do
if cC.sure and(cC.ends-cB)*CK[cC.long and 2 or 1]<=e.GlazeLead and z()>=(A.later[cC.id or"?"]or 0)and not A.done[cC.id or"?"]then
A.glazeFor=cC task.spawn(function()cC.before=A.glazeCount()end)break end end end local aK,eS="",""local dn=e.SnapGlaze~=false and q.snapAt and(q.snapAt-cB)
if dn and dn<-8 then q.snapAt,dn=nil,nil end if e.TeamGlaze~=""and dn and dn<=20 then aK,eS=e.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(dn)))
elseif e.TeamGlaze~=""and(A.glazeFor or z()<(A.afterUntil or 0))then aK,eS=e.TeamGlaze,A.glazeFor and(" - station "..A.glazeFor.st.Name.." finishes soon")or""
elseif e.TeamWax~=""and(A.placing or A.aboutToPlace())then aK,eS=e.TeamWax," - placing a butter"elseif e.TeamFull~=""and A.allBusy()then
aK,eS=e.TeamFull," - every station is busy"else aK=e.TeamNormal end A.want=aK local eT=A.current()A.cur=eT if aK~=""and eT~=aK and z()>=(A.nextTry or 0)then
A.nextTry=z()+1.1 if A.equip(aK)then D("team: "..aK..eS)else A.nextTry=z()+3 end end local lA=A.list[1]A.msg=("on: %s%s | next wax done %s"):format(eT~=""and eT or"(not a saved team)",(aK~=""and aK~=eT)and(" -> "..aK)or"",
lA and("in "..A.clock(lA.ends-cB).." (st "..lA.st.Name..")")or"- none running")end function A.clock(bU)bU=math.max(0,math.floor(bU))
if bU>=3600 then return("%d:%02d:%02d"):format(math.floor(bU/3600),math.floor((bU%3600)/60),bU%60)end return("%d:%02d"):format(math.floor(bU/60),bU%60)
end function A.allBusy()local CL,CM=gn()return CM>0 and CL==0 end function A.aboutToPlace()if not c.running then return false end
local eU=ad()if not(eU and aP(eU))then return false end if(e.NoWax and not q.isLimited(eU)and not(type(e.WaxOk)=="table"and e.WaxOk[T(eU)]))or(q.isLimited(eU)and not q.limitedHere())then return false end
local CN=gn()return CN>0 end function A.mult(tl,CO,tm)return{(1+tl)*(1+tm),(1+tl+CO)*(1+tm)}end function A.speedNow()
local function lB(CP)return tonumber(K:GetAttribute(CP))or 0 end return A.mult(lB("PetWaxSpeed"),lB("PetLongWax"),lB("PetSocialWax"))
end function A.speedOf(CQ)local CS,tn=A.teams()if not tn then return nil end for KS,to in ipairs(CS)do if to.name==CQ then
local lC={}for KT,CT in ipairs(to.pets or{})do for KU,tp in ipairs(tn.pets or{})do if tostring(tp.id)==tostring(CT)then lC[#lC+1]=tp break end end
end local tq=y.caps()local tr,CU=y.stats(lC)return A.mult(math.min(tr.waxSpeed or 0,tq.waxSpeed or 0.25),math.min(tr.longWax or 0,tq.longWax or 0.3),CU.socialWax or 0)
end end return nil end function A.speedRatio(CV)local ts,lD=A.speedNow(),A.speedOf(CV)if not lD then return{1,1}end
return{ts[1]/lD[1],ts[2]/lD[2]}end function A.glazeSoon()return e.Teams and e.TeamGlaze~=""and(A.glazeFor~=nil or z()<(A.afterUntil or 0))
end y.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
y.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}y.buildMsg,y.fuseMsg,y.fused,y.builds="","",0,0
function y.needFor(CW)local lE=o.info()if lE and type(lE.fuseNeed)=="function"then local CX,lF=pcall(lE.fuseNeed,K,CW or"")
if CX and tonumber(lF)and tonumber(lF)>=2 then return tonumber(lF)end end if K:GetAttribute("FusePass")==true or K:GetAttribute("FusePass4")==true then return 3 end
if K:GetAttribute("FusePass5")==true then return 5 end return 7 end function y.need()return y.needFor("")end function y.unit(tt)
if tt=="Huge"then return y.needFor("")*y.needFor("Big")end if tt=="Big"then return y.needFor("")end return 1 end
function y.nextOf(tu)return(tu==""and"Big")or(tu=="Big"and"Huge")or nil end y.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}y.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function y.hcaps()local lG=o.info()return(lG and type(lG.HugeCaps)=="table")and lG.HugeCaps or y.HCAPS end function y.cosmic()local lH=o.info()return(lH and type(lH.CosmicCaps)=="table")and lH.CosmicCaps or{StarWhale=0.1}end
function y.slots()local tv=o.data()return tonumber(tv and tv.slots)or(3+(tonumber(K:GetAttribute("PetEquipBought"))or 0))
end function y.caps()local lI=o.info()return(lI and type(lI.Caps)=="table")and lI.Caps or y.CAPS end function y.value(tw,cD)
local hA=o.info()local cE=hA and hA.Pets[tw]if not(cE and type(cE.boost)=="table")then return nil end local cF
if type(hA.boostValue)=="function"then local CY,CZ=pcall(hA.boostValue,tw,(cD~=""and cD)or nil)cF=CY and tonumber(CZ)or nil
end if not cF then local eV=cE.boost.value or 0 cF=eV if cD=="Big"or cD=="Huge"then local tx=eV*(cD=="Huge"and 1.75 or 1.5)
cF=y.ROUND[cE.boost.kind]and math.max(eV+(cD=="Huge"and 2 or 1),math.floor(tx+0.5))or tx if cD=="Huge"and y.ROUND[cE.boost.kind]then cF=math.max(cF,math.max(eV+1,math.floor(eV*1.5+0.5))+1)end
end end return cE.boost.kind,cF,cE.boost.every end function y.stats(C0)local cG,lJ,ty,eW={},{},{},{}local C1=y.cosmic()
for KV,dp in ipairs(C0)do local aw,eX,tz=y.value(dp.name,dp.variant or"")if aw then if dp.variant=="Huge"then ty[y.CAPKEY[aw]or aw]=true end
if aw:sub(1,6)=="social"then lJ[aw]=math.max(lJ[aw]or 0,eX)elseif aw=="waxStir"or aw=="cashGift"then cG[aw]=(cG[aw]or 0)+eX*60/(tz or 60)
elseif aw=="luckyPull"then cG.luckyPull=(cG.luckyPull or 0)+eX/(tz or 10)else cG[aw]=(cG[aw]or 0)+eX if C1[dp.name]then eW[aw]=eW[aw]or{}eW[aw][dp.name]=(eW[aw][dp.name]or 0)+eX end
end end end return cG,lJ,ty,eW end function y.glazeGain(C2,hB)local eY,lK,KW={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local C3=eY[1]+eY[2]+eY[3]local C4=tonumber(K:GetAttribute("GuildUpGlaze"))or 0 local dq={}for hC=1,3 do dq[hC]=eY[hC]+C2*eY[hC]/C3+(hC==1 and C4 or 0)end
local lL={dq[1]*(1-hB),dq[2]*(1-hB)+dq[1]*hB,dq[3]+dq[2]*hB}return lL[1]*(lK[1]-1)+lL[2]*(lK[2]-1)+lL[3]*(lK[3]-1)
end function y.score(hD,C5)local C6,C7,C8=y.caps(),y.hcaps(),y.cosmic()local hE,hF,C9,tA=y.stats(C5)local function lM(lN)return(C9[lN]and C7[lN])or C6[lN]or math.huge end
local function bu(hG)local lO,lP=hE[hG]or 0,lM(hG)local lQ=math.min(lO,lP)if tA[hG]and lO>lP then local lR=0 for C_,Da in pairs(tA[hG])do lR=lR+math.min(Da,C8[C_]or 0)end
lQ=lQ+math.min(lO-lP,lR)end return lQ end local Db=(1+bu("income"))*(1+(hF.socialIncome or 0))*(1+math.min(hE.cashGift or 0,lM("cashGiftPerMinute"))/60)
local Dc=1+bu("luck")+(hE.luckyPull or 0)+(hF.socialLuck or 0)local tB=Dc*(1+bu("newFind"))*(1+bu("rollSpeed"))
local eZ=math.log(Db)local Dd=math.max(tonumber(K:GetAttribute("WaxStations"))or 18,1)local lS=(1+bu("waxSpeed")+bu("longWax"))*(1+(hF.socialWax or 0))
+math.min(hE.waxStir or 0,lM("waxStirPerMinute"))/60/Dd local De=1-(1-bu("headStart"))*(1-(hF.socialHeadStart or 0))
if hD=="farm"then return eZ+0.7*math.log(tB)+0.1*math.log(lS)end if hD=="full"then return eZ+0.4*math.log(lS)+0.02*math.log(tB)end
if hD=="glaze"then return y.glazeGain(bu("glaze"),bu("glazeUp"))+0.001*eZ end if hD=="wax"then return-math.log(1-0.5*De)+0.001*eZ+0.001*math.log(lS)end
return eZ end function y.kinds(Df)local tC,lT={},{}for KX,e0 in ipairs(Df)do local tD=e0 .name.."|"..(e0 .variant or"")
local bV=tC[tD]if not bV then bV={name=e0 .name,variant=e0 .variant or"",n=0,ids={}}tC[tD]=bV lT[#lT+1]=bV end
bV.n=bV.n+1 bV.ids[#bV.ids+1]=e0 .id end return lT end function y.bestKinds(tE,bW,Dg,tF,tG)local aD,bX={},{}local function lU(Dh)
local tH,hH={},{}for Di,lV in ipairs(Dh)do tH[Di]=bW[lV]hH[lV]=(hH[lV]or 0)+1 end local e1=y.score(tE,tH)if tF then for Dj,Dk in pairs(hH)do e1=e1+1e-7*math.min(Dk,tF[Dj]or 0)end end
if tG then for Dl,Dm in pairs(hH)do e1=e1-1e-8*Dm*tG[bW[Dl].variant]end end return e1 end for KY=1,Dg do local e2,lW
for hI=1,#bW do if(bX[hI]or 0)<bW[hI].n then aD[#aD+1]=hI local tI=lU(aD)aD[#aD]=nil if not lW or tI>lW+1e-12 then e2,lW=hI,tI end
end end if not e2 then break end bX[e2]=(bX[e2]or 0)+1 aD[#aD+1]=e2 if#bW>40 then task.wait()end end for KZ=1,6 do
task.wait()local tJ,tK=false,lU(aD)for lX=1,#aD do for dr=1,#bW do local hJ=aD[lX]if dr~=hJ and(bX[dr]or 0)<bW[dr].n then
aD[lX]=dr local tL=lU(aD)if tL>tK+1e-9 then bX[hJ],bX[dr],tK,tJ=bX[hJ]-1,(bX[dr]or 0)+1,tL,true else aD[lX]=hJ end
end end end if not tJ then break end end local tM={}for Dn,Do in ipairs(aD)do tM[Dn]=bW[Do]end return aD,y.score(tE,tM)
end function y.best(Dp,Dq,Dr,hK)hK=hK or{}local lY=y.kinds(Dq)local lZ={}for tN,Ds in ipairs(lY)do for K0,Dt in ipairs(Ds.ids)do if hK[tostring(Dt)]then lZ[tN]=(lZ[tN]or 0)+1 end end end
local Du,Dv=y.bestKinds(Dp,lY,Dr,lZ)local l0,l1={},{}for K1,Dw in ipairs(Du)do local tO,e3=lY[Dw],nil for K2,l2 in ipairs(tO.ids)do if hK[tostring(l2)]and not l0[l2]then e3=l2 break end end
if not e3 then for K3,tP in ipairs(tO.ids)do if not l0[tP]then e3=tP break end end end l0[e3]=true l1[#l1+1]=tostring(e3)
end return l1,Dv end function y.dream()local tQ=o.info()if not(tQ and type(tQ.Pets)=="table")then return nil end
local l3=y.slots()local tR=y.needFor("").."|"..y.needFor("Big").."|"..l3 .."|"..e.TeamNormal..e.TeamFull..e.TeamGlaze..e.TeamWax..tostring(e.DreamAllHuge)
if y.dreamSig==tR and y.dreamT then return y.dreamT end if y.dreaming then return y.dreamT end y.dreaming=true
local DC=pcall(function()local hL={}for K4,Dx in ipairs(o.order())do for K5,Dy in ipairs(e.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do hL[#hL+1]={name=Dx,variant=Dy,n=l3,ids={}}end
end local e4,l4={},{}for K6,hM in ipairs(y.ROLES)do if e[hM[1]]~=""then local Dz,DA=y.bestKinds(hM[2],hL,l3,nil,{[""]=1,Big=y.unit("Big"),Huge=y.unit("Huge")})
local l5,hN={},{}for K7,tS in ipairs(Dz)do l5[tS]=(l5[tS]or 0)+1 end for DB,l6 in pairs(l5)do local bY=hL[DB]
e4[bY.name]=e4[bY.name]or{[""]=0,Big=0,Huge=0}e4[bY.name][bY.variant]=math.max(e4[bY.name][bY.variant],l6)hN[#hN+1]=(l6>1 and(l6 .."x ")or"")..o.nice(bY.name,bY.variant)
end table.sort(hN)l4[#l4+1]={role=hM[2],team=e[hM[1]],names=hN,score=DA}end end y.dreamT,y.dreamTeams,y.dreamSig=e4,l4,tR
end)y.dreaming=false if not DC then y.dreamSig=nil end return y.dreamT end function y.owned(hO)local tT,l7={},{}
for K8,DD in ipairs(hO and hO.arriving or{})do tT[tostring(DD)]=true end for K9,cH in ipairs(hO and hO.pets or{})do
if not tT[tostring(cH.id)]then l7[#l7+1]={id=tostring(cH.id),name=cH.name,variant=cH.variant or"",named=cH.named or(cH.nickname and cH.nickname~="")}
end end return l7 end function y.have(tU,DE,DF)local ba={[""]=0,Big=0,Huge=0}local tV={}for K_,e5 in ipairs(y.owned(DE))do
tV[e5 .id]=true if e5 .name==tU and ba[e5 .variant]then ba[e5 .variant]=ba[e5 .variant]+1 end end if DF then for La,ds in ipairs(o.recent or{})do
if ds.name==tU and not tV[ds.id]and z()-ds.at<20 and ba[ds.variant or""]then ba[ds.variant or""]=ba[ds.variant or""]+1 end
end end return ba,ba[""]+ba.Big*y.unit("Big")+ba.Huge*y.unit("Huge")end function y.goal(tW)local tX=e.Pets[tW]
if tX and tonumber(tX.f)==-1 then return nil,0 end local tY=y.dream()local e6=tY and tY[tW]if not e6 then return nil,0 end
return e6,e6[""]+e6 .Big*y.unit("Big")+e6 .Huge*y.unit("Huge")end function y.wantMore(l8,Lb,tZ)if not tZ then return true end
local l9=e.Pets[l8]if l9 and(tonumber(l9 .f)==-1 or l9 .s)then return true end local DG,DH=y.goal(l8)if not DG then return true end
local Lc,DI=y.have(l8,tZ,true)return DI<DH+y.need()end function y.status(e7,t0)if not t0 then return nil end local t1=e.Pets[e7]
if t1 and tonumber(t1 .f)==-1 then return"KEEP: never fused"end local cI,t2=y.goal(e7)if not cI then return y.dream()and"in no best team: bought as ticked"or nil end
local l_,DJ=y.have(e7,t0)local cJ={}if cI.Huge>0 then cJ[#cJ+1]=("Huge %d/%d"):format(l_.Huge,cI.Huge)end if cI.Big>0 then cJ[#cJ+1]=("Big %d/%d"):format(l_.Big,cI.Big)end
if cI[""]>0 then cJ[#cJ+1]=("plain %d/%d"):format(l_[""],cI[""])end local DK=y.blocked and y.blocked[e7]and(" | "..y.blocked[e7])or""
return("%s | %d/%d copies%s"):format(table.concat(cJ," "),math.min(DJ,t2),t2,DK)end function y.wear(ma)local mb={}
for Ld,DL in ipairs(ma)do mb[tostring(DL)]=true end for Le=1,3 do local dt=o.data()if not dt then return false end
for Lf,t3 in ipairs(dt.equipped or{})do if not mb[tostring(t3)]then o.call("unequip",t3)task.wait(0.3)end end
dt=o.data()local t4={}for Lg,DM in ipairs(dt.equipped or{})do t4[tostring(DM)]=true end for Lh,t5 in ipairs(ma)do
if not t4[tostring(t5)]then o.call("equip",t5)task.wait(0.3)end end task.wait(0.4)dt=o.data()local mc,t6=0,true
for Li,DN in ipairs(dt.equipped or{})do mc=mc+1 if not mb[tostring(DN)]then t6=false end end if t6 and mc==#ma then return true end
end return false end function y.saveTeam(t7,t8)if not y.wear(t8)then return false,"could not put the pets on"end
local DO=A.teams()local cK for DP,DQ in ipairs(DO)do if DQ.name==t7 then cK=DP break end end local du if cK then
du=o.call("teamSave",cK)else du=o.call("teamNew")if type(du)=="table"and du.ok and du.index then cK=du.index task.wait(0.3)
o.call("teamRename",{index=cK,name=t7})end end task.wait(0.4)local md=o.data()local t9=md and md.teams and cK and md.teams[cK]
if not t9 then return false,"the game did not save it"end local t_={}for Lj,DR in ipairs(t9 .pets or{})do t_[tostring(DR)]=true end
for Lk,DS in ipairs(t8)do if not t_[tostring(DS)]then return false,"saved, but not with these pets"end end return true
end y.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function y.quiet()
if A.placing or A.glazeSoon()then return false end local DT=o.srv()for Ll,DU in ipairs(A.list or{})do if DU.ends-DT<(e.GlazeLead or 45)+90 then return false end end
return true end function y.plan()local e8=o.data()if not e8 then return{}end local ua={}for Lm,DV in ipairs(e8 .arriving or{})do ua[tostring(DV)]=true end
local e9={}for Ln,hP in ipairs(e8 .pets or{})do if not ua[tostring(hP.id)]then e9[#e9+1]={id=tostring(hP.id),name=hP.name,variant=hP.variant or""}end
end local ub={}for Lo,uc in ipairs(e9)do ub[uc.id]=uc end local ud=tonumber(e8 .slots)or 3 local me,ue={},{}for Lp,hQ in ipairs(y.ROLES)do
local e_=e[hQ[1]]if e_~=""and not ue[e_]then ue[e_]=true local mf,fa,uf={},{},false for Lq,ug in ipairs(e8 .teams or{})do
if ug.name==e_ then for Lr,DW in ipairs(ug.pets or{})do local mg=ub[tostring(DW)]if mg then mf[mg.id]=true fa[#fa+1]=mg else uf=true end
end end end local mh,uh=y.best(hQ[2],e9,ud,mf)local ui=y.score(hQ[2],fa)local uj=#mh==#fa for Ls,DX in ipairs(mh)do if not mf[DX]then uj=false end end
if not uj and(uf or#fa<math.min(ud,#e9)or uh>ui+1e-4)then me[#me+1]={team=e_,role=hQ[2],ids=mh,gain=uh-ui}end
end end return me end function y.rebuild(DY)local uk=y.plan()if#uk==0 then y.buildMsg="teams are already the best your pets allow"return true end
if not y.quiet()then y.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end A.editing,A.editingSince=true,z()
local hR=true local D2,D3=pcall(function()for Lt,fb in ipairs(uk)do local DZ,D0=y.saveTeam(fb.team,fb.ids)local ul=o.data()
local mi={}for Lu,D1 in ipairs(fb.ids)do for Lv,mj in ipairs(ul and ul.pets or{})do if tostring(mj.id)==D1 then mi[#mi+1]=o.nice(mj.name,mj.variant)end
end end if DZ then D(("TEAM %s rebuilt (%s): %s"):format(fb.team,DY or"pets changed",table.concat(mi,", ")))else hR=false D(("TEAM %s: %s"):format(fb.team,tostring(D0)))end
end end)A.editing,A.nextTry=false,0 if not D2 then hR=false D("TEAM BUILD ERR "..tostring(D3))end y.builds=y.builds+1
y.buildMsg=hR and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return hR end
function y.roleScores(um)local bZ={}for Lw,uo in ipairs(um)do bZ[#bZ+1]=uo.name..uo.variant end table.sort(bZ)
bZ=table.concat(bZ,",")y.rsCache=y.rsCache or{}if y.rsCache[bZ]then return y.rsCache[bZ]end local D4,D5,ml=y.kinds(um),y.slots(),{}
for Lx,mm in ipairs(y.ROLES)do if e[mm[1]]~=""then local Ly,D6=y.bestKinds(mm[2],D4,D5)ml[mm[2]]=D6 end end y.rsN=(y.rsN or 0)+1
if y.rsN>40 then y.rsCache,y.rsN={},0 end y.rsCache[bZ]=ml return ml end function y.noLoss(up,D7,D8,D9)local uq,fc={},{}
for Lz,D_ in ipairs(D7)do uq[D_]=true end for LA,ur in ipairs(up)do if not uq[ur.id]then fc[#fc+1]=ur end end
fc[#fc+1]={id="new",name=D8,variant=D9}local Ea,us=y.roleScores(up),y.roleScores(fc)local ut=false for mn,uu in pairs(Ea)do
if(us[mn]or-math.huge)<uu-1e-6 then return false,mn end if(us[mn]or 0)>uu+1e-6 then ut=true end end return true,ut
end y.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function y.fuseTick()if not e.AutoFuse or A.editing then return end
local fd=o.data()if not fd then return end local uv=y.owned(fd)local hS,fe={},{}for LB,Eb in ipairs(fd.teams or{})do for LC,Ec in ipairs(Eb.pets or{})do hS[tostring(Ec)]=true end end
for LD,Ed in ipairs(fd.equipped or{})do fe[tostring(Ed)]=true end y.failUntil,y.blocked=y.failUntil or{},{}for LE,aL in ipairs(o.order())do
local hT=y.goal(aL)if hT then local mo=y.have(aL,fd)for LF,bv in ipairs({"Big",""})do local dv,mp=y.nextOf(bv),y.needFor(bv)
local Ee=(bv=="Big"and mo.Huge<hT.Huge)or(bv==""and mo.Big<hT.Big+y.needFor("Big")*math.max(0,hT.Huge-mo.Huge))
local ff={}for LG,mq in ipairs(uv)do if mq.name==aL and mq.variant==bv then ff[#ff+1]=mq end end if Ee and#ff>=mp and z()>=(y.failUntil[aL..bv]or 0)then
table.sort(ff,function(hU,hV)local uw=(fe[hU.id]and 4 or 0)+(hS[hU.id]and 2 or 0)+(hU.named and 1 or 0)local ux=(fe[hV.id]and 4 or 0)+(hS[hV.id]and 2 or 0)+(hV.named and 1 or 0)
if uw~=ux then return uw<ux end return hU.id<hV.id end)local cL,mr,uy={},{},false for dw=1,mp do cL[dw]=ff[dw].id
if fe[cL[dw]]then mr[#mr+1]=cL[dw]end if fe[cL[dw]]or hS[cL[dw]]then uy=true end end local Ef,uz=y.noLoss(uv,cL,aL,dv)
if not Ef then y.blocked[aL]=("%s waits: it would weaken the %s team now"):format(dv,y.ROLENAME[uz]or tostring(uz))
elseif uy and not y.quiet()then y.blocked[aL]=dv.." fuse waits for a quiet moment"y.fuseMsg=("%s %s waits: a wax finishes soon"):format(dv,o.nice(aL))
return else A.editing,A.editingSince=true,z()for LH,Eg in ipairs(mr)do o.call("unequip",Eg)task.wait(0.3)end local hW=o.call("fuse",{ids=cL})
A.editing,A.nextTry=false,0 if type(hW)=="table"and hW.ok then y.fused=y.fused+1 y.dirtyAt=z()D(("FUSED %d %s -> %s"):format(mp,o.nice(aL,bv),o.nice(aL,dv)))
y.fuseMsg=("fused a %s %s"):format(o.nice(aL,dv),os.date("%H:%M"))else y.failUntil[aL..bv]=z()+120 D(("fuse %s failed: %s"):format(o.nice(aL,bv),type(hW)=="table"and tostring(hW.reason or"no reason given")or"no answer"))
end return end end end end end end function y.tick()pcall(y.fuseTick)if not e.AutoBuild or not e.Teams then return end
local uA=o.data()if not uA then return end local cM={}for LI,Eh in ipairs(uA.pets or{})do cM[#cM+1]=tostring(Eh.id)end
table.sort(cM)cM=table.concat(cM,",")if cM~=y.sig then y.sig,y.dirtyAt=cM,z()end local Ei=(y.dirtyAt and z()-y.dirtyAt>8)or z()-(y.lastBuild or 0)>900
if Ei and not A.editing then local Ej=y.rebuild(y.dirtyAt and"pets changed"or"check")if Ej then y.dirtyAt,y.lastBuild=nil,z()end
end end d.bb,d.fx,d.post,d.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}d.watch=setmetatable({},{__mode="k"})
d.mem,d.memPeak,d.fps=0,0,0 function d.isFx(cN)return cN:IsA("ParticleEmitter")or cN:IsA("Trail")or cN:IsA("Beam")or cN:IsA("Fire")or cN:IsA("Smoke")
or cN:IsA("Sparkles")or cN:IsA("Light")end function d.muteOne(bw)if not e.Lite or not bw.Parent then return end
local hX=(bw:IsA("BillboardGui")and d.bb)or(d.isFx(bw)and d.fx)or nil if not hX or hX[bw]~=nil then return end
if hX==d.fx and d.gameLow and not bw:IsA("Beam")then return end hX[bw]=bw.Enabled if bw.Enabled then bw.Enabled=false end
end function d.sweep()if d.sweeping then return end d.sweeping=true pcall(d.sweepRun)d.sweeping=false end function d.sweepRun()
local ms={}for LJ,Ek in ipairs({d.bb,d.fx})do for El in pairs(Ek)do ms[#ms+1]=El end end local uB=os.clock()for Em,fg in ipairs(ms)do
if e.Lite and fg.Parent and fg.Enabled then local En=d.bb[fg]~=nil and d.bb or d.fx En[fg]=true fg.Enabled=false
end if Em%200==0 and os.clock()-uB>0.002 then task.wait()uB=os.clock()end end end function d.lite(uC)e.Lite=uC
if uC then task.spawn(function()for Eo,Ep in ipairs(ak:GetDescendants())do if not e.Lite then return end pcall(d.muteOne,Ep)
if Eo%600==0 then task.wait()end end end)if not d.addConn then d.queue,d.muteI={},1 d.addConn=W(ak.DescendantAdded:Connect(function(mt)
if e.Lite and(mt:IsA("BillboardGui")or d.isFx(mt))then d.queue[#d.queue+1]=mt end end))end local mu=game:GetService("Lighting")
for LK,fh in ipairs(mu:GetChildren())do if fh:IsA("PostEffect")and fh.Enabled and d.post[fh]==nil then d.post[fh]=true fh.Enabled=false end
end pcall(function()d.oldShadows=d.oldShadows==nil and mu.GlobalShadows or d.oldShadows mu.GlobalShadows=false end)
pcall(function()d.oldDeco=d.oldDeco==nil and ak.Terrain.Decoration or d.oldDeco ak.Terrain.Decoration=false end)
task.spawn(d.extras,true)else d.extras(false)for LL,Eq in pairs(d.watch)do pcall(function()Eq:Disconnect()end)end
for uD,Er in pairs(d.bb)do pcall(function()if uD.Parent then uD.Enabled=Er end end)end for uE,Es in pairs(d.fx)do pcall(function()if uE.Parent then uE.Enabled=Es end end)end
for uF in pairs(d.post)do pcall(function()if uF.Parent then uF.Enabled=true end end)end d.bb,d.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
d.watch,d.post,d.queue,d.muteI=setmetatable({},{__mode="k"}),{},{},1 local Et=game:GetService("Lighting")if d.oldShadows~=nil then pcall(function()Et.GlobalShadows=d.oldShadows end)d.oldShadows=nil end
if d.oldDeco~=nil then pcall(function()ak.Terrain.Decoration=d.oldDeco end)d.oldDeco=nil end end end function d.fxPatch(uG)
local Eu,mv=pcall(function()return require(ag:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not Eu or type(mv)~="table"then return end if uG and not d.ceOld then d.ceOld={}for LM,uH in ipairs({"Fireworks","Confetti"})do
local hY=mv[uH]if type(hY)=="table"and type(hY.Play)=="function"then d.ceOld[uH]=hY.Play pcall(function()hY.Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not uG and d.ceOld then for Ev,Ew in pairs(d.ceOld)do pcall(function()mv[Ev].Play=Ew end)end d.ceOld=nil
end end function d.topsFind()if d.tc then return d.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local mw,hZ for LN,fi in ipairs(getgc(false))do if type(fi)=="function"and(type(islclosure)~="function"or islclosure(fi))then
local Ex,uI,uJ=pcall(debug.info,fi,"sn")if Ex and type(uI)=="string"and uI:find("ToppingCullHandler",1,true)then
if uJ=="poll"then mw=fi elseif uJ=="retarget"then hZ=fi end end end end if not(mw and hZ)then return nil end local Ey,h0=pcall(debug.getupvalues,hZ)
local uK=Ey and type(h0)=="table"and h0[3]if type(uK)~="function"or debug.info(uK,"n")~="targetFor"or(h0[1]~=nil and type(h0[1])~="number")then return nil end
d.tc={poll=mw,re=hZ}return d.tc end function d.tops(uL)local aR=d.topsFind()if not aR then return false end if uL and not aR.old then
local Ez,EA=pcall(hookfunction,aR.poll,function()end)if not Ez then return false end aR.old=EA pcall(debug.setupvalue,aR.re,1,-1000)
pcall(aR.re)elseif not uL and aR.old then local EB=type(restorefunction)=="function"and pcall(restorefunction,aR.poll)
if not EB then pcall(hookfunction,aR.poll,aR.old)end aR.old=nil pcall(aR.poll)end return true end d.lit,d.boardsOff={},{}
function d.lights(EC)local uM=ak:FindFirstChild("Plots")local uN=os.clock()if EC then for LO,ED in ipairs(uM and uM:GetChildren()or{})do
local uO=ED:FindFirstChild("SkinProps")local uP=uO and uO:FindFirstChild("FairyLights")for LP,uQ in ipairs(uP and uP:GetChildren()or{})do
for LQ,fj in ipairs(uQ:GetChildren())do if fj:IsA("BasePart")and(fj.Name=="Bulb"or fj.Name=="Wire")then d.lit[fj]=uQ fj.Parent=nil end
end if os.clock()-uN>0.002 then task.wait()uN=os.clock()end end end for LR,EE in ipairs({"Leaderboards","ClanBoard"})do
local mx=ak:FindFirstChild(EE)if mx then d.boardsOff[mx]=true mx.Parent=nil end end else for EF,uR in pairs(d.lit)do pcall(function()if uR.Parent then EF.Parent=uR end end)end
for uS in pairs(d.boardsOff)do pcall(function()if not uS.Parent then uS.Parent=ak end end)end d.lit,d.boardsOff={},{}
end end d.reel={}function d.rollFx(EG)if EG then local uT=ag:FindFirstChild("Remotes")local uU=uT and uT:FindFirstChild("SquishyRollAnimation")
if not uU or type(getconnections)~="function"then return end local EH,EI=pcall(getconnections,uU.OnClientEvent)
for LS,h1 in ipairs(EH and EI or{})do local my=""pcall(function()my=debug.info(h1 .Function,"s")end)if type(my)=="string"and my:find("SquishyHandler",1,true)and not d.reel[h1]then
if pcall(function()h1:Disable()end)then d.reel[h1]=true end end end else for EJ in pairs(d.reel)do pcall(function()EJ:Enable()end)end
d.reel={}end end d.quiet={}function d.quietPlots(EK)if not EK then for LT,EL in pairs(d.quiet)do pcall(function()EL:Enable()end)end
d.quiet={}return end if type(getconnections)~="function"then return end local function mz(EM,EN)local EO,EP=pcall(getconnections,EM)
for LU,h2 in ipairs(EO and EP or{})do local mA=""pcall(function()mA=debug.info(h2 .Function,"s")end)local mB=h2 .Function
if mB and type(mA)=="string"and mA:find(EN,1,true)and not d.quiet[mB]then if pcall(function()h2:Disable()end)then d.quiet[mB]=h2 end
end end end local uV=ak:FindFirstChild("Plots")for LV,h3 in ipairs(uV and uV:GetChildren()or{})do if h3~=c.plot then
mz(h3:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local uW,uX=h3:FindFirstChild("WaxStations"),h3:FindFirstChild("SquishyStack")
if uW then mz(uW.DescendantAdded,"LocalToppingsHandler")end if uX then mz(uX.ChildAdded,"LocalToppingsHandler")end
end end end function d.litPrune()for uY,EQ in pairs(d.lit)do if not EQ:IsDescendantOf(game)then d.lit[uY]=nil pcall(function()uY:Destroy()end)end
end end function d.passText()local ax=function(ER)return K:GetAttribute(ER)end local mC={}local function b0(ES,ET)mC[#mC+1]=(ES and"[x] "or"[  ] ")..ET end
b0(ax("VIP")==true,"VIP: money x1.5, offline +50%")b0(ax("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(ax("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local EU=ax("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(ax("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
b0(ax("FastWax")==true or ax("SuperFastWax")==true,EU.." (the farm times by the game's own timers)")local uZ=(ax("FusePass")==true and"Fuse Pass")or(ax("FusePass4")==true and"Fuse Pass 4")or(ax("FusePass5")==true and"Fuse Pass 5")or nil
b0(uZ~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(uZ or"Fuse pass",y.needFor(""),y.needFor("Big")))local h4=o.data()
local EW=tonumber(h4 and h4 .maxOwned)or 60 b0(ax("PetInventory50")==true or ax("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(h4 and#(h4 .pets or{})or 0,EW,(ax("PetInventory50")==true and ax("PetInventory100")==true)and" (both bag passes)"or""))
local u0=tonumber(ax("PetEquipBought"))or 0 b0(u0>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(y.slots(),u0))
local u1=tonumber(ax("PetWishCredits"))or 0 if u1>0 then b0(true,("%d free wishes: used before cash"):format(u1))end
local u2=tonumber(ax("FinishAllCredits"))or 0 if u2>0 then b0(true,("%d finish-all credits (yours to use)"):format(u2))end
return table.concat(mC,"\n")end function d.extras(h5)pcall(d.quietPlots,h5 and c.plot~=nil)pcall(d.fxPatch,h5)
pcall(d.tops,h5)pcall(d.lights,h5)end d.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function d.hideHud(u3)e.HideHud=u3 local mD=K:FindFirstChildOfClass("PlayerGui")if not mD then return end if u3 then
for LW,fk in ipairs(mD:GetChildren())do if fk:IsA("ScreenGui")and not d.MINE[fk.Name]and fk.Enabled then d.hud[fk]=true fk.Enabled=false end
end if not d.hudConn then d.hudConn=W(mD.ChildAdded:Connect(function(fl)if e.HideHud and fl:IsA("ScreenGui")and not d.MINE[fl.Name]then
task.defer(function()if e.HideHud and fl.Enabled then d.hud[fl]=true fl.Enabled=false end end)end end))end else
for u4 in pairs(d.hud)do pcall(function()if u4 .Parent then u4 .Enabled=true end end)end d.hud={}end end d.CAPS={0,30,15,10}
function d.cap(mE)e.FpsCap=mE local u5=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not u5 then return false end return pcall(u5,mE==0 and 60 or mE)end d.unseen=setmetatable({},{__mode="k"})
function d.hideOne(ap)if ap:IsA("BasePart")or ap:IsA("Decal")or ap:IsA("Texture")then if ap.Transparency<1 then d.unseen[ap]=ap.Transparency ap.Transparency=1 end
elseif ap:IsA("BillboardGui")or ap:IsA("SurfaceGui")or ap:IsA("ParticleEmitter")or ap:IsA("Beam")or ap:IsA("Trail")or ap:IsA("Light")or ap:IsA("Fire")or ap:IsA("Smoke")or ap:IsA("Sparkles")then
if ap.Enabled then d.unseen[ap]=true ap.Enabled=false end end end function d.notMine(EX)return e.HideMine or(c.plot and not EX:IsDescendantOf(c.plot))end
d.hideQ,d.hideI={},1 d.dropQ,d.dropI,d.dropped,d.dropSeen={},1,0,setmetatable({},{__mode="k"})function d.dropIt(h6)
local mF=h6 .Parent local mG=mF and mF.Name=="SquishyStack"and mF.Parent if mG and mG~=c.plot and c.plot and mG.Parent==c.plot.Parent and not d.dropSeen[h6]then
d.dropSeen[h6]=true d.dropQ[#d.dropQ+1]={h6,z()+3}end end function d.dropScan()local u6=c.plot and c.plot.Parent
if not(e.HideBases and u6)then return end for LX,u7 in ipairs(u6:GetChildren())do local u8=u7~=c.plot and u7:FindFirstChild("SquishyStack")
for LY,EY in ipairs(u8 and u8:GetChildren()or{})do d.dropIt(EY)end end end function d.dropStep(EZ)local mH=d.dropQ
while d.dropI<=#mH and os.clock()-EZ<0.003 do local mI=mH[d.dropI]if mI[2]>z()then break end d.dropI=d.dropI+1
if e.HideBases and mI[1].Parent then pcall(function()mI[1]:Destroy()end)d.dropped=d.dropped+1 end end if d.dropI>#mH then d.dropQ,d.dropI={},1 end
end function d.hideStep()local mJ=os.clock()local fm=d.queue if e.Lite and fm and#fm>0 then d.muteI=d.muteI or 1
while d.muteI<=#fm and os.clock()-mJ<0.0015 do pcall(d.muteOne,fm[d.muteI])d.muteI=d.muteI+1 end if d.muteI>#fm then d.queue,d.muteI={},1 end
end if d.dropI<=#d.dropQ then pcall(d.dropStep,mJ)end local h7=d.hideQ if d.hideI>#h7 then return end while d.hideI<=#h7 and os.clock()-mJ<0.004 do
local mK=h7[d.hideI]d.hideI=d.hideI+1 if e.HideBases and mK.Parent and d.notMine(mK)then pcall(d.hideOne,mK)end
end if d.hideI>#h7 then d.hideQ,d.hideI={},1 end end d.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function d.basesMode()return e.HideBases and(e.HideMine and 2 or 1)or 0 end function d.setBases(u9)if e.HideBases then d.bases(false)end
e.HideMine=u9==2 if u9>0 then d.bases(true)end end function d.bases(u_)e.HideBases=u_ local mL=ak:FindFirstChild("Plots")
if not mL then return end if u_ then task.spawn(function()local mM=0 for LZ,h8 in ipairs(mL:GetChildren())do local va=h8~=c.plot and c.plot and h8:FindFirstChild("SquishyStack")
for L0,E0 in ipairs(va and va:GetChildren()or{})do d.dropIt(E0)end if h8~=c.plot or e.HideMine then for L1,E1 in ipairs(h8:GetDescendants())do
if not e.HideBases then return end pcall(d.hideOne,E1)mM=mM+1 if mM%600==0 then task.wait()end end end end end)
if not d.basesConn then d.basesConn=W(mL.DescendantAdded:Connect(function(dx)if e.HideBases and d.notMine(dx)then
pcall(d.hideOne,dx)d.hideQ[#d.hideQ+1]=dx if dx.Parent and dx.Parent.Name=="SquishyStack"then d.dropIt(dx)end
end end))end else for mN,vb in pairs(d.unseen)do pcall(function()if not mN.Parent then return end if type(vb)=="number"then mN.Transparency=vb else mN.Enabled=true end
end)end d.unseen=setmetatable({},{__mode="k"})end end function d.blackOn(E2)local mO=K:FindFirstChildOfClass("PlayerGui")
local bc=mO and mO:FindFirstChild("SABBlack")if not E2 then if bc then bc:Destroy()end return end if bc then return end
bc=Instance.new("ScreenGui")bc.Name,bc.ResetOnSpawn,bc.IgnoreGuiInset,bc.DisplayOrder="SABBlack",false,true,-1000
local dy=Instance.new("Frame")dy.Name,dy.Size,dy.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 dy.BackgroundColor3,dy.BackgroundTransparency=Color3 .new(0,0,0),0
dy.Parent=bc bc.Parent=mO end function d.render(mP)e.NoRender=mP pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not mP)end)
pcall(d.blackOn,mP and e.RenderBlack~=false)end d.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
d.calmed,d.calmedF={},setmetatable({},{__mode="k"})function d.calmScan()if not e.Calm or type(getconnections)~="function"then return 0 end
local E3=game:GetService("RunService")local mQ=0 for L2,E4 in ipairs({"RenderStepped","Heartbeat","Stepped"})do
local E5,vc=pcall(function()return E3[E4]end)local vd,mR=false,nil if E5 and vc then vd,mR=pcall(getconnections,vc)end
if vd and type(mR)=="table"then for L3,h9 in ipairs(mR)do local mS=""pcall(function()local ve=getfenv(h9 .Function).script mS=ve and ve:GetFullName()or""end)
if mS~=""then for L4,E6 in ipairs(d.CALM)do if mS:find(E6,1,true)then local mT=h9 .Function if mT and not d.calmedF[mT]and pcall(function()h9:Disable()end)then
d.calmedF[mT]=true d.calmed[#d.calmed+1]=h9 mQ=mQ+1 end break end end end end end end if#d.calmed>200 then local mU={}for E7=#d.calmed-49,#d.calmed do mU[#mU+1]=d.calmed[E7]end d.calmed=mU
end return mQ end function d.walker()local E8,mV=pcall(function()return require(K.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(E8 and type(mV)=="table"and type(mV.walkTo)=="function")and mV or nil end function d.walkers(E9)local vf={}
local E_,Fa=pcall(debug.getupvalues,E9 .destroy)for L5,vg in ipairs(E_ and Fa or{})do if type(vg)=="table"then
for h_ in pairs(vg)do if type(h_)=="table"and rawget(h_,"model")~=nil and rawget(h_,"position")~=nil then vf[h_]=true end end
end end return vf end function d.walkPatch(vh)local fn=d.walker()if not fn then return 0 end if vh and not d.wkOld then
local vi=fn.walkTo d.wkOld=vi fn.walkTo=function(fo,fp,Fb,mW)local Fc=fp~=nil and pcall(function()return fp.X+fp.Z end)
if not e.Calm or not Fc then return vi(fo,fp,Fb,mW)end fo.target,fo.onArrive=nil,nil pcall(function()fo:teleport(fp)fo:render(0)end)
if mW then task.spawn(mW)end end elseif not vh then if d.wkOld then fn.walkTo,d.wkOld=d.wkOld,nil end return 0
end local mX=0 for aM in pairs(d.walkers(fn))do if aM.target and not aM.destroyed then local vj=aM.model and aM.model:FindFirstChild("Body")and aM.model.Body:FindFirstChild("PetBillboard")
local vk=vj and vj:FindFirstChild("TimerLabel",true)if vk and tostring(vk.Text):find("'s plot!",1,true)then pcall(function()aM:destroy()end)
pcall(function()aM.model:Destroy()end)else local Fd,vl=aM.target,aM.onArrive aM.target,aM.onArrive=nil,nil pcall(function()aM:teleport(Fd)aM:render(0)end)
if vl then task.spawn(vl)end end mX=mX+1 end end return mX end function d.calm(vm)e.Calm=vm if vm then local Fe=d.calmScan()
local mY=0 pcall(function()mY=d.walkPatch(true)end)D(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(Fe,mY>0 and(", "..mY.." stuck pet walks cleared")or""))
else for L6,Ff in ipairs(d.calmed)do pcall(function()Ff:Enable()end)end d.calmed,d.calmedF={},setmetatable({},{__mode="k"})
pcall(d.walkPatch,false)end end function d.restoreAll()pcall(d.unpin)pcall(d.calm,false)if e.HideBases then pcall(d.bases,false)end
if J.arPaused then pcall(J.resume,"script stopped")end pcall(d.lite,false)pcall(d.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(d.blackOn,false)if(e.FpsCap or 0)~=0 then pcall(d.cap,0)end end function d.rejoinSame(vn)if c.rejoining then return end
D("REJOIN this server ("..vn..")")pcall(gq)if c.autoload then pcall(eh,c.autoload)end qF()local Fg=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,K)end)task.delay(25,function()if c.alive then ei(vn..", same server failed")end end)
return Fg end function d.tick()if e.Lite then task.spawn(d.sweep)end if e.HideBases and z()-(d.dropAt or 0)>5 then d.dropAt=z()pcall(d.dropScan)end
if e.Lite and z()-(d.extraAt or 0)>5 then d.extraAt=z()d.gameLow=K:GetAttribute("GraphicsLow")==true pcall(d.litPrune)
pcall(d.lights,true)pcall(d.fxPatch,true)if c.plot then pcall(d.quietPlots,true)end if not next(d.reel)then pcall(d.rollFx,true)end
if not(d.tc and d.tc.old)and z()-(d.topsTry or-100)>60 then d.topsTry=z()pcall(d.tops,true)end end local vo=e.Lite and c.plot and c.plot:FindFirstChild("WaxStations")
if vo then for L7,Fh in ipairs(vo:GetChildren())do local vp=Fh:FindFirstChild("SquishyPlaceHolder")local cO=vp and vp:FindFirstChild("TimerGui")
if cO and cO:IsA("BillboardGui")then if d.bb[cO]==nil then pcall(d.muteOne,cO)elseif cO.Enabled then d.bb[cO]=true cO.Enabled=false end
end end end local Fi,dz=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if Fi and type(dz)=="number"then
d.mem=dz d.memPeak=math.max(d.memPeak,dz)if(e.MemLimit or 0)>0 and dz>e.MemLimit then d.over=(d.over or 0)+((dz>e.MemLimit+250)and 20 or 1)
if d.over>=20 and not c.busy then d.over=-600 d.rejoinSame(("memory %d MB > %d MB"):format(dz,e.MemLimit))end
elseif(d.over or 0)>0 then d.over=0 end end if z()-(d.noteAt or 0)>1800 then d.noteAt=z()D(("health: %d fps, %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
end end c.sellWords={"sell","trash","discard","dispose","bin"}local function mZ(ia)if type(ia)~="string"then return false end
ia=ia:lower()for L8,Fj in ipairs(c.sellWords)do if ia:find(Fj,1,true)then return true end end return false end
local function Fk()local vq=ag:FindFirstChild("Remotes")local m0=vq and vq:FindFirstChild("SellSquishy")if not(m0 and m0:IsA("RemoteEvent"))then return false end
if not pcall(function()m0:FireServer()end)then return false end return ao(function()return ad()==nil end,1.5)
end local function Fl()if c.sellSpot and c.sellSpot.Parent then return c.sellSpot end if z()-c.sellSearchAt<20 then return nil end
c.sellSearchAt=z()local vr=aq()local vs=vr and vr.HumanoidRootPart.Position local fq,vt for L9,dA in ipairs((c.plot or ak):GetDescendants())do
if dA:IsA("ProximityPrompt")and(mZ(dA.ActionText)or mZ(dA.ObjectText)or mZ(dA.Name))then local vu=pC(dA)local m1=(vu and vs)and(vu-vs).Magnitude or 1e9
if m1<=400 and(not fq or m1<vt)then fq,vt=dA,m1 end end end c.sellSpot=fq c.noSellSpot=(fq==nil)return fq end
local function vv()local ib=ad()if not ib then c.holding=false return false end if aP(ib)then return false end
if q.isLimited(ib)then return false end local m2=am(T(ib))if Fk()then c.sold,c.holding,c.sellFails=c.sold+1,false,0
c.carryBlind,c.attrStale=z()+2.5,0 D("SOLD "..m2)return true end local dB=Fl()if dB then local vw=d6(dB)if vw then
cr(vw,dB)local vx=ad()if vx and not aP(vx)then local Fm,Fn=eo(dB,function()return ad()==nil end,function()return dB.Enabled end)
if Fm then c.sold,c.holding,c.sellFails=c.sold+1,false,0 D(("SOLD %s at %s via %s"):format(m2,gl(dB),Fn))return true
end end end end c.sellFails=c.sellFails+1 D("could not sell "..m2 .." ("..c.sellFails..")")return false end local Fo={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function Fp(dC)local ic=gl(dC):lower()for L_,Fq in ipairs(Fo)do if ic:find(Fq,1,true)then return 0 end end
local bd,as=dC.Name:lower(),0 local function a0(Fr,Fs)return Fr:find(Fs,1,true)~=nil end if a0(bd,"collect")then as=as+60 end
if a0(bd,"cash")or a0(bd,"money")then as=as+45 end if a0(bd,"income")or a0(bd,"claim")then as=as+35 end if a0(bd,"coin")or a0(bd,"earn")or a0(bd,"green")then as=as+20 end
if bd=="pad"or bd=="touch"then as=as+25 end if as==0 and(a0(ic,"collect")or a0(ic,"cash")or a0(ic,"money"))then as=25 end
if as==0 then return 0 end local fr=dC.Color if fr.G>0.5 and fr.G>fr.R*1.4 and fr.G>fr.B*1.4 then as=as+15 end
if math.min(dC.Size.X,dC.Size.Y,dC.Size.Z)<2 then as=as+5 end return as end local function Ft()if c.padPart and c.padPart.Parent then return c.padPart end
if not c.plot or z()-c.padSearchAt<20 then return nil end c.padSearchAt=z()local ie,fs,m3={},nil,29 for Ma,ig in ipairs(c.plot:GetDescendants())do
if ig:IsA("BasePart")then local ih=Fp(ig)if ih>0 then ie[#ie+1]={s=ih,p=ig}if ih>m3 then fs,m3=ig,ih end end end
end table.sort(ie,function(Fu,Fv)return Fu.s>Fv.s end)c.padCands,c.padPart=ie,fs if fs then D("collect pad: "..gl(fs).." (score "..m3 ..")")end
return fs end local m4="SAB_pad_v1.txt"local function Fw(Fx)if type(writefile)=="function"then pcall(writefile,m4,table.concat({Fx:GetComponents()},","))end
end local function Fy()if type(isfile)~="function"or type(readfile)~="function"then return nil end local Fz,vy=pcall(function()if isfile(m4)then return readfile(m4)end end)
if not Fz or type(vy)~="string"then return nil end local ii={}for FA in vy:gmatch("[^,]+")do ii[#ii+1]=tonumber(FA)end
if#ii==12 then return CFrame.new(unpack(ii))end end local function FB(m5,ij,FC)local FD=dd(m5)local m6=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
local a1=(m6 and m6:IsA("BasePart"))and(m6 .Position-ij)or Vector3 .new(1,0,0)a1=Vector3 .new(a1 .X,0,a1 .Z)if a1 .Magnitude<0.05 then a1=Vector3 .new(1,0,0)end
a1=a1 .Unit for FE=0,7 do local ik=FE*math.pi/4 local FF=Vector3 .new(a1 .X*math.cos(ik)-a1 .Z*math.sin(ik),0,a1 .X*math.sin(ik)+a1 .Z*math.cos(ik))
local il=ij+FF*(FC+5)local m7=g0(il.X,ij.Y,il.Z)if m7 and math.abs(m7 .Y-ij.Y)<8 then aE(m5,Vector3 .new(il.X,m7 .Y+FD,il.Z))
if kt(m5,0.7)then return true end end end return false end local function FG()c.lastCollect=z()local ft=aq()if not ft then return end
local vz,FH=ft.HumanoidRootPart,dd(ft)local fu,vA,fv,m8=nil,4,nil,"?"local m9=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if c.manualPad and m9 and m9:IsA("BasePart")then fu,m8=(m9 .CFrame*c.manualPad).Position,"manual pad"else local bx=Ft()
if bx then fu=Vector3 .new(bx.Position.X,bx.Position.Y+bx.Size.Y/2+FH,bx.Position.Z)vA,fv,m8=math.max(bx.Size.X,bx.Size.Z)/2,bx,bx.Name
end end if not fu then D("COLLECT: pad not found - stand on it and tap SET PAD")return end local m_=bl()aE(ft,fu)
if fv and type(firetouchinterest)=="function"then pcall(firetouchinterest,vz,fv,0)end ah(e.PadDwell)if fv and type(firetouchinterest)=="function"then pcall(firetouchinterest,vz,fv,1)end
ah(0.5)c.collected=c.collected+1 local na=bl()D(("COLLECTED (%s) %s"):format(m8,(m_ and na and na>m_)and("+$"..av(na-m_))or"no cash change seen"))
FB(ft,fu,vA)end q.disc,q.need,q.best,q.waxing,q.order,q.placedAt=nil,{},{},{},{},{}q.discAt,q.modAt,q.sentAt,q.msg,q.nNeed,q.nWax,q.fails=-100,-100,-100,"",0,0,0
function q.on()return e.AutoIndex or(e.Best or 0)>0 or e.BestCrate end q.limNames={pecanpie=true,turkey=true}
function q.isLimited(vB)if type(vB)~="string"then return false end local nb=T(vB)if q.limNames[nb]or ae.rar[nb]=="Limited"then return true end
pcall(q.mods)for FI,vC in pairs(q.si or{})do if type(vC)=="table"and vC.rarity=="Limited"and T(FI)==nb then return true end
end return false end function q.limitedHere()local nc=e.MainAccount return type(nc)~="string"or nc==""or nc:lower()==K.Name:lower()
end function q.mods()if q.si and z()-q.modAt<120 then return true end local nd=ag:FindFirstChild("Modules")if not nd then return false end
local function im(FJ)local vD=nd:FindFirstChild(FJ)if not vD then return nil end local FK,vE=pcall(require,vD)
return(FK and type(vE)=="table")and vE or nil end q.si,q.arm,q.ci=im("SquishyInfo"),im("AutoRollRules"),im("CrateInfo")
q.modAt=z()pcall(function()for Mb,ne in ipairs(nd:GetChildren())do if ne:IsA("ModuleScript")and ne.Name:match("^%u%a+Config$")then
local io=im(ne.Name)for Mc,nf in ipairs({"freeButter","paidButter"})do if io and type(io[nf])=="string"and io[nf]~=""then q.limNames[T(io[nf])]=true end
end end end end)if not q.si then return false end local ng={}if q.arm and type(q.arm.tierOf)=="table"then for nh in pairs(q.arm.tierOf)do
local ip=q.si[nh]if type(ip)=="table"and ip.rarity~="Limited"and not ip.incomeType and not ip.hiddenAfter then ng[T(nh)]=nh end
end end q.roll=ng local iq={}for FL,FM in pairs(ng)do local fw=q.si[FM]if type(fw)=="table"and type(fw.income)=="number"and not fw.incomeType then
iq[#iq+1]={k=FL,inc=fw.income,pr=tonumber(fw.price)or 0}end end table.sort(iq,function(ni,nj)if ni.inc~=nj.inc then return ni.inc>nj.inc end return ni.pr>nj.pr end)
q.order=iq local ir,nk,nl local FN=(q.ci and type(q.ci.crates)=="table")and q.ci.crates or{}for FO,nm in pairs(FN)do
local nn=type(nm)=="table"and tonumber(nm.price)if nn and(not nk or nn>nk)then ir,nk,nl=FO,nn,nm.title end end
q.bestCrate,q.bestCrateName=ir and M.key(ir),ir q.bestCrateTitle=nl and M.key(nl)or nil return true end function q.rank(FP)
local FQ,FR=pcall(function()return q.arm.rankOf(FP)end)return(FQ and tonumber(FR))or 0 end function q.loadDisc(vF)
if type(vF)~="table"then return end local vG={}for FS,FV in pairs(vF)do if FV then vG[T(tostring(FS))]=true end end
q.disc,q.discAt=vG,z()end function q.fetch()q.discAt=z()local vH=ag:FindFirstChild("Remotes")local vI=vH and vH:FindFirstChild("GetSquishiesDiscovered")
if not vI then return end local FW,FX=pcall(function()return vI:InvokeServer()end)if FW then q.loadDisc(FX)end
end function q.scanWax()local no={}local vJ=c.plot and c.plot:FindFirstChild("WaxStations")if vJ then for Md,vK in ipairs(vJ:GetChildren())do
local vL=vK:FindFirstChild("SquishyPlaceHolder")if vL and vK:GetAttribute("HasSquishy")then for Me,vM in ipairs(vL:GetChildren())do if vM:IsA("Model")then no[T(vM.Name)]=true end end
end end end for vN,FY in pairs(q.placedAt)do if z()-FY<20 then no[vN]=true else q.placedAt[vN]=nil end end q.waxing=no
end function q.compute()local vO,np,nq={},0,0 if q.disc then for nr in pairs(q.roll or{})do if not q.disc[nr]then
if q.waxing[nr]then nq=nq+1 else vO[nr],np=true,np+1 end end end end q.need,q.nNeed,q.nWax=vO,np,nq local vP,ns={},e.Best or 0
local nt=(ns==4)and q.stackMin or nil for FZ,vQ in ipairs(q.order)do if(nt and vQ.inc>nt)or(not nt and FZ<=(ns==4 and 1 or ns))then vP[vQ.k]=true end
end q.best=vP end function q.readStack()q.stackAt=z()local vR=ag:FindFirstChild("Remotes")local vS=vR and vR:FindFirstChild("EditStack")
if not vS then return end local F0,dD=pcall(function()return vS:InvokeServer("State",nil)end)if not(F0 and type(dD)=="table"and type(dD.state)=="table"and type(dD.state.entries)=="table")then return end
local is for Mf,vT in ipairs(dD.state.entries)do local fy=type(vT)=="table"and q.si and q.si[tostring(vT.name)]
if type(fy)=="table"and type(fy.income)=="number"and not fy.incomeType and(not is or fy.income<is)then is=fy.income end
end q.stackMin=is q.stackFull=#dD.state.entries>=(tonumber(dD.state.capacity)or 100)end function q.want(nu)if(e.Best or 0)>0 and(next(q.best)or(e.Best==4 and q.stackMin))then
if q.best[nu]then return true end elseif e.Targets[nu]then return true end return e.AutoIndex==true and q.need[nu]==true
end function q.any()return next(e.Targets)~=nil or((e.Best or 0)>0 and next(q.best)~=nil)or(e.AutoIndex and next(q.need)~=nil)
or e.Best==4 end function q.placed(F1)local fz=T(F1)q.placedAt[fz],q.waxing[fz]=z(),true if q.need[fz]then q.need[fz],q.nNeed,q.nWax=nil,math.max(0,q.nNeed-1),q.nWax+1
D(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(am(fz)))if q.on()then task.spawn(pcall,q.sync,true)end
end end function q.rulesNow()local fA,fB={},{}for F2,F3 in pairs(q.roll or{})do if q.want(F2)then fA[F3]=true end end
for vU,nv in pairs((q.ci and type(q.ci.crates)=="table")and q.ci.crates or{})do if M.wanted(vU)or(type(nv)=="table"and type(nv.title)=="string"and M.wanted(nv.title))then fB[vU]=true end
end if not next(fA)and not next(fB)then return nil end if q.arm and type(q.arm.encode)=="function"then local F4,vV=pcall(q.arm.encode,{rarities={},butters=fA,crates=fB,index=false})
if F4 and type(vV)=="string"then return vV end end local function vW(F5)local it={}for F6 in pairs(F5)do it[#it+1]=F6 end table.sort(it)return table.concat(it,",")end
local fC="adv:"if next(fA)then fC=fC..";butters:"..vW(fA)end if next(fB)then fC=fC..";crates:"..vW(fB)end return fC
end function q.canon(F7)local iu={}for vX in tostring(F7 or""):gmatch("[^;]+")do local nw,vY=vX:match("^(%a+):(.*)$")
if not nw then nw,vY="r",vX:gsub("^adv:","")end for F8 in vY:gmatch("[^,]+")do iu[#iu+1]=nw.."="..F8 end end table.sort(iu)
return table.concat(iu,"|")end function q.sync(F9)if K:GetAttribute("AutoRoll")~=true then return end if z()<(q.pauseUntil or 0)then return end
local cP=q.rulesNow()if not cP or#cP>1900 then return end if q.canon(K:GetAttribute("AutoRollRules"))==q.canon(cP)then q.fails=0 return end
if not F9 and z()-q.sentAt<4 then return end local vZ=ag:FindFirstChild("Remotes")local v0=vZ and vZ:FindFirstChild("AutoRollAction")
if not v0 then return end q.fails=q.fails+1 if q.fails>4 then q.fails,q.pauseUntil=0,z()+300 D("the game did not take the Auto Roll choices - trying again in 5 min")
return end q.sentAt=z()E.replaying=true pcall(function()v0:FireServer("Rules",cP)end)E.replaying=false e.ARrules=cP
local iv,iw=0,0 for Mg in(cP:match("butters:([^;]*)")or""):gmatch("[^,]+")do iv=iv+1 end for Mh in(cP:match("crates:([^;]*)")or""):gmatch("[^,]+")do iw=iw+1 end
local v1=iv.."/"..iw if q.told~=v1 then q.told=v1 D(("auto roll now stops on %d butters and %d crates"):format(iv,iw))end
end function q.tick()if not q.mods()then q.msg="index: the game's butter list cannot be read"return end if z()-q.discAt>30 then q.fetch()end
q.scanWax()if e.Best==4 and z()-(q.stackAt or-100)>60 then q.readStack()end q.compute()if q.on()then q.sync(false)end
local aS={}if e.AutoIndex then aS[#aS+1]=not q.disc and"index: reading..."or(q.nNeed+q.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(q.nNeed,q.nWax))end if e.Best==4 then local fD=0 for Mi in pairs(q.best)do fD=fD+1 end
aS[#aS+1]=fD==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(fD,fD==1 and""or"s")
elseif(e.Best or 0)>0 and q.order[1]then aS[#aS+1]="best: "..am(q.order[1].k)end if e.BestCrate and q.bestCrateName then aS[#aS+1]="crate: "..q.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if P.got>0 then aS[#aS+1]="shower: "..P.got end q.msg=#aS>0 and table.concat(aS," | ")or"index / best: off"end
q.heard={}q.feed={}function q.feedAdd(F_)q.feed[#q.feed+1]=os.date("%H:%M ")..F_ if#q.feed>40 then table.remove(q.feed,1)end
end function q.admin(v2,az,ix)if v2~="Effect"then q.feedAdd(tostring(v2)..(az~=nil and(": "..tostring(az):sub(1,80))or""))
return end if az~="ShowerTaken"and az~="GoalPoint"then q.feedAdd(tostring(az))end if az=="Shower"then P.add(ix)return end
if az=="ShowerTaken"then P.gone(ix)return end if az=="ShowerClear"then P.drops={}return end if az=="WaxGlow"then
local nx=type(ix)=="table"and tonumber(ix.SnapAt)if nx then q.snapAt=nx D(("ADMIN: every wax finishes in %ds%s"):format(math.floor(nx-o.srv()),(e.SnapGlaze~=false and e.Teams and e.TeamGlaze~="")and" - glaze team on for it"or""))
end return end az=tostring(az)cn("Admin "..az)if az~="GoalPoint"and z()-(q.heard[az]or-100)>30 then q.heard[az]=z()
D("ADMIN: "..az)end end P.drops,P.tried,P.got,P.miss={},{},0,0 function P.add(ny)if type(ny)~="table"or type(ny.Pieces)~="table"then return end
for Mj,a2 in pairs(ny.Pieces)do if type(a2)=="table"and a2 .Id~=nil and a2 .Position~=nil then P.drops[a2 .Id]={id=a2 .Id,butter=tostring(a2 .Butter or"?"),rar=tostring(a2 .Rarity or"?"),star=a2 .Star==true,
pos=a2 .Position,opens=tonumber(a2 .OpensAt)or 0,ends=tonumber(a2 .ExpiresAt)or 0}end end end function P.gone(fE)
if type(fE)~="table"or fE.Id==nil then return end P.drops[fE.Id]=nil if tonumber(fE.UserId)==o.uid then P.mine=fE.Id end
end function P.pick()local nz=o.srv()local nA,v3 for v4,cQ in pairs(P.drops)do if nz>=cQ.ends-0.3 then P.drops[v4]=nil
elseif nz>=cQ.opens-0.2 and(P.tried[v4]or 0)<3 then local v5=(aP(cQ.butter)and 1e6 or 0)+(cQ.star and 1e5 or 0)+q.rank(cQ.rar)*100-(cQ.ends-nz)
if not nA or v5>v3 then nA,v3=cQ,v5 end end end return nA end function P.due()return e.Shower and c.running and next(P.drops)~=nil and not ad()and P.pick()~=nil
end function P.grab()local aT,nB=P.pick(),aq()if not(aT and nB)then return end P.tried[aT.id]=(P.tried[aT.id]or 0)+1
if d.hold then pcall(d.unpin,true)end aE(nB,aT.pos+Vector3 .new(0,dd(nB)+0.5,0))ao(function()return P.mine==aT.id or ad()~=nil or not P.drops[aT.id]end,1.5)
if P.mine==aT.id or ad()then P.got,P.drops[aT.id]=P.got+1,nil D(("GRABBED %s [%s]%s from the admin shower"):format(am(T(aT.butter)),aT.rar,aT.star and" (star)"or""))
elseif not P.drops[aT.id]then P.miss=P.miss+1 end end local fF local function v6()if c.capHit then if e.AutoStart and z()-(c.capAt or 0)>300 then
c.capHit,c.placeFails=false,0 D("trying again after being stopped for 5 minutes")fF(true,true)else return nil,c.capMsg,"bad"
end end if c.busy then return nil,c.busyText,"ok"end if not aq()then return nil,"waiting for character","wait"end
if not c.plot or not c.plot.Parent then c.plot,c.padPart,c.sellSpot=bG(),nil,nil if not c.plot then return nil,"own plot not found yet","wait"end
end if not q.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local nC,v7=gn()
local cR=ad()if cR then local b1=am(T(cR))if q.isLimited(cR)and not q.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(b1,e.MainAccount),"wait"
end if not aP(cR)and not q.isLimited(cR)then local nD=(ab.gift and T(ab.gift)==T(cR)and z()-ab.giftAt<600)and"gift"or"not ticked"
if not e.SellJunk then return nil,("holding %s (%s) - selling is off"):format(b1,nD),"bad"end if c.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(b1,nD),"bad"end return"sell",("selling %s (%s)"):format(b1,nD),"warn"
end if e.NoWax and not(type(e.WaxOk)=="table"and e.WaxOk[T(cR)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(b1),"wait"end
if nC<1 then return nil,("holding %s - 0 free stations"):format(b1),"wait"end if A.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(b1),"wait"end
return"place",("waxing %s (%d free)"):format(b1,nC),"ok"end c.holding=false if e.Crates and not j.waiting and z()-(j.scanAt or 0)>1 and z()>(j.quietUntil or 0)then
j.scanAt=z()local nE=c.plot:FindFirstChild("CrateStand")if nE then for Mk,fG in ipairs(nE:GetDescendants())do
if fG:IsA("ProximityPrompt")and fG.Enabled and kK(fG)then local by=fG.ObjectText if by==""then by=c7(nE,"TitleLabel")or""end
if by~=""and M.wanted(by)then local Ga=gj(by):gsub("crate$","")local v8 for v9 in pairs(ae.members)do if gj(v9)==Ga then v8=v9 end end
j.waiting,j.at,j.title,j.prompt=true,z(),by,fG j.data={name=(by:gsub("%s","")),rarity=v8,title=by}D(by.." found waiting on your stand")
end break end end end end local v_=M.wanted(j.data and j.data.name)or M.wanted(j.title)if e.Crates and(j.on or j.waiting)and v_ then
local a3=j.title if z()<(j.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(a3),"bad"
end if j.on then if c.crateFails>=3 then j.ignoreUntil,c.crateFails=z()+120,0 D("could not press the "..a3 .." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(a3),"bad"end if z()-j.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(a3),"bad"
end if j.byYou and z()-j.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
a3,math.ceil(60-(z()-j.openedAt))),"idle"end return"cratesmart",("opening %s"):format(a3),"ok"end if j.at and z()-j.at>j.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(a3,math.floor(j.GIVEUP/60)),"bad"
end if j.summonFails>=3 then if z()-j.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(a3,
math.ceil(45-(z()-j.lastFail))),"bad"end j.summonFails,j.nearFails,j.prompt=0,0,nil D("trying the "..a3 .." again")
end if z()-j.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(a3),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(a3,(j.learned and j.learned.mode~="window")and" directly"or""),"ok"
end if(j.on or j.waiting)and not v_ then local wa=j.title..tostring(j.rolledAt)if j.told~=wa then j.told=wa D(j.title.." is not ticked - leaving it to the game")
end end if j.rolled and not j.waiting and z()-j.rolledAt<6 and M.wanted(j.rolled)then return nil,j.rolled.." rolled - waiting for it to land","wait"
end if nC<1 then c.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(v7,v7),"wait"
end local nF=pQ()if not nF then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local dE=cl()
if dE and rd(dE.name)then c.matchSince=nil if not e.Crates then return nil,("%s on the pad - crate opening is off"):format(dE.name),"idle"end
if z()-j.lastFail<8 then return nil,("%s on the pad - could not open it"):format(dE.name),"bad"end if not rx()then return nil,("%s rolled - waiting for it to land on the stand"):format(dE.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(dE.name),"ok"end local b2=kr()if b2 .state~="match"then
c.matchSince=nil if b2 .state=="skip"and not nF.Enabled then return nil,b2 .text.." (sold out)","idle"end return nil,b2 .text,b2 .level
end if not nF.Enabled then c.matchSince=nil return nil,"target on pad but Buy is off","wait"end local dF=z()if dF<c.noCashUntil then
local wb,Gb=cm()if wb then return nil,("cash short: have $%s, price ~$%s"):format(av(wb),av(Gb)),"bad"end return nil,(cm()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
av(bl()),math.ceil(c.noCashUntil-dF)),cm()and"bad"or"wait"end if dF-c.lastBuyAt<e.BuyGap then return nil,"cooldown after last buy","wait"end
do local wc,wd=cm()if wc then c.noCashUntil=dF+8 return nil,("cash short: have $%s, price %s - not buying"):format(av(wc),wd==math.huge and"unreadable"or("~$"..av(wd))),"bad"
end end c.matchSince=c.matchSince or dF local we=dF-c.matchSince if we<e.Confirm then return nil,("confirming %s (%.2fs)"):format(b2 .shown,we),"ok"end
return"buy",("buying %s via %s"):format(b2 .shown,b2 .src),"ok"end d.DEPTH=11 function d.pinTick()local wf=d.hold
if not wf then return end local nG=K.Character local nH=nG and nG:FindFirstChild("HumanoidRootPart")if not nH then return end
nH.CFrame=wf nH.AssemblyLinearVelocity=Vector3 .new(0,0,0)for Ml,iy in ipairs(nG:GetChildren())do if iy:IsA("BasePart")and iy.CanCollide then d.noclip[iy]=true iy.CanCollide=false end
end end d.noclip=setmetatable({},{__mode="k"})function d.pin(Gc,wg)d.hold=Gc if wg then d.surface=wg end end function d.unpin(Gd)
if not d.hold then return end d.hold=nil for wh in pairs(d.noclip)do pcall(function()if wh.Parent then wh.CanCollide=true end end)end
d.noclip=setmetatable({},{__mode="k"})local wi=aq()if wi and d.surface and not Gd then aE(wi,d.surface.Position,d.surface.Position+d.surface.LookVector)
ah(0.1)end end function d.home()local bz,wj=c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder"),aq()
if not(bz and bz:IsA("BasePart")and wj)then return nil end local wk=pF()or bz.Position local iz=Vector3 .new(wk.X-bz.Position.X,0,wk.Z-bz.Position.Z)
iz=iz.Magnitude>0.1 and iz.Unit or Vector3 .new(0,0,1)local iA=bz.Position+iz*6 local wl=g0(iA.X,bz.Position.Y,iA.Z,{bz})
return CFrame.new(iA.X,(wl and wl.Y or bz.Position.Y)+dd(wj),iA.Z)end function d.ground(Ge,wm,Gf)local nI,nJ={K.Character},nil
for Mm=1,12 do local nK=RaycastParams.new()nK.FilterType=Enum.RaycastFilterType.Exclude nK.FilterDescendantsInstances=nI
local iB=ak:Raycast(Vector3 .new(Ge,wm,Gf),Vector3 .new(0,-2000,0),nK)if not iB then break end nJ,wm=iB,iB.Position.Y-0.05
nI[#nI+1]=iB.Instance end return nJ and nJ.Position.Y end function d.parkHome()local nL=d.home()if not nL then return false end
local dG=nL.Position local Gg=d.ground(dG.X,dG.Y+300,dG.Z)or(dG.Y-3)d.pin(CFrame.new(dG.X,Gg-8,dG.Z),nL)return true
end d.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function d.ghostMode()return e.Ghost and 2 or(e.GhostHelps and 1 or 0)end
function d.setGhost(iC)e.Ghost,e.GhostHelps=iC==2,iC==1 if iC<2 then task.spawn(function()while c.busy do ah(0.1)end
if d.ghostMode()<2 and d.hold and not F.home then pcall(d.unpin)end end)end d.paintGhost()D("ghost: "..d.GHOST[iC][1]:sub(8):lower())
end function d.cycleGhost()d.setGhost((d.ghostMode()+1)%3)end function d.parkTick()if not(e.Ghost and c.running)or d.hold or c.busy then return end
local Gh=aq()if not Gh or H.seat()then return end d.parkHome()end H.n,H.fails,H.nextAt,H.msg,H.lost=0,0,0,"no campfire right now",0
function H.uid()local Gi,Gj=pcall(function()return K.UserId end)return Gi and Gj or 0 end function H.seat()local wn=ak:FindFirstChild("NightSeats")
if wn then for Mn,nM in ipairs(wn:GetChildren())do if nM.Name=="LogSeat"and nM:GetAttribute("Occupant")==H.uid()then return nM end
end end local wo=K.Character local wp=wo and wo:FindFirstChildOfClass("Humanoid")local nN=wp and wp.SeatPart return(nN and nN.Name=="LogSeat")and nN or nil
end function H.logs()local wq=ak:FindFirstChild("NightSeats")local nO,nP={},{}for Mo,cS in ipairs(wq and wq:GetChildren()or{})do
local nQ=cS.Name=="LogSeat"and cS:FindFirstChildOfClass("ProximityPrompt")if nQ then nO[#nO+1]=cS local nR=cS:GetAttribute("Occupant")
local Gk=(nR~=nil and nR~=0 and nR~="")or(cS:IsA("Seat")and cS.Occupant~=nil)if not Gk and nQ.Enabled then nP[#nP+1]={st=cS,p=nQ}end
end end return nO,nP end function H.due()if not(e.Campfire and c.running)or z()<H.nextAt then return false end
local Gl=ak:FindFirstChild("NightSeats")if not Gl then if H.wasOn then H.wasOn,H.fails,H.lost=false,0,0 end H.msg="no campfire now (weather events)"
return false end H.wasOn=true if H.seat()then H.sitAt=H.sitAt or z()H.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(K:GetAttribute("CampfireBoost")or"?"))
return false end if H.sitAt then H.lost,H.sitAt=H.lost+1,nil if H.lost>=4 then H.nextAt,H.msg=z()+600,"kept losing the seat - leaving the campfire for 10 min"
D(H.msg)return false end end return true end function H.sit()local Gm,fH=ak:FindFirstChild("NightSeats"),aq()
if not Gm or not fH then return end local iD,fI=H.logs()if#iD==0 then local Gn=ak:FindFirstChild("NightCampfire")
local Go,nS=pcall(function()return Gn:GetPivot().Position end)if not Go then H.nextAt,H.msg=z()+10,"the campfire is not loaded yet"return end
d.unpin(true)pcall(function()K:RequestStreamAroundAsync(nS,3)end)aE(fH,nS+Vector3 .new(0,3,9),nS)ao(function()iD,fI=H.logs()return#iD>0 end,6)
if#iD==0 then H.nextAt,H.msg=z()+15,"the campfire's logs did not load - trying again soon"return end end local wr=fH.HumanoidRootPart.Position
if#fI==0 then H.nextAt,H.msg=z()+10,"the campfire is full - waiting for a log"return end table.sort(fI,function(Gp,Gq)return(Gp.st.Position-wr).Magnitude<(Gq.st.Position-wr).Magnitude end)
local nT,Gr=fI[1].st,fI[1].p d.unpin(true)local dH=nT:IsA("BasePart")and nT.CFrame or CFrame.new(nT:GetPivot().Position)
aE(fH,dH.Position+dH.LookVector*2+Vector3 .new(0,2.5,0),dH.Position)ah(0.25)local Gs=eo(Gr,function()return H.seat()~=nil end)
if not Gs then aE(fH,dH.Position+Vector3 .new(0,2,0),dH.Position+dH.LookVector)ao(function()return H.seat()~=nil end,1.5)
end if H.seat()then H.n,H.fails,H.sitAt=H.n+1,0,z()D(("SAT at the campfire (+%s%% cash)"):format(tostring(K:GetAttribute("CampfireBoost")or"?")))
else H.fails=H.fails+1 H.nextAt=z()+(H.fails>=3 and 60 or 5)H.msg="could not sit at the campfire"..(H.fails>=3 and" - trying again in a minute"or"")
if H.fails<=3 then D(H.msg)end end end J.msg,J.nextAt,J.at,J.pulls,J.claims,J.pullLeft,J.collectLeft,J.events="",0,0,0,0,0,0,{}
function J.refresh()J.at=z()local nU=ag:FindFirstChild("Remotes")if not nU then return end local fJ,nV,dI=0,0,{}
local ws,dJ=pcall(function()return nU.ClanRequest:InvokeServer("state")end)if ws and type(dJ)=="table"and type(dJ.data)=="table"then dJ=dJ.data end
local wt=ws and type(dJ)=="table"and dJ.tasks for Mp,b3 in ipairs(wt and wt.list or{})do if not b3 .done and b3 .kind=="pull"then fJ=math.max(fJ,(b3 .goal or 0)-(b3 .progress or 0))end
if not b3 .done then dI[#dI+1]=("%s %d/%d"):format(tostring(b3 .text),b3 .progress or 0,b3 .goal or 0)end end
J.events={}for Mq,dK in ipairs(nU:GetChildren())do if dK:IsA("RemoteFunction")and dK.Name:match("^%u%a+Action$")and dK.Name~="CrateAction"and dK.Name~="AutoRollAction"then
local Gt,fK=pcall(function()return dK:InvokeServer("state")end)if Gt and type(fK)=="table"and fK.live==true and type(fK.quests)=="table"then
J.events[#J.events+1]={r=dK,st=fK}for Mr,aU in ipairs(fK.quests)do if not aU.done and aU.kind=="pull"then fJ=math.max(fJ,(aU.goal or 0)-(aU.progress or 0))end
if not aU.done and aU.kind=="collect"then nV=math.max(nV,(aU.goal or 0)-(aU.progress or 0))end if not aU.done then dI[#dI+1]=("%s %d/%d"):format(tostring(aU.text),aU.progress or 0,aU.goal or 0)end
end end end end J.pullLeft,J.collectLeft=fJ,nV J.msg=#dI>0 and("open: "..table.concat(dI,", "))or"all quests done for today"
end function J.claim()for Ms,fL in ipairs(J.events)do local wu=fL.r.Name:gsub("Action$","")for Mt,dL in ipairs(fL.st.quests)do
if dL.done and not dL.claimed then local Gu,wv=pcall(function()return fL.r:InvokeServer("claimQuest",dL.id)end)
if Gu and not(type(wv)=="table"and wv.ok==false)then J.claims=J.claims+1 D(("CLAIMED %s quest: %s (+%s)"):format(wu,tostring(dL.text),tostring(dL.points or dL.treats or"?")))
end ah(0.4)end end if fL.st.bonusReady==true then local Gv=pcall(function()return fL.r:InvokeServer("claimBonus")end)
if Gv then D(("CLAIMED %s daily quest bonus"):format(wu))end ah(0.4)end end end function J.tick()if not(e.Quests and c.running)then
if J.arPaused then J.resume("quests switched off")end return end if z()-J.at<(J.pullLeft>0 and 20 or 90)then return end
J.refresh()pcall(J.claim)if J.pullLeft<=0 and J.arPaused then J.resume("lever quests done")end end function J.pullDue()
return e.Quests and c.running and J.pullLeft>0 and z()>=J.nextAt and not E.busy end function J.lever()local ww=c.plot and c.plot:FindFirstChild("Lever")
local nW=ww and ww:FindFirstChild("Wheel")return nW and nW:FindFirstChildWhichIsA("ProximityPrompt"),nW end function J.resume(Gw)
J.arPaused=false if J.arWas then J.arWas=false e.AutoRoll=true task.spawn(E.apply,Gw)end end function J.pull()
local fM,nX=J.lever()if not fM or not nX or not nX:IsA("BasePart")then J.nextAt,J.msg=z()+300,"your lever was not found"return end
if not J.arPaused then J.arPaused=true J.arWas=e.AutoRoll if e.AutoRoll then e.AutoRoll=false E.apply("pulling the lever for a quest",true)
if E.isOn()then J.nextAt=z()+30 return end end D(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(J.pullLeft))
end if not fM.Enabled then J.nextAt=z()+1 return end cr(nX,fM)J.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,fM))then q1(fM)end
J.pulls=J.pulls+1 J.pullLeft=J.pullLeft-1 ah(0.6)if J.asked then J.nextAt=z()+600 D(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(J.asked)))
J.resume("a butter the game wants kept is on the pad")return end J.nextAt=z()+2.5 if J.pullLeft<=0 then J.at=0 end
end F.skip,F.skipN,F.n,F.calls,F.fails,F.nextAt,F.msg,F.tries={},0,0,0,0,0,"off",{}function F.can(b4,Gx)local nY=b4:GetAttribute("PourOwner")
if type(nY)~="number"or nY==o.uid or not b4:GetAttribute("HasSquishy")then return false end if b4:GetAttribute("PourLong")~=true or b4:GetAttribute("PourFull")==true then return false end
local nZ=b4:GetAttribute("PourId")if nZ==nil or F.skip[nZ]then return false end local wx,n0,Gy=b4:GetAttribute("Helpers"),0,tostring(o.uid)
if type(wx)=="string"then for Gz in wx:gmatch("[^,%s]+")do n0=n0+1 if Gz==Gy then return false end end end if n0>=6 then return false end
local iE=A.left(b4)if not iE then local wy=tonumber(b4:GetAttribute("PourEnd"))iE=wy and(wy-Gx)end if not iE or iE<=75 then return false end
local n1=game:GetService("Players"):GetPlayerByUserId(nY)if not n1 or n1:GetAttribute("WaxHelpOff")==true then return false end
return true,n1,nZ end function F.list()local n2,GA={},o.srv()local wz=ak:FindFirstChild("Plots")for Mu,wA in ipairs(wz and wz:GetChildren()or{})do
local wB=wA~=c.plot and wA:FindFirstChild("WaxStations")for Mv,n3 in ipairs(wB and wB:GetChildren()or{})do local GB,GC,GD=F.can(n3,GA)
local n4=GB and n3:FindFirstChild("SquishyPlaceHolder")if n4 and n4:IsA("BasePart")then n2[#n2+1]={st=n3,p=GC,id=GD,part=n4}end
end end return n2 end function F.due()local wC=(e.MemLimit or 0)>0 and math.floor(e.MemLimit*0.72)or 900 if e.Help and c.running and z()>=F.nextAt and(d.mem or 0)>wC then
F.nextAt,F.msg=z()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(d.mem,wC)return false
end return e.Help and c.running and z()>=F.nextAt end function F.skipIt(wD,wE)F.skip[wD],F.skipN=wE,F.skipN+1
if F.skipN>600 then F.skip,F.skipN,F.tries={[wD]=wE},1,{}end end function F.goHome()local iF,b5=aq(),F.home F.home=nil
if not(iF and b5)then return end if e.Ghost and not H.seat()then d.unpin(true)if not d.parkHome()then pcall(aE,iF,b5 .Position,b5 .Position+b5 .LookVector)end
elseif d.hold or(iF.HumanoidRootPart.Position-b5 .Position).Magnitude>20 then d.unpin(true)pcall(aE,iF,b5 .Position,b5 .Position+b5 .LookVector)
end end function F.step()local n5,fN=F.list(),aq()if#n5==0 or not fN then F.nextAt=z()+15 F.msg=("helped %d waxes here%s | none to help right now"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")
F.goHome()return end local wF=fN.HumanoidRootPart local wG=wF.Position table.sort(n5,function(GE,GF)return(GE.part.Position-wG).Magnitude<(GF.part.Position-wG).Magnitude end)
local a4=n5[1]F.home=F.home or(d.hold and d.surface)or wF.CFrame local b6=a4 .part local fO=(b6 .Position+a4 .st:GetPivot().Position)/2
local iG=F.tries[a4 .id]or 0 if(e.Ghost or e.GhostHelps)and iG==0 and not H.seat()then d.pin(b6 .CFrame,F.home)
else d.unpin(true)local n6=iG==0 and g0(fO.X,b6 .Position.Y,fO.Z,{b6})if n6 and math.abs(n6 .Y-b6 .Position.Y)<8 then
aE(fN,Vector3 .new(fO.X,n6 .Y+dd(fN),fO.Z),b6 .Position)else aE(fN,b6 .Position+Vector3 .new(0,b6 .Size.Y/2+3,0),fO)
end end ah(0.3)local fP=ag:FindFirstChild("Remotes")fP=fP and fP:FindFirstChild("ClanRequest")if not fP then F.nextAt,F.msg=z()+60,"the game's help remote is missing"return end
local iH,bA=pcall(function()return fP:InvokeServer("help",a4 .st:GetAttribute("PourOwner"),tonumber(a4 .st.Name))end)
if iH and type(bA)=="table"and bA.ok then F.n,F.fails=F.n+1,0 F.skipIt(a4 .id,"helped")D(("HELPED %s's wax (station %s)"):format(a4 .p.DisplayName,a4 .st.Name))
F.msg=("helped %d waxes here%s"):format(F.n,F.calls>0 and(", "..F.calls.." for the guild")or"")elseif iH and type(bA)=="table"and tostring(bA.reason or""):lower():find("walk up",1,true)and iG<2 then
F.tries[a4 .id]=iG+1 F.nextAt=z()+0.3 elseif iH and type(bA)=="table"and tostring(bA.reason or""):lower():find("moment",1,true)then
F.waits=(F.waits or 0)+1 F.nextAt=z()+1.6 else local wH=(iH and type(bA)=="table"and tostring(bA.reason or"refused"))or("error: "..tostring(bA))
F.skipIt(a4 .id,wH)F.fails=F.fails+1 if F.fails<=3 then D(("help refused for %s's wax: %s"):format(a4 .p.DisplayName,wH))end
if F.fails>=5 then F.fails,F.nextAt,F.msg=0,z()+60,"the server keeps refusing helps - trying again in a minute"
F.goHome()end end F.nextAt=math.max(F.nextAt,z()+1.2)end function F.onCall(bB)if not e.HelpGuild or type(bB)~="table"or bB.p~="help"or bB.mine or bB.u==o.uid or not bB.u then return end
task.delay(1+math.random()*2,function()if not(c.alive and e.HelpGuild)then return end local fQ=ag:FindFirstChild("Remotes")
fQ=fQ and fQ:FindFirstChild("ClanRequest")if not fQ then return end local wI,fR=pcall(function()return fQ:InvokeServer("callHelp",bB.u)end)
local wJ=tostring(bB.n or bB.un or bB.u)if wI and type(fR)=="table"and fR.ok then F.calls=F.calls+1 D(("HELPED guildmate %s's wax from here (their call)"):format(wJ))
else D(("guild call from %s: %s"):format(wJ,(wI and type(fR)=="table"and tostring(fR.reason or"refused"))or tostring(fR)))
end end)end local function au(GG,wK,...)if c.busy then return end c.busy,c.busyText=true,GG if d.hold and wK~=F.step then pcall(d.unpin)end
local GH,wL=pcall(wK,...)c.busy,c.busyText=false,""if not GH and wL~=jD then D("ERR "..tostring(wL))end end local function GI()
if e.Campfire and H.seat()then if j.at and H.tickAt then j.at=j.at+(z()-H.tickAt)end H.tickAt=z()H.due()c.reason,c.level=H.msg,"ok"
return end H.tickAt=nil local aV,GJ,GK=v6()c.reason,c.level=GJ,GK if aV=="place"then au("waxing...",A.place)elseif aV=="crate"then au("opening crate...",ez,true)
elseif aV=="cratesmart"then au("opening crate...",j.smart)elseif aV=="cratewin"then au("opening the crate window...",kM)
elseif aV=="nocrate"then au("discarding crate...",ez,false)elseif aV=="cratedrop"then au("discarding a crate that would not open...",j.drop)
elseif aV=="sell"then au("selling...",vv)elseif aV=="buy"then au("buying...",q4,false)elseif not aV and not c.matchSince and P.due()then
au("grabbing a butter from the admin shower...",P.grab)elseif not aV and not c.matchSince and H.due()then au("sitting at the campfire...",H.sit)
elseif not aV and not c.matchSince and J.pullDue()and not ad()and not(cl()and aP(cl().name))then au("pulling the lever for a quest...",J.pull)
elseif e.Collect and not c.matchSince and z()-c.lastCollect>=(J.collectLeft>0 and e.Quests and math.min(e.Every,15)or e.Every)then
au("collecting money...",FG)elseif not aV and not c.matchSince and F.due()then au("helping a wax...",F.step)elseif F.home and not e.Help then
au("coming back...",F.goHome)elseif not c.busy then d.parkTick()end end function fF(iI,GL)if iI==c.running then return end
c.running=iI if not GL then e.AutoStart=iI end if iI then c.capHit,c.placeFails,c.cashFails,c.sellFails,c.crateFails=false,0,0,0,0
j.lastFail,j.summonFails,j.ignoreUntil=0,0,0 c.noCashUntil,c.matchSince=0,nil c.lastCollect=z()c.plot=bG()or c.plot
D("START")else c.reason="stopped"D("STOP")end end do local be=ee(ar.auto)if be==nil then be=ee(ar.autoOld)end
if type(be)=="string"then be=be:gsub("%s+$","")if be~=""then c.autoload=be local GM=kk(be)D(GM and("loaded config "..be)or("config "..be.." could not be loaded"))
end end end local l={bg=Color3 .fromRGB(12,13,18),panel=Color3 .fromRGB(19,21,28),panel2=Color3 .fromRGB(36,39,51),
raise=Color3 .fromRGB(26,29,38),lit=Color3 .fromRGB(42,36,24),line=Color3 .fromRGB(44,48,62),text=Color3 .fromRGB(240,242,248),dim=Color3 .fromRGB(140,147,166),faint=Color3 .fromRGB(86,92,110),
accent=Color3 .fromRGB(255,193,77),accent2=Color3 .fromRGB(255,128,60),ink=Color3 .fromRGB(30,21,6),good=Color3 .fromRGB(56,214,136),warn=Color3 .fromRGB(255,178,74),bad=Color3 .fromRGB(255,94,110),
info=Color3 .fromRGB(112,152,255),white=Color3 .fromRGB(255,255,255),}local GN={ok=l.good,wait=l.warn,warn=l.warn,bad=l.bad,idle=l.dim}
local n7={Common=Color3 .fromRGB(176,182,194),Rare=Color3 .fromRGB(86,156,255),Epic=Color3 .fromRGB(182,104,255),
Legendary=Color3 .fromRGB(255,200,64),Mythic=Color3 .fromRGB(255,84,150),Celestial=Color3 .fromRGB(128,158,255),
Divine=Color3 .fromRGB(255,140,64),Dream=Color3 .fromRGB(232,208,128),["Sugar Rush"]=Color3 .fromRGB(255,118,216),
Picnic=Color3 .fromRGB(255,108,96),Dotonbori=Color3 .fromRGB(80,226,255),Limited=Color3 .fromRGB(255,84,96),}
local af={x=Enum.Font.GothamBlack,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
pcall(function()local wM,wN,wO,wP=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if wM and wN and wO and wP then af.x,af.b,af.m,af.r=wM,wN,wO,wP end end)pcall(function()local wQ=Enum.Font.RobotoMono if wQ then af.mono=wQ end end)
local function L(GO,GP,GQ)local GR,n8=pcall(Instance.new,GO)if not GR then c.uiErrs=c.uiErrs+1 return nil end
for GS,GT in pairs(GP)do if not pcall(function()n8[GS]=GT end)then c.uiErrs=c.uiErrs+1 end end n8 .Parent=GQ return n8
end local function aa(GU,GV)L("UICorner",{CornerRadius=UDim.new(0,GV or 8)},GU)end local a={shown=setmetatable({},{__mode="k"}),lit=setmetatable({},{__mode="k"}),
sw=setmetatable({},{__mode="k"}),ord=setmetatable({},{__mode="k"}),tabsAll={}}function a.put(iJ,n9)if iJ and a.shown[iJ]~=n9 then a.shown[iJ]=n9 iJ.Text=n9 end
end function a.stroke(GW,GX,GY)return L("UIStroke",{Color=GX or l.line,Thickness=1,Transparency=GY or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},GW)
end function a.grad(GZ,G0,G1,G2)local G3,wR=pcall(function()return ColorSequence.new(G0,G1)end)if G3 and wR then return L("UIGradient",{Color=wR,Rotation=G2 or 0},GZ)end
end function a.pad(G4,wS,wT,G5,G6)L("UIPadding",{PaddingLeft=UDim.new(0,wS or 0),PaddingTop=UDim.new(0,wT or 0),
PaddingRight=UDim.new(0,G5 or wS or 0),PaddingBottom=UDim.new(0,G6 or wT or 0)},G4)end function a.list(G7,G8,G9)
return L("UIListLayout",{Padding=UDim.new(0,G8 or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=G9 and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical},G7)
end function a.ink(n_)local G_,Ha=pcall(function()return 0.299*n_.R+0.587*n_.G+0.114*n_.B end)return(G_ and Ha>0.55)and l.ink or l.text
end function a.nextIn(wU)local wV=(a.ord[wU]or 0)+1 a.ord[wU]=wV return wV end local oa=K:FindFirstChildOfClass("PlayerGui")or K:WaitForChild("PlayerGui")
local wW=oa:FindFirstChild("SABFarmGui")if wW then wW:Destroy()end local ob=L("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,
ZIndexBehavior=Enum.ZIndexBehavior.Sibling},oa)local V={w=340,h=300,head=38,status=30,rail=44}pcall(function()
local iK=ak.CurrentCamera.ViewportSize if iK.X>100 and iK.Y>100 then V.w=math.clamp(math.floor(iK.X*0.48),320,400)
V.h=math.clamp(math.floor(iK.Y*0.86),250,360)end end)a.root=L("Frame",{Name="Root",Size=UDim2 .new(0,V.w,0,V.h),
Position=UDim2 .new(0,c.winPos and c.winPos[1]or 10,0,c.winPos and c.winPos[2]or 44),BackgroundColor3=l.bg,BorderSizePixel=0,Active=true,ClipsDescendants=true},ob)
aa(a.root,14)a.stroke(a.root,l.line,0)a.grad(a.root,l.white,Color3 .fromRGB(205,208,222),90)local wX=UDim2 .new(1,0,1,0)
local function Mw(wY,wZ)return UDim2 .new(wY,0,0,0),UDim2 .new(wZ,(wY+wZ>0.99)and 0 or-4,1,0)end local function aj(Hb,Hc,fS,Hd,He,Hf)
local oc=L("TextButton",{Text=Hc,Position=He,Size=Hf,BackgroundColor3=fS,BorderSizePixel=0,Font=af.b,TextSize=Hd,TextColor3=a.ink(fS),AutoButtonColor=true},Hb)
aa(oc,8)if fS==l.panel2 or fS==l.raise or fS==l.panel then a.stroke(oc,l.line,0.4)end return oc end local function iL(Hg,Hh,Hi,Hj,Hk)
local iM=L("TextBox",{Text=Hh,PlaceholderText=Hi,Position=Hj,Size=Hk,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.m,TextSize=12,TextColor3=l.text,PlaceholderColor3=l.faint,
ClearTextOnFocus=false,TextXAlignment=Enum.TextXAlignment.Left},Hg)aa(iM,8)a.stroke(iM,l.line,0)a.pad(iM,9,0,6,0)
return iM end local iN=ak.CurrentCamera local function Hl()local Hm,iO=pcall(function()return iN and iN.ViewportSize end)
if Hm and iO and iO.X>50 and iO.Y>50 then return iO end end local function b7(fT)local od=Hl()if not(od and fT and fT.Parent)then return end
local Hn=pcall(function()local iP,w0=fT.AbsolutePosition,fT.AbsoluteSize local oe=70 local w1=math.clamp(iP.X,oe-w0 .X,od.X-oe)
local w2=math.clamp(iP.Y,0,od.Y-math.min(w0 .Y,oe))if math.abs(w1-iP.X)>0.5 or math.abs(w2-iP.Y)>0.5 then fT.Position=UDim2 .new(0,math.floor(w1),0,math.floor(w2))
end end)return Hn end local function iQ(Ho)local Hp,of=pcall(function()return Ho.AbsolutePosition end)if Hp and of then return{math.floor(of.X),math.floor(of.Y)}end
end local dM={}c.dragMoved={}local function w3(fU,w4,og)W(fU.InputBegan:Connect(function(dN)if dN.UserInputType~=Enum.UserInputType.MouseButton1 and dN.UserInputType~=Enum.UserInputType.Touch then return end
local oh={start=dN.Position,from=w4 .Position,moved=0,target=w4,input=dN,onDrop=og}dM[fU],c.dragMoved[fU]=oh,0
local oi oi=dN.Changed:Connect(function()if dN.UserInputState==Enum.UserInputState.End and dM[fU]==oh then dM[fU]=nil
if oi then oi:Disconnect()end if og then og(oh.moved)end end end)end))end W(po.InputChanged:Connect(function(iR)
if iR.UserInputType~=Enum.UserInputType.MouseMovement and iR.UserInputType~=Enum.UserInputType.Touch then return end
for Hq,bf in pairs(dM)do local oj=bf.target if oj and oj.Parent then local w5,w6=iR.Position.X-bf.start.X,iR.Position.Y-bf.start.Y
bf.moved=math.max(bf.moved,math.abs(w5)+math.abs(w6))c.dragMoved[Hq]=bf.moved oj.Position=UDim2 .new(bf.from.X.Scale,bf.from.X.Offset+w5,bf.from.Y.Scale,bf.from.Y.Offset+w6)
end end end))W(po.InputEnded:Connect(function(iS)if iS.UserInputType~=Enum.UserInputType.MouseButton1 and iS.UserInputType~=Enum.UserInputType.Touch then return end
for Hr,iT in pairs(dM)do if iT.input==iS or iS.UserInputType==Enum.UserInputType.MouseButton1 then dM[Hr]=nil
if iT.onDrop then iT.onDrop(iT.moved)end end end end))local function Q(Hs,Ht,Hu,Hv,Hw,Hx,Hy)return L("TextLabel",{Text=Ht,Position=Hx or UDim2 .new(0,0,0,0),Size=Hy or wX,BackgroundTransparency=1,
Font=Hw and af.b or af.m,TextSize=Hu,TextColor3=Hv,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true},Hs)
end function a.row(w7,Hz)return L("Frame",{Size=UDim2 .new(1,0,0,Hz),BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=a.nextIn(w7)},w7)end function a.card(w8,w9,w_)local dO=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(w8)},w8)aa(dO,11)a.stroke(dO,l.line,0.25)a.list(dO,5)a.pad(dO,8,8,8,9)
if w9 then local ol=a.row(dO,14)L("Frame",{Size=UDim2 .new(0,3,0,10),Position=UDim2 .new(0,0,0.5,-5),BackgroundColor3=l.accent,
BorderSizePixel=0},ol)Q(ol,w9:upper(),9,l.dim,true,UDim2 .new(0,8,0,0),UDim2 .new(1,-8,1,0))if w_ then local HA=Q(ol,w_,9,l.faint,false,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0))
HA.TextXAlignment=Enum.TextXAlignment.Right end end return dO end function a.heading(HB,HC,om)local oo=a.row(HB,om and 34 or 22)
Q(oo,HC,16,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,20)).Font=af.x if om then Q(oo,om,10,l.dim,false,UDim2 .new(0,2,0,19),UDim2 .new(1,-4,0,14)).TextTruncate=Enum.TextTruncate.AtEnd end
return oo end a.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function a.skin(op)local aN=a.sw[op]if not aN then return end
local dP=tostring(op.Text or""):match(":%s*(.-)%s*$")or""local b8=dP~=""and not a.OFF[dP]local oq=not aN.chips and(dP=="ON"or dP=="OFF")
aN.pill.Visible,aN.chip.Visible=oq,not oq if oq then aN.pill.BackgroundColor3=b8 and l.accent or l.panel2 aN.knob.Position=b8 and UDim2 .new(1,-16,0.5,-7)or UDim2 .new(0,2,0.5,-7)
aN.knob.BackgroundColor3=b8 and l.white or l.dim else aN.chip.Text=dP~=""and dP or"-"aN.chip.BackgroundColor3=b8 and l.accent or l.panel2
aN.chip.TextColor3=b8 and l.ink or l.dim end op.BackgroundColor3=b8 and l.lit or l.raise if aN.edge then aN.edge.Color=b8 and l.accent or l.line aN.edge.Transparency=b8 and 0.55 or 0.45 end
end function a.switch(xa,HD,HE,fV)local a5=L("TextButton",{Name="Switch",Text=HD,TextTransparency=1,TextSize=8,Font=af.b,
Size=UDim2 .new(1,0,0,fV and 36 or 28),BackgroundColor3=l.raise,BorderSizePixel=0,AutoButtonColor=true,LayoutOrder=a.nextIn(xa)},xa)
aa(a5,9)local ay={edge=a.stroke(a5,l.line,0.45)}ay.title=Q(a5,HE,11,l.text,true,UDim2 .new(0,10,0,fV and 4 or 0),UDim2 .new(1,-100,0,fV and 15 or 28))
ay.title.TextWrapped,ay.title.TextTruncate=false,Enum.TextTruncate.AtEnd if fV then ay.sub=Q(a5,fV,9,l.dim,false,UDim2 .new(0,10,0,19),UDim2 .new(1,-100,0,13))
ay.sub.TextWrapped,ay.sub.TextTruncate=false,Enum.TextTruncate.AtEnd end ay.pill=L("Frame",{Size=UDim2 .new(0,34,0,18),Position=UDim2 .new(1,-42,0.5,-9),BackgroundColor3=l.panel2,
BorderSizePixel=0},a5)aa(ay.pill,9)ay.knob=L("Frame",{Size=UDim2 .new(0,14,0,14),Position=UDim2 .new(0,2,0.5,-7),BackgroundColor3=l.dim,
BorderSizePixel=0},ay.pill)aa(ay.knob,7)ay.chip=L("TextLabel",{AnchorPoint=Vector2 .new(1,0.5),Position=UDim2 .new(1,-8,0.5,0),Size=UDim2 .new(0,0,0,18),
AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=l.panel2,BorderSizePixel=0,Font=af.b,TextSize=9,TextColor3=l.dim,Text=""},a5)
aa(ay.chip,9)a.pad(ay.chip,10,0,10,0)L("UISizeConstraint",{MinSize=Vector2 .new(42,18),MaxSize=Vector2 .new(130,18)},ay.chip)
ay.chip.TextTruncate=Enum.TextTruncate.AtEnd a.sw[a5]=ay W(a5:GetPropertyChangedSignal("Text"):Connect(function()a.skin(a5)end))
a.skin(a5)return a5 end function a.chips(ot)if a.sw[ot]then a.sw[ot].chips=true a.skin(ot)end end function a.line(HF,HG)
local xb=a.row(HF,15)local xc=L("Frame",{Size=UDim2 .new(0,6,0,6),Position=UDim2 .new(0,1,0.5,-3),BackgroundColor3=HG or l.dim,
BorderSizePixel=0},xb)aa(xc,3)local ou=Q(xb,"",10,l.dim,false,UDim2 .new(0,12,0,0),UDim2 .new(1,-12,1,0))ou.TextWrapped,ou.TextTruncate=false,Enum.TextTruncate.AtEnd
return ou,xc end function a.grow(xd,HH,HI)local iU=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
Font=af.m,TextSize=HH or 10,TextColor3=HI or l.dim,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",Visible=false,LayoutOrder=a.nextIn(xd)},xd)
W(iU:GetPropertyChangedSignal("Text"):Connect(function()iU.Visible=iU.Text~=""end))return iU end function a.note(HJ,HK)
local xe=a.grow(HJ,9,l.dim)xe.Text=HK return xe end function a.actions(HL,xf)local HM=a.row(HL,28)local xg,ov={},#xf
for fW,xh in ipairs(xf)do xg[fW]=aj(HM,xh[1],xh[2]or l.panel2,10,UDim2 .new((fW-1)/ov,fW>1 and 3 or 0,0,0),UDim2 .new(1/ov,(fW>1 and-3 or 0)+(fW<ov and-3 or 0),1,0))
end return table.unpack(xg)end local function O(cT,iV,HN,HO)a.put(cT,iV and HN or HO)if not a.sw[cT]and a.lit[cT]~=iV then
a.lit[cT]=iV cT.BackgroundColor3=iV and l.accent or l.panel2 cT.TextColor3=a.ink(cT.BackgroundColor3)end end a.title=L("Frame",{Size=UDim2 .new(1,0,0,V.head),BackgroundColor3=l.panel,BorderSizePixel=0,Active=true},a.root)
aa(a.title,14)L("Frame",{Size=UDim2 .new(1,0,0,14),Position=UDim2 .new(0,0,1,-14),BackgroundColor3=l.panel,BorderSizePixel=0},a.title)
L("Frame",{Size=UDim2 .new(1,0,0,1),Position=UDim2 .new(0,0,1,-1),BackgroundColor3=l.line,BorderSizePixel=0,ZIndex=2},a.title)
do local ow=L("Frame",{Size=UDim2 .new(0,26,0,26),Position=UDim2 .new(0,9,0.5,-13),BackgroundColor3=l.white,BorderSizePixel=0},a.title)
aa(ow,8)a.grad(ow,l.accent,l.accent2,45)local xi=Q(ow,"C",16,l.ink,true)xi.Font,xi.TextXAlignment=af.x,Enum.TextXAlignment.Center
local HP=Q(a.title,"CHURN",15,l.text,true,UDim2 .new(0,42,0,4),UDim2 .new(0,120,0,18))HP.Font=af.x Q(a.title,"butter farm  "..ce,9,l.dim,false,UDim2 .new(0,42,0,21),UDim2 .new(0,120,0,12))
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
BorderSizePixel=0},a.root)do local HQ=a.list(a.tabs,3)pcall(function()HQ.HorizontalAlignment=Enum.HorizontalAlignment.Center end)
a.pad(a.tabs,5,6,6,6)end a.railH=math.clamp(math.floor((V.h-V.head-12)/10)-3,20,34)local function bh(HR,HT,HU)
local iW=L("TextButton",{Text=HR,Font=af.b,TextSize=15,TextColor3=l.text,TextTransparency=0.45,Size=UDim2 .new(1,0,0,a.railH),BackgroundColor3=l.raise,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,LayoutOrder=#a.tabsAll+1},a.tabs)aa(iW,9)local xj=L("Frame",{Size=UDim2 .new(0,3,0.56,0),Position=UDim2 .new(0,-5,0.22,0),BackgroundColor3=l.accent,
BorderSizePixel=0,Visible=false},iW)aa(xj,2)a.tabsAll[#a.tabsAll+1]={b=iW,bar=xj,name=HT,sub=HU}return iW end
a.tabFarm=bh("🏠","Home","what the farm is doing")a.tabRun=bh("🌾","Farm","the buy - wax - collect loop")a.tabBut=bh("🧈","Butters","what gets bought and waxed")
a.tabCrt=bh("📦","Crates","which crates get opened")a.tabPet=bh("🐾","Pets","adopt, wish, fuse")a.tabTeam=bh("👥","Teams","the right pets at the right moment")
a.tabSrv=bh("🤝","Server","helping, campfire, ghost")a.tabAdm=bh("⚡","Admin","admin abuse and its boosts")a.tabSet=bh("⚙","Settings","configs, startup, performance")
a.tabAlt=bh("🔗","Alts","several accounts working together")local function bi()local ox=L("ScrollingFrame",{Position=UDim2 .new(0,V.rail,0,V.head+V.status+10),
Size=UDim2 .new(1,-V.rail,1,-(V.head+V.status+10)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=l.accent,ScrollBarImageTransparency=0.35,
CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},a.root)
a.list(ox,8)a.pad(ox,8,2,10,12)return ox end a.farm,a.run,a.but,a.crt,a.pet,a.team,a.srv,a.adm,a.set=bi(),bi(),bi(),bi(),bi(),bi(),bi(),bi(),bi()
a.farm.Visible=true a.alt=bi()do local fX=a.farm local xk=a.row(fX,34)a.startB=aj(xk,"START",l.good,14,UDim2 .new(0,0,0,0),UDim2 .new(0.7,-3,1,0))
a.startB.Font=af.x a.grad(a.startB,l.white,Color3 .fromRGB(215,215,215),90)a.killB=aj(xk,"KILL",l.raise,12,UDim2 .new(0.7,3,0,0),UDim2 .new(0.3,-3,1,0))
a.killB.TextColor3=l.bad a.stroke(a.killB,l.bad,0.5)local HV=a.row(fX,44)local function fY(xl,HW,xm)local iX=L("Frame",{Position=UDim2 .new((xl-1)/xm,xl>1 and 2 or 0,0,0),Size=UDim2 .new(1/xm,-4,1,0),
BackgroundColor3=l.panel,BorderSizePixel=0},HV)aa(iX,9)a.stroke(iX,l.line,0.3)local iY=Q(iX,"0",14,l.text,true,UDim2 .new(0,0,0,5),UDim2 .new(1,0,0,18))
iY.Font,iY.TextXAlignment,iY.TextWrapped=af.x,Enum.TextXAlignment.Center,false local HY=Q(iX,HW,8,l.dim,true,UDim2 .new(0,0,0,25),UDim2 .new(1,0,0,12))
HY.TextXAlignment=Enum.TextXAlignment.Center return iY end a.sBought,a.sPlaced,a.sSold,a.sColl,a.sFree=fY(1,"BOUGHT",5),fY(2,"WAXED",5),fY(3,"SOLD",5),fY(4,"MONEY",5),fY(5,"FREE",5)
local xn=a.card(fX,"Right now")a.info=Q(a.row(xn,40),"",10,l.text,false)a.info.TextYAlignment=Enum.TextYAlignment.Top
a.tgt=Q(a.row(xn,14),"",10,l.good,true)a.tgt.TextWrapped,a.tgt.TextTruncate=false,Enum.TextTruncate.AtEnd local fZ=a.card(fX,"Systems")
a.helpL=a.line(fZ,l.info)a.campL=a.line(fZ,l.accent2)a.questL=a.line(fZ,l.good)a.arL=a.line(fZ,l.accent)a.ixL=a.line(fZ,n7 .Dotonbori)
local xo=a.card(fX,"Activity")a.log=L("TextLabel",{Size=UDim2 .new(1,0,0,86),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="",LayoutOrder=a.nextIn(xo)},xo)
aa(a.log,7)a.pad(a.log,7,5,7,5)end local function Mx(HZ,H0)return a.row(H0 or a.farm,HZ)end local an do local oy=a.run
a.heading(oy,"Farm","buy what rolls, wax it, collect the cash")local f0=a.card(oy,"Loop")a.colT=a.switch(f0,"COLLECT: ON","Collect cash","step on the collector by itself")
an=a.row(f0,26)Q(an,"collect every",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.45,-10,1,0))a.secB=iL(an,tostring(e.Every),"60",UDim2 .new(0.45,0,0,0),UDim2 .new(0.25,-4,1,0))
Q(an,"s",10,l.dim,false,UDim2 .new(0.7,-2,0,0),UDim2 .new(0,10,1,0))a.secSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
a.sellT=a.switch(f0,"SELL THEM: ON","Sell junk","anything not ticked is sold, never waxed")a.arT=a.switch(f0,"AUTO ROLL: OFF","Auto Roll","keep the game's Auto Roll pass running")
a.questT=a.switch(f0,"QUESTS: OFF","Event quests","claim them, pull or collect when asked")local oz=a.card(oy,"By hand")
a.buyB,a.plB=a.actions(oz,{{"BUY THE PAD",l.warn},{"WAX WHAT I HOLD",l.good}})a.sellB,a.crateB=a.actions(oz,{{"SELL WHAT I HOLD",l.panel2},{"OPEN CRATE NOW",l.panel2}})
an=a.row(oz,28)a.padB=aj(an,"SET PAD (stand on it)",l.panel2,10,UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))a.padL=Q(an,"",10,l.dim,false,UDim2 .new(0.5,10,0,0),UDim2 .new(0.5,-10,1,0))
end do local iZ=a.but a.heading(iZ,"Butters","what gets bought and waxed")local xp=a.card(iZ,"Strategy")a.ixT=a.switch(xp,"AUTO INDEX: OFF","Auto Index","wax each butter missing from your Index")
a.bestT=a.switch(xp,"BEST BUTTER: OFF","Best butter","TOP 1-3 of the game, or UPGRADES")a.butList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(iZ)},iZ)a.list(a.butList,5)end do local i0=a.crt a.heading(i0,"Crates","only ticked crates are opened")
local xq=a.card(i0,"Opening")a.crateT=a.switch(xq,"OPEN CRATES: ON","Open ticked crates","the rest are left for the game")
a.bcT=a.switch(xq,"BEST CRATE: OFF","Best crate too","the game's dearest one, new ones too")a.crtList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(i0)},i0)a.list(a.crtList,5)end do local f1=a.pet a.heading(f1,"Pets","adopt, wish, fuse Bigs and Huges")
local f2=a.card(f1,"Automatic")a.pbT=a.switch(f2,"AUTO ADOPT: OFF","Auto adopt","pets marked BUY, from the pen")
a.pwT=a.switch(f2,"AUTO WISH: OFF","Auto wish","WISH pets, stacked to x5")a.pfT=a.switch(f2,"AUTO FUSE: OFF","Auto fuse","Bigs and Huges, never weakening a team")
a.pInfo=a.grow(f2,10,l.dim)a.note(f2,"BUY adopt it  -  ANY / BIG only its Big  -  WISH keep a wish going  -  AUTO fuse it as the plan says  /  KEEP never fuse it")
local xr=a.card(f1,"The plan","best teams with every pet")a.planInfo=a.grow(xr,10,l.text)a.note(xr,"Copies are bought and wished for until you have what these teams need. A fuse only happens when every team is at least as good after it, so nothing gets weaker on the way.")
a.petList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=a.nextIn(f1)},f1)
a.list(a.petList,4)end do a.heading(a.team,"Teams","the right pets at the right moment")a.teamList=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
LayoutOrder=a.nextIn(a.team)},a.team)a.list(a.teamList,8)end do local i1=a.srv a.heading(i1,"Server","other players, the campfire, staying hidden")
local oA=a.card(i1,"Helping")a.helpT=a.switch(oA,"HELP WAXES: OFF","Help waxes","other players' waxes in this server")
a.helpGT=a.switch(oA,"GUILD CALLS: OFF","Guild calls","answer guildmates' \"need help\" calls")a.srvHelp=a.line(oA,l.info)
local xs=a.card(i1,"Campfire")a.campT=a.switch(xs,"CAMPFIRE: OFF","Sit at the campfire","+50% cash for each camper")
a.srvCamp=a.line(xs,l.accent2)local oB=a.card(i1,"Ghost")a.ghostT=a.switch(oB,"GHOST: OFF","Ghost mode","HELP: hidden helps  FULL: underground")
a.srvGhost=a.line(oB,l.dim)a.note(oB,"The round C button's small chip switches ghost too, without opening this window.",24)
end do local f3=a.adm a.heading(f3,"Admin abuse","the show, its boosts and the farm in it")local xt=a.card(f3,"When")
a.admBig=Q(a.row(xt,22),"-",15,l.text,true)a.admBig.Font=af.x a.admSub=Q(a.row(xt,14),"",10,l.dim,false)local H1=a.card(f3,"Boosts now")
a.admBoost=a.grow(H1,11,l.text)local oC=a.card(f3,"What the farm does")a.shT=a.switch(oC,"GRAB SHOWER: ON","Grab the butter shower","wanted pieces first, then the rarest")
a.snapT=a.switch(oC,"SNAP GLAZE: ON","Glaze team for the snap","every wax finishes at once")a.admStat=a.line(oC,l.accent)
local xu=a.card(f3,"Show feed")a.admFeed=L("TextLabel",{Size=UDim2 .new(1,0,0,70),BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,
TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text="nothing yet",LayoutOrder=a.nextIn(xu)},xu)
aa(a.admFeed,7)a.pad(a.admFeed,7,5,7,5)end do local cU=a.set a.heading(cU,"Settings","kept on your phone, per config")
local i2=a.card(cU,"Config")an=a.row(i2,28)a.cfgName=iL(an,"default","config name",UDim2 .new(0,0,0,0),UDim2 .new(0.5,-3,1,0))
a.cfgSave=aj(an,"SAVE",l.good,11,UDim2 .new(0.5,3,0,0),UDim2 .new(0.25,-6,1,0))a.cfgLoad=aj(an,"LOAD",l.accent,11,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
an=a.row(i2,26)a.cfgPrev=aj(an,"<",l.panel2,12,UDim2 .new(0,0,0,0),UDim2 .new(0,30,1,0))a.cfgPick=aj(an,"(none saved)",l.raise,10,UDim2 .new(0,34,0,0),UDim2 .new(1,-68,1,0))
a.cfgNext=aj(an,">",l.panel2,12,UDim2 .new(1,-30,0,0),UDim2 .new(0,30,1,0))a.cfgAuto=a.switch(i2,"LOAD IT ON LAUNCH: OFF","Load on launch","this config comes back every start")
a.cfgMsg=a.grow(i2,10,l.dim)local oD=a.card(cU,"Starting")a.startT=a.switch(oD,"START FARMING ON LOAD: ON","Start farming on load","START / STOP also sets this")
a.autoB=a.actions(oD,{{"INSTALL AUTOEXEC LOADER",l.panel2}})a.autoMsg=a.grow(oD,9,l.dim)local oE=a.card(cU,"If the game drops me")
a.rejT=a.switch(oE,"AUTO REJOIN: ON","Auto rejoin","after a disconnect or a restart")a.rejB=a.actions(oE,{{"REJOIN NOW",l.panel2}})
a.rejMsg=a.grow(oE,9,l.dim)local bC=a.card(cU,"Performance")a.pfCalm=a.switch(bC,"NO ANIMATIONS: OFF","No animations","stack squish, rainbows, pets walking")
a.pfLite=a.switch(bC,"LITE MODE: OFF","Lite mode","roll show, fireworks, toppings, labels off")a.pfBases=a.switch(bC,"BASES: ALL DRAWN","Bases","hidden bases' stacks also leave memory")
a.pfFps=a.switch(bC,"FPS CAP: GAME","FPS cap","lower keeps the phone cooler")a.pfHud=a.switch(bC,"HIDE GAME HUD: OFF","Hide the game's menus")
a.pfRender=a.switch(bC,"STOP 3D: OFF","Stop 3D","blank the world behind this window")an=a.row(bC,28)Q(an,"rejoin above",10,l.dim,false,UDim2 .new(0,10,0,0),UDim2 .new(0.36,-10,1,0))
a.pfMem=iL(an,tostring(e.MemLimit),"1250",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))Q(an,"MB",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,22,1,0))
a.pfMemSet=aj(an,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))a.pfInfo=a.line(bC,l.good)a.note(bC,"Everything here is undone when switched off or on KILL. Rejoin above: this phone struggles past ~1 GB; 0 = never.",24)
local H2=a.card(cU,"Your game passes","read from the game")a.passInfo=a.grow(H2,10,l.text)local H3=a.card(cU,"About")
a.note(H3,"CHURN "..ce.." for Stack A Butter Squishy. The round C button hides or shows this window - hold and drag it anywhere. Drag this window by its top bar. The farm keeps running either way.",40)
end for My,H4 in ipairs({a.ghostT,a.bestT,a.pfBases,a.pfFps,a.cfgAuto})do a.chips(H4)end local xv=L("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true},oa)
a.tgRoot=L("Frame",{Size=UDim2 .new(0,42,0,42),Position=c.togPos and UDim2 .new(0,c.togPos[1],0,c.togPos[2])or UDim2 .new(0,10,0.45,-20),
BackgroundColor3=l.accent,BorderSizePixel=0,Active=true},xv)aa(a.tgRoot,21)a.stroke(a.tgRoot,l.white,0.75)a.grad(a.tgRoot,l.white,Color3 .fromRGB(255,170,120),45)
a.tgBtn=L("TextButton",{Text="C",Size=wX,BackgroundTransparency=1,Font=af.x,TextSize=19,TextColor3=l.ink,AutoButtonColor=false},a.tgRoot)
a.tgDot=L("Frame",{Size=UDim2 .new(0,10,0,10),Position=UDim2 .new(1,-10,0,0),BackgroundColor3=l.dim,BorderSizePixel=0},a.tgRoot)
aa(a.tgDot,5)a.stroke(a.tgDot,l.bg,0)a.tgGhost=L("TextButton",{Text="G: OFF",Size=UDim2 .new(0,50,0,18),Position=UDim2 .new(0.5,-25,1,5),
BackgroundColor3=l.panel,Font=af.b,TextSize=9,TextColor3=l.dim,AutoButtonColor=false,BorderSizePixel=0},a.tgRoot)
aa(a.tgGhost,9)a.stroke(a.tgGhost,l.line,0)a.tgGhost.MouseButton1Click:Connect(function()d.cycleGhost()end)function d.paintGhost()
local f4=d.ghostMode()if a.ghostT then a.put(a.ghostT,d.GHOST[f4][1])end if a.tgGhost then a.tgGhost.Text=d.GHOST[f4][2]
a.tgGhost.BackgroundColor3=f4==2 and l.accent or(f4==1 and l.warn or l.panel)a.tgGhost.TextColor3=f4>0 and l.ink or l.dim
end end local bD={built=false,boxes={},at=0}function a.check(i3,oF)i3 .Text=oF and"✓"or""i3 .BackgroundColor3=oF and l.accent or l.bg
i3 .TextColor3=l.ink local oG=i3 .Parent if oG and oG:IsA("TextButton")then oG.BackgroundColor3=oF and l.lit or l.raise end
end local function xw(xx,xy)e.Targets[xx]=xy or nil local xz=bD.boxes[xx]if xz then a.check(xz,xy)end end local function oH()
for H5,H6 in pairs(bD.boxes)do a.check(H6,e.Targets[H5]==true)end end function a.tickBox(H7)local oI=L("TextButton",{Text="",Size=UDim2 .new(0,20,0,20),Position=UDim2 .new(1,-27,0.5,-10),
BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.x,TextSize=13,TextColor3=l.ink,AutoButtonColor=false},H7)aa(oI,6)
a.stroke(oI,l.line,0)return oI end local f5 local function H8()local H9=a.card(a.butList,"Butter list")local oJ=a.row(H9,26)
a.butInfo=Q(oJ,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))local H_=aj(oJ,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))
local Ia=aj(oJ,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))H_.MouseButton1Click:Connect(function()
for Ib in pairs(e.Targets)do e.Targets[Ib]=nil end oH()end)Ia.MouseButton1Click:Connect(function()ae.at=0 ke()
f5(true)end)end f5=function(Ic)if not ke()then if not a.butEmpty then a.butEmpty=Q(a.row(a.butList,40),"butter list not loaded yet - open this tab again in a moment",11,l.warn,false)
end return end if bD.built and not Ic and bD.at==ae.at then return end for Mz,i4 in ipairs(a.butList:GetChildren())do
if i4:IsA("Frame")or i4:IsA("TextButton")or i4:IsA("TextLabel")then i4:Destroy()end end bD.boxes,a.butEmpty={},nil
H8()for MA,i5 in ipairs(ae.rarOrder)do local oK=n7[i5]or l.text local cV=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,
BorderSizePixel=0,LayoutOrder=a.nextIn(a.butList)},a.butList)aa(cV,11)a.stroke(cV,oK,0.7)a.list(cV,4)a.pad(cV,7,7,7,8)
local oL=a.row(cV,22)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=oK,BorderSizePixel=0},oL)
local Ie=Q(oL,i5:upper(),11,oK,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-74,1,0))Ie.Font=af.x local If=aj(oL,"ALL",l.panel2,9,UDim2 .new(1,-54,0.5,-10),UDim2 .new(0,54,0,20))
local Ig=i5 If.MouseButton1Click:Connect(function()local xA=ae.members[Ig]or{}local xC=false for MB,Ih in ipairs(xA)do if not e.Targets[Ih]then xC=true break end end
for MC,Ii in ipairs(xA)do xw(Ii,xC)end end)for MD,oM in ipairs(ae.members[i5]or{})do local i6=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,26),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(cV)},cV)aa(i6,8)local xD=Q(i6,am(oM),11,l.text,false,UDim2 .new(0,10,0,0),UDim2 .new(1,-44,1,0))
xD.TextWrapped,xD.TextTruncate=false,Enum.TextTruncate.AtEnd local xE=a.tickBox(i6)bD.boxes[oM]=xE local xF=oM
local function xG()xw(xF,not e.Targets[xF])end i6 .MouseButton1Click:Connect(xG)xE.MouseButton1Click:Connect(xG)
end end oH()bD.built,bD.at=true,ae.at end function M.paint()for Ij,Ik in pairs(M.boxes)do a.check(Ik,e.CrateTicks[Ij]==true)end
if a.crtInfo then local oN,oO=0,0 for ME in pairs(M.boxes)do oN=oN+1 end for MF,Il in pairs(e.CrateTicks)do if Il then oO=oO+1 end end
a.put(a.crtInfo,("%d crates, %d ticked"):format(oN,oO))end if a.crateT then O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end
end function M.build()for MG,i7 in ipairs(a.crtList:GetChildren())do if i7:IsA("Frame")or i7:IsA("TextButton")or i7:IsA("TextLabel")then i7:Destroy()end
end M.boxes={}local oP=a.card(a.crtList,"All of them","worst first")local oQ=a.row(oP,26)a.crtInfo=Q(oQ,"",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.5,-2,1,0))
local Im=aj(oQ,"CLEAR",l.panel2,10,UDim2 .new(0.5,0,0,0),UDim2 .new(0.25,-3,1,0))local In=aj(oQ,"REFRESH",l.panel2,10,UDim2 .new(0.75,3,0,0),UDim2 .new(0.25,-3,1,0))
W(Im.MouseButton1Click:Connect(function()e.CrateTicks={}M.paint()end))W(In.MouseButton1Click:Connect(function()M.build()end))
for MH,bE in ipairs(M.list())do local xH=n7[bE.rar or""]or l.text local dQ=L("TextButton",{Text="",Size=UDim2 .new(1,0,0,28),BackgroundColor3=l.raise,BorderSizePixel=0,
AutoButtonColor=true,LayoutOrder=a.nextIn(oP)},oP)aa(dQ,8)L("Frame",{Size=UDim2 .new(0,3,0,14),Position=UDim2 .new(0,6,0.5,-7),BackgroundColor3=xH,BorderSizePixel=0},dQ)
local xI=Q(dQ,(bE.title or bE.name)..(bE.guess and"  (?)"or""),11,xH,true,UDim2 .new(0,15,0,0),UDim2 .new(0.62,-15,1,0))
xI.TextWrapped,xI.TextTruncate=false,Enum.TextTruncate.AtEnd local Io=Q(dQ,bE.price and("$"..av(bE.price))or(bE.rar or""),10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0.38,-34,1,0))
Io.TextXAlignment=Enum.TextXAlignment.Right local xJ=a.tickBox(dQ)M.boxes[bE.k]=xJ local xK=bE.k local function xL()
e.CrateTicks[xK]=(not e.CrateTicks[xK])or nil M.paint()end W(dQ.MouseButton1Click:Connect(xL))W(xJ.MouseButton1Click:Connect(xL))
end M.built=M.at M.paint()end local xM="farm"a.tabKeys={"farm","run","but","crt","pet","team","srv","adm","set","alt"}
local function aW(cW)xM=cW for Ip,oR in ipairs(a.tabKeys)do a[oR].Visible=(oR==cW)local i8=a.tabsAll[Ip]if i8 then
local oS=oR==cW i8 .b.BackgroundTransparency,i8 .b.TextTransparency,i8 .bar.Visible=oS and 0 or 1,oS and 0 or 0.45,oS
end end if cW=="pet"and not o.built then pcall(o.build)end if cW=="team"and not A.built then pcall(A.build)end
if cW=="crt"and(M.built~=M.at or not next(M.boxes))then M.build()end if cW=="but"then f5(false)end end o.RC={Common=Color3 .fromRGB(120,220,120),Rare=Color3 .fromRGB(90,170,255),Epic=Color3 .fromRGB(190,110,255),
Legendary=Color3 .fromRGB(255,210,70),Mythic=Color3 .fromRGB(255,90,150),Exotic=Color3 .fromRGB(90,235,215),Cosmic=Color3 .fromRGB(150,130,255)}
function a.flag(oT,xN,xO,xP)if xP then oT.Text=xP end oT.BackgroundColor3=xN and xO or l.bg oT.TextColor3=xN and a.ink(xO)or l.dim
end function o.paintRow(xQ)local cX=o.rows and o.rows[xQ]if not cX then return end local cY=e.Pets[xQ]or{}local xR=tonumber(cY.f)==-1
a.flag(cX.b,cY.b,l.good)a.flag(cX.g,cY.g,l.accent,cY.g and"BIG"or"ANY")a.flag(cX.w,cY.w,l.warn)a.flag(cX.f,not xR,l.good,xR and"KEEP"or"AUTO")
if cX.row then cX.row.BackgroundColor3=(cY.b or cY.w)and l.lit or l.raise end end function o.flag(oU,i9)local bj=e.Pets[oU]or{}
if i9=="f"then bj.f=tonumber(bj.f)~=-1 and-1 or nil elseif bj[i9]then bj[i9]=nil else bj[i9]=true end e.Pets[oU]=(bj.b or bj.g or bj.w or bj.f)and bj or nil
o.paintRow(oU)end function o.paintAll()for Iq in pairs(o.rows or{})do o.paintRow(Iq)end if a.pbT then O(a.pbT,e.PetBuy,"AUTO ADOPT: ON","AUTO ADOPT: OFF")
O(a.pwT,e.PetWish,"AUTO WISH: ON","AUTO WISH: OFF")O(a.pfT,e.AutoFuse,"AUTO FUSE: ON","AUTO FUSE: OFF")end end
function y.planText(Ir)local xS=y.dreamT if not xS then return"working the plan out..."end local Is,It=y.needFor(""),y.needFor("Big")
local cZ={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(Is,It,y.slots())}for MI,xT in ipairs(y.dreamTeams or{})do cZ[#cZ+1]=xT.team:upper()..": "..table.concat(xT.names,", ")end
local i_,ja,jb=0,0,0 for xU,xV in pairs(xS)do local xW,Iu=y.have(xU,Ir)local MJ,Iv=y.goal(xU)i_=i_+math.max(0,xV.Huge-xW.Huge)
ja=ja+math.max(0,xV.Big-xW.Big)jb=jb+math.max(0,Iv-Iu)end cZ[#cZ+1]=(i_+ja+jb==0)and"every planned pet is there"
or("to go: %d Huge, %d Big | %d more copies to find"):format(i_,ja,jb)if y.fuseMsg~=""then cZ[#cZ+1]=y.fuseMsg end
return table.concat(cZ,"\n")end function o.live()if not o.built then o.build()return end if z()-(o.liveAt or 0)<1 then return end
o.liveAt=z()local oV=o.wishes()local dR=o.data()for jc,oW in pairs(o.rows)do local xX=y.status(jc,dR)oW.desc.Text=(oV[jc]and("wishing %dm | "):format(math.ceil(oV[jc]/60))or"")..(xX and(xX.." | ")or"")..oW.boostText
oW.desc.TextColor3=oV[jc]and l.text or l.dim end if a.planInfo then a.put(a.planInfo,y.planText(dR))end local xY=tonumber(K:GetAttribute("PetWishCredits"))or 0
a.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(dR and#(dR.pets or{})or 0,dR and tonumber(dR.maxOwned)or 60,
av(o.money()),xY>0 and(" | free wishes "..xY)or"",o.buyMsg~=""and o.buyMsg or"-",o.wishMsg~=""and o.wishMsg or"-")
end function o.build()local jd=o.info()for MK,je in ipairs(a.petList:GetChildren())do if je:IsA("Frame")or je:IsA("TextLabel")or je:IsA("TextButton")then je:Destroy()end
end o.rows={}if not jd then Q(a.row(a.petList,30),"pet list not loaded yet - open this tab again in a moment",11,l.warn,false)
o.built=false return end local dS={}for ML,xZ in ipairs(o.order())do local oX=jd.Pets[xZ].rarity or"?"dS[oX]=dS[oX]or{}
table.insert(dS[oX],xZ)end local dT={}for MM,x0 in ipairs(jd.Rarities or{})do if dS[x0]then dT[#dT+1]=x0 end end
for x1 in pairs(dS)do if not table.find(dT,x1)then dT[#dT+1]=x1 end end for MN,oY in ipairs(dT)do local jf=o.RC[oY]or l.text
local c0=L("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.panel,BorderSizePixel=0,LayoutOrder=a.nextIn(a.petList)},a.petList)
aa(c0,11)a.stroke(c0,jf,0.7)a.list(c0,4)a.pad(c0,7,7,7,8)local x2=a.row(c0,18)L("Frame",{Size=UDim2 .new(0,4,0,14),Position=UDim2 .new(0,1,0.5,-7),BackgroundColor3=jf,BorderSizePixel=0},x2)
local Iw=Q(x2,oY:upper(),11,jf,true,UDim2 .new(0,11,0,0),UDim2 .new(1,-11,1,0))Iw.Font=af.x for MO,jg in ipairs(dS[oY])do
local f6=L("Frame",{Size=UDim2 .new(1,0,0,54),BackgroundColor3=l.raise,BorderSizePixel=0,LayoutOrder=a.nextIn(c0)},c0)
aa(f6,8)local oZ=Q(f6,o.nice(jg),11,jf,true,UDim2 .new(0,9,0,5),UDim2 .new(1,-172,0,22))oZ.TextWrapped,oZ.TextTruncate=false,Enum.TextTruncate.AtEnd
local Ix,Iy=pcall(function()return jd.describe(jg)end)local x3=Ix and tostring(Iy)or""local o0=Q(f6,x3,9,l.dim,false,UDim2 .new(0,9,0,31),UDim2 .new(1,-18,0,19))
o0 .TextYAlignment,o0 .TextTruncate=Enum.TextYAlignment.Top,Enum.TextTruncate.AtEnd local function jh(Iz,IA,IB)
local x4=aj(f6,Iz,l.bg,8,UDim2 .new(1,IA,0,5),UDim2 .new(0,IB,0,22))x4 .AutoButtonColor=true return x4 end local x5,x6,x7,x8=jh("BUY",-164,30),jh("ANY",-131,30),jh("WISH",-98,34),jh("AUTO",-61,56)
local ji=jg x5 .MouseButton1Click:Connect(function()o.flag(ji,"b")end)x6 .MouseButton1Click:Connect(function()o.flag(ji,"g")end)
x7 .MouseButton1Click:Connect(function()o.flag(ji,"w")end)x8 .MouseButton1Click:Connect(function()o.flag(ji,"f")end)
o.rows[jg]={b=x5,g=x6,w=x7,f=x8,name=oZ,desc=o0,boostText=x3,row=f6}end end o.built=true o.paintAll()end function d.paint()
O(a.pfLite,e.Lite,"LITE MODE: ON","LITE MODE: OFF")O(a.pfCalm,e.Calm,"NO ANIMATIONS: ON","NO ANIMATIONS: OFF")
O(a.pfHud,e.HideHud,"HIDE GAME HUD: ON","HIDE GAME HUD: OFF")O(a.pfRender,e.NoRender,"STOP 3D: ON","STOP 3D: OFF")
O(a.pfBases,e.HideBases,d.BASES[d.basesMode()],d.BASES[0])O(a.pfFps,(e.FpsCap or 0)~=0,"FPS CAP: "..tostring(e.FpsCap),"FPS CAP: GAME")
if not a.pfMem:IsFocused()then a.pfMem.Text=tostring(e.MemLimit)end end function d.applyAll()if e.Lite then d.lite(true)end
if e.Calm then d.calm(true)end if e.HideHud then d.hideHud(true)end if e.NoRender then d.render(true)end if e.HideBases then d.bases(true)end
if(e.FpsCap or 0)~=0 then d.cap(e.FpsCap)end d.paint()end W(a.pfLite.MouseButton1Click:Connect(function()d.lite(not e.Lite)d.paint()end))
W(a.pfCalm.MouseButton1Click:Connect(function()d.calm(not e.Calm)d.paint()end))W(a.pfHud.MouseButton1Click:Connect(function()d.hideHud(not e.HideHud)d.paint()end))
W(a.pfRender.MouseButton1Click:Connect(function()d.render(not e.NoRender)d.paint()end))W(a.pfBases.MouseButton1Click:Connect(function()d.setBases((d.basesMode()+1)%3)d.paint()end))
W(a.pfFps.MouseButton1Click:Connect(function()local IC=table.find(d.CAPS,e.FpsCap or 0)or 1 local x9=d.CAPS[(IC%#d.CAPS)+1]
if not d.cap(x9)and x9~=0 then D("this executor cannot cap fps")end d.paint()end))W(a.pfMemSet.MouseButton1Click:Connect(function()
local o1=tonumber(a.pfMem.Text)if o1 and o1>=0 then e.MemLimit=math.floor(o1)end d.paint()end))function A.names()
local o2={"(none)"}for MP,ID in ipairs((A.teams()))do o2[#o2+1]=ID.name end return o2 end function A.cycle(o3,IE)
local jj=A.names()local IF=e[o3]~=""and e[o3]or"(none)"local jk=table.find(jj,IF)or 1 jk=((jk-1+IE)%#jj)+1 e[o3]=jj[jk]=="(none)"and""or jj[jk]
A.paint()end function A.paint()if not A.built then return end O(a.tmT,e.Teams,"AUTO TEAMS: ON","AUTO TEAMS: OFF")
O(a.tmBuild,e.AutoBuild,"AUTO BUILD TEAMS: ON","AUTO BUILD TEAMS: OFF")local o4={}for MQ,IG in ipairs((A.teams()))do o4[IG.name]=true end
for IH,x_ in pairs(A.pick)do local dU=e[IH]x_.Text=dU==""and"(none)"or(o4[dU]and dU or(dU.." (missing)"))x_.TextColor3=(dU~=""and not o4[dU])and l.bad or l.text
end if not a.tmLead:IsFocused()then a.tmLead.Text=tostring(e.GlazeLead)end a.tmInfo.Text=(A.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(A.switches,A.finished,A.glazed,y.fused)
..(y.buildMsg~=""and("\n"..y.buildMsg)or"")local II,jl=o.srv(),{}for MR,jm in ipairs(A.list or{})do jl[#jl+1]=("st %-2s %-22s %9s  helps %d"):format(jm.st.Name,am(T(jm.name)):sub(1,22),A.clock(jm.ends-II),jm.helps)
end a.tmList.Text=#jl>0 and table.concat(jl,"\n")or"no waxes running"end function A.build()for MS,jn in ipairs(a.teamList:GetChildren())do
if jn:IsA("Frame")or jn:IsA("TextLabel")or jn:IsA("TextButton")then jn:Destroy()end end A.pick={}local jo=a.card(a.teamList,"Automatic")
a.tmT=a.switch(jo,"AUTO TEAMS: OFF","Auto teams","the right saved team for each moment")a.tmT.MouseButton1Click:Connect(function()
e.Teams=not e.Teams if e.Teams and e.TeamNormal==""then e.TeamNormal=A.current()end A.paint()end)a.tmBuild=a.switch(jo,"AUTO BUILD TEAMS: OFF","Auto build teams","again after new pets or fuses")
a.tmBuild.MouseButton1Click:Connect(function()e.AutoBuild=not e.AutoBuild A.paint()end)a.tmBuildNow=a.actions(jo,{{"BUILD TEAMS NOW",l.warn}})
a.tmBuildNow.MouseButton1Click:Connect(function()if A.editing then return end y.buildMsg="building..."task.spawn(function()local IJ,IK=pcall(y.rebuild,"you asked")if not IJ then D("BUILD ERR "..tostring(IK))end end)
end)a.tmInfo=a.grow(jo,10,l.dim)local ya=a.card(a.teamList,"Which team when")local function jp(jq,IL,IM)local f7=a.row(ya,54)
Q(f7,IL,11,l.text,true,UDim2 .new(0,2,0,0),UDim2 .new(1,-4,0,15))local yb=Q(f7,IM,9,l.dim,false,UDim2 .new(0,2,0,14),UDim2 .new(1,-4,0,13))
yb.TextWrapped,yb.TextTruncate=false,Enum.TextTruncate.AtEnd local IN=aj(f7,"<",l.panel2,12,UDim2 .new(0,0,0,29),UDim2 .new(0,30,0,24))
local yc=aj(f7,"(none)",l.bg,10,UDim2 .new(0,34,0,29),UDim2 .new(1,-68,0,24))local IO=aj(f7,">",l.panel2,12,UDim2 .new(1,-30,0,29),UDim2 .new(0,30,0,24))
IN.MouseButton1Click:Connect(function()A.cycle(jq,-1)end)IO.MouseButton1Click:Connect(function()A.cycle(jq,1)end)
yc.MouseButton1Click:Connect(function()A.cycle(jq,1)end)A.pick[jq]=yc end jp("TeamNormal","Normal","the rest of the time: money + luck")
jp("TeamFull","Full","every station busy: money + wax speed")jp("TeamGlaze","Glaze","worn just before a wax finishes")
local jr=a.row(ya,26)Q(jr,"glaze lead",10,l.dim,false,UDim2 .new(0,2,0,0),UDim2 .new(0.36,-2,1,0))a.tmLead=iL(jr,tostring(e.GlazeLead),"45",UDim2 .new(0.36,0,0,0),UDim2 .new(0.26,-4,1,0))
Q(jr,"s",10,l.dim,false,UDim2 .new(0.62,0,0,0),UDim2 .new(0,12,1,0))local IP=aj(jr,"SET",l.accent,10,UDim2 .new(0.75,4,0,0),UDim2 .new(0.25,-4,1,0))
IP.MouseButton1Click:Connect(function()local js=tonumber(a.tmLead.Text)if js and js>=5 and js<=600 then e.GlazeLead=math.floor(js)else a.tmLead.Text=tostring(e.GlazeLead)end
A.paint()end)jp("TeamWax","Wax","while a butter is placed: head starts")local yd=a.card(a.teamList,"Your waxes","time left, helps")
a.tmList=L("TextLabel",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=l.bg,BorderSizePixel=0,Font=af.mono,TextSize=9,TextColor3=l.text,TextXAlignment=Enum.TextXAlignment.Left,
TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=false,Text="",LayoutOrder=a.nextIn(yd)},yd)aa(a.tmList,7)a.pad(a.tmList,7,5,7,6)
local IQ=a.card(a.teamList,"How it works")a.note(IQ,"Every running wax goes at the speed of the pets you wear right now (the times above are the stations' own countdowns), head starts are decided when a butter is placed, and the glaze is rolled when a wax finishes. So: WAX team while placing, GLAZE team at a finish, FULL while every station is busy, NORMAL while stations wait. The lead counts in glaze-team time.",84)
A.built=true A.paint()end local function IR()a.secB.Text=tostring(e.Every)O(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
O(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
O(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")O(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
O(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")d.paintGhost()q.paint()O(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")
if not e.Ghost then task.spawn(function()while c.busy do ah(0.1)end if not F.home then pcall(d.unpin)end end)end
O(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")O(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
if e.AutoStart~=c.running then fF(e.AutoStart,true)end if c.winPos then a.root.Position=UDim2 .new(0,c.winPos[1],0,c.winPos[2])end
if c.togPos then a.tgRoot.Position=UDim2 .new(0,c.togPos[1],0,c.togPos[2])end b7(a.root)b7(a.tgRoot)c.lastCollect=z()
oH()M.paint()pcall(o.paintAll)pcall(A.paint)pcall(d.applyAll)end local function IS(ye)task.spawn(function()ye.TextColor3=l.bad
task.wait(0.8)if c.alive then ye.TextColor3=l.text end end)end local function yf()local yg=a.secB.Text:match("^%s*(%d+)%s*$")
local f8=yg and tonumber(yg)if not f8 or f8<1 then a.secB.Text=tostring(e.Every)IS(a.secB)D("interval must be a whole number >= 1")
return end if f8==e.Every then return end e.Every,c.lastCollect=f8,z()D("collect every "..f8 .."s")end local function N(IT,IU)W(IT.MouseButton1Click:Connect(IU))end
N(a.secSet,yf)W(a.secB.FocusLost:Connect(yf))N(a.colT,function()e.Collect,c.lastCollect=not e.Collect,z()O(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
end)N(a.sellT,function()e.SellJunk=not e.SellJunk O(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")end)N(a.sellB,function()
c.sellFails=0 task.spawn(au,"selling...",vv)end)N(a.arT,function()e.AutoRoll=not e.AutoRoll task.spawn(E.apply,"you asked",true)
end)N(a.crateT,function()e.Crates=not e.Crates O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")end)N(a.helpT,function()
e.Help=not e.Help F.nextAt,F.msg=0,e.Help and"looking for waxes to help"or"off"O(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")
end)N(a.helpGT,function()e.HelpGuild=not e.HelpGuild O(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
end)N(a.questT,function()e.Quests=not e.Quests J.at=0 O(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")end)N(a.campT,function()
e.Campfire=not e.Campfire H.nextAt,H.fails,H.lost=0,0,0 O(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")end)
N(a.ghostT,d.cycleGhost)function q.paint()O(a.snapT,e.SnapGlaze~=false,"SNAP GLAZE: ON","SNAP GLAZE: OFF")O(a.ixT,e.AutoIndex,"AUTO INDEX: ON","AUTO INDEX: OFF")
O(a.bestT,(e.Best or 0)>0,e.Best==4 and"BEST: UPGRADES"or("BEST: TOP "..tostring(e.Best)),"BEST BUTTER: OFF")
O(a.bcT,e.BestCrate,"BEST CRATE: ON","BEST CRATE: OFF")O(a.shT,e.Shower,"GRAB SHOWER: ON","GRAB SHOWER: OFF")
end function q.changed(IV)task.spawn(function()pcall(q.tick)if IV and not q.on()then q.fails,q.pauseUntil=0,0 pcall(q.sync,true)end
end)q.paint()end N(a.ixT,function()local IW=q.on()e.AutoIndex=not e.AutoIndex q.discAt=-100 q.changed(IW)end)
N(a.bestT,function()local IY=q.on()e.Best=((e.Best or 0)+1)%5 q.stackAt=-100 q.changed(IY)end)N(a.bcT,function()
local IZ=q.on()e.BestCrate=not e.BestCrate q.changed(IZ)end)N(a.shT,function()e.Shower=not e.Shower q.paint()
end)N(a.snapT,function()e.SnapGlaze=e.SnapGlaze==false q.paint()end)N(a.pbT,function()e.PetBuy=not e.PetBuy o.paintAll()end)
N(a.pwT,function()e.PetWish=not e.PetWish o.paintAll()end)N(a.pfT,function()e.AutoFuse=not e.AutoFuse o.paintAll()end)
function q.admPaint()local b9=o.srv()local b_ pcall(function()q.aac=q.aac or require(ag:FindFirstChild("AdminAbuseClient"))
b_=q.aac:GetState()end)local dV,ca="nothing scheduled","the game has not announced one"if type(b_)=="table"then
local f9,a6,cb=tostring(b_.Phase or""),tonumber(b_.StartsAt),tonumber(b_.EndsAt)if a6 and a6<1e9 then a6=nil end
if cb and cb<1e9 then cb=nil end if f9=="Countdown"and a6 then dV,ca="starts in "..A.clock(a6-b9),os.date("%a %H:%M",math.floor(a6)).." your time"
elseif f9=="Live"and cb then dV,ca="LIVE  -  "..A.clock(cb-b9).." left","the farm is grabbing, waxing and glazing through it"
elseif f9~=""and f9~="Idle"and cb and cb>b9 then dV,ca=f9:lower().."  -  "..A.clock(cb-b9).." left","after the show"
elseif a6 and a6>b9 then dV,ca="next: "..os.date("%a %H:%M",math.floor(a6)),"your time"elseif a6 then dV,ca="no show coming","last one: "..os.date("%a %d %b, %H:%M",math.floor(a6)).." your time"
end if type(b_.Kind)=="string"and b_.Kind~=""then ca=ca.."  |  "..b_.Kind end end a.put(a.admBig,dV)a.put(a.admSub,ca)
local dW,o5={},ag:FindFirstChild("AdminShow")if o5 then local I0,I1=pcall(function()return o5:GetAttributes()end)
for yh,dX in pairs(I0 and I1 or{})do local jt=type(yh)=="string"and yh:match("^(.-)Mult$")local o6=jt and tonumber(o5:GetAttribute(jt.."Until"))
if jt and type(dX)=="number"and dX~=1 and dX~=0 and o6 and o6>b9 then dW[#dW+1]=("%s  x%s   %s left"):format(jt:gsub("(%l)(%u)","%1 %2"),(dX%1==0)and tostring(dX)or("%.2f"):format(dX),
A.clock(o6-b9))end end end table.sort(dW)a.put(a.admBoost,#dW>0 and table.concat(dW,"\n")or"no admin boost running right now")
a.admBoost.TextColor3=#dW>0 and l.accent or l.dim local ju=0 for MT in pairs(P.drops)do ju=ju+1 end local yi=q.snapAt and(q.snapAt-b9)
a.put(a.admStat,("shower %d grabbed, %d missed%s  |  snap %s"):format(P.got,P.miss,ju>0 and(", "..ju.." falling")or"",
yi and("in "..math.max(0,math.floor(yi)).."s")or"none coming"))a.put(a.admFeed,#q.feed>0 and table.concat(q.feed,"\n",math.max(1,#q.feed-6))
or"nothing yet - the show's effects appear here as they happen")end N(a.crateB,function()j.lastFail,j.summonFails,j.ignoreUntil,c.crateFails=0,0,0,0
task.spawn(au,"opening crate...",ez,true)end)N(a.padB,function()c.plot=bG()or c.plot local yj,o7=aq(),c.plot and c.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(yj and o7 and o7:IsA("BasePart"))then D("SET PAD: need character and plot")return end c.manualPad=o7 .CFrame:ToObjectSpace(yj.HumanoidRootPart.CFrame)
Fw(c.manualPad)D("collect pad saved at your position")end)N(a.startB,function()fF(not c.running)end)N(a.buyB,function()
c.plot=bG()or c.plot task.spawn(au,"buying (manual)...",q4,true)end)N(a.plB,function()c.plot=bG()or c.plot task.spawn(au,"waxing (manual)...",q_)
end)N(a.tabFarm,function()aW("farm")end)N(a.tabRun,function()aW("run")end)N(a.tabSrv,function()aW("srv")end)N(a.tabAdm,function()aW("adm")end)
N(a.tabBut,function()aW("but")end)N(a.tabSet,function()aW("set")end)N(a.tabCrt,function()aW("crt")end)N(a.tabPet,function()aW("pet")end)
N(a.tabTeam,function()aW("team")end)N(a.tabAlt,function()aW("alt")if type(a.altShown)=="function"then pcall(a.altShown)end end)
a.mk,a.lbl,a.button,a.round,a.C,a.FT,a.click=L,Q,aj,aa,l,af,N do local I2=a.card(a.alt,"Alts","several accounts in one server")
a.altNote=Q(a.row(I2,40),"The team module is not running on this account. Load the farm with altboot.lua to use it.",10,l.dim,false)
a.altNote.TextWrapped,a.altNote.TextYAlignment=true,Enum.TextYAlignment.Top end local function I3(o8)c.hidden=o8
a.root.Visible=not o8 a.tgBtn.TextColor3=o8 and l.text or l.ink end w3(a.tgBtn,a.tgRoot,function()b7(a.tgRoot)
c.togPos=iQ(a.tgRoot)or c.togPos end)N(a.tgBtn,function()if(c.dragMoved[a.tgBtn]or 0)<8 then I3(not c.hidden)end
c.dragMoved[a.tgBtn]=0 end)local aO,aA={},0 local function cc()aO=qt()if#aO==0 then a.cfgPick.Text="(none saved)"
aA=0 return end if aA<1 or aA>#aO then aA=1 end a.cfgPick.Text=aO[aA]..("  (%d/%d)"):format(aA,#aO)end local function yk()
local yl=c.autoload~=nil a.cfgAuto.Text=yl and("LOAD IT ON LAUNCH: "..c.autoload)or"LOAD IT ON LAUNCH: OFF"a.cfgAuto.BackgroundColor3=yl and l.accent or l.panel2
end local function o9()local ym=a.cfgName.Text:gsub("^%s+",""):gsub("%s+$","")if ym~=""then return ym end return(aA>0 and aO[aA])or""
end N(a.cfgSave,function()c.winPos=iQ(a.root)or c.winPos c.togPos=iQ(a.tgRoot)or c.togPos local yn,yo=eh(o9())
a.cfgMsg.Text=yn and("saved as "..yo)or("could not save: "..yo)a.cfgMsg.TextColor3=yn and l.good or l.bad cc()
D(a.cfgMsg.Text)end)local function I4(o_)local pa,yp=kk(o_)a.cfgMsg.Text=pa and("loaded "..yp)or("could not load: "..yp)
a.cfgMsg.TextColor3=pa and l.good or l.bad if pa then a.cfgName.Text=o_ IR()task.spawn(E.apply,"config "..o_)
end D(a.cfgMsg.Text)end N(a.cfgLoad,function()I4(o9())end)N(a.cfgPick,function()cc()if aA>0 then a.cfgName.Text=aO[aA]end
end)N(a.cfgPrev,function()if#aO==0 then cc()return end aA=(aA-2)%#aO+1 cc()a.cfgName.Text=aO[aA]end)N(a.cfgNext,function()
if#aO==0 then cc()return end aA=aA%#aO+1 cc()a.cfgName.Text=aO[aA]end)N(a.cfgAuto,function()if c.autoload then
kl(nil)a.cfgMsg.Text="it will not load a config on launch"else local f_=o9()local yq=false for MU,I5 in ipairs(qt())do if I5==f_ then yq=true end end
local I6=yq or eh(f_)if I6 and f_~=""then kl(f_)cc()a.cfgMsg.Text=f_.." will load every time the script starts"
else a.cfgMsg.Text="name the config and save it first"end end a.cfgMsg.TextColor3=l.dim yk()end)N(a.autoB,function()
local yr,ys=Aq()a.autoMsg.Text=yr and("installed. "..ys)or("failed: "..ys)a.autoMsg.TextColor3=yr and l.good or l.bad
D(a.autoMsg.Text)end)N(a.startT,function()e.AutoStart=not e.AutoStart O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
end)N(a.rejT,function()e.Rejoin=not e.Rejoin O(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")end)N(a.rejB,function()ei("you asked")end)
local bk=false N(a.minB,function()bk=not bk a.tabs.Visible,a.railLine.Visible,a.railBg.Visible=not bk,not bk,not bk
if bk then for MV,I7 in ipairs(a.tabKeys)do a[I7].Visible=false end a.strip.Position,a.strip.Size=UDim2 .new(0,8,0,V.head+6),UDim2 .new(1,-16,0,V.status)
else a.strip.Position,a.strip.Size=UDim2 .new(0,V.rail+8,0,V.head+6),UDim2 .new(1,-(V.rail+16),0,V.status)aW(xM)
end a.root.Size=UDim2 .new(0,V.w,0,bk and(V.head+V.status+12)or V.h)a.minB.Text=bk and"+"or"-"end)local function jv()
if not c.alive then return end c.alive,c.running=false,false pcall(d.restoreAll)pcall(gq)for MW,I8 in ipairs(jE)do pcall(function()I8:Disconnect()end)end
if j.oldNC then pcall(function()hookmetamethod(game,"__namecall",j.oldNC)end)end if c.hidPurchaseApp then pcall(function()c.hidPurchaseApp.Enabled=true end)end
pcall(function()ob:Destroy()end)pcall(function()xv:Destroy()end)if c3 .SAB_KILL==jv then c3 .SAB_KILL=nil end
end c3 .SAB_KILL=jv N(a.killB,jv)N(a.xB,jv)w3(a.title,a.root,function()b7(a.root)c.winPos=iQ(a.root)or c.winPos
end)local function yt()local ga,c1=c.reason,c.level if c.busy then ga,c1=c.busyText,"ok"elseif not c.running then
local MX,yu,I9=v6()if c.capHit then ga,c1=yu,"bad"else ga,c1="[stopped] "..yu,(I9=="bad")and"bad"or"idle"end c.reason,c.level=ga,c1
end local dY=c.running and l.good or(c.capHit and l.bad or l.dim)if a.lit.dot~=dY then a.lit.dot=dY a.dot.BackgroundColor3,a.tgDot.BackgroundColor3,a.runL.TextColor3,a.pillEdge.Color=dY,dY,dY,dY
a.runL.Text=c.running and"RUNNING"or(c.capHit and"BLOCKED"or"STOPPED")end if a.lit.tg~=c.hidden then a.lit.tg=c.hidden a.tgRoot.BackgroundColor3=c.hidden and l.panel2 or l.accent end
if c.hidden then return end a.put(a.reason,ga)if a.lit.bar~=c1 then a.lit.bar=c1 a.bar.BackgroundColor3=GN[c1]or l.dim end
if bk then return end if a.lit.run~=c.running then a.lit.run=c.running a.startB.Text,a.startB.BackgroundColor3=c.running and"STOP"or"START",c.running and l.warn or l.good
a.startB.TextColor3=l.ink end O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")O(a.arT,e.AutoRoll,"AUTO ROLL: ON","AUTO ROLL: OFF")
local cd=z1()if a.farm.Visible then local I_,Ja=gn()a.put(a.sBought,tostring(c.bought))a.put(a.sPlaced,tostring(c.placed))a.put(a.sSold,tostring(c.sold))
a.put(a.sColl,tostring(c.collected))a.put(a.sFree,I_.."/"..Ja)local yv=(c.running and e.Collect)and math.max(0,math.ceil(e.Every-(z()-c.lastCollect)))or nil
local yw=ad()a.put(a.info,("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(
av(bl()),c.rolls,c.gifts,c.crates,yw and am(T(yw))or"nothing",j.on and("   ["..j.title.." window open]")or"",
yv and("in "..yv.."s")or"off"))a.put(a.tgt,(#cd==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#cd<=3)and table.concat(cd,", ")or(#cd.." butters ticked"))))
if a.lit.tgt~=(#cd==0)then a.lit.tgt=(#cd==0)a.tgt.TextColor3=(#cd==0)and l.bad or l.good end if a.logN~=c.logN then a.logN=c.logN a.log.Text=table.concat(gh,"\n")end
end if a.run.Visible then a.put(a.padL,c.manualPad and"pad: saved"or(c.padPart and("auto: "..c.padPart.Name)or"pad: not found"))
end if a.srv.Visible then a.put(a.srvHelp,(e.Help or e.HelpGuild)and F.msg or"helping is off")a.put(a.srvCamp,e.Campfire and H.msg or"campfire is off")
a.put(a.srvGhost,d.ghostMode()>0 and(d.hold and"hidden right now"or"up right now")or"you are visible as normal")
end if a.adm.Visible then pcall(q.admPaint)end if a.butInfo and a.but.Visible then a.put(a.butInfo,("%d butters, %d rarities\n%d ticked"):format(ae.n,#ae.rarOrder,#cd))
end if a.but.Visible and bD.at~=ae.at then f5(false)end if a.crt.Visible then if M.built~=M.at then M.build()else M.paint()end
end if a.pet.Visible then o.live()end if a.set.Visible then a.put(a.pfInfo,("%d fps  |  memory %d MB (peak %d)"):format(math.floor(d.fps+0.5),d.mem,d.memPeak))
if a.passInfo then a.put(a.passInfo,d.passText())end end if a.team.Visible then A.paint()end if a.farm.Visible then
a.put(a.helpL,"help  "..((e.Help or e.HelpGuild)and F.msg or"off"))a.put(a.campL,"camp  "..(e.Campfire and H.msg or"off")..(d.ghostMode()>0 and(d.hold and" | ghost: hidden"or" | ghost: up")or""))
a.put(a.questL,"quests  "..(e.Quests and(J.msg~=""and J.msg or"checking...")or"off"))a.put(a.ixL,q.msg)local yx=(E.rec.on and"on"or"")..(E.rec.off and((E.rec.on and"/"or"").."off")or"")
a.put(a.arL,E.msg~=""and E.msg or("auto roll  %s | knows %s%s"):format(E.isOn()and"running"or"stopped",yx~=""and yx or"nothing yet",#E.rec.rules>0 and" + choices"or""))
if a.lit.arL~=(E.msg~="")then a.lit.arL=(E.msg~="")a.arL.TextColor3=E.msg~=""and l.warn or l.dim end end end c3 .SAB={S=c,CFG=e,EV=ab,U=a,sg=ob,CAT=ae,LEARN=al,buildList=f5,
logAll=d1,evAll=d2,AR=E,CR=M,PF=d,PX=o,TM=A,CRATE=j,FU=y,HX=F,CF=H,QX=J,IX=q,SH=P,saveConfig=eh,loadConfig=kk,setAutoload=kl}
D(ce.." loaded")if c.uiErrs>0 then D("UI: "..c.uiErrs.." properties skipped")end aW("farm")b7(a.root)b7(a.tgRoot)
if iN then pcall(function()W(iN:GetPropertyChangedSignal("ViewportSize"):Connect(function()task.wait(0.2)b7(a.root)
b7(a.tgRoot)end))end)end cc()yk()if c.config and c.config~=""then a.cfgName.Text=c.config end O(a.colT,e.Collect,"COLLECT: ON","COLLECT: OFF")
O(a.sellT,e.SellJunk,"SELL THEM: ON","SELL THEM: OFF")O(a.crateT,e.Crates,"OPEN CRATES: ON","OPEN CRATES: OFF")
O(a.helpT,e.Help,"HELP WAXES: ON","HELP WAXES: OFF")O(a.helpGT,e.HelpGuild,"GUILD CALLS: ON","GUILD CALLS: OFF")
O(a.campT,e.Campfire,"CAMPFIRE: ON","CAMPFIRE: OFF")d.paintGhost()q.paint()pcall(o.paintAll)O(a.questT,e.Quests,"QUESTS: ON","QUESTS: OFF")
O(a.rejT,e.Rejoin,"AUTO REJOIN: ON","AUTO REJOIN: OFF")O(a.startT,e.AutoStart,"START FARMING ON LOAD: ON","START FARMING ON LOAD: OFF")
a.secB.Text=tostring(e.Every)pcall(d.applyAll)pcall(yt)task.spawn(function()local yy=Ao()a.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(yy and("\n(backup: "..yy..")")or"")
local yz=ee(ar.exec)if yz and not yz:find("SAB autoloader v2",1,true)then gK(ar.exec,ar.stub)D("autoexec updated: it now loads the newest version from GitHub")
end a.autoMsg.Text=(ee(ar.exec)~=nil)and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(Aw)end)task.spawn(function()while c.alive do local Jb,Jc=pcall(yt)if not Jb then D("UI ERR "..tostring(Jc))end
task.wait((c.hidden or bk)and 1.5 or 0.4)end end)task.spawn(function()local Jd,Je=pcall(AE)if not Jd then D("HOOK ERR "..tostring(Je))end
end)task.spawn(function()pcall(zn)if j.loadSeq and not j.learned then local jw={}for yA=1,20 do if j.loadSeq[yA]then jw[#jw+1]=j.loadSeq[yA]end end
if#jw>0 then j.learned={seq=jw,mode=j.loadMode}D("remembered how to open crates directly")end end if ke()then D(("catalog: %d butters in %d rarities"):format(ae.n,#ae.rarOrder))end
local Jf,yB=pcall(Fy)if Jf and yB and c.alive and not c.manualPad then c.manualPad=yB end end)task.spawn(function()
while c.alive do local pb,pc=pcall(o.buyTick)if not pb then D("PET ERR "..tostring(pc))task.wait(5)end pb,pc=pcall(o.wishTick)
if not pb then D("WISH ERR "..tostring(pc))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local jx,yC=0,z()
W(game:GetService("RunService").Heartbeat:Connect(function()jx=jx+1 if d.hideI<=#d.hideQ or d.dropI<=#d.dropQ or(d.queue and#d.queue>0)then pcall(d.hideStep)end end))
W(game:GetService("RunService").Heartbeat:Connect(function()if d.hold then pcall(d.pinTick)end end))d.noteAt=z()
while c.alive do task.wait(1)local yD=z()d.fps,jx,yC=jx/math.max(yD-yC,0.001),0,yD local Jg,Jh=pcall(d.tick)if not Jg then D("PERF ERR "..tostring(Jh))task.wait(5)end
end end)task.spawn(function()task.wait(10)while c.alive do local Ji,Jj=pcall(y.tick)if not Ji then D("FUSE ERR "..tostring(Jj))task.wait(10)end
task.wait(4)end end)task.spawn(function()while c.alive do local Jk,Jl=pcall(A.tick)if not Jk then D("TEAM ERR "..tostring(Jl))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local jy=ag:WaitForChild("Remotes",30)local yE=jy and jy:WaitForChild("ClanEvent",30)
if yE and c.alive then W(yE.OnClientEvent:Connect(function(Jm,Jn)if Jm=="call"then pcall(F.onCall,Jn)end end))
end local yF=jy and jy:FindFirstChild("RollConfirmAsk")if yF and c.alive then W(yF.OnClientEvent:Connect(function(Jo)J.asked=Jo or"butter"end))end
end)task.spawn(function()while c.alive do task.wait(20)if e.Calm then pcall(d.calmScan)pcall(d.walkPatch,true)end
end end)task.spawn(function()local pd=ag:WaitForChild("Remotes",30)if not(pd and c.alive)then return end local function jz(Jp,Jq)
local pe=pd:FindFirstChild(Jp)if pe and pe:IsA("RemoteEvent")then W(pe.OnClientEvent:Connect(function(...)pcall(Jq,...)end))end
end jz("NewSquishyDiscovered",function(pf,yG)if type(pf)~="string"then return end q.disc=q.disc or{}q.disc[T(pf)]=true
D(("INDEX: %s%s is in your Index now"):format(am(T(pf)),yG and(" ("..tostring(yG)..")")or""))end)jz("IndexRefresh",q.loadDisc)
jz("IndexRowComplete",function(Jr)D("INDEX: the whole "..tostring(Jr).." row is complete")end)jz("AdminShow",q.admin)
local yH=pd:FindFirstChild("AdminShowSync")if yH then local Js,yI=pcall(function()return yH:InvokeServer()end)
if Js and type(yI)=="table"then for MY,Jt in pairs(yI)do pcall(P.add,Jt)end end end while c.alive do local Ju,Jv=pcall(q.tick)
if not Ju then q.msg="index error: "..tostring(Jv)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while c.alive do local Jw,Jx=pcall(J.tick)if not Jw then D("QUEST ERR "..tostring(Jx))task.wait(30)end task.wait(3)
end end)task.spawn(function()while c.alive do task.wait(20)pcall(gq)end end)pcall(E.watchCache)if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then
pcall(function()local Jz=(type(newcclosure)=="function")and newcclosure or function(Jy)return Jy end local pg
local yJ=(type(setnamecallmethod)=="function")and setnamecallmethod or nil pg=hookmetamethod(game,"__namecall",Jz(function(yK,...)
local gb=getnamecallmethod()if c.alive and(gb=="InvokeServer"or gb=="FireServer")then local yL,yM=pcall(function()return yK.Name end)
if yL and yM=="CrateAction"and not j.replaying then pcall(j.saw,gb,...)elseif yL and yM=="AutoRollAction"and not E.replaying then pcall(E.saw,gb,...)end
if yJ then yJ(gb)end end return pg(yK,...)end))j.oldNC=pg end)end pcall(function()local gc=getgenv and getgenv()or _G
c.robuxBlocked=0 gc.SAB_NOROBUX=gc.SAB_NOROBUX or{n=0,last=""}if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then
local bF=gc.SAB_NOROBUX local c2=game:GetService("MarketplaceService")local JA={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,
PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}pcall(function()
local JC=(type(newcclosure)=="function")and newcclosure or function(JB)return JB end local yN yN=hookmetamethod(game,"__namecall",JC(function(ph,...)
local gd=getnamecallmethod()if c.alive and ph==c2 and type(gd)=="string"and gd:sub(1,6)=="Prompt"then bF.n,bF.last=bF.n+1,gd
return nil end if gd=="FireServer"or gd=="InvokeServer"then local yO,dZ=pcall(function()return ph.Name end)local pj,MZ,JD=...
if yO and dZ=="ClanRequest"and(pj=="refresh"or(pj=="create"and JD=="robux"))then dZ="ClanRequest "..pj end if yO and(JA[dZ]or dZ=="ClanRequest refresh"or dZ=="ClanRequest create")and c.alive then
bF.n,bF.last=bF.n+1,dZ return nil end end return yN(ph,...)end))end)local function ge(yP,JE)pcall(function()W(c2[yP]:Connect(function(JF,pk)
bF.n,bF.last=bF.n+1,yP..(pk~=nil and(" #"..tostring(pk))or"")pcall(JE,JF,pk)end))end)end ge("PromptProductPurchaseRequested",function(pl,JG)
c2:SignalPromptProductPurchaseFinished(typeof(pl)=="Instance"and pl.UserId or pl,JG,false)end)ge("PromptGamePassPurchaseRequested",function(JH,JI)c2:SignalPromptGamePassPurchaseFinished(JH,JI,false)end)
ge("PromptPurchaseRequested",function(JJ,JK)c2:SignalPromptPurchaseFinished(JJ,JK,false)end)ge("PromptBundlePurchaseRequested",function(JL,JM)c2:SignalPromptBundlePurchaseFinished(JL,JM,false)end)
ge("PromptPremiumPurchaseRequested",function()c2:SignalPromptPremiumPurchaseFinished(false)end)end local function yQ()
local JN,JO=pcall(function()local gf=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if gf and gf:IsA("ScreenGui")then
c.hidPurchaseApp=gf if gf.Enabled then gf.Enabled=false end end end)if not JN then c.hideErr=tostring(JO)end end
yQ()task.spawn(function()local yR=gc.SAB_NOROBUX.n while c.alive do task.wait(5)yQ()local d0=gc.SAB_NOROBUX if d0 and d0 .n>yR then
c.robuxBlocked,yR=d0 .n,d0 .n D(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(d0 .last,d0 .n))end end end)
end)if jC then W(K.Idled:Connect(function()pcall(function()jC:CaptureController()jC:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for M0=1,90 do if not c.alive then return end if K:GetAttribute("AutoRollOn")~=nil and aq()and(c.plot or bG())then break end
task.wait(1)end task.wait(2)if e.AutoRoll then E.apply("joined")end while c.alive do task.wait(30)local jA=cl()
if jA and q.on()and not aP(jA.name)then jA=nil end if c.alive and e.AutoRoll and c.running and not E.isOn()and not jA and not ad()
and not j.waiting and not j.on and not c.busy then E.apply("it was off")end end end)task.spawn(function()if not e.AutoStart then return end
c.reason,c.level="waiting for the game to load, then starting","wait"for M1=1,120 do if not c.alive then return end
if c.running then return end c.plot=c.plot or bG()if aq()and c.plot and q.any()then fF(true,true)D("started by itself")
return end task.wait(1)end if c.alive and not c.running then D("gave up waiting to start - tap START")end end)
task.spawn(function()c.plot=bG()c.lastCollect=z()while c.alive do if c.running then local JP,yS=pcall(GI)if not JP and yS~=jD then D("LOOP ERR "..tostring(yS))end
end task.wait(0.1)end end)jB("ready - the window is at the top left")end local JR,pm=xpcall(yW,function(JQ)return tostring(JQ).."\n"..debug.traceback()end)
if not JR then pcall(function()warn("SAB "..ce.." ERROR: "..tostring(pm))end)jB("ERROR while starting - see the red box")
pcall(function()setclipboard("SAB "..ce.." ERROR: "..tostring(pm))end)pcall(function()local yT=(type(getgenv)=="function"and getgenv())or _G
if type(yT.SAB_KILL)=="function"then yT.SAB_KILL()end for M2,JS in ipairs({"SABFarmGui","SABToggle"})do local yU=K.PlayerGui:FindFirstChild(JS)
if yU then yU:Destroy()end end end)pcall(function()local gg=Instance.new("ScreenGui")gg.Name="SABError"gg.ResetOnSpawn=false
gg.DisplayOrder=1000 local a7=Instance.new("TextBox")a7 .Size=UDim2 .new(0,340,0,170)a7 .Position=UDim2 .new(0,10,0,50)
a7 .BackgroundColor3=Color3 .fromRGB(90,20,20)a7 .TextColor3=Color3 .new(1,1,1)a7 .TextSize=11 a7 .TextWrapped=true
a7 .ClearTextOnFocus=false a7 .TextXAlignment=Enum.TextXAlignment.Left a7 .TextYAlignment=Enum.TextYAlignment.Top
a7 .Text="SAB "..ce.." failed to start. Send this text:\n"..tostring(pm)a7 .Parent=gg gg.Parent=K:WaitForChild("PlayerGui")
end)end

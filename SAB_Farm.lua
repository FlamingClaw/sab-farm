local eH="v45"local uF=game:GetService("Players")local O=uF.LocalPlayer or uF.PlayerAdded:Wait()local function m1(Gz)
pcall(function()game:GetService("StarterGui"):SetCore("SendNotification",{Title="Churn "..eH,Text=Gz,Duration=6})
end)end m1("Starting")local function GA()local aq=game:GetService("ReplicatedStorage")local aw=game:GetService("Workspace")
local m2=game:GetService("UserInputService")local aB=(type(getgenv)=="function"and getgenv())or _G if type(aB.SAB_KILL)=="function"then pcall(aB.SAB_KILL)end
local H=(type(tick)=="function")and tick or os.clock local m3=(function()local GB,GC=pcall(function()return game:GetService("VirtualUser")end)return GB and GC or nil end)()
local y={Targets={applepie=true},Collect=true,Every=60,SellJunk=true,NoWax=false,WaxOk=nil,MainAccount="o_oFlame3",
Crates=true,CrateTicks={},Rejoin=true,AutoStart=true,AutoRoll=false,ARrules="",ARstop="",Confirm=0.35,BuyGap=1.2,PlaceTries=3,PadDwell=0.7,
PetBuy=false,PetWish=false,Pets={},AutoFuse=false,AutoBuild=false,Teams=false,TeamNormal="",TeamFull="",TeamGlaze="",TeamWax="",GlazeLead=45,
DreamAllHuge=true,HugeFirst=true,Lite=false,HideHud=false,NoRender=false,FpsCap=0,RenderBlack=true,NcHook=aB.SAB_NCHOOK==true,
FarmSpeed=0.1,Calm=false,HideBases=false,HideMine=false,MemLimit=1250,Help=false,HelpGuild=false,GuildXpBuy=false,
Campfire=true,Ghost=false,GhostHelps=false,Quests=true,AutoIndex=false,Best=0,BestCrate=false,Shower=true,SnapGlaze=true,
}local j={alive=true,running=false,busy=false,busyText="",holding=false,bought=0,placed=0,collected=0,sold=0,rolls=0,gifts=0,
placeFails=0,cashFails=0,sellFails=0,capHit=false,capMsg="",uiErrs=0,lastBuyAt=0,lastCollect=0,noCashUntil=0,
matchSince=nil,boot=H(),plot=nil,reason="starting",level="wait",lastCarryDesc="",padSearchAt=-100,padPart=nil,padCands={},manualPad=nil,
sellSpot=nil,sellSearchAt=-100,noSellSpot=false,catAt=0,crates=0,crateFails=0,tapWay=nil,capAt=0,carrySrc=nil,carryBlind=0,attrStale=0,
config="default",autoload=nil,selfPath=nil,rejoining=false,winPos=nil,togPos=nil,hidden=false,winSize="Normal",
}local am={name=nil,rar=nil,at=H(),seq=0,init=nil,initAt=0,gift=nil,giftAt=0}local M={rec={rules={}},replaying=false,busy=false,msg="",lastCheck=0}
local A={on=false,waiting=false,data=nil,at=0,title="crate",lastFail=0,rolled=nil,rolledAt=0,prompt=nil,summonFails=0,ignoreUntil=0,scanAt=0,
ours=false,byYou=false,openedAt=0,win=nil}local D,J,o,F,N,P,Q={},{},{},{},{},{},{}local E,ac={},{}local m4={}
local m5,gb,gc,gd={},{},{},{}local function aA(uG)m5[#m5+1]=uG return uG end local function ar(GD)task.wait(GD)
if not j.alive then error(m4,0)end end local function K(iV)iV=os.date("%H:%M:%S").." "..tostring(iV)table.insert(gb,1,iV)
if#gb>6 then table.remove(gb)end j.logN=(j.logN or 0)+1 gc[#gc+1]=iV if#gc>80 then table.remove(gc,1)end end local function b5(uH)
if type(uH)~="string"then return""end return(uH:lower():gsub("[^%w]",""))end local function aa(GE)local uI=b5(GE)
local m6=uI:gsub("butter$","")if m6==""then m6=uI end return m6 end local function a3(m7)if type(m7)~="string"then return false end
local m8=aa(m7)if m8==""then return false end if E.isLimited and E.isLimited(m7)then return E.limitedHere()end
if E.want then return E.want(m8)end return y.Targets[m8]==true end local function GF(ge)ge=ge:lower()return ge:find("squishy",1,true)~=nil or ge:match("butter$")~=nil or ge:match("butter[^%a]")~=nil
end local eI={"","K","M","B","T","Qa","Qi","Sx","Sp","Oc","No","Dc"}local function aS(gf)if type(gf)~="number"then return"?"end
local iW=1 while math.abs(gf)>=1000 and iW<#eI do gf=gf/1000 iW=iW+1 end local GG=string.format("%.2f",gf):gsub("%.?0+$","")
return GG..eI[iW]end local function GH(uJ)if type(uJ)~="string"then return nil end local GI,gg=uJ:gsub(",",""):match("([%d%.]+)%s*(%a*)")
local m9=tonumber(GI)if not m9 then return nil end if gg==""then return m9 end local GJ={qd="qa",qn="qi"}gg=GJ[gg:lower()]or gg
for GK,GL in ipairs(eI)do if GL:lower()==gg:lower()then return m9*1000^(GK-1)end end return nil end local function bw()
local m_=O:FindFirstChild("MoneyValue")if m_ and type(m_.Value)=="number"then return m_.Value end local uK=O:GetAttribute("BoardValueMoney")
if type(uK)=="number"then return uK end local uL=O:FindFirstChild("leaderstats")if uL then for U7,GM in ipairs({"Cash","Money","Coins"})do
local na=uL:FindFirstChild(GM)if na and type(na.Value)=="number"then return na.Value end end end end local function iX(GN)
local nb=GN:GetFullName()if j.plot then local nc=j.plot:GetFullName()if nb:sub(1,#nc)==nc then return nb:sub(#nc+2)end
end return nb end local function aH()local iY=O.Character if iY and iY:FindFirstChild("HumanoidRootPart")then
local uM=iY:FindFirstChildOfClass("Humanoid")if uM and uM.Health>0 then return iY end end end local function dw()
local nd=aw:FindFirstChild("Plots")if not nd then return nil end local function uN(GO)local uO=GO:FindFirstChild("Plate")
return uO~=nil and uO:FindFirstChild("EditStackAttachment",true)~=nil end local uP=O:GetAttribute("PlotNumber")
if uP~=nil then local ne=nd:FindFirstChild(tostring(uP))if ne and uN(ne)then return ne end end for U8,uQ in ipairs(nd:GetChildren())do
if uN(uQ)then return uQ end end end local function gh(uR)local cC=uR and uR.Parent for U9=1,6 do if not cC then return nil end
if cC:IsA("BasePart")then return cC end if cC:IsA("Model")then return cC.PrimaryPart or cC:FindFirstChildWhichIsA("BasePart",true)end
cC=cC.Parent end end local function uS(uT)local nf=uT.Parent if nf and nf:IsA("Attachment")then return nf.WorldPosition end
local uU=gh(uT)return uU and uU.Position end local function uV()local eJ=j.plot and j.plot:FindFirstChild("Plate")
if not eJ then return nil end if eJ:IsA("BasePart")then return eJ.Position end if eJ:IsA("Model")then return eJ:GetPivot().Position end
local uW=eJ:FindFirstChildWhichIsA("BasePart",true)return uW and uW.Position end local function uX()local ng={}
local uY=j.plot and j.plot:FindFirstChild("WaxStations")if uY then for U_,GP in ipairs(uY:GetChildren())do local uZ=GP:FindFirstChild("SquishyPlaceHolder")
local nh=uZ and uZ:FindFirstChild("PlacePrompt")if nh and nh:IsA("ProximityPrompt")then ng[#ng+1]=nh end end end
return ng end local function gi()local u0,ni=uX(),0 for Va,GQ in ipairs(u0)do if GQ.Enabled then ni=ni+1 end end
local nj=#u0 local nk=O:GetAttribute("WaxStations")if type(nk)=="number"and nk>nj then nj=nk end return ni,nj
end local function GR()local u1=aH()local u2=u1 and u1 .HumanoidRootPart.Position local nl,u3 for Vb,nm in ipairs(uX())do
if nm.Enabled then local u4=uS(nm)local u5=(u4 and u2)and(u4-u2).Magnitude or 1e9 if not nl or u5<u3 then nl,u3=nm,u5 end
end end return nl end local function iZ()local i0=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not i0 then return nil end local u6=i0:FindFirstChild("BuyPromptAttachment")local i1=(u6 and u6:FindFirstChild("BuyPrompt"))or i0:FindFirstChild("BuyPrompt",true)
if i1 and i1:IsA("ProximityPrompt")and i1:IsDescendantOf(i0)then return i1 end end local u7={"Common","Rare","Epic","Legendary","Mythic","Celestial","Divine","Dream","Sugar Rush","Picnic"}
local GS={["Sugar Rush"]={"CherryButter","StrawberryCrepeButter","CreamPuffButter","CheesecakeButter","TiramisuButter"},
["Picnic"]={"CantaloupeButter","CinnamonRollButter","StrawberryShortcakeButter","BreakfastButter","ApplePieButter"},
}local ay={order={},price={},dirty=false}local W={seen={},at=0,boxes={},built=0}local ab={rar={},pretty={},members={},rarOrder={},n=0,at=0}
local nn="SAB_order.txt"local function i2()if not ay.dirty or type(writefile)~="function"then return end local a9={}
for GT,GU in pairs(ay.price)do a9[#a9+1]="P|"..GT.."|"..string.format("%.0f",GU)end for GV,GW in pairs(ay.order)do a9[#a9+1]="O|"..GV.."|"..table.concat(GW,",")end
if A.learned and A.enc then a9[#a9+1]="M|mode|"..tostring(A.learned.mode or"")for GX,i3 in ipairs(A.learned.seq)do
local u8={}for u9=1,i3 .n do u8[u9]=A.enc(i3 .args[u9])end a9[#a9+1]=("A|%d|%s|%d|%s"):format(GX,i3 .m,i3 .n,table.concat(u8,";"))
end end local function no(GY,GZ,i4)local u_={}for va=1,i4 .n do u_[va]=A.enc(i4 .args[va])end a9[#a9+1]=("R|%d|%s|%s|%d|%s"):format(GZ,GY,i4 .m,i4 .n,table.concat(u_,";"))
end if A.enc then for G0,G1 in ipairs(M.rec.rules)do no("rules",G0,G1)end if M.rec.on then no("on",0,M.rec.on)end
if M.rec.off then no("off",0,M.rec.off)end end for Vc,gj in pairs(W.seen)do a9[#a9+1]=("K|%s|%s|%s|%s"):format(gj.name,gj.title or"",gj.rar or"",gj.price and string.format("%.0f",gj.price)or"")
end if pcall(writefile,nn,table.concat(a9,"\n"))then ay.dirty=false end end local function G2()if type(isfile)~="function"or type(readfile)~="function"then return end
local G3,G4=pcall(isfile,nn)if not(G3 and G4)then return end local G5,vb=pcall(readfile,nn)if not(G5 and type(vb)=="string")then return end
for G6 in vb:gmatch("[^\n]+")do local eK,eL,b6=G6:match("^(%a)|([^|]+)|(.*)$")if eK=="P"then ay.price[eL]=tonumber(b6)
elseif eK=="M"then A.loadMode=(b6~=""and b6~="nil")and b6 or nil elseif eK=="A"and A.dec then local vc=tonumber(eL)
local vd,i5,G7=b6:match("^([^|]+)|(%d+)|(.*)$")if vc and vd then i5=tonumber(i5)local ve,i6={},0 for G8 in(G7 ..";"):gmatch("([^;]*);")do
i6=i6+1 if i6<=i5 then ve[i6]=A.dec(G8)end end A.loadSeq=A.loadSeq or{}A.loadSeq[vc]={m=vd,n=i5,args=ve}end elseif eK=="R"and A.dec then
local vf=tonumber(eL)local i7,G9,i8,G_=b6:match("^([^|]+)|([^|]+)|(%d+)|(.*)$")if vf and i7 then i8=tonumber(i8)
local vg,i9={},0 for Ha in(G_..";"):gmatch("([^;]*);")do i9=i9+1 if i9<=i8 then vg[i9]=A.dec(Ha)end end local np={m=G9,n=i8,args=vg}
if i7=="rules"then M.rec.rules[vf]=np elseif i7=="on"then M.rec.on=np elseif i7=="off"then M.rec.off=np end end
elseif eK=="K"then local vi,vj,Hb=b6:match("^([^|]*)|([^|]*)|(.*)$")W.seen[W.key(eL)]={name=eL,title=vi~=""and vi or nil,
rar=vj~=""and vj or nil,price=tonumber(Hb)}elseif eK=="O"and b6~=""then local i_={}for Hc in b6:gmatch("[^,]+")do i_[#i_+1]=Hc end
if#i_>0 then ay.order[eL]=i_ end end end end local function Hd(ja)if type(ja)~="table"then return end local dx,vk=ja.rarity,ja.contents
if type(dx)~="string"or dx==""or type(vk)~="table"then return end local gk={}for Vd,jb in ipairs(vk)do if type(jb)=="table"and type(jb.butter)=="string"then
gk[#gk+1]={n=jb.butter,ch=tonumber(jb.chance)or 0}end end if#gk==0 then return end table.sort(gk,function(He,Hf)return He.ch>Hf.ch end)
local gl,gm={},false for Hg,Hh in ipairs(gk)do gl[Hg]=Hh.n end local nq=ay.order[dx]if not nq or#nq~=#gl then gm=true end
if not gm then for vl=1,#gl do if nq[vl]~=gl[vl]then gm=true break end end end ay.order[dx]=gl local nr=tonumber(ja.price)
if nr and ay.price[dx]~=nr then ay.price[dx]=nr gm=true end if gm then ay.dirty=true ab.at=0 K("learned the "..dx.." order from its crate")
end end local function eM(Hi,Hj)local Hk=Hi:FindFirstChild(Hj,true)local Hl,ns=pcall(function()return Hk.Text end)
return(Hl and type(ns)=="string"and ns~="")and ns or nil end local function ax(vm)return ab.pretty[vm]or vm end
W.base={{"SnackCrate","Snack Crate","Common"},{"BerryCrate","Berry Crate","Rare"},{"BakeryCrate","Bakery Crate","Epic"},{"GourmetCrate","Gourmet Crate","Legendary"},
{"RoyalCrate","Royal Crate","Mythic"},{"CelestialCrate","Celestial Crate","Celestial"},{"DivineCrate","Divine Crate","Divine"},{"DreamCrate","Dream Crate","Dream"},
{"SugarRushCrate","Sugar Rush Crate","Sugar Rush"},{"PicnicCrate","Picnic Crate","Picnic"}}function W.key(Hm)return b5(Hm or"")end
function W.learn(b7)if type(b7)~="table"or type(b7 .name)~="string"then return end local nt=W.key(b7 .name)local b8=W.seen[nt]or{}
local Hn=(W.seen[nt]==nil)or(tonumber(b7 .price)and b8 .price~=tonumber(b7 .price))b8 .name,b8 .title=b7 .name,b7 .title or b8 .title
b8 .rar,b8 .price=b7 .rarity or b8 .rar,tonumber(b7 .price)or b8 .price W.seen[nt]=b8 if Hn then W.at,ay.dirty=H(),true end
end function W.wanted(vn)if vn==nil then return false end local nu=W.key(vn)return y.CrateTicks[nu]==true or(y.BestCrate and E.bestCrate~=nil and(nu==E.bestCrate or nu==E.bestCrateTitle))
end function W.list()local eN={}for Ho,jc in ipairs(W.base)do eN[W.key(jc[1])]={name=jc[1],title=jc[2],rar=jc[3],i=Ho}end
for Ve,gn in ipairs(ab.rarOrder)do local vo=false for Vf,Hp in pairs(eN)do if Hp.rar==gn then vo=true break end end
if not vo and gn~="?"then local vp=gn:gsub("[^%w]","").."Crate"eN[W.key(vp)]={name=vp,title=gn.." Crate",rar=gn,i=50,guess=true}
end end for vq,jd in pairs(W.seen)do local bN=eN[vq]or{i=100}bN.name,bN.title,bN.rar=jd.name or bN.name,jd.title or bN.title,jd.rar or bN.rar
bN.price,bN.guess=jd.price or bN.price,nil eN[vq]=bN end local gp,je={},{}for Hq,Hr in ipairs(u7)do gp[Hr]=Hq end
for Hs,vr in ipairs(ab.rarOrder)do gp[vr]=gp[vr]or(20+Hs)end for Ht,gq in pairs(eN)do gq.k=Ht gq.price=gq.price or ay.price[gq.rar or""]
je[#je+1]=gq end table.sort(je,function(dy,dz)if dy.price and dz.price and dy.price~=dz.price then return dy.price<dz.price end
local vs,vt=gp[dy.rar or""]or 99,gp[dz.rar or""]or 99 if vs~=vt then return vs<vt end if(dy.i or 100)~=(dz.i or 100)then return(dy.i or 100)<(dz.i or 100)end
return dy.k<dz.k end)return je end local function Hu()local vu=aq:FindFirstChild("Assets")local vv=vu and vu:FindFirstChild("Squishies")
if not vv then return false end local nv,vx,eO={},{},{}local jf=0 for Vg,jg in ipairs(vv:GetChildren())do local gr=aa(jg.Name)
if gr~=""and not nv[gr]then local jh=eM(jg,"RarityText")or"?"nv[gr]=jh vx[gr]=eM(jg,"NameText")or jg.Name eO[jh]=eO[jh]or{}
table.insert(eO[jh],gr)jf=jf+1 end end if jf==0 then return false end for vy,Hv in pairs(eO)do local vz=ay.order[vy]or GS[vy]
local nw={}if vz then for Hw,Hx in ipairs(vz)do nw[aa(Hx)]=Hw end end table.sort(Hv,function(vA,vB)local nx,ny=nw[vA],nw[vB]
if nx and ny then return nx<ny end if nx then return true end if ny then return false end return ax(vA)<ax(vB)
end)end local nz={}for Hy,Hz in ipairs(u7)do nz[Hz]=Hy end local ji,dA={},{}for HA in pairs(eO)do ji[#ji+1]=HA end
pcall(function()for HB,HC in ipairs(require(aq.Modules.SquishyRNG).Keys)do dA[HC]=HB end end)table.sort(ji,function(eP,eQ)
if dA[eP]and dA[eQ]and dA[eP]~=dA[eQ]then return dA[eP]<dA[eQ]end local nA,nB=ay.price[eP],ay.price[eQ]if nA and nB and nA~=nB then return nA<nB end
local nC,nD=nz[eP],nz[eQ]if nC and nD then return nC<nD end if nC then return true end if nD then return false end
return eP<eQ end)ab.rar,ab.pretty,ab.members,ab.rarOrder,ab.n,ab.at=nv,vx,eO,ji,jf,H()return true end local function gs()
if ab.at==0 or(H()-ab.at)>120 then pcall(Hu)end return ab.n>0 end local function HD(HE)local vC=aa(HE)return ab.rar[vC]or(am.name and aa(am.name)==vC and am.rar)or"?"
end local function HF()local jj={}local HG=((y.Best or 0)>0 and next(E.best or{}))and E.best or y.Targets for HH,HI in pairs(HG)do if HI then jj[#jj+1]=ax(HH)end end
table.sort(jj)return jj end local aD={dir="SAB",cfg="SAB/configs",auto="SAB/autoload_"..O.Name..".txt",autoOld="SAB/autoload.txt",
exec="autoexec/SAB_autoload.lua"}local function vD()return type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"end
local function jk(vE)if type(makefolder)~="function"then return end local HJ,HK=pcall(isfolder,vE)if not(HJ and HK)then pcall(makefolder,vE)end
end local function eR(vF)if type(isfile)~="function"or type(readfile)~="function"then return nil end local HL,HM=pcall(isfile,vF)
if not(HL and HM)then return nil end local HN,HO=pcall(readfile,vF)return HN and HO or nil end local function jl(HP,HQ)
if type(writefile)~="function"then return false end return(pcall(writefile,HP,HQ))end local function vG(HR)local gt={}
if type(listfiles)~="function"then return gt end local HT,vH=pcall(listfiles,HR)if not HT or type(vH)~="table"then return gt end
for Vh,HU in ipairs(vH)do gt[#gt+1]=tostring(HU)end return gt end local function vI()local jm={}for Vi,HV in ipairs(vG(aD.cfg))do
local vJ=HV:match("([^/\\]+)%.txt$")if vJ then jm[#jm+1]=vJ end end table.sort(jm)return jm end local function HW()
local ak={"V|1"}ak[#ak+1]="N|Every|"..tostring(y.Every)ak[#ak+1]="N|GlazeLead|"..tostring(y.GlazeLead)ak[#ak+1]="N|FpsCap|"..tostring(y.FpsCap)
ak[#ak+1]="N|MemLimit|"..tostring(y.MemLimit)ak[#ak+1]="N|Best|"..tostring(y.Best or 0)for Vj,vK in ipairs({"TeamNormal","TeamFull","TeamGlaze","TeamWax"})do ak[#ak+1]="S|"..vK.."|"..y[vK]end
do local jn={}for HY,jo in pairs(y.Pets)do local vL=(jo.b and"b"or"")..(jo.g and"g"or"")..(jo.w and"w"or"")..(tonumber(jo.f)==-1 and"k"or"")
if vL~=""then jn[#jn+1]=HY.."|"..vL end end table.sort(jn)ak[#ak+1]="P|-"for Vk,HZ in ipairs(jn)do ak[#ak+1]="P|"..HZ end
end for Vl,vM in ipairs({"Collect","SellJunk","Crates","Rejoin","AutoStart","AutoRoll","PetBuy","PetWish","Teams","Lite","HideHud","NoRender","AutoFuse","AutoBuild","Help","HelpGuild","GuildXpBuy","Campfire","Ghost","GhostHelps","Quests","HideBases","HideMine","AutoIndex","BestCrate","Shower","Calm","SnapGlaze"})do
ak[#ak+1]="B|"..vM.."|"..(y[vM]and"1"or"0")end local nE=O:GetAttribute("AutoRollRules")if type(nE)=="string"and nE~=""then y.ARrules,y.ARstop=nE,tostring(O:GetAttribute("AutoRollStop")or"")end
if y.ARrules~=""then ak[#ak+1]="S|rules|"..y.ARrules ak[#ak+1]="S|stop|"..y.ARstop end ak[#ak+1]="S|WinSize|"..j.winSize
if j.winPos then ak[#ak+1]=("W|%d|%d"):format(j.winPos[1],j.winPos[2])end if j.togPos then ak[#ak+1]=("G|%d|%d"):format(j.togPos[1],j.togPos[2])end
for Vm,nF in ipairs({{"T",y.Targets},{"K",y.CrateTicks}})do local jp={}for H0,H1 in pairs(nF[2])do if H1 then jp[#jp+1]=H0 end end
table.sort(jp)ak[#ak+1]=nF[1].."|-"for Vn,H2 in ipairs(jp)do ak[#ak+1]=nF[1].."|"..H2 end end return table.concat(ak,"\n")
end local function H3(jq)if type(jq)~="string"or jq==""then return false end local vN,vO,vP,vQ,gu={},false,{},false,nil
local vR=not jq:find("S|WinSize|",1,true)for H4 in jq:gmatch("[^\n]+")do local a4,ao,aE=H4:match("^(%a)|([^|]*)|?(.*)$")
if a4=="N"and ao=="Every"then local nG=tonumber(aE)if nG and nG>=1 then y.Every=math.floor(nG)end elseif a4=="N"and(ao=="FpsCap"or ao=="MemLimit")then
local nH=tonumber(aE)if nH and nH>=0 then y[ao]=math.floor(nH)end elseif a4=="N"and ao=="Best"then local jr=tonumber(aE)
if jr and jr>=0 and jr<=4 then y.Best=math.floor(jr)end elseif a4=="N"and ao=="GlazeLead"then local js=tonumber(aE)
if js and js>=5 and js<=600 then y.GlazeLead=math.floor(js)end elseif a4=="S"and(ao=="TeamNormal"or ao=="TeamFull"or ao=="TeamGlaze"or ao=="TeamWax")then
y[ao]=aE elseif a4=="P"and ao~=""then if not gu then gu={}end if ao~="-"and aE~=""then gu[ao]={b=aE:find("b",1,true)and true or nil,g=aE:find("g",1,true)and true or nil,
w=aE:find("w",1,true)and true or nil,f=aE:find("k",1,true)and-1 or nil}end elseif a4=="B"then if y[ao]~=nil then y[ao]=(aE=="1")end
elseif a4=="S"and ao=="WinSize"then if aE=="Compact"or aE=="Normal"or aE=="Large"then j.winSize=aE end elseif a4=="S"and ao=="rules"then
y.ARrules=aE elseif a4=="S"and ao=="stop"then y.ARstop=aE elseif a4=="W"and not vR then j.winPos={tonumber(ao)or 10,tonumber(aE)or 44}
elseif a4=="G"and not vR then j.togPos={tonumber(ao)or 10,tonumber(aE)or 300}elseif a4=="T"and ao~=""then if ao~="-"then vN[ao]=true end
vO=true elseif a4=="K"and ao~=""then if ao~="-"then vP[ao]=true end vQ=true end end if vO then y.Targets=vN end
if vQ then y.CrateTicks=vP end if gu then y.Pets=gu end return true end local function eS(eT)if not vD()then return false,"this executor cannot write files"end
eT=(eT or"default"):gsub("[^%w_%- ]",""):gsub("^%s+",""):gsub("%s+$","")if eT==""then return false,"give the config a name"end
jk(aD.dir)jk(aD.cfg)if not jl(aD.cfg.."/"..eT..".txt",HW())then return false,"could not write the file"end j.config=eT
return true,eT end local function nI(jt)local vS=eR(aD.cfg.."/"..jt..".txt")if not vS then return false,"no config called "..tostring(jt)end
if not H3(vS)then return false,"that config looks empty"end j.config=jt return true,jt end local function nJ(vT)
jk(aD.dir)jl(aD.auto,vT or"")j.autoload=vT end local function H5()if j.selfPath then return j.selfPath end local ju
for Vo,H6 in ipairs({"","scripts","Scripts","Delta","Delta/Scripts",aD.dir})do for Vp,vU in ipairs(vG(H6))do local nK=vU:lower()
if nK:sub(-4)==".lua"and(nK:find("sab_farm",1,true)or nK:find("sab farm",1,true))then ju=ju or vU end end end
j.selfPath=ju return ju end aD.stub=[[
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
local function H7()if not vD()then return false,"this executor cannot write files"end jk("autoexec")if not jl(aD.exec,aD.stub)then return false,"could not write to the autoexec folder"end
return true,"it loads the newest version from GitHub on every join"end local jv=(function()local H8,H9=pcall(function()return game:GetService("TeleportService")end)return H8 and H9 or nil end)()
local function vV()if type(queueonteleport)~="function"and type(queue_on_teleport)~="function"then return false end
local H_=queueonteleport or queue_on_teleport return(pcall(H_,aD.stub))end local function gv(Ia)if j.rejoining then return end
j.rejoining=true K("REJOIN ("..Ia..")")pcall(i2)if j.autoload then pcall(eS,j.autoload)end local Ib=vV()K(Ib and"queued the script for the new server"or"this executor cannot queue scripts - set up autoexec for a clean restart")
task.spawn(function()for Vq=1,30 do if not jv then break end pcall(function()jv:Teleport(game.PlaceId,O)end)task.wait(10)
end end)end local function Ic()local Ie,vW=pcall(function()return game:GetService("GuiService")end)if Ie and vW then
pcall(function()aA(vW.ErrorMessageChanged:Connect(function()if y.Rejoin then gv("roblox error message")end end))
end)end pcall(function()local vX=game:GetService("CoreGui")local vY=vX and vX:WaitForChild("RobloxPromptGui",15)
local vZ=vY and vY:WaitForChild("promptOverlay",15)if vZ then aA(vZ.ChildAdded:Connect(function(If)if y.Rejoin and tostring(If.Name):lower():find("errorprompt",1,true)then gv("disconnect prompt")end
end))end end)if jv then pcall(function()aA(jv.TeleportInitFailed:Connect(function()j.rejoining=false if y.Rejoin then task.delay(5,function()gv("teleport retry")end)end
end))end)end end local function v0(Ig)local v1=j.plot and j.plot:FindFirstChild(Ig)if not v1 then return nil,false end
for Vr,nL in ipairs(v1:GetChildren())do if nL:IsA("Model")or nL:IsA("BasePart")then return nL,true end end return nil,true
end local function b9()local cD=v0("RolledSquishy")if not cD then return nil end return{model=cD,name=cD.Name,pretty=eM(cD,"NameText")or ax(aa(cD.Name)),
rar=eM(cD,"RarityText")or HD(cD.Name),price=eM(cD,"PriceText")}end local function v2(nM)return type(nM)=="string"and(ab.rar[aa(nM)]~=nil or GF(nM))
end local function al()local nN=v0("SquishyEquipped")if nN then j.carrySrc,A.heldAt="model",H()return nN.Name,nN end
local v3=O.Character if v3 then for Vs,gw in ipairs(v3:GetDescendants())do if(gw:IsA("Model")or gw:IsA("Tool"))and v2(gw.Name)then
j.carrySrc,A.heldAt="character",H()return gw.Name,gw end end end local jw=O:GetAttribute("SquishyEquipped")if type(jw)=="string"and jw~=""and v2(jw)and H()>=(j.carryBlind or 0)then
j.carrySrc="attribute"return jw,nil end j.carrySrc=nil end local function Vt()local Vu,Ih=al()return Ih end local function cE()
local gx=b9()local jx=gx and GH(gx.price)local jy=bw()if jx and jy and jy<jx then return jy,jx end if gx and type(gx.price)=="string"and gx.price:find("%d")and not jx then return jy or 0,math.huge end
end local function dB(Ii)gd[#gd+1]=os.date("%H:%M:%S").." "..Ii if#gd>40 then table.remove(gd,1)end end local function Ij(dC,jz)
if type(dC)~="string"then return end dB(("Roll(%s,%s)"):format(dC,tostring(jz)))if dC:lower():find("crate",1,true)then
A.rolled,A.rolledAt=dC,H()return end am.seq=am.seq+1 am.name,am.at=dC,H()am.rar=type(jz)=="string"and jz or nil
j.rolls=j.rolls+1 if a3(dC)then K(("ROLL %s [%s] = TARGET"):format(dC,tostring(jz)))end end local function Ik(dD)
if type(dD)~="table"then return end local jA=dD.butter or dD.itemName if type(jA)~="string"then return end j.gifts=j.gifts+1
am.gift,am.giftAt=jA,H()if type(dD.giftId)=="string"then local v4=aq:FindFirstChild("Remotes")local v5=v4 and v4:FindFirstChild("GiftThanks")
if v5 then pcall(function()v5:FireServer(dD.giftId)end)end end dB("Gift("..jA.." from "..tostring(dD.fromName)..")")
K(("GIFT from %s: %s - it will not be waxed"):format(tostring(dD.fromName),jA))end local function Il()local v6=aq:WaitForChild("Remotes",30)
if not j.alive then return end if not v6 then K("Remotes folder missing - no roll events")return end aA(O:GetAttributeChangedSignal("SquishyEquipped"):Connect(function()
local v7=O:GetAttribute("SquishyEquipped")if type(v7)=="string"and v7~=""then A.heldAt=H()end end))local Ir={
SquishyRollAnimation=Ij,InitSquishy=function(v8)am.init,am.initAt=tostring(v8),H()dB("Init("..tostring(v8)..")")end,
CrateUpdate=function(eU,v9)pcall(Hd,eU)pcall(W.learn,eU)if type(eU)=="table"then local Im=v9==true or(A.rolled~=nil and H()-A.rolledAt<15)or A.waiting
if not Im then return end local In=not A.waiting local Io=A.on A.waiting,A.data,A.at=true,eU,H()A.on=(v9==true)
A.title=tostring(eU.title or eU.name or"crate")if A.on and not Io then A.openedAt,A.byYou=H(),not A.ours if A.onShow then task.spawn(A.onShow)end
end if A.on then dB("CrateWindow open("..A.title..")")elseif In then dB("Crate waiting("..A.title..")")K(A.title.." is waiting on your stand")
end else if A.waiting then dB("Crate gone")end A.on,A.waiting,A.data,A.prompt=false,false,nil,nil local Ip=A.byYou
A.summonFails,A.ours,A.byYou=0,false,false if A.onGone then task.spawn(A.onGone,Ip)end if A.classify then local Iq=H()
task.spawn(function()pcall(A.classify,Iq)end)end end end,GiftReceived=Ik,}for jB,Is in pairs(Ir)do local nO=v6:FindFirstChild(jB)
if nO and nO:IsA("RemoteEvent")then aA(nO.OnClientEvent:Connect(Is))elseif jB~="CrateUpdate"and jB~="GiftReceived"then K("remote "..jB.." missing")end
end end local function nP()local dE=b9()if dE then if a3(dE.name)then return{state="match",shown=dE.pretty,src="pad",info=dE}
end return{state="skip",info=dE,level="idle",text=("on pad: %s [%s] - not ticked"):format(dE.pretty,tostring(dE.rar))}
end if am.name and(H()-am.at)<4 then if a3(am.name)then return{state="match",shown=ax(aa(am.name)),src="roll event"}
end return{state="skip",level="idle",text=("rolled %s [%s] - not ticked"):format(ax(aa(am.name)),tostring(am.rar))}
end return{state="none",level="wait",text="no result on pad (auto-roll running)"}end local function jC(It,Iu,Iv,Iw)
local jD=RaycastParams.new()jD.FilterType=Enum.RaycastFilterType.Exclude local nQ={O.Character}for Vv,Ix in ipairs(Iw or{})do nQ[#nQ+1]=Ix end
jD.FilterDescendantsInstances=nQ pcall(function()jD.RespectCanCollide=true end)local v_=aw:Raycast(Vector3 .new(It,Iu+4,Iv),Vector3 .new(0,-30,0),jD)
return v_ and v_.Position or nil end local function eV(wa)local wb=wa:FindFirstChildOfClass("Humanoid")return((wb and wb.HipHeight)or 2)+wa.HumanoidRootPart.Size.Y/2+0.2
end local function nR(Iy,Iz)local nS=Iy:FindFirstChildOfClass("Humanoid")local IA=H()while H()-IA<Iz do if nS and(nS.FloorMaterial~=Enum.Material.Air or nS.SeatPart)then return true end
ar(0.05)end return false end local function a5(IB,nT,nU)local wc=IB.HumanoidRootPart wc.AssemblyLinearVelocity=Vector3 .new(0,0,0)
wc.CFrame=nU and CFrame.new(nT,Vector3 .new(nU.X,nT.Y,nU.Z))or CFrame.new(nT)end local function dF(b_,wd)local dG=aH()
if not dG or not b_ then return false end local cF=b_.Position local jE=math.clamp(math.max(b_.Size.X,b_.Size.Z)/2+2.2,3,7)
local we=(wd and wd.MaxActivationDistance)or 10 if jE>we-2 then jE=math.max(2.5,we-2)end local gy={}local function dH(gz)
gz=Vector3 .new(gz.X,0,gz.Z)if gz.Magnitude>0.05 then gy[#gy+1]=gz.Unit end end local wf=uV()if wf then dH(wf-cF)end
dH(b_.CFrame.LookVector)dH(-b_.CFrame.LookVector)dH(b_.CFrame.RightVector)dH(-b_.CFrame.RightVector)dH(dG.HumanoidRootPart.Position-cF)
if#gy==0 then dH(Vector3 .new(0,0,1))end local IC,jF=eV(dG),false for Vw,ID in ipairs(gy)do local jG=cF+ID*jE
local nV=jC(jG.X,cF.Y,jG.Z,{b_})if nV and math.abs(nV.Y-cF.Y)<14 then a5(dG,Vector3 .new(jG.X,nV.Y+IC,jG.Z),cF)
if nR(dG,0.7)then jF=true break end end end if not jF then a5(dG,cF+gy[1]*jE+Vector3 .new(0,3,0),cF)jF=nR(dG,1)
end ar(0.12)return jF end local function wg(gA)if not gA.Parent or not gA.Enabled then return false end pcall(function()gA:InputHoldBegin()end)
ar(math.max(gA.HoldDuration,0)+0.08)pcall(function()gA:InputHoldEnd()end)return true end local function aF(wh,IE)
local IF=H()while H()-IF<IE do if wh()then return true end ar(0.05)end return wh()end local function gB(eW,IG,wi,IH)
local II=j.zapFirst and{"zap","hold"}or{"hold","zap"}for IJ,nW in ipairs(II)do if IJ==2 and(IH or not(eW.Parent and eW.Enabled and(not wi or wi())))then break end
local nX if nW=="hold"then nX=wg(eW)else nX=type(fireproximityprompt)=="function"and eW.Parent~=nil and eW.Enabled and pcall(fireproximityprompt,eW)end
if nX and aF(IG,1.2)then j.zapFirst=(nW=="zap")return true,nW end end return false end local function wj(nY)local cG=iZ()
if not cG or not cG.Enabled then K("buy: nothing on the pad")return false end do local wk,wl=cE()if wk then j.cashFails=(j.cashFails or 0)+1
j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("not buying: have $%s, price %s"):format(aS(wk),wl==math.huge and"unreadable"or("$"..aS(wl))))
return false end end local nZ=gh(cG)if not nZ then K("buy: pad part missing")return false end j.lastBuyAt=H()
local IK,wm=am.seq,bw()local wn=aH()local IL=wn and(wn.HumanoidRootPart.Position-nZ.Position).Magnitude>12 dF(nZ,cG)
if IL then ar(0.4)end if not cG.Enabled then K("buy aborted: pad emptied")return false end local eX=nP()if not nY and eX.state~="match"then
K("buy aborted: "..(eX.text or"pad changed"))j.matchSince=nil return false end local n0=eX.info and eX.info.name or(eX.state=="match"and am.name)or nil
local function IM()return cG.Enabled and al()==nil and(nY or nP().state=="match")end local IN,IO=gB(cG,function()
return al()~=nil or((not cG.Enabled)and(nY or am.seq==IK))end,IM,cE()~=nil)if IN then aF(function()return al()~=nil end,0.8)
local gC=al()local wo=bw()j.holding,j.bought,j.cashFails,j.buyMiss=true,j.bought+1,0,0 j.matchSince=nil am.name,am.rar,am.at=nil,nil,H()
K(("BOUGHT %s%s via %s"):format(gC and ax(aa(gC))or(eX.shown or"?"),(wm and wo)and(" for $"..aS(wm-wo))or"",IO))
if gC and n0 and aa(gC)~=aa(n0)then K(("note: picked up %s, not %s"):format(gC,n0))end return true end local jH=b9()
if cE()then j.cashFails=j.cashFails+1 j.noCashUntil=H()+math.min(8*2^(j.cashFails-1),60)K(("BUY REFUSED: cash short - have $%s, price %s"):format(aS(bw()),(jH and jH.price)or"?"))
else j.buyMiss=(j.buyMiss or 0)+1 j.noCashUntil=H()+(j.buyMiss<=3 and 1 or 6)K(("buy did not go through (%s, try %d) - again in %ds"):format(jH and jH.price or"?",j.buyMiss,j.buyMiss<=3 and 1 or 6))
end return false end local function wp()local gD=al()if not gD then j.holding=false K("place: hands are empty")
return false end if not a3(gD)then K(("REFUSED TO WAX %s - it is not ticked"):format(ax(aa(gD))))return false
end for Vx=1,y.PlaceTries do local cH=GR()if not cH then K("place: no free station")break end local wq=gh(cH)
if wq then dF(wq,cH)local wr=al()if not wr then j.holding=false K("place: hands emptied on the way")return false end
if not a3(wr)then K("place: what I carry changed, not waxing it")return false end if cH.Enabled then local IP,IQ=gB(cH,function()return not cH.Enabled end,function()return cH.Enabled end)
if IP then j.holding,j.placed,j.placeFails=false,j.placed+1,0 j.carryBlind,j.attrStale=H()+2.5,0 am.name,am.rar,am.at=nil,nil,H()
K(("WAXED %s #%d at %s via %s"):format(ax(aa(gD)),j.placed,cH.Parent.Parent.Name,IQ))if E.placed then pcall(E.placed,gD)end
return true end end end ar(0.25)end j.placeFails=j.placeFails+1 if al()==nil then j.holding=false end K("PLACE FAILED ("..j.placeFails..")")
if j.placeFails>=2 then j.capHit,j.running,j.capAt=true,false,H()j.capMsg=("STOPPED: waxing %s failed twice with free stations (plate full at 100?)"):format(
tostring(al()))K(j.capMsg)end return false end function J.place()local IR=H()while j.alive and J.editing and H()-IR<25 do ar(0.2)end
if y.Teams and J.placeTeam()~=""then J.placing=true local IS=H()local IT=J.current(nil,J.placeTeam())==J.placeTeam()
while j.alive and J.current(nil,J.placeTeam())~=J.placeTeam()and H()-IS<5 do ar(0.1)end if J.current(nil,J.placeTeam())==J.placeTeam()then
if not(IT and aB.SAB_EARLYWAX~=false)then ar(0.3)end else K("wax team did not come on in time - placing anyway")
end end local IU,ws=pcall(wp)J.placing=false if not IU then error(ws,0)end return ws end local function wt(wu)
return type(wu)=="string"and wu:lower():find("crate",1,true)~=nil end local IV={SABFarmGui=1,SABToggle=1,SABError=1}
local function n1(IW)local cI=IW while cI do if IV[cI.Name]then return false end if cI:IsA("ScreenGui")then local IY,IZ=pcall(function()return cI.Enabled end)
return(not IY)or IZ~=false end if cI:IsA("GuiObject")and not cI.Visible then return false end cI=cI.Parent end
return false end local function jI(jJ)local eY=""pcall(function()if jJ:IsA("TextButton")then eY=jJ.Text end end)
if not eY:find("%a")then for Vy,jK in ipairs(jJ:GetDescendants())do if(jK:IsA("TextLabel")or jK:IsA("TextButton"))and jK.Text:find("%a")then eY=jK.Text break end
end end if not eY:find("%a")then eY=jJ.Name end return(eY:lower():gsub("[^%a]",""))end local function I0()local gE,gF
local wv=O:FindFirstChildOfClass("PlayerGui")if not wv then return nil,nil end for Vz,gG in ipairs(wv:GetDescendants())do
if gG:IsA("GuiButton")and n1(gG)then local n2=jI(gG)if n2:sub(1,4)=="open"and not n2:find("shop",1,true)then gE=gE or gG end
if n2:sub(1,7)=="discard"then gF=gF or gG end end end if gE and gF then return gE,gF end if A.on then return gE,gF end
return nil,nil end local n3=(function()local I1,I2=pcall(function()return game:GetService("VirtualInputManager")end)return I1 and I2 or nil end)()
local function ww(ca,n4)local n5={}local function wx(I3)n5[#n5+1]=I3 end if j.tapWay then wx(j.tapWay)end for VA,wy in ipairs({"touch","conn","signal"})do
if wy~=j.tapWay then wx(wy)end end local function wz(I4,...)local I5,n6=pcall(getconnections,I4)if not(I5 and type(n6)=="table"and#n6>0)then return false end
local wA,I6,I7=false,{...},select("#",...)for VB,I8 in ipairs(n6)do if pcall(function()I8:Fire(table.unpack(I6,1,I7))end)then wA=true end
end return wA end local function wB()local wC=Vector3 .new(0,0,0)pcall(function()local wD,wE=ca.AbsolutePosition,ca.AbsoluteSize
wC=Vector3 .new(wD.X+wE.X/2,wD.Y+wE.Y/2,0)end)local n7={Position=wC,Delta=Vector3 .new(0,0,0),KeyCode=Enum.KeyCode.Unknown}
pcall(function()n7 .UserInputType=Enum.UserInputType.Touch end)pcall(function()n7 .UserInputState=Enum.UserInputState.End end)
return n7 end for VC,cb in ipairs(n5)do local gH=false if cb=="conn"and type(getconnections)=="function"then if wz(ca.MouseButton1Click)then
gH=true if aF(n4,1.5)then j.tapWay=cb return true,cb end end gH=wz(ca.Activated,wB(),1)elseif cb=="signal"and type(firesignal)=="function"then
if pcall(firesignal,ca.MouseButton1Click)then if aF(n4,1.5)then j.tapWay=cb return true,cb end end gH=pcall(firesignal,ca.Activated,wB(),1)
elseif cb=="touch"and n3 then gH=pcall(function()local wF,wG=ca.AbsolutePosition,ca.AbsoluteSize local wH=0 local wI=ca:FindFirstAncestorWhichIsA("ScreenGui")
local I9,I_=pcall(function()return wI and wI.IgnoreGuiInset end)if not(I9 and I_)then pcall(function()wH=game:GetService("GuiService"):GetGuiInset().Y end)
end local wJ,wK=wF.X+wG.X/2,wF.Y+wG.Y/2+wH n3:SendMouseButtonEvent(wJ,wK,0,true,game,1)task.wait(0.06)n3:SendMouseButtonEvent(wJ,wK,0,false,game,1)
end)end if gH and aF(n4,1.5)then j.tapWay=cb return true,cb end end return false end A.NOT={LimitedSquishyPlaceHolder=1,Lever=1,WaxStations=1,RolledSquishyPlaceHolder=1,SquishyStack=1}
local function n8(wL)local gI=wL.Parent while gI and gI~=j.plot do if A.NOT[gI.Name]then return false end gI=gI.Parent
end local n9=(wL.ActionText or""):lower()if n9:find("roll",1,true)or n9:find("place",1,true)or n9:find("sell",1,true)then return false end
return true end local function wM()if A.prompt and A.prompt.Parent and A.prompt.Enabled then return A.prompt end
if not j.plot then return nil end local wN=j.plot:FindFirstChild("CrateStand")local gJ if wN then for VD,jL in ipairs(wN:GetDescendants())do
if jL:IsA("ProximityPrompt")and jL.Enabled and n8(jL)then gJ=jL break end end end if not gJ then for VE,cJ in ipairs(j.plot:GetDescendants())do
if cJ:IsA("ProximityPrompt")and cJ.Enabled and n8(cJ)then local wO=cJ:FindFirstAncestorWhichIsA("Model")local Ja=((cJ.ActionText or"").." "..(cJ.ObjectText or"").." "..cJ.Name.." "..(wO and wO.Name or"")):lower()
if Ja:find("crate",1,true)then gJ=cJ break end end end end A.prompt=gJ return gJ end local function n_()if A.on then return true end
local gK=wM()if not gK then A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: cannot find where to open "..A.title.." - open it once by hand")
return false end local wP=gh(gK)if wP then dF(wP,gK)end A.ours=true gB(gK,function()return A.on end)if aF(function()return A.on end,3)then
A.summonFails=0 return true end A.ours=false A.summonFails=A.summonFails+1 A.lastFail=H()K("crate: pressed "..iX(gK).." but no window came up")
return false end do local function Jb(wQ)local eZ=wQ.Parent while eZ and eZ:IsA("GuiObject")do local wR,wS=false,false
for VF,gL in ipairs(eZ:GetDescendants())do if gL~=wQ and gL:IsA("GuiButton")and jI(gL):sub(1,7)=="discard"then wR=true end
if gL:IsA("TextLabel")then local oa=gL.Text:lower()if oa:find("crate",1,true)or oa:find("can contain",1,true)or oa:find("cost",1,true)then wS=true end
end if wR and wS then return eZ end end eZ=eZ.Parent end end function A.findWin()if A.win and A.win.Parent then return A.win end
local wT=O:FindFirstChildOfClass("PlayerGui")if not wT then return nil end for VG,jM in ipairs(wT:GetDescendants())do
if jM:IsA("GuiButton")and not jM:FindFirstAncestor("SABFarmGui")and jI(jM):sub(1,4)=="open"then local ob=Jb(jM)
if ob then A.win=ob return ob end end end end local function Jc(Jd)for VH,jN in ipairs(Jd:GetDescendants())do
if jN:IsA("GuiButton")then local wU,oc=jI(jN),jN.Name:lower()if wU=="x"or wU=="close"or oc=="x"or oc:find("close",1,true)or oc:find("exit",1,true)then return jN end
end end end A.onShow=function()A.win=nil A.findWin()end A.onGone=function(Je)task.wait(Je and 4 or 1.2)if A.on or A.waiting then return end
local jO=A.findWin()if not jO or not n1(jO)then return end local wV=Jc(jO)if wV and ww(wV,function()return not n1(jO)end)then return end
K("the crate window is still open - tap its X")end end local function e0(jP)if not n_()then return false end local wW=H()-(A.openedAt or 0)
if wW<0.6 then ar(0.6-wW)end local od=A.title local Jf,Jg=I0()local wX=jP and Jf or Jg if not wX then A.lastFail=H()
j.crateFails=j.crateFails+1 K(("crate: no %s button found in %s"):format(jP and"Open"or"Discard",od))return false
end local Jh=al()local Ji,VI=ww(wX,function()return(not A.on)or(al()~=nil and al()~=Jh)end)if not Ji then A.lastFail=H()
j.crateFails=j.crateFails+1 K("crate: could not press "..(jP and"Open"or"Discard").." (no working tap method)")
return false end j.crateFails=0 if jP then j.crates=j.crates+1 aF(function()return al()~=nil end,1.5)local wY=al()
K(("OPENED %s -> %s"):format(od,wY and ax(aa(wY))or"?"))else K("discarded "..od.." (nothing ticked in it)")end
return true end A.calls={}function A.saw(Jj,...)local Jk=select("#",...)A.calls[#A.calls+1]={t=H(),m=Jj,n=Jk,args={...},data=A.data,
crate=A.data and A.data.name,title=A.title,rar=A.data and A.data.rarity}if#A.calls>12 then table.remove(A.calls,1)end
end function A.slot(a_,cc)local cK=type(a_)if(cK=="string"or cK=="number")and type(cc.data)=="table"then for wZ,oe in pairs(cc.data)do
if oe==a_ and type(wZ)=="string"and(type(oe)=="string"or type(oe)=="number")then return{__slot="f:"..wZ}end end
end if cK=="string"then if cc.crate and a_==cc.crate then return{__slot="crate"}end if cc.title and a_==cc.title then return{__slot="title"}end
if cc.rar and a_==cc.rar then return{__slot="rarity"}end return a_ end if cK=="number"or cK=="boolean"or cK=="nil"then return a_ end
if cK=="table"then local w0={}for Jl,w1 in pairs(a_)do if type(w1)=="table"then return nil,"nested table"end local Jm,w2=A.slot(w1,cc)
if w2 then return nil,w2 end w0[Jl]=Jm end return w0 end local Jn,Jo=pcall(function()return a_:IsA("Instance")end)
if Jn and Jo then if a_==O then return{__slot="player"}end if j.plot and a_==j.plot then return{__slot="plot"}end
local jQ=j.plot and j.plot:FindFirstChild("CrateStand")if jQ and a_==jQ then return{__slot="stand"}end if jQ and a_.Parent==jQ then return{__slot="model"}end
end return nil,"a value it cannot rebuild ("..cK..")"end function A.resolve(jR)if type(jR)~="table"then return jR end
local bx=jR.__slot if bx and bx:sub(1,2)=="f:"then return A.data and A.data[bx:sub(3)]end if bx=="crate"then return A.data and A.data.name end
if bx=="title"then return(A.data and A.data.title)or A.title end if bx=="rarity"then return A.data and A.data.rarity end
if bx=="player"then return O end if bx=="plot"then return j.plot end if bx=="stand"or bx=="model"then local of=j.plot and j.plot:FindFirstChild("CrateStand")
if bx=="stand"or not of then return of end for VJ,w3 in ipairs(of:GetChildren())do if wt(w3 .Name)then return w3 end end
return nil end local w4={}for Jp,Jq in pairs(jR)do w4[Jp]=A.resolve(Jq)end return w4 end function A.classify(og)
if A.directOff then return end local jS={}for VK,oh in ipairs(A.calls)do if oh.t<=og+0.05 and og-oh.t<=6 then jS[#jS+1]=oh end
end if#jS==0 then return end if not aF(function()return(A.heldAt or 0)>=og-1 end,2.5)then return end local gM={}
for VL,gN in ipairs(jS)do local w5={}for w6=1,gN.n do local Jr,w7=A.slot(gN.args[w6],gN)if w7 then K("crate call has "..w7 .." - keeping the button method")
return end w5[w6]=Jr end gM[#gM+1]={m=gN.m,n=gN.n,args=w5}end local oi=A.learned A.learned={seq=gM,mode=oi and oi.mode or nil}
ay.dirty=true if not oi then K(("learned how to open crates directly (%d call%s)"):format(#gM,#gM==1 and""or"s"))end
end function A.replay()local w8=A.learned local w9=aq:FindFirstChild("Remotes")local oj=w9 and w9:FindFirstChild("CrateAction")
if not(w8 and oj)then return false end local w_=table.unpack or unpack A.replaying=true for VM,gO in ipairs(w8 .seq)do
local ol={}for xa=1,gO.n do ol[xa]=A.resolve(gO.args[xa])end task.spawn(function()pcall(function()if gO.m=="InvokeServer"then oj:InvokeServer(w_(ol,1,gO.n))
else oj:FireServer(w_(ol,1,gO.n))end end)end)task.wait(0.2)end A.replaying=false return true end function A.esc(Js)return(Js:gsub("[%%|;=,\n]",function(Jt)return("%%%02X"):format(Jt:byte())end))end
function A.enc(dI)local jT=type(dI)if jT=="string"then return"s"..A.esc(dI)end if jT=="number"then return"n"..tostring(dI)end
if jT=="boolean"then return dI and"b1"or"b0"end if jT=="nil"then return"z"end if dI.__slot then return"k"..dI.__slot end
local om={}for Ju,Jv in pairs(dI)do om[#om+1]=A.enc(Ju).."="..A.enc(Jv)end return"t"..table.concat(om,",")end
function A.dec(xb)local gP,gQ=xb:sub(1,1),xb:sub(2)local function Jw(Jx)return(Jx:gsub("%%(%x%x)",function(Jy)return string.char(tonumber(Jy,16))end))end
if gP=="s"then return Jw(gQ)end if gP=="n"then return tonumber(gQ)end if gP=="b"then return gQ=="1"end if gP=="k"then return{__slot=gQ}end
if gP=="t"then local xc={}for Jz in gQ:gmatch("[^,]+")do local xd,JA=Jz:match("^(.-)=(.*)$")if xd then local xe=A.dec(xd)
if xe~=nil then xc[xe]=A.dec(JA)end end end return xc end return nil end function A.goneOrNew(JB)return function()
if not A.waiting then return true end local xf=al()return xf~=nil and xf~=JB end end function A.near()local xg=aq:FindFirstChild("Remotes")
local oo=xg and xg:FindFirstChild("CrateAction")local jU=aH()local op=j.plot and j.plot:FindFirstChild("CrateStand")
local oq=op and op:FindFirstChild("Spot")if not(oo and jU and oq)then K(("crate: cannot open %s right now (%s)"):format(tostring(A.title),
not oo and"no CrateAction remote"or not jU and"no character (respawning?)"or"no crate stand"))return false,"no crate stand or remote"
end local ot=jU.HumanoidRootPart local jV=ot.CFrame local xh,ou=A.title,"no answer"local JC=al()local xi=op:FindFirstChild("Holder")
local function xj()if not xi then return A.waiting or A.on end for VN,JD in ipairs(xi:GetChildren())do if JD:IsA("Model")then return true end end
return false end for JE=1,3 do if not(A.waiting or A.on)or not xj()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end if(ot.Position-oq.Position).Magnitude>8 then dF(oq,A.prompt)end ar(0.12+0.15*JE)
local bO={}A.replaying=true task.spawn(function()bO.ok,bO.v=pcall(function()return oo:InvokeServer("open")end)
bO.done=true end)aF(function()return bO.done end,6)A.replaying=false local dJ=bO.v if bO.done and bO.ok and type(dJ)=="table"and dJ.ok then
j.crates,A.fails,A.nearFails=j.crates+1,0,0 A.waiting,A.on,A.quietUntil=false,false,H()+4 K(("OPENED %s -> %s (no window)"):format(xh,dJ.prize and ax(aa(tostring(dJ.prize)))or"?"))
aF(function()local xk=al()return xk~=nil and xk~=JC end,1.5)if(ot.Position-jV.Position).Magnitude>8 then pcall(function()a5(jU,jV.Position,jV.Position+jV.LookVector)end)end
return true,"opened"end ou=(bO.done and bO.ok and type(dJ)=="table")and tostring(dJ.reason or"refused, no reason given")
or(bO.done and("error: "..tostring(dJ))or"no answer in 6s")ar(0.3)if not xj()then A.waiting,A.on,A.quietUntil=false,false,H()+4
return true,"already gone"end end A.nearFails=(A.nearFails or 0)+1 K(("crate: the server would not open %s next to the stand (%s)"):format(xh,ou))
return false,ou end A.GIVEUP=600 function A.drop()local xl=aq:FindFirstChild("Remotes")local xm=xl and xl:FindFirstChild("CrateAction")
local xn=j.plot and j.plot:FindFirstChild("CrateStand")local ov=xn and xn:FindFirstChild("Spot")local xo=aH()
if ov and xo and(xo.HumanoidRootPart.Position-ov.Position).Magnitude>8 then dF(ov,A.prompt)ar(0.3)end local ow,cd=false,nil
if xm then ow,cd=pcall(function()return xm:InvokeServer("discard")end)end K(("DISCARDED %s after %d min of failed opens (%s)"):format(tostring(A.title),math.floor(A.GIVEUP/60),(ow and type(cd)=="table"and cd.ok)and"done"or("answer: "..tostring(type(cd)=="table"and(cd.reason or cd.ok)or cd))))
A.waiting,A.on,A.quietUntil=false,false,H()+4 A.summonFails,A.nearFails,A.lastFail,A.at,A.prompt=0,0,0,nil,nil
if not(ow and type(cd)=="table"and cd.ok)then e0(false)end end function A.smart()local ox=A.title if(A.nearFails or 0)<3 then
local JF=A.near()if JF then return true end if A.nearFails>=3 then K("opening next to the stand failed 3 times - trying the older ways")end
end local dK=A.learned if dK then local oy=al()if A.on then A.replay()if aF(A.goneOrNew(oy),3.5)then j.crates=j.crates+1
K("OPENED "..ox.." (direct)")return true end else if dK.mode~="window"then A.replay()if aF(A.goneOrNew(oy),3.5)then
j.crates,A.fails=j.crates+1,0 if dK.mode~="direct"then dK.mode,ay.dirty="direct",true K("crates now open directly - the window never comes up")
end K("OPENED "..ox.." (direct, no window)")return true end end if n_()then A.replay()if aF(A.goneOrNew(oy),3.5)then
j.crates,A.fails=j.crates+1,0 if dK.mode~="window"then dK.mode,ay.dirty="window",true K("crates need their window up first - it shows briefly")
end K("OPENED "..ox.." (direct, window up)")return true end end end A.fails=(A.fails or 0)+1 A.lastBad,A.learned,ay.dirty=dK,nil,true
if A.fails>=3 then A.directOff=true K("direct crate opening failed 3 times - using the button for now")else K("the learned crate call did not work - back to pressing Open")
end end return e0(true)end function M.snap()return{rules=O:GetAttribute("AutoRollRules"),stop=O:GetAttribute("AutoRollStop"),
on=O:GetAttribute("AutoRollOn"),main=O:GetAttribute("AutoRoll")}end M.cache={}function M.watchCache()M.cache=M.snap()
for JG,xp in pairs({rules="AutoRollRules",stop="AutoRollStop",on="AutoRollOn",main="AutoRoll"})do aA(O:GetAttributeChangedSignal(xp):Connect(function()M.cache[JG]=O:GetAttribute(xp)end))
end end function M.isOn()return O:GetAttribute("AutoRollOn")==true end function M.saw(JH,...)local jW=M.cache
local JI={m=JH,n=select("#",...),args={...},before={rules=jW.rules,stop=jW.stop,on=jW.on,main=jW.main}}task.delay(1.5,function()
if j.alive then pcall(M.learnOne,JI)end end)end function M.learnOne(gR)local aX,gS=M.snap(),gR.before local jX=(aX.rules~=gS.rules)or(aX.stop~=gS.stop)
local xq=(aX.on~=gS.on)or(aX.main~=gS.main)if not jX and not xq then return end local xr={}for xs=1,gR.n do local bh=gR.args[xs]
local dL=type(bh)if dL=="string"and bh~=""and bh==aX.rules then bh={__slot="rules"}elseif dL=="string"and bh~=""and jX and bh==aX.stop and aX.stop~=gS.stop then bh={__slot="stop"}
elseif dL=="table"then local xt={}for JJ,e1 in pairs(bh)do if type(e1)=="table"or(type(e1)=="userdata")then M.msg="Auto Roll sends something I cannot repeat"return
end xt[JJ]=(type(e1)=="string"and e1~=""and e1==aX.rules)and{__slot="rules"}or e1 end bh=xt elseif dL~="string"and dL~="number"and dL~="boolean"and dL~="nil"then
if bh==O then bh={__slot="player"}else M.msg="Auto Roll sends something I cannot repeat"return end end xr[xs]=bh
end local e2={m=gR.m,n=gR.n,args=xr}if jX then local oz=false for JK=1,e2 .n do local gT=e2 .args[JK]if type(gT)=="table"and gT.__slot=="rules"then oz=true end
if type(gT)=="table"and not gT.__slot then for VO,xu in pairs(gT)do if type(xu)=="table"and xu.__slot=="rules"then oz=true end end
end end if oz then M.rec.rules={e2}else table.insert(M.rec.rules,e2)if#M.rec.rules>60 then table.remove(M.rec.rules,1)end
end end if xq then if aX.on==true then M.rec.on=e2 else M.rec.off=e2 end y.AutoRoll=(aX.on==true)end if aX.rules and aX.rules~=""then y.ARrules,y.ARstop=aX.rules,aX.stop or""end
ay.dirty=true M.msg=""K(("learned an Auto Roll %s message"):format(jX and"choices"or(aX.on and"on"or"off")))end
function M.resolve(e3)if type(e3)~="table"then return e3 end if e3 .__slot=="rules"then return y.ARrules~=""and y.ARrules or O:GetAttribute("AutoRollRules")end
if e3 .__slot=="stop"then return y.ARstop~=""and y.ARstop or O:GetAttribute("AutoRollStop")end if e3 .__slot=="player"then return O end
local xv={}for JL,JM in pairs(e3)do xv[JL]=M.resolve(JM)end return xv end function M.replay(xw,JN)local xx=table.unpack or unpack
for VP,gU in ipairs(JN)do local oA={}for xy=1,gU.n do oA[xy]=M.resolve(gU.args[xy])end M.replaying=true pcall(function()
if gU.m=="InvokeServer"then task.spawn(function()pcall(function()xw:InvokeServer(xx(oA,1,gU.n))end)end)else xw:FireServer(xx(oA,1,gU.n))end
end)M.replaying=false task.wait(0.25)end end function M.apply(xz,JO)if M.busy or not j.alive then return end M.busy=true
pcall(function()local xA=aq:FindFirstChild("Remotes")local oB=xA and xA:FindFirstChild("AutoRollAction")if not oB then M.msg="this game has no AutoRollAction"return end
local cL=y.AutoRoll if cL and y.ARrules~=""and O:GetAttribute("AutoRollRules")~=y.ARrules then if#M.rec.rules==0 then
M.msg="pick your Auto Roll choices once in the game's menu so I can learn them"K(M.msg)else M.replay(oB,M.rec.rules)
if aF(function()return O:GetAttribute("AutoRollRules")==y.ARrules end,4)then K("Auto Roll choices put back")else
M.msg="Auto Roll choices did not come out the same - set them in the game, then SAVE"K(M.msg)end end end if cL==M.isOn()or(not cL and not JO)then return end
local jY=cL and M.rec.on or M.rec.off if not jY then local gV=cL and M.rec.off or M.rec.on local xC=gV~=nil for JP=1,gV and gV.n or 0 do
if type(gV.args[JP])=="boolean"then xC=false end end if xC then jY=gV end end if not jY then M.msg=("switch Auto Roll %s once in the game's menu so I can learn it"):format(cL and"on"or"off")
K(M.msg)return end M.replay(oB,{jY})if aF(function()return M.isOn()==cL end,4)then M.msg=""K(("Auto Roll switched %s%s"):format(cL and"ON"or"OFF",xz and(" ("..xz..")")or""))
else M.msg="Auto Roll did not switch - do it once in the game so I can relearn it"K(M.msg)end end)M.busy=false
end D.HS=game:GetService("HttpService")D.uid=(function()local JQ,JR=pcall(function()return O.UserId end)return JQ and JR or 0 end)()
D.buyMsg,D.wishMsg,D.wishN="","",0 function D.info()if D.I then return D.I end local JS,oC=pcall(function()return require(aq:WaitForChild("Modules",5):WaitForChild("PetInfo",5))end)
if JS and type(oC)=="table"and type(oC.Pets)=="table"then D.I=oC end return D.I end function D.order()if D.list then return D.list end
local cM=D.info()if not cM then return{}end local dM={}if type(cM.Order)=="table"and#cM.Order>0 then for VQ,xD in ipairs(cM.Order)do if cM.Pets[xD]then dM[#dM+1]=xD end end
else for JT in pairs(cM.Pets)do dM[#dM+1]=JT end table.sort(dM,function(JU,JV)return(cM.Pets[JU].price or 0)<(cM.Pets[JV].price or 0)end)
end D.list=dM return dM end function D.nice(xE,oD)local xF=D.info()local xG=xF and xF.Pets[xE]return((oD and oD~="")and(oD.." ")or"")..(xG and xG.displayName or tostring(xE))
end function D.data()local jZ=O:GetAttribute("PetsData")if type(jZ)~="string"then return nil end if jZ==D.rawD then return D.lastD end
local JW,gW=pcall(function()return D.HS:JSONDecode(jZ)end)gW=(JW and type(gW)=="table")and gW or nil D.rawD,D.lastD=jZ,gW
return gW end function D.pen()return aq:FindFirstChild("PetMeadowSpawns")end function D.srv()return aw:GetServerTimeNow()end
function D.money()local oE=O:FindFirstChild("MoneyValue")if oE and type(oE.Value)=="number"then return oE.Value end
return bw()or 0 end function D.wishes()local xH=D.pen()local xI=xH and xH:GetAttribute("Wishes")local oF,xJ={},D.srv()
if type(xI)~="string"then return oF end local JX,xK=pcall(function()return D.HS:JSONDecode(xI)end)if JX and type(xK)=="table"then
for JY,oG in pairs(xK)do if type(oG)=="number"and oG>xJ then oF[JY]=oG-xJ end end end return oF end function D.call(...)
local xL=aq:FindFirstChild("Remotes")local xM=xL and xL:FindFirstChild("PetRequest")if not xM then return nil end
local xN=table.pack(...)local dN={}task.spawn(function()dN.ok,dN.v=pcall(function()return xM:InvokeServer(table.unpack(xN,1,xN.n))end)
dN.done=true end)local JZ=H()while not dN.done and H()-JZ<6 do task.wait(0.05)end if dN.done and dN.ok then return dN.v end
return nil end function D.want(J0)return y.Pets[J0]end function D.closeNaming(oH)local xP=pcall(function()local xO=O:FindFirstChild("PlayerScripts")
local J1=xO and xO:FindFirstChild("Naming",true)require(J1).close()end)ar(0.5)if oH.Visible then pcall(function()local xQ=oH:FindFirstChild("NameBox",true)if xQ then xQ:ReleaseFocus()end end)
oH.Visible=false xP=false end return xP end function D.skipNaming()D.namingUntil=H()+10 if D.namingOn then return end
D.namingOn=true task.spawn(function()while j.alive and H()<D.namingUntil do local xR=O:FindFirstChildOfClass("PlayerGui")
local xS=xR and xR:FindFirstChild("MainGui")local j0=xS and xS:FindFirstChild("PetNameGui")if j0 and j0 .Visible then
ar(0.4)if j0 .Visible then D.namingShut=(D.namingShut or 0)+1 pcall(D.closeNaming,j0)break end end ar(0.25)end
D.namingOn=false end)end function D.buyTick()if not y.PetBuy then D.buyMsg="auto adopt is off"return end local oI,xT,j1=D.info(),D.pen(),D.data()
if not(oI and xT and j1)then D.buyMsg="pet data not loaded yet"return end D.tryAt=D.tryAt or{}local gX,oJ=#(j1 .pets or{}),tonumber(j1 .maxOwned)or 60
local J2,xU,gY=D.srv(),{},nil for VR,by in ipairs(xT:GetChildren())do xU[by.Name]=true local dO,j2=by:GetAttribute("Pet"),by:GetAttribute("Variant")or""
local oK=dO and D.want(dO)if oK and oK.b and oI.Pets[dO]and(not oK.g or j2=="Big")and F.wantMore(dO,j2,j1)and not by:GetAttribute("A_"..D.uid)
and(tonumber(by:GetAttribute("ExpiresAt"))or 0)>J2+1 and H()>=(D.tryAt[by.Name]or 0)then local gZ,xV=D.nice(dO,j2),oI.Pets[dO].price or 0
if gX>=oJ then gY=("%s is in the pen, but you have %d/%d pets"):format(gZ,gX,oJ)D.tryAt[by.Name]=H()+15 elseif D.money()<xV then
gY=("%s is in the pen - need $%s"):format(gZ,aS(xV))D.tryAt[by.Name]=H()+5 else D.tryAt[by.Name]=H()+8 local cN=D.call("adopt",by.Name)
if type(cN)=="table"and cN.ok then gX=gX+1 D.buys=(D.buys or 0)+1 D.recent=D.recent or{}local J3=type(cN.pet)=="table"and cN.pet or{}
table.insert(D.recent,{id=tostring(J3 .id or("?"..H())),name=dO,variant=j2,at=H()})if#D.recent>30 then table.remove(D.recent,1)end
K("ADOPTED "..gZ)D.skipNaming()gY="adopted "..gZ else local xW=type(cN)=="table"and tostring(cN.reason or"no reason given")or"no answer"
K(("adopt %s failed: %s"):format(gZ,xW))gY="adopt failed: "..xW if type(cN)=="table"and cN.bagFull then D.tryAt[by.Name]=H()+60 end
end end end end for xX in pairs(D.tryAt)do if not xU[xX]then D.tryAt[xX]=nil end end D.buyMsg=gY or("watching the pen (%d/%d pets)"):format(gX,oJ)
end function D.stacks()local xY=D.pen()local J4=xY and xY:GetAttribute("WishStacks")local J5,xZ=pcall(function()return D.HS:JSONDecode(J4)end)
return(J5 and type(xZ)=="table")and xZ or{}end function D.stackTick(J6,J7)local j3=D.info()local x0=(type(j3 .Wish)=="table"and tonumber(j3 .Wish.maxStacks))or 1
if x0<=1 then return end local J8=D.stacks()D.stackTry=D.stackTry or{}for VS,bz in ipairs(D.order())do local x1=D.want(bz)
local j4=tonumber(J8[bz])or 1 if x1 and x1 .w and J6[bz]and j4<x0 and F.wantMore(bz,"",J7)and H()>=(D.stackTry[bz]or 0)then
local J9,j5=pcall(j3 .wishPrice,bz,j4+1)j5=J9 and tonumber(j5)or((j3 .Pets[bz].price or 0)*2*3^j4)D.stackTry[bz]=H()+5
if j5<=D.money()*0.01 then local x2=D.call("wish",bz)if type(x2)=="table"and x2 .ok then D.wishN=D.wishN+1 K(("WISH x%d on %s ($%s)"):format(j4+1,D.nice(bz),aS(j5)))
else D.stackTry[bz]=H()+60 end return end end end end function D.wishTick()if not y.PetWish then D.wishMsg="auto wish is off"return end
local j6=D.info()if not(j6 and D.pen())then D.wishMsg="pet data not loaded yet"return end D.wishTry,D.wishWhy=D.wishTry or{},D.wishWhy or{}
local cO,oL,cP=D.wishes(),0,nil local J_=(type(j6 .Wish)=="table"and j6 .Wish.cashShare)or 2 local x3=D.data()
for VT,a6 in ipairs(D.order())do local x4=D.want(a6)if x4 and x4 .w and F.wantMore(a6,"",x3)then oL=oL+1 if not cO[a6]and H()>=(D.wishTry[a6]or 0)then
local oM=tonumber(O:GetAttribute("PetWishCredits"))or 0 local oN=math.floor((j6 .Pets[a6].price or 0)*J_)if oM<=0 and D.money()<oN then
D.wishTry[a6]=H()+10 cP=("need $%s to wish for %s"):format(aS(oN),D.nice(a6))D.wishWhy[a6]=cP else D.wishTry[a6]=H()+3
local Ka=oM>0 and"wishCredit"or"wish"local j7=D.call(Ka,a6)if type(j7)=="table"and j7 .ok then D.wishN,D.wishWhy[a6]=D.wishN+1,nil
K(("WISHED for %s (%s)"):format(D.nice(a6),oM>0 and"free wish"or("$"..aS(oN))))else local oO=type(j7)=="table"and tostring(j7 .reason or"no reason given")or"no answer"
if oO:lower():find("already",1,true)then D.wishTry[a6]=H()+2 else K(("wish %s failed: %s"):format(D.nice(a6),oO))cP="wish failed: "..oO end
end end end end end pcall(D.stackTick,cO,x3)if not cP then for VU,j8 in ipairs(D.order())do local x5=D.want(j8)
if x5 and x5 .w and not cO[j8]and D.wishWhy[j8]then cP=D.wishWhy[j8]break end end end if not cP then local e4={}
for VV,g0 in ipairs(D.order())do local x6=D.want(g0)local x7=tonumber(D.stacks()[g0])or 1 if x6 and x6 .w and cO[g0]then e4[#e4+1]=("%s%s %dm"):format(D.nice(g0),x7>1 and(" x"..x7)or"",math.ceil(cO[g0]/60))end
end local j9 for VW,j_ in ipairs(D.order())do local x8=D.want(j_)if x8 and x8 .w and cO[j_]and(not j9 or cO[j_]<j9)then j9=cO[j_]end
end cP=oL==0 and"no pet has WISH ticked"or(#e4==0 and"running: none yet")or(#e4<=3 and("running: "..table.concat(e4,", ")))
or("%d running, the next one ends in %dm"):format(#e4,math.ceil((j9 or 0)/60))end D.wishMsg=cP end J.switches,J.glazed,J.finished=0,0,0
J.done,J.doneN,J.later={},0,{}function J.teams()local oP=D.data()return(oP and oP.teams)or{},oP end function J.current(e5,x9)
e5=e5 or D.data()if not e5 then return""end local oQ local x_={}for VX,Kb in ipairs(e5 .equipped or{})do x_[tostring(Kb)]=true end
for VY,ka in ipairs(e5 .teams or{})do local ya=ka.pets or{}local oR=#ya==#(e5 .equipped or{})if oR then for VZ,Kc in ipairs(ya)do if not x_[tostring(Kc)]then oR=false break end end end
if oR then if x9==nil or ka.name==x9 then return ka.name end oQ=oQ or ka.name end end return oQ or""end function J.equip(kb)
local Kd,Ke=J.teams()local oS for Kf,Kg in ipairs(Kd)do if Kg.name==kb then oS=Kf break end end if not oS then J.msg="no saved team called "..tostring(kb)return false end
if J.current(Ke,kb)==kb then return true end for V0=1,4 do local yb=D.call("teamEquip",oS)if type(yb)=="table"and yb.ok then
J.switches=J.switches+1 return true end task.wait(0.4)end return false end function J.left(Kh)local yc=Kh:FindFirstChild("SquishyPlaceHolder")
local yd=yc and yc:FindFirstChild("TimerGui")local ye=yd and yd:FindFirstChildWhichIsA("TextLabel",true)local oT=ye and ye.Text
if type(oT)~="string"or oT:find("-",1,true)then return nil end local oU,yf,yg=oT:match("^%s*(%d+):(%d+):?(%d*)%s*$")
if not oU then return nil end local yh=yg~=""and(tonumber(oU)*3600+tonumber(yf)*60+tonumber(yg))or(tonumber(oU)*60+tonumber(yf))
return yh>0 and yh or nil end function J.waxes()local g1={}local yi=j.plot and j.plot:FindFirstChild("WaxStations")
if not yi then return g1 end local yj=D.srv()for V1,bP in ipairs(yi:GetChildren())do local oV=tonumber(bP:GetAttribute("PourEnd"))
local yk=bP:GetAttribute("PourOwner")if bP:GetAttribute("HasSquishy")and bP:GetAttribute("PourId")and(yk==nil or yk==D.uid)then
local oW=J.left(bP)local yl=oW and(yj+oW)or((oV and oV>yj)and oV or nil)if yl then local ym,yn=bP:FindFirstChild("SquishyPlaceHolder"),"?"
if ym then for V2,yo in ipairs(ym:GetChildren())do if yo:IsA("Model")then yn=yo.Name break end end end local Ki=tostring(bP:GetAttribute("Helpers")or"")
local oX=0 for V3 in Ki:gmatch("%d+")do oX=oX+1 end g1[#g1+1]={st=bP,ends=yl,sure=oW~=nil,id=bP:GetAttribute("PourId"),name=yn,helps=oX,
long=bP:GetAttribute("PourLong")==true}end end end table.sort(g1,function(Kj,Kk)return Kj.ends<Kk.ends end)return g1
end function J.glazeCount()local yp=aq:FindFirstChild("Remotes")local yq=yp and yp:FindFirstChild("EditStack")
if not yq then return nil end local Kl,g2=pcall(function()return yq:InvokeServer("State",nil)end)if not(Kl and type(g2)=="table"and type(g2 .state)=="table")then return nil end
local oY,oZ=0,{}for V4,kc in ipairs(g2 .state.entries or{})do if kc.glaze and kc.glaze~=""then oY=oY+1 oZ[kc.glaze]=(oZ[kc.glaze]or 0)+1 end
end return oY,oZ,#(g2 .state.entries or{}),g2 .state.capacity end function J.finishedOne(kd,g3)J.finished=J.finished+1
task.wait(6)local g4,Km,yr,Kn=J.glazeCount()if g3 and J.gSeen and J.gSeen>g3 then g3=J.gSeen end if g4 then J.gSeen=g4 end
if g4 and g3 and g4>g3 then J.glazed=J.glazed+1 local o0={}for Ko,Kp in pairs(Km)do o0[#o0+1]=Ko.." "..Kp end
K(("GLAZED! %s on station %s finished glazed (%s glazed now: %s)"):format(ax(aa(kd.name)),kd.st.Name,g4,table.concat(o0,", ")))
else K(("wax done on station %s: %s, no glaze%s"):format(kd.st.Name,ax(aa(kd.name)),yr and(" (stack "..yr.."/"..tostring(Kn)..")")or""))
end end function J.tail()return tonumber(aB.SAB_GLAZETAIL)or 7 end function J.placeTeam()if aB.SAB_GLAZEPLACE==true and y.TeamGlaze~=""then return y.TeamGlaze end
return y.TeamWax end function J.lead()local ys=aB.SAB_GLAZELEAD if ys==false then return y.GlazeLead end return math.min(y.GlazeLead,tonumber(ys)or 4)
end function J.tick()J.list=J.waxes()if J.editing and H()-(J.editingSince or H())>120 then J.editing=false end
if J.editing then J.msg="rebuilding teams..."return end if not y.Teams then J.want,J.msg="","auto teams is off"return end
local dP=D.srv()local ba=J.glazeFor if ba then local g5=ba.st local yt=g5 .Parent and g5:GetAttribute("HasSquishy")and g5:GetAttribute("PourId")==ba.id
local yu=yt and J.left(g5)if yu then ba.ends=dP+yu end if not yt then J.glazeFor,J.afterUntil=nil,H()+J.tail()
if not J.done[ba.id or"?"]then J.done[ba.id or"?"],J.doneN=true,J.doneN+1 if J.doneN>400 then J.done,J.doneN={[ba.id or"?"]=true},1 end
local Kq=ba.before task.spawn(function()pcall(J.finishedOne,ba,Kq)end)end elseif ba.ends-dP>J.lead()*3+60 or dP>ba.ends+90 then
J.glazeFor,J.afterUntil=nil,H()+1.5 J.later[ba.id or"?"]=H()+120 K(("station %s is not finishing yet (%s left) - glaze team off again"):format(g5 .Name,J.clock(ba.ends-dP)))
end end if y.TeamGlaze~=""and aB.SAB_GLAZEANY~=false then local g6={}for V5,yv in ipairs(J.list)do g6[yv.id or"?"]=yv.st end
for ke,kf in pairs(J.running or{})do if not g6[ke]and kf.Parent and kf:GetAttribute("PourId")==ke then g6[ke]=kf
elseif not g6[ke]and kf.Parent then J.afterUntil=math.max(J.afterUntil or 0,H()+J.tail())end end J.running=g6
end if y.TeamGlaze~=""and not J.glazeFor then local Kr=J.speedRatio(y.TeamGlaze)for V6,dQ in ipairs(J.list)do
if dQ.sure and(dQ.ends-dP)*Kr[dQ.long and 2 or 1]<=J.lead()and H()>=(J.later[dQ.id or"?"]or 0)and not J.done[dQ.id or"?"]then
J.glazeFor=dQ task.spawn(function()dQ.before=J.glazeCount()end)break end end end local aY,g7="",""local e6=y.SnapGlaze~=false and E.snapAt and(E.snapAt-dP)
if e6 and e6<-8 then E.snapAt,e6=nil,nil end if y.TeamGlaze~=""and e6 and e6<=20 then aY,g7=y.TeamGlaze,(" - the admin snap finishes every wax in %ds"):format(math.max(0,math.floor(e6)))
elseif y.TeamGlaze~=""and(J.glazeFor or H()<(J.afterUntil or 0))then aY,g7=y.TeamGlaze,J.glazeFor and(" - station "..J.glazeFor.st.Name.." finishes soon")or""
elseif J.placeTeam()~=""and(J.placing or J.aboutToPlace())then aY,g7=J.placeTeam()," - placing a butter"elseif y.TeamFull~=""and J.allBusy()then
aY,g7=y.TeamFull," - every station is busy"else aY=y.TeamNormal end J.want=aY local g8=J.current(nil,aY~=""and aY or nil)
J.cur=g8 if aY~=""and g8~=aY and H()>=(J.nextTry or 0)then J.nextTry=H()+1.1 if J.equip(aY)then K("team: "..aY..g7)
else J.nextTry=H()+3 end end local o1=J.list[1]J.msg=("on: %s%s | next wax done %s"):format(g8~=""and g8 or"(not a saved team)",(aY~=""and aY~=g8)and(" -> "..aY)or"",
o1 and("in "..J.clock(o1 .ends-dP).." (st "..o1 .st.Name..")")or"- none running")end function J.clock(cQ)cQ=math.max(0,math.floor(cQ))
if cQ>=3600 then return("%d:%02d:%02d"):format(math.floor(cQ/3600),math.floor((cQ%3600)/60),cQ%60)end return("%d:%02d"):format(math.floor(cQ/60),cQ%60)
end function J.allBusy()local Ks,Kt=gi()return Kt>0 and Ks==0 end function J.aboutToPlace()if not j.running then return false end
local dR=al()if not dR and j.matchSince and aB.SAB_EARLYWAX~=false then local yw=b9()dR=yw and yw.name or nil
end if not(dR and a3(dR))then return false end if(y.NoWax and not E.isLimited(dR)and not(type(y.WaxOk)=="table"and y.WaxOk[aa(dR)]))or(E.isLimited(dR)and not E.limitedHere())then return false end
local Ku=gi()return Ku>0 end function J.mult(yx,Kv,yy)return{(1+yx)*(1+yy),(1+yx+Kv)*(1+yy)}end function J.speedNow()
local function o2(Kw)return tonumber(O:GetAttribute(Kw))or 0 end return J.mult(o2("PetWaxSpeed"),o2("PetLongWax"),o2("PetSocialWax"))
end function J.speedOf(Kx)local Ky,yz=J.teams()if not yz then return nil end for V7,yA in ipairs(Ky)do if yA.name==Kx then
local o3={}for V8,Kz in ipairs(yA.pets or{})do for V9,yB in ipairs(yz.pets or{})do if tostring(yB.id)==tostring(Kz)then o3[#o3+1]=yB break end end
end local yC=F.caps()local yD,KA=F.stats(o3)return J.mult(math.min(yD.waxSpeed or 0,yC.waxSpeed or 0.25),math.min(yD.longWax or 0,yC.longWax or 0.3),KA.socialWax or 0)
end end return nil end function J.speedRatio(KB)local yE,o4=J.speedNow(),J.speedOf(KB)if not o4 then return{1,1}end
return{yE[1]/o4[1],yE[2]/o4[2]}end function J.glazeSoon()return y.Teams and y.TeamGlaze~=""and(J.glazeFor~=nil or H()<(J.afterUntil or 0))
end F.CAPS={income=0.5,price=0.25,waxSpeed=0.25,offline=1,luck=3,waxStirPerMinute=30,cratePulls=4,glaze=0.25,glazeUp=0.5,headStart=0.4,cashGiftPerMinute=9,newFind=2,longWax=0.3}
F.ROUND={luck=true,luckyPull=true,crate=true,waxStir=true,socialLuck=true,cashGift=true}F.buildMsg,F.fuseMsg,F.fused,F.builds="","",0,0
function F.needFor(KC)local o5=D.info()if o5 and type(o5 .fuseNeed)=="function"then local KD,o6=pcall(o5 .fuseNeed,O,KC or"")
if KD and tonumber(o6)and tonumber(o6)>=2 then return tonumber(o6)end end if O:GetAttribute("FusePass")==true or O:GetAttribute("FusePass4")==true then return 3 end
if O:GetAttribute("FusePass5")==true then return 5 end return 7 end function F.need()return F.needFor("")end function F.unit(yF)
if yF=="Huge"then return F.needFor("")*F.needFor("Big")end if yF=="Big"then return F.needFor("")end return 1 end
function F.nextOf(yG)return(yG==""and"Big")or(yG=="Big"and"Huge")or nil end F.HCAPS={income=0.6,price=0.3,waxSpeed=0.3,offline=1.25,luck=4,waxStirPerMinute=36,cratePulls=3,glaze=0.3,
glazeUp=0.6,headStart=0.5,cashGiftPerMinute=11,newFind=2.5,longWax=0.4,rollSpeed=0.5}F.CAPKEY={luckyPull="luck",waxStir="waxStirPerMinute",cashGift="cashGiftPerMinute",crate="cratePulls"}
function F.hcaps()local o7=D.info()return(o7 and type(o7 .HugeCaps)=="table")and o7 .HugeCaps or F.HCAPS end function F.cosmic()local o8=D.info()return(o8 and type(o8 .CosmicCaps)=="table")and o8 .CosmicCaps or{StarWhale=0.1}end
function F.slots()local yH=D.data()return tonumber(yH and yH.slots)or(3+(tonumber(O:GetAttribute("PetEquipBought"))or 0))
end function F.caps()local o9=D.info()return(o9 and type(o9 .Caps)=="table")and o9 .Caps or F.CAPS end function F.value(yI,dS)
local kg=D.info()local dT=kg and kg.Pets[yI]if not(dT and type(dT.boost)=="table")then return nil end local dU
if type(kg.boostValue)=="function"then local KE,KF=pcall(kg.boostValue,yI,(dS~=""and dS)or nil)dU=KE and tonumber(KF)or nil
end if not dU then local g9=dT.boost.value or 0 dU=g9 if dS=="Big"or dS=="Huge"then local yJ=g9*(dS=="Huge"and 1.75 or 1.5)
dU=F.ROUND[dT.boost.kind]and math.max(g9+(dS=="Huge"and 2 or 1),math.floor(yJ+0.5))or yJ if dS=="Huge"and F.ROUND[dT.boost.kind]then dU=math.max(dU,math.max(g9+1,math.floor(g9*1.5+0.5))+1)end
end end return dT.boost.kind,dU,dT.boost.every end function F.stats(KG)local dV,o_,yK,g_={},{},{},{}local KH=F.cosmic()
for V_,e7 in ipairs(KG)do local aL,ha,yL=F.value(e7 .name,e7 .variant or"")if aL then if e7 .variant=="Huge"then yK[F.CAPKEY[aL]or aL]=true end
if aL:sub(1,6)=="social"then o_[aL]=math.max(o_[aL]or 0,ha)elseif aL=="waxStir"or aL=="cashGift"then dV[aL]=(dV[aL]or 0)+ha*60/(yL or 60)
elseif aL=="luckyPull"then dV.luckyPull=(dV.luckyPull or 0)+ha/(yL or 10)else dV[aL]=(dV[aL]or 0)+ha if KH[e7 .name]then g_[aL]=g_[aL]or{}g_[aL][e7 .name]=(g_[aL][e7 .name]or 0)+ha end
end end end return dV,o_,yK,g_ end function F.glazeGain(KI,kh)local hb,pa,Wa={0.003,0.0005,0.0002},{1.5,2,2.5},nil
local KJ=hb[1]+hb[2]+hb[3]local KK=tonumber(O:GetAttribute("GuildUpGlaze"))or 0 local e8={}for ki=1,3 do e8[ki]=hb[ki]+KI*hb[ki]/KJ+(ki==1 and KK or 0)end
local pb={e8[1]*(1-kh),e8[2]*(1-kh)+e8[1]*kh,e8[3]+e8[2]*kh}return pb[1]*(pa[1]-1)+pb[2]*(pa[2]-1)+pb[3]*(pa[3]-1)
end function F.score(kj,KL)local KM,KN,KO=F.caps(),F.hcaps(),F.cosmic()local kk,kl,KP,yM=F.stats(KL)local function pc(pd)return(KP[pd]and KN[pd])or KM[pd]or math.huge end
local function ce(km)local pe,pf=kk[km]or 0,pc(km)local pg=math.min(pe,pf)if yM[km]and pe>pf then local ph=0 for KQ,KR in pairs(yM[km])do ph=ph+math.min(KR,KO[KQ]or 0)end
pg=pg+math.min(pe-pf,ph)end return pg end local KS=(1+ce("income"))*(1+(kl.socialIncome or 0))*(1+math.min(kk.cashGift or 0,pc("cashGiftPerMinute"))/60)
local KT=1+ce("luck")+(kk.luckyPull or 0)+(kl.socialLuck or 0)local yN=KT*(1+ce("newFind"))*(1+ce("rollSpeed"))
local hc=math.log(KS)local KU=math.max(tonumber(O:GetAttribute("WaxStations"))or 18,1)local pj=(1+ce("waxSpeed")+ce("longWax"))*(1+(kl.socialWax or 0))
+math.min(kk.waxStir or 0,pc("waxStirPerMinute"))/60/KU local KV=1-(1-ce("headStart"))*(1-(kl.socialHeadStart or 0))
if kj=="farm"then return hc+0.7*math.log(yN)+(tonumber(y.FarmSpeed)or 0.1)*math.log(pj)end if kj=="full"then return hc+0.4*math.log(pj)+0.02*math.log(yN)end
if kj=="glaze"then return F.glazeGain(ce("glaze"),ce("glazeUp"))+0.001*hc end if kj=="wax"then return-math.log(1-0.5*KV)+0.001*hc+0.001*math.log(pj)end
return hc end function F.kinds(KW)local yO,pk={},{}for Wb,hd in ipairs(KW)do local yP=hd.name.."|"..(hd.variant or"")
local cR=yO[yP]if not cR then cR={name=hd.name,variant=hd.variant or"",n=0,ids={}}yO[yP]=cR pk[#pk+1]=cR end cR.n=cR.n+1
cR.ids[#cR.ids+1]=hd.id end return pk end F.SIZE={[""]=0,Big=1,Huge=2}function F.sizeSum(KX)local pl=0 for Wc,KY in ipairs(KX)do pl=pl+(F.SIZE[KY.variant or""]or 0)end return pl end
function F.bestKinds(yQ,cf,KZ,yR,pm)local aZ,cS={},{}local K0=not pm and y.HugeFirst~=false local function pn(K1)
local yS,he={},{}for K2,po in ipairs(K1)do yS[K2]=cf[po]he[po]=(he[po]or 0)+1 end local dW=F.score(yQ,yS)if yR then for K3,K4 in pairs(he)do dW=dW+1e-7*math.min(K4,yR[K3]or 0)end end
if K0 then for K5,K6 in pairs(he)do dW=dW+3e-7*K6*(F.SIZE[cf[K5].variant]or 0)end end if pm then for K7,K8 in pairs(he)do dW=dW-1e-8*K8*pm[cf[K7].variant]end end
return dW end for Wd=1,KZ do local hf,pp for kn=1,#cf do if(cS[kn]or 0)<cf[kn].n then aZ[#aZ+1]=kn local yT=pn(aZ)
aZ[#aZ]=nil if not pp or yT>pp+1e-12 then hf,pp=kn,yT end end end if not hf then break end cS[hf]=(cS[hf]or 0)+1
aZ[#aZ+1]=hf if#cf>40 then task.wait()end end for We=1,6 do task.wait()local yU,yV=false,pn(aZ)for pq=1,#aZ do
for e9=1,#cf do local ko=aZ[pq]if e9~=ko and(cS[e9]or 0)<cf[e9].n then aZ[pq]=e9 local yW=pn(aZ)if yW>yV+1e-9 then cS[ko],cS[e9],yV,yU=cS[ko]-1,(cS[e9]or 0)+1,yW,true
else aZ[pq]=ko end end end end if not yU then break end end local yX={}for K9,K_ in ipairs(aZ)do yX[K9]=cf[K_]end
return aZ,F.score(yQ,yX)end function F.best(La,Lb,Lc,kp)kp=kp or{}local ps=F.kinds(Lb)local pt={}for yY,Ld in ipairs(ps)do for Wf,Le in ipairs(Ld.ids)do if kp[tostring(Le)]then pt[yY]=(pt[yY]or 0)+1 end end end
local Lf,Lg=F.bestKinds(La,ps,Lc,pt)local pu,pv={},{}for Wg,Lh in ipairs(Lf)do local yZ,hg=ps[Lh],nil for Wh,pw in ipairs(yZ.ids)do if kp[tostring(pw)]and not pu[pw]then hg=pw break end end
if not hg then for Wi,y0 in ipairs(yZ.ids)do if not pu[y0]then hg=y0 break end end end pu[hg]=true pv[#pv+1]=tostring(hg)
end return pv,Lg end function F.dream()local y1=D.info()if not(y1 and type(y1 .Pets)=="table")then return nil end
local px=F.slots()local y2=F.needFor("").."|"..F.needFor("Big").."|"..px.."|"..y.TeamNormal..y.TeamFull..y.TeamGlaze..y.TeamWax..tostring(y.DreamAllHuge).."|"..tostring(y.FarmSpeed)
if F.dreamSig==y2 and F.dreamT then return F.dreamT end if F.dreaming then return F.dreamT end F.dreaming=true
local Ln=pcall(function()local kq={}for Wj,Li in ipairs(D.order())do for Wk,Lj in ipairs(y.DreamAllHuge~=false and{"Huge"}or{"","Big","Huge"})do kq[#kq+1]={name=Li,variant=Lj,n=px,ids={}}end
end local hh,py={},{}for Wl,kr in ipairs(F.ROLES)do if y[kr[1]]~=""then local Lk,Ll=F.bestKinds(kr[2],kq,px,nil,{[""]=1,Big=F.unit("Big"),Huge=F.unit("Huge")})
local pz,kt={},{}for Wm,y3 in ipairs(Lk)do pz[y3]=(pz[y3]or 0)+1 end for Lm,pA in pairs(pz)do local cT=kq[Lm]
hh[cT.name]=hh[cT.name]or{[""]=0,Big=0,Huge=0}hh[cT.name][cT.variant]=math.max(hh[cT.name][cT.variant],pA)kt[#kt+1]=(pA>1 and(pA.."x ")or"")..D.nice(cT.name,cT.variant)
end table.sort(kt)py[#py+1]={role=kr[2],team=y[kr[1]],names=kt,score=Ll}end end F.dreamT,F.dreamTeams,F.dreamSig=hh,py,y2
end)F.dreaming=false if not Ln then F.dreamSig=nil end return F.dreamT end function F.owned(ku)local y4,pB={},{}
for Wn,Lo in ipairs(ku and ku.arriving or{})do y4[tostring(Lo)]=true end for Wo,cU in ipairs(ku and ku.pets or{})do
if not y4[tostring(cU.id)]then pB[#pB+1]={id=tostring(cU.id),name=cU.name,variant=cU.variant or"",named=cU.named or cU.locked or(cU.nickname and cU.nickname~="")}
end end return pB end function F.have(y5,Lp,Lq)local bQ={[""]=0,Big=0,Huge=0}local y6={}for Wp,hi in ipairs(F.owned(Lp))do
y6[hi.id]=true if hi.name==y5 and bQ[hi.variant]then bQ[hi.variant]=bQ[hi.variant]+1 end end if Lq then for Wq,e_ in ipairs(D.recent or{})do
if e_.name==y5 and not y6[e_.id]and H()-e_.at<20 and bQ[e_.variant or""]then bQ[e_.variant or""]=bQ[e_.variant or""]+1 end
end end return bQ,bQ[""]+bQ.Big*F.unit("Big")+bQ.Huge*F.unit("Huge")end function F.goal(y7)local y8=y.Pets[y7]
if y8 and tonumber(y8 .f)==-1 then return nil,0 end local y9=F.dream()local hj=y9 and y9[y7]if not hj then return nil,0 end
return hj,hj[""]+hj.Big*F.unit("Big")+hj.Huge*F.unit("Huge")end function F.wantMore(pC,Wr,y_)if not y_ then return true end
local pD=y.Pets[pC]if pD and(tonumber(pD.f)==-1 or pD.s)then return true end local Lr,Ls=F.goal(pC)if not Lr then return true end
local Ws,Lt=F.have(pC,y_,true)return Lt<Ls+F.need()end function F.status(hl,za)if not za then return nil end local zb=y.Pets[hl]
if zb and tonumber(zb.f)==-1 then return"KEEP: never fused"end local dX,zc=F.goal(hl)if not dX then return F.dream()and"in no best team: bought as ticked"or nil end
local pE,Lu=F.have(hl,za)local dY={}if dX.Huge>0 then dY[#dY+1]=("Huge %d/%d"):format(pE.Huge,dX.Huge)end if dX.Big>0 then dY[#dY+1]=("Big %d/%d"):format(pE.Big,dX.Big)end
if dX[""]>0 then dY[#dY+1]=("plain %d/%d"):format(pE[""],dX[""])end local Lv=F.blocked and F.blocked[hl]and(" | "..F.blocked[hl])or""
return("%s | %d/%d copies%s"):format(table.concat(dY," "),math.min(Lu,zc),zc,Lv)end function F.wear(pF)local pG={}
for Wt,Lw in ipairs(pF)do pG[tostring(Lw)]=true end for Wu=1,3 do local fa=D.data()if not fa then return false end
for Wv,zd in ipairs(fa.equipped or{})do if not pG[tostring(zd)]then D.call("unequip",zd)task.wait(0.3)end end
fa=D.data()local ze={}for Ww,Lx in ipairs(fa.equipped or{})do ze[tostring(Lx)]=true end for Wx,zf in ipairs(pF)do
if not ze[tostring(zf)]then D.call("equip",zf)task.wait(0.3)end end task.wait(0.4)fa=D.data()local pH,zg=0,true
for Wy,Ly in ipairs(fa.equipped or{})do pH=pH+1 if not pG[tostring(Ly)]then zg=false end end if zg and pH==#pF then return true end
end return false end function F.saveTeam(zh,zi)if not F.wear(zi)then return false,"could not put the pets on"end
local Lz=J.teams()local dZ for LA,LB in ipairs(Lz)do if LB.name==zh then dZ=LA break end end local fb if dZ then
fb=D.call("teamSave",dZ)else fb=D.call("teamNew")if type(fb)=="table"and fb.ok and fb.index then dZ=fb.index task.wait(0.3)
D.call("teamRename",{index=dZ,name=zh})end end task.wait(0.4)local pI=D.data()local zj=pI and pI.teams and dZ and pI.teams[dZ]
if not zj then return false,"the game did not save it"end local zk={}for Wz,LC in ipairs(zj.pets or{})do zk[tostring(LC)]=true end
for WA,LD in ipairs(zi)do if not zk[tostring(LD)]then return false,"saved, but not with these pets"end end return true
end F.ROLES={{"TeamNormal","farm"},{"TeamFull","full"},{"TeamGlaze","glaze"},{"TeamWax","wax"}}function F.quiet()
if J.placing or J.glazeSoon()then return false end local LE=D.srv()for WB,LF in ipairs(J.list or{})do if LF.ends-LE<(y.GlazeLead or 45)+90 then return false end end
return true end function F.plan()local hm=D.data()if not hm then return{}end local zl={}for WC,LG in ipairs(hm.arriving or{})do zl[tostring(LG)]=true end
local hn={}for WD,kv in ipairs(hm.pets or{})do if not zl[tostring(kv.id)]then hn[#hn+1]={id=tostring(kv.id),name=kv.name,variant=kv.variant or""}end
end local pJ={}for WE,zm in ipairs(hn)do pJ[zm.id]=zm end local zn=tonumber(hm.slots)or 3 local pK,zo={},{}for WF,kw in ipairs(F.ROLES)do
local ho=y[kw[1]]if ho~=""and not zo[ho]then zo[ho]=true local pL,fc,zp={},{},false for WG,zq in ipairs(hm.teams or{})do
if zq.name==ho then for WH,LH in ipairs(zq.pets or{})do local pM=pJ[tostring(LH)]if pM then pL[pM.id]=true fc[#fc+1]=pM else zp=true end
end end end local kx,pN=F.best(kw[2],hn,zn,pL)local pO=F.score(kw[2],fc)local zr=#kx==#fc for WI,LI in ipairs(kx)do if not pL[LI]then zr=false end end
local pP={}for WJ,LJ in ipairs(kx)do pP[#pP+1]=pJ[tostring(LJ)]end local LK=y.HugeFirst~=false and F.sizeSum(pP)>F.sizeSum(fc)and pN>=pO-1e-6
if not zr and(zp or#fc<math.min(zn,#hn)or pN>pO+1e-4 or LK)then pK[#pK+1]={team=ho,role=kw[2],ids=kx,gain=pN-pO}
end end end return pK end function F.rebuild(LL)local zs=F.plan()if#zs==0 then F.buildMsg="teams are already the best your pets allow"return true end
if not F.quiet()then F.buildMsg="a wax finishes soon - rebuilding the teams after it"return false end J.editing,J.editingSince=true,H()
local ky=true local LP,LQ=pcall(function()for WK,hp in ipairs(zs)do local LM,LN=F.saveTeam(hp.team,hp.ids)local zt=D.data()
local pQ={}for WL,LO in ipairs(hp.ids)do for WM,pR in ipairs(zt and zt.pets or{})do if tostring(pR.id)==LO then pQ[#pQ+1]=D.nice(pR.name,pR.variant)end
end end if LM then K(("TEAM %s rebuilt (%s): %s"):format(hp.team,LL or"pets changed",table.concat(pQ,", ")))else ky=false K(("TEAM %s: %s"):format(hp.team,tostring(LN)))end
end end)J.editing,J.nextTry=false,0 if not LP then ky=false K("TEAM BUILD ERR "..tostring(LQ))end F.builds=F.builds+1
F.buildMsg=ky and("teams rebuilt "..os.date("%H:%M"))or"a team could not be saved - see the log"return ky end
function F.roleScores(zu)local cV={}for WN,zv in ipairs(zu)do cV[#cV+1]=zv.name..zv.variant end table.sort(cV)
cV=table.concat(cV,",")F.rsCache=F.rsCache or{}if F.rsCache[cV]then return F.rsCache[cV]end local LR,LS,pS=F.kinds(zu),F.slots(),{}
for WO,pT in ipairs(F.ROLES)do if y[pT[1]]~=""then local WP,LT=F.bestKinds(pT[2],LR,LS)pS[pT[2]]=LT end end F.rsN=(F.rsN or 0)+1
if F.rsN>40 then F.rsCache,F.rsN={},0 end F.rsCache[cV]=pS return pS end function F.noLoss(zw,LU,LV,LW)local zx,hq={},{}
for WQ,LX in ipairs(LU)do zx[LX]=true end for WR,zy in ipairs(zw)do if not zx[zy.id]then hq[#hq+1]=zy end end
hq[#hq+1]={id="new",name=LV,variant=LW}local LY,zz=F.roleScores(zw),F.roleScores(hq)local zA=false for pU,zB in pairs(LY)do
if(zz[pU]or-math.huge)<zB-1e-6 then return false,pU end if(zz[pU]or 0)>zB+1e-6 then zA=true end end return true,zA
end F.ROLENAME={farm="farm",full="full",glaze="glaze",wax="wax"}function F.fuseTick()if not y.AutoFuse or J.editing then return end
local hr=D.data()if not hr then return end local zC=F.owned(hr)local kz,hs={},{}for WS,LZ in ipairs(hr.teams or{})do for WT,L0 in ipairs(LZ.pets or{})do kz[tostring(L0)]=true end end
for WU,L1 in ipairs(hr.equipped or{})do hs[tostring(L1)]=true end F.failUntil,F.blocked=F.failUntil or{},{}for WV,bc in ipairs(D.order())do
local kA=F.goal(bc)if kA then local pV=F.have(bc,hr)for WW,cg in ipairs({"Big",""})do local fd,pW=F.nextOf(cg),F.needFor(cg)
local L2=(cg=="Big"and pV.Huge<kA.Huge)or(cg==""and pV.Big<kA.Big+F.needFor("Big")*math.max(0,kA.Huge-pV.Huge))
local ht={}for WX,pX in ipairs(zC)do if pX.name==bc and pX.variant==cg then ht[#ht+1]=pX end end if L2 and#ht>=pW and H()>=(F.failUntil[bc..cg]or 0)then
table.sort(ht,function(kB,kC)local zD=(hs[kB.id]and 4 or 0)+(kz[kB.id]and 2 or 0)+(kB.named and 1 or 0)local zE=(hs[kC.id]and 4 or 0)+(kz[kC.id]and 2 or 0)+(kC.named and 1 or 0)
if zD~=zE then return zD<zE end return kB.id<kC.id end)local d0,pY,zF={},{},false for fe=1,pW do d0[fe]=ht[fe].id
if hs[d0[fe]]then pY[#pY+1]=d0[fe]end if hs[d0[fe]]or kz[d0[fe]]then zF=true end end local L3,zG=F.noLoss(zC,d0,bc,fd)
if not L3 then F.blocked[bc]=("%s waits: it would weaken the %s team now"):format(fd,F.ROLENAME[zG]or tostring(zG))
elseif zF and not F.quiet()then F.blocked[bc]=fd.." fuse waits for a quiet moment"F.fuseMsg=("%s %s waits: a wax finishes soon"):format(fd,D.nice(bc))
return else J.editing,J.editingSince=true,H()for WY,L4 in ipairs(pY)do D.call("unequip",L4)task.wait(0.3)end local kD=D.call("fuse",{ids=d0})
J.editing,J.nextTry=false,0 if type(kD)=="table"and kD.ok then F.fused=F.fused+1 F.dirtyAt=H()K(("FUSED %d %s -> %s"):format(pW,D.nice(bc,cg),D.nice(bc,fd)))
F.fuseMsg=("fused a %s %s"):format(D.nice(bc,fd),os.date("%H:%M"))else F.failUntil[bc..cg]=H()+120 K(("fuse %s failed: %s"):format(D.nice(bc,cg),type(kD)=="table"and tostring(kD.reason or"no reason given")or"no answer"))
end return end end end end end end function F.tick()pcall(F.fuseTick)if not y.AutoBuild or not y.Teams then return end
local zH=D.data()if not zH then return end local d1={}for WZ,L5 in ipairs(zH.pets or{})do d1[#d1+1]=tostring(L5 .id)end
table.sort(d1)d1=table.concat(d1,",")if d1~=F.sig then F.sig,F.dirtyAt=d1,H()end local L6=(F.dirtyAt and H()-F.dirtyAt>8)or H()-(F.lastBuild or 0)>900
if L6 and not J.editing then local L7=F.rebuild(F.dirtyAt and"pets changed"or"check")if L7 then F.dirtyAt,F.lastBuild=nil,H()end
end end o.bb,o.fx,o.post,o.hud=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"}),{},{}o.watch=setmetatable({},{__mode="k"})
o.mem,o.memPeak,o.fps=0,0,0 function o.isFx(d2)return d2:IsA("ParticleEmitter")or d2:IsA("Trail")or d2:IsA("Beam")or d2:IsA("Fire")or d2:IsA("Smoke")
or d2:IsA("Sparkles")or d2:IsA("Light")end function o.muteOne(cj)if not y.Lite or not cj.Parent then return end
local kE=(cj:IsA("BillboardGui")and o.bb)or(o.isFx(cj)and o.fx)or nil if not kE or kE[cj]~=nil then return end
if kE==o.fx and o.gameLow and not cj:IsA("Beam")then return end kE[cj]=cj.Enabled if cj.Enabled then cj.Enabled=false end
end function o.sweep()if o.sweeping then return end o.sweeping=true pcall(o.sweepRun)o.sweeping=false end function o.sweepRun()
local pZ={}for W0,L8 in ipairs({o.bb,o.fx})do for L9 in pairs(L8)do pZ[#pZ+1]=L9 end end local zI=os.clock()for L_,hu in ipairs(pZ)do
if y.Lite and hu.Parent and hu.Enabled then local Ma=o.bb[hu]~=nil and o.bb or o.fx Ma[hu]=true hu.Enabled=false
end if L_%200==0 and os.clock()-zI>0.002 then task.wait()zI=os.clock()end end end function o.lite(zJ)y.Lite=zJ
if zJ then task.spawn(function()for Mb,Mc in ipairs(aw:GetDescendants())do if not y.Lite then return end pcall(o.muteOne,Mc)
if Mb%600==0 then task.wait()end end end)if not o.addConn then o.queue,o.muteI={},1 o.addConn=aA(aw.DescendantAdded:Connect(function(p0)
if y.Lite and(p0:IsA("BillboardGui")or o.isFx(p0))then o.queue[#o.queue+1]=p0 end end))end local p1=game:GetService("Lighting")
for W1,hv in ipairs(p1:GetChildren())do if hv:IsA("PostEffect")and hv.Enabled and o.post[hv]==nil then o.post[hv]=true hv.Enabled=false end
end pcall(function()o.oldShadows=o.oldShadows==nil and p1 .GlobalShadows or o.oldShadows p1 .GlobalShadows=false end)
pcall(function()o.oldDeco=o.oldDeco==nil and aw.Terrain.Decoration or o.oldDeco aw.Terrain.Decoration=false end)
task.spawn(o.extras,true)else o.extras(false)for W2,Md in pairs(o.watch)do pcall(function()Md:Disconnect()end)end
for zK,Me in pairs(o.bb)do pcall(function()if zK.Parent then zK.Enabled=Me end end)end for zL,Mf in pairs(o.fx)do pcall(function()if zL.Parent then zL.Enabled=Mf end end)end
for zM in pairs(o.post)do pcall(function()if zM.Parent then zM.Enabled=true end end)end o.bb,o.fx=setmetatable({},{__mode="k"}),setmetatable({},{__mode="k"})
o.watch,o.post,o.queue,o.muteI=setmetatable({},{__mode="k"}),{},{},1 local Mg=game:GetService("Lighting")if o.oldShadows~=nil then pcall(function()Mg.GlobalShadows=o.oldShadows end)o.oldShadows=nil end
if o.oldDeco~=nil then pcall(function()aw.Terrain.Decoration=o.oldDeco end)o.oldDeco=nil end end end function o.fxPatch(zN)
local Mh,p2=pcall(function()return require(aq:FindFirstChild("Packages"):FindFirstChild("ClientEffects"))end)
if not Mh or type(p2)~="table"then return end if zN and not o.ceOld then o.ceOld={}for W3,zO in ipairs({"Fireworks","Confetti"})do
local kF=p2[zO]if type(kF)=="table"and type(kF.Play)=="function"then o.ceOld[zO]=kF.Play pcall(function()kF.Play=function()return{Pieces={},Destroyed=true,Destroy=function()end}end end)
end end elseif not zN and o.ceOld then for Mi,Mj in pairs(o.ceOld)do pcall(function()p2[Mi].Play=Mj end)end o.ceOld=nil
end end function o.topsFind()if o.tc then return o.tc end if type(getgc)~="function"or type(hookfunction)~="function"then return nil end
local p3,kG for W4,hw in ipairs(getgc(false))do if type(hw)=="function"and(type(islclosure)~="function"or islclosure(hw))then
local Mk,zP,zQ=pcall(debug.info,hw,"sn")if Mk and type(zP)=="string"and zP:find("ToppingCullHandler",1,true)then
if zQ=="poll"then p3=hw elseif zQ=="retarget"then kG=hw end end end end if not(p3 and kG)then return nil end local Ml,kH=pcall(debug.getupvalues,kG)
local zR=Ml and type(kH)=="table"and kH[3]if type(zR)~="function"or debug.info(zR,"n")~="targetFor"or(kH[1]~=nil and type(kH[1])~="number")then return nil end
o.tc={poll=p3,re=kG}return o.tc end function o.tops(zS)local bi=o.topsFind()if not bi then return false end if zS and not bi.old then
local Mm,Mn=pcall(hookfunction,bi.poll,function()end)if not Mm then return false end bi.old=Mn pcall(debug.setupvalue,bi.re,1,-1000)
pcall(bi.re)elseif not zS and bi.old then local Mo=type(restorefunction)=="function"and pcall(restorefunction,bi.poll)
if not Mo then pcall(hookfunction,bi.poll,bi.old)end bi.old=nil pcall(bi.poll)end return true end o.lit,o.boardsOff={},{}
function o.lights(Mp)local zT=aw:FindFirstChild("Plots")local zU=os.clock()if Mp then for W5,Mq in ipairs(zT and zT:GetChildren()or{})do
local zV=Mq:FindFirstChild("SkinProps")local zW=zV and zV:FindFirstChild("FairyLights")for W6,zX in ipairs(zW and zW:GetChildren()or{})do
for W7,hx in ipairs(zX:GetChildren())do if hx:IsA("BasePart")and(hx.Name=="Bulb"or hx.Name=="Wire")then o.lit[hx]=zX hx.Parent=nil end
end if os.clock()-zU>0.002 then task.wait()zU=os.clock()end end end for W8,Mr in ipairs({"Leaderboards","ClanBoard"})do
local p4=aw:FindFirstChild(Mr)if p4 then o.boardsOff[p4]=true p4 .Parent=nil end end else for Ms,zY in pairs(o.lit)do pcall(function()if zY.Parent then Ms.Parent=zY end end)end
for zZ in pairs(o.boardsOff)do pcall(function()if not zZ.Parent then zZ.Parent=aw end end)end o.lit,o.boardsOff={},{}
end end o.reel={}function o.rollFx(Mt)if Mt then local z0=aq:FindFirstChild("Remotes")if not z0 or type(getconnections)~="function"then return end
for W9,Mu in ipairs({"SquishyRollAnimation","CountSquishyStack"})do local z1=z0:FindFirstChild(Mu)local z2,z3=false,nil
if z1 then z2,z3=pcall(getconnections,z1 .OnClientEvent)end for W_,kI in ipairs(z2 and z3 or{})do local p5=""
pcall(function()p5=debug.info(kI.Function,"s")end)if type(p5)=="string"and p5:find("SquishyHandler",1,true)and not o.reel[kI]then
if pcall(function()kI:Disable()end)then o.reel[kI]=true end end end end else for Mv in pairs(o.reel)do pcall(function()Mv:Enable()end)end
o.reel={}end end o.quiet={}function o.quietPlots(Mw)if not Mw then for Xa,Mx in pairs(o.quiet)do pcall(function()Mx:Enable()end)end
o.quiet={}return end if type(getconnections)~="function"then return end local function p6(My,Mz)local MA,MB=pcall(getconnections,My)
for Xb,kJ in ipairs(MA and MB or{})do local p7=""pcall(function()p7=debug.info(kJ.Function,"s")end)local p8=kJ.Function
if p8 and type(p7)=="string"and p7:find(Mz,1,true)and not o.quiet[p8]then if pcall(function()kJ:Disable()end)then o.quiet[p8]=kJ end
end end end local z4=aw:FindFirstChild("Plots")for Xc,kK in ipairs(z4 and z4:GetChildren()or{})do if kK~=j.plot then
p6(kK:GetAttributeChangedSignal("StackBandScale"),"ToppingCullHandler")local z5,z6=kK:FindFirstChild("WaxStations"),kK:FindFirstChild("SquishyStack")
if z5 then p6(z5 .DescendantAdded,"LocalToppingsHandler")end if z6 then p6(z6 .ChildAdded,"LocalToppingsHandler")end
end end end function o.litPrune()for z7,MC in pairs(o.lit)do if not MC:IsDescendantOf(game)then o.lit[z7]=nil pcall(function()z7:Destroy()end)end
end end function o.passText()local aM=function(MD)return O:GetAttribute(MD)end local p9={}local function cW(ME,MF)p9[#p9+1]=(ME and"[x] "or"[  ] ")..MF end
cW(aM("VIP")==true,"VIP: money x1.5, offline +50%")cW(aM("AutoRoll")==true,"Auto Roll: the farm sets what it stops on"..(aM("AutoRoll")==true and""or" (without it nothing rolls: the farm never pulls)"))
local MG=aM("SuperFastWax")==true and"Super Fast Wax: waxes take half the time"or(aM("FastWax")==true and"Fast Wax: waxes take 2/3 of the time")or"Fast Wax / Super Fast Wax: no"
cW(aM("FastWax")==true or aM("SuperFastWax")==true,MG.." (the farm times by the game's own timers)")local z8=(aM("FusePass")==true and"Fuse Pass")or(aM("FusePass4")==true and"Fuse Pass 4")or(aM("FusePass5")==true and"Fuse Pass 5")or nil
cW(z8~=nil,("%s: %d per fuse, %d Bigs -> Huge"):format(z8 or"Fuse pass",F.needFor(""),F.needFor("Big")))local kL=D.data()
local MH=tonumber(kL and kL.maxOwned)or 60 cW(aM("PetInventory50")==true or aM("PetInventory100")==true,("Pet bag: %d / %d pets%s"):format(kL and#(kL.pets or{})or 0,MH,(aM("PetInventory50")==true and aM("PetInventory100")==true)and" (both bag passes)"or""))
local z9=tonumber(aM("PetEquipBought"))or 0 cW(z9>0,("Pet slots: %d worn (%d of 3 extra slots bought)"):format(F.slots(),z9))
local z_=tonumber(aM("PetWishCredits"))or 0 if z_>0 then cW(true,("%d free wishes: used before cash"):format(z_))end
local Aa=tonumber(aM("FinishAllCredits"))or 0 if Aa>0 then cW(true,("%d finish-all credits (yours to use)"):format(Aa))end
return table.concat(p9,"\n")end function o.extras(kM)pcall(o.quietPlots,kM and j.plot~=nil)pcall(o.fxPatch,kM)
pcall(o.tops,kM)pcall(o.lights,kM)end o.MINE={SABFarmGui=true,SABToggle=true,SABError=true,SAB_Bridge=true,SABBlack=true}
function o.hideHud(Ab)y.HideHud=Ab local p_=O:FindFirstChildOfClass("PlayerGui")if not p_ then return end if Ab then
for Xd,hy in ipairs(p_:GetChildren())do if hy:IsA("ScreenGui")and not o.MINE[hy.Name]and hy.Enabled then o.hud[hy]=true hy.Enabled=false end
end if not o.hudConn then o.hudConn=aA(p_.ChildAdded:Connect(function(hz)if y.HideHud and hz:IsA("ScreenGui")and not o.MINE[hz.Name]then
task.defer(function()if y.HideHud and hz.Enabled then o.hud[hz]=true hz.Enabled=false end end)end end))end else
for Ac in pairs(o.hud)do pcall(function()if Ac.Parent then Ac.Enabled=true end end)end o.hud={}end end o.CAPS={0,30,15,10}
function o.cap(qa)y.FpsCap=qa local Ad=(type(setfpscap)=="function"and setfpscap)or(type(set_fps_cap)=="function"and set_fps_cap)
if not Ad then return false end return pcall(Ad,qa==0 and 60 or qa)end o.unseen=setmetatable({},{__mode="k"})
function o.hideOne(aG)if aG:IsA("BasePart")or aG:IsA("Decal")or aG:IsA("Texture")then if aG.Transparency<1 then o.unseen[aG]=aG.Transparency aG.Transparency=1 end
elseif aG:IsA("BillboardGui")or aG:IsA("SurfaceGui")or aG:IsA("ParticleEmitter")or aG:IsA("Beam")or aG:IsA("Trail")or aG:IsA("Light")or aG:IsA("Fire")or aG:IsA("Smoke")or aG:IsA("Sparkles")then
if aG.Enabled then o.unseen[aG]=true aG.Enabled=false end end end function o.notMine(MI)return y.HideMine or(j.plot and not MI:IsDescendantOf(j.plot))end
o.hideQ,o.hideI={},1 o.dropQ,o.dropI,o.dropped,o.dropSeen={},1,0,setmetatable({},{__mode="k"})function o.dropIt(kN)
local qb=kN.Parent local qc=qb and qb.Name=="SquishyStack"and qb.Parent if qc and qc~=j.plot and j.plot and qc.Parent==j.plot.Parent and not o.dropSeen[kN]then
o.dropSeen[kN]=true o.dropQ[#o.dropQ+1]={kN,H()+3}end end function o.dropScan()local Ae=j.plot and j.plot.Parent
if not(y.HideBases and Ae)then return end for Xe,Af in ipairs(Ae:GetChildren())do local Ag=Af~=j.plot and Af:FindFirstChild("SquishyStack")
for Xf,MJ in ipairs(Ag and Ag:GetChildren()or{})do o.dropIt(MJ)end end end function o.dropStep(MK)local qe=o.dropQ
while o.dropI<=#qe and os.clock()-MK<0.003 do local qf=qe[o.dropI]if qf[2]>H()then break end o.dropI=o.dropI+1
if y.HideBases and qf[1].Parent then pcall(function()qf[1]:Destroy()end)o.dropped=o.dropped+1 end end if o.dropI>#qe then o.dropQ,o.dropI={},1 end
end function o.hideStep()local qg=os.clock()local hA=o.queue if y.Lite and hA and#hA>0 then o.muteI=o.muteI or 1
while o.muteI<=#hA and os.clock()-qg<0.0015 do pcall(o.muteOne,hA[o.muteI])o.muteI=o.muteI+1 end if o.muteI>#hA then o.queue,o.muteI={},1 end
end if o.dropI<=#o.dropQ then pcall(o.dropStep,qg)end local kO=o.hideQ if o.hideI>#kO then return end while o.hideI<=#kO and os.clock()-qg<0.004 do
local qh=kO[o.hideI]o.hideI=o.hideI+1 if y.HideBases and qh.Parent and o.notMine(qh)then pcall(o.hideOne,qh)end
end if o.hideI>#kO then o.hideQ,o.hideI={},1 end end o.BASES={[0]="BASES: ALL DRAWN","BASES: OTHERS HIDDEN","BASES: ALL HIDDEN"}
function o.basesMode()return y.HideBases and(y.HideMine and 2 or 1)or 0 end function o.setBases(Ah)if y.HideBases then o.bases(false)end
y.HideMine=Ah==2 if Ah>0 then o.bases(true)end end function o.bases(Ai)y.HideBases=Ai local qi=aw:FindFirstChild("Plots")
if not qi then return end if Ai then task.spawn(function()local qj=0 for Xg,kP in ipairs(qi:GetChildren())do local Aj=kP~=j.plot and j.plot and kP:FindFirstChild("SquishyStack")
for Xh,ML in ipairs(Aj and Aj:GetChildren()or{})do o.dropIt(ML)end if kP~=j.plot or y.HideMine then for Xi,MM in ipairs(kP:GetDescendants())do
if not y.HideBases then return end pcall(o.hideOne,MM)qj=qj+1 if qj%600==0 then task.wait()end end end end end)
if not o.basesConn then o.basesConn=aA(qi.DescendantAdded:Connect(function(ff)if y.HideBases and o.notMine(ff)then
pcall(o.hideOne,ff)o.hideQ[#o.hideQ+1]=ff if ff.Parent and ff.Parent.Name=="SquishyStack"then o.dropIt(ff)end
end end))end else for qk,Ak in pairs(o.unseen)do pcall(function()if not qk.Parent then return end if type(Ak)=="number"then qk.Transparency=Ak else qk.Enabled=true end
end)end o.unseen=setmetatable({},{__mode="k"})end end function o.blackOn(MN)local ql=O:FindFirstChildOfClass("PlayerGui")
local bR=ql and ql:FindFirstChild("SABBlack")if not MN then if bR then bR:Destroy()end return end if bR then return end
bR=Instance.new("ScreenGui")bR.Name,bR.ResetOnSpawn,bR.IgnoreGuiInset,bR.DisplayOrder="SABBlack",false,true,-1000
local fg=Instance.new("Frame")fg.Name,fg.Size,fg.BorderSizePixel="Black",UDim2 .fromScale(1,1),0 fg.BackgroundColor3,fg.BackgroundTransparency=Color3 .new(0,0,0),0
fg.Parent=bR bR.Parent=ql end function o.render(qm)y.NoRender=qm pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(not qm)end)
pcall(o.blackOn,qm and y.RenderBlack~=false)end o.CALM={"LocalScript.SquishyHandler","LocalScript.GlazeHandler","LocalScript.ConveyorHandler","LocalScript.DeckHandler",
"PetHandler.Walker","PetHandler.Animator","PetHandler.Meadow","FloorTeleportHandler.SignDodge","BaseSkinHandler.Cannon","BaseSkinHandler.TeleportPads"}
o.calmed,o.calmedF={},setmetatable({},{__mode="k"})function o.calmScan()if not y.Calm or type(getconnections)~="function"then return 0 end
local MO=game:GetService("RunService")local qo=0 for Xj,MP in ipairs({"RenderStepped","PreRender","Heartbeat","Stepped"})do
local MQ,Al=pcall(function()return MO[MP]end)local Am,qp=false,nil if MQ and Al then Am,qp=pcall(getconnections,Al)end
if Am and type(qp)=="table"then for Xk,kQ in ipairs(qp)do local qq=""pcall(function()local An=getfenv(kQ.Function).script qq=An and An:GetFullName()or""end)
if qq~=""then for Xl,MR in ipairs(o.CALM)do if qq:find(MR,1,true)then local qr=kQ.Function if qr and not o.calmedF[qr]and pcall(function()kQ:Disable()end)then
o.calmedF[qr]=true o.calmed[#o.calmed+1]=kQ qo=qo+1 end break end end end end end end if#o.calmed>200 then local qs={}for MS=#o.calmed-49,#o.calmed do qs[#qs+1]=o.calmed[MS]end o.calmed=qs
end return qo end function o.walker()local MT,qt=pcall(function()return require(O.PlayerScripts.LocalScript.PetHandler.Walker)end)
return(MT and type(qt)=="table"and type(qt.walkTo)=="function")and qt or nil end function o.walkers(MU)local Ao={}
local MV,MW=pcall(debug.getupvalues,MU.destroy)for Xm,Ap in ipairs(MV and MW or{})do if type(Ap)=="table"then
for kR in pairs(Ap)do if type(kR)=="table"and rawget(kR,"model")~=nil and rawget(kR,"position")~=nil then Ao[kR]=true end end
end end return Ao end function o.walkPatch(Aq)local hB=o.walker()if not hB then return 0 end if Aq and not o.wkOld then
local Ar=hB.walkTo o.wkOld=Ar hB.walkTo=function(hC,hD,MX,qu)local MY=hD~=nil and pcall(function()return hD.X+hD.Z end)
if not y.Calm or not MY then return Ar(hC,hD,MX,qu)end hC.target,hC.onArrive=nil,nil pcall(function()hC:teleport(hD)hC:render(0)end)
if qu then task.spawn(qu)end end elseif not Aq then if o.wkOld then hB.walkTo,o.wkOld=o.wkOld,nil end return 0
end local qv=0 for bd in pairs(o.walkers(hB))do if bd.target and not bd.destroyed then local As=bd.model and bd.model:FindFirstChild("Body")and bd.model.Body:FindFirstChild("PetBillboard")
local At=As and As:FindFirstChild("TimerLabel",true)if At and tostring(At.Text):find("'s plot!",1,true)then pcall(function()bd:destroy()end)
pcall(function()bd.model:Destroy()end)else local MZ,Au=bd.target,bd.onArrive bd.target,bd.onArrive=nil,nil pcall(function()bd:teleport(MZ)bd:render(0)end)
if Au then task.spawn(Au)end end qv=qv+1 end end return qv end function o.calm(Av)y.Calm=Av if Av then local M0=o.calmScan()
local qw=0 pcall(function()qw=o.walkPatch(true)end)K(("NO ANIMATIONS: %d of the game's animation loops switched off%s"):format(M0,qw>0 and(", "..qw.." stuck pet walks cleared")or""))
else for Xn,M1 in ipairs(o.calmed)do pcall(function()M1:Enable()end)end o.calmed,o.calmedF={},setmetatable({},{__mode="k"})
pcall(o.walkPatch,false)end end function o.restoreAll()pcall(o.unpin)pcall(o.calm,false)if y.HideBases then pcall(o.bases,false)end
if Q.arPaused then pcall(Q.resume,"script stopped")end pcall(o.lite,false)pcall(o.hideHud,false)pcall(function()game:GetService("RunService"):Set3dRenderingEnabled(true)end)
pcall(o.blackOn,false)if(y.FpsCap or 0)~=0 then pcall(o.cap,0)end end function o.rejoinSame(Aw)if j.rejoining then return end
K("REJOIN this server ("..Aw..")")pcall(i2)if j.autoload then pcall(eS,j.autoload)end vV()local M2=pcall(function()
game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,game.JobId,O)end)task.delay(25,function()if j.alive then gv(Aw..", same server failed")end end)
return M2 end function o.tick()if y.Lite then task.spawn(o.sweep)end if y.HideBases and H()-(o.dropAt or 0)>5 then o.dropAt=H()pcall(o.dropScan)end
if y.Lite and H()-(o.extraAt or 0)>5 then o.extraAt=H()o.gameLow=O:GetAttribute("GraphicsLow")==true pcall(o.litPrune)
pcall(o.lights,true)pcall(o.fxPatch,true)if j.plot then pcall(o.quietPlots,true)end if not next(o.reel)then pcall(o.rollFx,true)end
if not(o.tc and o.tc.old)and H()-(o.topsTry or-100)>60 then o.topsTry=H()pcall(o.tops,true)end end local Ax=y.Lite and j.plot and j.plot:FindFirstChild("WaxStations")
if Ax then for Xo,M3 in ipairs(Ax:GetChildren())do local Ay=M3:FindFirstChild("SquishyPlaceHolder")local d3=Ay and Ay:FindFirstChild("TimerGui")
if d3 and d3:IsA("BillboardGui")then if o.bb[d3]==nil then pcall(o.muteOne,d3)elseif d3 .Enabled then o.bb[d3]=true d3 .Enabled=false end
end end end local M4,fh=pcall(function()return game:GetService("Stats"):GetTotalMemoryUsageMb()end)if M4 and type(fh)=="number"then
o.mem=fh o.memPeak=math.max(o.memPeak,fh)if H()-(o.memRealAt or-100)>=30 then o.memRealAt=H()pcall(function()
local M5,kS=game:GetService("Stats"),0 for Xp,M6 in ipairs(Enum.DeveloperMemoryTag:GetEnumItems())do kS=kS+M5:GetMemoryUsageMbForTag(M6)end
if kS>0 then o.memReal=kS end end)end if(y.MemLimit or 0)>0 and fh>y.MemLimit then o.over=(o.over or 0)+((fh>y.MemLimit+250)and 20 or 1)
if o.over>=20 and not j.busy then o.over=-600 o.rejoinSame(("memory %d MB > %d MB"):format(fh,y.MemLimit))end
elseif(o.over or 0)>0 then o.over=0 end end if H()-(o.noteAt or 0)>1800 then o.noteAt=H()K(("health: %d fps, %d MB (peak %d)%s"):format(math.floor(o.fps+0.5),o.mem,o.memPeak,o.memReal and(", really %.1f GB"):format(o.memReal/1024)or""))
end end j.sellWords={"sell","trash","discard","dispose","bin"}local function qx(kT)if type(kT)~="string"then return false end
kT=kT:lower()for Xq,M7 in ipairs(j.sellWords)do if kT:find(M7,1,true)then return true end end return false end
local function M8()local Az=aq:FindFirstChild("Remotes")local qy=Az and Az:FindFirstChild("SellSquishy")if not(qy and qy:IsA("RemoteEvent"))then return false end
if not pcall(function()qy:FireServer()end)then return false end return aF(function()return al()==nil end,1.5)
end local function M9()if j.sellSpot and j.sellSpot.Parent then return j.sellSpot end if H()-j.sellSearchAt<20 then return nil end
j.sellSearchAt=H()local AA=aH()local AB=AA and AA.HumanoidRootPart.Position local hE,AC for Xr,fi in ipairs((j.plot or aw):GetDescendants())do
if fi:IsA("ProximityPrompt")and(qx(fi.ActionText)or qx(fi.ObjectText)or qx(fi.Name))then local AD=uS(fi)local qz=(AD and AB)and(AD-AB).Magnitude or 1e9
if qz<=400 and(not hE or qz<AC)then hE,AC=fi,qz end end end j.sellSpot=hE j.noSellSpot=(hE==nil)return hE end
local function qA()local kU=al()if not kU then j.holding=false return false end if a3(kU)then return false end
if E.isLimited(kU)then return false end local qB=ax(aa(kU))if M8()then j.sold,j.holding,j.sellFails=j.sold+1,false,0
j.carryBlind,j.attrStale=H()+2.5,0 K("SOLD "..qB)return true end local fj=M9()if fj then local AE=gh(fj)if AE then
dF(AE,fj)local AF=al()if AF and not a3(AF)then local M_,Na=gB(fj,function()return al()==nil end,function()return fj.Enabled end)
if M_ then j.sold,j.holding,j.sellFails=j.sold+1,false,0 K(("SOLD %s at %s via %s"):format(qB,iX(fj),Na))return true
end end end end j.sellFails=j.sellFails+1 K("could not sell "..qB.." ("..j.sellFails..")")return false end local Nb={"bounce","lift","lever","wheel","holder","waxstation","squishystack","shadow","crate","skin"}
local function Nc(fk)local kV=iX(fk):lower()for Xs,Nd in ipairs(Nb)do if kV:find(Nd,1,true)then return 0 end end
local bS,aI=fk.Name:lower(),0 local function bA(Ne,Nf)return Ne:find(Nf,1,true)~=nil end if bA(bS,"collect")then aI=aI+60 end
if bA(bS,"cash")or bA(bS,"money")then aI=aI+45 end if bA(bS,"income")or bA(bS,"claim")then aI=aI+35 end if bA(bS,"coin")or bA(bS,"earn")or bA(bS,"green")then aI=aI+20 end
if bS=="pad"or bS=="touch"then aI=aI+25 end if aI==0 and(bA(kV,"collect")or bA(kV,"cash")or bA(kV,"money"))then aI=25 end
if aI==0 then return 0 end local hF=fk.Color if hF.G>0.5 and hF.G>hF.R*1.4 and hF.G>hF.B*1.4 then aI=aI+15 end
if math.min(fk.Size.X,fk.Size.Y,fk.Size.Z)<2 then aI=aI+5 end return aI end local function Ng()if j.padPart and j.padPart.Parent then return j.padPart end
if not j.plot or H()-j.padSearchAt<20 then return nil end j.padSearchAt=H()local kW,hG,qC={},nil,29 for Xt,kX in ipairs(j.plot:GetDescendants())do
if kX:IsA("BasePart")then local kY=Nc(kX)if kY>0 then kW[#kW+1]={s=kY,p=kX}if kY>qC then hG,qC=kX,kY end end end
end table.sort(kW,function(Nh,Ni)return Nh.s>Ni.s end)j.padCands,j.padPart=kW,hG if hG then K("collect pad: "..iX(hG).." (score "..qC..")")end
return hG end local qD="SAB_pad_v1.txt"local function Nj(Nk)if type(writefile)=="function"then pcall(writefile,qD,table.concat({Nk:GetComponents()},","))end
end local function Nl()if type(isfile)~="function"or type(readfile)~="function"then return nil end local Nm,AG=pcall(function()if isfile(qD)then return readfile(qD)end end)
if not Nm or type(AG)~="string"then return nil end local kZ={}for Nn in AG:gmatch("[^,]+")do kZ[#kZ+1]=tonumber(Nn)end
if#kZ==12 then return CFrame.new(unpack(kZ))end end local function No(qE,k0,Np)local Nq=eV(qE)local qF=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
local bB=(qF and qF:IsA("BasePart"))and(qF.Position-k0)or Vector3 .new(1,0,0)bB=Vector3 .new(bB.X,0,bB.Z)if bB.Magnitude<0.05 then bB=Vector3 .new(1,0,0)end
bB=bB.Unit for Nr=0,7 do local k1=Nr*math.pi/4 local Ns=Vector3 .new(bB.X*math.cos(k1)-bB.Z*math.sin(k1),0,bB.X*math.sin(k1)+bB.Z*math.cos(k1))
local k2=k0+Ns*(Np+5)local qG=jC(k2 .X,k0 .Y,k2 .Z)if qG and math.abs(qG.Y-k0 .Y)<8 then a5(qE,Vector3 .new(k2 .X,qG.Y+Nq,k2 .Z))
if nR(qE,0.7)then return true end end end return false end local function Nt()j.lastCollect=H()local hH=aH()if not hH then return end
local AH,Nu=hH.HumanoidRootPart,eV(hH)local hI,AI,hJ,qH=nil,4,nil,"?"local qI=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if j.manualPad and qI and qI:IsA("BasePart")then hI,qH=(qI.CFrame*j.manualPad).Position,"manual pad"else local ck=Ng()
if ck then hI=Vector3 .new(ck.Position.X,ck.Position.Y+ck.Size.Y/2+Nu,ck.Position.Z)AI,hJ,qH=math.max(ck.Size.X,ck.Size.Z)/2,ck,ck.Name
end end if not hI then K("COLLECT: pad not found - stand on it and tap SET PAD")return end local qJ=bw()a5(hH,hI)
if hJ and type(firetouchinterest)=="function"then pcall(firetouchinterest,AH,hJ,0)end ar(y.PadDwell)if hJ and type(firetouchinterest)=="function"then pcall(firetouchinterest,AH,hJ,1)end
ar(0.5)j.collected=j.collected+1 local qK=bw()K(("COLLECTED (%s) %s"):format(qH,(qJ and qK and qK>qJ)and("+$"..aS(qK-qJ))or"no cash change seen"))
No(hH,hI,AI)end E.disc,E.need,E.best,E.waxing,E.order,E.placedAt=nil,{},{},{},{},{}E.discAt,E.modAt,E.sentAt,E.msg,E.nNeed,E.nWax,E.fails=-100,-100,-100,"",0,0,0
function E.on()return y.AutoIndex or(y.Best or 0)>0 or y.BestCrate end E.limNames={pecanpie=true,turkey=true}
function E.isLimited(AJ)if type(AJ)~="string"then return false end local qL=aa(AJ)if E.limNames[qL]or ab.rar[qL]=="Limited"then return true end
pcall(E.mods)for Nv,AK in pairs(E.si or{})do if type(AK)=="table"and AK.rarity=="Limited"and aa(Nv)==qL then return true end
end return false end function E.limitedHere()local qM=y.MainAccount return type(qM)~="string"or qM==""or qM:lower()==O.Name:lower()
end function E.mods()if E.si and H()-E.modAt<120 then return true end local qN=aq:FindFirstChild("Modules")if not qN then return false end
local function k3(Nw)local AL=qN:FindFirstChild(Nw)if not AL then return nil end local Nx,AM=pcall(require,AL)
return(Nx and type(AM)=="table")and AM or nil end E.si,E.arm,E.ci=k3("SquishyInfo"),k3("AutoRollRules"),k3("CrateInfo")
E.modAt=H()pcall(function()for Xu,qO in ipairs(qN:GetChildren())do if qO:IsA("ModuleScript")and qO.Name:match("^%u%a+Config$")then
local k4=k3(qO.Name)for Xv,qP in ipairs({"freeButter","paidButter"})do if k4 and type(k4[qP])=="string"and k4[qP]~=""then E.limNames[aa(k4[qP])]=true end
end end end end)if not E.si then return false end local qQ={}if E.arm and type(E.arm.tierOf)=="table"then for qR in pairs(E.arm.tierOf)do
local k5=E.si[qR]if type(k5)=="table"and k5 .rarity~="Limited"and not k5 .incomeType and not k5 .hiddenAfter then qQ[aa(qR)]=qR end
end end E.roll=qQ local k6={}for Ny,Nz in pairs(qQ)do local hK=E.si[Nz]if type(hK)=="table"and type(hK.income)=="number"and not hK.incomeType then
k6[#k6+1]={k=Ny,inc=hK.income,pr=tonumber(hK.price)or 0}end end table.sort(k6,function(qS,qT)if qS.inc~=qT.inc then return qS.inc>qT.inc end return qS.pr>qT.pr end)
E.order=k6 local k7,qU,qV local NA=(E.ci and type(E.ci.crates)=="table")and E.ci.crates or{}for NB,qW in pairs(NA)do
local qX=type(qW)=="table"and tonumber(qW.price)if qX and(not qU or qX>qU)then k7,qU,qV=NB,qX,qW.title end end
E.bestCrate,E.bestCrateName=k7 and W.key(k7),k7 E.bestCrateTitle=qV and W.key(qV)or nil return true end function E.rank(NC)
local ND,NE=pcall(function()return E.arm.rankOf(NC)end)return(ND and tonumber(NE))or 0 end function E.loadDisc(AN)
if type(AN)~="table"then return end local AO={}for NF,NG in pairs(AN)do if NG then AO[aa(tostring(NF))]=true end end
E.disc,E.discAt=AO,H()end function E.fetch()E.discAt=H()local AP=aq:FindFirstChild("Remotes")local AQ=AP and AP:FindFirstChild("GetSquishiesDiscovered")
if not AQ then return end local NH,NI=pcall(function()return AQ:InvokeServer()end)if NH then E.loadDisc(NI)end
end function E.scanWax()local qY={}local AS=j.plot and j.plot:FindFirstChild("WaxStations")if AS then for Xw,AT in ipairs(AS:GetChildren())do
local AU=AT:FindFirstChild("SquishyPlaceHolder")if AU and AT:GetAttribute("HasSquishy")then for Xx,AV in ipairs(AU:GetChildren())do if AV:IsA("Model")then qY[aa(AV.Name)]=true end end
end end end for AW,NJ in pairs(E.placedAt)do if H()-NJ<20 then qY[AW]=true else E.placedAt[AW]=nil end end E.waxing=qY
end function E.compute()local AX,qZ,q0={},0,0 if E.disc then for q1 in pairs(E.roll or{})do if not E.disc[q1]then
if E.waxing[q1]then q0=q0+1 else AX[q1],qZ=true,qZ+1 end end end end E.need,E.nNeed,E.nWax=AX,qZ,q0 local AY,q2={},y.Best or 0
local q3=(q2==4)and E.stackMin or nil for NK,AZ in ipairs(E.order)do if(q3 and AZ.inc>q3)or(not q3 and NK<=(q2==4 and 1 or q2))then AY[AZ.k]=true end
end E.best=AY end function E.readStack()E.stackAt=H()local A0=aq:FindFirstChild("Remotes")local A1=A0 and A0:FindFirstChild("EditStack")
if not A1 then return end local NL,fl=pcall(function()return A1:InvokeServer("State",nil)end)if not(NL and type(fl)=="table"and type(fl.state)=="table"and type(fl.state.entries)=="table")then return end
local k8 for Xy,A2 in ipairs(fl.state.entries)do local hL=type(A2)=="table"and E.si and E.si[tostring(A2 .name)]
if type(hL)=="table"and type(hL.income)=="number"and not hL.incomeType and(not k8 or hL.income<k8)then k8=hL.income end
end E.stackMin=k8 E.stackFull=#fl.state.entries>=(tonumber(fl.state.capacity)or 100)end function E.want(q4)if(y.Best or 0)>0 and(next(E.best)or(y.Best==4 and E.stackMin))then
if E.best[q4]then return true end elseif y.Targets[q4]then return true end return y.AutoIndex==true and E.need[q4]==true
end function E.any()return next(y.Targets)~=nil or((y.Best or 0)>0 and next(E.best)~=nil)or(y.AutoIndex and next(E.need)~=nil)
or y.Best==4 end function E.placed(NM)local hM=aa(NM)E.placedAt[hM],E.waxing[hM]=H(),true if E.need[hM]then E.need[hM],E.nNeed,E.nWax=nil,math.max(0,E.nNeed-1),E.nWax+1
K(("INDEX: %s is waxing - it counts once it finishes, not buying it again"):format(ax(hM)))if E.on()then task.spawn(pcall,E.sync,true)end
end end function E.rulesNow()local fm,hN={},{}for NN,NO in pairs(E.roll or{})do if E.want(NN)then fm[NO]=true end end
local NP=type(getgenv)=="function"and getgenv()or _G local NQ=y.Campfire and next(fm)~=nil and NP.SAB_CAMP_CRATES~=true and P.seat()~=nil
for A3,q5 in pairs((not NQ and E.ci and type(E.ci.crates)=="table")and E.ci.crates or{})do if W.wanted(A3)or(type(q5)=="table"and type(q5 .title)=="string"and W.wanted(q5 .title))then hN[A3]=true end
end if not next(fm)and not next(hN)then return nil end if E.arm and type(E.arm.encode)=="function"then local NR,A4=pcall(E.arm.encode,{rarities={},butters=fm,crates=hN,index=false})
if NR and type(A4)=="string"then return A4 end end local function A5(NS)local k9={}for NT in pairs(NS)do k9[#k9+1]=NT end table.sort(k9)return table.concat(k9,",")end
local hO="adv:"if next(fm)then hO=hO..";butters:"..A5(fm)end if next(hN)then hO=hO..";crates:"..A5(hN)end return hO
end function E.canon(NU)local k_={}for A6 in tostring(NU or""):gmatch("[^;]+")do local q6,A7=A6:match("^(%a+):(.*)$")
if not q6 then q6,A7="r",A6:gsub("^adv:","")end for NV in A7:gmatch("[^,]+")do k_[#k_+1]=q6 .."="..NV end end
table.sort(k_)return table.concat(k_,"|")end function E.sync(NW)if O:GetAttribute("AutoRoll")~=true then return end
if H()<(E.pauseUntil or 0)then return end local d4=E.rulesNow()if not d4 or#d4>1900 then return end if E.canon(O:GetAttribute("AutoRollRules"))==E.canon(d4)then E.fails=0 return end
if not NW and H()-E.sentAt<4 then return end local A8=aq:FindFirstChild("Remotes")local A9=A8 and A8:FindFirstChild("AutoRollAction")
if not A9 then return end E.fails=E.fails+1 if E.fails>4 then E.fails,E.pauseUntil=0,H()+300 K("the game did not take the Auto Roll choices - trying again in 5 min")
return end E.sentAt=H()M.replaying=true pcall(function()A9:FireServer("Rules",d4)end)M.replaying=false y.ARrules=d4
local la,lb=0,0 for Xz in(d4:match("butters:([^;]*)")or""):gmatch("[^,]+")do la=la+1 end for XA in(d4:match("crates:([^;]*)")or""):gmatch("[^,]+")do lb=lb+1 end
local A_=la.."/"..lb if E.told~=A_ then E.told=A_ K(("auto roll now stops on %d butters and %d crates"):format(la,lb))end
end function E.tick()if not E.mods()then E.msg="index: the game's butter list cannot be read"return end if H()-E.discAt>30 then E.fetch()end
E.scanWax()if y.Best==4 and H()-(E.stackAt or-100)>60 then E.readStack()end E.compute()if E.on()then E.sync(false)end
local bj={}if y.AutoIndex then bj[#bj+1]=not E.disc and"index: reading..."or(E.nNeed+E.nWax==0 and"index: complete"
or("index: %d to get, %d waxing"):format(E.nNeed,E.nWax))end if y.Best==4 then local hP=0 for XB in pairs(E.best)do hP=hP+1 end
bj[#bj+1]=hP==0 and"upgrades: none better than your stack - stations kept free"or("upgrades: %d butter%s"):format(hP,hP==1 and""or"s")
elseif(y.Best or 0)>0 and E.order[1]then bj[#bj+1]="best: "..ax(E.order[1].k)end if y.BestCrate and E.bestCrateName then bj[#bj+1]="crate: "..E.bestCrateName:gsub("(%l)(%u)","%1 %2")end
if ac.got>0 then bj[#bj+1]="shower: "..ac.got end E.msg=#bj>0 and table.concat(bj," | ")or"index / best: off"
end E.heard={}E.feed={}function E.feedAdd(NX)E.feed[#E.feed+1]=os.date("%H:%M ")..NX if#E.feed>40 then table.remove(E.feed,1)end
end function E.admin(Ba,aT,lc)if Ba~="Effect"then E.feedAdd(tostring(Ba)..(aT~=nil and(": "..tostring(aT):sub(1,80))or""))
return end if aT~="ShowerTaken"and aT~="GoalPoint"then E.feedAdd(tostring(aT))end if aT=="Shower"then ac.add(lc)return end
if aT=="ShowerTaken"then ac.gone(lc)return end if aT=="ShowerClear"then ac.drops={}return end if aT=="WaxGlow"then
local q7=type(lc)=="table"and tonumber(lc.SnapAt)if q7 then E.snapAt=q7 K(("ADMIN: every wax finishes in %ds%s"):format(math.floor(q7-D.srv()),(y.SnapGlaze~=false and y.Teams and y.TeamGlaze~="")and" - glaze team on for it"or""))
end return end aT=tostring(aT)dB("Admin "..aT)if aT~="GoalPoint"and H()-(E.heard[aT]or-100)>30 then E.heard[aT]=H()
K("ADMIN: "..aT)end end ac.drops,ac.tried,ac.got,ac.miss={},{},0,0 function ac.add(q8)if type(q8)~="table"or type(q8 .Pieces)~="table"then return end
for XC,bC in pairs(q8 .Pieces)do if type(bC)=="table"and bC.Id~=nil and bC.Position~=nil then ac.drops[bC.Id]={id=bC.Id,butter=tostring(bC.Butter or"?"),rar=tostring(bC.Rarity or"?"),star=bC.Star==true,
pos=bC.Position,opens=tonumber(bC.OpensAt)or 0,ends=tonumber(bC.ExpiresAt)or 0}end end end function ac.gone(hQ)
if type(hQ)~="table"or hQ.Id==nil then return end ac.drops[hQ.Id]=nil if tonumber(hQ.UserId)==D.uid then ac.mine=hQ.Id end
end function ac.pick()local q9=D.srv()local q_,Bb for Bc,d5 in pairs(ac.drops)do if q9>=d5 .ends-0.3 then ac.drops[Bc]=nil
elseif q9>=d5 .opens-0.2 and(ac.tried[Bc]or 0)<3 then local Bd=(a3(d5 .butter)and 1e6 or 0)+(d5 .star and 1e5 or 0)+E.rank(d5 .rar)*100-(d5 .ends-q9)
if not q_ or Bd>Bb then q_,Bb=d5,Bd end end end return q_ end function ac.due()return y.Shower and j.running and next(ac.drops)~=nil and not al()and ac.pick()~=nil
end function ac.grab()local bk,ra=ac.pick(),aH()if not(bk and ra)then return end ac.tried[bk.id]=(ac.tried[bk.id]or 0)+1
if o.hold then pcall(o.unpin,true)end a5(ra,bk.pos+Vector3 .new(0,eV(ra)+0.5,0))aF(function()return ac.mine==bk.id or al()~=nil or not ac.drops[bk.id]end,1.5)
if ac.mine==bk.id or al()then ac.got,ac.drops[bk.id]=ac.got+1,nil K(("GRABBED %s [%s]%s from the admin shower"):format(ax(aa(bk.butter)),bk.rar,bk.star and" (star)"or""))
elseif not ac.drops[bk.id]then ac.miss=ac.miss+1 end end local d6 local function Be()if j.capHit then if y.AutoStart and H()-(j.capAt or 0)>300 then
j.capHit,j.placeFails=false,0 K("trying again after being stopped for 5 minutes")d6(true,true)else return nil,j.capMsg,"bad"
end end if j.busy then return nil,j.busyText,"ok"end if not aH()then return nil,"waiting for character","wait"end
if not j.plot or not j.plot.Parent then j.plot,j.padPart,j.sellSpot=dw(),nil,nil if not j.plot then return nil,"own plot not found yet","wait"end
end if not E.any()then return nil,"nothing ticked - pick a butter in the BUTTERS tab","bad"end local rb,Bf=gi()
local d7=al()if d7 then local cX=ax(aa(d7))if E.isLimited(d7)and not E.limitedHere()then return nil,("holding %s - Limited butters go to %s, never waxed or sold here"):format(cX,y.MainAccount),"wait"
end if not a3(d7)and not E.isLimited(d7)then local rc=(am.gift and aa(am.gift)==aa(d7)and H()-am.giftAt<600)and"gift"or"not ticked"
if not y.SellJunk then return nil,("holding %s (%s) - selling is off"):format(cX,rc),"bad"end if j.sellFails>=3 then
return nil,("holding %s (%s) - selling is not working, tap SELL"):format(cX,rc),"bad"end return"sell",("selling %s (%s)"):format(cX,rc),"warn"
end if y.NoWax and not(type(y.WaxOk)=="table"and y.WaxOk[aa(d7)])then return nil,("holding %s - no waxing on this account (it is given away)"):format(cX),"wait"end
if rb<1 then return nil,("holding %s - 0 free stations"):format(cX),"wait"end if J.glazeSoon()then return nil,("holding %s - glaze team is on for a wax that is finishing, placing right after"):format(cX),"wait"end
return"place",("waxing %s (%d free)"):format(cX,rb),"ok"end j.holding=false if y.Crates and not A.waiting and H()-(A.scanAt or 0)>1 and H()>(A.quietUntil or 0)then
A.scanAt=H()local rd=j.plot:FindFirstChild("CrateStand")if rd then for XD,hR in ipairs(rd:GetDescendants())do
if hR:IsA("ProximityPrompt")and hR.Enabled and n8(hR)then local cl=hR.ObjectText if cl==""then cl=eM(rd,"TitleLabel")or""end
if cl~=""and W.wanted(cl)then local NY=b5(cl):gsub("crate$","")local Bg for Bh in pairs(ab.members)do if b5(Bh)==NY then Bg=Bh end end
A.waiting,A.at,A.title,A.prompt=true,H(),cl,hR A.data={name=(cl:gsub("%s","")),rarity=Bg,title=cl}K(cl.." found waiting on your stand")
end break end end end end local Bi=W.wanted(A.data and A.data.name)or W.wanted(A.title)if y.Crates and(A.on or A.waiting)and Bi then
local bD=A.title if H()<(A.ignoreUntil or 0)then return nil,("%s - its buttons do not respond to me, press Open yourself"):format(bD),"bad"
end if A.on then if j.crateFails>=3 then A.ignoreUntil,j.crateFails=H()+120,0 K("could not press the "..bD.." buttons 3 times - leaving it to you for 2 min")
return nil,("%s window open - press Open yourself"):format(bD),"bad"end if H()-A.lastFail<8 then return nil,("%s window open - could not press its buttons"):format(bD),"bad"
end if A.byYou and H()-A.openedAt<60 then return nil,("%s window is yours - tap Open or Discard (I step in after %ds)"):format(
bD,math.ceil(60-(H()-A.openedAt))),"idle"end return"cratesmart",("opening %s"):format(bD),"ok"end if A.at and H()-A.at>A.GIVEUP then
return"cratedrop",("%s could not be opened for %d min - discarding it so rolling goes on"):format(bD,math.floor(A.GIVEUP/60)),"bad"
end if A.summonFails>=3 then if H()-A.lastFail<45 then return nil,("%s waiting - could not open it (trying again in %ds)"):format(bD,
math.ceil(45-(H()-A.lastFail))),"bad"end A.summonFails,A.nearFails,A.prompt=0,0,nil K("trying the "..bD.." again")
end if H()-A.lastFail<8 then return nil,("%s waiting - retrying shortly"):format(bD),"wait"end return"cratesmart",("%s waiting - opening it%s"):format(bD,(A.learned and A.learned.mode~="window")and" directly"or""),"ok"
end if(A.on or A.waiting)and not Bi then local Bj=A.title..tostring(A.rolledAt)if A.told~=Bj then A.told=Bj K(A.title.." is not ticked - leaving it to the game")
end end if A.rolled and not A.waiting and H()-A.rolledAt<6 and W.wanted(A.rolled)then return nil,A.rolled.." rolled - waiting for it to land","wait"
end if rb<1 then j.matchSince=nil return nil,("0 free stations (%d/%d busy) - waiting for wax"):format(Bf,Bf),"wait"
end local rf=iZ()if not rf then return nil,"BuyPrompt of RolledSquishyPlaceHolder missing","bad"end local fn=b9()
if fn and wt(fn.name)then j.matchSince=nil if not y.Crates then return nil,("%s on the pad - crate opening is off"):format(fn.name),"idle"end
if H()-A.lastFail<8 then return nil,("%s on the pad - could not open it"):format(fn.name),"bad"end if not wM()then return nil,("%s rolled - waiting for it to land on the stand"):format(fn.name),"wait"end
return"cratewin",("%s on the pad - opening its window"):format(fn.name),"ok"end local cY=nP()if cY.state~="match"then
j.matchSince=nil if cY.state=="skip"and not rf.Enabled then return nil,cY.text.." (sold out)","idle"end return nil,cY.text,cY.level
end if not rf.Enabled then j.matchSince=nil return nil,"target on pad but Buy is off","wait"end local fo=H()if fo<j.noCashUntil then
local Bk,NZ=cE()if Bk then return nil,("cash short: have $%s, price ~$%s"):format(aS(Bk),aS(NZ)),"bad"end return nil,(cE()and"cash short - have $%s, retry in %ds"or"buy did not go through - have $%s, again in %ds"):format(
aS(bw()),math.ceil(j.noCashUntil-fo)),cE()and"bad"or"wait"end if fo-j.lastBuyAt<y.BuyGap then return nil,"cooldown after last buy","wait"end
do local Bl,Bm=cE()if Bl then j.noCashUntil=fo+8 return nil,("cash short: have $%s, price %s - not buying"):format(aS(Bl),Bm==math.huge and"unreadable"or("~$"..aS(Bm))),"bad"
end end j.matchSince=j.matchSince or fo local Bn=fo-j.matchSince if Bn<y.Confirm then return nil,("confirming %s (%.2fs)"):format(cY.shown,Bn),"ok"end
return"buy",("buying %s via %s"):format(cY.shown,cY.src),"ok"end o.DEPTH=11 function o.pinTick()local Bo=o.hold
if not Bo then return end local rg=O.Character local rh=rg and rg:FindFirstChild("HumanoidRootPart")if not rh then return end
rh.CFrame=Bo rh.AssemblyLinearVelocity=Vector3 .new(0,0,0)for XE,ld in ipairs(rg:GetChildren())do if ld:IsA("BasePart")and ld.CanCollide then o.noclip[ld]=true ld.CanCollide=false end
end end o.noclip=setmetatable({},{__mode="k"})function o.pin(N0,Bp)o.hold=N0 if Bp then o.surface=Bp end end function o.unpin(N1)
if not o.hold then return end o.hold=nil for Bq in pairs(o.noclip)do pcall(function()if Bq.Parent then Bq.CanCollide=true end end)end
o.noclip=setmetatable({},{__mode="k"})local Br=aH()if Br and o.surface and not N1 then a5(Br,o.surface.Position,o.surface.Position+o.surface.LookVector)
ar(0.1)end end function o.home()local cm,Bs=j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder"),aH()
if not(cm and cm:IsA("BasePart")and Bs)then return nil end local Bt=uV()or cm.Position local le=Vector3 .new(Bt.X-cm.Position.X,0,Bt.Z-cm.Position.Z)
le=le.Magnitude>0.1 and le.Unit or Vector3 .new(0,0,1)local lf=cm.Position+le*6 local Bu=jC(lf.X,cm.Position.Y,lf.Z,{cm})
return CFrame.new(lf.X,(Bu and Bu.Y or cm.Position.Y)+eV(Bs),lf.Z)end function o.ground(N2,Bv,N3)local ri,rj={O.Character},nil
for XF=1,12 do local rk=RaycastParams.new()rk.FilterType=Enum.RaycastFilterType.Exclude rk.FilterDescendantsInstances=ri
local lg=aw:Raycast(Vector3 .new(N2,Bv,N3),Vector3 .new(0,-2000,0),rk)if not lg then break end rj,Bv=lg,lg.Position.Y-0.05
ri[#ri+1]=lg.Instance end return rj and rj.Position.Y end function o.parkHome()local rl=o.home()if not rl then return false end
local fp=rl.Position local N4=o.ground(fp.X,fp.Y+300,fp.Z)or(fp.Y-3)o.pin(CFrame.new(fp.X,N4-8,fp.Z),rl)return true
end o.GHOST={[0]={"GHOST: OFF","G: OFF"},{"GHOST: HELPS ONLY","G: HELP"},{"GHOST: FULL","G: FULL"}}function o.ghostMode()return y.Ghost and 2 or(y.GhostHelps and 1 or 0)end
function o.setGhost(lh)y.Ghost,y.GhostHelps=lh==2,lh==1 if lh<2 then task.spawn(function()while j.busy do ar(0.1)end
if o.ghostMode()<2 and o.hold and not N.home then pcall(o.unpin)end end)end o.paintGhost()K("ghost: "..o.GHOST[lh][1]:sub(8):lower())
end function o.cycleGhost()o.setGhost((o.ghostMode()+1)%3)end function o.parkTick()if not(y.Ghost and j.running)or o.hold or j.busy then return end
local N5=aH()if not N5 or P.seat()then return end o.parkHome()end P.n,P.fails,P.nextAt,P.msg,P.lost=0,0,0,"no campfire right now",0
function P.uid()local N6,N7=pcall(function()return O.UserId end)return N6 and N7 or 0 end function P.seat()local Bw=aw:FindFirstChild("NightSeats")
if Bw then for XG,rm in ipairs(Bw:GetChildren())do if rm.Name=="LogSeat"and rm:GetAttribute("Occupant")==P.uid()then return rm end
end end local Bx=O.Character local By=Bx and Bx:FindFirstChildOfClass("Humanoid")local rn=By and By.SeatPart return(rn and rn.Name=="LogSeat")and rn or nil
end function P.logs()local Bz=aw:FindFirstChild("NightSeats")local ro,rp={},{}for XH,d8 in ipairs(Bz and Bz:GetChildren()or{})do
local rq=d8 .Name=="LogSeat"and d8:FindFirstChildOfClass("ProximityPrompt")if rq then ro[#ro+1]=d8 local rr=d8:GetAttribute("Occupant")
local N8=(rr~=nil and rr~=0 and rr~="")or(d8:IsA("Seat")and d8 .Occupant~=nil)if not N8 and rq.Enabled then rp[#rp+1]={st=d8,p=rq}end
end end return ro,rp end function P.due()if not(y.Campfire and j.running)or H()<P.nextAt then return false end
local N9=aw:FindFirstChild("NightSeats")if not N9 then if P.wasOn then P.wasOn,P.fails,P.lost=false,0,0 end P.msg="no campfire now (weather events)"
return false end P.wasOn=true if P.seat()then P.sitAt=P.sitAt or H()P.msg=("at the campfire: +%s%% cash (jobs that walk wait)"):format(tostring(O:GetAttribute("CampfireBoost")or"?"))
return false end if P.sitAt then P.lost,P.sitAt=P.lost+1,nil if P.lost>=4 then P.nextAt,P.msg=H()+600,"kept losing the seat - leaving the campfire for 10 min"
K(P.msg)return false end end return true end function P.sit()local N_,hS=aw:FindFirstChild("NightSeats"),aH()
if not N_ or not hS then return end local li,hT=P.logs()if#li==0 then local Oa=aw:FindFirstChild("NightCampfire")
local Ob,rs=pcall(function()return Oa:GetPivot().Position end)if not Ob then P.nextAt,P.msg=H()+10,"the campfire is not loaded yet"return end
o.unpin(true)pcall(function()O:RequestStreamAroundAsync(rs,3)end)a5(hS,rs+Vector3 .new(0,3,9),rs)aF(function()li,hT=P.logs()return#li>0 end,6)
if#li==0 then P.nextAt,P.msg=H()+15,"the campfire's logs did not load - trying again soon"return end end local BA=hS.HumanoidRootPart.Position
if#hT==0 then P.nextAt,P.msg=H()+10,"the campfire is full - waiting for a log"return end table.sort(hT,function(Oc,Od)return(Oc.st.Position-BA).Magnitude<(Od.st.Position-BA).Magnitude end)
local rt,Oe=hT[1].st,hT[1].p o.unpin(true)local fq=rt:IsA("BasePart")and rt.CFrame or CFrame.new(rt:GetPivot().Position)
a5(hS,fq.Position+fq.LookVector*2+Vector3 .new(0,2.5,0),fq.Position)ar(0.25)local Of=gB(Oe,function()return P.seat()~=nil end)
if not Of then a5(hS,fq.Position+Vector3 .new(0,2,0),fq.Position+fq.LookVector)aF(function()return P.seat()~=nil end,1.5)
end if P.seat()then P.n,P.fails,P.sitAt=P.n+1,0,H()K(("SAT at the campfire (+%s%% cash)"):format(tostring(O:GetAttribute("CampfireBoost")or"?")))
else P.fails=P.fails+1 P.nextAt=H()+(P.fails>=3 and 60 or 5)P.msg="could not sit at the campfire"..(P.fails>=3 and" - trying again in a minute"or"")
if P.fails<=3 then K(P.msg)end end end Q.msg,Q.nextAt,Q.at,Q.pulls,Q.claims,Q.pullLeft,Q.collectLeft,Q.events="",0,0,0,0,0,0,{}
function Q.refresh()Q.at=H()local ru=aq:FindFirstChild("Remotes")if not ru then return end local hU,rv,fr=0,0,{}
local BB,fs=pcall(function()return ru.ClanRequest:InvokeServer("state")end)if BB and type(fs)=="table"and type(fs.data)=="table"then fs=fs.data end
local BC=BB and type(fs)=="table"and fs.tasks for XI,cZ in ipairs(BC and BC.list or{})do if not cZ.done and cZ.kind=="pull"then hU=math.max(hU,(cZ.goal or 0)-(cZ.progress or 0))end
if not cZ.done then fr[#fr+1]=("%s %d/%d"):format(tostring(cZ.text),cZ.progress or 0,cZ.goal or 0)end end Q.events={}
for XJ,ft in ipairs(ru:GetChildren())do if ft:IsA("RemoteFunction")and ft.Name:match("^%u%a+Action$")and ft.Name~="CrateAction"and ft.Name~="AutoRollAction"then
local Og,hV=pcall(function()return ft:InvokeServer("state")end)if Og and type(hV)=="table"and hV.live==true and type(hV.quests)=="table"then
Q.events[#Q.events+1]={r=ft,st=hV}for XK,bl in ipairs(hV.quests)do if not bl.done and bl.kind=="pull"then hU=math.max(hU,(bl.goal or 0)-(bl.progress or 0))end
if not bl.done and bl.kind=="collect"then rv=math.max(rv,(bl.goal or 0)-(bl.progress or 0))end if not bl.done then fr[#fr+1]=("%s %d/%d"):format(tostring(bl.text),bl.progress or 0,bl.goal or 0)end
end end end end Q.pullLeft,Q.collectLeft=hU,rv Q.msg=#fr>0 and("open: "..table.concat(fr,", "))or"all quests done for today"
end function Q.claim()for XL,hW in ipairs(Q.events)do local BD=hW.r.Name:gsub("Action$","")for XM,fu in ipairs(hW.st.quests)do
if fu.done and not fu.claimed then local Oh,BE=pcall(function()return hW.r:InvokeServer("claimQuest",fu.id)end)
if Oh and not(type(BE)=="table"and BE.ok==false)then Q.claims=Q.claims+1 K(("CLAIMED %s quest: %s (+%s)"):format(BD,tostring(fu.text),tostring(fu.points or fu.treats or"?")))
end ar(0.4)end end if hW.st.bonusReady==true then local Oi=pcall(function()return hW.r:InvokeServer("claimBonus")end)
if Oi then K(("CLAIMED %s daily quest bonus"):format(BD))end ar(0.4)end end end function Q.tick()if not(y.Quests and j.running)then
if Q.arPaused then Q.resume("quests switched off")end return end if H()-Q.at<(Q.pullLeft>0 and 20 or 90)then return end
Q.refresh()pcall(Q.claim)if Q.pullLeft<=0 and Q.arPaused then Q.resume("lever quests done")end end function Q.pullDue()
return y.Quests and j.running and Q.pullLeft>0 and H()>=Q.nextAt and not M.busy end function Q.lever()local BF=j.plot and j.plot:FindFirstChild("Lever")
local rw=BF and BF:FindFirstChild("Wheel")return rw and rw:FindFirstChildWhichIsA("ProximityPrompt"),rw end function Q.resume(Oj)
Q.arPaused=false if Q.arWas then Q.arWas=false y.AutoRoll=true task.spawn(M.apply,Oj)end end function Q.pull()
local hX,rx=Q.lever()if not hX or not rx or not rx:IsA("BasePart")then Q.nextAt,Q.msg=H()+300,"your lever was not found"return end
if not Q.arPaused then Q.arPaused=true Q.arWas=y.AutoRoll if y.AutoRoll then y.AutoRoll=false M.apply("pulling the lever for a quest",true)
if M.isOn()then Q.nextAt=H()+30 return end end K(("QUEST: pulling the lever %d times (Auto Roll's own pulls do not count)"):format(Q.pullLeft))
end if not hX.Enabled then Q.nextAt=H()+1 return end dF(rx,hX)Q.asked=nil if not(type(fireproximityprompt)=="function"and pcall(fireproximityprompt,hX))then wg(hX)end
Q.pulls=Q.pulls+1 Q.pullLeft=Q.pullLeft-1 ar(0.6)if Q.asked then Q.nextAt=H()+600 K(("QUEST: the game asks before rolling away your %s - not pulling for 10 min"):format(tostring(Q.asked)))
Q.resume("a butter the game wants kept is on the pad")return end Q.nextAt=H()+2.5 if Q.pullLeft<=0 then Q.at=0 end
end N.skip,N.skipN,N.n,N.calls,N.fails,N.nextAt,N.msg,N.tries={},0,0,0,0,0,"off",{}function N.can(c0,Ok)local ry=c0:GetAttribute("PourOwner")
if type(ry)~="number"or ry==D.uid or not c0:GetAttribute("HasSquishy")then return false end if c0:GetAttribute("PourLong")~=true or c0:GetAttribute("PourFull")==true then return false end
local rz=c0:GetAttribute("PourId")if rz==nil or N.skip[rz]then return false end local BG,rA,Ol=c0:GetAttribute("Helpers"),0,tostring(D.uid)
if type(BG)=="string"then for Om in BG:gmatch("[^,%s]+")do rA=rA+1 if Om==Ol then return false end end end if rA>=6 then return false end
local lj=J.left(c0)if not lj then local BH=tonumber(c0:GetAttribute("PourEnd"))lj=BH and(BH-Ok)end if not lj or lj<=75 then return false end
local rB=game:GetService("Players"):GetPlayerByUserId(ry)if not rB or rB:GetAttribute("WaxHelpOff")==true then return false end
return true,rB,rz end function N.list()local rC,On={},D.srv()local BI=aw:FindFirstChild("Plots")for XN,BJ in ipairs(BI and BI:GetChildren()or{})do
local BK=BJ~=j.plot and BJ:FindFirstChild("WaxStations")for XO,rD in ipairs(BK and BK:GetChildren()or{})do local Oo,Op,Oq=N.can(rD,On)
local rE=Oo and rD:FindFirstChild("SquishyPlaceHolder")if rE and rE:IsA("BasePart")then rC[#rC+1]={st=rD,p=Op,id=Oq,part=rE}end
end end return rC end function N.due()local BL=(y.MemLimit or 0)>0 and math.floor(y.MemLimit*0.72)or 900 if y.Help and j.running and H()>=N.nextAt and(o.mem or 0)>BL then
N.nextAt,N.msg=H()+30,("paused - memory %d MB > %d MB (helps load other bases)"):format(o.mem,BL)return false
end return y.Help and j.running and H()>=N.nextAt end function N.skipIt(BM,BN)N.skip[BM],N.skipN=BN,N.skipN+1
if N.skipN>600 then N.skip,N.skipN,N.tries={[BM]=BN},1,{}end end function N.goHome()local lk,c1=aH(),N.home N.home=nil
if not(lk and c1)then return end if y.Ghost and not P.seat()then o.unpin(true)if not o.parkHome()then pcall(a5,lk,c1 .Position,c1 .Position+c1 .LookVector)end
elseif o.hold or(lk.HumanoidRootPart.Position-c1 .Position).Magnitude>20 then o.unpin(true)pcall(a5,lk,c1 .Position,c1 .Position+c1 .LookVector)
end end function N.step()local rF,hY=N.list(),aH()if#rF==0 or not hY then N.nextAt=H()+15 N.msg=("helped %d waxes here%s | none to help right now"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")
N.goHome()return end local BO=hY.HumanoidRootPart local BP=BO.Position table.sort(rF,function(Or,Os)return(Or.part.Position-BP).Magnitude<(Os.part.Position-BP).Magnitude end)
local bE=rF[1]N.home=N.home or(o.hold and o.surface)or BO.CFrame local c2=bE.part local hZ=(c2 .Position+bE.st:GetPivot().Position)/2
local ll=N.tries[bE.id]or 0 if(y.Ghost or y.GhostHelps)and ll==0 and not P.seat()then o.pin(c2 .CFrame,N.home)
else o.unpin(true)local rG=ll==0 and jC(hZ.X,c2 .Position.Y,hZ.Z,{c2})if rG and math.abs(rG.Y-c2 .Position.Y)<8 then
a5(hY,Vector3 .new(hZ.X,rG.Y+eV(hY),hZ.Z),c2 .Position)else a5(hY,c2 .Position+Vector3 .new(0,c2 .Size.Y/2+3,0),hZ)
end end ar(0.3)local h0=aq:FindFirstChild("Remotes")h0=h0 and h0:FindFirstChild("ClanRequest")if not h0 then N.nextAt,N.msg=H()+60,"the game's help remote is missing"return end
local lm,cn=pcall(function()return h0:InvokeServer("help",bE.st:GetAttribute("PourOwner"),tonumber(bE.st.Name))end)
if lm and type(cn)=="table"and cn.ok then N.n,N.fails=N.n+1,0 N.skipIt(bE.id,"helped")K(("HELPED %s's wax (station %s)"):format(bE.p.DisplayName,bE.st.Name))
N.msg=("helped %d waxes here%s"):format(N.n,N.calls>0 and(", "..N.calls.." for the guild")or"")elseif lm and type(cn)=="table"and tostring(cn.reason or""):lower():find("walk up",1,true)and ll<2 then
N.tries[bE.id]=ll+1 N.nextAt=H()+0.3 elseif lm and type(cn)=="table"and tostring(cn.reason or""):lower():find("moment",1,true)then
N.waits=(N.waits or 0)+1 N.nextAt=H()+1.6 else local BQ=(lm and type(cn)=="table"and tostring(cn.reason or"refused"))or("error: "..tostring(cn))
N.skipIt(bE.id,BQ)N.fails=N.fails+1 if N.fails<=3 then K(("help refused for %s's wax: %s"):format(bE.p.DisplayName,BQ))end
if N.fails>=5 then N.fails,N.nextAt,N.msg=0,H()+60,"the server keeps refusing helps - trying again in a minute"
N.goHome()end end N.nextAt=math.max(N.nextAt,H()+1.2)end function N.onCall(co)if not y.HelpGuild or type(co)~="table"or co.p~="help"or co.mine or co.u==D.uid or not co.u then return end
task.delay(1+math.random()*2,function()if not(j.alive and y.HelpGuild)then return end local h1=aq:FindFirstChild("Remotes")
h1=h1 and h1:FindFirstChild("ClanRequest")if not h1 then return end local BR,h2=pcall(function()return h1:InvokeServer("callHelp",co.u)end)
local BS=tostring(co.n or co.un or co.u)if BR and type(h2)=="table"and h2 .ok then N.calls=N.calls+1 K(("HELPED guildmate %s's wax from here (their call)"):format(BS))
else K(("guild call from %s: %s"):format(BS,(BR and type(h2)=="table"and tostring(h2 .reason or"refused"))or tostring(h2)))
end end)end local function a0(Ot,BT,...)if j.busy then return end j.busy,j.busyText=true,Ot if o.hold and BT~=N.step then pcall(o.unpin)end
local Ou=j.gen local Ov,BU=pcall(BT,...)if j.gen~=Ou then return end j.busy,j.busyText=false,""if not Ov and BU~=m4 then K("ERR "..tostring(BU))end
end local function Ow()if y.Campfire and P.seat()then if A.at and P.tickAt then A.at=A.at+(H()-P.tickAt)end P.tickAt=H()
P.due()j.reason,j.level=P.msg,"ok"return end P.tickAt=nil local bm,Ox,Oy=Be()j.reason,j.level=Ox,Oy if bm=="place"then a0("waxing...",J.place)
elseif bm=="crate"then a0("opening crate...",e0,true)elseif bm=="cratesmart"then a0("opening crate...",A.smart)
elseif bm=="cratewin"then a0("opening the crate window...",n_)elseif bm=="nocrate"then a0("discarding crate...",e0,false)
elseif bm=="cratedrop"then a0("discarding a crate that would not open...",A.drop)elseif bm=="sell"then a0("selling...",qA)
elseif bm=="buy"then a0("buying...",wj,false)elseif not bm and not j.matchSince and ac.due()then a0("grabbing a butter from the admin shower...",ac.grab)
elseif not bm and not j.matchSince and P.due()then a0("sitting at the campfire...",P.sit)elseif not bm and not j.matchSince and Q.pullDue()and not al()and not(b9()and a3(b9().name))then
a0("pulling the lever for a quest...",Q.pull)elseif y.Collect and not j.matchSince and H()-j.lastCollect>=(Q.collectLeft>0 and y.Quests and math.min(y.Every,15)or y.Every)then
a0("collecting money...",Nt)elseif not bm and not j.matchSince and N.due()then a0("helping a wax...",N.step)elseif N.home and not y.Help then
a0("coming back...",N.goHome)elseif not j.busy then o.parkTick()end end function d6(ln,Oz)if ln==j.running then return end
j.running=ln if not Oz then y.AutoStart=ln end if ln then j.capHit,j.placeFails,j.cashFails,j.sellFails,j.crateFails=false,0,0,0,0
A.lastFail,A.summonFails,A.ignoreUntil=0,0,0 j.noCashUntil,j.matchSince=0,nil j.lastCollect=H()j.plot=dw()or j.plot
K("START")else j.reason="stopped"K("STOP")end end do local bT=eR(aD.auto)if bT==nil then bT=eR(aD.autoOld)end
if type(bT)=="string"then bT=bT:gsub("%s+$","")if bT~=""then j.autoload=bT local OA=nI(bT)K(OA and("loaded config "..bT)or("config "..bT.." could not be loaded"))
end end end local function ah(OB,OC,OD)return Color3 .fromRGB(OB,OC,OD)end local z={win=ah(28,27,25),side=ah(22,21,19),surf=ah(40,39,35),ctl=ah(54,52,47),ctl2=ah(68,65,57),
well=ah(23,22,20),hair=ah(49,47,43),t1=ah(246,243,236),t2=ah(185,180,168),t3=ah(151,146,134),butter=ah(255,214,90),butterLow=ah(233,188,63),slice=ah(255,231,154),sliceLow=ah(241,205,103),
ink=ah(43,33,6),cream=ah(168,159,137),other=ah(104,99,87),good=ah(143,214,160),warn=ah(245,174,99),bad=ah(247,138,123),black=ah(0,0,0),markOn=ah(169,134,42),markOff=ah(74,71,63),none=ah(185,190,201),
}z.bg,z.panel,z.panel2,z.raise,z.lit,z.line=z.win,z.surf,z.ctl,z.ctl,z.ctl2,z.hair z.text,z.dim,z.faint,z.accent,z.accent2,z.info,z.white=z.t1,z.t2,z.t3,z.butter,z.cream,z.cream,z.t1
local h3={Common=z.none,Rare=ah(106,169,255),Epic=ah(185,137,255),Legendary=ah(255,201,74),Mythic=ah(255,111,165),Celestial=ah(147,169,255),Divine=ah(255,155,87),Dream=ah(232,213,142),
Limited=ah(255,107,114),Exotic=ah(95,224,203),Cosmic=ah(160,143,255),["Sugar Rush"]=ah(255,118,216),Picnic=ah(255,108,96),Dotonbori=ah(80,226,255),
}local as={x=Enum.Font.GothamBold,b=Enum.Font.GothamBold,m=Enum.Font.GothamMedium,r=Enum.Font.Gotham,mono=Enum.Font.Code}
local c={shown=setmetatable({},{__mode="k"}),was=setmetatable({},{__mode="k"}),sw=setmetatable({},{__mode="k"}),
ord=setmetatable({},{__mode="k"}),nameOf=setmetatable({},{__mode="k"}),ic=setmetatable({},{__mode="k"}),kit=45,small=0,tabsAll={},
built={},conns={},locks={},lazy={},def={},pages={},paint={},gone={},lit={},tab="farm"}c.KIND={title={"b",24},num={"b",26},now={"b",19},sec={"b",18},bodyb={"b",17},body={"m",17},
smallb={"b",16},smallm={"m",16},small={"r",16},tinym={"m",15},tiny={"r",15}}c.face="BuilderSans"if not pcall(function()
local BV,BW,BX,BY=Enum.Font.BuilderSansExtraBold,Enum.Font.BuilderSansBold,Enum.Font.BuilderSansMedium,Enum.Font.BuilderSans
if not(BV and BW and BX and BY)then error("none")end as.x,as.b,as.m,as.r=BV,BW,BX,BY end)then c.face="Gotham"
for XP,BZ in pairs(c.KIND)do BZ[2]=math.max(12,math.floor(BZ[2]*0.83+0.5))end end pcall(function()local B0=Enum.Font.RobotoMono if B0 then as.mono=B0 end end)
pcall(function()local B1="rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
c.iconR,c.iconB=Font.new(B1,Enum.FontWeight.Regular),Font.new(B1,Enum.FontWeight.Bold)end)pcall(function()c.TS=game:GetService("TweenService")end)
local function V(OE,OF,OG)local OH,rH=pcall(Instance.new,OE)if not OH then j.uiErrs=j.uiErrs+1 return nil end
for OI,OJ in pairs(OF)do if not pcall(function()rH[OI]=OJ end)then j.uiErrs=j.uiErrs+1 end end rH.Parent=OG return rH
end function c.put(fv,rI)if not fv or c.shown[fv]==rI then return end c.shown[fv]=rI fv.Text=rI if c.sw[fv]then c.skin(fv)end
end function c.prop(h4,fw,rJ,lo)if not h4 then return end local h5=c.was[h4]if not h5 then h5={}c.was[h4]=h5 end
if lo==nil then lo=rJ end if h5[fw]==lo then return end h5[fw]=lo if c.anim and c.anim>0 and c.TS and(fw=="Position"or fw=="BackgroundTransparency")then
c.anim=c.anim-1 local OK=pcall(function()c.TS:Create(h4,TweenInfo.new(0.12),{[fw]=rJ}):Play()end)if OK then return end
end h4[fw]=rJ end function c.fresh(B2)for XQ,OL in ipairs(c.conns[B2]or{})do pcall(function()OL:Disconnect()end)end
c.conns[B2]={}end function c.on(OM,ON)local rK=OM:Connect(ON)if c.scope then table.insert(c.conns[c.scope],rK)else aA(rK)end
return rK end function c.lockOf(OO)local B3=c.nameOf[OO]return B3 and c.locks[B3]or nil end local function ad(B4,OP)
c.on(B4 .MouseButton1Click,function()local B5=c.lockOf(B4)if B5 then c.toast(B5,"lock")return end OP()end)end
c.SIZES={Compact={640,460},Normal={760,540},Large={760,540}}local lp=aw.CurrentCamera local function rL()local OQ,lq=pcall(function()return lp and lp.ViewportSize end)
if OQ and lq and lq.X>50 and lq.Y>50 then return lq end end function c.measure()local bn=rL()or{X=1280,Y=800}
local aj={vw=bn.X,vh=bn.Y,scale=1,phone=bn.X<900 or bn.Y<500}if aj.phone then aj.w=math.min(math.clamp(math.floor(bn.X*0.75),math.min(420,bn.X-16),640),bn.X-16)
aj.h=math.clamp(bn.Y-16,200,480)aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.icons,aj.nav=52,48,14,14,10,true,8 else
local B6=c.SIZES[j.winSize]or c.SIZES.Normal aj.w,aj.h=math.min(B6[1],bn.X-24),math.min(B6[2],bn.Y-24)if j.winSize=="Large"then
aj.scale=math.clamp(math.min((bn.X-24)/aj.w,(bn.Y-24)/aj.h),1,1.2)end aj.icons=j.winSize=="Compact"aj.side,aj.top,aj.pad,aj.spad,aj.gap,aj.nav=aj.icons and 52 or 176,56,20,16,12,12
end aj.inner=aj.w-aj.side-2*aj.pad aj.sinner=aj.inner-2*aj.spad c.KIND.title[2],c.KIND.num[2]=aj.phone and 22 or 24,aj.phone and 23 or 26
c.L=aj return aj end c.ADV="2326425455845527313144572639263155355253565253485353262757575745836056626151506363234958487764655465555555636085595954313131403929485249525032535121214721755151525233462951497047494737293757"
function c.wide(B7,OR)local B8,rM=c.KIND[OR]or c.KIND.body,0 for OS=1,#B7 do local lr=B7:byte(OS)-32 rM=rM+((lr>=0 and lr<95)and tonumber(c.ADV:sub(2*lr+1,2*lr+2))or 50)/100
end return math.ceil(rM*B8[2]*(B8[1]=="b"and 1.03 or 1)*(c.face=="Gotham"and 1.32 or 1))end local function af(B9,OT)V("UICorner",{CornerRadius=UDim.new(0,OT or 9)},B9)return B9 end
function c.edge(OU)return V("UIStroke",{Color=z.black,Thickness=1,Transparency=0.65,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},OU)end
function c.pad(OV,B_,Ca,OW,OX)return V("UIPadding",{PaddingLeft=UDim.new(0,B_ or 0),PaddingTop=UDim.new(0,Ca or 0),
PaddingRight=UDim.new(0,OW or B_ or 0),PaddingBottom=UDim.new(0,OX or Ca or 0)},OV)end function c.list(OY,OZ)
return V("UIListLayout",{Padding=UDim.new(0,OZ or 0),SortOrder=Enum.SortOrder.LayoutOrder,FillDirection=Enum.FillDirection.Vertical},OY)
end function c.nextIn(Cb)local Cc=(c.ord[Cb]or 0)+1 c.ord[Cb]=Cc return Cc end function c.box(O0,O1,O2,h6,h7,Cd,Ce)
local Cf=V("Frame",{Position=UDim2 .new(0,O1,0,O2),Size=UDim2 .new(type(h6)=="table"and h6[1]or 0,type(h6)=="table"and h6[2]or h6,
type(h7)=="table"and h7[1]or 0,type(h7)=="table"and h7[2]or h7),BackgroundColor3=Cd or z.surf,BackgroundTransparency=Cd and 0 or 1,BorderSizePixel=0},O0)
if Ce then af(Cf,Ce)end return Cf end function c.tx(O3,O4,O5,O6,O7,O8,O9)local Cg=c.KIND[O5]return V("TextLabel",{Text=O4 or"",Font=as[Cg[1]],TextSize=Cg[2],TextColor3=O6 or z.t1,BackgroundTransparency=1,
BorderSizePixel=0,Position=O7 or UDim2 .new(0,0,0,0),Size=O8 or UDim2 .new(1,0,1,0),TextWrapped=false,TextTruncate=Enum.TextTruncate.AtEnd,TextYAlignment=Enum.TextYAlignment.Center,
TextXAlignment=O9 and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left},O3)end function c.rich(rN)if rN then rN.RichText=true end return rN end
function c.part(O_,Pa,rO)local rP=c.KIND[Pa]return('<font face="%s%s" size="%d" color="rgb(%d,%d,%d)">%s</font>'):format(c.face,rP[1]=="b"and"Bold"or(rP[1]=="m"and"Medium"or""),rP[2],
math.floor(rO.R*255+0.5),math.floor(rO.G*255+0.5),math.floor(rO.B*255+0.5),O_)end function c.icon(Pb,Pc,rQ,Pd,Pe,Pf)
local ls=V("TextLabel",{Text=Pc,TextSize=rQ,TextColor3=Pd,BackgroundTransparency=1,BorderSizePixel=0,Position=Pe,Size=UDim2 .new(0,rQ,0,rQ),Visible=false},Pb)
if ls and c.iconR then ls.Visible=pcall(function()ls.FontFace=Pf and c.iconB or c.iconR end)end return ls end
function c.dotAt(Pg,Ph,Pi,rR,Pj)return c.box(Pg,Ph,Pi,rR or 8,rR or 8,Pj or z.t3,math.ceil((rR or 8)/2))end function c.logo(Ch,Ci,Cj,fy)
local Ck=fy and 22 or 16 c.box(Ch,Ci,Cj,fy and 19 or 14,Ck,z.butter,fy and 5 or 4)c.box(Ch,Ci+(fy and 21 or 16),Cj,fy and 7 or 5,Ck,z.butter,fy and 3 or 2)
end function c.btn(Pk,Cl,aN)aN=aN or{}local Cm=aN.small and"smallb"or"bodyb"local Cn=aN.big and 20 or(aN.small and 12 or 14)
local Co=aN.w or(c.wide(Cl,Cm)+2*Cn+(aN.icon and 26 or 0))local Cp=aN.big and 44 or(aN.small and 32 or 36)local d9=V("TextButton",{Text=Cl,Font=as.b,TextSize=c.KIND[Cm][2],AutoButtonColor=true,BorderSizePixel=0,
BackgroundColor3=aN.kind=="main"and z.butter or z.ctl,BackgroundTransparency=aN.kind=="text"and 1 or 0,TextColor3=(aN.kind=="main"and z.ink)or(aN.kind=="danger"and z.bad)or(aN.kind=="text"and z.t2)or z.t1,
Size=UDim2 .new(0,Co,0,Cp)},Pk)af(d9,aN.big and 11 or 9)if aN.icon then d9 .TextXAlignment=Enum.TextXAlignment.Left
c.pad(d9,Cn+26,0,0,0)c.ic[d9]=c.icon(d9,aN.icon,18,d9 .TextColor3,UDim2 .new(0,-26,0.5,-9))end return d9,Co,Cp
end function c.iconBtn(Pl,rS,Pm,Pn,Cq)local lt=V("TextButton",{Text=c.iconR and""or(rS=="x"and"X"or(rS=="minus"and"-"or"o")),Font=as.b,TextSize=16,TextColor3=z.t2,
Position=UDim2 .new(1,Pm,0,Pn),Size=UDim2 .new(0,32,0,32),BackgroundColor3=z.ctl,BackgroundTransparency=Cq and 0 or 1,
BorderSizePixel=0,AutoButtonColor=true},Pl)af(lt,8)c.ic[lt]=c.icon(lt,rS,18,Cq and z.t1 or z.t2,UDim2 .new(0,7,0,7))
return lt end function c.field(Po,Pp,Pq,Pr,Cr)local lu=V("TextBox",{Text=Pp,PlaceholderText=Pq or"",Size=UDim2 .new(0,Pr,0,36),BackgroundColor3=z.well,BorderSizePixel=0,
Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t1,PlaceholderColor3=z.t3,ClearTextOnFocus=false,TextTruncate=Enum.TextTruncate.AtEnd,
TextXAlignment=Enum.TextXAlignment.Left},Po)af(lu,9)c.pad(lu,12,0,12,0)if Cr then c.tx(lu,Cr,"small",z.t3,nil,nil,true)end
return lu end function c.put2(Cs,Ps)local Pt,Pu=pcall(function()return Cs:IsFocused()end)if not(Pt and Pu)then c.put(Cs,Ps)end
end function c.commit(bo,Pv,rT)c.on(bo.FocusLost,function()if c.lockOf(bo)then c.shown[bo]=nil c.put(bo,rT())return end
local Pw,Px=Pv(bo.Text)c.shown[bo]=nil if Pw then c.put(bo,rT())c.saveSoon()return end c.toast(Px or"That is not a number I can use","warn")
bo.TextColor3=z.bad task.delay(0.8,function()if j.alive and bo.Parent then bo.TextColor3=z.t1 c.shown[bo]=nil c.put(bo,rT())end
end)end)end function c.sect(Ct,Cu,Cv)local Cw=V("Frame",{Size=UDim2 .new(1,0,0,26),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(Ct)},Ct)
local rU=c.wide(Cu,"sec")+8 c.tx(Cw,Cu,"sec",z.t1,UDim2 .new(0,0,0,7),UDim2 .new(0,rU,0,19))if Cv then return c.tx(Cw,Cv,"tiny",z.t2,UDim2 .new(0,rU,0,9),UDim2 .new(1,-rU,0,16),true)end
end function c.surf(Cx,Py,Pz)local lv=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.surf,BorderSizePixel=0,
LayoutOrder=c.nextIn(Cx)},Cx)af(lv,12)c.list(lv,Pz)c.pad(lv,c.L.spad,Py or 4)return lv end function c.plain(Cy,PA,rV)
local Cz=V("Frame",{Size=UDim2 .new(1,0,0,PA),BackgroundColor3=rV or z.win,BackgroundTransparency=rV and 0 or 1,BorderSizePixel=0,
LayoutOrder=c.nextIn(Cy)},Cy)if rV then af(Cz,12)end return Cz end function c.hair(PB,PC)if PC>1 then c.box(PB,0,0,{1,0},1,z.hair)end end
function c.note(PD,PE,rW,PG)local rX=c.plain(PD,18)local PH=rW and c.icon(rX,rW,16,z.t3,UDim2 .new(0,c.L.spad,0,1))or c.dotAt(rX,c.L.spad,5,8,PG or z.t3)
return c.tx(rX,PE,"small",z.t2,UDim2 .new(0,c.L.spad+17+(rW and 8 or 0),0,0),UDim2 .new(1,-(2*c.L.spad+17),1,0)),PH
end function c.kvRow(CA,PI,d_)local CB=c.nextIn(CA)local rY=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=CB},CA)c.hair(rY,CB)d_=d_ or 104 local CC=d_>0 and c.tx(rY,PI,"smallm",z.t1,UDim2 .new(0,0,0,9),UDim2 .new(0,d_,0,16))or nil
if not CC then d_=-12 end local fz=c.tx(rY,"","small",z.t2,UDim2 .new(0,d_+12,0,0),UDim2 .new(1,-(d_+12),0,34))
fz.AutomaticSize,fz.TextWrapped,fz.TextTruncate,fz.TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
c.pad(fz,0,9,0,9)return fz,CC end function c.empty(PJ,PK)local CD=c.surf(PJ,14)local lw=c.tx(CD,PK,"small",z.t2,nil,UDim2 .new(1,0,0,16))
lw.TextWrapped,lw.TextTruncate,lw.AutomaticSize=true,Enum.TextTruncate.None,Enum.AutomaticSize.Y return lw,CD
end function c.stats(PL,PM,CE)local CG=c.L local rZ=c.plain(PL,CE and 70 or 50)local CH,lx={},{0,0.355,0.73}for fA,PN in ipairs(PM)do
local PO=((lx[fA+1]or 1)-lx[fA])local CI,ly=UDim2 .new(lx[fA],CG.spad*(1-lx[fA]),0,0),nil ly=function(PP)return UDim2 .new(PO,-(fA==3 and CG.spad*0.27 or 12),0,PP)end
local function r0(PQ)return UDim2 .new(CI.X.Scale,CI.X.Offset,0,PQ)end local r1={k=c.tx(rZ,PN,"small",z.t2,r0(2),ly(16)),v=c.rich(c.tx(rZ,"-","num",z.t1,r0(20),ly(28)))}
r1 .v.TextTruncate=Enum.TextTruncate.None if CE then r1 .f=c.tx(rZ,"","tiny",z.t2,r0(51),ly(16))end CH[fA]=r1
end return CH end function c.srow(CJ,PR,PS,lz)lz=lz or{}local CK=c.nextIn(CJ)local lA=V("TextButton",{Name="Row",Text="",TextTransparency=1,TextSize=8,Font=as.r,Size=UDim2 .new(1,0,0,56),
BackgroundColor3=z.surf,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,LayoutOrder=CK},CJ)c.hair(lA,CK)
local r2={b=lA,page=c.scope,ctl={},wide=lz.wide==true and c.L.phone,grow=lz.grow~=false,subText=PS,subCol=z.t2}
r2 .title=c.tx(lA,PR,"body",z.t1)c.sw[lA]=r2 return r2 end function c.add(CL,CM,PT,PU)CL.ctl[#CL.ctl+1]={CM,PT,PU}return CM end
function c.geo(ag)local lB,CN,CO=0,#ag.ctl,ag.wide and 8 or 16 for PV,PW in ipairs(ag.ctl)do lB=lB+PW[2]+(PV>1 and CO or 0)end
local r3=(ag.wide or CN==0)and c.L.sinner or c.L.sinner-lB-16 local fB=ag.locked or ag.subText local r4=ag.locked and c.iconR and 20 or 0
local lC=(fB and ag.grow and c.wide(fB,"tiny")>r3-r4)and 2 or 1 local lD=fB and(20+16*lC)or 19 local CP=ag.wide and(lD+20+(CN>0 and 44 or 0))or math.max(56,lD+20)
local h8=ag.wide and 10 or math.floor((CP-lD)/2)ag.b.Size=UDim2 .new(1,0,0,CP)ag.title.Position,ag.title.Size=UDim2 .new(0,0,0,h8),UDim2 .new(0,r3,0,19)
if fB and not ag.sub then ag.sub=c.tx(ag.b,"","tiny",z.t2)end if ag.sub then ag.sub.Visible=fB~=nil ag.sub.Position,ag.sub.Size=UDim2 .new(0,r4,0,h8+20),UDim2 .new(0,r3-r4,0,16*lC)
ag.sub.TextWrapped,ag.sub.TextYAlignment=lC>1,lC>1 and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center c.put(ag.sub,fB or"")
c.prop(ag.sub,"TextColor3",ag.locked and z.t2 or ag.subCol)end if ag.locked and not ag.lockI then ag.lockI=c.icon(ag.b,"lock-closed",14,z.t2,UDim2 .new(0,0,0,h8+21))end
if ag.lockI then ag.lockI.Visible,ag.lockI.Position=ag.locked~=nil and c.iconR~=nil,UDim2 .new(0,0,0,h8+21)end
local lE=ag.wide and 0 or-lB for XR,lF in ipairs(ag.ctl)do lF[1].Position=ag.wide and UDim2 .new(0,lE,0,h8+lD+8+math.floor((36-lF[3])/2))or UDim2 .new(1,lE,0.5,-math.floor(lF[3]/2))
lE=lE+lF[2]+CO end return ag.b end function c.sub(be,h9,r5)if not be then return end if be.subText==h9 and be.subCol==(r5 or z.t2)then return end
if be.locked or(be.subText==nil)~=(h9==nil)then be.subText,be.subCol=h9,r5 or z.t2 c.geo(be)return end be.subText,be.subCol=h9,r5 or z.t2
c.put(be.sub,h9)c.prop(be.sub,"TextColor3",be.subCol)end c.OFF={OFF=true,GAME=true,["ALL DRAWN"]=true}function c.skin(CQ)
local aJ=c.sw[CQ]if not aJ then return end local r6=tostring(CQ.Text or""):match(":%s*(.-)%s*$")or""local ea=aJ.locked and 0.45 or 0
if aJ.pill then local lG=r6~=""and not c.OFF[r6]c.prop(aJ.pill,"BackgroundColor3",lG and z.t1 or z.ctl)c.prop(aJ.knob,"BackgroundColor3",lG and z.win or z.t3)
c.prop(aJ.knob,"Position",UDim2 .new(0,lG and 19 or 3,0,3),lG)c.prop(aJ.pill,"BackgroundTransparency",ea)c.prop(aJ.knob,"BackgroundTransparency",ea)
end if aJ.opts then c.prop(aJ.track,"BackgroundTransparency",ea)for PY,r7 in pairs(aJ.opts)do local CS=PY==r6
c.prop(r7,"BackgroundTransparency",CS and ea or 1)c.prop(r7,"TextColor3",CS and z.t1 or z.t2)c.prop(r7,"TextTransparency",ea)
end end if aJ.box then c.prop(aJ.box,"BackgroundTransparency",ea)c.prop(aJ.box,"TextTransparency",ea)pcall(function()aJ.box.TextEditable=aJ.locked==nil end)
end c.prop(aJ.title,"TextColor3",aJ.locked and z.t2 or z.t1)end function c.switch(PZ,P0,P1,P2,lH)local cp=c.srow(PZ,P1,P2,lH)
if lH and lH.pre then lH.pre(cp)end cp.pill=c.add(cp,af(c.box(cp.b,0,0,40,24,z.ctl),12),40,24)cp.knob=af(c.box(cp.pill,3,3,18,18,z.t3),9)
c.geo(cp)c.put(cp.b,P0)return cp.b end function c.segs(P3,P4,P5,P6,P7,P8,P9)local bp=c.srow(P3,P5,P6,P9)local h_=3
bp.track,bp.opts=af(c.box(bp.b,0,0,10,34,z.well),9),{}for P_,lI in ipairs(P7)do local CT=c.wide(lI[1],"smallm")+22
local r8=V("TextButton",{Text=lI[1],Font=as.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,
BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(0,h_,0,3),Size=UDim2 .new(0,CT,0,28)},bp.track)
af(r8,7)bp.opts[lI[2]]=r8 h_=h_+CT c.on(r8 .MouseButton1Click,function()local CU=c.lockOf(bp.b)if CU then c.toast(CU,"lock")return end
c.did(function()P8(P_,lI[2])end)end)end bp.track.Size=UDim2 .new(0,h_+3,0,34)c.add(bp,bp.track,h_+3,34)c.geo(bp)
c.put(bp.b,P4)return bp.b end function c.chip(Qa,Qb,Qc,Qd)local CV=V("TextButton",{Text=Qb,Font=as.m,TextSize=c.KIND.smallm[2],TextColor3=z.t2,BackgroundColor3=z.surf,BorderSizePixel=0,
AutoButtonColor=true,Position=UDim2 .new(1,Qc,0,2),Size=UDim2 .new(0,Qd,0,32)},Qa)af(CV,8)return CV end function c.lit2(CW,CX)
c.prop(CW,"BackgroundColor3",CX and z.ctl2 or z.surf)c.prop(CW,"TextColor3",CX and z.t1 or z.t2)end function c.sync(CY)
local CZ,C0=c.def[CY],rawget(c,CY)if CZ and C0 then c.put(C0,CZ.get())end end function c.syncPage(Qe)for XS,C1 in ipairs(c.names[Qe]or{})do if c.def[C1]then c.sync(C1)end end end
function c.syncAll()for Qf in pairs(c.built)do c.syncPage(Qf)end end function c.did(Qg)c.anim=2 local C2,Qh=pcall(Qg)
if C2 then pcall(c.syncAll)end c.anim=nil if not C2 then K("UI ERR "..tostring(Qh))end if c.paintNow then pcall(c.paintNow)end
c.saveSoon()end function c.saveSoon()j.saveDue=H()+2.5 if j.savePend then return end j.savePend=true task.spawn(function()
while j.alive and H()<j.saveDue do task.wait(0.3)end j.savePend=false if not j.alive or not j.autoload or j.autoload==""then return end
local c3=c.tm()if c3 and not c.stopped(c3)and type(c3 .hk)=="table"and c3 .hk.saveAt then c3 .hk.saveAt=0 return end
local Qi,C3=j.config,y.AutoStart if C3==false and not j.autoTap then local Qj=(eR(aD.cfg.."/"..j.autoload..".txt")or""):match("B|AutoStart|(%d)")
y.AutoStart=Qj~="0"end if c3 and type(c3 .uiSave)=="function"then pcall(c3 .uiSave,j.autoload)else pcall(eS,j.autoload)end
y.AutoStart,j.config=C3,Qi end)end function c.managed(r9,C4)local lJ=type(r9)=="string"and r9 or c.nameOf[r9]
if not lJ then return false end if c.locks[lJ]==C4 then return true end c.locks[lJ]=C4 c.lockShow(lJ)return true
end function c.lockShow(r_)local C5=rawget(c,r_)local ia=C5 and c.sw[C5]if ia and ia.locked~=c.locks[r_]then ia.locked=c.locks[r_]c.geo(ia)c.skin(ia.b)end
end function c.tm()local sa=aB.SAB_TEAM return type(sa)=="table"and sa.alive==true and sa or nil end function c.stopped(sb)
if not sb or type(sb.userStop)~="function"then return false end local Qk,Ql=pcall(sb.userStop)return Qk and Ql==true
end function c.isOn()return j.running or(y.AutoStart and not j.capHit and c.tm()~=nil)end function c.toggleRun()
j.autoTap=nil if not c.isOn()then j.stopAsk=nil d6(true)else j.stopAsk=true if j.running then d6(false)else y.AutoStart,j.reason=false,"stopped"K("STOP")end
end if c.paintNow then pcall(c.paintNow)end end function c.holdStop()if not j.stopAsk then return end if y.AutoStart then j.stopAsk=nil elseif j.running then d6(false)end
end function c.teamSync()local fC=c.tm()local C6=c.stopped(fC)if fC==c.teamSeen and C6==c.stopSeen then return end
c.teamSeen,c.stopSeen=fC,C6 for XT,Qm in ipairs(c.copyKeys(c.locks))do c.managed(Qm,nil)end if fC and type(fC.managedUI)=="function"then pcall(fC.managedUI,c)end
end function c.copyKeys(Qn)local sc={}for Qo in pairs(Qn)do sc[#sc+1]=Qo end return sc end function c.money(fD,Qp)
if type(fD)~="number"then return"-"end local cq=1 while math.abs(fD)>=1000 and cq<#eI do fD,cq=fD/1000,cq+1 end
local fE=string.format(Qp and(fD>=100 and"%.0f"or"%.1f")or"%.2f",fD)if fE:find(".",1,true)then fE=fE:gsub("%.?0+$","")end
if fE=="1000"and cq<#eI then fE,cq="1",cq+1 end return fE..(cq>1 and((cq>4 and" "or"")..eI[cq])or"")end function c.dur(bF)
bF=math.max(0,math.floor(tonumber(bF)or 0))if bF>=86400 then return("%d d %d h"):format(math.floor(bF/86400),math.floor(bF%86400/3600))end
if bF>=3600 then return("%d h %d min"):format(math.floor(bF/3600),math.floor(bF%3600/60))end if bF>=60 then return("%d min"):format(math.floor(bF/60))end
return bF.." s"end function c.bare(Qq)return(tostring(Qq):gsub("%s*Butter$",""))end function c.nice(Qr)return((c.bare(ax(Qr)):gsub("(%l)(%u)","%1 %2")))end
c.WORDS={{"^pulling the lever.*","Pulling the lever"},{"^helping a wax.*","Helping with a wax"},{"^collecting money.*","Collecting cash"},
{"^selling%.+$","Selling"},{"^selling (.-) %(gift%)$","Selling %1, a gift"},{"^selling (.-) %(.-%)$","Selling %1"},
{"^waxing%.+$","Waxing"},{"^waxing (.-) %(.-free%)$","Waxing %1"},{"^waxing %(manual%).*","Waxing"},{"^buying%.+$","Buying"},
{"^buying %(manual%).*","Buying"},{"^buying (.-) via .*","Buying %1"},{"^confirming (.-) %(.*","Checking %1"},
{"^opening crate%.*$","Opening a crate"},{"^opening the crate window.*","Opening a crate"},{"^coming back.*","Coming back"},
{"^grabbing a butter.*","Grabbing a butter from the shower"},{"^sitting at the campfire.*","Going to the campfire"},
{"^at the campfire: %+?([^%s]+) cash.*","At the campfire, %1 more cash"},{"^holding (.-) %- Limited butters go to ([^,]+).*","Holding %1 for %2"},{"^holding (.-) %- 0 free stations","Holding %1, every station is busy"},
{"^holding (.-) %- glaze team.*","Holding %1 until a wax has finished"},{"^holding (.-) %- no waxing.*","Holding %1 to give to another account"},
{"^holding (.-) %(.-%) %- selling is off","Holding %1, selling is off"},{"^holding (.-) %(.-%) %- selling is not.*","Could not sell %1: try Sell on the Autofarm page"},
{"^0 free stations.*","Every station is busy, waiting for a wax"},{"^BuyPrompt of.*","Cannot find the buy button on your plot"},
{"^nothing ticked.*","Nothing is ticked, pick butters on the Butters page"},{"^target on pad.*","The butter is there, waiting for the Buy button"},
{"^on pad: (.-) %[.*sold out%)","%1 is not wanted"},{"^on pad: (.-) %[.*","%1 is not wanted"},{"^rolled (.-) %[.*","Rolled %1, not wanted"},
{"^no result on pad.*","Waiting for the next roll"},{"^cash short.-have %$([^,%s]+).*","Short of cash, you have $%1"},
{"^buy did not go through.*","The buy did not go through, trying again"},{"^cooldown after.*","Just bought one"},
{"^waiting for character","Waiting for your character"},{"^own plot not found yet","Looking for your plot"},{"^starting$","Starting"},
{"^(.-) on the pad %- opening its window","Opening %1"},{"^(.-) waiting %- opening it.*","Opening %1"},{"^(.-) rolled %- waiting for it to land.*","%1 rolled, waiting for it to land"},{"^(.-) window is yours.*","Open or discard the %1 yourself"},
{"^(.-) %- its buttons do not respond.*","Open the %1 yourself, its buttons do not react"},{"^(.-) window open %- .*","Open the %1 yourself"},
{"^(.-) waiting %- .*","%1: could not open it, trying again soon"},{"^the Derby comes first.*","Skipped, the Derby comes first"},
{"^helped (%d+) waxes here, (%d+) for the guild | none.*","Helped %1 waxes, %2 for the guild. Nobody needs help right now."},
{"^helped (%d+) waxes here | none.*","Helped %1 waxes. Nobody needs help right now."},{"^helped (%d+) waxes here, (%d+) for the guild$","Helped %1 waxes, %2 for the guild"},
{"^helped (%d+) waxes here$","Helped %1 waxes"},{"^looking for waxes to help","Looking for waxes to help"},{"^helping is off","Off"},
{"^paused %- memory (%d+) MB.*","Paused, memory is high (%1 MB)"},{"^the server keeps refusing helps.*","The server refuses helps, trying again in a minute"},
{"^the game's help remote is missing","The game's help call is missing"},{"^no campfire now.*","No campfire right now"},
{"^the campfire is full.*","Full, waiting for a free log"},{"^the campfire is not loaded yet","Not loaded yet"},{"^campfire is off","Off"},
{"^kept losing the seat.*","Kept losing the seat, trying again in 10 min"},{"^all quests done for today","All done for today"},{"^open: (.*)","Open: %1"},
{"^switch Auto Roll (%a+) once.*","Switch Auto Roll %1 once in the game so it can be copied"},{"^pick your Auto Roll choices.*","Pick your Auto Roll choices once in the game"},
{"^auto roll  running.*","Running"},{"^auto roll  stopped.*","Stopped"},{"^index / best: off","Off"},{"^index: complete$","Complete"},
{"^watching the pen.*","Watching the pen."},{"^auto adopt is off","Buys pets marked Adopt when they show up."},{"^pet data not loaded yet","The pets have not loaded yet."},
{"^auto wish is off","Keeps a wish going for pets marked Wish."},{"^no pet has WISH ticked","No pet has Wish on."},{"^running: none yet","Starting a wish."},
{"^running: (.*)",function(Qs)return"Wishing for "..Qs:gsub(" (%d+)m",", %1 min").."."end},{"^(%d+) running, the next one ends in (%d+)m","%1 wishes running, the next ends in %2 min."},
{"^need %$(%S+) to wish for (.*)","Needs $%1 to wish for %2."},{"^teams are already the best.*","Already the best you can have."},
{"^a wax finishes soon.*","Waits: a wax finishes soon."},{"^teams rebuilt (%S+)","Rebuilt at %1."},{"^building%.+","Working on it."},
{"^auto teams is off","Off: you keep the pets you wear."},{"^rebuilding teams.*","Rebuilding the teams."},}function c.say(fF)
fF=tostring(fF or""):gsub("^%[stopped%] ?",""):gsub("%.%.%.$","")for XU,sd in ipairs(c.WORDS)do if fF:find(sd[1])then fF=fF:gsub(sd[1],sd[2],1)break end
end return c.tidy(fF)end function c.tidy(se)se=tostring(se):gsub(" %- ",", "):gsub(" | ",". "):gsub("%s%s+"," "):gsub("%f[%u](%u%u%u%u+)%f[%A]",function(Qt)return Qt:lower()end)
return(se:gsub("^%l",string.upper))end function c.sayIndex(Qu)local sf={}for sh in(tostring(Qu).." | "):gmatch("(.-) | ")do
sh=sh:gsub("^index: complete","Complete"):gsub("^index: (%d+) to get, (%d+) waxing","%1 missing, %2 on the way")
:gsub("^index / best: off","Off"):gsub("^upgrades: none better.*","Nothing beats your stack"):gsub("^upgrades: (%d+) butters?","%1 butters beat your stack")
:gsub("^best: ","Best butter "):gsub("^crate: ","Best crate "):gsub("^shower: (%d+)","%1 caught in the shower")
sf[#sf+1]=c.tidy(sh)end return table.concat(sf,". ").."."end c.LOGS={{"^HELPED guildmate (.-)'s wax.*","Helped guildmate %1's wax"},{"^HELPED (.-)'s wax %(station (%w+)%)","Helped %1's wax at station %2"},
{"^BOUGHT (.-) via .*","Bought %1"},{"^WAXED (.-) #%d+ at (%w+) via .*","Waxed %1 at station %2"},{"^SOLD (.-) at .*","Sold %1"},
{"^COLLECTED %(.-%) %+?(%$%S+)","Collected %1"},{"^COLLECTED %(.-%) no cash.*","Collected, but the cash did not change"},
{"^ROLL (.-) %[.-%] = TARGET","Rolled %1, a wanted one"},{"^GIFT from (.-): (.-) %- .*","%1 gave you %2"},{"^OPENED (.-) %-> (.-) %(.*","Opened %1: %2"},{"^OPENED (.-) %-> (.*)","Opened %1: %2"},{"^OPENED (.-) %(.*","Opened %1"},
{"^(.-) is waiting on your stand","A %1 is waiting on your stand"},{"^(.-) is not ticked %- leaving it.*","%1 is not ticked, left on the stand"},
{"^REFUSED TO WAX (.-) %- .*","%1 is not ticked, so it was not waxed"},{"^place: hands are empty","Nothing in your hands to wax"},
{"^place: no free station","No free wax station"},{"^buy: nothing on the pad","There is nothing on the pad to buy"},
{"^not buying: have %$(%S-), .*","Not enough cash, you have $%1"},{"^GLAZED! (.-) on station (%w+).*","%1 at station %2 came out glazed"},
{"^wax done on station (%w+): (.-), no glaze.*","%2 at station %1 is done"},{"^team: (.-) %(.*","Pets on: %1"},{"^team: (.*)","Pets on: %1"},
{"^ADOPTED (.*)","Adopted %1"},{"^WISHED for (.-) %(.*","Wished for %1"},{"^FUSED (%d+) (.-) %-> (.*)","Fused %1 %2 into a %3"},
{"^TEAM (%w+) rebuilt.*","Team %1 rebuilt"},{"^SAT at the campfire.*","Sat down at the campfire"},{"^GRABBED (.-) %[.*","Caught %1 from the shower"},
{"^health: (%d+) fps.*really (%S+ GB)","Running at %1 fps, %2 of memory in use"},{"^health: (%d+) fps.*","Running at %1 fps"},{"^START$","Started"},{"^STOP$","Stopped"},{"^v%d+ loaded","Churn is ready"},
{"^started by itself","Started by itself"},{"^ghost: off","Your character is visible again"},{"^ghost: helps only","Your character hides while helping"},
{"^ghost: full","Your character stays hidden"},{"^ROBUX PROMPT BLOCKED.*","Closed a Robux prompt"},{"^INDEX: (.-) is in your Index now.*","%1 is in your Index now"},
{"^CLAIMED (.-) quest: (.-) %(.*","Claimed: %2"},{"^QUEST: pulling the lever (%d+) times.*","Pulling the lever %1 times for a quest"},
{"^catalog: (%d+) butters in (%d+) rarities","Read %1 butters in %2 rarities"},{"^loaded config (.*)","Loaded the setup %1"},
{"^REJOIN .*","Rejoining"},{"^collect every (%d+)s","Collecting every %1 s"},{"^could not sell (.-) %(.*","Could not sell %1"},
{"^gave up waiting to start.*","Could not start by itself, tap Start"},{"^COLLECT: pad not found.*","Cannot find the collector: stand on it and save the spot"},
}function c.sayLog(C7)local C8,ib=tostring(C7):match("^(%d%d:%d%d:%d%d) (.*)$")ib=ib or tostring(C7)for XV,sj in ipairs(c.LOGS)do
if ib:find(sj[1])then return C8 or"",(ib:gsub(sj[1],sj[2],1))end end return C8 or"",c.tidy(ib)end c.names={farm={"startB","sBought","sPlaced","sSold","sColl"},
run={"colT","secB","sellT","arT","questT","buyB","plB","sellB","crateB","padB"},but={"ixT","bestT","butList"},
crt={"crateT","bcT","crtList","crtInfo"},pet={"pbT","pwT","pfT","petList"},team={"tmT","tmBuild","tmBuildNow","teamList"},
srv={"helpT","helpGT","gxpT","srvHelp","campT","srvCamp","ghostT","srvGhost"},adm={"admBig","admSub","shT","snapT","admStat"},
set={"startT","rejT","rejB","autoB","pfCalm","pfLite","pfBases","pfHud","pfRender","pfFps","pfMem","pfInfo","cfgName","cfgPick","cfgLoad","cfgSave","cfgAuto","killAsk","killB"},
alt={"altNote"},}for Qv,Qw in pairs(c.names)do for XW,Qx in ipairs(Qw)do c.lazy[Qx]=Qv end end for XX,Qy in ipairs({"reason","tgt","info","log","helpL","campL","questL","arL","ixL","sFree","padL","butInfo","pInfo","planInfo",
"tmInfo","tmList","admBoost","admFeed","cfgMsg","autoMsg","rejMsg","passInfo","tmLead"})do c[Qy]={Text=""}end
c.reason.Text="starting"setmetatable(c,{__index=function(sk,C9)local sl=rawget(sk,"lazy")[C9]if sl and not rawget(sk,"built")[sl]and j.alive then
c.build(sl)return rawget(sk,C9)end end})function c.build(bU)if c.built[bU]or not c.pages[bU]then return end c.built[bU],c.conns[bU]=true,c.conns[bU]or{}
local Qz,QA=c.scope,c.anim c.scope,c.anim=bU,nil local QB,QC=pcall(c.pages[bU],c[bU])if not QB then j.uiErrs=j.uiErrs+1 K("UI ERR "..bU..": "..tostring(QC))end
for XY,ie in ipairs(c.names[bU]or{})do local lK=rawget(c,ie)if lK then c.nameOf[lK]=ie local lL=c.def[ie]if lL then
c.put(lK,lL.get())if lL.act then c.on(lK.MouseButton1Click,function()local C_=c.locks[ie]if C_ then c.toast(C_,"lock")return end
c.did(lL.act)end)end end c.lockShow(ie)end end c.scope,c.anim=Qz,QA end function c.evict(bG)if not c.built[bG]then return end
c.built[bG]=nil for XZ,QD in ipairs(c.conns[bG]or{})do pcall(function()QD:Disconnect()end)end c.conns[bG]=nil
c.fresh(bG.."List")for X0,QE in ipairs(c.names[bG]or{})do rawset(c,QE,nil)end for QF,QG in pairs(c.sw)do if QG.page==bG then c.sw[QF]=nil end end
if c.gone[bG]then c.gone[bG]()end for X1,Da in ipairs(c[bG]:GetChildren())do if Da:IsA("GuiObject")then Da:Destroy()end end
c.ord[c[bG]]=nil end local sm=O:FindFirstChildOfClass("PlayerGui")or O:WaitForChild("PlayerGui")for X2,QH in ipairs({"SABFarmGui","SABToggle"})do local Db=sm:FindFirstChild(QH)if Db then Db:Destroy()end end
local lM=V("ScreenGui",{Name="SABFarmGui",ResetOnSpawn=false,DisplayOrder=999,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},sm)
local Dc=V("ScreenGui",{Name="SABToggle",ResetOnSpawn=false,DisplayOrder=1000,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},sm)
c.measure()function c.spot(QI)local lN,Dd=QI.Position,rL()or{X=1280,Y=800}return math.floor(lN.X.Scale*Dd.X+lN.X.Offset+0.5),math.floor(lN.Y.Scale*Dd.Y+lN.Y.Offset+0.5)
end local function bq(ig,QJ)local sn=rL()if not(sn and ig and ig.Parent)then return end return pcall(function()
local De,Df=c.spot(ig)local ih=ig.AbsoluteSize local so=QJ and math.max(ih.X,ih.Y)or 70 local Dg=math.clamp(De,math.min(0,so-ih.X),math.max(0,sn.X-math.min(ih.X,so)))
local Dh=math.clamp(Df,0,math.max(0,sn.Y-math.min(ih.Y,so)))if Dg~=De or Dh~=Df then ig.Position=UDim2 .new(0,Dg,0,Dh)end
end)end local function ii(QK)return{c.spot(QK)}end local fG={}j.dragMoved={}local function sp(ij,Di,sq)aA(ij.InputBegan:Connect(function(fH)
if fH.UserInputType~=Enum.UserInputType.MouseButton1 and fH.UserInputType~=Enum.UserInputType.Touch then return end
local sr={start=fH.Position,from=Di.Position,moved=0,target=Di,input=fH,onDrop=sq}fG[ij],j.dragMoved[ij]=sr,0
local ss ss=fH.Changed:Connect(function()if fH.UserInputState==Enum.UserInputState.End and fG[ij]==sr then fG[ij]=nil
if ss then ss:Disconnect()end if sq then sq(sr.moved)end end end)end))end aA(m2 .InputChanged:Connect(function(lO)
if lO.UserInputType~=Enum.UserInputType.MouseMovement and lO.UserInputType~=Enum.UserInputType.Touch then return end
for QL,bV in pairs(fG)do local su=bV.target if su and su.Parent then local Dj,Dk=lO.Position.X-bV.start.X,lO.Position.Y-bV.start.Y
bV.moved=math.max(bV.moved,math.abs(Dj)+math.abs(Dk))j.dragMoved[QL]=bV.moved su.Position=UDim2 .new(bV.from.X.Scale,bV.from.X.Offset+Dj,bV.from.Y.Scale,bV.from.Y.Offset+Dk)
end end end))aA(m2 .InputEnded:Connect(function(lP)if lP.UserInputType~=Enum.UserInputType.MouseButton1 and lP.UserInputType~=Enum.UserInputType.Touch then return end
for QM,lQ in pairs(fG)do if lQ.input==lP or lP.UserInputType==Enum.UserInputType.MouseButton1 then fG[QM]=nil
if lQ.onDrop then lQ.onDrop(lQ.moved)end end end end))do local cr=c.L local Dl,Dm=math.floor((cr.vw-cr.w*cr.scale)/2),math.floor((cr.vh-cr.h*cr.scale)/2)
if j.winPos then Dl,Dm=j.winPos[1],j.winPos[2]end c.root=V("Frame",{Name="Root",Size=UDim2 .new(0,cr.w,0,cr.h),Position=UDim2 .new(0,Dl,0,Dm),BackgroundTransparency=1,
BorderSizePixel=0},lM)c.scaler=V("UIScale",{Scale=cr.scale},c.root)for X3,eb in ipairs({{10,10,0.93,26},{4,6,0.90,20}})do
local QN=V("Frame",{Position=UDim2 .new(0,-eb[1],0,eb[2]-eb[1]),Size=UDim2 .new(1,2*eb[1],1,2*eb[1]),BackgroundColor3=z.black,
BackgroundTransparency=eb[3],BorderSizePixel=0},c.root)af(QN,eb[4])end c.body=V("Frame",{Name="Window",Position=UDim2 .new(0,0,0,0),Size=UDim2 .new(1,0,1,0),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,ZIndex=2},c.root)
af(c.body,16)c.edge(c.body)end c.railBg=V("Frame",{Size=UDim2 .new(0,c.L.side,1,0),BackgroundColor3=z.side,BorderSizePixel=0},c.body)
af(c.railBg,16)V("Frame",{Size=UDim2 .new(0,16,1,0),Position=UDim2 .new(1,-16,0,0),BackgroundColor3=z.side,BorderSizePixel=0},c.railBg)
c.title=V("Frame",{Size=UDim2 .new(1,0,0,c.L.top),BackgroundTransparency=1,BorderSizePixel=0,Active=true},c.body)
c.brand=c.box(c.railBg,18,16,140,28)c.logo(c.brand,0,6)c.brandL=c.tx(c.brand,"Churn","now",z.t1,UDim2 .new(0,31,0,0),UDim2 .new(1,-31,1,0))
c.tabs=c.railBg local function c4(QO,QP,Dn)local ik=V("TextButton",{Text="",Font=as.b,TextSize=17,TextColor3=z.t2,BackgroundColor3=z.ctl,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=false},c.railBg)af(ik,9)local Do={b=ik,page=QO,name=Dn,icon=c.icon(ik,QP,18,z.t2,UDim2 .new(0,11,0.5,-9))}
Do.l=c.tx(ik,Dn,"body",z.t2,UDim2 .new(0,40,0,0),UDim2 .new(1,-44,1,0))c.tabsAll[#c.tabsAll+1]=Do return ik end
c.tabFarm=c4("farm","house","Home")c.tabAlt=c4("alt","three-people","Accounts")c.tabRun=c4("run","arrow-rotate-right","Autofarm")
c.tabBut=c4("but","shopping-basket","Butters")c.tabPet=c4("pet","heart","Pets")c.tabSrv=c4("srv","two-people","Server")
c.tabAdm=c4("adm","star","Events")c.tabSet=c4("set","gear","Settings")c.PARENT={crt="but",team="pet"}c.TITLE={farm="Home",alt="Accounts",run="Autofarm",but="Butters",crt="Crates",pet="Pets",team="Teams",srv="Server",adm="Events",set="Settings"}
do c.who=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false},c.railBg)c.tx(c.who,O.Name,"smallb",z.t1,UDim2 .new(0,0,0,6),UDim2 .new(1,0,0,17))
c.sideDot=c.dotAt(c.who,0,29,8)c.sideL=c.tx(c.who,"","tiny",z.t2,UDim2 .new(0,15,0,25),UDim2 .new(1,-15,0,16))
end local function sv(QQ)return V("TextButton",{Text=QQ,Font=as.b,TextSize=c.KIND.title[2],TextColor3=z.t1,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,Visible=false},c.body)end c.head,c.tabCrt,c.tabTeam=sv("Home"),sv("Crates"),sv("Teams")
c.head.Visible=true c.topDot=c.dotAt(c.body,0,0,8)c.topL=c.tx(c.body,"","small",z.t2)c.minB=c.iconBtn(c.body,"minus",-76,12)
c.xB=c.iconBtn(c.body,"x",-44,12)local function bW()local il=V("ScrollingFrame",{BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=z.ctl2,
ScrollBarImageTransparency=0,CanvasSize=UDim2 .new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,Visible=false},c.body)
if not il then error("the window could not be made: no ScrollingFrame")end c.lit[il]={c.list(il,12),c.pad(il,20,0,14,20)}
return il end c.farm,c.run,c.but,c.crt,c.pet=bW(),bW(),bW(),bW(),bW()c.team,c.srv,c.adm,c.set,c.alt=bW(),bW(),bW(),bW(),bW()
c.tabKeys={"farm","alt","run","but","crt","pet","team","srv","adm","set"}function c.layout()local ae=c.L c.root.Size,c.scaler.Scale=UDim2 .new(0,ae.w,0,ae.h),ae.scale
c.railBg.Size=UDim2 .new(0,ae.side,1,0)c.title.Position,c.title.Size=UDim2 .new(0,ae.phone and ae.side or 0,0,0),UDim2 .new(1,ae.phone and-ae.side or 0,0,ae.top)
c.brand.Visible,c.brandL.Visible=not ae.phone,not ae.icons c.brand.Size=UDim2 .new(0,ae.icons and 24 or 140,0,28)
if ae.icons then c.brand.Position=UDim2 .new(0,16,0,14)else c.brand.Position=UDim2 .new(0,18,0,16)end c.who.Visible=not ae.icons
c.who.Position,c.who.Size=UDim2 .new(0,18,1,-58),UDim2 .new(1,-28,0,48)local sx=ae.icons and 6 or 10 local im=ae.phone and 8 or 60
local Dp=(ae.phone and ae.h<330)and math.max(26,math.floor((ae.h-16-3*ae.nav)/8))or 36 for lR,io in ipairs(c.tabsAll)do
if lR==3 or lR==6 or(lR==8 and ae.phone)then im=im+ae.nav end io.b.Position=(lR==8 and not ae.phone)and UDim2 .new(0,sx,1,ae.icons and-46 or-95)or UDim2 .new(0,sx,0,im)
io.b.Size=UDim2 .new(1,-2*sx,0,Dp)io.l.Visible=not ae.icons io.b.Text=(ae.icons and not c.iconR)and io.name:sub(1,1)or""
im=im+Dp end for X4,QR in ipairs({c.head,c.tabCrt,c.tabTeam})do QR.TextSize=c.KIND.title[2]end c.minB.Position=UDim2 .new(1,ae.phone and-72 or-76,0,ae.phone and 8 or 12)
c.xB.Position=UDim2 .new(1,ae.phone and-40 or-44,0,ae.phone and 8 or 12)for X5,QS in ipairs(c.tabKeys)do local lS=c[QS]
lS.Position,lS.Size=UDim2 .new(0,ae.side,0,ae.top),UDim2 .new(1,-(ae.side+(ae.phone and 4 or 6)),1,-ae.top-1)
c.lit[lS][1].Padding=UDim.new(0,ae.gap)local sy=c.lit[lS][2]sy.PaddingLeft,sy.PaddingRight,sy.PaddingBottom=UDim.new(0,ae.pad),UDim.new(0,ae.pad-(ae.phone and 4 or 6)),UDim.new(0,ae.pad)
end end do local Dq,Dr=c.L.phone and 20 or 24,math.floor(c.L.vh*0.45-20)if j.togPos then Dq,Dr=j.togPos[1],j.togPos[2]end
c.tgRoot=V("Frame",{Size=UDim2 .new(0,52,0,52),Position=UDim2 .new(0,Dq,0,Dr),BackgroundColor3=z.win,BorderSizePixel=0,Active=true},Dc)
af(c.tgRoot,16)c.edge(c.tgRoot)c.logo(c.tgRoot,12,15,true)c.tgBtn=V("TextButton",{Text="",Size=UDim2 .new(1,0,1,0),BackgroundTransparency=1,AutoButtonColor=false,BorderSizePixel=0,ZIndex=2},c.tgRoot)
local QT=c.dotAt(c.tgRoot,40,-4,16,z.win)c.tgDot=c.dotAt(QT,3,3,10)c.tgGhost=V("TextButton",{Text="G: OFF",TextTransparency=1,TextSize=8,Size=UDim2 .new(0,84,0,26),Position=UDim2 .new(0.5,-42,1,6),
BackgroundColor3=z.win,AutoButtonColor=true,BorderSizePixel=0},c.tgRoot)af(c.tgGhost,9)c.edge(c.tgGhost)c.ghostL=c.tx(c.tgGhost,"Ghost off","tinym",z.t2)
c.ghostL.TextXAlignment=Enum.TextXAlignment.Center c.nameOf[c.tgGhost]="ghostT"end ad(c.tgGhost,function()c.did(o.cycleGhost)end)
function c.chipPlace()local sz=c.spot(c.tgRoot)local Ds=math.clamp(-16,-sz+4,math.max(-sz+4,c.L.vw-sz-88))c.prop(c.tgGhost,"Position",UDim2 .new(0,Ds,1,6),Ds)
end function o.paintGhost()local lT=o.ghostMode()c.sync("ghostT")c.put(c.tgGhost,o.GHOST[lT][2])c.put(c.ghostL,lT==2 and"Ghost on"or(lT==1 and"Ghost helps"or"Ghost off"))
c.prop(c.ghostL,"TextColor3",lT>0 and z.t1 or z.t2)end do c.mini=V("Frame",{Name="Mini",Size=UDim2 .new(0,math.min(380,c.L.vw-16),0,52),BackgroundColor3=z.win,BorderSizePixel=0,Active=true,Visible=false},lM)
af(c.mini,14)c.edge(c.mini)c.logo(c.mini,14,18)c.miniL=c.tx(c.mini,"","smallm",z.t1,UDim2 .new(0,47,0,9),UDim2 .new(1,-140,0,17))
c.miniS=c.tx(c.mini,"","tiny",z.t2,UDim2 .new(0,47,0,27),UDim2 .new(1,-140,0,16))c.miniB=c.iconBtn(c.mini,"stop-small",-84,10,true)
c.miniO=c.iconBtn(c.mini,"two-stacked-squares",-44,10)end function c.bubble(QU,Dt,ip,QV,lU)local sA=28+(ip and 28 or 0)
local iq,lV=c.wide(Dt,"smallm")+sA,40 if lU and iq>lU then local QW=math.min(3,math.ceil((iq-sA)*1.08/(lU-sA)))
iq,lV=lU,22+17*QW end local lW=V("Frame",{Name="Bubble",Size=UDim2 .new(0,iq,0,lV),BackgroundColor3=z.ctl2,BorderSizePixel=0,ZIndex=20},QU)
af(lW,11)if ip then c.icon(lW,ip,18,QV,UDim2 .new(0,14,0,11))end local QY=c.tx(lW,Dt,"smallm",z.t1,UDim2 .new(0,ip and 42 or 14,0,0),UDim2 .new(1,ip and-56 or-28,1,0))
QY.TextWrapped=lV>40 return lW,iq,lV end function c.hint(QZ)if c.hintF then c.hintF:Destroy()c.hintF=nil end local sB=c.spot(c.tgRoot)
local ec,Du=c.bubble(c.tgRoot,QZ,nil,nil,math.min(420,math.max(sB-20,c.L.vw-sB-72)))if not ec then return end
ec.BackgroundColor3=z.win c.edge(ec)local Q0=sB+62+Du>c.L.vw ec.Position=UDim2 .new(0,Q0 and-(Du+10)or 62,0,6)
c.hintF=ec task.delay(4,function()if c.hintF==ec then c.hintF=nil ec:Destroy()end end)end c.TOAST={good={"circle-check",z.good},warn={"triangle-exclamation",z.warn},lock={"lock-closed",z.t2}}
function c.toast(sC,Q1)c.toastText=sC if j.hidden or c.isMini then c.hint(sC)return end if c.toastF then c.toastF:Destroy()c.toastF=nil end
local Dv,ir=c.TOAST[Q1 or"good"]or c.TOAST.good,c.L local is,Q2,Dw=c.bubble(c.body,sC,Dv[1],Dv[2],math.min(440,ir.w-ir.side-32))
if not is then return end is.Position=UDim2 .new(0,ir.side+math.floor((ir.w-ir.side-Q2)/2),1,-16-Dw)c.toastF=is
task.delay(Dw>40 and 6 or 3,function()if c.toastF==is then c.toastF=nil is:Destroy()end end)end function c.menuOff()
if not c.menuF then return end c.fresh("menu")c.menuF:Destroy()c.menuF=nil end function c.menu(Dx,lX,Dy,Q3,Q4)
c.menuOff()if#lX==0 then return end local ed,fI=c.L,8 local sD=V("TextButton",{Name="Menu",Text="",BackgroundTransparency=1,AutoButtonColor=false,Size=UDim2 .new(1,0,1,0),BorderSizePixel=0,ZIndex=15},c.body)
c.menuF=sD c.conns.menu={}local function lY(Q5,Q6)table.insert(c.conns.menu,Q5:Connect(Q6))end lY(sD.MouseButton1Click,c.menuOff)
pcall(function()lY(c[c.tab]:GetPropertyChangedSignal("CanvasPosition"),c.menuOff)end)lY(m2 .InputBegan,function(sE)
if sE.UserInputType~=Enum.UserInputType.MouseButton1 and sE.UserInputType~=Enum.UserInputType.Touch then return end
local lZ,l0,Dz=sE.Position,c.body.AbsolutePosition,c.body.AbsoluteSize if lZ.X<l0 .X or lZ.Y<l0 .Y or lZ.X>l0 .X+Dz.X or lZ.Y>l0 .Y+Dz.Y then c.menuOff()end
end)local DA,DB,DC=Dx.AbsolutePosition,c.body.AbsolutePosition,Dx.AbsoluteSize local sF,DD,DE=(DA.X-DB.X)/ed.scale,(DA.Y-DB.Y)/ed.scale,math.max(Q4 or 0,DC.X/ed.scale)
local sG=math.min(#lX*36+8,8*36+8,ed.h-2*fI)local sH=DD+DC.Y/ed.scale+4 if sH+sG>ed.h-fI then sH=math.max(fI,DD-sG-4)end
sF=math.clamp(sF,fI,math.max(fI,ed.w-DE-fI))local DF=V("Frame",{Position=UDim2 .new(0,sF,0,sH),Size=UDim2 .new(0,DE,0,sG),BackgroundColor3=z.ctl2,BorderSizePixel=0,Active=true},sD)
af(DF,9)local Q7=V("ScrollingFrame",{Position=UDim2 .new(0,0,0,4),Size=UDim2 .new(1,-4,1,-8),BackgroundTransparency=1,BorderSizePixel=0,
ScrollBarThickness=4,ScrollBarImageColor3=z.t3,CanvasSize=UDim2 .new(0,0,0,#lX*36)},DF)for l1,DG in ipairs(lX)do
local DH=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,0,0,(l1-1)*36),
Size=UDim2 .new(1,0,0,36)},Q7)c.tx(DH,DG,l1==Dy and"smallb"or"small",l1==Dy and z.t1 or z.t2,UDim2 .new(0,12,0,0),UDim2 .new(1,-20,1,0))
lY(DH.MouseButton1Click,function()c.menuOff()Q3(l1,DG)end)end end function c.twice(c5,DI,Q8)if c.armed==c5 and H()<(c.armedTill or 0)then c.armed=nil Q8()return end
local Q9=c5 .Text c.armed,c.armedTill=c5,H()+4 c5 .Text=DI task.delay(4,function()if j.alive and c5 .Parent and c5 .Text==DI then c5 .Text=Q9 end if c.armed==c5 then c.armed=nil end end)
end function c.vis()for X6,DJ in ipairs(c.tabKeys)do c[DJ].Visible=DJ==c.tab and not j.hidden and not c.isMini end end
function c.heads()local l2,l3=c.L,c.PARENT[c.tab]or c.tab local ee=(l3=="but"and c.tabCrt)or(l3=="pet"and c.tabTeam)or nil
local DK=c.PARENT[c.tab]~=nil local l4,cs=l2 .phone and 48 or 56,l2 .side+l2 .pad local DL=c.wide(c.TITLE[l3],"title")+4
c.put(c.head,c.TITLE[l3])c.head.Position,c.head.Size=UDim2 .new(0,cs,0,math.floor(l4/2)-20),UDim2 .new(0,DL,0,40)
c.head.TextColor3=DK and z.t3 or z.t1 c.tabCrt.Visible,c.tabTeam.Visible=ee==c.tabCrt,ee==c.tabTeam cs=cs+DL if ee then
local DM=c.wide(ee.Text,"title")+4 ee.Position,ee.Size=UDim2 .new(0,cs+14,0,math.floor(l4/2)-20),UDim2 .new(0,DM,0,40)
ee.TextColor3=DK and z.t1 or z.t3 cs=cs+14+DM end local DN=l2 .icons and c.tab~="farm"c.topDot.Visible,c.topL.Visible=DN,DN
c.topDot.Position=UDim2 .new(0,cs+12,0,math.floor(l4/2)-4)c.topL.Position,c.topL.Size=UDim2 .new(0,cs+28,0,math.floor(l4/2)-9),UDim2 .new(1,-(cs+28+84),0,18)
end local function sI(c6)c.menuOff()for X7,DO in ipairs(c.tabKeys)do if DO~=c6 then c.evict(DO)end end c.tab=c6
c.build(c6)c.syncPage(c6)c.anim=c.tapped local Q_=c.PARENT[c6]or c6 for X8,bX in ipairs(c.tabsAll)do local c7=bX.page==Q_
c.prop(bX.b,"BackgroundTransparency",c7 and 0 or 1)c.prop(bX.icon,"TextColor3",c7 and z.butter or z.t2)c.prop(bX.b,"TextColor3",c7 and z.butter or z.t2)
c.prop(bX.l,"TextColor3",c7 and z.t1 or z.t2)c.prop(bX.l,"Font",c7 and as.b or as.m)if bX.icon and c.iconR and bX.on~=c7 then bX.on=c7 pcall(function()bX.icon.FontFace=c7 and c.iconB or c.iconR end)end
end c.anim=nil c.heads()c.vis()pcall(function()c[c6].CanvasPosition=Vector2 .new(0,0)end)if c6=="alt"then local DP=c.tm()
local DQ=c.altShown or(DP and DP.paint)if type(DQ)=="function"then pcall(DQ)end end if c.paintNow then pcall(c.paintNow)end
end function c.go(Ra)c.tapped=2 sI(Ra)c.tapped=nil end function c.restyle()c.menuOff()c.measure()c.layout()for X9,Rb in ipairs(c.tabKeys)do c.evict(Rb)end
sI(c.tab)end ad(c.tabFarm,function()c.go("farm")end)ad(c.tabRun,function()c.go("run")end)ad(c.tabSrv,function()c.go("srv")end)
ad(c.tabAdm,function()c.go("adm")end)ad(c.tabBut,function()c.go("but")end)ad(c.tabSet,function()c.go("set")end)
ad(c.tabCrt,function()c.go("crt")end)ad(c.tabPet,function()c.go("pet")end)ad(c.tabTeam,function()c.go("team")end)
ad(c.tabAlt,function()c.go("alt")end)ad(c.head,function()local DR=c.PARENT[c.tab]if DR then c.go(DR)end end)ad(c.who,function()c.go("farm")end)
local function aO(Rc,sJ,DS)return{get=function()return Rc..(y[sJ]and": ON"or": OFF")end,act=function()y[sJ]=not y[sJ]if DS then DS()end end}
end c.def.colT=aO("COLLECT","Collect",function()j.lastCollect=H()end)c.def.sellT=aO("SELL THEM","SellJunk")c.def.arT=aO("AUTO ROLL","AutoRoll",function()task.spawn(M.apply,"you asked",true)end)
c.def.questT=aO("QUESTS","Quests",function()Q.at=0 end)c.def.crateT=aO("OPEN CRATES","Crates")c.def.helpT=aO("HELP WAXES","Help",function()N.nextAt,N.msg=0,y.Help and"looking for waxes to help"or"off"end)
c.def.helpGT=aO("GUILD CALLS","HelpGuild")c.def.gxpT=aO("GUILD XP BUYS","GuildXpBuy")c.def.campT=aO("CAMPFIRE","Campfire",function()P.nextAt,P.fails,P.lost=0,0,0 end)
c.def.shT=aO("GRAB SHOWER","Shower")c.def.snapT={get=function()return"SNAP GLAZE: "..(y.SnapGlaze~=false and"ON"or"OFF")end,act=function()y.SnapGlaze=y.SnapGlaze==false end}
c.def.pbT,c.def.pwT,c.def.pfT=aO("AUTO ADOPT","PetBuy"),aO("AUTO WISH","PetWish"),aO("AUTO FUSE","AutoFuse")c.def.ghostT={get=function()return o.GHOST[o.ghostMode()][1]end,act=o.cycleGhost}
c.def.startT=aO("START FARMING ON LOAD","AutoStart",function()j.autoTap,j.stopAsk=true,nil end)c.def.rejT=aO("AUTO REJOIN","Rejoin")
c.def.pfCalm={get=function()return"NO ANIMATIONS: "..(y.Calm and"ON"or"OFF")end,act=function()o.calm(not y.Calm)end}
c.def.pfLite={get=function()return"LITE MODE: "..(y.Lite and"ON"or"OFF")end,act=function()o.lite(not y.Lite)end}
c.def.pfHud={get=function()return"HIDE GAME HUD: "..(y.HideHud and"ON"or"OFF")end,act=function()o.hideHud(not y.HideHud)end}
c.def.pfRender={get=function()return"STOP 3D: "..(y.NoRender and"ON"or"OFF")end,act=function()o.render(not y.NoRender)end}
c.def.pfBases={get=function()return o.BASES[o.basesMode()]end,act=function()o.setBases((o.basesMode()+1)%3)end}
function c.setFps(DT)if not o.cap(DT)and DT~=0 then K("this executor cannot cap fps")c.toast("This executor cannot limit the frame rate","warn")end end
c.def.pfFps={get=function()return"FPS CAP: "..((y.FpsCap or 0)~=0 and tostring(y.FpsCap)or"GAME")end,act=function()c.setFps(o.CAPS[((table.find(o.CAPS,y.FpsCap or 0)or 1)%#o.CAPS)+1])end}
c.def.tmT=aO("AUTO TEAMS","Teams",function()if y.Teams and y.TeamNormal==""then y.TeamNormal=J.current()end end)
c.def.tmBuild=aO("AUTO BUILD TEAMS","AutoBuild")function E.changed(Rd)task.spawn(function()pcall(E.tick)if Rd and not E.on()then E.fails,E.pauseUntil=0,0 pcall(E.sync,true)end
end)E.paint()end c.def.ixT={get=function()return"AUTO INDEX: "..(y.AutoIndex and"ON"or"OFF")end,act=function()
local Re=E.on()y.AutoIndex=not y.AutoIndex E.discAt=-100 E.changed(Re)end}function c.setBest(Rf)local Rg=E.on()
y.Best=Rf E.stackAt=-100 E.changed(Rg)end c.def.bestT={get=function()local sK=y.Best or 0 return sK==0 and"BEST BUTTER: OFF"or(sK==4 and"BEST: UPGRADES"or("BEST: TOP "..sK))
end,act=function()c.setBest(((y.Best or 0)+1)%5)end}c.def.bcT={get=function()return"BEST CRATE: "..(y.BestCrate and"ON"or"OFF")end,act=function()
local Rh=E.on()y.BestCrate=not y.BestCrate E.changed(Rh)end}function E.paint()for X_,Ri in ipairs({"snapT","ixT","bestT","bcT","shT"})do c.sync(Ri)end end
function o.paint()for Ya,Rj in ipairs({"pfLite","pfCalm","pfHud","pfRender","pfBases","pfFps"})do c.sync(Rj)end
if rawget(c,"pfMem")then c.put2(c.pfMem,tostring(y.MemLimit))end end function o.applyAll()if y.Lite then o.lite(true)end
if y.Calm then o.calm(true)end if y.HideHud then o.hideHud(true)end if y.NoRender then o.render(true)end if y.HideBases then o.bases(true)end
if(y.FpsCap or 0)~=0 then o.cap(y.FpsCap)end o.paint()end c.pages.farm=function(ct)local au,ai=c.L,{}c.lit.home=ai
local fJ=c.plain(ct,72,z.surf)ai.panel=fJ ai.dot=c.dotAt(fJ,au.spad,21,8)ai.now=c.tx(fJ,"","now",z.t1,UDim2 .new(0,au.spad+17,0,14),UDim2 .new(1,-(2*au.spad+17+118),0,22))
ai.sub=c.tx(fJ,"","small",z.t2,UDim2 .new(0,au.spad+17,0,39),UDim2 .new(1,-(2*au.spad+17+118),0,18))c.startB=c.btn(fJ,"Start",{big=true,icon="play-small",w=106})
c.startB.Position=UDim2 .new(1,-(au.spad+106),0,14)ad(c.startB,c.toggleRun)local l5=c.box(fJ,au.spad,74,{1,-2*au.spad},84)
ai.stick=l5 ai.stickL=c.tx(l5,"","body",z.t1,nil,UDim2 .new(0.65,0,0,18))ai.stickN=c.rich(c.tx(l5,"","small",z.t2,UDim2 .new(0.65,0,0,0),UDim2 .new(0.35,0,0,18),true))
local sL=af(c.box(l5,0,26,{1,0},34,z.well),9)ai.fill=c.box(sL,0,0,10,{1,0})af(c.box(ai.fill,0,0,{1,0},{1,0},z.butterLow),9)
V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,0),BackgroundColor3=z.butterLow,BorderSizePixel=0},ai.fill)
af(c.box(ai.fill,0,0,{1,0},{1,-7},z.butter),9)V("Frame",{Position=UDim2 .new(1,-8,0,0),Size=UDim2 .new(0,8,1,-7),BackgroundColor3=z.butter,BorderSizePixel=0},ai.fill)
c.box(ai.fill,0,12,{1,0},{1,-19},z.butter)ai.slice=af(c.box(sL,0,0,7,{1,0},z.sliceLow),3)c.box(ai.slice,0,0,{1,0},{1,-7},z.slice)
ai.track,ai.marks,ai.nums=sL,{},{}ai.stats=c.stats(ct,{"Income","Guild Derby","Cash"},true)local sM=c.plain(ct,162)
ai.two=sM local fK=af(c.box(sM,0,0,{0.5,-au.gap/2},{1,0},z.surf),12)c.tx(fK,"Wax stations","sec",z.t1,UDim2 .new(0,au.spad,0,13),UDim2 .new(0.6,0,0,19))
ai.busy=c.tx(fK,"","tiny",z.t2,UDim2 .new(0.4,0,0,15),UDim2 .new(0.6,-au.spad,0,16),true)ai.cells,ai.cell=c.box(fK,au.spad,45,{1,4-2*au.spad},44),{}
ai.keys={}for Rk,Rl in ipairs({z.butter,z.cream,z.other,z.ctl2})do ai.keys[Rk]={d=af(c.box(fK,au.spad,104,8,8,Rl),3),l=c.tx(fK,"","tiny",z.t2,UDim2 .new(0,0,0,100),UDim2 .new(0,10,0,16))}
end ai.next=c.tx(fK,"","tiny",z.t2,UDim2 .new(0,au.spad,0,128),UDim2 .new(1,-2*au.spad,0,16))local fL=af(c.box(sM,0,0,{0.5,-au.gap/2},{1,0},z.surf),12)
fL.Position=UDim2 .new(0.5,au.gap/2,0,0)c.tx(fL,"Today","sec",z.t1,UDim2 .new(0,au.spad,0,13),UDim2 .new(0.35,0,0,19))
ai.reset=c.tx(fL,"","tiny",z.t2,UDim2 .new(0.3,0,0,15),UDim2 .new(0.7,-au.spad,0,16),true)ai.day={}for DU=1,4 do
local sN=42+(DU-1)*27 ai.day[DU]={i=c.icon(fL,"circle",18,z.t2,UDim2 .new(0,au.spad,0,sN)),l=c.tx(fL,"","small",z.t1,UDim2 .new(0,au.spad+27,0,sN),UDim2 .new(0.62,-au.spad-27,0,18)),
v=c.tx(fL,"","tiny",z.t2,UDim2 .new(0.5,0,0,sN+1),UDim2 .new(0.5,-au.spad,0,16),true)}end c.sect(ct,"Since it started")
local DV,cu=c.plain(ct,116,z.surf),{}for sO,Rm in ipairs({"bought","waxed","sold","cash pickups","rolls","gifts","crates opened","in your hands"})do
local sP,DW=((sO-1)%4)/4,14+math.floor((sO-1)/4)*48 local DX=au.spad*(1-2*sP)cu[sO]=c.tx(DV,"0","sec",z.t1,UDim2 .new(sP,DX,0,DW),UDim2 .new(0.25,-12,0,19))
c.tx(DV,Rm,"tiny",z.t2,UDim2 .new(sP,DX,0,DW+20),UDim2 .new(0.25,-8,0,16))end c.sBought,c.sPlaced,c.sSold,c.sColl=cu[1],cu[2],cu[3],cu[4]
ai.rolls,ai.gifts,ai.crates,ai.hands=cu[5],cu[6],cu[7],cu[8]c.sect(ct,"What each part is doing")local Rn=c.surf(ct,0)
ai.parts={}for Ro,Rp in ipairs({"Helping","Campfire","Quests","Auto Roll","Index"})do ai.parts[Ro]=c.kvRow(Rn,Rp)end
c.sect(ct,"Activity")ai.log=c.logRows(ct,6)end function c.logRows(Rq,Rr)local Rs,l6=c.surf(Rq,11),{}local function DY(sQ)
local sR=V("Frame",{Size=UDim2 .new(1,0,0,24),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=sQ},Rs)l6[sQ]={f=sR,a=c.tx(sR,"","tiny",z.t3,nil,UDim2 .new(0,62,1,0)),b=c.tx(sR,"","small",z.t1,UDim2 .new(0,66,0,0),UDim2 .new(1,-66,1,0))}
return l6[sQ]end DY(1)return function(DZ,Rt)for l7=1,math.max(#l6,math.min(#DZ,Rr))do local c8=DZ[l7]local fM=l6[l7]or(c8 and DY(l7))
if l7==1 and not c8 then c8={"",Rt or"Nothing yet."}end if fM then c.prop(fM.f,"Visible",c8~=nil)if c8 then local sS=c8[1]~=""
c.put(fM.a,c8[1])c.put(fM.b,c8[2])c.prop(fM.b,"TextColor3",sS and z.t1 or z.t2)c.prop(fM.b,"Position",UDim2 .new(0,sS and 66 or 0,0,0),sS)
end end end end end function c.stickSet(aK,sT,c9)if aK.cap~=c9 then aK.cap=c9 for Yb,Ru in ipairs(aK.marks)do Ru.f:Destroy()end
for Yc,Rv in ipairs(aK.nums)do Rv:Destroy()end aK.marks,aK.nums={},{}for D0=10,c9-1,math.max(10,math.ceil(c9/200)*10)do
aK.marks[#aK.marks+1]={x=D0/c9,f=V("Frame",{Position=UDim2 .new(D0/c9,0,0,0),Size=UDim2 .new(0,1,0,10),BackgroundColor3=z.markOff,
BorderSizePixel=0,ZIndex=3},aK.track)}end for ef=0,3 do local D1=c.tx(aK.stick,tostring(math.floor(c9*ef/3+0.5)),"tiny",z.t3,UDim2 .new(ef/3,ef==0 and 0 or(ef==3 and-40 or-20),0,66),UDim2 .new(0,40,0,16))
D1 .TextXAlignment=(ef==0 and Enum.TextXAlignment.Left)or(ef==3 and Enum.TextXAlignment.Right)or Enum.TextXAlignment.Center
aK.nums[ef+1]=D1 end end if aK.fillN==sT then return end aK.fillN=sT local cv=math.clamp(sT/math.max(1,c9),0,1)
aK.fill.Visible,aK.slice.Visible=cv>=0.04,cv>0 and cv<1 aK.fill.Size=UDim2 .new(cv,cv<1 and-9 or 0,1,0)aK.slice.Position=cv<0.04 and UDim2 .new(0,0,0,0)or UDim2 .new(cv,-7,0,0)
for Yd,l8 in ipairs(aK.marks)do l8 .f.Visible=math.abs(l8 .x-cv)>0.017 l8 .f.BackgroundColor3=l8 .x<cv and z.markOn or z.markOff
end end function c.meter(cw,fN,it,l9,sU,D2,Rw)local eg=it+l9+sU+D2 if#cw.cell~=eg then for Ye,Rx in ipairs(cw.cell)do Rx:Destroy()end
cw.cell={}local D3=eg>24 and 13 or 20 for sV=1,eg do local D4=af(c.box(cw.cells,0,0,{1/12,-4},D3,z.ctl),eg>24 and 4 or 5)
D4 .Position=UDim2 .new(((sV-1)%12)/12,0,0,math.floor((sV-1)/12)*(D3+4))cw.cell[sV]=D4 end end for sW,Ry in ipairs(cw.cell)do
c.prop(Ry,"BackgroundColor3",sW<=it and z.butter or(sW<=it+l9 and z.cream or(sW<=it+l9+sU and z.other or z.ctl)))
end local D5=math.ceil(eg/12)local sX=52+math.max(2,D5)*(eg>24 and 17 or 24)if eg>24 and D5<3 then sX=100 end
local c_,da,Rz=fN.spad,sX,(fN.inner-fN.gap)/2-fN.spad for RA,sY in ipairs({{it," best"},{l9,Rw and" busy"or" Derby"},{sU," other"},{D2," free"}})do
local fO=cw.keys[RA]local sZ=sY[1]>0 c.prop(fO.d,"Visible",sZ)c.prop(fO.l,"Visible",sZ)if sZ then local D6=sY[1]..sY[2]
local l_=c.wide(D6,"tiny")+1 if c_+13+l_>Rz then c_,da=fN.spad,da+18 end c.put(fO.l,D6)c.prop(fO.d,"Position",UDim2 .new(0,c_,0,da+4),c_..":"..da)
c.prop(fO.l,"Position",UDim2 .new(0,c_+13,0,da),c_..":"..da)c.prop(fO.l,"Size",UDim2 .new(0,l_,0,16),l_)c_=c_+13+l_+9
end end local s0=da+(da>sX and 22 or 28)c.prop(cw.next,"Position",UDim2 .new(0,fN.spad,0,s0),s0)local D7=math.max(162,s0+34)
c.prop(cw.two,"Size",UDim2 .new(1,0,0,D7),D7)end c.pages.run=function(s1)local fP=c.surf(s1)c.colT=c.switch(fP,"COLLECT: ON","Collect cash","Steps on the collector by itself.",{pre=function(ma)
local D8=c.wide("every","small")+2 c.add(ma,c.tx(ma.b,"every","small",z.t2,nil,UDim2 .new(0,D8,0,20)),D8,20)c.secB=c.add(ma,c.field(ma.b,tostring(y.Every),"60",92,"s"),92,36)
end})c.commit(c.secB,function(RB)local iu=tonumber(RB:match("^%s*(%d+)%s*$"))if not iu or iu<1 then K("interval must be a whole number >= 1")return false,"Use whole seconds, 1 or more"end
if iu~=y.Every then y.Every,j.lastCollect=iu,H()K("collect every "..iu.."s")end return true end,function()return tostring(y.Every)end)
c.sellT=c.switch(fP,"SELL THEM: ON","Sell the rest","Butters you did not tick are sold, never waxed.")c.arT=c.switch(fP,"AUTO ROLL: OFF","Auto Roll","Keeps the game's Auto Roll pass running.")
c.questT=c.switch(fP,"QUESTS: OFF","Event quests","Claims them, and pulls or collects when a quest asks.")c.sect(s1,"Do it once")
fP=c.surf(s1)local function mb(RD,RE,RF,RG)local mc,s2=c.srow(fP,RD,RE,RG),{}for RH,RI in ipairs(RF)do local RJ,RK,RL=c.btn(mc.b,RI,{small=true})
s2[RH]=c.add(mc,RJ,RK,RL)end c.geo(mc)return mc,s2[1],s2[2]end local iv={}c.lit.run=iv iv.pad,c.buyB=mb("Butter on the pad","Nothing right now",{"Buy"},{grow=false})
iv.held,c.plB,c.sellB=mb("What you are holding","Nothing right now",{"Wax","Sell"},{grow=false})iv.crate,c.crateB=mb("Crate on your stand","None right now",{"Open"},{grow=false})
iv.spot,c.padB=mb("Collector spot","Found by itself",{"Use where I stand"},{grow=false})c.byHand(c.buyB,"buying (manual)...",wj,function()
local D9=iZ()if not(D9 and D9 .Enabled)then return"There is nothing on the pad to buy"end if cE()then return"Not enough cash for this one"end
end,function()return j.bought end,"Bought it","The buy did not go through",true)c.byHand(c.plB,"waxing (manual)...",wp,function()
local s3=al()if not s3 then return"There is nothing in your hands"end if not a3(s3)then return c.nice(aa(s3)).." is not ticked, so it is not waxed"end
if gi()<1 then return"Every wax station is busy"end end,function()return j.placed end,"Waxed it","Could not wax it")
c.byHand(c.sellB,"selling...",qA,function()local md=al()if not md then return"There is nothing in your hands"end
if E.isLimited(md)then return"A Limited butter is never sold"end if a3(md)then return c.nice(aa(md)).." is ticked, so it is not sold"end
end,function()return j.sold end,"Sold it","Could not sell it")c.byHand(c.crateB,"opening crate...",e0,function()
if not(A.on or A.waiting)then return"There is no crate on your stand"end end,function()return j.crates end,"Opened it",nil,true)
ad(c.padB,function()j.plot=dw()or j.plot local D_,s4=aH(),j.plot and j.plot:FindFirstChild("RolledSquishyPlaceHolder")
if not(D_ and s4 and s4:IsA("BasePart"))then K("SET PAD: need character and plot")c.toast("Your character or plot has not loaded yet","warn")return end
if o.hold then c.toast(c.lockOf(c.tgGhost)and"You are hidden under the ground. Tap Stop, switch the ghost off, then stand on the spot"or"You are hidden under the ground: switch the ghost off first","warn")return end
j.manualPad=s4 .CFrame:ToObjectSpace(D_.HumanoidRootPart.CFrame)Nj(j.manualPad)K("collect pad saved at your position")
c.toast("Saved: cash is collected here from now on")end)end function c.byHand(RM,RN,s5,RO,Ea,RP,Eb,RQ)ad(RM,function()
j.plot=dw()or j.plot if j.busy then c.toast("Busy right now: "..c.say(j.busyText):gsub("^%u",string.lower)..". Try again in a moment","warn")return end
local Ec,s6=pcall(RO)local RR=Ea()if s5==qA then j.sellFails=0 end if s5==e0 then A.lastFail,A.summonFails,A.ignoreUntil,j.crateFails=0,0,0,0 end
if Ec and s6 then c.toast(s6,"warn")end task.spawn(function()a0(RN,s5,RQ)if j.alive and not(Ec and s6)then local s7=Ea()>RR
if s7 or Eb then c.toast(s7 and RP or Eb,s7 and"good"or"warn")end end end)end)end local T={at=0,open={},rows={},heads={},view="all",rar=nil,q=""}
c.LST=T function c.tickBox(RS,RT,RU)return af(c.box(RS,RT,RU,20,20,z.ctl2),6)end function c.tickShow(a7,fQ)if a7 .on==fQ then return end
a7 .on=fQ a7 .box.BackgroundColor3=fQ and z.t1 or z.ctl2 if fQ and not a7 .mark then a7 .mark=c.icon(a7 .box,"check",14,z.win,UDim2 .new(0,3,0,3),true)
if a7 .mark and not c.iconR then a7 .mark.Visible,a7 .mark.Text,a7 .mark.Font=true,"x",as.b end end if a7 .mark then a7 .mark.Visible=fQ end
local RV=a7 .l or a7 .b RV.TextColor3=fQ and z.t1 or z.t2 end function c.searchBar(RW,RX,s8,RY)local s9=c.plain(RW,36)
local bY,mf=0,{}if RY then bY=-32 mf.more=c.iconBtn(s9,"arrow-rotate-right",bY,2)bY=bY-4 end for s_=#s8,1,-1 do
local Ed=c.wide(s8[s_],"smallm")+24 bY=bY-Ed mf[s_]=c.chip(s9,s8[s_],bY,Ed)bY=bY-8 end local mg=c.field(s9,"",RX,10)
mg.Size=UDim2 .new(1,bY,0,36)mg:FindFirstChildOfClass("UIPadding").PaddingLeft=UDim.new(0,c.iconR and 36 or 12)
c.icon(mg,"magnifying-glass",16,z.t3,UDim2 .new(0,-24,0.5,-8))mf.box=mg return mf end c.pages.but=function(iw)
local Ee=c.surf(iw)c.ixT=c.switch(Ee,"AUTO INDEX: OFF","Fill the Index","Waxes every butter your Index is missing.")
c.bestT=c.segs(Ee,"BEST BUTTER: OFF","Best butters","The top ones, or any that beat your stack.",{{"Off","OFF"},{"Top 1","TOP 1"},{"Top 2","TOP 2"},{"Top 3","TOP 3"},{"Upgrades","UPGRADES"}},function(RZ)c.setBest(RZ-1)end,{wide=true})
if c.tm()then c.note(iw,"The team picks butters too, so ticks can change by themselves.","lock-closed")end local br=c.searchBar(iw,"Search butters",{"All","Ticked 00","Any rarity   "},true)
br[3].TextXAlignment=Enum.TextXAlignment.Left c.pad(br[3],12,0,0,0)c.icon(br[3],"chevron-small-down",14,z.t3,UDim2 .new(1,-22,0,9))
T.bar,T.view,T.rar,T.q=br,"all",nil,""c.on(br.box:GetPropertyChangedSignal("Text"),function()local ta=b5(br.box.Text)
if ta==T.q then return end T.q=ta task.delay(0.25,function()if j.alive and T.bar==br and T.q==ta then c.butRender()end end)
end)ad(br[1],function()T.view,T.rar="all",nil c.butRender()end)ad(br[2],function()T.view=T.view=="ticked"and"all"or"ticked"c.butRender()end)
ad(br[3],function()local mh,Ef={"Any rarity"},1 for Eg=#ab.rarOrder,1,-1 do mh[#mh+1]=c.rarName(ab.rarOrder[Eg])
if ab.rarOrder[Eg]==T.rar then Ef=#mh end end c.menu(br[3],mh,Ef,function(Eh)T.rar=Eh>1 and ab.rarOrder[#ab.rarOrder-Eh+2]or nil c.butRender()end,170)
end)ad(br.more,function()ab.at=0 gs()c.butRender()c.toast("Read the butters again: "..ab.n.." found")end)c.butList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(iw)},iw)c.list(c.butList,6)if gs()then T.open={}for R0,R1 in pairs(ab.members)do for Yf,R2 in ipairs(R1)do if y.Targets[R2]then T.open[R0]=true break end end end
if not next(T.open)then T.open[ab.rarOrder[#ab.rarOrder]or""]=true end end c.butRender()end c.gone.but=function()T.rows,T.heads,T.bar,T.at,T.q,T.view,T.rar={},{},nil,0,"","all",nil end
function c.rarName(Ei)return Ei=="?"and"New"or Ei end function c.setTick(tb,Ej)y.Targets[tb]=Ej or nil if T.rows[tb]then c.tickShow(T.rows[tb],Ej==true)end
end function c.butRender()if not c.built.but or not rawget(c,"butList")then return end local Ek=c.scope c.fresh("butList")
c.scope="butList"for Yg,El in ipairs(c.butList:GetChildren())do if El:IsA("GuiObject")then El:Destroy()end end
c.ord[c.butList]=nil T.rows,T.heads={},{}if not gs()then c.empty(c.butList,"The butters have not loaded yet. They appear here in a moment.")
T.at=0 c.scope=Ek return end T.at=ab.at local td=0 if T.view=="ticked"then local Em=c.plain(c.butList,32)c.tx(Em,"Everything that is ticked","small",z.t2,nil,UDim2 .new(1,-120,1,0))
local te=c.btn(Em,"Untick all",{small=true,kind="text",w=96})te.Position=UDim2 .new(1,-96,0,0)c.on(te.MouseButton1Click,function()c.twice(te,"Tap again",function()
for R3 in pairs(y.Targets)do y.Targets[R3]=nil end c.butRender()c.saveSoon()end)end)end for R4=#ab.rarOrder,1,-1 do
local tf=ab.rarOrder[R4]local mi={}for Yh,tg in ipairs(ab.members[tf]or{})do if(T.q==""or b5(ax(tg)):find(T.q,1,true))and(T.view~="ticked"or y.Targets[tg])then mi[#mi+1]=tg end
end if#mi>0 and(not T.rar or T.rar==tf)then td=td+1 c.butGroup(tf,mi)end end if td==0 then c.empty(c.butList,T.view=="ticked"and"Nothing is ticked. Tap All and pick what to buy and wax."or"No butter by that name.")end
c.scope=Ek c.paint.but()end function c.butGroup(db,ix)local th=T.open[db]or T.q~=""or T.view=="ticked"or T.rar==db
local eh=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,34),
LayoutOrder=c.nextIn(c.butList)},c.butList)af(c.box(eh,0,12,10,10,h3[db]or z.none),3)local ti=c.wide(c.rarName(db),"bodyb")+4
c.tx(eh,c.rarName(db),"bodyb",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(0,ti,0,20))local iy={list=ix,n=c.tx(eh,"","tiny",z.t2,UDim2 .new(0,19+ti+6,0,9),UDim2 .new(1,-(19+ti+6+112),0,17)),btn=eh,rar=db}
iy.all=c.btn(eh,"Tick all",{small=true,kind="text",w=84})iy.all.Position=UDim2 .new(1,-84-22,0,1)iy.arrow=c.icon(eh,th and"chevron-small-down"or"chevron-small-right",16,z.t3,UDim2 .new(1,-20,0,9))
T.heads[db]=iy c.on(eh.MouseButton1Click,function()T.open[db]=not th c.butRender()end)c.on(iy.all.MouseButton1Click,function()
local En=false for Yi,R5 in ipairs(ix)do if not y.Targets[R5]then En=true break end end for Yj,R6 in ipairs(ix)do c.setTick(R6,En)end
c.paint.but()c.saveSoon()end)if not th then return end local R7=c.plain(c.butList,math.ceil(#ix/2)*36+12,z.surf)
for Eo,iz in ipairs(ix)do local Ep=(Eo-1)%2 local mj=V("TextButton",{Text=c.nice(iz),Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t2,BackgroundTransparency=1,BorderSizePixel=0,
AutoButtonColor=false,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Position=UDim2 .new(Ep/2,Ep==0 and c.L.spad or 6,0,6+math.floor((Eo-1)/2)*36),Size=UDim2 .new(0.5,-(c.L.spad+6),0,36)},R7)
c.pad(mj,31,0,0,0)local Eq={b=mj,on=false,box=c.tickBox(mj,-31,8)}T.rows[iz]=Eq c.tickShow(Eq,y.Targets[iz]==true)
c.on(mj.MouseButton1Click,function()c.setTick(iz,not y.Targets[iz])c.paint.but()c.saveSoon()end)end end local function R8()if gs()then c.butRender()end end
function c.crateRows()local Er,iA,tj={},{},{}for R9,R_ in ipairs(ab.rarOrder)do tj[R_]=R9 end for Yk,bs in ipairs(W.list())do
local Es=b5(bs.title or bs.name)local bH=Er[Es]if not bH then bH={ks={},title=bs.title or bs.name,rar=bs.rar}Er[Es]=bH iA[#iA+1]=bH end
bH.ks[#bH.ks+1]=bs.k if tonumber(bs.price)and bs.price>0 and not bs.guess then bH.price=math.max(bH.price or 0,bs.price)end
if W.seen[bs.k]then bH.rar=bs.rar or bH.rar end bH.i=#iA end table.sort(iA,function(ml,mm)local Et,Eu=tj[ml.rar or""]or 1000,tj[mm.rar or""]or 1000
if Et~=Eu then return Et>Eu end if(ml.price or 0)~=(mm.price or 0)then return(ml.price or 0)>(mm.price or 0)end
return ml.i>mm.i end)return iA end function c.crateOn(Sa)for Yl,Sb in ipairs(Sa.ks)do if y.CrateTicks[Sb]then return true end end return false end
c.pages.crt=function(tk)local Ev=c.surf(tk)c.crateT=c.switch(Ev,"OPEN CRATES: ON","Open the crates you tick","The others stay on your stand.")
c.bcT=c.switch(Ev,"BEST CRATE: OFF","Best crate too","The game's most expensive one, also when a new one comes out.")
local tl=c.plain(tk,32)c.crtInfo=c.tx(tl,"","small",z.t2,UDim2 .new(0,0,0,0),UDim2 .new(1,-150,1,0))local tn=c.btn(tl,"Untick all",{small=true,kind="text",w=96})
tn.Position=UDim2 .new(1,-132,0,0)c.on(tn.MouseButton1Click,function()c.twice(tn,"Tap again",function()y.CrateTicks={}W.paint()c.saveSoon()end)end)
ad(c.iconBtn(tl,"arrow-rotate-right",-32,0),function()W.build()c.toast("Read the crates again")end)c.crtList=c.plain(tk,10,z.surf)
W.build()end c.gone.crt=function()W.boxes,W.rows,W.built={},{},0 end function W.paint()local to,tp=0,0 for Ym,Ew in ipairs(W.rows or{})do
local Ex=c.crateOn(Ew.e)to,tp=to+1,tp+(Ex and 1 or 0)c.tickShow(Ew,Ex)end if rawget(c,"crtInfo")then c.put(c.crtInfo,("%d crates, %d ticked"):format(to,tp))end
c.sync("crateT")end function W.build()if not rawget(c,"crtList")then return end local Sc=c.scope c.fresh("crtList")
c.scope="crtList"for Yn,Ey in ipairs(c.crtList:GetChildren())do if Ey:IsA("GuiObject")then Ey:Destroy()end end
W.boxes,W.rows={},{}local Ez=c.crateRows()c.crtList.Size=UDim2 .new(1,0,0,#Ez*40+12)for EA,cx in ipairs(Ez)do
local ei=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Position=UDim2 .new(0,c.L.spad,0,6+(EA-1)*40),Size=UDim2 .new(1,-2*c.L.spad,0,40)},c.crtList)
local Sd={b=ei,e=cx,on=false,box=c.tickBox(ei,0,10),l=c.tx(ei,cx.title,"body",z.t2,UDim2 .new(0,50,0,0),UDim2 .new(1,-190,1,0))}
af(c.box(ei,31,15,10,10,h3[cx.rar or""]or z.none),3)c.tx(ei,cx.price and("$"..c.money(cx.price))or"price unknown","small",z.t2,UDim2 .new(1,-140,0,0),UDim2 .new(0,140,1,0),true)
W.rows[EA]=Sd for Yo,Se in ipairs(cx.ks)do W.boxes[Se]=ei end c.on(ei.MouseButton1Click,function()local Sf=not c.crateOn(cx)
for Sg,Sh in ipairs(cx.ks)do y.CrateTicks[Sh]=(Sf and Sg==#cx.ks)or nil end W.paint()c.saveSoon()end)end W.built=W.at
c.scope=Sc W.paint()end c.ROLES={farm="Everyday",full="All busy",glaze="Glazing",wax="Placing wax"}c.pages.pet=function(dc)
local iB,aU=c.surf(dc),{}c.lit.pet=aU c.pbT=c.switch(iB,"AUTO ADOPT: OFF","Adopt pets","Buys pets marked Adopt when they show up.")
c.pwT=c.switch(iB,"AUTO WISH: OFF","Make wishes","Keeps a wish going for pets marked Wish.")c.pfT=c.switch(iB,"AUTO FUSE: OFF","Fuse into Bigs and Huges","Only when no team gets weaker.")
aU.togo=c.sect(dc,"Your best teams"," ")iB=c.surf(dc,0)aU.team={}for Yp,EB in ipairs({"farm","full","glaze","wax"})do aU.team[EB]=c.kvRow(iB,c.ROLES[EB])end
aU.fuse=c.note(dc,"")aU.note,aU.noteI=c.note(dc,"The team picks what to adopt and wish for. Keep one to set it yourself.","lock-closed")
aU.note.Parent.Visible=false local mn=c.searchBar(dc,"Search pets",{"All","In a team","Turned on"})aU.bar,aU.q,aU.view=mn,"",1
c.on(mn.box:GetPropertyChangedSignal("Text"),function()local tq=b5(mn.box.Text)if tq==aU.q then return end aU.q=tq
task.delay(0.25,function()if j.alive and c.lit.pet==aU and aU.q==tq then D.build()end end)end)for EC=1,3 do ad(mn[EC],function()aU.view=EC D.build()end)end
c.petList=V("Frame",{Size=UDim2 .new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,BorderSizePixel=0,
LayoutOrder=c.nextIn(dc)},dc)c.list(c.petList,6)D.build()end c.gone.pet=function()D.rows,D.built,c.lit.pet={},false,nil end
D.RC=h3 function D.state(Si)local mo=y.Pets[Si]or{}return mo.b and(mo.g and"BIG"or"ANY")or"",mo.w==true,tonumber(mo.f)==-1
end function D.paintRow(tr)local ej=D.rows and D.rows[tr]if not ej then return end local mp,ED,EE=D.state(tr)
ej.st={b=mp,w=ED,f=EE and"KEEP"or"AUTO"}c.put(ej.b,mp==""and"Adopt"or(mp=="BIG"and"Big only"or"Any size"))local Sj=(c.petLocked(tr)and 0.45)or 0
for mq,EF in pairs({[ej.b]=mp~="",[ej.w]=ED,[ej.f]=EE})do local EG=mq~=ej.f and Sj or 0 c.prop(mq,"BackgroundTransparency",EF and EG or 1)
c.prop(mq,"TextColor3",EF and z.t1 or z.t2)c.prop(mq,"TextTransparency",EG)end end function c.petLocked(Sk)return c.tm()~=nil and tonumber((y.Pets[Sk]or{}).f)~=-1 end
function D.flag(mr,fR)if fR~="f"and c.petLocked(mr)then c.toast("The team sets this one. Tap Keep first to set it yourself","lock")return end
local aP=y.Pets[mr]or{}if fR=="f"then aP.f=tonumber(aP.f)~=-1 and-1 or nil elseif fR=="b"then if not aP.b then aP.b,aP.g=true,nil elseif not aP.g then aP.g=true else aP.b,aP.g=nil,nil end
elseif aP[fR]then aP[fR]=nil else aP[fR]=true end y.Pets[mr]=(aP.b or aP.g or aP.w or aP.f)and aP or nil D.paintRow(mr)
D.liveAt=0 c.saveSoon()end function D.paintAll()for Sl in pairs(D.rows or{})do D.paintRow(Sl)end for Yq,Sm in ipairs({"pbT","pwT","pfT"})do c.sync(Sm)end
end function F.planText(Sn)local So=F.dreamT if not So then return"working the plan out..."end local Sp,Sq=F.needFor(""),F.needFor("Big")
local ek={("%d copies make a Big, %d Bigs a Huge | %d pets worn"):format(Sp,Sq,F.slots())}for Yr,EH in ipairs(F.dreamTeams or{})do ek[#ek+1]=EH.team:upper()..": "..table.concat(EH.names,", ")end
local EI,EJ,EK=F.toGo(Sn)ek[#ek+1]=(EI+EJ+EK==0)and"every planned pet is there"or("to go: %d Huge, %d Big | %d more copies to find"):format(EI,EJ,EK)
if F.fuseMsg~=""then ek[#ek+1]=F.fuseMsg end return table.concat(ek,"\n")end function F.toGo(Sr)local ts,tt,tu=0,0,0
for EL,EM in pairs(F.dreamT or{})do local EN,Ss=F.have(EL,Sr)local Ys,St=F.goal(EL)ts=ts+math.max(0,EM.Huge-EN.Huge)
tt=tt+math.max(0,EM.Big-EN.Big)tu=tu+math.max(0,St-Ss)end return ts,tt,tu end function c.petStatus(EO,EP)if not EP then return""end
local ms,mt=F.goal(EO)if not ms then return""end local Su,tv=F.have(EO,EP)local iC=(ms.Huge>0 and"Huge")or(ms.Big>0 and"Big")or""
local tw,el=Su[iC]or 0,ms[iC]or 0 if iC==""then return("%d of %d"):format(math.min(tw,el),el),tv>=mt end if tv>=mt and tw>=el then return("%s %d of %d"):format(iC,el,el),true end
return("%s %d of %d"):format(iC,math.min(tw,el),el),false,("%d/%d copies"):format(math.min(tv,mt),mt)end function D.live()
if not D.built then D.build()return end if H()-(D.liveAt or 0)<1 then return end D.liveAt=H()local EQ,bZ,em=D.wishes(),D.data(),c.lit.pet
local mu=bZ~=D.liveD or H()-(D.liveFull or 0)>5 D.liveD=bZ if mu then D.liveFull=H()end for iD,aQ in pairs(D.rows)do
if mu then aQ.stat=F.status(iD,bZ)aQ.word,aQ.full,aQ.more=c.petStatus(iD,bZ)end if mu then D.paintRow(iD)end local iE=EQ[iD]and math.ceil(EQ[iD]/60)
aQ.desc.Text=(iE and("wishing %dm | "):format(iE)or"")..(aQ.stat and(aQ.stat.." | ")or"")..aQ.boostText local dd=aQ.word or""
if iE then dd=(dd~=""and dd..", "or"")..("wish %d min"):format(iE)end if aQ.more and c.wide(aQ.nice.."  ","body")+c.wide(dd..", "..aQ.more,"tiny")<=c.L.sinner-194 then dd=dd..", "..aQ.more end
c.put(aQ.name,dd==""and aQ.nice or(aQ.nice.."  "..c.part(dd,"tiny",(aQ.full and not iE)and z.good or z.t2)))end
if not em then return end c.prop(em.note.Parent,"Visible",c.tm()~=nil)local mv,mw=D.buyMsg or"",D.wishMsg or""
local ER,ES=bZ and#(bZ.pets or{})or 0,bZ and tonumber(bZ.maxOwned)or 60 local mx=tonumber(O:GetAttribute("PetWishCredits"))or 0
c.pInfo.Text=("pets %d/%d | cash $%s%s\nadopt: %s\nwish: %s"):format(ER,ES,aS(D.money()),mx>0 and(" | free wishes "..mx)or"",
mv~=""and mv or"-",mw~=""and mw or"-")c.sub(c.sw[c.pbT],(mv~=""and c.stop(c.say(mv))or"Watching the pen.")..(" %d of %d pets."):format(ER,ES))
c.sub(c.sw[c.pwT],(mw~=""and c.stop(c.say(mw))or"Looking for what to wish for.")..(mx>0 and(" %d free wishes."):format(mx)or""))
if not mu then return end c.planInfo.Text=F.planText(bZ)for Yt,Sv in pairs(em.team)do c.put(Sv,F.dreamT and"None"or"Working it out.")end
for Yu,ty in ipairs(F.dreamT and F.dreamTeams or{})do local ET=em.team[ty.team]or em.team[tostring(ty.team):lower()]
if ET then c.put(ET,(table.concat(ty.names,", "):gsub("(%d)x ","%1 ")))end end if F.dreamT then local EU,EW,EX=F.toGo(bZ)
local de={}if EU>0 then de[#de+1]=EU.." Huge"end if EW>0 then de[#de+1]=EW.." Big"end if EX>0 then de[#de+1]=EX.." copies"end
c.put(em.togo,#de==0 and"You have every pet they need"or(table.concat(de,", ").." to go"))end c.put(em.fuse,("%d copies fuse into a Big, %d Bigs into a Huge.%s"):format(F.needFor(""),F.needFor("Big"),F.fuseMsg~=""and(" "..c.tidy(F.fuseMsg)..".")or""))
end function c.stop(Sw)return(Sw:gsub("[%.%s]*$","."))end function D.build()if not rawget(c,"petList")then D.built=false return end
local en,cy,EY=D.info(),c.lit.pet or{},c.scope c.fresh("petList")c.scope="petList"for Yv,EZ in ipairs(c.petList:GetChildren())do if EZ:IsA("GuiObject")then EZ:Destroy()end end
c.ord[c.petList]=nil D.rows,D.liveAt,D.liveFull={},0,0 if cy.bar then for E0=1,3 do c.lit2(cy.bar[E0],cy.view==E0)end end
if not en then c.empty(c.petList,"The pets have not loaded yet. They appear here in a moment.")D.built,c.scope=false,EY
return end local eo,E1={},D.order()for Sx=#E1,1,-1 do local iF=E1[Sx]local Sy,Sz,SA=D.state(iF)local SB=(cy.q or"")==""or b5(D.nice(iF)):find(cy.q,1,true)
if SB and(cy.view~=2 or F.goal(iF))and(cy.view~=3 or Sy~=""or Sz or SA)then local tz=en.Pets[iF].rarity or"?"
eo[tz]=eo[tz]or{}table.insert(eo[tz],iF)end end local fS={}for E2 in pairs(eo)do if not table.find(en.Rarities or{},E2)then fS[#fS+1]=E2 end end
for E3=#(en.Rarities or{}),1,-1 do if eo[en.Rarities[E3]]then fS[#fS+1]=en.Rarities[E3]end end for Yw,my in ipairs(fS)do
local E4=c.plain(c.petList,32)af(c.box(E4,0,13,10,10,h3[my]or z.none),3)c.tx(E4,c.rarName(my),"bodyb",z.t1,UDim2 .new(0,19,0,8),UDim2 .new(1,-19,0,20))
local SC=c.plain(c.petList,#eo[my]*56,z.surf)for E5,iG in ipairs(eo[my])do local iH=c.box(SC,c.L.spad,(E5-1)*56,{1,-2*c.L.spad},56)
c.hair(iH,E5)local SD,SE=pcall(function()return en.describe(iG)end)local ep,mz=0,{}for Yx,iI in ipairs({{"f","Keep",52},{"w","Wish",52},{"b","Adopt",78}})do
ep=ep-iI[3]local tA=V("TextButton",{Text=iI[2],Font=as.m,TextSize=c.KIND.tinym[2],TextColor3=z.t2,BackgroundColor3=z.ctl2,BackgroundTransparency=1,
BorderSizePixel=0,AutoButtonColor=true,Position=UDim2 .new(1,ep,0,13),Size=UDim2 .new(0,iI[3],0,30)},iH)af(tA,8)
c.on(tA.MouseButton1Click,function()D.flag(iG,iI[1])end)mz[iI[1]]=tA ep=ep-4 end local tB=SD and tostring(SE)or""
D.rows[iG]={b=mz.b,w=mz.w,f=mz.f,nice=D.nice(iG),boostText=tB,row=iH,desc={Text=tB},name=c.rich(c.tx(iH,D.nice(iG),"body",z.t1,UDim2 .new(0,0,0,10),UDim2 .new(1,ep-4,0,19)))}
c.tx(iH,c.tidy(tB),"tiny",z.t2,UDim2 .new(0,0,0,30),UDim2 .new(1,ep-4,0,16))end end if#fS==0 then c.empty(c.petList,cy.view==3 and"No pet has Adopt, Wish or Keep on."or(cy.view==2 and"No team is worked out yet."or"No pet by that name."))end
D.built=true c.scope=EY D.paintAll()end function J.names()local tC={"(none)"}for Yy,SF in ipairs((J.teams()))do tC[#tC+1]=SF.name end
return tC end function J.cycle(tD,SG)local tE=J.names()local SI=table.find(tE,y[tD]~=""and y[tD]or"(none)")or 1
J.choose(tD,tE[((SI-1+SG)%#tE)+1])end function J.choose(SJ,E6)y[SJ]=E6=="(none)"and""or E6 J.paint()c.saveSoon()
end c.pages.team=function(SK)c.teamList=SK J.build()end c.gone.team=function()J.built,J.pick,c.lit.team=false,{},nil end
function J.build()local fT=rawget(c,"teamList")if not fT then return end local mA,fU=c.surf(fT),{wax={}}c.lit.team=fU
J.pick={}c.tmT=c.switch(mA,"AUTO TEAMS: OFF","Switch teams by itself","The right saved team for each moment.")
c.tmBuild=c.switch(mA,"AUTO BUILD TEAMS: OFF","Rebuild teams","Again after new pets or fuses.",{pre=function(E7)
local SL,SM,SN=c.btn(E7 .b,"Rebuild now",{small=true})c.tmBuildNow=c.add(E7,SL,SM,SN)end})ad(c.tmBuildNow,function()
if J.editing then c.toast("Already working on the teams","warn")return end F.buildMsg="building..."J.paint()task.spawn(function()local SO,SP=pcall(F.rebuild,"you asked")if not SO then K("BUILD ERR "..tostring(SP))end end)
end)c.sect(fT,"Which team when")mA=c.surf(fT)local function mB(iJ,SQ,SR)local tF=c.srow(mA,SQ,SR)local eq=V("TextButton",{Text="",Font=as.m,TextSize=c.KIND.body[2],TextColor3=z.t1,BackgroundColor3=z.well,BorderSizePixel=0,AutoButtonColor=true,
TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2 .new(0,148,0,36)},tF.b)
af(eq,9)c.pad(eq,12,0,34,0)local E8=V("TextButton",{Text=c.iconR and""or"v",Font=as.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},eq)c.icon(E8,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
c.add(tF,eq,148,36)c.geo(tF)ad(eq,function()J.cycle(iJ,1)end)ad(E8,function()local tG=J.names()local E9={}for SS,E_ in ipairs(tG)do E9[SS]=E_=="(none)"and"None"or E_ end
c.menu(eq,E9,table.find(tG,y[iJ]~=""and y[iJ]or"(none)"),function(ST)J.choose(iJ,tG[ST])end)end)J.pick[iJ]=eq
end mB("TeamNormal","Everyday","Money and luck, most of the time.")mB("TeamFull","All stations busy","Money and wax speed.")
mB("TeamGlaze","Glazing",("Goes on %d s before a wax finishes."):format(J.lead()))mB("TeamWax","Placing wax","Gives new waxes a head start.")
fU.count=c.sect(fT,"Your waxes"," ")fU.surf=c.surf(fT,0)fU.none=c.kvRow(fU.surf,"",0)c.put(fU.none,"Waxes appear here with the time they have left.")
J.built=true J.paint()end function J.paint()if not J.built then return end for Yz,SU in ipairs({"tmT","tmBuild"})do c.sync(SU)end
local er,tH=c.lit.team,{}for YA,SV in ipairs((J.teams()))do tH[SV.name]=true end for SW,Fa in pairs(J.pick)do
local es=y[SW]c.put(Fa,es==""and"None"or(tH[es]and es or(es..", missing")))c.prop(Fa,"TextColor3",(es~=""and not tH[es])and z.bad or(es==""and z.t2 or z.t1))
end c.tmLead.Text=tostring(y.GlazeLead)c.tmInfo.Text=(J.msg or"")..("\nswitches %d | finished %d | glazed %d | fused %d"):format(J.switches,J.finished,J.glazed,F.fused)
..(F.buildMsg~=""and("\n"..F.buildMsg)or"")local tI,mC,fV=D.srv(),{},J.list or{}for YB,mD in ipairs(fV)do mC[#mC+1]=("st %-2s %-22s %9s  helps %d"):format(mD.st.Name,ax(aa(mD.name)):sub(1,22),J.clock(mD.ends-tI),mD.helps)
end c.tmList.Text=#mC>0 and table.concat(mC,"\n")or"no waxes running"if not er then return end local Fb=tostring(J.msg or""):match("^on: (.-) | ")or tostring(J.msg or""):match("^on: ([^>|]+)")
local SX=fV[1]and("Next wax done in %s."):format(c.dur(fV[1].ends-tI))or"No wax is running."c.sub(c.sw[c.tmT],(y.Teams and Fb)and("Wearing %s. %s"):format((Fb:gsub(" %->.*","")),SX)or(y.Teams and c.stop(c.say(J.msg))or"Off: you keep the pets you wear."))
c.sub(c.sw[c.tmBuild],F.buildMsg~=""and c.stop(c.say(F.buildMsg))or"Again after new pets or fuses.")c.put(er.count,("%d team switches, %d finished, %d glazed, %d fused"):format(J.switches,J.finished,J.glazed,F.fused))
c.prop(er.none.Parent,"Visible",#fV==0)for iK=1,math.max(#fV,#er.wax)do local df,cz=fV[iK],er.wax[iK]if df and not cz then
local fW=V("Frame",{Size=UDim2 .new(1,0,0,34),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=10+iK},er.surf)
c.hair(fW,iK)cz={f=fW,a=c.tx(fW,"","smallm",z.t1,UDim2 .new(0,0,0,0),UDim2 .new(0,90,1,0)),b=c.tx(fW,"","small",z.t1,UDim2 .new(0,96,0,0),UDim2 .new(1,-96-184,1,0)),
h=c.tx(fW,"","small",z.t2,UDim2 .new(1,-180,0,0),UDim2 .new(0,80,1,0),true),t=c.tx(fW,"","small",z.t2,UDim2 .new(1,-96,0,0),UDim2 .new(0,96,1,0),true)}
er.wax[iK]=cz end if cz then c.prop(cz.f,"Visible",df~=nil)end if df then c.put(cz.a,"Station "..df.st.Name)c.put(cz.b,c.nice(aa(df.name)))
c.put(cz.h,df.helps..(df.helps==1 and" help"or" helps"))c.put(cz.t,c.dur(df.ends-tI))end end end c.pages.srv=function(dg)
local tJ=c.surf(dg)c.helpT=c.switch(tJ,"HELP WAXES: OFF","Help with waxes","Finishes other players' waxes: this earns Derby points.")
c.helpGT=c.switch(tJ,"GUILD CALLS: OFF","Answer guild calls","When a guildmate asks for help.")c.gxpT=c.switch(tJ,"GUILD XP BUYS: OFF","Buy Guild XP gifts","Spends your Guild Points in the guild shop.")
c.srvHelp=c.note(dg,"")c.sect(dg,"Campfire")c.campT=c.switch(c.surf(dg),"CAMPFIRE: OFF","Sit at the campfire","50% more cash for each player sitting there.")
c.srvCamp=c.note(dg,"")c.sect(dg,"Ghost")c.ghostT=c.segs(c.surf(dg),"GHOST: OFF","Hide your character","Fully means under the ground all the time.",
{{"Off","OFF"},{"While helping","HELPS ONLY"},{"Fully","FULL"}},function(SY)o.setGhost(SY-1)end,{wide=true})c.srvGhost=c.note(dg,"")
end c.pages.adm=function(dh)local et=c.L local b0={}c.lit.adm=b0 local mE=c.plain(dh,94,z.surf)b0 .dot=c.dotAt(mE,et.spad,17,8,z.good)
b0 .dot.Visible=false b0 .head=c.tx(mE,"Next admin show","small",z.t2,UDim2 .new(0,et.spad,0,12),UDim2 .new(1,-2*et.spad,0,18))
c.admBig=c.tx(mE,"-","num",z.t1,UDim2 .new(0,et.spad,0,32),UDim2 .new(1,-2*et.spad,0,28))c.admSub=c.tx(mE,"","small",z.t2,UDim2 .new(0,et.spad,0,63),UDim2 .new(1,-2*et.spad,0,18))
c.sect(dh,"During a show")local Fc=c.surf(dh)c.shT=c.switch(Fc,"GRAB SHOWER: ON","Catch the butter shower","Wanted butters first, then the rarest.")
c.snapT=c.switch(Fc,"SNAP GLAZE: ON","Glaze team for the snap","For the moment every wax finishes at once.")c.admStat=c.note(dh,"")
c.sect(dh,"Boosts right now")b0 .boost=c.surf(dh,0)b0 .none=c.kvRow(b0 .boost,"",0)c.put(b0 .none,"No admin boost is running.")
b0 .rows={}c.sect(dh,"Show feed")b0 .feed=c.logRows(dh,8)end function E.admPaint()local bf,cA=c.lit.adm,D.srv()
if not(bf and c.built.adm)then return end local di pcall(function()E.aac=E.aac or require(aq:FindFirstChild("AdminAbuseClient"))
di=E.aac:GetState()end)local iL,dj,iM="Nothing planned","The game has not announced one.",false if type(di)=="table"then
local iN,bt,dk=tostring(di.Phase or""),tonumber(di.StartsAt),tonumber(di.EndsAt)if bt and bt<1e9 then bt=nil end
if dk and dk<1e9 then dk=nil end if iN=="Countdown"and bt then iL,dj="Starts in "..J.clock(bt-cA),os.date("%A %H:%M",math.floor(bt))..", your time"
elseif iN=="Live"and dk then iL,dj,iM=J.clock(dk-cA).." left","The farm is grabbing, waxing and glazing through it",true
elseif iN~=""and iN~="Idle"and dk and dk>cA then iL,dj=c.tidy(iN)..", "..J.clock(dk-cA).." left","After the show"
elseif bt and bt>cA then iL,dj=os.date("%A %H:%M",math.floor(bt)),"In "..c.dur(bt-cA)..", your time"elseif bt then
dj="The last one was "..os.date("%a %d %b, %H:%M",math.floor(bt))..", your time"end if type(di.Kind)=="string"and di.Kind~=""then dj=c.stop(dj).." "..c.tidy(di.Kind)end
end c.put(c.admBig,iL)c.put(c.admSub,dj)c.put(bf.head,iM and"The show is on"or"Next admin show")c.prop(bf.dot,"Visible",iM)
c.prop(bf.head,"Position",UDim2 .new(0,c.L.spad+(iM and 17 or 0),0,12),iM)local bI,tK={},aq:FindFirstChild("AdminShow")
if tK then local SZ,S0=pcall(function()return tK:GetAttributes()end)for Fd,fX in pairs(SZ and S0 or{})do local mF=type(Fd)=="string"and Fd:match("^(.-)Mult$")
local tL=mF and tonumber(tK:GetAttribute(mF.."Until"))if mF and type(fX)=="number"and fX~=1 and fX~=0 and tL and tL>cA then
bI[#bI+1]={(mF:gsub("(%l)(%u)","%1 %2")),("%s times, %s left"):format((fX%1==0)and tostring(fX)or("%.2f"):format(fX),J.clock(tL-cA))}
end end end table.sort(bI,function(S1,S2)return S1[1]<S2[1]end)local mG={}for YC,Fe in ipairs(bI)do mG[#mG+1]=Fe[1].."  "..Fe[2]end
c.admBoost.Text=#mG>0 and table.concat(mG,"\n")or"no admin boost running right now"c.prop(bf.none.Parent,"Visible",#bI==0)
for dl=1,math.max(#bI,#bf.rows)do if bI[dl]and not bf.rows[dl]then local S3=c.scope c.scope="adm"bf.rows[dl]={c.kvRow(bf.boost,"",160)}
c.scope=S3 end local tM=bf.rows[dl]c.prop(tM[1].Parent,"Visible",bI[dl]~=nil)if bI[dl]then c.put(tM[2],bI[dl][1])c.put(tM[1],bI[dl][2])end
end local mH=0 for YD in pairs(ac.drops)do mH=mH+1 end local tN=E.snapAt and(E.snapAt-cA)c.put(c.admStat,("%d caught, %d missed%s. %s"):format(ac.got,ac.miss,mH>0 and(", "..mH.." falling")or"",
tN and tN>0 and("The snap comes in "..c.dur(tN)..".")or"No snap coming."))c.admFeed.Text=#E.feed>0 and table.concat(E.feed,"\n",math.max(1,#E.feed-6))or"nothing yet"
if c.lit.feedN~=#E.feed or not bf.fed then bf.fed,c.lit.feedN=true,#E.feed local tO={}for Ff=#E.feed,math.max(1,#E.feed-7),-1 do
local S4,S5=tostring(E.feed[Ff]):match("^(%d%d:%d%d) (.*)$")tO[#tO+1]={S4 or"",(tostring(S5 or E.feed[Ff]):gsub("(%l)(%u)","%1 %2"))}
end bf.feed(tO,"What the show does appears here as it happens.")end end c.pages.set=function(b1)local tP,eu=c.L,{}
c.lit.set=eu local aR=c.surf(b1)if not tP.phone then eu.size=c.segs(aR,"WINDOW: "..(j.winSize or"Normal"),"Window size",nil,{{"Compact","Compact"},{"Normal","Normal"},{"Large","Large"}},function(YE,Fg)
if Fg==j.winSize then return end j.winSize=Fg task.defer(function()c.restyle()bq(c.root,true)j.winPos=ii(c.root)
end)end)end c.startT=c.switch(aR,"START FARMING ON LOAD: ON","Start farming when it loads","Start and Stop change this too.")
c.rejT=c.switch(aR,"AUTO REJOIN: ON","Rejoin after a disconnect","Comes back by itself, also after a server restart.",{pre=function(Fh)
local S6,S7,S8=c.btn(Fh.b,"Rejoin now",{small=true})c.rejB=c.add(Fh,S6,S7,S8)end})ad(c.rejB,function()if j.rejoining then
c.toast(c.tm()and"Rejoin from Roblox yourself: from here it would be a public server"or"Already rejoining","warn")
return end c.toast("Rejoining")gv("you asked")end)local av=c.srow(aR,"Load by itself","Runs Churn every time you join the game.",{grow=false})
local ev,ew,ex=c.btn(av.b,"Install",{small=true,w=c.wide("Installed","smallb")+24})c.autoB=c.add(av,ev,ew,ex)
c.geo(av)eu.auto=av ad(c.autoB,function()if c.booted()then c.toast("Already installed: your accounts start by themselves")return end
local tQ,tR=H7()c.autoMsg.Text=tQ and("installed. "..tR)or("failed: "..tR)K(c.autoMsg.Text)c.toast(tQ and"Installed: it starts every time you join"or c.tidy(tR),tQ and"good"or"warn")
c.paint.set()end)c.pfInfo=c.sect(b1,"Performance"," ")aR=c.surf(b1)c.pfCalm=c.switch(aR,"NO ANIMATIONS: OFF","No animations","Stack wobble, rainbows and walking pets.")
c.pfLite=c.switch(aR,"LITE MODE: OFF","Lite mode","Skips the roll show, fireworks, toppings and labels.")c.pfBases=c.segs(aR,"BASES: ALL DRAWN","Hide bases","Hidden bases also leave memory.",{{"Off","ALL DRAWN"},{"Others'","OTHERS HIDDEN"},{"All","ALL HIDDEN"}},
function(S9)o.setBases(S9-1)end)c.pfHud=c.switch(aR,"HIDE GAME HUD: OFF","Hide the game's menus")c.pfRender=c.switch(aR,"STOP 3D: OFF","Turn off 3D","Blanks the world behind this window: saves the most.")
c.pfFps=c.segs(aR,"FPS CAP: GAME","Frame rate limit","Lower keeps the computer cooler.",{{"Off","GAME"},{"30","30"},{"15","15"},{"10","10"}},function(S_)c.setFps(o.CAPS[S_])end)
av=c.srow(aR,"Rejoin when memory passes","Helping pauses before that. 0 means never.")eu.mem=av c.pfMem=c.add(av,c.field(av.b,tostring(y.MemLimit),"1250",104,"MB"),104,36)
av.box=c.pfMem c.sw[c.pfMem]=av c.geo(av)c.commit(c.pfMem,function(Ta)local tS=tonumber(Ta)if not(tS and tS>=0)then return false,"Use a number of MB, or 0 for never"end
y.MemLimit=math.floor(tS)return true end,function()return tostring(y.MemLimit)end)c.sect(b1,"Saved setups")aR=c.surf(b1)
av=c.srow(aR,"Setup","All settings of this window.",{wide=true,grow=false})eu.setup=av c.cfgName=c.add(av,c.field(av.b,j.config or"default","Name",190),190,36)
c.cfgName:FindFirstChildOfClass("UIPadding").PaddingRight=UDim.new(0,34)c.cfgPick=V("TextButton",{Text=c.iconR and""or"v",Font=as.b,TextSize=15,TextColor3=z.t3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,
Position=UDim2 .new(1,0,0,0),Size=UDim2 .new(0,34,1,0)},c.cfgName)c.icon(c.cfgPick,"chevron-small-down",16,z.t3,UDim2 .new(0,8,0.5,-8))
ev,ew,ex=c.btn(av.b,"Load",{small=true})c.cfgLoad=c.add(av,ev,ew,ex)ev,ew,ex=c.btn(av.b,"Save",{small=true})c.cfgSave=c.add(av,ev,ew,ex)
c.geo(av)c.cfgAuto=c.switch(aR,"LOAD IT ON LAUNCH: OFF","Load this setup at launch","Off",{grow=false})c.cfgWire()
c.sect(b1,"Your game passes")aR=c.surf(b1,0)eu.pass={}for Tb,Tc in ipairs({"VIP","Auto Roll","Fast Wax","Fuse Pass","Pet bag","Pet slots","Free wishes"})do
local tT=c.kvRow(aR,Tc)tT.Size=UDim2 .new(1,-(116+112),0,34)eu.pass[Tb]={tT,c.tx(tT.Parent,"","small",z.t2,UDim2 .new(1,-108,0,0),UDim2 .new(0,108,0,34),true)}
end c.sect(b1,"Shut down")av=c.srow(c.surf(b1),"Shut down Churn","Stops the farm and removes this window.")local Fi=c.wide("Tap again to shut down","smallb")+24
c.killB=c.btn(av.b,"Tap again to shut down",{small=true,kind="danger",w=Fi})c.killB.Position,c.killB.Visible=UDim2 .new(1,-Fi,0.5,-16),false
ev,ew,ex=c.btn(av.b,"Shut down",{small=true,kind="danger"})c.killAsk=c.add(av,ev,ew,ex)c.geo(av)ad(c.killAsk,function()
c.killAsk.Visible,c.killB.Visible=false,true local Fj,Td=c.killAsk,c.killB task.delay(4,function()if j.alive and Fj.Parent then Fj.Visible,Td.Visible=true,false end end)
end)ad(c.killB,function()c.kill()end)c.tx(c.plain(b1,18),("Churn %s for Stack A Butter Squishy. Drag the window by its top edge."):format(eH),"tiny",z.t2,UDim2 .new(0,tP.spad,0,0),UDim2 .new(1,-tP.spad,1,0))
end function c.booted()return aB.SAB_ALT_BOOT~=nil or aB.SAB_BOOTING~=nil or c.tm()~=nil end c.def.cfgAuto={get=function()return"LOAD IT ON LAUNCH: "..((j.autoload and j.autoload~="")and j.autoload or"OFF")end}
function c.passes()local aV=function(Te)return O:GetAttribute(Te)end local tU=function(Tf)return Tf and"Yes"or"No"end
local mI=D.data()local Tg=(aV("FusePass")==true and"Yes")or(aV("FusePass4")==true and"Fuse Pass 4")or(aV("FusePass5")==true and"Fuse Pass 5")or"No"
local Th,Fk=tonumber(aV("PetEquipBought"))or 0,tonumber(aV("PetWishCredits"))or 0 return{{"1.5 times the money, 50% more while away",tU(aV("VIP")==true)},
{aV("AutoRoll")==true and"The farm sets what it stops on"or"Not needed: the lever is pulled for it",tU(aV("AutoRoll")==true)},
{aV("SuperFastWax")==true and"Waxes take half the time"or(aV("FastWax")==true and"Waxes take two thirds of the time"or"Shorter waxes"),
aV("SuperFastWax")==true and"Super Fast"or tU(aV("FastWax")==true)},{("%d copies per fuse"):format(F.needFor("")),Tg},
{("%d of %d pets"):format(mI and#(mI.pets or{})or 0,tonumber(mI and mI.maxOwned)or 60),(aV("PetInventory50")==true and aV("PetInventory100")==true)and"Both passes"or((aV("PetInventory50")==true or aV("PetInventory100")==true)and"Bigger"or"Standard")},
{("%d worn"):format(F.slots()),("%d of 3 extra"):format(Th)},Fk>0 and{"Used before cash",tostring(Fk)}or false}
end c.pages.alt=function(Ti)local Tj=c.surf(Ti,0)local Tk=c.plain(Tj,62)c.altNote=c.tx(Tk,"The team module is not running on this account. Load the farm with altboot.lua to see all accounts here.","small",z.t2,UDim2 .new(0,0,0,13),UDim2 .new(1,0,0,36))
c.altNote.TextWrapped,c.altNote.TextTruncate=true,Enum.TextTruncate.None end c.gone.alt=function()c.lit.alt=nil end
function c.altBuild(Fl)local bJ,Tl,ap=c.alt,c.L,{rows={}}c.build("alt")c.altNote.Parent.Parent.Visible=false local Tm=c.scope
c.scope="alt"c.lit.alt=ap ap.stats=c.stats(bJ,{"Connected","Together","Derby this week"})ap.table=c.surf(bJ,0)
local Fm=Tl.phone and{{"Best of 150",104,248},{"Income /s",62,134},{"",0,0},{"Derby /h",62,62}}or{{"Best butters of 150",122,346},{"Income /s",66,212},{"Stations",60,134},{"Derby /h",64,64}}
ap.cols=Fm local Fn=c.plain(ap.table,32)c.tx(Fn,"Account","tiny",z.t3,UDim2 .new(0,19,0,0),UDim2 .new(0.4,0,1,0))
ap.heads={}for Fo,tV in ipairs(Fm)do ap.heads[Fo]=c.tx(Fn,tV[1],"tiny",z.t3,UDim2 .new(1,-tV[3],0,0),UDim2 .new(0,tV[2],1,0),Fo>1)end
ap.off=c.srow(c.surf(bJ),"Closing the laptop?","Every account finishes what it is doing and saves first.",{grow=false})
local Tn,To,Tp=c.btn(ap.off.b,"Get ready",{icon="moon"})ap.offB=c.add(ap.off,Tn,To,Tp)c.geo(ap.off)ap.sNext=c.sect(bJ,"Coming up"," ")
ap.next=c.surf(bJ,0)ap.nextRows={}ap.sMe=c.sect(bJ,"This account"," ")ap.me=c.surf(bJ,0)ap.meRows={}if Fl.feed then
c.sect(bJ,"Main account only")ap.feedB=c.switch(c.surf(bJ),"SHARE: ON","Share best butters",Fl.feed.sub)ad(ap.feedB,function()if ap.v.feed.act then c.anim=2 pcall(ap.v.feed.act)c.anim=nil end end)
end c.sect(bJ,"Team activity")ap.log=c.logRows(bJ,8)ad(ap.offB,function()if ap.v.off.act then pcall(ap.v.off.act)end end)
c.scope=Tm return ap end function c.altRow(tW,Fp)local YF,ey=c.L,tW.cols local dn=V("TextButton",{Text="",BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Size=UDim2 .new(1,0,0,50),LayoutOrder=10+Fp},tW.table)
c.box(dn,0,0,{1,0},1,z.hair)local bu={b=dn,dot=c.dotAt(dn,0,21,8)}bu.name=c.tx(dn,"","body",z.t1,UDim2 .new(0,19,0,7),UDim2 .new(1,-(ey[1][3]+19),0,19))
bu.sub=c.tx(dn,"","tiny",z.t2,UDim2 .new(0,19,0,27),UDim2 .new(1,-(ey[1][3]+19),0,16))bu.track=af(c.box(dn,0,0,ey[1][2]-38,6,z.well),3)
bu.track.Position=UDim2 .new(1,-ey[1][3],0,22)bu.bar=af(c.box(bu.track,0,0,10,{1,0},z.butter),3)for tX,Fq in ipairs({"best","inc","st","dph"})do
bu[Fq]=c.tx(dn,"","body",z.t1,UDim2 .new(1,-ey[tX][3],0,0),UDim2 .new(0,ey[tX][2],1,0),true)if ey[tX][2]==0 then bu[Fq].Visible=false end
end c.on(dn.MouseButton1Click,function()if bu.why then c.toast(bu.why,"warn")end end)tW.rows[Fp]=bu return bu
end function c.kvRows(Tq,tY,Fr)for tZ=1,math.max(#Fr,#tY)do local fY,fZ=Fr[tZ],tY[tZ]if fY and not fZ then fZ={c.kvRow(Tq,fY[1])}tY[tZ]=fZ end
c.prop(fZ[1].Parent,"Visible",fY~=nil)if fY then c.put(fZ[2],fY[1])c.put(fZ[1],fY[2])end end end function c.altPaint(aC)
if j.hidden or c.isMini or c.tab~="alt"then return end local an=c.lit.alt if not an or not an.table.Parent or(aC.feed~=nil)~=(an.feedB~=nil)then c.evict("alt")an=c.altBuild(aC)end
an.v=aC local Tr=c.scope c.scope="alt"c.put(an.stats[1].v,aC.connected)c.put(an.stats[2].v,"$"..aC.together.." "..c.part("a second","small",z.t2))
c.put(an.stats[3].v,aC.derby.." "..c.part("points","small",z.t2))local t0=nil for YG,Ts in ipairs(aC.rows)do t0=t0 or Ts.cap end
c.put(an.heads[1],(c.L.phone and"Best of "or"Best butters of ")..tostring(t0 or 150))for t4=1,math.max(#an.rows,#aC.rows)do
local aW,a1=aC.rows[t4],an.rows[t4]if aW and not a1 then a1=c.altRow(an,t4)end c.prop(a1 .b,"Visible",aW~=nil)
if aW then local Tt=(aW.state=="gone"and z.bad)or(aW.state~="ok"and z.warn)or z.good c.prop(a1 .dot,"BackgroundColor3",Tt)
c.put(a1 .name,aW.name)c.prop(a1 .name,"Font",aW.me and as.b or as.m)c.put(a1 .sub,aW.sub)c.prop(a1 .sub,"TextColor3",aW.state~="ok"and(aW.state=="gone"and z.bad or z.warn)or z.t2)
a1 .why=aW.why local mJ=tonumber(aW.best)c.put(a1 .best,mJ and tostring(mJ)or"-")local t5=mJ and math.clamp(mJ/(aW.cap or 150),0,1)or 0
c.prop(a1 .bar,"Visible",t5>0)c.prop(a1 .bar,"Size",UDim2 .new(t5,0,1,0),t5)c.put(a1 .inc,aW.inc)c.put(a1 .st,aW.stations)c.put(a1 .dph,aW.dph)
end end c.sub(an.off,aC.off.sub)if an.offB.Text~=aC.off.title then an.offB.Text=aC.off.title local Fs=c.wide(aC.off.title,"bodyb")+28+26
an.off.ctl[1][2]=Fs an.offB.Size=UDim2 .new(0,Fs,0,36)c.geo(an.off)end c.prop(an.offB,"TextColor3",aC.off.ready and z.good or z.t1)
c.kvRows(an.next,an.nextRows,aC.next)c.put(an.sMe,aC.who)c.kvRows(an.me,an.meRows,aC.me)if an.feedB then c.put(an.feedB,aC.feed.on and"SHARE: ON"or"SHARE: OFF")c.sub(c.sw[an.feedB],aC.feed.sub)end
an.log(aC.log)c.scope=Tr end c.paint.farm=function(Ft,Tu)local az,bK=c.lit.home,c.tm()if not az then return end
local t6=c.L local cB,bv=c.isOn(),HF()c.put(az.now,j.capHit and c.say(Ft)or(cB and c.say(Ft)or"Stopped"))c.prop(az.dot,"BackgroundColor3",(j.capHit and z.bad)or(not cB and z.t3)or(Tu=="bad"and z.warn)or z.good)
c.tgt.Text=(#bv==0)and"nothing ticked - pick butters in the Butters tab"or("buying: "..((#bv<=3)and table.concat(bv,", ")or(#bv.." butters ticked")))
local f0=(cB and y.Collect)and math.max(0,math.ceil((y.Every-(H()-j.lastCollect))/5)*5)or nil local dp if#bv==0 and not E.any()then dp="Nothing is ticked. Pick butters on the Butters page."
elseif j.capHit then dp="It tries again by itself, or tap Start."elseif not cB then dp="Nothing is bought, waxed or collected until you start."
else for Fu,Tv in ipairs(bv)do if Fu<=2 then bv[Fu]=c.bare(Tv)end end dp=(#bv==0 and"Buying what the Index needs."or(#bv<=2 and"Buying "..table.concat(bv," and ").."."or"Buying "..#bv.." kinds of butter."))
..(f0 and((t6 .phone and" Next cash in "or" Next cash pickup in ")..(f0<120 and f0 .." s"or c.dur(f0))..".")or" Cash pickup is off.")
end if c.wide(dp,"small")>t6 .inner-2*t6 .spad-135 then dp=dp:gsub("^Buying .- and .-%.","Buying 2 kinds of butter.")end
c.put(az.sub,dp)c.prop(az.sub,"TextColor3",(#bv==0 and not E.any())and z.warn or z.t2)c.put(c.startB,cB and"Stop"or"Start")
c.put(c.ic[c.startB],cB and"stop-small"or"play-small")c.prop(c.startB,"BackgroundColor3",cB and z.ctl or z.butter)
c.prop(c.startB,"TextColor3",cB and z.t1 or z.ink)c.prop(c.ic[c.startB],"TextColor3",cB and z.t1 or z.ink)local f1=bK and type(bK.fill)=="table"and tonumber(bK.fill.at)and bK.fill.at>-1e8 and bK.fill or nil
c.prop(az.stick,"Visible",f1~=nil)c.prop(az.panel,"Size",UDim2 .new(1,0,0,f1 and 170 or 72),f1~=nil)if f1 then
local Fv,Fw=tonumber(f1 .best)or 0,tonumber(f1 .cap)or 150 c.stickSet(az,Fv,Fw)c.put(az.stickL,(bK.BESTNAME and c.nice(aa(bK.BESTNAME))or"Best butters").." in the stack")
c.put(az.stickN,c.part(tostring(Fv),"smallb",z.t1).." of "..Fw)end c.put(c.sBought,tostring(j.bought))c.put(c.sPlaced,tostring(j.placed))c.put(c.sSold,tostring(j.sold))c.put(c.sColl,tostring(j.collected))
c.put(az.rolls,tostring(j.rolls))c.put(az.gifts,tostring(j.gifts))c.put(az.crates,tostring(j.crates))local mK=al()
c.put(az.hands,mK and c.nice(aa(mK))or"Nothing")c.info.Text=("cash $%s | rolls %d | gifts %d | crates %d\nin hands: %s%s\nnext collect: %s"):format(aS(bw()),j.rolls,j.gifts,j.crates,
mK and ax(aa(mK))or"nothing",A.on and("   ["..A.title.." window open]")or"",f0 and("in "..f0 .."s")or"off")local Fx=(y.Help or y.HelpGuild)and N.msg or"off"
local Fy=y.Campfire and P.msg or(c.campOff(bK)and"the Derby comes first"or"off")local Fz=y.Quests and(Q.msg~=""and Q.msg or"checking...")or"off"
local FA=(M.rec.on and"on"or"")..(M.rec.off and((M.rec.on and"/"or"").."off")or"")c.helpL.Text="help  "..Fx c.campL.Text="camp  "..Fy..(o.ghostMode()>0 and(o.hold and" | ghost: hidden"or" | ghost: up")or"")
c.questL.Text="quests  "..Fz c.ixL.Text=E.msg or""c.arL.Text=M.msg~=""and M.msg or("auto roll  %s | knows %s%s"):format(M.isOn()and"running"or"stopped",
FA~=""and FA or"nothing yet",#M.rec.rules>0 and" + choices"or"")for Tw,Tx in ipairs({c.say(Fx),c.say(Fy),c.say(Fz),c.say(c.arL.Text),c.sayIndex(c.ixL.Text)})do c.put(az.parts[Tw],c.stop(Tx))end
c.prop(az.parts[4],"TextColor3",M.msg~=""and z.warn or z.t2)if az.logN~=j.logN then az.logN=j.logN local FB={}
for Ty,Tz in ipairs(gb)do FB[Ty]={c.sayLog(Tz)}end az.log(FB)end c.homeStats(az,bK)c.homeStations(az,bK)c.homeDay(az,bK)
end function c.campOff(f2)if f2==nil or H()-(c.campAt or 0)<3 then return f2~=nil and c.campNo==true end c.campAt=H()
local TA,TB=pcall(function()return(type(f2 .dm)=="table"and f2 .dm.on==true)or(type(f2 .campSkip)=="function"and f2 .campSkip())end)
c.campNo=TA and TB and true or false return c.campNo end function c.homeStats(b2,f3)local FC=tonumber(O:GetAttribute("IncomePerSecond"))
c.put(b2 .stats[1].v,FC and("$"..c.money(FC,true).." "..c.part("a second","small",z.t2))or"-")local FD=f3 and type(f3 .rates)=="table"and f3 .rates or{}
local TC,FE=tostring(FD.text or""):match("^(%d+)h: income x([%d%.]+)")c.put(b2 .stats[1].f,FE and("%sx in the last %s h"):format((FE:gsub("(%.%d)%d+$","%1")),TC)or"")
local iO=f3 and type(f3 .clan)=="table"and f3 .clan or nil if iO then local FF,t7=tonumber(FD.dph),tonumber(iO.derbyMine)
c.put(b2 .stats[2].k,"Guild Derby")c.put(b2 .stats[2].v,FF and(("%d "):format(math.floor(FF/60+0.5))..c.part("points a minute","small",z.t2))or"-")
local f4,FG=1,type(iO.derby)=="table"and type(iO.derby.standings)=="table"and iO.derby.standings or{}local mL
for YH,t8 in ipairs(FG)do if type(t8)=="table"and t8 .me then mL=tonumber(t8 .s)end end for YI,t9 in ipairs(FG)do if mL and type(t9)=="table"and not t9 .me and(tonumber(t9 .s)or 0)>mL then f4=f4+1 end end
c.put(b2 .stats[2].f,(t7 and(c.money(t7,true).." this week")or"")..(mL and((t7 and", "or"").."guild "..f4 ..((f4==1 and"st")or(f4==2 and"nd")or(f4==3 and"rd")or"th"))or""))
else c.put(b2 .stats[2].k,"Rolls")c.put(b2 .stats[2].v,tostring(j.rolls))c.put(b2 .stats[2].f,"since it started")
end local t_=D.data()c.put(b2 .stats[3].v,"$"..c.money(bw()))c.put(b2 .stats[3].f,t_ and("%d of %d pets"):format(#(t_.pets or{}),tonumber(t_.maxOwned)or 60)or"")
end function c.homeStations(dq,ez)local mM,ua=gi()c.sFree.Text=mM.."/"..ua local mN=J.list if not mN then if H()-(dq.waxAt or 0)>3 then dq.waxAt,dq.waxes=H(),J.waxes()end
mN=dq.waxes or{}end local f5,eA,f6=math.max(0,ua-mM),0,0 for YJ,FH in ipairs(mN)do if ez and ez.BEST and aa(FH.name)==ez.BEST then eA=eA+1
elseif ez and type(ez.isDerbyWax)=="function"then local TD,TE=pcall(ez.isDerbyWax,FH.name)if TD and TE then f6=f6+1 end
end end eA=math.min(eA,f5)f6=math.min(f6,f5-eA)if ez then c.meter(dq,c.L,eA,f6,f5-eA-f6,mM)else c.meter(dq,c.L,0,f5,0,mM,true)end
c.put(dq.busy,("%d of %d busy"):format(f5,ua))local FI=mN[1]c.put(dq.next,FI and("Next one done in "..c.dur(FI.ends-D.srv()))or(f5>0 and"Reading the times"or"Nothing is waxing"))
end function c.homeDay(FJ,dr)local mO,a2=D.srv(),{}c.put(FJ.reset,"resets in "..c.dur((math.floor(mO/86400)+1)*86400-mO))
local eB=dr and type(dr.clan)=="table"and dr.clan or nil if eB and eB.inClan and(tonumber(eB.n)or 0)>0 then a2[#a2+1]={"Guild quests",("%d of %d"):format(eB.done,eB.n),eB.done>=eB.n and"circle-check"or"circle"}end
local f7,iP=0,0 for YK,FK in ipairs(Q.events or{})do for YL,TF in ipairs(type(FK.st)=="table"and FK.st.quests or{})do f7,iP=f7+1,iP+(TF.done and 1 or 0)end
end if not y.Quests then a2[#a2+1]={"Event quests","off","circle"}elseif f7>0 then a2[#a2+1]={"Event quests",iP>=f7 and"done"or("%d of %d"):format(iP,f7),iP>=f7 and"circle-check"or"circle"}end
local iQ=dr and type(dr.pass)=="table"and dr.pass or nil if iQ and iQ.live and iQ.rank then a2[#a2+1]={"Event pass","rank "..tostring(iQ.rank),(tonumber(iQ.rank)or 0)>=20 and"circle-check"or"circle"}end
if aw:FindFirstChild("NightSeats")then a2[#a2+1]={"Campfire",c.campOff(dr)and"on, skipped"or"on now","clock"}
elseif dr then a2[#a2+1]={"Campfire","in "..c.dur((math.floor(mO/3600)+1)*3600-mO),"clock"}end if#a2==0 then a2[1]={"No quests found yet","","circle"}end
for TG,eC in ipairs(FJ.day)do local ds=a2[TG]c.prop(eC.l,"Visible",ds~=nil)c.prop(eC.v,"Visible",ds~=nil)c.prop(eC.i,"Visible",ds~=nil and c.iconR~=nil)
if ds then c.put(eC.i,ds[3])c.put(eC.l,ds[1])c.put(eC.v,ds[2])c.prop(eC.i,"TextColor3",ds[3]=="circle-check"and z.t2 or z.t3)
end end end c.paint.run=function()local mP=c.lit.run c.put2(c.secB,tostring(y.Every))local FL,ub,FM=iZ(),b9(),al()
c.sub(c.sw[mP.pad.b],(ub and ub.name)and(c.nice(aa(ub.name))..((FL and FL.Enabled)and""or", sold out"))or"Nothing right now")
c.sub(c.sw[mP.held.b],FM and c.nice(aa(FM))or"Nothing right now")c.sub(c.sw[mP.crate.b],(A.on or A.waiting)and tostring(A.title)or"None right now")
c.padL.Text=j.manualPad and"pad: saved"or(j.padPart and("auto: "..j.padPart.Name)or"pad: not found")c.sub(c.sw[mP.spot.b],j.manualPad and"Saved by you. To change it, stand on the pad first."
or(j.padPart and"Found by itself. To change it, stand on the pad first."or"Not found yet: stand on the pad and save the spot."))
end c.paint.but=function()if not T.bar then return end local eD=0 for YM,TH in pairs(y.Targets)do if TH then eD=eD+1 end end
local uc=ab.n..":"..#ab.rarOrder if(T.at==0 and ab.n>0)or(T.at~=0 and T.sig~=uc)or(T.view=="ticked"and T.ticked~=eD)then
T.sig,T.ticked=uc,eD c.butRender()return end T.sig,T.ticked=uc,eD c.prop(T.bar.box,"PlaceholderText",ab.n>0 and("Search %d butters"):format(ab.n)or"Search butters")
c.butInfo.Text=("%d butters, %d rarities\n%d ticked"):format(ab.n,#ab.rarOrder,eD)c.put(T.bar[2],"Ticked "..eD)
c.put(T.bar[3],T.rar and c.rarName(T.rar)or"Any rarity")c.lit2(T.bar[1],T.view=="all"and not T.rar)c.lit2(T.bar[2],T.view=="ticked")
c.lit2(T.bar[3],T.rar~=nil)for TI,TJ in pairs(T.rows)do c.tickShow(TJ,y.Targets[TI]==true)end for FN,ud in pairs(T.heads)do
local FO,ue=ab.members[FN]or{},0 for YN,TK in ipairs(FO)do if y.Targets[TK]then ue=ue+1 end end local FP=true
for YO,TL in ipairs(ud.list)do if not y.Targets[TL]then FP=false break end end c.put(ud.n,(FN=="?"and"not in a rarity yet, "or"")..("%d of %d ticked"):format(ue,#FO))
c.put(ud.all,FP and"Untick all"or"Tick all")end end c.paint.crt=function()if W.built~=W.at then W.build()else W.paint()end end
c.paint.pet=function()D.live()end c.paint.team=function()J.paint()end c.paint.srv=function()local TN=c.tm()c.put(c.srvHelp,(y.Help or y.HelpGuild)and c.stop(c.say(N.msg or"looking for waxes to help"))or"Helping is off.")
c.put(c.srvCamp,y.Campfire and c.stop(c.say(P.msg or"no campfire now"))or(c.campOff(TN)and"Skipped right now, the Derby comes first."or"The campfire is off."))
c.put(c.srvGhost,o.ghostMode()>0 and(o.hold and"You are hidden right now."or"You are visible right now.")or"Everybody can see you.")
end c.paint.adm=function()E.admPaint()end c.paint.set=function()local bL=c.lit.set if not bL then return end c.put(c.pfInfo,("%d fps, %s in use"):format(math.floor(o.fps+0.5),o.memReal and("%.1f GB"):format(o.memReal/1024)or"memory not read yet"))
c.put2(c.pfMem,tostring(y.MemLimit))c.put(bL.mem.title,(j.rejoining or c.tm())and"Pause helping when memory passes"or"Rejoin when memory passes")
if bL.size then c.put(bL.size,"WINDOW: "..(j.winSize or"Normal"))end local FQ=c.booted()or c.execThere==true c.put(c.autoB,FQ and"Installed"or"Install")
c.prop(c.autoB,"TextColor3",FQ and z.t2 or z.t1)c.sub(bL.auto,(c.booted()and"Your accounts already start by themselves.")or(c.execThere and"Installed: it starts every time you join."or"Starts Churn every time you join the game."))
c.sub(bL.setup,j.config==c.cfgName.Text and(j.autoload==j.config and"In use, saved by itself."or"In use.")or"Tap Load to use it.")
c.sub(c.sw[c.cfgAuto],(j.autoload and j.autoload~="")and j.autoload or"Off: it starts with the built-in settings.")
if H()-(bL.slow or 0)<1 then return end bL.slow=H()c.passInfo.Text=o.passText()for uf,mQ in ipairs(c.passes())do
c.prop(bL.pass[uf][1].Parent,"Visible",mQ~=false)if mQ then c.put(bL.pass[uf][1],mQ[1])c.put(bL.pass[uf][2],mQ[2])end
end end local function TO()o.paintGhost()if not y.Ghost then task.spawn(function()while j.busy do ar(0.1)end if not N.home then pcall(o.unpin)end end)end
if y.AutoStart~=j.running then d6(y.AutoStart,true)end if c.sized~=j.winSize then c.sized=j.winSize c.restyle()end
if j.winPos then c.root.Position=UDim2 .new(0,j.winPos[1],0,j.winPos[2])end if j.togPos then c.tgRoot.Position=UDim2 .new(0,j.togPos[1],0,j.togPos[2])end
bq(c.root)bq(c.tgRoot)c.chipPlace()j.lastCollect=H()c.syncAll()if rawget(c,"secB")then c.put(c.secB,tostring(y.Every))end
W.paint()pcall(D.paintAll)pcall(J.paint)pcall(o.applyAll)end function c.cfgSay(FR,TP,TQ)c.cfgMsg.Text=FR c.toast(TQ or c.tidy(FR),TP and"good"or"warn")
end function c.cfgWire()local function mR()return(c.cfgName.Text:gsub("^%s+",""):gsub("%s+$",""))end ad(c.cfgSave,function()
j.winPos,j.togPos=ii(c.root),ii(c.tgRoot)local FS,FV=eS(mR())c.cfgSay(FS and("saved as "..FV)or("could not save: "..FV),FS)
K(c.cfgMsg.Text)end)ad(c.cfgLoad,function()local FW=mR()local ug,FX=nI(FW)c.cfgSay(ug and("loaded "..FX)or("could not load: "..FX),ug)
if ug then TO()task.spawn(M.apply,"config "..FW)end K(c.cfgMsg.Text)end)ad(c.cfgPick,function()local uh=vI()if#uh==0 then c.toast("No setup is saved yet","warn")return end
c.menu(c.cfgName,uh,table.find(uh,mR()),function(YP,TR)if rawget(c,"cfgName")then c.cfgName.Text=TR c.paint.set()end end)
end)ad(c.cfgAuto,function()if j.autoload and j.autoload~=""then nJ(nil)c.cfgSay("it will not load a config on launch",true,"No setup is loaded at launch any more")
else local f8=mR()local TT=table.find(vI(),f8)~=nil local TU=TT or eS(f8)if TU and f8~=""then nJ(f8)c.cfgSay(f8 .." will load every time the script starts",true,f8 .." is loaded at every launch")
else c.cfgSay("name the config and save it first",false,"Give the setup a name first")end end c.anim=2 c.sync("cfgAuto")
c.anim=nil c.paint.set()end)end c.mk,c.round,c.C,c.FT,c.click,c.RC=V,af,z,as,ad,h3 function c.row(FY,ui)return V("Frame",{Size=UDim2 .new(1,0,0,ui<20 and 20 or math.max(ui,ui<32 and 32 or 0)),BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=c.nextIn(FY)},FY)
end function c.lbl(TV,TW,TX,TY,TZ,T0,T1)local FZ=c.tx(TV,TW,TZ and"tinym"or"tiny",TY,T0,T1)FZ.TextSize=math.max(TX or 15,c.KIND.tiny[2])
return FZ end function c.card(T2,F0,F1)local F2=c.surf(T2,12,6)if F0 then local F3=c.row(F2,20)c.tx(F3,F0,"sec",z.t1,nil,UDim2 .new(0.6,0,1,0))
if F1 then c.tx(F3,F1,"tiny",z.t2,UDim2 .new(0.4,0,0,0),UDim2 .new(0.6,0,1,0),true)end end return F2 end function c.line(T3,T4)
local F4=c.row(T3,20)local T5=c.dotAt(F4,0,6,8,T4 or z.t3)return c.tx(F4,"","tiny",z.t2,UDim2 .new(0,16,0,0),UDim2 .new(1,-16,1,0)),T5
end function c.grow(F5,YQ,T6)local b3=c.tx(F5,"","tiny",T6 or z.t2,nil,UDim2 .new(1,0,0,0))b3 .AutomaticSize,b3 .TextWrapped,b3 .TextTruncate,b3 .TextYAlignment=Enum.AutomaticSize.Y,true,Enum.TextTruncate.None,Enum.TextYAlignment.Top
b3 .Visible,b3 .LayoutOrder=false,c.nextIn(F5)c.on(b3:GetPropertyChangedSignal("Text"),function()b3 .Visible=b3 .Text~=""end)
return b3 end function c.button(T7,T8,F6,T9,T_,Ua)local F7=V("TextButton",{Text=T8,Position=T_,Size=Ua,BackgroundColor3=F6,BorderSizePixel=0,Font=as.b,
TextSize=math.max(T9 or 15,c.KIND.tiny[2]),TextColor3=F6==z.ctl and z.t1 or z.ink,AutoButtonColor=true,TextTruncate=Enum.TextTruncate.AtEnd},T7)
af(F7,9)return F7 end function c.view()c.menuOff()c.root.Visible=not j.hidden and not c.isMini c.mini.Visible=not j.hidden and c.isMini==true
c.vis()if c.paintNow then pcall(c.paintNow)end end local function F8(uj)j.hidden=uj c.view()if uj and not j.hinted then
j.hinted=true c.hint((c.isOn()and"Still farming. "or"").."Tap the butter button to open the window.")elseif not uj and c.hintF then c.hintF:Destroy()c.hintF=nil end
end sp(c.tgBtn,c.tgRoot,function(Ub)bq(c.tgRoot)c.chipPlace()j.togPos=ii(c.tgRoot)if(Ub or 0)>=8 then c.saveSoon()end
end)ad(c.tgBtn,function()if(j.dragMoved[c.tgBtn]or 0)<8 then F8(not j.hidden)end j.dragMoved[c.tgBtn]=0 end)ad(c.xB,function()F8(true)end)
ad(c.minB,function()c.isMini=true c.mini.Position=UDim2 .new(0,(c.spot(c.root)),0,(select(2,c.spot(c.root))))
bq(c.mini,true)c.view()end)ad(c.miniO,function()c.isMini=nil c.view()end)ad(c.miniB,c.toggleRun)sp(c.mini,c.mini,function()bq(c.mini)end)
sp(c.title,c.root,function(Uc)bq(c.root)j.winPos=ii(c.root)if(Uc or 0)>=8 then c.saveSoon()end end)local function uk()
if not j.alive then return end j.alive,j.running=false,false pcall(o.restoreAll)pcall(i2)for YR,Ud in ipairs(m5)do pcall(function()Ud:Disconnect()end)end
for YS,Ue in pairs(c.conns)do for YT,Uf in ipairs(Ue)do pcall(function()Uf:Disconnect()end)end end pcall(function()if type(aB.SAB_NC)=="table"and aB.SAB_NC.h==j.ncH then aB.SAB_NC.h=nil end end)
if j.hidPurchaseApp then pcall(function()j.hidPurchaseApp.Enabled=true end)end pcall(function()lM:Destroy()end)
pcall(function()Dc:Destroy()end)if aB.SAB_KILL==uk then aB.SAB_KILL=nil end end aB.SAB_KILL=uk c.kill=uk local function ul()
local b4,eE=j.reason,j.level if j.busy then b4,eE=j.busyText,"ok"elseif not j.running then local YU,F9,Ug=Be()
if j.capHit then b4,eE=F9,"bad"else b4,eE="[stopped] "..F9,(Ug=="bad")and"bad"or"idle"end j.reason,j.level=b4,eE
end c.holdStop()c.reason.Text=b4 local eF,f9=c.isOn(),c.tm()if eF and not j.running and not j.busy then local Uh,um=pcall(function()return f9 .modeWords(f9 .mode)end)
b4,eE=(Uh and type(um)=="string"and um~="")and um:match("^[^%.]+")or"Working for the team","ok"end if c.logN~=j.logN then c.logN=j.logN c.log.Text=table.concat(gb,"\n")end
local uo=(j.capHit and z.bad)or(eF and(eE=="bad"and z.warn or z.good))or z.t3 c.prop(c.tgDot,"BackgroundColor3",uo)
c.teamSync()if j.hidden then return end if c.isMini then local F_=tonumber(O:GetAttribute("IncomePerSecond"))
local up=f9 and type(f9 .fill)=="table"and(tonumber(f9 .fill.at)or-1e9)>-1e8 and f9 .fill or nil c.put(c.miniL,eF and c.say(b4)or(j.capHit and c.say(b4)or"Stopped"))
c.put(c.miniS,(F_ and("$"..c.money(F_,true).." a second")or("$"..c.money(bw())))..(up and(", %s of %s"):format(tostring(up.best),tostring(up.cap or 150))or""))
c.put(c.iconR and c.ic[c.miniB]or c.miniB,c.iconR and(eF and"stop-small"or"play-small")or(eF and"II"or">"))return
end c.prop(c.sideDot,"BackgroundColor3",uo)c.prop(c.topDot,"BackgroundColor3",uo)local uq=eF and c.say(b4)or(j.capHit and"Blocked"or"Stopped")
c.put(c.sideL,c.tab=="farm"and(eF and"Farming"or uq)or uq)c.put(c.topL,uq)o.paintGhost()c.syncPage(c.tab)if c.paint[c.tab]then
c.scope=c.tab local Ui,Uj=pcall(c.paint[c.tab],b4,eE)c.scope=nil if not Ui then error(Uj,0)end end end c.paintNow=ul
aB.SAB={S=j,CFG=y,EV=am,U=c,sg=lM,CAT=ab,LEARN=ay,buildList=R8,logAll=gc,evAll=gd,AR=M,CR=W,PF=o,PX=D,TM=J,CRATE=A,FU=F,HX=N,CF=P,QX=Q,IX=E,SH=ac,
saveConfig=eS,loadConfig=nI,setAutoload=nJ}K(eH.." loaded")c.sized=j.winSize c.layout()sI("farm")if j.uiErrs>0 then K("UI: "..j.uiErrs.." properties skipped")end
bq(c.root,not j.winPos)bq(c.tgRoot)c.chipPlace()if lp then pcall(function()aA(lp:GetPropertyChangedSignal("ViewportSize"):Connect(function()
task.wait(0.2)if not j.alive then return end local mS,mT=c.L,c.measure()if mS.phone~=mT.phone or mS.w~=mT.w or mS.h~=mT.h or mS.scale~=mT.scale then c.restyle()end
bq(c.root)bq(c.tgRoot)c.chipPlace()bq(c.mini)end))end)end o.paintGhost()pcall(o.applyAll)pcall(ul)task.spawn(function()
local Ga=H5()c.rejMsg.Text="after a rejoin it restarts with the newest version from GitHub"..(Ga and("\n(backup: "..Ga..")")or"")
local Gb=eR(aD.exec)if Gb and not Gb:find("SAB autoloader v2",1,true)then jl(aD.exec,aD.stub)K("autoexec updated: it now loads the newest version from GitHub")
end c.execThere=eR(aD.exec)~=nil c.autoMsg.Text=c.execThere and"autoexec loader is installed (loads from GitHub)"or"not installed yet"
pcall(Ic)end)task.spawn(function()while j.alive do local Uk,ur=pcall(ul)if not Uk and c.lastErr~=tostring(ur)then c.lastErr=tostring(ur)K("UI ERR "..tostring(ur))end
task.wait((j.hidden or c.isMini)and 1.5 or 1)end end)task.spawn(function()local Ul,Um=pcall(Il)if not Ul then K("HOOK ERR "..tostring(Um))end
end)task.spawn(function()pcall(G2)if A.loadSeq and not A.learned then local mU={}for Gc=1,20 do if A.loadSeq[Gc]then mU[#mU+1]=A.loadSeq[Gc]end end
if#mU>0 then A.learned={seq=mU,mode=A.loadMode}K("remembered how to open crates directly")end end if gs()then K(("catalog: %d butters in %d rarities"):format(ab.n,#ab.rarOrder))end
local Un,Gd=pcall(Nl)if Un and Gd and j.alive and not j.manualPad then j.manualPad=Gd end end)task.spawn(function()
while j.alive do local us,ut=pcall(D.buyTick)if not us then K("PET ERR "..tostring(ut))task.wait(5)end us,ut=pcall(D.wishTick)
if not us then K("WISH ERR "..tostring(ut))task.wait(5)end task.wait(0.75)end end)task.spawn(function()local mV,Ge=0,H()
aA(game:GetService("RunService").Heartbeat:Connect(function()mV=mV+1 if o.hideI<=#o.hideQ or o.dropI<=#o.dropQ or(o.queue and#o.queue>0)then pcall(o.hideStep)end end))
aA(game:GetService("RunService").Heartbeat:Connect(function()if o.hold then pcall(o.pinTick)end end))o.noteAt=H()
while j.alive do task.wait(1)local Gf=H()o.fps,mV,Ge=mV/math.max(Gf-Ge,0.001),0,Gf local Uo,Up=pcall(o.tick)if not Uo then K("PERF ERR "..tostring(Up))task.wait(5)end
end end)task.spawn(function()task.wait(10)while j.alive do local Uq,Ur=pcall(F.tick)if not Uq then K("FUSE ERR "..tostring(Ur))task.wait(10)end
task.wait(4)end end)task.spawn(function()while j.alive do local Us,Ut=pcall(J.tick)if not Us then K("TEAM ERR "..tostring(Ut))task.wait(3)end
task.wait(0.25)end end)task.spawn(function()local mW=aq:WaitForChild("Remotes",30)local Gg=mW and mW:WaitForChild("ClanEvent",30)
if Gg and j.alive then aA(Gg.OnClientEvent:Connect(function(Uu,Uv)if Uu=="call"then pcall(N.onCall,Uv)end end))
end local Gh=mW and mW:FindFirstChild("RollConfirmAsk")if Gh and j.alive then aA(Gh.OnClientEvent:Connect(function(Uw)Q.asked=Uw or"butter"end))end
end)task.spawn(function()while j.alive do task.wait(20)if y.Calm then pcall(o.calmScan)pcall(o.walkPatch,true)end
end end)task.spawn(function()local uu=aq:WaitForChild("Remotes",30)if not(uu and j.alive)then return end local function mX(Ux,Uy)
local uv=uu:FindFirstChild(Ux)if uv and uv:IsA("RemoteEvent")then aA(uv.OnClientEvent:Connect(function(...)pcall(Uy,...)end))end
end mX("NewSquishyDiscovered",function(uw,Gi)if type(uw)~="string"then return end E.disc=E.disc or{}E.disc[aa(uw)]=true
K(("INDEX: %s%s is in your Index now"):format(ax(aa(uw)),Gi and(" ("..tostring(Gi)..")")or""))end)mX("IndexRefresh",E.loadDisc)
mX("IndexRowComplete",function(Uz)K("INDEX: the whole "..tostring(Uz).." row is complete")end)mX("AdminShow",E.admin)
local Gj=uu:FindFirstChild("AdminShowSync")if Gj then local UA,Gk=pcall(function()return Gj:InvokeServer()end)
if UA and type(Gk)=="table"then for YV,UB in pairs(Gk)do pcall(ac.add,UB)end end end while j.alive do local UC,UD=pcall(E.tick)
if not UC then E.msg="index error: "..tostring(UD)task.wait(10)end task.wait(2)end end)task.spawn(function()task.wait(8)
while j.alive do local UE,UF=pcall(Q.tick)if not UE then K("QUEST ERR "..tostring(UF))task.wait(30)end task.wait(3)
end end)task.spawn(function()while j.alive do task.wait(20)pcall(i2)end end)pcall(M.watchCache)j.ncRec=function(UG,mY,...)
if j.alive and(mY=="InvokeServer"or mY=="FireServer")then local Gl,Gm=pcall(function()return UG.Name end)if Gl and Gm=="CrateAction"and not A.replaying then pcall(A.saw,mY,...)
elseif Gl and Gm=="AutoRollAction"and not M.replaying then pcall(M.saw,mY,...)end end end function j.ncInstall()
local ux=(type(getgenv)=="function"and getgenv())or _G if type(hookmetamethod)~="function"or type(getnamecallmethod)~="function"then return false end
local dt=ux.SAB_NC if type(dt)=="table"and dt.old then return true end dt={BLOCK={}}ux.SAB_NC=dt local Gr=pcall(function()
local UI=(type(newcclosure)=="function")and newcclosure or function(UH)return UH end local Gn=(type(setnamecallmethod)=="function")and setnamecallmethod or nil
dt.old=hookmetamethod(game,"__namecall",UI(function(Go,...)local Gp=dt.h if Gp then local Gq=getnamecallmethod()
local UJ,UK=pcall(Gp,Go,Gq,...)if UJ and UK==dt.BLOCK then return nil end if Gn then Gn(Gq)end end return dt.old(Go,...)
end))end)if not Gr then ux.SAB_NC=nil end return Gr end if y.NcHook then pcall(j.ncInstall)end pcall(function()
local uy=(type(getgenv)=="function"and getgenv())or _G if type(uy.SAB_NC)=="table"then uy.SAB_NC.h=function(UL,UM,...)if j.alive then pcall(j.ncRec,UL,UM,...)end return nil end
j.ncH=uy.SAB_NC.h end end)pcall(function()local du=getgenv and getgenv()or _G j.robuxBlocked=0 du.SAB_NOROBUX=du.SAB_NOROBUX or{n=0,last=""}
if type(hookmetamethod)=="function"and type(getnamecallmethod)=="function"then local a8=du.SAB_NOROBUX local eG=game:GetService("MarketplaceService")
local UN={PromptGift=true,PromptLimitedSquishy=true,PromptMultMoneyGamepass=true,PromptServerLuck=true,PromptShopCrate=true,PromptTimeSkip=true,PromptDoubleOfflineEarnings=true,FinishWaxOffer=true}
pcall(function()local iR=du.SAB_NC if type(iR)~="table"then return end iR.h=function(uz,f_,...)if not j.alive then return nil end
pcall(j.ncRec,uz,f_,...)if uz==eG and type(f_)=="string"and f_:sub(1,6)=="Prompt"then a8 .n,a8 .last=a8 .n+1,f_
return iR.BLOCK end if f_=="FireServer"or f_=="InvokeServer"then local uA,dv=pcall(function()return uz.Name end)
local mZ,YW,UO=...if uA and dv=="ClanRequest"and(mZ=="refresh"or(mZ=="create"and UO=="robux"))then dv="ClanRequest "..mZ end
if uA and dv=="DiceAction"and mZ=="buy"then dv="ClanRequest refresh"end if uA and(UN[dv]or dv=="ClanRequest refresh"or dv=="ClanRequest create")and j.alive then
a8 .n,a8 .last=a8 .n+1,dv return iR.BLOCK end end return nil end j.ncH=iR.h end)a8 .on,a8 .err=0,nil local Gs=setthreadidentity or setidentity
local function iS(uB,UP)task.spawn(function()if Gs then pcall(Gs,8)end local UR,US=pcall(function()aA(eG[uB]:Connect(function(UQ,uC)
a8 .n,a8 .last=a8 .n+1,uB..(uC~=nil and(" #"..tostring(uC))or"")pcall(UP,UQ,uC)end))end)if UR then a8 .on=a8 .on+1 else a8 .err=uB..": "..tostring(US)end
end)end iS("PromptProductPurchaseRequested",function(uD,UT)eG:SignalPromptProductPurchaseFinished(typeof(uD)=="Instance"and uD.UserId or uD,UT,false)
end)iS("PromptGamePassPurchaseRequested",function(UU,UV)eG:SignalPromptGamePassPurchaseFinished(UU,UV,false)end)
iS("PromptPurchaseRequested",function(UW,UX)eG:SignalPromptPurchaseFinished(UW,UX,false)end)iS("PromptBundlePurchaseRequested",function(UY,UZ)eG:SignalPromptBundlePurchaseFinished(UY,UZ,false)end)
iS("PromptPremiumPurchaseRequested",function()eG:SignalPromptPremiumPurchaseFinished(false)end)end local function Gt()
local U0,U1=pcall(function()local iT=game:GetService("CoreGui"):FindFirstChild("PurchasePromptApp")if iT and iT:IsA("ScreenGui")then
j.hidPurchaseApp=iT if iT.Enabled then iT.Enabled=false end end end)if not U0 then j.hideErr=tostring(U1)end end
task.spawn(function()local Gu=setthreadidentity or setidentity if Gu then pcall(Gu,8)end Gt()local Gv=du.SAB_NOROBUX.n
task.delay(20,function()if j.alive and du.SAB_NOROBUX.err then K("ROBUX GUARD: a purchase event is not watched - "..du.SAB_NOROBUX.err:sub(1,100))end end)
while j.alive do task.wait(5)Gt()local ga=du.SAB_NOROBUX if ga and ga.n>Gv then j.robuxBlocked,Gv=ga.n,ga.n K(("ROBUX PROMPT BLOCKED (%s) - %d so far"):format(ga.last,ga.n))
end end end)end)if m3 then aA(O.Idled:Connect(function()pcall(function()m3:CaptureController()m3:ClickButton2(Vector2 .new())end)end))
end task.spawn(function()for YX=1,90 do if not j.alive then return end if O:GetAttribute("AutoRollOn")~=nil and aH()and(j.plot or dw())then break end
task.wait(1)end task.wait(2)if y.AutoRoll then M.apply("joined")end while j.alive do task.wait(30)local m0=b9()
if m0 and E.on()and not a3(m0 .name)then m0=nil end if j.alive and y.AutoRoll and j.running and not M.isOn()and not m0 and not al()
and not A.waiting and not A.on and not j.busy then M.apply("it was off")end end end)task.spawn(function()if not y.AutoStart then return end
j.reason,j.level="waiting for the game to load, then starting","wait"for YY=1,120 do if not j.alive then return end
if j.running then return end j.plot=j.plot or dw()if aH()and j.plot and E.any()then d6(true,true)K("started by itself")
return end task.wait(1)end if j.alive and not j.running then K("gave up waiting to start - tap START")end end)
function j.farmLoop()j.gen=(j.gen or 0)+1 local U2=j.gen while j.alive and j.gen==U2 do j.loopAt=H()if j.running then
local U3,Gw=pcall(Ow)if not U3 and Gw~=m4 then K("LOOP ERR "..tostring(Gw))end end task.wait(0.1)end end task.spawn(function()
j.plot=dw()j.lastCollect=H()j.farmLoop()end)task.spawn(function()while j.alive do task.wait(10)if j.alive and j.loopAt and H()-j.loopAt>240 and aB.SAB_LOOPDOG~=false then
j.hangs=(j.hangs or 0)+1 K(("the farm loop hung in \"%s\" for 4 min - started again"):format(j.busyText~=""and j.busyText or"a step"))
j.busy,j.busyText=false,""task.spawn(j.farmLoop)end end end)m1("Ready. The butter button hides and shows the window.")
end local U5,uE=xpcall(GA,function(U4)return tostring(U4).."\n"..debug.traceback()end)if not U5 then pcall(function()warn("SAB "..eH.." ERROR: "..tostring(uE))end)
m1("It could not start: see the red box")pcall(function()setclipboard("SAB "..eH.." ERROR: "..tostring(uE))end)
pcall(function()local Gx=(type(getgenv)=="function"and getgenv())or _G if type(Gx.SAB_KILL)=="function"then Gx.SAB_KILL()end
for YZ,U6 in ipairs({"SABFarmGui","SABToggle"})do local Gy=O.PlayerGui:FindFirstChild(U6)if Gy then Gy:Destroy()end
end end)pcall(function()local iU=Instance.new("ScreenGui")iU.Name="SABError"iU.ResetOnSpawn=false iU.DisplayOrder=1000
local bM=Instance.new("TextBox")bM.Size=UDim2 .new(0,340,0,170)bM.Position=UDim2 .new(0,10,0,50)bM.BackgroundColor3=Color3 .fromRGB(90,20,20)
bM.TextColor3=Color3 .new(1,1,1)bM.TextSize=11 bM.TextWrapped=true bM.ClearTextOnFocus=false bM.TextXAlignment=Enum.TextXAlignment.Left
bM.TextYAlignment=Enum.TextYAlignment.Top bM.Text="SAB "..eH.." failed to start. Send this text:\n"..tostring(uE)
bM.Parent=iU iU.Parent=O:WaitForChild("PlayerGui")end)end

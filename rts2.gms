$onText
AC-OPF for IEEE 4-bus network
$offText
****************************************************
Set
   i         'network buses'    /114*122,230,231,232/
*   slack(i)                    / 113 /
   pvsh(i)     'shant bus' /121,115/
*   pqsh(i)     'shant bus' /106,112/
   pq(i)     'load bus' /117,119,120/
   pv(i)     'pv bus' /114,116,118,122/
    bb(i)  'border bus' /230,231,232/
    bb1(i)  'border bus' /230/
    bb2(i)  'border bus' /231/
    bb3(i)  'border bus' /232/
;

Scalar
   Sbase / 100 /
   alfa   /0.1/
   beta    /0.2/
   gama   /0.1/
   gamq   /1000/;

Alias (i,j);
****************************************************
Table GenD(i,*) 'generating units characteristics'

       Type     NM   MW      MVAR    qmax   qmin   pu        pmax    pmin
114    30       1    0       13.7    2      -0.5   0.980     0       0
115    12       1    2.15    0.05    1.1    -0.5   1.014     2.15    0.6625
116    155      1    1.55    25.22   0.8    -0.5   1.017     1.55    0.5425
118    400      1    4.00    137.4   2      -0.5   1.050     4       1
121    400      1    4.00    108.2   2      -0.5   1.050     4       1
122    50       1    3.00    -29.76  0.96   -0.6   1.050     3       0
;
****************************************************
Table BD(i,*) 'demands of each bus in MWBus Type:1-Load Bus.2-generator bus.3-swing bus.'

         TYPE  pd    qd     Sub  Base  Zone   GL
114      2     194   39     12   230   16
115      2     317   64     12   230   16
116      2     100   20     12   230   16
117      1     0     0      12   230   17
118      2     333   68     12   230   17
119      1     181   37     12   230   15
120      1     128   26     12   230   15
121      2     0     0      12   230   17
122      2     0     0      12   230   17
230      2     0     0      1    1     1
231      2     0     0      1    1     1
232      2     0     0      1    1     1
;
****************************************************
Table LN(i,j,*) 'network technical characteristics'
            R       X      B      Limit Tr
114.116     0.005   0.059  0.082  500   0
115.116     0.002   0.017  0.036  500   0
115.121     0.003   0.024  0.206  1000  0
*115.121     0.006 0.049   0.103  500   0
116.117     0.003   0.026  0.055  500   0
116.119     0.003   0.023  0.049  500   0
117.118     0.002   0.014  0.030  500   0
117.122     0.014   0.105  0.221  500   0
118.121     0.0015  0.013  0.110  1000  0
*118.121     0.003 0.026   0.055  500   0
119.120     0.0025  0.020  0.166  1000  0
*119.120     0.005  0.040  0.083  500   0
*120.123     0.003  0.022  0.046  500   0
121.122     0.009   0.068  0.142  500   0
114.230     0.0025  0.021  0.044  500   0
120.231     0.00075 0.0055 0.046  1000  0
115.232     0.0035  0.026  0.0545 500   0
;
*111.114     0.005   0.042 0.088 500   0
*115.124     0.007   0.052 0.109 500   0
*120.123     0.0015  0.011 0.092 1000  0
****************************************************
Table yb(i,j,*) 'network ybus characteristics'
            yij        fij
114.114     72.7192    -1.4489
114.116     25.4972    1.6986
114.230     47.2852    1.6893
115.115     135.7946   -1.4417
115.116     57.3417    1.6973
115.121     40.4831    1.6987
115.232     38.1177    1.7046
116.114     25.4972    1.6986
116.115     57.3417    1.6973
116.116     163.9590   -1.4433
116.117     38.3004    1.6975
116.119     42.9295    1.6999
117.116     38.3004    1.6975
117.117     116.4763   -1.4452
117.118     68.9082    1.6952
117.122     9.4196     1.6983
118.117     68.9082    1.6952
118.118     145.4398   -1.4451
118.121     76.6008    1.6975
119.116     42.9295    1.6999
119.119     92.9142    -1.4421
119.120     50.0913    1.6989
120.119     50.0913    1.6989
120.120     230.1358   -1.4368
120.231     180.1509   1.7063
121.115     40.4831    1.6987
121.118     76.6008    1.6975
121.121     131.4863   -1.4434
121.122     14.6293    1.6984
122.117     9.4196     1.6983
122.121     14.6293    1.6984
122.122     23.8686    -1.4422
230.114     47.2852    1.6893
230.230     47.2633    -1.4523
231.120     180.1509   1.7063
231.231     180.1282   -1.4353
232.115     38.1177    1.7046
232.232     38.0907    -1.4369
;
*111.114     23.7263    1.6993
*115.124     19.1092    1.6992
*120.123     91.8243    1.6997
****************************************************
Parameter c1(i)  /115 3,121 2/
          c2(i)  /115 10,121 10/;


variable     OF,costy,costq,Pg(i),Qg(i),Va(i),V(i),y1(i),y2(i),app1,app2,app3,qc,qr,loss;
parameters  rts1,rts2;
parameters  v130,t130,p130,q130,v131,t131,p131,q131,v132,t132,p132,q132;
parameters  v230,t230,p230,q230,v231,t231,p231,q231,v232,t232,p232,q232;
parameters  lv230,lt230,lp230,lq230,lv231,lt231,lp231,lq231,lv232,lt232,lp232,lq232;
****************************************************
$call GDXXRW rtsa.xlsx par=rts1 rng=rts1!a1:r4   rdim=1 cdim=1
$gdxin rtsa.gdx
$load rts1
$gdxin

$call GDXXRW rtsa.xlsx par=rts2 rng=rts2!a1:r4   rdim=1 cdim=1
$gdxin rtsa.gdx
$load rts2
$gdxin
;
v130=rts1('130','vm');
t130=rts1('130','va');
p130=rts1('130','pg');
q130=rts1('130','qg');

v131=rts1('131','vm');
t131=rts1('131','va');
p131=rts1('131','pg');
q131=rts1('131','qg');

v132=rts1('132','vm');
t132=rts1('132','va');
p132=rts1('132','pg');
q132=rts1('132','qg');



v230=rts2('230','vm');
t230=rts2('230','va');
p230=rts2('230','pg');
q230=rts2('230','qg');

v231=rts2('231','vm');
t231=rts2('231','va');
p231=rts2('231','pg');
q231=rts2('231','qg');

v232=rts2('232','vm');
t232=rts2('232','va');
p232=rts2('232','pg');
q232=rts2('232','qg');
****************************************************
parameters  lv230n,lt230n,lp230n,lq230n,lv231n,lt231n,lp231n,lq231n,lv232n,lt232n,lp232n,lq232n;
lv230=rts2('230','lv230n');
lt230=rts2('230','lt230n');
lp230n=rts1('130','lp130n');
lq230n=rts1('130','lq130n');

lv231=rts2('231','lv231n');
lt231=rts2('231','lt231n');
lp231n=rts1('131','lp131n');
lq231n=rts1('131','lq131n');

lv232=rts2('232','lv232n');
lt232=rts2('232','lt232n');
lp232n=rts1('132','lp132n');
lq232n=rts1('132','lq132n');
****************************************************

lv230n=((lv230)+(alfa*(v230-v130)));
lt230n=((lt230)+(alfa*(t230-t130)));
*lp230n=((lp230)+(alfa*(p230+p130)));
*lq230n=((lq230)+(alfa*(q230+q130)));


lv231n=((lv231)+(alfa*(v231-v131)));
lt231n=((lt231)+(alfa*(t231-t131)));
*lp231n=((lp231)+(alfa*(p231+p131)));
*lq231n=((lq231)+(alfa*(q231+q131)));

lv232n=((lv232)+(alfa*(v232-v132)));
lt232n=((lt232)+(alfa*(t232-t132)));
*lp232n=((lp232)+(alfa*(p232+p132)));
*lq232n=((lq232)+(alfa*(q232+q132)));
********************************

Va.up(i)     = pi/2;
Va.lo(i)     =-pi/2;
*Va.l(i)      = 0;
*Va.fx(slack) = 0;


V.lo(i)  = 0.95;
V.up(i)  = 1.05;
*V.l(i)   = 1;
*V.fx(slack) = 1.02;

*V.fx(i)$(ord(i)=10) =v130;        for  Master slave method
*V.fx(i)$(ord(i)=11) =v131;        for  Master slave method
*V.fx(i)$(ord(i)=12) =v132;        for  Master slave method

y1.lo(i)  = 0;
y1.up(i)  = 0;
*y1.l(i)  = 0;

y2.lo(i)  = 0;
y2.up(i)  = 0;
*y2.l(i)  = 0;

qc.lo(i)  = 0;
qr.lo(i)  = 0;
qc.up(i)  = 0;
qr.up(i)  = 0;

Qg.lo(pv(i))=GenD(i,'Qmin');
Qg.up(pv(i))=(GenD(i,'Qmax'))*1;

Qg.lo(pvsh(i))=GenD(i,'Qmin');
Qg.up(pvsh(i))=(GenD(i,'Qmax'))*1;

pg.lo(pv(i))=GenD(i,'pmin');
pg.up(pv(i))=(GenD(i,'pmax'))*1;

Pg.fx(pv(i))=GenD(i,'MW');
Pg.fx(pvsh(i))=GenD(i,'MW');

Equation  eq10,eq11,eq12,eq4,eq42,eq43,eq5,eq52,eq53,eq8,eq82,eq83,eq9,eq92,eq93,eq20,eq30,eq40,eq50;
****************************************************

eq4(pv(i))..     Pg(i) =e=(BD(i,'pd')/Sbase)+sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq42(pq(i))..    (sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij'))))+(BD(i,'Pd')/Sbase)=e=0;

eq43(pvsh(i))..  (Pg(i))-(BD(i,'pd')/Sbase) =e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq5(pq(i))..   -(BD(i,'qd')/Sbase)+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq52(pv(i))..  Qg(i)-(BD(i,'qd')/Sbase)+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));

eq53(pvsh(i))..  Qg(i)-(BD(i,'qd')/Sbase)+(y1(i))-(y2(i))+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq8(i)$(ord(i)=10)..   Pg(i)=e= sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq82(i)$(ord(i)=11)..  Pg(i)=e= sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq83(i)$(ord(i)=12)..  Pg(i)=e= sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq9(i)$(ord(i)=10)..   Qg(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq92(i)$(ord(i)=11)..  Qg(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq93(i)$(ord(i)=12)..  Qg(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq10(i)$(ord(i)=10)..  app1=e=((beta/2)*(sqr(v(i)-v230)+sqr(va(i)-t230)+sqr(Pg(i)-p230)+sqr(qg(i)-q230)))+(gama*((v(i)*(v230-v130))+(va(i)*(t230-t130))+(Pg(i)*(p230+p130))+(qg(i)*(q230+q130))))+((v(i)*lv230n)+(pg(i)*lp230n)+(qg(i)*lq230n)+(va(i)*lt230n));
eq11(i)$(ord(i)=11)..  app2=e=((beta/2)*(sqr(v(i)-v231)+sqr(va(i)-t231)+sqr(Pg(i)-p231)+sqr(qg(i)-q231)))+(gama*((v(i)*(v231-v131))+(va(i)*(t231-t131))+(Pg(i)*(p231+p131))+(qg(i)*(q231+q131))))+((v(i)*lv231n)+(pg(i)*lp231n)+(qg(i)*lq231n)+(va(i)*lt231n));
eq12(i)$(ord(i)=12)..  app3=e=((beta/2)*(sqr(v(i)-v232)+sqr(va(i)-t232)+sqr(Pg(i)-p232)+sqr(qg(i)-q232)))+(gama*((v(i)*(v232-v132))+(va(i)*(t232-t132))+(Pg(i)*(p232+p132))+(qg(i)*(q232+q132))))+((v(i)*lv232n)+(pg(i)*lp232n)+(qg(i)*lq232n)+(va(i)*lt232n));
****************************************************
*eq7(i)..     v(i)$(ord(i)=10)=e=((0.0025*(Qg(i)$(ord(i)=10)))-(0.021*(Pg(i)$(ord(i)=10))))/((((v(i)$(ord(i)=1))+0)*(sin((va(i)$(ord(i)=1))-(va(i)$(ord(i)=10)))+0))+0.000000001);
*eq72(i)..    v(i)$(ord(i)=11)=e=((0.00075*(Qg(i)$(ord(i)=11)))-(0.0055*(Pg(i)$(ord(i)=11))))/((((v(i)$(ord(i)=7))+0)*(sin((va(i)$(ord(i)=7))-(va(i)$(ord(i)=11)))+0))+0.000000001);
*eq73(i)..    v(i)$(ord(i)=12)=e=((0.0035*(Qg(i)$(ord(i)=12)))-(0.026*(Pg(i)$(ord(i)=12))))/((((v(i)$(ord(i)=2))+0)*(sin((va(i)$(ord(i)=2))-(va(i)$(ord(i)=12)))+0))+0.000000001);
****************************************************
eq20..  costy=e=sum(i,((c1(i)*y1(i))+(c2(i)*y2(i))));

eq30..  costq=e=(gama*sum(i,(qc(i)+qr(i))));
eq50..  loss=e=sum((i,j),v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq40..  OF=e=loss+app1+app2+app3;

*OF =e=(sum((i,j)$cx(j,i),LN(i,j,'gij')*(sqr(v(i))+sqr(v(j))-(2*v(i)*v(j)*cos(va(i)-va(j))))))/2;
*OF =e= sum((i,j)$cx(j,i), ((sqr(v(i))*cos(Va(i)*Va(i)-LN(i,j,'th')))+(sqr(v(j))*cos(Va(j)*Va(j)-LN(i,j,'th')))-(2*(v(i))*(v(j))*cos(Va(i)+Va(j)-LN(i,j,'th'))))/LN(i,j,'z'));
*OF =g= sum((i), Pg(i)*GenD(i,'b')*Sbase$GenD(i,'Pmax'));
;
******************************************************************************************

Model loadflow / all /;

option optca=0;
option optcr=0;
option reslim=9999;
option nlp=conopt;
*option decimals=8;

solve loadflow minimizing OF using nlp;
*Pg.l(i)$(ord(i)=13)= (BD(i,'pd')/Sbase)+(sum(j,v.l(i)*v.l(j)*(yb(i,j,'yij'))*cos(Va.l(i)-Va.l(j)-yb(i,j,'fij'))));
*Qg.l(i)$(ord(i)=13)=(BD(i,'qd')/Sbase)+(sum(j,v.l(i)*v.l(j)*(yb(i,j,'yij'))*sin(Va.l(i)-Va.l(j)-yb(i,j,'fij'))));
*Qg.l(pv(i)) =sum(j,v.l(i)*v.l(j)*(yb(i,j,'yij'))*sin(Va.l(i)-Va.l(j)-yb(i,j,'fij')));

Parameter report(i,*),exchange(i,*),report2(i), report3(i),erp,loss2,gen,dim;
report(i,'vm')     = V.l(i);
report(i,'va')     = Va.l(i);
report(i,'Pg')    = Pg.l(i);
report(i,'Qg')    = Qg.l(i);
report(i,'y1') = y1.l(i);
report(i,'y2') = y2.l(i);
report(i,'qc') = qc.l(i);
report(i,'qr') = qr.l(i);
report2(i)        = Pg.l(i)*Sbase;
report3(i)        = Qg.l(i)*Sbase;
erp=sum(i,Pg.l(i))-(sum(i, BD(i,'pd')/Sbase));
report(i,'lv')  = (lv230n$(bb1(i)))+(lv231n$(bb2(i)))+(lv232n$(bb3(i)));
report(i,'lt')  = (lt230n$(bb1(i)))+(lt231n$(bb2(i)))+(lt232n$(bb3(i)));
report(i,'lp')  = (eq8.m(i))+( eq82.m(i))+(eq83.m(i));
report(i,'lq')  = (eq9.m(i))+(eq92.m(i))+(eq93.m(i));
* loss2(i)$(ord(i)=3)=(v.l(i)*v5m*(7.0711)*cos(Va.l(i)-V5a-2.3562));

*loss2=(sum((i,j),LN(i,j,'gij')*(sqr(v.l(i))+sqr(v.l(j))-(2*v.l(i)*v.l(j)*cos(va.l(i)-va.l(j))))))/2;
exchange(i,'vm')     = V.l(i)$(bb(i));
exchange(i,'va')     = Va.l(i)$(bb(i));
exchange(i,'Pg')    = Pg.l(i)$(bb(i));
exchange(i,'Qg')    = Qg.l(i)$(bb(i));

exchange(i,'lv230n')  = lv230n$(bb1(i));
exchange(i,'lt230n')  = lt230n$(bb1(i));
exchange(i,'lp230n')  = eq8.m(i);
exchange(i,'lq230n')  = eq9.m(i);

exchange(i,'lv231n')  = lv231n$(bb2(i));
exchange(i,'lt231n')  = lt231n$(bb2(i));
exchange(i,'lp231n')  = eq82.m(i);
exchange(i,'lq231n')  = eq92.m(i);

exchange(i,'lv232n')  = lv232n$(bb3(i));
exchange(i,'lt232n')  = lt232n$(bb3(i));
exchange(i,'lp232n')  = eq83.m(i);
exchange(i,'lq232n')  = eq93.m(i);


exchange(i,'loss2')  =loss.l$(bb(i));

dim=sum(i, BD(i,'pd')/Sbase);
gen=sum(i, GenD(i,'MW'));

display exchange,report,OF.l,loss.l,erp,costy.l,costq.l,dim,gen;

*The interconnections power flow tolerances calculated on both sides are used as convergence criteria.

$ifI %system.fileSys%==Unix $exit
$call MSAppAvail Excel
$ifThen not errorLevel 1
   execute_unload "rts.gdx" exchange
   execute 'gdxxrw.exe rts.gdx Par=exchange rng=rts2!'
$endIf

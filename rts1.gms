$onText
AC-OPF for IEEE 4-bus network
$offText
*$onsymxref
*$onsymlist
*$onuellist
*$onuelxref
****************************************************
Set
   i         'network buses'    /101*113,123,124,130,131,132/
   slack(i)                    / 113 /
   pvsh(i)     'shant bus' /123/
   pqsh(i)     'shant bus' /106,112/
   pq(i)     'load bus' /103,104,105,108,109,110,111,124/
   pv(i)     'pv bus' /101,102,107/
   bb(i)     'bb bus' /130,131,132/
   bb1(i)  'border bus' /130/
   bb2(i)  'border bus' /131/
   bb3(i)  'border bus' /132/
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
101    20       1    1.72    28.2    0.8    -0.5   1.035     1.92    0.304
102    20       1    1.72    14      0.8    -0.5   1.035     1.92    0.304
107    100      1    2.40    54.6    1.8    0.0    1.025     3       0.75
113    197      1    1.853   122.1   2.4    0.0    1.020     5.91    1.853
123    155      1    6.60    135.36  3.1    -1.25  1.050     6.6     2.485
;
****************************************************
Table BD(i,*) 'demands of each bus in MWBus Type:1-Load Bus.2-generator bus.3-swing bus.'

         TYPE  pd    qd     Sub  Base  Zone   GL
101      2     108   22     11   138   11
102      2     97    20     11   138   12
103      1     180   37     11   138   11
104      1     74    15     11   138   11
105      1     71    14     11   138   11
106      1     136   28     11   138   12     1
107      2     125   25     11   138   12
108      1     171   35     11   138   12
109      1     175   36     11   138   13
110      1     195   40     11   138   13
111      1     0     0      11   230   13
112      1     0     0      11   230   13
113      3     265   54     12   230   14
123      2     0     0      12   230   15
124      1     0     0      12   230   16
130      2     0     0      1    1     1
131      2     0     0      1    1     1
132      2     0     0      1    1     1
;
****************************************************
Table LN(i,j,*) 'network technical characteristics'
            R       X      B      Limit Tr
101.102     0.003   0.014  0.461  175   0
101.103     0.055   0.211  0.057  175   0
101.105     0.022   0.085  0.023  175   0
102.104     0.033   0.127  0.034  175   0
102.106     0.050   0.192  0.052  175   0
103.109     0.031   0.119  0.032  175   0
103.124     0.002   0.084  0      400   1.015
104.109     0.027   0.104  0.028  175   0
105.110     0.023   0.088  0.024  175   0
106.110     0.014   0.061  2.459  175   0
107.108     0.016   0.061  0.017  175   0
108.109     0.043   0.165  0.045  175   0
108.110     0.043   0.165  0.045  175   0
109.111     0.002   0.084  0      400   1.03
109.112     0.002   0.084  0      400   1.03
110.111     0.002   0.084  0      400   1.015
110.112     0.002   0.084  0      400   1.015
111.113     0.006   0.048  0.100  500   0
112.113     0.006   0.048  0.100  500   0
112.123     0.012   0.097  0.203  500   0
113.123     0.011   0.087  0.182  500   0
111.130     0.0025  0.021  0.044  500   0
123.131     0.00075 0.0055 0.046  1000  0
124.132     0.0035  0.026  0.0545 500   0
;
*111.114     0.005   0.042 0.088 500   0
*115.124     0.007   0.052 0.109 500   0
*120.123     0.0015  0.011 0.092 1000  0
****************************************************
Table yb(i,j,*) 'network ybus characteristics'
            yij        fij
101.101     86.4639    -1.3728
101.102     70.7160    1.7557
101.103     4.5841     1.8238
101.105     11.4591    1.8233
102.101     70.7160    1.7557
102.102     83.1053    -1.3748
102.104     7.6408     1.8241
102.106     5.0421     1.8241
103.101     4.5841     1.8238
103.103     24.4331    -1.4265
103.109     8.1353     1.8241
103.124     11.9145    1.5982
104.102     7.6408     1.8241
104.104     16.9470    -1.3172
104.109     9.3364     1.8237
105.101     11.4591    1.8233
105.105     22.4018    -1.3180
105.110     10.9654    1.8235
106.102     5.0421     1.8241
106.106     20.9014    -1.3356
106.110     16.1092    1.7966
107.107     15.7585    -1.3173
107.108     15.7666    1.8242
108.107     15.7666    1.8242
108.108     27.4432    -1.3171
108.109     5.8640     1.8239
108.110     5.8640     1.8239
109.103     8.1353     1.8241
109.104     9.3364     1.8237
109.108     5.8640     1.8239
109.109     46.8128    -1.4316
109.111     11.9145    1.5982
109.112     11.9145    1.5982
110.105     10.9654    1.8235
110.106     16.1092    1.7966
110.108     5.8640     1.8239
110.110     55.2043    -1.4168
110.111     11.9145    1.5982
110.112     11.9145    1.5982
111.109     11.9145    1.5982
111.110     11.9145    1.5982
111.111     91.8022    -1.4738
111.113     20.8380    1.6983
111.130     47.2852    1.6893
112.109     11.9145    1.5982
112.110     11.9145    1.5982
112.112     54.7161    -1.4865
112.113     20.8380    1.6983
112.123     10.2677    1.6985
113.111     20.8380    1.6983
113.112     20.8380    1.6983
113.113     52.9534    -1.4428
113.123     11.4667    1.6984
123.112     10.2677    1.6985
123.113     11.4667    1.6984
123.123     201.6713   -1.4360
123.131     180.1509   1.7063
124.103     11.9145    1.5982
124.124     49.9537    -1.4622
124.132     38.1177    1.7046
130.111     47.2852    1.6893
130.130     47.2633    -1.4523
131.123     180.1509   1.7063
131.131     180.1282   -1.4353
132.124     38.1177    1.7046
132.132     38.0907    -1.4369
;
****************************************************
Parameter c1(i)  /106 1,112 2,123 4 /
          c2(i)  /106 10,112 10,123 10/;

Variable OF,costy,costq,Pg(i),Qg(i),Va(i),V(i),y1(i),y2(i),app1,app2,app3,qc,qr,loss;
parameters    rts1,rts2;
parameters v130,t130,p130,q130,v131,t131,p131,q131,v132,t132,p132,q132;
parameters v230,t230,p230,q230,v231,t231,p231,q231,v232,t232,p232,q232;
parameters lv130,lt130,lp130,lq130,lv131,lt131,lp131,lq131,lv132,lt132,lp132,lq132;
****************************************************
$call GDXXRW rtsa.xlsx par=rts1 rng=rts1!a1:r4   rdim=1 cdim=1
$gdxin rtsa.gdx
$load rts1
$gdxin

$call GDXXRW rtsa.xlsx par=rts2 rng=rts2!a1:r4   rdim=1 cdim=1
$gdxin rtsa.gdx
$load rts2
$gdxin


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
parameters lv130n,lt130n,lp130n,lq130n,lv131n,lt131n,lp131n,lq131n,lv132n,lt132n,lp132n,lq132n;
lv130=rts1('130','lv130n');
lt130=rts1('130','lt130n');
lp130n=rts2('230','lp230n');
lq130n=rts2('230','lq230n');

lv131=rts1('131','lv131n');
lt131=rts1('131','lt131n');
lp131n=rts2('231','lp231n');
lq131n=rts2('231','lq231n');

lv132=rts1('132','lv132n');
lt132=rts1('132','lt132n');
lp132n=rts2('232','lp232n');
lq132n=rts2('232','lq232n');

****************************************************

lv130n=((lv130)+(alfa*(v130-v230)));
lt130n=((lt130)+(alfa*(t130-t230)));
*lp130n=((lp130)+(alfa*(p130+p230)));
*lq130n=((lq130)+(alfa*(q130+q230)));


lv131n=((lv131)+(alfa*(v131-v231)));
lt131n=((lt131)+(alfa*(t131-t231)));
*lp131n=((lp131)+(alfa*(p131+p231)));
*lq131n=((lq131)+(alfa*(q131+q231)));

lv132n=((lv132)+(alfa*(v132-v232)));
lt132n=((lt132)+(alfa*(t132-t232)));
*lp132n=((lp132)+(alfa*(p132+p232)));
*lq132n=((lq132)+(alfa*(q132+q232)));

********************************



Va.up(i)     = pi/2;
Va.lo(i)     =-pi/2;
*Va.l(i)      = 0;
Va.fx(slack) = 0;




V.lo(i)  = 0.95;
V.up(i)  = 1.05;
V.l(i)   = 1;
V.fx(slack) = 1.02;

*V.fx(i)$(ord(i)=16) =v230;    for  Master slave method
*V.fx(i)$(ord(i)=17) =v231;    for  Master slave method
*V.fx(i)$(ord(i)=18) =v232;    for  Master slave method  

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

Qg.lo(slack(i))=GenD(i,'Qmin');
Qg.up(slack(i))=(GenD(i,'Qmax'))*1;

Pg.lo(slack(i))=GenD(i,'Pmin');
Pg.up(slack(i))=GenD(i,'Pmax');

Pg.fx(pv(i))=GenD(i,'MW');
Pg.fx(pvsh(i))=GenD(i,'MW');
Equation eq10,eq11,eq12,eq13,eq14,eq4,eq42,eq43,eq44,eq5,eq52,eq53,eq54,eq8,eq82,eq83,eq9,eq92,eq93,eq20,eq30,eq40,eq50;
****************************************************

eq4(pv(i))..     (Pg(i))-(BD(i,'pd')/Sbase) =e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq42(pq(i))..    (sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij'))))+(BD(i,'Pd')/Sbase)=e=0;

eq43(pqsh(i))..  (sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij'))))+(BD(i,'Pd')/Sbase)=e=0;
eq44(pvsh(i))..  (Pg(i))-(BD(i,'pd')/Sbase) =e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq5(pq(i))..   -(BD(i,'qd')/Sbase)+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq52(pv(i))..  Qg(i)-(BD(i,'qd')/Sbase)+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));

eq53(pqsh(i))..  -(BD(i,'qd')/Sbase)+(y1(i))-(y2(i))+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq54(pvsh(i))..  Qg(i)-(BD(i,'qd')/Sbase)+(y1(i))-(y2(i))+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq8(i)$(ord(i)=16)..   Pg(i)=e= sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq82(i)$(ord(i)=17)..  Pg(i)=e= sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq83(i)$(ord(i)=18)..  Pg(i)=e= sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq9(i)$(ord(i)=16)..   Qg(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq92(i)$(ord(i)=17)..  Qg(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
eq93(i)$(ord(i)=18)..  Qg(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
****************************************************
eq10(i)$(ord(i)=16)..  app1=e=((beta/2)*(sqr(v(i)-v130)+sqr(va(i)-t130)+sqr(Pg(i)-p130)+sqr(qg(i)-q130)))+(gama*((v(i)*(v130-v230))+(va(i)*(t130-t230))+(Pg(i)*(p130+p230))+(qg(i)*(q130+q230))))+((v(i)*lv130n)+(pg(i)*lp130n)+(qg(i)*lq130n)+(va(i)*lt130n));
eq11(i)$(ord(i)=17)..  app2=e=((beta/2)*(sqr(v(i)-v131)+sqr(va(i)-t131)+sqr(Pg(i)-p131)+sqr(qg(i)-q131)))+(gama*((v(i)*(v131-v231))+(va(i)*(t131-t231))+(Pg(i)*(p131+p231))+(qg(i)*(q131+q231))))+((v(i)*lv131n)+(pg(i)*lp131n)+(qg(i)*lq131n)+(va(i)*lt131n));
eq12(i)$(ord(i)=18)..  app3=e=((beta/2)*(sqr(v(i)-v132)+sqr(va(i)-t132)+sqr(Pg(i)-p132)+sqr(qg(i)-q132)))+(gama*((v(i)*(v132-v232))+(va(i)*(t132-t232))+(Pg(i)*(p132+p232))+(qg(i)*(q132+q232))))+((v(i)*lv132n)+(pg(i)*lp132n)+(qg(i)*lq132n)+(va(i)*lt132n));
****************************************************
*eq7(i)..     v(i)$(ord(i)=16)=e=((0.0025*(Qg(i)$(ord(i)=16)))-(0.021*(Pg(i)$(ord(i)=16))))/(((v(i)$(ord(i)=11))*sin((va(i)$(ord(i)=11))-(va(i)$(ord(i)=16))))+0.000000001);
*eq72(i)..    v(i)$(ord(i)=17)=e=((0.00075*(Qg(i)$(ord(i)=17)))-(0.0055*(Pg(i)$(ord(i)=17))))/(((v(i)$(ord(i)=14))*sin((va(i)$(ord(i)=14))-(va(i)$(ord(i)=17))))+0.000000001);
*eq73(i)..    v(i)$(ord(i)=18)=e=((0.0035*(Qg(i)$(ord(i)=18)))-(0.026*(Pg(i)$(ord(i)=18))))/(((v(i)$(ord(i)=15))*sin((va(i)$(ord(i)=15))-(va(i)$(ord(i)=18))))+0.000000001);
****************************************************
eq13(slack(i))..   Pg(i)-(BD(i,'pd')/Sbase) =e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq14(slack(i))..   Qg(i)-(BD(i,'qd')/Sbase)+qc(i)-qr(i)=e=sum(j,v(i)*v(j)*(yb(i,j,'yij'))*sin(Va(i)-Va(j)-yb(i,j,'fij')));
***********************************************************
eq20..  costy=e=sum(i,((c1(i)*y1(i))+(c2(i)*y2(i))));

eq30..  costq=e=(gamq*sum(i,(qc(i)+qr(i))));
eq50.. loss=e=sum((i,j),v(i)*v(j)*(yb(i,j,'yij'))*cos(Va(i)-Va(j)-yb(i,j,'fij')));
eq40.. OF=e=loss+app1+app2+app3;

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
*option decimals=4;

solve loadflow minimizing OF using nlp;
*Pg.l(i)$(ord(i)=13)= (BD(i,'pd')/Sbase)+(sum(j,v.l(i)*v.l(j)*(yb(i,j,'yij'))*cos(Va.l(i)-Va.l(j)-yb(i,j,'fij'))));
*Qg.l(i)$(ord(i)=13)=(BD(i,'qd')/Sbase)+(sum(j,v.l(i)*v.l(j)*(yb(i,j,'yij'))*sin(Va.l(i)-Va.l(j)-yb(i,j,'fij'))));
*Qg.l(pv(i)) =sum(j,v.l(i)*v.l(j)*(yb(i,j,'yij'))*sin(Va.l(i)-Va.l(j)-yb(i,j,'fij')));

Parameter report(i,*),report2(i),exchange(i,*), report3(i),erp,loss2,gen,dim;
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
report(i,'lv')  = (lv130n$(bb1(i)))+(lv131n$(bb2(i)))+(lv132n$(bb3(i)));
report(i,'lt')  = (lt130n$(bb1(i)))+(lt131n$(bb2(i)))+(lt132n$(bb3(i)));
report(i,'lp')  = (eq8.m(i))+( eq82.m(i))+(eq83.m(i));
report(i,'lq')  = (eq9.m(i))+(eq92.m(i))+(eq93.m(i));


* loss2(i)$(ord(i)=3)=(v.l(i)*v5m*(7.0711)*cos(Va.l(i)-V5a-2.3562));
*loss2=(sum((i,j),LN(i,j,'gij')*(sqr(v.l(i))+sqr(v.l(j))-(2*v.l(i)*v.l(j)*cos(va.l(i)-va.l(j))))))/2;

exchange(i,'vm')     = V.l(i)$(bb(i));
exchange(i,'va')     = Va.l(i)$(bb(i));
exchange(i,'Pg')     = Pg.l(i)$(bb(i));
exchange(i,'Qg')     = Qg.l(i)$(bb(i));

exchange(i,'lv130n')  = lv130n$(bb1(i));
exchange(i,'lt130n')  = lt130n$(bb1(i));
exchange(i,'lp130n')  = eq8.m(i);
exchange(i,'lq130n')  = eq9.m(i);

exchange(i,'lv131n')  = lv131n$(bb2(i));
exchange(i,'lt131n')  = lt131n$(bb2(i));
exchange(i,'lp131n')  = eq82.m(i);
exchange(i,'lq131n')  = eq92.m(i);

exchange(i,'lv132n')  = lv132n$(bb3(i));
exchange(i,'lt132n')  = lt132n$(bb3(i));
exchange(i,'lp132n')  = eq83.m(i);
exchange(i,'lq132n')  = eq93.m(i);

exchange(i,'loss1')  =loss.l$(bb(i));

dim=sum(i, BD(i,'pd')/Sbase);
gen=sum(i, GenD(i,'MW'));

display exchange,report,OF.l,loss.l,erp,costy.l,costq.l,dim,gen;

*The interconnections power flow tolerances calculated on both sides are used as convergence criteria.

$ifI %system.fileSys%==Unix $exit
$call MSAppAvail Excel
$ifThen not errorLevel 1
   execute_unload "rts.gdx" exchange
   execute 'gdxxrw.exe rts.gdx Par=exchange rng=rts1!'
$endIf
execute 'gdxxrw <strong>Sq=N</strong> I=ShowingZeroInExcel.gdx'

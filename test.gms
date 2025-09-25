parameters  v130,t130,p130,q130,v131,t131,p131,q131,v132,t132,p132,q132;
parameters  v230,t230,p230,q230,v231,t231,p231,q231,v232,t232,p232,q232;

parameters  rts1,rts2,loss,loss1,loss2;
parameters  dv1,dv2,dv3,dp1,dp2,dp3,dq1,dq2,dq3,dt1,dt2,dt3;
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


*costy1=0;
*costy2=0;
*costy3=0;

loss1=rts1('130','loss1');
loss2=rts2('230','loss2');

loss=loss1+loss2;
****************************************************

dp1=abs(p130+p230);
dq1=abs(q130+q230);

dp2=abs(p131+p231);
dq2=abs(q131+q231);

dp3=abs(p132+p232);
dq3=abs(q132+q232);

****************************************************
dv1=abs(v130-v230);

dv2=abs(v131-v231);

dv3=abs(v132-v232);



dt1=abs(t130-t230);

dt2=abs(t131-t231);

dt3=abs(t132-t232);




display loss,dp1,dp2,dp3,dq1,dq2,dq3,dv1,dv2,dv3,dt1,dt2,dt3;


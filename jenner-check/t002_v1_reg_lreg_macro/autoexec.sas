/* cap input rows for the captured run */
options obs=100;
/* skip PROC REG's default diagnostic plots; the listing tables are what is pinned */
ods graphics off;
/* mock cohort data (deterministic) so the script has something to read */
libname fn (work);
data v1mock;
 seed=12345;
 do i=1 to 40;
  nif=i; sexef=1+(i>20);
  seed=mod(seed*16807,2147483647); u1=seed/2147483647;
  seed=mod(seed*16807,2147483647); u2=seed/2147483647;
  seed=mod(seed*16807,2147483647); u3=seed/2147483647;
  seed=mod(seed*16807,2147483647); u4=seed/2147483647;
  seed=mod(seed*16807,2147483647); u5=seed/2147483647;
  seed=mod(seed*16807,2147483647); u6=seed/2147483647;
  AGEEFV1=round(8.5+1.5*u1,0.1);
  POIDSEFV1=round(26+14*u2,0.1);
  BMIEFV1WHOP=round(100*u3,1);
  BMIEFV1WHOZ=round((BMIEFV1WHOP-50)/30,0.01);
  v1fe27=1+(u4>0.6)+(u4>0.8)+(u4>0.95);
  V1FE11A=round(58+14*u2+3*u5,0.1); V1FE11B=round(V1FE11A+2*u6-1,0.1);
  if u5>0.7 then V1FE11C=round(V1FE11A+2*u3-1,0.1); else V1FE11C=.;
  CIRCTEFV1=round(54+16*u3+2*u1,0.1);
  WHREFV1=round(CIRCTEFV1/(125+10*u6),0.001);
  andfatv1=round(700+500*u3+150*u5,1); gynfatv1=round(1400+700*u4+200*u1,1);
  v1be1a=round(3.6+1.4*u1+0.3*u3,0.01);
  v1be1c=round(1.0+0.9*u5-0.2*u3,0.01);
  v1be1d1=round(1.8+1.2*u6+0.3*u3,0.01);
  v1be3a=round(30+60*u4+15*u3,0.1);
  v1be2a=round(4.3+0.8*u2+0.1*u3,0.01);
  output;
 end;
 drop i seed u1-u6;
run;

data fn.all; set v1mock; keep nif sexef AGEEFV1 POIDSEFV1 BMIEFV1WHOP BMIEFV1WHOZ; run;
data fn.dxa; set v1mock; keep nif andfatv1 gynfatv1; run;
data fn.v1be; set v1mock; keep nif v1be1a v1be1c v1be1d1 v1be3a v1be2a; run;
data fn.v1fe; set v1mock; keep nif V1FE11A V1FE11B V1FE11C v1fe27; run;
data fn.variables; set v1mock; keep nif CIRCTEFV1 WHREFV1; run;

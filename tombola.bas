!--------------------------------------------------
!- sabato 20 dicembre 2025 14:24:20
!- Import of : FUNZIONA.PRG
!- From Disk : i:\tosec\tombola.d64
!- Commodore 64
!--------------------------------------------------
10 ]reciter:]pitch 64:]speed 72:]knobs 128,128
50 print"{clear}":dimsy(10),sz(1),pu$(4),q(4),ci(17),ca(5),gin(40)
51 tm=1
55 fori=0to4:readpu$(i):nexti
56 dataambo,terno,quaterna,cinquina,tombola
57 fori=1to40:readgin(i):nexti
58 data3,3,3,0,3,3,3,0,3,5,1,2,3,0,0,0,4,4,4,0,4,3,3,0,3,2,2,3,2
59 data 0,0,0,0,0,0,0,0,0,0,0
60 fori=1to9:sy(i)=i+48:nexti:sy(10)=48:sy(0)=32
99 dimsi$(90),s2$(90):fori=1to90:readsi$(i):nexti
100 fori=1to90:reads2$(i):nexti
101 dimpan(90):fori=1to90:pan(i)=i:nexti
110 goto2090:rem     lettura dati
111 rem gosub1700: rimuovo la intro noiosa .
112 gosub4200:gosub1800
113 poke53281,5:poke53280,6:print"{clear}{black}":pokevic+21,1
114 n=90:gosub1000:gosub1100:rem  tabel
115 getz$:ifz$<>"{f7}"andz$<>"{f1}"then115
116 ifz$="{f1}"thengosub4400
120 r=int(rnd(0)*n+1)
123 gosub6000
125 gosub1600:gosub1500
130 print"{up}";si$(pan(r))
131 VO$=s2$(pan(r))
132 say VO$
135 gosub1400:gosub3000:rem contr. punt.
140 pan(r)=pan(n)
150 n=n-1:ifn=0then900
170 goto115
625 *.9*1.18
900 print"sono finiti i numeri"
998 getz$:ifz$=""then998
999 run
1000 print"{cm a}CC{cm r}CC{cm r}CC{cm r}CC{cm r}CC{cm r}CC{cm r}CC{cm r}CC{cm r}CC{cm r}CC{cm s}"
1010 fori=1to8
1020 print"B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{sh space*2}B{sh space*2}B{sh space*2}B{sh space*2}B"
1030 print"{cm q}CC{sh +}CC{sh +}CC{sh +}CC{sh +}CC{sh +}CC{sh +}CC{sh +}CC{sh +}CC{sh +}CC{cm w}"
1040 nexti
1050 print"B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B{space*2}B"
1060 print"{cm z}CC{cm e}CC{cm e}CC{cm e}CC{cm e}CC{cm e}CC{cm e}CC{cm e}CC{cm e}CC{cm e}CC{cm x}"
1065 print:print
1070 return
1100 pc=1103:pl=55296+79
1110 ford=0to8:form=1to10:k=int(m/10):ifk=1andd=0thenk=17
1111 pokepc+d*80+m*3,sy(m):pokepc+d*80+m*3-1,sy(d)+k
1112 pokepl+d*80+m*3,0:pokepl+d*80+m*3-1,0:nextm:nextd
1120 return
1300 dec=int(pan(r)/10):un=pan(r)-dec*10:ifun=0thenun=10
1305 forrg=0to80step40
1310 poke1739+rg,sy(dec):poke56011+rg,1:poke1740+rg,sy(un):poke56012+rg,1
1315 poke56011+rg,5:poke56012+rg,5
1320 nextrg
1330 poke1739+rg,sy(dec):poke56011+rg,1:poke1740+rg,sy(un):poke56012+rg,1
1390 return
1400 dec=int(pan(r)/10.1):un=pan(r)-dec*10
1410 pokepl+dec*80+un*3,1:pokepl-1+dec*80+un*3,1
1420 return
1500 rem estrazione animata
1505 poke56011+120,5:poke56012+120,5
1510 fori=1to50step3
1520 pokevic+1,100+i
1530 nexti
1531 fori=1to5:pokew,129:forj=1tornd(0)*7:nextj:pokew,0:nexti
1535 gosub1300
1536 pokew,17:forii=1to80:nextii:pokew,0
1540 fori=50to1step-1
1550 pokevic+1,100+i
1560 nexti
1570 pokefl,ny(3):pokefh,nx(3):pokea,7:pokeh,65:pokel,15
1599 return
1600 rem         mescolamento
1610 pokefl,ny(8):pokefh,nx(8):pokea,3:pokeh,1:pokel,15
1615 fori2=1to3:pokevic,28:gosub5000:pokevic+1,97:pokevic,25:gosub5000
1616 pokevic+1,93:pokevic,28:gosub5000
1617 pokevic,32:gosub5000:pokevic,34:pokevic+1,97:gosub5000
1618 pokevic,32:pokevic+1,100
1620 fori=1to10:pokew,129:forj=1tornd(0)*7:nextj:pokew,0:nexti
1630 fori=1to200:nexti:nexti2
1699 return
1700 rem print"{clear}{yellow}":poke 53281,0:print"{down*4}"
1701 rem printtab(18);"Q"
1702 rem print"{space*10}{reverse on}{sh pound}{reverse off}{sh pound}{cm asterisk}{space*5}{cm i}{space*5}{reverse on} {reverse off}{cm u}{reverse on}{cm asterisk}{reverse off}"
1703 rem print"{space*10}{reverse off}{cm asterisk}{reverse on}{cm asterisk}{reverse off}{space*6}{reverse on} {reverse off}{space*5}{reverse on} {reverse off} {reverse on} {reverse off}"
1704 rem print"{space*9}{reverse on}{cm asterisk}{sh pound}{reverse off}{sh pound} {cm f}{space*4}{reverse on} {reverse off} {cm d}{space*3}{reverse on} {reverse off} {reverse on} {reverse off} {cm d}"
1705 rem print"{down*2}{space*15}presenta":poke53280,0
1706 rem print"{down*4}{space*9}la tombola napoletana"
1790 rem print"{home}";
1791 rem forj=1to31:print"{red}Q";tab(38);"Q":gosub4100:nextj
1792 rem forj=1to30:print"{red}Q";tab(38);"Q":gosub4100:nextj:pokew,0
1799 rem return
1800 poke53281,2:poke53280,3:print"{light gray}"
1805 fori1=1to8
1810 print"{clear}{down*5}":printtab(7);"vendere le cartelle prego"
1815 gosub4000:pokew,0
1820 print"{clear}":forj=1to100:nextj:nexti1
1830 print"{clear}{down*9}"
1840 print"{space*2}quante cartelle sono state vendute"
1841 print"{down}(compreso il cartellone)";
1845 b=0:inputca
1850 print"{down*2}quanto a cartella";:inputpc
1855 fori=0to4:f=1.8^i:b=b+f:nexti:n=ca
1860 fori=0to4:f=1.8^i:z=int(f/b*n+.6):b=b-f:n=n-z:q(i)=z*pc:nexti
1865 print"{clear}{down*3}";tab(18);"premi";"{down}{yellow}"
1870 fori=0to4:print"{down}";tab(13);pu$(i);tab(22);q(i):nexti
1875 print"{light gray}{down*3}{space*2}va bene?"
1880 getz$:ifz$=""then1880
1885 ifz$<>"s"andz$<>"y"thengosub1900
1899 return
1900 print"{home}{down*4}":fori=0to4:print"{down}";tab(21);:inputq(i):nexti
1910 return
2090 vic=53248
2100 pokevic+21,0:rem attivazione animazioni
2110 pokevic+39,2:rem colore  spr. 0
2111 pokevic+40,7:rem colore  spr. 1
2140 pokevic+29,1:rem larghezza
2150 pokevic+23,1:rem altezza
2160 poke2040,192:poke2041,193:poke2042,194:poke2043,195:poke2044,196:rem p.s.
2170 b=12288:rem primo byte dello sprite
2180 fori=0to63
2190 reada:pokeb+i,a
2200 nexti
2210 pokevic+1,100:pokevic+16,1:pokevic,32
2445 dimnx(8),ny(8)
2450 si=54272:rem     indirizzo iniziale
2451 fl=si:fh=si+1:rem frequenza
2452 l=si+24:rem       volume  (1-15)
2453 w=si+4:rem        forma d' onda                           (17,33,65,129)
2454 tl=si+2:th=si+3:rem relazione on-off   dell' onda rettangolare (0-256,0-15)
2455 a=si+5:rem        attack/decay
2456 h=si+6:rem        sustain/relase
2490 fori=1to8:readnx(i):readny(i):nexti
2500 goto112
3000 i=int(pan(r)/5.01):i8=i:ci(i)=ci(i)+1:ifci(i)>tmthentm=tm+1:gosub3300
3005 i1=int(i8/6)
3010 ifint(i8/2)<i8/2then3050
3020 te(i1)=te(i1)+1:ifte(i1)=15then3080
3025 goto3081
3030 return
3050 te(i1+3)=te(i1+3)+1
3060 ifte(i1+3)=15then3080
3065 goto3081
3070 return
3080 tm=tm+1:gosub3300:gosub3300:run
3081 ct=0:fori=0to5:ct=ct+te(i):nexti
3082 ifct<>90-n+1thenstop
3099 return
3300 gosub4300:fori1=1to20
3310 print"{reverse off}{up}{blue} ";pu$(tm-2);"!";q(tm-2);"{left} al cartellone prego{black}""
3320 FORI=1TO30:NEXTI
3325 PRINT"{reverse on}{up}{blue} ";PU$(TM-2);"!";Q(TM-2);"{left} al cartellone prego{black}"
3330 FORI=1TO30:NEXTI
3340 NEXTI1
3399 RETURN
4000 REM SEGNALE VENDITA CARTELLE
4010 POKEA,34:POKEH,148:POKEL,15
4020 POKEFH,11:POKEFL,158:POKEW,17:FORI=1TO50:NEXTI:POKEW,0:FORI=1TO30:NEXTI
4030 POKEFH,23:POKEFL,59:POKEW,17:FORI=1TO200:NEXTI:POKEW,0
4099 RETURN
4100 REM JINGLE BELLS
4103 POKEW,0
4110 POKEA,34:POKEH,148:POKEL,15
4120 POKEFH,NX(GIN(J)):POKEFL,NY(GIN(J))
4130 POKEW,17:FORI=1TO120:NEXTI
4199 RETURN
4200 POKE53281,11:POKE53280,12
4210 PRINT"{clear}{white}{down*3}";TAB(9);"le regole della tombola "
4211 PRINTTAB(11);"{down}le conoscono tutti:{down*2}"
4215 PRINT" vendete le cartelle, io faro' i premi"
4216 PRINT"{down} (se volete potete cambiarli)."
4217 PRINT"{down} battere {reverse on}f7{reverse off} per{space*2}estrarre{space*2}un{space*2}numero."
4218 PRINT"{down} quando un giocatore ha fatto un punto"
4219 PRINT"{down} avvertitemi battendo il tasto {reverse on}f1{reverse off}."
4220 PRINT"{down*3}{space*6}battere {reverse on}f7{reverse off} per cominciare"
4230 GETZ$:IFZ$<>"{f7}"THEN4230
4299 RETURN
4300 REM CARICA 7MO CAVALLERIA
4305 FORI1=1TO5
4310 POKEA,34:POKEH,148:POKEL,15
4320 POKEFH,21:POKEFL,237:POKEW,17:FORI=1TO50:NEXTI:POKEW,0:FORI=1TO30:NEXTI
4330 POKEFH,26:POKEFL,20:POKEW,17:FORI=1TO110:NEXTI:POKEW,0
4340 IFI1<3THENFORJ=1TO200:NEXTJ
4350 NEXTI1
4399 RETURN
4400 GOSUB6000:PRINT"{up} qualcuno ha fatto ";PU$(TM-1);"?"
4410 GETZ$:IFZ$=""THEN4410
4420 IFZ$="n"THENRETURN
4430 IFZ$<>"s"ANDZ$<>"y"THEN4410
4490 GOSUB6000:PRINT"{up}{space*2}{reverse on} ";Q(TM-1);"{left} al vincitore{reverse off}":POKE53280,4
4495 TM=TM+1
4496 GETZ$:IFZ$=""THEN4496
4497 POKE53280,6:IFTM=6THENRUN
4499 RETURN
5000 FORII=1TO5:NEXTII:RETURN
6000 PRINT"{up}{space*38}":RETURN
10000 DATA L'ITALIA,'A PICCERELLA,'A GATTA,'O PUORCO,'A MANO
10001 DATA CHELLA CA GUARDA 'NTERRA,'O VASETTO,'A MARONNA,'A FIGLIATA,'O CIUCCIO
10002 DATA 'O SURICILLO,'E SURDATE,SANT'ANTONIO,'O 'MBRIACO,'O GUAGLIONE,'O CULO
10003 DATA 'A DISGRAZIA,'O SANGHE,'A RESATA,'A FESTA,'A FEMMENA ANNURA,'O PAZZO
10004 DATA 'O SCEMO,'E GGUARDIE,NATALE,NANNINELLA,'O CANTERO,'E ZIZZE
10005 DATA 'O PATE D' 'E CREATURE,'E PPALLE RO' TEN,'O PATRONE 'E CASA,'O CAPITONE
10006 DATA LL'ANNE 'E CRISTO,'A CAPOCCHIA,AUCELLUZZ,'O CASTAGNARO,'O MONACO
10007 DATA 'E MMAZZATE,'A FUNA 'NGANNA,'A GUALLERA,'O CURTIELLO,'O CCAFE'
10008 DATA ONNA PERETA,'E CCANCELLE,'O VINO,'A PUMMAROLA,'O MUORTO
10009 DATA 'O MUORTO CHE PARLA,'A CARNE,'O PPANE,'O CIARDINO,'A MAMMA
10010 DATA 'O VIECCHIO,'O SCHIAVUTTIELO,'A MUSICA,'A CARUTA,'O SCARTELLATO
10011 DATA 'O PACCOTTO,'E PILE,SE LAMENTA,'O CACCIATORE,'O MUORTO ACCISO
10012 DATA 'A SPOSA,'A SCIAMMERIA,CHIAGNEVA LUCIA,'E FFIGLIE ZETELLE,'O TOTARO
10013 DATA 'A ZUPPA COTTA,SOTTO E 'NCOPPA,'O PALAZZO,L'OMMO 'E MERDA,'A MARAVIGLIA
10014 DATA 'O SPITALE,'A ROTTA,PULLECENELLA,'A FUNTANELLA,'E RIAVULE
10015 DATA 'A FIGLIOLA,'O MARIUOLO,'A VOCCA,'E SCIURE,'A TAVULELLA
10016 DATA 'O PIRETO,'A PARROCHIA,'O PRIATORIO,'A PUTECA,'O PERUCCHIUSO
10017 DATA 'E CASECAVALLO,'A VECCHIA,'A PAURA
10100 DATA LEETAHLYAH,AH PICHEREHLAH,AH GAHTAH,OH PWOHRKO,AH MAHNOH
10101 DATA KEHLAH KAH GWAHDAH,OH VAHSEHTOH,AH MAHRDOHNAH,AH FEELYAHTAH,OH CHOOKEEOH
10102 DATA OH SOORICHEEHLOH,EH SOORDAHTEH,SAHNT AHNTONEEOH,OH MBREEAHKOH,OH GWAHLYOHNEH,OH KOOLOH
10103 DATA AH DEEZGRAHTSYAH,OH SAHNGEH,AH REHZAHTAH,AH FEHSTAH,AH FEHMEHNAH AHNNOORAH,OH PAHTSOH
10104 DATA OH SKEHMO,EH GWAHDYEH,NAHTAHLEH,NAHNEENEHLA,OH KAHNTEROH,EH TSEETSEH
10105 DATA OH PAHTEH DEH KREEAHTOORAH,EH PAHLEH ROH TEHN,OH PAHTRONEH EH KAHSAH,OH KAHPEETONEH
10106 DATA LLAHNEH EH KREESTOH,AH KAHPOHKEEAH,AHOOCHEHLOOTZ,OH KAHSTAHNYAHROH,OH MOHNAHKOH
10107 DATA EH MAHTSAHTEH,AH FOONAH NGAHNAH,AH GWAHLYEHRAH,OH KOORTEEHLOH,OH KAHFEH
10108 DATA OHNAH PEHREHTAH,EH KAHNCEHLEH,OH VEENOH,AH POOMMAHROHLA,OH MWOHRTOH
10109 DATA OH MWOHRTOH KEH PAHRLAH,AH KAHRNEH,OH PAHNEH,OH CHYAHDEENOH,AH MAHMAH
10110 DATA OH VYEHKYOH,OH SKYAHVOOTEEEHLOH,AH MOOZEEKAH,AH KAHROOTAH,OH SKAHRTEHLAHTOH
10111 DATA OH PAHKOHTOH,EH PEELEH,SEH LAHMEHTAH,OH KAHCHYAHTOREH,OH MWOHRT AHCHEESOH
10112 DATA AH SPOHSAH,AH SHAHMMEHREEAH,KYAHNYEHVAH LOOCHEEAH,EH FEELYEH TSEHTEHLAY,OH TOHTAHROH
10113 DATA AH TSOOPAH KOHTAH,SOHTOH EH NKOHPAH,OH PAHLAHTSO,LOHM EH MEHRDAH,AH MAHRAHVEEYLYAH
10114 DATA OH SPEETAHLEH,AH ROHTAH,POOLEHCHEHNEHLA,AH FOONTAHNEHLA,EH DYAHVOOLEH
10115 DATA AH FEELYOHLAH,OH MAHRYOHLOH,AH VOHKAH,EH SHOOREH,AH TAHVOOLEHLA
10116 DATA OH PEEREHTOH,AH PAHROHKYAH,OH PREEOHRAHTOREEOH,AH POOTEEHKAH,OH PEHROOKEEOHSOH
10117 DATA EH KAHSEHKAHVAHLOH,AH VEHKYAH,AH PAHOORAYlist 10
10199 REM DATI PANARIELLO
10200 DATA 7,255,224,31,255,248,60,124,60
10210 DATA 126,126,62,254,62,127,254,30,127
10220 DATA 254,14,127,126,38,126,126,50,126
10230 DATA 62,56,124,62,60,124,30,62,120
10240 DATA 30,62,120,12,28,48,15,255,240
10250 DATA 7,255,224,7,255,224,3,255,192
10260 DATA 3,255,192,1,255,128,1,255,128
10270 DATA 0
11100 REM NOTE
11130 DATA 34,206,39,19,43,219,46,118,52,40,58,138,65,183,69,158




* Descriptive statistics
eststo clear
eststo: estpost summarize lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci, detail
esttab using descriptives.rtf, ///
    cells("count mean(fmt(%9.2f)) sd(fmt(%9.2f)) min max") ///
    noobs nonumber nomtitle ///
    title("Descriptive Statistics") ///
    replace

* Jarque Bera Test
jb lnmaterial
jb fintech 
jb lntelec 
jb lnegaldem 
jb lnglobal 
jb lnpop 
jb lnhci

* Cross-sectional dependence (CSD)
xtcd2   lnmaterial
xtcd2   fintech
xtcd2  lntelec
xtcd2  lnegaldem
xtcd2  lnglobal
xtcd2  lnpop
xtcd2   lnhci


collin lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci 

 

* 1. VIF for multicollinearity
collin lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci 

* mmqreg

eststo clear

eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.1)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.2)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.3)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.4)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.5)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.6)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.7)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci, q(.8)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.9)
esttab using example.rtf, replace  label nogap onecell se ar2 ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    addnote("Standard errors in parentheses" "*** p<0.01, ** p<0.05, * p<0.1")
	
eststo clear

eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.1)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.2)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.3)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.4)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.5)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.6)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.7)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.8)
eststo: quietly mmqreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.9)
esttab using example.rtf, replace  label nogap onecell se ar2 ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    addnote("Standard errors in parentheses" "*** p<0.01, ** p<0.05, * p<0.1")
	

* qreg
	
eststo clear

eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.1)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.2)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.3)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.4)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.5)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.6)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.7)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci, q(.8)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci , q(.9)
esttab using example.rtf, replace  label nogap onecell se ar2 ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    addnote("Standard errors in parentheses" "*** p<0.01, ** p<0.05, * p<0.1")
	
eststo clear

eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.1)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.2)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.3)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.4)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.5)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.6)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.7)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.8)
eststo: quietly qreg lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec , q(.9)
esttab using example.rtf, replace  label nogap onecell se ar2 ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    addnote("Standard errors in parentheses" "*** p<0.01, ** p<0.05, * p<0.1")
	




* Serial correlation
ssc install xtserialpm, replace

ssc install moremata

*serial correlation test
xtserialpm lnmaterial fintech lntelec lnegaldem lnglobal lnpop lnhci fintechtelec

* slope equality
sqreg lnmaterial pc_index ln_wdi_tele ln_vdem_egaldem ln_dr_ig lnwdipop ln_pwt_hci, quantile(0.1 0.5 0.9) reps(100)
test [q10=q50=q90]

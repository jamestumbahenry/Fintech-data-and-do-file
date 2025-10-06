
* mmqreg

eststo clear

eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.1)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.2)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.3)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.4)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.5)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.6)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.7)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci, q(.8)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci , q(.9)
esttab using example.rtf, replace  label nogap onecell se ar2 ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    addnote("Standard errors in parentheses" "*** p<0.01, ** p<0.05, * p<0.1")
	
eststo clear

eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.1)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.2)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.3)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.4)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.5)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.6)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec, q(.7)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.8)
eststo: quietly mmqreg lnmaterial lnaccount lntelec lnegaldem lnglobal lnpop lnhci accounttelec , q(.9)
esttab using example.rtf, replace  label nogap onecell se ar2 ///
    star(* 0.1 ** 0.05 *** 0.01) ///
    addnote("Standard errors in parentheses" "*** p<0.01, ** p<0.05, * p<0.1")
	
*Note=lnaccount stands for fintech

function fnTabClick( nTab )
 {      
	ErrorHandlerPageName = "NSDL/Scripts/tabsheet.js";
	ErrorHandlerFunctionName = "fnTabClick";


 /* oTable = document.all("tblSignatories")	;            
   if(oTable.rows.length -1 < 4)
    {      
    document.all("hdnRefNo").value = 0 ;    
    for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{				 		
		 oTable.deleteRow(curr_row);  	 
		}	
   if(nTab == 4 && document.all("txtName").value != "")
      cmdAddSignatory_onClick(document.all("txtName").value,"1st Holder Authorised signaroty");     
   if(nTab == 4 && document.all("txtSecHolderName").value != "")
     cmdAddSignatory_onClick(document.all("txtSecHolderName").value,"2nd  Holder Authorised signaroty");
   if(nTab == 4 && document.all("txtTrdHolderName").value != "")  
     cmdAddSignatory_onClick(document.all("txtTrdHolderName").value,"3rd Holder Authorised signaroty");
   }*/
	event.cancelBubble = true;
 	el = event.srcElement;
	if(nTab==4)
	{
		var sMnuString;
		sMnuString = parent.frames['Header'].window.document.forms["Header"].XmlMenu.value;
		var mNSDLSignMenuExists = sMnuString.search('<OP_ID>168</OP_ID>');
		if(mNSDLSignMenuExists == -1)
		{
			alert('You do not have permissions to view Signatures');
			return;
		}
	}
	
 	for (i = 0; i < tabContent.length; i++)
 	{
 		tabs[i].className = "clsTab";
		tabs[i].children[0].className = "clsTabLink";
 		tabContent[i].style.display = "none";
 	}
 	tabContent[nTab].style.display = "block";
 	tabs[nTab].className = "clsTabSelected";
	tabs[nTab].children[0].className = "clsTabLinkSelected";
	event.returnValue = false;
 }
 
 
 function fnTabClick1( nTab )
 {       
 	ErrorHandlerPageName = "NSDL/Scripts/tabsheet.js";
	ErrorHandlerFunctionName = "fnTabClick1";

	if(nTab==2)
	{
		/*if(document.all("txtHolderDOB")!=null)
		{
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var AppDob=document.all("txtHolderDOB").value;
			var retValCompare ;
			if(AppDob!="dd/mm/yyyy" && AppDob!="")
			{
				retValCompare = getDateDiff(AppDob,BusinessDate);
				if((retValCompare > 6570) && (document.all("optGuardian").checked == true))
				{
					alert("Guardian Is Not Allowed For Major Account");
					document.all("optGuardian").disabled = true;
				}
				else
				{
					document.all("optGuardian").disabled = false;
				}
			}
		}
		*/ 
	 }

	 if (nTab == 3) {
		 if(document.all("txtHolderDOB")!=null)
		 {
			 var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			 var AppDob=document.all("txtHolderDOB").value;
			 var retValCompare ;
			 if(AppDob!="dd/mm/yyyy" && AppDob!="")
			 {
				 retValCompare = getDateDiff(AppDob,BusinessDate);
				 if ((retValCompare < 6570) && ((document.all("optNone").checked == true) || (document.all("optNominee").checked == true)))
				 {
					 alert("Only Guardian Is Allowed For Minor Account");
					 document.all("optGuardian").disabled = false;
					 document.all("optNone").disabled = true;
					 document.all("optNominee").disabled = true;

				 }
				 else
				 {
					 document.all("optNone").disabled = false;
					 document.all("optNominee").disabled = false;
					 //document.all("optGuardian").disabled = true;
				 }
			 }
		 }
		
	 }


 try {
	if(nTab==5)
	{
		var sMnuString;
		sMnuString = parent.frames['Header'].window.document.forms["Header"].XmlMenu.value;
		var mNSDLSignMenuExists = sMnuString.search('<OP_ID>168</OP_ID>');
		if(mNSDLSignMenuExists == -1)
		{
			alert('You do not have permissions to view Signatures');
			return;
			}
		}
	 }
    catch (ex) { }
   oTable = document.all("tblSignatories")	;
  /*          
   if(oTable.rows.length -1 < 4  && nTab == 4)
    {      
    document.all("hdnRefNo").value = 0 ;    
    for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
		{				 		
		 oTable.deleteRow(curr_row);  	 
		}	
	
   if(nTab == 4 && document.all("txtName").value != "")
      cmdAddSignatory_onClick(document.all("txtName").value,"1st Holder Authorised signaroty");     
   if(nTab == 4 && document.all("txtSecHolderName").value != "")
     cmdAddSignatory_onClick(document.all("txtSecHolderName").value,"2nd  Holder Authorised signaroty");
   if(nTab == 4 && document.all("txtTrdHolderName").value != "")  
     cmdAddSignatory_onClick(document.all("txtTrdHolderName").value,"3rd Holder Authorised signaroty");
   }*/
 try {
   var SelectedAcctType = "";
   var SelectedAcctSubType = "";
   var AcctType = document.getElementById("lstAccntType");   
   var AcctSubType = document.getElementById("lstAcctSubType");
   if (AcctType.selectedIndex != -1) {
       if (AcctSubType.options.length > 0) {
           SelectedAcctSubType = AcctSubType.options[AcctSubType.selectedIndex].text;
       }
   }
   if (AcctType.selectedIndex != -1) {
       if (AcctType.options.length > 0) {
           SelectedAcctType = AcctType.options[AcctType.selectedIndex].text;
       }
   }
     /* SiddheshG|03022025|apply the validation for HUF Account*/
   if ((/*nTab == 2 ||*/ nTab == 3) && (SelectedAcctType.search(/HUF/) != -1 || SelectedAcctSubType.search(/HUF/) != -1)) {
       
       alert("Holder & Nominee Details are not allowed for HUF types.");
       return false;
   }

  
 }
  catch (ex) { }
	event.cancelBubble = true;
 	el = event.srcElement;
 
 	for (i = 0; i < tabContent.length; i++)
 	{
 		tabs[i].className = "clsTab";
		tabs[i].children[0].className = "clsTabLink";
 		tabContent[i].style.display = "none";
 	}
 	tabContent[nTab].style.display = "block";
 	tabs[nTab].className = "clsTabSelected";
	tabs[nTab].children[0].className = "clsTabLinkSelected";
	event.returnValue = false;
 }
 
function TabClick(tabId,tabContentID,nTab )
 {
	ErrorHandlerPageName = "NSDL/Scripts/tabsheet.js";
	ErrorHandlerFunctionName = "TabClick";

	event.cancelBubble = true;
	
	var tabContents =  document.all(tabContentID);
	var tbs = document.all(tabId);
 	el = event.srcElement;
	
 	for (i = 0; i < tabContents.length; i++)
 	{
 		tbs[i].className = "clsTab";
		tbs[i].children[0].className = "clsTabLink";
 		tabContents[i].style.display = "none";
 	}
 	tabContents[nTab].style.display = "block";
 	tbs[nTab].className = "clsTabSelected";
	tbs[nTab].children[0].className = "clsTabLinkSelected";
	event.returnValue = false;
 }
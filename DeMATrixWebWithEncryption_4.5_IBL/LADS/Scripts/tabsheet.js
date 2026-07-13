function fnTabClick( nTab )
 {      
 	ErrorHandlerPageName = "LADS/Scripts/tabsheet.js";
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
 	ErrorHandlerPageName = "LADS/Scripts/tabsheet.js";
	ErrorHandlerFunctionName = "fnTabClick1";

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
 	ErrorHandlerPageName = "LADS/Scripts/tabsheet.js";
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
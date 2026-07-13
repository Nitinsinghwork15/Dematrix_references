function fnTabClick( nTab )
 {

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
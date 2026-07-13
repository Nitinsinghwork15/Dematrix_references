function fnTabClick(nTab) {
    ErrorHandlerPageName = "CDSL/Script/tabsheet.js";
    ErrorHandlerFunctionName = "fnTabClick";

    //if (nTab == 1 && (
    //    (document.all("lstProduct").value == 8) ||
    //    ((document.all("lstProduct").value == 39) && (document.all("lstAcctSubType").value == 80))
    //)) {
    //    alert("Holder Details are not allowed for selected product.");
    //    return false;
    //}

    if (nTab == 2 && (
        (document.all("lstProduct").value == 8) ||
        ((document.all("lstProduct").value == 39) && (document.all("lstAcctSubType").value == 80))
    )) {
        alert("Nominee Details are not allowed for selected product.");
        return false;
    }
    //Start Holder and nominee not allowed for account sub type Kajal 28-12-2016
    //if (nTab == 1 && (
    //    (document.all("lstAcctSubType").value == 4) ||
    //    (document.all("lstAcctSubType").value == 47) ||
    //    (document.all("lstAcctSubType").value == 50) ||
    //    (document.all("lstAcctSubType").value == 55) ||
    //    (document.all("lstAcctSubType").value == 56) ||
    //    (document.all("lstAcctSubType").value == 62) ||
    //    (document.all("lstAcctSubType").value == 63) ||
    //    (document.all("lstAcctSubType").value == 80) ||
    //    (document.all("lstAcctSubType").value == 82) ||
    //    (document.all("lstAcctSubType").value == 108) ||
    //    (document.all("lstAcctSubType").value == 109)
    //)) {
    //    alert("Holder Details are not allowed for selected Sub Account Type");
    //    return false;
    //}

    if (nTab == 2 && (
        (document.all("lstAcctSubType").value == 4) ||
        (document.all("lstAcctSubType").value == 47) ||
        (document.all("lstAcctSubType").value == 50) ||
        (document.all("lstAcctSubType").value == 55) ||
        (document.all("lstAcctSubType").value == 56) ||
        (document.all("lstAcctSubType").value == 62) ||
        (document.all("lstAcctSubType").value == 63) ||
        (document.all("lstAcctSubType").value == 80) ||
        (document.all("lstAcctSubType").value == 82) ||
        (document.all("lstAcctSubType").value == 108) ||
        (document.all("lstAcctSubType").value == 109)
    )) {
        alert("Nominee Details are not allowed for selected Sub Account Type");
        return false;
    }
    // end
    if (nTab == 6) {
        //debugger;
		try {
        var sMnuString;
        sMnuString = parent.frames['Header'].window.document.forms["Header"].XmlMenu.value;
        var mCDSLSignMenuExists = sMnuString.search('<OP_ID>182</OP_ID>');
        if (mCDSLSignMenuExists == -1) {
            alert('You do not have permissions to view Signatures');
            return;
        }
    }
  	catch(ex){ }
        
    }
    event.cancelBubble = true;

    el = event.srcElement;

    for (i = 0; i < tabContent.length; i++) {
        tabs[i].className = "clsTab";
        tabs[i].children[0].className = "clsTabLink";
        tabContent[i].style.display = "none";
    }
    tabContent[nTab].style.display = "block";
    tabs[nTab].className = "clsTabSelected";
    tabs[nTab].children[0].className = "clsTabLinkSelected";
    event.returnValue = false;
}
function TabClick(tabId, tabContentID, nTab) {
    ErrorHandlerPageName = "CDSL/Script/tabsheet.js";
    ErrorHandlerFunctionName = "TabClick";

    event.cancelBubble = true;
    var tabContents = document.all(tabContentID);
    var tbs = document.all(tabId);
    el = event.srcElement;

    for (i = 0; i < tabContents.length; i++) {
        tbs[i].className = "clsTab";
        tbs[i].children[0].className = "clsTabLink";
        tabContents[i].style.display = "none";
    }
    tabContents[nTab].style.display = "block";
    tbs[nTab].className = "clsTabSelected";
    tbs[nTab].children[0].className = "clsTabLinkSelected";
    event.returnValue = false;
}
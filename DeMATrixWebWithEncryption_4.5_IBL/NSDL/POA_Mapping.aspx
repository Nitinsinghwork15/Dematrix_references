<%@ Page language="c#" Codebehind="POA_Mapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.POA_Mapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POA Client Mapping</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
	
function ClearAll()
{

}
function cmdSearchBranchCode_Onclick()
{
	var retVal; 
	retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
		document.all("txtBranchCode").value=retVal.BranchCode; 
		document.all("txtName").value=retVal.BranchName; 
	} 
	return;
}

 function chkUnAssigned_onclick(chkflag)
 {
	if(chkflag == true)
	{
	document.all("txtPOACode").value="";
	document.all("txtSourcePOADesc").value="";
	document.all("txtPOACode").readOnly=true;
	document.all("cmdSchemeSearch").disabled="disabled";
	document.all("cmdSearchSchemeAssign").disabled=false; 
	}
	else
	{
	document.all("txtPOACode").readOnly=false;
	document.all("cmdSchemeSearch").disabled=false;
	document.all("cmdSearchSchemeAssign").disabled=false;
	}
 }

function HideErrors()
{
if(document.all("divErrors").style.display=="block")
{
document.all("divErrors").style.display="none";
document.all("divErrors").style.visibility="hidden";
document.all("s1").innerText="Show Errors";

}
else
{
document.all("divErrors").style.display="block";
document.all("divErrors").style.visibility="visible";
document.all("s1").innerText="Hide Errors";
}
}		

function HideSaveErrors()
{ 
	if(document.all("DivPreConfirm").style.display=="block")
	{
		document.all("DivPreConfirm").style.display="none";
		document.all("DivPreConfirm").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";

	}
	else
	{
		document.all("DivPreConfirm").style.display="block";
		document.all("DivPreConfirm").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
	}
}		

function ValidateInputForm()
{

var sErrors="";

var FromScheme = trim(document.all("txtPOACode").value);
var ToScheme =trim(document.all("txtAssignPOACode").value);

var FromClientId = trim(document.all("txtFromClientId").value);
var ToClientId = trim(document.all("txtToClientId").value);

if((FromClientId.length != 0) && (ToClientId.length == 0))
	sErrors = sErrors + "<LI> Missing to clientId";

if((FromClientId.length == 0) && (ToClientId.length != 0))
	sErrors = sErrors + "<LI> Missing from clientId";

if(parseInt(FromClientId) > parseInt(ToClientId))
{
	sErrors = sErrors + "<LI> To ClientId must be greater than From ClientId";
}		

var ApplyDate = document.all("txtFromDate").value;
if(!ValidateDate(ApplyDate))
	sErrors = sErrors + "<LI> Invalid from date";

var ApplyToDate = document.all("txtToDate").value;
if(!ValidateDate(ApplyToDate))
	sErrors = sErrors + "<LI> Invalid To date";
	

var ChkSelectiveClient = document.getElementById("ChkSelectiveClient");

if(document.all("ChkSelectiveClient").checked)
{
	if(document.all("hdnClientList").value.trim().length < 8)
		sErrors = sErrors + "<LI> Select/Enter ClientIds";
		
	if(document.getElementById("lstClients").length != document.getElementById("lstRemarks").length)
		sErrors = sErrors + "<LI>Count Mismatch for Clients and Remarks"

}
 
var chkflag = document.all("chkUnAssigned").checked ;


/*if((FromScheme == "")&&(chkflag == false))
{
	sErrors = sErrors + "<LI> either select unassigned client option or from scheme code";
}*/

if((FromScheme != "") && (FromScheme == ToScheme))
{
	sErrors = sErrors + "<LI> From and To POA code can not be same";
}   


if((document.all("chkFromAcOpenDate").checked == false) && (document.all("txtFromDate").value=="dd/mm/yyyy"))
{
	sErrors = sErrors + "<LI> Please Enter From Date";
}
if(document.all("txtToDate").value=="dd/mm/yyyy")
{
	sErrors = sErrors + "<LI> Please Enter To Date";
}
if(document.all("txtAssignPOACode").value.length == 0)
    sErrors = sErrors + "<LI> Enter Target POA";
//Date validation
 
var fromDate = document.all("txtFromDate").value ;
	if (fromDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(fromDate)!=1 )		
		{
		alert("Incorrect Entry from date ");
		return (false);
		}
	}
	
	var toDate = document.all("txtToDate").value ;
	if (toDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(toDate)!=1 )		
		{
		alert("Incorrect Entry To Date ");
		return (false);
		}
	}
	
	sErrPOA = ValidateFromDate();
	if(sErrPOA != "")
		sErrors = sErrors + "<LI> " + sErrPOA;

	if(ValidateToDate())
	{
		 sErrors = sErrors + "<LI> To Date cannot be less than current date";
	}
	if(sErrors=="")
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
		return true;
	}
	else
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
		return false;			
	}	
	
}
function getBillSchemesSource()
{
	var retVal; 
	
	retVal = window.showModalDialog("FrameInternalPOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
	document.all("txtPOACode").value=retVal.SchemeCode;
	document.all("txtSourcePOADesc").value=retVal.SchemeDesc;
}
function getBillSchemesTarget()
{
	var retVal; 
	
	retVal = window.showModalDialog("FrameInternalPOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
		  
	document.all("txtAssignPOACode").value=retVal.SchemeCode;
	document.all("txtTargetPOADesc").value=retVal.SchemeDesc;
}
function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      

        // Dates      
               if (e.name == "txtFromDate") 

			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			if (e.name == "txtToDate") 

			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}       
			else if (e.name == "txtAssignPOACode" || e.name == "txtPOACode" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}     
			else if (e.name == "txtFromClientId" ||
					 e.name == "txtToClientId" ||
					 e.name == "txtCopyClients" || 
					 e.name == "txtSingleClient")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}   
			else if (e.name == "txtRemarks" || 
					 e.name == "txtCopyRemarks" ||
					 e.name == "txtSingleRemarks") 
			{        
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;						
			}   
		}  
		 return true ;
	}	

	function ChkSelectiveClient_onclick(chkFlag)
	{
		if(chkFlag == true)
		{
		    /*document.all("trSingleClient").disabled=false;
		    document.all("trBulkClient").disabled=false;
		    document.all("trSingleRemarks").disabled=false;
		    document.all("trBulkRemarks").disabled=false;	*/
		    
		    document.getElementById("txtSingleClient").disabled=false;	
			document.getElementById("cmdSearchClient").disabled=false;	
			document.getElementById("btnAdd").disabled=false;	
			document.getElementById("lstClients").disabled=false;	
			document.getElementById("txtCopyClients").disabled=false;	
			document.getElementById("btnAddInBulk").disabled=false;	
			document.getElementById("btnRemove").disabled=false;	
			document.getElementById("btnRemoveAll").disabled=false;	
			document.getElementById("txtSingleRemarks").disabled=false;	
			document.getElementById("btnAddRemarks").disabled=false;	
			document.getElementById("btnAddInBulkRemarks").disabled=false;	
			document.getElementById("btnRemoveRemarks").disabled=false;	
			document.getElementById("btnRemoveAllRemarks").disabled=false;	
			document.getElementById("lstRemarks").disabled=false;	
			document.getElementById("txtCopyRemarks").disabled=false;	
			
			
		}
		else
		{
		    /*document.all("trSingleClient").disabled=true;
		    document.all("trBulkClient").disabled=true;
		    document.all("trSingleRemarks").disabled=true;
		    document.all("trBulkRemarks").disabled=true;*/
		    
		    document.getElementById("txtSingleClient").disabled=true;
			document.getElementById("cmdSearchClient").disabled=true;
			document.getElementById("btnAdd").disabled=true;
			document.getElementById("lstClients").disabled=true;
			document.getElementById("txtCopyClients").disabled=true;
			document.getElementById("btnAddInBulk").disabled=true;
			document.getElementById("btnRemove").disabled=true;
			document.getElementById("btnRemoveAll").disabled=true;
			document.getElementById("txtSingleRemarks").disabled=true;
			document.getElementById("btnAddRemarks").disabled=true;
			document.getElementById("btnAddInBulkRemarks").disabled=true;
			document.getElementById("btnRemoveRemarks").disabled=true;
			document.getElementById("btnRemoveAllRemarks").disabled=true;
			document.getElementById("lstRemarks").disabled=true;
			document.getElementById("txtCopyRemarks").disabled=true;
			
		    document.getElementById("txtSingleClient").value="";
			document.getElementById("txtSingleRemarks").value="";
			document.getElementById("txtCopyClients").value="";
			document.getElementById("txtCopyRemarks").value="";
			document.getElementById("lstClients").innerHTML="";
			document.getElementById("lstRemarks").innerHTML="";
		}
	}
	
	
	function chkFromAcOpenDate_onClick(chkctrl)
	{
		if(chkctrl.checked == true) 
		{
		 	if(trim(document.all("txtPOACode").value) !="" )
			{
				if(confirm("For the current selection source POA Id is not allowed \npress OK to remove source POA Id"))
				{
					document.all("txtPOACode").value="";
					document.all("txtSourcePOADesc").value="";
				}
				else
				{
				chkctrl.checked = false;
				}
			}
		document.all("txtFromDate").value = "dd/mm/yyyy";
		}
		
		document.all("txtFromDate").readOnly = (chkctrl.checked) ;
	}

function body_onload()
{
	document.all["spanChkACOpenDate"].style.display="none"; 
  if (document.all["hdnShowPanel"].value == "PreConfirm")
  {
	document.all["pnlCriteria"].style.display="none"; 
	document.all["cmdSave"].value = "Confirm" ;	
	if(document.all("cmdSave")!=null)
	{		
		document.all("cmdSave").accessKey="F";			
	}
	document.all["cmdNext"].style.display = "none";
	document.all["cmdBack"].style.display = "inline";
	document.all["cmdSave"].style.display = "inline";
  }
  if (document.all["hdnShowPanel"].value == "Confirm")
  {
	document.all["pnlCriteria"].style.display="none"; 
	document.all["pnlTarget"].style.display="none";
	document.all["cmdSave"].value = "Confirm" ;	
	if(document.all("cmdSave")!=null)
	{		
		document.all("cmdSave").accessKey="F";			
	}
	document.all["cmdNext"].style.display = "none";
	document.all["cmdBack"].style.display = "inline";
  }
if (document.all["hdnShowPanel"].value == "Criteria")
  {
	document.all["pnlCriteria"].style.display="inline"; 
	document.all["pnlTarget"].style.display="inline";
	document.all["cmdNext"].value = "Next" ;
	document.all["cmdSave"].style.display="none";
	document.all["cmdSave"].value = "Save" ;
	if(document.all("cmdSave")!=null)
	{		
		document.all("cmdSave").accessKey="S";			
	}
	document.all["cmdNext"].style.display = "inline";
	document.all["cmdBack"].style.display = "none";
	document.all("pnlPreConfirm").style.display="none";		
  }	
	chkUnAssigned_onclick(document.all("chkUnAssigned").checked);
	chkFromAcOpenDate_onClick(document.all("chkFromAcOpenDate"));
	ChkSelectiveClient_onclick(document.all("ChkSelectiveClient").checked)  ;
	if(document.all("ChkSelectiveClient").checked)
	{
		var ClientList = document.all("hdnClientList").value;
		var selClientIds = ClientList.split(",");
		var lstClients = document.all("lstClients");
		for(var i=0;i<selClientIds.length -1 ;i++)
		{ 
			var newoption = document.createElement("OPTION");			
			newoption.text = selClientIds[i];
			lstClients.add(newoption);	
		}	
		var lstRemarks =  document.all("lstRemarks");
		var RemarksList = document.all("hdnRemarksList").value;
		var selRemarksIds = RemarksList.split(",");
		for(var i=0;i<selRemarksIds.length -1 ;i++)
		{ 
			var newoption = document.createElement("OPTION");			
			newoption.text = selRemarksIds[i];
			lstRemarks.add(newoption);	
		}	
	}
	
}
function cmdBack_onClick()
{
	document.all("hdnShowPanel").value = "Criteria";
}
function cmdSave_onclick()
{
	if(!ValidateInputForm())
		return false;
	
	if(document.all("hdnSuccessCnt").value=="0")
	{
	alert("No record(s) available for confirmation");
	return false;
	}
	
	return true;
	

}
function clearSourcePOADesc()
{
	if(document.all("txtPOACode").value == "")
		document.all("txtSourcePOADesc").value = "";
}
function cmdFromClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtFromClientId").value=retVal.ClientId;
		}
		
	}
	
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtToClientId").value=retVal.ClientId;
		}
		
	}
	function ValidateFromDate()
	{	
		var sErrMsg = "";
		var CreationDate = document.all("txtFromDate").value;
		if(CreationDate != "dd/mm/yyyy")
		{
			if (isDate(CreationDate)==0)
			{
				sErrMsg =  "POA Details : Invalid Effective From Date for Row No : " + (i + 1);
			}
			var POABusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var retValComparePOA = compareDates(POABusinessDate,CreationDate);
			/*if(!retValComparePOA)
			{
				sErrMsg =  "POA Details : Effective From date should be equal to or greater than business date";
			}*/
		}
		return sErrMsg;
	}
	function ValidateToDate()
	{	
		
		var sTxtFromdate = document.all("txtFromDate").value;
		var sTxtToDate = document.all("txtToDate").value;
		if(sTxtFromdate != "dd/mm/yyyy" && sTxtToDate != "dd/mm/yyyy")
		{
			var DateDiff;
			DateDiff=getDateDiff(sTxtToDate, sTxtFromdate); 
			
			if(DateDiff <= 0)
			{
				return false;
			}
		}
		else
			return false;
		return true;	
	}
	/*For Client Add in Bulk,Remove All and Remove Functions*/
	var RemarksCount=0;
	var count=0;
	function cmdSearchClient_OnClick()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtSingleClient").value=retVal.ClientId;
		}
		
	}
	function cmdRemoveOnClick()
		{
				var lstClients = document.all("lstClients");			
				for(var i = lstClients.length-1; i >= 0 ;--i)
				{			
					if(lstClients[i].selected == true )
					{
						RemoveClientFromList(lstClients[i].text);	
						lstClients.remove(i);	
						count = count-1;
					}							
				}		
		}
		
	function cmdRemoveAllOnClick()
		{
			document.all("lstClients").innerHTML="";
			document.all("hdnClientList").value="";
			count =0;
		}
		
	function cmdAddInBulk_onclick()
	{
		var sBulkClients = document.all("txtCopyClients").value;
		if(sBulkClients.length == 0)
		{
			alert("No Client data found.");
			document.all("txtCopyClients").focus();
			return;
		}
		var sBUlkBranchArray = sBulkClients.split("\n");
		var newoption;
		var sError = ""; 
		var sPresent;
		var sSpace;
		count= document.all("lstClients").length;
		if(sBUlkBranchArray.length>800)
		{
			alert("Only 800 clients are allowed at a time for POA Mapping.");
			document.all("txtCopyClients").focus();
			return;
		}
		
		for(var i=0; i<sBUlkBranchArray.length; i++)
		{
			if(document.all("lstClients").length<880)
			{
				if(count<800)
				{
					newoption = document.createElement("OPTION");
					newoption.text = sBUlkBranchArray[i].substring(0,8);
					//alert(1);
					sPresent ="";
					sSpace="";
					for(var j=0; j<document.all("lstClients").length; j++)
					{
						if(document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0,8))
						{
							sPresent = sBUlkBranchArray[i].substring(0,8);
						}
					}
					
					for(var j=1; j<7; j++)
					{
						if(sBUlkBranchArray[i].substring(0,j)== " ")
						{
							sSpace = "Y";
							sError = "Non numeric data excluded.";
						}
					}
					
					if(!isNaN(sBUlkBranchArray[i].substring(0,8)))
						if(sSpace == "")
						{
							if(sPresent == "")
							{
								document.all("lstClients").add(newoption);
								count = count+1;
								AddClientToList(newoption.text);
							}
						}	
					if(isNaN(sBUlkBranchArray[i].substring(0,8)))
					{
						sError = "Non numeric data excluded.";
					}
				}
			}
			else
			{
				sError = "Only 800 clients are allowed at a time for POA Mapping.";
			}
		}
		
		if(sError != "")
		{
			alert(sError);
		}
	}
	
	function cmdAddOnClick()
	{
	
		var txtCopyClients ;
		txtSingleClient = document.getElementById("txtSingleClient");
		var lstClients = document.all("lstClients");
		
		var newoption; 
		
		if (txtSingleClient.value.length != 8)  
			{
				alert("Enter 8 digit Client Id.");
				document.all("txtSingleClient").focus();
				return;
			}
			
		var bClientExists;
				for(var i = lstClients.length-1; i >= 0 ;--i)
				{
					if(lstClients[i].text == txtSingleClient.value)
					{
						bClientExists = true;						
					}				
				}
				if(!bClientExists)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = txtSingleClient.value;			
					lstClients.add(newoption);	
					AddClientToList(txtSingleClient.value);
				}
				else
				{
					alert("This Client is already exist in list")
				}
	}
	
	function AddClientToList(SelClientId)
	{
		document.all("hdnClientList").value = document.all("hdnClientList").value + SelClientId + ',';
	}
	function RemoveClientFromList(ClientId)
	{
		document.all("hdnClientList").value=document.all("hdnClientList").value.replace(ClientId + ',','');
		count =count-1;
	}
		
	/*For Remarks Add in Bulk,Remove All and Remove Functions*/
	function btnRemoveRemarksOnClick()
	{
			var lstClients = document.all("lstRemarks");			
			for(var i = lstClients.length-1; i >= 0 ;--i)
			{			
				if(lstClients[i].selected == true )
				{
					RemoveRemarksFromList(lstClients[i].text);	
					lstClients.remove(i);	
					RemarksCount=RemarksCount-1;
				}							
			}		
	}
	
	function btnRemoveAllRemarksOnClick()
	{
		document.all("lstRemarks").innerHTML="";
		document.all("hdnRemarksList").value="";
		RemarksCount=0;
	}
	
	function btnAddInBulkRemarks_onclick()
	{
		var sBulkClients = document.all("txtCopyRemarks").value;
		if(sBulkClients.length == 0)
		{
			alert("No Client data found.");
			document.all("txtCopyRemarks").focus();
			return;
		}
		var sBUlkBranchArray = sBulkClients.split("\n");
		var newoption;
		var sError = ""; 
		var sPresent;
		var sSpace;
		RemarksCount=document.all("lstRemarks").length;
		if(sBUlkBranchArray.length>800)
		{
			alert("Only 800 clients are allowed at a time for POA Mapping.");
			document.all("txtCopyRemarks").focus();
			return;
		}
		
		for(var i=0; i<sBUlkBranchArray.length; i++)
		{
			if(document.all("lstRemarks").length<880)
			{
				if(count<800)
				{
					newoption = document.createElement("OPTION");
					newoption.text = sBUlkBranchArray[i].substring(0,10);
					//alert(1);
					sPresent ="";
					sSpace="";
					for(var j=0; j<document.all("lstRemarks").length; j++)
					{
						if(document.all("lstRemarks")(j).text == sBUlkBranchArray[i].substring(0,10))
						{
							sPresent = sBUlkBranchArray[i].substring(0,10);
						}
					}
					
					for(var j=1; j<7; j++)
					{
						if(sBUlkBranchArray[i].substring(0,j)== " ")
						{
							sSpace = "Y";
							sError = "Space excluded.";
						}
					}
					
						if(sSpace == "")
						{
							if(sPresent == "")
							{
								document.all("lstRemarks").add(newoption);
								AddRemarksToList(newoption.text);
								RemarksCount = RemarksCount+1;
							}
						}	
				}
			}
			else
			{
				sError = "Only 800 clients are allowed at a time for POA Mapping.";
			}
		}
		
		if(sError != "")
		{
			alert(sError);
		}
	}
	
	function cmdAddRemarksOnClick()
	{
	
		var txtCopyClients ;
		txtSingleClient = document.getElementById("txtSingleRemarks");
		var lstClients = document.all("lstRemarks");
		
		var newoption; 
		
		if (txtSingleClient.value.length > 10)  
			{
				alert("Maximum 10 Characters allowed in Remarks");
				document.all("txtSingleRemarks").focus();
				return;
			}
			
		var bClientExists;
				for(var i = lstClients.length-1; i >= 0 ;--i)
				{
					if(lstClients[i].text == txtSingleClient.value)
					{
						bClientExists = true;						
					}				
				}
				if(!bClientExists)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = txtSingleClient.value;			
					lstClients.add(newoption);	
					AddRemarksToList(txtSingleClient.value);
					txtSingleClient.value="";	
				}
				else
				{
					alert("This Remarks is already exist in list")
				}
	}
	function AddRemarksToList(SelClientId)
	{
		document.all("hdnRemarksList").value = document.all("hdnRemarksList").value + SelClientId + ',';
		RemarksCount = RemarksCount +1;
	}
	function RemoveRemarksFromList(ClientId)
	{
		document.all("hdnRemarksList").value=document.all("hdnRemarksList").value.replace(ClientId + ',','');
		RemarksCount = RemarksCount-1;
	}
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="Bill_SchemeAssign" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left" runat="server">
					<TBODY>
						<TR>
							<TD>
								<DIV class="PageTitle" id="lblPageTitle" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblTitle" runat="server" Width="357px" CssClass="pagetitle">POA Client Mapping </asp:label><INPUT id="hdnLastModifiedOn" type="hidden" size="1" name="hdnLastModifiedOn" runat="server">&nbsp;
											<INPUT id="txtTabNo" style="WIDTH: 14px; DISPLAY: none; HEIGHT: 19px" size="1" value="1"
												name="txtTabNo" runat="server"> <INPUT id="hdnSuccessCnt" style="WIDTH: 13px; HEIGHT: 22px" type="hidden" size="1" name="hdnLastModifiedOn"
												runat="server"><INPUT id="hdnFromdate" style="WIDTH: 13px; HEIGHT: 22px" type="hidden" size="1" name="hdnFromDate"
												runat="server"></STRONG></FONT></DIV>
								<div><asp:label id="lblMessage" runat="server" Width="454px" CssClass="clsErrMsg" EnableViewState="False"></asp:label></div>
								<TABLE id="pnlMain" style="BORDER-BOTTOM: dimgray 1px solid; BORDER-LEFT: dimgray 1px solid; WIDTH: 100%; BORDER-TOP: dimgray 1px solid; BORDER-RIGHT: dimgray 1px solid"
									cellSpacing="0" align="center" border="1">
									<TR id="pnlCriteria" vAlign="top" height="290" runat="server">
										<TD colSpan="5">
											<div width="100%">
												<div style="WIDTH:60%;FLOAT:left">
													<TABLE cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
														<TR>
															<TD colSpan="5"><b>Enter the details for which new POA to be assigned</b></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px"></TD>
															<TD colSpan="4"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px" height="10">Branch Code</TD>
															<TD style="WIDTH: 404px" height="10"><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" maxLength="6" size="6"
																	name="txtBranchCode" runat="server" tabIndex="1">&nbsp; <INPUT class="inputText" id="txtName" style="WIDTH: 193px; HEIGHT: 20px" readOnly maxLength="45"
																	size="26" name="txtName" runat="server" tabIndex="2">&nbsp; <INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
																	type="button" value="..." name="cmdSearchBranchCode" runat="server" tabIndex="3">&nbsp;&nbsp;&nbsp;<INPUT id="hdnShowPanel" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="hdnShowPanel"
																	name="hdnShowPanel" runat="server">&nbsp; <INPUT class="inputButton" id="cmdSchemeDetails" style="WIDTH: 90px; DISPLAY: none; HEIGHT: 20px"
																	disabled type="button" value="Show Details" name="cmdSchemeDetails" runat="server" tabIndex="4"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px; HEIGHT: 22px" height="22">Client Id Range From</TD>
															<TD style="WIDTH: 404px; HEIGHT: 22px" height="22"><INPUT class="inputtext" id="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId')"
																	style="WIDTH: 93px; HEIGHT: 20px" maxLength="8" size="10" name="txtFromClientId" runat="server" tabIndex="5">&nbsp;&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
																	tabIndex="6" name="cmdFromClient" value="Save">...</BUTTON> &nbsp;&nbsp;To&nbsp;&nbsp;
																<INPUT class="inputtext" id="txtToClientId" style="WIDTH: 93px; HEIGHT: 20px" maxLength="8"
																	size="5" name="txtToClientId" runat="server" tabIndex="7"> &nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
																	tabIndex="8" name="cmdToClient" value="Save">...</BUTTON>&nbsp;&nbsp;<INPUT id="chkUnAssigned" onclick="chkUnAssigned_onclick(this.checked)" type="checkbox"
																	name="chkUnAssigned" runat="server" tabIndex="9">Unassigned
															</TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px" height="10">From POA</TD>
															<TD style="WIDTH: 404px" height="10"><INPUT class="InputText" id="txtPOACode" style="WIDTH: 128px; HEIGHT: 20px" maxLength="6"
																	onchange="clearSourcePOADesc();" size="16" name="txtPOACode" runat="server" tabIndex="15">&nbsp;
																<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" disabled onclick="getBillSchemesSource()"
																	type="button" value="..." name="cmdSchemeSearch" tabIndex="16">&nbsp; <INPUT class="inputtext" id="txtSourcePOADesc" style="WIDTH: 209px; HEIGHT: 20px" readOnly
																	maxLength="30" size="13" name="txtSourcePOADesc" runat="server" tabIndex="17"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px">Select client types</TD>
															<TD style="WIDTH: 404px"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px">Individual</TD>
															<TD style="WIDTH: 404px"><asp:checkboxlist id="chkListSimple" runat="server" RepeatDirection="Horizontal" RepeatColumns="5"
																	tabIndex="18"></asp:checkboxlist></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px">Corporate</TD>
															<TD style="WIDTH: 404px"><asp:checkboxlist id="chkListCorp" runat="server" RepeatDirection="Horizontal" tabIndex="19"></asp:checkboxlist></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 128px">Clearing Member</TD>
															<TD style="WIDTH: 404px"><asp:checkboxlist id="chkListCm" runat="server" RepeatDirection="Horizontal" tabIndex="20"></asp:checkboxlist></TD>
														</TR>
													</TABLE>
												</div>
												<div style="WIDTH:39%;FLOAT:right">
													<table width="100%">
														<tr>
															<td colspan="3">
																<INPUT id="ChkSelectiveClient" onclick="ChkSelectiveClient_onclick(this.checked)" type="checkbox"
																	name="ChkSelectiveClient" runat="server" tabIndex="10">Selective Clients <INPUT id="hdnClientList" style="DISPLAY: none" size="10" runat="server" tabIndex="11">
																<INPUT id="hdnRemarksList" style="DISPLAY: none" size="10" runat="server" tabIndex="11"
																	NAME="hdnRemarksList">
															</td>
														</tr>
														<tr id="trSingleClient">
															<td colspan="3">
																<label style="WIDTH:138px">Single Entry </label><INPUT class="inputtext" id="txtSingleClient" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
																	name="txtSingleClient" runat="server"> <INPUT class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
																	type="button" value="..." name="cmdSearchClient"> <input class="InputButton" id="btnAdd" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdAddOnClick();"
																	type="button" value="Add" name="btnAdd">
															</td>
														</tr>
														<tr id="trBulkClient">
															<td>
																<SELECT id="lstClients" style="WIDTH: 90px; HEIGHT: 90px" multiple size="8" name="lstClients"
																	runat="server">
																</SELECT>
															</td>
															<td>
																<INPUT class="InputButton" id="btnAddInBulk" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdAddInBulk_onclick();"
																	type="button" value="<<Add in Bulk" name="btnAddInBulk"><br>
																<INPUT class="InputButton" id="btnRemove" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRemoveOnClick();"
																	type="button" value="Remove" name="btnRemove"><br>
																<INPUT class="InputButton" id="btnRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllOnClick();"
																	type="button" value="Remove All" name="btnRemoveAll">
															</td>
															<td>
																<TEXTAREA id="txtCopyClients" style="WIDTH: 90px; HEIGHT: 90px; OVERFLOW: auto" tabIndex="6"
																	name="txtCopyClients" rows="7" cols="12"></TEXTAREA>
															</td>
														</tr>
														<tr id="trSingleRemarks">
															<td colspan="3">
																Trading Code/Remarks <INPUT class="inputtext" id="txtSingleRemarks" style="WIDTH: 60px; HEIGHT: 20px" maxLength="10"
																	name="txtSingleRemarks" runat="server"> <input class="InputButton" id="btnAddRemarks" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdAddRemarksOnClick();"
																	type="button" value="Add" name="btnAddRemarks">
															</td>
														</tr>
														<tr id="trBulkRemarks">
															<td>
																<SELECT id="lstRemarks" style="WIDTH: 90px; HEIGHT: 90px" multiple size="8" name="lstRemarks"
																	runat="server">
																</SELECT>
															</td>
															<td>
																<INPUT class="InputButton" id="btnAddInBulkRemarks" style="WIDTH: 90px; HEIGHT: 20px" onclick="btnAddInBulkRemarks_onclick();"
																	type="button" value="<<Add in Bulk" name="btnAddInBulkRemarks">
																<br>
																<INPUT class="InputButton" id="btnRemoveRemarks" style="WIDTH: 60px; HEIGHT: 20px" onclick="btnRemoveRemarksOnClick();"
																	type="button" value="Remove" name="btnRemoveRemarks">
																<br>
																<INPUT class="InputButton" id="btnRemoveAllRemarks" style="WIDTH: 80px; HEIGHT: 20px" onclick="btnRemoveAllRemarksOnClick();"
																	type="button" value="Remove All" name="btnRemoveAllRemarks">
															</td>
															<td style="HEIGHT: 94px">
																<TEXTAREA id="txtCopyRemarks" style="WIDTH: 90px; HEIGHT: 90px; OVERFLOW: auto" tabIndex="6"
																	name="txtCopyRemarks" rows="7" cols="12"></TEXTAREA>
															</td>
														</tr>
													</table>
												</div>
											</div>
											<TABLE id="pnlTarget" cellPadding="0" width="100%" runat="server">
												<tr height="10">
													<td colSpan="3"></td>
												</tr>
												<tr>
													<td colSpan="3"><b>Enter POA to be assigned</b></td>
												</tr>
												<TR>
													<TD height="10"></TD>
													<TD height="10"></TD>
													<TD align="right" height="10"></TD>
												</TR>
												<TR>
													<TD>To POA
													</TD>
													<TD><INPUT class="InputText" id="txtAssignPOACode" style="WIDTH: 120px; HEIGHT: 20px" maxLength="6"
															size="14" name="txtAssignPOACode" runat="server" tabIndex="21">&nbsp; <INPUT class="InputButton" id="cmdSearchSchemeAssign" style="HEIGHT: 20px" disabled onclick="getBillSchemesTarget()"
															type="button" value="..." name="cmdSearchSchemeAssign" tabIndex="22">&nbsp; <INPUT class="inputtext" id="txtTargetPOADesc" style="WIDTH: 209px; HEIGHT: 20px" readOnly
															maxLength="30" size="29" name="txtTargetPOADesc" runat="server" tabIndex="23">
													</TD>
													<TD align="right"><INPUT class="inputButton" id="cmdAssignSchemeDetails" style="WIDTH: 90px; DISPLAY: none; HEIGHT: 20px"
															disabled type="button" value="Show Details" name="cmdAssignSchemeDetails" runat="server" tabIndex="24">
													</TD>
												</TR>
												<TR>
													<TD width="130">From Date</TD>
													<TD colSpan="3">
														<P><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
																size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="25">
															&nbsp;&nbsp; To Date &nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" maxLength="10"
																size="8" value="dd/mm/yyyy" name="txtToDate" runat="server" tabIndex="26"> <span id="spanChkACOpenDate" runat="server">
																<INPUT id="chkFromAcOpenDate" onclick="chkFromAcOpenDate_onClick(this);" type="checkbox"
																	name="chkFromAcOpenDate" runat="server" tabIndex="27">&nbsp;From A/c Open 
																Date </span>
														</P>
													</TD>
												</TR>
												<TR>
													<TD width="130">Remarks</TD>
													<TD colSpan="3"><INPUT class="inputText" id="txtRemarks" style="WIDTH: 624px; HEIGHT: 20px" maxLength="100"
															size="98" name="txtRemarks" runat="server" tabIndex="28"></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR id="pnlPreConfirm" height="290" runat="server">
										<TD vAlign="top" align="left" colSpan="5" class="ActionsPaneContent">
											<table width="100%">
												<tr id="rowNavigateErrors" style="DISPLAY: none">
													<td style="HEIGHT: 17px"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<" tabIndex="29"></asp:button><asp:button id="cmdPrev" runat="server" Width="21px" CssClass="InputButton" Text="<" tabIndex="30"></asp:button>&nbsp; 
														page &nbsp;
														<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
														<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
														<asp:button id="cmdNext1" runat="server" Width="21px" CssClass="InputButton" Text=">" tabIndex="31"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>" tabIndex="32"></asp:button>&nbsp;</td>
												</tr>
												<tr id="rowNavigateSuccess" style="DISPLAY: none">
													<TD id="hdnTabNo" style="HEIGHT: 15px"><asp:button id="cmdFirst2" runat="server" CssClass="InputButton" Text="<<" tabIndex="33"></asp:button><asp:button id="cmdPrev2" runat="server" Width="21px" CssClass="InputButton" Text="<" tabIndex="34"></asp:button>&nbsp; 
														page &nbsp;
														<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
														<asp:label id="TotalPg2" runat="server" Width="19px">1</asp:label>&nbsp;
														<asp:button id="cmdNext2" runat="server" Width="21px" CssClass="InputButton" Text=">" tabIndex="35"></asp:button><asp:button id="cmdLast2" runat="server" CssClass="InputButton" Text=">>" tabIndex="36"></asp:button>&nbsp;</TD>
												</tr>
												<tr>
													<td>
														<DIV id="DivPreConfirm" style="BACKGROUND-COLOR: gainsboro; DISPLAY: inline; COLOR: #ff0033"
															align="left" runat="server"><asp:xml id="xmlPreConfirm" runat="server" TransformSource="css/POAClientMappingErrors.xslt"></asp:xml></DIV>
													</td>
												</tr>
											</table>
										</TD>
									</TR>
									<TR bgColor="darkgray">
										<TD style="HEIGHT: 23px" align="right" colSpan="5"><INPUT class="inputButton" id="cmdBack" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdBack_onClick();"
												type="submit" value="Back" name="cmdBack" runat="server" accessKey="B"><INPUT class="inputButton" id="cmdNext" style="WIDTH: 90px; HEIGHT: 20px" onclick="return ValidateInputForm();"
												type="submit" value="Next" name="cmdNext" runat="server"> <INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdSave_onclick()"
												type="submit" value="Save" name="cmdSave" runat="server" accessKey="S">
										</TD>
									</TR>
								</TABLE>
								<DIV id="DivToggleErros" style="Z-INDEX: 100; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
									runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
											Errors</U></SPAN>
								</DIV>
								<DIV id="divErrors" style="Z-INDEX: 101; POSITION: absolute; BACKGROUND-COLOR: gainsboro; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
									runat="server"></DIV>
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
	</BODY>
</HTML>

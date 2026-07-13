<%@ Page language="c#" Codebehind="BILL_SchemeAssign.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BILL_SchemeAssign" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BILL_SchemeAssign</title>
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
	  
	function cmdAddClientsInBulk_onclick()
	{
		var sBulkClients = document.all("txtCopyClients").value;
		
		if(sBulkClients.length == 0)
		{
			alert("No Client data found.");
			return;
		}
		
		var sBUlkClientIDArray = sBulkClients.split("\r\n");
		var newoption;
		var sError = ""; 
		var sPresent;
		var sSpace;
		count=0;
		if(sBUlkClientIDArray.length >450)
		{
			alert("First 450 clients considered for scheme assignment.");
		}
		for(var i=0; i<sBUlkClientIDArray.length; i++)
		{
			if(count<451)
			{
				sPresent ="";
				sSpace="";
				
				if(sBUlkClientIDArray[i]=="")
					continue;
			 
				for(var j=0; j<document.all("divClientList").childNodes.length; j++)
				{
					if(document.all("divClientList").childNodes[j].nodeValue == sBUlkClientIDArray[i].substring(0,16))
					{
						sPresent = sBUlkClientIDArray[i].substring(0,16);
					}
				}
				
				for(var j=1; j<16; j++)
				{
					if(sBUlkClientIDArray[i].substring(0,j)== " ")
					{
						sSpace = "Y";
						sError = "Non numeric data excluded.";
					}
				}
			
				if(!isNaN(sBUlkClientIDArray[i].substring(0,16)))
				if(sSpace == "")
				{
					if(sPresent == "")
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkClientIDArray[i].substring(0,16);

						var SelClientId=newoption.text;	
						document.all("hdnClientList").value = document.all("hdnClientList").value + SelClientId + ',';
						var divHtml = document.all("divClientList").innerHTML ;
						divHtml = divHtml+ "<input type='checkbox' onclick='RemoveClientFromList("+SelClientId+",this.checked)' checked>" +SelClientId;
						document.all("divClientList").innerHTML =divHtml;
						count = count+1;
					}
				}
				
				if(isNaN(sBUlkClientIDArray[i].substring(0,16)))
				{
					sError = "Non numeric data excluded.";
				}
			}
			document.all("txtCopyClients").value="";
			document.all("txtCopyClients").focus();
		}
		if(sError != "")
		{
			alert(sError);
		}
	}
		
function cmdRemoveAllClients_onclick()	
{
	document.all("divClientList").innerHTML="";
	document.all("hdnClientList").value="";
}
function cmdSearchClient_OnClick()
{ 
	var retVal; 
	var oArg = new Object();
	//oArg.AcctType="ALL";
	retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
	if (retVal != null)
	{
		document.all("txtSelClientId").value=retVal.ClientId.substring(8,16);
		//document.all("txtClientName").value=retVal.FirstHolderName;
		//document.all("txtSecondHolderName").value=retVal.SecondHolderName;
		//document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
		//if(retVal.FaxIndemnity=="N")
		//	document.all("chkFAX").checked=false;
	//	else
		//	document.all("chkFAX").checked=true;
	}
	return;
}
function cmdShowHistory_onClick()	
{
	var sFromClientId = "";
	var sToClientId = "";
	sFromClientId = trim(document.all("txtFromClientId").value);
	sToClientId = trim(document.all("txtToClientId").value);
	
	
	if((sFromClientId== "") &&  (sToClientId == ""))
	{
		alert("Please specify ClientId range");
		return ;
	}
	else if((sFromClientId.length != 0) && (sToClientId.length == 0))
	{
		alert("Please Enter To ClientId");
		return ;
	}	
	else if((sFromClientId.length == 0) && (sToClientId.length != 0))
	{
		alert("Please Enter From ClientId");
		return;
	}
	else if(sFromClientId  > sToClientId)
	{
		alert("To ClientId should be greater than From ClientId.");
	}
		 
	var oArg = new Object();
	oArg.FromClientId = sFromClientId;
	oArg.ToClientId = sToClientId;
	var retVal; 
	retVal = window.showModalDialog("FrameBillSchemeAutho.htm",oArg); 
 
	//var sURL = "BILL_Scheme_Autho.aspx?FromClientId="+FromClientId +"&ToClientId="+ToClientId;  
	//var retVal = window.showModalDialog(sURL);
	
	
}
function cmdGroupSearch_onclick()  //PPS:08-03-2013
{
var oArg = null;
var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
if (retVal != null)
	{	
		document.getElementById("txtGroup").value   = retVal.GroupName;
		//document.getElementById("hdnGroupId").value =  retVal.GroupId ;	
		document.getElementById("txtGroupID").value =  retVal.GroupId ;	
		
	}		
}
function cmdSearchClientFrom_OnClick()
{ 
	var retVal; 
	var oArg = new Object();
	//oArg.AcctType="ALL";
	retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
	if (retVal != null)
	{
		document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
		//document.all("txtClientName").value=retVal.FirstHolderName;
		//document.all("txtSecondHolderName").value=retVal.SecondHolderName;
		//document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
		//if(retVal.FaxIndemnity=="N")
		//	document.all("chkFAX").checked=false;
	//	else
		//	document.all("chkFAX").checked=true;
	}
	return;
}
function cmdSearchClientTo_OnClick()
{ 
	var retVal; 
	var oArg = new Object();
	//oArg.AcctType="ALL";
	retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
	if (retVal != null)
	{
		document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
		//document.all("txtClientName").value=retVal.FirstHolderName;
		//document.all("txtSecondHolderName").value=retVal.SecondHolderName;
		//document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
		//if(retVal.FaxIndemnity=="N")
		//	document.all("chkFAX").checked=false;
	//	else
		//	document.all("chkFAX").checked=true;
	}
	return;
}			   
function cmdSearchBranchCode_Onclick()
{
	var retVal; 
	retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm"); 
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
	document.all("txtSchemeCode").value="";
	document.all("txtSourceSchemeDesc").value="";
	document.all("txtSchemeCode").readOnly=true;
	document.all("cmdSchemeSearch").disabled="disabled";
	}
	else
	{
	document.all("txtSchemeCode").readOnly=false;
	document.all("cmdSchemeSearch").disabled=false;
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

var FromScheme = trim(document.all("txtSchemeCode").value);
var ToScheme =trim(document.all("txtAssignSchemeCode").value);

var FromClientId = trim(document.all("txtFromClientId").value);
var ToClientId = trim(document.all("txtToClientId").value);

if((FromClientId.length != 0) && (ToClientId.length == 0))
	sErrors = sErrors + "<LI> Missing to clientId";

if((FromClientId.length == 0) && (ToClientId.length != 0))
	sErrors = sErrors + "<LI> Missing from clientId";

var BillSchemeCode = trim(document.all("txtSchemeCode").value);
if(BillSchemeCode.length == 0) 
{
}	
else
{
	var scm = (BillSchemeCode * 1);
	if(BillSchemeCode/BillSchemeCode == 1)
		sErrors = sErrors + "<LI> Invalid Entry, From Bill scheme code cannot be numeric";
	else
	{
		if(scm == 0)
		{
			sErrors = sErrors + "<LI> Invalid Entry, From Bill scheme code cannot be numeric";
		}				
	}	
}

BillSchemeCode = trim(document.all("txtAssignSchemeCode").value);
if(BillSchemeCode.length == 0) 
	sErrors = sErrors + "<LI> Invalid Entry, Missing To Bill Scheme Code";
else
{
	var scm = (BillSchemeCode * 1);
	if(BillSchemeCode/BillSchemeCode == 1)
		sErrors = sErrors + "<LI> Invalid Entry, To Bill scheme code cannot be numeric";
	else
	{
		if(scm == 0)
		{
			sErrors = sErrors + "<LI> Invalid Entry, To Bill scheme code cannot be numeric";
		}				
	}	
}
	
var ApplyDate = document.all("txtFromDate").value;
if(!ValidateDate(ApplyDate))
	sErrors = sErrors + "<LI> Invalid from date";

if(document.all("ChkSelectiveClient").checked)
{
	if(document.all("hdnClientList").value.trim().length < 8)
		sErrors = sErrors + "<LI> Select/Enter ClientIds";

}		
 
var chkflag = document.all("chkUnAssigned").checked ;
/*
if((FromScheme == "")&&(chkflag == false))
{
	sErrors = sErrors + "<LI> either select unassigned client option or from scheme code";
}*/

if((FromScheme != "") && (FromScheme == ToScheme))
{
	sErrors = sErrors + "<LI> From and To scheme code can not be same";
}   


if((document.all("chkFromAcOpenDate").checked == false) && (document.all("txtFromDate").value=="dd/mm/yyyy"))
{
	sErrors = sErrors + "<LI> Please Enter From Date";
}
if(document.all("txtAssignSchemeCode").value.length == 0)
    sErrors = sErrors + "<LI> Enter Target scheme";
//Date validation
var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
var fromDate = document.all("txtFromDate").value ;
	if (fromDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(fromDate)!=1 )		
		{
		alert("Incorrect Entry from date ");
		return (false);
		}
		if(!compareDates(fromDate,businessdate))
		{
			sErrors = sErrors + "<LI> From Date is greater than Business Date.";
		}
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

	function ChkSelectiveClient_onclick(chkFlag)
	{
		if(chkFlag == true)
		{
		document.all("txtSelClientId").disabled=false;
		document.all("cmdAddClientList").disabled=false;
		document.all("cmdSearchClientId").disabled=false;
		}
		else
		{
		document.all("txtSelClientId").value="";
		document.all("txtSelClientId").disabled=true;
		document.all("cmdAddClientList").disabled=true;
		document.all("cmdSearchClientId").disabled=true;
		}
	}
	function AddClientToList()
	{
		var SelClientId =  document.all("txtSelDpId").value +''+ document.all("txtSelClientId").value;
		if (SelClientId.length != 16)
		{
		alert("Enter Valid Client Id");
		try{
		document.all("txtSelClientId").focus();
		}
		catch(e){}
		return;
		}
		
		document.all("hdnClientList").value = document.all("hdnClientList").value + SelClientId + ',';
		var divHtml = document.all("divClientList").innerHTML ;
		divHtml = divHtml+ "<input type='checkbox' onclick='RemoveClientFromList("+SelClientId+",this.checked)' checked>" +SelClientId;
		document.all("divClientList").innerHTML =divHtml;
		document.all("txtSelClientId").value="";
		document.all("txtSelClientId").focus();
	}
	function RemoveClientFromList(ClientId,chkFlag)
	{
		var SelectionList = document.all("hdnClientList").value;
			if(chkFlag == true)
				SelectionList = SelectionList + ClientId + ',';
			else
				SelectionList = SelectionList.replace(ClientId + ',','');
			document.all("hdnClientList").value = SelectionList; 
	}
	


function getBillSchemesSource()
{
	var retVal; 
	
	retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
	document.all("txtSchemeCode").value=retVal.SchemeCode;
	document.all("txtSourceSchemeDesc").value=retVal.SchemeDesc;
}
function getBillSchemesTarget()
{
	var retVal; 
	
	retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	 
		  
	document.all("txtAssignSchemeCode").value=retVal.SchemeCode;
	document.all("txtTargetSchemeDesc").value=retVal.SchemeDesc;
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
			else if (e.name == "txtAssignSchemeCode" || e.name == "txtSchemeCode" || e.name == "txtBranchCode" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}     
			else if (e.name == "txtFromClientId" ||
					 e.name == "txtToClientId"   ||
					 e.name == "txtSelClientId"  ||
					 e.name == "txtCopyClients")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}	

	function chkFromAcOpenDate_onClick(chkctrl)
	{
		if(chkctrl.checked == true) 
		{
		 	if(trim(document.all("txtSchemeCode").value) !="" )
			{
				/*if(confirm("For the current selection source scheme code is not allowed \npress OK to remove source scheme code"))
				{
					document.all("txtSchemeCode").value="";
					document.all("txtSourceSchemeDesc").value="";
				}
				else
				{
				chkctrl.checked = false;
				}*/
			}
			document.all("txtFromDate").value = "dd/mm/yyyy";
		}
		
		document.all("txtFromDate").readOnly = (chkctrl.checked) ;
	}

function body_onload()
{
  if (document.all["hdnShowPanel"].value == "PreConfirm")
  {
	document.all["pnlCriteria"].style.display="none"; 
	document.all["cmdSave"].value = "Confirm" ;
	document.all["cmdNext"].style.display = "none";
	document.all["cmdBack"].style.display = "inline";
	document.all["cmdSave"].style.display = "inline";
  }
  if (document.all["hdnShowPanel"].value == "Confirm")
  {
	document.all["pnlCriteria"].style.display="none"; 
	document.all["pnlTarget"].style.display="none";
	document.all["cmdSave"].value = "Confirm" ;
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
	document.all["cmdNext"].style.display = "inline";
	document.all["cmdBack"].style.display = "none";
	document.all("pnlPreConfirm").style.display="none";
  }	
	chkUnAssigned_onclick(document.all("chkUnAssigned").checked);
	chkFromAcOpenDate_onClick(document.all("chkFromAcOpenDate"));  
		chkFromAcOpenDate_onClick(document.all("chkFromAcOpenDate"));

	if(document.all("ChkSelectiveClient").checked)
	{
		ClientList = document.all("hdnClientList").value;
		var selClientIds = ClientList.split(",");
		for(var i=0;i<selClientIds.length -1 ;i++)
		{ 
			var SelClientId = selClientIds[i];
			var divHtml = document.all("divClientList").innerHTML ;
			divHtml = divHtml+ "<input type='checkbox' onclick='RemoveClientFromList("+SelClientId+",this.checked)' checked>" +SelClientId;
			document.all("divClientList").innerHTML =divHtml;
		}	

		if(document.all("divClientList").innerHTML == "")
			document.all("ChkSelectiveClient").checked = false;
		ChkSelectiveClient_onclick(document.all("ChkSelectiveClient").checked)  ;
	}
	
}
function cmdBack_onClick()
{
	document.all("hdnShowPanel").value = "Criteria";
	document.all("ChkSelectiveClient").checked=true;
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

function BSDACheckChange(chk)
{
	if(chk.checked)
	{
		if(chk.id == "chkOnlyBSDAClients")
			document.all("chkExcludeBSDAClients").checked = false;
		else if(chk.id == "chkExcludeBSDAClients")
			document.all("chkOnlyBSDAClients").checked = false;
	}
}
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 33px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 10px">
			<form id="Bill_SchemeAssign" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TBODY>
						<TR>
							<TD>
								<DIV class="PageTitle" id="lblPageTitle" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblTitle" runat="server" Width="357px" CssClass="pagetitle">Scheme Assignment </asp:label><INPUT id="hdnLastModifiedOn" type="hidden" size="1" name="hdnLastModifiedOn" runat="server">&nbsp;
											<INPUT id="txtTabNo" style="DISPLAY: none; WIDTH: 14px; HEIGHT: 19px" type="text" size="1"
												value="1" name="txtTabNo" runat="server"> <INPUT id="hdnSuccessCnt" style="WIDTH: 13px; HEIGHT: 22px" type="hidden" size="1" name="hdnLastModifiedOn"
												runat="server"></STRONG></FONT></DIV>
								<div><asp:label id="lblMessage" runat="server" Width="454px" CssClass="clsErrMsg" EnableViewState="False"></asp:label></div>
								<TABLE id="pnlMain" style="BORDER-RIGHT: dimgray 1px solid; BORDER-TOP: dimgray 1px solid; BORDER-LEFT: dimgray 1px solid; WIDTH: 100%; BORDER-BOTTOM: dimgray 1px solid"
									cellSpacing="0" align="center" border="1">
									<TR id="pnlCriteria" vAlign="top" height="290" runat="server">
										<TD colSpan="5">
											<table>
												<tr>
													<td valign="top">
														<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
															<TR>
																<TD colSpan="5"><b>Enter the details for which new scheme to be assigned <INPUT id="hdnClientList" style="DISPLAY: none" type="text" size="1" name="hdnClientList"
																			runat="server"></b></TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px"></TD>
																<TD colSpan="4"></TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px" height="10">Branch
																</TD>
																<TD height="10"><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" type="text" maxLength="6"
																		size="6" name="txtBranchCode" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
																		type="button" value="..." name="cmdSearchBranchCode" runat="server"> <INPUT class="inputText" id="txtName" style="WIDTH: 193px; HEIGHT: 20px" readOnly type="text"
																		maxLength="45" size="26" name="txtName" runat="server"></TD>
																<TD vAlign="baseline" align="right" colSpan="3" height="10">
																</TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px" height="10">Client Id
																</TD>
																<TD style="WIDTH: 510px" height="10"><INPUT class="InputText" id="txtDpId1" style="WIDTH: 61px; HEIGHT: 20px" readOnly type="text"
																		maxLength="8" size="4" name="Text8" runat="server"> <INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 61px; HEIGHT: 20px" type="text"
																		maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="10" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientIdFrom" style="WIDTH: 20px; HEIGHT: 20px"
																		accessKey="S" onclick="cmdSearchClientFrom_OnClick();" tabIndex="2" type="button" runat="server" value="Save">...</BUTTON>To
																	<INPUT class="InputText" id="txtDpId2" style="WIDTH: 61px; HEIGHT: 20px" readOnly type="text"
																		maxLength="8" size="4" name="Text8" runat="server"> <INPUT class="inputtext" id="txtToClientId" onblur="addZerosToLeft(this)" style="WIDTH: 61px; HEIGHT: 20px"
																		type="text" maxLength="8" size="5" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientIdTo" style="WIDTH: 20px; HEIGHT: 20px" accessKey="S"
																		onclick="cmdSearchClientTo_OnClick();" tabIndex="2" type="button" runat="server" value="Save">...</BUTTON>
																	<INPUT id="chkUnAssigned" onclick="chkUnAssigned_onclick(this.checked)" type="checkbox"
																		name="chkUnAssigned" runat="server">Unassigned Clients <INPUT class="inputButton" id="cmdShowHistory" style="WIDTH: 48px; HEIGHT: 18px" onclick="cmdShowHistory_onClick();"
																		type="button" value="History" name="cmdShowHistory"></TD>
																<TD vAlign="baseline" align="right" colSpan="3">&nbsp;</TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px">From Scheme</TD>
																<TD><INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 93px; HEIGHT: 20px" type="text"
																		maxLength="2" size="10" name="txtSchemeCode" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemesSource()"
																		type="button" value="..." name="cmdSchemeSearch">&nbsp; <INPUT class="inputtext" id="txtSourceSchemeDesc" style="WIDTH: 209px; HEIGHT: 20px" readOnly
																		type="text" maxLength="30" size="13" name="txtSourceSchemeDesc" runat="server"></TD>
																<TD vAlign="baseline" align="right" colSpan="3" rowSpan="9">
																</TD>
															</TR>
															<TR>
																<TD colSpan="2">Select Client Types</TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px">Individual</TD>
																<TD><asp:checkboxlist id="chkListSimple" runat="server" Width="480px" RepeatDirection="Horizontal" RepeatColumns="5"></asp:checkboxlist></TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px">CM</TD>
																<TD><asp:checkboxlist id="chkListCm" runat="server" Width="464px" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
															</TR>
															<TR>
																<TD style="HEIGHT: 20px">Corporate</TD>
																<TD><asp:checkboxlist id="chkListCorp" runat="server" Width="443px" RepeatDirection="Horizontal" RepeatLayout="Flow"
																		Height="40px"></asp:checkboxlist></TD>
															</TR>
															<TR>
																<TD>Misc.</TD>
																<TD><INPUT id="chkStaffAcct" type="checkbox" name="chkStaffAcct" runat="server">&nbsp;Staff 
																	Accounts <INPUT id="chkOnlyBSDAClients" tabIndex="27" type="checkbox" name="chkOnlyBSDAClients"
																		onchange="BSDACheckChange(this)" onclick="BSDACheckChange(this)" runat="server">&nbsp;Only 
																	BSDA Clients <INPUT id="chkExcludeBSDAClients" tabIndex="27" type="checkbox" name="chkExcludeBSDAClients"
																		onchange="BSDACheckChange(this)" onclick="BSDACheckChange(this)" runat="server">&nbsp;Exclude 
																	BSDA Clients
																</TD>
															</TR>
															<tr>
																<TD>Special Account</TD>
																<TD><asp:checkboxlist id="ChkSpecialAcct" runat="server" RepeatDirection="Horizontal" RepeatColumns="4"
																		Height="24px">
																		<asp:ListItem Value="1">Blind</asp:ListItem>
																		<asp:ListItem Value="2">Handicapped</asp:ListItem>
																		<asp:ListItem Value="4">Illiterate</asp:ListItem>
																		<asp:ListItem Value="64">Senior Citizen</asp:ListItem>
																	</asp:checkboxlist></TD>
															</tr>
															<TR>
																<TD style="WIDTH: 128px">Grouped Clients</TD>
																<TD style="WIDTH: 447px"><INPUT class="InputText" id="txtGroupID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="15"
																		type="text" maxLength="9" size="5" name="txtGroupID" runat="server">&nbsp;
																	<asp:textbox id="txtGroup" tabIndex="16" runat="server" CssClass="InputText" Width="272px" Enabled="False"
																		MaxLength="50" Height="20px"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdGroupSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdGroupSearch_onclick();"
																		tabIndex="17" type="button" value="..." name="cmdGroupSearch" runat="server"></TD>
															</TR>
															<TR>
																<TD style="WIDTH: 85px"></TD>
																<TD></TD>
															</TR>
														</TABLE>
													</td>
													<td rowspan="2">
														<TABLE id="Table2">
															<tr>
																<td>
																	<INPUT id="ChkSelectiveClient" onclick="ChkSelectiveClient_onclick(this.checked)" type="checkbox"
																		name="ChkSelectiveClient" runat="server">Selective Clients&nbsp; 
																	&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
																</td>
															</tr>
															<tr>
																<td>
																	<INPUT class="InputText" id="txtSelDpId" style="WIDTH: 58px; HEIGHT: 20px" readOnly type="text"
																		maxLength="8" size="4" name="txtSelDpId" runat="server">&nbsp;<INPUT class="inputtext" id="txtSelClientId" onblur="addZerosToLeft(this)" style="WIDTH: 58px; HEIGHT: 20px"
																		disabled type="text" maxLength="8" size="3" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" accessKey="S"
																		onclick="cmdSearchClient_OnClick();" tabIndex="2" type="button" runat="server" value="Save">...</BUTTON>
																	<INPUT class="InputButton" id="cmdAddClientList" style="HEIGHT: 20px" accessKey="a" onclick="AddClientToList()"
																		type="button" value="Add" name="cmdAddClientList">
																</td>
															</tr>
															<TR>
																<TD><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 176px; HEIGHT: 166px" name="txtCopyClients"
																		rows="10" cols="19"></TEXTAREA></TD>
															</TR>
															<TR>
																<TD><INPUT class="InputButton" id="cmdAddClientsInBulk" style="WIDTH: 176px; HEIGHT: 20px"
																		onclick="cmdAddClientsInBulk_onclick();" type="button" value="<< Add Client in Bulk >>"
																		name="cmdAddClientsInBulk"></TD>
															</TR>
															<TR>
																<TD><INPUT class="InputButton" id="cmdRemoveAll" style="WIDTH: 176px; HEIGHT: 20px" onclick="cmdRemoveAllClients_onclick();"
																		type="button" value="<< Remove All >>" name="cmdRemoveAll"></TD>
															</TR>
															<TR>
																<TD>
																	<DIV id="divClientList" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 175px; BORDER-BOTTOM: 1px solid; HEIGHT: 150px"
																		align="left"></DIV>
																</TD>
															</TR>
														</TABLE>
													</td>
												</tr>
												<tr>
													<td>
														<TABLE id="pnlTarget" cellPadding="0" width="100%" runat="server">
															<tr height="10">
																<td colSpan="3"></td>
															</tr>
															<tr>
																<td colSpan="3"><b>Enter Scheme to be assigned <INPUT class="inputButton" id="cmdSchemeDetails" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
																			disabled type="button" value="Show Details" name="cmdSchemeDetails" runat="server">
																		<INPUT id="hdnShowPanel" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="hdnShowPanel"
																			name="hdnShowPanel" runat="server"></b></td>
															</tr>
															<TR>
																<TD style="WIDTH: 91px" height="10"></TD>
																<TD height="10"></TD>
																<TD align="right" height="10"></TD>
															</TR>
															<TR>
																<TD style="WIDTH: 91px">To Bill Scheme</TD>
																<TD><INPUT class="InputText" id="txtAssignSchemeCode" style="WIDTH: 93px; HEIGHT: 20px" type="text"
																		maxLength="2" size="10" name="txtAssignSchemeCode" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchSchemeAssign" style="HEIGHT: 20px" onclick="getBillSchemesTarget()"
																		type="button" value="..." name="cmdSearchSchemeAssign">&nbsp; <INPUT class="inputtext" id="txtTargetSchemeDesc" style="WIDTH: 209px; HEIGHT: 20px" readOnly
																		type="text" maxLength="30" size="29" name="txtTargetSchemeDesc" runat="server">
																</TD>
																<TD align="right"><INPUT class="inputButton" id="cmdAssignSchemeDetails" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
																		disabled type="button" value="Show Details" name="cmdAssignSchemeDetails" runat="server">
																</TD>
															</TR>
															<TR>
																<TD style="WIDTH: 91px" width="91">From Date</TD>
																<TD colSpan="3">
																	<P><INPUT class="InputText" id="txtFromDate" style="WIDTH: 93px; HEIGHT: 20px" type="text"
																			maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">
																		<INPUT id="chkFromAcOpenDate" onclick="chkFromAcOpenDate_onClick(this);" type="checkbox"
																			name="chkFromAcOpenDate" runat="server">&nbsp;From A/c Open Date or Date 
																		from which scheme mentioned in "From Scheme" is applicable.</P>
																</TD>
															</TR>
														</TABLE>
													</td>
												</tr>
											</table>
										</TD>
									</TR>
									<TR>
										<TD colSpan="5"></TD>
									</TR>
									<TR id="pnlPreConfirm" height="290" runat="server">
										<TD vAlign="top" align="left" colSpan="5">
											<table width="100%">
												<tr id="rowNavigateErrors" style="DISPLAY: none">
													<td><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<"></asp:button><asp:button id="cmdPrev" runat="server" Width="21px" CssClass="InputButton" Text="<"></asp:button>&nbsp; 
														page &nbsp;
														<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
														<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
														<asp:button id="cmdNext1" runat="server" Width="21px" CssClass="InputButton" Text=">"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>"></asp:button>&nbsp;</td>
												</tr>
												<tr id="rowNavigateSuccess" style="DISPLAY: none">
													<TD id="hdnTabNo"><asp:button id="cmdFirst2" runat="server" CssClass="InputButton" Text="<<"></asp:button><asp:button id="cmdPrev2" runat="server" Width="21px" CssClass="InputButton" Text="<"></asp:button>&nbsp; 
														page &nbsp;
														<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
														<asp:label id="TotalPg2" runat="server" Width="19px">1</asp:label>&nbsp;
														<asp:button id="cmdNext2" runat="server" Width="21px" CssClass="InputButton" Text=">"></asp:button><asp:button id="cmdLast2" runat="server" CssClass="InputButton" Text=">>"></asp:button>&nbsp;</TD>
												</tr>
												<tr>
													<td>
														<DIV id="DivPreConfirm" style="DISPLAY: inline; COLOR: #ff0033; BACKGROUND-COLOR: gainsboro"
															align="left" runat="server"><asp:xml id="xmlPreConfirm" runat="server" TransformSource="css/BillSchemeAssignErrors.xslt"></asp:xml></DIV>
													</td>
												</tr>
											</table>
										</TD>
									</TR>
									<TR bgColor="darkgray">
										<TD style="HEIGHT: 23px" align="right" colSpan="5"><INPUT class="inputButton" id="cmdBack" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdBack_onClick();"
												type="submit" value="Back" name="cmdBack" runat="server"><INPUT class="inputButton" id="cmdNext" style="WIDTH: 90px; HEIGHT: 20px" onclick="return ValidateInputForm();"
												type="submit" value="Next" name="cmdNext" runat="server"> <INPUT class="inputButton" id="cmdSave" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdSave_onclick()"
												type="submit" value="Save" name="cmdSave" runat="server">
										</TD>
									</TR>
									<TR>
										<TD align="left" colSpan="5"></TD>
									</TR>
								</TABLE>
			</form>
			<DIV></DIV>
			<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 100; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
				runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
						Errors</U></SPAN>
			</DIV>
			<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 101; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></DIV>
			<DIV></DIV>
			</TD></TR></TBODY></TABLE></DIV>
	</BODY>
</HTML>

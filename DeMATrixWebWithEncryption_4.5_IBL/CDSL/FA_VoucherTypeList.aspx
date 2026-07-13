<%@ Page language="c#" Codebehind="FA_VoucherTypeList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FA_VoucherTypeList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>VoucherTypeListMaster</title>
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
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		

function ClearAll()
{
			
		document.all("cmbVoucherType").SelectedIndex=-1;
		document.all("cmbDebitType").SelectedIndex=-1;
		document.all("cmbCreditType").SelectedIndex=-1;
		document.all("lblMessage").innerHTML="";
		document.all("txtAccOrGrpCodeDb").value="";
		document.all("txtAccOrGrpDescDb").value="";
		document.all("txtAccOrGrpCodeCr").value="";
		document.all("txtAccOrGrpDescCr").value="";
		document.all("cmdModify").style.display="none";

}

function cmdSearchAccOrGrpDb_Onclick()
{
	var retVal; 
	var type=document.getElementById("cmbDebitType").value;
	if(type == "GROUP")
	{
	retVal = window.showModalDialog("../CDSL/FrameAccountGroupHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
		document.all("txtAccOrGrpCodeDb").value=retVal.GroupCode; 
		document.all("txtAccOrGrpDescDb").value=retVal.GroupDesc; 
		var sQuery="";
		//sQuery = "FA_VoucherTypeList.aspx?OP_ID=VIEW&ACCOUNTORGROUP_CODE=" ;//+ retVal.AccOrGroupCode;
		//window.location = sQuery;		
	} 
	}
	else
	{
	retVal = window.showModalDialog("../CDSL/FA_FrameAccountHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
		document.all("txtAccOrGrpCodeDb").value=retVal.AccountCode; 
		document.all("txtAccOrGrpDescDb").value=retVal.AccountDesc; 
		//var sQuery="";
		//sQuery = "FA_VoucherTypeList.aspx?OP_ID=VIEW&ACCOUNTORGROUP_CODE=";// + retVal.AccOrGroupCode;
		//window.location = sQuery;		
	} 
	}
	return;
}
function cmdSearchAccOrGrpCr_Onclick()
{
	var retVal; 
	var type=document.getElementById("cmbCreditType").value;
	if(type == "GROUP")
	{
	retVal = window.showModalDialog("../CDSL/FrameAccountGroupHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
		document.all("txtAccOrGrpCodeCr").value=retVal.GroupCode; 
		document.all("txtAccOrGrpDescCr").value=retVal.GroupDesc; 
		var sQuery="";
		//sQuery = "FA_VoucherTypeList.aspx?OP_ID=VIEW&ACCOUNTORGROUP_CODE=" ; //+ retVal.AccOrGroupCode;
		//window.location = sQuery;		
	} 
	}
	else
	{
	retVal = window.showModalDialog("../CDSL/FA_FrameAccountHelpList.htm"); 
	if (retVal 	!= null) 
	{ 
	//alert("k");
	//alert(retVal.AccountCode);
		document.all("txtAccOrGrpCodeCr").value=retVal.AccountCode; 
		document.all("txtAccOrGrpDescCr").value=retVal.AccountDesc; 
		//var sQuery="";
		//sQuery = "FA_VoucherTypeList.aspx?OP_ID=VIEW&ACCOUNTORGROUP_CODE=" ; // + retVal.AccOrGroupCode;
		//window.location = sQuery;		
	} 
	}
	return;
}
function cmdCancel_onclick()
	{	
		document.all("cmdNew").style.display = "inline";
		document.all("cmdDelete").style.display = "inline";
		
		document.all("cmdSave").style.display = "none";		
		
		document.all("cmdCancel").style.display="none";		
		document.all("cmdModify").style.display="inline";	
		document.all("cmdUpdate").style.display="none";	
		
		document.all("cmbVoucherType").disabled   = true ;
		document.all("cmbDebitType").disabled   = true ;
		document.all("txtAccOrGrpCodeDb").readOnly   = true;		
		document.all("txtAccOrGrpDescDb").disabled = true ;			
		document.all("cmbCreditType").disabled   = true ;		
	    document.all("txtAccOrGrpCodeCr").readOnly = true;		
		document.all("txtAccOrGrpDescCr").disabled = true;	
	}
	
function cmdClear_onClick()
	{
		document.all("cmbVoucherTypeForSearch").selectedIndex = 0;
		
		
	}		
	
function cmdNew_onClick()
{	
		ClearAll();
		//document.all("cmdNew").style.display="none";
		document.all("cmdCancel").style.display="inline";	
		document.all("cmdSave").style.display ="inline";
		document.all("cmdModify").style.display ="none";
		document.all("cmdDelete").style.display ="none";
		//document.all("cmdSave").value="Save";
		document.all("cmdNew").style.display="none";
		document.all("cmdUpdate").style.display="none";
		document.all("cmbVoucherType").disabled   = false ;
		document.all("cmbDebitType").disabled   = false ;
		document.all("txtAccOrGrpCodeDb").disabled   = false ;		
		document.all("txtAccOrGrpDescDb").disabled = false ;			
		document.all("cmbCreditType").disabled   = false ;		
		document.all("txtAccOrGrpCodeCr").disabled = false;		
		document.all("txtAccOrGrpDescCr").disabled = false;	
		document.all("cmdAccOrGrpCodeDb").disabled = false;		
		document.all("cmdAccOrGrpCodeCr").disabled = false;	
		document.all("txtAccOrGrpCodeCr").readOnly = false;		
		document.all("txtAccOrGrpCodeDb").readOnly   = false ;		
}	
function cmdModify_onclick()
	{
		document.all("cmdNew").style.display = "none";
		document.all("cmdDelete").style.display = "none";
		document.all("cmdSave").style.display = "none";		
		document.all("cmdUpdate").style.display="inline";		
		document.all("cmdCancel").style.display="inline";			
		document.all("cmdModify").style.display="none";	
		document.all("cmbDebitType").disabled   = false ;
		document.all("txtAccOrGrpCodeDb").disabled   = false ;		
		document.all("txtAccOrGrpDescDb").disabled = false ;			
		document.all("cmbCreditType").disabled   = false ;		
		document.all("txtAccOrGrpCodeCr").disabled = false;		
		document.all("txtAccOrGrpDescCr").disabled = false;	
		document.all("cmdAccOrGrpCodeDb").disabled = false;		
		document.all("cmdAccOrGrpCodeCr").disabled = false;	
		
		
		document.all("hdnDebitCode").value = document.all("cmbDebitType").value;
		document.all("hdnAccOrGrpCodeDb").value  = document.all("txtAccOrGrpCodeDb").value;
		document.all("hdnCreditCode").value = document.all("cmbCreditType").value;
		document.all("hdnAccOrGrpCodeCr").value  = document.all("txtAccOrGrpCodeCr").value;
		
		
	}
	

function ValidateInputForm()
{

var sErrors="";

if(document.all("txtAccOrGrpCodeDb").value.length==0)
	sErrors = sErrors + "Enter Debit Code\n";
	
if(document.all("txtAccOrGrpCodeCr").value.length==0)
	sErrors = sErrors + "Enter Credit Code\n";
	
if(document.all("cmbCreditType").value.length==0)
	sErrors = sErrors  + "Select Credit Type\n";
if(document.all("cmbDebitType").value.length==0)
	sErrors = sErrors + "Select Debit Type\n";
if(document.all("cmbVoucherType").value.length==0)
	sErrors = sErrors + "Select Voucher Type\n";
if(document.getElementById("cmbDebitType").value == document.getElementById("cmbCreditType").value)
{
if((document.getElementById("txtAccOrGrpCodeCr").value == document.getElementById("txtAccOrGrpCodeDb").value ) && document.getElementById("txtAccOrGrpCodeCr").value.length != 0)
{
sErrors = sErrors + "Enter Different Code Or Type for Debit and Credit\n";
}
}
if(sErrors.length!=0)
	{
	alert(sErrors);
	return false;
	}
	else
	{
	return true;
	}

}
function body_onload()
{
	
	InitializeMenuArea();	
	 
}

function cmdUpdate_onClick()
{
document.all("cmdUpdate").style.display = "none";	
document.all("cmdNew").style.display="none";
document.all("cmdSave").style.display="inline";

}
function cmdDelete_onClick()
{
	
	document.all("txtAccOrGrpCodeDb").disabled   = false ;		
	document.all("txtAccOrGrpCodeCr").disabled = false ;		
     if(window.confirm("Do you want to Delete record"))
       return true;
      else
       return false; 
}

function cmbDebitType_Onchange()
{
    /*
document.all("txtAccOrGrpCodeDb").value="";
document.all("txtAccOrGrpDescDb").value="";
	*/
}
function cmbCreditType_Onchange()
{
	/*
	document.all("txtAccOrGrpCodeCr").value="";
	document.all("txtAccOrGrpDescCr").value="";
	*/
}


		</script>
	</HEAD>
	<BODY onload="body_onload();">
		<DIV style="LEFT: 35px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
			<form id="VoucherTypeListMaster" method="post" runat="server">
				<table>
					<TR>
						<TD vAlign="top"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="192px">Voucher Type Master</asp:label></TD>
					</TR>
					<tr>
						<td colSpan="2"><asp:label id="lblMessage" runat="server" Width="770px" ForeColor="RED"></asp:label></td>
						</TD></tr>
				</table>
				<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					width="100%">
					<tr>
						<td vAlign="top" width="50%">
							<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<tr>
									<td>Voucher Type</td>
									<td><SELECT id="cmbVoucherType" style="WIDTH: 152px" disabled name="cmbVoucherType" runat="server"></SELECT><INPUT class="inputText" id="txtVoucherType" style="DISPLAY: none; WIDTH: 153px; HEIGHT: 18px"
											disabled readOnly type="text" maxLength="50" size="20" name="txtVoucherType" runat="server"><INPUT id="hdnVoucherTypeCode" style="WIDTH: 20px; HEIGHT: 18px" type="hidden" size="1"
											name="hdnVoucherTypeCode" runat="server"></td>
								</tr>
								<tr>
									<td><STRONG>Debit</STRONG></td>
									<td></td>
								</tr>
								<tr>
									<td style="HEIGHT: 15px">Debit Type</td>
									<td style="HEIGHT: 15px"><SELECT id="cmbDebitType" style="WIDTH: 152px" disabled onchange="cmbDebitType_Onchange();"
											name="cmbDebitType" runat="server"><OPTION selected>LEDGER</OPTION>
											<OPTION>GROUP</OPTION>
										</SELECT><INPUT id="hdnDebitCode" style="WIDTH: 20px; HEIGHT: 18px" type="hidden" size="1" name="OldDebitType"
											runat="server"></td>
								</tr>
								<tr>
									<td>Account/Group</td>
									<td><INPUT class="inputText" id="txtAccOrGrpCodeDb" style="WIDTH: 70px; HEIGHT: 20px" readOnly
											type="text" maxLength="45" size="6" name="txtAccOrGrpCodeDb" runat="server">&nbsp;<INPUT class="inputText" id="txtAccOrGrpDescDb" style="WIDTH: 181px; HEIGHT: 20px" disabled
											readOnly type="text" maxLength="45" size="24" name="txtAccOrGrpDescDb" runat="server">
										<INPUT class="inputbutton" id="cmdAccOrGrpCodeDb" style="WIDTH: 20px; HEIGHT: 20px" disabled
											onclick="cmdSearchAccOrGrpDb_Onclick();" type="button" value="..." name="cmdAccOrGrpCodeDb"><input id="hdnAccOrGrpCodeDb" style="WIDTH: 20px; HEIGHT: 18px" type="hidden" runat="server"
											name="hdnAccOrGrpCodeDb"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 14px"><STRONG>Credit</STRONG></td>
									<td style="HEIGHT: 14px"></td>
								</tr>
								<tr>
									<td>Credit Type</td>
									<td><SELECT id="cmbCreditType" style="WIDTH: 152px" disabled onchange="cmbCreditType_Onchange();"
											name="cmbCreditType" runat="server"><OPTION selected>LEDGER</OPTION>
											<OPTION>GROUP</OPTION>
										</SELECT><INPUT id="hdnCreditCode" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="OldCreditType"
											runat="server"></td>
								</tr>
								<tr>
									<td>Account/Group</td>
									<td><INPUT class="inputText" id="txtAccOrGrpCodeCr" style="WIDTH: 73px; HEIGHT: 20px" readOnly
											type="text" maxLength="45" size="6" name="txtAccOrGrpCodeCr" runat="server">&nbsp;<INPUT class="inputText" id="txtAccOrGrpDescCr" style="WIDTH: 185px; HEIGHT: 20px" disabled
											readOnly type="text" maxLength="45" size="25" name="txtAccOrGrpDescCr" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdAccOrGrpCodeCr" style="WIDTH: 20px; HEIGHT: 20px" disabled
											onclick="cmdSearchAccOrGrpCr_Onclick();" type="button" value="..." name="cmdAccOrGrpCodeCr"><input id="hdnAccOrGrpCodeCr" style="WIDTH: 20px; HEIGHT: 18px" type="hidden" runat="server"
											name="hdnAccOrGrpCodeCr"></td>
								</tr>
								<tr>
									<td align="right" colSpan="2"><INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="U" onclick="return ValidateInputForm();" tabIndex="4" type="submit" value="Update" name="cmdUpdate"
											runat="server">&nbsp;<INPUT class="inputButton" id="cmdModify" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="M" onclick="cmdModify_onclick()" type="button" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="cmdNew_onClick();" tabIndex="5" type="button" value="New" name="cmdNew">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="D" onclick="return cmdDelete_onClick();" tabIndex="4" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return ValidateInputForm();" tabIndex="6" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancel" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="X" onclick="cmdCancel_onclick()" type="button" value="Cancel" name="Button3" runat="server"></td>
								</tr>
							</table>
						</td>
						<td vAlign="top" width="50%">
							<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<tr>
									<td style="WIDTH: 59px">Voucher Type Code</td>
									<td><SELECT id="cmbVoucherTypeForSearch" style="WIDTH: 152px" name="cmbVoucherType" runat="server"></SELECT></td>
								</tr>
								<TR>
									<TD align="right" colSpan="2"><asp:button id="cmdSearch" runat="server" CssClass="inputButton" Width="80px" Height="20px"
											Text="Search"></asp:button>&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<"
											Visible="False"></asp:button>Page
										<asp:label id="currentpg" runat="server">1</asp:label>of
										<asp:label id="TotalPg" runat="server">1</asp:label>&nbsp;
										<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">"
											Visible="False"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"
											Visible="False"></asp:button><asp:label id="lblTotalRecords" runat="server" Width="120px"></asp:label>&nbsp;
										<INPUT id="hdnLastPage" type="hidden" size="2" name="currentpg" runat="server">
									</TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:xml id="XmlVoucherTypeListLookup" runat="server" TransformSource="css/FA_VoucherTypeList.xslt"></asp:xml></TD>
								</TR>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</BODY>
</HTML>

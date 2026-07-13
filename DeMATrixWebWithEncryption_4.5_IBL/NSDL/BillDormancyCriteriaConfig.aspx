<%@ Page language="c#" Codebehind="BillDormancyCriteriaConfig.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BillDormancyCriteriaConfig" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BillDormancyCriteriaConfig</title>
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
		
	
function cmdUpdate_OnClick()
{

	var sErrors="";

	if(document.getElementById('chbDpAccActivity').checked == false && 
	document.getElementById('chbBankAccActivity').checked == false)
	{
		sErrors = sErrors  + "Please Select a Criteria\n";
	}
	if(document.getElementById('chbDpAccActivity').checked == true)
	{
		if(document.all("txtNoDpTraMonth").value.length==0)
			sErrors = sErrors  + "Enter No DP Transition Last\n";
		if(document.all("txtHoldingEvalution").value.length==0)
			sErrors = sErrors  + "Enter Holding Evalution\n";
		if(document.all("txtAccumulatedBillAmount").value.length==0)
			sErrors = sErrors  + "Enter Accumulated Bill Amount \n";
	}
	if(document.getElementById('chbBankAccActivity').checked == true)
	{
		if(document.all("txtNoTraMonth").value.length==0)
			sErrors = sErrors  + "Enter No Bank Transition Last\n";
		if(document.all("txtBankAccountBalance").value.length==0)
			sErrors = sErrors  + "Enter Banck Account Balance\n";
	}
	if (document.all("optCri_all").checked == false && document.all("optCri_fy").checked == false && document.all("optCri_prev").checked == false)
	{
		sErrors = sErrors  + "Please Select a Dormant Bill Activation Criteria \n";
	}

	if(document.all("optCri_prev").checked == true)
	{
		if(document.all("txtactiveperiod").value.length==0)
			sErrors = sErrors  + "Enter No of Months For Bill Dormant Criteria \n";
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
	addhandlers(document.all);
	ChbDpAccChecked();
	chbBankAccChecked();
	optCri_prevChecked();
}
function addhandlers(f)
{		
	for(var i = 0; i < f.length; i++)
	{	
    var e = f[i];             
    // check for input control 
    
    if(e.tagName.toUpperCase() != "INPUT")
    {
	continue;
    }        
	else if (e.name == "txtHoldingEvalution" || e.name == "txtAccumulatedBillAmount" || e.name == "txtBankAccountBalance" )
	{        
		e.onkeypress = new Function ("eventHandler('AMOUNT')") ;	
	}
	// numbers         
	else (	e.name == "txtNoDpTraMonth" ||							
				e.name == "txtNoTraMonth" 
				)
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   	
  		        
 }
}

function ChbDpAccChecked()
{
	if(document.getElementById('chbDpAccActivity').checked == true)
	{
		document.getElementById('txtNoDpTraMonth').disabled = false;
		document.getElementById('txtHoldingEvalution').disabled = false;
		document.getElementById('txtAccumulatedBillAmount').disabled = false;
	}
	else
	{
		document.getElementById('txtNoDpTraMonth').disabled = true;
		document.getElementById('txtHoldingEvalution').disabled = true;
		document.getElementById('txtAccumulatedBillAmount').disabled = true;
	}
}

function chbBankAccChecked()
{
	if(document.getElementById('chbBankAccActivity').checked == true)
	{
		document.getElementById('txtNoTraMonth').disabled = false;
		document.getElementById('txtBankAccountBalance').disabled = false;
	}
	else
	{
		document.getElementById('txtNoTraMonth').disabled = true;
		document.getElementById('txtBankAccountBalance').disabled = true;
	}
}
function optCri_prevChecked()
{
	if(document.all("optCri_prev").checked == true)
	{ 
		document.getElementById('txtactiveperiod').disabled = false;
	}
	else
	{
		document.getElementById('txtactiveperiod').disabled = true;
	}
}


		</script>
	</HEAD>
	<BODY onload="body_onload();">
		<DIV style="LEFT: 35px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
			<form id="BillDormancyCriteriaConfig" method="post" runat="server">
				<table>
					<TR>
						<TD vAlign="top"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="192px">Bill Dormancy Criteria</asp:label></TD>
					</TR>
					<tr>
						<td colSpan="2"><asp:label id="lblMessage" runat="server" Width="770px" ForeColor="RED"></asp:label></td>
						</TD></tr>
				</table>
				<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					width="100%">
					<tr>
						<td vAlign="top">DP Account Activity Criteria
						</td>
						<TD><input id="chbDpAccActivity" tabindex="1" onclick="ChbDpAccChecked()" type="checkbox" runat="server">
						</TD>
						<td>Bank Account Activity Criteria
						</td>
						<TD><input id="chbBankAccActivity" tabindex="2" onclick="chbBankAccChecked()" type="checkbox"
								runat="server">
						</TD>
					</tr>
					<tr>
						<td>No DP Transaction in last
						</td>
						<TD><asp:textbox id="txtNoDpTraMonth" tabindex="1" MaxLength="4" Enabled="False" Runat="server"></asp:textbox>Months
						</TD>
						<TD>No Transaction in last
						</TD>
						<TD><asp:textbox id="txtNoTraMonth" tabindex="2" MaxLength="4" Enabled="False" Runat="server"></asp:textbox>Months
						</TD>
					</tr>
					<tr>
						<td>Holding Valuation Below Rs.
						</td>
						<TD><asp:textbox id="txtHoldingEvalution" tabindex="1" maxLength="10" Enabled="False" Runat="server"></asp:textbox></TD>
						<td>Bank Account Balance Rs.
						</td>
						<TD><asp:textbox id="txtBankAccountBalance" tabindex="2" maxLength="10" Enabled="False" Runat="server"></asp:textbox></TD>
					</tr>
					<tr>
						<td>Accumulated Bill Amount
						</td>
						<TD><asp:textbox id="txtAccumulatedBillAmount" tabindex="1" maxLength="8" Enabled="False" Runat="server"></asp:textbox></TD>
						<td></td>
					</tr>
					<tr>
						<td>No Transaction in Trading in Last
						</td>
						<TD><asp:textbox id="txtNoTraTrAcc" tabindex="1" maxLength="8" Runat="server"></asp:textbox>Months</TD>
						<td></td>
					</tr>
					<tr>
						<td>Trading Account Balance Rs.
						</td>
						<TD><asp:textbox id="txtTradAccBal" tabindex="1" maxLength="10" Runat="server"></asp:textbox>
						</TD>
						<td></td>
					</tr>
					<tr>
						<td valign="top">Dormant Bill Activation Criteria
						</td>
						<TD colspan="2">
							<INPUT id="optCri_all" tabIndex="6" type="radio" value="ALL_BILLS" name="optDormatCri" onclick="optCri_prevChecked()" runat="server">Activate 
							all earlier dormant bills
							<br>
							<INPUT id="optCri_fy" tabIndex="7" type="radio" value="CURRENT_FY_BILLS" name="optDormatCri" onclick="optCri_prevChecked()" runat="server">Activate 
							Dormant Bills from current financial year
							<br>
							<INPUT id="optCri_prev" tabIndex="8" type="radio" value="PREV_BILLS" name="optDormatCri" onclick="optCri_prevChecked()" runat="server">
							Active Dormant bills from Previous <input type="text" id="txtactiveperiod" runat="server" NAME="txtactiveperiod" maxlength="8">
							Months
							<br>
						</TD>
					<tr>
					<tr>
						<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 120px; HEIGHT: 20px" accessKey="U"
								onclick="return cmdUpdate_OnClick();" type="submit" value="Update Criteria" name="cmdUpdate" runat="server" disabled>&nbsp;&nbsp;&nbsp;
							<INPUT class="inputButton" id="cmdCancel" style="WIDTH: 120px; HEIGHT: 20px" accessKey="X"
								name="cmdCancel" type="button" value="Cancel Criteria" runat="server" disabled>
						</TD>
					</tr>
					<tr>
						<td colSpan="4">&nbsp;
						</td>
					</tr>
					<tr>
						<td colSpan="4">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD colSpan="5"><asp:xml id="XmlDormancyCriteria" runat="server" TransformSource="css/DormacyCriteria.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</BODY>
</HTML>

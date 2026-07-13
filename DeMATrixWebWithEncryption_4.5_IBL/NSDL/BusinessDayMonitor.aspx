<%@ Page language="c#" Codebehind="BusinessDayMonitor.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BusinessDayMonitor" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BusinessDayMonitor</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
		function RefreshHeaderBusinessDate()
		{
		//window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText
			var hdrWin = window.parent.frames("Header");
			//alert(hdrWin.document.all("lblNSDLBusinessDate").innerText);
			var txtCurrent = document.all("txtCurrent");
			hdrWin.document.all("lblNSDLBusinessDate").innerText = txtCurrent.value; 
			
			if(document.all("hdnIsopeningBalanceAvailable").value == "FALSE")
			{
				document.all("lblOpenBalMsg").innerText = "Please Wait, System is creating Opening balance for the month......" 
				alert("Opening Balances for the month are not created.\nSystem will create opening balance for the month,\nClick Ok to proceed");
				UpdateOpeningBalance();
			}  
			
		}
		
		function UpdateOpeningBalance()
		{
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	;
			var sURL = "../NSDL/BusinessDayMonitor.aspx?MODE=UPDATEOPENINGBALANCE";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			
			var szReply = objHTTP.ResponseText;		
			
			if (objHTTP.status != 200)
			{
				szReply = "";
				alert("Session Expired.Please Login again.");
				return false;
			}
		
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			var oMsg = objXmlDom.getElementsByTagName("RES");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return false;
			}
			var sMsg = oMsg.item(0).childNodes.item(0).text;
			document.all("lblOpenBalMsg").innerText =  "";
			alert(sMsg);
		}
		
		function cmdBODProcessNow_onclick()
		{
			var bConfirm;
			var txtCurrent = document.all("txtCurrent");
			var BusinessDate = txtCurrent.value;
			var sMessage = "Are you sure, you want to process BEGIN of DAY for:" + BusinessDate + "\n";
			sMessage += "Note: Task can not be undone. Click Cancel to cancel the task.";
			bConfirm = confirm(sMessage);
			if(bConfirm) document.all("cmdBODProcessNow").style.display = "none";			
			return bConfirm;
		}
		
		function cmdEODProcessNow_onclick()
		{
			var sBODTime   = "";
			var iMinutesDiff = "";
			
			var d = new Date();	
			sBODTime = document.all("hdnBODProcessedDateTime").value;
			iMinutesDiff = 	parseInt(document.all("hdnDateDiff").value);
									
			var bConfirm;
			var txtCurrent = document.all("txtCurrent");
			var BusinessDate = txtCurrent.value;
						
			var sMessage = "Are you sure, you want to process END of DAY for:" + BusinessDate + "\n";
				sMessage += "Note: Task can not be undone. Click Cancel to cancel the task.";
			
			var dtSystemDate= d.getDate().toString() + "/" + (d.getMonth() + 1).toString() + "/" + d.getFullYear().toString();
			//alert(iMinutesDiff);									
			if(getDateDiff(dtSystemDate,sBODTime.substring(0,10)) == 0)
			{		
				if(iMinutesDiff != -1)
				{			
					if( iMinutesDiff < 120)
					{					
						alert("Can not perform END of DAY process.\nTime span between BEGIN of DAY and END of DAY process should not be less than 120 minutes.");
						bConfirm = false;
					}
					else
					{
						
						bConfirm = confirm(sMessage);
					}
				}														
			}
			else
			{		
				bConfirm = confirm(sMessage);
			}
			
			if(bConfirm) document.all("cmdEODProcessNow").style.display = "none";
			return bConfirm
		}
		
function ValidateInputs()
{
var Errors ="";
 
var FromDate = document.all("txtFromDate").value; 
var ToDate = document.all("txtToDate").value;
	
	if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing Search Filter To Date";

	if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	Errors = Errors + "\n Missing Search Filter From Date ";
	
	if(!ValidateDate(FromDate))
		Errors = Errors + "\n Invalid Serach Filter From Date";
			
	if(!ValidateDate(ToDate))
		Errors = Errors + "\n Invalid Serach Filter To Date";			
	
	if(Errors != "")
	{
		alert(Errors);
		return false;
	}
	else
	{
	return true;
	}
}

		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();RefreshHeaderBusinessDate();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 97%; VISIBILITY: visible; TOP: 5px; LEFT: 35px">
			<form id="BusinessDayMonitor" method="post" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" Width="358px" CssClass="pageTitle">Business Day Monitor</asp:label></td>
					</tr>
					<tr>
						<td><asp:label id="lblMessage" runat="server" Width="563px" CssClass="clsMsg" ForeColor="#C00000"></asp:label></td>
					</tr>
					<TR>
						<TD align="center">
							<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid">
								<TR>
									<TD>Current</TD>
									<TD><INPUT class="inputText" id="txtCurrent" style="HEIGHT: 20px" readOnly size="12" name="txtCurrent"
											runat="server"></TD>
									<TD><INPUT id="hdnIsopeningBalanceAvailable" style="WIDTH: 72px; HEIGHT: 19px" type="hidden"
											size="6" runat="server"><INPUT id="hdnBODProcessedDateTime" style="WIDTH: 84px; HEIGHT: 19px" type="hidden" size="8"
											name="hdnBODProcessedDateTime" runat="server"><INPUT id="hdnDateDiff" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="-1"
											name="hdnBODProcessedDateTime" runat="server"></TD>
								</TR>
								<TR>
									<TD>BOD Processed ?</TD>
									<TD style="WIDTH: 122px"><asp:label id="lblBODProcessed" runat="server" Width="99px"></asp:label></TD>
									<TD><INPUT class="inputButton" id="cmdBODProcessNow" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdBODProcessNow_onclick();"
											type="submit" value="Process Now" name="cmdBODProcess" runat="server"> <INPUT class="inputButton" id="cmdBODRollback" style="WIDTH: 120px; HEIGHT: 20px" onclick="return confirm('Are you sure to rollback last BOD?')"
											type="submit" value="Rollback Last BOD" name="cmdBODRollback" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>EOD Processed ?</TD>
									<TD><asp:label id="lblEODProcessed" runat="server" Width="103px"></asp:label></TD>
									<TD><INPUT class="inputButton" id="cmdEODProcessNow" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdEODProcessNow_onclick();"
											type="submit" value="Process Now" name="cmdEODProcess" runat="server"> <INPUT class="inputButton" id="cmdEODRollback" style="WIDTH: 120px; HEIGHT: 20px" onclick="return confirm('Are you sure to rollback last EOD?')"
											type="submit" value="Rollback Last EOD" name="cmdEODRollback" runat="server">
										<INPUT class="inputButton" id="cmdEODSkip" style="WIDTH: 90px; DISPLAY: none; HEIGHT: 20px"
											type="submit" value="Skip" name="cmdBODProcess" runat="server">
									</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="3"><asp:xml id="XmlProcedureResponse" runat="server" TransformSource="css/BusinessDayMonitor.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD><INPUT class="InputButton" id="cmdContinue" style="WIDTH: 90px; HEIGHT: 20px" type="button"
											value="Continue" name="cmdContinue" runat="server"></TD>
									<TD colSpan="2"><asp:label id="lblMsg" runat="server" Width="314px" EnableViewState="False"></asp:label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 170px">
										<INPUT class="InputButton" id="btnSetDate" style=" WIDTH: 120px; display: none; HEIGHT: 20px"
											type="submit" value="Correct Biz Date" runat="server" NAME="btnSetDate"></TD>
									<TD colSpan="2">
										<asp:Label id="lblInvalidDate" runat="server" Width="314px" EnableViewState="False" style="display:none"></asp:Label></TD>
								</TR>
								<TR>
									<TD colSpan="3"><asp:label id="lblOpenBalMsg" runat="server" Width="416px" ForeColor="Red"></asp:label></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</table>
				<table style="DISPLAY: none" width="100%">
					<tr>
						<td vAlign="top" width="40%"></td>
						<td></td>
					</tr>
					<tr>
						<td>3</td>
						<td>4</td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="BusinessDayMonitor.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BusinessDayMonitor" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BusinessDayMonitor</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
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
			hdrWin.document.all("lblCDSLBusinessDate").innerText = txtCurrent.value; 
			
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
			var sURL = "../CDSL/BusinessDayMonitor.aspx?MODE=UPDATEOPENINGBALANCE";  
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
			return bConfirm;
		}
		function cmdSkipProcessNow_onclick()
		{
			var bConfirm;
			var txtCurrent = document.all("txtCurrent");
			var BusinessDate = txtCurrent.value;
			var sMessage = "Are you sure, you want to process END of DAY for:" + BusinessDate + "\n";
			sMessage += "Note: Task can not be undone. Click Cancel to cancel the task.";
			bConfirm = confirm(sMessage);
			if(bConfirm) document.all("cmdSkipProcessNow").style.display = "none";
			return bConfirm;
		}
		function cmdContinue_onclick()
		{
			var bConfirm;
			var txtCurrent = document.all("txtCurrent");
			var BusinessDate = txtCurrent.value;
			var sMessage = "Do you want to continue ignoring the errors?";
			bConfirm = confirm(sMessage);
			if(bConfirm) document.all("cmdContinue").style.display = "none";
			return bConfirm;
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();RefreshHeaderBusinessDate();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 97%; VISIBILITY: visible; TOP: 5px; LEFT: 35px">
			<asp:label id="lblTitle" CssClass="pageTitle" runat="server" Height="8px" Font-Size="X-Small"
				Font-Bold="True">Business Day Monitor</asp:label><br>
			<asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px" CssClass="clsMsg"></asp:label>
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="BusinessDayMonitor" method="post" runat="server">
							<Table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								align="left" width="80%">
								<TR>
									<TD style="WIDTH: 170px">Current</TD>
									<TD><INPUT class="inputText" id="txtCurrent" name="txtCurrent" runat="server" style="HEIGHT: 20px"
											readOnly size="12"></TD>
									<TD><INPUT id="hdnIsopeningBalanceAvailable" style="WIDTH: 72px; HEIGHT: 19px" type="hidden"
											size="6" name="hdnIsopeningBalanceAvailable" runat="server"><INPUT id="hdnDateDiff" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="-1"
											name="hdnBODProcessedDateTime" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 170px">BOD Processed ?</TD>
									<TD>
										<asp:Label id="lblBODProcessed" runat="server" Width="127px"></asp:Label></TD>
									<TD><INPUT class="inputButton" type="submit" name="cmdBODProcess" runat="server" value="Process Now"
											id="cmdBODProcessNow" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdBODProcessNow_onclick();">
										<INPUT class="inputButton" id="cmdBODRollback" type="submit" value="Rollback Last BOD"
											name="cmdBODRollback" runat="server" style="WIDTH: 120px; HEIGHT: 20px" onclick="return confirm('Are you sure to rollback last BOD?')"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 170px">EOD Processed ?</TD>
									<TD>
										<asp:Label id="lblEODProcessed" runat="server" Width="130px"></asp:Label></TD>
									<TD><INPUT class="inputButton" type="submit" name="cmdEODProcess" runat="server" ID="cmdEODProcessNow"
											value="Process Now" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdEODProcessNow_onclick();">
										<INPUT class="inputButton" id="cmdEODRollback" type="submit" value="Rollback Last EOD"
											name="cmdEODRollback" runat="server" style="WIDTH: 120px; HEIGHT: 20px" onclick="return confirm('Are you sure to rollback last EOD?')">
										<!--<INPUT class="inputButton" id="cmdEODSkip" type="submit" value="Skip" name="cmdBODProcess" runat="server" style="WIDTH: 90px; HEIGHT: 20px">-->
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 170px"></TD>
									<TD></TD>
									<TD><INPUT id="hdnBODProcessedDateTime" style="WIDTH: 84px; HEIGHT: 19px" type="hidden" size="8"
											name="hdnBODProcessedDateTime" runat="server"></TD>
								</TR>
								<TR>
									<TD colSpan="3">
										<asp:Xml id="XmlProcedureResponse" runat="server" TransformSource="css/BusinessDayMonitor.xslt"></asp:Xml></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 170px">
										<INPUT class="InputButton" id="cmdContinue" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
											value="Continue" runat="server" NAME="cmdContinue" onclick=" return cmdContinue_onclick();"></TD>
									<TD colSpan="2">
										<asp:Label id="lblMsg" runat="server" Width="314px" EnableViewState="False"></asp:Label></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 170px">
										<INPUT class="InputButton" id="btnSetDate" style=" WIDTH: 120px; HEIGHT: 20px; display:none;"
											type="submit" value="Correct Biz Date" runat="server" NAME="btnSetDate"></TD>
									<TD colSpan="2">
										<asp:Label id="lblInvalidDate" runat="server" Width="314px" EnableViewState="False" style="display:none;"></asp:Label></TD>
								</TR>
								<TR>
									<TD colSpan="3">
										<asp:Label id="lblOpenBalMsg" Width="416px" runat="server" EnableViewState="False" ForeColor="Red"></asp:Label></TD>
								</TR>
							</Table>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
	</body>
</HTML>

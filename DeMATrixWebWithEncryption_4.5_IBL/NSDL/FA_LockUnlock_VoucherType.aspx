<%@ Page language="c#" Codebehind="FA_LockUnlock_VoucherType.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FA_LockUnlock_VoucherType" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Voucher Type Locking</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<script>
		function addhandlers(f)
		{
      for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtStartDate"
					|| e.name == "txtEndDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			} 
			return true ;
		}
	
		function ClearDetails()
		{
			document.getElementById("lblMessage").innerText="";
			document.all("cmdSave").style.display="inline";
			document.all("cmdCancel").style.display="inline";
			document.all("cmdNew").style.display="none";
			document.all("cmdLock").style.display="none";
			document.all("cmdUnLock").style.display="none";
			document.all("txtStartDate").value="dd/mm/yyyy";
			document.all("txtEndDate").value="dd/mm/yyyy";
		}
	function cmdCancel_onclick()
	{	
		document.all("cmdNew").style.display = "inline";
		document.all("cmdNew").style.display="none";
		document.getElementById("lblMessage").innerText="";
		document.all("cmdLock").style.display="none";
		document.all("cmdUnLock").style.display="none";
		document.all("txtStartDate").value="dd/mm/yyyy";
		document.all("txtEndDate").value="dd/mm/yyyy";
		
		
	}

		function ValidateEntry()
		{
			var sErrors="";
			var retVal = false;
			var sStartDate = document.all("txtStartDate").value;
			var sEndDate = document.all("txtEndDate").value;

			if(sStartDate.length==0)
				sErrors = sErrors + "Missing Start Date";
			if(sEndDate.length==0)
				sErrors = sErrors + "Missing End Date";
			
			retVal = isDate(sStartDate,"dd/MM/yyyy") && isDate(sEndDate,"dd/MM/yyyy");
			if(!retVal) 
				sErrors = sErrors + "Enter valid date range in dd/mm/yyyy format";
			else
			{
				var retValCompare = compareDates(sStartDate, sEndDate);
				if(!retValCompare)
					sErrors = sErrors + "From Date is greater than To Date";
			}			
			
			if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
			else
				return true;
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 90.71%; POSITION: absolute; TOP: 10px">
			<form id="VoucherLocking" method="post" runat="server">
				<TABLE>
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Lock / Unlock Voucher Type</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="608px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE>
					<tr>
						<td valign="top">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 360px; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 98px"></TD>
									<TD style="WIDTH: 157px" colSpan="3"></TD>
								</TR>
								<TR>
									<TD>Voucher Type</TD>
									<TD colSpan="3"><SELECT id="lstVoucherType" style="WIDTH: 211px; HEIGHT: 20px" name="lstVoucherType" runat="server"></SELECT></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD colSpan="3"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD colSpan="4" style="COLOR: blue"><STRONG>Locking Period</STRONG></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Start Date</TD>
									<TD><INPUT class="InputText" id="txtStartDate" style="WIDTH: 84px; HEIGHT: 20px" type="text"
											maxLength="10" onchange="ExecutionDate_onchange()" size="8" value="dd/mm/yyyy" name="txtStartDate"
											runat="server" Width="70px"></TD>
									<TD>End Date</TD>
									<TD>
										<input type="text" id="txtEndDate" class="InputText" style="WIDTH: 83px; HEIGHT: 20px"
											maxLength="10" onchange="ExecutionDate_onchange()" size="8" value="dd/mm/yyyy" name="txtEndDate"
											runat="server" Width="70">
									</TD>
									<TD></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="ClearDetails();" type="button" value="New" name="cmdNew">&nbsp;<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return ValidateEntry();" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancel" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="X" onclick="cmdCancel_onclick()" type="button" value="Cancel" name="Button3" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdLock" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="l" type="submit" value="Lock Voucher Type" name="cmdLock" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUnLock" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="i" type="submit" value="Invoke Lock" name="cmdUnLock" runat="server">
									</TD>
								</TR>
							</TABLE>
						</td>
						<td valign="top">
							<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD colSpan="4">
										<asp:xml id="XmlVoucherTypeLockDetails" runat="server" TransformSource="css/FA_VoucherTypeLockDetails.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="FA_FinancialYearMngt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FA_FinancialYearMngt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Financial Year Management</title>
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
			document.all("cmdNew").style.display="none";
			document.all("cmdClose").style.display="none";
			document.all("cmdLock").style.display="none";
			document.all("cmdUnLock").style.display="none";
		
			var lblDate = document.getElementById("lblCurrEndDate").innerText;
			var TmpDate = new Date((lblDate.substr(3,2))+"/"+(lblDate.substr(0,2))+"/"+(lblDate.substr(6,4)));
			
			TmpDate.setDate(TmpDate.getDate()+1);
			document.all("txtStartDate").value=(padZero(TmpDate.getDate()) + "/" + padZero(TmpDate.getMonth() + 1) + "/" + TmpDate.getFullYear());
			
			var TmpDate1 = new Date((lblDate.substr(3,2))+"/"+(lblDate.substr(0,2))+"/"+(lblDate.substr(6,4)));
			TmpDate1.setFullYear(TmpDate1.getFullYear()+1);
			document.all("txtEndDate").value=(padZero(TmpDate1.getDate()) + "/" + padZero(TmpDate1.getMonth() + 1) + "/" + TmpDate1.getFullYear());
			
			document.all("txtStatus").value="Current Financial Year";
			
			document.all("txtStartDate").readOnly=true;
			document.all("txtEndDate").readOnly=false;
			document.all("txtStatus").readOnly=true;
		
		}

		function padZero(v)
		{
			var str1 = String(v);
			if(str1.length<2)
				str1 = '0'+str1;
			return str1;
		}
		
		function ValidateEntry()
		{
			var sErrors="";
			var retVal = false;
			var sStartDate = document.all("txtStartDate").value;
			var sEndDate = document.all("txtEndDate").value;

			if(sEndDate.length==0)
				sErrors = sErrors + "Missing End Date";
			
			retVal = isDate(sStartDate,"dd/MM/yyyy") && isDate(sEndDate,"dd/MM/yyyy");
			if(!retVal) 
				sErrors = sErrors + "Enter valid date range";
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
		<DIV style="Z-INDEX: 1; LEFT: 56px; VISIBILITY: visible; WIDTH: 83.71%; POSITION: absolute; TOP: 5px; HEIGHT: 464px">
			<form id="Fin_Year" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 830px; HEIGHT: 376px" cellSpacing="0" cellPadding="0"
					width="830" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">Financial Year Management</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="608px" ForeColor="Red"></asp:label>
							<asp:Label id="lblCurrEndDate" runat="server" Width="80px" style="DISPLAY: none"></asp:Label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 426px" vAlign="top" width="426">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 368px; BORDER-BOTTOM: 1px solid; HEIGHT: 134px"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 71px; HEIGHT: 19px"></TD>
									<TD style="WIDTH: 157px; HEIGHT: 19px" colSpan="3"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserId"
											runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 71px; HEIGHT: 33px">Start Date</TD>
									<TD style="WIDTH: 134px; HEIGHT: 33px"><INPUT class="InputText" id="txtStartDate" style="WIDTH: 75px; HEIGHT: 20px" readOnly type="text"
											maxLength="10" size="8" name="txtStartDate" runat="server" value="dd/mm/yyyy">&nbsp;</TD>
									<TD style="WIDTH: 83px; HEIGHT: 33px">End Date</TD>
									<TD style="HEIGHT: 33px"><INPUT class="InputText" id="txtEndDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
											maxLength="10" size="8" name="txtEndDate" runat="server" value="dd/mm/yyyy"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 71px; HEIGHT: 40px">Status</TD>
									<TD style="HEIGHT: 40px" colSpan="3"><INPUT class="InputText" id="txtStatus" style="WIDTH: 168px; HEIGHT: 20px" readOnly type="text"
											size="22" name="txtStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<INPUT class="inputbutton" id="cmdNew" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="n" onclick="ClearDetails();" type="button" value="New" name="cmdClear" runat="server">
										<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="u" onclick="return ValidateEntry();" type="submit" value="Update" name="cmdUpdate"
											runat="server"> <INPUT class="inputbutton" id="cmdClose" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="c" type="submit" value="Close Books" name="cmdClose" runat="server">
										<INPUT class="inputbutton" id="cmdLock" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="l" type="submit" value="Lock Year" name="cmdLock" runat="server">
										<INPUT class="inputbutton" id="cmdUnLock" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="i" type="submit" value="Lock Invoke" name="cmdUnLock" runat="server"><INPUT class="inputbutton" id="cmdSave" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="s" onclick="return ValidateEntry();" type="submit" value="Save" name="cmdSave" runat="server">
									</TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 52px"
								cellSpacing="1" cellPadding="1" width="100%" border="1">
								<TR>
									<TD colSpan="4">
										<asp:xml id="XmlFinYearDetails" runat="server" TransformSource="css/FA_FinYearDetails.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		&nbsp;
	</body>
</HTML>

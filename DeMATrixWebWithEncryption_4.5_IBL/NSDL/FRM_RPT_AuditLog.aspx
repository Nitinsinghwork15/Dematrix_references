<%@ Page language="c#" Codebehind="FRM_RPT_AuditLog.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_AuditLog" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_AuditLog</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtDateBefore").value = "dd/mm/yyyy";
			document.all("txtDateAfter").value = "dd/mm/yyyy";
			document.all("chkInsert").checked=true;
			document.all("chkUpdate").checked=true;
			document.all("chkDelete").checked=true;		
			document.all("lblMessage").value="";	
		}
		function addhandlers(f)
		{  
			for(var i = 0; i < f.length; i++)
			{
			
				var e = f[i];        
				if (e.name == "txtDateAfter"
						|| e.name == "txtDateBefore"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}  
			}
			return true;
		}
			function submitMe()
			{
				var retVal = false;
				var sDateAfter = document.all("txtDateAfter").value;
				var sDateBefore = document.all("txtDateBefore").value;
				var sYear;
				
				retVal = isDate(sDateAfter,"dd/MM/yyyy") 
						&& isDate(sDateBefore,"dd/MM/yyyy") ;
						
			
				if(!retVal) 
				{
					alert("Enter valid date")
				}
				if(retVal) 
				{
					sYear = sDateAfter;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");						
					}				
				}				
				return(retVal);				
			}
			
				function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 	
		}

		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all)">
		<form id="FRM_RPT_AuditLog" method="post" runat="server">
			<tr>
				<td><asp:label id="lblTitle" runat="server" Font-Size="X-Small" CssClass="pagetitle" Width="149px">Audit Log Report</asp:label></td>
			</tr>
			<TR>
				<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="436px"></asp:label></td>
			</TR>
			<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; LEFT: 43px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; POSITION: absolute; TOP: 55px"
				cellSpacing="0" cellPadding="1" width="560" border="0">
				<TR>
					<TD width="10%">&nbsp;Event Occured After</TD>
					<TD width="10%" borderColor="red"><INPUT class="inputtext" id="txtDateAfter" style="WIDTH: 87px; HEIGHT: 20px" type="text"
							maxLength="10" size="9" value="dd/mm/yyyy" name="txtDateAfter" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
					<TD width="10%">Occured Before</TD>
					<TD width="10%"><INPUT class="inputtext" id="txtDateBefore" style="WIDTH: 86px; HEIGHT: 20px" type="text"
							maxLength="10" size="9" value="dd/mm/yyyy" name="txtDateBefore" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
				</TR>
				<TR>
					<TD width="10%">&nbsp;Events</TD>
					<TD width="10%" colSpan="2"><INPUT id="chkInsert" type="checkbox" CHECKED value="I" name="chkInsert" runat="server">&nbsp;Insert&nbsp;
						<INPUT id="chkDelete" type="checkbox" CHECKED value="D" name="chkDelete" runat="server">&nbsp;Delete&nbsp;
						<INPUT id="chkUpdate" type="checkbox" CHECKED value="U" name="chkUpdate" runat="server">&nbsp;Update</TD>
					<td></td>
				</TR>
				<TR>
					<TD width="10%"></TD>
					<TD width="10%" colSpan="2"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="3"><INPUT id="chkText" type="checkbox" value="D" name="chkText" runat="server" CHECKED>
						&nbsp;Text&nbsp;Report&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Text="View Report"
							Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							type="button" onclick="configOnclick()" value="Configure" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear">
					</TD>
					<TD style="WIDTH: 10%"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="Y" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="120" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">
					</TD>
				</TR>
			</TABLE>
			<SPAN></SPAN>
		</form>
	</body>
</HTML>

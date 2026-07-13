<%@ Page language="c#" Codebehind="FRM_RPT_BILL_ClientScheme.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_BILL_ClientScheme" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_NSDLBillSummary</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtSchemeCode").value="";
			document.all("txtToClientId").value="";
			document.all("txtBranch").value="";
			
		}
		
		function configOnclick()
		{
			var oArg = new Object();		 				
				/*oArg.colPerLine = 80; 
				oArg.linesPerPage = 70 ;				
				oArg.printedStationary = 'N' ;
				oArg.topMargin  = 2;
				oArg.leftMargin = 2;		
				*/				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 2;
				oArg.leftMarginMin = 2;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../../CORE/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					return ;
				}
		}

		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId") 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		function cmdSchemeSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameBillSchemeHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtSchemeCode").value =retVal.SchemeCode;
			}
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function OpenPrintWin()
			{
			window.open("PrintFile.aspx");	
			}
			function submitMe()
			{
			 
				var retVal = false;
				var sFromClient = document.all("txtFromClientId").value;
				var sToClient = document.all("txtToClientId").value;
				var sClientLen = sFromClient.length + sToClient.length;
					 
				retVal = (( (sClientLen==0) || (sClientLen==16) ) );			
				if(!retVal) 
				{
					alert("Enter valid client range");
				}
				else
				{
				if (sFromClient > sToClient)
				 {
					alert("Invalid Range");
					retVal = false;
				 }
				}
				return(retVal);
				
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="FRM_RPT_BILL_ClientScheme" method="post" target="RptFrame" runat="server">
			<TABLE id="Table2" cellSpacing="0" cellPadding="1" width="60%" border="0">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="213px">Client Scheme Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" width="70%" border="0">
				<TR>
					<TD>Branch</TD>
					<TD><asp:textbox id="txtBranch" runat="server" CssClass="inputtext" Width="67px" MaxLength="6" Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." id="cmdSearchBranch"></TD>
					<TD>Scheme</TD>
					<TD><INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 67px; HEIGHT: 20px" type="text"
							maxLength="2" size="5" name="txtSchemeCode" runat="server"> <INPUT class="InputButton" id="cmdSchemeSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSchemeSearch_onclick();"
							type="button" value="..." name="cmdSchemeSearch"></TD>
				</TR>
				<TR>
					<TD width="20%">Client From</TD>
					<TD><INPUT class="InputText" id="txtFromClientDPID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtFromClientDPID"
							runat="server" Height="20px"> <INPUT class="inputtext" id="txtFromClientId" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
							style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8" name="txtFromClientId" runat="server">
						<INPUT class="InputButton" id="cmdFromSearchClient" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							onclick="cmdSearchClient_OnClick('FROM');" type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To</TD>
					<TD><INPUT class="InputText" id="txtToClientDPID" style="WIDTH: 67px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" onchange="txtClientId_onChange()" size="5" name="txtToClientDPID"
							runat="server" Width="137" Height="20px"> <INPUT class="inputtext" id="txtToClientId" onchange="addZerosToLeft(this);" style="WIDTH: 75px; HEIGHT: 20px"
							type="text" maxLength="8" size="5" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							onclick="cmdSearchClient_OnClick('TO');" type="button" value="..." name="cmdToSearchClient"></TD>
				</TR>
				<TR>
					<TD colSpan="4" align="right">
						<INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="70px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="FRM_RPT_BILL_ClientScheme.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_BILL_ClientScheme" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_BILL_NSDLBillSummary</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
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
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{	 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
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

		function onViewReport()
		{
		    
		    sScheme = document.getElementById("txtSchemeCode").value;
		    sBranch = document.getElementById("txtBranch").value;
		    iFromClient = document.getElementById("txtFromClientId").value;
		    iToClient = document.getElementById("txtToClientId").value;
		   
		    ExpType = document.getElementById("ExportType").value;

		    if (sScheme == "")
		        sScheme = "ALL";
		    if (sBranch == "") 
		        sBranch = "ALL";
		    
		    if (document.getElementById("txtFromClientId").value != "")
		        iFromClient = document.getElementById("txtFromClientId").value;
		    else
		        iFromClient = 0;

		    if (document.getElementById("txtToClientId").value != "")
		        iToClient = document.getElementById("txtToClientId").value;
		    else
		        iToClient = 99999999;

		    var xml1 = "";
		    var ExpType = "";
		    xml1 += "<REQUEST>";
		    xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
		    xml1 += "PDF";
		    xml1 += "\" RPTNAME=\"RPT_NSDL_CLIENT_SCHEME.rpt\">";
		    xml1 += "<PARAMETERS>";

		    xml1 += "<PARAM NAME=\"@SCHEME\" VALUE=\"" + sScheme + "\" TYPE=\"VARCHAR\" SIZE=\"2\" />";
		    xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" + sBranch + "\" TYPE=\"VARCHAR\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@FROM_CLIENT\" VALUE=\"" + iFromClient + "\" TYPE=\"INT\" SIZE=\"4\" />";
		    xml1 += "<PARAM NAME=\"@TO_CLIENT\" VALUE=\"" + iToClient + "\" TYPE=\"INT\" SIZE=\"4\" />";
		   
		    xml1 += "</PARAMETERS>";

		    xml1 += "<FORMULAFIELDS>";

		    xml1 += "<FRMFLD NAME=\"Sch_nm\" VALUE=\"" + sScheme + "\" />";
		   
		    xml1 += "</FORMULAFIELDS>";
		    xml1 += "</REPORT>";
		    xml1 += "</REQUEST>";
		    
		    document.getElementById("Rptxml").value = escape(xml1);
		    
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
			<table>
				<TR>
					<TD colspan="4">
						<asp:Label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle" BackColor="Transparent">Client Scheme Report</asp:Label>
					</TD>
				</TR>
				<TR>
					<TD colSpan="4">
						<asp:Label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:Label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
				cellSpacing="0" cellPadding="1" width="60%" border="0">
				<TR>
					<TD width="5%">
						<P>Branch</P>
					</TD>
					<TD width="10%"><asp:textbox id="txtBranch" tabIndex="1" runat="server" Height="20px" CssClass="inputtext" MaxLength="6"
							Width="75px"></asp:textbox>&nbsp;<INPUT type="button" value="..." class="inputbutton" onclick="cmdSearchBranch_onclick();"
							style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchBranch"> &nbsp;
					</TD>
					<TD width="3%">
						Scheme
					</TD>
					<TD width="10%">
						<INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="2" size="5" name="txtSchemeCode" runat="server"> <INPUT class="InputButton" id="cmdSchemeSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSchemeSearch_onclick();"
							type="button" value="..." name="cmdSchemeSearch">
					</TD>
				</TR>
				<TR>
					<TD width="5%">Client From</TD>
					<TD width="10%">
						<INPUT class="inputtext" id="txtFromClientId" onchange="(this.value,'txtToClientId');"
							style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8" name="txtFromClientId"
							runat="server"> <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdFromSearchClient"></TD>
					<TD width="3%">To</TD>
					<TD width="10%">
						<INPUT class="inputtext" id="txtToClientId" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="8" size="5" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdToSearchClient"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD align="right" colSpan="3">
						<INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
						<asp:CheckBox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True"></asp:CheckBox>&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report" OnClientClick="onViewReport()"></asp:button>
						<INPUT class="inputButton" id="cmdConfig" style="HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
							type="button" value="Configure" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
				<TR>
					<TD colSpan="2">
						<INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"></TD>
					<TD></TD>
					<TD>
						<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="DisplayType" runat="server" value="VIEW"></TD>
				</TR>
                  <tr>
				    <td colSpan="4"><INPUT id="Hidden1" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="PDF"
				name="ExportType" runat="server"> <INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
				runat="server"> 
				    </td>
			    </tr>
			</TABLE>
		</form>
	</body>
</HTML>

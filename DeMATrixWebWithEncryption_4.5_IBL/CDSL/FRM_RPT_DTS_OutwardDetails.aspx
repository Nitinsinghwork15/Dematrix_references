<%@ Page language="c#" Codebehind="FRM_RPT_DTS_OutwardDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_DTS_OutwardDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>VIEW_POD</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
	var count=0;
	
		function cmdClear_onClick()
		{
		
		document.all("txtDispSrNoFrom").value = "";
		document.all("txtDispSrNoTo").value = "";
		
		document.all("txtDispDateFrom").value = "dd/mm/yyyy"; 
		document.all("txtDispDateTo").value = "dd/mm/yyyy"; 
		document.all("txtConsignNoFrom").value = "";
		document.all("txtConsignNoTo").value = "";
		document.all("txtCourierCode").value = "";
		document.all("txtCourierName").value = "";
		document.all("txtDrnFrom").value = "";
		document.all("txtDrnTo").value = "";
		
		document.all("lstDocumentType").selectedIndex =0;
		document.all("lstDispatchMode").selectedIndex =0;
		document.all("lstStatus").selectedIndex =0;
		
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
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}
		}
		
		function addhandlers(f)
		{
		 for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtDispDateFrom" ||  
				 e.name == "txtDispDateTo") 

			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			else if (e.name == "txtSearchLocationId" ||
				 e.name == "txtConsignNoFrom" ||
				 e.name == "txtConsignNoTo" ||
				 e.name == "txtCourierCode")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
		 else if (e.name == "txtDispSrNoFrom" ||
		 e.name == "txtDispSrNoTo" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
		function body_onload()
		{
			try{InitializeMenuArea()} catch(e){}
			
			//if(document.all("hdnDispSrNo").value == "")
			//{
				//document.all("pnlDispatchHeader").style.display="inline";
				document.all("pnlSearch").style.display="inline";
				//document.all("pnlDispatchDetails").style.display="none";
			//}
			/*
			else
			{
				document.all("pnlDispatchHeader").style.display="none";
				document.all("pnlSearch").style.display="none";
				document.all("pnlDispatchDetails").style.display="inline";
			}*/
			if(document.all("hdnFrmSubOnload").value == "true")
			{
				var oArgrequest = window.dialogArguments;	
				if(oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				{
					document.all("txtDispSrNoFrom").value=oArgrequest.DispIdFrom;
					document.all("txtDispSrNoTo").value=oArgrequest.DispIdTo;
					document.all("txtDispSrNoFrom").readOnly=true;
					document.all("txtDispSrNoTo").readOnly=true;
					document.forms[0].submit(); 
				}
			}
		}
		function cmdSearchCourier_onclick()
		{
		var retVal;
		retVal = window.showModalDialog("../core/CourierMasterHelpList.htm"); 
		if(retVal == null)
			return;
		document.all("txtCourierCode").value=retVal.CourierCode;
		document.all("txtCourierName").value=retVal.CourierName;
		}

		function ViewReportOnclick()
		{
			var sErrors ="";
			
				if(document.all("txtDispSrNoFrom").value.trim() != "" && document.all("txtDispSrNoTo").value.trim() != "")
				{	
					if(document.all("txtDispSrNoFrom").value*1 > document.all("txtDispSrNoTo").value*1)
					{
						sErrors = sErrors + "\n" + "From dispatch Sr. No should not be greater than To dispatch Sr. No";
					}
				}
				if(document.all("txtDispDateFrom").value.trim() != "dd/mm/yyyy" && document.all("txtDispDateTo").value.trim() != "dd/mm/yyyy")
				{	
					if((isDate(document.all("txtDispDateFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtDispDateTo").value,'dd/mm/yyyy'))
					{		
						if(!compareDates(document.all("txtDispDateFrom").value,document.all("txtDispDateTo").value))
						{
						sErrors = sErrors + "\n" + "Invalid dispatch To date, should not be greater than dispatch From date";
						}
					}
					else
					{
					return false;
					}
				}
				
				if(document.all("txtConsignNoFrom").value.trim() != "" && document.all("txtConsignNoTo").value.trim() != "")
				{	
					if(document.all("txtConsignNoFrom").value*1 > document.all("txtConsignNoTo").value*1)
					{
						sErrors = sErrors + "\n" + "From consign no should not be greater than To consign no";
					}
				}
				if(document.all("txtDrnFrom").value.trim() != "" && document.all("txtDrnTo").value.trim() != "")
				{	
					if(document.all("txtDrnFrom").value*1 > document.all("txtDrnTo").value*1)
					{
						sErrors = sErrors + "\n" + "From DRN no should not be greater than To DRN no";
					}
				}
				if(document.all("txtDispDateFrom").value.trim() == "dd/mm/yyyy" && 
				   document.all("txtDispDateTo").value.trim() != "dd/mm/yyyy")
				{
					sErrors = sErrors + "\n" + "Invalid dispatch date range";
				}
				
				if(document.all("txtDispDateFrom").value.trim() != "dd/mm/yyyy" && 
				   document.all("txtDispDateTo").value.trim() == "dd/mm/yyyy")
				{
					sErrors = sErrors + "\n" + "Invalid dispatch date range";
				}
			if(sErrors != "")
			{
				alert(sErrors);
				return false;
			}
			else
			{
			return true;
			}
		}
		
		
		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_DTS_OutwardDetails" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="328px">DTS Outward Details</asp:label><INPUT id="hdnFrmSubOnload" style="WIDTH: 28px; HEIGHT: 19px" type="hidden" size="1" value="true"
								name="hdnFrmSubOnload" runat="server"></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="pnlSearch" vAlign="top">
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD>Document Type</TD>
										<TD><SELECT id="lstDocumentType" style="WIDTH: 211px" name="lstDocumentType" runat="server"></SELECT></TD>
										<TD>Disp Sr. No From</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" onchange="CopyTo(this.value,'txtDispSrNoTo');" name="txtDispSrNoFrom"
												runat="server"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" name="txtDispSrNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Dispatch Mode</TD>
										<TD><SELECT id="lstDispatchMode" style="WIDTH: 167px" name="Select1" runat="server"></SELECT></TD>
										<TD>Disp&nbsp;Date From</TD>
										<TD><INPUT class="InputText" id="txtDispDateFrom" onkeydown="date_onkeydown();" style="WIDTH: 95px; HEIGHT: 20px"
												type="text" maxLength="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispDateTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" value="dd/mm/yyyy" name="txtDispDateTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Status</TD>
										<TD><asp:dropdownlist id="lstStatus" runat="server" Width="111px">
												<asp:ListItem Value="All">All</asp:ListItem>
												<asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
												<asp:ListItem Value="Pending">Pending</asp:ListItem>
											</asp:dropdownlist></TD>
										<TD>Consign No From</TD>
										<TD><INPUT class="InputText" id="txtConsignNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtConsignNoFrom" runat="server"></TD>
										<TD>To&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtConsignNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtConsignNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Courier Code</TD>
										<TD><INPUT class="InputText" id="txtCourierCode" style="WIDTH: 36px; HEIGHT: 20px" type="text"
												maxLength="6" size="1" name="txtCourierCode" runat="server"> <INPUT class="InputText" id="txtCourierName" style="WIDTH: 151px; HEIGHT: 20px" type="text"
												maxLength="10" size="19" name="Text1" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchCourier" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchCourier_onclick();"
												type="button" value="..." name="cmdSearchFormatIds"></TD>
										<TD>DRN No From</TD>
										<TD><INPUT class="InputText" id="txtDrnFrom" style="WIDTH: 102px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtDrnFrom" runat="server"></TD>
										<TD>To</TD>
										<TD align="left"><INPUT class="InputText" id="txtDrnTo" style="WIDTH: 102px; HEIGHT: 20px" type="text" maxLength="20"
												name="txtDrnTo" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
						</TD>
						<TD align="right" colSpan="2"><asp:checkbox id="chkTextFile" runat="server" Width="88px" Text="Text File" Enabled="False"></asp:checkbox>&nbsp;</TD>
						&nbsp;</TD>
						<TD align="right" colSpan="3"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								type="submit" value="View Report" onclick="return ViewReportOnclick()" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD></TD>
						<TD align="right" colSpan="2"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"></TD>
						<TD align="right" colSpan="3"></TD>
					</TR>
				</TABLE>
				</TD></TR></TBODY></TABLE></TD></TR></TBODY></TABLE></form>
		</DIV>
	</body>
</HTML>

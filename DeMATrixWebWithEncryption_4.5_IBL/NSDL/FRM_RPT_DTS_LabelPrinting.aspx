<%@ Page language="c#" Codebehind="FRM_RPT_DTS_LabelPrinting.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.AddressLabelPrinting" %>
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
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script>
				function configOnclick() 
  		{
			var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			  //max value 
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
								
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
		}
	function cmdClear_Onclick()
	{
		document.all("txtConsignNoFrom").value="";
		document.all("txtConsignNoTo").value="";
		document.all("txtCourierCode").value="";
		document.all("txtCourierName").value="";
		document.all("txtDispDateFrom").value="dd/mm/yyyy";
		document.all("txtDispDateTo").value="dd/mm/yyyy";
		document.all("txtDispSrNoTo").value="";
		document.all("txtDrnFrom").value="";
		document.all("txtDrnTo").value="";   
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
			/*if(document.all("hdnDispSrNo").value == "")
			{
				document.all("pnlDispatchHeader").style.display="inline";
				document.all("pnlSearch").style.display="inline";
				document.all("pnlDispatchDetails").style.display="none";
			}
			else
			{
				document.all("pnlDispatchHeader").style.display="none";
				document.all("pnlSearch").style.display="none";
				document.all("pnlDispatchDetails").style.display="inline";
			}*/
		}
		function cmdSearchCourier_onclick()
		{
		var retVal;
		retVal = window.showModalDialog("../core/CourierMasterHelpList.aspx"); 
		if(retVal == null)
			return;
		document.all("txtCourierCode").value=retVal.CourierCode;
		document.all("txtCourierName").value=retVal.CourierName;
		}

		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="VIEW_POD" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pagetitle"> Address  Lable Printing</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top" id="pnlSearch">
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid" cellSpacing="0" cellPadding="1" width="100%" border="0">
								<TBODY>
									<TR>
										<TD>Document Type</TD>
										<TD><SELECT id="lstDocumentType" style="WIDTH: 211px" name="lstDocumentType" runat="server"></SELECT></TD>
										<TD>Disp Sr. No From</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="10" name="txtDispSrNoFrom" runat="server"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="10" name="txtDispSrNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Dispatch Mode</TD>
										<TD><SELECT id="lstDispatchMode" style="WIDTH: 167px" name="Select1" runat="server"></SELECT></TD>
										<TD>Disp&nbsp;Date From</TD>
										<TD><INPUT class="InputText" id="txtDispDateFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server" onkeydown="date_onkeydown();"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispDateTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="10" value="dd/mm/yyyy" name="txtDispDateTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Status</TD>
										<TD><asp:dropdownlist id="lstStatus" runat="server" Width="111px">
												<asp:ListItem Value="All">All</asp:ListItem>
												<asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
												<asp:ListItem Value="Pending">Pending</asp:ListItem>
											</asp:dropdownlist></TD>
										<TD>Consign No From</TD>
										<TD><INPUT class="InputText" id="txtConsignNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20" name="txtConsignNoFrom" runat="server"></TD>
										<TD>To&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtConsignNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20" name="txtConsignNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Courier Code</TD>
										<TD><INPUT class="InputText" id="txtCourierCode" style="WIDTH: 36px; HEIGHT: 20px" type="text" maxLength="6" name="txtCourierCode" runat="server" size="1">
											<INPUT class="InputText" id="txtCourierName" style="WIDTH: 151px; HEIGHT: 20px" type="text" maxLength="10" size="19" name="Text1" runat="server">&nbsp;
											<INPUT class="InputButton" id="cmdSearchCourier" onclick="cmdSearchCourier_onclick();" type="button" value="..." name="cmdSearchFormatIds"></TD>
										<TD>DRN No From</TD>
										<TD>
											<INPUT class="InputText" id="txtDrnFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20" name="txtDrnFrom" runat="server"></TD>
										<TD>To</TD>
										<TD align="left">
											<INPUT class="InputText" id="txtDrnTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20" name="txtDrnTo" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD>
											<INPUT id="hdnLeftMargin" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnLeftMargin" runat="server">
											<INPUT id="hdnLinesPerPage" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="75" name="hdnLinesPerPage" runat="server">
											<INPUT id="hdnPrintedStny" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="N" name="hdnPrintedStny" runat="server">
											<INPUT id="hdnCharsPerRow" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow" runat="server">
											<INPUT id="hdnTopMargin" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnTopMargin" runat="server">
											<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnBottomMargin" runat="server">
											<INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnRightMargin" runat="server">
											<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="Y" name="hdnFormFeed" runat="server"></TD>
										<TD><INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" type="submit" value="View Report" name="cmdView" runat="server" accessKey="V"></TD>
										<TD>
											<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"></TD>
										<TD></TD>
										<TD align="left">
											<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C" onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputbutton" Width="90px" Height="20px" Text="Clear"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD></TD>
										<TD></TD>
										<TD></TD>
										<TD></TD>
										<TD align="left"></TD>
									</TR>
								</TBODY>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<IFRAME style="DISPLAY: none; WIDTH: 300px; HEIGHT: 42px" name="framex"></IFRAME>
	</body>
</HTML>

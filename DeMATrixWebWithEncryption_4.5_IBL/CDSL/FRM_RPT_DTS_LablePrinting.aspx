<%@ Page language="c#" Codebehind="FRM_RPT_DTS_LablePrinting.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.AddressLabelPrinting" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title></title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script>
		function configOnclick() 
  		{
  		if(document.all("chkTextFile").checked)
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
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
								
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				}
				else
				{
				var oArg = new Object();
				var oArgType= new Object();	
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../NSDL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				}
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
		document.all("txtDispSrNoFrom").value="";
		document.all("txtDrnFrom").value="";
		document.all("txtDrnTo").value="";   
		document.all("txtHzSpace").value="";   
		document.all("txtVtSpace").value="";   		
		document.all("txtNoColumns").value="2";  
		document.all("lstDispatchMode").selectedIndex  = 0 	
		document.all("lstDocumentType").selectedIndex  = 0 	
		document.all("lstStatus").selectedIndex  = 0 	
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
		 e.name == "txtDispSrNoTo" || e.name== "txtHzSpace" || e.name=="txtVtSpace" 
		 ||   e.name == "txtDrnFrom"  ||   e.name == "txtDrnTo")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;

			}    
		}  
		 return true ;
	}
	
		function body_onload()
		{
			try{InitializeMenuArea()} catch(e){}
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
				var oArgrequest = window.dialogArguments;	
				if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				{
				document.all("txtDispSrNoFrom").value=oArgrequest.DispIdFrom;
				document.all("txtDispSrNoTo").value=oArgrequest.DispIdTo;
				document.all("txtDispSrNoFrom").readOnly=false;
				document.all("txtDispSrNoTo").readOnly=false;
				}
			document.all("trLableSpace").style.display="none";
			document.all("trHoriVer").style.display="none";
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
		function chkvalues()
		{
		if(document.all("txtNoColumns").value > 3||document.all("txtNoColumns").value < 1)
		{
		      alert("Enter No of column in the range of 1 to 3.")
		      document.all("txtNoColumns").focus();
		}
		}
		
		function View_Onclick()
		{
		var FromDate=document.all("txtDispDateFrom").value;
		var ToDate=document.all("txtDispDateTo").value;
		if(FromDate != 'dd/mm/yyyy' && ToDate != 'dd/mm/yyyy')
		{
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				alert("To Date Must be Greater than From Date");
				return false;
				}
			}
			return true;
			}
		}

		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);body_onload();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="VIEW_POD" method="post" target="framex" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pagetitle"> Address  Label Printing</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="pnlSearch" vAlign="top">
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="1" width="100%" border="0">
								<TR>
									<TD>Document Type</TD>
									<TD><SELECT id="lstDocumentType" style="WIDTH: 211px" name="lstDocumentType" runat="server"></SELECT></TD>
									<TD style="WIDTH: 221px">Disp Sr. No. From</TD>
									<TD><INPUT class="InputText" id="txtDispSrNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
											maxLength="10" name="txtDispSrNoFrom" runat="server"></TD>
									<TD>To</TD>
									<TD><INPUT class="InputText" id="txtDispSrNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
											maxLength="10" name="txtDispSrNoTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Dispatch Mode</TD>
									<TD><SELECT id="lstDispatchMode" style="WIDTH: 208px" name="Select1" runat="server"></SELECT></TD>
									<TD style="WIDTH: 221px">Disp&nbsp;Date From</TD>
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
									<TD style="WIDTH: 221px">Consign No. From</TD>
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
											maxLength="10" size="19" name="Text1" runat="server"> <INPUT class="InputButton" id="cmdSearchCourier" onclick="cmdSearchCourier_onclick();"
											type="button" value="..." name="cmdSearchFormatIds"></TD>
									<TD style="WIDTH: 221px">Document Reference Number From</TD>
									<TD><INPUT class="InputText" id="txtDrnFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
											maxLength="20" name="txtDrnFrom" runat="server"></TD>
									<TD>To</TD>
									<TD align="left"><INPUT class="InputText" id="txtDrnTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20"
											name="txtDrnTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Number of Columns</TD>
									<TD><INPUT class="InputText" id="txtNoColumns" onblur="chkvalues()" style="WIDTH: 35px; HEIGHT: 19px"
											type="text" maxLength="2" size="1" value="2" name="Text1" runat="server"></TD>
									<TD style="WIDTH: 221px"></TD>
									<TD></TD>
									<TD></TD>
									<TD align="left"></TD>
								</TR>
								<TR id="trLableSpace">
									<TD>Space Between Labels</TD>
									<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD style="WIDTH: 221px"></TD>
									<TD></TD>
									<TD></TD>
									<TD align="left"></TD>
								</TR>
								<TR id="trHoriVer">
									<TD>Horizontal&nbsp;&nbsp; <INPUT class="InputText" id="txtHzSpace" style="WIDTH: 35px; HEIGHT: 19px" type="text"
											maxLength="2" size="1" name="VtSpace" runat="server"></TD>
									<TD>Vertical &nbsp; <INPUT class="InputText" id="txtVtSpace" style="WIDTH: 35px; HEIGHT: 19px" type="text"
											maxLength="2" size="1" name="VtSpace" runat="server">
									</TD>
									<TD style="TEXT-ALIGN: right" colSpan="4">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right" colSpan="5">
										<INPUT id="hdnCharsPerRow" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnBottomMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="90" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="DisplayType" runat="server"><INPUT id="chkTextFile" type="checkbox" name="Checkbox1" runat="server">
										&nbsp;Text&nbsp;File&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											onclick="return View_Onclick()" type="submit" value="View Report" name="cmdView" runat="server">
										<INPUT class="inputButton" id="cmdConfig" style="DISPLAY: inline; WIDTH: 80px; HEIGHT: 20px"
											accessKey="f" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputbutton"
											Width="90px" Height="20px" Text="Clear"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
		<IFRAME id="framex" style="DISPLAY: none; WIDTH: 300px; HEIGHT: 42px" name="framex">
		</IFRAME>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="FRM_RPT_DTS_CourierDispatch.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_DTS_CourierDispatch" %>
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
		
		var isBranch_Dispatch_mode;
		
		function DispatchMode()
		{
			var dispatchMode=document.all("lstDispatchMode").value;
			
			if (dispatchMode==5)
			{
				document.all("lblDispatch_Code").innerText="Branch Code";
				isBranch_Dispatch_mode=true;
				document.all("txtCourierName").readOnly=true;
				document.all("txtCourierCode").readOnly=true;
				document.all("txtCourierName").value="";
				document.all("txtCourierCode").value="";
				
			}	
			else
			{
				document.all("lblDispatch_Code").innerText="Courier Code";
				isBranch_Dispatch_mode=false;
				document.all("txtCourierName").value="";
				document.all("txtCourierCode").value="";
				document.all("txtCourierName").readOnly=false;
				document.all("txtCourierCode").readOnly=false;
				
			}	
		
		}
		
		function txtCourierCode_OnChange()		
		{
			
		}
		
		function configOnclick() 
  		{
			var oArg = new Object();		
			var oArgType= new Object();	
			// default values  		
			if(document.all("chkTextFile").checked)
			{						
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
				document.all("DisplayType").value=oRetValue.DisplayType;	
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			}
		}
	function cmdClear_Onclick()
	{
		document.all("lstDispatchMode").value=0;
		document.all("lstDocumentType").value=0;
		document.all("lstStatus").value="All";
		document.all("txtDispSrNoFrom").value="";
		document.all("txtConsignNoFrom").value="";
		document.all("txtConsignNoTo").value="";
		document.all("txtCourierCode").value="";
		document.all("txtCourierName").value="";
		document.all("txtDispDateFrom").value="dd/mm/yyyy";
		document.all("txtDispDateTo").value="dd/mm/yyyy";
		document.all("txtDispSrNoTo").value="";
		document.all("txtDrnFrom").value="";
		document.all("txtDrnTo").value="";   
		document.all("txtHzSpace").value="";   
		document.all("txtVtSpace").value="";   		
		document.all("txtNoColumns").value="2"; 
		document.all("txtNoofRecords").value="21";  	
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
		 e.name == "txtDispSrNoTo" || e.name== "txtHzSpace" || e.name=="txtVtSpace" || e.name=="txtNoofRecords" )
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
				document.all("txtDispSrNoFrom").readOnly=true;
				document.all("txtDispSrNoTo").readOnly=true;
				}
		}
		function cmdSearchCourier_onclick()
		{
			if(isBranch_Dispatch_mode==true)
			{
				var oArg = null;
				var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
				if (retVal != null)
				{				
					document.getElementById("txtCourierCode").value =retVal.BranchCode;
					document.getElementById("txtCourierName").value = retVal.BranchName;							
				}
				
			}
			else
			{
				var retVal;
				retVal = window.showModalDialog("../core/frameCourierMasterHelpList.htm"); 
				if(retVal == null)
					return;
				document.all("txtCourierCode").value=retVal.CourierCode;
				document.all("txtCourierName").value=retVal.CourierName;
			}	
		}
		function chkvalues()
		{
			if(document.all("txtNoColumns").value > 3||document.all("txtNoColumns").value < 1)
			{
				alert("Enter No of column in the range of 1 to 3.")
				document.all("txtNoColumns").focus();
			}
		}

		</script>
</HEAD>
	<body language="javascript" onload="addhandlers(document.all);body_onload();">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<FORM id="VIEW_POD" method="post" target="framex" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pagetitle"> Courier  Dispatch Report</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="pnlSearch" vAlign="top">
						<TD>
							<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="0" cellPadding="1" width="100%" border="0">
								<TR>
									<TD>Document Type</TD>
									<TD><SELECT id="lstDocumentType" style="WIDTH: 211px" name="lstDocumentType" runat="server"></SELECT></TD>
									<TD>Disp Sr. No From</TD>
									<TD><INPUT class="InputText" id="txtDispSrNoFrom" onchange="CopyTo(this.value,'txtDispSrNoTo');"
											style="WIDTH: 95px; HEIGHT: 20px" maxLength="10" name="txtDispSrNoFrom"
											runat="server"></TD>
									<TD>To</TD>
									<TD><INPUT class="InputText" id="txtDispSrNoTo" style="WIDTH: 95px; HEIGHT: 20px" maxLength="10" name="txtDispSrNoTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Dispatch Mode</TD>
									<TD><SELECT id="lstDispatchMode" style="WIDTH: 167px" name="Select1"  onblur ="DispatchMode()" onclick ="DispatchMode()"
											runat="server"></SELECT></TD>
									<TD>Disp&nbsp;Date From</TD>
									<TD><INPUT class="InputText" id="txtDispDateFrom" onchange="CopyTo(this.value,'txtDispDateTo');"
											onkeydown="date_onkeydown();" style="WIDTH: 95px; HEIGHT: 20px" maxLength="10"
											value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></TD>
									<TD>To</TD>
									<TD><INPUT class="InputText" id="txtDispDateTo" style="WIDTH: 95px; HEIGHT: 20px" maxLength="10" value="dd/mm/yyyy" name="txtDispDateTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Status</TD>
									<TD><asp:dropdownlist id="lstStatus" runat="server" Width="111px">
											<asp:ListItem Value="All">--All--</asp:ListItem>
											<asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
											<asp:ListItem Value="Pending">Pending</asp:ListItem>
											<asp:ListItem Value="Undelivered">Undelivered</asp:ListItem>
										</asp:dropdownlist></TD>
									<TD>Consign No From</TD>
									<TD><INPUT class="InputText" id="txtConsignNoFrom" onchange="CopyTo(this.value,'txtConsignNoTo');"
											style="WIDTH: 95px; HEIGHT: 20px" maxLength="20" name="txtConsignNoFrom"
											runat="server"></TD>
									<TD>To&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtConsignNoTo" style="WIDTH: 95px; HEIGHT: 20px" maxLength="20" name="txtConsignNoTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>
										<label id="lblDispatch_Code">Courier Code</label></TD>
									<TD><INPUT class="InputText" id="txtCourierCode" style="WIDTH: 60px; HEIGHT: 20px" maxLength="6" size="4" name="txtCourierCode" runat="server"> <INPUT class="InputText" id="txtCourierName" style="WIDTH: 151px; HEIGHT: 20px" maxLength="10" size="19" name="Text1" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchCourier" onclick="cmdSearchCourier_onclick();"
											type="button" value="..." name="cmdSearchFormatIds"></TD>
									<TD>DRN No From</TD>
									<TD><INPUT class="InputText" id="txtDrnFrom" style="WIDTH: 95px; HEIGHT: 20px" maxLength="14" name="txtDrnFrom" runat="server"></TD>
									<TD>To</TD>
									<TD align="left"><INPUT class="InputText" id="txtDrnTo" style="WIDTH: 95px; HEIGHT: 20px" maxLength="14"
											name="txtDrnTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>
									<label id="lblCourierCode">Display no of record in one page</label>
									</TD>
									<TD><INPUT 
            style="Z-INDEX: 0; WIDTH: 95px; HEIGHT: 20px" id=txtNoofRecords 
            class=InputText maxLength=2 name=txtNoofRecords runat="server" value=21></TD>
									<TD></TD>
									<TD></TD>
									<TD></TD>
									<TD align="left"></TD>
								</TR>
								<TR>
									<TD><!-- Horizontal --> &nbsp;&nbsp; <INPUT class="InputText" id="txtHzSpace" style="WIDTH: 35px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" name="VtSpace" runat="server"></TD>
									<TD><!-- Vertical --> &nbsp; <INPUT class="InputText" id="txtVtSpace" style="WIDTH: 35px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" name="VtSpace" runat="server">
									</TD>
									<TD style="TEXT-ALIGN: right" colSpan="4"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="VIEW" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnBottomMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" value="2" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="hdnFormFeed" runat="server">&nbsp;</TD>
								</TR>
								<TR>
									<TD>&nbsp;<!-- Number of Columns --></TD>
									<TD align="left"><INPUT class="InputText" id="txtNoColumns" style="WIDTH: 35px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" value="2" name="Text1" runat="server" onblur="chkvalues()"></TD>
									<TD style="TEXT-ALIGN: right" colSpan="4"><INPUT id="chkTextFile" type="checkbox" name="Checkbox1" runat="server" CHECKED>&nbsp;Text 
										File&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											type="submit" value="View Report" name="cmdView" runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; DISPLAY: inline; HEIGHT: 20px"
											accessKey="f" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear" Width="90"
											CssClass="inputbutton" Text="Clear" Height="20"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
		<IFRAME id="framex" style="WIDTH: 300px; DISPLAY: none; HEIGHT: 42px" name="framex">
		</IFRAME>
	</body>
</HTML>

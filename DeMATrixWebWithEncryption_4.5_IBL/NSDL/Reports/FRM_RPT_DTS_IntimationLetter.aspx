<%@ Page language="c#" Codebehind="FRM_RPT_DTS_IntimationLetter.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_DTS_IntimationLetter" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_DTS_IntimationLetter</title>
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
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		function cmdSearchLocations_onclick()
		{
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtLocationId").value=retVal.LocationId;
		}

		function cmdClear_onClick()
		{
			document.all("txtFromClientId").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtInwardFrom").value=""; 
			document.all("txtInwardTo").value="";
			document.all("txtToClientId").value="";
			document.all("txtLocationId").value="";
			document.all("txtToDate").value="dd/mm/yyyy";
		}
		function configOnclick()
		{
			var oArg = new Object();		 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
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
 		function submitMe()
			{
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var IsDatePresent = ((sFromDate != "dd/mm/yyyy") || (sToDate != "dd/mm/yyyy"))

				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sToDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal= false;
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
				if(!retVal && IsDatePresent) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				if (!IsDatePresent )
				{
					if (document.all("txtFromClientId").value == "" && document.all("txtToClientId").value=="") 
					{
						alert("Enter Client or Date Range");		
						return false;
					}
					else
					{
						retVal = true;
					}
				}
				//alert(retVal);
				if ( ( (document.all("txtInwardFrom").value == "") 
					&&  (document.all("txtInwardTo").value != "") ) ||
				   ( (document.all("txtInwardFrom").value != "") 
					&&  (document.all("txtInwardTo").value == "") ) )
				{
					alert("Please enter valid Inward ID Range");
					retVal = false;
				}
				return(retVal);
				

			}
			
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
               if (e.name == "txtFromDate" ||  
				e.name == "txtToDate") 
			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}         
			else if (e.name == "txtBranch") 
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}     
		 else if (e.name == "txtFromClientId" ||
				e.name == "txtToClientId" || e.name == "txtInwardFrom" || e.name == "txtInwardTo")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
		</script>
	</HEAD>
	<body onload="addhandlers(document.all)">
		<form id="FRM_RPT_DTS_IntimationLetter" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="LEFT: 8px" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">DTS Inward Intimation Letter</asp:label></TD>
					<TD align="right"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId" runat="server">
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" style="BORDER-RIGHT: black 1px ridge; BORDER-TOP: black 1px ridge; LEFT: 8px; BORDER-LEFT: black 1px ridge; BORDER-BOTTOM: black 1px ridge" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD>Location ID</TD>
					<TD><asp:textbox id="txtLocationId" runat="server" CssClass="InputText" Width="126px" Height="20px" MaxLength="50"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
					<TD></TD>
					<TD></TD>
					<TD align="right"></TD>
				</TR>
				<TR>
					<TD>Client Id From
					</TD>
					<TD><INPUT class="InputText" id="txtFromClientId" onchange="CopyTo(this.value,'txtToClientId');" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromDate" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtFromDate" runat="server"></TD>
					<TD align="right">&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD>Date&nbsp;From
					</TD>
					<TD><INPUT class="InputText" id="txtFromDate" onchange="CopyTo(this.value,'txtToDate');" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
					<TD align="right">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD>Inward No</TD>
					<TD><INPUT class="InputText" id="txtInwardFrom" onchange="CopyTo(this.value,'txtInwardTo');" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtInwardFrom" runat="server"></TD>
					<TD>To</TD>
					<TD><INPUT class="InputText" id="txtInwardTo" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtInwardTo" runat="server"></TD>
					<TD align="right"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<INPUT id="chkProcessed" type="radio" CHECKED name="chkStatus" runat="server">Processed
						<INPUT id="chkRejected" type="radio" name="chkStatus" runat="server">Rejected</TD>
					<TD></TD>
					<TD></TD>
					<TD align="right">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Text="Text File" Checked="True" Enabled="False"></asp:checkbox><asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Text="View Report" Height="20px"></asp:button>
						<INPUT class="InputButton" id="Config" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">
						<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C" onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear">&nbsp;</TD>
				</TR>
				<TR>
					<TD>
						<INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="Y" name="hdnPrintedStny" runat="server">
						<INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="70" name="hdnLinesPerPage" runat="server">
						<INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="85" name="hdnCharsPerRow" runat="server">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnLeftMargin" runat="server">
						<INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="0" name="hdnTopMargin" runat="server"></TD>
					<TD></TD>
					<TD></TD>
					<TD></TD>
					<TD align="right"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

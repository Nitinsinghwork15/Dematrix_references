<%@ Page language="c#" Codebehind="FRM_RPT_INS_InwardSlip.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_INS_InwardSlip" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InwardSlip</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
	function cmdClear_onclick()
		{		
			document.all("txtLocation").value = ""  ;
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtFromDate").value ="dd/mm/yyyy" ;
			document.all("txtToDate").value  ="dd/mm/yyyy";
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
												
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 70 ;				
				oArg.topMarginMax  = 10;					 
				oArg.leftMarginMax = 10;	
				
					oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 7 ;				
				oArg.topMarginMin = 1;					 
				oArg.leftMarginMin = 1;							
							  								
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

		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
        }
        
 		function submitMe()
			{
				var retVal = false;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;

				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter From Date")
					retVal=false;
				}
				if(sFromDate == "dd/mm/yyyy") 
				{
					//alert("Enter To Date")
					retVal=false;
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
					
				if(!retVal) 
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
				
				return(retVal);

			}
			
function addhandlers(f)
{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
         
        // Dates       
           
        if (e.name == "txtFromDate" || e.name == "txtToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
		}  
		 return true ;
}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);">
		<form id="FRM_RPT_INS_InwardSlip" method="post" runat="server" target="RptFrame">
			<TABLE id="Table1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: #000000 1px solid; WIDTH: 510px; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 8px; HEIGHT: 84px" cellSpacing="0" cellPadding="0" width="510" border="0">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Inward Slips Report</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="3">
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 19px">
						<P>&nbsp;</P>
					</TD>
					<TD style="HEIGHT: 19px">
						Location&nbsp;&nbsp;&nbsp; &nbsp; <INPUT class="inputtext" id="txtLocation" style="WIDTH: 128px; HEIGHT: 20px" type="text" maxLength="50" size="16" runat="server" NAME="txtLocation">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()" type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
					<TD style="HEIGHT: 19px">
						Date&nbsp; <INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" runat="server" NAME="txtFromDate">
						&nbsp;To&nbsp; <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" type="text" maxLength="10" size="8" value="dd/mm/yyyy" runat="server" NAME="txtToDate"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 19px"></TD>
					<TD style="HEIGHT: 19px">Instruction
						<SELECT id="lstInstructionCode" style="WIDTH: 153px" name="lstInstructionCode" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD style="HEIGHT: 19px"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnTopMargin" runat="server">
						<INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="80" name="hdnCharsPerRow" runat="server">
						<INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="Y" name="hdnPrintedStny" runat="server">
						<INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="70" name="hdnLinesPerPage" runat="server">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2" size="1" value="2" name="hdnLeftMargin" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Enabled="False" Checked="True" Text="Text File"></asp:checkbox></TD>
					<TD><asp:button id="cmdView" runat="server" CssClass="inputbutton" Text="View Report" Height="20px" Width="90px" accessKey="V"></asp:button>&nbsp;
						<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" onclick="configOnclick()" type="button" value="Configure" name="cmdConfig" accessKey="C">&nbsp;
						<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

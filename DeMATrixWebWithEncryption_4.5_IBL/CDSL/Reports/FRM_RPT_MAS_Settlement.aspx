<%@ Page language="c#" Codebehind="FRM_RPT_MAS_Settlement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_MAS_Settlement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_MAS_Settlement</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function txtExchangeID_onChange()
		{
			document.all("txtExchangeName").value="";
		}
		function cmdClear_onClick()
		{
			document.all("txtExchangeID").value ="";
			document.all("txtExchangeName").value = "";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("cmbDateType").selectedIndex=0;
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
		
function cmdSearchExchange_OnClick()
{ 
	
	retVal = window.showModalDialog("../FrameExchangeHelpList.htm"); 	
	if(retVal!=null)
	{
		document.all("txtExchangeID").value=retVal.ExchangeId;				
		document.all("txtExchangeName").value=retVal.ExchangeName;				
	}
}
		
 function submitMe()
{
	var retVal = false;
	var sFromDate = document.all("txtFromDate").value;
	var sToDate = document.all("txtToDate").value;
	/*
	if (document.all("txtExchangeID").value.length == 0)
	{
		alert("Enter Exchange ID");
		retVal = false;
		return false;
	}
	 */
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
			if (e.name == "txtExchangeID")
			{
				e.onkeypress = new Function ("eventHandler('NUMBER')");		
			}  
		}  
		
		 return true ;
}

		</script>
</HEAD>
	<body onload="addhandlers(document.all);">
		<form id="FRM_RPT_MAS_Settlement" method="post" target="RptFrame" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid; POSITION: absolute; TOP: 0px"
				cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle">Settlement Calendar Report</asp:label>
						<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
				<TR>
					<TD>
						<P>Exchange ID</P>
					</TD>
					<TD style="COLOR: red">
						<INPUT class="inputtext" id="txtExchangeID" type="text" maxLength="2" size="8" name="txtExchangeID"
							runat="server" style="WIDTH: 80px; HEIGHT: 20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchExchange" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchExchange_OnClick()"
							type="button" value="..." name="cmdSearchExchange" onchange="txtExchangeID_onChange();" runat="server">
						&nbsp;&nbsp;&nbsp;
					</TD>
					<TD>
						<INPUT id="txtExchangeName" type="text" size="47" name="txtExchangeName" runat="server"
							class="InputText" tabIndex="-1" readOnly style="HEIGHT: 20px"></TD></SELECT>&nbsp;</TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Date Type</TD>
					<TD style="WIDTH: 143px"><SELECT id="cmbDateType" style="WIDTH: 137px" name="cmbDateType" runat="server">
							<OPTION selected value="0">EARMARK DATE</OPTION>
							<OPTION value="1">SETTLEMENT DATE
							</OPTION>
							<OPTION value="2">START DATE</OPTION>
						</SELECT></TD>
					<TD>
						<INPUT id="hdnSessionUserId" style="WIDTH: 16px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD>Date&nbsp;From</TD>
					<TD style="WIDTH: 143px">
						<INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<font color="red">*</font>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
						To</TD>
					<TD colSpan="2">
						<INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;<FONT color="red">*&nbsp;
							<asp:checkbox id="chkTextFile" runat="server" Width="75px" Height="16px" Enabled="False" Checked="True"
								Text="Text File"></asp:checkbox>
							<asp:button id="cmdView" runat="server" CssClass="inputbutton" Height="20px" Text="View Report"
								accessKey="V"></asp:button></FONT> <INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
							type="button" value="Configure" onclick="configOnclick()"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							type="button" value="Clear" onclick="cmdClear_onClick()"></TD>
				</TR>
				<TR>
					<TD></TD>
					<TD style="WIDTH: 143px"></TD>
					<TD colSpan="2">
						<INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id=DisplayType style="WIDTH: 20px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=Y name=DisplayType 
  runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

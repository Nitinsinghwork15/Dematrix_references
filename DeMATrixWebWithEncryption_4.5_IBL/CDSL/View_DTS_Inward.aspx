<%@ Page language="c#" Codebehind="View_DTS_Inward.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_DTS_Inward" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlipsHelpList</title>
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
		<script language="javascript">
			
function cmdSearchLocations_onclick()
{
	var retVal;
	retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtLocationId").value=retVal.LocationId;
}

		function body_onload()
		{
		InitializeMenuArea();
		addhandlers(document.all);
		
		/*var oArgrequest = window.dialogArguments;	
			if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
			{			
				var InstType=oArgrequest.InstType;
				
				for(i=0 ;i<document.all("ddlInstType").length;i++)
				{
					if(InstType == document.all("ddlInstType").item(i).value)
					{
					document.all("ddlInstType").selectedIndex = i;
					document.all("ddlInstType").disabled= "disabled";
					}
				}
				document.all("hdnInstType").value = InstType;
				
			}
			else
			{
			document.all("hdnInstType").value = "false";
			}								*/
		}
		
	
		function cmdSearch_onClick()
		{
		var retVal = false;
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd-MM-yyyy") 
					&& isDate(sToDate,"dd-MM-yyyy");
				
				if((sFromDate == "dd/mm/yyyy") &&(sToDate == "dd/mm/yyyy"))
				{
				return true;
				}
				if(!retVal) 
				{
					alert("Enter valid date range");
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
      for(var i = 0; i < f.length; i++){
         var e = f[i];  
             
         
       // numbers  
        if (e.name == "txtClientId" || e.name == "txtSlipNo")
        {        
        
			e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
        }
         else if (e.name == "txtSlipSeries" )
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
       else if (e.name == "txtFromDate" ||
					e.name == "txtToDate" ||
					e.name == "txtFromExeDate" ||
					e.name == "txtToExeDate"
					 )
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}
		}      
		 return true ;
	}


		
		
		</script>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 98%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlipsHelpList" method="post" runat="server">
				<table id="Table1">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="160px" CssClass="pageTitle">DTS Inward View</asp:label></TD>
					</TR>
				</table>
				<TABLE id="tblFilter" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD>Location ID</TD>
						<TD>
							<asp:textbox id="txtLocationId" runat="server" CssClass="InputText" Width="126px" Height="20px"
								MaxLength="50"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
						<TD></TD>
						<TD>&nbsp;</TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>
							Status</TD>
						<TD><SELECT id="cmbStatus" style="WIDTH: 168px; HEIGHT: 20px" name="cmbStatus" runat="server"></SELECT>
							<INPUT id="hdnInwardID" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInwardID"
								runat="server"></TD>
						<TD>Received&nbsp;Date</TD>
						<TD><INPUT class="inputText" id="txtFromDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To
							<INPUT class="inputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Remarks</TD>
						<TD>
							<INPUT class="InputText" id="txtRemark" style="HEIGHT: 20px" type="text" runat="server"
								name="txtRemark"></TD>
						<TD></TD>
						<TD></TD>
						<TD align="right">
							<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearch_onClick();" type="submit" value="Search" name="cmdSearch"
								runat="server"></TD>
					</TR>
				</TABLE>
				<BR>
				<TABLE id="Table2" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="1">
					<TR>
						<TD>
							<asp:button id="cmdModify" accessKey="M" runat="server" CssClass="inputButton" Width="89px"
								Text="Modify" Height="20px" Enabled="False"></asp:button>
							<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputButton" Width="108px" Text="View"
								Height="20px" Enabled="False"></asp:button></TD>
					</TR>
					<TR>
						<TD><asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="," runat="server" Width="20px" CssClass="Inputbutton" Height="20px"
								Text="<" CausesValidation="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" CssClass="Inputbutton" Height="20px"
								Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" CssClass="InputButton" Height="20px"
								Text=">>"></asp:button>&nbsp;
							<asp:label id="lblInstructionDetails" runat="server" Width="378px"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:xml id="XmlDTSInwardDetails" runat="server" TransformSource="css/view_DTS_inward.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
			<asp:DataGrid id="DataGrid1"   runat="server"></asp:DataGrid>
		</DIV>
	</body>
</HTML>

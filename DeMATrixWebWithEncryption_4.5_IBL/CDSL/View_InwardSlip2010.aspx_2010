<%@ Page language="c#" Codebehind="View_InwardSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_InwardSlips" %>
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
		
		function getScannedSlipInputs()
		{
			var instCode;	
			instCode = document.all("hdnInstCode").value;
			var retStr = instCode + '~' + document.all("hdnSlipSeries").value + '~' + document.all("hdnSlipNo").value + '~' + "CDSL";
			return retStr;
		}	
		
		function body_onload()
		{
		
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;

		/*if(document.all("txtFromDate").value == "dd/mm/yyyy")
			document.all("txtFromDate").value = businessdate ;
		if(document.all("txtToDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;
		*/
				var dtFromDate = document.all("txtFromDate").value;
		var dtFromExeDate = document.all("txtFromExeDate").value;
	
		//if(document.all("txtFromDate").value == "dd/mm/yyyy" && document.all("txtFromExeDate").value == "dd/mm/yyyy")
		if(dtFromDate == "dd/mm/yyyy" && dtFromExeDate == "dd/mm/yyyy")
		{
			document.all("txtFromDate").value = businessdate ;
			//if(document.all("txtToDate").value == "dd/mm/yyyy" && document.all("txtToExeDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;
		}
		
		//alert(dtFromDate);
		//alert(dtFromExeDate);
		
		//if(document.all("txtFromDate").value == "dd/mm/yyyy" && document.all("txtFromExeDate").value == "dd/mm/yyyy")
		if(dtFromDate == "dd/mm/yyyy" && dtFromExeDate == "dd/mm/yyyy")
		{
			document.all("txtFromExeDate").value = businessdate ;
			//if(document.all("txtToDate").value == "dd/mm/yyyy" && document.all("txtToExeDate").value == "dd/mm/yyyy")
			document.all("txtToExeDate").value =businessdate ;
		}

		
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
		function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			document.all("txtLocationName").value=retVal.LocationName; 
			}
 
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
        else if(e.name == "txtLocation")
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

	function ddlInstType_onchange()
	{
		if((document.all("ddlInstType").value == "A") ||  
			(document.all("ddlInstType").value == "B") ||
			(document.all("ddlInstType").value == "W") )
			{
				document.all("txtFromExeDate").value = "dd/mm/yyyy" ;
				document.all("txtToExeDate").value = "dd/mm/yyyy" ;
				document.all("txtFromExeDate").readOnly = true;
				document.all("txtToExeDate").readOnly = true;
			}
			else
			{
				document.all("txtFromExeDate").readOnly = false;
				document.all("txtToExeDate").readOnly = false;
			}
	}
		
		
		</script>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 98%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlipsHelpList" method="post" runat="server">
				<table>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="104px" CssClass="pageTitle">Inward View</asp:label></TD>
					</TR>
				</table>
				<TABLE id="tblFilter" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="WIDTH: 71px">Instruction</TD>
						<TD style="WIDTH: 211px"><SELECT id="ddlInstType" onchange="ddlInstType_onchange()" style="WIDTH: 191px" name="ddlInstType"
								runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD>Slip No</TD>
						<TD><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="0"
								type="text" maxLength="8" size="4" name="txtSlipNo" runat="server"> <INPUT class="inputText" id="txtSlipNo" style="WIDTH: 108px; HEIGHT: 20px" type="text"
								maxLength="18" size="12" name="txtSlipNo" runat="server"></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 71px">Client Id</TD>
						<TD style="WIDTH: 211px"><INPUT class="inputText" id="txtDpId1" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtDpId2');" maxLength="8" size="5" name="txtDpId1" runat="server">&nbsp;<INPUT class="inputText" id="txtClientId" style="WIDTH: 60px; HEIGHT: 20px" type="text"
								maxLength="8" size="5" name="txtClientId" runat="server"> <INPUT id="hdnInstType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstType"
								runat="server"></TD>
						<TD>Location</TD>
						<TD colSpan="2">
							<INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
								maxLength="15" onchange="ClearDescription('txtLocationName');" size="13" name="txtLocation"
								runat="server">&nbsp; <INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server">&nbsp; <INPUT class="inputtext" id="txtLocationName" style="WIDTH: 158px; HEIGHT: 20px" readOnly
								type="text" maxLength="15" size="21" name="txtLocationName" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 71px">Entry Date</TD>
						<TD style="WIDTH: 211px">
							<INPUT class="inputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp;To
							<INPUT class="inputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
								size="8" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
						<TD colSpan="3">
							<INPUT id="chkavailable" type="checkbox" name="chkavailable" runat="server">Available 
							Slips only&nbsp;&nbsp;&nbsp; Received At HO&nbsp;<SELECT id="lstRcvdAtHo" style="WIDTH: 125px" name="lstRcvdAtHo" runat="server">
								<OPTION value="All" selected>All</OPTION>
								<OPTION value="Y">Received At Ho</OPTION>
								<OPTION value="N">Not Received At Ho</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 71px"></TD>
						<TD style="WIDTH: 211px"></TD>
						<TD colSpan="3">Recpt Mode
							<SELECT id="lstReceiptMode" name="lstInstRcptMode" runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="0">By Hand</OPTION>
								<OPTION value="1">By Fax</OPTION>
								<OPTION value="2">By Branch Fax</OPTION>
								<OPTION value="3">By Courier</OPTION>
								<OPTION value="4">By Scan</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 71px">Exec Date</TD>
						<TD style="WIDTH: 211px">
							<INPUT class="inputText" id="txtFromExeDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromExeDate" runat="server">&nbsp;To
							<INPUT class="inputText" id="txtToExeDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="10" size="8" value="dd/mm/yyyy" name="txtToExeDate" runat="server"></TD>
						<TD colSpan="3">
							<INPUT id="chkLate" accessKey="l" type="checkbox" name="chkLate" runat="server">&nbsp;Late 
							Instructions&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnInstCode" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1"><INPUT id="hdnSlipSeries" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1"><INPUT id="hdnSlipNo" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1">
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearch_onClick();" type="submit" value="Search" name="cmdSearch" runat="server"><%--</TD>--%>
                        <INPUT class="inputButton" id="cmdExport" style="WIDTH: 100px; HEIGHT: 20px" type="submit" value="Export To Excel" name="cmdExport" runat="server"  onclick="return cmdSearch_onClick();">
					</TR>
				</TABLE>
				<BR>
				<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="1">
					<TR>
						<TD><asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"
								accessKey="["></asp:button><asp:button id="CmdPrev" accessKey="," runat="server" Width="20px" CssClass="Inputbutton" Height="20px"
								Text="<" CausesValidation="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" CssClass="Inputbutton" Height="20px"
								Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" CssClass="InputButton" Height="20px"
								Text=">>"></asp:button>&nbsp;
							<asp:label id="lblInstructionDetails" runat="server" Width="378px"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:xml id="XmlInwardSlipDetails" runat="server" TransformSource="css/view_inwardSlip.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

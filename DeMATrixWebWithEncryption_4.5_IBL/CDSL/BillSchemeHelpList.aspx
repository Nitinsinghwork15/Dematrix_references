<%@ Page language="c#" Codebehind="BillSchemeHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BillSchemeHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BranchHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script>
		function cmdSearch_onClick()
		{
			var bDateFilter=true; 

			var fromDate = document.all("txtFromDate").value ;
			var toDate  = document.all("txtToDate").value ;
			
			if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
			{
				
				return true;
			} 
			if(fromDate == "dd/mm/yyyy" &&  toDate !="dd/mm/yyyy" )
			{
				alert("Incorrect From date ");
				return (false);
			}
			if(fromDate != "dd/mm/yyyy" &&  toDate =="dd/mm/yyyy" )
			{
				alert("Incorrect To date ");
				return (false);
			}
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect From date ");
					return (false);
				}
			}
			else
			{
				bDateFilter=false;
				//alert("Please enter Entry On Date Range");
				//return (false);
			}

			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect To date");
					return (false);	
				}
			}
			else
			{
				bDateFilter=false;
				//alert("Please enter Entry On Date Range");
				//return (false);
			}
			if(bDateFilter)
			{		
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than From date");
					return(false);
				}
				else
				{
					
					return true;
				}
				/*
				var DateDiff;
				DateDiff=getDateDiff(fromDate,toDate);  
				if(DateDiff > 7)
				{
				alert("Date difference can not be greater than 7 days");
				return(false);
				}*/
			}
		}
		</script>
	</HEAD>
	<body>
		<form id="BranchHelpList" method="post" runat="server">
			<asp:Label id="lblTitle" runat="server" DESIGNTIMEDRAGDROP="100" Width="198px" CssClass="pagetitle" Font-Size="X-Small">Bill Schemes</asp:Label>
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 432px; BORDER-BOTTOM: black 1px solid" cellSpacing="1" cellPadding="1" border="0">
				<TR>
					<TD style="WIDTH: 231px">Scheme code <INPUT class="inputText" id="txtSchemeCode" style="HEIGHT: 20px" type="text" maxLength="2" name="txtSchemeCode" runat="server"></TD>
					<TD>Scheme <INPUT class="inputText" id="txtScheme" style="HEIGHT: 20px" type="text" maxLength="35" name="txtScheme" runat="server">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 231px">Date From&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputtext" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
					<TD>To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; <INPUT class="inputtext" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 231px">
						<INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="currentpg" runat="server">
						<INPUT id="currentpg" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="currentpg" runat="server"></TD>
					<TD align="right">
						<INPUT class="inputbutton" id="cmdSearch" type="submit" onclick="return cmdSearch_onClick();" style="WIDTH: 90px; HEIGHT: 20px"  value="Search" name="cmdSearch" runat="server" accessKey="E">&nbsp;
					</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" border="0">
				<TR>
					<TD>&nbsp;
						<asp:button id="cmdFirst" runat="server" Width="20px" Text="<<" Visible="False" Height="20px" CssClass="InputButton" accessKey="["></asp:button>
						<asp:button id="cmdPrev" runat="server" Width="20px" Text="<" Visible="False" Height="20px" CssClass="InputButton" accessKey=","></asp:button>
						<asp:label id="lblTotRecs" runat="server" Width="120px"></asp:label>
						<asp:button id="cmdNext" runat="server" Width="20px" Text=">" Visible="False" Height="20px" CssClass="InputButton" accessKey="."></asp:button>
						<asp:button id="cmdLast" runat="server" Width="20px" Text=">>" Visible="False" Height="20px" CssClass="InputButton" accessKey="]"></asp:button>&nbsp;
						<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label></TD>
				</TR>
				<TR>
					<TD>
						<asp:Label id="lblMsg" runat="server" Width="408px"></asp:Label></TD>
				</TR>
				<TR>
					<TD>
						<asp:Xml id="XmlBillSchemes" runat="server" TransformSource="css/BillSchemeHelpList.xslt"></asp:Xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

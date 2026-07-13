<%@ Page language="c#" Codebehind="pledgeInvConfHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.pledgeInvConfHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>pledgeInvConfHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<script>
	function body_onload()
	{
	/*
	var oArg = window.dialogArguments;				
	document.all("hdnBoStatus").value = oArg.BO_STATUS ;					
	document.all("hdnDpStatus").value = oArg.DPM_STATUS;											
	if (document.all("hdnBoStatus").value=="" && document.all("hdnDpStatus").value =="")
		{	
			document.forms("pledgeInstHelpList").submit();							
			document.all("hdnDpStatus").value  = "-1";			
		}		
	*/
	document.all("hdnBoStatus").value = "-1" ;					
	document.all("hdnDpStatus").value = "-1";	
	}		
		</script>
</HEAD>
	<body MS_POSITIONING="GridLayout" onload="body_onload()">
		<form id="pledgeInvConfHelpList" method="post" runat="server">
			<TABLE id="pnlDisplay" style="Z-INDEX: 101; LEFT: 22px; WIDTH: 100%; POSITION: absolute; TOP: 9px"
				cellSpacing="1" cellPadding="1" width="300" border="1">
				<TR>
					<TD style="WIDTH: 136px">Pledge Inst number</TD>
					<TD><INPUT id="txtPldgInstNum" type="text" name="Text1" runat="server" class="inputText" maxLength="14"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Dp Id
					</TD>
					<TD><INPUT id="txtDpId" type="text" name="txtDpId" runat="server" class="inputText" maxLength="8"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px"><INPUT id="hdnBoStatus" style="WIDTH: 34px; HEIGHT: 17px" type="hidden" size="1" name="hdnBoStatus"
							runat="server">&nbsp; <INPUT id="hdnDpStatus" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnDpStatus"
							runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
							runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
							runat="server"></TD>
					<TD id="txtPldgInstNumber"><INPUT id="cmdSearch" type="button" value="Search" name="cmdSearch" runat="server" class="InputButton"></TD>
				</TR>
				<TR>
					<TD colspan="3"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="submit" value="<<" name="cmdFirst" runat="server"><INPUT id="cmdPrev" type="button" value="<" name="cmdPrev" runat="server" class="InputButton"
							style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" disabled>
						<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>
						<INPUT id="cmdNext" type="button" value=">" name="cmdNext" runat="server" class="InputButton"
							style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" disabled><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="submit" value=">>" name="cmdLast" runat="server">
						<asp:label id="lblTotalRecords" runat="server" Width="80px"></asp:label></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">&nbsp;</TD>
					<TD><INPUT id="currentpg" style="WIDTH: 43px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="3"><asp:xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/PledgeInvConfLookup.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

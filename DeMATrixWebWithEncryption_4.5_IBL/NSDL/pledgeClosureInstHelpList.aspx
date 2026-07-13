<%@ Page language="c#" Codebehind="pledgeClosureInstHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.pledgeClosureInstHelpList" Trace="false" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>pledgeClosureInstHelpList</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<script>
	function body_onload()
	{
	//var oArg = window.dialogArguments;			
	//if (oArg != null && typeof(oArg) != "undefined" && typeof(oArg) != "unknown")	
	//{
			
	//document.all("hdnBoStatus").value = oArg.BO_STATUS ;					
	//document.all("hdnDpStatus").value = oArg.DPM_STATUS;														
	//document.all("hdnInstType").value = oArg.InstType;	
	
	/*if (document.all("hdnBoStatus").value=="" && document.all("hdnDpStatus").value =="")
		{	
			document.forms("pledgeClosureInstHelpList").submit();							
			document.all("hdnDpStatus").value  = "-1";						
			alert("in");
		}		
	*/
	//}
	document.all("hdnBoStatus").value ="-1";	
	document.all("hdnDpStatus").value = "-1";														
	}		
		</script>
	</HEAD>
	<body MS_POSITIONING="GridLayout" onload="body_onload()">
		<form id="pledgeClosureInstHelpList" method="post" runat="server">
			<TABLE id="pnlDisplay" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 100%; POSITION: absolute; TOP: 8px"
				cellSpacing="1" cellPadding="1" width="300" border="1">
				<TR>
					<TD colSpan="1" rowSpan="1">Pledge Inst number</TD>
					<TD>
						<INPUT class="inputText" id="txtPldgInstNum" type="text" name="Text1" runat="server" maxLength="14"></TD>
				</TR>
				<TR>
					<TD>Dp Id
					</TD>
					<TD>
						<INPUT class="inputText" id="txtDpId" type="text" name="txtDpId" runat="server" maxLength="8"></TD>
				</TR>
				<TR>
					<TD>
						<INPUT id="hdnBoStatus" style="WIDTH: 34px; HEIGHT: 17px" type="hidden" size="1" name="hdnBoStatus"
							runat="server">&nbsp;&nbsp; <INPUT id="hdnDpStatus" style="WIDTH: 8px; HEIGHT: 22px" type="hidden" size="1" name="hdnDpStatus"
							runat="server">&nbsp;<INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
							runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
							runat="server"></TD>
					<TD id="txtPldgInstNumber">
						<INPUT class="InputButton" id="cmdSearch" type="button" value="Search" name="cmdSearch"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="2"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="submit" value="<<" name="cmdFirst" runat="server"> <INPUT class="InputButton" id="cmdPrev" type="submit" value="<" name="cmdPrev" runat="server"
							style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" disabled>
						<asp:label id="lblPageDetails" runat="server" Width="176px"></asp:label>
						<INPUT class="InputButton" id="cmdNxt" type="submit" value=">" name="cmdNxt" runat="server"
							style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" disabled><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="submit" value=">>" name="cmdLast" runat="server">
						<asp:label id="lblTotalRecords" runat="server" Width="176px"></asp:label></TD>
				</TR>
				<TR>
					<TD>&nbsp; <INPUT id="currentpg" style="WIDTH: 43px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"></TD>
					<TD></TD>
				</TR>
				<TR>
					<TD colSpan="2">
						<asp:xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/PledgeClosureConfInst.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

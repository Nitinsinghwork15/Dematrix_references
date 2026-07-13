<%@ Page language="c#" Codebehind="pledgeInstHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.pledgeInstHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>pledgeInstHelpList</title>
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
	var oArg = window.dialogArguments;			
	if (oArg != null && typeof(oArg) != "undefined" && typeof(oArg) != "unknown")	
	{
	 	 
		//alert("oArg:"+oArg.InstType);
		document.all("hdnInstType").value = oArg.InstType;	
		//alert("hdnInstType:"+document.all("hdnInstType").value);
		//document.all("hdnBoStatus").value = oArg.BO_STATUS ;	
		//document.all("hdnDpStatus").value = oArg.DPM_STATUS;	
		
			
		
	}		
	document.all("hdnBoStatus").value ="-1";	
	document.all("hdnDpStatus").value = "-1";													
	/*if (document.all("hdnBoStatus").value=="" && document.all("hdnDpStatus").value =="")
		{	
			document.forms("pledgeInstHelpList").submit();							
			document.all("hdnDpStatus").value  = "-1";			
		}
	*/	
	}		
		</script>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="pledgeInstHelpList" method="post" runat="server">
			<TABLE id="pnlDisplay" style="Z-INDEX: 101; LEFT: 22px; WIDTH: 100%; POSITION: absolute; TOP: 9px"
				cellSpacing="1" cellPadding="1" width="300" border="1">
				<TR>
					<TD style="WIDTH: 136px">Pledge Inst number</TD>
					<TD><INPUT class="inputText" id="txtPldgInstNum" type="text" name="Text1" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Dp Id
					</TD>
					<TD><INPUT class="inputText" id="txtDpId" type="text" name="txtDpId" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px"><INPUT id="hdnBoStatus" style="WIDTH: 34px; HEIGHT: 17px" type="hidden" size="1" name="hdnBoStatus"
							runat="server">&nbsp; <INPUT id="hdnDpStatus" style="WIDTH: 49px; HEIGHT: 22px" type="hidden" size="2" name="hdnDpStatus"
							runat="server"></TD>
					<TD id="txtPldgInstNumber"><INPUT class="InputButton" id="cmdSearch" type="button" value="Search" name="cmdSearch"
							runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px"><INPUT class="InputButton" id="cmdPrev" type="button" value="<" name="cmdPrev" runat="server">
						<INPUT class="InputButton" id="cmdNxt" type="button" value=">" name="cmdNxt" runat="server"></TD>
					<TD><INPUT id="currentpg" style="WIDTH: 43px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"><INPUT id="hdnInstType" style="WIDTH: 16px; HEIGHT: 17px" type="hidden" size="1" name="hdnInstType"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="3"><asp:xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/PledgeInstLookup.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

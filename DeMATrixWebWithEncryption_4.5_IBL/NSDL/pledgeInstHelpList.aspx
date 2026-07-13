<%@ Page language="c#" Codebehind="pledgeInstHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.pledgeInstHelpList" %>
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
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
		function cmdSearch_onClick()
		{
		/*
			if(document.all("txtPldgInstNum").value == "")
			{
				alert("Please Enter Pledge Number.");
				return false;
			}
			else
			{
				return true;
			}
			*/
			return true;
		}
		function addhandlers(f)
		{
			
			
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtPldgInstNum")
		   		{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				
			}
			return true;
			
		}
	function body_onload()
	{
	var oArg = window.dialogArguments;			
	if (oArg != null && typeof(oArg) != "undefined" && typeof(oArg) != "unknown")	
	{
	 	 
		//alert("oArg:"+oArg.InstType);
		document.all("hdnInstType").value = oArg.InstType;	
		document.all("hdnClosureType").value = oArg.ClosureType;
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
	
	addhandlers(document.all);
	}		
		</script>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="pledgeInstHelpList" method="post" runat="server">
			<TABLE id="pnlDisplay" style="Z-INDEX: 101; LEFT: 22px; WIDTH: 100%; POSITION: absolute; TOP: 9px"
				cellSpacing="1" cellPadding="1" width="300" border="1">
				<TR>
					<TD style="WIDTH: 136px">Pledge Inst number</TD>
					<TD><INPUT class="inputText" id="txtPldgInstNum" type="text" name="txtPldgInstNum" runat="server"
							maxLength="14"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">Dp Id
					</TD>
					<TD><INPUT class="inputText" id="txtDpId" type="text" name="txtDpId" runat="server" maxLength="8"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px"><INPUT id="hdnBoStatus" style="WIDTH: 34px; HEIGHT: 17px" type="hidden" size="1" name="hdnBoStatus"
							runat="server">&nbsp; <INPUT id="hdnDpStatus" style="WIDTH: 16px; HEIGHT: 22px" type="hidden" size="1" name="hdnDpStatus"
							runat="server">&nbsp;<INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
							runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
							runat="server"></TD>
					<TD id="txtPldgInstNumber"><INPUT class="InputButton" id="cmdSearch" type="submit" value="Search" onclick="return cmdSearch_onClick();"
							name="cmdSearch" runat="server"></TD>
				</TR>
				<TR>
					<TD colspan="2"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="InputButton" id="cmdPrev" type="button" value="<" name="cmdPrev" runat="server"
							style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" disabled>&nbsp;
						<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>
						<INPUT class="InputButton" id="cmdNxt" type="button" value=">" name="cmdNxt" runat="server"
							style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px" disabled><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value=">>" name="cmdLast" runat="server">&nbsp;
						<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 136px">&nbsp;</TD>
					<td>
						<INPUT id="currentpg" style="WIDTH: 43px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"><INPUT id="hdnInstType" style="WIDTH: 16px; HEIGHT: 17px" type="hidden" size="1" name="hdnInstType"
							runat="server"><INPUT id="hdnClosureType" style="WIDTH: 16px; HEIGHT: 17px" type="hidden" size="1" name="hdnClosureType"
							runat="server"></td>
				</TR>
				<TR>
					<TD colSpan="3"><asp:xml id="XmlPledgeInstLookup" runat="server" TransformSource="css/PledgeInstLookup.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

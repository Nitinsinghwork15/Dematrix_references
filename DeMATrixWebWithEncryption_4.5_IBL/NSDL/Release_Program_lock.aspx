<%@ Page language="c#" Codebehind="Release_Program_lock.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Release_Program_lock" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>LocationSlipBooks</title>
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
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="LocationSlipBooks" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Size="X-Small" Font-Bold="True" CssClass="pagetitle">Release Program Lock</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="clsErrMsg" Width="188px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					width="100%" runat="server">
					<TR>
						<TD style="WIDTH: 62px" align="left">User ID</TD>
						<TD style="WIDTH: 79px" align="left"><INPUT class="InputText" id="txtUserId" style="WIDTH: 88px; HEIGHT: 20px" maxLength="8"
								size="9" name="txtUserId" runat="server"></TD>
						<TD style="WIDTH: 20px" align="left"><BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSaveBtn" type="button">...</BUTTON></TD>
						<TD align="left" colSpan="3">&nbsp;
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 62px" align="left">Date&nbsp;From</TD>
						<TD style="WIDTH: 79px"><INPUT class="InputText" id="txtSearchFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
								value="dd/mm/yyyy" name="txtSearchFromDate" runat="server"></TD>
						<TD style="WIDTH: 20px" align="left">To</TD>
						<TD style="WIDTH: 92px" align="left">&nbsp;<INPUT class="InputText" id="txtSearchToDate" style="WIDTH: 86px; HEIGHT: 20px" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtSearchToDate" runat="server"></TD>
						<TD align="left"><asp:checkbox id="chkMode" runat="server" Font-Size="XX-Small" Width="56px" Font-Names="Times New Roman"
								Text="Locked"></asp:checkbox></TD>
						<TD align="right"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 62px; HEIGHT: 23px" align="left"></TD>
						<TD style="WIDTH: 79px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 20px; HEIGHT: 23px" align="left"></TD>
						<TD style="WIDTH: 92px; HEIGHT: 23px" align="left">&nbsp; <INPUT id="hdnUserId" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnProgram" style="WIDTH: 12px; HEIGHT: 19px" type="hidden" size="1" name="hdnProgram"
								runat="server"></TD>
						<TD style="HEIGHT: 23px" align="right" colSpan="2"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
								type="submit" value="Search" name="cmdSearch" runat="server">
							<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
								onclick="ClearFilter()" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 17px" align="left" colSpan="6">
							<asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Text="<<"
								Height="20px"></asp:button>
							<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Text="<"
								Height="20px"></asp:button>&nbsp; Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Text=">"
								Height="20px" DESIGNTIMEDRAGDROP="61"></asp:button>
							<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Text=">>"
								Height="20px"></asp:button></TD>
					</TR>
					<TR>
						<TD align="left" colSpan="6"><asp:xml id="xmlLocationSlipBooks" runat="server" TransformSource="css/ReleaseprogramLock.xslt"></asp:xml></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><BUTTON class="InputButton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" disabled name="cmdRelease"
								type="submit" runat="server" onclick="return Chk_Selection();" value="Save">Process</BUTTON></TD>
					</TR>
				</TABLE>
			</form>
			<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\Help_Slip_inventory.htm"
				name="hdnHelpFileName">
			<SCRIPT>
	
	function ClearFilter()
	{
	document.all("txtUserId").value="";
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
	document.all("txtSearchToDate").value="dd/mm/yyyy";
	}
	
	function Chk_Selection()
	{
	 if(document.all("hdnProgram").value=="")
	  {
		alert("Please Select Records To Process");
		return false;
	  }
	  else
	    return true;
	}
function cmdSearchUsers_onclick()
{
	var sUserId;
	sUserId = document.all("hdnUserId").value;
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtUserId").value=retVal.UserId;
}

////


function ShowErros(sErrors)
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
	}

function HideErrors()
{

		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		}
	}
	

function addhandlers(f)
{
	try{document.all("ddlInstType").focus();} 
	catch(e){}
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtUserId")
        {        
        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
        else if (e.name == "txtSearchFromDate" ||
					e.name == "txtSearchToDate")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
}

			</SCRIPT>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>

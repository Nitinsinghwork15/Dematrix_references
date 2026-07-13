<%@ Page language="c#" Codebehind="BlockUnusedSlips.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BlockUnusedSlips" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>BlockUnusedSlips</title>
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
		<script>
		function IsSlipSelected()
		{
			var chkFlag = 0;
			var Flag=false;
			var strMsg="";
			for(var i = 0; i < document.getElementsByName("chkBlockSlip").length; i++)
			{
				if(document.getElementsByName("chkBlockSlip").item(i).checked)
				{
					chkFlag = 1;
					break;
				}	
			}
			if(chkFlag == 0)
			{
				strMsg += "Please select Slip No(s) to be blocked \n" ;
				Flag=true	
			}
			if (document.getElementById("txtRemarks").value=="")
			{
				strMsg +="Missing remarks.\n";
				Flag=true;
			}
			if(document.getElementById("ddlDISCacellation").value== -1)
			{
				strMsg += "Please Select DIS Cancellation Reason \n";			
			    Flag=true;
			}
			if(Flag)
			{
				alert(strMsg);
				return false;
			}
				return true;
		}
		function cmdSearch_Click()
		{
			if(document.all("txtClientId").value.length != 8)
			{
				alert("Please enter 8 digit Client Id");
				return false;
				
			}
			
			return true;
		}
		function cmdClearOnclick()
		{
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("txtClientId").value = "";
			document.all("txtRemarks").value = "";
			
		}
			function addhandlers(f)
			{
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];      
					
					if (e.name == "txtClientId" )
					{        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
					}
					else
					{
						e.onkeypress = new Function ("eventHandler('STRING')");	
					} 
				}
			}
			
		function SelectAll()
		{
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkBlockSlip')
				{
					e.checked=document.all("chkSelectAll").checked;
					
				}
			}
		}		
		
		function cmdSearchClient_OnClick()
		{ 
			var oArg = new Object();
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal !=null)
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			
		}
		</script>
</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all)">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97.41%; POSITION: absolute; TOP: 5px; HEIGHT: 145px">
			<form id="frmBlockUnusedSlips" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TR>
						<TD colSpan="5">
							<TABLE width="100%">
								<TR>
									<TD>
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lbltitle" runat="server" Width="375px" CssClass="pagetitle">Block Unused Slips</asp:label></STRONG></FONT></DIV>
									</TD>
								</TR>
							</TABLE>
							<asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
					</TR>
					<tr>
						<td style="WIDTH: 70px">Instruction
						</td>
						<td style="WIDTH: 234px"><SELECT id="lstInstructionCode" style="WIDTH: 211px" name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT>
						</td>
						<td style="WIDTH: 106px">Client&nbsp;ID
						</td>
						<td colSpan="2"><INPUT class="InputText" id="txtClientDPID" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
								maxLength="8" size="5" name="txtClientDPID" runat="server" Height="20px" disabled><INPUT class="inputtext" id="txtClientId" onblur="addZerosToLeft(this)" style="WIDTH: 80px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtClientId" runat="server"> <INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick()"
								type="button" value="..." name="cmdFromSearchClient">
						</td>
					</tr>
					<tr>
									<td style="WIDTH: 145px">DIS Cancellation Reason</td>
									<td colspan=4><asp:DropDownList ID=ddlDISCacellation  CssClass=InputSelect Runat=server></asp:DropDownList></td>
									
					</tr>
					<tr>
						<td style="WIDTH: 70px">Remarks
						</td>
						<td style="WIDTH: 441px" colSpan="3"><INPUT class="inputtext" id="txtRemarks" style="WIDTH: 432px; HEIGHT: 20px" type="text"
								maxLength="50" size="66" name="txtRemarks" runat="server">
						</td>
						<td><INPUT class="inputButton" id="cmdSearch" accesskey="E" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSearch_Click();"
								type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear">
						</td>
						
					</tr>
					
					<TR>
						<TD style="HEIGHT: 26px" colSpan="5">
<asp:button id=cmdFirst accessKey="[" designtimesp="51626" runat="server" CssClass="InputButton" Width="24px" Height="18px" Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="," runat="server" Width="24px" CssClass="Inputbutton" Height="18px"
								Text="<" CausesValidation="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" Width="26px" CssClass="Inputbutton" Height="18px"
								Text=">" CausesValidation="False"></asp:button>
<asp:button id=cmdLast accessKey="]" designtimesp="51670" runat="server" CssClass="InputButton" Width="23px" Height="18px" Text=">>"></asp:button><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnClientId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="hdnClientId"
								runat="server"></TD>
					</TR>
					<TR id="trNoRecords" runat="server">
						<TD id="tdNoRecords" style="HEIGHT: 26px" colSpan="5" runat="server">
							<asp:Label id="lblNoRecords" runat="server" Width="128px" ForeColor="Red" Height="18px" Font-Size="X-Small">No Records Found</asp:Label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 26px" colSpan="5">
							<div id="dUnusedSlips" style="HEIGHT: 70px"><asp:xml id="xmlUnusedSlips" runat="server" TransformSource="css/BlockInstSlips.xslt"></asp:xml></div>
						</TD>
					</TR>
					<TR>
						<td align="right" colSpan="5"><INPUT class="inputButton" id="cmdBlock" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								type="submit" value="Block Slips" onclick="return IsSlipSelected();" name="cmdBlock" runat="server">
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

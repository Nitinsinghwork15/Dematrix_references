<%@ Page language="c#" Codebehind="frmClientWithoutStatement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmClientWithoutStatement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmClientWithoutStatement</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script>
				
		function addhandlers(f)
		{
            for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClientId")					 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else if (e.name == "txtReason" )
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
			} 
			return true ;
		}
	   function cmdSearchClients_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
			if(retVal != null)
			{	
				document.all("txtClientId").value=retVal.ClientId; 
			}
		}
			
	   function ValidateInputForm()
		{
		   var sErrors="";
		   if(document.all("txtClientId").value.length!=0)
			   {
				  if(document.all("txtClientId").value.length < 8)
				  {
					sErrors = sErrors + "Enter Eight digit Client Id\n";
				  }
			   }
		   if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
			else
			{
			return true;
			}
		}
		
		
	function cmdClear_onClick()
	{
			document.all("txtClientId").value="";
			document.all("txtHolderNameLike").value="";
			document.all("txtShortName").value="";
			document.all("txtAddressLike").value="";
			document.all("txtReason").value="";
			document.all("cboStatus").selectedIndex=0;
			
	}
	function chkModNo_onclick(mChkBoxCtrl)
		{
			var BillableFlagValue = "";
			if(mChkBoxCtrl.checked)
				BillableFlagValue = mChkBoxCtrl.value + "~M";
			else
				BillableFlagValue = mChkBoxCtrl.value + "~U";

			document.all("chkMod"+mChkBoxCtrl.value).value = BillableFlagValue;
			document.all("chkMod"+mChkBoxCtrl.value).title = BillableFlagValue;
		}
	function SelectAll()
	{		
		for (var i=0;i<document.all.length;i++)
		 {	
			var e=document.all(i);
			if (e.name =='chkModNo')
				{
				    e.checked=document.all("chkSelectAll").checked;
					chkModNo_onclick(e);
				}
		}
	}
	function IsExcludeSelected()
	{
		var chkFlag = 0;
		for(var i = 0; i < document.getElementsByName("chkSkip").length; i++)
		  {
			 if(document.getElementsByName("chkSkip").item(i).checked)
				 {
				   chkFlag = 1;
				   break;
				 }
			}
				
			if(chkFlag == 0)
			{
				alert("Please select Record(s) to be Skipped.");
				return false;	
			}
			    return true;
		   
	}
			
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="frmClientWithoutStatement" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 728px; HEIGHT: 272px" cellSpacing="0" cellPadding="0"
					width="728" border="0">
					<TBODY>
						<TR>
							<TD style="HEIGHT: 19px" colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="536px" CssClass="pagetitle" Font-Size="X-Small"
									Font-Bold="True">Marking of Clients To Exclude Bill Cum Transaction Statement Printing</asp:label></TD>
						</TR>
						<TR>
							<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
						</TR>
						<TR>
							<TD vAlign="top">
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
									cellSpacing="0" cellPadding="0" width="100%" border="0">
									<TR>
										<TD>Client Id</TD>
										<TD><INPUT class="InputText" id="txtClientId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="1"
												type="text" maxLength="8" size="12" name="txtClientId" runat="server" Height="20px"
												Width="138px"> <INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_onclick();"
												tabIndex="2" type="button" value="..." name="cmdSearchClients">&nbsp;
										</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
									</TR>
									<TR>
										<TD>
											Holder Name Like</TD>
										<TD><INPUT class="InputText" id="txtHolderNameLike" style="WIDTH: 232px; HEIGHT: 20px" type="text"
												maxLength="100" size="33" name="txtHolderNameLike" runat="server" Height="20px" Width="138px"
												tabIndex="3">
										</TD>
										<TD>Short Name Like</TD>
										<TD><INPUT class="InputText" id="txtShortName" style="WIDTH: 132px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="16" size="16" name="txtShortName" runat="server" Width="138px"
												Height="20px"></TD>
									</TR>
									<TR>
										<TD>
											Address Like&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtAddressLike" style="WIDTH: 232px; HEIGHT: 20px" tabIndex="5"
												type="text" maxLength="50" size="33" name="txtAddressLike" runat="server" Height="20px"
												Width="138px"></TD>
										<TD>Status</TD>
										<TD><SELECT id="cboStatus" style="WIDTH: 132px" tabIndex="6" name="cboStatus" runat="server">
												<OPTION value="ALL" selected>ALL</OPTION>
												<OPTION value="M">Mark</OPTION>
												<OPTION value="U">Unmark</OPTION>
											</SELECT></TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateInputForm();"
												tabIndex="7" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
												onclick="cmdClear_onClick();" tabIndex="8" type="button" value="Clear" name="cmdClear"></TD>
									</TR>
								</TABLE>
								<TABLE id="Table3" width="100%" runat="server">
									<TR>
										<TD colSpan="2"><asp:button id="cmdFirst" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<<"
												tabIndex="9"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<"
												tabIndex="10"></asp:button>&nbsp;Page
											<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>of
											<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>
											<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">"
												tabIndex="11"></asp:button>
											<asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"
												tabIndex="12"></asp:button><INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="currentpg"
												runat="server">
											<asp:label id="lblTotalRecords" runat="server" Width="176px"></asp:label></TD>
									</TR>
									<TR>
										<TD colSpan="2">
											<asp:xml id="XmlClientWithoutStatement" runat="server" TransformSource="css/ClientWithoutstatement.xslt"></asp:xml></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 357px">Reason For Exclude<INPUT class="inputText" id="txtReason" style="WIDTH: 216px; HEIGHT: 20px" tabIndex="13"
												type="text" maxLength="255" size="30" name="txtReason" runat="server"><FONT color="red"></FONT>
										</TD>
										<TD align="right"><INPUT class="inputButton" id="CmdSubmit" style="WIDTH: 74px; HEIGHT: 20px" onclick="return IsExcludeSelected();"
												tabIndex="14" type="submit" value="Submit" name="CmdSubmit" runat="server"></TD>
									</TR>
								</TABLE>
			</form>
			</TD></TR></TBODY></TABLE></DIV>
	</body>
</HTML>

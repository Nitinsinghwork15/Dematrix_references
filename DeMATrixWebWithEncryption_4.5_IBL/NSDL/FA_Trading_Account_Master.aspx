<%@ Page language="c#" Codebehind="FA_Trading_Account_Master.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FA_Trading_Account_Master" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FA_Trading_Account_Master</title>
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
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
				
		function addhandlers(f)
		{
            for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtClientCd" || e.name == "txtClientId")					 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else if(e.name == "txtTradingName" || e.name == "txtTradingCdName")
				{
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				}
			} 
			return true ;
		}
		
		
		function TradingId_onKeypress(str)
		{
			var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
			
			if (str.length >= sTradingIdLen )
			{
				return false;
			}
		}
		function cmdCancel_onclick()
			{	
			if(document.all("cmdUpdate").style.display == "inline")
			{
			document.all("cmdDelete").style.display = "inline";
			document.all("cmdModify").style.display="inline";	
					
			}
			else
			{
			}
			document.all("cmdUpdate").style.display="none";	
			document.all("cmdCancel").style.display="none";	
			document.all("cmdSave").style.display = "none";		
			document.all("cmdNew").style.display = "inline";
			document.all("txtClientId").disabled   = true ;
			document.all("txtTradingId").disabled   = true ;
			document.all("txtTradingName").disabled   = true ;		
			document.all("chkExTradingId").disabled = true ;	
			document.all("chkThirdParty").disabled = true ;
			document.all("cmdSearchClients").disabled   = true ;
			document.all("chkIgnoreSBOSSTradingId").disabled   = true ;				
			}
			
		
		function cmdSearchClients_onclick() 
			{
				var retVal;
				retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
				if(retVal != null)
				{	
				document.all("txtClientId").value=retVal.ClientId; 
				document.all("txtClientName").value=retVal.ShortName;
				document.all("txtTradingId").focus();
				}
			}
			
			function cmdShowHistory_onClick()	
			{
				var sClientCd = trim(document.all("txtClientId").value);
			
				if(sClientCd== "")
				{
					alert("Please specify Client Id");
					return ;
				}
				var oArg = new Object();
				oArg.ClientID = sClientCd;
				var retVal; 
				retVal = window.showModalDialog("FA_Trading_Account_Master_History.aspx?CLIENT_ID="+sClientCd,oArg,"dialogWidth:600px;dialogHeight:500px"); 
				
			}
	
	
	function cmdNew_onClick()
		{
			document.getElementById("lblMessage").innerText="";
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			document.all("txtTradingId").value="";
			document.all("txtTradingName").value="";
			document.all("chkExTradingId").checked=false;
			document.all("chkThirdParty").checked=false;
			document.all("chkIgnoreSBOSSTradingId").checked  = false ;						
			document.all("cmdSave").style.display="inline";
			document.all("cmdNew").style.display="none";
			document.all("cmdCancel").style.display="inline";
			document.all("cmdUpdate").style.display="none";
			document.all("cmdDelete").style.display="none";
			document.all("cmdModify").style.display="none";
			//document.all("txtAccountCd").readOnly=false;
			document.all("txtClientId").disabled   = false ;
			document.all("txtClientName").disabled   = false ;
			document.all("txtTradingId").disabled   = false ;
			document.all("txtTradingName").disabled   = false ;		
			document.all("chkExTradingId").disabled = false ;			
			document.all("chkThirdParty").disabled = false ;
			document.all("chkIgnoreSBOSSTradingId").disabled   = false ;						
			document.all("cmdSearchClients").disabled = false ;
			document.all("txtClientId").focus();
			document.all("cmdShowHistory").style.display="none";
			return false;
		}
	
	function cmdModify_onclick()
		{	
			document.all("cmdDelete").style.display = "inline";
			document.all("cmdSave").style.display = "none";		
			document.all("cmdUpdate").style.display="inline";		
			document.all("cmdCancel").style.display="inline";			
			document.all("cmdModify").style.display="none";	
			document.all("txtClientId").disabled   = false ;
			document.all("txtClientName").disabled   = false ;
			document.all("txtTradingId").disabled   = false ;
			document.all("txtTradingName").disabled   = false ;		
			document.all("chkExTradingId").disabled = false ;			
			document.all("chkThirdParty").disabled = false ;
			document.all("chkIgnoreSBOSSTradingId").disabled   = false ;									
			document.all("cmdSearchClients").disabled = false ;
			document.all("cmdNew").style.display = "none";
			document.all("txtClientId").focus();	
		}
	function ValidateInputForm()
		{
		var sErrorControl= new Array(5); 

		var sErrors="";
		if(document.all("txtClientId").value.length==0)
		{
		sErrors = sErrors + "Enter Client Code\n";
		sErrorControl[0]="txtClientId";
			
		}
		else if(document.all("txtClientId").value.length < 8)
		{
			sErrors = sErrors + "Enter Eight digit Client Code\n";
			sErrorControl[0]="txtClientId";
		}	
		if(document.all("txtTradingId").value.length==0)
			sErrors = sErrors  + "Enter Trading Id\n";
			sErrorControl[1]="txtTradingId";
		if(document.all("txtTradingName").value.length==0)
			sErrors = sErrors + "Enter Trading Name\n";
			sErrorControl[2]="txtTradingName";
			document.all("txtTradingName").focus();

		if(sErrors.length!=0)
			{
			alert(sErrors);
			if(sErrorControl[0]== "txtClientId")
			document.all("txtClientId").focus();
			else if(sErrorControl[1]== "txtTradingId")
			document.all("txtTradingId").focus();
			else if(sErrorControl[2]== "txtTradingName")
			document.all("txtTradingName").focus();
			return false;
			}
			else
			{
			return true;
			}

		}
		
		function cmddelete_onClick()
		{
		
		 if (window.confirm("Do you want to delete record"))
		   return true;
		  else
		  return false; 
		} 
	function cmdClear_onClick()
	{
		document.all("txtClientCd").value="";
		document.all("txtTradingCd").value="";
		document.all("txtTradingCdName").value="";
	}
	
	function body_onLoad()
	{
		document.all("cmdShowHistory").style.display="none";
		var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
		document.all("txtTradingId").maxLength=sTradingIdLen; 
	}
	function ClearDescription()
	{
		document.all("txtClientName").value="";
	}
			
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all); body_onLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" style="WIDTH: 728px; HEIGHT: 286px" cellSpacing="0" cellPadding="0"
					width="728" border="0">
					<TR>
						<TD style="HEIGHT: 19px" colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Assign Trading Account</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" border="0">
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 25px">Client Id</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 69px; HEIGHT: 20px" disabled tabIndex="1"
											type="text" maxLength="8" onchange="ClearDescription(); GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientId').value,'txtClientName');"
											size="6" name="txtClientId" runat="server" Height="20px" Width="138px"> <INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" disabled
											onclick="cmdSearchClients_onclick();" tabIndex="2" type="button" value="..." name="cmdSearchClients">
										<INPUT id="txtOldClientId" type="hidden" name="txtOldClientId" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 23px">Client Name</TD>
									<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtClientName" style="WIDTH: 243px; HEIGHT: 20px" disabled
											readOnly type="text" maxLength="16" size="35" name="txtClientName" runat="server" Height="20px" Width="138px">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 28px">Trading Id</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" onkeypress="return TradingId_onKeypress(this.value);" id="txtTradingId"
											style="WIDTH: 70px; HEIGHT: 20px" disabled tabIndex="3" type="text" maxLength="10" size="6" name="txtTradingId"
											runat="server" Height="20px" Width="138px">
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Trading Name&nbsp;</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtTradingName" style="WIDTH: 243px; HEIGHT: 20px" disabled
											tabIndex="4" type="text" maxLength="55" size="34" name="txtTradingName" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Location</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtLocation" style="WIDTH: 112px; HEIGHT: 20px" disabled tabIndex="1"
											type="text" maxLength="12" size="13" name="txtLocation" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Balance</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtBalance" style="WIDTH: 112px; HEIGHT: 20px" disabled tabIndex="1"
											type="text" maxLength="12" size="13" name="txtBalance" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Last Traded Date</TD>
									<TD style="HEIGHT: 23px"><INPUT class="inputText" id="txtLastTradedDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											disabled tabIndex="9" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtLastTradedDate" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px">Status</TD>
									<TD style="HEIGHT: 23px"><INPUT class="InputText" id="txtStatus" style="WIDTH: 112px; HEIGHT: 20px" disabled tabIndex="1"
											type="text" maxLength="12" size="13" name="txtStatus" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px"></TD>
									<TD style="HEIGHT: 23px"><asp:checkbox id="chkExTradingId" tabIndex="5" runat="server" Height="20px" Checked="True" Text="Exclude Trading Id"></asp:checkbox></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 23px"></TD>
									<TD style="HEIGHT: 23px"><asp:checkbox id="chkThirdParty" tabIndex="6" runat="server" Height="20px" Checked="False" Text="Third Party Trading Account"></asp:checkbox></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 78px; HEIGHT: 19px"></TD>
									<TD style="HEIGHT: 23px"><asp:checkbox id="chkIgnoreSBOSSTradingId" tabIndex="6" runat="server" Height="20px" Checked="False"
											Text="Ignore SBOSS Trading Id"></asp:checkbox></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 19px" align="right" colSpan="2">&nbsp;<INPUT class="inputButton" id="cmdShowHistory" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdShowHistory_onClick();"
											type="button" value="History" name="cmdShowHistory">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="U" onclick="return ValidateInputForm();" tabIndex="6" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
											onclick="cmdNew_onClick();" tabIndex="10" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="inputButton" id="cmdSave" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="S" onclick="return ValidateInputForm();" tabIndex="5" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="d" onclick="return cmddelete_onClick();" tabIndex="7" type="submit" value="Delete" name="cmdDelete" runat="server">&nbsp;<INPUT class="inputButton" id="cmdModify" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="M" onclick="cmdModify_onclick();" tabIndex="12" type="button" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancel" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											accessKey="X" onclick="cmdCancel_onclick();" tabIndex="8" type="button" value="Cancel" name="Button3" runat="server"></TD>
								</TR>
								<TR>
								</TR>
							</TABLE>
							<div style="POSITION: relative"></div>
						</TD>
						<TD vAlign="top">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 392px; BORDER-BOTTOM: 1px solid; HEIGHT: 200px"
								cellSpacing="1" cellPadding="1" width="392" border="1">
								<TR>
									<TD style="HEIGHT: 22px" colSpan="1">Client Id</TD>
									<TD style="HEIGHT: 22px" colSpan="4"><INPUT class="InputText" id="txtClientCd" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="9"
											type="text" maxLength="8" name="txtClientId" runat="server" Height="20px" Width="138px">&nbsp;&nbsp; 
										Trading Id&nbsp; <INPUT class="InputText" id="txtTradingCd" style="WIDTH: 69px; HEIGHT: 20px" tabIndex="10"
											type="text" maxLength="10" onkeypress="return TradingId_onKeypress(this.value);" name="txtTradingId" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px" colSpan="1">Trading Name</TD>
									<td style="HEIGHT: 24px" colSpan="4"><INPUT class="InputText" id="txtTradingCdName" style="WIDTH: 172px; HEIGHT: 20px" tabIndex="11"
											type="text" maxLength="55" size="23" name="txtTradingCdName" runat="server" Height="20px" Width="138px"></td>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px"></TD>
									<TD style="HEIGHT: 24px" colSpan="4"><asp:checkbox id="chkException" tabIndex="6" runat="server" Height="20px" Width="164px" Checked="False"
											Text="Exceptional Trading Ids" ToolTip="Same Trading Id for multiple clients"></asp:checkbox></TD>
								</TR>
								<tr>
									<td style="HEIGHT: 22px" colSpan="1"></td>
									<td style="HEIGHT: 22px" align="right" colSpan="4"><asp:button id="cmdSearch" accessKey="E" tabIndex="12" runat="server" Height="20px" Width="80px"
											CssClass="inputButton" Text="Search"></asp:button>&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClear_onClick();" tabIndex="13" type="button" value="Clear" name="cmdClear">&nbsp;</td>
								</tr>
								<TR>
									<TD vAlign="top" colSpan="5"><asp:button id="cmdFirst" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<"
											Visible="False"></asp:button>Page
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>of
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;<asp:button id="cmdNext" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">"
											Visible="False"></asp:button>
										<asp:button id="cmdLast" runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">>"
											Visible="False"></asp:button>&nbsp; <INPUT id="hdnLastPage" style="WIDTH: 48px; HEIGHT: 19px" type="hidden" size="2" name="currentpg"
											runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="176px"></asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="5"><asp:xml id="XmlTradingAccountDetails" runat="server" TransformSource="css/FA_TraderClients.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

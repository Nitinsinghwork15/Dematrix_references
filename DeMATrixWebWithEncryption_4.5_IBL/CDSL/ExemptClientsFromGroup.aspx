<%@ Page language="c#" Codebehind="ExemptClientsFromGroup.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.ExemptClientsFromGroup" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>ExemptClientsFromGroup</title>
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
	
	function body_onload()
	{	addhandlers(document.all);
		InitializeMenuArea();			
		var genericMask  = "~!@#$%^&*_()\\'{}<>[]-?+=|/\""; 		
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
	}
	
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
	      
			if (e.name == "txtClientId" ) 
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')");	
			}  		
		}
	 	return true ;
	}
	
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientId").value  = retVal.ClientId.substring(8,16);
			document.all("txtClientName").value= retVal.FirstHolderName;
		}
		
		function ClearDetails()
		{
			document.all("txtClientId").value="";
			document.all("txtClientName").value="";
			document.all("RemoveExempt").disabled = true;
		}
		function ExemptOnClick()
		{
			
			if(document.all("txtClientId").value == "")
			{
				alert("Enter Client Id.");
				return false;
			}
		   else if(document.all("txtClientId").value != "")
			{
				if(document.all("txtClientId").value.length < 8)
				{
				alert("Invalid Client Id.");
				return false;
				}
			}
			
			return true;
		}
		function RemoveExemptionOnClick()
		{
			var ClientId= document.all("txtDPId").value + document.all("txtClientId").value;
			if(ClientId == "")
			{
				alert("Select Client for Exemption.");
				return false;
			}
			var retflag =confirm("Do You want to Remove Exemption for Client " + ClientId + "?");
			if(retflag)
			{
				return true;
			}
			else
			{
			return false;
			}
		}
		function txtClientId_onChange()
		{
			document.all("txtClientName").value="";
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtClientName,null,null')
	
		}
		</script>
		<!-- MS_POSITIONING="GridLayout"-->
	</HEAD>
	<body onload="body_onload();">
		<form id="ExemptClientsFromGroup" method="post" runat="server">
			<TABLE id="pnlMain" style="Z-INDEX: 101; LEFT: 40px; WIDTH: 544px; POSITION: absolute; TOP: 8px; HEIGHT: 160px"
				cellSpacing="0" cellPadding="0" width="544" border="0">
				<TR>
					<TD vAlign="top" align="left" width="50%" style="HEIGHT: 191px">
						<asp:label id="lblTitle" runat="server" Width="328px" Height="20px" CssClass="pagetitle" Font-Size="X-Small"
							Font-Bold="True">Exempted Client Details</asp:label>
						<TABLE id="pnlAddnew" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 128px"
							cellSpacing="1" cellPadding="1" border="1" runat="server" width="100%">
							<TR>
								<TD style="WIDTH: 97px; HEIGHT: 16px" colSpan="2">
									<asp:Label id="lblMessage" runat="server" Width="488px" ForeColor="Red"></asp:Label></TD>
							</TR>
							<TR>
								<TD style="WIDTH: 97px; HEIGHT: 16px">
									Client &nbsp;Id
								</TD>
								<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 64px; HEIGHT: 20px" readOnly type="text"
										maxLength="8" size="5" name="txtDPId" runat="server" Height="20px" Width="138px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 64px; HEIGHT: 20px" type="text"
										onchange="txtClientId_onChange();addZerosToLeft(this);" maxLength="8" name="txtClientId" runat="server" tabIndex="0" size="5">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSourceClient_Onclick();"
										type="button" tabIndex="0">...</BUTTON>
									<asp:label id="Label2" runat="server" ForeColor="Red">*</asp:label><INPUT class="InputText" id="txtClientName" style="WIDTH: 272px; HEIGHT: 20px" tabIndex="0"
										readOnly type="text" maxLength="135" size="40" name="txtClientName" runat="server"></TD>
							</TR>
							<TR>
								<TD style="WIDTH: 97px; HEIGHT: 16px">
									<asp:button id="csCmdNext" accessKey="." runat="server" Visible="False" Width="20px" Height="20px"
										CssClass="InputButton" Text=">" BorderStyle="Solid"></asp:button>
									<asp:button id="csCmdPrev" accessKey="," runat="server" Visible="False" Width="20px" Height="20px"
										CssClass="InputButton" Text="<"></asp:button></TD>
								<TD style="HEIGHT: 18px" align="right"><INPUT id="csHdnCurrentpg" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
										runat="server"><INPUT id="currentpg" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" value="1"
										name="currentpg" runat="server"><INPUT id="hdnUserList" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
										runat="server">&nbsp;<INPUT class="inputButton" id="cmdExempt" style="WIDTH: 90px; HEIGHT: 20px" accessKey="N"
										onclick="return ExemptOnClick();" type="submit" value="Exempt" runat="server" tabIndex="0">&nbsp;<INPUT class="inputButton" id="RemoveExempt" style="WIDTH: 106px; HEIGHT: 20px" accessKey="R"
										onclick="return RemoveExemptionOnClick();" type="submit" value="Remove Exempt" name="Button2" runat="server" disabled tabIndex="0">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
										onclick="ClearDetails()" type="button" value="Clear" name="Submit1" tabIndex="0"></TD>
							</TR>
							<TR>
								<TD align="right" colSpan="2">
									<asp:xml id="XmlExemptClients" runat="server" TransformSource="css/ExemptedClients.xslt"></asp:xml>&nbsp;&nbsp;</TD>
							</TR>
						</TABLE>
						<P>&nbsp;</P>
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="LockinIdHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.LockinIdHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>LockinIdHelpList</title>
<meta name=GENERATOR content="Microsoft Visual Studio .NET 7.1">
<meta name=CODE_LANGUAGE content=C#>
<meta name=vs_defaultClientScript content=JavaScript>
<meta name=vs_targetSchema content=http://schemas.microsoft.com/intellisense/ie5><LINK rel=stylesheet type=text/css href="../CDSL/css/eDPBOSS.css" ><LINK rel=stylesheet type=text/css href="css/menu.css" ><LINK rel=stylesheet type=text/css href="css/tabsheet.css" >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>

function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
	         
			// numbers  
	        
			if (e.name == "txtClientId" ||
				e.name == "txtLockInReasonCode"
        		)
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}
			else if (e.name == "txtSearchIsinNo")
			{   
				e.onkeypress = new Function ("eventHandler('ISIN')") ;	
			}        
			}      
			return true ;
	}
		function GetClientId()
		{
			var oArgrequest = window.dialogArguments;
			if(oArgrequest.DPId!="")
				{
					var DPId = oArgrequest.DPId;
					if(document.all("hdnDPId").value=="")
					{
						document.all("hdnDPId").value=DPId;
						document.all("txtDPId").value=DPId;
						document.forms("LockinIdHelpList").submit();
					}
					var ClientId = oArgrequest.ClientId;
					if(document.all("hdnClientId").value=="")
					{
						document.all("hdnClientId").value=DPId+ClientId;
						document.all("txtClientId").value=ClientId;
						document.forms("LockinIdHelpList").submit();
					}
				}
			if(oArgrequest.ISIN!="")
				{
					var ISIN = oArgrequest.ISIN;
					if(document.all("hdnISIN").value=="")
					{
						document.all("hdnISIN").value=ISIN;
						document.all("txtSearchIsinNo").value=ISIN;
						document.forms("LockinIdHelpList").submit();
					}
				}
			if(oArgrequest.LockReasonCode!=0)
				{
					var LockReasonCode = oArgrequest.LockReasonCode;
					if(document.all("hdnLockInReasonCode").value=="")
					{
						document.all("hdnLockInReasonCode").value=LockReasonCode;
						document.all("txtLockInReasonCode").value=LockReasonCode;
						document.forms("LockinIdHelpList").submit();
					}
				}
		}
		
		</script>
</HEAD>
<body onload=GetClientId();addhandlers(document.all);>
<form id=LockinIdHelpList method=post runat="server">
<TABLE id=Table1 border=1 cellSpacing=0 cellPadding=0 width="100%">
  <TR>
    <TD style="WIDTH: 138px; HEIGHT: 24px">Client 
      Id&nbsp;&nbsp;</TD>
    <TD style="HEIGHT: 24px"><asp:textbox style="Z-INDEX: 0" id=txtDPId runat="server" ReadOnly="True" Width="62px" CssClass="InputText" MaxLength="8" Height="20px"></asp:textbox><asp:textbox id=txtClientId runat="server" Width="78px" CssClass="InputText" MaxLength="8" Height="20px"></asp:textbox></TD></TR>
  <TR>
    <TD style="WIDTH: 138px">ISIN</TD>
    <TD><asp:textbox id=txtSearchIsinNo runat="server" Width="141px" CssClass="InputText" MaxLength="12" Height="20px"></asp:textbox></TD></TR>
  <TR>
    <TD style="WIDTH: 138px">Lock-in Reason Code</TD>
    <TD><asp:textbox style="Z-INDEX: 0" id=txtLockInReasonCode runat="server" Width="141px" CssClass="InputText" MaxLength="2" Height="20px"></asp:textbox></TD></TR>
  <TR>
    <TD colSpan=4 
      >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:button accessKey=E id=CmdSeachISIN runat="server" Width="72px" CssClass="InputButton" Height="21px" Text="Search" Font-Size="X-Small"></asp:button></TD></TR></TABLE>
<TABLE id=Table2 border=0 cellSpacing=0 cellPadding=0 width="100%">
  <TR>
    <TD>&nbsp; <asp:button accessKey=[ id=cmdFirst runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<" Visible="False"></asp:button><asp:button accessKey=, id=cmdPrev runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<" Visible="False"></asp:button>&nbsp; 
<asp:label id=lblPageDetails runat="server" Width="121px"></asp:label>&nbsp;&nbsp; 
<asp:button accessKey=. id=cmdNext runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">" Visible="False"></asp:button><asp:button accessKey=] id=cmdLast runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">>" Visible="False"></asp:button><asp:label id=lblTotRecs runat="server" Width="168px"></asp:label>&nbsp; 
      <INPUT style="WIDTH: 23px; HEIGHT: 14px" id=currentpg size=1 type=hidden 
      name=currentpg runat="server">&nbsp; <INPUT 
      style="WIDTH: 23px; HEIGHT: 14px" id=hdnLastPage size=1 type=hidden 
      name=hdnLastPage runat="server">&nbsp;<INPUT 
      style="Z-INDEX: 0; WIDTH: 23px; HEIGHT: 14px" id=hdnDPId size=1 
      type=hidden name=hdnLastPage runat="server"><INPUT 
      style="Z-INDEX: 0; WIDTH: 23px; HEIGHT: 14px" id=hdnClientId size=1 
      type=hidden name=hdnLastPage runat="server"><INPUT 
      style="Z-INDEX: 0; WIDTH: 23px; HEIGHT: 14px" id=hdnISIN size=1 
      type=hidden name=hdnLastPage runat="server"><INPUT 
      style="Z-INDEX: 0; WIDTH: 23px; HEIGHT: 14px" id=hdnLockInReasonCode 
      size=1 type=hidden name=hdnLastPage 
  runat="server"></TD></TR>
  <TR>
    <TD><asp:xml id=XmlLockinIdLookup runat="server" TransformSource="css/LockinIdHelpList.xslt"></asp:xml></TD></TR></TABLE><asp:label id=lblMsg runat="server" Width="399px" EnableViewState="False" ForeColor="Red"></asp:label></FORM>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="GroupHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.GroupHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Group HelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
	function cmdCreateGroupOnclick()
	{ 
	document.all("cmdAddGroup").style.display =  "inline";
	document.all("txtNewGroup").style.display = "inline" ;
	document.all("cmdCreateGroup").style.display = "none" ;	
	}
	
	function cmdClear_onclick()		
	{
		
		document.all("txtGroupName").value = "" ;
		document.all("txtSrchGroupID").value = "" ;	
		document.all("txtClientId").value = "" ;
		document.all("txtClientName").value = "" ;
	}
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
        // numbers  
        if (e.name == "txtSrchGroupID" || e.name == "txtClientId" ) 
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')");	
		}  
		else if(e.name == "txtClientName" || e.name == "txtGroupName")
		{
			e.onkeypress = new Function ("eventHandler('STRING')");
		}
	 }
	 		return true ;
	}
	function submitMe()
		{
		  var sClientID = document.all("txtClientId").value;
		  var sErrors="";
		  
		  if(sClientID !="")
		  {
			if(document.all("txtClientId").value.length < 8)
		    sErrors =  sErrors + "Enter 8 digit Valid Client Id.";
		  }
		 if(sErrors=="")
		 {
			return true;
		 }
		 else
		 {
			alert(sErrors);
			return false;
		 }
		 
		}
	
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);">
		<form id="GroupHelpList" method="post" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; Z-INDEX: 101; LEFT: 8px; BORDER-LEFT: #000000 1px solid; WIDTH: 464px; BORDER-BOTTOM: #000000 1px solid; POSITION: absolute; TOP: 32px; HEIGHT: 72px"
				cellSpacing="1" cellPadding="1" border="0">
				<TR>
					<TD colSpan="3" style="WIDTH: 68px; HEIGHT: 19px">Group&nbsp;Id&nbsp;</TD>
					<TD style="WIDTH: 125px; HEIGHT: 19px"><INPUT class="InputText" id="txtSrchGroupID" s type="text" maxLength="10" name="txtSrchGroupID"
							runat="server" style="WIDTH: 120px; HEIGHT: 20px"></TD>
					<TD style="HEIGHT: 19px">Group&nbsp;Name&nbsp;
					</TD>
					<TD style="HEIGHT: 19px"><INPUT class="InputText" id="txtGroupName" style="WIDTH: 176px; HEIGHT: 20px" type="text"
							maxLength="50" size="24" name="txtGroupName" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="3" style="WIDTH: 68px; HEIGHT: 24px">Client&nbsp; Id</TD>
					<TD style="WIDTH: 125px; HEIGHT: 24px"><INPUT class="InputText" id="txtClientId" type="text" Height="20px" Width="151px" maxLength="8"
							name="txtClientId" runat="server" style="WIDTH: 120px; HEIGHT: 20px"></TD>
					<TD style="HEIGHT: 24px">Client&nbsp;Name&nbsp;</TD>
					<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtClientName" type="text" maxLength="50" size="24" name="txtClientName"
							runat="server" style="WIDTH: 176px; HEIGHT: 20px">
					</TD>
				</TR>
				<TR>
					<TD colSpan="6" align="right">
						<asp:button id="cmdSearchBoClient" runat="server" CssClass="InputButton" Width="72px" Height="20px"
							Text="Search"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" accessKey="c"
							onclick="cmdClear_onclick()" type="button" value="Clear" name="cmdClear" Height="20px" Width="90px" CssClass="inputButton"
							Text="Clear">
					</TD>
				</TR>
			</TABLE>
			<asp:label id="lbltitle" style="Z-INDEX: 103; LEFT: 8px; POSITION: absolute; TOP: 8px" runat="server"
				CssClass="pagetitle" Width="323px">Group Help List</asp:label>
			<TABLE id="Table2" style="Z-INDEX: 102; LEFT: 8px; WIDTH: 464px; POSITION: absolute; TOP: 120px; HEIGHT: 113px"
				cellSpacing="0" cellPadding="0" width="464" border="0">
				<TR>
					<TD style="HEIGHT: 14px"><asp:label id="lblMsg" runat="server" Width="202px"></asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 14px">&nbsp;<asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<"
							Visible="False"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<"
							Visible="False"></asp:button>
						<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>&nbsp;<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">"
							Visible="False"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>"
							Visible="False"></asp:button><asp:label id="lblTotRecs" runat="server" Width="216px">Label</asp:label>&nbsp;<INPUT id="currentpg" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"> <INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlGroupLookup" runat="server" TransformSource="css/GroupHelpList.xslt"></asp:xml></TD>
				</TR>
				<TR>
					<TD><INPUT class="inputButton" id="cmdCreateGroup" style="DISPLAY: inline; VISIBILITY: hidden; WIDTH: 131px; HEIGHT: 18px"
							onclick="cmdCreateGroupOnclick()" type="button" value="Create new Group" name="cmdCreateGroup"
							runat="server">&nbsp; <INPUT id="txtNewGroup" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 121px; HEIGHT: 19px"
							type="text" size="14" name="txtNewGroup" runat="server"> <INPUT class="inputButton" id="cmdAddGroup" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 90px; HEIGHT: 20px"
							type="button" value="Add" name="cmdAddGroup" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

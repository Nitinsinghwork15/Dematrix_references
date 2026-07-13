<%@ Page language="c#" Codebehind="viewOldCompanyNames.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.viewOldCompanyNames" EnableViewState="True" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FormatIdHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
  
   
   function cmdSave_OnClick()
   {
   
   	if(document.all("txtNewCompanyName").value == "")
	{
		alert("Enter New Company Name.");
		return false;
	}
	//document.all("hdncheckIfSave").value = "false" ;
	/*
	if(document.all("txtActivationDate").value == "dd/mm/yyyy")
	{
	  alert("Enter Activation Date.");
	  return false;
	}*/
	//	document.all("txtOldCompanyName").readOnly = false;
      //  document.all("txtNewCompanyName").readOnly = true;
        document.all("hdncheckIfSave").value = "true" ;  
        
               
		return true;
   }
   function ChangeNameDisplay()
   {
		if(document.all("hdncheckIfNew").value == "true" )
		{
		
			
			document.all("cmdSave").style.display = "inline" ;
			document.all("cmdUpdate").style.display = "none" ;
			document.all("cmdChangeName").style.display = "none" ;
			
			document.all("txtOldCompanyName").value = document.all("txtNewCompanyName").value;
			document.all("txtNewCompanyName").value = "";
			
			document.all("txtNewCompanyName").readOnly = false;
			document.all("txtActivationDate").readOnly = false;
			document.all("txtOldCompanyName").readOnly = true;
			
		}
		
   }
   
   function cmdChangeName_Click()
   {
		document.all("hdncheckIfNew").value = "true";
		ChangeNameDisplay();
   }
   
   function ModifyDisplay()
   {
  
		if(document.all("hdnModify").value == "true" )
		{
			document.all("cmdUpdate").style.display = "inline" ;
			
			document.all("cmdSave").style.display = "none" ;
			document.all("txtNewCompanyName").readOnly = false;
			document.all("txtActivationDate").readOnly = false;
			document.all("txtOldCompanyName").readOnly = false;
			
			if(document.all("hdnoldname").value != "")
				document.all("txtOldCompanyName").value = document.all("hdnoldname").value;
				
			if(document.all("hdnNewComName").value != "")
				document.all("txtNewCompanyName").value = document.all("hdnNewComName").value;
			
			if(document.all("hdnactDate").value != "dd/mm/yyyy")
				document.all("txtActivationDate").value = document.all("hdnactDate").value;
			
		}
		
		
   }
   
   function cmdUpdate_onClick()
    {
      if(document.all("txtOldCompanyName").value == "")
       {
            alert("Enter Old Company Name.");
            return false;   
       }
       else
       {
         return true ;
       }
    }
	function body_onload()
	{
	
		document.all("cmdSave").style.display = "none" ;
		document.all("cmdUpdate").style.display = "none" ;	
			
		document.all("txtNewCompanyName").readOnly = true;
		document.all("txtActivationDate").readOnly = true;
		document.all("txtOldCompanyName").readOnly = true;
		ChangeNameDisplay();
		ModifyDisplay();
	/*		
	if(document.all("hdncheckIfNew").value == "true")
	 {
	   //cmdNew_onClick();
	   document.all("hdncheckIfNew").value = "false" ;
	 }
	 
	 if(document.all("hdncheckIfSave").value == "true")
	 {
	   cmdSave_OnClick();
	   document.all("hdncheckIfSave").value = "false" ;
	 }
	 */
	 if(document.all("hdncnt").value == "true")
		 {
		 document.all("hdncnt").value = "false";
		  var oArg = window.dialogArguments;		
		  document.all("hdnisin").value = oArg.ISIN ;	
		  document.all("txtSearchIsinNo").value = oArg.ISIN ; 
		 
		  document.all("hdnNewComName").value = oArg.Name ;	
		  document.all("txtNewCompanyName").value = oArg.Name ; 
		 
		 document.forms[0].submit(); 
		// document.all("cmdChangeName").style.display = "none" ;
		 }	
				
	}
	
	function addhandlers(f)
	{
	 for(var i = 0; i < f.length; i++)
	 {
	    var e = f[i];        	    
        if (e.name == "txtActivationDate" )
			{   			
				e.onkeydown = new Function("date_onkeydown();");								
			} 
	 }
	}
		
		</script>
</HEAD>
	<body onload="body_onload();addhandlers(document.all);">
		<form id="ISIN" method="post" runat="server">
			<table id="tbl">
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="464px" CssClass="clsMsg" ForeColor="Red"></asp:label></td>
				</tr>
			</table>
			<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="1">
				<TR>
					<TD>ISIN No.</TD>
					<TD><asp:textbox id="txtSearchIsinNo" runat="server" Width="144px" CssClass="InputText" Height="20px"
							MaxLength="12" ReadOnly="True"></asp:textbox></TD>
					<TD style="WIDTH: 130px" width="130">New Company Name</TD>
					<TD style="WIDTH: 189px"><input class="InputText" id="txtNewCompanyName" style="WIDTH: 160px; HEIGHT: 20px" type="text"
							maxLength="100" size="21" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 22px">Old Company Code</TD>
					<TD style="HEIGHT: 22px"><input class="InputText" id="txtOldCompanyName" style="WIDTH: 144px; HEIGHT: 20px" type="text"
							maxLength="100" size="18" name="txtOldCompanyName" runat="server" Width="176px" Height="20px"></TD>
					<TD style="WIDTH: 130px; HEIGHT: 22px"></TD>
					<TD style="WIDTH: 189px; HEIGHT: 22px"><input class="InputText" id="txtActivationDate" style="VISIBILITY: hidden; WIDTH: 88px; HEIGHT: 17px"
							type="text" maxLength="10" size="9" value="dd/mm/yyyy" runat="server">&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 681px" align="right" colSpan="4"><INPUT class="inputButton" id="cmdChangeName" style="WIDTH: 91px; HEIGHT: 18px" 
							type="submit" value="Change Name" name="cmdChangeName" onclick="cmdChangeName_Click()"  runat="server">&nbsp;<INPUT class="inputButton" id="cmdSave" style="WIDTH: 67px; HEIGHT: 18px" accessKey="S"
							onclick="return cmdSave_OnClick();" type="submit" value="Save" name="cmdSave" runat="server">
						<INPUT class="inputButton" id="cmdUpdate" style="WIDTH: 67px; HEIGHT: 18px" accessKey="U"
							onclick="return cmdUpdate_onClick();" type="submit" value="Update" name="cmdUpdate"
							runat="server">&nbsp;<input id="hdnisin" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnisin"
							runat="server"><input id="hdncnt" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="true"
							name="hdncnt" runat="server"> <input id="hdnModify" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="false"
							name="hdnModify" runat="server"> <input id="hdnoldname" style="WIDTH: 40px; HEIGHT: 19px" type="hidden" size="1" name="hdnoldname"
							runat="server"><input id="hdnactDate" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" runat="server">
						<input id="hdnNewComName" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnNewComName"
							runat="server"> <input id="hdncheckIfNew" type="hidden" size="1" value="false" name="hdncheckIfNew" runat="server">
						<input id="hdncheckIfSave" type="hidden" size="1" value="false" name="hdncheckIfSave" runat="server">
					</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 21px">
<asp:button id=cmdFirst accessKey={ designtimesp="12607" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text="<<" Visible="False"></asp:button><asp:button id="cmdPrev" accessKey="<" runat="server" Width="20px" CssClass="InputButton" Height="20px"
							Visible="False" Text="<"></asp:button>&nbsp;Page
						<asp:label id="currentpg" runat="server" Width="32px"></asp:label>&nbsp;of&nbsp;
						<asp:label id="TotalPg" runat="server" Width="32px"></asp:label>&nbsp;&nbsp;
						<asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" CssClass="InputButton" Height="20px"
							Visible="False" Text=">"></asp:button>
<asp:button id=cmdLast accessKey=} designtimesp="12612" runat="server" CssClass="InputButton" Width="20px" Height="20px" Text=">>" Visible="False"></asp:button>&nbsp;&nbsp; 
						Total Records&nbsp; :&nbsp;
						<asp:label id="lblTotalRecs" runat="server" Width="72px"></asp:label><input id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
							runat="server"> <INPUT id="hdnIdentityKey" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIdentityKey"
							runat="server">
					</TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmloldISINLookup" runat="server" TransformSource="css/ViewOldCompanyName.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

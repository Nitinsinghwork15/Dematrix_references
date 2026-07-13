<%@ Page language="c#" Codebehind="BOClientHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BOClientHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Clients Help List</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../NSDL/scripts/util.js"></SCRIPT>        
		<script> 
		    var operation;
		    var ValidFlag = true;
	function body_onload()
	{
	 document.all("txtSearchClientId").focus();
	 var oArgrequest = window.dialogArguments;
	 // Do Not Use Key Value On HelpList it will not be Available. 
	 //var sTradingIdLen = getKeyValueSetting('TRADING_ID_LENGTH','NSDL') ;
	
			document.all("txtTradingID").maxLength=15;
			
	if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
	{
	  if (oArgrequest.operation != "nothing"  )
		{				
			if(oArgrequest.operation == "COPY_DETAILS" )
				{
					document.all("cmdViewDetails").style.display= "inline";		
				}			
			else if (oArgrequest.operation == "GROUP_ACCOUNTS_ADD" )	
				{
					document.all("chkClientGroup").checked = true;
					document.all("cmdViewDetails").style.display= "none";					
				}
			else if (oArgrequest.operation == "GROUP_ACCOUNTS_REMOVE" )	
				{
					document.all("chkClientGroup").checked = true;
					document.all("cmdViewDetails").style.display= "none";						
				}	
		   else
				document.all("cmdViewDetails").style.display= "none";		
		}		
		
		if (oArgrequest.AcctType == "All"  )
		{		
		document.all("chkLstAcctType_1").checked="checked";
		document.all("chkLstAcctType_2").checked="checked";
		document.all("chkLstAcctType_0").checked="checked";
		}
	
		if (oArgrequest.AcctType == "INV"  )
		{
		//document.all("chkLstAcctType_0").disabled="disabled";
		document.all("chkLstAcctType_1").disabled="disabled";
		document.all("chkLstAcctType_2").disabled="disabled";
		document.all("chkLstAcctType_0").checked="checked";
		}
		if (oArgrequest.AcctType == "CORP"  )
		{
			if(document.all("cmdNext")== null)
			{
				document.all("chkLstAcctType_0").disabled="disabled";
				//document.all("chkLstAcctType_1").disabled="disabled";
				document.all("chkLstAcctType_2").disabled="disabled";
				document.all("chkLstAcctType_1").checked="checked";
			}
		}
		if (oArgrequest.AcctType == "CM"  )
		{
				document.all("chkLstAcctType_0").checked=false;
				document.all("chkLstAcctType_1").checked=false;
				document.all("chkLstAcctType_0").disabled="disabled";
				document.all("chkLstAcctType_1").disabled="disabled";
				//document.all("chkLstAcctType_2").disabled="disabled";
				document.all("chkLstAcctType_2").checked="checked";
		}
		if (oArgrequest.AcctType == "NonCM"  )
		{
			if(document.all("cmdNext")== null)
			{
				document.all("chkLstAcctType_0").checked="checked";
				document.all("chkLstAcctType_1").checked="checked";
				document.all("chkLstAcctType_2").disabled="disabled";
				document.all("chkLstAcctType_2").checked=false;
			}
		}
		
	} 
	else 
	{	
		//document.all("chkLstAcctType_0").checked="checked";
		//document.all("chkLstAcctType_1").checked="checked";		
		document.all("cmdViewDetails").style.display= "none";		
	}
	
	
	}
	function cmdClear_onclick()
	{
		var txtSearchShortName = document.all("txtSearchShortName");
		var txtSearchFirstHolderName = document.all("txtSearchFirstHolderName");
		var txtSearchAcctId = document.all("txtSearchAcctId");
		var txtSearchClientId = document.all("txtSearchClientId");
		var txtSearchBankAcctNo = document.all("txtBankAcctNo");
		var txtSearchTradingID = document.all("txtTradingID");
		document.all("lstBeneficiaryStatus").selectedIndex = 0 ;		
		
		txtSearchShortName.value = "";
		txtSearchFirstHolderName.value = "";
		txtSearchAcctId.value = "";
		txtSearchClientId.value = "";
		txtSearchBankAcctNo.value = "";
		document.all("txtSearchClientMobileNo").value="";
		document.all("txtSearchClientEmailId").value="";

		txtSearchTradingID.value ="";
	}

    //Functions For Valid Mobile No & Email ID
    //Added By Balaji on 13/10/2016
	function txtSearchClientMobileNo_ontextchange(mobileno) {

	    var mobileformat = /^(\+\d{1,3}[- ]?)?\d{10}$/;
       
	    if (!mobileformat.test(mobileno.value) && mobileno.value != "")
	    {
	        document.all("txtSearchClientMobileNo").focus();
	        alert("Please Enter Valid Mobile Number");
	        ValidFlag = false;
	        return false;
	        
	    }
	    else {
	        ValidFlag = true;
	        return true;
	    }
	}
	function txtSearchClientEmailId_ontextchange(emailid)
	{
	    var re = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	    if(!re.test(emailid.value) && emailid.value!="")
	    {
	        document.all("txtSearchClientEmailId").focus();
	        alert("Please Enter Valid Email Address");
	        ValidFlag = false;
	        return false;
	    }
	    else
	    {
	        ValidFlag = true;
	        return true;
	    }
	}
    
	function validate()
	{
	    var mobile = txtSearchClientMobileNo_ontextchange(document.all("txtSearchClientMobileNo"));
	    var email = txtSearchClientEmailId_ontextchange(document.all("txtSearchClientEmailId"));

	    if (ValidFlag && mobile && email)
	        return true;
	    else
	    {
	      
	        ValidFlag = false;
            return false };
	}

		</script>
</HEAD>
	<body onload="body_onload();InitializeMenuArea()">
		<form id="FormatIdHelpList" method="post" runat="server">
			<TABLE id="Table1" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
				cellSpacing="1" cellPadding="1" width="100%" border="0">
				<TR>
					<TD style="WIDTH: 85px" colSpan="4"><asp:label id="lbltitle" runat="server" Width="377px" CssClass="pagetitle">Client Details</asp:label></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 85px">Account ID</TD>
					<TD style="WIDTH: 152px"><asp:textbox id="txtSearchAcctId" runat="server" Width="130px" CssClass="InputText" MaxLength="14"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 84px">Client ID</TD>
					<TD><asp:textbox id="txtSearchClientId" runat="server" Width="100px" CssClass="InputText" MaxLength="8"
							Height="20px"></asp:textbox><INPUT id="hdnAccountTypeChecks" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" size="1"
							name="hdnAccountTypeChecks" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 85px">Short Name</TD>
					<TD style="WIDTH: 152px"><asp:textbox id="txtSearchShortName" runat="server" Width="130px" CssClass="InputText" MaxLength="16"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 84px">Name</TD>
					<TD><asp:textbox id="txtSearchFirstHolderName" runat="server" Width="151px" CssClass="InputText"
							MaxLength="25" Height="20px"></asp:textbox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 85px">Trading ID</TD>
					<TD style="WIDTH: 152px"><asp:textbox id="txtTradingID" runat="server" Width="130px" CssClass="InputText" MaxLength="15"
							Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 84px">Bank Acct No.</TD>
					<TD><asp:textbox id="txtBankAcctNo" runat="server" Width="152px" CssClass="InputText" MaxLength="5"
							Height="20px"></asp:textbox></TD>
				</TR>
				<TR>
					
                    <TD style="WIDTH: 84px">Mobile</TD>
					<TD><asp:textbox id="txtSearchClientMobileNo" runat="server" Width="130px" CssClass="InputText" MaxLength="13"
							Height="20px" onchange="return txtSearchClientMobileNo_ontextchange(this)"></asp:textbox></TD>
                     <TD style="WIDTH: 84px">Email Id</TD>
					<TD><asp:textbox id="txtSearchClientEmailId" runat="server" Width="152px" CssClass="InputText" MaxLength="50"
							Height="20px" onchange="return txtSearchClientEmailId_ontextchange(this)"></asp:textbox></TD>
					<TD style="WIDTH: 78px" colSpan="2"><INPUT id="chkClientGroup" style="DISPLAY: none" type="checkbox" name="Checkbox1" runat="server"></TD>
				</TR>
                <tr>
                   <TD style="WIDTH: 85px">Status</TD>
					<TD style="WIDTH: 152px"><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="131px" DataSource="<%# oDVBenificiaryStatus %>">
						</asp:dropdownlist></TD>
                   
                </tr>
				<TR>
					<TD style="WIDTH: 327px" colSpan="3"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="100%" RepeatDirection="Horizontal" RepeatColumns="3"></asp:checkboxlist>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
					<td><asp:button id="cmdSearchBoClient" runat="server" Width="72px" CssClass="InputButton" Height="20px"
							Text="Search" OnClientClick="return validate()"></asp:button>&nbsp; <INPUT class="InputButton" id="cmdClear" style="WIDTH: 71px; HEIGHT: 20px" onclick="cmdClear_onclick();"
							type="button" value="Clear"></td>
				</TR>
				<TR>
					<TD colSpan="4"><INPUT class="inputButton" id="cmdViewDetails" style="WIDTH: 80px; HEIGHT: 20px" type="button"
							value="Details" runat="server">
					</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid"
				cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD style="HEIGHT: 21px"><asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"
							Visible="False"></asp:button><asp:button id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<"
							Visible="False"></asp:button>&nbsp;
						<asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;<asp:button id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">"
							Visible="False"></asp:button>
						<asp:button id="cmdLast" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text=">>"
							Visible="False"></asp:button>&nbsp;
						<asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label><INPUT id="currentpg" style="WIDTH: 32px; HEIGHT: 16px" type="hidden" size="1" runat="server">
						<INPUT id="hdnAcctId" style="WIDTH: 40px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
							runat="server"> <INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
							runat="server"> <INPUT id="hdnUserList" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnUserList"
							runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlBoClientLookup" runat="server" TransformSource="css/BoClientHelpList.xslt"></asp:xml></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XMLAccountDetails" runat="server"></asp:xml></TD>
				</TR>
				<TR>
					<TD>
						<asp:label id="lblMsg" runat="server" Width="144px"></asp:label></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

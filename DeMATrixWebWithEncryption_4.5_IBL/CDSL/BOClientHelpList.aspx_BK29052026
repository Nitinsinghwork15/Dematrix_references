<%@ Page language="c#" Codebehind="BOClientHelpList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BOClientHelpList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BOClientHelpList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
function cmdClear_onClick()
{
	document.all("txtSearchClientId").value="";
	document.all("txtSearchAcctId").value="";
	document.all("txtSearchFirstName").value="";
	document.all("lstBeneficiaryStatus").selectedIndex=1;
	document.all("txtTradingID").value="";
	document.all("txtBankAcctNo").value = "";
	document.all("txtSearchClientMobileNo").value = "";
	document.all("txtSearchClientEmailId").value = "";
}
var operation;
var ValidFlag = true;
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			if (e.name == "txtSearchClientId" || e.name == "txtSearchAcctId" || e.name == "txtSearchClientMobileNo")
			{   
				e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')");		
			}        
			else if (e.name == "txtSearchAcctId") 
			{
				e.onkeypress = new Function ("eventHandler('SLIP')");	
			}
			
			else
			{
				//e.onkeypress = new Function ("eventHandler('FILTER')");	
			} 
		}
		return true;
	}

	//Functions For Valid Mobile No & Email ID
	//Added By Balaji on 13/10/2016
	function txtSearchClientMobileNo_ontextchange(mobileno) {

	    var mobileformat = /^(\+\d{1,3}[- ]?)?\d{10}$/;
	    if (!mobileformat.test(mobileno.value) && mobileno.value != "")
	    {
	        alert("Please Enter Valid Mobile Number");
	        ValidFlag = false;
	        return false;

	    }
	    else {
	        ValidFlag = true;
	        return true;
	    }
	}
	function txtSearchClientEmailId_ontextchange(emailid) {
	    var re = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	    if (!re.test(emailid.value) && emailid.value != "") {
	        document.all("txtSearchClientEmailId").focus();
	        alert("Please Enter Valid Email Address");
	        ValidFlag = false;
	        return false;
	    }
	    else {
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
	    else {

	        ValidFlag = false;
	        return false
	    };
	}
	function body_onload()
	{
	addhandlers(document.all);
	//document.all("lstBeneficiaryStatus").selectedIndex=1;
	document.all("txtSearchClientId").focus();
	var count= parseInt(document.all("hdncount").value);
	if(count!=0)
	{
		var lst1=document.all("chkLstAcctType_0").checked;
		var lst2=document.all("chkLstAcctType_1").checked;
		var lst3=document.all("chkLstAcctType_2").checked;
	}
	
	var oArgrequest = window.dialogArguments;	
	if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
	{			
	
	if (oArgrequest.operation != "nothing"  )
		{				
			//if(oArgrequest.operation == "COPY_DETAILS" )
			//{
			//	document.all("cmdViewDetails").style.display= "inline";								
			//}
			if(oArgrequest.operation == "COPY_DETAILS_IND" )
			{ 
				document.all("cmdViewDetails").style.display= "inline";	
				
				document.all("chkLstAcctType_0").checked = true;
				document.all("chkLstAcctType_1").checked = false;
				document.all("chkLstAcctType_1").disabled="disabled";
				document.all("chkLstAcctType_2").checked = false;
				document.all("chkLstAcctType_2").disabled="disabled";
			}
			else if(oArgrequest.operation == "COPY_DETAILS_CORP" )
			{ 
				document.all("cmdViewDetails").style.display= "inline";	
				
				document.all("chkLstAcctType_0").checked = false;
				document.all("chkLstAcctType_0").disabled="disabled";
				document.all("chkLstAcctType_1").checked = true;
				document.all("chkLstAcctType_2").checked = false;
				document.all("chkLstAcctType_2").disabled="disabled";
			}
			else if(oArgrequest.operation == "COPY_DETAILS_CM" )
			{ 
				document.all("cmdViewDetails").style.display= "inline";	
				
				document.all("chkLstAcctType_0").checked = false;
				document.all("chkLstAcctType_0").disabled="disabled";
				document.all("chkLstAcctType_1").checked = false;
				document.all("chkLstAcctType_1").disabled="disabled";
				document.all("chkLstAcctType_2").checked = true;
				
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
		
	if(count==0)
	{
			//alert("count is null");
			if (oArgrequest.AcctType == "All"  )
			{
			
			document.all("chkLstAcctType_1").checked="checked";
			document.all("chkLstAcctType_2").checked="checked";
			document.all("chkLstAcctType_0").checked="checked";
			}
		
			if (oArgrequest.AcctType == "INV"  )
			{
			
			document.all("chkLstAcctType_1").disabled="disabled";
			document.all("chkLstAcctType_2").disabled="disabled";
			document.all("chkLstAcctType_0").checked="checked";
			}
			if (oArgrequest.AcctType == "CORP"  )
			{
			document.all("chkLstAcctType_0").disabled="disabled";
			//document.all("chkLstAcctType_1").disabled="disabled";
			document.all("chkLstAcctType_2").disabled="disabled";
			document.all("chkLstAcctType_1").checked="checked";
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
			document.all("chkLstAcctType_0").checked="checked";
			document.all("chkLstAcctType_1").checked="checked";
			document.all("chkLstAcctType_2").disabled="disabled";
			document.all("chkLstAcctType_2").checked=false;
			}
			//alert(count);
			count=count+1;
			//alert(count);
		}
		else
		{
			document.all("chkLstAcctType_0").checked=lst1;
			document.all("chkLstAcctType_1").checked=lst2;
			//document.all("chkLstAcctType_2").disabled=lst3;
				
			if (oArgrequest.AcctType == "INV"  )
			{
			
			document.all("chkLstAcctType_1").disabled="disabled";
			document.all("chkLstAcctType_2").disabled="disabled";
			}
			if (oArgrequest.AcctType == "CORP"  )
			{
			document.all("chkLstAcctType_0").disabled="disabled";
			//document.all("chkLstAcctType_1").disabled="disabled";
			document.all("chkLstAcctType_2").disabled="disabled";
			}
			if (oArgrequest.AcctType == "CM"  )
			{
			document.all("chkLstAcctType_0").disabled="disabled";
			document.all("chkLstAcctType_1").disabled="disabled";
			//document.all("chkLstAcctType_2").disabled="disabled";
			}
			if (oArgrequest.AcctType == "NonCM"  )
			{
			document.all("chkLstAcctType_2").disabled="disabled";
			}
			//alert("2. count is not 0");
			//alert(count);
			count=count+1;
		}
		
	} 
	else 
	{	
		document.all("cmdViewDetails").style.display= "none";		
	}
	document.all("hdncount").value=count;
	
	}
		</script>
	</HEAD>
	<body onload="body_onload()">
		<form id="BOClientHelpList" method="post" runat="server">
			<TABLE id="Table1" style="BORDER-RIGHT: black 1px; BORDER-TOP: black 1px; BORDER-LEFT: black 1px; WIDTH: 496px; BORDER-BOTTOM: black 1px; HEIGHT: 125px"
				cellSpacing="1" cellPadding="1" width="496" border="0">
				<TR>
					<TD style="WIDTH: 85px">Account ID</TD>
					<TD style="WIDTH: 191px"><asp:textbox id="txtSearchAcctId" runat="server" CssClass="InputText" Width="130px" Height="20px"
							MaxLength="14"></asp:textbox></TD>
					<TD style="WIDTH: 106px">Client ID</TD>
					<TD><asp:textbox id="txtDPId" runat="server" CssClass="InputText" Width="62px" Height="20px" MaxLength="8"
							ReadOnly="True" Enabled="False" EnableViewState="False"></asp:textbox><asp:textbox id="txtSearchClientId" runat="server" CssClass="InputText" Width="67px" Height="20px"
							MaxLength="8"></asp:textbox></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 85px; HEIGHT: 54px">First&nbsp;Name</TD>
					<TD style="WIDTH: 191px; HEIGHT: 54px"><asp:textbox id="txtSearchFirstName" runat="server" CssClass="InputText" Width="130px" Height="20px"
							MaxLength="100"></asp:textbox></TD>
					<TD style="WIDTH: 106px; HEIGHT: 54px">Status</TD>
					<TD style="HEIGHT: 54px"><asp:textbox id="txtSearchMiddleName" runat="server" CssClass="InputText" Width="133px" Height="20px"
							MaxLength="20" Visible="False"></asp:textbox><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="134px" DataSource="<%# oDVBenificiaryStatus %>">
						</asp:dropdownlist></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 85px; HEIGHT: 54px">Trading ID</TD>
					<TD style="WIDTH: 191px; HEIGHT: 54px">
						<asp:textbox id="txtTradingID" runat="server" MaxLength="15" Height="20px" Width="130px" CssClass="InputText"></asp:textbox></TD>
					<TD style="WIDTH: 106px; HEIGHT: 54px">Bank Acct No.</TD>
					<TD style="HEIGHT: 54px">
						<asp:textbox id="txtBankAcctNo" runat="server" MaxLength="5" Height="20px" Width="152px" CssClass="InputText"></asp:textbox></TD>
				</TR>
				<TR>
					
					<TD style="WIDTH: 85px">Mobile No</TD>
					<TD style="WIDTH: 191px"><asp:textbox id="txtSearchClientMobileNo" runat="server" CssClass="InputText" Width="130px" Height="20px"
							MaxLength="13" onchange="return txtSearchClientMobileNo_ontextchange(this)"></asp:textbox></TD>
                    <TD style="WIDTH: 85px">Email ID</TD>
					<TD style="WIDTH: 191px"><asp:textbox id="txtSearchClientEmailId" runat="server" CssClass="InputText" Width="152px" Height="20px"
							MaxLength="50" onchange="return txtSearchClientEmailId_ontextchange(this)"></asp:textbox></TD>

				</TR>
				<TR>
                    <TD style="WIDTH: 85px">Sort On
					</TD>
					<TD style="WIDTH: 191px"><INPUT id="optAcctID" type="radio" name="optSort" runat="server">&nbsp;Account 
						ID <INPUT id="optClient" type="radio" CHECKED name="optSort" runat="server">&nbsp;Client 
						ID</TD>
					<TD style="WIDTH: 85px"><INPUT id="hdnAccountTypeChecks" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" size="1"
							name="hdnAccountTypeChecks" runat="server"><INPUT id="hdncount" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" size="1" name="hdnAccountTypeChecks"
							runat="server" value="0"></TD>
					<TD style="WIDTH: 191px"><asp:textbox id="txtSearchLastName" runat="server" CssClass="InputText" Width="130px" Height="20px"
							MaxLength="20" Visible="False"></asp:textbox></TD>
                    
					<TD style="WIDTH: 106px"><INPUT id="chkClientGroup" style="DISPLAY: none" type="checkbox" name="Checkbox1" runat="server"></TD>
					
				</TR>
				<TR>
					<TD style="WIDTH: 362px" colSpan="3"><asp:checkboxlist id="chkLstAcctType" runat="server" Width="324px" RepeatColumns="3" RepeatDirection="Horizontal"></asp:checkboxlist>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
					<TD align="right"><asp:button id="cmdSearchBoClient" accessKey="e" runat="server" CssClass="InputButton" Width="80px"
							Height="20px" Text="Search" OnClientClick="return validate()"></asp:button>&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
				<TR>
					<TD colSpan="4"><INPUT class="inputButton" id="cmdViewDetails" style="WIDTH: 62px; HEIGHT: 21px" accessKey="D"
							type="button" value="Details" name="cmdViewDetails" runat="server">
					</TD>
				</TR>
			</TABLE>
			<TABLE id="Table2" style="BORDER-RIGHT: black 1px; BORDER-TOP: black 1px; BORDER-LEFT: black 1px; BORDER-BOTTOM: black 1px; HEIGHT: 109px"
				cellSpacing="0" cellPadding="0" width="100%" border="0">
				<TR>
					<TD style="HEIGHT: 14px">
						<asp:button id="cmdFirst" accessKey="[" runat="server" CssClass="InputButton" Width="20px" Height="20px"
							Visible="False" Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" CssClass="InputButton" Width="20px" Height="20px"
							Visible="False" Text="<"></asp:button>&nbsp;
						<asp:label id="lblPageDetails" runat="server" Width="128px"></asp:label>&nbsp;<asp:button id="cmdNext" accessKey="." runat="server" CssClass="InputButton" Width="20px" Height="20px"
							Visible="False" Text=">"></asp:button>
						<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
							Visible="False" Text=">>"></asp:button><asp:label id="lblTotRecs" runat="server" Width="136px"></asp:label>&nbsp;<INPUT id="currentpg" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="currentpg"
							runat="server"> <INPUT id="hdnAcctId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="Hidden1"
							runat="server">&nbsp; <INPUT id="hdnLastPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage"
							runat="server"></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XmlBoClientLookup" runat="server" TransformSource="css/BoClientHelpList.xslt"></asp:xml></TD>
				</TR>
				<TR>
					<TD><asp:xml id="XMLAccountDetails" runat="server"></asp:xml></TD>
				</TR>
				<TR>
					<TD colspan="2"><asp:Label ID="lblmsg" Runat="server" Width="288px"></asp:Label>
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

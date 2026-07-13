<%@ Page language="c#" Codebehind="frmNoticeClosure.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmNoticeClosure" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmNoticeClosure</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT>
		
		function SelectAll()
			{
				
				for (var i=0;i<document.all.length;i++)
				{	
					var e=document.all(i);
					if (e.name =='chkNotice')
					{	//alert(document.all.length);
						e.checked=document.all("chkSelectAll").checked;
						
					}
				}
			}
				
			function IsNoticeSelected()
			{
				var chkFlag = 0;
				for(var i = 0; i < document.getElementsByName("chkNotice").length; i++)
				{
					if(document.getElementsByName("chkNotice").item(i).checked)
					{
						chkFlag = 1;
						break;
					}		
				
				}
				
				if(chkFlag == 0)
				{
					alert("Please select Notice No(s) to be Closed.");
					return false;	
				}
				
				if(document.all("txtReason").value.length==0)
				{ 
					alert("Please Enter the reason for the notice to be Closed.");
					return false;
				}
				return true;
			}
			
			
			function cmdSearch_onClick()
			{
				var sError = "";
				if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
				{
					if((document.all("txtFromClientId").value.trim().length < 8) || (document.all("txtToClientId").value.trim().length < 8))
						{
							sError = sError + "Enter 8 digits Client ID\n";
							document.all("txtFromClientId").value="";
							document.all("txtToClientId").value="";
							document.all("txtFromClientId").focus();
						}
						else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
						{
							sError = sError + "From client Id should be less than To client id.\n";
							document.all("txtFromClientId").value="";
							document.all("txtToClientId").value="";
							document.all("txtFromClientId").focus();
						}
				}
				if((document.all("txtFromDate").value != "dd/mm/yyyy") && (document.all("txtTodate").value != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtTodate").value);
					if(!retValCompare)
					{
						sError = sError + "From date should be less than To date.\n";
					}					
				}
				if((document.all("txtNoticeDateFrom").value != "dd/mm/yyyy") && (document.all("txtNoticeDateTo").value != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(document.all("txtNoticeDateFrom").value,document.all("txtNoticeDateTo").value);
					if(!retValCompare)
					{
						sError = sError + "From Notice date should be less than To Notice date.\n";
					}					
				}
				if(sError != "")
				{
					alert(sError);
					return false;
				}
				return true;
				}
			function cmdSearchClientIDTo_Onclick()
			{
				var retVal; 
				var oArg = new Object();
				oArg.AcctType="All";
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if(retVal == null)
				{
					return;
				}	
				document.all("txtToClientId").value=retVal.ClientId;
			}
			
			function cmdSearchClientID_Onclick()
			{
				var retVal; 
				var oArg = new Object();
				oArg.AcctType="All";
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if(retVal == null)
				{
					return;
				}	
				document.all("txtFromClientId").value=retVal.ClientId;
			}
		
	
			function validateForm()
				{
				var sErrors="";
				if(document.all("txtClientId").value.length==0)
					sErrors = sErrors +"<LI>" + "Required : Client Id";
					
				if(document.all("txtClientId").value.length < 8)
					sErrors = sErrors +"<LI>" + "Client Id should not be less than 8 digit.";
		 
				if(document.all("txtAcctClosureReason").value.length==0)
				sErrors = sErrors +"<LI>" + "Required : Account Closure Reason";
			
				if(sErrors=="")
				{
					document.all("divErrors").innerHTML =  sErrors;
					document.all("divErrors").style.display="none";
					document.all("divErrors").style.visibility="hidden";		
					document.all("DivToggleErros").style.display="none";
					document.all("DivToggleErros").style.visibility="hidden";
					return true;
				}
				else
				{
					document.all("divErrors").innerHTML = sErrors;
					document.all("divErrors").style.display="block";
					document.all("divErrors").style.visibility="visible";
					document.all("DivToggleErros").style.display="block";
					document.all("DivToggleErros").style.visibility="visible";		
					return false;			
				}	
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
				document.all("s1").innerText="Hide Errors ";
				}
			}	
			
			function cmdSearchBranch_Onclick()
				{
					var retVal; 

					if(document.all("OptChargeBranch").checked==true)
					retVal = window.showModalDialog("../Core/frameBankSearch.htm");			
					else
					retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm");			

					if (retVal 	!= null) 
					{ 
						document.all("txtBranch").value=retVal.BranchCode; 
					} 
					return;
				}
		
			function addhandlers(f)
				{
					for(var i = 0; i < f.length; i++)
					{
						var e = f[i];  
			        
						// numbers  
						if (e.name == "txtBranch" || e.name == "txtFromClientId" || e.name == "txtToClientId")
						{   
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						}
						else if (e.name == "txtFromDate" ||	e.name == "txtTodate")
						{        
							e.onkeydown = new Function("date_onkeydown();");			
						}
						else if (e.name == "txtReason" )
						{        
							e.onkeypress = new Function ("eventHandler('STRING')") ;	
						}
						
					}      
					return true ;
				}

		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="frmNoticeClosure" method="post" runat="server">
				<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 480px; WIDTH: 85px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; HEIGHT: 13px; BACKGROUND-COLOR: #ffffcc"
					runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
						runat="server">Hide Errors</span>
				</div>
				<div id="divErrors" style="Z-INDEX: 102; LEFT: 480px; WIDTH: 21.09%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0.01%; BACKGROUND-COLOR: gainsboro"
					runat="server"></SPAN></div>
				<asp:label id="lblTitle" runat="server" Width="184px" Height="8px" CssClass="pagetitle"> Notice Closure</asp:label>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="6"><asp:label id="lblMessage" runat="server" Width="216px" ForeColor="Red">lblMessage</asp:label></TD>
					</TR>
					<TR>
						<TD width="15%">Type</TD>
						<TD width="40%"><INPUT id="OptDPBranch" tabIndex="1" type="radio" value="OptDPBranch" name="OptBranch"
								runat="server">&nbsp;Financial Detail-wise&nbsp; <INPUT id="OptChargeBranch" tabIndex="2" type="radio" value="OptChargeBranch" name="OptBranch"
								runat="server" CHECKED>&nbsp;Billing Detail-wise</TD>
						<TD width="15%" colSpan="2">Branch</TD>
						<TD width="30%" colSpan="2"><INPUT class="inputText" id="txtBranch" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="6" size="12" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_Onclick();"
								tabIndex="4" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 95px; HEIGHT: 23px">Client&nbsp;ID From</TD>
						<TD style="HEIGHT: 23px" colSpan="5"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="12" name="txtFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
								tabIndex="6" type="button" value="..." name="Button1">&nbsp;To&nbsp;<INPUT class="InputText" id="txtToClientId" style="WIDTH: 103px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="8" size="11" name="txtToClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
								tabIndex="8" type="button" value="..." name="Button2"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 95px">Notice Date</TD>
						<TD><INPUT class="inputText" id="txtNoticeDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="9" type="text" maxLength="10" onchange="return dateFromSearch_onChange();"
								size="11" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To <INPUT class="inputText" id="txtNoticeDateTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="10" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD style="WIDTH: 114px" colSpan="2">Due Date From</TD>
						<TD colSpan="2"><INPUT class="inputText" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="11" type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11"
								value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To <INPUT class="inputText" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="12" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 95px">Notice Type</TD>
						<TD><SELECT id="cboNoticeType" style="WIDTH: 216px" tabIndex="13" name="cboNoticeType" runat="server">
								<OPTION value="0" selected>--ALL--</OPTION>
								<OPTION value="1">Reminder</OPTION>
								<OPTION value="2">Freeze</OPTION>
								<OPTION value="3">Closure</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 114px" colSpan="2">Status of Outstanding&nbsp;</TD>
						<TD colSpan="2"><SELECT id="cboOSStatus" style="WIDTH: 168px" tabIndex="14" name="cboOSStatus" runat="server">
								<OPTION value="" selected>--ALL--</OPTION>
								<OPTION value="P">Partially Paid</OPTION>
								<OPTION value="F">Fully Paid</OPTION>
								<OPTION value="PD">Pending</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 95px; HEIGHT: 20px">Notice Status</TD>
						<TD style="HEIGHT: 20px"><SELECT id="cboNoticeStatus" style="WIDTH: 216px" tabIndex="15" name="cboNoticeStatus" runat="server">
								<OPTION value="" selected>--ALL--</OPTION>
								<OPTION value="P">Processed</OPTION>
								<OPTION value="C">Closed</OPTION>
								<OPTION value="PD">Pending</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 114px; HEIGHT: 20px" colSpan="2"></TD>
						<TD style="HEIGHT: 20px" align="right" colSpan="2"></TD>
					</TR>
					<TR>
						<TD colSpan="3"><asp:label id="lblOSDate" runat="server" Width="320px" Height="12px"></asp:label></TD>
						<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
								onclick="return cmdSearch_onClick();" tabIndex="16" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
					</TR>
					<TR id="tdBtns" runat="server">
						<TD colSpan="6">&nbsp;<INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value="<" name="cmdPrev" runat="server"> Page
							<asp:label id="lblPageDetails" runat="server" Width="16px">1</asp:label>Of 
							&nbsp;
							<asp:label id="lblTotalRecords" runat="server" Width="16px">1</asp:label><INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value=">>" name="cmdLast" runat="server">
							<asp:label id="lblInstructionDetails" runat="server" Width="265px"></asp:label></TD>
					</TR>
					<TR id="tdXslt" runat="server">
						<TD style="HEIGHT: 51px" colSpan="6"><asp:xml id="xmlFreezeClosure" runat="server" TransformSource="css/NoticeClosure.xslt"></asp:xml></TD>
					</TR>
					<TR id="tdReason" runat="server">
						<TD colSpan="3">Reason For Closure&nbsp;<INPUT class="inputText" id="txtReason" style="WIDTH: 268px; HEIGHT: 20px" tabIndex="17"
								type="text" maxLength="255" size="39" name="txtReason" runat="server"><FONT color="red">*</FONT>
						</TD>
						<TD align="right" colSpan="3"><INPUT class="inputButton" id="CmdSubmit" style="WIDTH: 74px; HEIGHT: 20px" onclick="return IsNoticeSelected();"
								tabIndex="18" type="submit" value="Submit" name="CmdSubmit" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</BODY>
</HTML>

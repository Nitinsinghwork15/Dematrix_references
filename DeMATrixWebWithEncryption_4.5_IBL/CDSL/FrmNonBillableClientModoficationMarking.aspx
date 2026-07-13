<%@ Page language="c#" Codebehind="FrmNonBillableClientModoficationMarking.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FrmNonBillableClientModoficationMarking" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmNonBillableClientModoficationMarking</title>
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
		
		function chkModNo_onclick(mChkBoxCtrl)
		{
			var BillableFlagValue = "";
			if(mChkBoxCtrl.checked)
				BillableFlagValue = mChkBoxCtrl.value + "~N";
			else
				BillableFlagValue = mChkBoxCtrl.value + "~Y";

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
				
			function IsSelected()
			{
				var chkFlag = 0;
				for(var i = 0; i < document.getElementsByName("chkNonBillable").length; i++)
				{
					if(document.getElementsByName("chkNonBillable").item(i).checked)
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
				if((document.all("txtModiDateFrom").value != "dd/mm/yyyy") && (document.all("txtModiDateTo").value != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(document.all("txtModiDateFrom").value,document.all("txtModiDateTo").value);
					if(!retValCompare)
					{
						sError = sError + "From Modification date should be less than To Modification date.\n";
					}					
				}
				if((document.all("txtModiDateFrom").value != "dd/mm/yyyy") && (document.all("txtModiDateTo").value == "dd/mm/yyyy"))
				{
					sError = sError + "Enter Valid Date range.\n";
				}
				if((document.all("txtModiDateFrom").value == "dd/mm/yyyy") && (document.all("txtModiDateTo").value != "dd/mm/yyyy"))
				{
					sError = sError + "Enter Valid Date range.\n";
				}
				
				if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))
				{
					sError = sError + "Enter Valid Client range.\n";
				}
				if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
				{
					sError = sError + "Enter Valid Client range.\n";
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
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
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
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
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
					retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm"); 
					if (retVal 	!= null) 
					{ 
						document.all("txtBranch").value=retVal.BranchCode; 
					} 
					return;
				}
				
			function cmdClear_onClick()
			{
				document.all("txtBranch").value="";
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";
				document.all("txtModiDateFrom").value="dd/mm/yyyy";
				document.all("txtModiDateTo").value="dd/mm/yyyy";
				document.all("cboModificationType").selectedIndex=0;
				document.all("cboStatus").selectedIndex=0;
				
				document.all("tdSave").style.display = "none";
				document.all("tdXslt").style.display = "none";
				document.all("tdBtns").style.display = "none";
				
				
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
						else if (e.name == "txtModiDateFrom" ||	e.name == "txtModiDateFrom")
						{        
							e.onkeydown = new Function("date_onkeydown();");			
						}
					}      
					return true ;
				}

		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 88.11%; POSITION: absolute; TOP: 10px; HEIGHT: 258px">
			<form id="FrmNonBillableClientModoficationMarking" method="post" runat="server">
				<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 480px; WIDTH: 85px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; HEIGHT: 13px; BACKGROUND-COLOR: #ffffcc"
					runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
						runat="server">Hide Errors</span>
				</div>
				<div id="divErrors" style="Z-INDEX: 102; LEFT: 480px; WIDTH: 21.09%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0.01%; BACKGROUND-COLOR: gainsboro"
					runat="server"></SPAN></div>
				<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Height="16px" Width="320px" Font-Size="X-Small"> Non Billable Client Modification Marking</asp:label>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="100%" border="0">
					<TR>
						<TD colSpan="6"><asp:label id="lblMessage" runat="server" Width="216px" ForeColor="Red">lblMessage</asp:label></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 103px">Modification Type</TD>
						<TD style="WIDTH: 226px"><SELECT id="cboModificationType" style="WIDTH: 200px" tabIndex="1" name="cboModificationType"
								runat="server"></SELECT></TD>
						<TD style="WIDTH: 132px">Modification Date From</TD>
						<TD colSpan="2"><INPUT class="inputText" id="txtModiDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="2" type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11"
								value="dd/mm/yyyy" name="txtModiDateFrom" runat="server">&nbsp;To <INPUT class="inputText" id="txtModiDateTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="3" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtModiDateTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 103px; HEIGHT: 23px">Branch Code</TD>
						<TD style="WIDTH: 226px; HEIGHT: 23px"><INPUT class="inputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="6" size="6" name="txtBranch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_Onclick();"
								tabIndex="5" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
						<TD style="WIDTH: 132px; HEIGHT: 23px">
							Status</TD>
						<TD style="HEIGHT: 23px" colSpan="2"><SELECT id="cboStatus" style="WIDTH: 80px" tabIndex="6" name="cboStatus" runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="Y">Billable</OPTION>
								<OPTION value="N">Non Billable</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 103px; HEIGHT: 20px">Client&nbsp;ID From</TD>
						<TD style="WIDTH: 226px; HEIGHT: 20px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 80px; HEIGHT: 20px" disabled
								type="text" maxLength="8" size="6" name="txtFromDPID" runat="server" tabIndex="7">&nbsp;<INPUT class="InputText" id="txtFromClientId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="9" name="txtFromClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
								tabIndex="9" type="button" value="..." name="Button1">&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 132px; HEIGHT: 20px">To&nbsp;</TD>
						<TD style="HEIGHT: 20px" align="left" colSpan="2"><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 80px; HEIGHT: 20px" disabled
								type="text" maxLength="8" size="6" name="txtToClientDPID" runat="server" tabIndex="10">&nbsp;<INPUT class="InputText" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="8" size="9" name="txtToClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
								tabIndex="12" type="button" value="..." name="Button2"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 449px; HEIGHT: 18px" colSpan="4"></TD>
						<TD style="WIDTH: 211px; HEIGHT: 18px" align="right"><INPUT class="inputbutton" id="cmdSearch"  style="WIDTH: 74px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearch_onClick();" tabIndex="13" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="CmdClear" accesskey="C" style="WIDTH: 74px; HEIGHT: 20px" onclick="cmdClear_onClick();"
								tabIndex="14" type="submit" value="Clear" name="CmdClear" runat="server"></TD>
					</TR>
					<TR id="tdBtns" runat="server">
						<TD colSpan="6"><INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="15"
								type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="16"
								type="button" value="<" name="cmdPrev" runat="server"> Page
							<asp:label id="lblPageDetails" runat="server" Width="16px">1</asp:label>Of 
							&nbsp;
							<asp:label id="lblTotalRecords" runat="server" Width="16px">1</asp:label><INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="17"
								type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="18"
								type="button" value=">>" name="cmdLast" runat="server">
							<asp:label id="lblInstructionDetails" runat="server" Width="265px"></asp:label></TD>
					</TR>
					<TR id="tdXslt" runat="server">
						<TD style="HEIGHT: 51px" colSpan="6"><asp:xml id="xmlNonBillableMarking" runat="server" TransformSource="css/NonBillableClientMapping.xslt"></asp:xml></TD>
					</TR>
					<TR id="tdSave" runat="server">
						<TD style="WIDTH: 495px" colSpan="3">&nbsp;
						</TD>
						<TD align="right" colSpan="3"><INPUT class="inputButton" id="CmdSave" accesskey="S" style="WIDTH: 74px; HEIGHT: 20px" onclick="return IsSelected();"
								tabIndex="19" type="submit" value="Save" name="CmdSave" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</BODY>
</HTML>

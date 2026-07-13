<%@ Page language="c#" Codebehind="frmOSFreezeClosureAccount.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmOSFreezeClosureAccount" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmOSFreezeClosureAccount</title>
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
						alert("Please select Client Id(s).");
						return false;	
					}
					if(document.all("optDueDate").checked == false)
					{
						if(document.all("txtExecDate").value=="dd/mm/yyyy" )
						{
							alert("Please enter execution date.");
							return false;
						}
					}
					
					if(document.all("txtExecDate").value.trim() == "dd/mm/yyyy" )
					{
							alert("Execution date cannot be less than Business Date");
							return false;
					}	
					else if(document.all("txtExecDate").value.trim() != "dd/mm/yyyy" )
					{	
						var retValCompare = false; 
						var sToDate	 = document.all("hdnExecutionDate").value.trim();
						var sFromDate = document.all("txtExecDate").value.trim();
						retValCompare = compareDates(sToDate,sFromDate);
						if(!retValCompare)	
						{									
							alert("Execution date cannot be less than Business Date");
							return false;
						}										
					}	
					else
					{
						return true;
					}
			}			
			
			function cmdSearch_onClick()
			{
					var sError = "";
					if(document.all("txtBranch").value != "")
						{
							if((document.all("txtBranch").value.trim().length < 6) )
								{
									sError = sError + "Enter 6 digits Branch Code\n";
									document.all("txtBranch").value="";
									document.all("txtBranch").focus();
								}
						}
						if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
						{
							if((document.all("txtFromClientId").value.trim().length < 8) || (document.all("txtToClientId").value.trim().length < 8))
								{
									sError = sError + "Enter 8 digits Client ID\n";
									document.all("txtFromClientId").value="";
									document.all("txtToClientId").value="";
									document.all("txtFromClientId").focus();
									//return false;
								}
								else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
								{
									sError = sError + "From client Id should be less than To client id.\n";
									document.all("txtFromClientId").value="";
									document.all("txtToClientId").value="";
									document.all("txtFromClientId").focus();
									//document.all("pnlSearch").style["display"]="none"; 
									//return false;				
								}
						}
						if((document.all("txtFromDate").value != "dd/mm/yyyy") && (document.all("txtTodate").value != "dd/mm/yyyy"))
						{
							var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtTodate").value);
							if(!retValCompare)
							{
								sError = sError + "Due From date should be less than Due To date.\n";
								//document.all("pnlSearch").style["display"]="none";
								//return false;
							}					
						}
						if((document.all("txtNoticeDateFrom").value != "dd/mm/yyyy") && (document.all("txtNoticeDateTo").value != "dd/mm/yyyy"))
						{
							var retValCompare = compareDates(document.all("txtNoticeDateFrom").value,document.all("txtNoticeDateTo").value);
							if(!retValCompare)
							{
								sError = sError + "Notice From date should be less than Notice To date.\n";
								//document.all("pnlSearch").style["display"]="none";
								//return false;
							}					
						}
						if(sError != "")
						{
							alert(sError);
							//document.all("tblSearch").style["display"]="none";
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
					//document.all("txtName").value=retVal.BranchName; 
				} 
				return;
			}
		
			function addhandlers(f)
				{
					//cmdClear_onClick();
					
					for(var i = 0; i < f.length; i++)
					{
						var e = f[i];  
		         
						// numbers  
						if (e.name == "txtBranch" || e.name == "txtFromClientId" || e.name == "txtToClientId")
						{   
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						}
						else if (e.name == "txtFromDate" ||	e.name == "txtTodate" || e.name == "txtExecDate" || e.name == "txtNoticeDateFrom" || e.name == "txtNoticeDateTo")
						{        
							e.onkeydown = new Function("date_onkeydown();");			
						}
						
					}      
					return true ;
				}
			function chkDueDate_change()
			{
				if(document.all("optDueDate").checked==true)
				{	
					document.all("txtExecDate").readOnly=true;
				}
				else
				{
					document.all("txtExecDate").readOnly=false;
				}
			}
			

		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="frmOSFreezeClosureAccount" method="post" runat="server">
				<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
					runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
						runat="server">Hide Errors</span>
				</div>
				<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
					runat="server"></SPAN></div>
				<asp:label id="lblTitle" runat="server" Width="392px" CssClass="pagetitle">Freeze or Close Client Accounts with Outstandings</asp:label><br>
				<asp:label id="lblMessage" runat="server" Width="170px" ForeColor="Red">lblMessage</asp:label>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="1" width="100%" border="0">
					<TR>
						<TD width="105" style="WIDTH: 105px">Branch Type</TD>
						<TD colSpan="2" width="268" style="WIDTH: 268px"><INPUT id="OptDPBranch" tabIndex="1" type="radio" value="OptDPBranch" name="OptBranch"
								runat="server">&nbsp;Financial Detail-wise<INPUT id="OptChargeBranch" tabIndex="2" type="radio" value="OptChargeBranch" name="OptBranch"
								runat="server" CHECKED style="WIDTH: 22px; HEIGHT: 20px">&nbsp;Billing 
							Detail-wise</TD>
						<TD width="15%">Branch</TD>
						<TD colSpan="2" width="30%"><INPUT class="inputText" id="txtBranch" style="WIDTH: 110px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="6" size="6" name="txtBranch" runat="server">&nbsp;&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_Onclick();"
								tabIndex="4" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 105px">Client&nbsp;ID From</TD>
						<TD colSpan="2" style="WIDTH: 268px"><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="7" name="txtFromClientId" runat="server">
							<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
								tabIndex="6" type="button" value="..." name="Button1">&nbsp; To&nbsp;<INPUT class="InputText" id="txtToClientId" style="WIDTH: 77px; HEIGHT: 20px" tabIndex="7"
								type="text" maxLength="8" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
								tabIndex="8" type="button" value="..." name="Button2"></TD>
						<TD>
							Notice Type</TD>
						<TD colSpan="2"><SELECT id="cboNoticeType" style="WIDTH: 130px" tabIndex="9" name="cboNoticeType" runat="server">
								<OPTION value="0" selected>--ALL--</OPTION>
								<OPTION value="2">Freeze</OPTION>
								<OPTION value="3">Closure</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 105px">Notice Date From</TD>
						<TD colSpan="2" style="WIDTH: 268px"><INPUT class="inputText" id="txtNoticeDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="10" type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11" value="dd/mm/yyyy" name="txtNoticeDateFrom"
								runat="server">&nbsp; To&nbsp; <INPUT class="inputText" id="txtNoticeDateTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="11" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtNoticeDateTo" runat="server"></TD>
						<TD>Due Date From</TD>
						<TD colSpan="2"><INPUT class="inputText" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="12" type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11"
								value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp; To&nbsp; <INPUT class="inputText" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="13" type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 105px">Notice Status</TD>
						<TD colSpan="2" style="WIDTH: 268px"><SELECT id="cboNoticeStatus" style="WIDTH: 130px" tabIndex="14" name="cboNoticeStatus" runat="server">
								<OPTION value="" selected>--ALL--</OPTION>
								<OPTION value="P">Processed</OPTION>
								<OPTION value="C">Closed</OPTION>
								<OPTION value="PD">Pending</OPTION>
							</SELECT></TD>
						<TD>Status of Outstanding</TD>
						<TD colSpan="2"><SELECT id="cboOSStatus" style="WIDTH: 130px" tabIndex="15" name="cboOSStatus" runat="server">
								<OPTION value="" selected>--ALL--</OPTION>
								<OPTION value="P">Partially Paid</OPTION>
								<OPTION value="F">Fully Paid</OPTION>
								<OPTION value="PD">Pending</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD colSpan="4">
							<asp:Label id="lblOSDate" runat="server" Height="12px" Width="320px"></asp:Label>&nbsp;</TD>
						<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="S"
								onclick="return cmdSearch_onClick();" tabIndex="16" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
					</TR>
					<TR id="TRNvBtn" runat="server">
						<TD colSpan="3" style="WIDTH: 365px"><INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value="<" name="cmdFirst" runat="server">&nbsp; Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="21px">0</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">0</asp:label><INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled type="button"
								value=">>" name="cmdLast" runat="server">
							<asp:label id="lblTotalRecords" runat="server" Width="128px"></asp:label></TD>
						<TD style="WIDTH: 147px">
							<asp:label id="lblPageDetails" runat="server" Width="56px" Visible="False"></asp:label></TD>
						<TD style="WIDTH: 193px"></TD>
						<TD align="right"></TD>
					</TR>
					<TR id="TRXslt" runat="server">
						<TD style="HEIGHT: 59px" colSpan="6"><asp:xml id="xmlFreezeClosure" runat="server" TransformSource="css/OSFreezeClosureAcct.xslt"></asp:xml></TD>
					</TR>
					<TR id="TRExcDate" runat="server">
						<TD colSpan="4">&nbsp;<INPUT id="optDueDate" onclick="chkDueDate_change()" tabIndex="17" type="radio" CHECKED
								value="optDueDate" name="optDate" runat="server"> Due Date as Execution 
							Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="optExecDate" onclick="chkDueDate_change()" tabIndex="18" type="radio" value="optExecDate"
								name="optDate" runat="server">&nbsp;Specific Execution Date&nbsp; <INPUT class="inputText" id="txtExecDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="19" readOnly type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11" value="dd/mm/yyyy" name="txtExecDate" runat="server"></TD>
						<TD></TD>
						<TD align="right"><INPUT class="inputButton" id="CmdSubmit" style="WIDTH: 74px; HEIGHT: 20px" accessKey="u"
								onclick="return IsNoticeSelected();" tabIndex="20" type="submit" value="Submit" name="CmdSubmit"
								runat="server"></TD>
					</TR>
				</TABLE>
				<P></P>
				<P><INPUT id="hdnExecutionDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
						runat="server"></P>
			</form>
		</DIV>
	</BODY>
</HTML>

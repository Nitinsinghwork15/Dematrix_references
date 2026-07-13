<%@ Page language="c#" Codebehind="frmMarkNonBillableTxns.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmMarkNonBillableTxns" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmMarkNonBillableTxns</title>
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
	</HEAD>
	<BODY onload="InitializeMenuArea(); addhandlers(document.all)">
		<script>
		function IsRecordSelected()
		{
			var chkAuthFlag = 0;
			var chkMarkFlag = 0;
			var chkUnmarkFlag = 0;
			var chkCLIENT_WAIVERFlag = 0;
			var chkNSDL_WAIVERFlag = 0;
			for(var i = 0; i < document.getElementsByName("chkAuthorise").length; i++)
			{
				if(document.getElementsByName("chkAuthorise").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			for(var i = 0; i < document.getElementsByName("chkMark").length; i++)
			{
				if(document.getElementsByName("chkMark").item(i).checked )
				{
					chkMarkFlag = 1;
					break;
				}	
				
			}
			for(var i = 0; i < document.getElementsByName("chkUnmark").length; i++)
			{
				if(document.getElementsByName("chkUnmark").item(i).checked )
				{
					chkUnmarkFlag = 1;
					break;
				}	
				
			}
			for(var i = 0; i < document.getElementsByName("chkNSDL_WAIVER").length; i++)
			{
				if(document.getElementsByName("chkNSDL_WAIVER").item(i).checked )
				{
					chkNSDL_WAIVERFlag = 1;
					break;
				}	
				
			}
			for(var i = 0; i < document.getElementsByName("chkCLIENT_WAIVER").length; i++)
			{
				if(document.getElementsByName("chkCLIENT_WAIVER").item(i).checked )
				{
					chkCLIENT_WAIVERFlag = 1;
					break;
				}	
				
			}
			if(chkAuthFlag == 0 && chkMarkFlag == 0 && chkUnmarkFlag == 0)
			{
				alert("Please select Records");
				return false;	
			}
			if(chkMarkFlag == 1)
			{
				if(chkNSDL_WAIVERFlag == 0 && chkCLIENT_WAIVERFlag == 0)
				{
					alert("Please select Waiver");
					return false;	
				}
			}
			
			if(chkAuthFlag == 1)
			{
				if(document.all("hdnClientId").value != "")
				{
					if(document.all("hdnClientId").value == document.all("hdnSessionUserId").value)
					{
						alert("Maker and Checker can not be same.");
						return false;
					}
				}
			}
				return true;
		}
		function cmdSearch_Click()
		{
			var sError ="";
			if(document.all("txtClientId").value.length != 8 && document.all("txtClientId").value.length > 0)
			{
				sError = sError +"Please Enter 8 digit Client Id.\n";
			}
			if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
			{
				sError = sError +"Please Enter Bill Period.\n";
			}
			if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
			{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Date is greater than To Date.\n";
				}
			}
		
			if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid Bill Period range.\n";
			}
			if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid Bill Period range.\n";
			}
			if(sError != "")
			{
				alert(sError);
				return false;
			}
			
			return true;
		}
		function cmdClearOnclick()
		{
			document.all("lstInstructionCode").selectedIndex = 0;
			//document.all("lstDPMStatus").selectedIndex = 0;
			document.all("txtClientId").value = "";
			document.all("txtTargetClientId").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtTranctionNo").value = "";
			document.all("txtPledgeNo").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
		}
			function addhandlers(f)
			{
				for(var i = 0; i < f.length; i++)
				{
					var e = f[i];      
					
					if (e.name == "txtClientId" || e.name == "txtTargetClientId" || e.name == "txtTranctionNo" || e.name == "txtPledgeNo")
					{        
						e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
					}
					else  if (e.name == "txtFromDate" || e.name == "txtToDate")
					{        
						e.onkeydown = new Function("date_onkeydown();");								
					}
					else  if (e.name == "txtISINNo")
					{     
						e.onkeypress = new Function ("eventHandler('ISIN')");							
					}
					else
					{
						e.onkeypress = new Function ("eventHandler('STRING')") ;
					}
				}
			}
			
		function SelectAll()
		{
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkAuthorise')
				{
					e.checked=document.all("chkSelectAll").checked;
					
				}
			}
			
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkMark')
				{
					e.checked=document.all("chkSelectAllMark").checked;
					
				}
			}
			
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkUnmark')
				{
					e.checked=document.all("chkSelectAllUnmark").checked;
					
				}
			}
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkNSDL_WAIVER')
				{
					e.checked=document.all("chkSelectAllNSDL_WAIVER").checked;
					
				}
			}
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkCLIENT_WAIVER')
				{
					e.checked=document.all("chkSelectAllCLIENT_WAIVER").checked;
					
				}
			}
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkSameHolder')
				{
					if(!e.disabled)
					{
						e.checked=document.all("chkSelectAllIsSanemHolder").checked;
					}
					
				}
			}
		}		
		
		function cmdSearchClient_OnClick()
		{ 
			var oArg = new Object();
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);
			if (retVal != null)
			{ 
				document.all("txtClientId").value=retVal.ClientId;
			}
			return;
		}
		
		function cmdSearchTargetClient_OnClick()
		{ 
			var oArg = new Object();
			
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{ 
				document.all("txtTargetClientId").value=retVal.ClientId;
			}
			return;
			
		}
		
		function cmdSearchISINHelp_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtISINNo").value=retVal.Isin;
			}
			return;
		}
		</script>
		&nbsp;
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 98%; HEIGHT: 145px; VISIBILITY: visible; TOP: 5px; LEFT: 35px">
			<form id="frmfrmMarkNonBillableTxns" method="post" runat="server">
				<table>
					<tr>
						<td>
							<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 900px; HEIGHT: 216px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="0" cellPadding="1" align="left" border="0">
								<TR>
									<TD colSpan="5" style="HEIGHT: 60px">
										<TABLE width="100%">
											<TR>
												<TD>
													<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lbltitle" runat="server" CssClass="pagetitle" Width="375px">Mark Non Billable Transactions</asp:label></STRONG></FONT></DIV>
												</TD>
											</TR>
										</TABLE>
										<asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label>
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 18px">Bill Period From</TD>
									<TD style="WIDTH: 212px; HEIGHT: 18px"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="1"
											maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="red">*</FONT>&nbsp; 
										To <INPUT class="InputText" id="txtToDate" style="WIDTH: 76px; HEIGHT: 20px" tabIndex="2"
											maxLength="10" size="10" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT></TD>
									<TD style="WIDTH: 90px; HEIGHT: 18px">Instruction
									</TD>
									<TD style="HEIGHT: 18px"><SELECT id="lstInstructionCode" style="WIDTH: 216px" tabIndex="3" name="lstInstructionCode"
											runat="server">
											<OPTION selected></OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 19px">Client&nbsp;Id
									</TD>
									<TD style="WIDTH: 212px; HEIGHT: 19px"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="4"
											maxLength="8" size="7" name="txtClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick()"
											tabIndex="5" type="button" value="..." name="cmdFromSearchClient"><FONT color="red"></FONT></TD>
									<TD style="WIDTH: 90px; HEIGHT: 19px">Mark Status</TD>
									<TD style="WIDTH: 100px; HEIGHT: 19px"><SELECT id="lstMarkStatus" style="WIDTH: 216px" tabIndex="6" name="lstMarkStatus" runat="server">
											<OPTION value="ALL" selected>ALL</OPTION>
											<OPTION value="M">Marked</OPTION>
											<OPTION value="U">Unmarked</OPTION>
										</SELECT></TD>
									<TD style="HEIGHT: 19px"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 110px; HEIGHT: 14px">Target Client Id&nbsp;</td>
									<td style="WIDTH: 212px; HEIGHT: 15px"><INPUT class="inputtext" id="txtTargetClientId" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="7"
											maxLength="8" size="7" name="txtTargetClientId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchTargetClient" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchTargetClient_OnClick()" tabIndex="8" type="button" value="..." name="cmdFromSearchTargetClient"></td>
									<TD style="WIDTH: 90px; HEIGHT: 15px">Transaction No</TD>
									<TD style="WIDTH: 100px; HEIGHT: 15px"><INPUT class="inputtext" id="txtTranctionNo" style="WIDTH: 102px; HEIGHT: 20px" tabIndex="9"
											maxLength="14" size="18" name="txtTranctionNo" runat="server"></TD>
									<TD style="HEIGHT: 15px"></TD>
								</tr>
								<TR>
									<TD style="WIDTH: 110px; HEIGHT: 18px">
										ISIN&nbsp;</TD>
									<TD style="WIDTH: 212px; HEIGHT: 18px"><INPUT class="inputtext" id="txtISINNo" style="WIDTH: 98px; HEIGHT: 20px" tabIndex="10"
											maxLength="12" size="11" name="txtISINNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISINHelp" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISINHelp_Onclick();"
											tabIndex="11" name="cmd" value="...">...</BUTTON></TD>
									<TD style="WIDTH: 90px; HEIGHT: 18px">Pledge No.</TD>
									<TD style="WIDTH: 100px; HEIGHT: 18px"><INPUT class="inputtext" id="txtPledgeNo" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="12"
											maxLength="8" size="10" name="txtPledgeNo" runat="server"></TD>
									<TD style="HEIGHT: 18px"></TD>
								</TR>
								<tr>
									<TD style="WIDTH: 110px; HEIGHT: 18px"><label for="chkIsSameHolder">Is Same Holder TXN</label> </TD>
									<td colspan="3">
										<input type="checkbox"  id="chkIsSameHolder" value="Y" name="chkIsSameHolder" runat="server">
									</td>
								</tr>
								<TR>
									<TD style="WIDTH: 110px"></TD>
									<TD style="WIDTH: 212px; HEIGHT: 24px"></TD>
									<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdSearch_Click();"
											tabIndex="13" type="submit" value="Search" name="cmdSearch" accesskey="E" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClearOnclick()" tabIndex="14" type="button" value="Clear" name="cmdClear"></TD>
									<TD style="HEIGHT: 24px"></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
					<tr id="trMarkNonBillableTxn" runat="server">
						<td>
							<TABLE id="Table1" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 800px; HEIGHT: 216px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="0" cellPadding="1" align="left" border="0">
								<TR>
									<TD style="HEIGHT: 26px" colSpan="5"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Width="24px" Text="<<" Height="18px"></asp:button>&nbsp;<asp:button id="cndPreve" runat="server" CssClass="InputButton" Width="24px" Text="<" Height="18px"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" runat="server" CssClass="Inputbutton" Width="26px" Text=">" Height="18px"></asp:button>&nbsp;<asp:button id="cmdLast" runat="server" CssClass="InputButton" Width="23px" Text=">>" Height="18px"></asp:button><INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnClientId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="hdnClientId"
											runat="server"><INPUT id="txthdnDpmStatus" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnDpmStatus"
											runat="server"><INPUT id="txthdnInstCode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnInstCode"
											runat="server">
									</TD>
								</TR>
								<TR id="trNoRecords" runat="server">
									<TD id="tdNoRecords" style="HEIGHT: 26px" colSpan="5" runat="server">
										<asp:label id="lblNoRecords" runat="server" Width="128px" ForeColor="Red" Height="18px" Font-Size="X-Small">No Records Found</asp:label></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 26px" colSpan="5">
										<DIV id="dUnusedSlips" style="WIDTH: 900px; HEIGHT: 112px"><asp:xml id="xmlMarkNonBillableTxn" runat="server" TransformSource="css/NonBillableTrxnDetails.xslt"></asp:xml></DIV>
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="5" vAlign="top"><INPUT class="inputButton" id="cmdProcess" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											onclick="return IsRecordSelected();" tabIndex="20" type="submit" value="Process" name="cmdProcess" runat="server">
									</TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</BODY>
</HTML>

<%@ Page language="c#" Codebehind="FrmUndeliveredStatementTracking.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FrmUndeliveredStatementTracking" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmUndeliveredStatementTracking</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/validations.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="javascript">	
		var sError = "";
	
		function body_OnLoad()
		{
			document.all("txtDPID").readOnly = true;
			document.all("txtSearchDPId").readOnly = true;			
		}
		function addhandlers(f)
		{			
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];  
				if (e.name == "txtClientID" || e.name == "txtClientSearch" || e.name == "txtSearchStmtYear"
						|| e.name == "txtStmtYear" ||e.name =="txtPIN" ||e.name =="txtStatementNo")
				{   				
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				else if (e.name == "txtFromEntryDate" || e.name == "txtToEntryDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");			
				}
				
				else if((e.name == "txtEmailID1")||(e.name == "txtEmailID2")||(e.name == "txtEmailID3"))
				{
					var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;

					if(e.name == "txtEmailID1")
						e.onblur = new Function ("ValidateEmailId(document.all('txtEmailID1'),document.all('txtEmailID1').value)");
					if(e.name == "txtEmailID2")
						e.onblur = new Function ("ValidateEmailId(document.all('txtEmailID2'),document.all('txtEmailID2').value)");
					if(e.name == "txtEmailID3")
						e.onblur = new Function ("ValidateEmailId(document.all('txtEmailID3'),document.all('txtEmailID3').value)");
					
					continue;
				}    
				else
				{
				}																
			}      
			return true ;
		}			
		function lstDispatchMode_OnClick()
		{		
			if(document.all("lstDiapatchMode").value=="E")
			{
				document.all("trEmailDtls").style.display="inline";	
				document.all("trAddressDtls").style.display="none";	
			
			}
			else if(document.all("lstDiapatchMode").value=="P")
			{
				document.all("trAddressDtls").style.display="inline";
				document.all("trEmailDtls").style.display="none";	
			}
			else if(document.all("lstDiapatchMode").value=="B")
			{
				document.all("trAddressDtls").style.display="inline";
				document.all("trEmailDtls").style.display="inline";
			}
		}
	
		function cmdGetClient_OnClick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{			
				document.all("txtClientSearch").value=retVal.ClientId.substring(8,16);					
			}			
			return;
		}
		function CmdClearAddrDtls_OnClick()
		{
			document.all("txtAddress").value="";
			document.all("txtCity").value="";
			document.all("txtClientID").value="";
			document.all("txtLocality").value="";
			document.all("txtStreet").value="";
			document.all("txtPIN").value="";
			document.all("txtEmailID1").value="";
			document.all("txtEmailID2").value="";
			document.all("txtEmailID3").value="";
			document.all("txtRemark").value="";
			document.all("txtStatementNo").value="";	
			document.all("txtStmtYear").value="";
			document.all("lstDiapatchMode").selectedIndex=0;
			document.all("lstStmtMonth").selectedIndex=0;
			document.all("lstStmtType").selectedIndex=0;		
			document.all("cmdDelete").style.display = "none";
			document.all("cmdUpdate").style.display = "none";
			document.all("cmdNew").style.display = "inline";
			document.all("cmdSave").style.display = "inline";
			lstDispatchMode_OnClick();
		}
		
		function CmdClear_OnClick()
		{		
			document.all("txtClientSearch").value="";		
			document.all("txtSearchStmtYear").value="";	
			document.all("txtFromEntryDate").value="dd/mm/yyyy";	
			document.all("txtToEntryDate").value="dd/mm/yyyy";	
			document.all("trxmlContactInfo").style.display="none";
			document.all("trPaging").style.display="none";			
			document.all("lstDispatchModeSearch").selectedIndex=0;
			document.all("lstStmtMonthSearch").selectedIndex=0;
			document.all("lstStmtTypeSearch").selectedIndex=0;
			document.all("cmdDelete").style.display="none";
			document.all("cmdUpdate").style.display="none";	
			document.all("cmdSave").style.display="inline";	
			document.all("cmdNew").style.display="inline";	
			CmdClearAddrDtls_OnClick();
					
		}
		
		function cmdSearch_OnClick()
		{	
			sError="";			
			var sToDate	 = document.all("txtToEntryDate").value.trim();
			var sFromDate = document.all("txtFromEntryDate").value.trim();
				
			if((document.all("txtClientSearch").value =="") && (sFromDate =="dd/mm/yyyy" && sToDate =="dd/mm/yyyy") && (document.all("txtSearchStmtYear").value =="") )
			{			
				sError = sError + "Enter atleast one search filter from Statement Month & Year,Client Id, Entry Date From and To.\n";		
			}			
			/*if(document.all("txtClientSearch").value !="")
			{
				if(parseInt(document.all("txtClientSearch").value) == 0)
				{
					sError = sError + "Enter Valid ClientId.\n";
				}
			}*/
			if(document.all("txtSearchStmtYear").value != "")
			{	
				if(document.all("txtSearchStmtYear").value.length < 4  || parseInt(document.all("txtSearchStmtYear").value) == 0)
				{
					sError = sError + "Enter Valid Year.\n";		
				}
				else
				{
					if(document.all("lstStmtMonthSearch").value == "0")
					{
						sError = sError + "Select Statement month from the list.\n";		
					}
				}
			}
			if(sFromDate !="dd/mm/yyyy" && sToDate =="dd/mm/yyyy")		
			{
				sError = sError + "Enter Entry Date To\n";
			}
			if(sFromDate =="dd/mm/yyyy" && sToDate !="dd/mm/yyyy")		
			{
				sError = sError + "Enter Entry Date From\n";
			}
			if(sFromDate !="dd/mm/yyyy" && sToDate !="dd/mm/yyyy")		
			{		
				var retValCompare = false; 			
				retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{				
					sError = sError + "Entry To Date cannot be less than Entry From Date \n";
				}				
			}
			if(sError !="")
			{
				alert(sError);
				return false;
			}
			else
			{
				return true;					
			}
			return true;
		}
		function cmdShowFollowUpOrActionTaken_OnClick()
		{	
			if(document.all("txtClientID").value !="")
			{			
				var retVal;
				var oArg = new Object();
				var ViewMode  = "EXST";			
				var ClientID  =  document.all("txtDPID").value + document.all("txtClientID").value;
				oArg.ClientID = ClientID;
				oArg.ViewMode = "EXST";				
				retVal=window.showModalDialog("../CDSL/FrameActionOnUDSEntry.htm",oArg,"dialogWidth:920px;resizable=no; scrollbars=no;"); 		
				if(retVal != "")
				{			
					return true; 
				}
				else
				{
					return false ;
				}		
				return true;			
			}
			else
			{
				alert("Enter Client ID to show FollowUp Or ActionTaken details.");
				return false;
			}		
		}	
		
		function cmdDelete_OnClick()
		{
			var RetVal = confirm("Are you sure want to delete record for Client:[" + document.all("txtDPID").value +""+ document.all("txtClientID").value + "] ,\nDo you want to continue ?");
			if(RetVal==false)
				return false;
		}
		function  cmdNew_OnClick()
		{
			CmdClear_OnClick();
			document.getElementById("txtClientID").focus();
			return false;
		}
		function cmdSave_OnClick()
		{
			sError="";
			
			if(document.all("txtClientID").value =="" || document.all("txtClientID").value.trim().length <8)
			{
				sError = sError + "Enter Client Id,\n";
			}
			/*if(parseInt(document.all("txtClientID").value) == 0)
			{
				sError = sError + "Enter valid Client Id,\n";
			}*/
			if(document.all("txtStmtYear").value.trim() =="" )
			{
				sError = sError + "Enter Statement year,\n";
			}
			if(document.all("lstDiapatchMode").value == "E")
			{
				if(document.all("txtEmailID1").value.trim() =="" && document.all("txtEmailID2").value.trim() =="" &&
						document.all("txtEmailID3").value.trim() =="" )
				{
					sError = sError + "Enter one of the Email id from Email Id1/Email Id2/Email Id3.\n";
				}
			}	
			if(document.all("txtStmtYear").value != "")
			{	
				if(document.all("txtStmtYear").value.length < 4)
				{
					sError = sError + "Enter Valid Year.\n";		
				}
				else
				{
					if(document.all("lstStmtMonth").value == "0")
					{
						sError = sError + "Select Statement month from the list.\n";		
					}
				}
			}	
					
			if(document.all("lstStmtType").selectedIndex==0)
			{
				sError = sError + "Select Statement type,\n";
			}				
			if(document.all("lstStmtMonth").selectedIndex==0)
			{
				sError = sError + "Select Statement month.\n";
			}				
			if(sError !="")
			{	
				alert(sError);
				return false;			
			}
			else
			{
				return true;
			}
			return true;
		}
	
		function cmdViewCorresAddr_click()
		{
		
			if(document.all("txtClientID").value =="" || document.all("txtClientID").value.trim().length < 8)
			{
				alert("Enter Valid Client Id");
				document.all("chkAddress").checked  = false;			
			}		
			else
			{
				var ClientId = document.all("txtDPID").value +''+document.all("txtClientID").value;			
				GET_DECRIPTION_FOR_CODE('CORRADD_VIEW','CORRADD',ClientId,'');
			}
		}
	
		function chkAddress_click(bCopy)
		{
			if(bCopy)
			{
				if(document.all("txtClientID").value =="" || document.all("txtClientID").value.trim().length <8)
				{
					alert("Enter Valid Client Id");
				}
				else
				{
					var ClientId = document.all("txtDPID").value +''+document.all("txtClientID").value;			
					GET_DECRIPTION_FOR_CODE('CORRADD_COPY','CORRADD',ClientId,'txtAddress,txtStreet,txtLocality,txtCity,txtPIN');
				}
			}
		}
			
		</SCRIPT>
	</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all); body_OnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px;">
			<form id="FrmUndeliveredStatementTracking" method="post" runat="server">
				<table width="100%">
					<tr>
						<td vAlign="top" align="left" width="50%">
							<table width="100%">
								<tr>
									<td><asp:label id="lblTitle" runat="server" Width="100%" CssClass="pagetitle">Undelivered Statement Tracking</asp:label></td>
								</tr>
								<tr>
									<td><asp:label id="lblMessage" runat="server" Width="100%" ForeColor="Red"></asp:label></td>
								</tr>
								<tr>
									<td width="50%">
										<table id="tblClientDetails" width="100%" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid">
											<TBODY>
												<TR>
													<TD align="left" width="50%" colSpan="4"><STRONG>Undelivered Statement&nbsp; Search </STRONG>
													</TD>
												</TR>
												<TR>
													<TD align="left" width="50%"></TD>
													<TD style="WIDTH: 220px" align="left"></TD>
													<TD align="left"></TD>
													<TD align="left"></TD>
												</TR>
												<tr>
													<TD align="left" width="50%">Statement Month</TD>
													<td style="WIDTH: 220px" align="left"><SELECT id="lstStmtMonthSearch" style="WIDTH: 60px; HEIGHT: 17px" tabIndex="1" name="Select2"
															runat="server">
															<option value="0" selected>Select</option>
															<option value="1">Jan</option>
															<option value="2">Feb</option>
															<option value="3">Mar</option>
															<option value="4">Apr</option>
															<option value="5">May</option>
															<option value="6">Jun</option>
															<option value="7">Jul</option>
															<option value="8">Aug</option>
															<option value="9">Sep</option>
															<option value="10">Oct</option>
															<option value="11">Nov</option>
															<option value="12">Dec</option>
														</SELECT>&nbsp;<INPUT class="inputtext" id="txtSearchStmtYear" style="WIDTH: 44px; HEIGHT: 20px" tabIndex="1"
															type="text" maxLength="4" size="4" name="Text2" runat="server">
													</td>
													<TD align="left">Type</TD>
													<td align="left"><SELECT id="lstStmtTypeSearch" style="WIDTH: 135px" tabIndex="2" name="lstStmtTypeSearch"
															runat="server">
															<option value="0" selected>All</option>
															<option value="1">Transaction</option>
															<option value="2">Holding</option>
														</SELECT>
													</td>
												</tr>
												<TR>
													<TD align="left">Client Id</TD>
													<TD style="HEIGHT: 21px" align="left"><INPUT class="inputtext" id="txtSearchDPId" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="3"
															type="text" maxLength="8" size="5" readOnly name="txtSearchDPId" runat="server">&nbsp;<INPUT class="inputtext" id="txtClientSearch" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="3"
															type="text" onchange="addZerosToLeft(this);" maxLength="8" size="5" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdGetClient" onclick=" cmdGetClient_OnClick();" tabIndex="4"
															type="button" value="..." name="Button1"></TD>
													<TD align="left">Dispatch&nbsp;Mode</TD>
													<TD align="left"><SELECT id="lstDispatchModeSearch" style="WIDTH: 135px" tabIndex="5" name="cboStatus" runat="server">
															<option value="" selected>All</option>
															<option value="P">Physical</option>
															<option value="E">Email</option>
														</SELECT>
													</TD>
												</TR>
												<tr>
													<TD align="left">Entry&nbsp;DateFrom</TD>
													<td align="left" colSpan="1"><INPUT class="inputtext" id="txtFromEntryDate" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="6"
															type="text" maxLength="10" size="9" runat="server">
													</td>
													<TD align="left">To&nbsp;</TD>
													<td align="left"><INPUT class="inputtext" id="txtToEntryDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="7"
															type="text" maxLength="10" size="8" runat="server">
													</td>
												</tr>
									</td>
								</tr>
								<tr>
									<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 88px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdSearch_OnClick();" tabIndex="8" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 88px; HEIGHT: 20px" accessKey="l"
											onclick="CmdClear_OnClick();" tabIndex="9" type="button" value="Clear" name="Button1"></TD>
								</tr>
								<tr id="trPaging" runat="server">
									<TD align="left" colSpan="4"><INPUT class="inputbutton" id="cmdFirst" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="10"
											type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="11"
											type="button" value="<" name="cmdPrev" runat="server">&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>&nbsp;of
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="12"
											type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdLast" style="WIDTH: 25px; HEIGHT: 20px" tabIndex="13"
											type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblReocrds" runat="server" Width="164px"></asp:label></TD>
								</tr>
								<tr id="trxmlContactInfo" runat="server">
									<TD colSpan="4"><asp:xml id="xmlUDSEntryDetails" runat="server" TransformSource="css/UndeliveredStatementEntryDetails.xslt"></asp:xml></TD>
								</tr>
							</table>
						</td>
					</tr>
				</table>
				</TD>
				<td vAlign="top" align="left">
					<table id="tblUndeliveredStatementEntry" width="100%" border="0">
						<tr>
							<td colSpan="2">&nbsp;
							</td>
						</tr>
						<tr>
							<td colSpan="2"><STRONG><STRONG><STRONG>Undelivered Statement Entry</STRONG></STRONG></STRONG>
							</td>
						</tr>
						<tr>
							<td align="left" width="41%">Client ID</td>
							<td><INPUT class="inputtext" id="txtDPID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="14" type="text"
									maxLength="8" readOnly size="5" name="txtDPID" runat="server">&nbsp;<INPUT class="inputtext" id="txtClientID" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="14"
									type="text" onchange="addZerosToLeft(this);" maxLength="8" size="9" runat="server">&nbsp;<FONT color="red">*<INPUT id="hdnRejectionId" style="WIDTH: 8px; HEIGHT: 17px" type="hidden" size="1" value="0"
										runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 8px; HEIGHT: 17px" type="hidden" size="1" name="Hidden1"
										runat="server"></FONT></td>
						</tr>
						<tr>
							<td>Statement Type</td>
							<td><SELECT id="lstStmtType" style="WIDTH: 104px" tabIndex="15" name="lstStmtType" runat="server">
									<option value="0" selected>Select</option>
									<option value="1">Transaction</option>
									<option value="2">Holding</option>
								</SELECT>&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<tr>
							<td>Statement Month</td>
							<td><SELECT id="lstStmtMonth" style="WIDTH: 60px; HEIGHT: 16px" tabIndex="16" name="lstStmtMonth"
									runat="server">
									<option value="0" selected>Select</option>
									<option value="1">Jan</option>
									<option value="2">Feb</option>
									<option value="3">Mar</option>
									<option value="4">Apr</option>
									<option value="5">May</option>
									<option value="6">Jun</option>
									<option value="7">Jul</option>
									<option value="8">Aug</option>
									<option value="9">Sep</option>
									<option value="10">Oct</option>
									<option value="11">Nov</option>
									<option value="12">Dec</option>
								</SELECT><INPUT class="inputtext" id="txtStmtYear" style="WIDTH: 44px; HEIGHT: 20px" tabIndex="17"
									type="text" maxLength="4" size="2" name="txtStmtMonth" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<tr>
							<td>Statement No</td>
							<td><INPUT class="inputtext" id="txtStatementNo" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="18"
									type="text" maxLength="4" size="12" name="txtStatementNo" runat="server"></td>
						</tr>
						<tr>
							<td>Dispatch Mode</td>
							<td><SELECT id="lstDiapatchMode" style="WIDTH: 104px" onclick="lstDispatchMode_OnClick();" tabIndex="19"
									onchange="lstDispatchMode_OnClick();" name="lstDiapatchMode" runat="server">
									<option value="P" selected>Physical</option>
									<option value="E">Email</option>
								</SELECT>&nbsp;<FONT color="red">*</FONT>
							</td>
						</tr>
						<tr>
							<td align="right" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="inputbutton" id="cmdViewCorresAddr" title="View Correspondence Address" style="WIDTH: 267px; HEIGHT: 20px"
									accessKey="v" onclick="cmdViewCorresAddr_click()" tabIndex="20" type="button" value="View Correspondence Address" name="Button1" runat="server"></td>
							<td></td>
						</tr>
						<tr id="trAddressDtls" runat="server">
							<td width="100%" colSpan="2">
								<table width="100%">
									<tr>
										<td width="41%">Address On Statement Dispatched&nbsp;&nbsp;&nbsp;&nbsp;</td>
										<td align="left"><INPUT id="chkAddress" onclick="chkAddress_click(this.checked)" tabIndex="21" type="checkbox"
												value="Same as Address in System" name="chkAddress" runat="server"> Same as 
											Address in System
										</td>
									</tr>
									<TR>
										<td>Address/Bldg</td>
										<td><INPUT class="inputtext" id="txtAddress" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="22"
												type="text" maxLength="45" size="20" runat="server" width="200px"></td>
									</TR>
									<tr>
										<td>Street/Area</td>
										<td><INPUT class="inputtext" id="txtStreet" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="23"
												type="text" maxLength="45" size="20" runat="server"></td>
									</tr>
									<tr>
										<td>Locality</td>
										<td><INPUT class="inputtext" id="txtLocality" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="24"
												type="text" maxLength="45" runat="server"></td>
									</tr>
									<tr>
										<td>City</td>
										<td><INPUT class="inputtext" id="txtCity" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="25"
												type="text" maxLength="45" runat="server"></td>
									</tr>
									<tr>
										<td>PIN</td>
										<td><INPUT class="inputtext" id="txtPIN" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="26" type="text"
												maxLength="6" size="5" runat="server"></td>
									</tr>
								</table>
							</td>
						</tr>
						<tr id="trEmailDtls" runat="server">
							<td width="100%" colSpan="2">
								<table width="100%">
									<tr>
										<td width="41%">Email Id1</td>
										<td><INPUT class="inputtext" id="txtEmailID1" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="27"
												type="text" maxLength="50" runat="server"></td>
									</tr>
									<tr>
										<td>Email Id2</td>
										<td><INPUT class="inputtext" id="txtEmailID2" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="28"
												type="text" maxLength="50" runat="server"></td>
									</tr>
									<tr>
										<td>Email Id3
										</td>
										<td><INPUT class="inputtext" id="txtEmailID3" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="29"
												type="text" maxLength="50" runat="server"></td>
									</tr>
								</table>
							</td>
						</tr>
						<tr>
							<td width="41%">Reason For Delivery Failure
							</td>
							<td align="left"><textarea class="inputtext" id="txtRemark" style="WIDTH: 250px; HEIGHT: 30px" tabIndex="30"
									rows="2" cols="15" runat="server"> </textarea></td>
						</tr>
						<tr>
							<td align="right" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <input class="inputbutton" id="cmdShowFollowUpOrActionTaken" title="Followup or Action for Undelivered Statements"
									style="WIDTH: 267px; HEIGHT: 20px" accessKey="f" onclick="return cmdShowFollowUpOrActionTaken_OnClick();" tabIndex="31" type="button" value="Followup or Action for Undelivered Statements"
									runat="server">
							</td>
						</tr>
						<tr>
							<td align="right" colSpan="2"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 88px; HEIGHT: 20px" accessKey="n"
									onclick="return cmdNew_OnClick();" tabIndex="32" type="submit" value="New" name="cmdNew" runat="server"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 88px; HEIGHT: 20px" accessKey="s"
									onclick="return cmdSave_OnClick();" tabIndex="32" type="submit" value="Save" name="Button1" runat="server"><INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 88px; HEIGHT: 20px" accessKey="u"
									onclick="return cmdSave_OnClick();" tabIndex="33" type="submit" value="Update" name="cmdUpdate" runat="server"><INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 88px; HEIGHT: 20px" accessKey="d"
									onclick="return cmdDelete_OnClick();" tabIndex="34" type="submit" value="Delete" name="cmdDelete" runat="server">
								<INPUT class="inputbutton" id="cmdClearAddrDtls" style="WIDTH: 88px; HEIGHT: 20px; value: "
									accessKey="c" onclick="CmdClearAddrDtls_OnClick();" tabIndex="35" type="button" value="Clear"
									name="Button1"></td>
						</tr>
					</table>
				</td>
				</TR></TBODY></TABLE>
			</form>
		</DIV>
	</body>
</HTML>

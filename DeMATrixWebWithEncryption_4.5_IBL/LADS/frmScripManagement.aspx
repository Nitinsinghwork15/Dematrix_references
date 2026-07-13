<%@ Page language="c#" Codebehind="frmScripManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmScripManagement" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>LADS Scrip Master</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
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
		<SCRIPT language="Javascript">
		function cmdDelete_click()
		{
			var retVal;
			retVal=prompt("Do you really want to delete the record, if yes the Enter Deletion Reason else click cancel","");
			if(retVal == null)
				return false;
			document.all("hdnAcctDeletionReason").value = retVal;
			return true;
		}
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("../NSDL//FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtIsin").value=retVal.Isin;
				document.all("txtCompanyName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
			return;
		}
		function cmdISINTabSearch_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("../NSDL//FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtSearchIsin").value=retVal.Isin;
				document.all("txtSearchCompanyName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
			return;
		}
		
		function cmdClear_onClick()
		{
			document.all("txtSearchIsin").value = "";
			document.all("txtSearchCompanyName").value = "";
			document.all("txtSearchSymbol").value = "";
			document.all("txtSearchSeries").value = "";
			document.all("txtSearchBseCode").value = "";
			document.all("txtSearchOthExchange").value = "";
			document.all("txtSearchMargin").value = "";
			document.all("lstSeachScripCategory").selectedIndex = 0;
			document.all("lstSearchStatus").selectedIndex = 0;
			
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
		function ValidateEntry()
		{
			var sErrors = "";
			if(document.all("txtIsin").value.trim() == "")
			{
				sErrors = sErrors + "<LI> ISIN Missing.";			
			}
			if(document.all("txtCompanyCode").value.trim() == "")
			{
				sErrors = sErrors + "<LI> Company Missing.";			
			}
			/*if(document.all("txtScripCategory").value.trim() == "")
			{
				sErrors = sErrors + "<LI> Scrip Category Missing.";			
			}*/
			if(document.all("txtSymbol").value.trim() == "")
			{
				sErrors = sErrors + "<LI> Symbol Missing.";			
			}
			if(document.all("txtMargin").value.trim() == "")
			{
				sErrors = sErrors + "<LI> Margin Missing.";			
			}
			if(document.all("txtMargin").value.trim() != "" )
			{
				var ClientMargin = 0;
				ClientMargin= document.all("txtMargin").value.trim();
				if(ClientMargin > 100)
				{
					sErrors = sErrors + "<LI> Margin cannot be greater than 100.";			
				}
			}
			if(document.all("txtExposureLimit").value.trim() != "" )
			{
				var ExposureLimit = 0;
				ExposureLimit = document.all("txtExposureLimit").value.trim();
				var PaidUpCapatil = 0;
				PaidUpCapatil = document.all("txtPaidUPCapital").value.trim();
				if(ExposureLimit > ((PaidUpCapatil * 30)/100))
				{
					sErrors = sErrors + "<LI> ExposureLimit cannot be greater than 30% of Paid Up Capatil.";			
				}
			}
			
			
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				//clearDetails();
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors ";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
		}
		function cmdNew_onClick()
		{
			
			document.all("txtIsin").value = "";
			document.all("txtCompanyName").value = "";
			document.all("txtCompanyCode").value = "";
			//document.all("txtScripCategory").value = "";
			document.all("lstScripCategory").selectedIndex = 0;
			document.all("txtSymbol").value = "";
			document.all("txtSeries").value = "";
			document.all("txtBSECode").value = "";
			document.all("txtOtherExchange").value = "";
			document.all("txtMargin").value = "";
			document.all("txtFaceValue").value = "";
			document.all("txtPaidUPCapital").value = "";
			document.all("txtExposureLimit").value = "";
			document.all("txtRemarks").value = "";
			document.all("cmdSave").style.display = "inline";
			
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="";
			
		}
		
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
					    
				// Dates        
				if (e.name == "txtSearchMappingDateFrom" || 
					e.name == "txtSearchMappingDateTo")
					{        
						e.onkeydown = new Function("date_onkeydown();");		
						continue;
					}    
		      			// numbers         
				else if (e.name == "txtSearchClientIDFrom" ||
					e.name == "txtSearchClientIDTo" ||
					e.name == "txtSearchBranchCode"
					)
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
					continue;
				}  
				else if (e.name == "txtMargin" ||
						e.name == "txtPaidUPCapital" ||
						e.name == "txtExposureLimit" ||
						e.name == "txtFaceValue" ||
						e.name == "txtSearchMargin" 
						)		
					{        
						e.onkeypress = new Function ("eventHandler('AMOUNT','.')") ;	
						continue;
					}  
				else if (e.name == "txtIsin" ||
						 e.name == "txtSearchIsin" 
						)
					{    
						e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
						continue;
					}  
				else if (e.name == "txtSearchAcctIDFrom" || 
						e.name == "txtSearchAcctIDTo" || 
						e.name == "txtSearchDPID")
						{
							e.onkeypress = new Function ("eventHandler('SLIP')");	
							
						}
				else if (e.name == "txtCompanyName" || 
						e.name == "txtCompanyCode" || 
						e.name == "txtSymbol" ||
						e.name == "txtSeries" ||
						e.name == "txtBSECode" ||
						e.name == "txtRemarks" ||
						e.name == "txtOtherExchange" ||
						e.name == "txtSearchCompanyName" ||
						e.name == "txtSearchSymbol" ||
						e.name == "txtSearchSeries" ||
						e.name == "txtSearchBseCode" 
						)
						{
							//e.onkeypress = new Function ("eventHandler('SLIP')");	
							var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
							e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
							continue;
							
						}		
				/*else
				{
					var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
					continue;
				} */
			}               
				return true ;
			    
		}
		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);">
		<form id="frmScripManagement" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<TABLE id="OuterFrame" align="center" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Width="413px"
								Font-Bold="True">LADS Scrip Management</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
								ForeColor="#C00000"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE style="WIDTH: 100%">
								<TR>
									<TD style="WIDTH: 50%" vAlign="top">
										<TABLE style="WIDTH: 100%">
											<TR>
												<TD style="WIDTH: 82px"></TD>
												<TD colSpan="3"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px">ISIN</TD>
												<TD style="WIDTH: 95px"><INPUT class="inputtext" id="txtIsin" onblur="" style="WIDTH: 96px; HEIGHT: 20px" type="text"
														maxLength="12" size="10" name="txtIsin" runat="server"></TD>
												<TD style="WIDTH: 104px"><BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
														name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
												<TD><INPUT id="hdnAcctDeletionReason" style="WIDTH: 18px; HEIGHT: 17px" type="hidden" size="1"
														name="hdnVoucherDtlsValues" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px">Name</TD>
												<TD colSpan="3"><INPUT class="inputtext" id="txtCompanyName" style="WIDTH: 248px; HEIGHT: 20px" readOnly
														type="text" maxLength="14" size="36" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px">Code</TD>
												<TD style="WIDTH: 95px"><INPUT class="inputtext" id="txtCompanyCode" onblur="" style="WIDTH: 96px; HEIGHT: 20px"
														type="text" maxLength="8" size="10" name="txtIsin" runat="server"></TD>
												<TD style="WIDTH: 104px">Category</TD>
												<TD><SELECT id="lstScripCategory" style="WIDTH: 120px; HEIGHT: 20px" name="lstScripCategory"
														runat="server">
														<OPTION value="A" selected>Approved</OPTION>
														<OPTION value="U">Unapproved</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px">NSE Symbol</TD>
												<TD style="WIDTH: 95px"><INPUT class="inputtext" id="txtSymbol" onblur="" style="WIDTH: 96px; HEIGHT: 20px" type="text"
														maxLength="10" size="10" name="txtSymbol" runat="server"></TD>
												<TD style="WIDTH: 104px">NSE Series</TD>
												<TD><INPUT class="inputtext" id="txtSeries" onblur="" style="WIDTH: 96px; HEIGHT: 20px" type="text"
														maxLength="2" size="10" name="txtSeries" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px">BSE CODE</TD>
												<TD style="WIDTH: 95px"><INPUT class="inputtext" id="txtBSECode" onblur="" style="WIDTH: 96px; HEIGHT: 20px" type="text"
														maxLength="10" size="10" name="txtBSECode" runat="server"></TD>
												<TD style="WIDTH: 104px">Other Exchange</TD>
												<TD><INPUT class="inputtext" id="txtOtherExchange" onblur="" style="WIDTH: 96px; HEIGHT: 20px"
														type="text" maxLength="10" size="10" name="txtOtherExchange" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px; HEIGHT: 19px">Margin</TD>
												<TD style="WIDTH: 95px; HEIGHT: 19px"><INPUT class="inputtext" id="txtMargin" onblur="" style="WIDTH: 96px; HEIGHT: 20px" type="text"
														maxLength="9" size="10" name="txtMargin" runat="server"></TD>
												<TD style="WIDTH: 104px; HEIGHT: 19px">Paid Up Capital</TD>
												<TD style="HEIGHT: 19px"><INPUT class="inputtext" id="txtPaidUPCapital" onblur="" style="WIDTH: 96px; HEIGHT: 20px"
														type="text" maxLength="9" size="10" name="txtPaidUPCapital" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px">Face Value</TD>
												<TD style="WIDTH: 95px"><INPUT class="inputtext" id="txtFaceValue" onblur="" style="WIDTH: 96px; HEIGHT: 20px"
														type="text" maxLength="9" size="10" name="txtFaceValue" runat="server"></TD>
												<TD style="WIDTH: 104px">Exposure Limit</TD>
												<TD><INPUT class="inputtext" id="txtExposureLimit" onblur="" style="WIDTH: 96px; HEIGHT: 20px"
														type="text" maxLength="9" size="10" name="txtExposureLimit" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px; HEIGHT: 20px">Remark</TD>
												<TD style="WIDTH: 220px; HEIGHT: 20px" colSpan="3"><INPUT class="inputtext" id="txtRemarks" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="50" size="29" name="txtRemarks" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 82px; HEIGHT: 20px"></TD>
												<TD style="WIDTH: 220px; HEIGHT: 20px" colSpan="3"></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdActivate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px; TEXT-DECORATION: none"
														accessKey="S" type="submit" value="Activate" name="cmdActivate" runat="server"><INPUT class="inputbutton" id="cmdSuspend" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px; TEXT-DECORATION: none"
														accessKey="S" type="submit" value="Suspend" name="cmdSuspend" runat="server"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
														onclick="cmdNew_onClick();" type="button" value="New" name="cmdNew" runat="server"><INPUT class="inputbutton" id="cmdAuthorize" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" type="submit" value="Authorize" name="cmdAuthorize" runat="server"><INPUT class="inputbutton" id="cmdDelete" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px; TEXT-DECORATION: none"
														accessKey="S" onclick="return cmdDelete_click();" type="submit" value="Delete" name="cmdDelete" runat="server"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return ValidateEntry();" type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 72px; HEIGHT: 20px"
														accessKey="S" onclick="return ValidateEntry();" type="submit" value="Update" name="cmdUpdate" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
									<TD style="WIDTH: 50%" vAlign="top">
										<TABLE style="WIDTH: 50%">
											<TR>
												<TD>ISIN</TD>
												<TD><INPUT class="inputtext" id="txtSearchIsin" style="WIDTH: 104px; HEIGHT: 20px" type="text"
														maxLength="12" size="12" name="txtSearchIsin" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdIsinTabSearch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdISINTabSearch_Onclick();"
														name="cmd1" type="button" runat="server" value="...">...</BUTTON></TD>
												<TD>Company Name</TD>
												<TD><INPUT class="inputtext" id="txtSearchCompanyName" style="WIDTH: 166px; HEIGHT: 20px" type="text"
														maxLength="50" size="22" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD>Symbol</TD>
												<TD><INPUT class="inputtext" id="txtSearchSymbol" style="WIDTH: 104px; HEIGHT: 20px" type="text"
														maxLength="14" size="12" name="Text2" runat="server"></TD>
												<TD>Series</TD>
												<TD><INPUT class="inputtext" id="txtSearchSeries" style="WIDTH: 104px; HEIGHT: 20px" type="text"
														maxLength="14" size="12" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD>BSE Code</TD>
												<TD><INPUT class="inputtext" id="txtSearchBseCode" style="WIDTH: 104px; HEIGHT: 20px" type="text"
														maxLength="9" size="12" name="Text2" runat="server"></TD>
												<TD>Other Exchange</TD>
												<TD><INPUT class="inputtext" id="txtSearchOthExchange" style="WIDTH: 104px; HEIGHT: 20px" type="text"
														maxLength="9" size="12" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD>Margin</TD>
												<TD><INPUT class="inputtext" id="txtSearchMargin" style="WIDTH: 104px; HEIGHT: 20px" type="text"
														maxLength="9" size="12" name="Text2" runat="server"></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Scrip Category</TD>
												<TD><SELECT id="lstSeachScripCategory" style="WIDTH: 120px; HEIGHT: 20px" name="lstClientType"
														runat="server">
														<option value="All" selected>All</option>
														<option value="A">Approved</option>
														<option value="U">Unapproved</option>
													</SELECT></TD>
												<TD>Status</TD>
												<TD><SELECT id="lstSearchStatus" style="WIDTH: 180px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
											</TR>
											<TR>
												<TD><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
														runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
														runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="hdnUser" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnUser"
														runat="server"></TD>
												<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														type="submit" value="Search" name="cmdSearch" runat="server"> <INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="cmdClear_onClick();" type="button" value="Clear" name="cmdClear" runat="server"></TD>
											</TR>
											<TR>
												<TD colSpan="4"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<" name="cmdFirst" runat="server">
													<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label><INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">>" name="cmdLast" runat="server">
													<asp:label id="lblTotalRecords" runat="server" Width="174px"></asp:label></TD>
											</TR>
											<TR>
												<TD colSpan="4"><asp:xml id="XmlScripMaster" runat="server" TransformSource="css/ScripMasterList.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				</TD></TR></TABLE></DIV>
			<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 2px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><SPAN id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</SPAN>
		</DIV>
		<DIV id="divErrors" style="Z-INDEX: 103; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
		</form>
	</BODY>
</HTML>

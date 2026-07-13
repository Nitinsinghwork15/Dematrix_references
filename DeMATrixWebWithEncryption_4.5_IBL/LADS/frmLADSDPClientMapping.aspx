<%@ Page language="c#" Codebehind="frmLADSDPClientMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmLADSDPClientMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Map DP Clients with LADS Account</title>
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
		<!--<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript">
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
			//alert(retVal.ClientId);
			if(retVal == null)
			{
				return;
			}	
			var DpId= "";
			DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			document.all("txtDPID").value=DpId;
			document.all("txtClientID").value=retVal.ClientId.trim();;
			document.all("txtFirstHolderName").value=retVal.FirstHolderName;
			document.all("txtSecondHolderName").value=retVal.SecondHolderName;
			document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
			document.all("txtAddress1").value=retVal.FIRST_HOLDER_ADDRESS_1;   
			document.all("txtAddress2").value=retVal.FIRST_HOLDER_ADDRESS_2;   
			document.all("txtAddress3").value=retVal.FIRST_HOLDER_ADDRESS_3;   
			document.all("txtAddress4").value=retVal.FIRST_HOLDER_ADDRESS_4;   
			document.all("txtCity").value=retVal.FIRST_HOLDER_ADDRESS_4;
			document.all("txtPin").value=retVal.FIRST_HOLDER_PIN;
			document.all("txtPhone").value=	retVal.FIRST_HOLDER_PHONE;			
			document.all("txtEmailID").value="";
			//document.all("txtClientID").value=retVal.ClientId.trim();
			//document.all("txtAcctName").value=retVal.FirstHolderName.trim();
			//document.all("txtFirstHolderName").value=retVal.FirstHolderName.trim();
			//	document.all("txtSecondHolderName").value=retVal.SecondHolderName.trim();
			//	document.all("txtThirdHolderName").value=retVal.ThirdHolderName.trim();
			//	
				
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
			function validateSearchFilter()
			{
				
				var sErrors="";
				
				if((document.all("txtSearchMappingDateTo").value =="dd/mm/yyyy") || (document.all("txtSearchMappingDateTo").value==""))
				{
				
					if((document.all("txtSearchMappingDateFrom").value !="dd/mm/yyyy") && (document.all("txtSearchMappingDateFrom").value!=""))
					{
					
						sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
					}
				}
				
				if((document.all("txtSearchMappingDateFrom").value =="dd/mm/yyyy") || (document.all("txtSearchMappingDateFrom").value==""))
				{
				
					if((document.all("txtSearchMappingDateTo").value !="dd/mm/yyyy") && (document.all("txtSearchMappingDateTo").value!=""))
					{
						sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
					}
				}
				var FromDate = document.all("txtSearchMappingDateFrom").value;
				var ToDate = document.all("txtSearchMappingDateTo").value;
				
				if(!ValidateDate(FromDate))
				{
					sErrors = sErrors +"<LI> Invalid From Date";
				}
							
				if(!ValidateDate(ToDate))
				{
					sErrors = sErrors +"<LI>  Invalid To Date";
				}
				if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(FromDate,ToDate))
					{
						sErrors = sErrors +"<LI> To Date Must be Greater than From Date";
					
					}
					
				}
				var FClientId;
				var TClientId;
				
				FClientId= document.all("txtSearchClientIDFrom").value;
				TClientId = document.all("txtSearchClientIDTo").value;
				if(FClientId.length ==0 && TClientId.length != 0)
				{
					
					sErrors = sErrors + "<LI> From ClientId Missing";
				}
				if(TClientId.length ==0 && FClientId.length != 0)
				{
					
					sErrors = sErrors + "<LI> To ClientId Missing";
				}
				if (FClientId != "" && TClientId != "" )
				{
					if(FClientId > TClientId )
					{
						sErrors = sErrors + "<LI> From ClientId cannot be greater than To ClientId";
					}
				}	
				var FAcctId;
				var TAcctId;
				FAcctId= document.all("txtSearchAcctIDFrom").value;
				TAcctId = document.all("txtSearchAcctIDTo").value;
				if(FAcctId.length ==0 && TAcctId.length != 0)
				{
					sErrors = sErrors + "<LI> From AccountId Missing";
				}
				if(TAcctId.length ==0 && FAcctId.length != 0)
				{
					sErrors = sErrors + "<LI> To AccountId Missing";
				}
				if(FAcctId != "" && TAcctId != "" ) 
				{
					if(FAcctId > TAcctId )
					{
						sErrors = sErrors + "<LI> Enter Valid AccountId Range";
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
					
					document.all("DivToggleErros").style.display="block";
					document.all("DivToggleErros").style.visibility="visible";
					
					return false;			
				}
			}
		
		function cmdClear_onClick()
		{
			document.all("txtSearchBranchCode").value="";
			document.all("txtSearchDPID").value="";
			document.all("txtSearchAcctIDFrom").value="";
			document.all("txtSearchAcctIDTo").value="";
			document.all("txtSearchClientIDFrom").value="";
			document.all("txtSearchClientIDTo").value="";
			document.all("txtSearchMappingDateFrom").value="dd/mm/yyyy";
			document.all("txtSearchMappingDateTo").value="dd/mm/yyyy";
		}
		
		function cmdNew_onClick()
		{
			
			document.all("txtAcctID").value="";
			document.all("txtAcctName").value="";
			document.all("txtClientID").value="";
			document.all("txtFirstHolderName").value="";
			document.all("txtSecondHolderName").value="";
			document.all("txtThirdHolderName").value="";
			document.all("txtAddress1").value="";
			document.all("txtAddress2").value="";
			document.all("txtAddress3").value="";
			document.all("txtAddress4").value="";
			document.all("txtCity").value="";
			document.all("txtPin").value="";
			document.all("txtPhone").value="";
			document.all("txtEmailID").value="";
			document.all("txtDPID").value="";
			document.all("cmdSave").style.display	= "inline";
			document.all("cmdUpdate").style.display	= "none";
			document.all("cmdDelete").style.display	= "none";
			document.all("cmdAuthorize").style.display	= "none";
			document.all("cmdNew").style.display	= "inline";
			document.all("cmdRemove").style.display	= "none";
			document.all("cmdRenew").style.display	= "none";
			 
		}	
		function body_onload()
		{
			var BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			var BrCode = window.parent.frames("Header").document.all('lblBranch').innerText
			var SearchLADSAcctIDFrom = "";
			var BranchCodeLen = BranchCode.length;
			BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
			var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtSearchMappingDateFrom").value=="dd/mm/yyyy" ||document.all("txtSearchMappingDateFrom").value=="")
			{
				document.all("txtSearchMappingDateFrom").value=businessdate;
			}
			if(document.all("txtSearchMappingDateTo").value=="dd/mm/yyyy" ||document.all("txtSearchMappingDateTo").value=="")
			{
				document.all("txtSearchMappingDateTo").value=businessdate;
			}
			
			document.all("cmdSave").style.display	= "inline";
			document.all("cmdUpdate").style.display	= "none";
			document.all("cmdDelete").style.display	= "none";
			document.all("cmdAuthorize").style.display	= "none";
			document.all("cmdNew").style.display	= "inline";
			document.all("cmdRemove").style.display	= "none";
			document.all("cmdRenew").style.display	= "none";
			//document.all("txtSeq803").value="L801"+BranchCode;
			//document.all("txtSeqTo").value="L801"+BranchCode;
			//document.all("txtSeqFrom").value="L801"+BranchCode;
			//document.all("txtSeqTo").readOnly=true;
			//document.all("txtSeqFrom").readOnly=true;
			if (BrCode=="000000")
			{
				document.all("txtSeqTo").readOnly=false;
				document.all("txtSeqFrom").readOnly=false;
			}
			else
			{
				document.all("txtSeq803").readOnly=true;
				document.all("txtSeqTo").readOnly=true;
				document.all("txtSeqFrom").readOnly=true;
			}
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
						//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
						e.onkeydown = new Function("date_onkeydown();");		
						
						continue;
						
					}    
		      			// numbers         
				else if (e.name == "txtClientID" ||
					e.name == "txtSearchClientIDFrom" ||
					e.name == "txtSearchClientIDTo" ||
					e.name == "txtSearchBranchCode"
					)
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
					continue;
				}  
				else if (e.name == "txtAcctID" || 
						e.name == "txtSearchAcctIDFrom" || 
						e.name == "txtSearchAcctIDTo" || 
						e.name == "txtDPID" || 
						e.name == "txtSearchDPID"
						)
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
					
				}
				else if (e.name == "txtPin")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','.')") ;	
					continue;
				}
				else if( e.name == "txtPhone" )
				{
					var genericMask  = "\\\\!#$%^&*\\';:{}<>[]?+=|\"";          
					e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask+"');") ;
					continue;
				}       
				else if(e.name == "txtEmailID")
				{
					var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailID'),document.all('txtEmailID').value)");
					continue;
				}       
				else if (e.name == "txtShortName")
				{	
						var genericMask  = "!@#$%^&*_\\'{}\\\\<>[]?+=|\"";            
						e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;							
						continue;			
				}
				else if ((e.name == "txtAddress1") || 
						(e.name == "txtAddress2") || 
						(e.name == "txtAddress3") || 
						(e.name == "txtAddress4")
						)
				{	
					
					var genericMask  ="!#$%&;:~*\{}\\>=";            
					e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
					continue;
					
				}
				//else
				//{
					
				//	var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
				//	e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
				//	continue;
				//} 
			}               
				return true ;
		      
		}
		</SCRIPT>
	</HEAD>
	<BODY onload="InitializeMenuArea();body_onload();addhandlers(document.all);">
		<form id="frmLADSDPClientMapping" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<TABLE id="OuterFrame" style="WIDTH: 727px; HEIGHT: 388px" width="727" align="center" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">Map DP Clients with LADS Account</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label></TD>
					</TR>
					<TR>
						<TD vAlign="top">
							<TABLE style="WIDTH: 696px; HEIGHT: 343px">
								<TR>
									<TD style="WIDTH: 334px" vAlign="top">
										<TABLE style="WIDTH: 328px; HEIGHT: 328px">
											<TR>
												<TD style="WIDTH: 351px">LADS Acct ID</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtSeq803" style="WIDTH: 54px; HEIGHT: 20px" type="text" maxLength="7"
														size="3" name="txtSeq803" runat="server">&nbsp;<INPUT class="inputtext" id="txtAcctID" onblur="getLADSMappedDPClientsNameForDPMapClient(document.all('txtSeq803').value + document.all('txtAcctID').value);"
														style="WIDTH: 54px; HEIGHT: 20px" type="text" maxLength="7" onchange="addZerosToLeft(this);" size="3" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803','txtAcctID',null,null,null,null);"
														type="button" runat="server" value="Save">...</BUTTON></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px; HEIGHT: 23px">Acct Name</TD>
												<TD style="WIDTH: 220px; HEIGHT: 23px"><INPUT class="inputtext" id="txtAcctName" style="WIDTH: 208px; HEIGHT: 20px" readOnly type="text"
														maxLength="14" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 18px">Client ID</TD>
												<TD style="WIDTH: 220px; HEIGHT: 18px"><INPUT class="inputtext" id="txtDPID" style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="8"
														size="5" name="Text2" runat="server">&nbsp;<INPUT class="inputtext" id="txtClientID" style="WIDTH: 64px; HEIGHT: 20px" type="text"
														maxLength="8" size="4" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
														onclick="return cmdSearchSourceClient_Onclick();" type="button" runat="server" value="Save">...</BUTTON><INPUT id="chkValuation" type="checkbox" CHECKED runat="server">&nbsp;Valuation</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">First Holder</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtFirstHolderName" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="45" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">Second Holder</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtSecondHolderName" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="45" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">Third Holder</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtThirdHolderName" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="45" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">Address</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtAddress1" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="50" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px"></TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtAddress2" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="50" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px"></TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtAddress3" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="50" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px"></TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtAddress4" style="WIDTH: 208px; HEIGHT: 20px" type="text"
														maxLength="50" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">City / Pin</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtCity" style="WIDTH: 128px; HEIGHT: 20px" type="text" maxLength="50"
														size="16" name="Text2" runat="server">&nbsp;<INPUT class="inputtext" id="txtPin" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="6"
														size="8" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">Phone</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtPhone" style="WIDTH: 120px; HEIGHT: 20px" type="text" maxLength="50"
														size="14" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px">E-mail</TD>
												<TD style="WIDTH: 220px"><INPUT class="inputtext" id="txtEmailID" style="WIDTH: 210px; HEIGHT: 20px" type="text"
														maxLength="50" size="29" name="Text2" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 351px" align="right" colSpan="2"><INPUT class="inputbutton" id="cmdRenew" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
														type="submit" value="Renew" name="cmdRenew" runat="server"><INPUT class="inputbutton" id="cmdRemove" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
														type="submit" value="Remove" name="cmdRemove" runat="server"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
														onclick="cmdNew_onClick()" type="button" value="New" name="cmdNew" runat="server"><INPUT class="inputbutton" id="cmdAuthorize" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														type="submit" value="Authorize" name="cmdAuthorize" runat="server"><INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px; TEXT-DECORATION: none"
														accessKey="S" type="submit" value="Delete" name="cmdDelete" runat="server"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
														type="submit" value="Update" name="cmdUpdate" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
									<TD style="WIDTH: 533px" vAlign="top">
										<TABLE style="WIDTH: 393px; HEIGHT: 323px">
											<TR>
												<TD style="HEIGHT: 64px">
													<TABLE style="WIDTH: 390px; HEIGHT: 139px">
														<TR>
															<TD style="WIDTH: 87px; HEIGHT: 18px">Branch Code</TD>
															<TD style="WIDTH: 169px; HEIGHT: 18px"><INPUT class="inputtext" id="txtSearchBranchCode" style="WIDTH: 64px; HEIGHT: 20px" type="text"
																	maxLength="6" size="5" name="Text2" runat="server"></TD>
															<TD style="WIDTH: 36px; HEIGHT: 18px">DP ID</TD>
															<TD style="HEIGHT: 18px"><INPUT class="inputtext" id="txtSearchDPID" style="WIDTH: 64px; HEIGHT: 20px" type="text"
																	maxLength="14" size="5" name="Text2" runat="server"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 87px; HEIGHT: 18px">Acct Id from</TD>
															<TD style="WIDTH: 169px; HEIGHT: 18px"><INPUT class="inputtext" id="txtSeqFrom" style="WIDTH: 54px; HEIGHT: 20px" type="text"
																	maxLength="7" onchange="CopyTo(this.value,'txtSeqTo');" size="3" name="txtSeqFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchAcctIDFrom" style="WIDTH: 54px; HEIGHT: 20px" type="text"
																	maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchAcctIDTo');" size="12" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeqFrom','txtSearchAcctIDFrom',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
															<TD style="WIDTH: 36px; HEIGHT: 18px">To</TD>
															<TD style="HEIGHT: 18px"><INPUT class="inputtext" id="txtSeqTo" style="WIDTH: 54px; HEIGHT: 20px" type="text" maxLength="7"
																	size="3" name="txtSeqTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchAcctIDTo" style="WIDTH: 54px; HEIGHT: 20px" type="text"
																	maxLength="7" onchange="addZerosToLeft(this);" size="12" name="Text2" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeqTo','txtSearchAcctIDTo',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 87px; HEIGHT: 18px">Client ID From</TD>
															<TD style="WIDTH: 169px; HEIGHT: 18px"><INPUT class="inputtext" id="txtSearchClientIDFrom" style="WIDTH: 104px; HEIGHT: 20px"
																	type="text" maxLength="9" size="12" name="Text2" runat="server"></TD>
															<TD style="WIDTH: 36px; HEIGHT: 18px">To</TD>
															<TD style="HEIGHT: 18px"><INPUT class="inputtext" id="txtSearchClientIDTo" style="WIDTH: 104px; HEIGHT: 20px" type="text"
																	maxLength="9" size="12" name="Text2" runat="server"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 87px; HEIGHT: 13px">Mapping Date</TD>
															<TD style="WIDTH: 169px; HEIGHT: 13px"><INPUT class="inputtext" id="txtSearchMappingDateFrom" style="WIDTH: 104px; HEIGHT: 20px"
																	type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
															<TD style="WIDTH: 36px; HEIGHT: 13px">To</TD>
															<TD style="HEIGHT: 13px"><INPUT class="inputtext" id="txtSearchMappingDateTo" style="WIDTH: 104px; HEIGHT: 20px"
																	type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 87px">Status</TD>
															<TD style="WIDTH: 148px" colSpan="2"><SELECT id="lstSearchStatus" style="WIDTH: 142px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
															<TD align="right"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 87px"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
																	runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
																	runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
																	runat="server"><INPUT id="hdnUser" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnUser"
																	runat="server"></TD>
															<TD align="right" colSpan="3"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
																	onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearch" runat="server">
																<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
																	onclick="cmdClear_onClick();" type="button" value="Clear" name="cmdClear" runat="server"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD vAlign="top" align="left"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<" name="cmdFirst" runat="server">
													<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label><INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">>" name="cmdLast" runat="server">
													<asp:label id="lblTotalRecords" runat="server" Width="174px"></asp:label></TD>
											</TR>
											<TR>
												<TD><asp:xml id="XmlLADSClientMapping" runat="server" TransformSource="css/DpClientMapList.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</DIV>
			<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
				runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
						Errors</u></span>
			</div>
			<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></div>
		</form>
	</BODY>
</HTML>

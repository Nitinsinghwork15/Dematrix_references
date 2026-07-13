<%@ Page language="c#" Codebehind="FrmViewOutstandingSummaryReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FrmViewOutstandingSummaryReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<TITLE>FrmViewOutstandings</TITLE>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function cmdClear_onClick()
		{  		   
		    document.all("txtAmountLessGreater").value="";
		    document.all("txtAmountRangeFrom").value="";
		    document.all("txtAmountRangeTO").value="";
		    document.all("txtBranchCode").value="";
		    document.all("txtDaysFrom").value="";
			document.all("txtDaysLessGreater").value="";
			document.all("txtDaysTo").value="";
			document.all("rdbAllAmount").checked=true;
			document.all("rdbAmountGreater").checked=false;
			document.all("rdbAmountLess").checked=false;
			document.all("rdbAmountRange").checked=false;
			document.all("rdbChargebranchwise").checked=true;
			document.all("rdbDaysAll").checked=true;
			document.all("rdbDaysGreater").checked=false;
			document.all("rdbDaysLess").checked=false;
			document.all("rdbDaysRange").checked=false;
			document.all("rdbDPbranchwise").checked=false;
			document.all("rdbSortAsc").checked=true;
			document.all("rdbSortDes").checked=false;
			
		}
		function body_onload()
				{
					/*if(document.all("rdbAllClients").checked)
					{
					 rdbAllClients_OnClick();
					}
					else if(document.all("rdbClientRange").checked)
					{
						document.all("txtClientId").disabled=true;
						document.all("cmdSearchClientId").disabled=true;
						document.all("cmdAdd").disabled=true;
						document.all("cmdClear").disabled=true;
						document.all("txtFromClientId").disabled=false;
						document.all("txtToClientId").disabled=false;
						document.all("cmdClientIDFrom").disabled=false;
						document.all("cmdClientIDTo").disabled=false;
						document.getElementById("lstClientsList").innerText="";
						document.all("txtClientId").value="";
					}
					else if(document.all("rdbSpecificClients").checked)
					{
					document.all("txtFromClientId").value="";
					document.all("txtToClientId").value="";
					document.all("txtClientId").disabled=false;
					document.all("cmdSearchClientId").disabled=false;
					document.all("cmdAdd").disabled=false;
					document.all("cmdClear").disabled=false;
					document.all("txtFromClientId").disabled=true;
					document.all("txtToClientId").disabled=true;
					document.all("cmdClientIDFrom").disabled=true;
					document.all("cmdClientIDTo").disabled=true;
					}*/
				
					if(document.all("rdbAllAmount").checked)	
					{
						rdbAllAmount_OnClick()
					}
					else if(document.all("rdbAmountGreater").checked || document.all("rdbAmountLess").checked)	
					{
						document.all("txtAmountRangeFrom").value="";
						document.all("txtAmountRangeTO").value="";
						document.all("txtAmountLessGreater").disabled=false;
						document.all("txtAmountLessGreater").focus();
						document.all("txtAmountRangeFrom").disabled=true;
						document.all("txtAmountRangeTO").disabled=true;
					}
					else if(document.all("rdbAmountRange").checked)
					{	
						document.all("txtAmountLessGreater").value="";
						document.all("txtAmountLessGreater").disabled=true;
						document.all("txtAmountRangeFrom").disabled=false;
						document.all("txtAmountRangeFrom").focus();
						document.all("txtAmountRangeTO").disabled=false;
					}

					if(document.all("rdbDaysAll").checked)	
					{
						rdbDaysAll_OnClick()
					}
					else if(document.all("rdbDaysGreater").checked || document.all("rdbDaysLess").checked)
					{
						document.all("txtDaysFrom").value="";
						document.all("txtDaysTo").value="";
						document.all("txtDaysLessGreater").disabled=false;
						document.all("txtDaysLessGreater").focus();
						document.all("txtDaysFrom").disabled=true;
						document.all("txtDaysTo").disabled=true;
					}
					else if(document.all("rdbDaysRange").checked)	
					{
						document.all("txtDaysLessGreater").disabled=true;
						document.all("txtDaysLessGreater").value="";
						document.all("txtDaysFrom").disabled=false;
						document.all("txtDaysFrom").focus();
						document.all("txtDaysTo").disabled=false;
					}
				}
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{	 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;							
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
							  								
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
			}
			else
			{
				/*oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;*/
			}							  								
		}
		function addhandlers(f)
				{
					for(var i = 0; i < f.length; i++)
					{
						var e = f[i];  
		         
						// numbers  
						if (e.name == "txtBranchCode" || e.name == "txtAmountRangeFrom" || e.name == "txtAmountRangeTO"
						||e.name == "txtAmountLessGreater" ||e.name =="txtDaysLessGreater" ||e.name =="txtDaysFrom" ||e.name =="txtDaysTo")
						{   
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
						}
					
						
					}      
					return true ;
				}
				
				function cmdSearchBranchCode_Onclick()
				{
					var retVal; 
					if(document.all("rdbChargebranchwise").checked==true)
						retVal = window.showModalDialog("../Core/frameBankSearch.htm");			
					else
						retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 

					if (retVal 	!= null) 
					{ 
						document.all("txtBranchCode").value=retVal.BranchCode; 
						
					} 
					return;
				}
			//for screen validations	
			function rdbAllAmount_OnClick()
				{
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").disabled=true;
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
				}
				function rdbDaysAll_OnClick()
				{
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=true;
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
				}
				
				function rdbAmountGreater_OnClick()
				{	
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountLessGreater").disabled=false;
					document.all("txtAmountLessGreater").focus();
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
					
				}
				function rdbAmountLess_OnClick()
				{
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").disabled=false;
					document.all("txtAmountLessGreater").focus();
					document.all("txtAmountRangeFrom").disabled=true;
					document.all("txtAmountRangeTO").disabled=true;
				}
				function rdbAmountRange_OnClick()
				{	
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountRangeFrom").value="";
					document.all("txtAmountRangeTO").value="";
					document.all("txtAmountLessGreater").disabled=true;
					document.all("txtAmountRangeFrom").disabled=false;
					document.all("txtAmountRangeFrom").focus();
					document.all("txtAmountRangeTO").disabled=false;
				}
				
				function rdbDaysGreater_OnClick()
				{	
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=false;
					document.all("txtDaysLessGreater").focus();
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
				}
				function rdbDaysLess_OnClick()
				{	
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").disabled=false;
					document.all("txtDaysLessGreater").focus();
					document.all("txtDaysFrom").disabled=true;
					document.all("txtDaysTo").disabled=true;
				}
				
				function rdbDaysRange_OnClick()
				{	
					document.all("txtDaysFrom").value="";
					document.all("txtDaysTo").value="";
					document.all("txtDaysLessGreater").value="";
					document.all("txtDaysLessGreater").disabled=true;
					document.all("txtDaysFrom").disabled=false;
					document.all("txtDaysFrom").focus();
					document.all("txtDaysTo").disabled=false;
				}
				
			function cmdViewPDF_Onclick()
			{
			//alert('1');
			//for validations
				   var sError = "";
				   if(document.all("txtBranchCode").value != "")
						{
							if((document.all("txtBranchCode").value.trim().length < 6) )
								{
									//alert("Enter 6 digits Branch Code");
									//return false;
									sError = sError + "Please Enter 6 digits Branch Code.\n";
								}
						}
				   if(document.all("rdbAmountGreater").checked==true ||document.all("rdbAmountLess").checked==true)
					{
					  if(document.all("txtAmountLessGreater").value.length==0)
						{
							sError = sError + "Please Enter Amount.\n";
							//document.all("tblSearch").style["display"]="none";
							//return false;
						}
					}
					if(document.all("rdbDaysGreater").checked==true ||document.all("rdbDaysLess").checked==true)
					{
					  if(document.all("txtDaysLessGreater").value.length==0)
						{
							sError = sError + "Please Enter Days.\n";
							//document.all("tblSearch").style["display"]="none";
							//return false;
						}
					}
					
					if(document.all("rdbAmountRange").checked==true)
					{
					  if(document.all("txtAmountRangeFrom").value.length==0 || document.all("txtAmountRangeTO").value.length==0)
						{
							sError = sError + "Please Enter Range of Amount.\n";
							//document.all("tblSearch").style["display"]="none";
							//return false;
						}
					}
					
					if(document.all("rdbDaysRange").checked==true)
					{
					  if(document.all("txtDaysFrom").value.length==0 || document.all("txtDaysTo").value.length==0)
						{
							sError = sError + "Please Enter Range of days.\n";
							//document.all("tblSearch").style["display"]="none";
							//return false;
						}
					}
					if(sError == "")
					{
						//return true;
					}
					else
					{
						alert(sError);
						return false;
					}	
					
					/*if(sError != "")
					{
						alert(sError);
						//document.all("tblSearch").style["display"]="none";
						return false;
					}*/
					/*else
					{				
						return true;
					}*/
			if(document.all("chkTextFile").checked == false)
			{	
			//to call report /xml code	RPT_OS_GetOutstandingSummary
			
			var ExpType="";
			ExpType="PDF";
				
			var xml1="";
			//Display=document.all("DisplayType").value;
			var BranchType="";
			var Branch="";
			var AmtCr="";
			var AmtLG="";
			var FromAmt="";
			var ToAmt="";
			var ODcr="";
			var ODLG=""
			var FromOD="";
			var ToOD="";
			var SortOrd="";
			var strUserID = "";
			
			BranchType="NULL";
			Branch="NULL";
			AmtCr="NULL";
			AmtLG=0;
			FromAmt="NULL";
			ToAmt="NULL";
			ODcr="NULL";
			ODLG=0;
			FromOD="NULL";
			ToOD="NULL";
			 SortOrd="NULL";
			 strUserID = "";
			//strUserID = document.all("hdnUser").value;
			//alert(1);
			if(document.all("rdbDPbranchwise").checked == true)
			{
				BranchType= "D";
			}
			else
			{
				BranchType= "C";
			}
			//alert(document.all("rdbDPbranchwise").checked);
			if(document.all("txtBranchCode").value=="")
			{
				Branch= "NULL";
			}
			else
			{
				Branch = document.all("txtBranchCode").value;
			}
			//alert(document.all("txtBranchCode").value);
			if(document.all("rdbAllAmount").checked==true)
			{
				AmtCr="ALL"
				AmtLG="NULL"
				FromAmt="NULL"
				ToAmt="NULL"
			}
			//alert('3');
			if(document.all("rdbAmountGreater").checked==true)
			{
				AmtCr="G"
				AmtLG=document.all("txtAmountLessGreater").value
				FromAmt="NULL"
				ToAmt="NULL"
			}
			//alert('4');
			if(document.all("rdbAmountLess").checked==true)
			{
				AmtCr="L"
				AmtLG=document.all("txtAmountLessGreater").value
				FromAmt="NULL"
				ToAmt="NULL"
			}
			//alert('5');
			if(document.all("rdbAmountRange").checked==true)
			{
				AmtCr="R"
				AmtLG="NULL"
				FromAmt=document.all("txtAmountRangeFrom").value
				ToAmt=document.all("txtAmountRangeTO").value
			}
			if(document.all("rdbDaysAll").checked==true)
			{
				ODcr="ALL"
				ODLG="NULL"
				FromOD="NULL"
				ToOD="NULL"
			}
			//alert('6');
			if(document.all("rdbDaysGreater").checked==true)
			{
				ODcr="G"
				ODLG=document.all("txtDaysLessGreater").value
				FromOD="NULL"
				ToOD="NULL"
			}
			//alert('7');
			if(document.all("rdbDaysLess").checked==true)
			{
				ODcr="L"
				ODLG=document.all("txtDaysLessGreater").value
				FromOD="NULL"
				ToOD="NULL"
			}
			//alert('8');
			if(document.all("rdbDaysRange").checked==true)
			{
				ODcr="R"
				ODLG="NULL"
				FromOD=document.all("txtDaysFrom").value
				ToOD=document.all("txtDaysTo").value
			}
			
			if(document.all("rdbSortAsc").checked==true)	
			{
				SortOrd="A";
			}
			else if(document.all("rdbSortDes").checked==true)
			{
				SortOrd="D";
			}
			else
			{
				SortOrd="NULL";
			}	
				
			//}	
			
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPTGetOutstandingSummary.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@BRANCH_TYPE\" VALUE=\"" + BranchType + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@Amount_Criteria\" VALUE=\"" + AmtCr + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@Amount_LessGreater\" VALUE=\"" + AmtLG + "\" TYPE=\"DECIMAL\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@From_Amount\" VALUE=\"" + FromAmt + "\" TYPE=\"DECIMAL\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@To_Amount\" VALUE=\"" + ToAmt + "\" TYPE=\"DECIMAL\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@OutstandingDays_Criteria\" VALUE=\"" + ODcr + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@OutstandingDays_LessGreater\" VALUE=\"" + ODLG + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@FROM_OUTSTANDING_DAY\" VALUE=\"" + FromOD + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@To_OUTSTANDING_DAY\" VALUE=\"" + ToOD + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@SortOrder\" VALUE=\"" + SortOrd + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			//xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			//xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			//xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			//xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			//xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address4+"\" />";
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+ "VIEW" +"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("RptXml").value = escape(xml1);
			return true;
			}
			//return true;
			
			}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FrmViewOutstandingSummaryReport" style="LEFT: 10px" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TBODY>
						<TR>
							<TD colSpan="2"><STRONG><FONT color="#0000ff" size="3">
										<asp:label id="lblTitle" runat="server" Width="344px" CssClass="pagetitle">Finacle Outstanding Summary Report</asp:label>
									</FONT></STRONG>
							</TD>
						</TR>
						<TR>
							<TD colSpan="2" rowSpan="1">&nbsp;
								<asp:label id="lblMessage" runat="server" Width="170px" ForeColor="Red">lblMessage</asp:label></TD>
							</TD></TR>
						<TR>
							<TD vAlign="top">
								<P>
									<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
										cellSpacing="1" cellPadding="1" width="100%" border="1">
										<TR>
											<TD>
												<TABLE id="Table5" cellSpacing="0" cellPadding="0" width="100%" border="0">
													<TR>
														<TD style="WIDTH: 82px">Branch Type
														</TD>
														<TD><INPUT id="rdbDPbranchwise" tabIndex="1" type="radio" name="BranchWise" runat="server">&nbsp;Financial 
															Detailwise&nbsp; <INPUT id="rdbChargebranchwise" tabIndex="2" type="radio" CHECKED name="BranchWise" runat="server">&nbsp;Billing 
															Detailwise &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Branch <INPUT class="InputText" id="txtBranchCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="3"
																type="text" maxLength="6" size="13" name="txtBranchCode" runat="server" Height="20px" WIDTH="137">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
																tabIndex="4" type="button" value="..." name="cmdSearchBranchCode" runat="server"></TD>
													</TR>
													<TR>
														<TD style="WIDTH: 82px"></TD>
														<TD>&nbsp;</TD>
													</TR>
												</TABLE>
												Outstanding Criteria
											</TD>
										</TR>
										<TR>
											<TD>
												<FIELDSET style="WIDTH: 30%; HEIGHT: 176px"><LEGEND>Sort Order</LEGEND>
													<TABLE id="Table8" style="WIDTH: 100%; HEIGHT: 176px" cellSpacing="0" cellPadding="0" width="160"
														border="0">
														<TR>
															<TD style="HEIGHT: 35px"><INPUT id="rdbSortAsc" tabIndex="5" type="radio" CHECKED value="rdbSortAsc" name="Sort"
																	runat="server">&nbsp;Amount in Ascending</TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 22px"><INPUT id="rdbSortDes" tabIndex="6" type="radio" value="rdbSortDes" name="Sort" runat="server">&nbsp;Amount 
																in Descending</TD>
														</TR>
														<TR>
															<TD></TD>
														</TR>
													</TABLE>
												</FIELDSET>
												<FIELDSET style="WIDTH: 30%; HEIGHT: 176px"><LEGEND>Amount</LEGEND>
													<TABLE id="Table6" style="WIDTH: 100%; HEIGHT: 176px" cellSpacing="0" cellPadding="0" width="184"
														border="0">
														<TR>
															<TD><INPUT id="rdbAllAmount" onclick="rdbAllAmount_OnClick()" tabIndex="7" type="radio" CHECKED
																	name="Amount" runat="server">&nbsp;All</TD>
														</TR>
														<TR>
															<TD><INPUT id="rdbAmountGreater" onclick="rdbAmountGreater_OnClick()" tabIndex="8" type="radio"
																	name="Amount" runat="server">&nbsp;Greater than and equal&nbsp;to</TD>
														</TR>
														<TR>
															<TD><INPUT id="rdbAmountLess" onclick="rdbAmountLess_OnClick()" tabIndex="9" type="radio" name="Amount"
																	runat="server">&nbsp;Less than and equal to</TD>
														</TR>
														<TR>
															<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputText" id="txtAmountLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="10"
																	type="text" maxLength="8" size="13" name="txtAmountLessGreater" runat="server" WIDTH="271px" Height="20px"></TD>
														</TR>
														<TR>
															<TD><INPUT id="rdbAmountRange" onclick="rdbAmountRange_OnClick()" tabIndex="11" type="radio"
																	name="Amount" runat="server">&nbsp;Within Range</TD>
														</TR>
														<TR>
															<TD>From <INPUT class="InputText" id="txtAmountRangeFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="12"
																	type="text" maxLength="8" size="13" name="txtAmountRangeFrom" runat="server" WIDTH="271px"
																	Height="20px"></TD>
														</TR>
														<TR>
															<TD>To&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtAmountRangeTO" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="13"
																	type="text" maxLength="8" size="13" name="txtAmountRangeTO" runat="server" WIDTH="271px" Height="20px"></TD>
														</TR>
													</TABLE>
												</FIELDSET>
												<FIELDSET style="WIDTH: 30%; HEIGHT: 176px"><LEGEND>Days</LEGEND>
													<TABLE id="Table7" style="WIDTH: 100%; HEIGHT: 176px" cellSpacing="0" cellPadding="0" width="184"
														border="0">
														<TR>
															<TD><INPUT id="rdbDaysAll" onclick="rdbDaysAll_OnClick()" tabIndex="14" type="radio" CHECKED
																	name="Days" runat="server">&nbsp;All</TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 22px"><INPUT id="rdbDaysGreater" onclick="rdbDaysGreater_OnClick()" tabIndex="15" type="radio"
																	name="Days" runat="server">&nbsp;Greater than and equal to&nbsp;</TD>
														</TR>
														<TR>
															<TD><INPUT id="rdbDaysLess" onclick="rdbDaysLess_OnClick()" tabIndex="16" type="radio" name="Days"
																	runat="server">&nbsp;Less than and equal to</TD>
														</TR>
														<TR>
															<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputText" id="txtDaysLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="17"
																	type="text" maxLength="8" size="13" name="txtBankAcct" runat="server" WIDTH="271px" Height="20px"></TD>
														</TR>
														<TR>
															<TD><INPUT id="rdbDaysRange" onclick="rdbDaysRange_OnClick()" tabIndex="18" type="radio" name="Days"
																	runat="server">&nbsp;Within Range</TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 24px">From&nbsp; <INPUT class="InputText" id="txtDaysFrom" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="19"
																	type="text" maxLength="8" size="13" name="txtDaysFrom" runat="server" WIDTH="271px" Height="20px"></TD>
														</TR>
														<TR>
															<TD>To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtDaysTo" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="20"
																	type="text" maxLength="8" size="13" name="txtDaysTo" runat="server" WIDTH="271px" Height="20px"></TD>
														</TR>
													</TABLE>
												</FIELDSET>
												&nbsp;
											</TD>
										</TR>
									</TABLE>
								</P>
							</TD>
						<TR>
							<TD vAlign="top" align="right" colSpan="2"><asp:checkbox id="chkTextFile" tabIndex="21" runat="server" Width="68px" Checked="True" Text="Text File"></asp:checkbox>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputButton" id="cmdView" style="WIDTH: 72px; HEIGHT: 20px" onclick="return cmdViewPDF_Onclick();"
									tabIndex="22" type="submit" value="Generate" name="cmdView" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
									onclick="configOnclick()" tabIndex="23" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" onclick="cmdClear_onClick();"
									tabIndex="24" type="button" value="Clear" name="cmdClear" runat="server"> &nbsp;&nbsp;&nbsp;<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="60" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
									size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
									value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
									value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
									value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
									runat="server">
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
		</TR></TBODY></TABLE></FORM>
		<DIV></DIV>
	</body>
</HTML>

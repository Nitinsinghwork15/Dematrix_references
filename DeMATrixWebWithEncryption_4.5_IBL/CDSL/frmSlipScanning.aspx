<%@ Page language="c#" Codebehind="frmSlipScanning.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmSlipScanning" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmSlipScanning</title>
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
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		
		var OriginalHight=400;
		var OriginalWidth=400;
		var nW,nH,oH,oW;
		var ZoomInFcatorHight=0;
		var ZoomInFcatorWidth=0;
		var ZoomOutFcatorHight=0;
		var ZoomOutFcatorWidth=0;
		var RotationFactor=-1;
		var SelectedSigIndex=0;
		
		function optEntry_Click()
		{
			document.all("tblSearchCriteria").style.display = "none";
			document.all("tblEntry").style.display = "inline";
			document.all("cmdCancel").disabled = true ;
			document.all("cmdRelease").disabled = true ;
			document.all("cmdUpdate").disabled = true ;					
		}
		function optSearch_Click()
		{
			document.all("tblEntry").style.display = "none";
			document.all("tblSearchCriteria").style.display = "inline";
			
		}
		
		function btnZoom_onclick()
		{
			var i=0;
			var mCtrlImgSign=document.getElementsByName("imgSlip");
				
			ZoomInFcatorWidth=mCtrlImgSign[SelectedSigIndex].width+40;
			ZoomInFcatorHight=mCtrlImgSign[SelectedSigIndex].height+40;

			for (i=0;i<mCtrlImgSign.length;i++)
			{	
				mCtrlImgSign[i].width=ZoomInFcatorWidth;
				mCtrlImgSign[i].height=ZoomInFcatorHight;
			}						
		}
		
		function btnZoomIn_onclick()
		{
			var mCtrlImgSign=document.getElementsByName("imgSlip");
			
			ZoomInFcatorWidth=mCtrlImgSign[SelectedSigIndex].width-40;
			ZoomInFcatorHight=mCtrlImgSign[SelectedSigIndex].height-40;
			
			var i=0;
			for (i=0;i<mCtrlImgSign.length;i++)
			{	
				mCtrlImgSign[i].width=ZoomInFcatorWidth;
				mCtrlImgSign[i].height=ZoomInFcatorHight;					
			}										
		}
		
		function btnRotate_onclick()
		{
			var mCtrlImgSign=document.getElementsByName("imgSlip");
			if(RotationFactor>3)
				RotationFactor=0;
				
			if(RotationFactor==-1)
				RotationFactor=1;
				
			var i=0;
			for (i=0;i<mCtrlImgSign.length;i++)
			{						
				document.all("divImg").style.width = mCtrlImgSign[i].width;
				document.all("divImg").style.height = mCtrlImgSign[i].height;
				divImg.style.filter="progid:DXImageTransform.Microsoft.BasicImage(rotation="+RotationFactor+")";
			}
			RotationFactor++;	
		}
		function btnResize_onclick()
		{	
			var mCtrlImgSign=document.getElementsByName("imgSlip");
			
			var i=0;
			
			for (i=0;i<mCtrlImgSign.length;i++)
			{
					
				mCtrlImgSign[i].width=OriginalWidth;
				mCtrlImgSign[i].height=OriginalHight;		
				
			}			
		}
		
		function cmdNew_onClick()
		{
			document.all("txtSeries").value = "";
			document.all("txtSlipNo").value = "";
			document.all("ddlInstCode").selectedIndex = 0;
			document.all("MyFile").value = "";
			document.all("cmdCancel").disabled = true ;
			document.all("cmdRelease").disabled = true ;
			document.all("cmdUpdate").disabled = true ;
			document.all("cmdSave").disabled = false;
			document.getElementById('txtSeries').readOnly= false;
			document.getElementById('txtSlipNo').readOnly= false;
			document.getElementById('ddlInstCode').disabled= false;
		
		}
		function cmdSave_onClick()
		{	
			var sError="";
			/*if(document.all("txtSeries").value == "")
			{				
				sError = sError +"Enter slip series."+"\n";			
			}*/
			if(document.all("txtSlipNo").value == "")
			{				
				sError = sError +"Enter slip number."+"\n";			
			}
			if(document.all("optAttachSlip").checked)
			{
				if(document.all("MyFile").value == "")
				{
					sError = sError +"Select Scanned slip image file."+"\n";			
				}
			}
			if(sError!="")
			{	
				alert(sError);
				return false;
			}
			else
			{
				return true;
			}			
		}
		function cmdSearch_onClick()
		{
			var FromDate = document.all("txtScannedDateFrom").value;
			var ToDate = document.all("txtScannedDateTo").value;
			var sError="";
			if(document.all("txtSlipNoFrom").value !="" && document.all("txtSlipNoTo").value !="")
			{
				if(document.all("txtSlipNoFrom").value > document.all("txtSlipNoTo").value)
				{
					sError = sError +"To Slip Number Must be Greater than From Slip Number."+"\n";
				}
			}
			
			if(!ValidateDate(FromDate))
			{
				sError = sError +"Invalid Serach Filter From Date"+"\n";
			}
			
			if(!ValidateDate(ToDate))
			{
				sError = sError +" Invalid Serach Filter To Date"+"\n";
			}
			
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
					sError = sError +"To Date Must be Greater than From Date"+"\n";
				}
			}
			if(FromDate == 'dd/mm/yyyy' && ToDate != 'dd/mm/yyyy')
			{
				sError = sError +"Enter valid date range"+"\n";
			}
			
			if(FromDate != 'dd/mm/yyyy' && ToDate == 'dd/mm/yyyy')
			{
				sError = sError +"Enter valid date range."+"\n";
			}
			
			if(sError!="")
			{	
				alert(sError);
				return false;
			}
			else
			{
				return true;
			}
		}
		
		function cmdScan_onClick()
		{
			var oArg = new Object();
			var retVal = window.showModalDialog("frmScanner.aspx",oArg,"dialogHeight:550px;dialogWidth:700px");
			//document.all("MyFile").value = retVal.SigFileName;
			//document.all("imgSlip").src = retVal.SigFileName;
			document.getElementById("lblSigFilePath").innerText=retVal.SigFilePath;
			if(retVal.SigFilePath != "")
			alert("Please use attach from file option to upload file.");
		}
		
		function MyFile_onpropertychange()
		{
			document.all("imgSlip").src = document.all("MyFile").value;
		}
		
		function optAttachSlip_Click()
		{
			document.all("tdScanSlip").style.display = "none";
			document.all("tdAttachSlip").style.display = "inline";	
			
		}
		function optScanSlip_Click()
		{
			document.all("tdAttachSlip").style.display = "none";
			document.all("tdScanSlip").style.display = "inline";
		}
		
		function cmdClear_onClick()
		{
			document.all("txtScanBy").value = "";
			document.all("txtScannedDateFrom").value = "dd/mm/yyyy";
			document.all("txtScannedDateTo").value = "dd/mm/yyyy";
			document.all("txtSearchSlipSeries").value = "";
			document.all("txtSlipNoFrom").value = "";
			document.all("txtSlipNoTo").value = "";
			document.all("ddlInstCodeSearch").selectedIndex = 0;
			document.all("lstStatus").selectedIndex = 0;
							
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++){
				var e = f[i];      
			    
				// Dates        
				if (e.name == "txtScannedDateFrom" || e.name == "txtScannedDateTo" )
				{  				
					e.onkeydown = new Function("date_onkeydown();");			
				}        							        
				else if ( e.name == "txtSlipNo" || e.name == "txtSlipNoFrom" || e.name == "txtSlipNoTo" )							
				{       
				
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				else if (e.name == "txtSeries")
				{        
					e.onkeypress = new Function ("eventHandler('SLIP')") ;	
				}					
				else if (e.name == "txtSearchSlipSeries")
				{       
					e.onkeypress = new Function ("eventHandler('FILTER')") ;	
				}
				else if (e.name == "txtSearchSlipNo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
				}
						    
				}		      
				return true ;
			}
			function body_onload()
			{
				try
				{
				InitializeMenuArea();
				}
				catch(evt)
				{
					alert(evt);
				}
				try
				{
					
					if(document.all("txtSlipNoTo").value != "")
					{
						var RowId = document.all("ddlInstCode").value + document.all("txtSearchSlipSeries").value + document.all("txtSlipNoTo").value; 
						var objScannedSlip = document.getElementById(RowId);
						if(objScannedSlip != null)
							objScannedSlip.fireEvent("onclick");
						document.all("optSearch").checked = true;	
						document.all("optEntry").checked = false;
						optSearch_Click();
						if(document.all("txtSeries").value == "")
						{
							document.all("txtSeries").value = document.all("txtSearchSlipSeries").value;
							document.all("txtSlipNo").value = document.all("txtSlipNoTo").value;
						}
						
						
					}
					else
					{
						optEntry_Click();
					}	
					
				}
				catch(evt)
				{
					alert(evt);
				}
				optAttachSlip_Click();
				if(document.all("hdnOpMode").value == "TRUE")
				{
					 optAttachSlip_Click();
					document.all("tdAttachSlip").style.display = "none";
					document.all("tdScanSlip").style.display = "none";
					document.all("trFilter").style.display = "none";					
					document.all("trSlipDtls").style.display = "none";	
					document.all("tdButtons").style.display = "none";	
					optEntry_Click();
				}
				else
				{
					document.all("tdAttachSlip").style.display = "inline";
					document.all("tdScanSlip").style.display = "inline";
					document.all("trFilter").style.display = "inline";					
					document.all("trSlipDtls").style.display = "inline";
					document.all("tdButtons").style.display = "inline";	
					optAttachSlip_Click();										
				}
			}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" encType="multipart/form-data" runat="server">
				<table id="tbl" style="WIDTH: 100%; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 100%; BORDER-BOTTOM-STYLE: none">
					<TR>
						<TD align="left"><span id="lblTitle" class="pageTitle">Slip Scanning</span>
						</TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px"></asp:label></TD>
					</TR>
					<tr>
						<td height="10%">
							<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 10%">
								<tr>
									<td width="55%" height="10%">
										<table style="WIDTH: 100%">
											<tr id="trFilter" runat="server">
												<td><INPUT id="optEntry" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="optEntry_Click()"
														type="radio" CHECKED name="optBlock" runat="server" VALUE="optEntry">&nbsp;Entry 
													&nbsp; <INPUT id="optSearch" style="WIDTH: 20px; HEIGHT: 16px" onclick="optSearch_Click()" type="radio"
														name="optBlock" runat="server" VALUE="optSearch">&nbsp;Search
												</td>
											</tr>
											<tr>
												<td vAlign="top">
													<table id="tblEntry" style="BORDER-LEFT-COLOR: white; BORDER-BOTTOM-COLOR: white; WIDTH: 100%; BORDER-TOP-STYLE: none; BORDER-TOP-COLOR: white; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-RIGHT-COLOR: white; BORDER-BOTTOM-STYLE: none">
														<tr id="trInstDtls" runat="server">
															<td width="30%">Instruction Type</td>
															<td width="25%"><SELECT id="ddlInstCode" tabIndex="1" name="ddlInstCode" runat="server"></SELECT></td>
															<TD align="left" width="20%">Slip No</TD>
															<td align="left" width="25%"><INPUT class="InputText" id="txtSeries" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="2"
																	type="text" maxLength="9" size="3" name="Text1" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 90px; HEIGHT: 20px" tabIndex="3"
																	type="text" maxLength="9" size="13" name="txtSlipNo" runat="server">
															</td>
														</tr>
														<TR id="trSlipDtls" runat="server">
															<td>Slip Image</td>
															<TD colSpan="3"><INPUT id="optAttachSlip" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="optAttachSlip_Click()"
																	tabIndex="4" type="radio" CHECKED value="Radio1" name="optSlip" runat="server">&nbsp;Attach 
																from File Slip <INPUT id="optScanSlip" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="optScanSlip_Click()"
																	tabIndex="4" type="radio" value="Radio2" name="optSlip" runat="server">&nbsp;Scan 
																Slip</TD>
														</TR>
														<tr id="tdAttachSlip" runat="server">
															<td width="25%">Attach
															</td>
															<td style="WIDTH: 379px" align="right" colSpan="3"><INPUT class="inputtext" id="MyFile" style="HEIGHT: 20px" onpropertychange="MyFile_onpropertychange()"
																	tabIndex="5" type="file" size="50" name="MyFile" runat="server">&nbsp;&nbsp;
															</td>
														</tr>
														<TR id="tdScanSlip" runat="server">
															<TD style="HEIGHT: 15px" width="25%">Scan</TD>
															<TD style="WIDTH: 379px; HEIGHT: 15px" tabIndex="6" align="left" colSpan="3"><INPUT class="inputbutton" id="cmdScan" style="WIDTH: 64px; HEIGHT: 20px" onclick="cmdScan_onClick();"
																	type="button" value="Scan Slip" name="Button1" runat="server"></TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 24px" colSpan="5">
																<div id="divAuditTrial">
																	<asp:label id="lblSigFilePath" runat="server" Width="464px" ForeColor="Black" Font-Size="XX-Small"
																		Font-Bold="True"></asp:label></div>
															</TD>
														</TR>
														<TR>
															<TD><INPUT id="hdnSlipUrlPath" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnFileName"
																	runat="server"><INPUT id="hdnSlipId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" runat="server"
																	NAME="hdnSlipId"><INPUT id="hdnOpMode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="FALSE"
																	name="hdnFileName" runat="server"></TD>
															<TD id="tdButtons" runat="server" align="right" colSpan="4">&nbsp;&nbsp; <INPUT class="inputbutton" id="cmdNew" style="WIDTH: 64px; HEIGHT: 20px" onclick="cmdNew_onClick();"
																	tabIndex="7" type="button" value="New" name="Button1" runat="server" accessKey="N">
																<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 64px; HEIGHT: 20px" onclick="return cmdSave_onClick();"
																	tabIndex="8" type="submit" value="Save" name="Button1" runat="server" accessKey="S">
																<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 64px; HEIGHT: 20px" onclick="return cmdSave_onClick();"
																	tabIndex="9" type="submit" value="Update" name="Button1" runat="server" accessKey="U">
																<INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 64px; HEIGHT: 20px" onclick=""
																	tabIndex="10" type="button" value="Release" name="Button1" runat="server" accessKey="R">
																<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 64px; HEIGHT: 20px" onclick=""
																	tabIndex="11" type="button" value="Cancel" name="Button1" runat="server" accessKey="A"></TD>
														</TR>
													</table>
												</td>
											</tr>
											<tr>
												<td>
													<TABLE id="tblSearchCriteria" cellSpacing="0" cellPadding="0" width="100%" runat="server">
														<TR>
															<TD width="30%">Instruction Type
															</TD>
															<TD width="25%"><asp:dropdownlist id="ddlInstCodeSearch" tabIndex="12" runat="server" Width="180px"></asp:dropdownlist></TD>
															<TD align="left" width="20%">Slip Series</TD>
															<TD align="left" width="25%" colSpan="2"><INPUT class="inputText" id="txtSearchSlipSeries" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="13"
																	type="text" maxLength="9" size="12" name="Text1" runat="server"></TD>
														</TR>
														<TR>
															<TD>Slip No From</TD>
															<TD align="left"><INPUT class="inputText" id="txtSlipNoFrom" style="WIDTH: 80px; HEIGHT: 20px" accessKey="txtSlipNoFrom"
																	tabIndex="14" type="text" maxLength="9" size="12" name="Text1" runat="server">&nbsp;To&nbsp;<INPUT class="inputText" id="txtSlipNoTo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
																	type="text" maxLength="9" size="12" name="Text1" runat="server"></TD>
															<TD align="left">Scan By</TD>
															<TD style="WIDTH: 108px" align="left"><INPUT class="inputText" id="txtScanBy" style="WIDTH: 105px; HEIGHT: 20px" accessKey="txtSlipNoTo"
																	tabIndex="16" type="text" maxLength="18" size="12" name="Text1" runat="server"></TD>
														</TR>
														<TR>
															<TD>Date From</TD>
															<TD align="left"><INPUT class="inputText" id="txtScannedDateFrom" style="WIDTH: 80px; HEIGHT: 20px" accessKey="txtScannedDateFrom"
																	tabIndex="17" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtScannedDateFrom"
																	runat="server">&nbsp;To&nbsp;<INPUT class="inputText" id="txtScannedDateTo" style="WIDTH: 80px; HEIGHT: 20px" accessKey="txtScannedDateTo"
																	tabIndex="18" type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtScannedDateTo" runat="server"></TD>
															<TD align="left"></TD>
															<TD style="WIDTH: 108px" align="left"></TD>
														</TR>
														<TR>
															<TD>Status&nbsp;</TD>
															<TD align="left"><SELECT id="lstStatus" style="WIDTH: 110px" tabIndex="19" name="lstStatus" runat="server">
																	<OPTION value="0" selected>All</OPTION>
																	<OPTION value="1001">Captured</OPTION>
																	<OPTION value="1002">Released</OPTION>
																	<OPTION value="1003">Canceled</OPTION>
																</SELECT></TD>
															<TD align="right"></TD>
															<TD style="WIDTH: 108px" align="left" colSpan="2"></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD align="left" colSpan="1"></TD>
															<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return cmdSearch_onClick();"
																	tabIndex="20" type="submit" value="Search" name="Button1" runat="server" accessKey="E">
																<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return cmdClear_onClick();"
																	tabIndex="21" type="button" value="Clear" name="cmdClear" runat="server" accessKey="C"></TD>
														</TR>
													</TABLE>
												</td>
											</tr>
										</table>
									</td>
									<td id="tdSearch" vAlign="top">
										<table id="tblSearch" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 100%; BORDER-BOTTOM: white 1px solid"
											cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
											<tr>
												<td><asp:button id="cmdFirst" tabIndex="26" runat="server" Width="24px" CssClass="InputButton" Height="18px"
														Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" tabIndex="27" runat="server" Width="24px" CssClass="Inputbutton" Height="18px"
														Text="<" CausesValidation="False"></asp:button>Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>Of &nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" tabIndex="28" runat="server" Width="26px" CssClass="Inputbutton" Height="18px"
														Text=">" CausesValidation="False"></asp:button>&nbsp;<asp:button id="cmdLast" tabIndex="29" runat="server" Width="23px" CssClass="InputButton" Height="18px"
														Text=">>"></asp:button></td>
											</tr>
											<tr>
												<td><asp:xml id="xmlScannedSlips" runat="server" TransformSource="css/ScannedSlipDetails.xslt"></asp:xml></td>
											</tr>
										</table>
									</td>
								</tr>
							</table>
						</td>
					</tr>
					<tr>
						<td vAlign="top">
						</td>
					</tr>
				</table>
				<table style="BORDER-RIGHT: white 1px; BORDER-TOP: white 1px; BORDER-LEFT: white 1px; WIDTH: 100%; BORDER-BOTTOM: white 1px">
					<TR>
						<TD><INPUT class="inputbutton" id="btnRotate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="R"
								onclick="btnRotate_onclick();" tabIndex="22" type="button" value="Rotate" name="btnRotate">
							<INPUT class="inputbutton" id="btnZoom" style="WIDTH: 80px; HEIGHT: 20px" accessKey="I"
								onclick="btnZoom_onclick();" tabIndex="23" type="button" value="Zoom In" name="btnZoom">
							<INPUT class="inputbutton" id="btnZoomin" style="WIDTH: 80px; HEIGHT: 20px" accessKey="O"
								onclick="btnZoomIn_onclick();" tabIndex="24" type="button" value="Zoom Out" name="btnZoomin">
							<INPUT class="inputbutton" id="btnResize" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
								onclick="btnResize_onclick();" tabIndex="25" type="button" value="Resize" name="btnResize">
						</TD>
					</TR>
					<TR>
						<TD>
							<DIV id="divImg"><IMG id="imgSlip">
							</DIV>
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
	</body>
</HTML>

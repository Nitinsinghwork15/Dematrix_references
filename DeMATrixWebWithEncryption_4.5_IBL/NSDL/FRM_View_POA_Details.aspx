<%@ Page language="c#" Codebehind="FRM_View_POA_Details.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_View_POA_Details" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POA Master</title>
		<meta content="True" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="Javascript">

	function body_onload()
	{
		document.all("TotalSignatories").style.display="NONE";
		document.all("MinSignatories").style.display="NONE";
		document.all("MappingDetails").style.display="NONE";
	}
	
	function ValidateEntryForm()
	{
		
	
		var fromPOA=document.all("txtFromPOAID").value;
		var toPOA=document.all("txtToPOAID").value;
		
		var FromDate=document.all("txtFromDate").value;
		var ToDate=document.all("txtToDate").value;
		
		var sErrors="";
		
		if(fromPOA > toPOA)
		{
			sErrors=sErrors+"From POA ID Should Be Less Than To POA ID"+"\n";
		}
		
		if(!ValidateDate(FromDate))
		{
			sErrors = sErrors +"Invalid Serach Filter From Date"+"\n";
		}
		
		if(!ValidateDate(ToDate))
		{
			sErrors = sErrors +" Invalid Serach Filter To Date"+"\n";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sErrors = sErrors +"Enter Valid Date Range"+"\n";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
				sErrors = sErrors +"To Date Must be Greater than From Date"+"\n";
			}
		}
		
		if(sErrors=="")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
		

	}
	
	function cmdCler_Click()
	{
		document.all("txtFromPOAID").value="";
		document.all("txtToPOAID").value="";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("txtPOAName").value="";
		document.all("lstPoaType").value="ALL";
		document.all("txtPOAID").value = "";
		document.all("txtPOAVName").value = "";
		document.all("txtPOAShrtName").value = "";
		document.all("txtPOADesc").value = "";
		document.all("txtActivationDate").value="dd/mm/yyyy";
		document.all("txtClosureSuspensionDate").value="dd/mm/yyyy";
		document.all("txtRemarks").value="";
		document.all("txtPOAStatus").value="";
		document.all("txtEntryBy").value = "";
		document.all("txtEntryOn").value = "dd/mm/yyyy";
		document.all("txtModifiedBy").value = "";
		document.all("txtModifiedOn").value = "dd/mm/yyyy";
		document.all("spnSignatureType").innerText= "";
		document.all("ShowXslt").innerHTML = "";
		document.all("spnPOAType").innerHTML = "";
		document.all("TotalSignatories").style.display="NONE";		
		document.all("MinSignatories").style.display="NONE";
		document.all("MappingDetails").style.display="NONE";
		return false;
	}
	
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtFromPOAID" 
					|| e.name == "txtToPOAID"  
					)
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			else if (e.name == "txtFromDate"
					|| e.name == "txtToDate"
			) 
			{   
				e.onkeydown = new Function("date_onkeydown();");
			}  
			else if(e.name == "txtPOAName")
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
				     
		}		      
		
			return true ; 
	}

	function getSign(POA_ID)
	{
	}
    
	function getSignatoryLinkings(POA_ID)
	{
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "FRM_View_POA_Details.aspx?MODE=GETSIGNATORYDETAILS&POA_ID=" + POA_ID ;  
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		
		objHTTP.onreadystatechange=function()
		{
		if(objHTTP.readyState==4)
			{
				var szReply = objHTTP.ResponseText;		
				
				if (!objXmlDom.loadXML(szReply))
				{
					var sErr = "Response String is not valid" ;
					alert(sErr);		
					return null;
				}
				
				RenderXslt(szReply,"css/ViewSignatoryDetails.xslt","ShowXslt")
			}
		}
 

		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		if (objHTTP.status != 200)
		{
			//failure
			szReply = "";
			alert("Error in Processing Request. Status Code " + objHTTP.status);
			return null;
		}

		

		
		
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD style="WIDTH: 761px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" ForeColor="Blue" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"> POA Master Details</asp:label></TD>
					</TR>
					<TR>
						<td>
							<table>
								<tr>
									<td>
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 503px"
											borderColor="aliceblue">
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 24px">POA ID</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtPOAID" style="WIDTH: 64px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtPOAID" runat="server"> &nbsp;<STRONG>Type :</STRONG>
													&nbsp; <STRONG><span id="spnPOAType"></span>&nbsp;</STRONG>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 24px">Name</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtPOAVName" style="WIDTH: 295px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="43" name="txtPOAVName" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 17px">Short Name</TD>
												<TD style="WIDTH: 379px; HEIGHT: 17px"><INPUT class="InputText" id="txtPOAShrtName" style="WIDTH: 295px; HEIGHT: 20px" readOnly
														type="text" maxLength="8" size="44" name="txtPOAShrtName" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 18px">Description</TD>
												<TD style="WIDTH: 379px; HEIGHT: 18px"><INPUT class="InputText" id="txtPOADesc" style="WIDTH: 295px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="44" name="txtPOADesc" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 12px">Activation Date</TD>
												<TD style="WIDTH: 379px; HEIGHT: 12px"><INPUT class="inputtext" id="txtActivationDate" style="WIDTH: 78px; HEIGHT: 20px" readOnly
														type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtActivationDate" runat="server">&nbsp;Closure 
													Date <INPUT class="inputtext" id="txtClosureSuspensionDate" style="WIDTH: 78px; HEIGHT: 20px"
														readOnly type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtClosureSuspensionDate"
														runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 24px">Remarks</TD>
												<TD style="WIDTH: 379px; HEIGHT: 24px"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 208px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="29" name="txtRemarks" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 9px">Entry By</TD>
												<TD style="WIDTH: 379px; HEIGHT: 9px"><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="8" name="txtEntryBy" runat="server">&nbsp;Entry 
													On&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtEntryOn" style="WIDTH: 80px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="8" name="txtEntryOn" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 16px">Modified By</TD>
												<TD style="WIDTH: 379px; HEIGHT: 16px"><INPUT class="InputText" id="txtModifiedBy" style="WIDTH: 80px; HEIGHT: 20px" readOnly
														type="text" maxLength="8" size="8" name="txtModifiedBy" runat="server">&nbsp;Modified 
													On <INPUT class="InputText" id="txtModifiedOn" style="WIDTH: 80px; HEIGHT: 20px" readOnly
														type="text" maxLength="8" size="8" name="txtModifiedOn" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 100px; HEIGHT: 16px">Status
												</TD>
												<TD style="WIDTH: 379px; HEIGHT: 16px"><INPUT class="InputText" id="txtPOAStatus" style="WIDTH: 120px; HEIGHT: 20px" readOnly
														type="text" maxLength="8" size="14" name="txtPOAStatus" runat="server"> <STRONG>
														<span id="spnSignatureType">Signature Type : </span></STRONG>
												</TD>
											</TR>
											<TR id="TotalSignatories">
												<TD style="WIDTH: 100px; HEIGHT: 23px">Total Signatories</TD>
												<TD style="WIDTH: 379px; HEIGHT: 23px"><INPUT class="InputText" id="txtTotalSignatories" style="WIDTH: 44px; HEIGHT: 20px" readOnly
														type="text" maxLength="8" size="8" name="txtTotalSignatories" runat="server">
												</TD>
											</TR>
											<tr id="MinSignatories">
												<TD style="WIDTH: 100px; HEIGHT: 23px">Minimum No Of</TD>
												<TD style="WIDTH: 379px; HEIGHT: 23px"><INPUT class="InputText" id="txtMinNoOfSignatories" style="WIDTH: 44px; HEIGHT: 20px" readOnly
														type="text" maxLength="8" size="8" name="txtMinNoOfSignatories" runat="server">
													Authorised Signatories required for Signing
												</TD>
											</tr>
											<TR id="MappingDetails">
												<TD colSpan="2"><STRONG>Mapping Details</STRONG></TD>
											</TR>
											<TR>
												<TD colSpan="2">
													<TABLE style="WIDTH: 100%; HEIGHT: 231px">
														<TR>
															<TD style="WIDTH: 520px" align="right" colSpan="4">
																<DIV id="ShowXslt" style="OVERFLOW: auto; WIDTH: 97.76%; HEIGHT: 216px"></DIV>
															</TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
										</table>
									</td>
									<td align="left" vAlign="top">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											borderColor="aliceblue">
											<tr>
												<td>
													<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
														cellSpacing="0" cellPadding="1" width="100%" border="1">
														<TR>
															<STRONG>Search POA Details</STRONG>
															<TD style="WIDTH: 72px; HEIGHT: 18px">POA&nbsp;Id From</TD>
															<TD style="WIDTH: 59px; HEIGHT: 18px"><INPUT class="InputText" id="txtFromPOAID" style="WIDTH: 64px; HEIGHT: 20px" type="text"
																	maxLength="8" size="5" name="txtFromPOAID" runat="server" tabIndex="1">&nbsp;</TD>
															<TD style="WIDTH: 22px; HEIGHT: 18px">&nbsp;To&nbsp;</TD>
															<TD style="HEIGHT: 18px"><INPUT class="InputText" id="txtToPOAID" style="WIDTH: 64px; HEIGHT: 20px" type="text"
																	maxLength="8" size="5" name="txtToPOAID" runat="server" tabIndex="2"></TD>
														</TR>
														<TR>
															<TD style="WIDTH: 72px; HEIGHT: 4px">Activation Date
															</TD>
															<TD style="WIDTH: 59px; HEIGHT: 4px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																	maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="3">&nbsp;</TD>
															<TD style="WIDTH: 22px; HEIGHT: 4px" align="left">&nbsp;To
															</TD>
															<td style="HEIGHT: 4px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
																	size="7" value="dd/mm/yyyy" name="txtToDate" runat="server" tabIndex="4"></td>
														</TR>
														<TR>
															<TD style="WIDTH: 72px; HEIGHT: 3px">Name&nbsp;
															</TD>
															<TD style="WIDTH: 59px; HEIGHT: 3px"><INPUT class="InputText" id="txtPOAName" style="WIDTH: 76px; HEIGHT: 20px" type="text"
																	maxLength="8" size="7" name="txtPOAName" runat="server" tabIndex="5"></TD>
															<TD style="WIDTH: 22px; HEIGHT: 3px" align="left">Type</TD>
															<TD style="HEIGHT: 3px"><SELECT id="lstPoaType" style="WIDTH: 136px" tabIndex="6" name="lstPoaType" runat="server">
																	<OPTION value="ALL" selected>ALL</OPTION>
																	<OPTION value="I">Individual</OPTION>
																	<OPTION value="C">Corporate</OPTION>
																</SELECT></TD>
														</TR>
														<TR>
															<TD align="right" colSpan="4">&nbsp;<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateEntryForm();"
																	type="submit" value="Search" name="cmdSearch" runat="server" tabIndex="7">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdCler_Click();"
																	type="submit" value="Clear" name="cmdClear" runat="server" tabIndex="8"></TD>
														</TR>
													</TABLE>
													<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid; HEIGHT: 336px"
														cellSpacing="0" cellPadding="0" border="1">
														<TR>
															<TD style="HEIGHT: 20px" colSpan="2"><SPAN id="Span1"></SPAN><SPAN id="NavigationButtons"><SPAN id="Span2"><asp:button id="cmdFirst" accessKey="{" tabIndex="9" runat="server" CssClass="InputButton" Width="20px"
																			Text="<<" Height="18px"></asp:button><asp:button id="CmdPrev" accessKey="<" runat="server" Width="20px" CssClass="Inputbutton" Height="18px"
																			Text="<" CausesValidation="False" tabIndex="10"></asp:button>&nbsp;Page
																		<asp:label id="currentpg" runat="server" Width="21px">0</asp:label>Of &nbsp;
																		<asp:label id="TotalPg" runat="server" Width="23px">0</asp:label>&nbsp;&nbsp;
																		<asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" CssClass="Inputbutton" Height="18px"
																			Text=">" CausesValidation="False" tabIndex="11"></asp:button><asp:button id="cmdLast" accessKey="}" tabIndex="12" runat="server" CssClass="InputButton" Width="20px"
																			Text=">>" Height="18px"></asp:button></SPAN></SPAN></TD>
															<TD style="HEIGHT: 20px" align="right" colSpan="2">&nbsp; </SPAN></TD>
														</TR>
														<TR>
															<TD style="HEIGHT: 21px" colSpan="4"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px">Label</asp:label></TD>
														</TR>
														<TR>
															<TD align="right" colSpan="4">
																<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 280px"><asp:xml id="XMlViewPOAMaster" runat="server" TransformSource="css/ViewPOAMaster.xslt"></asp:xml>&nbsp;
																</DIV>
																&nbsp;
															</TD>
														</TR>
													</TABLE>
												</td>
											</tr>
										</table>
										&nbsp;
									</td>
								</tr>
							</table>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

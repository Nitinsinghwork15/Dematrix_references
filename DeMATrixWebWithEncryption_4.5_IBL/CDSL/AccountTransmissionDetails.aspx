<%@ Page language="C#" Codebehind="AccountTransmissionDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AccountTransmissionDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Courier_master</title>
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
		<script>
		
		function SetInstTypes(PROOF_DOCUMENTS)
		{
		var nodes;		
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
		{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{	
				nodes = objTypesXMLDOM.getElementsByTagName("INSTRUNCTIONS");						
				
			}	
	
		var chkBoxes = document.getElementById("ChklstDocumentRecieved").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;
		for (var i=1 ;i<length; i++)    
		{		
			chkBoxes[i].checked=false;
		}
		
		var num =1;
		var ele = "ChklstDocumentRecieved_"+"0";
		var h = "ChklstDocumentRecieved_"+"0";
		if((PROOF_DOCUMENTS & num)>0)
		{
		document.all(ele).checked=true;
		}
		var e1 = objTypesXMLDOM.selectNodes("INSTRUNCTIONS/INST");
		var InstCnt = e1.length;

	for(var i = 0 ; i<InstCnt; i++)
	{
		ele = "ChklstDocumentRecieved_"+i;
		var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
		
		num = e.getAttribute("InstValue");
		icode = e.getAttribute("InstCode");		
	
		if((PROOF_DOCUMENTS & num)>0)
		{
			document.all(ele).checked=true;
		}
		
	}

	}
	
		
		function addhandlers(f)
		{		
			for(var i = 0; i < f.length; i++)
			{
			var e = f[i];      
		// numbers  
			if (e.name == "txtSrcClientId" || e.name == "txtTarClientID" || e.name == "txtTarClientIdFrom" || e.name == "txtTarClientIdTo" || e.name == "txtClientIdFrom" || e.name == "txtClientIdTo")
			{
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}	
			else if (e.name == "txtDate" || e.name == "txtEntryDateFrom" || e.name == "txtEntryDateTo")
			{
			e.onkeydown = new Function("date_onkeydown();");		
			}
			else if (e.name == "txtTarDPId" || e.name == "txtTarDPIDFrom" || e.name == "txtTarDPIDTo")
			{
			e.onkeypress = new Function ("eventHandler('SLIP')") ;		
			}
		}	
			return true ;
	   }
	
	function cmdSearchClientId_onclick() 
		{
		/*
			var retVal;
			retVal = window.showModalDialog("../NSDL/frameAccountGroupHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtGroupCd").value=retVal.GroupCode;
			document.all("txtGroupDesc").value=retVal.GroupDesc;
			*/
       }
	
	function cmdClear_Onclick()
	{
		//document.getElementById("lblMessage").innerText="";
		document.all("txtSrcClientId").value="";
		document.all("txtTarClientID").value="";
		document.all("txtTarDPId").value="";
		document.all("txtFirstHoldName").value="";
		document.all("txtSecHoldName").value="";
		document.all("txtThirdHoldName").value="";
		document.all("txtDate").value="dd/mm/yyyy";	
			
		var chkBoxes = document.getElementById("ChklstDocumentRecieved").getElementsByTagName("INPUT");
	    var length =  chkBoxes.length;
		for (var i=1 ;i<length; i++)    
		{		
			chkBoxes[i].checked=false;
		}		
		
		document.all("txtEntryBy").value="";
		document.all("txtAuthorizedBy").value="";
		document.all("txtLastModifiedBy").value="";	
		document.all("txtLastModifiedBy").readOnly = true;
		document.all("txtAuthorizedBy").readOnly = true;	
		document.all("txtEntryBy").readOnly = true;	
		document.all("txtSrcClientId").readOnly = false;
			document.all("txtTarClientID").readOnly = false;
			document.all("txtTarDPId").readOnly = false;
			document.all("txtFirstHoldName").readOnly = false;
			document.all("txtSecHoldName").readOnly = false;
			document.all("txtThirdHoldName").readOnly = false;
			document.all("txtDate").readOnly = false;
			document.all("txtRemarks").readOnly = false;			
		
	}
	
	function ValidateEntry()
	{
		var sErrors="";
		if(document.all("txtSrcClientId").value.length==0)
		{
		sErrors=sErrors + "Missing Source Client Id\n";
		}
		
		if(document.all("txtTarClientID").value.length==0)
		{
		sErrors=sErrors + "Missing Target Client Id\n";
		}
		if(document.all("txtTarDPId").value.length==0)
		{
		sErrors=sErrors + "Missing Target DP Id\n";
		}	
		if(document.all("txtFirstHoldName").value.length==0)
		{
		sErrors=sErrors + "Missing First Holder Name\n";
		}	
		if(document.all("txtDate").value == "dd/mm/yyyy")
		{
		sErrors=sErrors + "Missing Date Of Transaction\n";
		}
		var chkBoxes = document.getElementById("ChklstDocumentRecieved").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;
		var checked=0;
		for (var i=1 ;i<length; i++)    
		{		
			if(chkBoxes[i].checked ==true)
			{
				checked = checked+1;
			}
		}
		if(checked == 0) 
		{ 
		sErrors = sErrors + "No Proof of Document is  selected\n ";
		}
				
		if(sErrors.length!=0)
		{
		alert(sErrors);
		return false;
		}
		else
		{
		return true;
		}
	 
	}
	
		//end		
		function cmdSearchClients_OnClick()
		{ 
		
		var oArg = new Object();
		oArg.AcctType = "All" ;
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtSrcDPId").value=retVal.ClientId.substring(0,8);
			document.all("txtSrcClientId").value=retVal.ClientId.substring(8,16);
			}
			
		} 
		
	function ClearDetails()
	{
	 document.all("txtClientIdFrom").value="";
	 document.all("txtClientIdTo").value="";
	 document.all("txtTarDPIDFrom").value="";
	 document.all("txtTarDPIDTo").value="";
	 document.all("txtTarClientIdFrom").value="";
	 document.all("txtTarClientIdTo").value="";
	 //document.all("lststatus").selected = "ALL";	
	 document.all("txtSearchFirstHoldName").value="";	
	 document.all("txtEntryDateFrom").value="dd/mm/yyyy";	
	 document.all("txtEntryDateTo").value="dd/mm/yyyy";	 	
	}
	
	function cmddelete_onClick()
	{
	 var RetVal;
	 RetVal = confirm("Do you Really want to delete Record.");
	 if (RetVal == 1)
	  return true;
	 else
	  return false; 
	}
	 
	
	function cmdSearch_onClick()
	{
		if(document.all("txtClientIdFrom").value =="" && document.all("txtClientIdTo").value ==""
		&& document.all("txtTarDPIDFrom").value =="" && document.all("txtTarDPIDTo").value ==""
		&& document.all("txtTarClientIdFrom").value =="" && document.all("txtTarClientIdTo").value =="" 
		&& document.all("txtEntryDateFrom").value == "dd/mm/yyyy" && document.all("txtEntryDateTo").value == "dd/mm/yyyy" 
		&& document.all("txtSearchFirstHoldName").value == ""  && document.all("lststatus").value == "ALL")
		{	 
			alert("Atleast one search field should be selected");
			return false ;
		}
		else	
		{
			if(document.all("txtClientIdFrom").value != "" && document.all("txtClientIdTo").value == "")
			{
				alert("Enter To Client ID");		
				return false; 
			}   
			if(document.all("txtClientIdFrom").value == "" && document.all("txtClientIdTo").value != "")
			{
				alert("Enter From Client ID");		
				return false; 
			}  
			if(document.all("txtClientIdFrom").value > document.all("txtClientIdTo").value)
			{
				alert("From Client Id should be less than To Client Id");		
				return false; 
			}  
			if(document.all("txtTarDPIDFrom").value != "" && document.all("txtTarDPIDTo").value == "")
			{
				alert("Enter To Target DP ID.")
				return false;
			} 
			if(document.all("txtTarDPIDFrom").value == "" && document.all("txtTarDPIDTo").value != "")
			{
				alert("Enter From Target DP ID.")
				return false;
			} 
			if(document.all("txtTarClientIdFrom").value != "" && document.all("txtTarClientIdTo").value == "")
			{
				alert("Enter To Target Client Id");
				return false;
			}
			if(document.all("txtTarClientIdFrom").value == "" && document.all("txtTarClientIdTo").value != "")
			{
				alert("Enter From Target Client Id");
				return false;
			}
			if(document.all("txtTarClientIdFrom").value > document.all("txtTarClientIdTo").value )
			{
				alert("From Target Client Id should be less than To Target Id");
				return false;
			}
			if(document.all("txtEntryDateFrom").value != "dd/mm/yyyy" && document.all("txtEntryDateTo").value == "dd/mm/yyyy")
			{
				alert("Enter Entry To Date");
				return false;
			}
			if(document.all("txtEntryDateFrom").value == "dd/mm/yyyy" && document.all("txtEntryDateTo").value != "dd/mm/yyyy")
			{
				alert("Enter Entry From Date");
				return false;
			}	
			var sFromDate = document.all("txtEntryDateFrom").value;
			var sToDate = document.all("txtEntryDateTo").value;
			var retValCompare = compareDates(sFromDate,sToDate);
			if(!retValCompare)
			{
			alert("To Date should not greater than From Date.");
			return(retValCompare);
			}	
		return true ;
	 }	
		
		
	}
	
	
	function onbodyload()
	{
		 	document.all("txtSrcClientId").focus();
	}
	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);onbodyload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Account_tran_master" method="post" runat="server">
				<TABLE id="MainForm" style="WIDTH: 900px; HEIGHT: 436px" cellSpacing="0" cellPadding="0"
					width="900" border="0">
					<TBODY>
						<TR>
							<TD>
								<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" border="0">
									<TR>
										<TD><asp:label id="lblTitle" runat="server" Height="20px" CssClass="pagetitle" Font-Size="X-Small"
												Font-Bold="True">Account Transmission Details</asp:label></TD>
									</TR>
									<TR>
										<TD colSpan="2"><asp:label id="lblMessage" runat="server" Height="8px" ForeColor="Red" WIDTH="392px"></asp:label></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
						<TR>
							<TD vAlign="top">
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 464px; BORDER-BOTTOM: 1px solid; HEIGHT: 347px"
									cellSpacing="0" cellPadding="0" width="464" border="0">
									<TBODY>
										<TR>
											<TD colSpan="3"><FONT color="#000000"><STRONG>Account Transmission Entry</STRONG></FONT></TD>
										</TR>
										<TR>
											<TD>Source Client Id</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtSrcDPId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="1"
													readOnly type="text" maxLength="8" size="6" name="txtSrcDPId" runat="server" Height="20px" Width="138px"><INPUT class="InputText" id="txtSrcClientId" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="1"
													type="text" maxLength="8" size="6" name="txtSrcClientId" runat="server" Height="20px" Width="138px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick();"
													tabIndex="2" type="button">...</BUTTON></TD>
										</TR>
										<TR>
											<TD style="HEIGHT: 21px">Target Client Id</TD>
											<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtTarClientID" style="WIDTH: 143px; HEIGHT: 20px" tabIndex="3"
													type="text" maxLength="16" size="18" name="txtTarClientID" runat="server" Height="20px" Width="138px">&nbsp;Target 
												DP Id &nbsp;<INPUT class="InputText" id="txtTarDPId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="4"
													type="text" maxLength="8" size="38" name="txtTarDPId" runat="server" Height="20px" Width="138px"></TD>
										</TR>
										<TR>
											<TD>First Holder Name</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtFirstHoldName" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="5"
													type="text" maxLength="50" size="25" name="txtFirstHoldName" runat="server" Height="20px" Width="138px"></TD>
										</TR>
										<TR>
											<TD>Second Holder Name</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtSecHoldName" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="6"
													type="text" maxLength="50" size="25" name="txtSecHoldName" runat="server" Height="20px" Width="138px"></TD>
										</TR>
										<TR>
											<TD style="HEIGHT: 9px">Third Holder Name</TD>
											<TD style="HEIGHT: 9px" colSpan="2"><INPUT class="InputText" id="txtThirdHoldName" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="7"
													type="text" maxLength="50" size="25" name="txtThirdHoldName" runat="server" Height="20px" Width="138px"></TD>
										</TR>
										<TR>
											<TD>&nbsp;Date Of Transmission</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8" type="text"
													maxLength="10" size="10" value="dd/mm/yyyy" name="txtDate" runat="server">
											</TD>
										</TR>
										<TR>
											<TD colSpan="3"><STRONG><FONT color="#000000">&nbsp;Document Received</FONT></STRONG></TD>
										</TR>
										<TR>
											<TD style="HEIGHT: 21px" colSpan="3"><asp:checkboxlist id=ChklstDocumentRecieved tabIndex=9 runat="server" Height="32px" Width="375px" DataSource="<%# oDVRequiredDocuments %>" RepeatDirection="Horizontal" RepeatColumns="2" DESIGNTIMEDRAGDROP="1083" DataValueField="DOC_CODE" DataTextField="DOC_DESCRIPTION"></asp:checkboxlist></TD>
										</TR>
										<TR>
											<TD>Remarks</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="10"
													type="text" maxLength="50" size="38" name="txtRemarks" runat="server" Height="20px" Width="138px"><input id="hdnSelType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelType"
													runat="server">
											</TD>
										</TR>
										<TR>
											<TD colSpan="3">&nbsp;</TD>
										</TR>
										<TR>
											<TD style="HEIGHT: 20px" align="right" colSpan="3"><INPUT class="inputbutton" id="cmdNew" style="WIDTH: 64px; HEIGHT: 20px" accessKey="N"
													onclick="return cmdClear_Onclick();" tabIndex="11" type="submit" value="New" name="cmdNew"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 64px; HEIGHT: 20px" accessKey="s"
													onclick="return ValidateEntry();" tabIndex="12" type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="inputbutton" id="cmdModify" style="WIDTH: 56px; HEIGHT: 20px" accessKey="U"
													onclick="return ValidateEntry();" tabIndex="13" type="submit" value="Modify" name="cmdModify" runat="server"><INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 64px; HEIGHT: 20px" accessKey="D"
													onclick="return cmddelete_onClick();" tabIndex="14" type="submit" value="Delete" name="cmdDelete" runat="server"><INPUT class="inputbutton" id="cmdAuth" style="WIDTH: 64px; HEIGHT: 20px" accessKey="L"
													tabIndex="15" type="button" value="Release" name="cmdAuth" runat="server"><INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 64px; HEIGHT: 20px" accessKey="H"
													tabIndex="16" type="button" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 64px; HEIGHT: 20px" accessKey="C"
													onclick="return cmdClear_Onclick();" tabIndex="17" type="submit" value="Clear" name="cmdClear">&nbsp;&nbsp;
											</TD>
										</TR>
										<TR>
											<td style="HEIGHT: 1px" colSpan="3">&nbsp;</td>
										</TR>
										<tr>
											<TD>Entry By</TD>
											<td colSpan="2"><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 268px; HEIGHT: 20px" readOnly type="text"
													maxLength="8" size="8" name="txtEntryBy" runat="server" Height="20px" Width="138px">
											</td>
										</tr>
										<TR>
											<TD>Authorized By</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtAuthorizedBy" style="WIDTH: 268px; HEIGHT: 20px" readOnly
													type="text" maxLength="8" size="8" name="txtAuthorizedBy" runat="server" Height="20px" Width="138px">
											</TD>
										</TR>
										<TR>
											<TD>Last Modified By</TD>
											<TD colSpan="2"><INPUT class="InputText" id="txtLastModifiedBy" style="WIDTH: 268px; HEIGHT: 20px" readOnly
													type="text" maxLength="8" size="8" name="txtLastModifiedBy" runat="server" Height="20px" Width="138px">
												<input id="hdnTranSrNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnTranSrNo"
													runat="server">
											</TD>
										</TR>
									</TBODY>
								</TABLE>
							</TD>
							<TD>&nbsp;&nbsp;</TD>
							<TD style="WIDTH: 419px" vAlign="top">
								<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-BOTTOM-WIDTH: 1px; BORDER-LEFT: 1px solid; WIDTH: 422px; HEIGHT: 230px"
									width="422">
									<TBODY>
										<TR>
											<TD style="HEIGHT: 11px" colSpan="4"><FONT color="#ff0066"><STRONG><FONT color="#000000">Search 
															Account Transmission</FONT> </STRONG></FONT>
											</TD>
										</TR>
										<TR>
											<TD style="WIDTH: 217px">Client Id</TD>
											<TD style="WIDTH: 200px"><INPUT class="InputText" id="txtDPIdFrom" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="18"
													readOnly type="text" maxLength="8" size="6" name="txtClientIdFrom" runat="server" Height="20px" Width="138px"><INPUT class="InputText" id="txtClientIdFrom" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="18"
													type="text" maxLength="8" size="6" name="txtClientIdFrom" runat="server" Height="20px" Width="138px"></TD>
											<TD>&nbsp;To
											</TD>
											<TD><INPUT class="InputText" id="txtDPIdTo" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="19"
													readOnly type="text" maxLength="8" size="6" name="txtClientIdTo" runat="server" Height="20px"
													Width="138px"><INPUT class="InputText" id="txtClientIdTo" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="19"
													type="text" maxLength="8" size="6" name="txtClientIdTo" runat="server" Height="20px" Width="138px">
											</TD>
										</TR>
										<TR>
											<TD style="WIDTH: 217px">Target DP Id</TD>
											<TD style="WIDTH: 200px"><INPUT class="InputText" id="txtTarDPIDFrom" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="20"
													type="text" maxLength="8" size="17" name="txtTarDPIDFrom" runat="server" Height="20px" Width="138px"></TD>
											<TD>&nbsp;To</TD>
											<TD><INPUT class="InputText" id="txtTarDPIDTo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="21"
													type="text" maxLength="8" size="38" name="txtTarDPIDTo" runat="server" Height="20px"
													Width="138px">
											</TD>
										</TR>
										<TR>
											<TD style="WIDTH: 217px; HEIGHT: 5px">Target Client Id</TD>
											<TD style="WIDTH: 200px; HEIGHT: 5px"><INPUT class="InputText" id="txtTarClientIdFrom" style="WIDTH: 140px; HEIGHT: 20px" tabIndex="22"
													type="text" maxLength="8" size="18" name="txtTarClientIdFrom" runat="server" Height="20px" Width="138px"></TD>
											<TD style="HEIGHT: 5px">&nbsp;To</TD>
											<TD style="HEIGHT: 5px"><INPUT class="InputText" id="txtTarClientIdTo" style="WIDTH: 140px; HEIGHT: 20px" tabIndex="23"
													type="text" maxLength="8" size="18" name="txtTarClientIdFrom" runat="server" Height="20px" Width="138px">
											</TD>
										</TR>
										<TR>
											<TD style="WIDTH: 217px">Entry Date From
											</TD>
											<td style="WIDTH: 200px"><input class="InputText" id="txtEntryDateFrom" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="24"
													type="text" value="dd/mm/yyyy" name="txtEntryDateFrom" runat="server">
											</td>
											<TD>&nbsp;To</TD>
											<td><input class="InputText" id="txtEntryDateTo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="25"
													type="text" value="dd/mm/yyyy" name="txtEntryDateTo" runat="server">
											</td>
										</TR>
										<TR>
											<TD style="WIDTH: 217px; HEIGHT: 1px">Status</TD>
											<TD style="HEIGHT: 1px" colSpan="3"><select id="lstStatus" style="WIDTH: 97px" name="lstStatus" runat="server">
													<option value="ALL" selected>ALL</option>
													<option value="1001">Captured at BO</option>
													<option value="1002">Released at BO</option>
													<option value="1003">Cancelled at BO</option>
												</select>
											</TD>
										</TR>
										<TR>
											<TD style="WIDTH: 217px; HEIGHT: 4px">First Holder Name</TD>
											<TD style="WIDTH: 200px; HEIGHT: 4px" colSpan="3"><INPUT class="InputText" id="txtSearchFirstHoldName" style="WIDTH: 212px; HEIGHT: 20px"
													tabIndex="27" type="text" maxLength="50" size="30" name="txtSearchFirstHoldName" runat="server" Height="20px"></TD>
										</TR>
										<TR>
											<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
													onclick="return cmdSearch_onClick();" tabIndex="28" type="submit" value="Search" name="cmdSearch" runat="server">
												<INPUT class="inputbutton" id="cmdSearchClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
													onclick="ClearDetails()" tabIndex="29" type="button" value="Clear" name="cmdSearchClear">&nbsp;&nbsp;
												<input id="hdnLastPageValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPageValue"
													runat="server">
											</TD>
										</TR>
										<TR>
											<TD colSpan="4">&nbsp; <INPUT class="inputbutton" id="cmdFirst" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="30"
													type="button" value="<<" name="cmdFirst" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdPrevious" style="WIDTH: 20px; HEIGHT: 20px" disabled
													tabIndex="31" type="button" value="<" name="cmdPrevious" runat="server">&nbsp;
												<asp:label id="txtlblNoofRecs" Runat="server"></asp:label>&nbsp; <INPUT class="inputbutton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="32"
													type="button" value=">" name="cmdNext" runat="server">&nbsp; <INPUT class="inputbutton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled tabIndex="33"
													type="button" value=">>" name="cmdLast" runat="server">&nbsp;&nbsp;
												<asp:label id="lblTotalRecords" Runat="server"></asp:label></TD>
										</TR>
										<TR>
											<TD colSpan="4"><asp:xml id="XmlAccountTransDetails" runat="server" TransformSource="css/AccountTransDet.xslt"></asp:xml></TD>
										</TR>
									</TBODY>
								</TABLE>
							</TD>
						</TR>
					</TBODY>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

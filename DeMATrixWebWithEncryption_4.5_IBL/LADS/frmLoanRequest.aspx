<%@ Page language="c#" Codebehind="frmLoanRequest.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmLoanRequest" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmLoanRequest</title>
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
		<script language="Javascript">
		var BranchCode = "";
		var tDPID="";
		var tClientID="";
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
			}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
			}
		}
	function MarkPle()
	{
		if (window.parent.parent.frames("Header").document.all('lblNSDLDPId').innerText != DpID )
		{
			document.all("txtPledgeNo").readonly=true; // This check should be done (kishor)
		}	
	}
	
	function AddLoanRequestToList()
	{
		var sErrors="";
		
		if(document.all("lstClient").value=="")
		{
			sErrors = "Please Select DP|Client ID from List" + "\n";
		}
		var DpID = ""; // Validations checks for Other DP ID inserted by Kishor
		DpID = document.all("lstClient").value;
		
		DpID=DpID.substring(0, 8 );
		if (document.all("txtPledgeNo").value=="" && window.parent.parent.frames("Header").document.all('lblNSDLDPId').innerText != DpID )
		{
			sErrors = "For Other DP Clients pledge no is mandetory."
		}
		else
		{
		//	document.all("txtPledgeNo").readonly="true" // This check should be done (kishor)
		}
		if(document.all("txtIsin").value=="")
		{
			sErrors  = sErrors + "Please Enter ISIN" + "\n";
		}
		
		if(document.all("txtQuantity").value=="" )
		{
			sErrors  = sErrors + "Please Enter Quantity"+ "\n";
		}
		
		if(sErrors !="")
		{
			alert(sErrors);
			return;
		}
		
		var SelClientId = document.all("lstClient").value;
		var sISIN = document.all("txtIsin").value;
		var sQty = document.all("txtQuantity").value;
		var sPledgeNo = document.all("txtPledgeNo").value;
		var temp= "";
		var PrevRecs="";
		var cnt=0;
		temp= SelClientId + "$" + sISIN + "%" + sQty + "^" + sPledgeNo ;
		
		PrevRecs = document.getElementsByName("chkLoanRequestInput");
		for(var i=0; i < PrevRecs.length;i++)
		{
			//if(PrevRecs(i).value.substring(0,PrevRecs(i).value.indexOf('%'))==temp)
			if(PrevRecs(i).value==temp)
				cnt++;
		}
		if(cnt>0)
		{
			alert("Can't Insert Same Record Again");
			return;
		}
		
		
		PrepareLoanRequestInputList(SelClientId,sISIN,sQty,sPledgeNo)
		document.all("txtISIN").focus(); //added by kishor 20070509	
	}
	
	function PrepareLoanRequestInputList(SelClientId,sISIN,sQty,sPledgeNo)
	{
		var divHtml = document.all("divLoanRequestDetails").innerHTML ;
		var strSelectionValue = "";
		var strSelectionDisplay = "";
		strSelectionValue = SelClientId + "$" + sISIN + "%" + sQty+ "^" +sPledgeNo;
		strSelectionDisplay = SelClientId + "|" + sISIN + "|" + sQty+ "|"+sPledgeNo;
	
		divHtml = divHtml+ "<input name='chkLoanRequestInput' type='checkbox'  checked value='" +strSelectionValue+ "'>" +strSelectionDisplay;
		document.all("divLoanRequestDetails").innerHTML =divHtml;
		document.all("txtIsin").value="";
		document.all("txtQuantity").value="";
		document.all("txtPledgeNo").value="";
	}
	
	function PrepareInputListFromLoanDetails()
	{
		var csvLoanRequestDetails="";
		csvLoanRequestDetails = document.getElementsByName("chkcsv");
		var cnt = 0;
		
		for(var i=0; i < csvLoanRequestDetails.length;i++)
		{
			var LoanDetails = csvLoanRequestDetails(i).SPLVALUE;
			var sepratedLoanDetails= LoanDetails.split('@') ;
			var SelClientId = sepratedLoanDetails[0];
			var sISIN = sepratedLoanDetails[1];
			var sQty = sepratedLoanDetails[2];
			var sPledgeNo = sepratedLoanDetails[3];
			PrepareLoanRequestInputList(SelClientId,sISIN,sQty,sPledgeNo);
		}
	}
	
	
	/*function RemoveClientFromList(ClientId,chkFlag)
	{
		var SelectionList = document.all("hdnClientList").value;
			if(chkFlag == true)
				SelectionList = SelectionList + ClientId + ',';
			else
				SelectionList = SelectionList.replace(ClientId + ',','');
			document.all("hdnClientList").value = SelectionList; 
	}*/
	
	/*function UpdateReqQty()
	{
			var LiqQty = mCtrl.value; 
			var PledgeNo = mCtrl.SPLVALUE; 
			mCtrlCsvArr = document.all("chkcsv"+PledgeNo);
			mCtrlCsv = mCtrlCsvArr;
			var CaretPos = mCtrlCsv.value.indexOf('^');
			mCtrlCsv.value = mCtrlCsv.value.replace(mCtrlCsv.value.substring(CaretPos,mCtrlCsv.value.length),"^"+LiqQty);
			//alert(mCtrlCsv.value);
		
	}*/
	
	function addhandlers(f)
{

	try{document.all("lstSearchInstType").focus();} 
	catch(e){}
	
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtSlipno")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')");		
        }
         else if (e.name == "txtQuantity")
		 {        
				e.onkeypress = new Function ("eventHandler('QUANTITY')") ;	
		 }
		 else if (e.name == "txtSlipser")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 }    
		       
		 else if (e.name == "txtReqDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}          
		 else if (e.name == "txtIsin")
			{        
				e.onkeypress = new Function ("eventHandler('ISIN')");								
			} 
		 else if (
					e.name == "txtLadsAcctID" || 
					e.name == "TxtAgNo" || 
					e.name == "txtRemarks"
				 )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;
			} 
		}      
		 return true ;
}
function GetLoanDetails()
{
	if(document.all("txtLoanRequestNo").value=="")
	{
		alert("Please enter Loan Request No.");
		return false;
	}  
	return true;
}
function ValidateLoanRequestInputs()
{
		var sErrors="";
		var csvLoanRequestInput="";
		csvLoanRequestInput = document.getElementsByName("chkLoanRequestInput");
		var cnt = 0;
		for(var i=0; i < csvLoanRequestInput.length;i++)
		{
			if(csvLoanRequestInput(i).checked)
				cnt++;
		}
		//alert("cnt:"+cnt);
		if(cnt == 0)
		{	
			alert("Please select/enter atleast one ISIN for loan request.");
			return false;
		}
		
		
		if(document.all("txtSlipno").value=="")
		{
			sErrors=sErrors +"Please Enter Slip No."+"\n";
		}
	
		if(document.all("TxtAgNo").value=="")
		{
			sErrors=sErrors+ "Please Enter Aggrement No."+"\n";
		}
	   if(document.all("txtReqDate").value=="dd/mm/yyyy" || document.all("txtReqDate").value=="" )
		{
			sErrors=sErrors + "Please Enter Request Date."+"\n";
		}
	
		var ReqDate = document.all("txtReqDate").value;
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

		if(!ValidateDate(ReqDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}

		if((isDate(ReqDate,'dd/mm/yyyy')) && isDate(businessdate,'dd/mm/yyyy'))		
		{
			if(!compareDates(businessdate,ReqDate))
			{
				sErrors = sErrors +"Request Date Must be Greater than Business Date";
			}
		}
		if(sErrors=="" )
		{
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
}

function cmdSave_onclick()
{		
		
		var sErrors="";
		var csvLoanRequestInput="";
		csvLoanRequestInput = document.getElementsByName("chkcsv");
		var cnt = 0;
		for(var i=0; i < csvLoanRequestInput.length;i++)
		{
			if(csvLoanRequestInput(i).checked)
				cnt++;
		}
		//alert("cnt:"+cnt);
		if(cnt == 0)
		{	
			alert("Please select/enter atleast one ISIN for loan request.");
			return false;
		}
}

function PrepareInputListFromCSV()
{
	
	if(document.all("divErrors").style.display == "block")
	{	
		var csvLoanRequestDetails="";						
		csvLoanRequestDetails = document.all("hdnLoanInputDetails").value;
		
		if(csvLoanRequestDetails=="")
			return;
		var LoanRequestDetails=csvLoanRequestDetails.split(',') ;
		var cnt = 0;
		
		for(var i=0; i < LoanRequestDetails.length;i++)
		{
			var SelClientId = LoanRequestDetails[i].substr(0,LoanRequestDetails[i].lastIndexOf('$'));//sepratedLoanDetails[1];
			var sISIN = LoanRequestDetails[i].substr(LoanRequestDetails[i].lastIndexOf('$')+1,(LoanRequestDetails[i].lastIndexOf('%')- LoanRequestDetails[i].lastIndexOf('$')) - 1);//sepratedLoanDetails[2];
			var sQty = LoanRequestDetails[i].substr(LoanRequestDetails[i].lastIndexOf('%')+1,(LoanRequestDetails[i].lastIndexOf('^')- LoanRequestDetails[i].lastIndexOf('%')) - 1);//sepratedLoanDetails[2];
			//var sQty = LoanRequestDetails[i].substr(LoanRequestDetails[i].lastIndexOf('%')+1,(LoanRequestDetails[i].length - LoanRequestDetails[i].lastIndexOf('%')));//sepratedLoanDetails[3];
			var sPledgeNo = LoanRequestDetails[i].substr(LoanRequestDetails[i].lastIndexOf('^')+1,(LoanRequestDetails[i].length - LoanRequestDetails[i].lastIndexOf('^')));//sepratedLoanDetails[3];
			PrepareLoanRequestInputList(SelClientId,sISIN,sQty,sPledgeNo);
		}
	}
}

function body_onload()
{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
		var SearchLADSAcctIDFrom = "";
		var BranchCodeLen = BranchCode.length;
		document.all("txtLoanRequestNo").readOnly=true;
		BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
		addhandlers(document.all);
		if (document.all("txtLadsAcctID").value=="")
		{
			document.all("txtSeq803From").value="L801"+BranchCode;
		}
		
		if (BranchCode=="000")
		{
			document.all("txtSeq803From").readOnly=false;
		}
		else 
		{
			document.all("txtSeq803From").readOnly=true;
		}
		if(document.all("txtReqDate").value=="dd/mm/yyyy" ||document.all("txtReqDate").value=="")
		{
			document.all("txtReqDate").value=businessdate;
		}
		
		PrepareInputListFromLoanDetails();
		PrepareInputListFromCSV();
		if(document.all("txtLadsAcctID").value != "")
		{
			getLADSMappedDPClients(document.all("txtSeq803From").value + document.all("txtLadsAcctID").value);
		}
		
		var csvLoanRequestInput="";
		csvLoanRequestInput = document.getElementsByName("chkcsv");
		
		if(document.all("hdnOpID").value=="VIEW") 
		{
			for(var i=0; i < csvLoanRequestInput.length;i++)
			{
				csvLoanRequestInput(i).disabled=true
			}
			 
			 document.all("TxtAgNo").readOnly=true;
			 document.all("TxtAgNo").readOnly=true;
			 document.all("txtIsin").readOnly=true;
			 document.all("txtLadsAcctID").readOnly=true;
			 document.all("txtQuantity").readOnly=true;
			 document.all("txtRemarks").readOnly=true;
			 document.all("txtReqDate").readOnly=true;
			 document.all("cmdAccept").disabled=true;
			 document.all("cmdAddLoanRequestInput").disabled=true;
			 document.all("cmdSearchISIN").disabled=true;
			 document.all("lstClient").disabled=true;
		}
		
		if(document.all("hdnOpID").value=="")
		{
			 document.all("txtLoanRequestNo").style.display="None";
			 document.all("HideID").style.display="None";
		} 
		else
		{
			 document.all("txtLoanRequestNo").style.display="Inline";
			 document.all("HideID").style.display="Inline";
		}
		if(tDPID!="" && tClientID!="")
		{
			document.all("lstClient").disabled=false;
			document.all("lstClient").value=tDPID+"|"+tClientID;
		}
		
}

	function ProcessLoanRequest(mode)
		{
			try
			{
				if(mode=="AUTHO" ||mode=="REJECT") //mode=="CANCEL" || Removed by Kishor.
				{
 					if(document.all("hdnUserID").value==document.all("hdnEntryBy").value)
						{
							alert("Maker Checker Can Not Be Same");
							return false;
						}
			   }
				
		
			
				var LadsID =  document.all("txtLoanRequestNo").value;
				
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
				var sURL = "frmViewLoanRequests.aspx?OP_ID="+mode.trim()+"&LadsID="+LadsID.trim();
				objHTTP.Open('POST',sURL,false)
				objHTTP.Send()
				var szReply = objHTTP.ResponseText;		
				if (objHTTP.status != 200)
				{
					//failure
					alert(szReply);
					szReply = "";
					alert("Error in Processing Request. Status Code " + objHTTP.status);
					return null;
				}
				var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
				if (!objXmlDom.loadXML(szReply))
				{
					var sErr = "Response String is not valid" +"\n"+szReply;
					alert(sErr);		
					return null;
				}

				var nodeResType = objXmlDom.getElementsByTagName("RES/RELEASE");
				
				var msg = nodeResType.item(0).text;
				alert(msg);
				
				//objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
				//sURL = "frmLoanRequest.aspx?OP_ID="+mode.trim()+"&LadsID="+LadsID.trim();
				//objHTTP.Open('POST',sURL,false)
				//objHTTP.Send()
			}
			catch(e)
			{
				return false;
			}
		}
		function getLADSClientsName()
		{
			var LADSAcctValue="";
			LADSAcctValue=document.all("txtSeq803From").value + document.all("txtLadsAcctID").value;
			getLADSMappedDPClientsName(LADSAcctValue);
		}

		function Clear_Click()
		{
			document.all("txtAcctName").value="";
			document.all("TxtAgNo").value="";
			document.all("txtIsin").value="";
			document.all("txtLadsAcctID").value="";
			document.all("txtLoanRequestNo").value="";
			document.all("txtQuantity").value="";
			document.all("txtRemarks").value="";
			document.all("txtReqDate").value="dd/mm/yyyy";
			document.all("divLoanRequestDetails").innerText="";
			document.all("txtSlipser").value="";
			document.all("txtSlipno").value="";
		//	document.all("lstClient").clearAttributes();
			
		//	var OptionSize = document.getElementById("lstClient").options.length-1 ;
			
		//	for (var i= OptionSize; i>=0; i--)		  
		//		document.getElementById("lstClient").remove(i);	
		}
		
		function getLADSMappedDPClientsHelplist()
		{
			getLADSMappedDPClients(document.all('txtSeq803From').value+document.all('txtLadsAcctID').value);
		}
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<form id="frmLoanRequest" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<TABLE id="OuterFrame" width="100%" align="center" border="0">
					<TR>
						<TD style="HEIGHT: 22px"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Width="413px"
								Font-Bold="True">Loan Request</asp:label><INPUT id="hdnLoanInputDetails" style="DISPLAY: none" type="text" size="10" name="hdnLoanInputDetails"
								runat="server"></TD>
					</TR>
					<tr>
						<td><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label></td>
					</tr>
					<TR>
						<TD>
							<!----Add the form contents and table here-->
							<table width="100%">
								<tr>
									<td align="right">
										<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
											width="100%">
											<tr>
												<td style="WIDTH: 89px">LADS Acct No.</td>
												<td colSpan="4"><INPUT class="inputtext" id="txtSeq803From" style="WIDTH: 57px; HEIGHT: 20px" type="text"
														maxLength="7" size="4" name="txtSeq803From" runat="server">&nbsp;<INPUT class="inputtext" id="txtLadsAcctID" onblur="getLADSMappedDPClients(document.all('txtSeq803From').value+document.all('txtLadsAcctID').value);"
														style="WIDTH: 64px; HEIGHT: 20px" type="text" maxLength="7" onchange="addZerosToLeft(this);" size="5" name="txtLadsAcctID" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803From','txtLadsAcctID',null,null,null,null);getLADSMappedDPClientsHelplist();"
														type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtAcctName" style="WIDTH: 226px; HEIGHT: 20px" disabled tabIndex="-1"
														type="text" maxLength="20" size="32" name="txtAcctName" runat="server"></td>
												<td id="HideID">Req. No:<INPUT class="inputtext" id="txtLoanRequestNo" style="WIDTH: 106px; HEIGHT: 20px" tabIndex="-1"
														type="text" maxLength="14" size="12" name="txtLoanRequestNo" runat="server">
													<INPUT class="InputButton" id="cmdGetLoanDetails" style="WIDTH: 24px; HEIGHT: 20px" accessKey="M"
														onclick="return GetLoanDetails();" type="submit" value="Go" name="cmdGetLoanDetails"
														runat="server"><INPUT id="hdnMode" style="DISPLAY: none" type="text" size="10" name="hdnMode" runat="server"></td>
											</tr>
											<TR>
												<TD style="WIDTH: 89px; HEIGHT: 28px">DP|Client ID</TD>
												<TD colSpan="6"><SELECT id="lstClient" style="WIDTH: 384px" tabIndex="2" name="lstClient" runat="server"></SELECT></TD>
												<td rowSpan="5">
													<DIV id="divLoanRequestDetails" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 183px; BORDER-BOTTOM: 1px solid; HEIGHT: 118px"
														align="left"></DIV>
												</td>
											</TR>
											<TR>
												<TD style="WIDTH: 89px">ISIN</TD>
												<TD><INPUT class="InputText" id="txtIsin" style="WIDTH: 111px; HEIGHT: 20px" type="text" maxLength="12"
														size="13" name="txtIsin" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsScripHelpList('txtIsin',null,null,null);"
														name="cmdSearchISIN" type="button" value="...">...</BUTTON></TD>
												<TD>Quantity</TD>
												<TD><INPUT class="InputText" id="txtQuantity" style="WIDTH: 111px; HEIGHT: 20px" type="text"
														maxLength="9" onchange="MarkPle();" size="16" name="txtQuantity" runat="server"></TD>
												<TD>Pledge No</TD>
												<TD><INPUT class="InputText" id="txtPledgeNo" style="WIDTH: 111px; HEIGHT: 20px" type="text"
														maxLength="9" size="16" name="txtQuantity" runat="server"></TD>
												<td><INPUT class="InputButton" id="cmdAddLoanRequestInput" style="HEIGHT: 20px" accessKey="a"
														onclick="AddLoanRequestToList()" type="button" value="Add-->" name="cmdAddLoanRequestInput"></td>
											</TR>
											<TR>
												<TD style="WIDTH: 89px; HEIGHT: 2px">Slip No.</TD>
												<TD style="WIDTH: 146px; HEIGHT: 2px"><INPUT class="InputText" id="txtSlipser" style="WIDTH: 41px; HEIGHT: 20px" maxLength="16"
														size="1" name="txtSlipser" runat="server">&nbsp;<INPUT class="InputText" id="txtSlipno" style="WIDTH: 86px; HEIGHT: 20px" maxLength="8"
														size="12" name="txtSlipno" runat="server"></TD>
												<td>Agreement No.</td>
												<td colSpan="2"><INPUT class="InputText" id="TxtAgNo" style="WIDTH: 168px; HEIGHT: 20px" type="text" maxLength="20"
														size="22" name="TxtAgNo" runat="server"></td>
											</TR>
											<TR>
												<TD style="WIDTH: 89px; HEIGHT: 20px">Request Date</TD>
												<TD style="WIDTH: 140px; HEIGHT: 20px"><INPUT class="inputtext" id="txtReqDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
														maxLength="10" size="7" value="dd/mm/yyyy" name="txtReqDate" runat="server"></TD>
												<TD style="HEIGHT: 20px">Remarks</TD>
												<td style="HEIGHT: 20px" colSpan="2"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 168px; HEIGHT: 20px" type="text"
														maxLength="20" size="22" name="txtRemarks" runat="server"></td>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px"></TD>
												<td style="HEIGHT: 20px" colSpan="2"></td>
											</TR>
										</table>
										<INPUT class="InputButton" id="cmdAccept" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
											onclick="return ValidateLoanRequestInputs();" type="submit" value="Accept" name="cmdAccept"
											runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="Clear_Click();" type="button" value="Clear" name="cmdClear"></td>
								</tr>
								<tr>
									<td><asp:xml id="XmlLoanRequestDetails" runat="server" TransformSource="css/LoanRequestDetails.xslt"></asp:xml></td>
								</tr>
								<tr>
									<td><asp:xml id="XmlLoanRequestSummary" runat="server"></asp:xml></td>
								</tr>
								<tr>
									<td align="right"><INPUT id="hdnDPID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="hdnUserID" runat="server"><INPUT id="hdnClientID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="hdnUserID" runat="server"><INPUT id="hdnUserID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="hdnUserID" runat="server"><INPUT id="hdnEntryBy" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="hdnEntryBy" runat="server"><INPUT id="hdnOpID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="hdnFormFeed" runat="server"><INPUT class="InputButton" id="cmdSave" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSave_onclick();" type="submit" value="Save" name="cmdSave" runat="server">
										<INPUT class="inputbutton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ProcessLoanRequest('REJECT');"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="InputButton" id="CmdCancel" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="return ProcessLoanRequest('CANCEL');" type="submit" value="Cancel" name="CmdCancel" runat="server"><INPUT class="InputButton" id="cmdRelease" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="return ProcessLoanRequest('AUTHO');" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="InputButton" id="cmdBack" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											type="submit" value="Back" name="cmdBack" runat="server"></td>
								</tr>
								<tr>
									<td></td>
								</tr>
							</table>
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

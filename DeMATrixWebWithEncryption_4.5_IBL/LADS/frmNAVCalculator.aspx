<%@ Page language="c#" Codebehind="frmNAVCalculator.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmNAVCalculator" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmNAVCalculator</title>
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
	function on_NewClick()
	{
		document.all("txtLadsAcctID").value=""
		document.all("txtIsin").value=""
		document.all("txtAcctName").value=""
		document.all("txtQuantity").value=""
		document.all("divLoanRequestDetails").innerHTML=""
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
				//document.all("txtCompanyName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
			return;
		}
	function AddLoanRequestToList()
	{
		var sErrors="";
		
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
		
		var sISIN = document.all("txtIsin").value;
		var sQty = document.all("txtQuantity").value;
		PrepareLoanRequestInputList(sISIN,sQty)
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
			var sISIN = sepratedLoanDetails[0];
			var sQty = sepratedLoanDetails[1];
			PrepareLoanRequestInputList(sISIN,sQty);
		}
	}
	function PrepareLoanRequestInputList(sISIN,sQty)
	{
		var divHtml = document.all("divLoanRequestDetails").innerHTML ;
		var strSelectionValue = "";
		var strSelectionDisplay = "";
		strSelectionValue = sISIN + ":" + sQty;
		strSelectionDisplay = sISIN + ":" + sQty;
		divHtml = divHtml+ "<input name='chkLoanRequestInput' type='checkbox'  checked value='" +strSelectionValue+ "'>" +strSelectionDisplay;
		document.all("divLoanRequestDetails").innerHTML =divHtml;
		document.all("txtIsin").value="";
		document.all("txtQuantity").value="";
	}
	
	function addhandlers(f)
	{

	try{document.all("lstSearchInstType").focus();} 
	catch(e){}
	
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
		if (e.name == "txtQuantity")
			{        
					e.onkeypress = new Function ("eventHandler('QUANTITY')") ;	
			}
		else if (e.name == "txtIsin")
			{        
				//e.onkeypress = new Function ("eventHandler('ISIN')");								
			} 
		else if (e.name == "txtLadsAcctID")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;
			} 
		}      
		 return true ;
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
	function body_onload()
	{		
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			var SearchLADSAcctIDFrom = "";
			var BranchCodeLen = BranchCode.length;
			BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
			addhandlers(document.all);
			document.all("txtSeq803From").value="L801"+BranchCode;
			document.all("txtSeq803From").readOnly=true;
			PrepareInputListFromLoanDetails();
	}
	function getLADSClientsName()
	{
		var LADSAcctValue="";
		LADSAcctValue=document.all("txtSeq803From").value + document.all("txtLadsAcctID").value;
		getLADSMappedDPClientsName(LADSAcctValue);
	}

		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<form id="frmNAVCalculator" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<TABLE id="OuterFrame" width="100%" align="center" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">NAV Calculator</asp:label><INPUT id="hdnLoanInputDetails" style="DISPLAY: none" type="text" size="10" name="hdnLoanInputDetails"
								runat="server"></TD>
					</TR>
					<tr>
						<td><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
								ForeColor="#C00000"></asp:label></td>
					</tr>
					<TR>
						<TD>
							<!----Add the form contents and table here-->
							<table width="100%">
								<tr>
									<td>
										<table width="100%">
											<tr>
												<td>LADS Acct ID</td>
												<td colSpan="3"><INPUT class="inputtext" id="txtSeq803From" style="WIDTH: 57px; HEIGHT: 20px" type="text"
														maxLength="6" size="4" name="txtSeq803From" runat="server">&nbsp;<INPUT class="inputtext" id="txtLadsAcctID" onchange="addZerosToLeft(this);" style="WIDTH: 64px; HEIGHT: 20px"
														type="text" onblur="getLADSClientsName();" maxLength="7" size="5" name="txtLadsAcctID" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803From','txtLadsAcctID',null,null,null,null);"
														type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtAcctName" style="WIDTH: 217px; HEIGHT: 20px" disabled type="text"
														maxLength="20" size="30" name="txtAcctName" runat="server"></td>
												<td rowspan="3">
													<DIV id="divLoanRequestDetails" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 183px; BORDER-BOTTOM: 1px solid; HEIGHT: 64px"
														align="left"></DIV>
												</td>
											</tr>
											<tr>
												<td>ISIN</td>
												<td><INPUT class="InputText" id="txtIsin" style="WIDTH: 111px; HEIGHT: 20px" type="text" maxLength="12"
														size="13" name="txtIsin" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick=" ShowLadsScripHelpList('txtIsin',null,null,null);"
														name="cmd" type="button" runat="server" value="...">...</BUTTON></td>
												<td>Quantity</td>
												<td><INPUT class="InputText" id="txtQuantity" style="HEIGHT: 20px" type="text" maxLength="9"
														size="16" name="txtQuantity" runat="server">&nbsp;<INPUT class="InputButton" id="cmdAddLoanRequestInput" style="HEIGHT: 20px" accessKey="a"
														onclick="AddLoanRequestToList()" type="button" value="Add-->" name="cmdAddLoanRequestInput">&nbsp;</td>
											</tr>
											<tr>
												<td></td>
												<td></td>
												<td></td>
												<td align="right"></td>
											</tr>
											<tr>
												<td></td>
												<td></td>
												<td></td>
												<td></td>
												<td align="right"><INPUT class="InputButton" id="cmdAccept" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
														type="submit" value="Accept" name="cmdAccept" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
														onclick="on_NewClick();" type="submit" value="New" name="cmdNew" runat="server"></td>
											</tr>
										</table>
									</td>
								</tr>
								<tr>
									<td></td>
								</tr>
								<tr>
									<td><asp:xml id="XmlNAVDetails" runat="server" TransformSource="css/NAVCalculator.xslt"></asp:xml></td>
								</tr>
								<tr>
									<td></td>
								</tr>
								<tr>
									<td align="right"><INPUT id="hdnOpID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="hdnFormFeed" runat="server"></td>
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

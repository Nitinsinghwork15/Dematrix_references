<%@ Page language="c#" Codebehind="frmVoucherEntry.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmVoucherEntry" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmVoucherEntry</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>
		<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language=Javascript src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function AddClientToList()
		{			
			var SelClientId = document.all("txtSelClientId").value;
			document.all("hdnClientName").value = "";
			if (SelClientId.length != 8)
			{
			alert("Enter Valid Client Id");
			document.all("txtSelClientId").focus();
			return;
			}			
			
			GET_DECRIPTION_FOR_CODE('ISSUESLIP','HOLDER',SelClientId,'hdnClientName,,,');			
			if(document.all("hdnClientName").value == "")
			{
				return false;
			}
			document.all("hdnClientList").value = document.all("hdnClientList").value + SelClientId + ',';
			var divHtml = document.all("divClientList").innerHTML ;
			divHtml = divHtml+ "<input type='checkbox' name='chkSelClientIds' value='" + SelClientId + "'  onclick='RemoveClientFromList("+SelClientId+",this.checked)' checked>" +SelClientId;
			document.all("divClientList").innerHTML =divHtml;
			document.all("txtSelClientId").value="";
			document.all("txtSelClientId").focus();
		}
		function RemoveClientFromList(ClientId,chkFlag)
		{
			var SelectionList = document.all("hdnClientList").value;
				if(chkFlag == true)
					SelectionList = SelectionList + ClientId + ',';
				else
					SelectionList = SelectionList.replace(ClientId + ',','');
				document.all("hdnClientList").value = SelectionList; 
		}
	
		function addhandlers(f)
		{		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];        
				if (e.name == "txtClientId" || e.name == "txtSelClientId" || e.name == "txtGroupId" || e.name == "txtChequeNo" || e.name == "txtMicr" || e.name == "txtVoucherNo")
				{
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				}
				if (e.name == "txtClientName"  || e.name == "txtFavouring" || e.name == "txtGroupDesc" || e.name == "txtBankName")
				{
					var genericMask  = ";~():!@#$%^&*_\\'{}\\\\<>[]?+=|\"";            
					e.onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');") ;										
					
				}	
				else if (e.name == "txtChequeDate" )
				{ 			
					e.onkeydown = new Function("date_onkeydown();");			
				}   
			}      
			return true ;
		}
			function cmdSearchGroups_onclick() 
			{		
				var oArg = null;
				var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
				if (retVal != null)
				{						
					document.getElementById("txtGroupDesc").value   = retVal.GroupName;		
					document.getElementById("txtGroupId").value		= retVal.GroupId ;					
				}	
			}
			function cmdSearchClients_OnClick()
			{ 
				var oArg = new Object();
				oArg.AcctType = "All" ;
				var retVal; 
				retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
				if(retVal != null)
				{
					document.all("txtClientId").value=retVal.ClientId;
					document.all("txtClientName").value=retVal.FirstHolderName;
				}	
			} 
			
	function ClearDetails()
	{
		document.getElementById("lblMessage").innerText="";
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("txtGroupId").value="";
		document.all("txtGroupDesc").value="";
		document.all("txtSelClientId").value="";
		document.all("txtChequeDate").value="dd/mm/yyyy";
		document.all("txtChequeNo").value="";
		document.all("txtFavouring").value="";
		document.all("txtMicr").value="";		
		document.all("txtVoucherNo").value="";	
		document.all("txtBankName").value="";		
		document.all("chkGroupClientId").checked = false;
		document.all("divClientList").innerHTML  ="";
		document.all("DivToggleErros").style.display  ="none";
		document.all("divErrors").style.display		  ="none";		
		document.all("divBankDetails").style.display  ="none";	
		document.all("trVoucherEntry").style.display  ="none";	
		
	}
	
	function ValidateEntry()
	{
		
		if(document.all("txtVoucherNo").value == "" && document.all("txtClientId").value == "" && document.all("txtGroupId").value == "" && document.all("divClientList").innerHTML == "")
		{
			alert("Please enter atleast one search criteria.");
			return false;
		}
			document.all("txtChequeNo").value="";
				document.all("txtChequeDate").value="dd/mm/yyyy";
				document.all("txtFavouring").value="";
				document.all("txtMicr").value="";
				document.all("txtBankName").value="";
				document.all("txtTotalAmt").value="";
				document.all("hdnVoucherNo").value="";
				document.all("optCheque").checked = true;
				
		return true;
	
		/*
		var sRetValue = true 
		var FromDate = document.all("txtActivationDateFrom").value ;
		var ToDate  = document.all("txtActivationDateTo").value ;
		var sError="" ;
	
		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid serach filter Activation From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid serach filter Activation To Date";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"Activation to date must be greater than From Date";
			
			}
		}			
		if(sError.length!=0)
		{
			alert(sError);
			return false;
		}
		else
		{
			return true;
		}	
		*/
	}
	function EnableDisableControls()
	{
		if(document.all("optCheque").checked)
		{
			document.all("txtChequeNo").disabled = false;	
			document.all("txtChequeDate").disabled = false;
			document.all("txtMicr").disabled = false;
			document.all("txtBankName").disabled = false;
			document.all("txtFavouring").disabled = false;
		}
		else
		{
			document.all("txtChequeNo").disabled = true;	
			document.all("txtChequeDate").disabled = true;
			document.all("txtMicr").disabled = true;
			document.all("txtBankName").disabled = true;
			document.all("txtFavouring").disabled = true;
			
			document.all("txtChequeNo").value	= "";	
			document.all("txtChequeDate").value = "dd/mm/yyyy";
			document.all("txtMicr").value		= "";
			document.all("txtBankName").value	= "";
			document.all("txtFavouring").value	= "";
		}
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
			document.all("s1").innerText="Hide Errors";
		}
	}
			
	function ClearErrorBox()
	{	
		document.all("divErrors").style.visibility="hidden";
		document.all("DivToggleErros").style.visibility="hidden";
		//document.all("divErrors").innerText="";
		//document.all("s1").innerText="";
	}
	
	function ShowErros(sErrors)
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
	}
	
	function cmdSave_Onclick()
	{		
		
		if(document.all("optCheque").checked)
		{
			if(document.all("txtChequeNo").value.length != 8)
			{
				//alert("Enter valid Cheque No");
				//return false;
			}
			if(document.all("txtChequeDate").value == "dd/mm/yyyy" && document.all("txtFavouring").value.trim() == "" && document.all("txtMicr").value.trim()   == "" && document.all("txtBankName").value.trim()   == "" )
			{
				alert("Enter Cheque Details");
				return false;
			}
			
			if(document.all("txtChequeDate").value == "dd/mm/yyyy")
			{
				alert("Enter valid Cheque Date");
				return false;
			}
			if(document.all("txtFavouring").value.length == 0)
			{
				alert("Enter the name of drawee in Favouring");
				return false;
			}
			if(document.all("txtMicr").value.length != 9)
			{
				alert("Enter valid MICR Code");
				return false;
			}
			if(document.all("txtBankName").value.length == 0)
			{
				alert("Enter Drawer Bank Name");
				return false;
			}
			document.all("cmdSave").Disabled = true;
		}
		
		var TotalAmount = document.all("txtTotalAmt").value.trim();
	    //||parseFloat(TotalAmount)< 1 || parseInt(TotalAmount) == 0 
		if (TotalAmount.trim() == "" || TotalAmount.trim() == "0" || parseFloat(TotalAmount) == 0)
		{
			alert("Enter Cheque/Cash Amount");
			return false;
		}
		var TotAmt;
		if(TotalAmount.indexOf(".") != -1)
		{			
			TotAmt =  TotalAmount.substring(0,TotalAmount.indexOf("."));		
		}
		else
		{
			TotAmt =  TotalAmount;	
		}				
		if(TotalAmount.indexOf(".") != -1)
		{	
			if(TotAmt.length > 12)
			{
				alert("Amount before decimal point can not be greater than 12 digit, enter valid Cheque/Cash amount");
				return false;
			}
		}
		else
		{
			if(TotalAmount.trim().length > 12)
			{
				alert("Amount before decimal point can not be greater than 12 digit, enter valid Cheque/Cash amount");
				return false;
			}
		}
		if(TotalAmount != "")
		{							
			if(isNaN(TotalAmount.trim()))
			{			
				alert("Please enter valid Cheque/Cash amount");
				return false;	
			}
			if(TotalAmount.trim().match("-") == "-")
			{
				alert("Amount can not be negative, enter valid Cheque/Cash amount");
				return false;
			}
			if(TotalAmount.trim().length > 15 || TotalAmount.trim().length < 1)
			{
				alert("Amount can not be greater than 15 digit, enter valid Cheque/Cash amount");
				return false;
			}
		}	
				
		var SelectedEntries = document.getElementsByName("chkClientIds");
		var i=0;
		var iNoOfRecordSelected=0;
		var TotalAmt = 0;
		
		for(i=0; i < SelectedEntries.length; i++)
		{
			if(SelectedEntries[i].checked)
			{
				iNoOfRecordSelected = iNoOfRecordSelected + 1;
				var Amount = document.all("txtCliId" + SelectedEntries[i].value).value.trim();
			    //parseFloat(Amount)< 1 || parseInt(Amount) == 0 ||
				if(Amount.trim() == "" || Amount.trim() == "0" || parseFloat(Amount) == 0)
				{
					alert("Please enter amount for Client Id : " + SelectedEntries[i].value);
					return false;	
				}
				var DecAmount;	
				var Amt;
				if(Amount.indexOf(".") != -1)
				{			
					Amt =  Amount.substring(0,Amount.indexOf("."));		
				}
				else
				{
					Amt =  Amount;	
				}				
				if(Amount.indexOf(".") != -1)
				{	
					if(Amt.length > 12)
					{
						alert("Amount before decimal point can not be greater than 12 digit, enter valid amount for Client Id : " + SelectedEntries[i].value);
						return false;
					}
				}
				else
				{
					if(Amount.trim().length > 12)
					{
						alert("Amount before decimal point can not be greater than 12 digit, enter valid amount for Client Id : " + SelectedEntries[i].value);
						return false;
					}
				}
				if(Amount != "")
				{							
					if(isNaN(Amount.trim()))
					{			
						alert("Please enter valid amount for Client Id : " + SelectedEntries[i].value);
						return false;	
					}
					if(Amount.trim().match("-") == "-")
					{
						alert("Amount can not be negative, enter valid amount for Client Id : " + SelectedEntries[i].value);
						return false;
					}
					if(Amount.trim().length > 15 || Amount.trim().length < 1)
					{
						alert("Amount can not be greater than 15 digit, enter valid amount for Client Id : " + SelectedEntries[i].value);
						return false;
					}
				}	
				TotalAmt = TotalAmt + (Amount * 1);					
			}
		} 						
							
		if(iNoOfRecordSelected == 0)
		{
			alert("Select atleast one voucher entry to be saved");
			return false;
		}
		else
		{
			var num = new Number(parseFloat(TotalAmt));
			var num1 = new Number(parseFloat(TotalAmount));
			
			var FinalAmt = num.toFixed(2);
			var FinalTotalAmt = num1.toFixed(2);
			
			
			changeSpanText(FinalAmt);		
			if(FinalAmt != FinalTotalAmt)
			{
				alert("Enter Valid Cheque/Cash Amount");
				return false;
			}
		}
				
	}
	function changeSpanText(TotalAmt)    
	{   		
		var prevSpanValue = new String();
		document.getElementById('spanTotalAmt').innerText = "";
		prevSpanValue = document.getElementById('spanTotalAmt').innerText;
		prevSpanValue = prevSpanValue.concat("Total: " + TotalAmt);
		document.getElementById('spanTotalAmt').innerText = prevSpanValue;
	}
	function BodyOnload()
	{
		document.all("optCheque").checked = true;
		if(document.all("txtTotalAmt") != null)
		{
			document.all("txtTotalAmt").value = "";
		}
		document.all("cmdSave").Disabled = false;
	}
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all); BodyOnload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="frmVoucherEntry" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="656" border="1" style="WIDTH: 656px; HEIGHT: 112px">
					<TR>
						<TD style="HEIGHT: 15px" colSpan="2"><asp:label id="lblTitle" runat="server" Height="15px" Width="208px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Receipt Entry</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="85%"></asp:label></TD>
					</TR>
					<TR width="100%">
						<TD width="100%" colSpan="2">
							<TABLE id="MainPanel1" cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TR>
									<TD style="WIDTH: 70px">Group Id</TD>
									<TD align="left"><INPUT class="InputText" id="txtGroupId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="6" size="8" name="txtGroupCd" runat="server" Height="20px" Width="138px">&nbsp;<INPUT class="InputButton" id="cmdSearchGroups" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchGroups_onclick()"
											type="button" value="..."></TD>
									<TD>Name&nbsp;<INPUT class="inputtext" id="txtGroupDesc" style="WIDTH: 216px; HEIGHT: 20px" type="text"
											maxLength="50" size="30" name="txtGroupDesc" runat="server"></TD>
									<td><INPUT class="inputtext" id="txtSelClientId" style="WIDTH: 76px; HEIGHT: 20px" type="text"
											maxLength="8" size="7" name="txtSelClientId" runat="server"> <INPUT class="InputButton" id="cmdAddClientList" style="HEIGHT: 20px" accessKey="a" onclick="AddClientToList()"
											type="button" value="Add" name="cmdAddClientList">
									</td>
									<td align="right" rowSpan="4">
										<DIV id="divClientList" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 95px; BORDER-BOTTOM: 1px solid; HEIGHT: 91px"
											align="left"></DIV>
									</td>
								</TR>
								<TR>
									<TD style="WIDTH: 70px">Client Id</TD>
									<TD><INPUT class="InputText" id="txtClientId" onblur="GET_DECRIPTION_FOR_CODE('ISSUESLIP','HOLDER',this.value,'txtClientName,txtSecondHolderName,txtThirdHolderName,hdnAcctType');"
											style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8" size="8" name="txtGroupCd"
											runat="server" Height="20px" Width="138px">&nbsp;<INPUT class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick()"
											type="button" value="..." name="cmdSearchClient"></TD>
									<TD colSpan="2">Name&nbsp;<INPUT class="inputtext" id="txtClientName" style="WIDTH: 216px; HEIGHT: 20px" type="text"
											maxLength="135" size="31" name="txtClientName" runat="server"> &nbsp;
									</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px">Voucher No</TD>
									<TD colspan="3"><INPUT class="InputText" id="txtVoucherNo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="8" size="8" name="txtVoucherNo" runat="server" Height="20px" Width="138px"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 70px"></TD>
									<TD colSpan="3"><input id="chkGroupClientId" type="checkbox" name="chkGroupClientId" runat="server">
										Show Group having above Client Id</TD>
								</TR>
								<TR>
									<TD align="right" style="WIDTH: 70px"><INPUT id="hdnClientCSV" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientCSV"
											runat="server"></TD>
									<TD align="right" colSpan="3"><INPUT id="hdnClientName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientName"><INPUT id="hdnClientList" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientList"
											runat="server"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
											onclick="return ValidateEntry();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;
										<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="ClearDetails()" type="button" value="Clear" name="cmdClear" runat="server">
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="trVoucherEntry" cellSpacing="0" cellPadding="0" width="100%" border="0" runat="server">
					<TR>
						<TD vAlign="top" colSpan="2"><asp:xml id="xmlVoucherEntry" runat="server" TransformSource="css/ClientOutstandingForVoucherEntry.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
				<div id="divBankDetails" style="DISPLAY: none" runat="server"><br>
					<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 74px"
						cellSpacing="0" cellPadding="0" width="70%" border="0" runat="server">
						<tr>
							<td colSpan="4"><INPUT id="optCheque" onclick="EnableDisableControls();" tabIndex="0" type="radio" CHECKED name="optChequeCash" runat="server">Cheque &nbsp;&nbsp;<INPUT id="optCash" onclick="EnableDisableControls();" type="radio" name="optChequeCash"
									runat="server">Cash <INPUT id="hdnVoucherNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size=1 name="hdnVoucherNo" runat="server">
							</td>
						</tr>
						<tr>
							<TD>Cheque No</TD>
							<TD><INPUT class="InputText" id="txtChequeNo" style="WIDTH: 90px; HEIGHT: 20px" type="text"
									maxLength="6" size="10" name="txtChequeNo" runat="server" Height="20px" Width="138px">&nbsp;</TD>
							<TD>Cheque Date</TD>
							<TD><INPUT class="InputText" id="txtChequeDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
									maxLength="10" size="8" value="dd/mm/yyyy" name="txtChequeDate" runat="server" Height="20px"
									Width="138px">&nbsp;</TD>
						</tr>
						<tr>
							<td>Favouring
							</td>
							<td colSpan="3"><INPUT class="InputText" id="txtFavouring" style="WIDTH: 256px; HEIGHT: 20px" type="text"
									maxLength="50" size="37" name="txtFavouring" runat="server" Height="20px" Width="138px">
							</td>
						</tr>
						<tr>
							<TD>MICR</TD>
							<TD><INPUT class="InputText" id="txtMicr" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="9"
									onblur="GET_DECRIPTION_FOR_CODE('','MICR',this.value,'txtBankName,,,');" size="8" name="txtMicr"
									runat="server" Height="20px" Width="138px">&nbsp;</TD>
							<TD>Bank Name</TD>
							<TD><INPUT class="InputText" id="txtBankName" style="WIDTH: 264px; HEIGHT: 20px" type="text"
									maxLength="50" size="38" name="txtBankName" runat="server" Height="20px" Width="138px">&nbsp;</TD>
						</tr>
						<tr>
							<TD>Cheque/Cash Amount</TD>
							<TD colSpan="3"><INPUT class="InputText" onkeypress="eventHandler('AMOUNT');" id="txtTotalAmt" style="WIDTH: 90px; HEIGHT: 20px"
									type="text" maxLength="15" size="8" name="txtTotalAmt" Height="20px" Width="138px">&nbsp;</TD>
						</tr>
						<tr>
							<td align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
									onclick="return cmdSave_Onclick();" type="submit" value="Save" name="cmdSave" runat="server">
							</td>
						</tr>
					</TABLE>
				</div>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>

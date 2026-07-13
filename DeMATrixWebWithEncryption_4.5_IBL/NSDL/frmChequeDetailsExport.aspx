<%@ Page language="c#" Codebehind="frmChequeDetailsExport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmChequeDetailsExport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmChequeDetailsExport</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		function SelectAll()
		{
			var objRetVal = new Object();
			objRetVal.retVal = "";
			for (var i=0;i<document.all.length;i++)
			{
				var e = document.all(i);
				if (e.name == 'chkSelect')
				{
					e.checked = document.all("chkSelectAll").checked;
					chkrls(e);
				}
			}
		} 
		
		function IsRecordSelected(strMode)
		{			
			var chkSelectFlag = 0;	
			var SelectedCount = 0;
			
					
			for(var i = 0; i < document.getElementsByName("chkSelect").length; i++)
			{
				if(document.getElementsByName("chkSelect").item(i).checked )
				{
					chkSelectFlag = 1;
					break;
				}					
			}			
			if(chkSelectFlag == 0)
			{
				if(strMode == 'E')
				{
					alert("Please select voucher record(s) to Export");
				}
				else if(strMode == 'A')
				{
					alert("Please select voucher record(s) to Authorise");
				}
				else if(strMode == 'AE')
				{
					alert("Please select voucher record(s) to Authorise & Export");
				}
				else if(strMode == 'R')
				{
					alert("Please select voucher record(s) for Reversal Entry");
				}
				else
				{
					alert("Please select voucher record(s) to Cancel");
				}
				return false;	
			}					
			if(chkSelectFlag == 1)
			{
				if(strMode == 'R')
				{
					for(var i = 0; i < document.getElementsByName("chkSelect").length; i++)
					{
						if(document.getElementsByName("chkSelect").item(i).checked )
						{
							SelectedCount = SelectedCount + 1;
						}					
					}
					if(SelectedCount > 1)
					{
						alert("Connot reverse mutiple vouchers. Please select only one voucher record for Reversal.");
						return false
					}
				}
				
				if(strMode == 'E')
				{
					if( document.all("hdnVoucherStatus").value == "1001")
					{
						alert("Authorisation required to export voucher");
						return false;
					}
				}
			}
			if(strMode == 'C')
			{
				var bConfirm = confirm("Do you want to cancel this voucher?");
				if(!bConfirm)
					return false;
			}
			return true;
		}
		function IsBatchSelected()
		{
			var chkBatchFlag = 0;
			
			for(var i = 0; i < document.getElementsByName("optBatchNo").length; i++)
			{
				if(document.getElementsByName("optBatchNo").item(i).checked )
				{
					chkBatchFlag = 1;
					break;
				}					
			}			
			if(chkBatchFlag == 0)
			{
				alert("Please Select Batch to ReExport");
				return false;	
			}			
			return true;
		}			
		function cmdSearch_Click()
		{
			var sError ="";

            //if ((document.all("txtBatchDateFrom").value == "dd/mm/yyyy") && (document.all("txtBatchDateTo").value == "dd/mm/yyyy")) {
            //    sError = "<LI>Enter Batch date range.\n";
            //}

			if((document.all("rdoNewBatch").checked) || (document.all("rdoEXport").checked) || (document.all("rdoViewAll").checked) || (document.all("rdoCanceled").checked))
			{				
				if((document.all("txtVoucherDateFrom").value =="dd/mm/yyyy") && (document.all("txtVoucherDateTo").value =="dd/mm/yyyy")					
					&& (document.all("txtVoucherNoFrom").value =="") && (document.all("txtVocherNoTo").value =="")
					&& (document.all("txtAccountNo").value =="" || parseInt(document.all("txtAccountNo").value)==0 ) 
					&& (document.all("txtClientId").value =="" ))
				{
					if(document.all("rdoViewAll").checked)
					{
						if((document.all("txtBatchDateFrom").value =="dd/mm/yyyy") && (document.all("txtBatchDateTo").value =="dd/mm/yyyy")
						&& (document.all("txtBatchNoFrom").value =="") && (document.all("txtBatchNoTo").value ==""))
						{
							sError = sError +"<LI>Enter either Voucher number range/ Voucher date range/\nClient Id/ Batch number/ Batch date range.\n";
						}
					}
					else
					{
						sError = sError +"<LI>Enter either Voucher number range/ Voucher date range/\nClient Id.\n";
					}
				}
				
				if(document.all("txtVoucherNoFrom").value.trim() !="")
				{	
					if(document.all("txtVocherNoTo").value.trim()== "")
					{
						sError = sError + "<LI>Enter valid Voucher no range.\n";
					}
				}
				if(document.all("txtVocherNoTo").value.trim()!= "" )				
				{
					if(document.all("txtVoucherNoFrom").value.trim() == "")
					{
						sError = sError + "<LI>Enter valid Batch no range.\n";
					}
				}		
				var FromVoucherNo	= parseFloat(document.all("txtVoucherNoFrom").value);
				var ToVoucherNo		= parseFloat(document.all("txtVocherNoTo").value);
										
				if(FromVoucherNo !=0 )
				{
					if( ToVoucherNo!=0)
					{
						if(FromVoucherNo > ToVoucherNo )
						{	
							sError = sError + "<LI>From Voucher no is greater than To Voucher no.\n";
						}
					}					
				}
				if(FromVoucherNo == 0 || ToVoucherNo == 0)
				{
					sError = sError + "<LI>Enter valid Voucher no range\n";
				}
					
				if((document.all("txtVoucherDateFrom").value !="dd/mm/yyyy") && (document.all("txtVoucherDateTo").value !="dd/mm/yyyy"))
				{
					var retValCompare = compareDates(document.all("txtVoucherDateFrom").value,document.all("txtVoucherDateTo").value);
					if(!retValCompare)
					{
						sError = sError + "<LI>From Voucher date is greater than To Voucher date.\n";
                    }
                    var DateDiff;
                    DateDiff = getDateDiff(document.all("txtVoucherDateFrom").value, document.all("txtVoucherDateTo").value);
                    if (DateDiff > 7) {
                        sError = sError + "<LI>Voucher Date difference can not be greater than 7 days.\n";

                    }
                }
				if ((document.all("txtVoucherDateFrom").value =="dd/mm/yyyy") && (document.all("txtVoucherDateTo").value !="dd/mm/yyyy"))
				{
					sError = sError +"<LI>Enter valid Voucher date range.\n";
				}
				
				if ((document.all("txtVoucherDateFrom").value !="dd/mm/yyyy") && (document.all("txtVoucherDateTo").value =="dd/mm/yyyy"))
				{
					sError = sError +"<LI>Enter valid Voucher date range.\n";
				}
				
				if(document.all("txtBatchNoFrom").value.trim() !="" )				
				{
					if( document.all("txtBatchNoTo").value.trim() == "")
					{
						sError = sError + "<LI>Enter valid Batch no range.\n";
					}
				}
				if(document.all("txtBatchNoTo").value.trim()  != "" )				
				{
					if( document.all("txtBatchNoFrom").value.trim() == "")
					{
						sError = sError + "<LI>Enter valid Batch no range.\n";
					}
				}
				
				if(document.all("rdoViewAll").checked)
				{
					if(!ValidateBatchDetails())
						return false;
				}			
			}
			else
			{			
				if(!ValidateBatchDetails())
					return false;
			}
			
			if(document.all("txtBranch").value != "")
			{
				if(document.all("txtBranch").value.length < 6 )
				{
					sError = sError +"<LI>Enter Valid Branch Code.\n";
				}
			}
			if(document.all("txtClientId").value != "")
			{
				if(document.all("txtClientId").value.length < 8 || parseInt(document.all("txtClientId").value) == 0)
				{
					sError = sError +"<LI>Enter valid Client Id.\n";
				}
            }

            if ((document.all("txtBatchDateFrom").value != "dd/mm/yyyy") && (document.all("txtBatchDateTo").value != "dd/mm/yyyy")) {
                var DateDiff;
                DateDiff = getDateDiff(document.all("txtBatchDateFrom").value, document.all("txtBatchDateTo").value);
                if (DateDiff > 7) {
                    sError = sError + "<LI>Batch Date difference can not be greater than 7 days.\n";

                }
            }
			
			if(sError != "")
			{
				ShowErros(sError);
				return false;
			}
			
			return true;
		}
		
		function ValidateBatchDetails()
		{
			var FromBatchNo		= parseFloat(document.all("txtBatchNoFrom").value);
			var ToBatchNo		= parseFloat(document.all("txtBatchNoTo").value);
			var sError="";	
			if(FromBatchNo != 0)
			{						
				if(ToBatchNo != 0)
				{							
					if(FromBatchNo > ToBatchNo)
					{						
						sError = sError + "<LI>From Batch no is greater than To Batch no.\n";
					}
				}				
			}
			
			if(FromBatchNo == 0 || ToBatchNo == 0)
			{
				sError = sError + "<LI>Enter valid Batch no range\n";
			}
			
			if((document.all("txtBatchDateFrom").value !="dd/mm/yyyy") && (document.all("txtBatchDateTo").value !="dd/mm/yyyy"))
			{
				var retValCompare = compareDates(document.all("txtBatchDateFrom").value,document.all("txtBatchDateTo").value);
				if(!retValCompare)
				{
					sError = sError + "<LI>From Batch Date is greater than To Batch Date.\n";
				}
			}
		
			if ((document.all("txtBatchDateFrom").value =="dd/mm/yyyy") && (document.all("txtBatchDateTo").value !="dd/mm/yyyy"))
			{
				sError = sError +"<LI>Enter valid Batch Date range.\n";
			}
			
			if ((document.all("txtBatchDateFrom").value !="dd/mm/yyyy") && (document.all("txtBatchDateTo").value =="dd/mm/yyyy"))
			{
				sError = sError +"<LI>Enter valid Batch Date range.\n";
			}
			
			if(sError != "")
			{
				ShowErros(sError);
				return false;
			}		
			return true;
		}
		
		function cmdClearOnclick()
		{
			document.all("txtBatchNoTo").value = "";
			document.all("txtBatchNoFrom").value = "";
			document.all("txtVoucherNoFrom").value = "";
			document.all("txtVocherNoTo").value = "";
			
			document.all("txtBatchDateFrom").value = "dd/mm/yyyy";
			document.all("txtBatchDateTo").value = "dd/mm/yyyy";
			
			document.all("txtVoucherDateFrom").value = "dd/mm/yyyy";
			document.all("txtVoucherDateTo").value = "dd/mm/yyyy";
			
			document.all("txtAccountNo").value	= "";
			document.all("txtBranch").value		= "";
			document.all("txtChequeNo").value	= "";
			document.all("txtClientId").value	= "";
			document.all("txtMICR").value		= "";
			document.all("txtRecieprAmount").value	= "";
			document.all("txtEntryBy").value	= "";
			document.all("rdoCheque").checked		= true;
			document.all("trCommand").style.display  = "none";
			document.all("trGridView").style.display  = "none";
			document.all("divErrors").style.visibility="hidden";
			document.all("DivToggleErros").style.visibility="hidden";
		}
			
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBatchNoFrom" ||e.name == "txtChequeNo" || e.name == "txtMICR" || e.name == "txtBranch" ||e.name == "txtClientId" || e.name == "txtBatchNoTo" || e.name == "txtVoucherNoFrom" || e.name == "txtVocherNoTo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				if (e.name == "txtAccountNo" || e.name == "txtEntryBy" || e.name == "txtReversalRemarks")
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				if (e.name == "txtRecieprAmount" )
				{        
					e.onkeypress = new Function ("eventHandler('AMOUNT')") ;	
				}
				else  if (e.name == "txtBatchDateFrom" || e.name == "txtBatchDateTo" || e.name == "txtVoucherDateFrom" || e.name == "txtVoucherDateTo")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
			}
		}
		function DisableButtons()
		{
			if(document.all("rdoViewAll").checked)
			{				
				document.all("cmdAuthorise").disabled		= true;
				document.all("CmdReExport").disabled		= true;
				document.all("CmdExport").disabled			= true;
				document.all("cmdCancel").disabled			= true;				
				document.all("cmdExportVoucher").disabled	= true;			
						
			}
			else if(document.all("rdoCanceled").checked || document.all("rdoExportedBatch").checked || document.all("rdoNewBatch").checked)
			{				
				document.all("cmdAuthorise").disabled		= false;
				document.all("CmdReExport").disabled		= false;
				document.all("CmdExport").disabled			= false;
				document.all("cmdCancel").disabled			= false;				
				document.all("cmdExportVoucher").disabled	= false;								
			}
		}
		
		function EnableDisableControls()
		{		
			document.all("txtBatchNoFrom").value	= "";
			document.all("txtBatchNoTo").value		= "";
			document.all("txtVoucherNoFrom").value	= "";
			document.all("txtVocherNoTo").value		= "";
			document.all("txtBatchDateFrom").value  = "dd/mm/yyyy";
			document.all("txtBatchDateTo").value	= "dd/mm/yyyy";
			document.all("txtVoucherDateFrom").value= "dd/mm/yyyy";
			document.all("txtVoucherDateTo").value  = "dd/mm/yyyy";
			document.all("txtBranch").value			= "";
			document.all("txtChequeNo").value		= "";
			document.all("txtClientId").value		= "";
			document.all("txtMICR").value			= "";
			document.all("txtEntryBy").value			= "";
			document.all("trCommand").style.display  = "none";
			document.all("trGridView").style.display  = "none";	
			
			LockControls();
			
			EnableDisableRecieptDtlsControls();
		}
		function LockControls()
        {		
            var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("rdoNewBatch").checked || document.all("rdoCanceled").checked || document.all("rdoEXport").checked)
            {	
				document.all("txtBatchNoFrom").disabled		= true;
				document.all("txtBatchNoTo").disabled		= true;				
				document.all("txtBatchDateFrom").disabled	= true;
				document.all("txtBatchDateTo").disabled		= true;
				document.all("txtVoucherDateFrom").disabled	= false;
				document.all("txtVoucherDateTo").disabled	= false;
				document.all("txtVoucherNoFrom").disabled	= false;
                document.all("txtVocherNoTo").disabled = false;
                document.all("txtBatchDateFrom").value = "dd/mm/yyyy";
                document.all("txtBatchDateTo").value = "dd/mm/yyyy";
                document.all("txtVoucherDateFrom").value = BusinessDate;
                document.all("txtVoucherDateTo").value = BusinessDate;
				DisableButtons();
			}			
			else if(document.all("rdoExportedBatch").checked)
			{		
				document.all("txtBatchNoFrom").disabled		= false;
				document.all("txtBatchNoTo").disabled		= false;				
				document.all("txtBatchDateFrom").disabled	= false;
				document.all("txtBatchDateTo").disabled		= false;
				document.all("txtVoucherDateFrom").disabled	= true;
				document.all("txtVoucherDateTo").disabled	= true;
				document.all("txtVoucherNoFrom").disabled	= true;
                document.all("txtVocherNoTo").disabled = true;
                document.all("txtBatchDateFrom").value = BusinessDate;
                document.all("txtBatchDateTo").value = BusinessDate;
                document.all("txtVoucherDateFrom").value = "dd/mm/yyyy";
                document.all("txtVoucherDateTo").value = "dd/mm/yyyy";
				DisableButtons();
			}			
			else if(document.all("rdoViewAll").checked)
			{				
				document.all("txtVoucherDateFrom").disabled	= false;
				document.all("txtVoucherDateTo").disabled	= false;
				document.all("txtVoucherNoFrom").disabled	= false;
				document.all("txtVocherNoTo").disabled		= false;
				document.all("txtBatchNoFrom").disabled		= false;
				document.all("txtBatchNoTo").disabled		= false;				
				document.all("txtBatchDateFrom").disabled	= false;
				document.all("txtBatchDateTo").disabled		= false;
				
				document.all("cmdAuthorise").disabled		= true;
				document.all("CmdReExport").disabled		= true;
				document.all("CmdExport").disabled			= true;
				document.all("cmdCancel").disabled			= true;				
                document.all("cmdExportVoucher").disabled = true;	
                document.all("txtBatchDateFrom").value = BusinessDate;
                document.all("txtBatchDateTo").value = BusinessDate;
                document.all("txtVoucherDateFrom").value = BusinessDate;
                document.all("txtVoucherDateTo").value = BusinessDate;
				DisableButtons();
			}				
			if(document.all("rdoNewBatch").checked || document.all("rdoEXport").checked )
			{
				if(document.all("chkSelectAll") != null)
				document.all("chkSelectAll").style.display  = "inline";
			}
			else
			{
				if(document.all("chkSelectAll") != null)
				document.all("chkSelectAll").style.display  = "none";
				
			}
			document.all("txtAccountNo").readOnly	 = true;	
					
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
		function ShowErros(sErrors)
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";
		}
		function EnableDisableRecieptDtlsControls()
		{			
			if(document.all("rdoCash").checked)
			{
				document.all("txtChequeNo").disabled = true;
				document.all("txtMICR").disabled = true;
				document.all("txtChequeNo").value = "";
				document.all("txtMICR").value = "";
			}
			else 
			{				
				document.all("txtChequeNo").disabled = false;
				document.all("txtMICR").disabled = false;
				document.all("txtChequeNo").readonly = false;
				document.all("txtMICR").readonly = false;
			}
		}
		
		function GetBankLedgerAcctNo()
		{
			var sBankLedgerAcctNo = getKeyValueSetting('BANKLEDGERAC','NSDL') ;
				//alert(sBankLedgerAcctNo);
				if(sBankLedgerAcctNo !="")
				{
					document.all("txtAccountNo").value = sBankLedgerAcctNo;
				}
			
		}
		
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea(); addhandlers(document.all);GetBankLedgerAcctNo();LockControls();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 5px">
			<form id="frmChequeDetailsExport" method="post" runat="server">
				<table id="tblmain" style="WIDTH: 100%">
					<tr>
						<td>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="1" width="98%" align="left" border="0">
								<TR>
									<TD colSpan="5"><asp:label id="lbltitle" runat="server" Width="176px" CssClass="pagetitle">Cheque Details Export</asp:label><asp:label id="lblMsg" tabIndex="100" runat="server" Width="568px" ForeColor="Red"></asp:label></TD>
								</TR>
								<TR>
									<TD width="15%">Action</TD>
									<TD width="30%" colSpan="3"><INPUT id="rdoNewBatch" onclick="EnableDisableControls()" tabIndex="1" type="radio" CHECKED
											value="rdoNewBatch" name="optBatchType" runat="server"> Authorise/Cancel 
										Voucher&nbsp;<INPUT id="rdoEXport" onclick="EnableDisableControls()" tabIndex="1" type="radio" value="rdoEXport"
											name="optBatchType" runat="server"> Export Voucher&nbsp; <INPUT id="rdoExportedBatch" onclick="EnableDisableControls()" tabIndex="1" type="radio"
											value="rdoExportedBatch" name="optBatchType" runat="server"> View&nbsp;Exported 
										Voucher&nbsp; <INPUT id="rdoCanceled" onclick="EnableDisableControls()" tabIndex="1" type="radio" value="rdoCanceled"
											name="optBatchType" runat="server">View Cancelled Voucher <INPUT id="rdoViewAll" onclick="EnableDisableControls()" tabIndex="1" type="radio" value="rdoViewAll"
											name="optBatchType" runat="server">View All
									</TD>
								</TR>
								<TR>
									<TD width="15%">Reciept Type</TD>
									<TD width="30%" colSpan="3"><INPUT id="rdoCheque" onclick="EnableDisableControls();" tabIndex="1" type="radio" CHECKED
											value="rdoCheque" name="optRecieptType" runat="server">&nbsp;Cheque&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="rdoCash" onclick="EnableDisableControls();" tabIndex="1" type="radio" value="rdoCash"
											name="optRecieptType" runat="server">&nbsp;Cash&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="rdoBoth" onclick="EnableDisableControls();" tabIndex="1" type="radio" value="rdoBoth"
											name="optRecieptType" runat="server">&nbsp;Both</TD>
								</TR>
								<TR>
									<TD width="15%">Voucher No From</TD>
									<TD width="30%"><INPUT class="inputText" id="txtVoucherNoFrom" style="WIDTH: 92px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="20" onchange="CopyTo(this.value,'txtVocherNoTo')" size="9" name="txtVoucherNoFrom"
											runat="server">&nbsp;&nbsp; To &nbsp;<INPUT class="inputText" id="txtVocherNoTo" style="WIDTH: 92px; HEIGHT: 17px" tabIndex="1" type="text" maxLength="20" size="10"
											name="txtVocherNoTo" runat="server"></TD>
									<TD>Voucher Date&nbsp;From</TD>
									<TD><INPUT class="InputText" id="txtVoucherDateFrom" style="WIDTH: 77px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtVoucherDateFrom" runat="server">&nbsp;&nbsp; 
										&nbsp;To&nbsp;&nbsp;<INPUT class="InputText" id="txtVoucherDateTo" style="WIDTH: 80px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtVoucherDateTo" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
									</TD>
								</TR>
								<TR>
									<TD>Cheque Number</TD>
									<TD><INPUT class="inputText" id="txtChequeNo" tabIndex="1" type="text" maxLength="16" size="13"
											name="txtChequeNo" runat="server"></TD>
									<TD>MICR</TD>
									<TD><INPUT class="inputText" id="txtMICR" style="WIDTH: 77px; HEIGHT: 17px" tabIndex="1" type="text"
											maxLength="9" size="13" name="txtMICR" runat="server"></TD>
								</TR>
								<TR>
									<TD>Branch Code</TD>
									<TD><INPUT class="inputText" id="txtBranch" tabIndex="1" type="text" maxLength="6" size="13"
											name="txtBranch" runat="server"></TD>
									<TD>Client Id</TD>
									<TD><INPUT class="inputText" id="txtClientId" style="WIDTH: 77px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="8" size="13" name="txtClientId" runat="server"></TD>
								</TR>
								<TR>
									<TD>Receipt Amount</TD>
									<TD><INPUT class="inputText" id="txtRecieprAmount" tabIndex="1" type="text" maxLength="17"
											size="13" name="txtRecieprAmount" runat="server"></TD>
									<TD>Entry By</TD>
									<TD><INPUT class="inputText" id="txtEntryBy" style="WIDTH: 77px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="8" size="13" name="txtEntryBy" runat="server"></TD>
								</TR>
								<TR>
									<TD>Batch No From</TD>
									<TD><INPUT class="inputText" id="txtBatchNoFrom" style="WIDTH: 92px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="8" onchange="CopyTo(this.value,'txtBatchNoTo')" size="9" name="txtBatchNoFrom"
											runat="server">&nbsp;&nbsp; To&nbsp; <INPUT class="inputText" id="txtBatchNoTo" style="WIDTH: 92px; HEIGHT: 17px" tabIndex="1" type="text" maxLength="8" size="10"
											name="txtBatchNoTo" runat="server"></TD>
									<TD>Batch Date From</TD>
									<TD><INPUT class="InputText" id="txtBatchDateFrom" style="WIDTH: 77px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtBatchDateFrom" runat="server">&nbsp;&nbsp;&nbsp; 
										To&nbsp; <INPUT class="InputText" id="txtBatchDateTo" style="WIDTH: 80px; HEIGHT: 17px" tabIndex="1"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtBatchDateTo" runat="server"></TD>
								</TR>
								<TR>
									<TD>Account No.</TD>
									<TD><INPUT class="inputText" id="txtAccountNo" tabIndex="1" type="text" maxLength="14" size="13"
											name="txtAccountNo" runat="server"></TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 21px"></TD>
									<TD style="HEIGHT: 21px"><INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnLastModifiedOn" runat="server"><INPUT id="hdnVoucherNo" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastModifiedOn"
											runat="server"><INPUT id="hdnVoucherStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnVoucherStatus"
											runat="server"></TD>
									<TD style="HEIGHT: 21px" align="right" colSpan="2"><INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
											onclick="return cmdSearch_Click();" tabIndex="1" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="cmdClearOnclick()" tabIndex="1" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:label id="lblNoRecords" runat="server" Width="208px" ForeColor="Red" Height="18px" Font-Size="X-Small"></asp:label></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
				</table>
				<table width="100%">
					<TR id="trGridView" runat="server">
						<TD vAlign="top" align="left" colSpan="5"><asp:xml id="xmlVoucherExport" runat="server" TransformSource="css/ViewNewChequeDetails.xslt"></asp:xml></TD>
					</TR>
					<TR id="trCommand" runat="server">
						<TD vAlign="top" align="right" colSpan="5"><INPUT class="inputButton" id="cmdAuthorise" style="WIDTH: 72px; HEIGHT: 20px" onclick="return IsRecordSelected('A');"
								tabIndex="1" type="submit" value="Authorise" name="cmdAuthorise" runat="server">&nbsp;<INPUT class="inputButton" id="cmdExportVoucher" style="WIDTH: 64px; HEIGHT: 20px" onclick="return IsRecordSelected('E');"
								tabIndex="1" type="submit" value="Export" name="cmdExportVoucher" runat="server">&nbsp;<INPUT class="inputButton" id="CmdExport" style="WIDTH: 120px; HEIGHT: 20px" onclick="return IsRecordSelected('AE');"
								tabIndex="1" type="submit" value="Authorise &amp; Export" name="CmdExport" runat="server">&nbsp;<INPUT class="inputButton" id="CmdReExport" style="WIDTH: 72px; HEIGHT: 20px" onclick="return IsBatchSelected();"
								tabIndex="1" type="submit" value="Re-Export" name="CmdReExport" runat="server">
							<DIV id="lblReversalRemarks" runat="server" style="DISPLAY: inline; WIDTH: 110px; HEIGHT: 16px"
								ms_positioning="FlowLayout">Reversal Remaks</DIV>
							&nbsp; <INPUT class="inputText" id="txtReversalRemarks" style="WIDTH: 160px; HEIGHT: 17px" tabIndex="1"
								type="text" maxLength="255" size="21" name="txtReversalRemarks" runat="server">&nbsp;<INPUT class="inputButton" id="cmdReversalEntry" style="WIDTH: 90px; HEIGHT: 20px" onclick="return IsRecordSelected('R');"
								tabIndex="1" type="submit" value="Reversal Entry" name="cmdReversalEntry" runat="server">
							<INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="return IsRecordSelected('C');"
								tabIndex="1" type="submit" value="Cancel" name="cmdCancel" runat="server"></TD>
					</TR>
				</table>
			</form>
			<INPUT id="hdnUserId" name="hdnUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" runat="server">
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</BODY>
</HTML>

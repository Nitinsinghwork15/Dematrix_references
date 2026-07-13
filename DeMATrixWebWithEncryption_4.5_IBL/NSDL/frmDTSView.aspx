<%@ Page language="c#" Codebehind="frmDTSView.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSView" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmDTSView</title>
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
		var count=0;
	
	

		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
            if (e.name == "txtFEntryOn" ||e.name == "txtTEntryOnDate" ||e.name == "txtFDispatchDate"
            ||e.name == "txtTDispatchDate" ||e.name == "txtFReceivedAtHoDate" ||e.name == "txtTReceivedAtHoDate") 
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
		else if (e.name == "txtClientId" || e.name == "txtRegistrarCode" || e.name == "txtBranch" || 
		e.name == "txtFDispatchBatchNo" || e.name == "txtTDispatchBatchNo"
		||e.name == "txtFInwardId" || e.name == "txtTInwardId")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			} 
		else 
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}   	   
		}  
		 return true ;
	}
	
	function EnableDisableControls()
	{
	 switch(document.all("cmbRcvFrom").value)
		 { 
			
			case "0":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";
				break;
			case "1":
				document.all("trClientId").style.display = "inline";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";
				break;
			case "2":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "inline";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";
				break;
			case "4":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "none";		
				break;
			case "8":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "none";	 
				document.all("trRegistar").style.display = "inline";	
				break;												
			case "16":
				document.all("trClientId").style.display = "none";
				document.all("trDpId").style.display = "none";	 
				document.all("trReceivedFromDesc").style.display = "inline";	 
				document.all("trRegistar").style.display = "none";
				break;																
		 }
		
	}
	
	function EnableDisableDocType()
	{
		if(document.all("lstDocumentType").value=="8")
		{
			document.all("tdDocTypeDescLbl").style.display = "inline";
			document.all("tdDocTypeDesc").style.display = "inline";
		}
		else
		{
			document.all("tdDocTypeDescLbl").style.display = "none";
			document.all("tdDocTypeDesc").style.display = "none";
		}
	}
	
	function cmdSearchClient_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
			{
				return;
			}	
			
			document.all("txtClientId").value=retVal.ClientId;
			//document.all("txtClientName").value=retVal.FirstHolderName;
	}
	
	function cmdSearchDPId_Onclick()
		{
		var retVal; 
		retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 
			if(retVal != null)
			{
 				document.all("txtDPId").value=retVal.DPId ;
				//document.all("txtDPName").value=retVal.DPName;
			}
		}
		
		function cmdSearchRegistrar_Onclick()
		{
			
			var retVal; 
			var IsinRegistrarList;
			var oArg = new Object();
			oArg.IsinRegistrarList = "";
			retVal = window.showModalDialog("FrameIsinRegistrarListSingleSel.htm",oArg); 
			if(retVal != null)
			{
				//document.all("txtRegistrarName").value =  retVal.RegistrarName
				document.all("txtRegistrarCode").value = retVal.RegistrarCode;			
				
			}
			return ;
		}	
		
		function cmdSearchBranchCode_Onclick()
			{
				var retVal; 
				retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
				if (retVal 	!= null) 
				{ 
					document.all("txtBranch").value=retVal.BranchCode; 
					//document.all("txtName").value=retVal.BranchName; 
				} 
				return;
			}
				
		function cmdClear_onClick()
		{
			document.all("txtClientId").value="";
			document.all("txtDPId").value="";
			document.all("txtRegistrarCode").value="";
			document.all("txtRcvFromDesc").value="";
			document.all("txtEntryBy").value="";
			document.all("txtBranch").value="";
			document.all("txtFDispatchBatchNo").value="";
			document.all("txtTDispatchBatchNo").value="";
			document.all("txtFInwardId").value="";
			document.all("txtTInwardId").value="";
			document.all("txtReceivedAtHOUser").value="";
			document.all("txtRemark").value="";
			document.all("txtDocTypeDesc").value="";
			document.all("txtDispatchBy").value="";
			
			document.all("txtFEntryOn").value="dd/mm/yyyy";
			document.all("txtTEntryOnDate").value="dd/mm/yyyy";
			document.all("txtFReceivedAtHoDate").value="dd/mm/yyyy";
			document.all("txtTReceivedAtHoDate").value="dd/mm/yyyy";
			document.all("txtFDispatchDate").value="dd/mm/yyyy";
			document.all("txtTDispatchDate").value="dd/mm/yyyy";
			
			document.all("lstDocumentType").selectedIndex=0;
			document.all("cmbRcvFrom").selectedIndex=0;
			document.all("lstOperationalStatus").selectedIndex=0;
			document.all("lstDocumentStatus").selectedIndex=0;
			EnableDisableDocType();
			EnableDisableControls();
		}
		
		function cmdSearch_onClick()
		{
			var sError="";
			var retVal = true;	
			var retValDis = true;
			var retValRec = true;
				if(document.all("txtFInwardId").value != "" && document.all("txtTInwardId").value =="")	
				{
					sError += "Enter valid Inward Id range."+"\n";
				}
				
				if(document.all("txtFInwardId").value == "" && document.all("txtTInwardId").value !="")	
				{
					sError += "Enter valid Inward Id range."+"\n";
				}
				
				if(document.all("txtFInwardId").value != "" && document.all("txtTInwardId").value !="")	
				{
				
					if(parseInt(document.all("txtFInwardId").value) > parseInt(document.all("txtTInwardId").value))
					{
						sError +="From Inward Id can not be greater than To Inward Id."+"\n";
					}
				}
				
				////
				if(document.all("txtFDispatchBatchNo").value != "" && document.all("txtTDispatchBatchNo").value =="")	
				{
					sError += "Enter valid Batch No. range."+"\n";
				}
				
				if(document.all("txtFDispatchBatchNo").value == "" && document.all("txtTDispatchBatchNo").value !="")	
				{
					sError += "Enter valid Batch No. range."+"\n";
				}
				
				if(document.all("txtFDispatchBatchNo").value != "" && document.all("txtTDispatchBatchNo").value !="")	
				{
				
					if(parseInt(document.all("txtFDispatchBatchNo").value) > parseInt(document.all("txtTDispatchBatchNo").value))
					{
						sError +="From Batch No. can not be greater than To Batch No."+"\n";
					}
				}
				////
				EntryfromDate=document.all("txtFEntryOn").value;
				EntryToDate=document.all("txtTEntryOnDate").value;
				
				
				if(EntryfromDate != "dd/mm/yyyy" && EntryToDate == "dd/mm/yyyy")
				{
					sError += "Enter valid Entry On date range."+"\n";
				}
				
				if(EntryfromDate == "dd/mm/yyyy" && EntryToDate != "dd/mm/yyyy")
				{
					sError += "Enter valid Entry On date range."+"\n";
				}
				
				if(EntryfromDate != "dd/mm/yyyy" && EntryToDate != "dd/mm/yyyy")
				{	
					retVal = isDate(EntryfromDate,"dd/MM/yyyy") 
					&& isDate(EntryToDate,"dd/MM/yyyy");
					
					if(!retVal) 
					{
						sError += "Enter valid Entry On date range";
					}
					if(retVal)
					{
						if(!compareDates(EntryfromDate,EntryToDate))
						{
							sError += "From Entry On date can not be greater than To Entry On date."+"\n";
						}
					}
				}
				
				////
				
				DispatchfromDate=document.all("txtFDispatchDate").value;
				DispatchDate=document.all("txtTDispatchDate").value;
				
				if(DispatchfromDate != "dd/mm/yyyy" && DispatchDate == "dd/mm/yyyy")
				{
					sError += "Enter valid Dispatch date range."+"\n";
				}
				
				if(DispatchfromDate == "dd/mm/yyyy" && DispatchDate != "dd/mm/yyyy")
				{
					sError += "Enter valid Dispatch date range."+"\n";
				}
				
				if(DispatchfromDate != "dd/mm/yyyy" && DispatchDate != "dd/mm/yyyy")
				{	
					retValDis = isDate(DispatchfromDate,"dd/MM/yyyy") 
					&& isDate(DispatchDate,"dd/MM/yyyy");
					
					if(!retValDis) 
					{
						sError += "Enter valid dispatch date range";
					}
					if(retValDis)
					{
						if(!compareDates(DispatchfromDate,DispatchDate))
						{
							sError += "From Dispatch date can not be greater than To Dispatch date."+"\n";
						}
					}
				}
				
				///
				
				RecfromDate=document.all("txtFReceivedAtHoDate").value;
				RecToDate=document.all("txtTReceivedAtHoDate").value;
				
				if(RecfromDate != "dd/mm/yyyy" && RecToDate == "dd/mm/yyyy")
				{
					sError += "Enter valid Received At Ho date range."+"\n";
				}
				
				if(RecfromDate == "dd/mm/yyyy" && RecToDate != "dd/mm/yyyy")
				{
					sError += "Enter valid Received At Ho date range."+"\n";
				}
				
				if(RecfromDate != "dd/mm/yyyy" && RecToDate != "dd/mm/yyyy")
				{	
					retValRec = isDate(RecfromDate,"dd/MM/yyyy") 
					&& isDate(RecToDate,"dd/MM/yyyy");
					if(!retValRec) 
					{
						sError += "Enter valid Received At Ho date range";
					}
					if(retValRec)
					{
						if(!compareDates(RecfromDate,RecToDate))
						{
							sError += "From Received At Ho date can not be greater than To Received At Ho date."+"\n";
						}
					}
				}
				
				
				if(sError != "")
				{
					alert(sError);
					return(false);
				}
				else
				{
					return(true);
				}
		}
	
		function CmdStatusChange_onClick()
		{	
			var sInwardNo="";
			sInwardNo=document.all("hdnInwardId").value;
			
			if(sInwardNo != "")
			{
			retVal = window.showModalDialog("../NSDL/frmDTSViewStatusChangeDetails.aspx?MODE=VIEW&InwardNo="+sInwardNo,null,"dialogWidth:700px;dialogHeight:400px"); 
			//"dialogWidth:450px;dialogHeight:400px"
			return false;
			}
		
			
		} 
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);EnableDisableControls();EnableDisableDocType();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 96%; POSITION: absolute; TOP: 5px">
			<form id="frmDTSView" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pageTitle"> View DTS</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD align="right">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Document Type</TD>
										<TD style="WIDTH: 229px"><SELECT id="lstDocumentType" style="WIDTH: 224px" tabIndex="1" onchange="EnableDisableDocType();"
												name="lstDocumentType" runat="server"></SELECT></TD>
										<TD id="tdDocTypeDescLbl" style="WIDTH: 161px"><SPAN id="spnDocDesc">&nbsp;Document 
												type description</SPAN></TD>
										<TD id="tdDocTypeDesc" style="WIDTH: 101px"><SPAN id="Span1"><INPUT class="Inputtext" id="txtDocTypeDesc" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="2"
													type="text" maxLength="100" size="38" name="txtDocTypeDesc" runat="server"></SPAN></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px; HEIGHT: 19px">&nbsp;Received From</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><SELECT id="cmbRcvFrom" style="WIDTH: 112px" tabIndex="3" onchange="EnableDisableControls()"
												name="cmbRcvFrom" runat="server"></SELECT></TD>
										<TD style="WIDTH: 161px; HEIGHT: 19px"></TD>
										<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
									</TR>
									<TR id="trClientId">
										<TD style="WIDTH: 162px; HEIGHT: 19px">&nbsp;Client Id</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="8" size="9" name="txtClientId" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick();"
												tabIndex="5" type="button" runat="server" value="Save">...</BUTTON></TD>
										<TD style="WIDTH: 161px; HEIGHT: 19px"></TD>
										<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
									</TR>
									<TR id="trDpId">
										<TD style="WIDTH: 162px; HEIGHT: 19px">&nbsp;Dp Id</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="6" type="text"
												maxLength="8" onchange="ClearDescription('txtDPName')" size="9" name="txtDPId" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchDPId_Onclick();"
												tabIndex="7" type="button" runat="server">...</BUTTON></TD>
										<TD style="WIDTH: 161px; HEIGHT: 19px"></TD>
										<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
									</TR>
									<TR id="trRegistar">
										<TD style="WIDTH: 162px">&nbsp;Registrar</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtRegistrarCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="8"
												type="text" maxLength="8" size="13" name="txtRegistrarCode" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchRegistrar" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchRegistrar_Onclick();"
												tabIndex="9" name="cmdSearchRegistrar" type="button" runat="server">...</BUTTON></TD>
										<TD style="WIDTH: 161px"></TD>
										<TD style="WIDTH: 101px"></TD>
									</TR>
									<TR id="trReceivedFromDesc">
										<TD style="WIDTH: 162px">&nbsp;Received from Description
										</TD>
										<TD style="WIDTH: 491px" colSpan="3"><INPUT class="InputText" id="txtRcvFromDesc" style="WIDTH: 200px; HEIGHT: 20px" tabIndex="10"
												type="text" maxLength="40" size="28" name="txtRcvFromDesc" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Inward Id From</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtFInwardId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="11"
												type="text" maxLength="9" onchange="CopyTo(this.value,'txtTInwardId')" size="9" name="txtFInwardId" runat="server"
												WIDTH="137" Height="20px">&nbsp;To&nbsp;<INPUT class="InputText" id="txtTInwardId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="12"
												type="text" maxLength="9" size="9" name="txtTInwardId" runat="server" WIDTH="137" Height="20px"></TD>
										<TD style="WIDTH: 161px">&nbsp;Branch</TD>
										<TD><INPUT class="InputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
												type="text" maxLength="6" size="9" name="txtBranch" runat="server" WIDTH="137" Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
												tabIndex="14" type="button" value="..." name="cmdSearchBranchCode" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Document Status</TD>
										<TD style="WIDTH: 229px"><SELECT id="lstDocumentStatus" style="WIDTH: 144px" tabIndex="15" name="lstDocumentStatus"
												runat="server">
												<OPTION value="ALL" selected>ALL</OPTION>
												<OPTION value="1001">Inwarded at Branch</OPTION>
												<OPTION value="1002">Processed at Branch</OPTION>
												<OPTION value="1003">Forwarded to HO</OPTION>
												<OPTION value="1004">Received at HO</OPTION>
												<OPTION value="1005">Rejected at HO Inward</OPTION>
												<OPTION value="1006">Processed by HO</OPTION>
												<OPTION value="1007">Rejected by HO</OPTION>
												<OPTION value="1008">On hold at HO Inward</OPTION>
												<OPTION value="1009">HO Rejections received at Branch</OPTION>
												<OPTION value="1010">Dispatch to Branch</OPTION>
												<OPTION value="1011">Rejected by Branch</OPTION>
												<OPTION value="1012">On hold at Branch</OPTION>
												<OPTION value="1013">Rejected at Branch Inward</OPTION>
											</SELECT></TD>
										<TD style="WIDTH: 161px">&nbsp;Operational Status</TD>
										<TD style="WIDTH: 101px"><SELECT id="lstOperationalStatus" style="WIDTH: 144px" tabIndex="16" name="lstOperationalStatus"
												runat="server">
												<OPTION value="ALL" selected>ALL</OPTION>
												<OPTION value="1000">Registered At BO</OPTION>
												<OPTION value="1001">Captured At BO</OPTION>
												<OPTION value="1002">Released at BO</OPTION>
												<OPTION value="1003">Cancelled at BO</OPTION>
												<OPTION value="1004">Exported to DPM</OPTION>
												<OPTION value="1006">Rejected by DPM</OPTION>
												<OPTION value="1007">Captured at DPM</OPTION>
												<OPTION value="1008">Modified And Released</OPTION>
												<OPTION value="1011">Pending For Second/HO Authorisation</OPTION>
												<OPTION value="1013">Rejected at BO</OPTION>
											</SELECT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Entry By User</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="17"
												type="text" maxLength="8" size="18" name="txtEntryBy" runat="server"></TD>
										<TD style="WIDTH: 161px">&nbsp;Entry On Date From</TD>
										<TD><INPUT class="InputText" id="txtFEntryOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="18"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFEntryOn" runat="server">&nbsp;To
											<INPUT class="InputText" id="txtTEntryOnDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="19"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtTEntryOnDate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Dispatch&nbsp;By User</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtDispatchBy" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="20"
												type="text" maxLength="8" size="18" name="txtDispatchBy" runat="server"></TD>
										<TD style="WIDTH: 161px">&nbsp;Dispatch Date From</TD>
										<TD><INPUT class="InputText" id="txtFDispatchDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="21"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFDispatchDate" runat="server">&nbsp;To
											<INPUT class="InputText" id="txtTDispatchDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="22"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtTDispatchDate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Received at HO User</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtReceivedAtHOUser" style="WIDTH: 144px; HEIGHT: 20px" tabIndex="23"
												type="text" maxLength="8" size="18" name="txtReceivedAtHOUser" runat="server"></TD>
										<TD style="WIDTH: 161px">&nbsp;Received at HO&nbsp;Date From</TD>
										<TD><INPUT class="InputText" id="txtFReceivedAtHoDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="24"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFReceivedAtHoDate"
												runat="server">&nbsp;To <INPUT class="InputText" id="txtTReceivedAtHoDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="25"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtTReceivedAtHoDate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">&nbsp;Remark</TD>
										<TD style="WIDTH: 229px"><INPUT class="Inputtext" id="txtRemark" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="26"
												type="text" maxLength="255" size="38" name="txtRemark" runat="server"></TD>
										<TD style="WIDTH: 161px">&nbsp;Dispatch Batch No. From</TD>
										<TD><INPUT class="InputText" id="txtFDispatchBatchNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="27"
												type="text" maxLength="9" onchange="CopyTo(this.value,'txtTDispatchBatchNo')" size="8"
												name="txtFDispatchBatchNo" runat="server" WIDTH="137" Height="20px">&nbsp;To
											<INPUT class="InputText" id="txtTDispatchBatchNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="28"
												type="text" maxLength="9" size="9" name="txtTDispatchBatchNo" runat="server" WIDTH="137"
												Height="20px"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px"><INPUT id="hdnInwardId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInwardId"
												runat="server">&nbsp;<INPUT id="hdnLocationId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnLocationId"
												runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server"><INPUT id="hdnNumberOfRecords" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
												name="hdnNumberOfRecords" runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage"
												runat="server"></TD>
										<TD style="WIDTH: 229px"></TD>
										<TD style="WIDTH: 161px"></TD>
										<TD style="WIDTH: 101px"></TD>
									</TR>
								</TBODY>
							</TABLE>
							<INPUT class="InputButton" id="cmdSearch" style="WIDTH: 72px; HEIGHT: 20px" accessKey="e"
								onclick="return cmdSearch_onClick()" tabIndex="29" type="submit" value="Search" name="cmdSearch"
								runat="server"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" accessKey="c"
								onclick="cmdClear_onClick()" tabIndex="30" type="button" value="Clear" name="cmdClear" runat="server">
						</TD>
					</TR>
					<TR id="trPaging" runat="server">
						<TD align="left"><asp:button id="cmdFirst" runat="server" Width="20px" CssClass="InputButton" Height="20px" Text="<<"
								accessKey="{" tabIndex="28"></asp:button><asp:button id="CmdPrev" accessKey="<" tabIndex="29" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text="<" CausesValidation="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="130px"></asp:label><asp:button id="cmdNext" accessKey=">" tabIndex="30" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="}" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text=">>" tabIndex="31"></asp:button><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
					</TR>
					<TR>
						<TD align="left"><asp:xml id="xmlReceiptAtHO" runat="server" TransformSource="css/ViewDTSDetails.xslt"></asp:xml></TD>
					</TR>
					<TR>
						<TD align="right"><INPUT class="InputButton" id="cmdModify" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="31"
								type="submit" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="InputButton" id="cmdViewStatusChange" style="WIDTH: 120px; HEIGHT: 20px"
								onclick="return CmdStatusChange_onClick()" tabIndex="32" type="submit" value="View Status Change" name="cmdViewStatusChange" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

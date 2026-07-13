<%@ Page language="c#" Codebehind="frmDispatchToHO.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDispatchToHO" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmDispatchToHO</title>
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
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
		var count=0;
		
		function cmdCreateBatch_Click()
		{
			var CheckedDocs="";
			var chkDocs = document.getElementsByName("chkDocuments");
			for(i = 0; i < chkDocs.length; i++)
			{
				if(chkDocs[i].checked)
				{
					CheckedDocs = CheckedDocs + chkDocs[i].value;
					break;
				}
			}
			if(CheckedDocs == "")
			{
				alert("No documents selected for creating the batch.")
				return false;
			}
			
		}
	
		function SelectAllDocuments(Status)
		{	
			for(var i=0;i<document.all.length;i++)
			{
				var ele=document.all(i);
				if(ele.name=="chkDocuments")
				{
					ele.checked=Status;
				}
			}
		}

		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
            if (e.name == "txtFInwardDate" || e.name == "txtTInwardDate" || e.name == "txtSearchFInwardDate" || e.name == "txtSearchTInwardDate") 
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			else if (e.name == "txtRcvFromDesc" ||e.name == "txtSearchRcvFromDesc" ||
				 e.name == "txtDocTypeDesc" || e.name == "txtSearhDocTypeDesc" ||
				 e.name == "txtRemark" || e.name == "txtSearchRemark" || e.name == "txtUserId" ||
				 e.name == "txtSearchUserId" || e.name == "txtSearchDPId" ||e.name == "txtDPId")
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}   
		 else if (e.name == "txtClientId" || e.name == "txtSearchClientId" ||
				  e.name == "txtApplnFormNo" ||e.name == "txtSearchApplnFormNo" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
	function EnableDisableControls()
	{
	 if(document.all("hdnTabNo").value == 1)
	 {
	
	 switch(document.all("cmbRcvFrom").value)
		 { 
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
				case "0":
					document.all("trClientId").style.display = "none";
					document.all("trDpId").style.display = "none";	 
					document.all("trReceivedFromDesc").style.display = "none";	 
					document.all("trRegistar").style.display = "none";
					break;															
			}
		}
		else
		{
		 switch(document.all("cmbSearchRcvFrom").value)
		 { 
				
				case "0":
					document.all("trSearchClientId").style.display = "none";
					document.all("trSearchDpId").style.display = "none";	 
					document.all("trSearchReceivedFromDesc").style.display = "none";	 
					document.all("trSearchRegistar").style.display = "none";
					break;
				case "1":
					document.all("trSearchClientId").style.display = "inline";
					document.all("trSearchDpId").style.display = "none";	 
					document.all("trSearchReceivedFromDesc").style.display = "none";	 
					document.all("trSearchRegistar").style.display = "none";
					break;
				case "2":
					document.all("trSearchClientId").style.display = "none";
					document.all("trSearchDpId").style.display = "inline";	 
					document.all("trSearchReceivedFromDesc").style.display = "none";	 
					document.all("trSearchRegistar").style.display = "none";
					break;
				case "4":
					document.all("trSearchClientId").style.display = "none";
					document.all("trSearchDpId").style.display = "none";	 
					document.all("trReceivedFromDesc").style.display = "none";	 
					document.all("trSearchRegistar").style.display = "none";		
					break;
				case "8":
					document.all("trSearchClientId").style.display = "none";
					document.all("trSearchDpId").style.display = "none";	 
					document.all("trSearchReceivedFromDesc").style.display = "none";	 
					document.all("trSearchRegistar").style.display = "inline";	
					break;												
				case "16":
					document.all("trSearchClientId").style.display = "none";
					document.all("trSearchDpId").style.display = "none";	 
					document.all("trSearchReceivedFromDesc").style.display = "inline";	 
					document.all("trSearchRegistar").style.display = "none";
					break;																
			}
		}
		
	}
	
	function EnableDisableDocType()
	{
		if(document.all("hdnTabNo").value == 1)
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
		else
		{
			if(document.all("lstSearchDocumentType").value=="8")
			{
				document.all("tdSearchDocTypeDescLbl").style.display = "inline";
				document.all("tdSearchDocTypeDesc").style.display = "inline";
			}
			else
			{
				document.all("tdSearchDocTypeDescLbl").style.display = "none";
				document.all("tdSearchDocTypeDesc").style.display = "none";
			}
		}
	}
	
	function cmdSearchClient_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal != null)
			{
				if(document.all("hdnTabNo").value == 1)
				{
					document.all("txtClientId").value=retVal.ClientId;
				  //document.all("txtClientName").value=retVal.FirstHolderName;
			    }
			    else
			    {
					document.all("txtSearchClientId").value=retVal.ClientId;
				  //document.all("txtClientName").value=retVal.FirstHolderName;
			    }
			}	
			
			
	}
	
	function cmdSearchDPId_Onclick()
		{
		var retVal; 
		retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 
			if(retVal != null)
			{
				if(document.all("hdnTabNo").value == 1)
				{
 				  document.all("txtDPId").value=retVal.DPId;
				//document.all("txtDPName").value=retVal.DPName;
				}
				else
				{
				  document.all("txtSearchDPId").value=retVal.DPId;
				//document.all("txtDPName").value=retVal.DPName;
				}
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
				if(document.all("hdnTabNo").value == 1)
				{
					//document.all("txtRegistrarName").value =  retVal.RegistrarName
					document.all("txtRegistrarCode").value = retVal.RegistrarCode;	
				}
				else
				{
					//document.all("txtRegistrarName").value =  retVal.RegistrarName
					document.all("txtSearchRegistrarCode").value = retVal.RegistrarCode;
				}		
				
			}
			return ;
		}		
	function cmdNew_onClick()
	{
		EnableDisableControls();
		if(document.all("hdnTabNo").value == 1)
		{
			document.all("txtClientId").value="";
			document.all("txtDPId").value="";
			document.all("txtRegistrarCode").value="";
			document.all("txtRcvFromDesc").value="";
			document.all("txtApplnFormNo").value="";
			document.all("txtRemark").value="";
			document.all("txtDocTypeDesc").value="";
			document.all("txtUserId").value="";
			document.all("txtFInwardDate").value="dd/mm/yyyy";
			document.all("txtTInwardDate").value="dd/mm/yyyy";
			document.all("lstDocumentType").selectedIndex=0;
			document.all("cmbRcvFrom").selectedIndex=0;
		}
		else
		{
			document.all("txtSearchClientId").value="";
			document.all("txtSearchDPId").value="";
			document.all("txtSearchRegistrarCode").value="";
			document.all("txtSearchRcvFromDesc").value="";
			document.all("txtSearchApplnFormNo").value="";
			document.all("txtSearchRemark").value="";
			document.all("txtSearhDocTypeDesc").value="";
			document.all("txtSearchUserId").value="";
			document.all("txtSearchFInwardDate").value="dd/mm/yyyy";
			document.all("txtSearchTInwardDate").value="dd/mm/yyyy";
			document.all("lstSearchDocumentType").selectedIndex=0;
			document.all("cmbSearchRcvFrom").selectedIndex=0;
		}
	}
	
	function fnTabClick(TabNo)
	{
		document.all("Td1").className="clsTab";
		document.all("Td2").className="clsTab";
		document.all("hdnTabNo").value = TabNo;
		if(TabNo == 1)
		{
			document.all("pnlEntry").style.display="inline";
			document.all("pnlSearch").style.display="none";
			document.all("Td1").className="clsTabSelected1";
			EnableDisableControls();
			EnableDisableDocType();
		}
		if(TabNo == 2)
		{
			document.all("pnlEntry").style.display="none";
			document.all("pnlSearch").style.display="inline";
			document.all("Td2").className="clsTabSelected1";
			EnableDisableControls();
			EnableDisableDocType();
			}
			
			if(document.all("hdnDispatchMode").value == "BRANCH")
			{
				var Location = window.parent.frames("Header").document.all('lblBranch').innerText;
				if(Location != "000000")
				{
					if(TabNo == 1)
					{
						alert("Branch users are allowed only to view the existing details.");
						try{
						document.all("cmdSearch").disabled=true;
						document.all("cmdClear").disabled=true;
						document.all("cmdCreateBatch").disabled=true;
						//document.all("cmdExstSearch").disabled=true;
						//document.all("cmdExstClear").disabled=true;
						}
						catch(e)
						{}
						return;
					}
				}
			}
		}
		function BodyOnLoad()
		{
			document.all("hdnLocationId").value = window.parent.parent.frames("Header").document.all('lblBranch').innerText;
			var TabNo=1;
			if(document.all("hdnTabNo").value != "")
				TabNo = document.all("hdnTabNo").value;
			
			fnTabClick(TabNo);
			EnableDisableControls();
			EnableDisableDocType();
			
			if(document.all("hdnDispatchMode").value != "")
			{
				try
				{
				if(document.all("hdnDispatchMode").value =="HO")
				
					document.all("tdReceiptMode").innerHTML="<B>Received at HO User By / Date</B>";
				else
					document.all("tdReceiptMode").innerHTML="<B>Received at Branch User By / Date</B>";
				}
				catch(e)
				{}
			
			}
			
		
			/*if(document.all("hdnDispatchMode").value == "BRANCH")
			{
				var Location = window.parent.frames("Header").document.all('lblBranch').innerText;
				if(Location != "000000")
				{
					if(TabNo == 1)
					{
						alert("These option is allowed only for Head Office users.");
						try{
						document.all("cmdSearch").disabled=true;
						document.all("cmdClear").disabled=true;
						document.all("cmdCreateBatch").disabled=true;
						//document.all("cmdExstSearch").disabled=true;
						//document.all("cmdExstClear").disabled=true;
						}
						catch(e)
						{}
						return;
					}
				}
			}*/
		
			
		}
		
		function SearchOnClick()
		{
			var retVal = true;
			fromDate=document.all("txtFInwardDate").value;
			ToDate=document.all("txtTInwardDate").value;
			SearchfromDate=document.all("txtSearchFInwardDate").value;
			SearchToDate=document.all("txtSearchTInwardDate").value;
			if(document.all("hdnTabNo").value == 1)
			{
				if(fromDate != "dd/mm/yyyy" && ToDate != "dd/mm/yyyy")
				{	
					retVal = isDate(fromDate,"dd/MM/yyyy") 
					&& isDate(ToDate,"dd/MM/yyyy");
					
					if(!retVal) 
					{
						alert("Enter valid date range");
						return(false);
					}
					if(retVal)
					{
					if(!compareDates(fromDate,ToDate))
						{
							alert("To Inward date must be greater than From Inward date");
							return(false);
						}
					}
			
				}
			}
			else
			{
				if(SearchfromDate !="dd/mm/yyyy" && SearchToDate !="dd/mm/yyyy")
				{		
					retVal = isDate(fromDate,"dd/MM/yyyy") 
					&& isDate(ToDate,"dd/MM/yyyy");
					
					if(!retVal) 
					{
						alert("Enter valid date range");
						return(false);
					}
					if(retVal)
					{
						if(!compareDates(SearchfromDate,SearchToDate))
						{
							alert("To Inward date must be greater than From Inward date");
							return(false);
						}
					}
			
				}
			}
			
		return(true);
	}
	
		function ViewDetailsOnClick()
		{	
			var sBatchNo="";
			var sDispatchToMode="";
			
			sBatchNo=document.all("hdnBatchNo").value;
			sDispatchToMode=document.all("hdnDispatchMode").value;
			
			if(sBatchNo != "")
			{
				retVal = window.showModalDialog("../NSDL/frmDTSGetBatchDetails.aspx?MODE=VIEW&BatchNo="+sBatchNo+"&DispatchToMode=" + sDispatchToMode,null,"dialogWidth:700px;dialogHeight:400px"); 
				return false;
			}
		} 
		
		
		function cmdView_onClick()
		{
			var sBatchNo="";
			var sDispatchToMode="";
			
			sBatchNo=document.all("hdnBatchNo").value;
			sDispatchToMode=document.all("hdnDispatchMode").value;
			if(sBatchNo != "")
			{
				retVal = window.open("../NSDL/frmDTSViewReport.aspx?MODE=VIEW&BatchNo="+sBatchNo+"&DispatchToMode=" + sDispatchToMode ,null,"dialogWidth:1px;dialogHeight:1px"); 
				return false;
			}
			
			
	}
	
			
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 96%; POSITION: absolute; TOP: 5px">
			<form id="frmDispatchToHO" method="post" runat="server">
				<TABLE id="pnlMain" style="WIDTH: 941px; HEIGHT: 600px" cellSpacing="0" cellPadding="0"
					width="941" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pageTitle"> Dispatch To HO</asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
								size="1" value="1" name="hdnTabNo" runat="server"><INPUT id="hdnLocationId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLocationId" runat="server"><INPUT id="hdnBatchNo" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="0" name="hdnBatchNo" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnDispatchMode" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnDispatchMode" runat="server"></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD align="right">
							<TABLE id="Table1" width="100%">
								<TR>
									<TD class="clsTab" id="Td1" style="CURSOR: hand" onclick="cmdNew_onClick();fnTabClick(1)"
										width="50%"><B>Create New </B><input class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" type="button"
											size="0">
									</TD>
									<TD class="clsTab" id="Td2" style="CURSOR: hand" onclick="cmdNew_onClick();fnTabClick(2)"
										width="50%"><b>View Existing</b> <input class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" type="button"
											size="0">
									</TD>
								</TR>
							</TABLE>
							<TABLE id="pnlEntry" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD style="WIDTH: 162px">Document Type</TD>
										<TD style="WIDTH: 229px"><SELECT id="lstDocumentType" style="WIDTH: 224px" tabIndex="1" onchange="EnableDisableDocType();"
												name="lstDocumentType" runat="server"></SELECT></TD>
										<TD id="tdDocTypeDescLbl" style="WIDTH: 156px"><SPAN id="spnDocDesc">Document type 
												description</SPAN></TD>
										<TD id="tdDocTypeDesc" style="WIDTH: 101px"><SPAN id="Span1"><INPUT class="Inputtext" id="txtDocTypeDesc" style="WIDTH: 336px; HEIGHT: 20px" tabIndex="2"
													type="text" maxLength="40" size="50" name="txtDocTypeDesc" runat="server"></SPAN></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px; HEIGHT: 22px">Received From</TD>
										<TD style="WIDTH: 229px; HEIGHT: 22px"><SELECT id="cmbRcvFrom" style="WIDTH: 112px" tabIndex="3" onchange="EnableDisableControls()"
												name="cmbRcvFrom" runat="server"></SELECT></TD>
										<TD style="WIDTH: 156px; HEIGHT: 22px"></TD>
										<TD style="WIDTH: 101px; HEIGHT: 22px"></TD>
									</TR>
									<TR id="trClientId">
										<TD style="WIDTH: 162px; HEIGHT: 19px">Client Id</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="4"
												type="text" maxLength="8" size="9" name="txtClientId" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick();"
												tabIndex="5" type="button" runat="server" value="Save">...</BUTTON></TD>
										<TD style="WIDTH: 156px; HEIGHT: 19px"></TD>
										<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
									</TR>
									<TR id="trDpId">
										<TD style="WIDTH: 162px; HEIGHT: 19px">Dp Id</TD>
										<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="6" type="text"
												maxLength="8" onchange="ClearDescription('txtDPName')" size="9" name="txtDPId" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchDPId_Onclick();"
												tabIndex="7" type="button" runat="server">...</BUTTON></TD>
										<TD style="WIDTH: 156px; HEIGHT: 19px"></TD>
										<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
									</TR>
									<TR id="trRegistar">
										<TD style="WIDTH: 162px">Registrar</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtRegistrarCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="8"
												type="text" maxLength="8" size="13" name="txtRegistrarCode" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchRegistrar" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchRegistrar_Onclick();"
												tabIndex="9" name="cmdSearchRegistrar" type="button" runat="server">...</BUTTON></TD>
										<TD style="WIDTH: 156px"></TD>
										<TD style="WIDTH: 101px"></TD>
									</TR>
									<TR id="trReceivedFromDesc">
										<TD style="WIDTH: 162px">Received from Description
										</TD>
										<TD style="WIDTH: 491px" colSpan="3"><INPUT class="InputText" id="txtRcvFromDesc" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="10"
												type="text" maxLength="25" size="38" name="txtRcvFromDesc" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">Inward User Id</TD>
										<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtUserId" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="11"
												type="text" maxLength="8" size="25" name="txtUserId" runat="server"></TD>
										<TD style="WIDTH: 156px">Date Of Inward</TD>
										<TD><INPUT class="InputText" id="txtFInwardDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="12"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFInwardDate" runat="server">&nbsp;To
											<INPUT class="InputText" id="txtTInwardDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
												type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtTInwardDate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 162px">Application Form Number</TD>
						</TD>
						<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtApplnFormNo" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="14"
								type="text" maxLength="25" size="25" name="txtApplnFormNo" runat="server"></TD>
						<TD style="WIDTH: 156px">Remark</TD>
						</TD>
						<TD style="WIDTH: 101px"><INPUT class="Inputtext" id="txtRemark" style="WIDTH: 333px; HEIGHT: 20px" tabIndex="15"
								type="text" maxLength="255" size="50" name="txtRemark" runat="server"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="4"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 72px; HEIGHT: 20px" accessKey="e"
								onclick="return SearchOnClick()" tabIndex="16" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdCreateBatch" style="WIDTH: 120px; HEIGHT: 20px" onclick="return cmdCreateBatch_Click();"
								tabIndex="17" type="submit" value="Create New Batch" name="cmdCreateBatch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" accessKey="c"
								onclick="cmdNew_onClick()" tabIndex="18" type="button" value="Clear" name="cmdClear"></TD>
					</TR>
					<TR>
						<TD align="left" colSpan="4"><asp:xml id="xmlCreateNew" runat="server" TransformSource="css/DispatchToHoDetails.xslt"></asp:xml></TD>
					</TR>
					<TR id="trCreateBatch">
						<TD align="right" colSpan="4">&nbsp;</TD>
					</TR>
				</TABLE>
				<TABLE id="pnlSearch" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TBODY>
						<TR>
							<TD style="WIDTH: 162px; HEIGHT: 23px">Document Type</TD>
							<TD style="WIDTH: 229px; HEIGHT: 23px"><SELECT id="lstSearchDocumentType" style="WIDTH: 224px" tabIndex="18" onchange="EnableDisableDocType();"
									name="lstSearchDocumentType" runat="server"></SELECT></TD>
							<TD id="tdSearchDocTypeDescLbl" style="WIDTH: 161px; HEIGHT: 23px"><SPAN id="spnDocDesc">Document 
									type description</SPAN></TD>
							<TD id="tdSearchDocTypeDesc" style="WIDTH: 101px; HEIGHT: 23px"><SPAN id="Span1"><INPUT class="Inputtext" id="txtSearhDocTypeDesc" style="WIDTH: 343px; HEIGHT: 20px" tabIndex="19"
										type="text" maxLength="40" size="51" name="txtSearhDocTypeDesc" runat="server"></SPAN></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 162px; HEIGHT: 23px">Received From</TD>
							<TD style="WIDTH: 229px; HEIGHT: 23px"><SELECT id="cmbSearchRcvFrom" style="WIDTH: 112px" tabIndex="20" onchange="EnableDisableControls()"
									name="cmbSearchRcvFrom" runat="server"></SELECT></TD>
							<TD style="WIDTH: 161px; HEIGHT: 23px"></TD>
							<TD style="WIDTH: 101px; HEIGHT: 23px"></TD>
						</TR>
						<TR id="trSearchClientId">
							<TD style="WIDTH: 162px; HEIGHT: 19px">Client Id</TD>
							<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtSearchClientId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="21"
									type="text" maxLength="8" size="9" name="txtSearchClientId" runat="server" WIDTH="137" Height="20px">&nbsp;</TD>
							<TD style="WIDTH: 161px; HEIGHT: 19px"></TD>
							<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
						</TR>
						<TR id="trSearchDpId">
							<TD style="WIDTH: 162px; HEIGHT: 19px">Dp Id</TD>
							<TD style="WIDTH: 229px; HEIGHT: 19px"><INPUT class="InputText" id="txtSearchDPId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="23"
									type="text" maxLength="8" onchange="ClearDescription('txtDPName')" size="9" name="txtSearchDPId" runat="server" WIDTH="137"
									Height="20px">&nbsp;</TD>
							<TD style="WIDTH: 161px; HEIGHT: 19px"></TD>
							<TD style="WIDTH: 101px; HEIGHT: 19px"></TD>
						</TR>
						<TR id="trSearchRegistar">
							<TD style="WIDTH: 162px">Registrar</TD>
							<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtSearchRegistrarCode" style="WIDTH: 112px; HEIGHT: 20px"
									tabIndex="25" type="text" maxLength="8" size="13" name="txtSearchRegistrarCode" runat="server">&nbsp;</TD>
							<TD style="WIDTH: 161px"></TD>
							<TD style="WIDTH: 101px"></TD>
						</TR>
						<TR id="trSearchReceivedFromDesc">
							<TD style="WIDTH: 162px">Received from Description</TD>
							<TD style="WIDTH: 491px" colSpan="3"><INPUT class="InputText" id="txtSearchRcvFromDesc" style="HEIGHT: 20px" tabIndex="27" type="text"
									maxLength="25" size="27" name="txtSearchRcvFromDesc" runat="server"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 162px">Inward User Id</TD>
							<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtSearchUserId" style="HEIGHT: 20px" tabIndex="28" type="text"
									maxLength="8" size="28" name="txtSearchUserId" runat="server"></TD>
							<TD style="WIDTH: 161px">Date Of Inward</TD>
							<TD><INPUT class="InputText" id="txtSearchFInwardDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="29"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtSearchFInwardDate"
									runat="server">&nbsp;To <INPUT class="InputText" id="txtSearchTInwardDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="30"
									type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtSearchTInwardDate" runat="server"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 162px">Application Form Number</TD>
							</TD>
							<TD style="WIDTH: 229px"><INPUT class="InputText" id="txtSearchApplnFormNo" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="31"
									type="text" maxLength="25" size="25" name="txtSearchApplnFormNo" runat="server"></TD>
							<TD style="WIDTH: 161px">Remark</TD>
							&nbsp;</TD>
							<TD style="WIDTH: 101px"><INPUT class="Inputtext" id="txtSearchRemark" style="WIDTH: 346px; HEIGHT: 20px" tabIndex="32"
									type="text" maxLength="255" size="52" name="txtSearchRemark" runat="server"></TD>
						</TR>
						<TR>
							<TD align="right" colSpan="4">&nbsp;<INPUT class="InputButton" id="cmdExstSearch" style="WIDTH: 72px; HEIGHT: 20px" accessKey="e"
									onclick="return SearchOnClick()" tabIndex="33" type="submit" value="Search" name="cmdExstSearch" runat="server">
								<INPUT class="InputButton" id="cmdExstClear" style="WIDTH: 72px; HEIGHT: 20px" accessKey="c"
									onclick="cmdNew_onClick()" tabIndex="34" type="button" value="Clear" name="cmdExstClear"></TD>
						</TR>
						<TR>
							<TD align="left" colSpan="4">
								<asp:xml id="XmlViewExisting" runat="server" TransformSource="css/DispatchedBatchDetails.xslt"></asp:xml></TD>
						</TR>
						<TR>
							<TD align="right" colSpan="4"><INPUT class="InputButton" id="cmdViewReport" style="WIDTH: 88px; HEIGHT: 20px" accessKey="e"
									onclick="return cmdView_onClick();" tabIndex="35" type="submit" value="View Report" name="cmdViewReport" runat="server">&nbsp;<INPUT class="InputButton" id="cmdViewDetails" style="WIDTH: 88px; HEIGHT: 20px" accessKey="e"
									onclick="return ViewDetailsOnClick()" tabIndex="36" type="submit" value="View Details" name="cmdViewDetails" runat="server"></TD>
						</TR>
					</TBODY>
				</TABLE>
				</TD></TR></TBODY></TABLE></form>
		</DIV>
	</body>
</HTML>

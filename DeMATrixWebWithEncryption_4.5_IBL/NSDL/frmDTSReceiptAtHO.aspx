<%@ Page language="c#" Codebehind="frmDTSReceiptAtHO.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSReceiptAtHO" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmDTSReceiptAtHO</title>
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
         
       
            if (e.name == "txtFromDate" || e.name == "txtToDate") 
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			 
		 else if (e.name == "txtFInwardId" ||e.name == "txtSearchLocationId" ||
		 e.name == "txtTInwardId" || e.name == "txtSearchFromBatchNo" || e.name == "txtSearchToBatchNo")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
	
	function cmdNew_onClick()
	{
		document.all("txtSearchLocationId").value="";
		document.all("txtSearchFromBatchNo").value="";
		document.all("txtSearchToBatchNo").value="";
		document.all("txtFInwardId").value="";
		document.all("txtTInwardId").value="";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
	}
	
	function cmdSearchLocations_onclick()
		{
			var sUserId;
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtSearchLocationId").value=retVal.LocationId;
			//document.all("txtSearchLocationId").title=retVal.LocationName;
		}
	
	function cmdSearch_onclick()
		{
			var sError="";
			var retVal = true;
			
			if(document.all("txtSearchFromBatchNo").value != "" && document.all("txtSearchToBatchNo").value =="")	
			{
				sError += "Enter valid Batch No. range."+"\n";
			}
			
			if(document.all("txtSearchFromBatchNo").value == "" && document.all("txtSearchToBatchNo").value !="")	
			{
				sError += "Enter valid Batch No. range."+"\n";
			}
			
			if(document.all("txtSearchFromBatchNo").value != "" && document.all("txtSearchToBatchNo").value !="")	
			{
			
				if(parseInt(document.all("txtSearchFromBatchNo").value) > parseInt(document.all("txtSearchToBatchNo").value))
				{
					sError +="From Batch No. can not be greater than To Batch No."+"\n";
				}
			}
			
			////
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
			fromDate=document.all("txtFromDate").value;
			ToDate=document.all("txtToDate").value;
			
			if(fromDate != "dd/mm/yyyy" && ToDate == "dd/mm/yyyy")
			{
				sError += "Enter valid date range."+"\n";
			}
			
			if(fromDate == "dd/mm/yyyy" && ToDate != "dd/mm/yyyy")
			{
				sError += "Enter valid date range."+"\n";
			}
			
			if(fromDate != "dd/mm/yyyy" && ToDate != "dd/mm/yyyy")
			{	
				retVal = isDate(fromDate,"dd/MM/yyyy") 
				&& isDate(ToDate,"dd/MM/yyyy");
				
				if(!retVal) 
				{
					sError += "Enter valid date range";
				}
				if(retVal)
				{
					if(!compareDates(fromDate,ToDate))
					{
						sError += "From date can not be greater than To date."+"\n";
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
	
	function AcceptReject_onClick(sBatchNo)
		{	
			//alert(batch);
			var sReceiptMode="";
			sReceiptMode=document.all("hdnReceiptMode").value;
			if(sBatchNo != "")
			{
			retVal = window.showModalDialog("../NSDL/frmDTSGetDispatchBatchDetails.aspx?MODE=ACCEPTREJECT&BatchNo="+sBatchNo+"&ReceiptMode=" + sReceiptMode,null,"dialogWidth:700px;dialogHeight:400px"); 
			return false;
			}
		} 
		
	function BodyOnLoad()
	{
		if(document.all("hdnReceiptMode").value == "HO")
		{
			var Location = window.parent.frames("Header").document.all('lblBranch').innerText;
			if(Location != "000000")
			{
				alert("These option is allowed only for Head Office users.");
				document.all("cmdSearch").disabled=true;
				document.all("cmdClear").disabled=true;
				return;
			}
		}
	}

		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all); BodyOnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 83.16%; POSITION: absolute; TOP: 5px; HEIGHT: 118px">
			<form id="frmDTSReceiptAtHO" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 25px"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="328px"> Receipt at HO</asp:label></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD align="right">
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 824px; BORDER-BOTTOM: 1px solid; HEIGHT: 72px"
								cellSpacing="0" cellPadding="0" width="824" border="0">
								<TBODY>
									<TR>
										<TD style="WIDTH: 101px">&nbsp;Location</TD>
										<TD><INPUT class="InputText" id="txtSearchLocationId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
												maxLength="6" name="txtSearchLocationId" runat="server" size="10">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
												name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
										<TD>&nbsp;Dispatch Batch Number From</TD>
										<TD><INPUT class="InputText" id="txtSearchFromBatchNo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												onchange="CopyTo(this.value,'txtSearchToBatchNo')" maxLength="9" size="8" name="txtSearchFromBatchNo"
												runat="server">&nbsp;To <INPUT class="InputText" id="txtSearchToBatchNo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												maxLength="9" size="9" name="txtSearchToBatchNo" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 101px">&nbsp;Inward No. From</TD>
										<TD><INPUT class="InputText" id="txtFInwardId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
												type="text" onchange="CopyTo(this.value,'txtTInwardId')" maxLength="9" size="9" name="txtFInwardId"
												runat="server" WIDTH="137" Height="20px">&nbsp;To <INPUT class="InputText" id="txtTInwardId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0"
												type="text" maxLength="9" size="9" name="txtTInwardId" runat="server" WIDTH="137" Height="20px"></TD>
										<TD>&nbsp;Date of Dispatch From</TD>
										<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To
											<INPUT class="InputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
												size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 101px"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnLastPage"
												runat="server"><INPUT id="hdnNumberOfRecords" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
												name="hdnNumberOfRecords" runat="server"><INPUT id="hdnBatchNo" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnBatchNo"
												runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
												runat="server"><INPUT id="hdnReceiptMode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnReceiptMode"
												runat="server"></TD>
										<TD style="WIDTH: 137px">&nbsp;</TD>
										<TD style="WIDTH: 96px"></TD>
										<TD style="WIDTH: 101px"></TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 72px; HEIGHT: 20px" accessKey="e"
												onclick="return cmdSearch_onclick()" tabIndex="0" type="submit" value="Search" name="cmdSearch" runat="server">
											<INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" accessKey="c"
												onclick="cmdNew_onClick()" tabIndex="0" type="button" value="Clear" name="cmdClear"
												runat="server"></TD>
									</TR>
									<TR id="trPaging" runat="server">
										<TD align="left" colSpan="4">
											<asp:button id="cmdFirst" tabIndex="28" runat="server" Width="20px" CssClass="InputButton" Height="20px"
												Text="<<"></asp:button>
											<asp:button id="CmdPrev" accessKey="," tabIndex="29" runat="server" Width="20px" CssClass="Inputbutton"
												Height="20px" Text="<" CausesValidation="False"></asp:button>
											<asp:label id="lblPageDetails" runat="server" Width="130px"></asp:label>
											<asp:button id="cmdNext" accessKey="." tabIndex="30" runat="server" Width="20px" CssClass="Inputbutton"
												Height="20px" Text=">" CausesValidation="False"></asp:button>
											<asp:button id="cmdLast" accessKey="]" tabIndex="31" runat="server" Width="20px" CssClass="InputButton"
												Height="20px" Text=">>"></asp:button>
											<asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
									</TR>
									<TR>
										<TD align="left" colSpan="4"><asp:xml id="xmlReceiptAtHO" runat="server" TransformSource="css/ViewDTSDispatchDetails.xslt"></asp:xml></TD>
									</TR>
									<TR>
										<TD align="right" colSpan="4"></TD>
									</TR>
								</TBODY>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

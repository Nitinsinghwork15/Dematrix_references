<%@ Page language="c#" Codebehind="frmNonBillableISINMarking.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.NonBillableISINMarking" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Non Billable ISIN Marking</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultISINScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>

		function ReleaseISINs(flag,sISINNo)
		{
			var SelectedIsins="";
			
			
			SelectedIsins = document.all("hdnIsinNo").value;
			
			if(flag==true)
			{
			SelectedIsins=SelectedIsins+ sISINNo+',';
			}
			else
			{
			SelectedIsins = SelectedIsins.replace(sISINNo + ',','')
			}
			
			if(SelectedIsins!="")
			{
			document.all("cmdRelease").disabled=false;
			document.all("cmdCancel").disabled=false;	
			}
			else
			{
			document.all("cmdRelease").disabled="disabled";
			document.all("cmdCancel").disabled="disabled";
			}			
			document.all("hdnIsinNo").value=SelectedIsins;	
		}
		
		function SelectAll()
			{
				
				for (var i=0;i<document.all.length;i++)
				{	
					var e=document.all(i);
					if (e.name =='chkRelease')
					{	//alert(document.all.length);
						e.checked=document.all("chkSelectAll").checked;
						//ReleaseClients(e);
						ReleaseISINs(true,e.value);
					}
				}
			}
			
		function IsSelected()
		{
			var chkAuthFlag = 0;
			
			for(var i = 0; i < document.getElementsByName("chkRelease").length; i++)
			{
				if(document.getElementsByName("chkRelease").item(i).checked )
				{
					chkAuthFlag = 1;
					break;
				}	
				
			}
			
			
			if(chkAuthFlag == 0 )
			{
				alert("Please select records.");
				return false;	
			}
			
			
				return true;
		}
		
		function cmdSearchISINNo1_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtISINNo1").value=retVal.ISINNo;
			document.all("txtName1").value=retVal.FirstHolderName;
		
		}
		
		function cmdClear_OnClick()
		{
		    document.all("cmdRelease").disabled="disabled";
			document.all("cmdCancel").disabled="disabled";	
		}
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtISINNo").value=retVal.Isin;
				document.all("txtName").value = retVal.CompanyName +'[' + retVal.IsinShortName +']' ;
				//document.all("txtCompanyName").value = retVal.CompanyName;
				//document.all("txtName").value = retVal.ISIN_SHORT_NAME; //+" [" + retVal.IsinShortName +"]";
			}
			return;
		}
		function cmdSearchISINHelp_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			
			if(retVal != null)
			{
				document.all("txtSearchISINNo").value=retVal.Isin;
				document.all("txtSearchIsinShortName").value = retVal.CompanyName +'[' + retVal.IsinShortName +']';
				//document.all("txtSearchCompanyName").value = retVal.CompanyName;
			}
			return;
		}
		function cmdUpdate_Click()
		{
		   		var sErrors=""; 
				var BillDateFrom;
				var BillDateTo;
				var BillDateretVal;
				var BillDateHdn;
				
			try
			{	
			if (RlsCount > 1)
			{
				alert("Select only one record for Modification ");
				return false;
			}
			if(document.all("txtFromDate1").value=='dd/mm/yyyy')
			{
				sErrors+="Enter Valid  From Date"+"\n";
				alert(sErrors);
				return false;
			}
			 	 
			if(document.all("txtToDate1").value == 'dd/mm/yyyy')
			{
				//sErrors+="Enter Valid To Date"+"\n";
				//return false;
			}
			if(document.all("txtToDate1").value != 'dd/mm/yyyy')
			{
				BillDateTo = document.all("txtToDate1").value;
			}
			
			BillDateFrom = document.all("txtFromDate1").value;
			
			BillDateHdn = document.all("hdnBillDate").value;
			//BillDateretVal = isDate(BillDateFrom,"dd/MM/yyyy") && isDate(BillDateTo,"dd/MM/yyyy"); 
			
			
			var dateCompare;
			if(document.all("txtToDate1").value != 'dd/mm/yyyy')
			{	
				dateCompare = getDateDiff(BillDateFrom ,BillDateTo); 
				
				if(dateCompare < 0)
				{
					sErrors+="From Date cannot be greater than To Date"  +"\n";
				}
			}
			dateCompare = getDateDiff(BillDateHdn,BillDateFrom); 
			if(dateCompare < 0)
			{	
				sErrors+="The period From Date cannot be less than last bill generated period";
			}				
			
				if(sErrors=="")
				return true;
				else
				{
					alert(sErrors);
					return false;
				}
			}
			catch(err)
			{
				alert("Invalid Date");
			}
		}
		function cmdSearch_OnClick()
		{
		 
			var sErrors=""; 
			
			if(!ValidateDate(document.all("txtFromDate").value))
			{
				sErrors = sErrors + " Invalid  From Date.";
			}
			
			if(document.all("txtToDate").value != 'dd/mm/yyyy')
			{
				if(!ValidateDate(document.all("txtToDate").value))
				{
					sErrors = sErrors + " Invalid To Date.";
				//	document.all("txtFromDate").value="dd/mm/yyyy";
				}
			}
			if(document.all("txtFromDate").value=='dd/mm/yyyy' && document.all("txtToDate").value == 'dd/mm/yyyy')
			{
				sErrors+="Enter Valid Date Range"+"\n";				
			}
			if(document.all("txtFromDate").value=='dd/mm/yyyy' && document.all("txtToDate").value != 'dd/mm/yyyy')
			{
				sErrors+="Enter Valid Date Range"+"\n";				
			}
			 	 
			if(document.all("txtFromDate").value != 'dd/mm/yyyy' && document.all("txtToDate").value == 'dd/mm/yyyy')
			{
				sErrors+="Enter Valid Date Range"+"\n";					
			}
			
			var dateCompare;
			if(document.all("txtFromDate").value !='dd/mm/yyyy' && document.all("txtToDate").value !='dd/mm/yyyy')
			{
				if(isDate(document.all("txtFromDate").value,"dd/MM/yyyy") && isDate(document.all("txtFromDate").value,"dd/MM/yyyy"))
				{
						dateCompare = getDateDiff(document.all("txtFromDate").value,document.all("txtToDate").value); 

						if(dateCompare < 0)
						{										
							sErrors += "From Date cannot be greater than To Date";							
						}
				}
			}
			
			if(sErrors=="")
				return true;
			else
			{
				alert(sErrors);
				return false;
			}
		 
		}
		function body_Onload()
		{			
			var windowName = window.name;
				if(windowName != "HoldingWindow") 
				InitializeMenuArea();	
				addhandlers(document.all);				
				document.all("hdnIsinNo").value="";				
		}
		
	function cmdSave_OnClick()
	{
		var sErrors=""; 
		var BillDateFrom;
		var BillDateTo;
		var BillDateretVal;
		var BillDateHdn;
		
		try
		{	
		
		if(document.all("txtFromDate1").value=='dd/mm/yyyy')
		{
			sErrors+="Enter Valid From  Date"+"\n";
			alert(sErrors);
			return false;
		}
		 	 
		if(document.all("txtToDate1").value == 'dd/mm/yyyy')
		{
			//sErrors+="Enter Valid To Date"+"\n";
			//return false;
		}
			if(!ValidateDate(document.all("txtFromDate1").value))
			{
				sErrors = sErrors + " Invalid  From Date.";
			}
			
			if(document.all("txtToDate1").value != 'dd/mm/yyyy')
			{
				if(!ValidateDate(document.all("txtToDate1").value))
				{
					sErrors = sErrors + " Invalid To Date.";
				//	document.all("txtFromDate").value="dd/mm/yyyy";
				}
			}
		
		
		if(document.all("txtToDate1").value != 'dd/mm/yyyy')
		{
			BillDateTo = document.all("txtToDate1").value;
		}
		BillDateFrom = document.all("txtFromDate1").value;
	
		BillDateHdn = document.all("hdnBillDate").value;
		//BillDateretVal = isDate(BillDateFrom,"dd/MM/yyyy") && isDate(BillDateTo,"dd/MM/yyyy"); 
		
		
		var dateCompare;
		
		if(document.all("txtToDate1").value != 'dd/mm/yyyy')
		{	
			if(isDate(BillDateFrom,"dd/MM/yyyy") && isDate(BillDateTo,"dd/MM/yyyy"))
			{
				dateCompare = getDateDiff(BillDateFrom ,BillDateTo); 
				
				if(dateCompare < 0)
				{
					sErrors+="From Date cannot be greater than To Date" +"\n";
				}
			}
		}
		if(BillDateFrom != 'dd/mm/yyyy')
		{
			if(isDate(BillDateFrom,"dd/MM/yyyy"))
			{
				dateCompare = getDateDiff(BillDateHdn,BillDateFrom); 
				if(dateCompare < 0)
				{
					sErrors+="The period From Date cannot be less than last bill generated period" ;
				}
			}			
		}	
			if(sErrors=="")
			return true;
			else
			{
				alert(sErrors);
				return false;
			}
		}
		catch(err)
		{
			alert("Invalid Date");
		}
	}
	
	function addhandlers(f)
	  {
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       /* numbers  
        if (e.name == "txtISINNo" || e.name == "txtISINNo1")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }*/

      if (e.name == "txtFromDate" ||
				 e.name == "txtToDate" ||
				 e.name == "txtFromDate1" ||
				 e.name == "txtToDate1"  )
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
	}
	function txtSearchIsinNo_onChange()
	{
		ClearDescription('txtSearchIsinShortName');
		GET_DECRIPTION_FOR_CODE('','ISIN',document.all("txtSearchIsinNo").value,'txtSearchIsinShortName');
		CopyTo(document.all("txtSearchIsinShortName").value,'txtSearchCompanyName');
	}
	function txtISINNo_onChange()
	{
		ClearDescription('txtName');
		GET_DECRIPTION_FOR_CODE('','ISIN',document.all("txtISINNo").value,'txtName');
		CopyTo(document.all("txtSearchIsinShortName").value,'txtCompanyName');
	}
		</script>
</HEAD>
	<body onload="body_Onload()">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" runat="server">
				<table style="WIDTH: 95%">
					<TR>
						<TD width="95%"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Height="20px" Width="328px" Font-Size="X-Small"
								Font-Bold="True">Non Billable ISIN Marking</asp:label><INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
								runat="server"></TD>
					</TR>
					<TR>
						<TD width="95%"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
					<TR>
						<TD width="95%"><table>
								<tr>
									<td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<TABLE id="Table1" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 100%; BORDER-BOTTOM: lightsteelblue 1px solid"
											align="left">
											<TR>
												<TD colSpan="6"><asp:label id="lblInsertISIN" runat="server" Font-Size="X-Small" CssClass="clsMsg" WIDTH="408px"
														ForeColor="Blue">Enter Non Billable ISIN </asp:label></TD>
											</TR>
											<TR>
												<TD>ISIN</TD>
												<TD><INPUT class="InputText" id="txtSearchIsinNo" style="WIDTH: 92px; HEIGHT: 20px" type="text"
														maxLength="12" onchange="txtSearchIsinNo_onChange()" size="10" name="txtISINNo" runat="server"
														Height="20px" WIDTH="134px" tabIndex="1">&nbsp;<BUTTON class="InputButton" id="cmdSearchISINHelp" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISINHelp_Onclick();"
														name="cmd" type="button" value="..." tabIndex="2">...</BUTTON>
												</TD>
												<TD> &nbsp;Name</TD>
												<TD><INPUT class="InputText" id="txtSearchIsinShortName" style="WIDTH: 221px; HEIGHT: 20px"
														type="text" maxLength="30" size="31" name="txtSearchIsinShortName" runat="server" Width="147px"
														Height="20px" readOnly tabIndex="3"></TD>
												<TD style="WIDTH: 28px"></TD>
												<TD><INPUT class="InputText" id="txtSearchCompanyName" style="DISPLAY: none; WIDTH: 160px; HEIGHT: 20px" type="text"
														maxLength="50" size="21" name="txtSearchCompanyName" runat="server" Width="151px" Height="20px"
														readOnly tabIndex="4"></TD>
											</TR>
											<TR>
												<TD>Period From</TD>
												<TD><INPUT class="InputText" id="txtFromDate1" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="5"
														type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate1" runat="server"></TD>
												<TD>To</TD>
												<TD><INPUT class="InputText" id="txtToDate1" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="6"
														type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtToDate1" runat="server"></TD>
												<TD style="WIDTH: 28px"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right">&nbsp;
												</TD>
												<TD align="right"></TD>
												<TD align="right"></TD>
												<TD align="right" colSpan="2"><INPUT class="Inputbutton" id="cmdUpdate" style="WIDTH: 81px; HEIGHT: 20px" disabled onclick="return cmdUpdate_Click();"
														tabIndex="8" type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="u"><INPUT class="Inputbutton" id="cmdSave" style="WIDTH: 81px; HEIGHT: 20px" onclick="return cmdSave_OnClick();"
														tabIndex="9" type="submit" value="Save" name="cmdSave" runat="server" accessKey="s"></TD>
											</TR>
										</TABLE>
										&nbsp;</td>
								<tr>
									<td>
										<TABLE id="Table2" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 100%; BORDER-BOTTOM: lightsteelblue 1px solid">
											<TR>
												<TD colSpan="6"><asp:label id="lblSearchISINDtls" runat="server" Font-Size="X-Small" CssClass="clsMsg" WIDTH="255px"
														ForeColor="Blue">Search Non Billable  ISIN</asp:label></TD>
											</TR>
											<TR>
												<TD>ISIN</TD>
												<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtISINNo" style="WIDTH: 92px; HEIGHT: 20px" type="text" maxLength="12"
														onchange="txtISINNo_onChange()" name="txtISINNo" runat="server" Height="20px" WIDTH="134px"
														tabIndex="10">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
														name="cmd" type="button" value="..." tabIndex="11">...</BUTTON>
												</TD>
												<TD style="WIDTH: 58px">&nbsp;Name</TD>
												<TD><INPUT class="InputText" id="txtName" style="WIDTH: 224px; HEIGHT: 20px" tabIndex="12"
														readOnly type="text" size="32" name="txtName" runat="server" Height="20px"></TD>
												<TD style="WIDTH: 66px"></TD>
												<TD><INPUT class="InputText" id="txtCompanyName" style="DISPLAY: none; WIDTH: 160px; HEIGHT: 20px" type="text"
														maxLength="50" size="22" name="txtSearchCompanyName" runat="server" Width="151px" Height="20px"
														tabIndex="13"></TD>
											</TR>
											<TR>
												<TD>Period From</TD>
												<TD style="WIDTH: 140px"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="14"
														type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 58px">To</TD>
												<TD><INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="15"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 66px">Status</TD>
												<TD>
													<asp:dropdownlist id="lstISINStatus" tabIndex="16" runat="server" Width="168px" Height="24px">
														<asp:ListItem Value="All">--All--</asp:ListItem>
														<asp:ListItem Value="1001">Captured At BO</asp:ListItem>
														<asp:ListItem Value="1002">Released At BO</asp:ListItem>
														<asp:ListItem Value="1003">Cancelled At BO</asp:ListItem>
													</asp:dropdownlist></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 2px"></TD>
												<TD style="WIDTH: 140px; HEIGHT: 2px"></TD>
												<TD style="WIDTH: 58px; HEIGHT: 2px"></TD>
												<TD style="HEIGHT: 2px"></TD>
												<TD style="WIDTH: 66px; HEIGHT: 2px"></TD>
												<TD style="HEIGHT: 2px"></TD>
											</TR>
											<TR>
												<TD><INPUT id="hdnIsinNo" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnIsinNo"
														runat="server"><INPUT id="hdnCISINs" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnCISINs"
														runat="server"><INPUT id="hdnBillDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBillDate"
														runat="server"></TD>
												<TD align="right" colSpan="5"><INPUT class="Inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
														onclick="return cmdSearch_OnClick();" tabIndex="17" type="submit" value="Search" name="cmdSearch" runat="server">
													<INPUT class="Inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
														onclick="cmdClear_OnClick();" tabIndex="18" type="submit" value="Clear" name="cmdClear"
														runat="server"></TD>
											</TR>
										</TABLE>
									</td>
								<tr>
									<td>
										<TABLE id="Table3" style="OVERFLOW: auto; WIDTH: 100%">
											<TR>
												<TD>
													<asp:xml id="XmlViewNonBillableISIN" runat="server" TransformSource="css/UpdateNonBillableISIN.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
								<TR>
									<TD align="right"><INPUT class="Inputbutton" id="cmdRelease" style="WIDTH: 81px; HEIGHT: 20px" disabled tabIndex="19"
											type="submit" onclick=" return IsSelected();" value="Release" name="cmdRelease" runat="server" accessKey="r">&nbsp;<INPUT class="Inputbutton" id="cmdCancel" style="WIDTH: 81px; HEIGHT: 20px" disabled tabIndex="20"
											type="submit" onclick=" return IsSelected();" value="Cancel" name="cmdCancel" runat="server" accessKey="a"></TD>
								</TR>
							</table>
						</TD>
					</TR>
				</table>
				<TABLE width="95%">
					<tr>
						<TD width="44%" vAlign="top"></TD>
						<TD width="2%" vAlign="top"></TD>
						<TD width="44%" vAlign="top"></TD>
					</tr>
					<tr>
						<td width="40%" vAlign="top">
						</td>
						<TD width="2%" vAlign="top">
						</TD>
						<TD width="50%" vAlign="top">
						</TD>
					</tr>
					<tr>
						<td></td>
						<TD></TD>
						<TD>
						</TD>
						<TD style="WIDTH: 371px; HEIGHT: 63px">
						</TD>
					</tr>
					<tr>
						<td style="WIDTH: 313px" align="right">&nbsp;
						</td>
						<TD style="WIDTH: 29px" align="right"></TD>
						<TD style="WIDTH: 393px" align="right">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 371px" align="right"></TD>
						<TD style="WIDTH: 2px" align="right"></TD>
					</tr>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="frmGenerateNotice.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmGenerateNotice" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FrmGenerateNotices</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/validations.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>		

	function body_onload()
	{					
		if(document.all("txtDueDate").value == "dd/mm/yyyy")
		 document.all("txtDueDate").value = document.all("hdnDefDueDate").value; 
		
				if(document.all("rdbAllClients").checked)
				{
				
					rdbAllClients_OnClick();
				}
				else if(document.all("rdbRangeOfClients").checked)
				{
					document.all("txtClientId").disabled=true;
					document.all("cmdSearchClientId").disabled=true;
					document.all("cmdAdd").disabled=true;
					document.all("cmdClear").disabled=true;
					document.all("txtFromClientId").disabled=false;
					document.all("txtToClientId").disabled=false;
					document.all("cmdClientIDFrom").disabled=false;
					document.all("cmdClientIDTo").disabled=false;
					document.getElementById("lstClientList").innerText="";
					document.all("txtClientId").value="";
				}
				else if(document.all("rdbSpecificClients").checked)
				{
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";
				document.all("txtClientId").disabled=false;
				document.all("cmdSearchClientId").disabled=false;
				document.all("cmdAdd").disabled=false;
				document.all("cmdClear").disabled=false;
				document.all("txtFromClientId").disabled=true;
				document.all("txtToClientId").disabled=true;
				document.all("cmdClientIDFrom").disabled=true;
				document.all("cmdClientIDTo").disabled=true;
				}
			
				if(document.all("rdbAllAmount").checked)	
				{
					rdbAllAmount_OnClick()
				}
				else if(document.all("rdbAmountGreater").checked || document.all("rdbAmountLess").checked)	
				{
					document.all("txtFromAmountRange").value="";
					document.all("txtToAmountRange").value="";
					document.all("txtAmountLessGreater").disabled=false;
					//document.all("txtAmountLessGreater").focus();
					document.all("txtFromAmountRange").disabled=true;
					document.all("txtToAmountRange").disabled=true;
				}
				else if(document.all("rdbAmountRange").checked)
				{	
					document.all("txtAmountLessGreater").value="";
					document.all("txtAmountLessGreater").disabled=true;
					document.all("txtFromAmountRange").disabled=false;
					//document.all("txtFromAmountRange").focus();
					document.all("txtToAmountRange").disabled=false;
				}
	
				if(document.all("rdbDaysAll").checked)	
				{
					rdbDaysAll_OnClick()
				}
				else if(document.all("rdbDaysGreater").checked || document.all("rdbDaysLess").checked)
				{
					document.all("txtFromDays").value="";
					document.all("txtToDays").value="";
					document.all("txtDaysLessGreater").disabled=false;
					//document.all("txtDaysLessGreater").focus();
					document.all("txtFromDays").disabled=true;
					document.all("txtToDays").disabled=true;
				}
				else if(document.all("rdbDaysRange").checked)	
				{
					document.all("txtDaysLessGreater").disabled=true;
					document.all("txtDaysLessGreater").value="";
					document.all("txtFromDays").disabled=false;
					//document.all("txtFromDays").focus();
					document.all("txtToDays").disabled=false;
				}
	}		
	
	function SelectAll()
	{		
		for (var i=0;i< document.all.length;i++)
		{			
			var e =document.all(i);
			if (e.name =='chkSelection')
			{					
			    e.checked = document.all("chkSelectAll").checked;
				SetThis(e);
			}
		}
	}
	
	function addhandlers(f)
		{
			
			/*var count  = document.all("lstClientList").length*1;				 
			for (var i=0 ; i<count ; i++ )
			{					
				document.all("lstClientList")[i].selected = true ;
			}
			*/
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];  
				if (e.name == "txtBranchCode" || e.name == "txtFromClientId" || e.name == "txtToClientId"
						||e.name == "txtClientId" ||e.name =="txtAmountLessGreater" ||e.name =="txtDaysLessGreater"
						||e.name == "txtFromAmountRange" ||e.name == "txtToAmountRange" ||e.name == "txtAmountRangeT"
						||e.name == "txtFromDays" ||e.name == "txtToDays")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				else if (e.name == "txtCriteriaDate" ||	e.name == "txtDueDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");			
				}
			
				else (e.name == "txtBankAcct")
				{        
					//e.onkeydown = new Function("eventHandler('STRING')");			
				}														
			}      
			return true ;
		}		
		function cmdSearchBranchCode_Onclick()
		{
			var retVal; 
			if(document.all("rdbChargeBranchwise").checked==true)
				retVal = window.showModalDialog("../Core/frameBankSearch.htm");			
			else
				retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm");			

			if (retVal 	!= null) 
			{ 
				document.all("txtBranchCode").value=retVal.BranchCode; 
			} 
				return;
		}
		function cmdClientIDFrom_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtFromClientId").value=retVal.ClientId;
		}
		function cmdClientIDTo_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtToClientId").value=retVal.ClientId;
		}
		function cmdSearchClientId_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientId").value=retVal.ClientId;
		}		
	function cmdView_Onclick()
	{	
		var sError = "";
		
							
		//Client Criteria ="R"
		if(document.all("rdbRangeOfClients").checked)
		{
			if(document.all("txtFromClientId").value.toString().trim() == "")
			{
				sError = sError + "From Client ID Required\n";
			}			
			if(document.all("txtToClientId").value.toString().trim() == "")
			{
				sError = sError + "To Client ID Required\n";
			}
			
			if(document.all("txtFromClientId").value.trim().length <8 && document.all("txtFromClientId").value.toString().trim() != "" )
			{
				sError = sError + "Enter 8 Digit From ClientId.\n";
			}
			if(document.all("txtToClientId").value.trim().length <8 && document.all("txtToClientId").value.toString().trim() != "")
			{
				sError = sError + "Enter 8 Digit To ClientId.\n";
			}
			
		}
		
		// Client Criteria = "S"
		if(document.all("rdbSpecificClients").checked)
		{	
			 if(document.all("lstClientList").innerText.trim() == "")
			 {
				sError = sError + "Clients are not available in list.\n";
			 }
			 else
			{
				var count  = document.all("lstClientList").length*1;				 
				for (var i=0 ; i<count ; i++ )
				{					
					document.all("lstClientList")[i].selected = true ;
				}
			}			
		}
		if(document.all("rdbAmountLess").checked)
		{
			if(document.all("txtAmountLessGreater").value.toString().trim() == "")
			{
				sError = sError + "Enter Outstanding Criteria Amount\n";
			}
		}
		if(document.all("rdbAmountRange").checked)
		{			
			if(document.all("txtFromAmountRange").value.length==0 || document.all("txtToAmountRange").value.length==0)
			{
				sError = sError + "Enter Range of Amount.\n";
			}

		}
		if(document.all("rdbDaysRange").checked)
		{
			if(document.all("txtFromDays").value.length==0 || document.all("txtToDays").value.length==0)
			{
				sError = sError + "Enter Range of Days.\n";
			}
		}
		if(document.all("rdbDaysLess").checked)
		{
			if(document.all("txtDaysLessGreater").value.toString().trim() == "")
			{
				sError = sError + "Enter Outstanding Criteria Days\n";
			}
		
		}
							
		if(document.all("txtCriteriaDate").value.trim() == "" ||document.all("txtCriteriaDate").value.trim() == "dd/mm/yyyy" )
			{
				sError = sError + "Enter Valid Notice Generation Criteria Date\n";
			}
			
			 
			if(document.all("rdbReminder").checked == false && document.all("txtDueDate").value.trim() == "dd/mm/yyyy")
			{
					sError = sError + "Enter Valid Due Date \n";
			}
		 if(document.all("txtDueDate").value.trim() != "dd/mm/yyyy" )
		 {	
		
			if(document.all("rdbReminder").checked != true)
			{
				var retValCompare = false; 
				var sToDate	 = document.all("hdnCurrentDate").value.trim();
				var sFromDate = document.all("txtDueDate").value.trim();
				retValCompare = compareDates(sToDate,sFromDate);
				if(!retValCompare)
				{				
					sError = sError + "Due Date cannot be less than Business Date \n";
				}				
			}
		}	
		if(sError != "")
		{
			alert(sError);
			return false;
		}
		else
		{				
			return true;
		}
	 
	}
		
		function cmdSubmit_OnClick()
		{
			var chkFlag = 0;
				for(var i = 0; i < document.getElementsByName("chkSelectclient").length; i++)
				{
					if(document.getElementsByName("chkSelection").item(i).checked)
					{
						chkFlag = 1;
						break;
					}		
				
				}
				
				if(chkFlag == 0)
				{
					alert("Select Client(s) to be generate notices.");
					return false;	
				}
				else
				{	
					return true; 
				}
		
		}
		
				
		function rdbAllAmount_OnClick()
		{
			document.all("txtAmountLessGreater").disabled=true;
			document.all("txtFromAmountRange").disabled=true;
			document.all("txtToAmountRange").disabled=true;
			document.all("txtAmountLessGreater").value = "";
			document.all("txtFromAmountRange").value = "";
			document.all("txtToAmountRange").value = "";
			
		}
		function rdbDaysAll_OnClick()
		{
			document.all("txtDaysLessGreater").disabled=true;
			document.all("txtFromDays").disabled=true;
			document.all("txtToDays").disabled=true;
			
			document.all("txtDaysLessGreater").value = "";
			document.all("txtFromDays").value = "";
			document.all("txtToDays").value = "";
		}
				
		function rdbAmountGreater_OnClick()
		{	
			document.all("txtAmountLessGreater").disabled=false;
			document.all("txtAmountLessGreater").focus();
			document.all("txtFromAmountRange").disabled=true;
			document.all("txtToAmountRange").disabled=true;
			
			document.all("txtAmountLessGreater").value = "";
			document.all("txtFromAmountRange").value = "";
			document.all("txtToAmountRange").value = "";
		}
		function rdbAmountLess_OnClick()
		{	
			document.all("txtAmountLessGreater").disabled=false;
			document.all("txtAmountLessGreater").focus();
			document.all("txtFromAmountRange").disabled=true;
			document.all("txtToAmountRange").disabled=true;
			
			document.all("txtAmountLessGreater").value = "";
			document.all("txtFromAmountRange").value = "";
			document.all("txtToAmountRange").value = "";
		}
		function rdbAmountRange_OnClick()
		{	
			document.all("txtAmountLessGreater").disabled=true;
			document.all("txtFromAmountRange").disabled=false;
			document.all("txtFromAmountRange").focus();
			document.all("txtToAmountRange").disabled=false;
			
			document.all("txtAmountLessGreater").value = "";
			document.all("txtFromAmountRange").value = "";
			document.all("txtToAmountRange").value = "";
		}
		
		function rdbDaysGreater_OnClick()
		{	
			document.all("txtDaysLessGreater").disabled=false;
			document.all("txtDaysLessGreater").focus();
			document.all("txtFromDays").disabled=true;
			document.all("txtToDays").disabled=true;
			document.all("txtDaysLessGreater").value = "";
			document.all("txtFromDays").value = "";
			document.all("txtToDays").value = "";
		}
		function rdbDaysLess_OnClick()
		{	
			document.all("txtDaysLessGreater").disabled=false;
			document.all("txtDaysLessGreater").focus();
			document.all("txtFromDays").disabled=true;
			document.all("txtToDays").disabled=true;
			document.all("txtDaysLessGreater").value = "";
			document.all("txtFromDays").value = "";
			document.all("txtToDays").value = "";
		}
		function rdbDaysRange_OnClick()
		{	
			document.all("txtDaysLessGreater").disabled=true;
			document.all("txtFromDays").disabled=false;
			document.all("txtFromDays").focus();
			document.all("txtToDays").disabled=false;
			
			document.all("txtDaysLessGreater").value = "";
			document.all("txtFromDays").value = "";
			document.all("txtToDays").value = "";
		}
		/*function rdbDaysRange_OnClick()
		{	
			document.all("txtDaysLessGreater").disabled=true;
			document.all("txtFromDays").disabled=false;
			document.all("txtToDays").disabled=false;
			
			document.all("txtDaysLessGreater").value = "";
			document.all("txtFromDays").value = "";
			document.all("txtToDays").value = "";
		}*/
		function rdbSpecificClients_OnClick()
		{
			document.all("txtClientId").disabled=false;
			document.all("cmdSearchClientId").disabled=false;
			document.all("cmdAdd").disabled=false;
			document.all("cmdClear").disabled=false;
			document.all("txtFromClientId").disabled=true;
			document.all("txtToClientId").disabled=true;
			document.all("cmdClientIDFrom").disabled=true;
			document.all("cmdClientIDTo").disabled=true;
			
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("lstClientList").innerText ="" ;
			document.all("txtClientId").value = "";
			
		}
		function rdbClientRange_OnClick()
		{
			document.all("txtClientId").disabled=true;
			document.all("cmdSearchClientId").disabled=true;
			document.all("cmdAdd").disabled=true;
			document.all("cmdClear").disabled=true;
			document.all("txtFromClientId").disabled=false;
			document.all("txtToClientId").disabled=false;
			document.all("cmdClientIDFrom").disabled=false;
			document.all("cmdClientIDTo").disabled=false;
			
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("lstClientList").innerText ="" ;
			document.all("txtClientId").value = "";
		}
		function rdbAllClients_OnClick()
		{
			document.all("txtClientId").disabled=true;
			document.all("cmdSearchClientId").disabled=true;
			document.all("cmdAdd").disabled=true;
			document.all("cmdClear").disabled=true;
			document.all("txtFromClientId").disabled=true;
			document.all("txtToClientId").disabled=true;
			document.all("cmdClientIDFrom").disabled=true;
			document.all("cmdClientIDTo").disabled=true;
			
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value = "";
			document.all("lstClientList").innerText ="" ;
			document.all("txtClientId").value = "";
		}
		
		function cmdClearFields_OnClick()
		{
			document.all("txtBranchCode").value ="";
			document.all("txtFromClientId").value ="";
			document.all("txtToClientId").value ="";
			document.all("txtBankAcct").value ="";
			document.all("txtClientId").value ="";
			document.all("txtRemarks").value="";
			document.all("txtDueDate").value="dd/mm/yyyy";
			//document.all("txtCriteriaDate").value = "dd/mm/yyyy";
			document.all("txtAmountLessGreater").value = "";
			document.all("txtFromAmountRange").value ="";
			document.all("txtToAmountRange").value ="";
			document.all("txtDaysLessGreater").value ="";
			document.all("txtFromDays").value ="";
			document.all("txtToDays").value ="";
			document.all("txtFromDays").disabled = true;
			document.all("txtToDays").disabled = true;
			document.all("txtDaysLessGreater").disabled = true;
			document.all("txtFromAmountRange").disabled = true;
			document.all("txtToAmountRange").disabled = true;
			document.all("txtAmountLessGreater").disabled = true;
			document.all("rdbChargeBranchwise").checked= true;
			document.all("txtDueDate").value = document.all("hdnDefDueDate").value;     
			
			
		}
		function cmdClear_OnClick()
		{
			 var list = document.getElementById("lstClientList");
			 
			 if(list.options.length == 0)
			 {
				alert("Clients are not available in list." );	
				return false;			
			 }
			 else
			 {				
				document.all("lstClientList").innerHTML="";	
			}
		}	
		
		function cmdBack_onClick()
		{
			cmdClearFields_OnClick();
		}
		function cmdAdd_OnClick()
		{
			if(document.all("txtClientId").value.trim() == "")
			{
				alert("Enter Client Id To Add It In List." );	
				document.getElementById("txtClientId").focus();	
				return false;			
			}
			else if(document.all("txtClientId").value.trim().length <8)
			{
				alert("Enter 8 Digits Client Id." );	
				document.getElementById("txtClientId").focus();	
				return false;
			}
			else
			{			
				var lstClient = document.all("lstClientList");
				var newoption; 
				
				if(lstClient.length >= 15)
				{
					alert("Can not add more clients to list, maximum 15 clients are allowed");
					return;
				}
				
				if(document.all("txtClientId").value != "" )
				{
					var bClientExists;
					for(var i = lstClient.length-1; i >= 0 ;--i)
					{
						if(lstClient[i].text == document.all("txtClientId").value)
						{
							bClientExists = true;						
						}				
					}
					if(!bClientExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = document.all("txtClientId").value;	
						newoption.value = document.all("txtClientId").value;	
						newoption.selected = true;		
						lstClient.add(newoption);
						document.getElementById("txtClientId").value= "" ;		
						document.getElementById("txtClientId").focus();	
					}
					else
					{
						alert("This Client Id already exist in list")
					}
				}
				
			}			
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="Form1" method="post" runat="server">
				<TABLE id="Table1" style="Z-INDEX: 101" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD><STRONG><span class="pageTitle" id="lblTitle">Generate Notices</span><INPUT id="hdnNoticeDays" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnNoticeDays"
									runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnDefDueDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDefDueDate"
									runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="hdnCurrentDate" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
									runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</FONT></FONT></STRONG>&nbsp;
						</TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR id="tblGenerateNotice" runat="server">
						<TD width="80%">
							<TABLE id="tblmain" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD vAlign="top">
											<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
												<TR>
													<TD>
														<FIELDSET style="WIDTH: 98%; HEIGHT: 35px"><LEGEND>Clients</LEGEND><INPUT id="rdbAllClients" onclick="rdbAllClients_OnClick();" tabIndex="1" type="radio"
																name="ClientCriteria" runat="server">&nbsp;All Clients&nbsp;<INPUT id="rdbRangeOfClients" onclick="rdbClientRange_OnClick();" tabIndex="2" type="radio"
																CHECKED name="ClientCriteria" runat="server">Range Of 
															Clients&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<INPUT id="rdbSpecificClients" onclick="rdbSpecificClients_OnClick();" tabIndex="3" type="radio"
																name="ClientCriteria" runat="server">Specific Clients
														</FIELDSET>
														<TABLE id="Table5" cellSpacing="0" cellPadding="0" border="0">
															<TR>
																<TD>Branch Type
																</TD>
																<TD><INPUT id="rdbDPBranchwise" onclick="" tabIndex="4" type="radio" name="BranchType" runat="server">
																	Financial Detail-wise&nbsp; <INPUT id="rdbChargeBranchwise" onclick="" tabIndex="5" type="radio" CHECKED value="rdbChargeBranchwise"
																		name="BranchType" runat="server">Billing Detail-wise&nbsp;&nbsp; Branch <INPUT class="InputText" id="txtBranchCode" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="6"
																		type="text" maxLength="6" size="13" name="txtBranchCode" runat="server" WIDTH="137" Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranchCode" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranchCode_Onclick();"
																		tabIndex="7" type="button" value="..." name="cmdSearchBranchCode" runat="server">
																</TD>
															</TR>
															<TR>
																<TD>Client Id From</TD>
																<TD><INPUT class="InputText" id="txtFromClientId" style="WIDTH: 111px; HEIGHT: 20px" tabIndex="8"
																		type="text" maxLength="8" onchange="CopyTo(this.value,'txtToClientId');" size="13"
																		name="txtFromClientId" runat="server" WIDTH="271px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
																		tabIndex="9" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON>
																	&nbsp; To <INPUT class="InputText" id="txtToClientId" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="10"
																		type="text" maxLength="8" size="10" name="txtToClientId" runat="server" WIDTH="271px" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
																		tabIndex="11" name="cmdClientIDTo" type="button" runat="server" value="...">...</BUTTON></TD>
															</TR>
															<TR>
																<TD>Bank Acct</TD>
																<TD><INPUT class="InputText" id="txtBankAcct" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="12"
																		type="text" maxLength="16" size="13" name="txtBankAcct" runat="server" WIDTH="271px"
																		Height="20px"></TD>
															</TR>
														</TABLE>
													</TD>
												</TR>
												<TR>
													<TD style="HEIGHT: 173px">
														<FIELDSET style="WIDTH: 29%; HEIGHT: 168px" align="top"><LEGEND>Notice Type</LEGEND>
															<TABLE id="Table8" cellSpacing="0" cellPadding="0" width="100%" border="0">
																<TR>
																	<TD style="HEIGHT: 5px"><INPUT id="rdbReminder" onclick="" tabIndex="13" type="radio" CHECKED value="Radio1" name="NoticeType"
																			runat="server">&nbsp;Reminder Notice
																	</TD>
																</TR>
																<TR>
																	<TD>
																		<P><INPUT id="rdbFreeze" onclick="" tabIndex="14" type="radio" value="Radio2" name="NoticeType"
																				runat="server"> Freeze Notice&nbsp;&nbsp; &nbsp;
																		</P>
																	</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbClosure" onclick="" tabIndex="15" type="radio" value="Radio4" name="NoticeType"
																			runat="server">&nbsp;Closure Notices to Clients without Holding
																	</TD>
																</TR>
																<TR>
																	<TD style="HEIGHT: 22px"><INPUT id="rdbAny" onclick="" tabIndex="16" type="radio" value="Radio3" name="NoticeType"
																			runat="server">&nbsp;Any</TD>
																</TR>
															</TABLE>
														</FIELDSET>
														<FIELDSET style="WIDTH: 29%; HEIGHT: 168px"><LEGEND>Amount</LEGEND>
															<TABLE id="Table6" cellSpacing="0" cellPadding="0" width="100%" border="0">
																<TR>
																	<TD><asp:checkbox id="chkInclDormatBillAmt" Text="Including Dormant Bill Amount" Checked ="True" Enabled="True" Runat="server"></asp:checkbox></TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbAllAmount" onclick="rdbAllAmount_OnClick();" tabIndex="17" type="radio" CHECKED
																			name="AmountCriteria" runat="server">All
																	</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbAmountGreater" onclick="rdbAmountGreater_OnClick();" tabIndex="18" type="radio"
																			name="AmountCriteria" runat="server">Greater than and equal
																	</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbAmountLess" onclick="rdbAmountLess_OnClick();" tabIndex="19" type="radio"
																			name="AmountCriteria" runat="server">Less than and equal
																	</TD>
																</TR>
																<TR>
																	<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtAmountLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="20"
																			type="text" maxLength="8" size="13" name="txtAmountLessGreater" runat="server" WIDTH="271px" Height="20px"></TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbAmountRange" onclick="rdbAmountRange_OnClick();" tabIndex="21" type="radio"
																			name="AmountCriteria" runat="server">Within Range
																	</TD>
																</TR>
																<TR>
																	<TD align="right">From <INPUT class="InputText" id="txtFromAmountRange" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="22"
																			type="text" maxLength="8" size="13" name="txtFromAmountRange" runat="server" WIDTH="271px" Height="20px"></TD>
																</TR>
																<TR>
																	<TD align="right">To&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputText" id="txtToAmountRange" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="23"
																			type="text" maxLength="8" size="13" name="txtToAmountRange" runat="server" WIDTH="271px" Height="20px"></TD>
																</TR>
															</TABLE>
														</FIELDSET>
														<FIELDSET style="WIDTH: 31.76%; HEIGHT: 168px" align="top"><LEGEND>Days</LEGEND>
															<TABLE id="Table7" cellSpacing="0" cellPadding="0" border="0">
																<TR>
																	<TD><INPUT id="rdbDaysAll" onclick="rdbDaysAll_OnClick();" tabIndex="24" type="radio" CHECKED
																			name="DaysCriteria" runat="server">All
																	</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbDaysGreater" onclick="rdbDaysGreater_OnClick();" tabIndex="25" type="radio"
																			name="DaysCriteria" runat="server">Greater than and equal
																	</TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbDaysLess" onclick="rdbDaysLess_OnClick();" tabIndex="26" type="radio" name="DaysCriteria"
																			runat="server">Less than and equal
																	</TD>
																</TR>
																<TR>
																	<TD align="right"><INPUT class="InputText" id="txtDaysLessGreater" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="27"
																			type="text" maxLength="4" size="13" name="txtDaysLessGreater" runat="server" WIDTH="271px" Height="20px"></TD>
																</TR>
																<TR>
																	<TD><INPUT id="rdbDaysRange" onclick="rdbDaysRange_OnClick();" tabIndex="28" type="radio" name="DaysCriteria"
																			runat="server">Within Range
																	</TD>
																</TR>
																<TR>
																	<TD align="right">From <INPUT class="InputText" id="txtFromDays" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="29"
																			type="text" maxLength="4" size="13" name="txtFromDays" runat="server" WIDTH="271px" Height="20px"></TD>
																</TR>
																<TR>
																	<TD align="right">To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT class="InputText" id="txtToDays" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="30"
																			type="text" maxLength="4" size="13" name="txtToDays" runat="server" WIDTH="271px" Height="20px"></TD>
																</TR>
															</TABLE>
														</FIELDSET>
													</TD>
												</TR>
											</TABLE>
										</TD>
										<TD vAlign="top">
											<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="100%" border="0">
												<TR>
													<TD style="HEIGHT: 113px"><SELECT id="lstClientList" style="WIDTH: 150px; HEIGHT: 152px" tabIndex="0" multiple size="9"
															name="lstClientList" runat="server"></SELECT></TD>
												</TR>
												<TR>
													<TD>Client Id <INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="31"
															type="text" maxLength="8" size="10" name="txtClientId" runat="server" WIDTH="271px" Height="20px">&nbsp;<INPUT class="inputbutton" id="cmdSearchClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientId_Onclick();"
															tabIndex="32" type="button" value="..." name="cmdSearchClientId" runat="server"></TD>
												</TR>
												<TR>
													<TD>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputButton" id="cmdAdd" style="WIDTH: 72px; HEIGHT: 20px" onclick="return cmdAdd_OnClick();"
															tabIndex="33" type="button" value="Add" name="cmdAdd" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 72px; HEIGHT: 20px" accessKey="N"
															onclick="return cmdClear_OnClick();" tabIndex="34" type="button" value="Clear List" name="cmdClear" runat="server"></TD>
												</TR>
												<TR>
													<TD>Outstanding Details As On</TD>
												</TR>
												<TR>
													<TD><asp:label id="lblOSDate" runat="server" Height="12px" Width="88px"></asp:label></TD>
												</TR>
												<TR>
													<TD>&nbsp;</TD>
												</TR>
												<TR>
													<TD></TD>
												</TR>
												<TR>
													<TD>Do not send&nbsp;notice to clients<br>
														if any notice is sent&nbsp; to them<br>
														after date <INPUT class="InputText" id="txtCriteriaDate" style="WIDTH: 84px; HEIGHT: 20px" tabIndex="35"
															type="text" maxLength="10" size="12" name="txtCriteriaDate" runat="server" Height="20px"><FONT color="red">*</FONT>
													</TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
									<TR>
										<TD style="WIDTH: 561px" colSpan="1">
											<TABLE id="Table3" cellSpacing="0" cellPadding="0" border="0">
												<TR>
													<TD style="HEIGHT: 11px" colSpan="2">Details For Freeze Or Closure Notices</TD>
												</TR>
												<TR>
													<TD>Remarks&nbsp;
													</TD>
													<TD><INPUT class="InputText" id="txtRemarks" style="WIDTH: 392px; HEIGHT: 20px" tabIndex="36"
															type="text" maxLength="50" size="60" name="txtRemarks" runat="server" WIDTH="271px"
															Height="20px"></TD>
												</TR>
												<TR>
													<TD>Due Date
													</TD>
													<TD><INPUT class="InputText" id="txtDueDate" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="37"
															type="text" maxLength="10" size="9" name="txtDueDate" runat="server" WIDTH="271px"
															Height="20px"><FONT color="red">*</FONT></TD>
												</TR>
											</TABLE>
										</TD>
										<TD vAlign="bottom" align="right">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 72px; HEIGHT: 20px" onclick="return cmdView_Onclick();"
												tabIndex="38" type="submit" value="View" name="cmdView" runat="server"> <INPUT class="InputButton" id="cmdClose" style="WIDTH: 72px; HEIGHT: 20px" onclick="return cmdClearFields_OnClick();"
												tabIndex="39" type="button" value="Clear" name="cmdClose" runat="server"></TD>
									</TR>
								</TBODY>
							</TABLE>
						</TD>
					</TR>
					<TR id="tblSetNoticeType" runat="server">
						<TD vAlign="top" align="left">
							<table width="90%" align="center" border="1">
								<TR>
									<TD align="center"><asp:label id="Label1" runat="server" Width="344px" Font-Size="X-Small" Font-Bold="True" CssClass="pageTitle">Notice Type Selection For Clients</asp:label></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 22px"><asp:button id="cmdFirst" tabIndex="40" runat="server" Height="20px" Width="20px" CssClass="InputButton"
											Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="," tabIndex="41" runat="server" Height="20px" Width="20px"
											CssClass="Inputbutton" Text="<" CausesValidation="False"></asp:button>&nbsp;Page
										<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
										<asp:button id="cmdNext" accessKey="." tabIndex="42" runat="server" Height="20px" Width="20px"
											CssClass="Inputbutton" Text=">" CausesValidation="False"></asp:button><asp:button id="cmdLast" accessKey="]" tabIndex="43" runat="server" Height="20px" Width="20px"
											CssClass="InputButton" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;
										<asp:label id="lblReocrds" runat="server" Width="264px"></asp:label>&nbsp;&nbsp;&nbsp;&nbsp;</TD>
								</TR>
								<TR>
									<TD><asp:xml id="XmlSetNoticeType" runat="server" DocumentSource="" TransformSource="css/SetNoticeTypeToClient.xslt"></asp:xml></TD>
								</TR>
								<TR>
									<TD>
										<TABLE id="pnlSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid; HEIGHT: 44px"
											cellSpacing="0" cellPadding="0" width="100%" border="1" runat="server">
											<TR>
												<TD align="right"><INPUT class="inputbutton" id="cmdBack" style="WIDTH: 80px; HEIGHT: 20px" accessKey="B"
														onclick="cmdBack_onClick();" tabIndex="44" type="submit" value="Back" name="cmdBack" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSubmit" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
														onclick="return cmdSubmit_OnClick();" tabIndex="45" type="submit" value="Submit" name="cmdSubmit" runat="server">
												</TD>
											</TR>
											<TR>
												<TD><asp:label id="lblNoticeType" runat="server" Width="736px"></asp:label></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</table>
							<INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server">&nbsp;<INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server">&nbsp;<INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server">&nbsp;<INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="70" name="hdnLinesPerPage" runat="server">&nbsp;<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server">&nbsp;<INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server">&nbsp;<INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnBottomMargin" runat="server">&nbsp;<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server">&nbsp;<INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUserId"
								runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnRightMargin" runat="server">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

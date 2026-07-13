<%@ Page language="c#" Codebehind="View_Adhoc_Charge_Transactions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.View_Adhoc_Charge_Transactions" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>View_Adhoc_Charge_Transactions</title>
		<meta name="vs_snapToGrid" content="False">
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
				
		function cmdSearchClientID_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtClientID").value=retVal.ClientId.substring(8,16);
			document.all("txtName").value=retVal.FirstHolderName;
			
		}
		
		function cmdClientID_Onclick()
		{
		    var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtSrchCliID").value=retVal.ClientId.substring(8,16);
		}
		
		function cmdDelete_OnClick()
		{
		 if(document.all("hdnRecord_ID").value=="")
		   alert("Please Select Record For Deletion");	
		}
		
		function cmdUpdate_OnClick()
		{
		  if(document.all("hdnRecord_ID").value=="")
		     alert("Please Select Record For Updation");
		   
			var sErrors="";
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText; 
			var bookingdate=document.all("txtBookingDate").value;
			
			if(document.all("txtClientID").value=="")
			{
				sErrors+="Enter Valid Client ID"+"\n"; 
			}		 
			
			if(bookingdate=="dd/mm/yyyy")
			{
				sErrors+="Enter Valid Booking Date."+"\n"; 
			}
			
			if(bookingdate!="dd/mm/yyyy")
			{
				if(!ValidateDate(bookingdate))
				{
  				sErrors+= "Invalid Bokking Date." +"\n";
				}		
				if(!compareDates(businessdate,bookingdate))
				{
				//sErrors+= " Booking Date Must be Greater than Business Date"+"\n";			
				}
			}
			if(document.all("txtMktType").value=="")
			{
				//sErrors+="Enter Valid Market Type"+"\n"; 
			}
			 
			if(sErrors=="")
			return true;
			else
			{
				alert(sErrors);
				return false;
			}
		 	
		}
		
		function cmdSave_OnClick()
		{
		 var sErrors="";
		 var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText; 
		 var bookingdate=document.all("txtBookingDate").value;
		
		 if(document.all("txtClientID").value=="")
		 {
		  sErrors+="Enter Valid Client ID"+"\n"; 
		 }	
		 if(document.all("txtsettFees").value=="")
		 {
		  sErrors+="Settlement Fees should not be blank."+"\n"; 
		 }		
		 
		 if(bookingdate=="dd/mm/yyyy")
			{
				sErrors+="Enter Valid Booking Date."+"\n"; 
			}
			
		 if(bookingdate!="dd/mm/yyyy")
		 {
			if(!ValidateDate(bookingdate))
			{
  			sErrors+= "Invalid Booking Date." +"\n";
			}		
			if(!compareDates(businessdate,bookingdate))
			{
			  //sErrors+= " Booking Date Must be Greater than Business Date"+"\n";			
			}
		 }
		 if(document.all("txtMktType").value=="")
		 {
		   //sErrors+="Enter Valid Market Type"+"\n"; 
		 }
		 
		 if(sErrors=="")
		  return true;
		 else
		 {
			alert(sErrors);
			return false;
		 }
		  
		}
		function cmdClose_onclick()
		{
			document.all("lstSrchChargeType").selectedIndex=0;
			document.all("lstStatus").selectedIndex=0;
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			
			document.all("txtSrchCliID").value="";
		}
		function cmdNew_Click()
		{
			document.all("cmdUpdate").disabled=true;
			document.all("cmdDelete").disabled=true;
			document.all("cmdSave").disabled=false;
			document.all("cmdAuthorise").disabled=true;
					
			document.all("lstChargeInfo").selectedIndex=0;
			document.all("txtClientID").value="";
			document.all("txtName").value="";
			document.all("txtISIN").value="";
			document.all("txtISINDesc").value="";
			document.all("txtQuanity").value="";
			document.all("txtBookingDate").value="dd/mm/yyyy";
			document.all("txtMktType").value="";
			document.all("txtsettFees").value="";
			document.all("txtClientID").focus();
		}
		
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{		
			
				document.all("txtISIN").value=retVal.Isin;
				document.all("txtISINDesc").value = retVal.CompanyName+" ("+retVal.IsinShortName+")";
			
				
			}
			return;
		}
		
		function body_Onload()
		{			
			var windowName = window.name;
			InitializeMenuArea();	
			addhandlers(document.all);				
		}
		
		
		function addhandlers(f)
		{
		for(var i = 0; i < f.length; i++){
			var e = f[i];      
	           
			if (e.name == "txtClientID" || e.name == "txtSrchCliID" || e.name == "txtQuanity" || e.name == "txtsettFees" || e.name == "txtMktType" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}

			else if ( e.name == "txtName"  )
			{        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
			}
			else if ( e.name == "txtISIN")
			{        
				e.onkeypress = new Function ("eventHandler('ISIN')") ;	
			}
			else if (e.name == "txtBookingDate" || e.name == "txtFromDate" ||e.name == "txtToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");			
			}         
				
			}      
			return true ;
		}
		
		function lstChargeInfo_onChange()
		{
		document.all("hdnCharge").value=document.all("lstChargeInfo").value;
		}

		function lstSrchChargeType_OnChange()
		{
		document.all("hdnSrchCharge").value=document.all("lstSrchChargeType").value;
		 
		}
		
		function cmdAuthorise_OnClick()
		{			
			if(document.all("hdnEntryBy").value == document.all("hdnUserId").value)
			{
				alert("Maker and Checker are same. \nUser can't authorize the entry made by himself.");
				return false;
			}
			else
			   return true;			
		}
		function txtClientId_onChange()
		{
	
			document.all("txtName").value="";
			var sClientId=document.all("txtClientID").value;
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',sClientId,'txtName,null,null');
	
		}
		function CmdSearch()
        {
      		var bDateFilter=true; 
			var fromDate = document.all("txtFromDate").value ;
			var toDate  = document.all("txtToDate").value ;
			
			if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
			{
				
				return true;
			} 
			if(fromDate == "dd/mm/yyyy" &&  toDate !="dd/mm/yyyy" )
			{
				alert("Incorrect From date ");
				return (false);
			}
			if(fromDate != "dd/mm/yyyy" &&  toDate =="dd/mm/yyyy" )
			{
				alert("Incorrect To date ");
				return (false);
			}
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect From date ");
					return (false);
				}
			}
			else
			{
				bDateFilter=false;				
			}

			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect To date");
					return (false);	
				}
			}
			else
			{
				bDateFilter=false;				
			}
			
			if(bDateFilter)
			{		
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than From date");
					return(false);
				}
				else
				{
					
					return true;
				}
				
			}
	    }
		</script>
	</HEAD>
	<body onload="body_Onload();">
		<DIV></DIV>
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 90%; VISIBILITY: visible; TOP: 10px; LEFT: 48px">
			<form id="View_Adhoc_Charges" method="post" runat="server">
				<table width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Height="4px" Width="220px" Font-Size="X-Small"
								Font-Bold="True">Ad-hoc Charge Details</asp:label><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</table>
				<TABLE id="MainPanel" border="0" cellSpacing="1" cellPadding="1" width="100%">
					<tr>
						<td vAlign="top" align="left">
							<table width="100%">
								<TR>
									<TD><STRONG></STRONG></TD>
									<TD><STRONG></STRONG></TD>
								</TR>
								<tr>
									<td vAlign="top" width="35%" align="left">
										<table style="BORDER-BOTTOM: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 291px; HEIGHT: 96px; BORDER-TOP: white 1px solid; BORDER-RIGHT: white 1px solid"
											id="tblSearch" border="0" width="291">
											<tr>
												<td vAlign="top">Charge Type</td>
												<td vAlign="top" colSpan="4"><SELECT style="WIDTH: 151px" id="lstSrchChargeType" onchange="lstSrchChargeType_OnChange();"
														name="lstSrchChargeType" runat="server"></SELECT></td>
											</tr>
											<TR>
												<TD vAlign="top">Date From</TD>
												<TD vAlign="top" colSpan="4"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtFromDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtFromDate" runat="server">&nbsp; To&nbsp;<INPUT style="WIDTH: 81px; HEIGHT: 20px" id="txtToDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtToDate" runat="server"></TD>
											</TR>
											<tr>
												<td vAlign="top">Client ID</td>
												<td vAlign="top" colSpan="5"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtSrchDP" class="InputText" readOnly maxLength="8"
														size="4" name="txtSrchDP" runat="server">&nbsp;<INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtSrchCliID" class="inputtext" onchange="addZerosToLeft(this);"
														maxLength="8" size="10" name="txtSrchCliID" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSrchCliID" class="InputButton" onclick="cmdClientID_Onclick();"
														name="cmdSrchCliID" value="...">...</BUTTON></td>
											</tr>
											<TR>
												<TD style="HEIGHT: 24px">Status
												</TD>
												<TD style="HEIGHT: 13px" vAlign="top"><SELECT style="WIDTH: 150px" id="lstStatus" name="lstStatus" runat="server">
														<option selected>All</option>
														<option>Capture</option>
														<option>Released</option>
													</SELECT></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD colSpan="4" align="right"><INPUT style="WIDTH: 13px; HEIGHT: 16px" id="hdnUserId" size="1" type="hidden" name="hdnUserId"
														runat="server"></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD vAlign="top" colSpan="4" align="left"><INPUT accessKey="E" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSearch" class="Inputbutton"
														onclick="return CmdSearch();" value="Search" type="submit" name="cmdSearch" runat="server">&nbsp;<INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClose" class="Inputbutton"
														onclick="cmdClose_onclick();" value="Clear" type="button" name="cmdClose"></TD>
											</TR>
										</table>
									</td>
									<td vAlign="top" align="left">
										<TABLE style="BORDER-BOTTOM: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 555px; HEIGHT: 153px; BORDER-TOP: white 1px solid; BORDER-RIGHT: white 1px solid"
											id="tblNewEntry">
											<TR>
												<TD width="20%">Charge Type</TD>
												<TD width="30%"><SELECT style="WIDTH: 151px" id="lstChargeInfo" onchange="lstChargeInfo_onChange();" name="lstChargeInfo"
														runat="server"></SELECT></TD>
												<TD width="20%"></TD>
												<TD width="20%"></TD>
											</TR>
											<TR>
												<TD>Client ID</TD>
												<TD><INPUT style="WIDTH: 61px; HEIGHT: 20px" id="txtDpId" class="InputText" maxLength="8" size="4"
														name="Text8" runat="server">&nbsp;<INPUT style="WIDTH: 61px; HEIGHT: 20px" id="txtClientID" class="inputtext" onchange="txtClientId_onChange();addZerosToLeft(this);"
														maxLength="8" size="10" name="txtClientID" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdClientID" class="InputButton" onclick="cmdSearchClientID_Onclick();"
														name="cmd" value="...">...</BUTTON><FONT color="red">*</FONT></TD>
												<TD colSpan="2"><INPUT style="WIDTH: 211px; HEIGHT: 20px" id="txtName" class="InputText" tabIndex="-1"
														readOnly size="19" height="20" name="txtName" runat="server"></TD>
											</TR>
											<TR>
												<TD>Sett Fees</TD>
												<TD><INPUT style="WIDTH: 125px; HEIGHT: 20px" id="txtsettFees" class="InputText" maxLength="9"
														width="80" size="14" height="20" name="txtsettFees" runat="server">&nbsp;<FONT color="red">*</FONT>
												</TD>
												<TD width="23%">Booking Date</TD>
												<TD><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtBookingDate" class="InputText" value="dd/mm/yyyy"
														maxLength="10" size="8" name="txtBookingDate" runat="server"><FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD>Quantity</TD>
												<TD><INPUT style="WIDTH: 125px; HEIGHT: 20px" id="txtQuanity" class="InputText" maxLength="9"
														width="80" size="14" height="20" name="txtQuanity" runat="server"> &nbsp;</TD>
												<TD>Market&nbsp;Type
												</TD>
												<TD style="HEIGHT: 20px"><INPUT style="WIDTH: 75px; HEIGHT: 20px" id="txtMktType" class="InputText" maxLength="2"
														width="134" size="8" height="20" name="txtMktType" runat="server"></TD>
											</TR>
											<TR>
												<TD>ISIN</TD>
												<TD><INPUT style="WIDTH: 125px; HEIGHT: 20px" id="txtISIN" class="InputText" maxLength="12"
														width="80" size="14" height="20" name="txtISIN" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdISIN" class="InputButton" onclick="cmdSearchISIN_Onclick();"
														name="cmd" value="...">...</BUTTON></TD>
												<TD colSpan="2"><INPUT style="WIDTH: 211px; HEIGHT: 20px" id="txtISINDesc" class="InputText" tabIndex="-1"
														readOnly width="273" size="24" height="20" name="txtISINDesc" runat="server"></TD>
											</TR>
											<TR>
												<TD>&nbsp;<INPUT style="WIDTH: 13px; HEIGHT: 16px" id="hdnRecord_ID" size="1" type="hidden" name="hdnRecord_ID"
														runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 16px" id="hdnCharge" value="ALL" size="1" type="hidden"
														name="hdnCharge" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 16px" id="hdnSrchCharge" size="1" type="hidden" name="hdnSrchCharge"
														runat="server"></TD>
												<TD><INPUT style="WIDTH: 13px; HEIGHT: 16px" id="hdnEntryBy" size="1" type="hidden" name="hdnEntryBy"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD vAlign="top" colSpan="3" align="left"><INPUT accessKey="N" style="WIDTH: 80px; HEIGHT: 20px" id="cmdNew" class="inputbutton"
														onclick="cmdNew_Click();" value="New" type="button" name="cmdNew" runat="server">&nbsp;<INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSave" class="InputButton"
														onclick="return cmdSave_OnClick();" value="Save" type="submit" name="cmdSave" runat="server">&nbsp;<INPUT accessKey="U" style="WIDTH: 80px; HEIGHT: 20px" id="cmdUpdate" class="inputbutton"
														disabled onclick="return cmdUpdate_OnClick();" value="Update" type="submit" name="Submit1" runat="server">&nbsp;<INPUT accessKey="D" style="WIDTH: 80px; HEIGHT: 20px" id="cmdDelete" class="inputbutton"
														disabled onclick="return cmdDelete_OnClick();" value="Delete" type="submit" name="cmdDelete" runat="server">&nbsp;<INPUT accessKey="A" style="WIDTH: 80px; HEIGHT: 20px" id="cmdAuthorise" class="inputbutton"
														disabled onclick="return cmdAuthorise_OnClick();" value="Authorise" type="submit" name="cmdAuthorise" runat="server"></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</TABLE>
				<table id="tblGridDisplay" width="100%" runat="server">
					<tr>
						<td>
							<asp:button accessKey="[" id="cmdFirst" runat="server" CssClass="InputButton" Height="20px"
								Width="20px" Text="<<"></asp:button>&nbsp;
							<asp:button accessKey="," id="cmdPrev" runat="server" CssClass="InputButton" Height="20px" Width="20px"
								Text="<"></asp:button>&nbsp; Page
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button accessKey="." id="cmdNext" runat="server" CssClass="InputButton" Height="20px" Width="20px"
								Text=">"></asp:button>&nbsp;
							<asp:button accessKey="]" id="cmdLast" runat="server" CssClass="InputButton" Height="20px" Width="20px"
								Text=">>"></asp:button>&nbsp;
						</td>
					</tr>
					<TR>
						<TD>
							<DIV style="WIDTH: 100%; HEIGHT: 200px; OVERFLOW: auto" id="divResult"><asp:xml id="XmlViewAdhocCharges" runat="server" TransformSource="css/View_Adhoc_Charges_Transactions.xslt"></asp:xml></DIV>
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="frmHelpListLadsAcct.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmHelpListLadsAcct" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmViewLoanRequests</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		var branchCode="";
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
		        
				 if (	e.name == "txtSearchOutstandingFrom"  ||
						e.name == "txtSearchOutstandingTo"  ||
						e.name == "txtSearchCurrentLimitFrom"  ||
						e.name == "txtSearchCurrentLimitTo"  
						)
				{        
					e.onkeypress = new Function ("eventHandler('AMOUNT','.')") ;	
					continue;
				}
				else if (e.name == "txtSearchEntryOnFrom" ||
						 e.name == "txtSearchEntryOnTo") 
				{   
					
					e.onkeydown = new Function("date_onkeydown();");		
					continue;
				} 
				else if (
						e.name == "txtSearchBranch" ||
						e.name == "txtSearchClientIDFrom" ||
						e.name == "txtSearchClientIDTo"  ||
						e.name == "txtSearchLADSAcctIDFrom1" ||
						e.name == "txtSearchLADSAcctIDTo1"  
						)
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','.')") ;	
					continue;
				}
				else if ( e.name == "txtSearchDPID" )
				{        
					e.onkeypress = new Function ("eventHandler('CMBPID','.')") ;	
					continue;
				}
			}               
				return true ;
		      
		      
		}
		
			function ValidateFilter()
			{
				var sErrors="";
				var FromDate = document.all("txtSearchEntryOnFrom").value;
				var ToDate = document.all("txtSearchEntryOnTo").value;
				
				if(!ValidateDate(FromDate))
				{
					sErrors = sErrors +"<LI> Invalid From Date";
				}
							
				if(!ValidateDate(ToDate))
				{
					sErrors = sErrors +"<LI>  Invalid To Date";
				}
				if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(FromDate,ToDate))
					{
						sErrors = sErrors +"<LI> To Date Must be Greater than From Date";
					
					}
					
				}
				var FClientId;
				var TClientId;
				
				FClientId= document.all("txtSearchClientIDFrom").value;
				TClientId = document.all("txtSearchClientIDTo").value;
				if(FClientId.length ==0 && TClientId.length != 0)
				{
					
					sErrors = sErrors + "<LI> From ClientId Missing";
				}
				if(TClientId.length ==0 && FClientId.length != 0)
				{
					
					sErrors = sErrors + "<LI> To ClientId Missing";
				}
				if (FClientId != "" && TClientId != "" )
				{
					if(FClientId > TClientId )
					{
						sErrors = sErrors + "<LI> From ClientId cannot be greater than To ClientId";
					}
				}	
				
				if(sErrors=="")
				{
					return true;
				}
				else
				{
					alert(sErrors);
					return false;			
				}
				
			}
			
		function cmdClear_onClick()
		{
			document.all("txtSearchBranch").value = "";
			document.all("txtSearchDPID").value = "";
			document.all("txtSearchAcctName").value = "";
			document.all("txtSearchODBankAC").value = "";
			document.all("txtSearchLADSAcctIDFrom1").value = "";
			document.all("txtSearchLADSAcctIDTo1").value = "";
			document.all("txtSearchClientIDFrom").value = "";
			document.all("txtSearchClientIDTo").value = "";
			document.all("txtSearchEntryOnFrom").value = "dd/mm/yyyy";
			document.all("txtSearchEntryOnTo").value = "dd/mm/yyyy";
			document.all("txtSearchOutstandingFrom").value = "";
			document.all("txtSearchOutstandingTo").value = "";
			document.all("txtSearchCurrentLimitFrom").value = "";
			document.all("txtSearchCurrentLimitTo").value = "";
			document.all("lstSearchStatus").selectedIndex = 0;
			
			
		}
		function body_onLoad()
			{
			
				addhandlers(document.all);
				var oArgrequest = window.dialogArguments;	
				if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				{			
					branchCode=oArgrequest.BranchCode;
				}
			
				try
				{
					BranchCodeLen = branchCode.length;
					if(BranchCodeLen == 6)
					{
						SearchLADSAcctIDFrom = branchCode.substring(BranchCodeLen-3, BranchCodeLen );
						document.all("txtSearchLADSAcctIDFrom").value = "L801"+SearchLADSAcctIDFrom;
						document.all("txtSearchLADSAcctIDTo").value = "L801"+SearchLADSAcctIDFrom;
						if(SearchLADSAcctIDFrom != 000)
						{
						document.all("txtSearchLADSAcctIDFrom").readOnly = true;
						document.all("txtSearchLADSAcctIDTo").readOnly = true;
						}
					}
				}
				catch(e)
				{
				}
			}
		</script>
	</HEAD>
	<body onload="body_onLoad();document.all('HideRow').style.display='none'">
		<form id="Form1" method="post" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
							Width="413px">LADS Account Management</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="cslmsg" EnableViewState="False" WIDTH="526px"
							ForeColor="#C00000"></asp:label></td>
				</tr>
				<tr>
					<td>
						<TABLE id="Table1" style="WIDTH: 100%">
							<TR>
								<TD>Branch</TD>
								<TD style="WIDTH: 132px"><INPUT class="inputtext" id="txtSearchBranch" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="6" size="18" name="Text2" runat="server"></TD>
								<TD>LADS Acct ID From</TD>
								<TD><INPUT class="inputtext" id="txtSearchLADSAcctIDFrom" style="WIDTH: 52px; HEIGHT: 20px"
										type="text" maxLength="14" size="3" name="txtSearchLADSAcctIDFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLADSAcctIDFrom1" style="WIDTH: 55px; HEIGHT: 20px"
										type="text" maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLADSAcctIDTo1');document.all('txtSearchLADSAcctIDTo1').focus();" size="3" name="txtSearchLADSAcctIDFrom1"
										runat="server"> To<INPUT class="inputtext" id="txtSearchLADSAcctIDTo" style="WIDTH: 52px; HEIGHT: 20px" type="text"
										maxLength="14" size="2" name="txtSearchLADSAcctIDTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLADSAcctIDTo1" style="WIDTH: 55px; HEIGHT: 20px"
										type="text" maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLADSAcctIDTo1');" size="3" name="txtSearchLADSAcctIDTo1" runat="server"></TD>
							</TR>
							<TR>
								<TD>DP ID</TD>
								<TD style="WIDTH: 132px"><INPUT class="inputtext" id="txtSearchDPID" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="8" size="18" name="Text2" runat="server"></TD>
								<TD style="WIDTH: 112px; HEIGHT: 23px">Client ID From</TD>
								<TD><INPUT class="inputtext" id="txtSearchClientIDFrom" style="WIDTH: 111px; HEIGHT: 20px"
										type="text" maxLength="8" size="19" name="Text2" runat="server"> &nbsp;To<INPUT class="inputtext" id="txtSearchClientIDTo" style="WIDTH: 111px; HEIGHT: 20px" type="text"
										maxLength="8" size="18" name="Text2" runat="server"></TD>
							</TR>
							<TR>
								<TD>Account Name</TD>
								<TD style="WIDTH: 132px"><INPUT class="inputtext" id="txtSearchAcctName" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="8" size="18" name="Text2" runat="server"></TD>
								<TD>Entry On From</TD>
								<TD><INPUT class="inputtext" id="txtSearchEntryOnFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
										maxLength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To&nbsp;<INPUT class="inputtext" id="txtSearchEntryOnTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
										maxLength="10" size="18" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 14px">Status</TD>
								<TD style="WIDTH: 132px; HEIGHT: 14px"><SELECT id="lstSearchStatus" style="WIDTH: 144px; HEIGHT: 20px" name="lstClientType" runat="server"><OPTION selected>ALL</OPTION>
									</SELECT></TD>
								<TD style="HEIGHT: 14px">OD Bank Account</TD>
								<TD style="HEIGHT: 14px"><INPUT class="inputtext" id="txtSearchODBankAC" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="13" size="18" name="Text2" runat="server"></TD>
							</TR>
							<TR id="HideRow">
								<TD colSpan="4">
									<P>Outstanding From<INPUT class="inputtext" id="txtSearchOutstandingFrom" style="WIDTH: 111px; HEIGHT: 20px"
											type="text" maxLength="8" size="19" name="Text2" runat="server">&nbsp;To<INPUT class="inputtext" id="txtSearchOutstandingTo" style="WIDTH: 111px; HEIGHT: 20px"
											type="text" maxLength="8" size="18" name="Text2" runat="server"></P>
									<P>Current Limit From<INPUT class="inputtext" id="txtSearchCurrentLimitFrom" style="WIDTH: 111px; HEIGHT: 20px"
											type="text" maxLength="8" size="19" name="Text2" runat="server">&nbsp;To<INPUT class="inputtext" id="txtSearchCurrentLimitTo" style="WIDTH: 111px; HEIGHT: 20px"
											type="text" maxLength="8" size="18" name="Text2" runat="server"></P>
								</TD>
							</TR>
							<TR>
								<TD></TD>
								<TD style="WIDTH: 132px"></TD>
								<TD><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnCurrentPage"
										runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 12px" type="hidden" size="1" name="hdnTotalPage"
										runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 8px" type="hidden" size="1" name="Hidden1"
										runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnBoStatus"
										runat="server"><INPUT id="hdnOpMode" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnOpMode"
										runat="server"></TD>
								<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
										onclick="return ValidateFilter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
										onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server">
								</TD>
							</TR>
						</TABLE>
					</td>
				</tr>
				<tr>
					<td><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value="<" name="cmdFirst" runat="server">
						<asp:label id="lblPageDetails" runat="server" Width="124px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
							disabled type="button" value=">>" name="cmdLast" runat="server">
						<asp:label id="lblTotalRecords" runat="server" Width="164px"></asp:label></td>
				</tr>
				<tr>
					<td><asp:xml id="XmlLADSAccountMaster" runat="server" TransformSource="css/HelpListAcctMaster.xslt"></asp:xml></td>
				</tr>
			</table>
		</form>
	</body>
</HTML>

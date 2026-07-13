<%@ Page language="c#" Codebehind="frmHelpListLadsPledge.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmHelpListLadsPledge" %>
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
		var Selections="";
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
		        
				 if (	e.name == "txtSearchLADSAcctIDFrom"  ||
						e.name == "txtISIN"  ||
						e.name == "txtLoanReqNo"
						)
				{        
					e.onkeypress = new Function ("eventHandler('STRING','.')") ;	
					continue;
				}
				else if (e.name == "txtSearchEntryOnFrom" ||
						 e.name == "txtSearchEntryOnTo" 
						) 
				{   
					//26-11
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (
						e.name == "txtPledgeNo" ||
						e.name == "txtSearchClientIDFrom" ||
						e.name == "txtSearchClientIDTo"  ||
						e.name == "txtSearchLADSAcctIDFrom1"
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
			document.all("txtPledgeNo").value = "";
			document.all("txtSearchDPID").value = "";
			document.all("txtSearchLADSAcctIDFrom1").value = "";
			document.all("txtSearchClientIDFrom").value = "";
			document.all("txtSearchEntryOnFrom").value = "dd/mm/yyyy";
			document.all("txtSearchEntryOnTo").value = "dd/mm/yyyy";
			document.all("txtSearchClientIDFrom").value = "";
			document.all("txtSearchClientIDTo").value = "";
			document.all("txtISIN").value = "";
			document.all("txtLoanReqNo").value = "";
		}
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtIsinNo").value=retVal.Isin;
			}
			return;
		}
		function AddRemoveSelection(Selection,chkFlag)
		{
			var NoOfRecSelected = trim(document.all("txtNoOfRecSelected").value);
			var SelectionList = document.all("txtSelectionList").value;
	
			SelectionList = SelectionList.replace(',' +Selection ,'');
			
			if(chkFlag == true)
			{
				if(SelectionList == "") 
				{
					SelectionList = Selection;
				} 
				else
				{
					SelectionList += "," + Selection;
				}
			}
			else
			{
				SelectionList = SelectionList.replace(',' + Selection ,'');
			}
			
			//if(SelectionList.toString().search(",")==  -1)
			//	SelectionList=SelectionList+",";
				
			document.all("txtSelectionList").value = SelectionList; 
			
			Selections = SelectionList.split(",");
			
			document.all("txtNoOfRecSelected").value = Selections.length - 1;
			
			
		}
		
		function body_onLoad()
			{
			
				addhandlers(document.all);
				var oArgrequest = window.dialogArguments;	
				if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				{			
					var SAcctID = oArgrequest.LadsSAcctID;
					var AcctID = oArgrequest.LadsAcctID;
					var SearchLADSAcctIDFrom = SAcctID.substring(SAcctID.length-3, SAcctID.length );
					document.all("txtSearchLADSAcctIDFrom").value = SAcctID;
					document.all("txtSearchLADSAcctIDFrom1").value = AcctID;
					if(SearchLADSAcctIDFrom != 000)
					{
					document.all("txtSearchLADSAcctIDFrom").readOnly = true;
					}
				}
			}
			
		</script>
	</HEAD>
	<body onload="body_onLoad();">
		<form id="Form1" method="post" runat="server">
			<table style="WIDTH: 593px; HEIGHT: 184px">
				<tr>
					<td><asp:label id="lblTitle" runat="server" Width="413px" Font-Bold="True" Font-Size="X-Small"
							CssClass="pageTitle">Pledge Help List</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
							EnableViewState="False"></asp:label></td>
				</tr>
				<tr>
					<td>
						<TABLE id="Table1" style="WIDTH: 100%">
							<TR>
								<TD>Pledge No</TD>
								<TD style="WIDTH: 132px"><INPUT class="inputtext" id="txtPledgeNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="14" size="18" name="Text2" runat="server"></TD>
								<TD>LADS Acct ID From</TD>
								<TD><INPUT class="inputtext" id="txtSearchLADSAcctIDFrom" style="WIDTH: 52px; HEIGHT: 20px"
										type="text" maxLength="14" size="3" name="txtSearchLADSAcctIDFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLADSAcctIDFrom1" style="WIDTH: 55px; HEIGHT: 20px"
										type="text" maxLength="7" onchange="addZerosToLeft(this);" size="3" name="txtSearchLADSAcctIDFrom1"
										runat="server">
								</TD>
							</TR>
							<TR>
								<TD>DP ID</TD>
								<TD style="WIDTH: 132px"><INPUT class="inputtext" id="txtSearchDPID" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="8" size="18" name="Text2" runat="server"></TD>
								<TD style="WIDTH: 112px; HEIGHT: 23px">Client ID From</TD>
								<TD><INPUT class="inputtext" id="txtSearchClientIDFrom" style="WIDTH: 111px; HEIGHT: 20px"
										type="text" maxLength="8" size="19" name="Text2" runat="server"> To<INPUT class="inputtext" id="txtSearchClientIDTo" style="WIDTH: 111px; HEIGHT: 20px" type="text"
										maxLength="8" size="18" name="Text2" runat="server"></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 15px">ISIN</TD>
								<TD style="WIDTH: 132px; HEIGHT: 15px"><INPUT class="inputtext" id="txtISIN" style="WIDTH: 100px; HEIGHT: 20px" type="text" maxLength="12"
										size="18" name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsScripHelpList('txtIsin',null,null,null);"
										type="button" value="..." name="cmdSearchISIN"></TD>
								<TD style="HEIGHT: 15px">Entry On From</TD>
								<TD style="HEIGHT: 15px"><INPUT class="inputtext" id="txtSearchEntryOnFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
										maxLength="10" size="8" value="dd/mm/yyyy" name="Text2" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;To&nbsp;<INPUT class="inputtext" id="txtSearchEntryOnTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
										maxLength="10" size="18" value="dd/mm/yyyy" name="Text2" runat="server"></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 7px">Loan Request No</TD>
								<TD style="WIDTH: 132px; HEIGHT: 7px"><INPUT class="inputtext" id="txtLoanReqNo" style="WIDTH: 100px; HEIGHT: 20px" type="text"
										maxLength="14" size="18" name="Text2" runat="server"></TD>
								<TD style="HEIGHT: 7px"></TD>
								<TD style="HEIGHT: 7px"></TD>
							</TR>
							<TR>
								<TD><INPUT id="txtSelectionList" style="DISPLAY: none; WIDTH: 70px; HEIGHT: 19px" type="text"
										size="6" name="Text1" runat="server"></TD>
								<TD style="WIDTH: 132px"><INPUT class="InputText" id="txtNoOfRecSelected" style="VERTICAL-ALIGN: baseline; WIDTH: 68px; BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; HEIGHT: 16px; BACKGROUND-COLOR: transparent; BORDER-BOTTOM-STYLE: none"
										readOnly type="text" maxLength="10" size="6" value="0" name="Text1" runat="server"></TD>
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
					<td><asp:xml id="XmlLADSPledgeMaster" runat="server" TransformSource="css/HelpListPledgeMaster.xslt"></asp:xml></td>
				</tr>
			</table>
		</form>
	</body>
</HTML>

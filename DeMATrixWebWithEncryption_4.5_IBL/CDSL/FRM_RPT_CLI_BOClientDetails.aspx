<%@ Page language="c#" Codebehind="FRM_RPT_CLI_BOClientDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_CLI_BOClientDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_CLI_KYC_DUPLICATEACCTS</title>
		<meta content="False" name="vs_snapToGrid">
		<meta content="True" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>
		<!-- <SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		-->
		<script language="javascript">
		
		var address0="";
		var address1="";
		var address2="";
		var address3="";
		var address4="";
		var address5="";
		var MISFlag="";
		
		function cmdClear_Onclick()
		{
			
			document.all("txtActivationDateFrom").value="dd/mm/yyyy";
			document.all("txtActivationDateTo").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
			document.all("txtFromClient").value="";
			document.all("txtToClient").value="";
			document.all("txtPAN").value="";
			document.all("txtClientName").value="";
			document.all("txtBranch").value="";
			document.all("lstAccountType").selectedIndex = 0;
			document.all("lstPoaFlag").selectedIndex = 0;
			document.all("lstBeneficiaryStatus").selectedIndex = 0;
			document.all("lstStatus").selectedIndex = 0;
			document.all("lstNomGrdFlag").selectedIndex = 0;
			
		}
		function configOnclick() 
  		{
			var oArg = new Object();
			var oArgType= new Object();	
				
			if(document.all("chkTextFile").checked)
			{		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
					
			  //max value 
				oArg.charsPerRow = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.charsPerRow = 1; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				}
			else
			{
			
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				//alert(document.all("DisplayType").value);
			}
		}
		
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranch").value =retVal.BranchCode;
				}
		}
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			
			
			//var oArg = new Object();
			//if (Type != "CM") 
			//	Type = "NonCM";
			//oArg.AcctType=Type;
			retVal = window.showModalDialog("FrameBOClientHelpList.htm");//,oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);;
			return;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				
				if (e.name == "txtFromClient" || e.name == "txtToClient" || e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				}        
				else if (e.name == "txtActivationDateFrom"
				|| e.name == "txtActivationDateTo")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;	
				}          
			}
			return true;
		}
		function cmdView_onclick()
		{
			Get_DP_Details();
			
			
			if(trim(document.all("txtFromClient").value) == "" && trim(document.all("txtToClient").value) != "")
			{
				alert("Invalid Client Id range");
				return false;
			}
			else if(trim(document.all("txtFromClient").value) != "" && trim(document.all("txtToClient").value) == "")
			{
				alert("Invalid Client Id range");
				return false;	
			}						
			else if(trim(document.all("txtFromClient").value) != "" && trim(document.all("txtToClient").value) != "")
			{
				var ClientIdFrom =  parseFloat(trim(document.all("txtFromClientDPID").value) + trim(document.all("txtFromClient").value));
				var ClientIdTo =  parseFloat(trim(document.all("txtToClientDPID").value) + trim(document.all("txtToClient").value));
				
				
				
				if(ClientIdFrom > ClientIdTo)
				{
					alert("Client Id From cannot be greater than Client To");
					return false;
				}
				 
			}
			
			var ExpType="";
			ExpType="PDF";
			//alert(ExpType);
			var xml1="";
			
			//added new
			
			var Branch="";
			var BranchDesc="";
			var ClientIdFrom="";
			var ClientIdFromDesc="";
			var ClientIdTo = "";
			var ClientIdToDesc = "";
			var ActiDateFrom = "";
			var ActiDateFromDesc = "";
			var ActiDateTo = "";
			var ActiDateToDesc = "";
			var AcctType = "";
			var AcctTypeDesc = "";
			var BeneStatus = "";
			var BeneStatusDesc = "";
			var Pan = "";
			var PanDesc = "";
			var Status = "";
			var StatusDesc = "";
			var PoaFlag = "";
			var PoaFlagDesc = "";
			var ClientName = "";
			var ClientNameDesc = "";
			var NomGrdFlag = "";
			var NomGrdFlagDesc = "";
			 
			 if(document.all("txtBranch").value == "" && document.all("txtFromClient").value == "" && document.all("txtToClient").value == "" &&
			    document.all("txtPAN").value == "" && document.all("txtClientName").value == "" && document.all("txtActivationDateFrom").value == "dd/mm/yyyy" && document.all("txtActivationDateTo").value == "dd/mm/yyyy")
			 {
				alert("Atleast one of the below mentioned search criteria should be provided in order to generate the report. \n Branch, Client Id, PAN, Activation Date, Client Name");
				return false;
			 }
			    
			 if(document.all("txtBranch").value == "")
			 {
				Branch = "null";
				BranchDesc ="ALL";
			 }
			 else
			 {
				Branch = document.all("txtBranch").value;
				BranchDesc = document.all("txtBranch").value;
			 }
			
			 if(document.all("txtFromClient").value == "")
			 {
				ClientIdFrom = "NULL";
				ClientIdFromDesc = "ALL";
			 }
			 else
			 {
				ClientIdFrom = document.all("txtFromClientDPID").value + document.all("txtFromClient").value;
				ClientIdFromDesc = document.all("txtFromClientDPID").value + document.all("txtFromClient").value;
			 }
				
			 if(document.all("txtToClient").value == "")
			 {
				ClientIdTo = "NULL";
				ClientIdToDesc = "ALL";
			 }
			 else
			 {
				ClientIdTo = document.all("txtToClientDPID").value + document.all("txtToClient").value;	
				ClientIdToDesc = document.all("txtToClientDPID").value + document.all("txtToClient").value;	
			 }
			
			try
			{
				
					var retVal = false;
					var ActFromDate = document.all("txtActivationDateFrom").value;
					var ActToDate = document.all("txtActivationDateTo").value;
					retVal = isDate(ActFromDate,"dd/MM/yyyy") 
						&& isDate(ActToDate,"dd/MM/yyyy");			
					if((ActFromDate == "dd/mm/yyyy") && (ActToDate !="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((ActFromDate != "dd/mm/yyyy") && (ActToDate =="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((ActFromDate == "dd/mm/yyyy") && (ActToDate =="dd/mm/yyyy"))
					{
						ActiDateFrom = "null";
						ActiDateFromDesc = "ALL";
						ActiDateTo = "null";
						ActiDateToDesc = "ALL";
					}
					
					if((ActFromDate != "dd/mm/yyyy") && (ActToDate !="dd/mm/yyyy"))
					{
					var retValCompare = compareDates(ActFromDate, ActToDate);
					if(!retValCompare)
					{
							alert("Activation From Date is greater than Activation To Date.");
							return false;
					}
					
						ActiDateFrom = document.all("txtActivationDateFrom").value;
						ActiDateFromDesc = document.all("txtActivationDateFrom").value;
						ActiDateTo = document.all("txtActivationDateTo").value;
						ActiDateToDesc = document.all("txtActivationDateTo").value;
					}
			}
			catch(err)
			{
				alert("Invalid Date Range");
				return false;
			}
			
			if(document.all("lstAccountType").value =="ALL")
			{
				AcctType = "NULL";
				AcctTypeDesc = "ALL";
			}
			else
			{
				AcctType = document.all("lstAccountType").value;
				AcctTypeDesc = document.all("lstAccountType").options[document.all("lstAccountType").selectedIndex].text;
			}
			
			if(document.all("txtPAN").value == "")
			{
				Pan = "null";
				PanDesc = "ALL";
			}
			else
			{
				Pan = document.all("txtPAN").value;
				PanDesc = document.all("txtPAN").value;
			}
			
			if(document.all("lstStatus").value == 0)
			{
				Status= "NULL";
				StatusDesc = "ALL";
			}
			else
			{	
				Status = document.all("lstStatus").value;
				StatusDesc = document.all("lstStatus").options[document.all("lstStatus").selectedIndex].text;
			}
			
			if(document.all("lstBeneficiaryStatus").value == 0)
			{
				BeneStatus = "NULL";
				BeneStatusDesc = "ALL";
			}
			else
			{
				BeneStatus = document.all("lstBeneficiaryStatus").value;
				BeneStatusDesc = document.all("lstBeneficiaryStatus").options[document.all("lstBeneficiaryStatus").selectedIndex].text;
			}
			
			PoaFlag = document.all("lstPoaFlag").value;
			PoaFlagDesc = document.all("lstPoaFlag").options[document.all("lstPoaFlag").selectedIndex].text;
			
			if(document.all("txtClientName").value == "")
			{
				ClientName = "null";
				ClientNameDesc = "ALL";
			}
			else
			{
				ClientName = document.all("txtClientName").value;
				ClientNameDesc = document.all("txtClientName").value;
			}
				
			NomGrdFlag = document.all("lstNomGrdFlag").value;
			NomGrdFlagDesc= document.all("lstNomGrdFlag").options[document.all("lstNomGrdFlag").selectedIndex].text;
			
			Display=document.all("DisplayType").value;
			
		
		
			xml1 += "<REQUEST>";
			//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_CLI_GETCLIENTDETAILS.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@Branch\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@ClientIdFrom\" VALUE=\"" +ClientIdFrom+ "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ClientIdTo\" VALUE=\"" +ClientIdTo+ "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ActivationDateFrom\" VALUE=\"" +ActiDateFrom+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@ActivationDateTo\" VALUE=\"" +ActiDateTo+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@AccountType\" VALUE=\"" +AcctType+ "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "<PARAM NAME=\"@Pan\" VALUE=\"" +Pan+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@Status\" VALUE=\"" +Status+ "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@POAFlag\" VALUE=\"" +PoaFlag+ "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@ClientName\" VALUE=\"" +ClientName+ "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@NomineeGuardianFlag\" VALUE=\"" +NomGrdFlag+ "\" TYPE=\"STRING\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@BeneficiaryStatus\" VALUE=\"" +BeneStatus+ "\" TYPE=\"INT\" SIZE=\"4\" />";
			
			//alert(Status);
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			
			xml1 += "<FRMFLD NAME=\"sBranchDesc\" VALUE=\""+BranchDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sClientIdFromDesc\" VALUE=\""+ClientIdFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sClientIdToDesc\" VALUE=\""+ClientIdToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sActiDateFromDesc\" VALUE=\""+ActiDateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sActiDateToDesc\" VALUE=\""+ActiDateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sAcctTypeDesc\" VALUE=\""+AcctTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPanDesc\" VALUE=\""+PanDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sStatusDesc\" VALUE=\""+StatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sClientNameDesc\" VALUE=\""+ClientNameDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sNomGrdFlagDesc\" VALUE=\""+NomGrdFlagDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sBeneStatusDesc\" VALUE=\""+BeneStatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPoaFlagDesc\" VALUE=\""+PoaFlagDesc+"\" />";
			
			xml1 += "</FORMULAFIELDS>";
			xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//ended
			
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			//alert(document.all("Rptxml").value);
			return true;
		}
		
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);" ms_positioning="GridLayout">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="FRM_RPT_CLI_KYC_DUPLICATEACCTS" method="post" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">BO CLIENT DETAILS</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</td>
					</tr>
					<tr>
						<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"></td>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 610px; BORDER-BOTTOM: black 1px solid; HEIGHT: 169px"
					cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD style="WIDTH: 86px">Branch</TD>
						<td style="WIDTH: 166px" colspan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" Height="20px" MaxLength="6"
								Width="79px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></td>
					</TR>
					<tr>
						<td style="WIDTH: 86px">Client ID</td>
						<td style="WIDTH: 191px"><INPUT class="inputtext" id="txtFromClientDPID" style="WIDTH: 79px; HEIGHT: 20px" readOnly
								type="text" maxLength="8" size="6" name="txtFromDPID" runat="server">&nbsp;<INPUT class="inputtext" id="txtFromClient" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" size="3" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM','ALL');"
								type="button" value="..." name="Button2">&nbsp;
						</td>
						<td style="WIDTH: 139px">To
						</td>
						<td><INPUT class="inputtext" id="txtToClientDPID" style="WIDTH: 79px; HEIGHT: 20px" readOnly
								type="text" maxLength="8" size="7" name="txtToClientDPID" runat="server">&nbsp;<INPUT class="inputtext" id="txtToClient" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="addZerosToLeft(this);" size="7" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO','ALL');"
								type="button" value="..." name="cmdToSearchClient">
						</td>
					</tr>
					<tr>
						<td style="WIDTH: 86px">PAN
						</td>
						<td style="WIDTH: 191px"><INPUT class="inputtext" id="txtPAN" style="WIDTH: 91px; HEIGHT: 20px" type="text" maxLength="10"
								size="9" name="txtPAN" runat="server">
						</td>
						<td style="WIDTH: 139px">Activation Date From
						</td>
						<td><INPUT class="inputtext" id="txtActivationDateFrom" style="WIDTH: 79px; HEIGHT: 20px" type="text"
								maxLength="10" onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" name="txtActivationDateFrom"
								runat="server">&nbsp; To&nbsp; <INPUT class="inputtext" id="txtActivationDateTo" style="WIDTH: 77px; HEIGHT: 20px" type="text"
								maxLength="10" onchange="CopyTo(this.value,'txtToDate');" size="7" value="dd/mm/yyyy" name="txtActivationDateFrom" runat="server">
						</td>
					</tr>
					<tr>
						<td style="WIDTH: 86px">Client Name</td>
						<td style="WIDTH: 191px"><INPUT class="inputtext" id="txtClientName" style="WIDTH: 187px; HEIGHT: 20px" type="text"
								maxLength="140" size="25" name="txtClientName" runat="server">
						</td>
						<td style="WIDTH: 139px">
							Status
						</td>
						<td>
							<asp:dropdownlist id=lstStatus runat="server" Width="188px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
							</asp:dropdownlist>
						</td>
					</tr>
					<TR>
						<TD style="WIDTH: 86px; HEIGHT: 19px">Account Type</TD>
						<TD style="WIDTH: 191px; HEIGHT: 19px">
							<SELECT id="lstAccountType" style="WIDTH: 120px; HEIGHT: 20px" name="lstAccountType" runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="00">Individual</OPTION>
								<OPTION value="01">Corporate</OPTION>
								<OPTION value="02">Clearing Member</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 139px; HEIGHT: 19px">
							Beneficiary Status</TD>
						<TD style="HEIGHT: 19px">
							<asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="188px" DataSource="<%# oDVBeneficiaryStatus %>" DataTextField="Description" DataValueField="beneficiary_status_code">
							</asp:dropdownlist></TD>
					</TR>
					<tr>
						<TD style="WIDTH: 86px; HEIGHT: 19px">POA Flag</TD>
						<td style="WIDTH: 191px; HEIGHT: 19px"><SELECT id="lstPoaFlag" style="WIDTH: 120px; HEIGHT: 20px" name="lstPoaFlag" runat="server"><OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="Y">Yes</OPTION>
								<OPTION value="N">No</OPTION>
							</SELECT>&nbsp;
						</td>
						<td style="WIDTH: 139px; HEIGHT: 19px">Nominee Guardian Flag</td>
						<td style="HEIGHT: 19px"><SELECT id="lstNomGrdFlag" style="WIDTH: 188px; HEIGHT: 20px" name="lstNomGrdFlag" runat="server"><OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="WN">With Nominee</OPTION>
								<OPTION value="WG">With Guardian</OPTION>
								<OPTION value="WONG">Without Nominee Guardian</OPTION>
							</SELECT>
						</td>
					</tr>
					<!--		
				<TR>
					<TD style="WIDTH: 52px; HEIGHT: 22px" width="52">&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 52px; HEIGHT: 8px">&nbsp;A/C Open Date From&nbsp; &nbsp;&nbsp;<INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
							maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;<FONT color="red">*&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;</FONT>To&nbsp;<INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
							size="7" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;<FONT color="red">*</FONT></TD>
				</TR>
				-->
					<TR>
						<TD style="WIDTH: 86px"></TD>
						<TD style="WIDTH: 191px"></TD>
						<TD style="WIDTH: 139px"></TD>
						<TD></TD>
					</TR>
					<TR>
						<td style="WIDTH: 86px">&nbsp;<INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server">
						</td>
						<TD align="right" colSpan="3"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="chkTextFile" disabled accessKey="chkTextFile" type="checkbox" name="chkTextFile"
								runat="server">
							<DIV style="DISPLAY: inline; WIDTH: 53px; HEIGHT: 15px" align="center" ms_positioning="FlowLayout">Text 
								File</DIV>
							&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
								type="submit" value="View Report" name="cmdView" runat="server"> <INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								type="button" value="Config" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_Onclick();"
								type="button" value="Clear" name="cmdClear" accessKey="C">&nbsp;</TD>
					</TR>
				</TABLE>
				&nbsp;</form>
		</DIV>
	</body>
</HTML>

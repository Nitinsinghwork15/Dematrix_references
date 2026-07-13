<%@ Page language="c#" Codebehind="FRM_RPT_CLI_NonCompliantPromoters.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_TRN_NonCompliantPromoters" %>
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
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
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
			document.all("txtFromClient").value="";
			document.all("txtToClient").value="";
			document.all("txtDateFrom").value="dd/mm/yyyy";
			document.all("txtDateTo").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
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
				var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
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
		function cmdSearchClient_OnClick(Dest)
		{ 
			
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				/*
				if (e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");
				} 
				*/
				if (e.name == "txtFromClient" || e.name == "txtToClient" || e.name == "txtBranch")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				}               
				else if (e.name == "txtDateFrom"
				|| e.name == "txtDateTo")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
			   
			}
			return true;
		}
		function cmdView_onclick()
		{
			Get_DP_Details();
			
			var ExpType="";
			ExpType="PDF";
			//alert(ExpType);
			var xml1="";
			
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
				var ClientIdFrom =  parseInt(trim(document.all("txtFromClient").value));
				var ClientIdTo =  parseInt(trim(document.all("txtToClient").value));
				
				if(ClientIdFrom > ClientIdTo)
				{
					alert("Client Id From cannot be greater than Client To");
					return false;
				}
				 
			}
			
			//added new
			
			var Branch="";
			var ClientIdFrom="";
			var ClientIdTo = "";
			var DateFrom = "";
			var DateTo = "";
			
			 if(document.all("txtBranch").value == "" && document.all("txtFromClient").value == "" && document.all("txtToClient").value == "" 
			    && document.all("txtDateFrom").value == "dd/mm/yyyy" && document.all("txtDateTo").value == "dd/mm/yyyy")
			 {
				alert("Atleast one of the below mentioned search criteria should be provided in order to generate the report. \n Branch, Client Id, Date");
				return false;
			 }
			    
			    
			 
			 
			 
			 if(document.all("txtBranch").value == "")
				Branch = "null";
			 else
				Branch = document.all("txtBranch").value;
			
			 if(document.all("txtFromClient").value == "")
				ClientIdFrom = "NULL";
			 else
				ClientIdFrom = document.all("txtFromClient").value;
				
			 if(document.all("txtToClient").value == "")
				ClientIdTo = "NULL";
			 else
				ClientIdTo = document.all("txtToClient").value;	
			
			try
			{
				
					var retVal = false;
					var FromDate = document.all("txtDateFrom").value;
					var ToDate = document.all("txtDateTo").value;
					retVal = isDate(FromDate,"dd/MM/yyyy") 
						&& isDate(ToDate,"dd/MM/yyyy");			
					if((FromDate == "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((FromDate != "dd/mm/yyyy") && (ToDate =="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((FromDate == "dd/mm/yyyy") && (ToDate =="dd/mm/yyyy"))
					{
						DateFrom = "null";
						DateTo = "null";
					}
					
					if((FromDate != "dd/mm/yyyy") && (ToDate !="dd/mm/yyyy"))
					{
					var retValCompare = compareDates(FromDate, ToDate);
					if(!retValCompare)
					{
							alert("From Date is greater than To Date.");
							return false;
					}
					
						DateFrom = document.all("txtDateFrom").value;
						DateTo = document.all("txtDateTo").value;
					}
			}
			catch(err)
			{
				alert("Invalid Date Range");
				return false;
			}
			
			
			
			Display=document.all("DisplayType").value;
			
		
		
			xml1 += "<REQUEST>";
			//xml1 += "<REPORT REPORTNAME=\"XYZ\" USER_ID = \"winsa\" EXPORTTYPE=\"";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_CLI_NonCompliantPromoters.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@FROMCLIENTID\" VALUE=\"" +ClientIdFrom+ "\" TYPE=\"INT\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ToCLIENTID\" VALUE=\"" +ClientIdTo+ "\" TYPE=\"INT\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" +DateFrom+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@ToDATE\" VALUE=\"" +DateTo+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			
			
			//alert(Status);
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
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
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="FRM_RPT_CLI_KYC_DUPLICATEACCTS" method="post" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Non Compliant Promoter Accounts</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</td>
					</tr>
					<tr>
						<td><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="80" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="75" name="hdnLinesPerPage" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnLeftMargin" runat="server"></td>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 352px; HEIGHT: 120px; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD style="WIDTH: 87px; HEIGHT: 26px">Branch</TD>
						<td style="WIDTH: 355px; HEIGHT: 26px"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" MaxLength="6" Height="20px"
								Width="79px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="cmdSearchBranch"></td>
					</TR>
					<TR>
						<TD style="WIDTH: 87px; HEIGHT: 23px">Client ID:
						</TD>
						<TD style="WIDTH: 355px; HEIGHT: 23px" colSpan="2"><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 79px; HEIGHT: 20px" maxLength="8"
								onchange="CopyTo(this.value,'txtToClient');" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								type="button" value="..." name="cmdFromSearchClient">&nbsp; To &nbsp;<INPUT class="inputtext" id="txtToClient" style="WIDTH: 79px; HEIGHT: 20px" maxLength="8"
								size="7" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								type="button" value="..." name="cmdToSearchClient"></TD>
					</TR>
					<tr>
						<td style="WIDTH: 87px; HEIGHT: 25px">Date From:
						</td>
						<td style="HEIGHT: 25px"><INPUT class="inputtext" id="txtDateFrom" style="WIDTH: 79px; HEIGHT: 20px" maxLength="10"
								onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" name="txtDateFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							To&nbsp; <INPUT class="inputtext" id="txtDateTo" style="WIDTH: 78px; HEIGHT: 20px" maxLength="10"
								onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" name="txtDateTo" runat="server"
								size="7">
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
						<TD colSpan="3" style="HEIGHT: 13px"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="2" name="hdnTopMargin" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="2"><INPUT id="chkTextFile" disabled accessKey="chkTextFile" type="checkbox" name="chkTextFile"
								runat="server">
							<DIV style="WIDTH: 50px; DISPLAY: inline; HEIGHT: 15px" align="center" ms_positioning="FlowLayout">Text 
								File</DIV>
							&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
								type="submit" value="View Report" name="cmdView" runat="server"> <INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								type="button" value="Config" name="cmdConfig"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_Onclick();"
								type="button" value="Clear" name="cmdClear">&nbsp;</TD>
					</TR>
				</TABLE>
				&nbsp;</form>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="FRM_RPT_CLI_ClientPOAMapping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_CLI_ClientPOAMapping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_CLI_ClientPOAMapping</title>
<meta content=False name=vs_snapToGrid>
<meta content=True name=vs_showGrid>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/IndividualAccnt.js"></SCRIPT>

<script language=javascript> 
		
		function cmdClear_Onclick()
		{
			document.all("txtFromClient").value="";
			document.all("txtToClient").value="";
			document.all("txtDateFrom").value="dd/mm/yyyy";
			document.all("txtDateTo").value="dd/mm/yyyy";
			document.all("txtBranch").value="";
			document.all("txtPOACode").value="";
			document.all("txtPOAName").value="";
			document.all("txtClientName").value="";
			document.all("txtContractFromDate").value="dd/mm/yyyy";
			document.all("txtContractToDate").value="dd/mm/yyyy";
			document.all("lstStatus").selectedIndex = 0;
		}
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
				
			if(document.all("chkTextFile").checked)
			{			 				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 10;
				oArg.leftMarginMax = 10;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
				var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 
				document.all("DisplayType").value=oRetValue.DisplayType;				
			}
			else
			{
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
			}
							  								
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
				if (e.name == "txtFromClient" || e.name == "txtToClient" ||  e.name == "txtPOACode" || e.name == "txtBranch")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				}        
				else if (e.name == "txtDateFrom"
				|| e.name == "txtDateTo" || e.name == "txtContractFromDate" || e.name == "txtContractToDate")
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
			
			//added new
			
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
			 
			var Branch="";
			var PoaCode="";
			var PoaName="";
			var ClientIdFrom="";
			var ClientIdTo = "";
			var ClientName="";
			var DateFrom = "";
			var DateTo = "";
			var strStatus="";
			var ContractEndDateFrom = "";	
			var ContractEndDateTo = "";	
			
			/*
			 if(document.all("txtBranch").value == "" && document.all("txtFromClient").value == "" && document.all("txtToClient").value == "" 
			    && document.all("txtDateFrom").value == "dd/mm/yyyy" && document.all("txtDateTo").value == "dd/mm/yyyy")
			 {
				alert("Atleast one of the below mentioned search criteria should be provided in order to generate the report. \n Branch, Client Id, Date");
				return false;
			 }
			  */  
			    
			 
			 
			 
			 if(document.all("txtBranch").value == "")
				Branch = "null";
			 else
				Branch = document.all("txtBranch").value;
				
			if(document.all("txtPOACode").value == "")
				PoaCode = "null";
			 else
				PoaCode = document.all("txtPOACode").value;
			
			if(document.all("txtPOAName").value == "")
				PoaName = "null";
			 else
				PoaName = "%" + document.all("txtPOAName").value + "%";	
				
			 if(document.all("txtFromClient").value == "")
				ClientIdFrom = "NULL";
			 else
				ClientIdFrom = document.all("txtFromClientDPID").value + document.all("txtFromClient").value;
				
			 if(document.all("txtToClient").value == "")
				ClientIdTo = "NULL";
			 else
				ClientIdTo = document.all("txtToClientDPID").value + document.all("txtToClient").value;	
			
			 				
			 if(document.all("txtClientName").value == "")
				ClientName = "NULL";
			 else
				ClientName  = "%" +  document.all("txtClientName").value + "%";
				
			 if(document.all("lstStatus").value == "")
				strStatus = "NULL";
			 else
				strStatus = document.all("lstStatus").value;
			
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
					
					 retVal = false;
					var ContractFromDate = document.all("txtContractFromDate").value;
					var ContractToDate = document.all("txtContractToDate").value;
					
					retVal = isDate(ContractFromDate,"dd/MM/yyyy") 
						&& isDate(ContractToDate,"dd/MM/yyyy");			
					if((ContractFromDate == "dd/mm/yyyy") && (ContractToDate !="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((ContractFromDate != "dd/mm/yyyy") && (ContractToDate =="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((ContractFromDate == "dd/mm/yyyy") && (ContractToDate =="dd/mm/yyyy"))
					{
						
						ContractEndDateFrom = "null";
						ContractEndDateTo = "null";
					}
					
					if((ContractFromDate != "dd/mm/yyyy") && (ContractToDate !="dd/mm/yyyy"))
					{
						var retValCompare = compareDates(ContractFromDate, ContractToDate);
						if(!retValCompare)
						{
								alert("Contract End Date From is greater than Contract End Date From.");
								return false;
						}
					
						ContractEndDateFrom = document.all("txtContractFromDate").value;
						ContractEndDateTo = document.all("txtContractToDate").value;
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
			xml1 +="\" RPTNAME=\"RPT_CLI_ClientPOAMapping.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" +Branch+ "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@POAID\" VALUE=\"" +PoaCode+ "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@POA_NAME\" VALUE=\"" +PoaName+ "\" TYPE=\"STRING\" SIZE=\"100\" />";
			xml1 += "<PARAM NAME=\"@CLIENTIDFROM\" VALUE=\"" +ClientIdFrom+ "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@CLIENTIDTO\" VALUE=\"" +ClientIdTo+ "\" TYPE=\"STRING\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@CLIENTNAME\" VALUE=\"" +ClientName+ "\" TYPE=\"STRING\" SIZE=\"135\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" +strStatus+ "\" TYPE=\"INT\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" +DateFrom+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@TODATE\" VALUE=\"" +DateTo+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@CONTRACTENDDATEFROM\" VALUE=\"" +ContractEndDateFrom+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@CONTRACTENDDATETO\" VALUE=\"" +ContractEndDateTo+ "\" TYPE=\"DATETIME\" SIZE=\"10\" />";
			
			
			var strFooterNote = "Any discrepancy in the statement should be brought to the notice of " + address0;
			//alert(Status);
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"Footer\" VALUE=\""+ strFooterNote +"\" />";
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
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function getBillSchemesSource()
		{
			var retVal; 
			
			retVal = window.showModalDialog("FramePOAHelpList.htm"); 
			if(retVal == null)
				{
					return;
				}	 
			document.all("txtPOACode").value=retVal.SchemeCode;
			document.all("txtPOAName").value=retVal.SchemeDesc;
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
		</script>
</HEAD>
<body onload=InitializeMenuArea();addhandlers(document.all);>
<DIV 
style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
<form id=FRM_RPT_CLI_KYC_DUPLICATEACCTS method=post 
runat="server">
<table>
  <tr>
    <td><asp:label id=lblTitle runat="server" BackColor="Transparent" CssClass="pagetitle" Width="264px">Client POA Mapping</asp:label><INPUT 
      id=hdnSessionUserId style="WIDTH: 16px; HEIGHT: 20px" type=hidden size=1 
      name=Hidden1 runat="server"> </td></tr>
  <tr>
    <td><asp:label id=lblMessage runat="server" CssClass="LabelError" Width="131px"></asp:label><INPUT 
      id=hdnReportName style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 name=hdnBottomMargin runat="server"><INPUT 
      id=hdnCharsPerRow style="WIDTH: 27px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=80 name=hdnCharsPerRow 
      runat="server"><INPUT id=hdnPrintedStny style="WIDTH: 24px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=N name=hdnPrintedStny 
       runat="server"><INPUT id=hdnLinesPerPage 
      style="WIDTH: 29px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=75 
      name=hdnLinesPerPage runat="server"><INPUT 
      id=hdnLeftMargin style="WIDTH: 21px; HEIGHT: 19px" type=hidden maxLength=2 
      size=1 value=2 name=hdnLeftMargin 
  runat="server"></td></tr></table>
<TABLE id=Table1 
style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 591px; BORDER-BOTTOM: black 1px solid; HEIGHT: 149px" 
cellSpacing=0 cellPadding=0 border=0>
  <TR>
    <TD>Branch</TD>
    <td colSpan=4><asp:textbox id=txtBranch tabIndex=1 runat="server" CssClass="inputtext" Width="79px" Height="20px" MaxLength="6"></asp:textbox>&nbsp;<INPUT class=inputbutton id=cmdSearchBranch style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchBranch_onclick(); type=button value=... name=cmdSearchBranch></td></TR>
  <tr>
    <td>POA Code </td>
    <td style="WIDTH: 216px"><INPUT class=InputText 
      id=txtPOACode style="WIDTH: 79px; HEIGHT: 20px" type=text maxLength=6 
      onchange=clearSourcePOADesc(); size=7 name=txtPOACode 
      runat="server">&nbsp;<INPUT class=InputButton id=cmdSchemeSearch style="WIDTH: 20px; HEIGHT: 20px" onclick=getBillSchemesSource() type=button value=... name=cmdSchemeSearch> 
    </td>
    <td>POA Name </td>
    <td><INPUT class=inputtext id=txtPOAName 
      style="WIDTH: 187px; HEIGHT: 20px" type=text maxLength=100 size=25 
      name=txtPOAName runat="server"> </td></tr>
  <tr>
    <td>Client Id </td>
    <td style="WIDTH: 216px"><INPUT class=inputtext 
      id=txtFromClientDPID style="WIDTH: 79px; HEIGHT: 20px" readOnly type=text 
      maxLength=8 size=6 name=txtFromDPID 
      runat="server">&nbsp;<INPUT class=inputtext id=txtFromClient 
      style="WIDTH: 79px; HEIGHT: 20px" type=text maxLength=8 
      onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" size=3 
      name=txtFromClient runat="server">&nbsp;<INPUT class=InputButton id=cmdFromSearchClient style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM','ALL');" type=button value=... name=Button2>&nbsp; 
    </td>
    <td>To </td>
    <td><INPUT class=inputtext id=txtToClientDPID 
      style="WIDTH: 79px; HEIGHT: 20px" readOnly type=text maxLength=8 size=7 
      name=txtToClientDPID runat="server">&nbsp;<INPUT 
      class=inputtext id=txtToClient style="WIDTH: 79px; HEIGHT: 20px" type=text 
      maxLength=8 onchange=addZerosToLeft(this); size=7 name=txtToClient 
       runat="server">&nbsp;<INPUT class=InputButton id=cmdToSearchClient style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO','ALL');" type=button value=... name=cmdToSearchClient> 
    </td></tr>
  <tr>
    <td style="HEIGHT: 16px">Client Name </td>
    <td style="WIDTH: 216px; HEIGHT: 16px"><INPUT 
      class=inputtext id=txtClientName style="WIDTH: 186px; HEIGHT: 20px" 
      type=text maxLength=135 size=25 name=txtClientName 
      runat="server"> </td>
    <td style="HEIGHT: 16px" vAlign=middle align=left 
      >Status </td>
    <td style="HEIGHT: 16px"><asp:dropdownlist id=lstStatus runat="server" Width="189px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
							</asp:dropdownlist></td></tr>
  <tr>
    <td>From Date </td>
    <td style="WIDTH: 216px"><INPUT class=inputtext 
      id=txtDateFrom style="WIDTH: 79px; HEIGHT: 20px" type=text maxLength=10 
      onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" 
      name=txtDateFrom runat="server">&nbsp; To&nbsp; 
      <INPUT class=inputtext id=txtDateTo style="WIDTH: 77px; HEIGHT: 20px" 
      type=text maxLength=10 onchange="CopyTo(this.value,'txtToDate');" size=7 
      value="dd/mm/yyyy" name=txtDateTo 
      runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </td>
    <td>Contract End Date </td>
    <td><INPUT class=inputtext id=txtContractFromDate 
      style="WIDTH: 79px; HEIGHT: 20px" type=text maxLength=10 
      onchange="CopyTo(this.value,'txtContractToDate');" value="dd/mm/yyyy" 
      name=txtContractFromDate runat="server">&nbsp; 
      To&nbsp; <INPUT class=inputtext id=txtContractToDate 
      style="WIDTH: 78px; HEIGHT: 20px" type=text maxLength=10 size=7 
      value="dd/mm/yyyy" name=txtContractToDate 
      runat="server"></td></tr>
  <TR>
    <TD></TD>
    <TD style="WIDTH: 216px"></TD>
    <TD></TD>
    <TD></TD></TR>
  <tr>
    <td align=right colSpan=5><INPUT id=hdnBoStatus 
      style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=hdnBoStatus 
       runat="server"><INPUT id=hdn 
      style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=hdn 
       runat="server"><INPUT id=ExportType 
      style="WIDTH: 15px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=PDF 
      name=ExportType runat="server"><INPUT id=hdnTopMargin 
      style="WIDTH: 25px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=2 
      name=hdnTopMargin runat="server"><INPUT 
      id=hdnRightMargin style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 value=0 name=hdnRightMargin 
      runat="server"><INPUT id=hdnBottomMargin style="WIDTH: 20px; HEIGHT: 19px" 
      type=hidden maxLength=2 size=1 value=0 name=hdnBottomMargin 
       runat="server"><INPUT id=RptXml 
      style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=RptXml 
       runat="server"><INPUT id=DisplayType 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=Y 
      name=DisplayType runat="server"> <INPUT 
      id=chkTextFile disabled accessKey=chkTextFile type=checkbox 
      name=chkTextFile runat="server"> 
      <DIV style="DISPLAY: inline; WIDTH: 50px; HEIGHT: 15px" align=center 
       ms_positioning="FlowLayout">Text File</DIV>&nbsp; <INPUT class=InputButton id=cmdView style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();" type=submit value="View Report" name=cmdView runat="server" accessKey=v>&nbsp;<INPUT class=InputButton id=cmdConfig style="WIDTH: 80px; HEIGHT: 20px" onclick=configOnclick(); type=button value=Config name=cmdConfig accessKey=f>&nbsp;<INPUT class=InputButton id=cmdClear style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdClear_Onclick(); type=button value=Clear name=cmdClear accessKey=c>&nbsp; 
    </td></tr></TABLE></form></DIV>
	</body>
</HTML>

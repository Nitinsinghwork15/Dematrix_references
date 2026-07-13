<%@ Page language="c#" Codebehind="FRM_RPT_KYCDocumentProcessedReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_KYCDocumentProcessedReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_KYCDocumentProcessedReport</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		

	function CopyTo(mVal,ctrl)
	{
		document.all(ctrl).value=mVal;
	}
		
	function configOnclick() 
  	{
  		var oArg = new Object();
		var oArgType= new Object();	
		oArgType.ExportType=document.all("ExportType").value;
		var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
		document.all("ExportType").value= oReturnValue.ExportType;
		document.all("DisplayType").value= oReturnValue.Download;
	}
	
	function ClearFilter()
	{
		document.all("txtFromKRAId").value="";
		document.all("txtToKRAId").value="";
		document.all("txtHolderName").value="";
		document.all("txtPAN").value="";
		document.all("txtFromEntry").value="dd/mm/yyyy";
		document.all("txtToEntry").value="dd/mm/yyyy";
		document.all("lstKRAStatus").selectedIndex=0;
		document.all("lstKRAType").selectedIndex=0;
		document.all("lstTATRange").selectedIndex=0;
		document.all("optSummary").checked=true;
		document.all("optStatuswise").checked=true;
		document.all("optDaywise").checked=true;
		EnableDisable();
	}

	function cmdView_onClick()
	{
		var sRetValue = true 
		var txtFromEntry = document.all("txtFromEntry").value ;
		var txtToEntry  = document.all("txtToEntry").value ;
		
		var txtFromKRAId = document.all("txtFromKRAId").value ;
		var txtToKRAId  = document.all("txtToKRAId").value ;
		
		var sError="" ;
		
		
		if((txtFromKRAId=="" && txtToKRAId!= "") || (txtToKRAId=="" && txtFromKRAId!= ""))
		{
			sError = sError +"Enter valid KRA Id range" +"\n";
		}
		if(txtFromKRAId !="" && txtToKRAId != "")
		{
			if(parseInt(txtFromKRAId) > parseInt(txtToKRAId))
			sError = sError +"To KRA Id must be greater than From KRA Id" +"\n";
		}
		
		
		if((txtFromEntry=="dd/mm/yyyy" && txtToEntry!= "dd/mm/yyyy") || (txtToEntry=="dd/mm/yyyy" && txtFromEntry!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Entry date range" +"\n";
		}
		
		if(txtFromEntry != "dd/mm/yyyy" && txtToEntry != "dd/mm/yyyy")
		{
			if((isDate(txtFromEntry,'dd/mm/yyyy')) && isDate(txtToEntry,'dd/mm/yyyy'))		
			{
				if(!compareDates(txtFromEntry,txtToEntry))
				{
				sError = sError +"Entry To date must be greater than Entry From date" +"\n";
				
				}
			}
			else
			{
				return false;
			}
		}
			
		if(sError!="")
		{
			alert(sError);
			return false;
		}
		else
		{
		
			var ExpType="";
			var Display="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			
			var REPORT_CATEGORY ="";
			var REPORT_TYPE ="";   
			var KRA_ACK_ID_FROM="NULL";  
			var KRA_ACK_ID_TO="NULL";  
			var KRA_CODE ="";  
			var PAN="NULL";  
			var HOLDER_NAME="NULL"; 
			var KRA_ACK_ID_FROM="NULL"; 
			var KRA_ACK_ID_TO="NULL"; 
			var KYC_STATUS="NULL"; 
			var ENTRY_DATE_FROM="NULL"; 
			var ENTRY_DATE_TO="NULL"; 
			var SORT_BY="NULL"; 
			var TAT_RANGE="NULL"; 
			
			var KRATypeDesc="";
			var KRAStatusDesc="";
			var PANDesc="";
			var HolderDesc="";
			var DateFromDesc="";
			var DateToDesc="";
			var KRAIdFrom="";
			var KRAIdTo="";
			var SortBy="";
			var TATRange="";
			
			
			Display=document.all("DisplayType").value;
			
			if(document.all("optDaywise").checked)
			{
				SORT_BY = "D";
				SortBy= "Daywise"
			
			}
			else
			{
				SORT_BY = "K";
				SortBy= "KRAwise"
			}
			
			if(document.all("lstTATRange").value == "ALL")
			{
				TAT_RANGE= "NULL";
				TATRange= "ALL";
			}
			else
			{
				TAT_RANGE = document.all("lstTATRange").value;
				
				TATRange=document.all("lstTATRange").options[document.all("lstTATRange").selectedIndex].text;
			
			}
			
			if(document.all("optStatuswise").checked == true)
				REPORT_TYPE = "STATUSWISE"; 
			else
				REPORT_TYPE = "TATWISE"
				
			if(document.all("optSummary").checked == true)
				REPORT_CATEGORY = "S"; 
			else
				REPORT_CATEGORY = "D"
			
			if(document.all("lstKRAType").value == "ALL")
			{
				KRA_CODE= "NULL";
				KRATypeDesc= "ALL";
			}
			else
			{
				KRA_CODE = document.all("lstKRAType").value;
				
				if(document.all("lstKRAType").value == "1")
					KRATypeDesc="NDML";
				else
					KRATypeDesc="CVL-KRA"
			}
				
			if(document.all("txtPAN").value == "")
			{
				PAN= "NULL";
				PANDesc="ALL"
			}
			else
			{
				PAN = document.all("txtPAN").value;
				PANDesc=document.all("txtPAN").value;
			}
				
			if(document.all("txtHolderName").value == "")
			{
				HOLDER_NAME= "NULL";
				HolderDesc="ALL";
			}
			else
			{
				HOLDER_NAME = document.all("txtHolderName").value;
				HolderDesc = document.all("txtHolderName").value;
			}
				
			if(document.all("txtFromKRAId").value == "")
			{
				KRA_ACK_ID_FROM= "NULL";
				KRAIdFrom="ALL";
				
			}
			else
			{
				KRA_ACK_ID_FROM = document.all("txtFromKRAId").value;
				KRAIdFrom = document.all("txtFromKRAId").value;
			}
			
			if(document.all("txtToKRAId").value == "")
			{
				KRA_ACK_ID_TO= "NULL";
				KRAIdTo = "ALL";
			}
			else
			{
				KRA_ACK_ID_TO = document.all("txtToKRAId").value;
				KRAIdTo = document.all("txtToKRAId").value;
			}
				
			if(document.all("lstKRAStatus").value == "ALL" || document.all("lstKRAStatus").value == "0" )
			{
				KYC_STATUS= "NULL";
				KRAStatusDesc = "ALL";
			}
			else
			{
				KYC_STATUS = document.all("lstKRAStatus").value;
				KRAStatusDesc=document.all("lstKRAStatus").options[document.all("lstKRAStatus").selectedIndex].text;
			}
				
			if(document.all("txtFromEntry").value == "dd/mm/yyyy")
			{
				ENTRY_DATE_FROM= "NULL";
				DateFromDesc= "ALL";
			}
			else
			{
				ENTRY_DATE_FROM = document.all("txtFromEntry").value;
				DateFromDesc= document.all("txtFromEntry").value;
			}
				
			if(document.all("txtToEntry").value == "dd/mm/yyyy")
			{
				ENTRY_DATE_TO= "NULL";
				DateToDesc = "ALL";
			}
			else
			{
				ENTRY_DATE_TO = document.all("txtToEntry").value;
				DateToDesc =  document.all("txtToEntry").value;
			}
				
			if (document.all("lstKRAType").value == 0)
			{
			    KRA_CODE = "NULL";
			}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			if(REPORT_TYPE == "STATUSWISE")
			{	
				if(REPORT_CATEGORY == "S")
					xml1 +="\" RPTNAME=\"RPT_KYC_StatuswiseSummaryReport.rpt\">";
				else
					xml1 +="\" RPTNAME=\"RPT_KYC_StatuswiseDetailsReport.rpt\">";
			}
			else
			{
				if(REPORT_CATEGORY == "S")
					xml1 +="\" RPTNAME=\"RPT_KYC_TATwiseSummaryReport.rpt\">";
				else
					xml1 +="\" RPTNAME=\"RPT_KYC_TATwiseDetailsReport.rpt\">";
			}
			
			
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@REPORT_TYPE\" VALUE=\"" + REPORT_TYPE + "\" TYPE=\"STRING\" SIZE=\"15\" />";
			xml1 += "<PARAM NAME=\"@REPORT_CATEGORY\" VALUE=\"" + REPORT_CATEGORY + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@KRA_CODE\" VALUE=\"" + KRA_CODE + "\" TYPE=\"INT\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@PAN\" VALUE=\"" + PAN + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@HOLDER_NAME\" VALUE=\"" + HOLDER_NAME + "\" TYPE=\"STRING\" SIZE=\"105\" />";
			xml1 += "<PARAM NAME=\"@KRA_ACK_ID_FROM\" VALUE=\"" + KRA_ACK_ID_FROM + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@KRA_ACK_ID_TO\" VALUE=\"" + KRA_ACK_ID_TO + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@KYC_STATUS\" VALUE=\"" + KYC_STATUS + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ENTRY_DATE_FROM\" VALUE=\"" + ENTRY_DATE_FROM + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ENTRY_DATE_TO\" VALUE=\"" + ENTRY_DATE_TO + "\" TYPE=\"DATETIME\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@SORT_BY\" VALUE=\"" + SORT_BY + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "<PARAM NAME=\"@TAT_RANGE\" VALUE=\"" + TAT_RANGE + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "</PARAMETERS>";
			
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"sKRAType\" VALUE=\""+KRATypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sKRAStatus\" VALUE=\""+KRAStatusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPAN\" VALUE=\""+PANDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sHolder\" VALUE=\""+HolderDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sKRAIdFrom\" VALUE=\""+KRAIdFrom+"\" />";
			xml1 += "<FRMFLD NAME=\"sKRAIdTo\" VALUE=\""+KRAIdTo+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sSortBy\" VALUE=\""+SortBy+"\" />"; 
			xml1 += "<FRMFLD NAME=\"sTATRange\" VALUE=\""+TATRange+"\" />"; 
			xml1 += "</FORMULAFIELDS>";
			
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
		
		
		}
			
	
	}
	function body_onload()
	{
		//alert(document.all("hdnMode").value)
		
		if(document.all("hdnMode").value == "NDML")
		{
			loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
			loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
			loadjscssfile("../NSDL/css/menu.css", "css") ;
		}
		else
		{
			loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
			loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
			loadjscssfile("../CDSL/css/menu.css", "css") ;
		}
		
		EnableDisable();
		
		//Hide KYC Status Combo
		document.all("lstKRAStatus").selectedIndex=0;
		//document.all("tdKYCStatus").style.display="none";
		document.all("lstKRAStatus").style.display="none";
		document.all("spKYCStatus").style.display="none";
	}
	
	
function loadjscssfile(filename, filetype){
 if (filetype=="js"){ //if filename is a external JavaScript file
  var fileref=document.createElement('script')
  fileref.setAttribute("type","text/javascript")
  fileref.setAttribute("src", filename)
 }
 else if (filetype=="css"){ //if filename is an external CSS file
  var fileref=document.createElement("link")
  fileref.setAttribute("rel", "stylesheet")
  fileref.setAttribute("type", "text/css")
  fileref.setAttribute("href", filename)
 }
 if (typeof fileref!="undefined")
  document.getElementsByTagName("head")[0].appendChild(fileref)
}
		
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates        
               if (e.name == "txtFromEntry" ||  
				e.name == "txtToEntry") 

			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			else if (e.name == "txtHolderName" )
			{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;	
			}    
		 else if (
		 e.name == "txtFromKRAId" || 
		 e.name == "txtToKRAId"
		 )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		
		if(e.name == "txtPAN")
			{
				e.onkeypress = new Function ("eventHandler('PAN','')") ;
			}   
		}  
		 return true ;
	}
	
	function EnableDisable()
	{
		//Hide KYC Status Combo
		document.all("lstKRAStatus").selectedIndex=0;
		//document.all("tdKYCStatus").style.display="none";
		document.all("lstKRAStatus").style.display="none";
		document.all("spKYCStatus").style.display="none";
		
		
		if(document.all("optStatuswise").checked == true )
			{
			//alert("Statuswise");
				if(document.all("optDetails").checked == true )
				{
					//alert("Statuswise details");
					document.all("trTAT").style.display="inline";
					document.all("lstTATRange").selectedIndex=0;
					document.all("lstTATRange").disabled   = true ;
					document.all("optDaywise").checked= false;
					document.all("optDaywise").disabled= true;
					document.all("optKRAwise").checked= true;
					document.all("optKRAwise").disabled= true;
					document.all("trPAN").style.display="inline";
					document.all("txtFromKRAId").disabled= false;
					document.all("txtToKRAId").disabled= false;
				}
				else
				{
					//alert("Statuswise summary");
					document.all("trTAT").style.display="none";
					document.all("trPAN").style.display="none";
					document.all("txtFromKRAId").disabled= true;
					document.all("txtToKRAId").disabled= true;
				}
			}
		else
			{
				if(document.all("optDetails").checked == true )
				{
					//alert("TATwise");
					document.all("trTAT").style.display="inline";
					document.all("lstTATRange").disabled   = false ;
					document.all("optDaywise").checked= true;
					document.all("optKRAwise").disabled= false;
					document.all("optDaywise").disabled= false;
					document.all("trPAN").style.display="inline";
					document.all("txtFromKRAId").disabled= false;
					document.all("txtToKRAId").disabled= false;
				}
				else
				{
					document.all("trPAN").style.display="none";
					document.all("txtFromKRAId").disabled= true;
					document.all("txtToKRAId").disabled= true;
					document.all("trTAT").style.display="inline";
					document.all("optKRAwise").disabled= false;
					document.all("optDaywise").disabled= false;
					
				}
			}
	}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 200px">
			<form id="FRM_RPT_KYCDocumentProcessedReport" method="post" runat="server">
				<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 10px"><asp:label id="lblTitle" runat="server" CssClass="PageTitle" Width="334px">KYC Document Processed Report</asp:label><INPUT id="hdnFilterFlag" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnDematDispatch" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnDematDispatchAddress" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnDematDispatch" runat="server"> <INPUT id="hdnPanel" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnCourierPin" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnCourierPin"
								runat="server"> <INPUT id="hdnDispatchMode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"> <INPUT id="hdnDocType" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnDematDispatch"
								runat="server"><INPUT id="hdnMode" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
								runat="server"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="444px"></asp:label>&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<tr>
						<td style="HEIGHT: 80px">
							<TABLE id="pnltbHeader" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD>Report Type</TD>
									<TD colSpan="3"><INPUT id="optStatuswise" type="radio" CHECKED value="optStatuswise" onclick="EnableDisable();"
											name="type" runat="server">&nbsp;Status 
										wise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optTATwise" type="radio" value="optTATwise" onclick="EnableDisable();" name="type"
											runat="server">&nbsp;Turn Around Time wise</TD>
								</TR>
								<TR>
									<TD style="WIDTH: 165px" width="165">Report Category</TD>
									<TD style="WIDTH: 259px" colSpan="2">
										<INPUT id="optSummary" type="radio" CHECKED value="optSummary" name="RadioGroup" onclick="EnableDisable();"
											runat="server">&nbsp;Summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optDetails" type="radio" value="optDetails" name="RadioGroup" onclick="EnableDisable();"
											runat="server">&nbsp;Details</TD>
									<TD style="WIDTH: 291px">
										<span id="spKYCStatus">
											<asp:dropdownlist id=lstKRAStatus style="DISPLAY: none" runat="server" Width="248px" DataValueField="KYC_STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDTKYCStatus %>" Height="20px">
											</asp:dropdownlist>
										</span>
									</TD>
								</TR>
								<TR>
									<td style="WIDTH: 165px" width="165">KRA&nbsp;Type</td>
									<td style="WIDTH: 259px"><SELECT id="lstKRAType" style="WIDTH: 238px" name="lstKRAType" runat="server">
										
										</SELECT></td>
									<td style="WIDTH: 172px" width="172">Entry Date From</td>
									<td style="WIDTH: 291px"><INPUT class="InputText" id="txtFromEntry" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromEntry" runat="server">&nbsp;To
										<INPUT class="InputText" id="txtToEntry" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtToEntry" runat="server"></FONT></td>
								</TR>
								<tr id="trPAN">
									<TD style="WIDTH: 165px" width="165">PAN</TD>
									<TD style="WIDTH: 259px" width="259"><INPUT class="InputText" id="txtPAN" style="WIDTH: 88px; HEIGHT: 20px" type="text" maxLength="10"
											size="9" name="txtPAN" runat="server"></TD>
									<TD style="WIDTH: 172px" width="172">Holder Name</TD>
									<TD style="WIDTH: 291px" width="291"><INPUT class="InputText" id="txtHolderName" style="WIDTH: 264px; HEIGHT: 20px" tabIndex="0"
											type="text" maxLength="105" size="38" name="txtHolderName" runat="server"></TD>
								</tr>
								<TR>
									<TD style="WIDTH: 165px">KRA&nbsp;Acknowledge&nbsp;No. From</TD>
									<TD style="WIDTH: 259px"><INPUT class="InputText" id="txtFromKRAId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
											maxLength="16" onchange="CopyTo(this.value,'txtToKRAId')" size="9" name="txtFromKRAId" runat="server">&nbsp; 
										To <INPUT class="InputText" id="txtToKRAId" style="WIDTH: 88px; HEIGHT: 20px" type="text"
											maxLength="16" size="9" name="txtToKRAId" runat="server"></TD>
									<TD style="WIDTH: 142px"></TD>
									<TD style="WIDTH: 234px"></TD>
								</TR>
								<TR id="trTAT">
									<TD style="WIDTH: 165px">Sort Order</TD>
									<TD style="WIDTH: 259px"><INPUT id="optDaywise" type="radio" CHECKED value="optDaywise" name="sort" runat="server">&nbsp;Daywise&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="optKRAwise" type="radio" value="optKRAwise" name="sort" runat="server">&nbsp;KRAwise</TD>
									<TD style="WIDTH: 172px">TAT Range</TD>
									<TD style="WIDTH: 291px"><SELECT id="lstTATRange" style="WIDTH: 238px" name="lstTATRange" runat="server">
											<OPTION value="ALL" selected>ALL</OPTION>
											<OPTION value="LT30">Less than 30</OPTION>
											<OPTION value="BTN30AND60">Between 30 to 60</OPTION>
											<OPTION value="BTN60AND90">Between 60 to 90</OPTION>
											<OPTION value="ABOVE90">Above 90</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
											size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
											runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
											value="Y" name="DisplayType" runat="server"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
											tabIndex="0" type="submit" value="View Report" name="cmdView" runat="server" accessKey="V">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
											tabIndex="0" type="button" value="Config" name="cmdConfig" accessKey="F">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="ClearFilter()" tabIndex="0" type="button" value="Clear" name="cmdClear"></TD>
								</TR>
							</TABLE>
						</td>
					</tr>
					</TR></TABLE>
			</form>
		</DIV>
	</body>
</HTML>

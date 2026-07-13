<%@ Page language="c#" Codebehind="FRM_RPT_INS_SEBI.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_BILL_SEBI" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_BILL_BrwisechrgSummary</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy"
			document.all("txtToDate").value="dd/mm/yyyy"
			document.all("chkLessThan30").checked=true;
			document.all("chkBetw31To60").checked=false;
			document.all("chkBetw61To90").checked=false;
			document.all("chkAbove90").checked=false;
		}

		function Details_Click()
		{
		 if(document.all("optDtl").checked==true)
		 {
			document.all("PlnSort").style.display="block";
			document.all("PlnDaysRange").style.display="block";
			document.all("chkLessThan30").checked=true;
			document.all("chkBetw31To60").checked=false;
			document.all("chkBetw61To90").checked=false;
			document.all("chkAbove90").checked=false;
		 }
		}
		
		function Summary_Click()
		{
		 if(document.all("optSum").checked==true)
		 {
			document.all("PlnSort").style.display="none";
		    document.all("PlnDaysRange").style.display="none";
		 }
		}
		
		function configOnclick() 
		{
				var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;	
				oArg.DisplayType= document.all("DisplayType").value;						

			  //max value 
			    
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 50;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);	
				document.all("DisplayType").value=oRetValue.DisplayType;
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
				) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function OpenPrintWin()
			{
			window.open("PrintFile.aspx");	
			}
			function submitMe()
			{
				var retVal = false;
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				if(document.all("optDtl").checked ==true)
				{
					if((document.all("chkLessThan30").checked ==false) && (document.all("chkBetw31To60").checked ==false)
					&& (document.all("chkBetw61To90").checked ==false) && (document.all("chkAbove90").checked ==false))
					{
						alert("Select atleast one type.");
						return false;
					}
				}
				
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				
				if(!retVal) 
				{
					alert("Enter valid date range")
				}
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}

					
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
				
				return(retVal);
				
			}
			function Body_OnLoad()
			{
			 Summary_Click();		
			}
		
			function cmdViewPDF_onclick()
			{
			// Get DP Details.
			Get_DP_DetailsForReport();
			var ExpType="";
			ExpType="PDF";
		
			var xml1="";
			Display=document.all("DisplayType").value;
			var type ="";
			var FromDate="NULL";
			var ToDate="NULL";
			var SortBy ="";
			var LessThan30="";
			var Between31To60="";
			var Between61To90="";
			var Above90="";
			var SortBy="";
			
			if(document.all("chkLessThan30").checked == true)
			{
				LessThan30="Y";
			}
			else
			{
				LessThan30="N";
			}
			
			if(document.all("chkBetw31To60").checked == true)
			{
				Between31To60="Y";
			}
			else
			{
				Between31To60="N";
			}
			
			if(document.all("chkBetw61To90").checked == true)
			{
				Between61To90="Y";
			}
			else
			{
				Between61To90="N";
			}
			if(document.all("chkAbove90").checked == true)
			{
				Above90="Y";
			}
			else
			{
				Above90="N";
			}
			
			if(document.all("optRta").checked == true)
			{
				SortBy="R";
			}
			else
			{
				SortBy="D";
			}
			
			if(document.all("optSum").checked == true)
			{
				type="S";
			}
			else	
			{
			   type="D";
			}
			if(document.all("txtFromDate").value=="dd/mm/yyyy")
			{
				FromDate= "NULL";
			}
			else
			{
				FromDate = document.all("txtFromDate").value;
			}
			
			if(document.all("txtToDate").value=="dd/mm/yyyy")
			{
				ToDate= "NULL";
			}
			else
			{
				ToDate = document.all("txtToDate").value;
			}
			if(document.all("txtFromDate").value =="dd/mm/yyyy" && document.all("txtToDate").value =="dd/mm/yyyy" )
			{
				alert("Enter Valid Date range.");
				return false;
			}
			/*if(document.all("txtFromDate").value !="dd/mm/yyyy" && document.all("txtToDate").value !="dd/mm/yyyy" )
			{
				if(document.all("txtFromDate").value > document.all("txtToDate").value)
				{
				alert("From date can not be greater than to date.");
				return false;
				}
			}*/
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy" && document.all("txtToDate").value !="dd/mm/yyyy" )
			{
				alert("Invalid date range.");
				return false;
			}
			if(document.all("txtFromDate").value !="dd/mm/yyyy" && document.all("txtToDate").value =="dd/mm/yyyy" )
			{
				alert("Invalid date range.");
				return false;
			}
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				alert("Error, From Date is greater than To Date.");
				return false;
			}
			if(document.all("optDtl").checked ==true)
				{
					if((document.all("chkLessThan30").checked ==false) && (document.all("chkBetw31To60").checked ==false)
					&& (document.all("chkBetw61To90").checked ==false) && (document.all("chkAbove90").checked ==false))
					{
						alert("Select atleast one type.");
						return false;
					}
				}
			
			if(document.all("optSum").checked==true)
			{
				// Generate XML
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"RPT_SEBI_Summary.rpt\">";
			
				// Set Values.
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"bdate\" VALUE=\""+address6+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
			}	
			else if (document.all("optDtl").checked==true)
			{
				// Generate XML
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				if(document.all("optRta").checked==true)
				{
					xml1 +="\" RPTNAME=\"RPT_SEBI_DetailsRTAWise.rpt\">";
				}
				else
				{
					xml1 +="\" RPTNAME=\"RPT_SEBI_DetailsDayWise.rpt\">";
				}
				// Set Values.
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@LT30\" VALUE=\"" + LessThan30 + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@BTW30and60\" VALUE=\"" + Between31To60 + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@BTW60and90\" VALUE=\"" + Between61To90 + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@ABV90\" VALUE=\"" + Above90 + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@SORT_BY\" VALUE=\"" + SortBy + "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
				xml1 += "<FRMFLD NAME=\"bdate\" VALUE=\""+address6+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";
				//alert(xml1);
				document.all("Rptxml").value = escape(xml1);
			}		
			return true;
		}	
		
		/*function Get_DP_Details()
		{			
			var str="Search";
			var Address=new Object;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			
			var sURL = "FRM_RPT_INS_SEBI.aspx?MODE=DPInfo";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert(szReply);
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return null;
			}
			
			var nodeFHolder = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
				alert("No Records Found");
				return null;
			}
			
			address0 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0").item(0).text;
			address1 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS1").item(0).text;
			address2 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS2").item(0).text;
			address3 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS3").item(0).text;
			address4 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS4").item(0).text;
			address5 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS5").item(0).text;
			address6 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS6").item(0).text;		
			
			return true;
		}	*/
		
		function chkTextReport_onClick()
		{
			
			if(document.all("chkTextReport").checked==true)
			{
			
				document.getElementById("cmdView").style.display="inline";
				document.getElementById("cmdViewPDF").style.display="none";
			}
			else
			{
				document.getElementById("cmdView").style.display="none";
				document.getElementById("cmdViewPDF").style.display="inline";
			}
		
		}
			
			
			
			
		</script>
</HEAD>
	<body onload="addhandlers(document.all);Body_OnLoad(); chkTextReport_onClick();" ms_positioning="GridLayout">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="framex" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" BackColor="Transparent" CssClass="pagetitle" Width="213px"> SEBI Report</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
				</tr>
			</table>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid">
				<TR>
					<TD></TD>
					<TD><INPUT id="optSum" onclick="Summary_Click();" type="radio" CHECKED value="optSum" name="optRpt"
							runat="server">&nbsp;Summary <INPUT id="optDtl" onclick="Details_Click();" type="radio" value="optDtl" name="optRpt"
							runat="server">&nbsp;Detailed</TD>
				</TR>
				<tr>
					<td>Date&nbsp;From &nbsp;</td>
					<td><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp; 
						&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 10px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp; To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;
						<DIV style="DISPLAY: inline; WIDTH: 10px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						<INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server"></td>
				</tr>
				<TR id="PlnSort">
					<TD></TD>
					<TD><INPUT id="optDay" type="radio" value="optDay" name="optDis" runat="server">&nbsp;DayWise&nbsp;<INPUT id="optRta" type="radio" CHECKED value="optRta" name="optDis" runat="server">&nbsp;RTAwise</TD>
				</TR>
				<TR id="PlnDaysRange">
					<TD style="HEIGHT: 20px">Days Range&nbsp;
					</TD>
					<TD style="HEIGHT: 20px"><INPUT id="chkLessThan30" type="checkbox" CHECKED name="chkPrintHolder" runat="server">Less 
						Than 30 <INPUT id="chkBetw31To60" type="checkbox" name="chkPrintHolder" runat="server">
						Between 30&nbsp;To 60&nbsp; <INPUT id="chkBetw61To90" type="checkbox" name="chkPrintHolder" runat="server">
						Between 60&nbsp;To 90 <INPUT id="chkAbove90" type="checkbox" name="chkPrintHolder" runat="server">Above 
						90</TD>
				</TR>
				<tr>
					<td align="right" colSpan="2"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server">&nbsp;&nbsp;<INPUT id="chkTextReport" onclick="chkTextReport_onClick()" type="checkbox" CHECKED name="chkTextReport"
							runat="server">&nbsp;Text File&nbsp;
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="InputButton" Width="80px" Text="View Report"
							Height="20px"></asp:button><INPUT class="inputButton" id="cmdViewPDF" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdViewPDF_onclick();"
							type="submit" value="View Report" name="cmdViewPDF" runat="server"> <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 90px; HEIGHT: 20px" accessKey="F"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"></td>
				</tr>
			</table>
		</form>
		<iframe style="DISPLAY: none; WIDTH: 300px; HEIGHT: 26px" name="framex" scrolling="no">
		</iframe>
	</body>
</HTML>

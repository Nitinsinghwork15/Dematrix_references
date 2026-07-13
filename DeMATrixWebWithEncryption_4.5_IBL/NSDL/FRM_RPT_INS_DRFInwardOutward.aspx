<%@ Page language="c#" Codebehind="FRM_RPT_INS_DRFInwardOutward.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_INS_DRFInwardOutward" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_INS_StockLedger</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../scripts/util.js"></SCRIPT>
		<script language="javascript">
	
	function lstInstructionCode_onchange()
	{
		if(document.getElementById("lstStatus")!=null)
		{
			document.getElementById("lstStatus").disabled=false;
			document.all("lstDPMStatus").disabled=false;
		}
		
		if(document.getElementById("lstDPMStatus")!=null)
		{
		// get dpm status for instruction slected
			var lstElement = document.getElementById("lstInstructionCode")
			var selectedItem = "A";			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
			
			// remove all items 
			for (var i= OptionSize; i>0; i--)		  
			document.getElementById("lstDPMStatus").remove(i);			
			
			//alert("market : " +document.getElementById("lstMarketType").value);		
			if(!objTypesXMLDOM.loadXML(XMLDPM.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("DPM_STATUS/STATUS");						
			var listsize = document.getElementById("lstDPMStatus").options.length-1

				for(var i=0 ; i < nodes.length ; i++)
				{	
						if (nodes.item(i).attributes.item(0).text == selectedItem )
						{
							if(selectedItem == 'B')
							{
							if(nodes.item(i).attributes.item(1).text == '902')
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
							}
							}
							else
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
							}
							
						}			
						else if((selectedItem == 'W')&& (nodes.item(i).attributes.item(1).text == '900'))
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
							}
						
					}
				}
				if(document.getElementById("lstStatus")!=null)
				{
					if(document.getElementById("lstStatus").value != '')
					{
					document.getElementById("lstDPMStatus").disabled=true;
					}
					if(document.getElementById("lstDPMStatus").value != '0')
					{
					document.getElementById("lstStatus").disabled=true;
					}
					
				}	
			}
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		
		function setStatusCombo()
		{
		   if(document.getElementById("lstStatus")!=null)
			{
				if(document.getElementById("lstStatus").value !="")
				{
					document.all("lstDPMStatus").disabled=true;
					document.all("lstDPMStatus").value="0";
				}
				else
				{
					document.all("lstDPMStatus").disabled=false;
				}
				if(document.all("lstDPMStatus").value !="0")
				{
					document.getElementById("lstStatus").disabled = true;
					document.getElementById("lstStatus").value="";
				}
				else
				{
					document.getElementById("lstStatus").disabled = false;
				}
				if(document.all("lstDPMStatus").value =="0" && document.all("lstStatus").value =="")
				{
					document.all("lstDPMStatus").disabled=false;
					document.getElementById("lstStatus").disabled=false;
				}
				document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			}
			document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			if(document.all("lstDPMStatus").value =="51")
			{
				document.all("chkRejectedReq").disabled=false;
			}
			else
			{
				document.all("chkRejectedReq").disabled=true;
				document.all("chkRejectedReq").checked=false;
			}
		}
	
	
	
		function ValidateInputs()
		{
		
		var Errors ="";
		var FromDate = document.all("txtFromDate").value; 
		var ToDate = document.all("txtToDate").value;
		var RejFromDate = document.all("txtRejectionDateFrom").value; 
		var RejToDate = document.all("txtRejectionDateTo").value;
		var RcvdFromDate = document.all("txtRcvdAtHOFrom").value; 
		var RcvdToDate = document.all("txtRcvdAtHOTo").value;
		
		
			//if((FromDate == "dd/mm/yyyy") || (ToDate == "dd/mm/yyyy"))
			//Errors = Errors + "\n Missing Search Filter Entry Date";

			if(document.all("chkText").checked==true && document.all("chkCSV").checked==true)
				{
					alert("Invalid Selection,Select either Text file or CSV output.");
					return false;
				}
				
			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
					
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
			try
			{		
				if((FromDate != "dd/mm/yyyy") || (ToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(FromDate,ToDate);
					if(retValCompare==false)
					{
					alert("Error, Entry Date From is greater than Entry To Date.");
					return false;
					}
				}
			
					
				if((RcvdFromDate != "dd/mm/yyyy") || (RcvdToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(RcvdFromDate,RcvdToDate);
					if(retValCompare==false)
					{
					alert("Error, HO received Date From is greater than HO received To Date.");
					return false;
					}
				}
				
				if((RejFromDate != "dd/mm/yyyy") || (RejToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(RejFromDate,RejToDate);
					if(retValCompare==false)
					{
					alert("Error, Rejection Date From is greater than Rejection Date To.");
					return false;
					}
				}
				
				if(document.all("lstSortLevel2").value == "0" && document.all("lstSortLevel3").value != "0" )
				{
						alert("Invalid selection,Select Sort level 2.")
						return false;
				}
				if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value))
				{
					alert("Invalid selection,Two sort levels can not be same.")
						return false;
				}
				if(document.all("lstSortLevel2").value !="0" &&document.all("lstSortLevel3").value != "0")
				{
					if((document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
					{
					alert("Invalid selection,Two sort levels can not be same.")
						return false;
					}
				}
			}
			catch(err)
			{
				alert("Invalid Date");
				return false;
			}
			
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
		
			//Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			
			var Branch="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			var RcvdFromDate="";
			var RcvdToDate="";
			var FromClientId="";
			var ToClientId="";
			var Status="";
			var RejReqOnly="";
			var SortBy="";
			var RejReqOnly="";
			var RejFromDate="";
			var RejToDate="";
			var ExeptionalDematCSV="";
			var sStatus="";
			var DPMStatus="";
			
					
			
			
			Display=document.all("DisplayType").value;
			
			if(document.all("chkRejectedReq").checked)
			{
				RejReqOnly=1;
			}
			else
			{
				RejReqOnly=0;
			}
		
			if(document.all("chkReqWithinMonthFromAcctOpening").checked)
			{
				ExeptionalDematCSV="A";
			}
			else
			{
				ExeptionalDematCSV="NULL";
			}
		
			if(document.all("txtFromClientId").value!="")
			{
				FromClientId= document.all("txtFromClientId").value;
			}
			else
			{
				FromClientId="00000000";
				
			}
			
			if(document.all("txtToClientId").value!="")
			{
				ToClientId= document.all("txtToClientId").value;
			}
			else
			{
				ToClientId="99999999";
			}
			
			if(document.all("txtBranch").value =="")
			{
				Branch ="";
				
			}
			else
			{
				Branch =document.all("txtBranch").value;
			}
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				FromDate="NULL";
				DateFromDesc="ALL";
			}
			else
			{
				FromDate=document.all("txtFromDate").value;
				DateFromDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				ToDate="NULL";
				DateToDesc="ALL";
			}
			else
			{
				ToDate=document.all("txtToDate").value;
				DateToDesc =document.all("txtToDate").value;
			}
			
			if(document.all("txtRcvdAtHOFrom").value =="dd/mm/yyyy")
			{
				RcvdFromDate="NULL";
			}
			else
			{
				RcvdFromDate=document.all("txtRcvdAtHOFrom").value;
			}
			
			if(document.all("txtRcvdAtHOTo").value =="dd/mm/yyyy")
			{
				RcvdToDate="NULL";
			}
			else
			{
				RcvdToDate=document.all("txtRcvdAtHOTo").value;
			}
			
			if(document.all("txtRejectionDateFrom").value =="dd/mm/yyyy")
			{
				RejFromDate="NULL";
			}
			else
			{
				RejFromDate=document.all("txtRejectionDateFrom").value;
			}
			if(document.all("txtRejectionDateTo").value =="dd/mm/yyyy")
			{
				RejToDate="NULL";
			}
			else
			{
				RejToDate=document.all("txtRejectionDateTo").value;
			}
			
			if(document.all("lstSortLevel2").value !="0" && document.all("lstSortLevel3").value =="0")
			{
				SortBy=document.all("lstSortLevel1").value +","+ document.all("lstSortLevel2").value;
			}
			else if(document.all("lstSortLevel2").value !="0" && document.all("lstSortLevel3").value !="0")
			{
				SortBy=document.all("lstSortLevel1").value +","+ document.all("lstSortLevel2").value +","+ document.all("lstSortLevel3").value;
			}
			else
			{
				SortBy=document.all("lstSortLevel1").value;
			}
			if(document.all("txthdnDpmStatus").value=="0" || document.all("txthdnDpmStatus").value=="")
						DPMStatus="-1";
					else
						DPMStatus=document.all("txthdnDpmStatus").value;
				
					if(DPMStatus == -1)
						sStatus = document.all("lstStatus").value ;  	
					else
						sStatus = DPMStatus;
						
						
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_DTS_InwardOutward.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BRANCH\" VALUE=\"" + Branch + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@RcvdAtHoFrom\" VALUE=\"" + RcvdFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@RcvdAtHoTo\" VALUE=\"" + RcvdToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + FromClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + ToClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + sStatus + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@RejReqOnly\" VALUE=\"" + RejReqOnly + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@SortBy\" VALUE=\"" + SortBy + "\" TYPE=\"STRING\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@RejDateFrom\" VALUE=\"" + RejFromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@RejDateTo\" VALUE=\"" + RejToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ExceptionalDematReqCSV\" VALUE=\"" + ExeptionalDematCSV + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+DateFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateTo\" VALUE=\""+DateToDesc+"\" />";
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
					|| e.name == "txtToDate" || e.name == "txtRcvdAtHOFrom" || e.name == "txtRcvdAtHOTo" 
					|| e.name == "txtRejectionDateFrom" || e.name == "txtRejectionDateTo") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtLocationID" )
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
		
		function Body_Onload()
		{		
				var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

				if(document.all("txtFromDate").value == "dd/mm/yyyy")
				document.all("txtFromDate").value = businessdate ;
				if(document.all("txtToDate").value == "dd/mm/yyyy")
				document.all("txtToDate").value =businessdate ;
				document.all("chkRejectedReq").disabled=true;
				document.all("chkRejectedReq").checked=false;
				EnableDisable();
		}
		
		function cmdClear_onClick()
		{
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtRcvdAtHOFrom").value="dd/mm/yyyy";
			document.all("txtRcvdAtHOTo").value="dd/mm/yyyy";
			document.all("txtRejectionDateFrom").value="dd/mm/yyyy";
			document.all("txtRejectionDateTo").value="dd/mm/yyyy";
			
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("lstDPMStatus").value=0;
			document.all("lstStatus").value="";  
			//document.all("optReport").checked=true;
			document.all("chkText").checked=true;
			document.all("lstSortLevel1").selectedIndex=0;
			document.all("lstSortLevel2").selectedIndex=0;
			document.all("lstSortLevel3").selectedIndex=0;
			document.all("chkReqWithinMonthFromAcctOpening").checked=false;
			document.all("txtBranch").value="";
			document.all("chkCSV").checked=false;
			document.all("cmdConfig").value="Configure";
			EnableDisable();
		}
		function EnableDisable()
		{
			
			if(document.all("chkCSV").checked)
			{
				document.all("cmdConfig").disabled =true;
			}
			if(document.all("chkText").checked)
			{
				document.all("cmdConfig").disabled=false;
			}
		}
		
		function EnableTextFile()
		{
			
			if(document.all("chkCSV").checked)
			{
				alert("CSV File is already selected.");
				document.all("chkText").checked=false;
			}
			
			if(document.all("chkText").checked)
			{
			document.all("cmdConfig").disabled=false;
			document.all("cmdConfig").value="Configure";
			}
			else
			{
			//document.all("chkCSV").checked=true;
			//document.all("cmdConfig").disabled=true;
			document.all("cmdConfig").value="Report Type";
			//value="Configure"
			}
		}
		
		function EnableCSVFile()
		{
			if(document.all("chkText").checked)
			{
				alert("Text File is already selected.");
				document.all("chkCSV").checked=false;
			}
			
			if(document.all("chkCSV").checked)
			{
			//document.all("chkText").checked=true;
			document.all("cmdConfig").disabled=true;
			document.all("cmdConfig").value="Configure";
			}
			else
			{
			//document.all("chkText").checked=true;
			document.all("cmdConfig").disabled=false;
			}
		}
		
		
		function configOnclick()
		{
			var oArgType= new Object();	
			var oArg = new Object();	
			if(document.all("chkText").checked)
			{
			oArg.topMargin = document.all("hdnTopMargin").value; 
			oArg.leftMargin = document.all("hdnLeftMargin").value;  
			oArg.colPerLine = document.all("hdnCharsPerRow").value; 
			oArg.linesPerPage  = document.all("hdnLinesPerPage").value;  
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
			oArg.rightMarginMax = 10;
			oArg.bottomMarginMax=10;			
			oArg.colPerLineMin = 85; 
			oArg.linesPerPageMin = 70 ;				
			///oArg.printedStationaryMax = 'N' ;
			oArg.topMarginMin  = 0;
			oArg.leftMarginMin = 0;	
			oArg.rightMarginMin =0;
			oArg.bottomMarginMin=0;						
			var oRetValue = window.showModalDialog("../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
			SetReportConfig(oRetValue); 
			document.all("DisplayType").value=oRetValue.DisplayType;	
			}
			
			else
			{
				var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				//SetReportTypeConfig(oReturnValue);
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
			}	
		}
		</script>
</HEAD>
	<body language="javascript" onLoad="InitializeMenuArea();addhandlers(document.all);lstInstructionCode_onchange();Body_Onload()">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_INS_StockLedger" method="post" runat="server">
				&nbsp;<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="213px">DRF Inward Outward Report</asp:label><br>
				<asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label>
				<TABLE id="Table2" cellpadding="3" cellspacing="0" style="BORDER-RIGHT:white 1px solid; BORDER-TOP:white 1px solid; BORDER-LEFT:white 1px solid; BORDER-BOTTOM:white 1px solid; HEIGHT:184px"
					width="710" border="0">
					<TR>
						<TD colSpan="4"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 1px" colSpan="4"></TD>
					</TR>
					<!--<TR>
						<TD>Location</TD>
						<TD><INPUT class="inputtext" id="txtLocationID" style="WIDTH: 142px; HEIGHT: 20px" type="text"
								maxLength="20" size="18" name="txtLocationID" runat="server">&nbsp; <INPUT class="inputbutton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
								onclick="cmdSearchLocation_onclick();" type="button" value="..." name="Button1" runat="server">&nbsp;
							<INPUT class="inputtext" id="Text1" style="WIDTH: 232px; HEIGHT: 20px" type="text" maxLength="15"
								size="33" name="txtLocationID" runat="server"></TD>
					</TR>
					-->
					<TR>
						<TD style="WIDTH: 163px; HEIGHT: 9px"></TD>
						<TD style="HEIGHT: 9px" colSpan="3"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 163px; HEIGHT: 20px"><asp:label id="lblTransaction" runat="server">Back-Office Status</asp:label></TD>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:dropdownlist id=lstStatus runat="server" Width="168px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
							</asp:dropdownlist></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 163px; HEIGHT: 13px">DPM Status</TD>
						<TD style="HEIGHT: 13px" colSpan="3"><SELECT id="lstDPMStatus" style="WIDTH: 168px" tabIndex="0" onChange="setStatusCombo();"
								name="lstDPMStatus" runat="server">
								<OPTION value="0" selected>--Select DPM Status--</OPTION>
							</SELECT>
							&nbsp;&nbsp;<INPUT id="chkRejectedReq" type="checkbox" CHECKED name="chkPrintCC" runat="server">Only 
							rejected Requests&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 163px; HEIGHT: 13px">Branch</TD>
						<TD style="HEIGHT: 13px" colSpan="3"><INPUT class="inputtext" id="txtBranch" onBlur="addZerosToLeft(this)" style="WIDTH: 88px; HEIGHT: 20px"
								type="text" maxLength="6" size="9" name="Text2" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onClick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 163px; HEIGHT: 5px">From Client ID</TD>
						<TD style="HEIGHT: 5px" colSpan="1"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 87px; HEIGHT: 20px" type="text"
								maxLength="8" onChange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId" runat="server">&nbsp;To&nbsp;<INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtToClientId" runat="server"></TD>
						<TD style="WIDTH: 100px; HEIGHT: 5px">Entry Date From</TD>
						<TD style="HEIGHT: 5px"><INPUT class="InputText" id="txtFromDate" style="HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To&nbsp;<INPUT class="InputText" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 163px; HEIGHT: 2px">Received at HO Date From</TD>
						<TD style="HEIGHT: 2px"><INPUT class="InputText" id="txtRcvdAtHOFrom" style="HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtRcvdAtHOFrom" runat="server">&nbsp;To&nbsp;
							<INPUT class="InputText" id="txtRcvdAtHOTo" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="10" size="12" value="dd/mm/yyyy" name="txtRcvdAtHOTo" runat="server"></TD>
						<TD style="WIDTH: 121px; HEIGHT: 2px">Rejection Date From</TD>
						<TD style="HEIGHT: 2px"><INPUT class="InputText" id="txtRejectionDateFrom" style="HEIGHT: 20px" type="text" maxLength="10"
								size="12" value="dd/mm/yyyy" name="txtRejectionDateFrom" runat="server">&nbsp;To
							<INPUT class="InputText" id="txtRejectionDateTo" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="10" size="12" value="dd/mm/yyyy" name="txtRejectionDateTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 175px; HEIGHT: 2px">Exceptional Requests</TD>
						<TD style="HEIGHT: 2px" colSpan="3"><INPUT id="chkReqWithinMonthFromAcctOpening" type="checkbox" name="chkReqWithinMonthFromAcctOpening"
								runat="server">Demat/Account Transfer/Inter DP Requests received within a month from account <BR/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;opening</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 164px; HEIGHT: 2px">Sort</TD>
						<TD style="HEIGHT: 2px" colSpan="3">Level&nbsp;1&nbsp;<SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server">
								<OPTION value="BRANCH_CODE" selected>Branch wise</OPTION>
								<OPTION value="Client_ID">Client Id wise</OPTION>
								<OPTION value="DRN">DRN wise</OPTION>
								<OPTION value="DRH_ENTRY_ON">Entry Date wise</OPTION>
								<OPTION value="RCVD_AT_HO_ON">Receipt At HO date wise</OPTION>
							</SELECT>&nbsp;&nbsp;Level&nbsp;2
							<SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="Client_ID">Client Id wise</OPTION>
								<OPTION value="DRN">DRN wise</OPTION>
								<OPTION value="DRH_ENTRY_ON">Entry Date wise</OPTION>
								<OPTION value="RCVD_AT_HO_ON">Receipt At HO date wise</OPTION>
							</SELECT>&nbsp;&nbsp;Level 3
							<SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="BRANCH_CODE">Branch wise</OPTION>
								<OPTION value="Client_ID">Client Id wise</OPTION>
								<OPTION value="DRN">DRN wise</OPTION>
								<OPTION value="DRH_ENTRY_ON">Entry Date wise</OPTION>
								<OPTION value="RCVD_AT_HO_ON">Receipt At HO date wise</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 164px"><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"></TD>
						<TD colSpan="3"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="hdnFormFeed" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="183" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="53" name="hdnLinesPerPage" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRightMargin" runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="VIEW" name="DisplayType" runat="server"><INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 164px"></TD>
						<TD colSpan="3"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 50px"></TD>
						<TD align="right" colSpan="3"><INPUT id="chkCSV" type="checkbox" name="chkCSV" onclick="EnableCSVFile();" runat="server">CSV File<INPUT id="chkText" type="checkbox" CHECKED name="chkText"  onclick="EnableTextFile();" runat="server">Text File
							<INPUT class="inputbutton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="v"
								onClick="return ValidateInputs();" type="submit" value="View Report" runat="server">&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear">&nbsp;&nbsp;
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

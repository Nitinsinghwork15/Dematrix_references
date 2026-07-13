<%@ Page language="c#" Codebehind="FRM_RPT_NonBillableTransactions.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_NonBillableTransactions" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_NonBillableTransactions</title>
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
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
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
			document.all("txtClientId").value="";
			document.all("txtISIN").value="";
			document.all("txtTargetClientId").value="";
			document.all("txtTranctionNo").value="";
			document.all("txtPledgeNo").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			//document.all("lstDPMStatus").selectedIndex=0;
			document.all("lstInstructionCode").selectedIndex=0;
			//document.all("lstMarkStatus").selectedIndex=0;
			//document.all("chkIPVPerformed").checked=false;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtClientId" || e.name == "txtTargetClientId" || e.name == "txtTranctionNo" || e.name == "txtPledgeNo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
				else  if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if (e.name == "txtISIN")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	
	
	function cmdSearchClient_OnClick()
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
	
	function cmdSearchTargetClient_OnClick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtTargetClientId").value=retVal.ClientId;
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		
		if(document.all("txtClientId").value.length != 8)
		{
			sError = sError +"Please Enter 8 digit Client Id.\n";
		}
		
		if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Please Enter Bill Period.\n";
		}
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
			if(!retValCompare)
			{
				sError = sError + "From Date is greater than To Date.\n";
			}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Date range.\n";
		}
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			Get_DP_Details();
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			
			var ClientId="";
			var TargetClientId="";
			var ClientDesc="";
			var TargetClientDesc="";
			var InstType="";
			var InstTypeDesc="";
			var Status="";
			var StatusDesc="";
			var MarkingStatus="";
			var MarkingStatusDesc="";
			var FromDate="";
			var DateFromDesc="";
			var DateToDesc="";
			var ToDate="";
			var TransNo="";
			var TransNoDesc="";
			var PledgeNo="";
			var PledgeNoDesc="";
			var ISIN="";
			var ISINDesc="";
			var ISSAMEHOLDER="";
			
			Display=document.all("DisplayType").value;
			
			if(document.all("txtClientId").value!="")
			{
				ClientId= document.all("txtClientId").value;
				ClientDesc = document.all("txtClientId").value;
			}
			else
			{
				ClientId="NULL";
				ClientId ="ALL";
			}
			
			if(document.all("txtTargetClientId").value!="")
			{
				TargetClientId= document.all("txtTargetClientId").value;
				TargetClientDesc=document.all("txtTargetClientId").value;
			}
			else
			{
				TargetClientId ="NULL";
				TargetClientDesc ="ALL";
			}
			if(document.all("lstInstructionCode").value=="ALL")
			{
				InstType="NULL";
				InstTypeDesc="ALL";
			}
			else
			{
				InstType=document.all("lstInstructionCode").value;
				InstTypeDesc=document.all("lstInstructionCode").options[document.all("lstInstructionCode").selectedIndex].text;
				
			}
			/*if(document.all("lstDPMStatus").value=="ALL")
			{
				status="NULL";
				StatusDesc="ALL";
			}
			else
			{
				status=document.all("lstDPMStatus").value;
				StatusDesc=document.all("lstDPMStatus").options[document.all("lstDPMStatus").selectedIndex].text;
				
			}
			if(document.all("lstMarkStatus").value=="ALL")
			{
				MarkingStatus="NULL";
				MarkingStatusDesc="ALL";
			}
			else
			{
				MarkingStatus =document.all("lstMarkStatus").value;
				MarkingStatusDesc =document.all("lstMarkStatus").options[document.all("lstMarkStatus").selectedIndex].text;
				
			}*/
			if(document.all("txtTranctionNo").value =="")
			{
				TransNo ="NULL";
				TransNoDesc="ALL";
			}
			else
			{
				TransNo =document.all("txtTranctionNo").value;
				TransNoDesc =document.all("txtTranctionNo").value;
			}
			if(document.all("txtPledgeNo").value =="")
			{
				PledgeNo ="NULL";
				PledgeNoDesc ="ALL";
			}
			else
			{
				PledgeNo =document.all("txtPledgeNo").value;
				PledgeNoDesc =document.all("txtPledgeNo").value;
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
			if(document.all("txtISIN").value =="")
			{
				ISIN ="NULL";
				ISINDesc ="ALL";
			}
			else
			{
				ISIN =document.all("txtISIN").value;
				ISINDesc =document.all("txtISIN").value;
			}
			ISSAMEHOLDER="N";
			if(document.getElementById("chkIsSameHolder").checked)
			{
				ISSAMEHOLDER="Y";
			}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"Rpt_Bill_NonBillableTrxns.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@BillPeriodFrom\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@BillPeriodTo\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@InstructionType\" VALUE=\"" + InstType + "\" TYPE=\"STRING\" SIZE=\"3\" />";
			xml1 += "<PARAM NAME=\"@ClientId\" VALUE=\"" + ClientId + "\" TYPE=\"STRING\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TargetClientId\" VALUE=\"" + TargetClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@TransactionNo\" VALUE=\"" + TransNo + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@PledgeNo\" VALUE=\"" + PledgeNo + "\" TYPE=\"INT\" SIZE=\"4\" />";
			xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
			xml1 += "<PARAM NAME=\"@Is_Same_Holder_Txn\" VALUE=\"" + ISSAMEHOLDER + "\" TYPE=\"STRING\" SIZE=\"2\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"sClientId\" VALUE=\""+ClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTargetClientId\" VALUE=\""+TargetClientDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sInstType\" VALUE=\""+InstTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sISIN\" VALUE=\""+ISINDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sTranNo\" VALUE=\""+TransNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sPledgeNo\" VALUE=\""+PledgeNoDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"FBillPeriod\" VALUE=\""+DateFromDesc+"\" />"; 
			xml1 += "<FRMFLD NAME=\"TBillPeriod\" VALUE=\""+DateToDesc+"\" />"; 
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	
	function cmdSearchISINHelp_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameISINHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtISIN").value=retVal.Isin;
			}
			return;
		}
	
	function setStatusCombo()
		{
			//if(document.getElementById("lstStatus")!=null)
			//{
			document.all("txthdnInstCode").value=document.all("lstInstructionCode").value;
			//document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			//}
			
		}
		function BodyOn_Load()
		{
			//document.all("lstInstructionCode").onchange(); 
			document.all("txthdnDpmStatus").Value="";
		}
		function lstInstructionCode_onchange()
		{
		
		  try
		  {
			var inst_code = document.all("lstInstructionCode").value;
			var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		  }
		  catch(e){}
			if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
			{
				//document.all("hdnCharsPerRow").value = 100;
				//document.all("txtFromExeDate").disabled = true;
				//document.all("txtToExeDate").disabled = true;				
				//if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
				//	document.all("txtFromBusinessDate").value = businessdate ;
			//	if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
				//	document.all("txtToBusinessDate").value = businessdate ;
				//document.all("txtFromExeDate").value = "dd/mm/yyyy" ;
				//document.all("txtToExeDate").value = "dd/mm/yyyy" ;
			}
			else
			{
				
				//document.all("hdnCharsPerRow").value = 120;
				//document.all("txtFromExeDate").disabled = false;
				//document.all("txtToExeDate").disabled = false;
		
				//if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
				//	document.all("txtFromExeDate").value = businessdate ;
				//if(document.all("txtToExeDate").value == "dd/mm/yyyy")
				//	document.all("txtToExeDate").value = businessdate ;
				//document.all("txtFromBusinessDate").value = "dd/mm/yyyy" ;
				//document.all("txtToBusinessDate").value = "dd/mm/yyyy" ;
			}	
			
		//code added by ajay for dpm status		
		document.all("lstDPMStatus").disabled = false;
		//document.all("spnMultipleDPMStatus").disabled = false;
		if(document.getElementById("lstDPMStatus")!=null)
		{
		// get dpm status for instruction slected
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstDPMStatus").options.length - 1 ;
			
			var lstElement = document.getElementById("lstInstructionCode")
			var selectedItem = lstElement.value;	
			if(selectedItem == 'H')
				selectedItem = 'E'
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstDPMStatus").options.length - 1 ;
			
			
			for (var i= OptionSize; i>0 ; i--)		  
			document.getElementById("lstDPMStatus").remove(i);	
			
			
			
			//alert("market : " +document.getElementById("lstMarketType").value);		
			if(!objTypesXMLDOM.loadXML(XMLDPM.xml ))
			{		
			alert();
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("DPM_STATUS/STATUS");						
			var listsize = document.getElementById("lstDPMStatus").options.length-1;
			
			newoption = document.createElement("OPTION");
			newoption.value = "-9999";
			newoption.text = "All Rejections";
			document.getElementById("lstDPMStatus").add(newoption);	
			var sDPMstatus = "";
			var isPrinted = "N";
			
				var arr = new Array();
				var strDPMStatus;
				
				/*if(document.all("hdnSelectiveDPMStatus").value != "")
				{
					strDPMStatus = document.all("hdnSelectiveDPMStatus").value;
					arr = strDPMStatus.split(",");
				}*/
				
				
				
				for(var i=0 ; i < nodes.length ; i++)
				{	
					isPrinted = "N";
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
							
							
							//document.getElementById("lstMultipleDPMStatus").add(newoption);	
							//sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + "<br/>"; 				
							/*if(document.all("hdnSelectiveDPMStatus").value != "")	
							{	
								var j=0;
								for(j=0;j < arr.length; j++)
								{	
									if(arr[j] == nodes.item(i).attributes(2).text)	
									{	
										sDPMstatus = sDPMstatus + "<input type='checkbox' checked name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 
										isPrinted = "Y";
										break;
									}				
								}
								if(isPrinted == "N")
									sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>";
							}
							else
								sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 	*/			
							}
							}
							else
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);	
							
							
							//document.getElementById("lstMultipleDPMStatus").add(newoption);
							/*if(document.all("hdnSelectiveDPMStatus").value != "")	
							{	
								var j=0;
								for(j=0;j < arr.length; j++)
								{	
									if(arr[j] == nodes.item(i).attributes(2).text)		
									{
										sDPMstatus = sDPMstatus + "<input type='checkbox' checked name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 				
										isPrinted = "Y";
										break;
									 } 					
								}
								if(isPrinted == "N")
									sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>";
							}
							else
								sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 				*/
							}
							
						}			
						else if((selectedItem == 'W')&& (nodes.item(i).attributes.item(1).text == '900'))
							{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);
							
							
							//document.getElementById("lstMultipleDPMStatus").add(newoption);	
							//sDPMstatus = sDPMstatus + "<input type='checkbox' name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 							
							
						/*	if(document.all("hdnSelectiveDPMStatus").value != "")	
							{	
								var j=0;
								for(j=0;j < arr.length; j++)
								{	
									if(arr[j] == nodes.item(i).attributes(2).text)		
									{	
										sDPMstatus = sDPMstatus + "<input type='checkbox' checked name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 				
										isPrinted = "Y";
										break;
									}
								}
								if(isPrinted == "N")
									sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>";
							}
							else
								sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 	*/			
							
							}
						
					}
					
				}
				
				
				/*if(document.all("optSingleDPMStatus").checked == true)
				{
					document.all("lstDPMStatus").disabled = false;
					document.all("spnMultipleDPMStatus").disabled = true; 
				}	
				else
				{
					document.all("lstDPMStatus").disabled = true;
					document.all("spnMultipleDPMStatus").disabled = false; 
				}*/
							
				/*if(document.getElementById("lstStatus")!=null)
				{
					if(trim(document.getElementById("lstStatus").value) != '')
					{
					document.getElementById("lstDPMStatus").disabled=true;
					//document.getElementById("spnMultipleDPMStatus").disabled=true;	
					}
					if(document.getElementById("lstDPMStatus").value != '0')
					{
					document.getElementById("lstStatus").disabled=true;
					document.getElementById("spnMultipleDPMStatus").disabled=true;	
					}
					
				}	*/
		}
		
		/*if(selectedItem != "K" && selectedItem != "O" && selectedItem != "L" && selectedItem != "N" && selectedItem != "M") 
		{
			newoption = document.createElement("OPTION");			
			newoption.value = "9999";
			newoption.text = "Other Than Closed Settled";
			document.getElementById("lstDPMStatus").add(newoption);	
						
		}*/

		//code ended for dpm status		
		
		}
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);BodyOn_Load()">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_NonBillableTransactions" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Non Billable Transactions Report</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 672px; BORDER-BOTTOM: 1px solid; HEIGHT: 127px"
					cellSpacing="0" cellPadding="1" width="672" border="0">
					<TR>
						<TD style="WIDTH: 196px; HEIGHT: 23px">Bill Period From</TD>
						<TD id="txtAcctId" style="WIDTH: 288px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtFromDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="red">*</FONT>&nbsp; 
							To <INPUT class="InputText" id="txtToDate" style="WIDTH: 81px; HEIGHT: 20px" tabIndex="2"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT>&nbsp;</TD>
						<TD style="WIDTH: 120px">Instruction</TD>
						<TD style="WIDTH: 165px; HEIGHT: 23px"><SELECT id="lstInstructionCode" style="WIDTH: 226px" 
								name="lstInstructionCode" runat="server" tabIndex=3>
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 196px; HEIGHT: 23px">Client Id</TD>
						<TD style="WIDTH: 125px; HEIGHT: 23px"><INPUT class="inputtext" id="txtClientId" style="WIDTH: 75px; HEIGHT: 20px" type="text"
								maxLength="8" size="7" name="txtClientId" runat="server" tabIndex=4>&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick()"
								type="button" value="..." name="cmdFromSearchClient" tabIndex=5><FONT color="red">*</FONT>&nbsp;</TD>
						<TD style="WIDTH: 166px; HEIGHT: 23px"></TD>
						<TD style="WIDTH: 120px" colSpan="1">Target Client Id</TD>
						<TD style="HEIGHT: 23px"><INPUT class="inputtext" id="txtTargetClientId" style="WIDTH: 75px; HEIGHT: 20px" type="text"
								maxLength="8" size="7" name="txtTargetClientId" runat="server" tabIndex=6>&nbsp;<INPUT class="InputButton" id="cmdFromSearchTargetClient" style="WIDTH: 20px; HEIGHT: 20px"
								onclick="cmdSearchTargetClient_OnClick()" type="button" value="..." name="cmdFromSearchTargetClient" tabIndex=7></TD>
						<TD style="HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 196px; HEIGHT: 25px">Transaction No.</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><INPUT class="inputtext" id="txtTranctionNo" style="WIDTH: 120px; HEIGHT: 20px" type="text"
								maxLength="14" size="10" name="txtTranctionNo" runat="server" tabIndex=8></TD>
						<TD style="WIDTH: 166px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 120px">Pledge No.</TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"><INPUT class="inputtext" id="txtPledgeNo" style="WIDTH: 120px; HEIGHT: 20px" type="text"
								maxLength="14" size="10" name="txtPledgeNo" runat="server" tabIndex=9></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 196px; HEIGHT: 25px">ISIN</TD>
						<TD style="WIDTH: 125px; HEIGHT: 25px"><INPUT class="InputText" id="txtISIN" style="WIDTH: 92px; HEIGHT: 20px" tabIndex="10" type="text"
								maxLength="12" size="10" name="txtISIN" runat="server" Height="20px" WIDTH="134px">&nbsp;<BUTTON class="InputButton" id="cmdSearchISINHelp" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISINHelp_Onclick();"
								tabIndex="11" name="cmd" type="button" value="...">...</BUTTON></TD>
						<TD style="WIDTH: 166px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 120px; HEIGHT: 25px">Is Same Holder TXN</TD>
						<TD style="WIDTH: 118px; HEIGHT: 25px"><input type="checkbox" id="chkIsSameHolder" runat=server></TD>
						<TD style="HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="12" type="submit" value="View Report" name="cmdView" runat="server" accesskey="V">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="13" type="button" value="Config" name="cmdConfig" accesskey="F">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear" accesskey="C">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionRejectionMemo.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InstructionRejectionMemo" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionRejectionMemo</title>
		<meta name="vs_showGrid" content="False">
		<meta content="False" name="vs_snapToGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function body_onLoad()
		{
			OptProcessRejection_onClick();
			lstInstructionType_onchange();
		}
		function setStatusCombo()
		{
			if(document.getElementById("lstDPMStatus")!=null)
			{
				document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			}
			
		}
		function lstInstructionType_onchange()
		{
			
			var lstElement = document.getElementById("lstInstructionType")
				var selectedItem = lstElement.value;
				
			if(selectedItem=='A' || selectedItem=='B')
			{
				document.all("txtExeFromDate").value="dd/mm/yyyy";
				document.all("txtExeFromDate").value="dd/mm/yyyy";
				document.all("txtExeFromDate").disabled = true;
				document.all("txtExeToDate").disabled = true;
			}
			else
			{
				document.all("txtExeFromDate").disabled = false;
				document.all("txtExeToDate").disabled = false;
			}
			
			
			document.all("lstDPMStatus").disabled = false;
			document.all("spnMultipleDPMStatus").disabled = false;		
			if(document.getElementById("lstDPMStatus")!=null)
			{
			
			// get dpm status for instruction slected
				
				if(selectedItem == 'H')
					selectedItem = 'E'
				
				var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
				var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
				
				
				
				for (var i= OptionSize; i>0; i--)		  
					document.getElementById("lstDPMStatus").remove(i);			
				
				if(!objTypesXMLDOM.loadXML(XMLDPM.xml ))
				{		
					var Err = "XML string incorrect " ;
					alert(Err);		
				}
				else
				{
					var nodes = objTypesXMLDOM.getElementsByTagName("DPM_STATUS/STATUS");						
					var listsize = document.getElementById("lstDPMStatus").options.length-1;
					var isSelectedItemAvailable=0;
					for(var j=0 ; j < nodes.length ; j++)
					{
						if (nodes.item(j).attributes.item(0).text == selectedItem )
						{	
							isSelectedItemAvailable = 1;
							break;
						}
					}
					
					if(lstElement.value != "ALL" && isSelectedItemAvailable == 1)
					{
						
						newoption = document.createElement("OPTION");
						newoption.value = "-9999";
						newoption.text = "All Rejections";
						document.getElementById("lstDPMStatus").add(newoption);
					}	
			
					var sDPMstatus = "";
					var isPrinted = "N";
					
					var arr = new Array();
					var strDPMStatus;
						
					if(document.all("hdnSelectiveDPMStatus").value != "")
					{
						strDPMStatus = document.all("hdnSelectiveDPMStatus").value;
						arr = strDPMStatus.split(",");
					}
				
						for(var i=0 ; i < nodes.length ; i++)
						{	
								isPrinted = "N";
								if(nodes.item(i).attributes(2).text == "53" || nodes.item(i).attributes(2).text == "54" ||
									nodes.item(i).attributes(2).text == "55" || nodes.item(i).attributes(2).text == "1013" 
									|| nodes.item(i).attributes(2).text == "35" || nodes.item(i).attributes(2).text == "40"  )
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
										
											if(document.all("hdnSelectiveDPMStatus").value != "")	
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
												sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 						
										}
										}
										else
										{
										newoption = document.createElement("OPTION");			
										newoption.value = nodes.item(i).attributes(2).text;
										newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
										document.getElementById("lstDPMStatus").add(newoption);		
										
											if(document.all("hdnSelectiveDPMStatus").value != "")	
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
												sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 				
													
										}
										
									}			
									else if((selectedItem == 'W')&& (nodes.item(i).attributes.item(1).text == '900'))
									{
										newoption = document.createElement("OPTION");			
										newoption.value = nodes.item(i).attributes(2).text;
										newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
										document.getElementById("lstDPMStatus").add(newoption);	
										
										if(document.all("hdnSelectiveDPMStatus").value != "")	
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
											sDPMstatus = sDPMstatus + "<input type='checkbox'  name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 							
									}
										
								}
							}	
						}
							document.all("spnMultipleDPMStatus").innerHTML= sDPMstatus;
					}
				if(document.all("optSingleDPMStatus").checked == true)
				{
					document.all("lstDPMStatus").disabled = false;
					document.all("spnMultipleDPMStatus").disabled = true; 
				}	
				else
				{
					document.all("lstDPMStatus").disabled = true;
					document.all("spnMultipleDPMStatus").disabled = false; 
				}
							
				if(document.getElementById("lstStatus")!=null)
				{
					if(trim(document.getElementById("lstStatus").value) != '')
					{
					document.getElementById("lstDPMStatus").disabled=true;
					document.getElementById("spnMultipleDPMStatus").disabled=true;	
					}
					if(document.getElementById("lstDPMStatus").value != '0')
					{
					document.getElementById("lstStatus").disabled=true;
					document.getElementById("spnMultipleDPMStatus").disabled=true;	
					}
					
				}	
				if(document.all("OptCounterRejection").checked == true)
				{
					document.all("lstDPMStatus").disabled = true;
					document.all("spnMultipleDPMStatus").disabled = true;
				}		
		}

		function OptProcessRejection_onClick()
		{
			document.all("txtExeFromDate").disabled = false;
			document.all("txtExeToDate").disabled = false;
			document.all("OptCounterRejection").checked = false;
			//document.all("pnlClientId").style.display = "none";
			document.all("optSingleDPMStatus").disabled = false;
			document.all("optMultipleDPMStatus").disabled = false;
			if(document.all("optSingleDPMStatus").checked == true)
				document.all("lstDPMStatus").disabled = false;
			else	
				document.all("spnMultipleDPMStatus").disabled = false;
			 
			
		}
		function OptCounterRejection_onClick()
		{
			document.all("txtExeFromDate").value="dd/mm/yyyy";
			document.all("txtExeFromDate").value="dd/mm/yyyy";
			document.all("txtExeFromDate").disabled = true;
			document.all("txtExeToDate").disabled = true;
			document.all("OptProcessRejection").checked = false;
			//document.all("pnlClientId").style.display = "inline";
			document.all("optSingleDPMStatus").disabled = true;
			document.all("optMultipleDPMStatus").disabled = true;
			document.all("lstDPMStatus").disabled = true;
			document.all("spnMultipleDPMStatus").disabled = true;
		}
		
		function ClearFilter()
		{
		document.all("txtBranch").value ="";
		document.all("txtFromDate").value="dd/mm/yyyy"; 
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("txtExeFromDate").value="dd/mm/yyyy"; 
		document.all("txtExeToDate").value="dd/mm/yyyy";
		document.all("lstInstructionType").selectedindex=0;
		document.all("txtDispatchSrNoFrom").value ="";
		document.all("txtDispatchSrNoTo").value ="";
		}
		
		function configOnclick()
		{
			var oArg = new Object();		 				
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
				oArg.rightMarginMax = 10;
				oArg.bottomMarginMax=10;			
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;	
				oArg.rightMarginMin =0;
				oArg.bottomMarginMin=0;						
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue); 	
				document.all("DisplayType").value=oRetValue.DisplayType;				
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromDate"
					|| e.name == "txtToDate"
					|| e.name == "txtExeFromDate"
					|| e.name == "txtExeToDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");	
				} 
				else if ( e.name == "txtFromRefNo"
						|| e.name == "txtToRefNo")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}     
				if (e.name == "txtClientIdFrom"
						|| e.name == "txtClientIdTo"
						|| e.name == "txtBranch"
						|| e.name == "txtDispatchSrNoFrom"
						|| e.name == "txtDispatchSrNoTo"
						) 
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}   
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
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
		var retExeVal = false;
		var sErrors="";
		var sFromDate = document.all("txtFromDate").value;
		var sToDate = document.all("txtToDate").value;
		var sExeFromDate = document.all("txtExeFromDate").value;
		var sExeToDate = document.all("txtExeToDate").value;
		
		var sFromClient = document.all("txtClientIdFrom").value;
		var sToClient = document.all("txtClientIdTo").value;
		var sFromDisSrno = document.all("txtDispatchSrNoFrom").value;
		var sToDisSrno = document.all("txtDispatchSrNoTo").value;

		if((sFromClient!="" && sToClient=="") || (sFromClient=="" && sToClient!=""))
		{
			sErrors+="Please Enter Valid Client ID Range"+"\n";
		}

		if((sFromDisSrno!="" && sToDisSrno=="") || (sFromDisSrno=="" && sToDisSrno!=""))
		{
			sErrors+="Please Enter Valid Disptach SRNo Range"+"\n";
		}
						
		if(sFromClient!="" && sToClient!="")
		{
			if(sFromClient > sToClient)
			{
				sErrors+="From Client is greater than To Client."+"\n";
			}
		}
		
		if(sFromDisSrno!="" && sToDisSrno!="")
		{
			if(sFromDisSrno > sToDisSrno)
			{
				sErrors+="From Disptach SRNo is is greater than To Disptach SRNo."+"\n";
			}
		}
		
		retVal = isDate(sFromDate,"dd/MM/yyyy") 
			&& isDate(sToDate,"dd/MM/yyyy");
	
		retExeVal = isDate(sExeFromDate,"dd/MM/yyyy") 
			&& isDate(sExeToDate,"dd/MM/yyyy");
		if(retVal==false && retExeVal == false) 
		{
			sErrors+="Enter valid Execution date or Entry on date."+"\n";
		}
		if(retVal) 
		{
			var retValCompare = compareDates(sFromDate,sToDate);
			if(!retValCompare)
			{
				sErrors+="From Date is greater than To Date."+"\n";
			}
			
			/*var DateDiff;
			DateDiff=getDateDiff(sFromDate,sToDate);  
			if(DateDiff > 7)
			{
			alert("Date difference can not be greater than 7 days");
			return(false);
			}
			return(true);*/
		}
		
		if(retExeVal) 
		{
			var retExeValCompare = compareDates(sExeFromDate,sExeToDate);
			if(!retExeValCompare)
			{
				sErrors+="Execution From Date is greater than To Date."+"\n";
			}
		}
		if(sErrors!="")
		{
			alert(sErrors);
			return false;
		}
		//return(false);
		return true;	
	}
			
			function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		if(document.all("txtFromDate").value == "dd/mm/yyyy")
			document.all("txtFromDate").value = businessdate ;
		if(document.all("txtToDate").value == "dd/mm/yyyy")
			document.all("txtToDate").value =businessdate ;
		}
		function EnableDisableDPMStaus(evt)
		{
			if(evt.id == "optSingleDPMStatus")
			{
				document.all("lstDPMStatus").disabled = false;	
				document.all("spnMultipleDPMStatus").disabled = true;	
			}
			else
			{
				document.all("lstDPMStatus").disabled = true;	
				document.all("spnMultipleDPMStatus").disabled = false;	
			}
			
		}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all); body_onLoad();" MS_POSITIONING="GridLayout">
		<form id="FRM_RPT_INS_InstructionRejectionMemo" method="post" target="framex" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" Width="233px" CssClass="pagetitle" BackColor="Transparent">Instruction Rejection Memo</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="131px"></asp:label></td>
				</tr>
			</table>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 730px; BORDER-BOTTOM: 1px solid; HEIGHT: 226px">
				<tr>
					<td>Rejection Type</td>
					<td colSpan="3"><INPUT id="OptProcessRejection" onclick="OptProcessRejection_onClick();" type="radio" CHECKED
							value="OptRejectionType" name="OptProcessRejection" runat="server">Process <INPUT id="OptCounterRejection" onclick="OptCounterRejection_onClick();" type="radio" value="OptRejectionType"
							name="OptCounterRejection" runat="server">&nbsp;Counter</td>
					<td>Instruction</td>
					<td style="WIDTH: 194px" colspan="3"><SELECT id="lstInstructionType" style="WIDTH: 201px" onclick="lstInstructionType_onchange();"
							name="Select1" runat="server"></SELECT>&nbsp;</td>
				</tr>
				<TR>
					<td style="HEIGHT: 17px">Branch&nbsp;</td>
					<td style="HEIGHT: 17px" colSpan="3"><asp:textbox id="txtBranch" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
							Height="20px" MaxLength="6" Width="84px"></asp:textbox>&nbsp; <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="...">&nbsp;</td>
					<TD style="HEIGHT: 17px"><INPUT id="optSingleDPMStatus" onclick="EnableDisableDPMStaus(this);" type="radio" value="optDPMStatus"
							name="optDPMStatus" runat="server" CHECKED>&nbsp;DPM Status</TD>
					<TD style="WIDTH: 194px; HEIGHT: 17px" colspan="3"><SELECT id="lstDPMStatus" style="WIDTH: 202px" onchange="setStatusCombo();" name="lstDPMStatus"
							runat="server">
							<OPTION value="0" selected>--Select DPM Status--</OPTION>
						</SELECT></TD>
				</TR>
				<TR id="pnlClientId">
					<TD>Client Id</TD>
					<TD><asp:textbox id="txtClientIdFrom" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" Width="84px"
							CssClass="inputtext" Height="20px" MaxLength="8"></asp:textbox>&nbsp;</TD>
					<TD>To</TD>
					<TD><asp:textbox id="txtClientIdTo" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" Width="84px"
							CssClass="inputtext" Height="20px" MaxLength="8"></asp:textbox></TD>
					<TD style="WIDTH: 147px" vAlign="top" rowspan="8"><INPUT id="optMultipleDPMStatus" onclick="EnableDisableDPMStaus(this);" type="radio" value="Radio1"
							name="optDPMStatus" runat="server">&nbsp;Selective DPM Status</TD>
					<TD style="WIDTH: 194px" rowspan="8"><span id="spnMultipleDPMStatus" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; MARGIN: 1px; OVERFLOW: auto; BORDER-LEFT: black 1px solid; WIDTH: 200px; BORDER-BOTTOM: black 1px solid; HEIGHT: 151px; BACKGROUND-COLOR: white"
							runat="server"></span>
					</TD>
				</TR>
				<TR>
					<TD>Execution Date From</TD>
					<TD><INPUT class="inputtext" id="txtExeFromDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" size="8">
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp;
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtExeToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server" size="8">
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
				</TR>
				<TR>
					<TD>Entry Date From</TD>
					<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server" size="8">
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
						&nbsp;
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server" size="8">
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 6px">Dispatch SRNo From</TD>
					<TD style="HEIGHT: 6px"><asp:textbox id="txtDispatchSrNoFrom" tabIndex="1" runat="server" Width="84px" CssClass="inputtext"
							Height="20px" MaxLength="8" onchange="CopyTo(this.value,'txtDispatchSrNoTo');"></asp:textbox>&nbsp;&nbsp;&nbsp;</TD>
					<TD style="HEIGHT: 6px">To</TD>
					<TD style="HEIGHT: 6px"><asp:textbox id="txtDispatchSrNoTo" tabIndex="1" runat="server" Width="85px" CssClass="inputtext"
							Height="20px" MaxLength="8"></asp:textbox></TD>
				</TR>
				<tr>
					<td colspan="4">&nbsp;</td>
				</tr>
				<tr>
					<td colspan="4">&nbsp;</td>
				</tr>
				<tr>
					<td colspan="4">&nbsp;</td>
				</tr>
				<tr>
					<td colspan="4">&nbsp;</td>
				</tr>
				<TR>
				</TR>
				<TR>
					<TD align="right" colSpan="6"><INPUT id="hdnSelectiveDPMStatus" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnSelectiveDPMStatus" runat="server">&nbsp;&nbsp;<INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
							size="1" name="txthdnDpmStatus" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnSessionUserId" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" runat="server">
						<INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="80" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server">&nbsp; <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"> <INPUT id="chkTextFile" disabled type="checkbox" CHECKED name="chkTextFile" runat="server">Text 
						File
						<asp:button id="cmdView" accessKey="v" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
							Text="View Report"></asp:button>&nbsp; <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="ClearFilter();" type="button" value="Clear" name="cmdClear"></TD>
				</TR>
			</table>
		</form>
		<iframe style="DISPLAY: none; Z-INDEX: 101; LEFT: 10px; WIDTH: 423px; POSITION: absolute; TOP: 363px; HEIGHT: 19px"
			name="framex"></iframe>
	</body>
</HTML>

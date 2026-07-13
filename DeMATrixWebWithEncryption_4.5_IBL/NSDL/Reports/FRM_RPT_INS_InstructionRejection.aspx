<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionRejection.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InstructionRejection" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionRejection</title>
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
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function body_onLoad()
		{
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
									nodes.item(i).attributes(2).text == "55" || nodes.item(i).attributes(2).text == "1013" )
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
				if(document.all("optSingleDPMStatus").checked == true)
				{
					document.all("lstDPMStatus").disabled = true;
					document.all("spnMultipleDPMStatus").disabled = true;
				}		
		}

		function ClearFilter()
		{
			document.all("txtBranch").value ="";
			document.all("txtSlipSeries").value ="";
			document.all("txtSlipNoFrom").value ="";
			document.all("txtSlipNoTo").value ="";
			document.all("txtClientIdFrom").value ="";
			document.all("txtClientIdTo").value ="";
			document.all("txtEntryFromDate").value="dd/mm/yyyy"; 
			document.all("txtEntryToDate").value="dd/mm/yyyy";
			document.all("txtBusinessFromDate").value="dd/mm/yyyy"; 
			document.all("txtBusinessToDate").value="dd/mm/yyyy";
			document.all("lstInstructionType").selectedindex=0;
			document.all("txtRejectionFees").value ="";
			document.all("txtPostageInPune").value ="";
			document.all("txtPostageOutOfPune").value ="";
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
				if (e.name == "txtEntryFromDate"
						|| e.name == "txtEntryToDate"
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
						|| e.name == "txtSlipNoFrom"
						|| e.name == "txtSlipNoTo"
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
		var sErrors="";
		var sFromDate = document.all("txtEntryFromDate").value;
		var sToDate = document.all("txtEntryToDate").value;
		var sBusinessFromDate = document.all("txtBusinessFromDate").value;
		var sBusinessToDate = document.all("txtBusinessToDate").value;
		var sFromClient = document.all("txtClientIdFrom").value;
		var sToClient = document.all("txtClientIdTo").value;
		var sFromSlipNo = document.all("txtSlipNoFrom").value;
		var sToSlipNo = document.all("txtSlipNoTo").value;
		var sSlipSeries = document.all("txtSlipSeries").value;
		var sRejectionFess = document.all("txtRejectionFees").value;
		var sPostageInPune = document.all("txtPostageInPune").value;
		var sPostageOutOfPune = document.all("txtPostageOutOfPune").value;
		
		if(sRejectionFess=="")
		{
			sErrors+="Please Enter Rejection Fees"+"\n";
		}
		if(sPostageInPune=="")
		{
			sErrors+="Please Enter Postage in Pune"+"\n";
		}
		if(sPostageOutOfPune=="")
		{
			sErrors+="Please Enter postage Out Of Pune"+"\n";
		}
		if((sFromClient!="" && sToClient=="") || (sFromClient=="" && sToClient!=""))
		{
			sErrors+="Please Enter Valid Client ID Range"+"\n";
		}
		
		if(sSlipSeries!="")
		{
			if(sFromSlipNo=="" || sToSlipNo=="")
			{
				sErrors+="Please Enter Valid Slip No Range"+"\n";
			}
		}
		if(sSlipSeries=="")
		{
			if(sFromSlipNo!="" || sToSlipNo!="")
			{
				sErrors+="Please Enter Valid Slip Series"+"\n";
			}
		}
		if((sFromSlipNo!="" && sToSlipNo=="") || (sFromSlipNo=="" && sToSlipNo!=""))
		{
			sErrors+="Please Enter Valid Slip No Range"+"\n";
		}
					
		if(sFromClient!="" && sToClient!="")
		{
			if(sFromClient > sToClient)
			{
				sErrors+="From Client is greater than To Client."+"\n";
			}
		}
		
		if(sFromSlipNo!="" && sToSlipNo!="")
		{
			if(sFromSlipNo > sToSlipNo)
			{
				sErrors+="From Slip No is is greater than To Slip No."+"\n";
			}
		}
		if(sFromDate!="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
		{
			sErrors+="Enter Valid Date Range"+"\n";
		}
		if(sFromDate=="dd/mm/yyyy" && sToDate!="dd/mm/yyyy")
		{
			sErrors+="Enter Valid Date Range"+"\n";
		}
		if(sBusinessFromDate!="dd/mm/yyyy" && sBusinessToDate=="dd/mm/yyyy")
		{
			sErrors+="Enter Valid Date Range"+"\n";
		}
		if(sBusinessFromDate=="dd/mm/yyyy" && sBusinessToDate!="dd/mm/yyyy")
		{
			sErrors+="Enter Valid Date Range"+"\n";
		}
		if(sFromDate!="dd/mm/yyyy" && sToDate!="dd/mm/yyyy")
		{
			retVal = isDate(sFromDate,"dd/mm/yyyy") 
				&& isDate(sToDate,"dd/mm/yyyy");// && isDate(sBusinessFromDate,"dd/MM/yyyy") && isDate(sBusinessToDate,"dd/MM/yyyy");
			if(!retVal) 
			{
				sErrors+="Enter valid date range"+"\n";
			}
			if(retVal) 
			{
				var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
					sErrors+="Entry From Date is greater than To Date."+"\n";
				}
			}
		}	
		if(sBusinessFromDate!="dd/mm/yyyy" && sBusinessToDate!="dd/mm/yyyy")
		{
			retVal = isDate(sBusinessFromDate,"dd/mm/yyyy") 
				&& isDate(sBusinessToDate,"dd/mm/yyyy");
			if(!retVal) 
			{
				sErrors+="Enter valid date range"+"\n";
			}
			if(retVal) 
			{
				
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
						sErrors+="Entry From Date is greater than To Date."+"\n";
					}
			}
		}
		if(sErrors!="")
		{
			alert(sErrors);
			return false;	
		}
		
		return true;	
	}
			
		function SetBusinessDate()
		{		
			var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtEntryFromDate").value == "dd/mm/yyyy")
				document.all("txtEntryFromDate").value = businessdate ;
			if(document.all("txtEntryToDate").value == "dd/mm/yyyy")
				document.all("txtEntryToDate").value =businessdate ;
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
		<form id="FRM_RPT_INS_InstructionRejection" method="post" target="framex" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" runat="server" Width="233px" CssClass="pagetitle" BackColor="Transparent">Instruction Rejection Report</asp:label></td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" Width="131px"></asp:label></td>
				</tr>
			</table>
			<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 811px; BORDER-BOTTOM: 1px solid; HEIGHT: 167px">
				<tr>
					<td>
						Branch</td>
					<td style="HEIGHT: 17px">
						<asp:textbox id="txtBranch" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
							Width="84px" MaxLength="6" Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..."></td>
					<td style="HEIGHT: 17px">Slip Series</td>
					<td>
						<asp:textbox id="txtSlipSeries"  tabIndex="1" runat="server" CssClass="inputtext"
							Width="84px" MaxLength="8" Height="20px"></asp:textbox></td>
					<td>Instruction</td>
					<td style="WIDTH: 194px" colspan="3"><SELECT id="lstInstructionType" style="WIDTH: 201px" onclick="lstInstructionType_onchange();"
							name="Select1" runat="server"></SELECT>&nbsp;</td>
				</tr>
				<TR>
					<td style="HEIGHT: 17px">Slip No From</td>
					<td style="HEIGHT: 17px">
						<asp:textbox id="txtSlipNoFrom" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
							Width="84px" MaxLength="10" Height="20px"></asp:textbox></td>
					<td style="HEIGHT: 17px">To</td>
					<td style="HEIGHT: 17px">
						<asp:textbox id="txtSlipNoTo" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
							Width="84px" MaxLength="10" Height="20px"></asp:textbox></td>
					<TD style="HEIGHT: 17px"><INPUT id="optSingleDPMStatus" onclick="EnableDisableDPMStaus(this);" type="radio" value="optDPMStatus"
							name="optDPMStatus" runat="server" CHECKED>&nbsp;DPM Status</TD>
					<TD style="WIDTH: 194px; HEIGHT: 17px" colspan="3"><SELECT id="lstDPMStatus" style="WIDTH: 202px" onchange="setStatusCombo();" name="lstDPMStatus"
							runat="server">
							<OPTION value="0" selected>--Select DPM Status--</OPTION>
						</SELECT></TD>
				</TR>
				<TR id="pnlClientId">
					<TD>Client Id From</TD>
					<TD>
						<asp:textbox id="txtClientIdFrom" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
							Width="84px" MaxLength="8" Height="20px"></asp:textbox>&nbsp;</TD>
					<TD>To</TD>
					<TD>
						<asp:textbox id="txtClientIdTo" onblur="addZerosToLeft(this)" tabIndex="1" runat="server" CssClass="inputtext"
							Width="84px" MaxLength="8" Height="20px"></asp:textbox></TD>
					<TD style="WIDTH: 147px" vAlign="top" rowspan="8"><INPUT id="optMultipleDPMStatus" onclick="EnableDisableDPMStaus(this);" type="radio" value="Radio1"
							name="optDPMStatus" runat="server">&nbsp;Selective DPM Status</TD>
					<TD style="WIDTH: 194px" rowspan="8"><span id="spnMultipleDPMStatus" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; MARGIN: 1px; OVERFLOW: auto; BORDER-LEFT: black 1px solid; WIDTH: 200px; BORDER-BOTTOM: black 1px solid; HEIGHT: 151px; BACKGROUND-COLOR: white"
							runat="server"></span>
					</TD>
				</TR>
				<TR>
					<TD>Entry Date From</TD>
					<TD><INPUT class="inputtext" id="txtEntryFromDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtEntryFromDate" runat="server" size="8">
						&nbsp;&nbsp;
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtEntryToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" value="dd/mm/yyyy" name="txtEntryToDate" runat="server" size="8">
					</TD>
				</TR>
				<TR>
					<TD>Business&nbsp;Date From</TD>
					<TD><INPUT class="inputtext" id="txtBusinessFromDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtBusinessFromDate" runat="server">&nbsp;
					</TD>
					<TD>To</TD>
					<TD><INPUT class="inputtext" id="txtBusinessToDate" style="WIDTH: 85px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtBusinessToDate" runat="server">&nbsp;
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 6px">Rejection Fees</TD>
					<TD style="HEIGHT: 6px">
						<asp:textbox id="txtRejectionFees" tabIndex="1" runat="server" CssClass="inputtext" Width="84px"
							MaxLength="8" Height="20px"></asp:textbox>
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD style="HEIGHT: 6px"></TD>
					<TD style="HEIGHT: 6px"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 6px">Postage in Pune</TD>
					<TD style="HEIGHT: 6px">
						<asp:textbox id="txtPostageInPune" tabIndex="1" runat="server" CssClass="inputtext" Width="84px"
							MaxLength="8" Height="20px"></asp:textbox>
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
					<TD style="HEIGHT: 6px">Out of Pune</TD>
					<TD style="HEIGHT: 6px">
						<asp:textbox id="txtPostageOutOfPune" tabIndex="1" runat="server" CssClass="inputtext" Width="84px"
							MaxLength="8" Height="20px" ></asp:textbox>
						<DIV style="DISPLAY: inline; WIDTH: 9px; COLOR: red; HEIGHT: 15px" ms_positioning="FlowLayout">*</DIV>
					</TD>
				</TR>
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
							size="1" value="135" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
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

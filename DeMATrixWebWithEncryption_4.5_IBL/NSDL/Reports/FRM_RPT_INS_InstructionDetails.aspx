<%@ Page language="c#" Codebehind="FRM_RPT_INS_InstructionDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_INS_InstructionDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_INS_InstructionDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		var WarningsText="";
		WarningsText="72$Difference between Settlement Date and Business Date is more than 3 days.,"
		WarningsText+="73$Difference between Execution Date and Business Date is more than 3 days.,"
		WarningsText+="74$Valuation not found for entered ISIN.,"
		WarningsText+="75$Insufficient free balance for the selected ISIN.,"
		WarningsText+="76$No free balance available for the selected ISIN.,"
		WarningsText+="77$Selected client is dormant and has not performed transactions since last 6 months.,"
		WarningsText+="78$This is a first time high value delivery instruction to target DP account.,"
		WarningsText+="79$Previous Slip is Unused.,"
		WarningsText+="81$Minor Attaining Majority.";
		
		function chkDispWarn_onClick()
		 { 
		   if(document.all("chkDisplayOnlyWarnings").checked)
		    {
		      alert("You can not uncheck if Display Only Warning Records is checked.")
		      document.all("chkDisplayWarnings").checked = true ; 
		    }  
		 }
		
		function chkDispOnlyWarn_onClick()
		{
		  if(document.all("chkDisplayOnlyWarnings").checked)
		    {
		    document.all("chkDisplayWarnings").checked = true ;
		    }
		  else
		    {
		    document.all("chkDisplayWarnings").checked = false ;   
		    }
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
				document.all("hdnCharsPerRow").value = 100;
				document.all("txtFromExeDate").disabled = true;
				document.all("txtToExeDate").disabled = true;				
				if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
					document.all("txtFromBusinessDate").value = businessdate ;
				if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
					document.all("txtToBusinessDate").value = businessdate ;
				document.all("txtFromExeDate").value = "dd/mm/yyyy" ;
				document.all("txtToExeDate").value = "dd/mm/yyyy" ;
			}
			else
			{
				
				document.all("hdnCharsPerRow").value = 120;
				document.all("txtFromExeDate").disabled = false;
				document.all("txtToExeDate").disabled = false;
		
				if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
					document.all("txtFromExeDate").value = businessdate ;
				if(document.all("txtToExeDate").value == "dd/mm/yyyy")
					document.all("txtToExeDate").value = businessdate ;
				//document.all("txtFromBusinessDate").value = "dd/mm/yyyy" ;
				//document.all("txtToBusinessDate").value = "dd/mm/yyyy" ;
			}	
			
		//code added by ajay for dpm status		
		document.all("lstDPMStatus").disabled = false;
		document.all("spnMultipleDPMStatus").disabled = false;
		if(document.getElementById("lstDPMStatus")!=null)
		{
		// get dpm status for instruction slected
			
			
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
				
				if(document.all("hdnSelectiveDPMStatus").value != "")
				{
					strDPMStatus = document.all("hdnSelectiveDPMStatus").value;
					arr = strDPMStatus.split(",");
				}
			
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
							
							
							//document.getElementById("lstMultipleDPMStatus").add(newoption);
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
							
							
							//document.getElementById("lstMultipleDPMStatus").add(newoption);	
							//sDPMstatus = sDPMstatus + "<input type='checkbox' name='chkDPMStatus' value="+nodes.item(i).attributes(2).text +"/>" + nodes.item(i).text + " (" + nodes.item(i).attributes(2).text + ")" + "<br/>"; 							
							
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
		}
		
		if(selectedItem != "K" && selectedItem != "O" && selectedItem != "L" && selectedItem != "N" && selectedItem != "M") 
		{
			newoption = document.createElement("OPTION");			
			newoption.value = "9999";
			newoption.text = "Other Than Closed Settled";
			document.getElementById("lstDPMStatus").add(newoption);	
						
		}

		//code ended for dpm status		
		
		}
		function cmdClearOnclick()
		{		
			document.all("txtBranch").value="";
			document.all("lstInstructionCode").selectedIndex = 0;
			document.all("lstStatus").selectedIndex  =  0;
			document.all("txtLocation").value =  "";
			document.all("txtFromBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtToBusinessDate").value =  "dd/mm/yyyy";
			document.all("txtFromExeDate").value = "dd/mm/yyyy" ;  
			document.all("txtToExeDate").value =  "dd/mm/yyyy" ;
			document.all("txtFromClient").value="";
			document.all("txtToClient").value="";
			document.all("txtUserId").value="";
			document.all("lstDPMStatus").value="0";
			document.all("chkDisplayOnlyWarnings").checked=false;
			document.all("chkDisplayWarnings").checked=false;
			document.all("chkDPMOnly").checked=false;
			document.all("chkElectronic").checked=false;
			document.all("chkOnlyHighValue").checked=false;
			document.all("chkPOA").checked=false;
			document.all("txtWarnings").value="";
			document.all("txtDisplayWarning").value="";
		}
		
		function configOnclick() 
		{
			var oArg = new Object();		 								
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				oArg.printedStationary = document.all("hdnPrintedStny").value ;
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.DisplayType= document.all("DisplayType").value;
												
				oArg.colPerLineMax = 140; 
				oArg.linesPerPageMax = 50 ;				
				oArg.topMarginMax  = 5;					 
				oArg.leftMarginMax = 5;	
				// new 		 			
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
				
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75 ;				
				oArg.topMarginMin = 0;					 
				oArg.leftMarginMin = 0;							
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;			
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;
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
		
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	document.all("txtLocation").value=retVal.LocationId; 
			}
 
		}
		
		function OpenPrintWin()
		{
			window.open("PrintFile.aspx");	
		}
		
		/*function submitMe()
		{
			var retVal = false;
			
			var sFromDate = document.all("txtFromBusinessDate").value;
			var sToDate = document.all("txtToBusinessDate").value;
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			var sFromExeDate=document.all("txtFromExeDate").value; 
			var sToExeDate=document.all("txtToExeDate").value; 
			
				if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
					{
						var inst_code = document.all("lstInstructionCode").value;
						if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
						{
							alert("Enter Business Date");
							return false;
						}
						if(sFromExeDate =="dd/mm/yyyy" && sToExeDate=="dd/mm/yyyy")
						{
							alert("Enter either Business Date or Execution Date");				 
							return false;
						}					
					}
			 
			
			if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy" && 
				sFromExeDate =="dd/mm/yyyy" && sToExeDate=="dd/mm/yyyy" )
				{ 
				    alert("Enter either Business Date or Execution Date");
					return false;
					
				}
				
			
			if(	 ((sFromClient.length==0) && (sToClient.length!=0)) ||
			 ((sFromClient.length!=0) && (sToClient.length==0))) 
			{
				alert("Enter Valid Client Range");
				return false;
			}
			
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				alert("Enter valid Client Id range")
				return false;
			}
			
			if (sFromClient * 1 > sToClient * 1)
			{
				alert("From Client ID cannot be greater than To Client ID")
				return false;
			}
			
			
			
			if(sFromDate !="dd/mm/yyyy" && sToDate!="dd/mm/yyyy")
			{ 			  
			if(!ValidateBusinessDate(sFromDate,sToDate))
				 return false;
			}
			sFromDate=document.all("txtFromExeDate").value; 
			sToDate=document.all("txtToExeDate").value;  
			if(!ValidateExeDate(sFromDate,sToDate))
				return false;
			
		}
		
		*/
		
		function submitMe()
		{
			var retVal = false;
			var retValCompare = false;
			var sFromDate = document.all("txtFromExeDate").value;
			var sToDate = document.all("txtToExeDate").value;
			
			var sBFromDate  = document.all("txtFromBusinessDate").value;
			var sBToDate = document.all("txtToBusinessDate").value;
			
				if(sBFromDate =="dd/mm/yyyy" && sBToDate=="dd/mm/yyyy")
					{
						var inst_code = document.all("lstInstructionCode").value;
						if((inst_code == 'A')|| (inst_code == 'B')|| (inst_code == 'W'))
						{
							alert("Enter Business Date");
							return false;
						}
						if(sFromDate =="dd/mm/yyyy" && sToDate=="dd/mm/yyyy")
						{
							alert("Enter either Business Date or Execution Date");				 
							return false;
						}
					}
			 
			
			if(sFromDate == "dd/mm/yyyy" && sToDate == "dd/mm/yyyy" && sBFromDate == "dd/mm/yyyy" && sBToDate == "dd/mm/yyyy")
			 {
			   alert("Enter Either Business Date or Execution Date.");
			   return false;			 
			 }	
			 
			 if(sFromDate != "dd/mm/yyyy" || sToDate != "dd/mm/yyyy")
			 {
			  if (sFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution From Date")
					return false;
				}
				if (sToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Execution To Date")
					return false;
				}
			 }
			if(sFromDate != "dd/mm/yyyy" && sToDate != "dd/mm/yyyy")
			 {				
			  	retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Execution Date is greater than To Date.");
				return(retValCompare);
				} 
			}		 		
			if(sBFromDate != "dd/mm/yyyy" || sBToDate != "dd/mm/yyyy")
			{
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Business Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date")
					return false;
				}
			
			}
			if(sBFromDate != "dd/mm/yyyy" && sBToDate != "dd/mm/yyyy")
			 {
				if (sBFromDate == "dd/mm/yyyy")
				{
					alert("Enter valid From Business Date")
					return false;
				}
				if (sBToDate == "dd/mm/yyyy")
				{
					alert("Enter valid Business To Date")
					return false;
				}
				
				var bValid = isDate(sBFromDate,"dd-MM-yyyy") && isDate(sBToDate,"dd-MM-yyyy");
				if(bValid)
				{
				 	retValCompare = compareDates(sBFromDate,sBToDate);
					if(!retValCompare)
					{
					alert("From Business Date is greater than To Date.");
					return(retValCompare);
					} 				
				}
				else
				{
				 	alert("Enter valid Business Date Range");
					return false;
				}		
			 
			}
			var sFromClient = document.all("txtFromClient").value;
			var sToClient = document.all("txtToClient").value;
			
			if(((sFromClient.length==0) && (sToClient.length!=0)) ||
			 ((sFromClient.length!=0) && (sToClient.length==0))) 
			{
				alert("Enter Valid Client Range");
				return false;
			}
			
			if (((sFromClient.length != 0) && (sToClient.length == 0)) ||  ((sFromClient.length == 0) && (sToClient.length != 0)))
			{
				alert("Enter valid Client Id range")
				return false;
			}
			
			if (sFromClient * 1 > sToClient * 1)
			{
				alert("From Client ID cannot be greater than To Client ID")
				return false;
			}	
			
			// Validation added for sort levels
			if((document.all("lstSortLevel1").value==document.all("lstSortLevel2").value) ||(document.all("lstSortLevel1").value==document.all("lstSortLevel3").value) || (document.all("lstSortLevel2").value==document.all("lstSortLevel3").value))
			{
				alert("Invalid selection,Two sort levels can not be same.")
					return false;
			}
		}
		
		function ValidateExeDate(sFromDate,sToDate)
		{			
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
					
			if(retVal) 
			{
			var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Date is greater than To Date.");
				return(false);
				}
			}			
			return(true);
			
		}
		
		function setStatusCombo()
		{
			if(document.getElementById("lstStatus")!=null)
			{
			document.all("txthdnInstCode").value=document.all("lstInstructionCode").value;
			document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			}
			
		}
		
		function ValidateBusinessDate(sFromDate,sToDate)
		{
			if (sFromDate.length == 0)
			{
				alert("Enter valid From Date")
				return retVal;
			}
			if (sToDate.length == 0)
			{
				alert("Enter valid To Date")
				return retVal;
			}
			
			
			retVal = isDate(sFromDate,"dd-MM-yyyy") 
				&& isDate(sToDate,"dd-MM-yyyy");
			
			
			if((sFromDate.length == 0) && (sToDate.length == 0))
			{
				return true;
			}
			if(!retVal) 
			{
				alert("Enter valid date range")
			}
			
			if(retVal) 
			{
			    var retValCompare = compareDates(sFromDate,sToDate);
				if(!retValCompare)
				{
				alert("From Date is greater than To Date.");
				return(retValCompare);
				}
				
				var DateDiff;
				DateDiff=getDateDiff(sFromDate,sToDate);  
				if(DateDiff > 7)
				{
				alert("Date difference can not be greater than 7 days");
				return(false);
				}
				return(true);
				
			}
			
			return(retVal);
			
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtBranch" 
						|| e.name == "txtScheme")
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");						
				}
				
				if (e.name == "txtFromClient" 
					|| e.name == "txtToClient" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
			}
			return true;
		}
		
	function cmdSearchUsers_onclick()
    {
	var retVal;
	retVal = window.showModalDialog("../../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	 document.all("txtUserId").value=retVal.UserId;
     }
		
		function SetBusinessDate()
		{		
		var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		//if(document.all("txtFromBusinessDate").value == "dd/mm/yyyy")
		//	document.all("txtFromBusinessDate").value = businessdate ;
		//if(document.all("txtToBusinessDate").value == "dd/mm/yyyy")
		//	document.all("txtToBusinessDate").value =businessdate ;
		if(document.all("txtFromExeDate").value == "dd/mm/yyyy")
			document.all("txtFromExeDate").value = businessdate ;
		if(document.all("txtToExeDate").value == "dd/mm/yyyy")
			document.all("txtToExeDate").value =businessdate ;
		}
		
		function BodyOn_Load()
		{
		document.all("lstInstructionCode").onchange(); 
		document.all("txthdnDpmStatus").Value="";
		document.all("hdnWarning").value=WarningsText;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
			{				
				document.all("txtFromClient").value=retVal.ClientId;
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		
		function ShowWarnings()
		{
			var retVal;
			//retVal = window.showModalDialog("../../NSDL/frmInstWarnings.html"); 
			retVal = window.showModalDialog("../../NSDL/frmInstWarnings.html","","dialogHeight:340px;dialogWidth:500px; resizable=no; scrollbars=no;");
			if(retVal != null)
			{	
				document.all("txtWarnings").value=retVal.WarningCode; 
				document.all("txtDisplayWarning").value=retVal.WarningDescription;
			}
			
		}
		
		function selectCode()
		{		
			document.all("txtWarnings").value= window.event.srcElement.parentElement.children.item(0).innerHTML ;	
			document.all("txtDisplayWarning").value= window.event.srcElement.parentElement.children.item(1).innerHTML ;	
			document.all("WarningCodeDialog").style.visibility = "hidden";
	
		}
		
		function WarningCodeDialog_onmouseleave()
		{	
			document.all("WarningCodeDialog").style.visibility = "hidden";	 
		}
		
		function ClearWarning_Desc()
		{
			document.all("txtDisplayWarning").value="";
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
		function AddSelectiveDPMStatus()
		{
	
			
			alert(document.all("chkDPMStatus").value);
		
		/*
			document.all("hdnSelectiveDPMStatus").value = "";
			var i = 0;
			var strSelectiveDPMStatus="";
			
			chkDPMStatus
			
			for(i=0;i<document.all("lstMultipleDPMStatus").length)
			{
				if()
			
			
			}
		*/	
			 
		}
		</script>
	</HEAD>
	<body leftMargin="30" topMargin="2" onload="addhandlers(document.all);SetBusinessDate();BodyOn_Load();chkDispOnlyWarn_onClick()">
		<form id="FRM_RPT_INS_InstructionDetails" method="post" runat="server">
			<table>
				<TR>
					<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px"> Instruction Detailed Report</asp:label></TD>
				</TR>
				<TR>
					<TD><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 752px; BORDER-BOTTOM: 1px solid; HEIGHT: 216px"
				cellSpacing="0" cellPadding="1" width="752" border="0">
				<TR>
					<TD style="WIDTH: 147px">Instr Code&nbsp;</TD>
					<TD style="WIDTH: 197px"><SELECT id="lstInstructionCode" style="WIDTH: 200px" onchange="lstInstructionCode_onchange()"
							name="lstInstructionCode" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
					<TD>Business Date From</TD>
					<TD style="WIDTH: 109px"><INPUT class="inputtext" id="txtFromBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" size="7" value="dd/mm/yyyy" runat="server"><font color="red">*</font>
					</TD>
					<TD style="WIDTH: 17px">To</TD>
					<TD><INPUT class="inputtext" id="txtToBusinessDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"><font color="red">*</font></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px; HEIGHT: 13px">
						<P>Status&nbsp;&nbsp;</P>
					</TD>
					<TD style="WIDTH: 197px; HEIGHT: 13px"><asp:dropdownlist id=lstStatus runat="server" Width="183px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE" Height="20px">
						</asp:dropdownlist></TD>
					<TD style="HEIGHT: 13px">Execution Date From</TD>
					<TD style="WIDTH: 109px; HEIGHT: 13px"><INPUT class="inputtext" id="txtFromExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
					<TD style="WIDTH: 17px; HEIGHT: 13px">To</TD>
					<TD style="HEIGHT: 13px"><INPUT class="inputtext" id="txtToExeDate" onkeydown="date_onkeydown()" style="WIDTH: 78px; HEIGHT: 20px"
							type="text" maxLength="10" value="dd/mm/yyyy" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px; HEIGHT: 13px"><INPUT id="optSingleDPMStatus" onclick="EnableDisableDPMStaus(this);" type="radio" value="optDPMStatus"
							name="optDPMStatus" runat="server">&nbsp;DPM Status</TD>
					<TD style="WIDTH: 197px; HEIGHT: 13px"><SELECT id="lstDPMStatus" style="WIDTH: 200px" onchange="setStatusCombo();" name="lstDPMStatus"
							runat="server">
							<OPTION value="0" selected>--Select DPM Status--</OPTION>
						</SELECT></TD>
					<TD style="WIDTH: 86px">Location</TD>
					<TD colSpan="3"><asp:textbox id="txtLocation" tabIndex="1" runat="server" CssClass="inputtext" Width="80px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchLocation" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchLocation"
							onclick="cmdSearchLocations_onclick();" type="button" value="..." name="Button1" runat="server"></TD>
					<!--	
					<TD style="HEIGHT: 13px"></TD>
					<TD style="WIDTH: 89px; HEIGHT: 13px"></TD>
					<TD style="WIDTH: 17px; HEIGHT: 13px"></TD>
					<TD style="HEIGHT: 13px"></TD>
					--></TR>
				<TR>
					<TD style="WIDTH: 147px" vAlign="top" rowSpan="6"><INPUT id="optMultipleDPMStatus" onclick="EnableDisableDPMStaus(this);" type="radio" value="Radio1"
							name="optDPMStatus" runat="server">&nbsp;Selective DPM Status</TD>
					<TD rowSpan="6"><span id="spnMultipleDPMStatus" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; MARGIN: 1px; OVERFLOW: auto; BORDER-LEFT: black 1px solid; WIDTH: 200px; BORDER-BOTTOM: black 1px solid; HEIGHT: 151px; BACKGROUND-COLOR: white"
							runat="server"></span> 
						<!-- 
							<SELECT id="lstMultipleDPMStatus" style="WIDTH: 200px; HEIGHT: 151px" onchange="AddSelectiveDPMStatus();"
								multiple name="lstMultipleDPMStatus" runat="server">
							</SELECT>
						--></TD>
					<TD style="WIDTH: 86px">Branch</TD>
					<TD style="WIDTH: 197px; HEIGHT: 15px" colSpan="3"><INPUT class="inputtext" id="txtBranch" onblur="addZerosToLeft(this)" style="HEIGHT: 20px"
							type="text" maxLength="6" size="11" name="Text2" runat="server"> <INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							type="button" value="..." name="Button1" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 26px" align="left">Client ID&nbsp;&nbsp;&nbsp;</TD>
					<td style="WIDTH: 109px"><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="8" onchange="CopyTo(this.value,'txtToClient');" size="8" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="cmdFromSearchClient">&nbsp;</td>
					<TD>To
					</TD>
					<td><INPUT class="inputtext" id="txtToClient" style="WIDTH: 80px; HEIGHT: 20px" type="text"
							maxLength="8" size="8" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="cmdToSearchClient"></td>
				</TR>
				<tr>
					<TD style="WIDTH: 107px">Entry By</TD>
					<TD style="HEIGHT: 15px" colSpan="3"><INPUT class="InputText" id="txtUserId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
							size="8" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px" onclick="cmdSearchUsers_onclick();"
							name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;&nbsp;</TD>
				</tr>
				<TR>
					<TD style="HEIGHT: 5px" colSpan="10"><INPUT id="chkOnlyHighValue" type="checkbox" name="chkOnlyHighValue" runat="server">
						Only&nbsp;High Value&nbsp;Instructions&nbsp;<INPUT id="chkPOA" type="checkbox" runat="server">
						&nbsp;Only POA<INPUT id="hdnWarning" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnWarning"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 5px" colSpan="10"><INPUT id="chkElectronic" type="checkbox" runat="server">
						Only Electronic Instructions&nbsp;&nbsp; <input id="chkDisplayOnlyWarnings" onclick="chkDispOnlyWarn_onClick();" type="checkbox"
							name="chkDisplayOnlyWarnings" runat="server">&nbsp;Display Only Warning 
						Records
					</TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 11px" colSpan="6"><input id="chkDisplayWarnings" onclick="chkDispWarn_onClick();" type="checkbox" name="chkDisplayWarnings"
							runat="server">Display 
						Warning&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkDPMOnly" type="checkbox" name="chkDPMOnly" runat="server" style="DISPLAY: none; VISIBILITY: hidden">
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px">Instruction&nbsp;Type</TD>
					<TD colSpan="5">
						<asp:CheckBoxList id="chblstInstType" runat="server" Width="128px" Height="16px" RepeatDirection="Horizontal">
							<asp:ListItem Value="D">Digi</asp:ListItem>
							<asp:ListItem Value="N">Non Digi</asp:ListItem>
						</asp:CheckBoxList></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 147px">Warning</TD>
					<td colSpan="5"><input class="InputText" id="txtWarnings" style="WIDTH: 79px; HEIGHT: 20px" type="text"
							onchange="ClearWarning_Desc();" name="txtWarnings" runat="server">&nbsp;<input class="InputButton" id="cmdWarnings" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowWarnings();"
							type="button" value="..." name="cmdWarnings"> <input class="InputText" id="txtDisplayWarning" style="WIDTH: 444px; HEIGHT: 20px" disabled
							type="text" size="68" name="txtDisplayWarning" runat="server">
					</td>
				</TR>
				<TR>
					<TD colspan="6">Sort Level 1
						<SELECT id="lstSortLevel1" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel1" runat="server">
							<OPTION value="Select1" selected>[Select]</OPTION>
							<OPTION value="BRANCH_CODE">Branch Code</OPTION>
							<OPTION value="BUSINESS_DATE">Business Date</OPTION>
							<OPTION value="EXECUTION_DATE">Execution Date</OPTION>
							<OPTION value="ISIN">ISIN</OPTION>
							<OPTION value="LOCATION_ID">Location Id</OPTION>
							<OPTION value="QUANTITY">Quantity Ascending</OPTION>
							<OPTION value="QUANTITY DESC">Quantity Descending</OPTION>
							<OPTION value="VALUATION">Valuation Ascending</OPTION>
							<OPTION value="VALUATION DESC">Valuation Descending</OPTION>
						</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Sort Level 2
						<SELECT id="lstSortLevel2" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel2" runat="server">
							<OPTION value="Select2" selected>[Select]</OPTION>
							<OPTION value="BRANCH_CODE">Branch Code</OPTION>
							<OPTION value="BUSINESS_DATE">Business Date</OPTION>
							<OPTION value="EXECUTION_DATE">Execution Date</OPTION>
							<OPTION value="ISIN">ISIN</OPTION>
							<OPTION value="LOCATION_ID">Location Id</OPTION>
							<OPTION value="QUANTITY">Quantity Ascending</OPTION>
							<OPTION value="QUANTITY DESC">Quantity Descending</OPTION>
							<OPTION value="VALUATION">Valuation Ascending</OPTION>
							<OPTION value="VALUATION DESC">Valuation Descending</OPTION>
						</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Sort Level 3
						<SELECT id="lstSortLevel3" style="WIDTH: 120px; HEIGHT: 20px" name="lstSortLevel3" runat="server">
							<OPTION value="Select3" selected>[Select]</OPTION>
							<OPTION value="BRANCH_CODE">Branch Code</OPTION>
							<OPTION value="BUSINESS_DATE">Business Date</OPTION>
							<OPTION value="EXECUTION_DATE">Execution Date</OPTION>
							<OPTION value="ISIN">ISIN</OPTION>
							<OPTION value="LOCATION_ID">Location Id</OPTION>
							<OPTION value="QUANTITY">Quantity Ascending</OPTION>
							<OPTION value="QUANTITY DESC">Quantity Descending</OPTION>
							<OPTION value="VALUATION">Valuation Ascending</OPTION>
							<OPTION value="VALUATION DESC">Valuation Descending</OPTION>
						</SELECT>
					</TD>
				</TR>
				<TR>
					<td align="right" colSpan="6"><INPUT id="hdnSelectiveDPMStatus" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnSelectiveDPMStatus" runat="server">&nbsp;<INPUT id="hdnSessionUserId" style="WIDTH: 21px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchUser" style="DISPLAY: none" onclick="cmdSearchUsers_onclick();"
							type="button" size="50" value="..." name="cmdSearchUser"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server">&nbsp; <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 29px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="130" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
							size="1" name="txthdnInstCode" runat="server"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
							size="1" name="txthdnDpmStatus" runat="server"><INPUT id="HdnMode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="N" name="hdnPrintedStny" runat="server">
						<asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report"></asp:button>&nbsp; <INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClearOnclick()" type="button" value="Clear" name="cmdClear"></td>
				</TR>
			</TABLE>
			&nbsp;<iframe style="DISPLAY: none" name="framex"></iframe>
		</form>
		<DIV id="WarningCodeDialog" onmouseleave="WarningCodeDialog_onmouseleave();" style="Z-INDEX: 100; LEFT: 200px; VISIBILITY: hidden; OVERFLOW: auto; POSITION: absolute; TOP: 10px; BACKGROUND-COLOR: gainsboro">
			<table id="tblWarningCode">
				<tr>
					<th>
						<font color="#00000">Select Code </font>
					</th>
				</tr>
			</table>
		</DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="INST_Search.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_Search" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_Activity</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var selectedCC ;
		var selectedMarket ;
		
		function getSignatureClientId()
		{
			return document.all("hdnClientId").value;
		}		
		function getInstId()
		{
			return document.all("hdnInstId").value;
		}
		function getInstCode()
		{			
			return document.all("lstInstructionCode").value;
		}
		function cmdViewWarning_click()
		{
			//return false;
			if(document.all("hdnHasWarnings").value == "Y")
			{
				var InstId =  document.all("hdnInstId").value;
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
				var retVal = window.showModalDialog(sURL);
				if(retVal == null)
					return false;
			}
		}
		
		function cmdStatistics_onclick()
		{
			window.open("../NSDL/frmInstructionStatistics.aspx","InstructionStatistics","resizable=yes,scrollbars=yes,titlebar=yes,height=450,width=700,left=0");
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("./FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranchCode").value =retVal.BranchCode;
			}
		}		
		function cmdViewSlip_onClick()
		{
		
		}
		function getScannedSlipInputs()
		{
			var tdisp = document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value  + '~' + document.all("hdnSlipNo").value;
			return document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value  + '~' + document.all("hdnSlipNo").value  + '~' + document.all("hdnExecDate").value + '~' + "NSDL";
			
		}
		function getScannedSlip(InstCode,SlipSeries,SlipNo)
		{
		
			document.all("frmScanSign").style.display="inline";
			document.all("frmScanSign").src="../NSDL/ViewScannedSlip.aspx?reqId=VIEW_SLIP&INST_CODE="+InstCode +"&SLIP_SERIES="+SlipSeries +"&SLIP_NO=" + SlipNo;
		}
		function DisplayOperationResult(sTableContent)
		{
			sContent = "Operation completed successfully, Following are the details<BR>";
			sTableContent = "<Table border=1>" + sTableContent + "</Table>";
			sContent = sContent + sTableContent;
			
			 var oMsgData = new Object();
			 oMsgData.MsgHeader="";
			 oMsgData.MsgDetails=sContent;
			 var retVal = window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:450px;dialogHeight:200px"); 
		}

		function DisplayOperationResult1()
		{
			alert('qqq');
			//var win=window.open("bsb");
			//document.getElementById("trReleaseAllInstXML").style.display="none";
			alert(document.getElementById("hdnLastPage").style.display);
			//  document.getElementById("divResult").style.display="none";
			//alert(document.getElementById("divResultForReleaseAllInst").innerText);
			//alert(document.all("divResultForReleaseAllInst").innerHTML);
		    //win.document.write("<FONT size="+'"'+"1"+'"' +">"+ document.all("trReleaseAllInstXML").innerHTML + "</FONT>");
			alert(2);
		}
		
		function hideShowErrors()
		{
		 document.getElementById("divResultForReleaseAllInst").style.display="none";
		}
		
	var bItemModifiable ;

	function lstInstructionCode_onchange()
	{
		if(document.getElementById("lstStatus")!=null)
		{
			document.getElementById("lstStatus").disabled=false;
			document.all("lstDPMStatus").disabled=false;
		}
		var lstElement = document.getElementById("lstInstructionCode")
			var selectedItem = lstElement.value;	
		if(document.getElementById("lstDPMStatus")!=null)
		{
		// get dpm status for instruction slected
			
			if(selectedItem == 'H')
				selectedItem = 'E'
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
			
			var DPId= window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			//alert("DPId: "+DPId);
			
			if((selectedItem == 'A')||(selectedItem == 'B')||(selectedItem == 'W'))
			{
				
				if(document.all("hdnSetDefaultDates").value == "TRUE")
				{
					var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
					document.all("txtEntryOnFrm").value = businessdate ;
					document.all("txtEntryOnTo").value =businessdate ;

					document.all("txtExecDtFrom").value = "dd/mm/yyyy" ;
					document.all("txtExecDtTo").value ="dd/mm/yyyy" ;
				}
			}
			else
			{
					if(document.all("hdnSetDefaultDates").value == "TRUE")
					{
						var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
						if (DPId == "IN300214") // kotak-- IN300159
						{
							document.all("txtEntryOnFrm").value = "dd/mm/yyyy" ;
							document.all("txtEntryOnTo").value = "dd/mm/yyyy" ;
							if(document.all("txtExecDtFrom").value == "dd/mm/yyyy")
							{
								document.all("txtExecDtFrom").value = businessdate ;
								document.all("txtExecDtTo").value = businessdate ;
							}
						}	
						else
						{
							document.all("txtEntryOnFrm").value = businessdate;
							document.all("txtEntryOnTo").value = businessdate ;
							document.all("txtExecDtFrom").value = "dd/mm/yyyy"  ;
							document.all("txtExecDtTo").value = "dd/mm/yyyy" ;
							
						}
						
					}
			}
		
			//alert(document.all("txtEntryOnFrm").value);
			// remove all items 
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
			}// if not DPM status				
			
			if((selectedItem == 'A')||(selectedItem == 'B')||(selectedItem == 'W'))
			{
				
				if(document.all("hdnSetDefaultDates").value == "TRUE")
				{
					var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
					document.all("txtEntryOnFrm").value = businessdate ;
					document.all("txtEntryOnTo").value =businessdate ;

					document.all("txtExecDtFrom").value = "dd/mm/yyyy" ;
					document.all("txtExecDtTo").value ="dd/mm/yyyy" ;
				}
			}

	}


	function cmdReject_onClientClick()	
	{	
	var numOfElements ;  
	var count ;	
	var bRetValue ;
	
	// get colloection of checked instructions 
	chkCollection = document.getElementsByName("chkRejectInst") ;	
	count  = chkCollection.length;				
		for (i=0 ; i < count ; i ++)	
			{
			if (chkCollection.item(i).checked) 
			bRetValue  = true ;	
			}	
			
	// If at least one of the instruction is selected 
	//for the rejection 
	//then 		
	// check for hidden rejection code to check if its set 
	// if not set display required message !
	if (!bRetValue)
		{
			
				
				alert ("Please select record(s) to Reject");		 
				return false ;
			
		}
	else 
		{			
			if(document.all("hdnRejectionCode").value == "0")
			{
				
				alert ("Please select rejection reason ");		 
				return false ;
			}				
			return true ;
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
			document.all("txthdnInstCode").value=document.all("lstInstructionCode").value;
			document.all("txthdnDpmStatus").value=document.all("lstDPMStatus").value;
			}
			
		}
	function SelectAllReleaseCheckBoxes(Status)
	{	
		
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkStatus")
			{
				ele.checked=Status;
			}
		}
	}

	function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			}
        }
	function SelectAllPendingReleaseCheckBoxes(Status)
	{	
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkPendingRelease")
			{
				ele.checked=Status;
			}
		}
	}
	
	function SelectAllCancelCheckBoxes(Status)
	{	
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkCancelInst")
			{
				//chkCancelInst_Onclick(ele.title,Status);
				ele.checked=Status;
			}
		}
	}
	function SelectAllRejectCheckBoxes(Status)
	{	
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkRejectInst")
			{
				ele.checked=Status;
			}
		}
	}


function GetReasons(inst_code,REJ_REASON_CODE,inst_id)
{
				     
	URL="../nsdl/INST_RejectionReasons.aspx?MODE=Show&InstCode=" + inst_code +"&REASON_CODE=" + REJ_REASON_CODE +"&REJECTION_REASON_SUBTYPE="+document.all("chk_Rejections"+inst_id).value;
	window.showModalDialog(URL);
}

function cmdSetRejectionReason_onclick()
{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = document.all("hdnInstructionCode").value;		
		var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null)
		{	
			if(document.all("hdnRejectionCode").length!=0)
				document.all("hdnRejectionCode").value ="0";
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;									
			return ;
		}
} 
function cmdRelease_OnClick()
{
	var numOfElements ;  
	var count ;
	
	chkCollection = document.getElementsByName("chkStatus")   ;
	
	count  = chkCollection.length;		
	for (i=0 ; i < count ; i ++)	
	{
	if (chkCollection.item(i).checked)  
	{	
	
		if(document.all("hdnHasWarnings").value == "Y")
		{
			var InstId =  document.all("hdnInstId").value;
			var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
			var retVal = window.showModalDialog(sURL);
			if(retVal == null)
					return false;
		}
		return true ;
	}
	
	}
	if(document.all("chkReleaseAll").checked == false)
	{
		alert ("Please select record(s) to release ");		 
		return false ;
	}
	
}
function cmdCancel_OnClick()
{
   var numOfElements ;  
	var count ;
	
	chkCollection = document.getElementsByName("chkCancelInst")   ;
	count  = chkCollection.length;		
	if(count < 0)
	{
		/*if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");		 
			return false ;
		}*/				
	}

	for (i=0 ; i < count ; i ++)	
	{
	if (chkCollection.item(i).checked)  	
	return true ;	
	}
	alert ("Please select record(s) to Cancel");		 
	return false ;	
}

function cmdCancelReenter_OnClick()
{
    if (typeof iCanCount === "undefined")
    {
        alert("Please select record(s) to Cancel and Reenter");
        return false;
    }

    if (iCanCount != null && iCanCount > 0)
	{
		alert ("Cancel & Reenter option is allowed only for records of type \n[Pending for Double Authorization], \nCurrent selection contains some other type records too. \nPlease de-select them and try again.");		 
		return false ;	
	}

	var numOfElements ;  
	var count ;
	
	chkCollection = document.getElementsByName("chkCancelInst")   ;
	count  = chkCollection.length;		
	for (i=0 ; i < count ; i ++)	
	{
	if (chkCollection.item(i).checked)  	
	return true ;	
	}
	alert ("Please select record(s) to Cancel and Reenter");		 
	return false ;	
}
function  cmdReleasePending_OnClick()
{
var numOfElements ;  
	var count ;
	chkCollection = document.getElementsByName("chkPendingRelease")   ;
	count  = chkCollection.length;		
	for (i=0 ; i < count ; i ++)	
	{
		if (chkCollection.item(i).checked)  	
		{	
			if(document.all("hdnHasWarnings").value == "Y")
			{
				var InstId =  document.all("hdnInstId").value;
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
				var retVal = window.showModalDialog(sURL);
				if(retVal == null)
					return false;
			}
			return true ;
		}
	
	}
	alert ("Please select record(s) to release ");		 
	return false ;
}

function cmdShowFltrPanel_onclick()
{
var oPanel = document.all("pnlFilter");
	if (oPanel.style.display == "none")
	{
	oPanel.style.display = "inline";
	document.all("hdnPanelDisplay").value = "inline";
	document.all("divResult").style.height=200;
	document.all("cmdShowFltrPanel").value="-";
	}
	else 
	{
	oPanel.style.display = "none"  ;
	document.all("hdnPanelDisplay").value = "none";	
	document.all("divResult").style.height=280;
	document.all("cmdShowFltrPanel").value="+";
	}
}
	function cmdToggleFilter_Onclick(flag)
	{
		document.all("hdnFilterFlag").value =flag;
		if(flag == "-")
		{
			document.all("pnlFilter").style.display="none"
			document.all("cmdToggleFilter").value = "+";
			document.all("divResult").style.height="280"
		}
		else
		{
			document.all("pnlFilter").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
			document.all("divResult").style.height="200"
		}
	}
function cmdSearchUsers_onclick()
{
	var sUserId;
	
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	
	document.all("txtEntryBy").value=retVal.UserId;
}
function cmdSearchInst_onClick()
{
var sRetValue = true 
var fromDate = document.all("txtEntryOnFrm").value ;
var toDate  = document.all("txtEntryOnTo").value ;
var FromExecDate = document.all("txtExecDtFrom").value ;
var ToExecDate  = document.all("txtExecDtTo").value ;
var bBizDateFilters=true; 
var bExecDateFilters=true; 

var FromInstNo = document.all("txtINstructionIdFrm").value ;
var ToInstNo = document.all("txtINstructionIdTo").value ;
var bInstNo = true;
var FromInstId = document.all("txtInstructionNoFrm").value ;
var ToInstId   = document.all("txtInstructionNoTo").value ;
var bInstId = true;
var SlipSeries = document.all("txtSlipSeris").value ;
var FromSlipNo = document.all("txtSlipNoFrm").value ;
var ToSlipNo= document.all("txtSlipNoTo").value ;
var bSlip = true;
var FromClientId = document.all("txtFromClientId").value ;
var ToClientId = document.all("txtToClientId").value ;
var bClientId = true;

if(document.all("lstInstructionCode").value=="")
{
	alert("Can't Perform Operation,User Don't Have Access To Instructions");
	return false;
}

var errMessage ;	
	if (FromInstNo.toString()!= "" )
	{		
		bInstNo=true;
	}
	else
	{
		bInstNo=false;
	}
	if (ToInstNo.toString()!= "" )
	{		
		bInstNo=true;
	}
	else
	{
		bInstNo=false;
	}

	if (FromInstId.toString()!= "" )
	{		
		bInstId=true;
	}
	else
	{
		bInstId=false;
	}
	if (ToInstId.toString()!= "" )
	{		
		bInstId=true;
	}
	else
	{
		bInstId=false;
	}

	if (FromClientId.toString()!= "" )
	{		
		bClientId=true;
	}
	else
	{
		bClientId=false;
	}
	if (ToClientId.toString()!= "" )
	{		
		bClientId=true;
	}
	else
	{
		bClientId=false;
	}

	if (SlipSeries.toString()!= "" )
	{		
		bSlip=true;
	}
	else
	{
		bSlip=false;
	}
	if (FromSlipNo.toString()!= "" )
	{		
		bSlip=true;
	}
	else
	{
		bSlip=false;
	}
	if (ToSlipNo.toString()!= "" )
	{		
		bSlip=true;
	}
	else
	{
		bSlip=false;
	}
	if (fromDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(fromDate)!=1 )		
		{
		alert("Incorrect Entry from date ");
		return (false);
		}
	}
	else
	{
		bBizDateFilters=false;
	}
	
	if (toDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(toDate)!=1)		
		{
		alert("Incorrect Entry to date");
		return (false);	
		}
   }
   else
   {
    bBizDateFilters=false;
   }
   
   
   	if (FromExecDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(FromExecDate)!=1 )		
		{
		alert("Incorrect Entry from execution date ");
		return (false);
		}
	}
	else
	{
		bExecDateFilters=false;
	}
	
	if (ToExecDate.toString()!= "dd/mm/yyyy" )
	{		
		if (isDate(ToExecDate)!=1)		
		{
		alert("Incorrect Entry to execution date");
		return (false);	
		}
   }
   else
   {
    bExecDateFilters=false;
   }
   
   if(bBizDateFilters==false && bExecDateFilters==false && bInstNo==false && bInstId==false && bSlip==false && bClientId==false)
   {
	alert("Please Select Atleast One Search Filter : Inst Id, Inst No, Slip, ClientId, Entry on , Exec Date.");
	return (false);
   }
   var InstCode = document.all("lstInstructionCode").value;
   if(bBizDateFilters==false && bExecDateFilters!=false  && (InstCode == 'A' || InstCode == 'B' || InstCode == 'W'))
   {
	alert("Please enter Entry On Date instead of Execution Date Range");
	return (false);
   }
   if(bBizDateFilters!=false && bExecDateFilters!=false  && (InstCode == 'A' || InstCode == 'B' || InstCode == 'W'))
   {
	alert("Please enter Only Entry On Date instead of Execution Date Range");
	return (false);
   }
	
	if(bBizDateFilters)
	{		
		if(!compareDates(fromDate,toDate))
		{
		alert("To date must be greater than from date");
		return(false);
		}
	
		var DateDiff;
		DateDiff=getDateDiff(fromDate,toDate);  
		if(DateDiff > 7)
		{
		alert("Date difference can not be greater than 7 days");
		return(false);
		}
	}
	
	if(bExecDateFilters)
	{		
		if(!compareDates(FromExecDate,ToExecDate))
		{
		alert("To Execution Date must be greater than From Execution Date");
		return(false);
		}
	
		var DateDiff;
		DateDiff=getDateDiff(FromExecDate,ToExecDate);  
		if(DateDiff > 7)
		{
		alert("Execuction Date difference can not be greater than 7 days");
		return(false);
		}
	}
	
	if(document.all("txtINstructionIdFrm").value =="" && document.all("txtINstructionIdTo").value !="")
	{
		alert("Missing From Instruction Id.");
		return(false);
	}
	
	if(document.all("txtINstructionIdFrm").value !="" && document.all("txtINstructionIdTo").value =="")
	{
		alert("Missing To Instruction Id.");
		return(false);
	}
	
	if(document.all("txtINstructionIdFrm").value !="" && document.all("txtINstructionIdTo").value !="")
	{
		if(document.all("txtINstructionIdFrm").value > document.all("txtINstructionIdTo").value !="")
		{
			alert("From Instruction Id can not be greater than To Instruction Id.");
			return(false);
		}
	}
	
	if(document.all("txtInstructionNoFrm").value =="" && document.all("txtInstructionNoTo").value !="")
	{
		alert("Missing From Instruction No.");
		return(false);
	}
	
	if(document.all("txtInstructionNoFrm").value !="" && document.all("txtInstructionNoTo").value =="")
	{
		alert("Missing To Instruction No.");
		return(false);
	}
	
	if(document.all("txtInstructionNoFrm").value !="" && document.all("txtInstructionNoTo").value !="")
	{
		if(document.all("txtInstructionNoFrm").value > document.all("txtInstructionNoTo").value !="")
		{
			alert("From Instruction No. can not be greater than To Instruction No.");
			return(false);
		}
	}
	if(document.all("txtEntryOnFrm").value =="dd/mm/yyyy" && document.all("txtEntryOnTo").value !="dd/mm/yyyy")
	{
		alert("Enter valid Entry On date.");
		return(false);
	}
	if(document.all("txtEntryOnFrm").value !="dd/mm/yyyy" && document.all("txtEntryOnTo").value =="dd/mm/yyyy")
	{
		alert("Enter valid Entry On date.");
		return(false);
	}
	
	if(document.all("txtExecDtFrom").value =="dd/mm/yyyy" && document.all("txtExecDtTo").value !="dd/mm/yyyy")
	{
		alert("Enter valid Execution date.");
		return(false);
	}
	if(document.all("txtExecDtFrom").value !="dd/mm/yyyy" && document.all("txtExecDtTo").value =="dd/mm/yyyy")
	{
		alert("Enter valid Execution date.");
		return(false);
	}
	
	return(true);
}
function cmdClear_onclick()
{
	var txtEntryOnFrm = document.all("txtEntryOnFrm"); 
	var txtEntryOnTo = document.all("txtEntryOnTo"); 
	var txtSlipSeris = document.all("txtSlipSeris"); 
	var txtSlipNoFrm = document.all("txtSlipNoFrm"); 
	var txtSlipNoTo = document.all("txtSlipNoTo"); 
	var txtFromClientId = document.all("txtFromClientId"); 
	var txtToClientId = document.all("txtToClientId"); 	
	var txtEntryBy = document.all("txtEntryBy"); 
	var txtINstructionIdFrm = document.all("txtINstructionIdFrm"); 
	var txtINstructionIdTo = document.all("txtINstructionIdTo"); 
	var txtInstructionNoFrm = document.all("txtInstructionNoFrm"); 
	var txtInstructionNoTo = document.all("txtInstructionNoTo"); 
	
	document.all("txtExecDtFrom").value="dd/mm/yyyy"; 
	document.all("txtExecDtTo").value="dd/mm/yyyy"; 
	
	txtEntryOnFrm.value = "dd/mm/yyyy";
	txtEntryOnTo.value = "dd/mm/yyyy";
	txtSlipSeris.value = "";
	txtSlipNoFrm.value = "";
	txtSlipNoTo.value = "";
	txtFromClientId.value = "";
	txtToClientId.value = "";
	txtEntryBy.value = "";
	txtINstructionIdFrm.value = "";
	txtINstructionIdTo.value = "";
	txtInstructionNoFrm.value = "";
	txtInstructionNoTo.value = "";
	document.all("lstCcInfo").value = "0";
	document.all("lstMarketType").value = "0";
	document.all("hdnMktType").value = "0";
	document.all("hdnCcid").value = "0";
	document.all("txtSettlementNo").value = "";
	document.all("txtLocation").value = "";
	document.all("txtBranchCode").value = "";
	document.all("lstInstructionCode").value = "E";	 
}

function lstCcInfo_onchange(lstCcInfo,lstMarketType)
{
	selectedCC = document.all("lstCcInfo").value;
	document.all("hdnCcid").value= selectedCC; 
	CcInfo_onchange(lstCcInfo,lstMarketType);
	lstMarketType_onchange();
}
function lstMarketType_onchange()
{
	selectedMarket = document.all("lstMarketType").value;
	document.all("hdnMktType").value= selectedMarket; 
}
function loadCcMarketDetails()
	{
		CacheCmBpCcDetails();
		populateCcInfo('lstCcInfo','lstMarketType');
		
		if (selectedCC  != null)	
		{								
			document.all("lstCcInfo").value=selectedCC;
			CcInfo_onchange('lstCcInfo','lstMarketType');
		}	
		
		if (selectedMarket != null)													
					document.all("lstMarketType").value= selectedMarket ;
	}
function onbodyload()
{
	selectedCC = document.all("hdnCcid").value;
	selectedMarket = document.all("hdnMktType").value;
	document.all("lstCcInfo").value = selectedCC;
	document.all("cmdViewSlip").style.display="none";  
	
	document.all("trReleaseAllInstXML").style.display="none";
	try
	{
	loadCcMarketDetails();
	document.all("lstMarketType").value = selectedMarket;
	}
	catch(e)
	{}
	try
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
	}
	catch(e)
	{}
	
	try
	{
		if(document.all("hdnSetDefaultDates").value == "TRUE")
		{
			document.all("txtEntryOnFrm").value = businessdate ;
			document.all("txtEntryOnTo").value =businessdate ;

			document.all("txtExecDtFrom").value = businessdate ;
			document.all("txtExecDtTo").value =businessdate ;
		}
	}
	catch(e)
	{}
	
    try
	{
		InitializeMenuArea();
	}
	catch(e)
	{}
	
	try
	{
		addhandlers(document.all);
	}
	catch(e)
	{}

	if(document.all("txthdnDpmStatus").value!="0" && document.all("txthdnDpmStatus").value!="" )
		document.all("lstDPMStatus").value=document.all("txthdnDpmStatus").value;
	
	try
	{
	setStatusCombo();
	cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
	lstInstructionCode_onchange();
	
	} catch(e)	{}
	try	{
		CacheInstrSearchResult();
	} catch(e)	{}
	
	var op_id="";
	op_id =document.all("hdnSlipOpMode").value;
	
	if(op_id == "Slip")
	{
		
	
		document.all("frmScanSign").style.display="inline";
		document.all("pnlFilter").style.display="none"
		document.all("cmdToggleFilter").value = "+";
		document.all("divResult").style.height="280";
	}
	else
	{
		document.all("frmScanSign").style.display="none";
		cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
	}
	if(document.all("hdnSlipOpMode").value == "Slip")
	{
		// getScannedSlip(InstCode,SLIP_SERIES,SLIP_No);
	}
	if(op_id == "SlipReconciliation")
	{
		document.all("Table1").style.display="none";
		document.all("pnlFilter").style.display="none";
		document.all("cmdToggleFilter").style.display="none";
		document.all("cmdModify").style.display="none";
		document.all("cmdView").style.display="none";
		document.all("cmdReleasePending").style.display="none";
	}
}

function HideErrors()
{
 	var oMsgData = new Object();
	oMsgData.MsgHeader="";
	oMsgData.MsgDetails=document.all("trReleaseAllInstXML").innerHTML;
	window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:500px;dialogHeight:200px"); 


/*	if(document.all("divErrors").style.display=="block")
	{
	document.all("trReleaseAllInstXML").style.display="none";
	document.all("divErrors").style.display="none";
	document.all("divErrors").style.visibility="hidden";
	document.all("s1").innerText="Show Errors";
	
	}
	else
	{
	
	document.all("trReleaseAllInstXML").style.display="inline";
	
	document.all("divErrors").style.display="block";
	document.all("divErrors").style.visibility="visible";
	document.all("s1").innerText="Hide Errors,See Errors Below";
	}
	*/
}

function CancelInst()
{
	if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select reason for cancellation.");
			return false;		 
		}		
	chkCollection = document.getElementsByName("chkCancelInst")   ;
	count  = chkCollection.length;		
	for (i=0 ; i < count ; i ++)	
	{
		if (chkCollection.item(i).checked)  	
		return true ;	
	}
	alert ("Please select record(s) to Cancel");		 
	return false ;			
}

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       
       // numbers  
        if (e.name == "txtSlipNoFrm" ||
			e.name == "txtSlipNoTo" ||
			e.name == "txtFromClientId" ||
			e.name == "txtToClientId" )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;
        }	

        else if (e.name == "txtLocation" ||
				e.name == "txtSlipSeris" ||
				 e.name == "txtEntryBy" )
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
        
        else if ( e.name == "txtInstructionNoFrm" || 
				 e.name == "txtInstructionNoTo" )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
        }
        else if (e.name == "txtINstructionIdFrm" ||
				 e.name == "txtINstructionIdTo" )
		{
		e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		}
        else if (e.name == "txtEntryOnFrm" ||
					e.name == "txtEntryOnTo")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
}

		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);onbodyload();">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="INST_Activity" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD align="center" colSpan="2"><asp:label id="lblTitle" runat="server" Width="318px" ForeColor="Blue" Font-Size="X-Small"
								Font-Bold="True"></asp:label></TD>
					</TR>
					<TR>
						<TD>&nbsp;</TD>
						<TD><INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server"><INPUT id="hdn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdn" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
								runat="server"></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlFilter" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					cellSpacing="0" cellPadding="0" border="0" runat="server">
					<!-- Table Tunning row -->
					<TR height="1">
						<TD width="9%"></TD>
						<TD width="20%"><INPUT id="hdnSlipSeries" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipSeries"
								runat="server"><INPUT id="hdnSlipNo" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipNo"
								runat="server"><INPUT id="hdnBoStatusForSlip" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnSlipNo" runat="server"><INPUT id="hdnSlipOpMode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipOpMode"
								runat="server"><INPUT id="hdnInstCodeForSlip" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnInstCodeForSlip" runat="server"><INPUT id="Text1" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnInstCodeForSlip"
								runat="server"><INPUT id="hdnExecDate" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnExecDate"
								runat="server"><INPUT id="hdnSlipMode1ForQ" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnSlipMode1ForQ" runat="server">&nbsp;<INPUT id="hdnClientId" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnClientId"
								runat="server"></TD>
						<TD width="1%"></TD>
						<TD width="13%"></TD>
						<TD style="WIDTH: 118px" width="118"></TD>
						<TD width="4%"></TD>
						<TD width="12%"></TD>
						<TD width="12%"></TD>
					</TR>
					<!--Tunning row ends  -->
					<TR>
						<TD style="WIDTH: 480px; HEIGHT: 13px" colSpan="8"><asp:label id="lblMsg" runat="server" Width="232px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD>Location</TD>
						<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 112px; HEIGHT: 20px" maxLength="15"
								size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
						<TD align="right"></TD>
						<TD>Instr Id&nbsp;From&nbsp;</TD>
						<TD style="WIDTH: 118px"><INPUT class="inputText" id="txtINstructionIdFrm" style="WIDTH: 104px; HEIGHT: 20px" maxLength="14"
								onchange="CopyTo(this.value,'txtINstructionIdTo')" size="12" name="txtINstructionIdFrm" runat="server">
						</TD>
						<TD>To&nbsp;</TD>
						<TD colSpan="2"><INPUT class="inputText" id="txtINstructionIdTo" style="WIDTH: 104px; HEIGHT: 20px" maxLength="14"
								size="12" name="txtINstructionIdTo" runat="server">
						</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 19px">Branch</TD>
						<TD style="HEIGHT: 19px"><INPUT class="inputText" id="txtBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 112px; HEIGHT: 20px"
								maxLength="6" size="13" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								type="button" value="..." name="Button1" runat="server"></TD>
						<TD style="HEIGHT: 19px" align="right"></TD>
						<TD style="HEIGHT: 19px">Instr. No&nbsp;From&nbsp;&nbsp;</TD>
						<TD style="WIDTH: 118px; HEIGHT: 19px"><INPUT class="inputText" id="txtInstructionNoFrm" style="WIDTH: 104px; HEIGHT: 20px" maxLength="14"
								onchange="CopyTo(this.value,'txtInstructionNoTo')" size="12" name="txtInstructionNoFrm" runat="server"></TD>
						<TD style="HEIGHT: 19px">To
						</TD>
						<TD style="HEIGHT: 19px" colSpan="2"><INPUT class="inputText" id="txtInstructionNoTo" style="WIDTH: 104px; HEIGHT: 20px" maxLength="14"
								size="12" name="txtInstructionNoTo" runat="server"></TD>
					</TR>
					<TR>
						<TD>Instruction Code</TD>
						<TD><SELECT id="lstInstructionCode" style="WIDTH: 200px" onclick="lstInstructionCode_onchange();"
								name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD align="right">&nbsp;</TD>
						<TD>Slip No&nbsp;Series</TD>
						<TD style="WIDTH: 118px"><INPUT class="inputText" id="txtSlipSeris" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
								size="4" name="txtSlipSeris" runat="server"></TD>
						<TD>From&nbsp;
						</TD>
						<TD colSpan="2"><INPUT class="inputText" id="txtSlipNoFrm" style="WIDTH: 72px; HEIGHT: 20px" maxLength="16"
								onchange="CopyTo(this.value,'txtSlipNoTo')" size="6" name="txtSlipNoFrm" runat="server">&nbsp;To
							<INPUT class="inputText" id="txtSlipNoTo" style="WIDTH: 74px; HEIGHT: 20px" maxLength="16"
								size="7" name="txtSlipNoTo" runat="server"></TD>
					</TR>
					<TR>
						<TD>CC Id</TD>
						<TD colSpan="3"><SELECT id="lstCcInfo" style="WIDTH: 272px" onchange="lstCcInfo_onchange(this.id,'lstMarketType')"
								name="lstCcInfo" runat="server">
								<OPTION value="0" selected>- Select CC Details -</OPTION>
							</SELECT></TD>
						<TD style="WIDTH: 118px">Market Type</TD>
						<TD colSpan="3"><SELECT id="lstMarketType" style="WIDTH: 192px" onchange=" lstMarketType_onchange()" name="lstMarketType"
								runat="server">
								<OPTION value="0" selected>--Select Market Type---</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD>Settl No</TD>
						<TD><INPUT class="InputText" id="txtSettlementNo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="7"
								size="8" name="txtSettlementNo" runat="server" WIDTH="133" Height="20"><INPUT id="hdnBoStatusForModifyView" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnBoStatusForModifyView" runat="server">&nbsp;<INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 12px; DISPLAY: none; HEIGHT: 12px"
								maxLength="2" size="1" name="txtSchemeCode" runat="server"></TD>
						<TD vAlign="top" align="right"></TD>
						<TD vAlign="top" align="left">Client Id&nbsp;From</TD>
						<TD style="WIDTH: 118px" vAlign="top" align="left"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
								onchange="CopyTo(this.value,'txtToClientId')" name="txtFromClientId" runat="server"></TD>
						<TD vAlign="top" align="left">To</TD>
						<TD vAlign="top" align="left"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 80px; HEIGHT: 20px" maxLength="8"
								name="txtToClientId" runat="server"></TD>
						<TD vAlign="top" align="right"></TD>
					</TR>
					<TR>
						<TD>Entry By</TD>
						<TD><INPUT class="inputText" id="txtEntryBy" style="WIDTH: 112px; HEIGHT: 20px" size="13" name="txtEntryBy"
								runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								type="button" size="50" value="..."></TD>
						<TD vAlign="top" align="right">&nbsp;</TD>
						<TD vAlign="top" align="left">Entry On&nbsp;From</TD>
						<TD style="WIDTH: 118px" vAlign="top" align="left"><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm" runat="server">&nbsp;
						</TD>
						<TD vAlign="top" align="left">To</TD>
						<TD vAlign="top" align="left"><INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server">&nbsp;
						</TD>
						<TD vAlign="top" align="right">&nbsp;</TD>
					</TR>
					<TR>
						<TD><asp:label id="lblTransaction" runat="server">BO status</asp:label></TD>
						<TD><asp:dropdownlist id=lstStatus runat="server" Width="200px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
							</asp:dropdownlist></TD>
						<TD vAlign="top" align="right"></TD>
						<TD vAlign="top" align="left">Exec Date From</TD>
						<TD style="WIDTH: 118px" vAlign="top" align="left"><FONT color="red"><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
									maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtExecDtFrom" runat="server"></FONT></TD>
						<TD vAlign="top" align="left">To</TD>
						<TD vAlign="top" align="left"><FONT color="red"><INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
									maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></FONT></TD>
						<TD vAlign="top" align="right"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblDpmStatus" runat="server">DPM Status</asp:label></TD>
						<TD><SELECT id="lstDPMStatus" style="WIDTH: 200px" onchange="setStatusCombo();" name="lstDPMStatus"
								runat="server">
								<OPTION value="0" selected>--Select DPM Status--</OPTION>
							</SELECT></TD>
						<TD vAlign="top" align="right"></TD>
						<TD vAlign="top" align="left">Display Format</TD>
						<TD vAlign="top" align="left" colSpan="4"><INPUT id="optFormat1" type="radio" value="Radio1" name="RadioGroup" runat="server">
							Wrapped&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="optFormat2" type="radio" value="Radio2" name="RadioGroup" runat="server">
							Single 
							Line&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp; <INPUT id="optFormat3" type="radio" value="Radio3" name="RadioGroup" runat="server">Slipwise 
							</SPAN></TD>
						<TD vAlign="top" align="right"></TD>
					</TR>
					<tr>
						<td>
							<asp:Label ID="lblInstSource" Runat="server">Instruction Source</asp:Label>
						</td>
						<td vAlign="top" align="left">
							<select id="ddlInstSource" runat="server">
								<option value="All" selected>All</option>
								<option value="NonDigi">Dematrix Web</option>
								<option value="Digisign">Digisign Electronic Import</option>
							</select>
						</td>
						<TD vAlign="top" align="right"></TD>
						<td vAlign="top" align="left">
							<asp:Label ID="lblReason" Runat="server">Reason</asp:Label>
						</td>
						<td vAlign="top" align="left">
							<select id="ddlReason" runat="server" name="ddlReason">
								<option value="All" selected>All</option>
								<option value="83">High Value Intructions</option>
								<option value="77">Dormant Client Instructions</option>
								<option value="80">Outstanding Balance warning</option>
                                <option value="307">Rejected by DigiSign</option>
                                <option value="85">5 or More ISIN transferred</option>
							</select>
						</td>
					</tr>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD vAlign="top" colSpan="2"></TD>
						<TD vAlign="top" align="right" colSpan="4"><INPUT class="inputButton" id="cmdSearchInst" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearchInst_onClick()" type="submit" value="Search" name="cmdSearchInst" runat="server">
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onclick();" type="button" value="Clear" name="cmdClear"> <INPUT class="inputButton" id="cmdStatistics" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdStatistics_onclick();"
								type="button" value="Statistics" name="cmdStatistics">
						</TD>
					</TR>
					<TR>
						<TD></TD>
						<TD></TD>
						<TD style="WIDTH: 432px" colSpan="3"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"> <INPUT id="hdnCommand" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnCommand"
								runat="server"> <INPUT id="hdnInstructionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnInstructionCode" runat="server"> <INPUT id="hdnCcid" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnCcid" runat="server"> <INPUT id="hdnMktType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnMktType" runat="server"><INPUT id="hdnInstId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="txthdnDpmStatus" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnDpmStatus"
								runat="server"> <INPUT id="hdnSelectedItem" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="txthdnInstCode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnInstCode"
								runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnNumberOfRecords" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnNumberOfRecords" runat="server"><INPUT id="hdnSetDefaultDates" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnSetDefaultDates" runat="server"><INPUT id="Hidden1" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
								runat="server"></TD>
						<TD vAlign="top" align="right" colSpan="3"></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlResultDisplay" width="100%">
					<TR>
						<TD vAlign="top" noWrap align="left"><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" accessKey="-"
								onclick="cmdToggleFilter_Onclick(this.value)" type="button" value="-" name="cmdSchemeSearch"><asp:button id="cmdModify" accessKey="M" runat="server" Width="80px" Height="20px" Enabled="False"
								Text="Modify" CssClass="inputButton"></asp:button><asp:button id="cmdView" accessKey="V" runat="server" Width="80px" Height="20px" Enabled="False"
								Text="View" CssClass="inputButton"></asp:button><asp:button id="cmdRelease" runat="server" Width="80px" Height="20px" Text="Release" CssClass="inputButton"></asp:button><asp:button id="cmdReleaseAll" runat="server" Width="80px" Height="20px" Text="Release All"
								CssClass="inputButton" Visible="False"></asp:button><asp:button id="cmdReleasePending" runat="server" Width="80px" Height="20px" Text="Second Release "
								CssClass="inputButton"></asp:button><asp:button id="cmdReject" runat="server" Width="80px" Height="20px" Text="Reject" CssClass="inputButton"></asp:button><asp:button id="cmdCancelInst" runat="server" Width="80px" Height="20px" Text="Cancel" CssClass="inputButton"></asp:button><asp:button id="cmdCancelReenter" runat="server" Width="105px" Height="20px" Text="Cancel &amp; Reenter"
								CssClass="inputButton"></asp:button><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
								onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputbutton" id="cmdViewSlip" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdViewSlip_onClick();"
								type="button" value="View Slip" name="cmdViewSlip" runat="server"><INPUT class="inputButton" id="CmdViewWarnings" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
								onclick="cmdViewWarning_click();" type="button" value="Warning" name="CmdViewWarnings" runat="server"></TD>
						<TD align="left"><asp:label id="lblReleaseAll" style="DISPLAY: none" runat="server">ReleaseAll</asp:label><INPUT id="chkReleaseAll" style="DISPLAY: none" tabIndex="25" type="checkbox" name="chkReleaseAll"
								runat="server" Width="68"></TD>
						<TD vAlign="top" align="right" width="50%"></TD>
					</TR>
					<TR>
						<TD vAlign="top" noWrap align="left">
							<table>
								<TR>
									<TD><INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD><asp:label id="lblPageDetails" runat="server" Width="130px"></asp:label></TD>
									<TD><INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
									</TD>
									<TD><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
									<TD></TD>
								</TR>
							</table>
						</TD>
						<TD></TD>
						<TD vAlign="top" align="right" width="50%"></TD>
					</TR>
					<TR id="trInstSearchXML">
						<TD colSpan="3">
							<!--style="OVERFLOW: auto; WIDTH: 720px; HEIGHT: 210px"-->
							<div id="divResult" style="WIDTH: 100%; HEIGHT: 510px"><asp:xml id="XmlInstructionLookup" runat="server"></asp:xml></div>
						</TD>
					</TR>
					<TR id="trReleaseAllInstXML">
						<TD colSpan="3">
							<div id="divResultForReleaseAllInst" style="HEIGHT: 210px"><asp:xml id="XmlReleaseAllInst" runat="server" TransformSource="css/ReleaseAllInstruction.xslt"></asp:xml></div>
						</TD>
					</TR>
				</TABLE>
				<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
					runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Show 
							Errors</u></span>
				</div>
				<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
					runat="server"></SPAN></div>
				<table>
					<tr>
						<td colSpan="3"><IFRAME id="frmScanSign" style="WIDTH: 105.4%; HEIGHT: 291px"></IFRAME>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<INPUT id="hdnHelpFileName" style="Z-INDEX: 102; POSITION: absolute; WIDTH: 105px; HEIGHT: 19px; TOP: 8px; LEFT: 8px"
			type="hidden" size="12" value="../NSDL/Help/1033/help_InstructionSearch.htm" name="hdnHelpFileName">
	</body>
</HTML>

<%@ Page language="c#" Codebehind="INST_Search.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_Search" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>INST_Search</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
		var bItemModifiable ;
		var sContent;
		function getSignatureClientId()
		{
			return document.all("hdnClientId").value;
		}	
		function CanCleInst()
		{
			var count;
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
		function cmdViewWarning_click()
        {
            document.all("hdnHasWarnings").value = "Y";
			if(document.all("hdnHasWarnings").value == "Y")
			{		
				var InstId =  document.all("hdnInstId").value;							
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()
				var retVal = window.showModalDialog(sURL);
				if(retVal == null)
					return false;
			}
		}
		function cmdStatistics_onclick()
		{
			window.open("../CDSL/frmInstructionStatistics.aspx","InstructionStatistics","resizable=yes,scrollbars=yes,titlebar=yes,height=450,width=700,left=0");
		}
	    function cmdViewSlip_onClick()
	    {
		
	    }
    function HideErrors()
    {
 	    var oMsgData = new Object();
	    oMsgData.MsgHeader="";
	    oMsgData.MsgDetails=document.all("trReleaseAllInstXML").innerHTML;
	    window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:500px;dialogHeight:200px"); 

	    /*
	    if(document.all("divErrors").style.display=="block")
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
	    document.all("s1").innerText="Hide Errors ";
	    }
	    */
    }
	function getScannedSlipInputs()
	{
		var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
		return document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value  + '~' + document.all("hdnSlipNo").value+ '~' + document.all("hdnExecDate").value + '~' + "CDSL";
	}
	function getScannedSlip(InstCode,SlipSeries,SlipNo)
	{
		document.all("frmScanSlip").src="../CDSL/ViewScannedSlip.aspx?reqId=VIEW_SLIP&INST_CODE="+InstCode +"&SLIP_SERIES="+SlipSeries +"&SLIP_NO=" + SlipNo;
	}
    function cmdCancelReenter_OnClick()
    {
	    if (typeof iCanCount === "undefined") 
	    {
		    alert ("Please select record(s) to Cancel and Reenter");
		    return false ;	
	    }

	    if(iCanCount > 0 )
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

    function cmdClear_onclick()
    {
	    try{	
	        document.all("txtExecDtFrom").value="dd/mm/yyyy"; 
	        document.all("txtExecDtTo").value="dd/mm/yyyy"; 
	
	        document.all("txtEntryOnFrm").value = "dd/mm/yyyy";
	        document.all("txtEntryOnTo").value = "dd/mm/yyyy";
	        document.all("txtLocation").value = "";
	        document.all("txtSlipSeries").value = "";
	        document.all("txtSlipNoFrm").value = "";
	        document.all("txtSlipNoTo").value = "";
	        document.all("txtFromClientId").value = "";
	        document.all("txtToClientId").value = "";
	        document.all("txtEntryBy").value = "";
	        document.all("txtINstructionIdFrm").value = "";
	        document.all("txtINstructionIdTo").value = "";
	        document.all("txtInstNumFrom").value = "";
	        document.all("txtInstNumTo").value = "";
	
	        document.all("lstInstructionCode").selectedIndex = 0;  
	        document.all("lstDPMStatus").selectedIndex = 0;
	        document.all("lstStatus").selectedIndex = 0;
	
	        document.all("lstDPMStatus").disabled = false;
	        document.all("lstStatus").disabled = false;	
	    }
	    catch(e)
	    {
	    }
    }

		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				
				var e = f[i];      
				if (e.name == "txtFromClientId"
					|| e.name == "txtInstNumFrom"
					|| e.name == "txtInstNumTo"
					|| e.name == "txtToClientId" 
					|| e.name == "txtSlipNoFrm" 
					|| e.name == "txtSlipNoTo" 
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtEntryOnFrm"
						|| e.name == "txtEntryOnTo"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
					
				} 
				else if (
						 e.name == "txtSlipSeries"
						 || e.name == "txtEntryBy"
						 || e.name == "txtINstructionIdFrm" 
						 || e.name == "txtINstructionIdTo" 
						) 
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				 
			}
			return true;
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

		function lstInstructionCode_onchange()
		{
			if(document.getElementById("lstStatus")!=null)
			{
				document.getElementById("lstStatus").disabled=false;
				
			}
			var lstElement = document.getElementById("lstInstructionCode")
			var selectedItem = lstElement.value;		
			
			var DPId= window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			
			if((selectedItem == 'A')||(selectedItem == 'B')||(selectedItem == 'W'))
			{
							
				if(document.all("hdnSetDefaultDates").value == "TRUE")
				{
					var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
					if(document.all("txtEntryOnFrm").value == "dd/mm/yyyy" && document.all("txtEntryOnTo").value == "dd/mm/yyyy")
					{
						document.all("txtEntryOnFrm").value = businessdate ;
						document.all("txtEntryOnTo").value =businessdate ;
					}
					document.all("txtExecDtFrom").value = "dd/mm/yyyy" ;
					document.all("txtExecDtTo").value ="dd/mm/yyyy" ;
				}
			}
			else
			{
				
				
					if(document.all("hdnSetDefaultDates").value == "TRUE")
					{
						var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
						
						if (DPId == "13025100")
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
						if(document.all("txtEntryOnFrm").value == "dd/mm/yyyy" && document.all("txtEntryOnTo").value == "dd/mm/yyyy")
						{
							document.all("txtEntryOnFrm").value = businessdate;
							document.all("txtEntryOnTo").value = businessdate ;
						}
							document.all("txtExecDtFrom").value = "dd/mm/yyyy"  ;
							document.all("txtExecDtTo").value = "dd/mm/yyyy" ;
							
						}
						
					}
			}
			
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			 
			if (document.getElementById("lstDPMStatus")!= null)
			{
				var OptionSize = document.getElementById("lstDPMStatus").options.length-1 ;
				
				// remove all items 
				for (var i= OptionSize; i>0; i--)		  
					document.getElementById("lstDPMStatus").remove(i);			
			}
			//alert("market : " +document.getElementById("lstMarketType").value);
			
			if(!objTypesXMLDOM.loadXML(XMLDPM.xml ))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
			var nodes = objTypesXMLDOM.getElementsByTagName("DPM_STATUS/STATUS");						
			if (document.getElementById("lstDPMStatus")!= null)
			{

			var listsize = document.getElementById("lstDPMStatus").options.length-1

				for(var i=0 ; i < nodes.length ; i++)
				{	
						if (nodes.item(i).attributes.item(0).text == selectedItem )
						{
							newoption = document.createElement("OPTION");			
							newoption.value = nodes.item(i).attributes(2).text;
							newoption.text = nodes.item(i).text  + " ("+ newoption.value + ")";
							document.getElementById("lstDPMStatus").add(newoption);				
						}			
					}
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
			if(document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value == "")
			{
				alert ("Please select rejection reason ");		 
				return false ;
			}				
			return true ;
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
				ele.checked=Status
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

function cmdSetRejectionReason_onclick()
{	
		var rejectionReasonCode ; 		
		var retVal ; 	
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = document.all("hdnInstructionCode").value;		
		var retVal = window.showModalDialog("Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null || retVal =="" || retVal =="0")
		{			
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;
			return;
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
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()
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
	for (i=0 ; i < count ; i ++)	
	{
	if (chkCollection.item(i).checked)  	
	return true ;	
	}
	alert ("Please select record(s) to Cancel");		 
	return false ;	
}

function  cmdReleasePending_OnClick()
{
    var numOfElements ;  
	var count ;
    
    chkCollection = document.getElementsByName("chkPendingRelease");
    //var InstId =  document.all("hdnInstId").value;
    document.all("hdnHasWarnings").value = "Y";
	count  = chkCollection.length;		
	for (i=0 ; i < count ; i ++)	
	{
	    if (chkCollection.item(i).checked)  	
	    {	
			if(document.all("hdnHasWarnings").value == "Y")
			{
				var InstId =  document.all("hdnInstId").value;
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim();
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
function cmdSearchInst_onClick()
{

var sRetValue = true ;
var fromDate = document.all("txtEntryOnFrm").value ;
var toDate  = document.all("txtEntryOnTo").value ;
var FromExecDate = document.all("txtExecDtFrom").value ;
var ToExecDate  = document.all("txtExecDtTo").value ;
var bBizDateFilters=true; 
var bExecDateFilters=true; 
var FromInstId = document.all("txtINstructionIdFrm").value ;
var ToInstId = document.all("txtINstructionIdTo").value ;


var bInstNo = true;
var FromInstNo = document.all("txtInstNumFrom").value ;
var ToInstNo = document.all("txtInstNumTo").value ;

var bInstId = true;
var SlipSeries = document.all("txtSlipSeries").value ;
var FromSlipNo = document.all("txtSlipNoFrm").value ;
var ToSlipNo= document.all("txtSlipNoTo").value ;
var bSlip = true;
var FromClientId = document.all("txtFromClientId").value ;
var ToClientId = document.all("txtToClientId").value ;
var bClientId = true;

var errMessage ;	
if(document.all("lstInstructionCode").value=="")
{
	alert("Can't Perform Operation,User Don't Have Access To Instructions");
	return false;
}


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
 
   if(bBizDateFilters==false && bExecDateFilters!=false  && (InstCode == 'A' || InstCode == 'B' || InstCode == 'W'|| InstCode == 'N' ))
   {
	
	alert("Please enter Entry On Date instead of Execution Date Range");
	return (false);
   }
   if(bBizDateFilters!=false && bExecDateFilters!=false  && (InstCode == 'A' || InstCode == 'B' || InstCode == 'W' || InstCode == 'N'))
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
	/*
		var DateDiff;
		DateDiff=getDateDiff(fromDate,toDate);  
		if(DateDiff > 7)
		{
		alert("Date difference can not be greater than 7 days");
		return(false);
		}
	*/
	}
	
	if(bExecDateFilters)
	{		
		if(!compareDates(FromExecDate,ToExecDate))
		{
		alert("To Execution Date must be greater than From Execution Date");
		return(false);
		}
	/*
		var DateDiff;
		DateDiff=getDateDiff(FromExecDate,ToExecDate);  
		if(DateDiff > 7)
		{
		alert("Execuction Date difference can not be greater than 7 days");
		return(false);
		}
	*/
	}
	
	if (FromInstId != "" &&
		FromInstId.toString().trim().substring(0,1) != "A" &&
		FromInstId.toString().trim().substring(0,1) != "B" &&
		FromInstId.toString().trim().substring(0,1) != "C")
	{
		alert("Instruction Id should start with A, B or C");
		document.all("txtINstructionIdFrm").focus();
		return(false);
	}
	
	if (ToInstId != "" &&
		ToInstId.toString().trim().substring(0,1) != "A" &&
		ToInstId.toString().trim().substring(0,1) != "B" &&
		ToInstId.toString().trim().substring(0,1) != "C")
	{
		alert("Instruction Id should start with A, B or C");
		document.all("txtINstructionIdTo").focus();
		return(false);
	}
	
	if (FromInstId != "" && document.all("lstInstructionCode").value != FromInstId.toString().trim().substring(3,4))
	{
		alert("You have entered wrong '" + document.all("lstInstructionCode").options[document.all("lstInstructionCode").selectedIndex].text + "' instruction id: " + document.all("txtINstructionIdFrm").value);
		document.all("txtINstructionIdFrm").focus();
		return(false);
	}
	if (ToInstId != "" && document.all("lstInstructionCode").value != ToInstId.toString().trim().substring(3,4))
	{
		alert("You have entered wrong '" + document.all("lstInstructionCode").options[document.all("lstInstructionCode").selectedIndex].text + "' instruction id: " + document.all("txtINstructionIdTo").value);
		document.all("txtINstructionIdTo").focus();
		return(false);
	}
	
	if (FromClientId != "" && ToClientId != "")
	{
		if(FromClientId*1 > ToClientId*1)
		{
			alert("To Client ID Should be greater than Form Client ID.");
			document.all("txtFromClientId").focus();
			return(false);
		}
	}
	return(true);
}
function bodyonload()
{
	document.all("cmdViewSlip").style.display="none";  
	document.all("trReleaseAllInstXML").style.display="none";
	try
	{
		
		
		
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		
	}
	catch(e){}
	
	try
	{
	
		if(document.all("hdnSetDefaultDates").value == "TRUE")
		{
			if(document.all("txtEntryOnFrm").value == "dd/mm/yyyy" && document.all("txtEntryOnTo").value == "dd/mm/yyyy")
			{
				document.all("txtEntryOnFrm").value = businessdate ;
				document.all("txtEntryOnTo").value =businessdate ;
			}
				document.all("txtExecDtFrom").value = businessdate ;
				document.all("txtExecDtTo").value =businessdate ;
			
			}
		lstInstructionCode_onchange();
		
	/*if(document.all("txtEntryOnFrm").value == "dd/mm/yyyy")
		document.all("txtEntryOnFrm").value = businessdate ;
	if(document.all("txtEntryOnTo").value == "dd/mm/yyyy")
		document.all("txtEntryOnTo").value =businessdate ;
		*/
	}
	catch(e){}
	try
	{
	addhandlers(document.all);
	InitializeMenuArea();
	}
	catch(e){}
	document.all("hdnRejectionCode").value = "0";
	if(document.all("txthdnInstCode").value!="")
		lstInstructionCode_onchange();
	if(document.all("txthdnDpmStatus").value!="0" && document.all("txthdnDpmStatus").value!="" )
		document.all("lstDPMStatus").value=document.all("txthdnDpmStatus").value;
	setStatusCombo();
	
	try	{
		CacheInstrSearchResult();
	} catch(e)	{}
		
	var op_id="";
	op_id =document.all("hdnSlipOpMode").value;
	
	if(op_id == "Slip")
	{
		
		document.all("frmScanSlip").style.display="inline";
		document.all("pnlFilter").style.display="none"
		document.all("cmdToggleFilter").value = "+";
		document.all("divResult").style.height="280";
	}
	else
	{
		document.all("frmScanSlip").style.display="none";
		cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
	}
}
	function cmdToggleFilter_Onclick(flag)
	{
		document.all("hdnFilterFlag").value =flag;
		if(flag == "-")
		{
			document.all("pnlFilter").style.display="none"
			document.all("cmdToggleFilter").value = "+";
			document.all("divResult").style.height="280";
		}
		else
		{
			document.all("pnlFilter").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
			document.all("divResult").style.height="200";
		}
	
	}
	
function cmdSearchUser_onclick()
{
	var sUserId;
	var retVal;
	retVal = window.showModalDialog("../Core/frameUserList.htm"); 
	
	if(retVal == null)
		return;
	document.all("txtEntryBy").value=retVal.UserId;
}

function GetReasons(inst_code,REJ_REASON_CODE,inst_id)
{
	URL="../cdsl/INST_RejectionReasons.aspx?MODE=Show&InstCode=" + inst_code +"&REASON_CODE=" + REJ_REASON_CODE +"&REJECTION_REASON_SUBTYPE="+document.getElementById("chk_Rejections"+inst_id).value;
	window.showModalDialog(URL);
}

		</script>
</HEAD>
	<body onload="bodyonload();" ms_positioning="GridLayout">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="INST_Search" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD align="center" colSpan="2"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="318px"></asp:label></TD>
					</TR>
					<TR>
						<TD><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
								type="button" value="-" name="cmdSchemeSearch"> <INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
								maxLength="2" size="1" name="txtSchemeCode" runat="server"></TD>
						<TD><INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server"></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlFilter" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					cellSpacing="0" cellPadding="0" border="0" runat="server">
					<!-- Table Tunning row -->
					<TR>
						<TD width="15%"></TD>
						<TD width="20%"></TD>
						<TD width="15%"></TD>
						<TD width="19%"></TD>
						<TD width="5%"></TD>
						<TD width="30%"></TD>
					</TR>
					<!--Tunning row ends  -->
					<TR>
						<TD colSpan="5"><asp:label id="lblMsg" runat="server" Width="173px" ForeColor="Black"></asp:label></TD>
						<TD></TD>
					</TR>
					<TR>
						<TD>Entry By</TD>
						<TD><INPUT class="inputText" id="txtEntryBy" style="WIDTH: 116px; HEIGHT: 20px" maxLength="8" size="14" name="txtEntryBy" runat="server"> <INPUT class="InputButton" id="cmdSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUser_onclick()"
								type="button" size="50" value="..."></TD>
						<TD>&nbsp;Inst Id From</TD>
						<TD><INPUT class="inputText" id="txtINstructionIdFrm" style="WIDTH: 105px; HEIGHT: 20px" maxLength="14" onchange="CopyTo(this.value,'txtINstructionIdTo')" name="txtINstructionIdFrm"
								runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputText" id="txtINstructionIdTo" style="WIDTH: 105px; HEIGHT: 20px" maxLength="14" name="txtINstructionIdTo" runat="server"></TD>
					</TR>
					<TR>
						<TD>Location Id</TD>
						<TD><INPUT class="inputtext" id="txtLocation" style="WIDTH: 116px; HEIGHT: 20px" maxLength="15" size="14" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
						<TD>&nbsp;Inst No From</TD>
						<TD><asp:textbox id="txtInstNumFrom" runat="server" Width="80px" onchange="CopyTo(this.value,'txtInstNumTo')"
								Height="20px" CssClass="inputText"></asp:textbox></TD>
						<TD>To</TD>
						<TD><asp:textbox id="txtInstNumTo" runat="server" Width="80px" Height="20px" CssClass="inputText"></asp:textbox></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px">Instruction Code</TD>
						<TD style="HEIGHT: 20px"><SELECT id="lstInstructionCode" style="WIDTH: 153px" onchange="lstInstructionCode_onchange();"
								name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT></TD>
						<TD style="HEIGHT: 20px">&nbsp;Slip Series
						</TD>
						<TD style="HEIGHT: 20px"><INPUT class="inputText" id="txtSlipSeries" style="HEIGHT: 20px" maxLength="4"
								size="8" name="txtSlipSeries" runat="server"></TD>
						<TD style="HEIGHT: 20px">From</TD>
						<TD style="HEIGHT: 20px"><INPUT class="inputText" id="txtSlipNoFrm" style="WIDTH: 80px; HEIGHT: 20px" maxLength="12" onchange="CopyTo(this.value,'txtSlipNoTo')" name="txtSlipNoFrm" runat="server">&nbsp;To
							<INPUT class="inputText" id="txtSlipNoTo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="12" name="txtSlipNoTo" runat="server" DESIGNTIMEDRAGDROP="388"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblTransaction" runat="server">Transaction status</asp:label></TD>
						<TD><asp:dropdownlist id=lstStatus runat="server" Width="153px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
							</asp:dropdownlist></TD>
						<TD>&nbsp;Client Id From</TD>
						<TD><INPUT class="inputText" id="txtFromClientDpId" style="WIDTH: 62px; HEIGHT: 20px" readOnly maxLength="8" size="5" name="txtFromClientDpId" runat="server"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 63px; HEIGHT: 20px" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="5" name="txtFromClientId" runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputText" id="txtToClientDpId" style="WIDTH: 63px; HEIGHT: 20px" readOnly maxLength="8" name="txtToClientDpId" runat="server"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 63px; HEIGHT: 20px" maxLength="8" name="txtToClientId" runat="server"></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblDpmStatus" runat="server">CDAS Status</asp:label></TD>
						<TD><SELECT id="lstDPMStatus" style="WIDTH: 153px" onchange="setStatusCombo();" name="lstDPMStatus"
								runat="server">
								<OPTION value="0" selected>--Select CDAS Status--</OPTION>
							</SELECT></TD>
						<TD>&nbsp;Entry On From</TD>
						<TD><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
								name="txtEntryOnFrm" runat="server">&nbsp;
						</TD>
						<TD>To</TD>
						<TD><INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server">&nbsp;
						</TD>
					</TR>
					<TR>
						<TD>&nbsp;<INPUT id="hdnInstId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"><INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
								runat="server"></TD>
						<TD><INPUT id="hdnSlipSeries" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipSeries" runat="server"><INPUT id="hdnSlipNo" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnSlipNo" runat="server"><INPUT id="hdnBoStatusForSlip" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipNo" runat="server"><INPUT id="hdnSlipOpMode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipOpMode" runat="server"><INPUT id="hdnInstCodeForSlip" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnInstCodeForSlip" runat="server"><INPUT id="hdnExecDate" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnExecDate" runat="server">&nbsp;<INPUT id="hdnDBOPMode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnDBOPMode" runat="server"> <INPUT id="hdnClientId" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnClientId" runat="server">
						</TD>
						<TD>&nbsp;Exec Date From</TD>
						<TD><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
								name="txtExecDtFrom" runat="server">
						</TD>
						<TD>To</TD>
						<TD><INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px"></TD>
						<TD style="HEIGHT: 23px">&nbsp;Display Format</TD>
						<TD style="HEIGHT: 23px" colspan="3">
							<INPUT id="optFormat1" type="radio" value="Radio1" name="RadioGroup" runat="server">Wrapped&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="optFormat2" type="radio" value="Radio2" name="RadioGroup" runat="server" CHECKED>Single 
							Line&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="optFormat3" type="radio" value="Radio3" name="RadioGroup" runat="server">Slipwise&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<TR>
						<TD colSpan="2"><INPUT id="hdnNumberOfRecords" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnNumberOfRecords" runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnSelectedItem" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden1" runat="server"> <INPUT id="hdnInstructionCode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnInstructionCode" runat="server"> <INPUT id="hdnCommand" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnCommand"
								runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 30px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"> <INPUT id="txthdnInstCode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnInstCode" runat="server"> <INPUT id="txthdnDpmStatus" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnDpmStatus" runat="server"><INPUT id="hdn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdn" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
								runat="server"><INPUT id="Hidden1" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"><INPUT id="Hidden2" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarning"
								runat="server"><INPUT id="hdnSetDefaultDates" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnSetDefaultDates" runat="server" value="FALSE"></TD>
						<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSearchInst" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
								onclick="return cmdSearchInst_onClick()" type="submit" value="Search" name="cmdSearchInst" runat="server">
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onclick();" type="button" value="Clear" name="cmdClear">&nbsp;<INPUT class="inputButton" id="cmdStatistics" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdStatistics_onclick();"
								type="button" value="Statistics" name="cmdStatistics"></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlResultDisplay" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD><asp:button id="cmdModify" accessKey="m" runat="server" Width="80px" Height="20px" CssClass="inputButton"
								Text="Modify" Enabled="False"></asp:button><asp:button id="cmdView" accessKey="v" runat="server" Width="80px" Height="20px" CssClass="inputButton"
								Text="View" Enabled="False"></asp:button><asp:button id="cmdRelease" accessKey="l" runat="server" Width="80px" Height="20px" CssClass="inputButton"
								Text="Release"></asp:button>
							<asp:button id="cmdReleaseAll" runat="server" Width="80px" CssClass="inputButton" Height="20px"
								Text="Release All" Visible="False"></asp:button><asp:button id="cmdReleasePending" runat="server" Width="80px" Height="20px" CssClass="inputButton"
								Text="Second Release "></asp:button><asp:button id="cmdReject" accessKey="r" runat="server" Width="80px" Height="20px" CssClass="inputButton"
								Text="Reject"></asp:button><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 150px; HEIGHT: 20px"
								onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason" name="cmdSetRejectionReason"
								runat="server">
							<asp:button id="cmdCancelInst" accessKey="c" runat="server" Width="80px" Height="20px" CssClass="inputButton"
								Text="Cancel "></asp:button><INPUT id="chkReleaseAll" tabIndex="25" type="checkbox" name="chkReleaseAll" runat="server"
								Width="68" style="DISPLAY: none">
							<asp:Label id="lblReleaseAll" runat="server"></asp:Label><asp:button id="cmdCancelReEnterInst" accessKey="c" runat="server" Width="104px" Height="20px"
								CssClass="inputButton" Text="Cancel&amp;Reenter"></asp:button><INPUT class="inputbutton" id="cmdViewSlip" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdViewSlip_onClick();"
								type="button" value="View Slip" name="cmdViewSlip" runat="server"><INPUT class="inputButton" id="CmdViewWarnings" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
								onclick="cmdViewWarning_click();" type="button" value="Warning" name="CmdViewWarnings" runat="server">
						</TD>
					</TR>
					<TR>
						<TD><INPUT class="InputButton" id="cmdFirst" title="Move to First Page" style="WIDTH: 20px; HEIGHT: 20px"
								disabled accessKey="[" type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=","
								type="button" value="<" name="cmdPrev" runat="server">&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey="."
								type="button" value=">" name="cmdNext" runat="server"> <INPUT class="InputButton" id="cmdLast" title="Move to Last Page" style="WIDTH: 20px; HEIGHT: 20px"
								disabled accessKey="]" type="button" value=">>" name="cmdLast" runat="server">
							<asp:label id="lblPageDetails" runat="server" Width="352px"></asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3">
							<div id="divResult" style="Z-INDEX: 0; WIDTH: 95%; HEIGHT: 210px"><asp:xml id="XmlInstructionLookup" runat="server"></asp:xml></div>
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
						<td colSpan="3"><IFRAME id="frmScanSlip" style="WIDTH: 105.4%; HEIGHT: 291px"></IFRAME>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<INPUT id="hdnHelpFileName" style="Z-INDEX: 102; POSITION: absolute; WIDTH: 105px; HEIGHT: 19px; TOP: 8px; LEFT: 8px"
			type="hidden" size="12" value="../CDSL/Help/1033/help_InstructionSearch.htm" name="hdnHelpFileName">
	</body>
</HTML>

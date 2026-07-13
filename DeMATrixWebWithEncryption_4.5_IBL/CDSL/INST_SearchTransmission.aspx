<%@ Page language="c#" Codebehind="INST_SearchTransmission.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_SearchTransmission" %>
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
		
		/*function getSignatureClientId()
		{
			return document.all("hdnClientId").value;
		}	*/	
		
		function cmdViewWarning_click()
		{
			return false;
			if(document.all("hdnHasWarnings").value == "Y")
			{
				var InstId =  document.all("hdnInstId").value;
				var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
				var retVal = window.showModalDialog(sURL);
			}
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
		/*function getScannedSlipInputs()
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
		}*/
		
		function hideShowErrors()
		{
		 document.getElementById("divResultForReleaseAllInst").style.display="none";
		}
		
	var bItemModifiable ;

	/*function lstInstructionCode_onchange()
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

	}*/


	/*function cmdReject_onClientClick()	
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
*/
	function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			}
        }
	/*function SelectAllPendingReleaseCheckBoxes(Status)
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
	if(iCanCount > 0)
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
}*/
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
		if(document.all("txtEntryOnFrm").value != "dd/mm/yyyy")
		if(!(isDate(document.all("txtEntryOnFrm").value,"dd-MM-yyyy") || isDate(document.all("txtEntryOnFrm").value,"dd/MM/yyyy")))
			return false;
		
		if(document.all("txtEntryOnTo").value != "dd/mm/yyyy")
		if(!(isDate(document.all("txtEntryOnTo").value,"dd-MM-yyyy") || isDate(document.all("txtEntryOnTo").value,"dd/MM/yyyy")))
			return false;
		
		if(document.all("txtExecDtFrom").value != "dd/mm/yyyy")
		if(!(isDate(document.all("txtExecDtFrom").value,"dd-MM-yyyy") || isDate(document.all("txtExecDtFrom").value,"dd/MM/yyyy")))
			return false;
		
		if(document.all("txtExecDtTo").value != "dd/mm/yyyy")
		if(!(isDate(document.all("txtExecDtTo").value,"dd-MM-yyyy") || isDate(document.all("txtExecDtTo").value,"dd/MM/yyyy")))
			return false;
				
		var sError="";

		if((document.all("txtSlipNoFrm").value != "") && (document.all("txtSlipNoTo").value != ""))
		{
		  if(document.all("txtSlipNoFrm").value > document.all("txtSlipNoTo").value)
		   {
				sError = sError + "From Slip No. should be less than To Slip No.\n";
		   }
		}
	
		if((document.all("txtSlipNoFrm").value != "") && (document.all("txtSlipNoTo").value == ""))
		{
			sError = sError + "Enter valid client range.\n";
		}
		if((document.all("txtSlipNoFrm").value == "") && (document.all("txtSlipNoTo").value != ""))
		{
			sError = sError + "Enter valid Slip No. range.\n";
		}
	
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))
		{
			sError = sError + "Enter valid client range.\n";
		}
		if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
		{
			sError = sError + "Enter valid Client range.\n";
		}
		
		if((document.all("txtEntryOnFrm").value !="dd/mm/yyyy") && (document.all("txtEntryOnTo").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtEntryOnFrm").value,document.all("txtEntryOnTo").value);
			if(!retValCompare)
			{
				sError = sError + "From Entry On Date is greater than To Entry On Date.\n";
			}
		}
		
		if((document.all("txtExecDtFrom").value !="dd/mm/yyyy") && (document.all("txtExecDtFrom").value !="dd/mm/yyyy"))
		{
			var retValCompare = compareDates(document.all("txtExecDtFrom").value,document.all("txtExecDtFrom").value);
			if(!retValCompare)
			{
				sError = sError + "From Execution Date is greater than To Execution Date.\n";
			}
		}
		
		if ((document.all("txtEntryOnFrm").value =="dd/mm/yyyy") && (document.all("txtEntryOnTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Entry On Date range.\n";
		}
		if ((document.all("txtEntryOnFrm").value !="dd/mm/yyyy") && (document.all("txtEntryOnTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Entry On Date range.\n";
		}
		
		if ((document.all("txtExecDtFrom").value =="dd/mm/yyyy") && (document.all("txtExecDtTo").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		if ((document.all("txtExecDtFrom").value !="dd/mm/yyyy") && (document.all("txtExecDtTo").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid Execution Date range.\n";
		}
		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
		else
		{
			return true;
		}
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
	document.all("txtLocation").value = "";
	document.all("txtBranchCode").value = "";
	document.all("lstSearchType").selectedIndex = 0
	document.all("lstInstType").selectedIndex = 0
	document.getElementById("txtFromClientId").value="";
	document.getElementById("txtToClientId").value="";
}


function onbodyload()
{
	
	document.all("trReleaseAllInstXML").style.display="none";
	try
	{
	//loadCcMarketDetails();
	//document.all("lstMarketType").value = selectedMarket;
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
	
}

function HideErrors()
{
 	var oMsgData = new Object();
	oMsgData.MsgHeader="";
	oMsgData.MsgDetails=document.all("trReleaseAllInstXML").innerHTML;
	window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:500px;dialogHeight:200px"); 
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
		 
		 document.getElementById("txtToDpId").value=window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		document.getElementById("txtFromDpId").value=window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		return true ;
}
		function cmdSearchSourceClient_Onclick(ControlId)
		{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			
			document.all(ControlId).value	= retVal.ClientId.right(8);		
		}
		
		function txtSourceClientId_OnChange()
		{
			if(document.getElementById("txtFromClientId").value!="" && document.getElementById("txtFromClientId").value.length<8)
			document.getElementById("txtFromClientId").value=document.getElementById("txtFromClientId").value.padLeft(8-document.getElementById("txtFromClientId").value.length,'0');
			document.getElementById("txtToClientId").value=document.getElementById("txtFromClientId").value;
		}
		
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);onbodyload();">
		<DIV style="Z-INDEX: 101; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px">
			<form id="INST_Activity" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD align="center" colSpan="2"><asp:label id="lblTitle" runat="server" Width="354px" ForeColor="Blue" Font-Size="X-Small"
								Font-Bold="True">Account Transmission Instruction Search</asp:label></TD>
					</TR>
					<TR>
						<TD>&nbsp;</TD>
						<TD><INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server"><INPUT id="hdn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdn" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
								runat="server">
							<asp:label id="lblMsg" runat="server" Width="232px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="pnlFilter" style="BORDER-BOTTOM: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 784px; HEIGHT: 176px; BORDER-TOP: black 1px solid; BORDER-RIGHT: black 1px solid"
					cellSpacing="0" cellPadding="0" border="0" runat="server">
					<!-- Table Tunning row -->
					<TR height="1">
						<TD style="HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px"><INPUT id="hdnSlipSeries" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipSeries"
								runat="server"><INPUT id="hdnSlipNo" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipNo"
								runat="server"><INPUT id="hdnBoStatusForSlip" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnSlipNo" runat="server"><INPUT id="hdnSlipOpMode" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnSlipOpMode"
								runat="server"><INPUT id="hdnInstCodeForSlip" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnInstCodeForSlip" runat="server"><INPUT id="Text1" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnInstCodeForSlip"
								runat="server"><INPUT id="hdnExecDate" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnExecDate"
								runat="server"><INPUT id="hdnSlipMode1ForQ" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1"
								name="hdnSlipMode1ForQ" runat="server">&nbsp;<INPUT id="hdnClientId" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="hdnClientId"
								runat="server"></TD>
						<TD style="HEIGHT: 21px"></TD>
						<TD style="WIDTH: 100px; HEIGHT: 21px"></TD>
						<TD style="WIDTH: 108px; HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px"></TD>
						<TD style="HEIGHT: 21px"></TD>
					</TR>
					<!--Tunning row ends  -->
					<TR>
						<TD style="WIDTH: 73px; HEIGHT: 23px">&nbsp;Type</TD>
						<TD style="WIDTH: 220px; HEIGHT: 23px"><SELECT id="lstSearchType" style="WIDTH: 216px; HEIGHT: 17px" tabIndex="1" name="lstSearchType"
								runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="AC">Transmission– Account Transfer(AC)</OPTION>
								<OPTION value="TS">Transmission– To Survivor(s)(TS)</OPTION>
								<OPTION value="TN">Transmission– To Nominee(TN)</OPTION>
								<OPTION value="TC">Transmission– Court Order/Legal Heir(s)TC)</OPTION>
							</SELECT></TD>
						<TD style="HEIGHT: 23px" align="right"></TD>
						<TD style="WIDTH: 100px; HEIGHT: 23px">Slip No&nbsp;Series</TD>
						<TD style="WIDTH: 108px; HEIGHT: 23px"><INPUT class="inputText" id="txtSlipSeris" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="2"
								maxLength="8" size="4" name="txtSlipSeris" runat="server">
						</TD>
						<TD style="HEIGHT: 23px">From</TD>
						<TD style="HEIGHT: 23px" colSpan="2"><INPUT class="inputText" id="txtSlipNoFrm" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="3"
								maxLength="10" onchange="CopyTo(this.value,'txtSlipNoTo')" size="6" name="txtSlipNoFrm" runat="server">&nbsp;To
							<INPUT class="inputText" id="txtSlipNoTo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="4"
								maxLength="10" size="7" name="txtSlipNoTo" runat="server">
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 73px; HEIGHT: 19px">&nbsp;Inst Type</TD>
						<TD style="WIDTH: 220px; HEIGHT: 19px"><SELECT id="lstInstType" style="WIDTH: 216px; HEIGHT: 17px" tabIndex="5" name="lstInstType"
								runat="server">
								<OPTION value="ALL" selected>All</OPTION>
								<OPTION value="M">Account Transfer</OPTION>
								<OPTION value="D">Inter Depository</OPTION>
							</SELECT></TD>
						<TD style="HEIGHT: 19px" align="right"></TD>
						<TD style="WIDTH: 100px; HEIGHT: 19px">Client Id&nbsp;From</TD>
						<TD style=" HEIGHT: 19px">
							<INPUT style="WIDTH: 60px; HEIGHT: 20px" id="txtFromDpId" class="InputText" maxLength="8"
								width="137" height="20" name="txtFromDpId" runat="server" readonly><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtFromClientId" class="InputText" onchange="txtSourceClientId_OnChange()"
								maxLength="8" width="137" height="20" name="txtFromClientId" runat="server" tabIndex="6">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdFromClientId" class="InputButton" onclick="cmdSearchSourceClient_Onclick('txtFromClientId');"
								tabIndex="6" runat="server" value="Save">...</BUTTON></TD>
						<TD style="HEIGHT: 19px">To</TD>
						<TD style="HEIGHT: 19px" colSpan="2">
							<INPUT style="WIDTH: 60px; HEIGHT: 20px" id="txtToDpId" class="InputText" maxLength="8"
								width="137" height="20" name="txtToDpId" runat="server" readonly><INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtToClientId" class="InputText" maxLength="8"
								width="137" height="20" name="txtToClientId" runat="server" tabIndex="7">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdToClientId" class="InputButton" onclick="cmdSearchSourceClient_Onclick('txtToClientId');"
								runat="server" tabIndex="7" value="Save">...</BUTTON>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 73px; HEIGHT: 20px">&nbsp;Location</TD>
						<TD style="WIDTH: 178px; HEIGHT: 20px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="8"
								maxLength="15" size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
								tabIndex="9" type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
						<TD style="HEIGHT: 20px" align="right">&nbsp;</TD>
						<TD style="WIDTH: 100px; HEIGHT: 20px">Entry By</TD>
						<TD style="WIDTH: 108px; HEIGHT: 20px"><INPUT class="inputText" id="txtEntryBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10"
								size="8" name="txtEntryBy" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								tabIndex="11" type="button" size="50" value="..."></TD>
						<TD style="HEIGHT: 20px">&nbsp;&nbsp;</TD>
						<TD style="HEIGHT: 20px" colSpan="2"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 73px; HEIGHT: 19px">&nbsp;Branch</TD>
						<TD style="WIDTH: 178px; HEIGHT: 19px"><INPUT class="inputText" id="txtBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 112px; HEIGHT: 20px"
								tabIndex="12" maxLength="6" size="13" name="Text1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="13" type="button" value="..." name="Button1" runat="server"><INPUT id="hdnBoStatusForModifyView" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnBoStatusForModifyView" runat="server"><INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 12px; DISPLAY: none; HEIGHT: 12px"
								maxLength="2" size="1" name="txtSchemeCode" runat="server"></TD>
						<TD style="HEIGHT: 19px" vAlign="top" align="right"></TD>
						<TD style="WIDTH: 100px; HEIGHT: 19px" vAlign="top" align="left">Entry On&nbsp;From</TD>
						<TD style="WIDTH: 108px; HEIGHT: 19px" vAlign="top" align="left"><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="14" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm" runat="server"></TD>
						<TD style="HEIGHT: 19px" vAlign="top" align="left">To</TD>
						<TD style="HEIGHT: 19px" vAlign="top" align="left"><INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="15" maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server"></TD>
						<TD style="HEIGHT: 19px" vAlign="top" align="right"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 73px; HEIGHT: 18px">&nbsp;</TD>
						<TD style="WIDTH: 178px; HEIGHT: 18px">&nbsp;</TD>
						<TD style="HEIGHT: 18px" vAlign="top" align="right">&nbsp;</TD>
						<TD style="WIDTH: 100px; HEIGHT: 18px" vAlign="top" align="left">Exec Date From</TD>
						<TD style="WIDTH: 108px; HEIGHT: 18px" vAlign="top" align="left"><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="16" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtExecDtFrom" runat="server">
						</TD>
						<TD style="HEIGHT: 18px" vAlign="top" align="left">To</TD>
						<TD style="HEIGHT: 18px" vAlign="top" align="left"><INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
								tabIndex="17" maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server">
						</TD>
						<TD style="HEIGHT: 18px" vAlign="top" align="right">&nbsp;</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 73px; HEIGHT: 29px"></TD>
						<TD style="WIDTH: 178px; HEIGHT: 29px"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"><INPUT id="hdnInstructionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnInstructionCode" runat="server"><INPUT id="hdnCcid" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnCcid" runat="server"><INPUT id="hdnCommand" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnCommand"
								runat="server"><INPUT id="hdnMktType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnMktType" runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
								runat="server"><INPUT id="hdnSetDefaultDates" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnSetDefaultDates" runat="server"> <INPUT id="hdnNumberOfRecords" style="WIDTH: 6px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnNumberOfRecords" runat="server"> <INPUT id="hdnSelectedItem" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="txthdnInstCode" style="WIDTH: 8px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnInstCode"
								runat="server"><INPUT id="hdnTransmissionNo" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnTransmissionNo"
								runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"></TD>
						<TD style="WIDTH: 107px; HEIGHT: 29px" vAlign="top" colSpan="2"><INPUT id="txthdnDpmStatus" style="WIDTH: 10px; DISPLAY: none; HEIGHT: 19px" size="1" name="txthdnDpmStatus"
								runat="server"><INPUT id="hdnInstId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"></TD>
						<TD style="HEIGHT: 29px" vAlign="top" align="right" colSpan="4"><INPUT class="inputButton" id="cmdSearchInst" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearchInst_onClick()" tabIndex="18" type="submit" value="Search" name="cmdSearchInst" runat="server">
							<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="cmdClear_onclick();" tabIndex="19" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
				<TABLE id="pnlResultDisplay" width="930" style="WIDTH: 930px; HEIGHT: 316px">
					<TR>
						<TD vAlign="top" noWrap align="left"><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" accessKey="-"
								onclick="cmdToggleFilter_Onclick(this.value)" type="button" value="-" name="cmdSchemeSearch">&nbsp;<asp:button id="cmdModify" accessKey="M" tabIndex="20" runat="server" Width="80px" Enabled="False"
								Text="Modify" CssClass="inputButton" Height="20px"></asp:button>&nbsp;<asp:button id="cmdView" accessKey="V" tabIndex="21" runat="server" Width="80px" Enabled="False"
								Text="View" CssClass="inputButton" Height="20px"></asp:button>
						</TD>
						<TD align="left"><asp:label id="lblReleaseAll" style="DISPLAY: none" runat="server">ReleaseAll</asp:label><INPUT id="chkReleaseAll" style="DISPLAY: none" tabIndex="25" type="checkbox" name="chkReleaseAll"
								runat="server" Width="68"></TD>
						<TD vAlign="top" align="right" width="50%"></TD>
					</TR>
					<TR>
						<TD vAlign="top" noWrap align="left">
							<table>
								<TR>
									<TD><INPUT class="inputButton" id="cmdFirst" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server" accessKey="{tabIndex=22">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled tabIndex="23" type="button" value="<" name="cmdFirst" runat="server" accessKey="<">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD><asp:label id="lblPageDetails" runat="server" Width="130px"></asp:label></TD>
									<TD>
										<INPUT class="inputButton" id="cmdNext" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
											disabled tabIndex="24" type="button" value=">" name="cmdNext" runat="server" accessKey=">">&nbsp;
										<INPUT class="inputButton" id="cmdLast" disabled type="button" value=">>" name="cmdLast"
											runat="server" tabIndex="25" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px">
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
							<div id="divResult" style="WIDTH: 100%; HEIGHT: 230px"><asp:xml id="XmlInstructionLookup" runat="server" TransformSource="css/ViewAcctTransmissionDetails.xslt"></asp:xml></div>
						</TD>
					</TR>
					<TR id="trReleaseAllInstXML">
						<TD colSpan="3">
						</TD>
					</TR>
				</TABLE>
				<DIV id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
					runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Show 
							Errors</u></span>
				</DIV>
				<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
					runat="server"></SPAN></div>
				<table>
					<tr>
						<td colSpan="3">
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<INPUT id="hdnHelpFileName" style="Z-INDEX: 102; POSITION: absolute; WIDTH: 105px; HEIGHT: 19px; TOP: 8px; LEFT: 8px"
			type="hidden" size="12" value="../NSDL/Help/1033/help_InstructionSearch.htm" name="hdnHelpFileName">
	</body>
</HTML>

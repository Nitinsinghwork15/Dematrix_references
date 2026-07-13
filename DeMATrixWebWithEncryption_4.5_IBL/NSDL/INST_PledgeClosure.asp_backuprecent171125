<%@ Page language="c#" Codebehind="INST_PledgeClosure.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_PledgeClosure" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Closure Instruction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script> 
            var selectedCC;
            var selectedMarket;

		function optNormal_click(evt)
		{
							 

            //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation
            document.all("trMarginFirst").style.display = "none";
            document.all("trMarginSecond").style.display = "none";
            document.all("trMarginThird").style.display = "none";
            document.all("trMarginFourth").style.display = "none";
            document.all("trMarginfifth").style.display = "none";
            document.all("trMarginsix").style.display = "none";
            document.all("trMarginseven").style.display = "none";
            //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation  end
			if(document.all("txtPledgeInstNo").value.length > 0 )
			{
                GET_DECRIPTION_FOR_CODE('PLEDGE911', 'PLEDGE911', document.all('txtPledgeInstNo').value + ',' + (evt.checked ? 'N' : 'U'), 'txtPledgeInstNo,txtPledgeeDepId,txtPledgeeDPName,txtPledgeeClientId,txtClientId,txtPledgeInstNo,txtPledgeeClientName,txtISINNo,txtISINShortName,txtPendingQty,txtQty,txtPledgedQty,txtAgreementNo,txtClosureDate,txtClientName,txtExecutionDate,txtOriginalOrderRefNo,lstPledgeRepledgeInd,lstChannelInd');
            }
			
		}
		function clearAll()
		{
			document.all("txtBORejReason").value = "";
			document.all("txtClosureDate").value = "dd/mm/yyyy";
			document.all("txtExecutionDate").value = "dd/mm/yyyy";
			document.all("txtClientId").value = "";
			document.all("txtClientName").value = "";
			document.all("txtPledgeeDepId").value = "";
			document.all("txtPledgeeDPName").value = "";
			document.all("txtPledgeeClientId").value = "";
			document.all("txtPledgeeClientName").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value = "";
			document.all("txtPledgedQty").value = "";
			document.all("NumerWords").innerHTML = "";
			document.all("txtPendingQty").value = "";
			document.all("txtQty").value = "";
			document.all("txtAgreementNo").value = "";
            document.all("txtRemarks").value = "";
            document.all("txtOriginalOrderRefNo").value = "";
            document.all("lstPledgeRepledgeInd").value = "";
            document.all("lstChannelInd").value = "0";
		}
		function optUnilateral_click(evt)
		{
			if(document.all("txtPledgeInstNo").value.length > 0 )
			{
                GET_DECRIPTION_FOR_CODE('PLEDGE911', 'PLEDGE911', document.all('txtPledgeInstNo').value + ',' + (evt.checked ? 'U' : 'N'), 'txtPledgeInstNo,txtPledgeeDepId,txtPledgeeDPName,txtPledgeeClientId,txtClientId,txtPledgeInstNo,txtPledgeeClientName,txtISINNo,txtISINShortName,txtPendingQty,txtQty,txtPledgedQty,txtAgreementNo,txtClosureDate,txtClientName,txtExecutionDate,txtOriginalOrderRefNo,lstPledgeRepledgeInd,lstChannelInd');
            }
            //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation
            document.all("trMarginFirst").style.display = "inline";
            document.all("trMarginSecond").style.display = "inline";
            document.all("trMarginThird").style.display = "inline";
            document.all("trMarginFourth").style.display = "inline";
            document.all("trMarginfifth").style.display = "inline";
            document.all("trMarginsix").style.display = "inline";
            document.all("trMarginseven").style.display = "inline";
            //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation  end

			
		}
		function cmdNext_Click()
		{
			try
			{
				/*var currInstId =  document.all("txtInstrId").value;
				InstrNode = NavigateCachedInstructions(currInstId,'N',null);
				//PopulateDetailsFromCache(InstrNode);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
				//alert(document.all("hdnNextInstId").value);
				return true;
				*/
				var IncrementalId = "";
				var BranchCode = "";
				var InstCategory="";
				IncrementalId =	document.all("txtSearchInstIdNumeric").value; 
				BranchCode =	document.all("txtSearchBranchCode").value;
				InstCategory = document.all("txtSearchInstCategory").value;
				
				if((InstCategory != "") && (IncrementalId != "") && (BranchCode !=""))
				{
					document.all("hdnNextInstId").value = InstCategory +""+ document.all("txtSearchInstType").value + "" +  BranchCode + "" + IncrementalId;
					
				}
				else
				{
					var currInstId =  document.all("txtInstrId").value;
					//alert("currInstId: "+currInstId);
					InstrNode = NavigateCachedInstructions(currInstId,'N',null);
					var hdnNextId =  "";
					hdnNextId =  InstrNode.selectSingleNode("INST_ID").text; 
					//document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
					document.all("hdnNextInstId").value = hdnNextId ;
					//alert("hdnNextInstId: "+document.all("hdnNextInstId").value);
					
				}
				return true;
			}
			catch(e)
			{
				
					document.all("hdnNextInstId").value = "-1";
					alert("No records to display");
					return false;
			}
		}
		function cmdPrev_Click()
		{
			try
			{
				var currInstId =  document.all("txtInstrId").value;
				InstrNode = NavigateCachedInstructions(currInstId,'P',null);
				//PopulateDetailsFromCache(InstrNode);
				document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
				//alert(document.all("hdnNextInstId").value);
				return true;
			}
			catch(e)
			{
				document.all("hdnNextInstId").value = "-1";
				alert("No records to display");
				return false;
			}
		}
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstrId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode="K";
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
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
   function CancelInst()
	{

	  try
	  {
		
		
		var InstId =  document.all("txtInstrId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode="K";
		
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			
			var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			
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

			var nodeResType = objXmlDom.getElementsByTagName("RES/CANCEL");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			alert(msg);
			if(code==0||code==1)
			{
				return cmdNext_Click();
				
				//return true;
			}
			else
			{
				return false;
			}
				
	 }
	 catch(e)
	 {
		return false;
	 }
   }

function RejectInst()
{

	  try
	  {
		
		var InstId =  document.all("txtInstrId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode="K";
		
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var sURL = "INST_Search.aspx?OP_ID=Reject&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;			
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

			var nodeResType = objXmlDom.getElementsByTagName("RES/REJECT");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			alert(msg);
			if(code==0||code==1)
			{
				return cmdNext_Click();
				
				//return true;
			}
			else
			{
				return false;
			}
				
	 }
	 catch(e)
	 {
		return false;
	 }
   }

	
	function ReleaseInst()
	{
	    try
	    {
			//var instid =  document.all("txtInstrId").value;
			//var last_mod = document.all("hdnLastModifiedOn").value;
			//ReleaseInstruction(instcode,instid,last_mod);
			// document.all("cmdRelease").disabled=true;
			//return false; commented
			
			var InstId =  document.all("txtInstrId").value;
			var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
			var InstCode="K";
			var sInstId="";
			sInstId = InstId+'$'+ClientTimeStamp;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
			var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&sInstId="+sInstId.trim();  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;			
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

			var nodeResType = objXmlDom.getElementsByTagName("RES/RELEASE");
			var nodeResCode = objXmlDom.getElementsByTagName("RES/RESCODE");
			var msg = nodeResType.item(0).text;
			var code = nodeResCode.item(0).text;
			alert(msg);
			
			if(code==0 || code==1)
			{
				cmdNext_Click();
				return true;
			}
			else
			{
				return false;
			}
				
	  }
	  catch(e)
	  {
		
		 return false;
	  }
			
	}
		function ShowErrorForNoNextRecord()
		{
		}
		function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='K';
			
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";

			return retStr ;
			
		}	
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtSlipSrNo" 
					|| e.name == "txtSlipNo" 
					|| e.name == "txtInstructionNo" 
					|| e.name == "txtPledgeInstNo"
					|| e.name == "txtClientId"
                    || e.name == "txtPledgeeClientId"
                    || e.name == "txtOriginalOrderRefNo"
				)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtBusinessDate"
						|| e.name == "txtExecutionDate"
						|| e.name == "txtClosureDate"
						) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
					//e.onkeypress = new Function ("eventHandler('DATE')");	
				} 
				else if (e.name == "txtSlipSeries"
						 || e.name == "txtAgreementNo"
						) 
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else if (e.name == "txtISINNo") 
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");	
				}
				else if (e.name == "txtQty"
						|| e.name == "txtPendingQty"
						) 
				{
					e.onkeypress = new Function ("eventHandler('QUANTITY')");	
				}
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function validateForm()
		{
			var sErrors="";						
			if(document.all("txtClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Client Id ";			
			var sDate ; 
			sDate = document.all("txtBusinessDate").value ;						
			if(sDate == "dd/mm/yyyy") 
			 sErrors = sErrors +"<LI>" + "Required Business Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Business Date incorrect format ";		
			sDate = document.all("txtClosureDate").value ;						
            if (sDate == "dd/mm/yyyy" && (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00")) 
			 sErrors = sErrors +"<LI>" + "Required Closure Date";
            else if (!isDate(sDate) && (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00"))
			 sErrors = sErrors +"<LI>" + "Closure Date incorrect format ";		
			sDate = document.all("txtExecutionDate").value ;						
			if(sDate == "dd/mm/yyyy") 			
			 sErrors = sErrors +"<LI>" + "Required Execution Date";			 			
			else if (!isDate(sDate))			
			 sErrors = sErrors +"<LI>" + "Execution Date incorrect format ";
			else 
			{
				var exdate = document.all("txtExecutionDate").value ;
				var closureDate = document.all("txtClosureDate").value ;
			}
			
			if(document.all("txtSlipSrNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Slip Sr. number";			
			else if(document.all("txtSlipSrNo").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Slip Sr. number Should be greater than 0";						
			
			if(document.all("txtISINNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required ISIN number";			
			
			if(document.all("txtQty").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required pledge Quantity";
			else if(document.all("txtQty").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Closed Quantity should be greater than 0";
			
			if(document.all("txtQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtQty").value))
					return false;
			}
			
			if(document.all("txtPledgeeClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee Client Id";			
			if(document.all("txtPledgeeDepId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee DP Id";			
			//if(document.all("txtRemarks").value.length==0) 
			//sErrors = sErrors + "";			
			if(document.all("txtSlipNo").value.length==0)	
			sErrors = sErrors +"<LI>" + "Required Slip Number ";			
			var closedQty;
			var PendingQty;
			closedQty=document.all("txtQty").value;
			PendingQty=document.all("txtPendingQty").value;
			if (closedQty * 1 > PendingQty * 1)
			sErrors = sErrors +"<LI>" + "Closure Qty cannot be greater than Pending Qty ";
			
			
			//if((isDate(exdate,'dd/mm/yyyy')) && isDate(closureDate,'dd/mm/yyyy'))		
			//{	
			//	if(!compareDates(exdate,closureDate))
			//	{
			//		sErrors = sErrors+"<LI>" +"Closure Date Shold not be lesser Than Execution Date";
			//	}
			//}NAUMAN
            //Added by Abhilash
            if (document.getElementById("txtOriginalOrderRefNo").value.length == 0 && (document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "")) {
                sErrors = sErrors + "<LI>" + "Required Original order Ref. Number";
            }
            if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "") {
                sErrors = sErrors + "<LI>" + "Required Margin Pledge/Re-pledge Indicator";
            }
            if ((document.getElementById("lstPledgeRepledgeInd").value.trim() != "00" && document.getElementById("lstPledgeRepledgeInd").value.trim() != "") && document.getElementById("lstChannelInd").value.trim() == "0") {
                sErrors = sErrors + "<LI>" + "Channel Indicator should not be blank";
            }
			
            //Name -: Nauman shaikh| 01 / 10 / 2025 | CIRCULAR - margin obligation  
            if (document.all("optUnilateral").checked == true)
            {

           
                if (document.all("drpAutoPledgeflgUnpaidSec").value.trim() == "2")
                {
                    if (document.all("lstCcInfo").value.trim() == 0)
                        sErrors = sErrors + "<LI>" + "Required CC Id";

                    if (document.all("lstExchangeID").value.trim() == 0 && document.all("ChekOtherDepPleFlagUnSecurities").checked == true)
                        sErrors = sErrors + "<LI>" + "Required Exchange ID";

                    if (document.all("lstMarketType").value.trim() == 0 )
                        sErrors = sErrors + "<LI>" + "Required Market Type";

                    if (document.all("txtSettlementNumber").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "Required Settlement Number";

                    if (document.all("txtClientUCC").value.trim() == "" && document.all("ChekOtherDepPleFlagUnSecurities").checked == false)
                        sErrors = sErrors + "<LI>" + "Required Client UCC";

                    if (document.all("txtSegmentID").value.trim() == 0 && document.all("ChekOtherDepPleFlagUnSecurities").checked == false)
                        sErrors = sErrors + "<LI>" + "Required Segment ID";

                    if (document.all("txtTradingMemberID").value.trim() == "" && document.all("ChekOtherDepPleFlagUnSecurities").checked == false)
                        sErrors = sErrors + "<LI>" + "Required Trading Member ID";

                    if (document.all("txtCMBPID").value.trim() == "" && document.all("ChekOtherDepPleFlagUnSecurities").checked == false)
                        sErrors = sErrors + "<LI>" + "Required Other CM/BP ID/Counter CM BP ID";
                }

                if (document.all("ChekOtherDepPleFlagUnSecurities").checked == true) {
                    if (document.all("txtOtherDepositoryID").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "Required Other Depository ID";

                    if (document.all("txtOtherDepoClientCode").value.trim() == 0)
                        sErrors = sErrors + "<LI>" + "Required Other Depository Client Code";

                    if (document.all("txtClientUCC").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "Required Client UCC";
                    if (document.all("txtSegmentID").value.trim() == 0 )
                        sErrors = sErrors + "<LI>" + "Required Segment ID";
                    if (document.all("txtTradingMemberID").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "Required Trading Member ID";
                    if (document.all("txtCMBPID").value.trim() == "")
                        sErrors = sErrors + "<LI>" + "Required Other CM/BP ID/Counter CM BP ID";
                }
            }

            //Name -: Nauman shaikh| 01 / 10 / 2025 | CIRCULAR - margin obligation  end
		//----------------
			if(sErrors=="")
			{			
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";		
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				return true;
			}
			else
			{			
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				return false;			
			}				
		
		}
		
		function cmdSearchPledgeeDP_OnClick()
		{
			//cmdSearchPledgeeDP
			var retVal; 
			retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 			
			if(retVal)
			{
				document.all("txtPledgeeDepId").value=retVal.DPId ;
				document.all("txtPledgeeDPName").value=retVal.DPName;	
			}
			
		}
		function cmdSearchClient_OnClick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
			if (retVal != null)
			{					
					document.getElementById("txtClientId").value =	retVal.ClientId;			
					document.getElementById("txtClientName").value  = retVal.ShortName;			
					if(retVal.FaxIndemnity=="N")
						document.all("chkFax").checked=false;
					else
						document.all("chkFax").checked=true;
			}			
		}
		function cmdSearchPledgeInstNo_onclick()
		{
			var retVal; 
			var InstType="C";
			
			var oArg = null;
			var oArg = new Object();
			if(document.all("optNormal").checked == true)
				oArg.ClosureType = "N";
			else
				oArg.ClosureType = "U";
			oArg.InstType="C";
			//var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);			
			retVal = window.showModalDialog("FramePledgeInstruction.htm",oArg); 			
			
			//retVal = window.showModalDialog("FramePledgeInitiateInstr.htm"); 			
			
			/*if(retVal)
			{
				document.all("txtPledgeInstNo").value=retVal.INSTRUCTION_NO;
				document.all("txtPledgeeDepId").value=retVal.PLEDGEE_DP_ID ;
				document.all("txtPledgeeDPName").value=retVal.DP_DETAILS;	
				document.all("txtPledgeeClientId").value=retVal.PLEDGEE_CLIENT_ID;
				document.all("txtPledgeeClientName").value=retVal.PLEDGEE_DETAILS;	
				document.all("txtISINNo").value=retVal.ISIN ;
				document.all("txtISINShortName").value=retVal.ISIN_DETAILS;	
				document.all("txtPendingQty").value=retVal.PENDING_QTY;	
				document.all("txtAgreementNo").value=retVal.AGREEMENT_NO;	
				document.all("txtClosureDate").value=retVal.CLOSURE_DATE;
			}
			JAZZ	
			*/
			if(retVal) 
			{
				var NSDLDPId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
				
				
				if(retVal.DP_ID != NSDLDPId)
				{
					alert("Source Client is registered with other DP.");
					clearAll();
					return;
				}
				
				
				
				
				document.all("txtPledgeInstNo").value=retVal.INSTRUCTION_NO;
				document.all("txtPledgeeDepId").value=retVal.PLEDGOR_DP_ID ;
				document.all("txtPledgeeDPName").value=retVal.DP_DETAILS;	
				document.all("txtClientName").value=retVal.CLIENT_NAME ;
				/*
				document.all("txtPledgeeClientId").value=retVal.PLEDGOR_CLIENT_ID;
				document.all("txtClientId").value=retVal.CLIENT_ID;
				*/
				document.all("txtPledgeeClientId").value=retVal.PLEDGOR_CLIENT_ID;
				document.all("txtClientId").value=retVal.CLIENT_ID;
				
				
				document.all("txtExecutionDate").value=retVal.EXECUTION_DATE;
				document.all("txtPledgeInstNo").value=retVal.PLEDGE_NO;
				document.all("txtPledgeeClientName").value=retVal.PLEDGOR_CLIENT_NAME;	
				document.all("txtISINNo").value=retVal.ISIN ;
				document.all("txtISINShortName").value=retVal.ISIN_DETAILS;	
				//alert("PENDING_QTY:"+retVal.PENDING_QTY);
				document.all("txtPendingQty").value=retVal.PENDING_QTY;	
				document.all("txtQty").value=retVal.CLOSED_QTY;	
				document.all("txtPledgedQty").value=retVal.PLEDGE_QTY;	
				
                document.all("txtAgreementNo").value = retVal.AGREEMENT_NO;
                if (retVal.CLOSURE_DATE != "" && retVal.CLOSURE_DATE!=null)
                    document.all("txtClosureDate").value = retVal.CLOSURE_DATE;
                if (retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR != null && retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR != "")
                document.all("lstPledgeRepledgeInd").value = retVal.MARGIN_PLEDGE_REPLEDGE_INDICATOR;
                lstPledgeRepledgeInd_onchange();
                if (retVal.ORIGINAL_ORDER_REFERENCE != null && retVal.ORIGINAL_ORDER_REFERENCE != "")
                    document.all("txtOriginalOrderRefNo").value = retVal.ORIGINAL_ORDER_REFERENCE;
                if (retVal.CHANNEL_INDICATOR != '' && retVal.CHANNEL_INDICATOR != null)
                    document.all("lstChannelInd").value = retVal.CHANNEL_INDICATOR;
			
			}
		}
		function cmdSearchSlipNo_Onclick()		
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'K';
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 
					
			if (retVal != null)
			{			
				oRemark = document.all("txtRemarks") ; 		
				// undo comments when remark required flag is enabled 
				//if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  = retVal.SlipSeries +  retVal.SlipNo;
				
				document.all("txtExecutionDate").value=retVal.ExecutionDate;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				document.all("hdnInstCount").value=retVal.InstCount;
				document.all("hdnInstPunched").value=retVal.ActualInst;
				document.all("txtSlipNo").value=retVal.SlipNo;
				//document.all("txtClientId").value=retVal.ClientId;
				document.all("txtClientName").value=retVal.ShortName;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFax").checked=false;
				else
					document.all("chkFax").checked=true;
			}
			return;
		}
	function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors ";
		}
	}		
	function getSignatureClientId()
	{
		return document.all("txtClientId").value;
	}
	function body_onLoad()
	{
	
	if(document.all("cmdSaveCopy")!=null)
	{
		if(document.all("cmdSaveCopy").value !="Update")
			{
				document.all("cmdSaveCopy").accessKey="P";
			}
	}
	if(document.all("txtClientId").value.length==0)
	{
	
		document.all("SignatureFrame").style.display = "none";
		document.all("SignatureHead").style.display = "none";
	}
	else
	{
		if(document.all("divErrors").style.display == "none")
		try{
		getClientSignature('',document.all("txtClientId").value);
		}catch(e){}
	}
	
	try
	{
		document.all("cmdPrev").style.display =document.all("cmdNext").style.display;
	}
	catch(e)
	{
		document.all("cmdPrev").style.display = "none";		
	}
			
	try
	{
		document.all("tblSearchFilter").style.display =document.all("cmdNext").style.display;
		try
		{
			var instid =  document.all("txtInstrId").value;
			//alert(instid.substring(4,7));
			document.all("txtSearchBranchCode").value = instid.substring(4,7);
		}
		catch(e)
		{}
	}
	catch(e)
	{
		document.all("tblSearchFilter").style.display = "none";		
	}
    if (document.all("hdnClientMode").value != "VIEW" && document.all("hdnClientMode").value != "VIEW_REFRESH")
                lstPledgeRepledgeInd_onchange();

            if (document.all("optNormal").checked == true)
            {
            optNormal_click(); //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation  
            }
            loadCcMarketDetails();
            ChekOtherDepPleFlagUnSecurities_onchange();
            CcInfo_onchange('lstCcInfo', 'lstMarketType');
	}
    function lstPledgeRepledgeInd_onchange() {
        if (document.getElementById("lstPledgeRepledgeInd").value.trim() == "00") {
            //Clear all fields if already set in case of Normal pledge
            document.getElementById("txtOriginalOrderRefNo").value = "";
            document.getElementById("lstChannelInd").value = "0";
            //Disable all fields of Normal pledge
            document.getElementById("txtOriginalOrderRefNo").disabled = true;
            document.getElementById("lstChannelInd").disabled = true;
        } else {
            document.getElementById("txtOriginalOrderRefNo").disabled = false;
            document.getElementById("lstChannelInd").disabled = false;
        }
    }
            //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation
            function loadCcMarketDetails() {

                //alert(selectedCC);

                CacheCmBpCcDetails();

                populateCcInfo('lstCcInfo', 'lstMarketType');
                
                if (selectedCC != null) {
                    document.all("lstCcInfo").value = selectedCC;
                    CcInfo_onchange('lstCcInfo', 'lstMarketType');
                }

                if (selectedMarket != null)
                    document.all("lstMarketType").value = selectedMarket;
            }


            function cmdSearchSettlementNo_Onclick() {
                var CCId;
                var MarketType;
                var DeadLineDate;
                var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                CCId = document.all("lstCcInfo").value;
                MarketType = document.all("lstMarketType").value;

              
                if (MarketType == "") {
                    alert("Please Select Market Type ");
                }
                else {
                    var retVal;

                    retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid=" + CCId + "&markettype=" + MarketType + "&deadlinedate=" + DeadLineDate);

                    if (retVal == null)
                        return;
                    document.all("txtSettlementNumber").value = retVal.SettlementNo;
                      document.all("lblDeadLineDate").innerHTML = "[" + retVal.DeadLineDate + "]";

                }
            }

            function drpAutoPledgeflgUnpaidSec_onchange() {

                if (document.all("drpAutoPledgeflgUnpaidSec").value.trim() == "2")
                {
                    document.all("tdccid").style.display = "inline";
                    document.all("tdlstCcInfo").style.display = "inline";
                    document.all("trMarginSecond").style.display = "inline";
                    document.all("trMarginThird").style.display = "inline";
                    document.all("trMarginFourth").style.display = "inline";
                    //document.all("trMarginfifth").style.display = "inline";
                    document.all("trMarginsix").style.display = "inline";
                    //document.all("trMarginseven").style.display = "inline";
                }

                else  {
                    document.all("tdccid").style.display = "none";
                    document.all("tdlstCcInfo").style.display = "none";
                    document.all("trMarginSecond").style.display = "none";
                    document.all("trMarginThird").style.display = "none";
                    document.all("trMarginFourth").style.display = "none";
                    //document.all("trMarginfifth").style.display = "none";
                    document.all("trMarginsix").style.display = "none";
                    //document.all("trMarginseven").style.display = "none";
                }
                
            }

            function ChekOtherDepPleFlagUnSecurities_onchange() {
                if (document.all("ChekOtherDepPleFlagUnSecurities").checked == true)
                {
                    document.all("txtOtherDepositoryID").disabled = false;
                    
                    document.all("txtOtherDepoClientCode").disabled = false;
                    document.all("txtOtherSetteDet").disabled = false;
                }
                if (document.all("ChekOtherDepPleFlagUnSecurities").checked == false)
                {
                    document.all("txtOtherDepositoryID").disabled = true;
                    
                    document.all("txtOtherDepoClientCode").disabled = true;
                    document.all("txtOtherDepositoryID").value = "";
                    document.all("txtOtherDepoClientCode").value = "";
                    document.all("txtOtherSetteDet").disabled = true;
                    document.all("txtOtherSetteDet").value = "";
                }
            }


            
            //Name -: Nauman shaikh| 30 / 09 / 2025 | CIRCULAR - margin obligation end


		</script>
	    <style type="text/css">
            .auto-style1 {
                height: 28px;
            }
        </style>
	</HEAD>
	<body onload="addhandlers(document.all); InitializeMenuArea();body_onLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"
			tabIndex="-1"><asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px" tabIndex="-1"></asp:label><input id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeClosure"
				name="hdnHelpFileName">
			<TABLE width="80%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%" tabIndex="-1">
								<TBODY>
									<TR>
										<TD colSpan="4">
											<DIV class="pagetitle" id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px"
												align="left" runat="server" ms_positioning="FlowLayout" tabIndex="-1">Pledge&nbsp;Closure&nbsp;Instruction 
												[911]</DIV>
											<INPUT id="hdnSessionUserId" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1">
										</TD>
									</TR>
									<TR>
										<TD colSpan="4">Closure Type <INPUT id="optNormal" type="radio" CHECKED value="optNormal" onclick="optNormal_click(this);"
												name="optClosureType" runat="server">&nbsp;Normal <INPUT id="optUnilateral" type="radio" value="optUnilateral" name="optClosureType" onclick="optUnilateral_click(this);"
												runat="server">&nbsp;Unilateral</TD>
					</td>
				</TR>
				<tr>
					<td width="20%">
						<P>Slip Number</P>
					</td>
					<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 70px; HEIGHT: 20px" tabIndex="1"
							maxLength="8" size="6" name="txtSlipSeries" runat="server">&nbsp;<INPUT class="InputText" id="txtSlipNo" style="WIDTH: 121px; HEIGHT: 20px" tabIndex="1"
							maxLength="16" size="17" name="txtSlipNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
							tabIndex="2" runat="server" value="Save">...</BUTTON></td>
					<td width="20%">Instr Sr No</td>
					<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="3"
							maxLength="5" size="8" name="txtSlipSrNo" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
							runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
							runat="server">
					</td>
				</tr>
				<TR>
					<TD width="20%">Instruction No</TD>
					<TD width="30%"><INPUT class="InputText" id="txtInstructionNo" style="HEIGHT: 20px" tabIndex="-1" readOnly
							maxLength="5" size="15" name="txtInstructionNo" runat="server"></TD>
					<TD width="20%"><asp:label id="lblInstruction" runat="server">Instruction Id</asp:label>&nbsp;</TD>
					<TD width="30%"><INPUT class="InputText" id="txtInstrId" style="WIDTH: 105px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="14" size="8" name="txtInstrId" runat="server"></TD>
				</TR>
				<TR>
					<TD width="20%">Pledge&nbsp;No</TD>
					<TD width="30%"><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="3"
							onchange="GET_DECRIPTION_FOR_CODE('PLEDGE911','PLEDGE911',this.value + ',' + (document.all('optNormal').checked ? 'N': 'U') ,'txtPledgeInstNo,txtPledgeeDepId,txtPledgeeDPName,txtPledgeeClientId,txtClientId,txtPledgeInstNo,txtPledgeeClientName,txtISINNo,txtISINShortName,txtPendingQty,txtQty,txtPledgedQty,txtAgreementNo,txtClosureDate,txtClientName,txtExecutionDate,txtOriginalOrderRefNo,lstPledgeRepledgeInd,lstChannelInd');"
							maxLength="14" name="txtPledgeInstNo" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeInstNo" style="WIDTH: 20px; HEIGHT: 20px"
							onclick="cmdSearchPledgeInstNo_onclick(); NumberstoWords('txtPledgedQty', 'NumerWords');" tabIndex="4" name="cmdSearchPledgeInstNo" runat="server" value="Save">...</BUTTON></TD>
					<TD width="20%">Business Date</TD>
					<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="10" size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" disabled></TD>
				</TR>
				<TR id="InstrDtls" style="DISPLAY: none" runat="server">
					<TD width="20%">Instruction Status</TD>
					<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 138px; HEIGHT: 20px" tabIndex="-1"
							readOnly size="17" name="Text1" runat="server"></TD>
					<TD width="20%"></TD>
					<TD width="30%"></TD>
				</TR>
				<TR>
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
						Id&nbsp;</TD>
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="5"
							readOnly maxLength="8" name="txtClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdSearchClient_OnClick();" tabIndex="6" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
						colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
							maxLength="0" size="35" name="txtClientName" runat="server" Width="271" Height="20"></TD>
				</TR>
				<TR>
					<TD><STRONG>Other Client&nbsp;Details</STRONG></TD>
					<TD></TD>
					<TD colSpan="2"></TD>
				</TR>
				<TR>
					<TD>DP Id</TD>
					<TD><INPUT class="InputText" id="txtPledgeeDepId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" name="txtPledgeeDepId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeeDP" style="WIDTH: 20px; HEIGHT: 20px" disabled
							onclick="cmdSearchPledgeeDP_OnClick();" tabIndex="-1" name="cmdSearchPledgeeDP" runat="server" value="Save">...</BUTTON></TD>
					<TD colSpan="2"><INPUT class="InputText" id="txtPledgeeDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
							maxLength="0" size="35" name="txtPledgeeDPName" runat="server" Width="271" Height="20"></TD>
				</TR>
				<TR>
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
						Id</TD>
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgeeClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="8" name="txtPledgeeClientId" runat="server" Width="137" Height="20">&nbsp;</TD>
					<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
						colSpan="2"><INPUT class="InputText" id="txtPledgeeClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
							maxLength="0" size="35" name="txtPledgeeClientName" runat="server" Width="271" Height="20"></TD>
				</TR>
				<TR>
					<TD>ISIN</TD>
					<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="12" onchange="clearISINName();" name="txtISINNo" runat="server"
							Width="134" Height="20">&nbsp;</TD>
					<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
							size="35" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
				</TR>
				<TR>
					<TD>Pledge&nbsp;Qty</TD>
					<TD><INPUT class="InputText" id="txtPledgedQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="15" name="txtPledgedQty" runat="server" Width="134" Height="20"></TD>
					<td colspan="2"><span id="NumerWords"></span></td>
				</TR>
				<TR>
					<TD>Pending&nbsp;Qty</TD>
					<TD><INPUT class="InputText" id="txtPendingQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="16" name="txtPendingQty" runat="server" Width="134" Height="20">&nbsp;</TD>
					<TD>Closure&nbsp;Date</TD>
					<TD><INPUT class="InputText" id="txtClosureDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtClosureDate" runat="server"></TD>
				</TR>
				<TR>
					<TD>Close&nbsp;Qty</TD>
					<TD><INPUT class="InputText" id="txtQty" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="6" maxLength="16"
							name="txtQty" runat="server" Width="134" Height="20">&nbsp;</TD>
					<TD>Execution Date</TD>
					<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="8"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
				</TR>
				<TR>
					<TD>Agreement No</TD>
					<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
							readOnly maxLength="20" name="txtAgreementNo" runat="server" Width="134" Height="20">&nbsp;</TD>
                    <TD>Original Order Ref. No.</TD>
                <TD>
                    <input class="InputText" id="txtOriginalOrderRefNo" style="width: 144px; height: 20px" tabindex="15"
                        maxlength="14" size="18" name="txtOriginalOrderRefNo" runat="server" width="134" height="20"></TD>
            </TR>
            <TR>
                <TD>Margin Pledge/Re-pledge Ind.</TD>
                <TD>
                    <select id="lstPledgeRepledgeInd" onchange="lstPledgeRepledgeInd_onchange()" style="width: 145px" tabindex="7" name="lstPledgeRepledgeInd" runat="server">
                        <option value="" selected>--Select--</option>
                        <option value="00">Normal Pledge</option>
                        <option value="01">Margin Pledge</option>
                        <option value="02">Margin Re-pledge (TM – CM) </option>
                        <option value="03">Margin Re-Pledge (CM – CC) </option>
                    </select>
                    <input style="width: 8px; height: 22px" id="hdnClientMode" size="1" type="hidden" name="hdnClientMode"
								runat="server">
                </TD>
                <TD>Channel Indicator </TD>
                <TD>
                    <select id="lstChannelInd" style="width: 145px" tabindex="7" name="lstChannelInd" runat="server">
                        <option value="0" selected>--Select--</option>
                        <option value="23">CMS</option>
                    </select></TD>
				</TR>
				<TR id="BORej" style="DISPLAY: none" runat="server">
					<TD>Rejected Reason
					</TD>
					<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="7" name="txtBORejReason"
							cols="48" runat="server">										</TEXTAREA></TD>
				</TR>
				<TR id="DPMRej1" style="DISPLAY: none" runat="server">
					<TD>Rejected Reason 1</TD>
					<TD colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled
							tabIndex="-1" name="txtDPMRejReason1" runat="server"></TD>
				</TR>
				<TR>
					<TD>Remarks</TD>
					<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="7"
							size="59" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
				</TR>
                <%-- Name -: Nauman shaikh| 30/09/2025|CIRCULAR-margin obligation  --%>
                <TR id="trMarginFirst">
                        <TD>Auto Pledge Flag /Cuspa/EPI/Redemption Flag</TD>
                        <TD colSpan="1"><select id="drpAutoPledgeflgUnpaidSec" onchange="drpAutoPledgeflgUnpaidSec_onchange()" style="width: 150px" tabindex="7" name="drpAutoPledgeflgUnpaidSec" runat="server">
                        <option value="0" selected>--Select--</option>
                        <option value="1">NO</option>
                        <option value="2">YES</option>
                        
                        </select></TD>

                        <TD width="20%" id="tdccid">CC Id</TD>
                        <TD colSpan="2" id="tdlstCcInfo"><SELECT style="WIDTH: 292px" id="lstCcInfo" tabIndex="0" onchange="CcInfo_onchange(this.id,'lstMarketType');"
                        name="lstCcInfo" runat="server">
                        <option selected value="0">- Select CC Details -</option>
                        </SELECT></td>


                </TR>
                <tr id="trMarginSecond">
                        <td>Other CM/BP ID/Counter CM BP ID</td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCMBPID" class="InputText" tabIndex="-1" name="txtCMBPID" MaxLength="8" runat="server">
                        </td>
                        <td>Exchange ID  </td>
                                        
                        <td>  <SELECT id="lstExchangeID" style="WIDTH: 145px" tabIndex="7" name="txtExchangeID"  runat="server">
                        <OPTION value="0" selected>--Select--</OPTION>											
                        <OPTION value="01">NSE</OPTION>
                        <OPTION value="02">BSE</OPTION>
                        <OPTION value="03">MSEI</OPTION>
                        <OPTION value="04">NCDEX</OPTION>
                        <OPTION value="05">MCX</OPTION>
                        <OPTION value="06">ICEX</OPTION>
                        </SELECT>
                        </td>
                </tr>

                <tr id="trMarginThird">
                        <td class="auto-style1">Market Type  </td>
                        <TD class="auto-style1"><SELECT style="WIDTH: 166px" id="lstMarketType" name="lstMarketType" runat="server">
                        <option selected value="0">--Select Market Type---</option>
                        </SELECT>
                        </td>
                        <td class="auto-style1">Settlement Number</td>
                        <td class="auto-style1"> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtSettlementNumber" class="InputText" tabIndex="-1" name="txtSettlementNumber" MaxLength="7" runat="server"><BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSettlementNo" class="InputButton"
                        onclick="cmdSearchSettlementNo_Onclick();" runat="server">...</BUTTON>
                            <DIV style="WIDTH: 212px; DISPLAY: inline; HEIGHT: 15px" id="lblDeadLineDate" runat="server"
															ms_positioning="FlowLayout"></DIV>
                        </td>                                         
                </tr>

                <tr id="trMarginFourth">
                                  
                       <td>Segment ID  </td>
                                    <td><SELECT id="txtSegmentID" style="WIDTH: 145px" tabIndex="7" name="txtSegmentID"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="01">Cash Market</OPTION>
                                        <OPTION value="02">Futures and Options Physical</OPTION>
                                        <OPTION value="03">SLB</OPTION>
                                        <OPTION value="04">OFS</OPTION>
                                        <OPTION value="05">Debt</OPTION>
                                        <OPTION value="06">Auction Cash, SLB, FO</OPTION>	
                                         <OPTION value="07">SME</OPTION>	
										</SELECT> 
                        </td>
                        <TD width="20%">Early Pay-in Flag</TD>
                        <TD colSpan="2"><SELECT id="lstBlockIndicator" runat="server" NAME="lstBlockIndicator" style="WIDTH: 200px">
                        <option value="1">Block with Early Pay-in</option>
                        </SELECT></td>
                                          
                </tr>
                <tr id="trMarginsix">

                        <td>Client UCC  </td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientUCC" class="InputText" tabIndex="-1" name="txtClientUCC" MaxLength="11" runat="server">
                        </td>

                        <td>Trading Member ID</td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtTradingMemberID" class="InputText" tabIndex="-1" name="txtTradingMemberID" MaxLength="16" runat="server">
                        </td>

                  
                </tr>

                <tr id="trMarginfifth">
                        <td colSpan="2">
                            <INPUT id="ChekOtherDepPleFlagUnSecurities"  tabIndex="7" type="checkbox"  name="ChekOtherDepPleFlagUnSecurities" onclick="ChekOtherDepPleFlagUnSecurities_onchange()"
							runat="server" Width="68">&nbsp;Other Depository Flag for Unpaid Securities
                        </td>
                                   
                     <td>Other Settlement Details </td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtOtherSetteDet" class="InputText" tabIndex="-1" name="txtOtherSetteDet" MaxLength="13" runat="server">
                                       
                                    </td>          

                </tr>
                                      
                <tr id="trMarginseven">
                        <td>Other Depository ID</td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtOtherDepositoryID" class="InputText" tabIndex="-1" name="txtOtherClientCode" disabled MaxLength="16" runat="server">
                       
                        </td>

                        <td>Other Depository Client Code</td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtOtherDepoClientCode" class="InputText" tabIndex="-1" name="txtOtherDepoClientCode" disabled MaxLength="16" runat="server">
                        </td>
                                           
                </tr>

                 <%--Name -: Nauman shaikh| 30/09/2025|CIRCULAR-margin obligation  --%>

				<TR>
					<TD><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
							name="Hidden1" runat="server">&nbsp; <INPUT id="hdnClientId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</TD>
					<TD><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
							runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
							name="hdnRejectionCode" runat="server"><INPUT id="Hidden1" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server">&nbsp;&nbsp;<INPUT id="hdnPledgeQuantity" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
							name="hdnPledgeQuantity" runat="server"></TD>
					<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="7" type="checkbox" CHECKED name="chkBillable"
							runat="server" Width="68">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" runat="server"
							Width="108">&nbsp;FAX Indemnity</TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4">
						<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
							<TR>
								<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
										tabIndex="18" maxLength="1" size="1" value="B" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" tabIndex="19"
										readOnly maxLength="3" size="1" value="911" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
										tabIndex="20" maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
										tabIndex="21" maxLength="7" name="Text2" runat="server"></TD>
							</TR>
						</TABLE>
				<TR>
					<TD style="HEIGHT: 15px" align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
							onclick="return cmdSetRejectionReason_onclick();" tabIndex="8" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick="RejectInst();"
							tabIndex="8" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="return CancelInst();"
							tabIndex="8" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
							onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server" tabIndex="8"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey=","
							onclick="cmdPrev_Click();" tabIndex="8" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNext_Click()"
							type="submit" value="Next" name="cmdNext" runat="server" accessKey="." tabIndex="8">
						<asp:button id="cmdReloadValues" tabIndex="8" runat="server" Width="80px" Height="20px" CssClass="inputButton"
							Text="Reset" BorderStyle="Groove" accessKey="R"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
							value="New" name="cmdNew" runat="server" accessKey="N" tabIndex="8"> <INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
							type="submit" value="Save" name="cmdOnlySave" runat="server" accessKey="S" tabIndex="8">
						<INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
							tabIndex="8" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"
							accessKey="W"> <INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" onclick="return(validateForm());"
							tabIndex="9" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails" runat="server" accessKey="P"><INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" value="Clear"
							tabIndex="10" type="submit" runat="server" accessKey="C" NAME="cmdClear">
						<asp:button id="cmdBack" tabIndex="22" runat="server" Width="80px" Height="20px" CssClass="inputButton"
							Text="Back" BorderStyle="Groove" Visible="False" accessKey="B"></asp:button></TD>
				</TR>
			</TABLE>
			<table width="100%" tabIndex="-1">
				<TR id="SignatureHead">
					<TD class="pagetitle" align="left" colSpan="4">Client Signature</TD>
				</TR>
				<TR id="SignatureFrame">
					<TD align="left" colSpan="4"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 52.96%; HEIGHT: 269px"></IFRAME>
					</TD>
				</TR>
			</table>
			</FORM></TD></TR></TBODY></TABLE>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 620px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 620px"
			runat="server"></SPAN></div>
	</body>
</HTML>

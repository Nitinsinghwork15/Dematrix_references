<%@ Page language="c#" Codebehind="INST_PledgeInvocation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_PledgeInvocation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Invocation</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
        <SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<script>
            var remarkRequiredFlag;
            var selectedExchange;
            var selectedMarket;
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="L";
			
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
			return retStr ;
			
		}
		function cmdRejReason_onclick()
		{	
			var oArg = new Object();		 
			oArg.InstType = 4;
			var retVal = window.showModalDialog("FrameDPMRejectionReason.htm",oArg);				
			if (retVal != null)
			{
				if (event.srcElement.id == "cmdRejReason1")
				{
					document.all("hdnRejReason1").value = retVal.REJECTION_REASON_SUBTYPE;				
					document.all("txtRejReason1").value=retVal.DESCRIPTION;
					document.all("txtRejReason1").title= retVal.DESCRIPTION;
					
				}
				if (event.srcElement.id == "cmdRejReason2")
				{
					document.all("hdnRejReason2").value = retVal.REJECTION_REASON_SUBTYPE;
					document.all("txtRejReason2").value=retVal.DESCRIPTION;
					document.all("txtRejReason2").title= retVal.DESCRIPTION;
					
				}
				if (event.srcElement.id == "cmdRejReason3")
				{
					document.all("hdnRejReason3").value = retVal.REJECTION_REASON_SUBTYPE;
					document.all("txtRejReason3").value=retVal.DESCRIPTION;
					document.all("txtRejReason3").title= retVal.DESCRIPTION;
				}
				if (event.srcElement.id == "cmdRejReason4")
				{
					document.all("hdnRejReason4").value = retVal.REJECTION_REASON_SUBTYPE;
					document.all("txtRejReason4").value=retVal.DESCRIPTION;
					document.all("txtRejReason4").title= retVal.DESCRIPTION;
				}
				
			}
		}
		
		function optReject_onclick()
		{
				
			document.all("txtRejReason1").readOnly  = false ;
			document.all("txtRejReason2").readOnly  = false ;
			document.all("txtRejReason3").readOnly  = false ;
			document.all("txtRejReason4").readOnly  = false ;
			
			/*
			document.all("txtRejReason1").style.display = "inline";
			document.all("txtRejReason2").style.display = "inline";
			document.all("txtRejReason3").style.display = "inline";
			document.all("txtRejReason4").style.display = "inline";
			*/
			document.all("cmdRejReason1").disabled = false ;				
			document.all("cmdRejReason2").disabled = false ;
			document.all("cmdRejReason3").disabled = false ;			
			document.all("cmdRejReason4").disabled = false ;
			
		}
		function optAccept_onclick()
		{
			if(document.all("txtRejReason1").value != "" ||
				document.all("txtRejReason2").value    != "" ||
				document.all("txtRejReason3").value    != "" ||
				document.all("txtRejReason4").value    != "" ||				
				document.all("hdnRejReason1").value    != "" ||
				document.all("hdnRejReason2").value    != "" ||
				document.all("hdnRejReason3").value    != "" ||
				document.all("hdnRejReason4").value    != ""  )
				{
					if (confirm("Clear rejection reason(s)"))
					{
						document.all("txtRejReason1").value  = "";
						document.all("txtRejReason2").value  = "";
						document.all("txtRejReason3").value  = "";
						document.all("txtRejReason4").value  = "";				
						
						document.all("txtRejReason1").readOnly  = true ;
						document.all("txtRejReason2").readOnly  = true ;
						document.all("txtRejReason3").readOnly  = true ;
						document.all("txtRejReason4").readOnly  = true ;
						
						document.all("cmdRejReason1").disabled = true ;				
						document.all("cmdRejReason2").disabled = true ;
						document.all("cmdRejReason3").disabled = true ;			
						document.all("cmdRejReason4").disabled = true ;
						
						document.all("hdnRejReason1").value  = "" ;
						document.all("hdnRejReason2").value  = "" ;
						document.all("hdnRejReason3").value  = "" ;
						document.all("hdnRejReason4").value  = ""; 				
					}
					else 
					{
						document.all("optReject").checked = true;
						//document.all("optReject").onclick();				
					}	
				}
				else
				{
					document.all("txtRejReason1").readOnly  = true ;
					document.all("txtRejReason2").readOnly  = true ;
					document.all("txtRejReason3").readOnly  = true ;
					document.all("txtRejReason4").readOnly  = true ;
					
					document.all("cmdRejReason1").disabled = true ;		
					document.all("cmdRejReason2").disabled = true ;
					document.all("cmdRejReason3").disabled = true ;			
					document.all("cmdRejReason4").disabled = true ;
				}
				
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (
					e.name == "txtSlipSrNo" 
					|| e.name == "txtSlipNo"
					|| e.name == "txtPledgeInstNo"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtBusinessDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtSlipSeries"
						) 
				{
					e.onkeypress = new Function ("eventHandler('SLIP')");	
				}       
				else if (e.name == "txtQty") 
				{
				    e.onkeypress = new Function("eventHandler('QUANTITY')");
				    e.onkeyup = new Function("NumberstoWords('txtQty','NumerWords');");
				}
				else if (e.name == "txtRemarks")
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			NumberstoWords('txtQty', 'NumerWords');
			return true;
		}
		function ClearDetails()
		{
			document.all("txtInstId").value = "";
			document.all("txtSlipSeries").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtSlipSrNo").value = "1";
			document.all("txtPledgeInstNo").value = "";
			document.all("txtCounterNo").value = "";
			document.all("txtQty").value = "";
			document.all("NumerWords").innerHTML = "";
			document.all("txtRemarks").value = "";
			
			document.all("cmdSetRejectionReason").style.display="none";
			document.all("cmdReject").style.display="none";
			document.all("cmdCancel").style.display="none";
			document.all("cmdRelease").style.display="none";
			document.all("cmdUpdate").style.display="none";
			document.all("cmdSaveCopy").style.display="inline";
			
			document.all("divErrors").innerHTML = "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("lblMessage").text="";
			if(document.all("cmdNew"))
				document.all("cmdNew").style.display="inline";
		}
		function cmdSearchSlipNo_Onclick()
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'L';
			retVal = window.showModalDialog("FrameInwardSlipsHelpList.htm",oArg); 
			 
			if (retVal != null)
			{
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				oRemark.value  =  retVal.SlipSeries + retVal.SlipNo;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("txtSlipNo").value=retVal.SlipNo;
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				//document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				//document.all("txtClientName").value=retVal.FirstHolderName;
				//if(retVal.FaxIndemnity=="N")
				//	document.all("chkFAX").checked=false;
				//else
				//	document.all("chkFAX").checked=true;
			}
			return;
		}
		function cmdSearchPledgeInstNo_onclick()
		{	
			var oArg = new Object();		 
			oArg.BO_STATUS = "";
			oArg.DPM_STATUS = "21";						
			var retVal = window.showModalDialog("FramePledgeInitiateInstr.htm",oArg);				
			if (retVal != null)
			{			
				//retVal.PLEDGE_VALUATION 
				//--document.all("txtAgreementNo").value  = retVal.AGREEMENT_NO    ;
				//--document.all("txtBusinessDate").value  = retVal.BUSINESS_DATE ;
				
				//document.all("txtInstId").value  = retVal.INST_ID
				//--document.all("txtPledgorClientId").value  = retVal.CLIENT_ID;
				//document.all("txtClientName").value  = retVal.CLIENT_DETAILS
				// Michel - pushpi execution date not from database
				//document.all("txtExecutionDate").value  = retVal.EXECUTION_DATE 
				//--document.all("txtISINNo").value  = retVal.ISIN ;
				//--document.all("txtISINShortName").value  = retVal.ISIN_DETAILS ;
				document.all("txtQty").value  = retVal.PLEDGE_QTY ;
				//--document.all("txtPledgeValue").value  = retVal.PLEDGE_VALUATION ;
				
				//--document.all("txtPledgeInstNo") .value  = retVal.INSTRUCTION_NO
				//document.all("txtInstNumber") .value  = retVal.INSTRUCTION_NO	
				//--document.all("txtClientId").value  = retVal.PLEDGEE_CLIENT_ID 
				//--document.all("txtPledgorClientName").value  = retVal.CLIENT_DETAILS 
				
				//--document.all("txtPledgorDPId").value  = retVal.PLEDGEE_DP_ID 				
				//--document.all("txtPledgorDPName").value  = retVal.DP_DETAILS 				
				
				//--document.all("txtRejReason1").value  = "";
				//--document.all("txtRejReason2").value  = "";
				//--document.all("txtRejReason3").value  = "";
				//--document.all("txtRejReason4").value  = "";
				
				//--document.all("hdnRejReason1").value  = retVal.REJECT_REASON_CODE_1 ;
				//--document.all("hdnRejReason2").value  = retVal.REJECT_REASON_CODE_2 ;
				//--document.all("hdnRejReason3").value  = retVal.REJECT_REASON_CODE_3	;		
				//--document.all("hdnRejReason4").value  = retVal.REJECT_REASON_CODE_4 	;
				//alert(retVal.LAST_MODIFIED_ON);
				//--document.all("hdnClientTimeStamp").value =	retVal.LAST_MODIFIED_ON  ;
																		
				document.all("txtRemarks").value  = retVal.REMARKS ; 
				//document.all("txtSlipNo").value  = retVal.SLIP_NO ; 
				//document.all("txtSlipSrNo").value  = retVal.SLIP_SR_NO; 
				//--document.all("txtExpiryDate").value =  retVal.EXPIRY_DATE;			
				//--if(retVal.TRANS_TYPE =="P")
					//--document.all("optPledge").checked = true  ;
				//--else if (retVal.TRANS_TYPE =="H")
					//--document.all("optHypothication").checked  = true ;
			}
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
				document.all("s1").innerText="Hide Errors";
			}
		}
		function validateForm()
		{
			var sErrors="";
			var sSlipSeries = document.all("txtSlipSeries").value.toString();
			//Slip No
			var sSlipNo = document.all("txtSlipNo").value.toString();
			if(sSlipNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Slip No not specified";
			var sSlipSrNo = document.all("txtSlipSrNo").value.toString();
			if(sSlipSrNo .length == 0)
				sErrors = sErrors  +"<LI>" + "Inst Sr No not specified";
			var sPledgeInstNo = document.all("txtPledgeInstNo").value.toString();
			if(sPledgeInstNo.length == 0)
				sErrors = sErrors  +"<LI>" + "Pledge No not specified";
			var sQty = document.all("txtQty").value.toString();
			
			if(sQty.length == 0)
				sErrors = sErrors  +"<LI>" + "Quantity not specified";
			else
			{
				if(!ValidateQuantity(document.all("txtQty").value))
				return false;
			}
            //Name -: Nauman shaikh| 01 / 10 / 2025 | CIRCULAR - margin obligation  

            if (document.all("drpAutoPledgeflgUnpaidSec").value.trim() == "2") {

                if (document.all("lstExchangeInfo").value.trim() == "-1" )
                    sErrors = sErrors + "<LI>" + "Required Exchange ID";

                if (document.all("lstMarketType").value.trim() == "-1")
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
                if (document.all("txtSegmentID").value.trim() == 0)
                    sErrors = sErrors + "<LI>" + "Required Segment ID";
                if (document.all("txtTradingMemberID").value.trim() == "")
                    sErrors = sErrors + "<LI>" + "Required Trading Member ID";
                if (document.all("txtCMBPID").value.trim() == "")
                    sErrors = sErrors + "<LI>" + "Required Other CM/BP ID/Counter CM BP ID";
                if (document.all("txtOtherSetteDet").value.trim() == "")
                    sErrors = sErrors + "<LI>" + "Required Other Settlement Details";
            }

            //Name -: Nauman shaikh| 01 / 10 / 2025 | CIRCULAR - margin obligation  END
			
			if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
			{
				var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
				if(RetVal==false)
					return false;
			}	
			if (remarkRequiredFlag== "Y" && document.all("txtRemarks").value=="")				
				document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;

			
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
		function cmdSetRejectionReason_onclick()
		{	
			var rejectionReasonCode ; 		
			var retVal ; 				
			var currInstId =  document.all("txtInstId").value;
			//var instCode = currInstId.substring(0,1);
			//alert("Inst Code Is:"+instCode);
			var instCode="L";
			rejReasonCode  = document.all("hdnRejectionCode").value ;
			
			var oArg = new Object();		 
			oArg.rejReasonCode  = rejReasonCode ;				
			oArg.InstructionCode  = instCode;
			var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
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
				var InstId =  document.all("txtInstId").value;
				
				//var RejReasonCode= document.all("hdnRejectionCode").value;
				//var RejReasonCode=16;
				/*if(document.all("hdnRejectionCode").value == "0")
				{
					alert ("Please select rejection reason ");
					return false;		 
				}*/				
				var RejReasonCode= document.all("hdnRejectionCode").value;
				var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
				var InstCode="L";
				//alert(11);
				//ClientTimeStamp = "2006-06-15";
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
				
					var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode="+InstCode+"&InstId="+InstId+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
					//var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode=K&InstId=A00K0000000009&ClientTime=2006-06-15T14:19:46.2970000+05:30&RejReasonCode=16;  
					//var sURL = "INST_Search.aspx?OP_ID=Cancel&InstCode=K&InstId=A00K0000000009&ClientTime=2006/06/15&RejReasonCode=16";  
					//alert(44);
					//alert("sURL: "+ sURL);
					
					objHTTP.Open('POST',sURL,false)
					objHTTP.Send();
					var szReply = objHTTP.ResponseText;		
					//alert("szReply:"+szReply);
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
						//return cmdNext_Click();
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

		function RejectInst()
		{

			try
			{
				
				var InstId =  document.all("txtInstId").value;
				//var RejReasonCode= document.all("hdnRejectionCode").value;
				//var RejReasonCode=16;
				if(document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value == "")
				{
					alert ("Please select rejection reason ");
					return false;		 
				}				
				var RejReasonCode= document.all("hdnRejectionCode").value;
				var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
				var InstCode="L";
				/*
				alert(11);
				alert("ClientTimeStamp :"+ClientTimeStamp );
				alert("InstCode :"+InstCode );
				alert("RejReasonCode :"+RejReasonCode );
				alert("InstId :"+InstId );
				*/
					var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
					var sURL = "INST_Search.aspx?OP_ID=Reject&InstCode="+InstCode+"&InstId="+InstId+"&ClientTime="+ClientTimeStamp+"&RejReasonCode="+RejReasonCode;  
					//alert(22);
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
						//return cmdNext_Click();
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

			function ReleaseInst()
			{
				
				//alert("hdnHasWarnings: "+document.all("hdnHasWarnings").value);
				
					try
					{
					//var instid =  document.all("txtInstId").value;
					//var last_mod = document.all("hdnLastModifiedOn").value;
					//ReleaseInstruction(instcode,instid,last_mod);
					// document.all("cmdRelease").disabled=true;
					//return false; commented
					
			
					var InstId =  document.all("txtInstId").value;
					var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
					var InstCode="L";
					var sInstId="";
					sInstId = InstId+'$'+ClientTimeStamp;
				
					var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
					//var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode.trim()+"&InstId="+InstId.trim()+"&ClientTime="+ClientTimeStamp;  
					var sURL = "INST_Search.aspx?OP_ID=Release&InstCode="+InstCode+"&sInstId="+sInstId;  
								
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
					//alert("szReply: "+szReply);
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
						//return cmdNext_Click();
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


            //Name -: Nauman shaikh| 07/10/2025| CIRCULAR - margin obligation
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

                if (document.all("drpAutoPledgeflgUnpaidSec").value.trim() == "2") {
                    document.all("tdccid").style.display = "inline";
                    document.all("tdlstCcInfo").style.display = "inline";
                    document.all("trMarginSecond").style.display = "inline";
                    document.all("trMarginThird").style.display = "inline";
                    document.all("trMarginFourth").style.display = "inline";
                    //document.all("trMarginfifth").style.display = "inline";
                    document.all("trMarginsix").style.display = "inline";
                    //document.all("trMarginseven").style.display = "inline";
                }

                else {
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
                if (document.all("ChekOtherDepPleFlagUnSecurities").checked == true) {
                    document.all("txtOtherDepositoryID").disabled = false;
                    document.all("txtOtherDepoClientCode").disabled = false;
                    document.all("txtOtherSetteDet").disabled = false;
                }
                if (document.all("ChekOtherDepPleFlagUnSecurities").checked == false) {
                    document.all("txtOtherDepositoryID").disabled = true;
                    document.all("txtOtherDepoClientCode").disabled = true;
                    document.all("txtOtherDepositoryID").value = "";
                    document.all("txtOtherDepoClientCode").value = "";
                    document.all("txtOtherSetteDet").disabled = true;
                    document.all("txtOtherSetteDet").value = "";
                }
            }
           
            function body_onload() {

                InitializeMenuArea();
                addhandlers(document.all);
                ChekOtherDepPleFlagUnSecurities_onchange();
                CacheCmBpCcDetails();
                populateCcInfo('lstExchangeInfo', 'lstMarketType');

                lstExchangeInfo_onchange('lstExchangeInfo', 'lstMarketType');
                
                if (selectedExchange != null) {
                    document.all("lstExchangeInfo").value = selectedExchange;
                    lstExchangeInfo_onchange('lstExchangeInfo', 'lstMarketType');
                }

                if (selectedMarket != null)
                    document.all("lstMarketType").value = selectedMarket;

            }

            function cmdSearchSettlement_onClick() {
                var retVal;
                var oArg = new Object();
                if (document.all("lstMarketType").value == -1) {
                    alert("Please Select Market Type");
                    return;
                }

                    oArg.EarMrkDate = document.all("txtBusinessDate").value;
                    oArg.compareOperator = "GE";
                
                var sExchangeId = document.all("lstExchangeInfo").value;
                oArg.ExchangeId = sExchangeId;
                oArg.MarketType = document.all("lstMarketType").value;
                retVal = window.showModalDialog("FrameSettlementHelpList.htm", oArg);

                if (retVal != null) {
                    //document.all("txtSettlementNo").value=retVal.SettlementID;				
                    var SettlementNo = retVal.SettlementID;
                    /*var len = SettlementNo.length;
                    var end1 = len - 7;
                    var SettlementNoPart1 = "";
                    SettlementNoPart1 = SettlementNo.substring(0,end1);
                	
                    var end2 = SettlementNo.length;
                    var start2 = end2 - 7;
                    var SettlementNoPart2 = "";
                    SettlementNoPart2 = SettlementNo.substring(start2,end2);
                	
                    document.all("txtSettlementNo").value=SettlementNoPart1;*/
                    document.all("txtSettlementNumber").value = SettlementNo;

                }
                return;
            }


            //Name -: Nauman shaikh| 07/10/2025 | CIRCULAR - margin obligation end
		</script>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 1px; LEFT: 50px"><input id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeClosure"
				name="hdnHelpFileName">
			<table>
				<tr>
					<td>
						<DIV id="lblTitle" style="WIDTH: 344px; DISPLAY: inline" align="left" runat="server"
							ms_positioning="FlowLayout"><FONT color="#3306f0"><STRONG>Unpledge Instruction</STRONG></FONT></DIV>
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" Width="563px" runat="server" ForeColor="#C00000"></asp:label></td>
				</tr>
			</table>
			<TABLE width="100%" align="left">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table>
								<tr>
									<td width="50%"></td>
									<td width="50%"></td>
								</tr>
								<tr>
									<td>
										<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											width="100%">
											<tr>
												<td>Business Date</td>
												<td><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="-1"
														readOnly size="8" value="dd/mm/yyyy" name="txtBusinessDate" runat="server" maxLength="10"
														disabled><INPUT id="hdnLastModifiedOn" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server">&nbsp;<INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
														name="hdnRejectionCode" runat="server"><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
														runat="server"></td>
											</tr>
											<TR>
												<TD>Inst Id</TD>
												<TD><INPUT class="InputText" id="txtInstId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="-1"
														readOnly maxLength="14" size="12" name="txtInstId" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD>Pledge No</TD>
												<TD><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="1"
														maxLength="12" name="txtPledgeInstNo" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdGetDetails" style="WIDTH: 32px; HEIGHT: 20px" accessKey="S"
														tabIndex="2" name="cmdGetDetails" runat="server" value="Save">Get</BUTTON></TD>
											</TR>
											<TR>
												<TD>Counter No</TD>
												<TD><INPUT class="InputText" id="txtCounterNo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="-1"
														readOnly size="7" name="txtCounterNo" runat="server">&nbsp;</TD>
											</TR>
											<tr>
												<td>Slip No</td>
												<td><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="3"
														maxLength="8" size="6" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="4"
														maxLength="16" size="10" name="txtSlipNo" runat="server">&nbsp;</td>
											</tr>
											<TR>
												<TD>Inst&nbsp;Sr No</TD>
												<TD><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="5"
														size="7" value="1" name="txtSlipSrNo" runat="server"></TD>
											</TR>
											<TR>
												<TD>Quantity</TD>
												<TD><INPUT class="InputText" id="txtQty" dir="rtl" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="6"
														maxLength="15" size="17" name="txtQty" Width="134" runat="server">&nbsp;<span id="NumerWords"></span></TD>
											</TR>
											<TR>
												<TD>Remarks</TD>
												<TD><INPUT class="InputText" id="txtRemarks" style="WIDTH: 272px; HEIGHT: 20px" tabIndex="7"
														size="40" name="txtRemarks" Width="202" runat="server" Height="20"></TD>
											</TR>

                                             <%-- Name -: Nauman shaikh| 07/10/2025|CIRCULAR-margin obligation  --%>
                <TR id="trMarginFirst">
                        <TD>Auto Pledge Flag /Cuspa/EPI/Redemption Flag</TD>
                        <TD colSpan="1"><select id="drpAutoPledgeflgUnpaidSec" onchange="drpAutoPledgeflgUnpaidSec_onchange()" style="width: 150px" tabindex="7" name="drpAutoPledgeflgUnpaidSec" runat="server">
                        <option value="0" selected>--Select--</option>
                        <option value="1">NO</option>
                        <option value="2">YES</option>
                        
                        </select></TD>

                       <TD id="tdccid">Exchange ID</TD>
					   <TD colSpan="3"  id="tdlstCcInfo"><SELECT id="lstExchangeInfo" style="WIDTH: 200px" onchange="lstExchangeInfo_onchange('lstExchangeInfo','lstMarketType')"
								name="lstExchangeInfo" runat="server">
								<OPTION value="-1" selected>--Select Exchange Details--</OPTION>
						</SELECT></TD>


                </TR>
                <tr id="trMarginSecond">
                        <td>Other CM/BP ID/Counter CM BP ID</td>
                        <td> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCMBPID" class="InputText" tabIndex="-1" name="txtCMBPID" MaxLength="8" runat="server">
                        </td>
                     
                </tr>

                <tr id="trMarginThird">
                        <td class="auto-style1">Market Type  </td>
                        <TD class="auto-style1"><SELECT id="lstMarketType" style="WIDTH: 216px" name="lstMarketType" runat="server">
											<OPTION value="-1" selected>--Select Market Type--</OPTION>
										</SELECT>
                        </td>
                        <td class="auto-style1">Settlement Number</td>
                        <td class="auto-style1"> <INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtSettlementNumber" class="InputText" tabIndex="-1" name="txtSettlementNumber" MaxLength="7" runat="server">
                            <INPUT class="InputButton" id="cmdSearchSettlement" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSettlement_onClick();"
											tabIndex="0" type="button" value="..." name="cmdSearchSettlement" runat="server">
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

                 <%--Name -: Nauman shaikh| 07/10/2025|CIRCULAR-margin obligation  --%>



										</table>
									</td>
									<td vAlign="top" align="left"><asp:xml id="xmlPledgeDetails" runat="server" TransformSource="../CDSL/css/INST_PLEDGEDETAILS.xslt"></asp:xml></td>
								</tr>
								<TR>
									<TD align="left" colSpan="2"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
											runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											onclick=" return RejectInst();" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											onclick=" return CancelInst();" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											accessKey="R" onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											type="submit" value="New" name="cmdNew" runat="server" tabIndex="10" accessKey="N"><INPUT class="InputButton" id="cmdSaveCopy" style="CLIP: rect(auto auto auto auto); WIDTH: 96px; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="8" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails" runat="server" accessKey="S"><INPUT class="InputButton" id="cmdUpdate" style="CLIP: rect(auto auto auto auto); WIDTH: 88px; DISPLAY: none; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="11" type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="U"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											tabIndex="9" runat="server" accessKey="C">Clear</BUTTON></TD>
								</TR>
								<tr>
									<td colSpan="2"><asp:xml id="xmlConfiscationDetails" runat="server" TransformSource="../CDSL/css/INST_PLEDGECLOSURE.xslt"></asp:xml></td>
								</tr>
							</table>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 620px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 620px"
			runat="server"></SPAN></div>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="INST_PledgeClosure.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_PledgeClosure" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Closure Instruction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../cdsl/css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../cdsl/css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
        <script language="javascript" src="../Core/Scripts/util.js"></script>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="script/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="K";
			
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
		function body_onload()
		{
			addhandlers(document.all);
            InitializeMenuArea();
            ChkCuspaTra_onchange();
            drpTranCate_onchange();
            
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
                    || e.name == "txtExchangeId"
                    || e.name == "txtccId"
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
                else if (e.name == "txtPledge_confiscation_amount") {
                    e.onkeypress = new Function("eventHandler('QUANTITY')");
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
			
			document.all("cmdNew").style.display="inline";
			document.all("cmdSaveCopy").style.display="inline";
			//document.all("ResultSpan").style.display="none";
			
			document.all("xmlGrid1").style.display="none";
			document.all("xmlDetails").style.display="none";
			
			
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
		}
		function cmdSearchSlipNo_Onclick()
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'K';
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
			//ManojK | 07th Oct 2025 | CDSL Margin Obligation

            if (document.all("ddlAutoPleFlagUnSecurities").value == "0" || document.all("ddlAutoPleFlagUnSecurities").value == "") {

                sErrors = sErrors + "<LI>" + "Auto Pledge Flag is Mandatory.";
			}

            if (document.all("ddlAutoPleFlagUnSecurities").value == "Y" && (document.all("ddlBlockIndicator").value == "" || document.all("ddlBlockIndicator").value == "0")) {
                sErrors = sErrors + "<LI>" + "Block Indicator Flag is Mandatory.";
            }

            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "") {
                sErrors = sErrors + "<LI>" + "Transaction Category is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("txtSettlementId").value == "") {
                sErrors = sErrors + "<LI>" + "Settlement ID is mandatory.";
            }
            if (document.all("drpTranCate").value == "D" && document.all("txtErlyPayAcc").value == "") {
                sErrors = sErrors + "<LI>" + "Early Payin Account is mandatory.";
            }
            if (document.all("drpTranCate").value == "N" && document.all("txtNsdlCMBPId").value == "") {
                sErrors = sErrors + "<LI>" + "NSDL CMBP ID / DPID is mandatory.";
			}
			//alert(document.all("ddlAutoPleFlagUnSecurities").value.trim());
			//alert(document.all(document.all("drpTranCate").value));
			//alert(document.all(document.all("drpTranCate").value));
			//alert(document.all("txtExchangeId").value);
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("txtExchangeId").value == "") {
                sErrors = sErrors + "<LI>" + "Exchange ID is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("txtUCCDetails").value == "") {
                sErrors = sErrors + "<LI>" + "UCC Details is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("drpSegmentId").value == "") {
                sErrors = sErrors + "<LI>" + "Segment ID is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("txtccId").value == "") {
                sErrors = sErrors + "<LI>" + "CC ID is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("txtcmId").value == "") {
                sErrors = sErrors + "<LI>" + "CM ID is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("txttmcpId").value == "") {
                sErrors = sErrors + "<LI>" + "TM ID /CP ID is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y" && document.all("drpTranCate").value == "N" && document.all("lstEntityIdentifier").value == "") {
                sErrors = sErrors + "<LI>" + "Entity Identifier is mandatory.";
            }
			if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("optQuantity").selectedIndex == -1) {
                sErrors = sErrors + "<LI>" + "All Units/Amount Indicator/ Quantity is mandatory.";

            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("chkMFType").checked == false) {
                sErrors = sErrors + "<LI>" + "Mutual fund type is mandatory.";
            }
            if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R" && document.all("chkMFIndicator").checked == false) {
                sErrors = sErrors + "<LI>" + "Mutual fund Indicator is mandatory.";
            }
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
			var instCode="K";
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
				var InstCode="K";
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
				var InstCode="K";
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
					var InstCode="K";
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
            function cmdStampDuty_onclick() {
                var considerationAmount = document.all("txtConsideration").value;
                var StampDutyRate = document.all("hdnStampDutyRate").value;

                getEstimatedStampDuty(considerationAmount, StampDutyRate);
                return;
            }
            function ChkCuspaTra_onchange() {
                //ManojK | 01st Oct 2025 | Allquantity enable disable 
                if (document.all("ddlAutoPleFlagUnSecurities").value.trim() != "N" && document.all("ddlAutoPleFlagUnSecurities").value.trim() != "0") {
                    document.getElementById("drpTranCate").disabled = true;
                    document.getElementById("drpTranCate").value == "";
                    if(document.all("ddlAutoPleFlagUnSecurities").value.trim() != "Y"){
						document.getElementById("txtSettlementId").value = "";
						document.getElementById("txtSettlementId").disabled = true;
					}
					
                    document.getElementById("tdQtyFlg").disabled = true;
                   
                }
                if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "Y") {
                    document.getElementById("drpTranCate").disabled = false
                    document.getElementById("txtSettlementId").disabled = false;
                    document.getElementById("tdQtyFlg").disabled = true;
				}
				if (document.all("ddlAutoPleFlagUnSecurities").value.trim() == "R") {
                    document.getElementById("tdQtyFlg").disabled = false;
                    document.getElementById("optQuantity").disabled = false;
                    document.getElementById("optAllUnits").disabled = false;
                    document.getElementById("optAmount").disabled = false;
                    document.getElementById("chkMFIndicator").disabled = false;
                    document.getElementById("chkMFType").disabled = false;
                    document.all("chkMFType").style.display = "block";
                    document.all("chkMFIndicator").style.display = "block";
                }
			}
            //ManojK | 01st Oct 2025 | Allquantity enable disable 
            function EnableDisable() {
                if (document.all("optQuantity").checked) {
                    document.all("txtQty").readOnly = false;
                    document.all("lblQuantity").innerText = "Invoke Qty";
                }
                else if (document.all("optAllUnits").checked) {
                    document.all("txtQty").value = "";
                    document.all("txtQty").readOnly = true;
                    document.all("lblQuantity").innerText = "Invoked Qty";
                }
                else {
                    //document.all("txtRequestQty").value="";
                    document.all("txtQty").readOnly = false;
                    document.all("lblQuantity").innerText = "Amount";
                }
            }

            function drpTranCate_onchange() {
                 
                 if (document.all("drpTranCate").value == "D") {
                    document.getElementById("txtNsdlCMBPId").value = "";
                    document.getElementById("txtNsdlCMBPId").disabled = true;
                   // document.getElementById("txtErlyPayAcc").value = "";
                    document.getElementById("txtErlyPayAcc").disabled = false;

                }
               else if (document.all("drpTranCate").value == "N") {
                    document.getElementById("txtNsdlCMBPId").disabled = false;
                    document.getElementById("txtErlyPayAcc").disabled = true;
                    document.getElementById("txtErlyPayAcc").value = "";

                }
                else {
                    //document.getElementById("txtErlyPayAcc").disabled = true;
                    //document.getElementById("txtNsdlCMBPId").disabled = true;
                }
            }
            </script>
	    <style type="text/css">
            .auto-style3 {
                height: 21px;
                width: 250px;
            }
            .auto-style4 {
                width: 250px;
            }
            </style>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 1px; LEFT: 50px"><input id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeClosure"
				name="hdnHelpFileName">
			<table>
				<tr>
					<td>
						<DIV id="lblTitle" style="WIDTH: 344px; DISPLAY: inline" align="left" ms_positioning="FlowLayout"
							runat="server"><FONT color="#3366ff"><STRONG>Pledge Confiscation</STRONG></FONT></DIV>
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" ForeColor="#C00000" runat="server" Width="563px"></asp:label></td>
				</tr>
			</table>
			<TABLE width="100%" align="left">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table>
								<tr>
									<td width="70%"></td>
									<td width="30%"></td>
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
														runat="server">&nbsp;<INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
														name="hdnRejectionCode" runat="server"><INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
														runat="server"></td>
											</tr>
											<TR>
												<TD>Inst Id</TD>
												<TD><INPUT class="InputText" id="txtInstId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="-1"
														readOnly maxLength="14" size="12" name="txtInstId" runat="server"></TD>
											</TR>
											<TR>
												<TD>Pledge No</TD>
												<TD><INPUT class="InputText" id="txtPledgeInstNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="1"
														maxLength="10" name="txtPledgeInstNo" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdGetDetails" style="WIDTH: 32px; HEIGHT: 20px" accessKey="S"
														tabIndex="2" name="cmdGetDetails" runat="server" value="Save">Get</BUTTON></TD>
											</TR>
											<TR>
												<TD>Counter No</TD>
												<TD><INPUT class="InputText" id="txtCounterNo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="-1"
														readOnly size="7" name="txtCounterNo" runat="server"></TD>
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
														size="7" value="1" name="txtSlipSrNo" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<td></td>
												<TD id="tdQtyFlg"  runat="server" class="auto-style3"><INPUT id="optQuantity" tabIndex="0" onclick="EnableDisable();" value="Q" CHECKED type="radio"
													name="Quantity" runat="server">Quantity<INPUT id="optAllUnits" tabIndex="0" onclick="EnableDisable();" value="A" type="radio"
													name="Quantity" runat="server">All Units<INPUT id="optAmount"  tabIndex="0" onclick="EnableDisable();" value="N" type="radio"
													name="Quantity" runat="server">Amount
												</TD>
												<td colspan="2" ><asp:checkbox id="chkMFIndicator"  runat="server" WIDTH="113px" Text="MF Indicator"   ></asp:checkbox> &nbsp;
													<asp:checkbox id="chkMFType" runat="server" WIDTH="251px" Text="MF Type/Redemption"></asp:checkbox>
												</td>
											</tr>
											<TR>
												<TD style="HEIGHT: 21px"><asp:label id="lblQuantity" Width="160px" runat="server">Quantity</asp:label></TD>
												<TD><INPUT class="InputText" id="txtQty" dir="rtl" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="6"
														maxLength="15" size="17" name="txtQty" runat="server" Width="134">&nbsp;<span id="NumerWords"></span></TD>
											</TR>
											<TR>
												<TD>Remarks</TD>
												<TD><INPUT class="InputText" id="txtRemarks" style="WIDTH: 272px; HEIGHT: 20px" tabIndex="7"
														size="40" name="txtRemarks" runat="server" Width="202" Height="20"></TD>
											</TR>

                                            
                                            <TR>
												<TD>Pledge Invocation Amount</TD>
												<TD><INPUT class="InputText" id="txtConsideration" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="8"
														size="40" name="txtConsideration" runat="server" Width="202" Height="20"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnStampDutyRate" size="1" type="hidden" name="hdnStampDutyRate" runat="server">&nbsp;
                                            <BUTTON accessKey="s" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold" id="cmdStampDuty"
												class="InputButton"  name="cmdStmpDuty" onclick="cmdStampDuty_onclick();" runat="server" value="..." visible="false">S</BUTTON></TD>
											</TR>
                                            <TR>                                                
												<TD>Stamp Duty Paid By</TD>
												<TD><INPUT id="optSTPDP" tabIndex="-1" type="radio" value="0" name="optStampDutyIndicator" checked runat="server">&nbsp;Depository Participant
										        <INPUT id="optSTPClient" tabIndex="-1" type="radio" value="1" name="optStampDutyIndicator" runat="server">&nbsp;Client</TD>
                                            </TR>
                                              <tr id="TrCuspaTra"  runat="server">
                <%--<td style="height: 21px" colspan="2">
                    <asp:CheckBox  ID="ChkCuspaTra" runat="server" Width="450px" Text="CUSPA Transaction Flag" onclick="ChkCuspaTra_onchange()"  ></asp:CheckBox>
					</td>--%>
										<td>Auto Pledge/CUSPA/EPI/Redemption flag</td>
										<td style="HEIGHT: 21px; width:80px;"><SELECT style="width:200px;" id="ddlAutoPleFlagUnSecurities" name="ddlAutoPleFlagUnSecurities" runat="server" onchange="ChkCuspaTra_onchange()">
											<option selected value="0">--Select--</option>
										</SELECT>
									</td>
										<td>Block with Early PayIn Flag</td>
										<td>
											<SELECT id="ddlBlockIndicator" style="WIDTH: 145px" tabIndex="7" name="ddlBlockIndicator"  runat="server">
											<OPTION value="0" selected>--Select--</OPTION>											
											<OPTION value="Y">Yes</OPTION>											
											<OPTION value="N">No</OPTION>											
										</SELECT>
										</td>
                 </tr>
                                            <tr id="TrTranCate"  runat="server">
                
                                                  <td style="height: 21px" colspan="1">Transaction Category
                </td>
                                                  <td>

                    <SELECT id="drpTranCate"  name="drpTranCate" runat="server" onchange="drpTranCate_onchange()" >
										    <OPTION value="" selected>--Select--</OPTION>	
                                            <OPTION value="D" >Within Depository</OPTION>
										    <OPTION value="N">Across Depository</OPTION>
										</SELECT></td>
                                    <td colspan="1" class="auto-style3"> Early Payin Account
                </td>
                <td>
                    <input class="InputText" id="txtErlyPayAcc" maxlength="16" style="width: 150px; height: 20px" size="43" name="txtErlyPayAcc" runat="server" width="150" height="20">
                </td>
            </tr>
            <tr id="TrErlyPayAcc" runat="server">
               
                <td>Settlement ID
                </td>
                <td>
                    <input class="InputText" id="txtSettlementId" maxlength="13" style="width: 150px; height: 20px" size="43" name="txtSettlementId" runat="server" width="150" height="20">
                </td>
                 <td class="auto-style4">NSDL CMBP ID / DPID
                </td>
                <td>
                    <input class="InputText" id="txtNsdlCMBPId" maxlength="8" style="width: 150px; height: 20px" size="43" name="txtNsdlCMBPId" runat="server" width="150" height="20">
                </td>
            </tr>
                                           
                                             <tr id="TrNsdlCMBPId" runat="server">
              
                                                 <td>Exchange ID
                </td>
                <td>
                    <input class="InputText" id="txtExchangeId" maxlength="2" style="width: 150px; height: 20px" size="43" name="txtExchangeId" runat="server" width="150" height="20">
                </td>
                   <td class="auto-style4">UCC Details
                </td>
                <td>
                    <input class="InputText" id="txtUCCDetails" maxlength="11" style="width: 150px; height: 20px" size="43" name="txtUCCDetails" runat="server" width="150" height="20">
                </td>
            </tr>
                                         
           <tr id="TrUCCDetails"  runat="server">
               
               <td>Segment ID
                </td>
                <td>
                    <SELECT id="drpSegmentId" style="WIDTH: 220px"  name="lstEntityIdentifier" runat="server" >
										    <OPTION value="" selected>--Select--</OPTION>	
                                            <OPTION value="CM" >Cash segment </OPTION>
                                            <OPTION value="FO">Equity Derivatives Segment</OPTION>
										    <OPTION value="CD">Currency Derivative Segment</OPTION>
                                            <OPTION value="DT" >Debt Segment  </OPTION>
										    <OPTION value="CO">Commodity Derivatives Segment</OPTION>
                                            <OPTION value="SB">SLB Segment</OPTION>
                                            <OPTION value="AL">All Segments</OPTION>
										</SELECT>
                </td>
                <td class="auto-style4">CC ID
                </td>
                <td>
                    <input class="InputText" id="txtccId" maxlength="2" style="width: 150px; height: 20px" size="43" name="txtccId" runat="server" width="150" height="20">
                </td>
            </tr>
           
                                            <tr id="TrccId" runat="server">
              
                                                <td>CM ID
                </td>
                <td>
                    <input class="InputText" id="txtcmId" maxlength="8" style="width: 150px; height: 20px" size="43" name="txtcmId" runat="server" width="150" height="20">
                </td>
                                                 <td class="auto-style4">Entity Identifier
                </td>
                <td>
                    <SELECT id="lstEntityIdentifier" style="WIDTH: 220px"  name="lstEntityIdentifier" runat="server" >
										    <OPTION value="" selected>--Select--</OPTION>	
                                            <OPTION value="CP" >CP ID</OPTION>
										    <OPTION value="TM">TM ID</OPTION>
										</SELECT>
                </td>
            </tr>
                                           
                                             <tr id="TrtmcpId"  runat="server">
              
                                                
                                                  <td>TM ID /CP ID
                </td>
                <td>
                    <input class="InputText" id="txttmcpId" maxlength="12" style="width: 150px; height: 20px" size="43" name="txttmcpId" runat="server" width="150" height="20">
                </td>

            </tr>
                                             <%--TM- TM ID CP- CP ID<tr id="TrEntityiden" style="display: none" runat="server">
               <td>Entity Identifier
                </td>
                <td>
                    <input class="InputText" id="txtEntityiden" maxlength="2" style="width: 150px; height: 20px" size="43" name="txtEntityiden" runat="server" width="150" height="20">
                </td>
            </tr>--%>

										</table>
									</td>
									<td vAlign="top" align="left" id="xmlDetails"><asp:xml id="xmlPledgeDetails" runat="server" TransformSource="../CDSL/css/INST_PLEDGEDETAILS.xslt"></asp:xml></td>
								</tr>
								<TR>
									<TD colSpan="2" align="left" style="DISPLAY: inline"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											onclick=" return RejectInst();" type="submit" value="Reject" name="cmdReject" runat="server" accessKey="E"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											onclick=" return CancelInst();" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											accessKey="R" onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											type="submit" value="New" name="cmdNew" runat="server" tabIndex="10" accessKey="N"><INPUT class="InputButton" id="cmdSaveCopy" style="CLIP: rect(auto auto auto auto); WIDTH: 96px; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="8" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails" runat="server" accessKey="S"><INPUT class="InputButton" id="cmdUpdate" style="CLIP: rect(auto auto auto auto); WIDTH: 88px; DISPLAY: none; HEIGHT: 20px"
											onclick="return(validateForm());" tabIndex="19" type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="U"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="ClearDetails();"
											tabIndex="9" runat="server" accessKey="C">Clear</BUTTON></TD>
								</TR>
								<tr id="xmlGrid">
									<td colSpan="2" id="xmlGrid1"><asp:xml id="xmlConfiscationDetails" runat="server" TransformSource="../CDSL/css/INST_PLEDGECOFISCATIONDTSL.xslt"></asp:xml></td>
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

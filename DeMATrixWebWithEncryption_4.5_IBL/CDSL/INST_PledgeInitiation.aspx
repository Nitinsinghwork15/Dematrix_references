<%@ Page language="c#" Codebehind="INST_PledgeInitiation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_PledgeInitiation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Pledge Initiation</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var remarkRequiredFlag ;
		function getScannedSlipInputs()
		{
			var instCode;
			instCode="F";
			
			var retStr = instCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + "CDSL";
			return retStr ;
			
		}
		function optFreeBal_onClick()
		{
			//document.all("txtLockReleaseDt").value = "dd/mm/yyyy";
			document.all("txtDate").value = "dd/mm/yyyy";
			
			document.all("lstLockReason").value = "0" ;
			document.all("cmdLockinId").disabled = true;
			document.all("txtLockinId").disabled = true;
			document.all("txtLockinId").value="";
			document.all("lstLockReason").disabled = true;
			//document.all("txtLockReleaseDt").disabled = true;
			document.all("txtDate").disabled = true;
			
		}
		function optLockinBal_onClick()
		{
			document.all("cmdLockinId").disabled = false;
			document.all("txtLockinId").disabled = false;
			document.all("lstLockReason").disabled = false;
			//document.all("txtLockReleaseDt").disabled = false;
			document.all("txtDate").disabled = false;
			//document.all("txtDate").value = "dd/mm/yyyy";
			
		}
		function getClientSignature(AcctId,ClientId)
		{
			try
			{
				gAcctId =AcctId;
				gClientId = ClientId;
				
				if(AcctId=='' && ClientId=='')
				{
				alert('Either account id or client id is missing');
				return ;
				}
				document.all("frmClientSignature").src="../CDSL/SignatureMPOA.aspx?SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO=1";
				document.all("frmPOASignature").src="../CDSL/SignatureMPOA.aspx?SIGTYPE=POA&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO=1";
				
			}catch(ex){}
		}
		
		function getPOASignature(AcctId,ClientId)
		{
			if(AcctId=='' && ClientId=='')
			{
			alert('Either account id or client id is missing');
			return ;
			}
				document.all("frmPOASignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
	    }
		
		function txtPledgeeDPId_onChange()
		{
			
			var HouseDPId ="";
			var PledgeeDPId  ="";
			HouseDPId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;		
			PledgeeDPId = document.all("txtPledgeeDPId").value ;
			if(HouseDPId != PledgeeDPId)
			{
				document.all("txtPledgeeDPName").value = "";
			}
			document.all("txtPledgeeClientDpId").value = PledgeeDPId;
		}
		
		function cmdNext_Click()
		{
			try
			{
				/*var currInstId =  document.all("txtInstId").value;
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
					var currInstId =  document.all("txtInstId").value;
					
					InstrNode = NavigateCachedInstructions(currInstId,'N',null);
					document.all("hdnNextInstId").value = InstrNode.selectSingleNode("INST_ID").text; 
					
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
				var currInstId =  document.all("txtInstId").value;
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
		var currInstId =  document.all("txtInstId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode="F";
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
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
			return false;		 
		}				
		var RejReasonCode= document.all("hdnRejectionCode").value;
		var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
		var InstCode="F";
		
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
		var InstCode="F";
		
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
			//var instid =  document.all("txtInstId").value;
			//var last_mod = document.all("hdnLastModifiedOn").value;
			//ReleaseInstruction(instcode,instid,last_mod);
			// document.all("cmdRelease").disabled=true;
			//return false; commented
			
			var InstId =  document.all("txtInstId").value;
			//alert("InstId :"+InstId );
			var ClientTimeStamp = document.all("hdnLastModifiedOn").value;
			//alert("ClientTimeStamp :"+ClientTimeStamp );
			var InstCode="F";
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
			var InstCode='F';
			
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";

			return retStr ;
			
		}	
		
		function cmdLockinId_Onclick()
		{
			if(document.all("txtClientId").value.length==0)
			alert("Client Id is not entered.");
			else
			{
				var retVal; 
				var oArg = new Object();
				oArg.DPId=	document.all("txtClientDpId").value;
				oArg.ClientId =document.all("txtClientId").value ;
				oArg.ISIN =document.all("txtISINNo").value ;
				oArg.LockReasonCode =document.all("lstLockReason").value ;
				retVal = window.showModalDialog("FrameLockinIdHelpList.htm",oArg,"dialogWidth:800px"); 
				if(retVal != null)
				{
				document.all("txtLockinId").value=retVal.LOCKIN_ID;
				document.all("lstLockReason").value=retVal.LOCKIN_REASON_CODE;
				document.all("txtDate").value=retVal.LOCKIN_EXPIRY_DATE;
				}
				return;
			}
		}
		
		function cmdHoldings_Click()
		{
			var sClient;
			var sISIN;
			var sDate;
			if(document.all("txtClientId").value.length==0)
			{
				alert("Please enter Client ID");
				return;
			}
			else
			{sClient = document.all("txtClientDPId").value + document.all("txtClientId").value;}
				
			sISIN = document.all("txtISINNo").value;
			
			
			sDate = document.all("txtBusinessDate").value;
			var retVal;
			var oArg = new Object();
			oArg.clientid=sClient;
			oArg.isin=sISIN;
			oArg.date=sDate;
			retVal = window.showModalDialog("../CDSL/FrameClientHolding.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtISINNo").value=retVal.Isin;
			document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
			}
		}
/*

retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 

*/
		function validateForm()
		{
		
			var sErrors="";						
			if(document.all("txtAgreementNo").value.length==0) 
			sErrors = sErrors + "<LI>" + "Required  agreement Number";							
			if(document.all("txtClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Client Id ";			
			
			
			var sDate ; 
			sDate = document.all("txtBusinessDate").value ;						
			if(sDate == "dd/mm/yyyy") 
			 sErrors = sErrors +"<LI>" + "Required Business Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Business Date incorrect format ";		
						
			sDate = document.all("txtExpiryDate").value ;						
			if(sDate == "dd/mm/yyyy") 
			 sErrors = sErrors +"<LI>" + "Required Closure Date";
			else if (!isDate(sDate))
			 sErrors = sErrors +"<LI>" + "Closure Date incorrect format ";		
			
            //validation  for Pledge
            if (document.all("ddlPledgeidentifier").value != "") {
                if (document.all("txtExchange_id").value == "") {
                    sErrors = sErrors + "<LI>" + "Exchange Id is not entered";
                }

                if (document.all("TxtUCC_id").value == "") {
                    sErrors = sErrors + "<LI>" + "Ucc Id is not entered";
                }

                if (document.all("lstSegmentid").value == "") {
                    sErrors = sErrors + "<LI>" + "Segment Id is not entered";
                }
                if (document.all("txtExchange_id").value == "") {
                    sErrors = sErrors + "<LI>" + "Exchange Id is not entered";
                }
                if (document.all("txtCC_ID").value == "") {
                    sErrors = sErrors + "<LI>" + "CC Id is not entered";
                }
                if (document.all("txtCM_ID").value == "") {
                    sErrors = sErrors + "<LI>" + "CM Id is not entered";
                }


                //if (document.all("txtEntity_Identifier").value == "") {
                //    sErrors = sErrors + "<LI>" + "Entity Identifier is not entered";
                //}
                if (document.all("txtMargin_Pledge_Sequence_Number").value == "") {
                    sErrors = sErrors + "<LI>" + "Margin Pledge Sequence Number Id is not entered";
                }

                if (document.all("txt_CP_ID").value == "" && document.all("txtTM_ID").value == "") {
                    sErrors = sErrors + "<LI>" + " TM ID  or CP ID Id is not entered";
                }

                if (document.all("txt_CP_ID").value != "" && document.all("txtTM_ID").value != "") {
                    sErrors = sErrors + "<LI>" + "Either TM ID  or CP ID Can Be entered";
                }

                //TM ID /CP ID Validation is pending

            }
                


			//QQQQQQ
			if(document.all("optLockinBal").checked == true)
			{
				if(document.all("txtLockinId").value == "")
				{
					sErrors = sErrors +"<LI>" + "Lockin Id is not entered";
				}
				if(document.all("lstLockReason").value == "0")
				{
					sErrors = sErrors +"<LI>" + "Please Select Lock Reason";
				}
				var sLockReleaseDate ;
				//sLockReleaseDate = document.all("txtLockReleaseDt").value ;						
				sLockReleaseDate = document.all("txtDate").value ;						
				
				if(sLockReleaseDate  == "dd/mm/yyyy" || sLockReleaseDate =="") 
				sErrors = sErrors +"<LI>" + "Required Lock Release Date";
				else if (!isDate(sLockReleaseDate))
				sErrors = sErrors +"<LI>" + "Lock Release Date incorrect format ";		
				else 
				{
					var EDate = document.all("txtExecutionDate").value ;
					if (!compareDates(EDate,sLockReleaseDate))				
					{
						sErrors = sErrors +"<LI>" + "LockRelease Date must be greater than Execution Date";							
					}
					/*
					if(BDate == sLockReleaseDate)
					{
						sErrors = sErrors +"<LI>" + "LockRelease Date must be greater than Execution Date ";							
					}
					*/
				}
			}
			
			
			/*
			sDate = document.all("txtExecutionDate").value ;						
			if(sDate == "dd/mm/yyyy") 			
			 sErrors = sErrors +"<LI>" + "Required Execution Date";			 			
			 
			else if (!isDate(sDate))			
			 sErrors = sErrors +"<LI>" + "Execution Date incorrect format ";
			else 
			{
				var exdate = document.all("txtExecutionDate").value ;
				var closureDate = document.all("txtExpiryDate").value ;
				//
				//if (!compareDates(exdate,closureDate))				
				//	sErrors = sErrors +"<LI>" + "Execution Date must be earlier to closure date ";							
			}
			*/
			if(document.all("txtSlipSrNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Slip Sr. number";			
			else if(document.all("txtSlipSrNo").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Slip Sr. number Should be greater than 0";						
			
			if(document.all("txtISINNo").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required ISIN number";			
			
			if(document.all("txtPledgedQty").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required pledge Quantity";
			else if(document.all("txtPledgedQty").value*1 <=0 ) 
			sErrors = sErrors +"<LI>" + "Pledge Quantity should be greater than 0";
			
			if(document.all("txtPledgedQty").value != "") 
			{
				if(!ValidateQuantity(document.all("txtPledgedQty").value))
					return false;
			}	
			
			if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
			{
				var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
				if(RetVal==false)
					return false;
			}	
			if (remarkRequiredFlag== "Y" && document.all("txtRemarks").value=="")				
				document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;

			if(document.all("txtPledgeeClientId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee Client Id";			
			if(document.all("txtPledgeeDPId").value.length==0) 
			sErrors = sErrors +"<LI>" + "Required Pledgee DP Id";			
			//if(document.all("txtRemarks").value.length==0) 
			//sErrors = sErrors + "";			
			if(document.all("txtSlipNo").value.length==0)	
                sErrors = sErrors + "<LI>" + "Required Slip Number ";		
            //UCC Details Circular
            if(document.all("lstPledgeReasonCode").value == "0")	
                sErrors = sErrors + "<LI>" + "Required Pledge Reason Code";	
            //End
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
		function clearISINName ()
		{
			document.all("txtISINShortName").value ="";		
			GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',document.all("txtISINNo").value,'txtISINShortName');
		}
		function ClearDetails()
		{
			
			document.all("txtPledgedQty").value="";
			document.all("txtPledgeeClientId").value = ""; 
			//document.all("txtPledgeeClientDpId").value = ""; 
			document.all("txtPledgeeClientName").value =""; 
			document.all("txtISINNo").value="";
			document.all("NumerWords").innerHTML = "";
			document.all("txtISINShortName").value ="";								
			document.all("txtRemarks").value ="";					
			
			document.all("txtExecutionDate").value 	= document.all("txtBusinessDate").value ;									
			document.all("txtSlipNo").value="";
			document.all("txtSlipSeries").value="";
			document.all("txtAgreementNo").value="";
			document.all("txtSlipSrNo").value = "" ;
			document.all("txtClientId").value ="";
			
			document.all("txtClientName").value="";				
			document.all("txtClientId").value = "";
			document.all("txtClientName").value = "";			
			document.all("txtExpiryDate").value = "dd/mm/yyyy";
			document.all("txtISINNo").value = ""; 
			document.all("txtISINShortName").value = "";
			document.all("txtPledgedQty").value = ""; 
			document.all("txtPledgeValue").value ="";
			
			//document.all("txtPledgeeDPId").value = ""; 
			//document.all("txtPledgeeDPName").value = ""; 
			document.all("txtRemarks").value = ""; 
			document.all("lstLockReason").value=0;
			document.all("txtDate").value = "dd/mm/yyyy"; 

            document.all("ddlPledgeidentifier").value = "";
            document.all("txtExchange_id").value = "";
            document.all("TxtUCC_id").value = "";
            document.all("lstSegmentid").value = "";
            document.all("txtCC_ID").value = "";
            document.all("txtCM_ID").value = "";
            document.all("txtTM_ID").value = "";
            document.all("txt_CP_ID").value = "";
            document.all("txtMargin_Pledge_Sequence_Number").value = "";


			try
			{
			document.all("txtInstId").value = ""; 				
			}
			catch(e){}
			document.all("lblMessage").innerText= ""; 
			
			//document.all("txtInstId").style.display="none";
			//document.all("lblMessage").style.display="none";
			
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";		
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			return false;
		}
		function ClearNewDetails()
		{
			document.all("txtISINNo").value="";
			document.all("txtISINShortName").value ="";								
			document.all("txtPledgedQty").value = ""; 
			return false;
		}
		function cmdSearchPledgeeDP_OnClick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameDPMasterHelpList.htm"); 
			if (retVal!=null)
			{
				document.all("txtPledgeeDPId").value=retVal.DPCode ;
				document.all("txtPledgeeDPName").value=retVal.DPName;
				document.all("txtPledgeeClientDpId").value=retVal.DPCode ;
			}
			return;
		
		}
		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			var oArg = new Object();
			//oArg.AcctType="ALL";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.getElementById("txtClientDpId").value =retVal.ClientId.substring(0,8);			
				document.all("txtClientName").value=retVal.FirstHolderName;
				//document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				//document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
			}
			return;
		}
		
		
		function cmdSearchPledgeeClient_OnClick()
		{ 
			var retVal; 
			var oArg = new Object();
			//oArg.AcctType="ALL";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			var prevDPId = "";
			prevDPId = document.all("txtPledgeeDPId").value;
			var CurrDPId ="";
			if (retVal != null)
			{
			
				document.all("txtPledgeeClientDpId").value=retVal.ClientId.substring(0,8);
				document.all("txtPledgeeClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtPledgeeClientName").value=retVal.FirstHolderName;
				
				//document.all("txtPledgeeDPId").value=retVal.ClientId.substring(0,8);
				CurrDPId = document.all("txtPledgeeDPId").value;
				if(prevDPId != CurrDPId )
				{
					document.all("txtPledgeeDPName").value = "";
				} 
				
			}
			return;
		}
		function txtSlipNo_OnChange()		
		{
			document.all('txtClientId').value = '';
			document.all('txtClientName').value = '';
			
			if(document.all('txtSlipNo').value != '')
			{
				var ValueCSV='F'+','+document.all('txtSlipSeries').value+','+ document.all('txtSlipNo').value;
				GET_DECRIPTION_FOR_CODE('DEMAT','INWARDSLIPS',ValueCSV,'txtClientId,txtClientName,null,null,null,txtSlipSrNo');
			}
		}
		function cmdSearchSlipNo_Onclick()
		{
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'F';
			retVal = window.showModalDialog("FrameInwardSlipsHelpList.htm",oArg); 
			if (retVal != null)
			{
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequiredFlag == "Y" && oRemark.value  == "" )				
				
				oRemark.value  =  retVal.SlipSeries + retVal.SlipNo;
				document.all("txtSlipSeries").value=retVal.SlipSeries;
				document.all("txtSlipNo").value=retVal.SlipNo;
				//alert("retVal.InstCount: "+retVal.InstCount);
				//alert("retVal.ActualInst: "+retVal.ActualInst);
				
				if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				
				//alert(retVal.ExecutionDate);
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
				document.all("txtClientName").value=retVal.FirstHolderName;
				document.all("txtExecutionDate").value=retVal.ExecutionDate;
			
				//document.all("txtSecondHolderName").value=retVal.SecondHolderName;
				//document.all("txtThirdHolderName").value=retVal.ThirdHolderName;
				
				//alert("FaxIndemnity: "+retVal.FaxIndemnity);
				if(retVal.FaxIndemnity=="N")
					document.all("chkFAX").checked=false;
				else
					document.all("chkFAX").checked=true;
				txtSlipNo_OnChange();
			}
			return;
		}
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtISINNo").value=retVal.Isin;
				document.all("txtISINShortName").value=retVal.IsinShortName; 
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
		//------------------------------------------
function mask(maskArray)
{
var i;
	for(i=0;i<maskArray.length;++i)
	{
		if(maskArray.charCodeAt(i) == event.keyCode)
		{			
			event.keyCode = 0;
		}
	}
}
//-------------------------------------
function addhandlers(f)
{
	for(var i = 0; i < f.length; i++)
	{	
    var e = f[i];             
    // check for input control 
    if(e.tagName.toUpperCase() != "INPUT")
    {
	continue;
    }      
	// Dates        
	if (e.name == "txtBusinessDate" || 
	e.name == "txtExecutionDate"  ||
	e.name == "txtExpiryDate"     ||
	e.name == "txtDate"   
		)
	{        
		//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
		e.onkeydown = new Function("date_onkeydown();");
		continue;				
	}        
	// numbers         
	else if (e.name == "txtSlipSrNo" ||
				//e.name == "txtFromMarketType"  ||
				e.name == "txtSlipNo" ||							
				e.name == "txtClientId" ||							
        e.name == "txtPledgeeClientId" || e.name == "txtLockinId" || e.name == "txtMargin_Pledge_Sequence_Number" || e.name == "txtExchange_id" || e.name == "txtCC_ID")
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	else if ((e.name == "txtPledgedQty") || (e.name == "txtPledgeValue") )
	{        
	    e.onkeypress = new Function("eventHandler('QUANTITY','')");
	    e.onkeyup = new Function("NumberstoWords('txtPledgedQty','NumerWords');");

		continue;
	}        
	else if (e.name == "txtISINNo")
	{        
		e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
		continue;
	}     	
	else if (e.name == "txtSlipSeries" || 
		  //e.name == "txtFromCCId" || 
		  e.name == "txtFromSettlementNo" || 
		  e.name == "txtToSettlementNo"
		  )
	{
		e.onkeypress = new Function ("eventHandler('SLIP','')") ;	
		continue;
	}  
	else if (e.name == "txtAgreementNo")
	{		
		var genericMask  = "~;`.:[]!@#$%^&*-,_\\'{}<>?+=|\"";            
		e.onkeypress = new Function ("eventHandler('AGREEMENTNO','"+genericMask +"');") ;
		continue;
	}
	
	else
	{
		var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
		e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
		continue;
	} 

	}
	NumberstoWords('txtPledgedQty', 'NumerWords');
}
function getSignatureClientId()
{
	//AAAAA
	var ClientId = document.all("txtClientDPID").value + document.all("txtClientId").value;
	return ClientId ;	
	//return document.all("txtClientDpId").value + document.all("txtClientId").value;
}
function GetHolderInfo()
{
	document.all('txtPledgeeClientName').value="";
	var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	if(document.all('txtPledgeeClientDpId').value==CdslDpId)
		if(document.all('txtPledgeeClientId').value != "")
		{
			GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtPledgeeClientId').value,'txtPledgeeClientName,,')
		}
}
function GetHolderInfo_HouseClient()
{
	document.all('txtClientName').value="";
	var CdslDpId = window.parent.frames("Header").document.all('lblCDSLDpId').innerText;
	if(document.all('txtClientDpId').value==CdslDpId)
		if(document.all('txtClientId').value != "")
		{ 
			GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientId').value,'txtClientName,,')
		}
}
function body_onload()
{	
	addhandlers(document.forms[0].all);
	InitializeMenuArea();		
            
            if (document.all("hdnmode").value != "VIEW" && document.all("hdnmode").value != "REFRESH_VIEW")
                PledgeIdentifier_onChange();
	if(document.all("optLockinBal").checked == true)
	{
		//optLockinBal_onClick();
	}
	else
	{
		//optFreeBal_onClick();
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
			var instid =  document.all("txtInstId").value;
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
	
	document.all("txtBusinessDate").style.display = "block";
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
			
			if(BranchCode == "000000") 
			{
				if(document.all("txtClientId").value.length==0)
				{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
				}
				else
				{
				
				var clid = document.all("txtClientDPID").value + document.all("txtClientId").value;
				//var clid = document.all("txtClientId").value;
				if(document.all("divErrors").style.display == "none")
					getClientSignature('',clid);	
				}
			}
			else
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
			}
	//document.all("SignatureFrame").style.display = "none";
	//document.all("SignatureHead").style.display = "none";
	/*
	if(document.all("txtClientId").value.length==0)
	{
	
	document.all("SignatureFrame").style.display = "none";
	document.all("SignatureHead").style.display = "none";
	}
	else
	{
		
	if(document.all("divErrors").style.display == "none")
	getClientSignature('',document.all("txtClientDPID").value + '' +document.all("txtClientId").value);
	} 
	*/ 
	document.all("divErrors").style.display="block";
	document.all("divErrors").style.visibility="visible";
}

/*function getClientSignature(AcctId,ClientId)
{
		
		if(document.all("divErrors").style.display=="block")
		{
		return;
		}
		gAcctId =AcctId;
		gClientId = ClientId;
		
		if(AcctId=='' && ClientId=='')
		{
		alert('Either account id or client id is missing');
		return ;
		}
			document.all("frmClientSignature").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
}*/

/*function ReleaseInst()
{
	var instid =  document.all("txtInstId").value;
	var last_mod = document.all("hdnClientTimeStamp").value;
	ReleaseInstruction("F",instid,last_mod);
	return false;
}*/

		function cmdValuation_onclick()
		{
			var IsinNo = document.all("txtISINNo").value;
			var Quantity = document.all("txtPledgedQty").value;
			var BusinessDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			if((Quantity == 0 ) || (Quantity.length == 0))
			{
				alert("Invalid Quantity");
				return;
			}
			if((IsinNo == 0) || (IsinNo.length != 12))
			{
				alert("Invalid Isin");
				return;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var szURL = "ISINHelpList.aspx?reqId=VALUE&ISIN="+IsinNo+"&DATE="+BusinessDate;
			var szHttpMethod = "POST";
			var szRequest = "";
			
			objHTTP.Open(szHttpMethod, szURL, false);
			objHTTP.SetRequestHeader("Content-Type", "application/x-www-form-urlencoded");
			objHTTP.Send(szRequest);
			
			var szReply = objHTTP.ResponseText;			
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("status " + objHTTP.status);
				return;
			}	
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response XML String is messed up or valuation not available \n" ;
				alert(sErr);
				document.write(szReply); 
				return;
			}
			var nodeResType = objXmlDom.getElementsByTagName("RES/VALUE_RATE");
			var ValuationRate = nodeResType.item(0).text;
			
			price=nodeResType.item(0).text;

			var nodeResType2 = objXmlDom.getElementsByTagName("RES/VALUE_DATE");
			var ValuationDate = nodeResType2.item(0).text;
			
			var valuation = ValuationRate * Quantity;
			var sValuation = "Valuation Details \n";
			sValuation += "--------------------\n";
			sValuation += "Date \t:" + ValuationDate +"\n" ;
			sValuation += "Rate \t:Rs. " + ValuationRate +"\n" ;
			sValuation += "Quantity  :" + Quantity +"\n\n" ;
			sValuation += "Valuation :Rs. " + valuation ;
			alert(sValuation);
			//document.all("txtValuation").value=valuation ;
			return;
		}

            function PledgeIdentifier_onChange() {
                
                if (document.getElementById("ddlPledgeidentifier").value.trim() == "") {
                    //Clear all fields if already set in case of Normal pledge
                    document.getElementById("txtExchange_id").value = "";
                    document.getElementById("TxtUCC_id").value = "";
                    document.getElementById("lstSegmentid").value = "";
                    document.getElementById("txtCC_ID").value = "";
                    document.getElementById("txtCM_ID").value = "";
                    document.getElementById("txtTM_ID").value = "";
                    document.getElementById("txt_CP_ID").value = "";
                    document.getElementById("txtMargin_Pledge_Sequence_Number").value = "";
                    //Disable all fields of Normal pledge
                    document.getElementById("txtExchange_id").disabled = true;
                    document.getElementById("TxtUCC_id").disabled = true;
                    document.getElementById("lstSegmentid").disabled = true;
                    document.getElementById("txtCC_ID").disabled = true;
                    document.getElementById("txtCM_ID").disabled = true;
                    document.getElementById("txtTM_ID").disabled = true;
                    document.getElementById("txt_CP_ID").disabled = true;
                    document.getElementById("txtMargin_Pledge_Sequence_Number").disabled = true;
                } else {
                    document.getElementById("txtExchange_id").disabled = false;
                    document.getElementById("TxtUCC_id").disabled = false;
                    document.getElementById("lstSegmentid").disabled = false;
                    document.getElementById("txtCC_ID").disabled = false;
                    document.getElementById("txtCM_ID").disabled = false;
                    document.getElementById("txtTM_ID").disabled = false;
                    document.getElementById("txt_CP_ID").disabled = false;
                    document.getElementById("txtMargin_Pledge_Sequence_Number").disabled = false;
                }
            }

		</script>
	</HEAD>
	<body onload="body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 50px"><asp:label id="lblMessage" Width="563px" runat="server" ForeColor="#C00000"></asp:label>
			<TABLE id="Table1" width="80%" align="center">
				<TR>
					<td>
						<form id="DematInstruction" method="post" runat="server">
							<table id="Table2">
								<TR>
									<TD>
										<DIV class="pagetitle" id="lblTitle" style="WIDTH: 344px; DISPLAY: inline; HEIGHT: 15px"
											align="left" runat="server" ms_positioning="FlowLayout">Pledge 
											Initiation&nbsp;Instruction</DIV>
									</TD>
								</TR>
							</table>
							<table id="Table3" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="100%">
								<TR>
									<TD width="20%"><asp:label id="lblInstruction" runat="server">Instruction Id</asp:label></TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstId" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="14" size="12" name="txtInstId" runat="server">&nbsp;</TD>
									<TD width="20%">Business Date&nbsp;</TD>
									<TD width="30%"><INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 74px; HEIGHT: 20px" readOnly
											size="7" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td width="20%">
										<P>Slip Number</P>
									</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 46px; HEIGHT: 20px" tabIndex="1"
											maxLength="8" size="6" name="txtSlipSeries" runat="server" onchange="txtSlipNo_OnChange();"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 91px; HEIGHT: 20px" tabIndex="1"
											maxLength="16" size="10" name="txtSlipNo" runat="server" onchange="txtSlipNo_OnChange();">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="1" runat="server" value="Save">...</BUTTON></td>
									<td width="20%">Inst&nbsp;Sr No&nbsp;&nbsp;</td>
									<td width="30%"><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 74px; HEIGHT: 20px" tabIndex="2"
											size="7" value="1" name="txtSlipSrNo" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
											runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
											runat="server">
									</td>
								</tr>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD width="20%">Instruction No</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server">&nbsp;</TD>
									<TD width="20%">Instruction Status</TD>
									<TD width="30%"><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id&nbsp;</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtClientDpId" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" size="5" name="txtClientDPID" Width="137" runat="server" Height="20"><INPUT class="InputText" id="txtClientId" onblur="addZerosToLeft(this);GetHolderInfo_HouseClient();"
											style="WIDTH: 75px; HEIGHT: 20px" tabIndex="3" maxLength="8" size="6" name="txtClientId" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
											tabIndex="3" name="cmdSearchClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtClientName" Width="271" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>Pledgee Details</STRONG></TD>
									<TD colSpan="2"><INPUT id="hdnClientTimeStamp" type="hidden" name="Hidden1" runat="server"></TD>
								</TR>
								<TR>
									<TD>DP Id</TD>
									<TD><INPUT class="InputText" id="txtPledgeeDPId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4"
											maxLength="8" onchange="txtPledgeeDPId_onChange();" name="txtPledgeeDPId" Width="137"
											runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeeDP" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchPledgeeDP_OnClick();"
											tabIndex="5" name="cmdSearchPledgeeDP" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtPledgeeDPName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" value="HOUSE DP NAME" name="txtPledgeeDPName" Width="271" runat="server"
											Height="20"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">Client 
										Id</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"><INPUT class="InputText" id="txtPledgeeClientDpId" style="WIDTH: 62px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="8" size="5" name="txtPledgeeClientDpId" Width="137" runat="server" Height="20"><INPUT class="InputText" id="txtPledgeeClientId" onblur="addZerosToLeft(this);GetHolderInfo();"
											style="WIDTH: 75px; HEIGHT: 20px" tabIndex="5" maxLength="8" size="9" name="txtPledgeeClientId" Width="137" runat="server" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledgeeClient" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchPledgeeClient_OnClick();" tabIndex="5" name="cmdSearchPledgeeClient" runat="server" value="Save">...</BUTTON></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"
										colSpan="2"><INPUT class="InputText" id="txtPledgeeClientName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											maxLength="0" size="35" name="txtPledgeeClientName" Width="271" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="6"
											maxLength="12" onchange="clearISINName();" name="txtISINNo" Width="134" runat="server"
											Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											tabIndex="6" name="cmd" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2"><INPUT class="InputText" id="txtISINShortName" style="HEIGHT: 20px" tabIndex="-1" readOnly
											size="35" name="txtISINShortName" Width="271" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD>Balance Type</TD>
									<TD><INPUT id="optFreeBal" onclick="optFreeBal_onClick();" tabIndex="7" type="radio" value="optFreeBal"
											name="optBalanceType" runat="server" CHECKED>&nbsp;Free &nbsp;<INPUT id="optLockinBal" onclick="optLockinBal_onClick();" tabIndex="8" type="radio" value="optLockinBal"
											name="optBalanceType" runat="server">&nbsp;Lockin</TD>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Lockin Id</TD>
									<TD><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtLockinId" class="InputText" maxLength="16"
											width="134" height="20" name="txtLockinId" runat="server" disabled>&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdLockinId" class="InputButton" onclick="cmdLockinId_Onclick();"
											name="cmd" runat="server" value="..." disabled>...</BUTTON></TD>
									<TD>Execution Date</TD>
									<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="12"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
								</TR>
								<TR>
									<TD>Lockin Details Reason</TD>
									<TD><SELECT id="lstLockReason" style="WIDTH: 156px" tabIndex="9" name="lstLockReason" runat="server">
										</SELECT></TD>
									<TD>Lockin Release&nbsp;Date</TD>
									<TD><INPUT class="inputtext" id="txtDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="10" maxLength="10"
											value="dd/mm/yyyy" name="txtDate" runat="server">&nbsp; <INPUT class="inputtext" id="txtLockReleaseDt" style="WIDTH: 80px; DISPLAY: none; HEIGHT: 20px"
											tabIndex="7" maxLength="10" value="dd/mm/yyyy" name="txtLockReleaseDt" runat="server"></TD>
								</TR>
								<TR>
									<TD>Pledged Qty</TD>
									<TD><INPUT class="InputText" id="txtPledgedQty" dir="rtl" style="WIDTH: 136px; HEIGHT: 20px"
											tabIndex="11" maxLength="15" size="17" name="txtPledgedQty" Width="134" runat="server">&nbsp;<INPUT class="InputButton" id="cmdHoldings" title="Holding" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											onclick="cmdHoldings_Click();" tabIndex="12" type="button" value="H" name="cmdHoldings" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdValuation" title="Valuation" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											onclick="cmdValuation_onclick();" tabIndex="13" name="cmd" runat="server" value="...">V</BUTTON>&nbsp;</TD>
                                    <td colSpan="2">  <span id="NumerWords"></span></td> 
									
								</TR>
                                
								<TR>
									<TD>Pledge Value</TD>
									<TD><INPUT class="InputText" id="txtPledgeValue" dir="rtl" style="WIDTH: 136px; HEIGHT: 20px"
											tabIndex="14" maxLength="12" size="17" name="txtPledgeValue" Width="134" runat="server"></TD>
									<TD>Pledge Expiry&nbsp;Date</TD>
									<TD><INPUT class="InputText" id="txtExpiryDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
											maxLength="10" size="8" value="dd/mm/yyyy" name="txtExpiryDate" runat="server"></TD>
								</TR>
								<TR>
									<TD>Agreement No</TD>
									<TD><INPUT class="InputText" id="txtAgreementNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="16"
											maxLength="20" name="txtAgreementNo" Width="134" runat="server" Height="20">&nbsp;</TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason
									</TD>
									<TD colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="17" name="txtBORejReason"
											cols="48" runat="server">										</TEXTAREA></TD>
								</TR>
								<TR id="DPMRej1" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason 1</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtDPMRejReason1" runat="server"></TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 388px; HEIGHT: 20px" tabIndex="18"
											size="59" name="txtRemarks" Width="202" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;<INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnmode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1"
											name="hdnmode" runat="server">
                                        
									</TD>
									<TD colSpan="2">&nbsp; <INPUT id="chkBillable" disabled tabIndex="19" type="checkbox" CHECKED name="chkBillable"
											Width="68" runat="server">&nbsp;Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="chkFAX" disabled tabIndex="18" type="checkbox" name="chkFAX" Width="108" runat="server">&nbsp;FAX 
										Indemnity</TD>
								</TR>

                                <%--//added by kiran--%>
                                <TR>
									<TD  >Pledge Identifier</TD>
                                    <TD ><SELECT id="ddlPledgeidentifier" onchange="PledgeIdentifier_onChange()" style="WIDTH: 156px"  name="ddlPledgeidentifier" runat="server" >
										<OPTION value="" selected>Normal Pledge</OPTION>	
                                        <OPTION value="MP" >Margin Pledge</OPTION>
											<OPTION value="MR">Margin Repledge</OPTION>
										</SELECT></TD>
									<TD  >Exchange ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtExchange_id" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="2"  name="txtExchange_id"  runat="server" Height="20">
                                        <%--<SELECT id="lstExchangeid" style="WIDTH: 156px; height: 19px;" tabIndex="7" name="lstExchangeid" runat="server" >
											<OPTION value="01" >NSE</OPTION>
											<OPTION value="02">BSE</OPTION>
                                            <OPTION value="03">MSE</OPTION>
                                            </SELECT>--%>
								</TR>

                               

                                <TR>
									<TD  >UCC id</TD>
                                    <TD >
                                        <INPUT class="InputText" id="TxtUCC_id" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="11"  name="TxtUCC_id"  runat="server" Height="20">
                                    </TD>
									<TD  >Segment ID</TD>
                                    <TD >

                                        <SELECT id="lstSegmentid" style="WIDTH: 156px; height: 19px;" tabIndex="7" name="lstSegmentid" runat="server" >
											<OPTION value="" >--select--</OPTION>
                                            <OPTION value="CM" >Cash segment</OPTION>
											<OPTION value="FO">Equity Derivatives Segment</OPTION>
                                            <OPTION value="CD">Currency Derivative Segment</OPTION>

                                            <OPTION value="DT" >Debt Segment</OPTION>
											<OPTION value="CO">Commodity Derivatives Segment</OPTION>
                                            <OPTION value="SB">SLB Segment</OPTION>
                                            <OPTION value="AL">All Segments</OPTION>
                                            </SELECT>

                                        <%--<INPUT class="InputText" id="txtSegment_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="2"  name="txtSegment_ID"  runat="server" Height="20">--%>
                                    </TD>
								</TR>
                                <TR>
									<TD  >CC ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtCC_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="2"  name="txtCC_ID"  runat="server" Height="20">
                                    </TD>
									<TD  >CM ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtCM_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="8"  name="txtCM_ID"  runat="server" Height="20">
                                    </TD>
								</TR>

                                <TR>
									<TD  >TM ID </TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtTM_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="12"  name="txtTM_ID"  runat="server" Height="20">
                                    </TD>
									<TD  >CP ID</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txt_CP_ID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="12"  name="txt_CP_ID"  runat="server" Height="20">
                                    </TD>
								</TR>

                                

                                <%--<TR>
									<TD  >Entity Identifier</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtEntity_Identifier" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="2"  name="txtEntity_Identifier"  runat="server" Height="20">
                                    </TD>
								</TR>--%>

                                <TR>
									<TD  >Margin Pledge Sequence Number</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtMargin_Pledge_Sequence_Number" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="10"  name="txtMargin_Pledge_Sequence_Number"  runat="server" Height="20">
                                    </TD>
								</TR>
                                <%--end--%>

                                <%--CDSL DDPI Circular--%>
                                <TR>
									<TD>Pledge Reason Code</TD>
                                    <TD>
                                        <SELECT id="lstPledgeReasonCode" style="WIDTH: 200px"  name="lstPledgeReasonCode" runat="server" >
										    <OPTION value="0" selected>Select</OPTION>	
                                            <%--<OPTION value="1" >Collateral -Debt issuance by Co./Grp Co.</OPTION>
										    <OPTION value="2">Collateral for loan by Company/Group Co.</OPTION>
                                            <OPTION value="3">Collateral for loan by the Third Party</OPTION>
                                            <OPTION value="4">Margin Pledge/MTF for Exchange Trade</OPTION>
                                            <OPTION value="5">Personal use by promoters and PACs</OPTION>--%>
										</SELECT>
                                        <%--<asp:DropDownList Style="heigth: 20px" ID="ddlPan_Flag" TabIndex="7" Width="150" runat="server" >
                                          </asp:DropDownList>--%>
                                    </TD>
                                    <TD  >Master POA Id</TD>
                                    <TD >
                                        <INPUT class="InputText" id="txtMasterPOAID" style="WIDTH: 125px; HEIGHT: 20px"  maxLength="16"  name="txtMasterPOAID"  runat="server" Height="20">
                                    </TD>
								</TR>
                                <%--end--%>

								<TR>
									<TD align="right" colSpan="4">
                                        <INPUT id="hdnOPMode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnOPMode" runat="server">
                                        <INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" value="FALSE" name="hdnWarnings" runat="server">
                                        <INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnSuppressWarnings" runat="server">
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4">
										<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														tabIndex="18" maxLength="1" size="1" value="A" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" tabIndex="19"
														readOnly maxLength="3" size="1" value="00F" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														tabIndex="20" maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														tabIndex="21" maxLength="7" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="CancelInst();"
											tabIndex="22" type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											tabIndex="23" type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" tabIndex="24" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="cmdPrev_Click();" tabIndex="26" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdNext_Click()"
											type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" accessKey="R" tabIndex="23" Width="90px" runat="server" Height="20px"
											Text="Reset" BorderStyle="Groove" CssClass="inputButton" Visible="False"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="ClearNewDetails();" type="submit" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return(validateForm());" tabIndex="18" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="W"
											onclick="return(validateForm());" tabIndex="20" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveAcTransferDetails" style="CLIP: rect(auto auto auto auto); WIDTH: 80px; HEIGHT: 20px"
											accessKey="P" onclick="return(validateForm());" tabIndex="21" type="submit" value="Save &amp; Copy" name="cmdSaveAcTransferDetails" runat="server"><INPUT class="InputButton" id="cmdConfirm" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
											onclick="return (validateForm())" type="submit" value="Confirm" name="cmdConfirm" runat="server"><BUTTON class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="return ClearDetails();" tabIndex="24" runat="server">Clear</BUTTON><asp:button id="cmdBack" tabIndex="22" Width="80px" runat="server" Height="20px" Text="Back"
											BorderStyle="Groove" CssClass="inputButton"></asp:button>
									</TD>
								</TR>
							</table>
							<table id="Table4" width="100%">
								<TR id="SignatureHead">
									<TD class="pagetitle" align="left" width="50%" colSpan="2">Client Signature</TD>
									<TD class="pagetitle" align="left" width="50%" colSpan="2">POA Signature</TD>
									<TD align="left"></TD>
								</TR>
								<TR id="SignatureFrame">
									<TD align="left" colSpan="2"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<TD align="left" colSpan="2"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 244px"></IFRAME>
									</TD>
									<td align="left"></td>
								</TR>
							</table>
						</form>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\help_PledgeInst.htm#PledgeInitiation"
			name="hdnHelpFileName">
		<div id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></div>
	</body>
</HTML>

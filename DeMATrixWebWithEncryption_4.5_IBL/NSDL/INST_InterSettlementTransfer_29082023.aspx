<%@ Page language="c#" Codebehind="INST_InterSettlementTransfer.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_InterSettlementTransfer"  %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DematInstruction</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/DefaultValues.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		// global script variable 
		var clientCategoryCode ;			
		var remarkRequired = ""; 	
				 
		var lstTargetCcInfo = "";
		var lstMarketType = "";
		var lstTargetMarketType = "";
		
		var selectedCC ;
		var selectedMarket ;								
		var selectedTargetMarket ;		
		var bLoadDefaults;

		function cmdNext_Click()
			{
				try
				{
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
					var ShowNextInstCriteria = getKeyValueSetting('ShowNextInstCriteria','NSDL') ;
					if(ShowNextInstCriteria == "cache" || ShowNextInstCriteria == "Cache" || ShowNextInstCriteria == "CACHE")
					{
						document.all("hdnNextInstId").value = currInstId;
						alert("No records to display");		
						return true;
					}
					
					var newInstId = currInstId.substring(0,7);
					var newIncrementalNo = currInstId.substring(7,14);
					newIncrementalNo = (newIncrementalNo * 1) + (1* 1) ;
					//alert(newIncrementalNo);
					//alert(newInstId);
					
					newIncrementalNo = newIncrementalNo + '';
					var len1 = newIncrementalNo.length;
					var zeros = '0000000';
					newIncrementalNo =zeros.substring(0,7-len1) + ''+ newIncrementalNo ;
					newInstId = newInstId + '' +newIncrementalNo ; 
					
					document.all("hdnNextInstId").value =newInstId;
					
					//document.all("hdnNextInstId").value = currInstId;
					//alert("No records to display");		
					return true;
					
					//document.all("hdnNextInstId").value = currInstId;
					//alert("No records to display");		
					//return true;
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
					//alert("No records to display");
					return true;
				}
		}
				
	function RejectInst()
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
			
			var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
			var InstCode;
			
			InstCode="C";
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
	
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode ;
			
		instCode="C";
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
			var InstId =  document.all("txtInstId").value;
			var RejReasonCode= document.all("hdnRejectionCode").value;
			var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
			var InstCode;
		
			if(document.all("hdnRejectionCode").value == "0")
			{
				alert ("Please select rejection reason ");
				return false;		 
			}	
		

			InstCode="C";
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
		//Added on 10-May
			//alert("hdnHasWarnings:"+document.all("hdnHasWarnings").value );
			try
			{
				var InstId =  document.all("txtInstId").value;
				var ClientTimeStamp = document.all("hdnClientTimeStamp").value;
				var InstCode;
				var sInstId="";
				InstCode="C";
				sInstId = InstId+'$'+ClientTimeStamp;
				
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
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
				//alert("szReply:"+szReply);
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
					return cmdNext_Click();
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
	
		function getScannedSlipInputs()
		{
			
			//alert("inside account transfer form.");
			//var tdisp = document.all("hdnInstructionCode").value + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("values returning is: "+tdisp);
			//return document.all("e" + '/' + document.all("hdnSlipSeries").value  + '/' + document.all("hdnSlipNo").value;
			//alert("txtSlipSeries"+document.all("txtSlipSeries").value);
			//alert("txtSlipNo"+document.all("txtSlipNo").value);
			var InstCode='C';
			
			//var retStr = InstCode + '/' + document.all("txtSlipSeries").value  + '/' + document.all("txtSlipNo").value;
			
			var retStr = InstCode + '~' + document.all("txtSlipSeries").value  + '~' + document.all("txtSlipNo").value + '~' + document.all("txtExecutionDate").value + '~' + "NSDL";

			return retStr ;
			
		}
	function ClearDetails()
	 {
			document.all("txtClientId").value  = "";
			document.all("txtClientName").value = "";
			document.all("txtExecutionDate").value = "";
			document.all("txtFromSettlementNo").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtClientId").value = "";
			document.all("txtClientName").value = "";
			document.all("txtExecutionDate").value = document.all("txtBusinessDate").value ;
			document.all("txtFromSettlementNo").value = "";
			document.all("txtISINNo").value = "";
			document.all("txtISINShortName").value  = "";
			document.all("txtQuantity").value = "";
			document.all("txtRemarks").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtSlipSeries").value = "";
			document.all("txtSlipSrNo").value = "";
			document.all("txtToSettlementNo").value = "";
			document.all("lstCcInfo").value = "0";
			document.all("lstMarketType").value  = "0";
			document.all("lstTargetMarketType").value  = "0";
			document.all("divErrors").innerHTML="";
			document.all("divErrors").style.display="none";		
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.display="none";	
			document.all("txtEntryBy").value = "";
			document.all("txtAuthoBy").value = "";
			document.all("txtAuthoBy2").value = "";
			document.all("txtLastModifiedBy").value = "";
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
			return true;
	 }	
	 function ClearNewDetails()
	 {	
		document.all("txtSlipSrNo").value = (document.all("hdnInstPunched").value * 1)+1;
		document.all("txtISINNo").value = "";
		document.all("txtISINShortName").value  = "";
		document.all("txtQuantity").value = "";
		document.all("lblMessage").value=""
	 }	
	
	function getSignatureClientId()
	{
		return document.all("txtClientId").value;
	}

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
		e.name == "txtExecutionDate"  
			)
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
	
	// numbers         
	else if (e.name == "txtFromMarketType"  ||
				e.name == "txtToMarketType" ||
				e.name == "txtClientId" ||
				e.name == "txtSlipNo" ||
				e.name == "txtSlipSrNo" 				
				)
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}      
	else if (e.name == "txtQuantity")
	{        
	    e.onkeypress = new Function("eventHandler('QUANTITY','')");
	    e.onkeyup = new Function("NumberstoWords('txtQuantity','NumerWords');");
		continue;
	}        
	else if (e.name == "txtISINNo")
	{        
		
		e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
		continue;
	}     	
	else if (e.name == "txtSlipSeries" ||   e.name == "txtFromCCId" )
	   {
		e.onkeypress = new Function ("eventHandler('SLIP','')") ;	
		continue;
	}        
	else
	{
	var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
	e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
	continue;
	} 
	
		}
		NumberstoWords('txtQuantity', 'NumerWords');
	}
		
	//-----------------------------------
	
	function loadCcMarketDetails()
	{
		CacheCmBpCcDetails();
		populateCcInfo('lstCcInfo','lstMarketType');
		//populateCcInfo('lstCcInfo','lstTargetMarketType');
		
		if (selectedCC  != null)	
		{								
			document.all("lstCcInfo").value=selectedCC;
			CcInfo_onchange('lstCcInfo','lstMarketType');
			CcInfo_onchange('lstCcInfo','lstTargetMarketType');
		}	
		
		if (selectedMarket != null)													
					document.all("lstMarketType").value= selectedMarket ;
			
		if (selectedTargetMarket != null)													
					document.all("lstTargetMarketType").value= selectedTargetMarket ;
	}
	
	function body_onload()
	{
        //Block Mechanism
        chkShowCPCode_onclick();

		if (bLoadDefaults)
		{
			
			loadDefaultValues();	
			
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
			
		if(document.all("cmdSaveCopy")!=null)
		{
			if(document.all("cmdSaveCopy").value!="Update")
			{
				document.all("cmdSaveCopy").accessKey="P";
			}
		}
		try{
			document.all("hdnRejectionCode").value == "0"
			}catch(e){}
		addhandlers(document.forms[0].all);
		InitializeMenuArea();	
		loadCcMarketDetails();
		if (selectedMarket != null)													
					document.all("lstMarketType").value= selectedMarket ;

		if (selectedTargetMarket != null)													
					document.all("lstTargetMarketType").value= selectedTargetMarket ;

		var BranchCode = "";
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
		if(showSignatureToBranch(BranchCode)) 
		{
			if(document.all("txtClientId").value.length==0)
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
			}
			else
			{
				getClientSignature('',document.all("txtClientId").value);
			}	
		}
		else
		{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
		}		
		if(selectedCC == "0")
		{
		document.all("lstCcInfo").value=0 ;
		document.all("lstMarketType").value= 0 ;
		document.all("lstTargetMarketType").value= 0;
		document.all("txtFromSettlementNo").value= 0 ;
		document.all("txtToSettlementNo").value= 0 ;
		ClearDetails();
		}
		
		try{ document.all("txtSlipSeries").focus();  }catch(e){}
		var mSlipNo = trim(document.all("txtSlipNo").value);
		var mIsin = trim(document.all("txtISINNo").value);
		if((mSlipNo != "") && (mIsin=="" || mIsin=="IN"))
		{
		document.all("txtISINNo").focus(); 
		}
		document.all("txtBusinessDate").readOnly = true;		
	}
				
	function ErrLink_Onclick(name)
	{
		var oControl =  document.all(name);
		oControl.focus(); 		
		//oControl.select();
	}
	//---------------------------------
	function validateForm()		
	{
	var sErrors="";
	if(document.all("txtSlipNo").value.length==0)		
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtSlipNo\")'>Required : SlipNo</a> ";

	if(document.all("txtSlipSrNo").value.length==0)
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtSlipSrNo\")'>Required : Slip Serial No</a> ";		
		
	else if(document.all("txtSlipSrNo").value == 0)		
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtSlipSrNo\")'>Slip serial Number must be greater than 1</a> ";
		
	if(document.all("txtClientId").value.length==0)	
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtClientId\")'>Required : Source Client Id</a> ";		
	 	
	
	 if(document.all("lstCcInfo").value*1 <=0)		
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"lstCcInfo\")'>Required : From CC Id</a> ";
			
	 if(document.all("lstMarketType").value*1 <=0 )		
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"lstMarketType\")'>Required : From Market Type</a> ";
			
	 if(document.all("lstTargetMarketType").value*1 <=0 )	
	 	sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"lstTargetMarketType\")'>Required : To Market Type</a> ";
		
	if(document.all("txtFromSettlementNo").value.length==0)
	 	sErrors = sErrors +"<LI>" + "Required : From Settlement No";				 	
			
	if(document.all("txtToSettlementNo").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : To Settlement No";													
		
			
	if(document.all("txtISINNo").value.length==0)	
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtISINNo\")'>Required : ISIN</a> ";

	if(document.all("txtQuantity").value.length==0)		
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtQuantity\")'>Required : Quantity</a> ";
	else
	{
		var qty = 0;	
		qty = document.all("txtQuantity").value;
		qty = qty * 1; 
		if (qty == 0)
		{
			sErrors = sErrors +"<LI>" + "Quantity cannot be zero";
		}	
		
		if(!ValidateQuantity(document.all("txtQuantity").value))
		{
			return false;
		}
	}	

	var sdate =  document.all("txtExecutionDate").value
	if(sdate.length==0)		
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtExecutionDate\")'>Required : Execution Date</a> ";		
	else if (isDate(sdate)==0)	
		sErrors = sErrors +"<LI> <a onclick='ErrLink_Onclick(\"txtExecutionDate\")'>Execution date Invalid</a> ";

	if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
	{
	 
		var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
		if(RetVal==false)
			return false;
	}
	if (remarkRequired== "Y" && document.all("txtRemarks").value=="")				
	{
		document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;
	}

        //Block Mechanism Circular
        //if (document.all("ChkCustTranFlag").checked == true) {
        //    if (document.all("txtCPCode").value.trim() == "")
        //        sErrors = sErrors + "<LI>" + "CP Code is mandatory";
        //}

        //if (document.all("txtClientUCC").value.trim() == "")
        //   sErrors = sErrors + "<LI>" + "Client UCC is mandatory";

        //if (document.all("txtTradingMemberId").value.trim() == "")
        //   sErrors = sErrors + "<LI>" + "Trading Member Id is mandatory";

        //if (document.all("lstExchnageId").value == "00")
        //   sErrors = sErrors + "<LI>" + "Exchnage Id is mandatory";

        //if (document.all("lstSegmentId").value == "00")
        //   sErrors = sErrors + "<LI>" + "Segment Id is mandatory";

        //if (document.all("txtClientPan").value == "")
        //    sErrors = sErrors + "<LI>" + "Client Pan is mandatory";

	if(sErrors=="")
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";	
	}
 else
	{
		document.all("divErrors").innerHTML = sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";		 
		return false;			 
    }	
}

		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Messages";	
				}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Messages";
			}
		}	
		function cmdSearchISIN_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if(retVal != null)
			{
			document.all("txtISINNo").value=retVal.Isin;
			document.all("txtISINShortName").value=retVal.CompanyName + "[" + retVal.IsinShortName + "]";
			}
			return;
		}

		function cmdSearchClient_OnClick()
		{ 
		
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="CM";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId;
				document.all("txtClientName").value=retVal.ShortName;			
				document.all("lstCcInfo").value= retVal.CcId;
				CcInfo_onchange('lstCcInfo','lstMarketType');						
				CcInfo_onchange('lstCcInfo','lstTargetMarketType');
				if(retVal.FaxIndemnity=="Y" || retVal.FaxIndemnity=="y")
					document.all("chkFax").checked=true;
				else
					document.all("chkFax").checked=false;
			}
			return;
		}		
	
	function setCmCcId(ClientId)
	{
		var oldCcId = document.getElementById("lstCcInfo").value;
		var sCcId = getCmCcId(ClientId);
		if(sCcId != null)
		{
			document.all("lstCcInfo").value= sCcId;
			//if(oldCcId != sCcId)
			{
				CcInfo_onchange('lstCcInfo','lstMarketType');						
				CcInfo_onchange('lstCcInfo','lstTargetMarketType');
			}
		}
	}

	  
		function cmdSearchSlipNo_Onclick()
		{
		
			if(document.all("txtSlipNo").disabled==true)
			{
				document.all("cmdSearchSlipNo").blur();
				return;
			}
			
			var retVal;
			var oArg = new Object();	
			oArg.InstType = 'C';
			retVal = window.showModalDialog("../NSDL/FrameInwardSlipsHelpList.htm",oArg); 		
			if (retVal != null)
			{
				
				oRemark = document.all("txtRemarks") ; 		
				if (remarkRequired== "Y")				
					oRemark.value  =  retVal.SlipSeries+retVal.SlipNo;		
		
		 		document.all("txtExecutionDate").value=retVal.ExecutionDate;
		 		document.all("txtSlipSeries").value=retVal.SlipSeries;
		 		if(retVal.InstCount!=retVal.ActualInst)
					document.all("txtSlipSrNo").value=(retVal.ActualInst * 1) + 1;
				document.all("hdnInstCount").value=retVal.InstCount;
				document.all("hdnInstPunched").value=retVal.ActualInst;
		 		document.all("txtSlipNo").value=retVal.SlipNo;
				document.all("txtClientId").value=retVal.ClientId;				
				document.all("txtClientName").value=retVal.FirstHolderName;				
				document.all("lstCcInfo").value=retVal.CCId;
				document.all("txtSlipSrNo").value=retVal.InstSrNo;
				if(retVal.FaxIndemnity=="Y" || retVal.FaxIndemnity=="y")
					document.all("chkFax").checked=true;
				else
					document.all("chkFax").checked=false;
			}
			if(document.all("txtClientId").value != "")
			{	
				setCmCcId(document.all("txtClientId").value);
			}
			CcInfo_onchange('lstCcInfo','lstMarketType');
			CcInfo_onchange('lstCcInfo','lstTargetMarketType');
			txtSlipNo_onChange();
			return;
		}		
		
		function cmdSearchSettlementNo_Onclick()
		{
			var CCId;
			var MarketType;
			var retVal;
			
			CCId = document.all("lstCcInfo").value;
			var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var oSrcBtn  = event.srcElement;
			if(oSrcBtn.name == "cmdSearchFromSettlementNo")			
			{
			MarketType= document.all("lstMarketType").value;
			if(MarketType=="")
				{
					alert("Please Select From Market Type");
				}
			else 
				{					
					retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType); 
					if (retVal != null)
					{
						document.all("txtFromSettlementNo").value=retVal.SettlementNo;				
						document.all("lblDeadLineDateFromSttmt").innerHTML = retVal.DeadLineDate;					
					}
				}				
			}
			else 
			{
			MarketType = document.all("lstTargetMarketType").value;
			if(MarketType=="")
				{
					alert("Please Select To Market Type");
				}
				else 
				{		
					var DeadLineDate = 'GE'+ BusinessDate;									
					retVal = window.showModalDialog("SettlementNoHelpList.aspx?ccid="+CCId+"&markettype="+MarketType+"&deadlinedate="+DeadLineDate); 
					if (retVal != null)
					{
						document.all("txtToSettlementNo").value=retVal.SettlementNo;
						document.all("lblDeadLineDateToSttmt").innerHTML = retVal.DeadLineDate;			
					}
				}			
			}
		}
		
		function cmdValuation_onclick()
	{
		var IsinNo = document.all("txtISINNo").value;
		var Quantity = document.all("txtQuantity").value;
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
		getValuation(IsinNo,Quantity,BusinessDate);
		
		/*if((Quantity == 0 ) || (Quantity.length == 0))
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
			//alert(sErr);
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
		alert(sValuation);		*/
		return;
	}	
	function cmdHoldings_Click()
	{
		var sClient;
		var sISIN;
		var sDate;
		if(document.all("txtClientId").value.length==0)
		{
			alert("Please enter Source Client ID");
			return;
		}
		else
		{sClient = document.all("txtClientId").value;	}
			
		if( document.all("txtISINNo").value.length==0)
		{
			 ("Please enter ISIN");
			return;
		}
			
		else
			{sISIN = document.all("txtISINNo").value;}
		
		
		sDate = document.all("txtBusinessDate").value;
		var retVal;
		var oArg = new Object();
		oArg.clientid=sClient;
		oArg.isin=sISIN;
		oArg.date=sDate;
		retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm",oArg); 
	}

	function ShowErrorForNoNextRecord()
	{
	
	
	}
	
	function txtSlipNo_onChange()
	{
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("lstCcInfo").value=0 ;
		if(document.all("txtSlipNo").value !="")
		{	
			GET_DECRIPTION_FOR_CODE('INTERSETTL','INWARDSLIPS','C'+','+ document.all('txtSlipSeries').value+','+ document.all("txtSlipNo").value,'optDelivery,txtSlipSeries,txtSlipNo,txtSlipSrNo,txtClientId,txtClientName,chkFAX,lstCcInfo,txtExecutionDate');
			setCmCcId(document.all('txtClientId').value); 
			GET_DECRIPTION_FOR_CODE('INTERSETTL','HOLDER',document.all('txtClientId').value,'txtClientName,txtSecondHolderName,txtThirdHolderName');
		}
	}

    //Block Meachanism Circular
    function chkShowCPCode_onclick() {
        if (document.all("ChkCustTranFlag").checked) {
            document.getElementById("TRCPCode").style.display = "block";
        }
        else {
            document.getElementById("TRCPCode").style.display = "none";
            document.all("txtCPCode").value="";
        }
    }
		</script>
	</HEAD>
	<body tabIndex="-1" onload="body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 10px; LEFT: 38px"
			tabIndex="-1">
			<TABLE tabIndex="-1" width="100%" align="center" border="0">
				<TR>
					<td>
						<form id="DematInstruction" tabIndex="-1" method="post" runat="server">
							<table>
								<TR>
									<TD>
										<DIV id="lblPageTitle" style="DISPLAY: inline" runat="server"><asp:label id="lblTitle" runat="server" Width="339px" Font-Bold="True" Font-Size="X-Small"
												CssClass="pageTitle">Inter Settlement Transfer Instruction</asp:label></DIV>
									</TD>
								</TR>
								<TR>
									<TD><asp:label id="lblMessage" runat="server" Width="444px" ForeColor="#C00000"></asp:label></TD>
								</TR>
							</table>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								width="95%" align="center" border="0">
								<TR>
									<TD width="25%"></TD>
									<TD width="35%">&nbsp;<INPUT id="hdnDefaultValuesXml" style="WIDTH: 10px; HEIGHT: 22px" type="hidden" size="1"
											name="hdnDefaultValuesXml" runat="server"></TD>
									<TD width="20%">&nbsp;
										<asp:label id="lblinstid" runat="server">Inst Id</asp:label>&nbsp; <INPUT class="InputText" id="txtInstId" style="WIDTH: 106px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="7" name="txtInstId" runat="server"></TD>
									<TD width="20%">Business Date <INPUT class="InputText" id="txtBusinessDate" style="WIDTH: 72px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="6" name="txtBusinessDate" runat="server" disabled></TD>
								</TR>
								<tr>
									<td>Slip Number</td>
									<td><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" size="5" name="txtSlipSeries" runat="server"><INPUT class="InputText" id="txtSlipNo" style="WIDTH: 123px; HEIGHT: 20px" tabIndex="0"
											maxLength="16" size="15" name="txtSlipNo" runat="server" onchange="txtSlipNo_onChange();">&nbsp;<BUTTON class="InputButton" id="cmdSearchSlipNo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchSlipNo_Onclick();"
											tabIndex="0" runat="server" value="Save">...</BUTTON></td>
									<td>&nbsp;Inst Serial No <INPUT id="hdnCategoryCode" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1" name="hdnCategoryCode"
											runat="server"> <INPUT id="hdnClientTimeStamp" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"></td>
									<td><INPUT class="InputText" id="txtSlipSrNo" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="0"
											size="5" value="1" name="txtSlipSrNo" runat="server"> <INPUT id="hdnInstCount" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCount"
											runat="server">&nbsp; <INPUT id="hdnInstPunched" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstPunched"
											runat="server">
									</td>
								</tr>
								<TR id="InstrDtls" style="DISPLAY: none" runat="server">
									<TD>Instruction No</TD>
									<TD><INPUT class="InputText" id="txtInstrNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="-1"
											readOnly name="Text1" runat="server"></TD>
									<TD>&nbsp;Inst Status</TD>
									<TD><INPUT class="InputText" id="txtInstrStatus" style="WIDTH: 161px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="21" name="Text1" runat="server"></TD>
								</TR>
								<TR>
									<TD>CM Id&nbsp;</TD>
									<TD><INPUT class="InputText" id="txtClientId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" onchange="setCmCcId(this.value);GET_DECRIPTION_FOR_CODE('INTERSETTL','HOLDER',document.all('txtClientId').value,'txtClientName,txtSecondHolderName,txtThirdHolderName');"
											name="txtClientId" runat="server" Width="137" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
											tabIndex="0" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2">&nbsp;<INPUT class="InputText" id="txtClientName" style="WIDTH: 311px; HEIGHT: 20px" tabIndex="-1"
											readOnly maxLength="0" size="42" name="txtClientName" runat="server" Height="20"></TD>
								</TR>
								<TR>
									<TD colSpan="2"><STRONG>CC DETAILS</STRONG></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 0px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 0px solid">CC 
										Id</TD>
									<TD style="BORDER-BOTTOM: 0px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 0px solid"
										colSpan="3"><SELECT id="lstCcInfo" style="WIDTH: 284px" tabIndex="-1" onchange="CcInfo_onchange('lstCcInfo','lstMarketType');CcInfo_onchange('lstCcInfo','lstTargetMarketType');"
											name="lstCcInfo" runat="server">
											<OPTION value="0" selected>- Select CC Details -</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">From 
										Market Type</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">
										<P><SELECT id="lstMarketType" style="WIDTH: 166px" tabIndex="0" name="lstMarketType" runat="server">
												<OPTION value="0" selected>--Select Market Type---</OPTION>
											</SELECT></P>
									</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp; 
										From Settlement No
									</TD>
									<td style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp;<INPUT class="InputText" id="txtFromSettlementNo" style="WIDTH: 130px; HEIGHT: 20px" tabIndex="0"
											maxLength="7" name="txtFromSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFromSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchSettlementNo_Onclick();" tabIndex="0" name="cmdSearchFromSettlementNo" runat="server">...</BUTTON></td>
								</TR>
								<TR style="DISPLAY: none">
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp; 
										Deadline Date
									</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp;
										<DIV id="lblDeadLineDateFromSttmt" style="WIDTH: 179px; DISPLAY: inline; HEIGHT: 15px"
											runat="server" ms_positioning="FlowLayout"></DIV>
									</TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">To&nbsp;Market 
										Type</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">
										<P><SELECT id="lstTargetMarketType" style="WIDTH: 166px" tabIndex="0" name="lstTargetMarketType"
												runat="server">
												<OPTION value="0" selected>--Select Market Type---</OPTION>
											</SELECT></P>
									</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp; 
										To Settlement No
									</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp;<INPUT class="InputText" id="txtToSettlementNo" style="WIDTH: 130px; HEIGHT: 20px" tabIndex="0"
											maxLength="7" name="txtToSettlementNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchToSettlementNo" style="WIDTH: 20px; HEIGHT: 20px"
											onclick="cmdSearchSettlementNo_Onclick();" tabIndex="0" name="cmdSearchToSettlementNo" runat="server">...</BUTTON></TD>
								</TR>
								<TR>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid"></TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp; 
										Deadline Date
									</TD>
									<TD style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 0px solid; BORDER-TOP: 0px solid; BORDER-RIGHT: 0px solid">&nbsp;
										<DIV id="lblDeadLineDateToSttmt" style="WIDTH: 175px; DISPLAY: inline; HEIGHT: 15px"
											runat="server" ms_positioning="FlowLayout"></DIV>
									</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD colSpan="2"></TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="InputText" id="txtISINNo" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="0"
											maxLength="12" name="txtISINNo" onchange="GET_DECRIPTION_FOR_CODE('INTERSETTL','ISIN',this.value,'txtISINShortName,');"
											runat="server" Width="134" Height="20">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick();"
											tabIndex="0" name="cmd" runat="server" value="...">...</BUTTON></TD>
									<TD colSpan="2">&nbsp;<INPUT class="InputText" id="txtISINShortName" style="WIDTH: 311px; HEIGHT: 20px" tabIndex="-1"
											readOnly size="44" name="txtISINShortName" runat="server" Width="271" Height="20"></TD>
								</TR>
								<TR>
									<TD>Quantity</TD>
									<TD><INPUT class="InputText" id="txtQuantity" dir="rtl" style="WIDTH: 113px; HEIGHT: 20px"
											tabIndex="0" maxLength="15" size="13" name="txtQuantity" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdHolding" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											accessKey="h" onclick="cmdHoldings_Click();" name="cmd" runat="server" value="...">H</BUTTON>&nbsp;<BUTTON class="InputButton" id="cmdValuation" style="WIDTH: 20px; HEIGHT: 20px; FONT-WEIGHT: bold"
											accessKey="v" onclick="cmdValuation_onclick();" name="cmd" runat="server" value="...">V</BUTTON></TD >
									 <td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
                                <tr>
                                    <TD style="WIDTH: 244px">Execution Date</TD>
									<TD><INPUT class="InputText" id="txtExecutionDate" style="WIDTH: 79px; HEIGHT: 20px" tabIndex="0"
											maxLength="10" size="7" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
                                </tr>
								<TR>
									<TD onkeypress="toggleTblCertDetail()" style="HEIGHT: 16px; CURSOR: hand" onclick="toggleTblCertDetail()">Remarks</TD>
									<TD colSpan="3"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 402px; HEIGHT: 20px" tabIndex="0"
											size="61" name="txtRemarks" runat="server" maxLength="20"></TD>
								</TR>
								<TR id="BORej" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason</TD>
									<TD align="left" colSpan="3"><TEXTAREA id="txtBORejReason" style="WIDTH: 404px; HEIGHT: 32px" tabIndex="0" name="txtBORejReason"
											cols="48" runat="server">										</TEXTAREA></TD>
								</TR>
								<TR id="DPMRej1" style="DISPLAY: none" runat="server">
									<TD>Rejected Reason 1</TD>
									<TD align="left" colSpan="3"><INPUT class="InputText" id="txtDPMRejReason1" style="WIDTH: 402px; HEIGHT: 20px" disabled
											tabIndex="-1" name="txtDPMRejReason1" runat="server"></TD>
								</TR>
                                <%--Block Mechanism Circular  103 & 143 Policy-Annexure Start 05/08/2022--%>
                                <tr>
                                    <td>Client PAN</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientPan" class="InputText" name="txtClientPan" MaxLength="10" runat="server"></td>
                                    <td>Client UCC</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtClientUCC" class="InputText" name="txtClientUCC" MaxLength="11" runat="server"></td>
                                </tr>
                                <tr>
                                    <td>Trading Member ID</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtTradingMemberId" class="InputText" name="txtTradingMemberId" MaxLength="16" runat="server"></td>
                                    <td>Exchange ID</td>
                                    <td><SELECT id="lstExchnageId" runat="server" NAME="lstExchnageId" style="WIDTH: 150px">
												<option selected value="00">--Select--</option>
                                                <option value="01">NSE</option>
                                                <option value="02">BSE</option>
                                                <option value="03">MSEI</option>
                                                <option value="04">NCDEX</option>
                                                <option value="05">MCX</option>
                                                <option value="06">ICEX</option>
											</SELECT></td>
                                </tr>
                                <tr>
                                    <td>Segment ID</td>
                                    <td><SELECT id="lstSegmentId" runat="server" NAME="lstSegmentId" style="WIDTH: 200px">
												<option selected value="00">--Select--</option>
                                                <option value="01">Cash Market</option>
                                                <option value="02">Future and Options Physical</option>
                                                <option value="03">SLB</option>
                                                <option value="04">OFC</option>
                                                <option value="05">Debt</option>
                                                <option value="06">Auction Cash,SLB,FO</option>
                                                <option value="07">SME</option>
											</SELECT></td>   
                                    <td colspan="2"><asp:checkbox style="Z-INDEX: 0" id="ChkCustTranFlag" runat="server" WIDTH="508px" Text="Custodial Transaction Flag" onclick="chkShowCPCode_onclick()"></asp:checkbox></td>
                                </tr>
                                <tr id="TRCPCode" style="DISPLAY: none" runat="server">                                    
                                    <td>CP Code</td>
                                    <td><INPUT style="WIDTH: 150px; HEIGHT: 20px" id="txtCPCode" class="InputText" tabIndex="-1" name="txtCPCode" MaxLength="12" runat="server"></td>
                                </tr>
                                <%--Block Mechanism Circular  103 & 143 Policy-Annexure End 05/08/2022--%>
								<TR>
									<TD></TD>
									<TD><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server">&nbsp;<INPUT id="hdnNextInstId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnNextInstId"
											runat="server"></TD>
									<TD colSpan="2"><INPUT id="chkBillable" disabled tabIndex="0" type="checkbox" CHECKED name="chkBillable"
											runat="server" Width="68">Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT id="chkFAX" disabled tabIndex="0" type="checkbox" name="chkFAX" runat="server" Width="108">FAX 
										Indemnity</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 20px"></TD>
									<TD colSpan="3" style="HEIGHT: 20px" align="right">
										<TABLE id="tblSearchFilter" cellSpacing="1" cellPadding="1" width="332" border="1">
											<TR>
												<TD align="right">Search Filter<INPUT class="InputText" id="txtSearchInstCategory" onblur="addZerosToLeft(this)" style="WIDTH: 20px; HEIGHT: 20px"
														maxLength="1" size="1" value="A" name="txtSearchInstCategory" runat="server" Height="20" WIDTH="137"><INPUT class="InputText" id="txtSearchInstType" style="WIDTH: 31px; HEIGHT: 20px" readOnly
														maxLength="3" size="1" value="907" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchBranchCode" onblur="addZerosToLeft(this)" style="WIDTH: 46px; HEIGHT: 20px"
														maxLength="3" name="txtSearchInstType" runat="server" Height="20" WIDTH="137"><INPUT class="inputtext" id="txtSearchInstIdNumeric" onblur="addZerosToLeft(this)" style="WIDTH: 60px; HEIGHT: 20px"
														maxLength="7" name="Text2" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason"
											runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
											onclick="return ReleaseInst();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputbutton" id="cmdPrev" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return cmdPrev_Click();" type="submit" value="Prev" name="cmdPrev" runat="server"><INPUT class="inputbutton" id="cmdNext" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
											onclick="cmdNext_Click();" type="submit" value="Next" name="cmdNext" runat="server"><asp:button id="cmdReloadValues" accessKey="r" runat="server" Width="80px" CssClass="inputButton"
											Height="20px" BorderStyle="Groove" Text="Reset" Visible="False" CausesValidation="False"></asp:button><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
											onclick="ClearNewDetails();" type="submit" value="Copy" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdOnlySave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save" name="cmdOnlySave" runat="server"><INPUT class="InputButton" id="cmdSaveNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="w"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save &amp; New" name="cmdSaveNew" runat="server"><INPUT class="InputButton" id="cmdSaveCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
											onclick="return(validateForm());" tabIndex="0" type="submit" value="Save &amp; Copy" name="cmdSaveCopy" runat="server"><INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
															onclick="return (validateForm());" value="Confirm" type="submit" name="cmdConfirm" runat="server"><INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="return ClearDetails();" tabIndex="0" type="submit" size="15" value="Clear" name="cmdClear" runat="server"><asp:button id="cmdBack" accessKey="b" runat="server" Width="80px" CssClass="inputButton" Height="20px"
											BorderStyle="Groove" Text="Back"></asp:button>
										<INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="s" onclick="getDefaultValues(document.all);" type="button" value="Set" name="cmdSaveDefaultValues"
											runat="server">
                                        <INPUT id="hdnOPMode" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnOPMode" runat="server">
                                        <INPUT id="hdnWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" value="FALSE" name="hdnWarnings" runat="server">
                                        <INPUT id="hdnSuppressWarnings" style="WIDTH: 13px; HEIGHT: 19px" type="hidden" size="1" name="hdnSuppressWarnings" runat="server">
									</TD>
								</TR>
							</table>
							<table style="WIDTH: 700px; HEIGHT: 369px">
								<TR id="SignatureHead">
									<TD align="left" width="50%" colSpan="2"><b>Client Signature</b></TD>
									<TD align="left" width="50%" colSpan="2"><b>POA Signature</b></TD>
								</TR>
								<TR id="SignatureFrame">
									<TD vAlign="top" align="left" width="50%" colSpan="2"><IFRAME id="frmClientSignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 245px"></IFRAME>
									</TD>
									<TD vAlign="top" align="left" width="50%" colSpan="2"><IFRAME id="frmPOASignature" style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 245px"></IFRAME>
									</TD>
								</TR>
								<tr>
									<TD vAlign="top" align="left" colSpan="4"><span id="spnOprDtls"></span></TD>
								</tr>
							</table>
						</form>
					</td>
				</TR>
				<TR>
					<td vAlign="top" colSpan="4">
						<table width="100%" border="0">
							<tr>
								<td width="20%">Entry By</td>
								<td colSpan="3"><input class="InputText" id="txtEntryBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="50"
										name="txtEntryBy" runat="server" Height="20" WIDTH="137"></td>
							</tr>
							<tr>
								<td>Authorized By</td>
								<td colSpan="3"><input class="InputText" id="txtAuthoBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
										name="txtAuthoBy" runat="server" Height="20" WIDTH="137"></td>
							</tr>
							<tr>
								<td>Authorized By2</td>
								<td colSpan="3"><input class="InputText" id="txtAuthoBy2" style="WIDTH: 350px; HEIGHT: 20px" readOnly size="35"
										name="txtAuthoBy2" runat="server" Height="20" WIDTH="137">&nbsp;
								</td>
							</tr>
							<tr>
								<td>Last Modified On</td>
								<td colSpan="3"><input class="InputText" id="txtLastModifiedBy" style="WIDTH: 350px; HEIGHT: 20px" readOnly
										size="35" name="txtLastModifiedBy" runat="server" Height="20" WIDTH="137">&nbsp;
								</td>
							</tr>
						</table>
					</td>
				</TR>
			</TABLE>
		</DIV>
		<b>
			<DIV id="DivToggleErros" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; DISPLAY: none; TOP: 5px; LEFT: 500px"
				runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server">Hide 
					Errors</span>
			</DIV>
		</b>
		<DIV id="divErrors" style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: #ffffcc; HEIGHT: 0%; COLOR: #ff0000; TOP: 18px; LEFT: 500px"
			runat="server"></SPAN></DIV>
		<INPUT id="hdnHelpFileName" type="hidden" value="..\nsdl\help\1033\INST_InterSettlement.htm"
			name="hdnHelpFileName">
	</body>
</HTML>

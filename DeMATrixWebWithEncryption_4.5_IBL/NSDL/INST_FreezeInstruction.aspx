<%@ Page language="c#" Codebehind="INST_FreezeInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_FreezeInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>INST_FreezeInstruction</title>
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
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function GetReasons(inst_code,REJ_REASON_CODE,inst_id,DPMReason)
		{
					     
			var URL="../nsdl/INST_RejectionReasons.aspx?MODE=Show&InstCode=" + inst_code +"&REASON_CODE=" + REJ_REASON_CODE +"&REJECTION_REASON_SUBTYPE="+DPMReason;
			window.showModalDialog(URL);
		}
		
		function getSignatureClientId()
		{
			return document.all("txtClientId").value;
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
		function isNumber(theString) 
		{ 
		
			var theData = new String(theString) 
			theData = trim(theData);
		
			if (!isDigit(theData.charAt(0))) 
			if (!(theData.charAt(0)== '+')) 
			return false 

			for (var i = 1; i < theData.length; i++) 
			{
				var d = theData.trim();
				if (!isDigit(theData.charAt(i))) 
					return false 
					
				return true 
			}
		} 
		
		function SetUnfreezeOpt(BoStatus)
		{
			var Limit = 1000;
			if(BoStatus*1 < Limit*1)
			{
				optUnfreeze_onClick();
			}
			fnTabClick(1);
		}
		
		function fnTabClick(TabNo)
		{
			document.all("Td1").className="clsTab";
			document.all("Td2").className="clsTab";
			//document.all("hdnTabNo").value = TabNo;
			if(TabNo == 1)
			{
			document.all("pnlEntry").style.display="inline";
			document.all("pnlSearch").style.display="none";
			document.all("Td1").className="clsTabSelected1";
			}
			if(TabNo == 2)
			{
			document.all("pnlSearch").style.display="inline";
			document.all("pnlEntry").style.display="none";
			document.all("Td2").className="clsTabSelected1";
			}
		}		


	function clearDetails()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtExecDate").value = businessdate ;
		
		document.all("txtInstNo").value = "" ;
		document.all("txtClientId").value = "" ;
		document.all("txtClientName").value = "" ;
		document.all("optFreeze").checked=true;
		if(document.all("optFreeze").checked==true)
		{
			document.all("lstFrzLevel").selectedIndex  = 0 ;
			document.all("lstFrzReason").selectedIndex  = 0 ;	
		}
		document.all("txtISIN").value = "" ;
		document.all("txtISINShortName").value = "" ;
		document.all("txtQty").value = "" ;
		
		//document.all("txtUnfreezeDesc").value = "" ;
		//document.all("txtUserRemarkUnFrz").value = "" ;
		document.all("txtFrzDesc").value = "" ;
		document.all("txtRemark").value = "" ;
		document.all("txtStatus").value = "" ;
		
		document.all("divErrors").style.display="none";
		document.all("DivToggleErros").style.display="none";
		document.all("NumerWords").innerText = "";
		
	}
	function lstInstType_onChange()
	{
		
		//alert(document.all(lstInstType).selectedIndex);
		var InstType="";
		InstType = document.all("lstInstType").value;
		if(InstType=="U")
		{
			//document.all("trSearchFreezeLevel").style.display="none";
			//document.all("lstSrFrzLevel").style.display="none";
			//document.all("lstSrFrzReason").style.display="none";

		}
		else
		{
			//document.all("trSearchFreezeLevel").style.display="inline";
		}
		

	}
	function CancelInst()
	{
	  try
	  {
		//var InstId =  document.all("txtInstId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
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
		//var InstId =  document.all("txtInstId").value;
		//var RejReasonCode= document.all("hdnRejectionCode").value;
		//var RejReasonCode=16;
		if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select rejection reason ");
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
	//	var currInstId =  document.all("txtInstId").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		var instCode="S";
		
	//	if(document.all("optFreeze").checked==true)
	//		instCode="S";
	//	else
	//		instCode="T";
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
	function clearSearchDetails()
	{
		
		//document.all("lstSrFrzLevel").selectedIndex  = 0 ;
		//document.all("lstSrFrzReason").selectedIndex  = 0 ;
		document.all("txtFromClientId").value = "" ;
		document.all("txtToClientId").value = "" ;
		document.all("txtSrISIN").value = "" ;
		document.all("txtEntryOnFrm").value = "dd/mm/yyyy" ;
		document.all("txtEntryOnTo").value = "dd/mm/yyyy" ;
		document.all("txtExecDtFrom").value = "dd/mm/yyyy" ;
		document.all("txtExecDtTo").value = "dd/mm/yyyy" ;
		//document.all("ResultSpan").style.display="block";
		document.all("lstStatus").selectedIndex=0
		document.all("lstSrFrzLevel").selectedIndex=0
		document.all("lstSrFrzReason").selectedIndex  = 0 ;
		document.all("txtFromClientId").value="";
		document.all("txtToClientId").value="";
		document.all("txtSrISIN").value="";
		document.all("txtInstIdFrom").value="";
		document.all("txtInstIdTo").value="";
		
		document.all("txtInstructionNoFrom").value="";
		document.all("txtInstructionNoTo").value="";
	}
	function cmdSearchISIN_onclick()
	{
		var oArg = new Object();	
		oArg.AcctType = 'ACTIVE';
		var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
		if (retVal != null)
		{								
			document.getElementById("txtISIN").value = retVal.Isin;	
			document.getElementById("txtISINShortName").value 
				= retVal.CompanyName + "[" + retVal.IsinShortName+"]";				
	
		} 			
	}	
	function cmdSearch_onClick()
	{
		if ((document.all("txtEntryOnFrm").Value !="dd/mm/yyyy") && (document.all("txtEntryOnTo").Value=="dd/mm/yyyy"))
		{
			alert("Please Enter Valid Date Range");
		}
		if ((document.all("txtExecDtFrom").Value !="dd/mm/yyyy") && (document.all("txtExecDtTo").Value=="dd/mm/yyyy"))
		{
			alert("Please Enter Valid Date Range");
		}
		
		
	}
	
	function cmdSearchISIN1_onclick()
	{
		var oArg = new Object();	
		oArg.AcctType = 'ACTIVE';
		var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
		if (retVal != null)
		{								
			document.getElementById("txtSrISIN").value = retVal.Isin;	
				
		} 			
	}	
	function searchClient()
	{
		var retVal; 
		var oArg = null;
		//oArg.AcctType="CM";

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtClientId").value=retVal.ClientId;
			document.all("txtClientName").value=retVal.FirstHolderName;;
		}
	}
	
	/*
	function cmdSearchClient1_OnClick()
	{
	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="CM";

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			
			document.all("txtSrCId").value=retVal.ClientId;
		}
	}
	
	*/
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
	function bodyonload()
	{
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtExecDate").value = businessdate ;
		document.all("hdnBusinessDate").value = businessdate ;
		
		addhandlers(document.all);
		InitializeMenuArea();
		
		document.all("txtInstNo").style.display	="none";
		document.all("lblInstNo").style.display	="none";
		
		document.all("txtUnfreezeInstId").style.display	="none";
		document.all("lblUnfreezeInstId").style.display	="none";

		document.all("txtFreezeInstNo").style.display	="none";
		document.all("lblFreezeInstNo").style.display	="none";

		document.all("txtUnfreezeInstNo").style.display	="none";
		document.all("lblUnfreezeInstNo").style.display	="none";
		
		document.all("lstInstType").value = document.all("hdnInstType").value;
		lstInstType_onChange();
		if(document.all("hdnInstType").value == "F")
			fnTabClick(1);
		else
			fnTabClick(2);
	}

function validateSearchFilter()
		{
			
			var sErrors="";
			
			if((document.all("txtEntryOnTo").value =="dd/mm/yyyy") || (document.all("txtEntryOnTo").value==""))
			{
			
				if((document.all("txtEntryOnFrm").value !="dd/mm/yyyy") && (document.all("txtEntryOnFrm").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				}
			}
			
			if((document.all("txtExecDtTo").value =="dd/mm/yyyy") || (document.all("txtExecDtTo").value==""))
			{
				
				if((document.all("txtExecDtFrom").value !="dd/mm/yyyy") && (document.all("txtExecDtFrom").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				}
			}
			
			if((document.all("txtEntryOnFrm").value =="dd/mm/yyyy") || (document.all("txtEntryOnFrm").value==""))
			{
			
				if((document.all("txtEntryOnTo").value !="dd/mm/yyyy") && (document.all("txtEntryOnTo").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				}
			}
			
			if((document.all("txtExecDtFrom").value =="dd/mm/yyyy") || (document.all("txtExecDtFrom").value==""))
			{
				
				if((document.all("txtExecDtTo").value !="dd/mm/yyyy") && (document.all("txtExecDtTo").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				}
			}
		
			if(document.all("txtEntryOnFrm").value!="dd/mm/yyyy" && document.all("txtEntryOnTo").value!="dd/mm/yyyy")
			{
				if((isDate(document.all("txtEntryOnFrm").value,'dd/mm/yyyy')) && isDate(document.all("txtEntryOnTo").value,'dd/mm/yyyy'))		
				{
					if(!compareDates(document.all("txtEntryOnFrm").value,document.all("txtEntryOnTo").value))
					{
					sErrors = sErrors + "<LI> Entry To Date Must be Greater than Entry From Date";
					}
				}
			}
			
			if(document.all("txtExecDtFrom").value!="dd/mm/yyyy" && document.all("txtExecDtTo").value!="dd/mm/yyyy")
			{
				if((isDate(document.all("txtExecDtFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtExecDtTo").value,'dd/mm/yyyy'))		
				{
					if(!compareDates(document.all("txtExecDtFrom").value,document.all("txtExecDtTo").value))
					{
					sErrors = sErrors + "<LI> Execution To Date Must be Greater than Execution From Date";
					}
				}
			}
		
			//jam
			var FClientId;
			var TClientId;
			
			//alert(document.all("txtFromClientId").value);
			FClientId= document.all("txtFromClientId").value;
			TClientId = document.all("txtToClientId").value;
			if(FClientId.length ==0 && TClientId.length != 0)
			{
				
				sErrors = sErrors + "<LI> Please Enter Valid ClientId Range";
			}
			
			FInstId= document.all("txtInstIdFrom").value;
			TInstId = document.all("txtInstIdTo").value;
			if(FInstId.length ==0 && TInstId.length != 0)
			{
				
				sErrors = sErrors + "<LI> Please Enter Valid Instruction Id Range";
			}
			
			FInstNo= document.all("txtInstructionNoFrom").value;
			TInstNo = document.all("txtInstructionNoTo").value;
			if(FInstNo.length ==0 && TInstNo.length != 0)
			{
				
				sErrors = sErrors + "<LI> Please Enter Valid Instruction Number Range";
			}
			
			
		
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				//alert(1);
				clearDetails();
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
function addhandlers(f)
{
	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];             
	 
	 	if (e.name == "txtExecDate")
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
		// numbers         
		else if (e.name == "txtClientId")
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}   
		else if ( (e.name == "txtFromClientId")||
				  (e.name == "txtToClientId") ||
				  (e.name == "txtStatus") )
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}  
		else if (e.name == "txtQty")
		{        
		    e.onkeypress = new Function("eventHandler('QUANTITY','')");
		    e.onkeyup = new Function("NumberstoWords('txtQty','NumerWords');");
			continue;
		}  
		     
		else if (e.name == "txtISIN")
		{    
			e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
			continue;
		}     	
		else if (e.name == "txtSrISIN")
		{        
			e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
			continue;
		}     
	}
	NumberstoWords('txtQty', 'NumerWords');
}

function cmdValuation_onclick()
{
	var IsinNo = document.all("txtISIN").value;
	var Quantity = document.all("txtQty").value;
	
	var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		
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
	alert(sValuation);
	
	return;
}
function optFreeze_onClick()
{
	//alert(document.all("hdnInstCode").value );
	//alert(document.all("hdnCanRelease").value);
	
	UnlockControls();
	
	document.all("optFreeze").checked=true;
	document.all("lblStatus").style.display="none";
	document.all("txtStatus").style.display="none";
	
	document.all("cmdUnfreeze").style.display="none";
	document.all("cmdReject").style.display="none";
	document.all("cmdCancel").style.display="none";
	document.all("cmdRelease").style.display="none";
	document.all("cmdSetRejectionReason").style.display="none";
	document.all("cmdSave").style.display="inline";
	document.all("cmdClear").style.display="inline";
	document.all("cmdNew").style.display="none";
	
	//alert("InstId: " +document.all("txtInstNo").value )
	if (document.all("txtInstNo").value != "")
	{
		//alert(1);
		document.all("cmdUpdate").style.display	="inline";
		document.all("cmdSave").style.display	="none";
	}
	else
	{
		//alert(2);
		document.all("cmdUpdate").style.display	="none";
		document.all("cmdSave").style.display	="inline";
	}
	/////////////////////////////////
	if(document.all("hdnInstCode").value == "S")
	{ 
		try
		{
				
			if (document.all("hdnCanCancel").value=='Y')
				document.all("cmdCancel").style.display  ="inline" ;	
			else 			
				document.all("cmdCancel").style.display  ="none" ;					
		}
		catch(e){}
		
		try
		{
			if (document.all("hdnCanRelease").value=='Y')
				document.all("cmdRelease").style.display  ="inline" ;	
			else 			
				document.all("cmdRelease").style.display  ="none" ;					
		}
		catch(e){}
		try
		{
			if (document.all("hdnCanReject").value=='Y')
			{
				
				document.all("cmdReject").style.display  ="inline" ;	
				//document.all("cmdReject").disabled  = false;		
			}
			else 			
			{
				
				//document.all("cmdReject").disabled  = true;		
				document.all("cmdReject").style.display  ="none" ;							
			}
		}
		catch(e){}
		if((document.all("cmdReject").style.display  =="inline" )||
		(document.all("cmdCancel").style.display  =="inline" ))
		{
			document.all("cmdSetRejectionReason").style.display  ="inline" 
		}
	}	
	/////////////////////////////////

}
function LockControls()
{
	document.all("txtInstNo").readOnly = true; 
	document.all("txtUnfreezeInstId").readOnly = true; 
	document.all("txtFreezeInstNo").readOnly = true; 
	document.all("txtUnfreezeInstNo").readOnly = true; 
	document.all("txtClientId").readOnly = true; 
	document.all("cmdSearchClient").disabled = true; 
	document.all("lstFrzLevel").disabled = true; 
	document.all("txtISIN").readOnly = true; 
	document.all("cmdSearchISIN").disabled = true; 
	document.all("txtQty").readOnly = true; 
	document.all("txtExecDate").readOnly = true; 
	document.all("lstFrzReason").disabled = true; 
	document.all("txtFrzDesc").readOnly = true; 
	document.all("txtRemark").readOnly = true; 
	document.all("txtStatus").readOnly = true; 
	

}
function UnlockControls()
{
	document.all("txtInstNo").readOnly = false; 
	document.all("txtUnfreezeInstId").readOnly = false; 
	document.all("txtFreezeInstNo").readOnly = false; 
	document.all("txtUnfreezeInstNo").readOnly = false; 
	document.all("txtClientId").readOnly = false; 
	document.all("cmdSearchClient").disabled = false; 
	document.all("lstFrzLevel").disabled = false; 
	document.all("txtISIN").readOnly = false; 
	document.all("cmdSearchISIN").disabled = false; 
	document.all("txtQty").readOnly = false; 
	document.all("txtExecDate").readOnly = false; 
	document.all("lstFrzReason").disabled = false; 
	document.all("txtFrzDesc").readOnly = false; 
	document.all("txtRemark").readOnly = false; 
	document.all("txtStatus").readOnly = false; 
	

}
function optUnfreeze_onClick()
{
	if(document.all("hdnInstType").value == "F") 
	{
		return;
	}
		document.all("optUnfreeze").checked=true;
		document.all("lblStatus").style.display="none";
		document.all("txtStatus").style.display="none";
		
		document.all("cmdUnfreeze").style.display="none";
		document.all("cmdReject").style.display="none";
		document.all("cmdCancel").style.display="none";
		document.all("cmdRelease").style.display="none";
		document.all("cmdSetRejectionReason").style.display="none";
		document.all("cmdSave").style.display="inline";
		document.all("cmdClear").style.display="inline";
		document.all("cmdSave").value="Unfreeze";
		document.all("cmdNew").style.display="none";

		if(document.all("txtInstNo").value == "")
		{
			LockControls();
		}
		else
		{
			UnlockControls();	
		}
		
		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;		
		document.all("txtExecDate").value = BusinessDate;
		document.all("txtISIN").readOnly = true; 
		document.all("txtClientId").readOnly = true; 
		document.all("txtQty").readOnly = true; 
		document.all("lstFrzLevel").disabled = true; 
		document.all("lstFrzReason").disabled = true; 
		document.all("txtFreezeInstNo").readOnly = true; 
		document.all("txtInstNo").readOnly = true; 
		document.all("txtUnfreezeInstId").readOnly = true; 
		document.all("txtUnfreezeInstNo").readOnly = true; 
		document.all("txtRemark").readOnly = false; 
		document.all("txtFrzDesc").readOnly = false; 
		

		if (document.all("txtUnfreezeInstId").value != "")
		{
			document.all("cmdUpdate").style.display	="inline";
			document.all("cmdSave").style.display	="none";
		}
		else
		{
			document.all("cmdUpdate").style.display	="none";
			document.all("cmdSave").style.display	="inline";
		}
	if(document.all("hdnInstCode").value == "T")
	{ 
		try
		{
				
			if (document.all("hdnCanCancel").value=='Y')
				document.all("cmdCancel").style.display  ="inline" ;	
			else 			
				document.all("cmdCancel").style.display  ="none" ;					
		}
		catch(e){}
		
		try
		{
			if (document.all("hdnCanRelease").value=='Y')
				document.all("cmdRelease").style.display  ="inline" ;	
			else 			
				document.all("cmdRelease").style.display  ="none" ;					
		}
		catch(e){}
		try
		{
			if (document.all("hdnCanReject").value=='Y')
			{
				
				document.all("cmdReject").style.display  ="inline" ;	
				//document.all("cmdReject").disabled  = false;		
			}
			else 			
			{
				
				//document.all("cmdReject").disabled  = true;		
				document.all("cmdReject").style.display  ="none" ;							
			}
		}
		catch(e){}
		if((document.all("cmdReject").style.display  =="inline" )||
		(document.all("cmdCancel").style.display  =="inline" ))
		{
			document.all("cmdSetRejectionReason").style.display  ="inline" 
		}
	}	
	///////////////////////////////////////////////
	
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
	{
		sClient = document.all("txtClientId").value;	
	}
	
	if( document.all("txtISIN").value.length==0)
		sISIN = 'IN';
	else
		sISIN = document.all("txtISIN").value;
			
	//sDate = document.all("txtBusinessDate").value;
	var retVal;
	var oArg = new Object();
	oArg.clientid=sClient;
	oArg.isin=sISIN;
	oArg.date=sDate;
	retVal = window.showModalDialog("../NSDL/FrameClientHolding.htm",oArg); 
	if(retVal != null)
	{
		document.all("txtISIN").value=retVal.Isin;
		//document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
	}
	return;
		
}
	
function validateForm()
	{
		var ret="";
		if(document.all("cmdSave").value=="Unfreeze")
		{
			ret= ValidatePan();
		}
		
		var sErrors="";

		sErrors=ret;
		
		if(document.all("hdnInstType").value == "U")
		{
			if(document.all("txtFreezeInstNo").value == "")
			{
				sErrors = sErrors +"<LI>" + "Please Select Freezed instruction to unfreeze.";
			}
		}
			
		if(document.all("txtExecDate").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Invalid Execution Date";
		}
		else
		{		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ExecutionDate = document.all("txtExecDate").value;
				
				if((isDate(ExecutionDate,"dd-MM-yyyy")) || (isDate(ExecutionDate,"dd/MM/yyyy")))
				{
				var retValCompare = compareDates(BusinessDate,ExecutionDate);
				
					if(!retValCompare)
					{
					
					sErrors = sErrors +"<LI>" + "Error, Execution Date must be greater or equal to Business Date.";
					}
				}
				else
				{
				sErrors = sErrors +"<LI>" + "Invalid Execution Date Format";
				}
		}
		if(document.all("txtClientId").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : Client Id";
		
		var FrzLevel = 0;
		FrzLevel = document.all("lstFrzLevel").value;
		//alert(document.all("lstFrzLevel").value);
		if(FrzLevel == 3 || FrzLevel == 4)
		{
			if(document.all("txtISIN").value.length==0)
				sErrors = sErrors +"<LI>" + "Required : ISIN";
		}
		if(FrzLevel == 4)
		{
			if(document.all("txtQty").value.length==0)
				sErrors = sErrors +"<LI>" + "Required : Quantity";
				
			if(document.all("txtQty").value.length!=0)
			{
				if(document.all("txtQty").value==0)
					sErrors = sErrors +"<LI>" + "Required : Quantity Should Not Be Zero";
					
				if(!ValidateQuantity(document.all("txtQty").value))
				{
					return false;
				}
			}
		}
		/*if(document.all("txtISIN").value.length==0)
		sErrors = sErrors +"<LI>" + "Required : ISIN";

		if(document.all("txtQty").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Required : Quantity";
		}
		if(document.all("txtQty").value=="0")
		{
			sErrors = sErrors +"<LI>" + "Quantity can not be zero(0).";
		}
		*/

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
			document.all("divErrors").innerHTML = sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";		
			return false;			
		}	
}	

	function ValidatePanNoFormat(mPAN)
	{	
			if(mPAN!="" && mPAN.length !=10)
			{
				return false;
			}
			
			for(var i=0;i<mPAN.length;i++)
			{
				if(i <=4 || i ==9)
				{
					if(!isNaN(mPAN.substr(i,1)))
					{
						return false;
					}
				}
				else
				{
					if(isNaN(mPAN.substr(i,1)))
					{
						return false;
					}
				}
			}
			return true;
	}
	
function ValidatePan()
{	
	var sErrors="";
	 
	 if(document.all("hdnFirstHldrName").value.length!=0)
	 {
	 	if(document.all("hdnFirstHldrPan").value=="")
		{
			sErrors=sErrors+"<LI>"+"Invalid PAN For First Holder" + "\n";
		}
		
		if(document.all("hdnFirstHldrPan").value!="")
		{
			if(!ValidatePanNoFormat(document.all("hdnFirstHldrPan").value))
			{
				sErrors=sErrors+"<LI>"+"Invalid PAN For First Holder" + "\n";
			}
			else
			{
				if(document.all("hdnFirstHldrPanFlag").value=="N")
				{
					sErrors=sErrors+"<LI>"+"Invalid PAN Flag For First Holder" + "\n";
				}
			}
		}
	 }
	 
	 if(document.all("hdnSecondHldrName").value.length!=0)
	 {
	 	if(document.all("hdnSecondHldrPan").value=="")
		{
			sErrors=sErrors+"<LI>"+"Invalid PAN For Second Holder" + "\n";
		}
		
		if(document.all("hdnSecondHldrPan").value!="")
		{
			if(!ValidatePanNoFormat(document.all("hdnSecondHldrPan").value))
			{
				sErrors=sErrors+"<LI>"+"Invalid PAN For Second Holder" + "\n";
			}
			else
			{
				if(document.all("hdnSecondHldrPanFlag").value=="N")
				{
					sErrors=sErrors+"<LI>"+"Invalid PAN Flag For Second Holder" + "\n";
				}
			}
		}
	 }
	 
	 if(document.all("hdnThirdHldrName").value.length!=0)
	 {
	 	if(document.all("hdnThirdHldrPan").value=="")
		{
			sErrors=sErrors+"<LI>"+"Invalid PAN For Third Holder" + "\n";
		}
		
		if(document.all("hdnThirdHldrPan").value!="")
		{
			if(!ValidatePanNoFormat(document.all("hdnThirdHldrPan").value))
			{
				sErrors=sErrors+"<LI>"+"Invalid PAN For Third Holder" + "\n";
			}
			else
			{
				if(document.all("hdnThirdHldrPanFlag").value=="N")
				{
					sErrors=sErrors+"<LI>"+"Invalid PAN Flag For Third Holder" + "\n";
				}
			}
		}
	 } 
	return sErrors;
	
	
}

function ClearClientDetails()
{
		document.all("txtClientName").value="";
}

function ClearISINDetails()
{
		document.all("txtISINShortName").value="";
}

function lstFrzLevel_Chage()
{
		var FrzLevel=document.all("lstFrzLevel").value	;
		
		if(FrzLevel == 3 || FrzLevel == 4)
		{
			if(FrzLevel==4)
			{
				document.all("txtISIN").disabled=false;
				document.all("txtQty").disabled=false;
			}
			
			if(FrzLevel==3)
			{
				document.all("txtISIN").disabled=false;
				document.all("txtQty").value="";
				document.all("txtQty").disabled=true;
			}
		}
		if(FrzLevel == 1 || FrzLevel == 2 || FrzLevel == 5)
		{
			document.all("txtISIN").value="";
			document.all("txtQty").value="";	
			document.all("txtISIN").disabled=true;
			document.all("txtQty").disabled=true;
		}
}
		</script>
</HEAD>
	<body onload="bodyonload()">
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="INST_FreezeInstruction" method="post" runat="server">
				<table id="mainPanel" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" CssClass="pageTitle" Width="328px" Font-Size="X-Small"
								Font-Bold="True">Freeze Instruction</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</table>
				<table id="TblInputFld" width="100%">
					<tr>
						<td>
							<table width="100%">
								<TR>
									<TD class="clsTab" id="Td1" style="CURSOR: hand" onclick="fnTabClick(1)" width="50%"><B>Instruction 
											Entry</B>
									</TD>
									<TD class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="50%"><B>Search 
											Filter</B>
									</TD>
								</TR>
							</table>
						</td>
					</tr>
					<tr>
						<td vAlign="top">
							<table id="pnlEntry" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid">
								<TR style="DISPLAY: none">
									<TD style="WIDTH: 79px">Type</TD>
									<TD><INPUT id="optFreeze" onclick="optFreeze_onClick();" type="radio" value="freeze" name="RadioGroup"
											runat="server">Freeze <INPUT id="optUnfreeze" onclick="optUnfreeze_onClick();" type="radio" value="unfreeze"
											name="RadioGroup" runat="server">Unfreeze</TD>
									<TD style="WIDTH: 85px; HEIGHT: 23px"></TD>
									<TD><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
											name="hdnInstCode" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"><INPUT id="hdnInstType" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnInstType"
											runat="server">&nbsp;<INPUT id="hdnCanCancel" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCanCancel"
											runat="server"><INPUT id="hdnCanReject" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCanReject"
											runat="server"><INPUT id="hdnCanRelease" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCanRelease"
											runat="server"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 79px">Client Id</td>
									<TD><INPUT class="InputText" id="txtClientId" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="0"
											maxLength="8" onchange="ClearClientDetails();" size="5" name="txtClientId" runat="server"
											Height="20px" Width="137">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="searchClient();"
											type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtClientName" style="WIDTH: 176px; HEIGHT: 20px" readOnly type="text" size="20" name="txtClientName" runat="server" Height="20px" WIDTH="271px"></TD>
									<TD style="WIDTH: 85px"><asp:label id="lblFreezeLevel" runat="server" Width="64px">Level</asp:label></TD>
									<TD><SELECT id="lstFrzLevel" style="WIDTH: 248px" onchange="lstFrzLevel_Chage();" name="lstFrzLevel"
											runat="server"></SELECT></TD>
								</tr>
								<TR>
									<TD style="WIDTH: 79px">ISIN</TD>
									<TD><INPUT class="inputtext" id="txtISIN" style="WIDTH: 89px; HEIGHT: 20px" disabled maxLength="12"
											onchange="ClearISINDetails();" size="6" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
											tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtISINShortName" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="-1"
											readOnly type="text" size="22" name="txtISINShortName" runat="server" Height="20px" WIDTH="273px"></TD>
									<TD style="WIDTH: 85px"><asp:label id="lblFreezeReason" runat="server" Width="64px"> Reason</asp:label></TD>
									<TD><SELECT id="lstFrzReason" style="WIDTH: 248px" name="lstFrzLevel" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 79px">Quantity</TD>
									<TD><INPUT class="inputtext" id="txtQty" style="WIDTH: 89px; HEIGHT: 20px" disabled maxLength="15"
											size="6" name="txtQty" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdValuation" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
											accessKey="v" onclick="cmdValuation_onclick();" name="cmd" type="button" runat="server" value="...">V</BUTTON>&nbsp;<BUTTON class="InputButton" id="cmdHolding" style="FONT-WEIGHT: bold; WIDTH: 20px; HEIGHT: 20px"
											accessKey="h" onclick="cmdHoldings_Click();" name="cmd" type="button" runat="server" value="...">H</BUTTON>
									</TD>
								 <td colspan="2">  <span id="NumerWords"></span></td> 
								</TR>
                                <tr>
                                    	<TD style="WIDTH: 85px"><asp:label id="lblInstNo" runat="server" Width="68px">Freeze Id</asp:label></TD>
									<TD><INPUT class="inputtext" id="txtInstNo" style="WIDTH: 104px; HEIGHT: 20px" readOnly size="11"
											name="txtInstNo" runat="server">
										<asp:label id="lblFreezeInstNo" runat="server" Width="52px">Inst No</asp:label><INPUT class="inputtext" id="txtFreezeInstNo" style="WIDTH: 85px; HEIGHT: 20px" readOnly size="8" name="txtFreezeInstNo" runat="server"></TD>
                                </tr>
								<TR>
									<TD style="WIDTH: 79px; HEIGHT: 20px">Exec Date</TD>
									<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="txtExecDate" style="WIDTH: 89px; HEIGHT: 20px" maxLength="10"
											size="9" value="dd/mm/yyyy" name="txtExecDate" runat="server"></TD>
									<TD style="WIDTH: 85px; HEIGHT: 20px"><asp:label id="lblUnfreezeInstId" runat="server" Width="68px">Unfreeze Id</asp:label></TD>
									<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="txtUnfreezeInstId" style="WIDTH: 104px; HEIGHT: 20px" readOnly size="12" name="txtUnfreezeInstId" runat="server">
										<asp:label id="lblUnfreezeInstNo" runat="server" Width="52px">Inst No</asp:label><INPUT class="inputtext" id="txtUnfreezeInstNo" style="WIDTH: 85px; HEIGHT: 20px" readOnly size="8" name="txtUnfreezeInstNo" runat="server"></TD>
								</TR>
								<TR>
									<TD style="WIDTH: 79px">Description</TD>
									<TD><INPUT class="inputtext" id="txtFrzDesc" style="WIDTH: 252px; HEIGHT: 20px" maxLength="20"
											size="36" name="txtFrzDesc" runat="server"></TD>
									<TD style="WIDTH: 85px"><asp:label id="lblStatus" runat="server" Width="68px">Status</asp:label></TD>
									<TD><INPUT class="inputtext" id="txtStatus" style="WIDTH: 208px; HEIGHT: 20px" size="29" name="txtStatus"
											runat="server"></TD>
								</TR>
								<tr>
									<td style="WIDTH: 79px">Remark</td>
									<td><INPUT class="inputtext" id="txtRemark" style="WIDTH: 252px; HEIGHT: 20px" maxLength="50"
											size="36" name="txtRemark" runat="server">
									</td>
									<TD style="WIDTH: 85px"></TD>
									<TD></TD>
								</tr>
								<tr>
									<td align="right" colSpan="4"><INPUT class="InputButton" id="cmdUnfreeze" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
											onclick="return validateForm();" tabIndex="0" type="submit" value="Unfreeze" name="cmdUnfreeze" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="clearDetails();" type="button" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return validateForm();" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server">
										<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" onclick="return validateForm();"
											type="submit" value="Update" runat="server"><BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearDetails();" type="button" runat="server">Clear</BUTTON> <INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputButton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick=" return RejectInst();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" style="WIDTH: 80px; HEIGHT: 20px" accessKey="x"
											type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" onclick="return CancelInst();"
											type="submit" value="Cancel" name="cmdCancel" runat="server"></td>
								</tr>
							</table>
							<INPUT id="hdnFirstHldrName" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnFirstHldrName"><INPUT id="hdnSecondHldrName" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
								name="hdnSecondHldrName"><INPUT id="hdnThirdHldrName" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnThirdHldrName"><INPUT id="hdnFirstHldrPan" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnFirstHldrPan"><INPUT id="hdnSecondHldrPan" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnSecondHldrPan"><INPUT id="hdnThirdHldrPan" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnThirdHldrPan"><INPUT id="hdnFirstHldrPanFlag" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
								name="hdnFirstHldrPanFlag"><INPUT id="hdnSecondHldrPanFlag" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
								name="hdnSecondHldrPanFlag"><INPUT id="hdnThirdHldrPanFlag" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
								name="hdnThirdHldrPanFlag">
						</td>
						<td vAlign="top"></td>
					</tr>
					<TR>
						<TD vAlign="top">
							<table id="pnlSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
								width="100%">
								<TR id="trSearchFreezeLevel">
									<TD style="HEIGHT: 21px">Freeze Level</TD>
									<TD style="HEIGHT: 21px"><SELECT id="lstSrFrzLevel" style="WIDTH: 258px" name="lstFrzLevel" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT>
									</TD>
									<TD style="HEIGHT: 21px">Freeze Reason</TD>
									<TD style="HEIGHT: 21px"><SELECT id="lstSrFrzReason" style="WIDTH: 240px" name="lstFrzLevel" runat="server">
											<OPTION selected>ALL</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Client Id</TD>
									<TD><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 91px; HEIGHT: 20px" maxLength="8"
											onchange="CopyTo(this.value,'txtToClientId')" size="8" name="txtFromClientId" runat="server">&nbsp;To
										<INPUT class="inputtext" id="txtToClientId" style="WIDTH: 91px; HEIGHT: 20px" maxLength="8"
											size="8" name="txtToClientId" runat="server"></SELECT></TD>
									<TD>Inst Id</TD>
									<TD><INPUT class="inputtext" id="txtInstIdFrom" style="WIDTH: 118px; HEIGHT: 20px" maxLength="14"
											onchange="CopyTo(this.value,'txtInstIdTo')" size="14" name="txtInstIdFrom" runat="server">&nbsp;To
										<INPUT class="inputtext" id="txtInstIdTo" style="WIDTH: 118px; HEIGHT: 20px" maxLength="14"
											size="10" name="txtInstIdTo" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px">BO Status</TD>
									<TD style="HEIGHT: 24px"><asp:dropdownlist id=lstStatus runat="server" Height="20px" Width="226px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE">
										</asp:dropdownlist></TD>
									<TD style="HEIGHT: 24px">Entry On From</TD>
									<TD style="HEIGHT: 24px"><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy" name="txtEntryOnFrm"
											runat="server">&nbsp;To <INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server"></TD>
								</TR>
								<TR style="DISPLAY: none">
									<TD>ISIN</TD>
									<TD><INPUT class="inputtext" id="txtSrISIN" style="WIDTH: 91px; HEIGHT: 20px" maxLength="12"
											size="8" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN1" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN1_onclick()"
											tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON>
									</TD>
									<TD>Exec Date</TD>
									<TD><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="CopyTo(this.value,'txtExecDtTo')" size="11" value="dd/mm/yyyy"
											name="txtExecDtFrom" runat="server">&nbsp;To <INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD>Inst. No</TD>
									<TD><INPUT class="inputtext" id="txtInstructionNoFrom" style="WIDTH: 80px; HEIGHT: 20px" maxLength="14"
											onchange="CopyTo(this.value,'txtInstructionNoTo')" size="8" name="txtInstructionNoFrom"
											runat="server">&nbsp;To <INPUT class="inputtext" id="txtInstructionNoTo" style="WIDTH: 80px; HEIGHT: 20px" maxLength="14"
											size="8" name="txtInstructionNoTo" runat="server">
									</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><SELECT id="lstInstType" style="DISPLAY: none; VISIBILITY: hidden; WIDTH: 156px" onchange="lstInstType_onChange();"
											name="lstInstType" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="F">Freeze</OPTION>
											<OPTION value="U">Unfreeze</OPTION>
										</SELECT></TD>
									<TD align="right" colSpan="2"><INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearchClient" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="c"
											onclick="clearSearchDetails();" type="button" value="Clear" name="cmdClear" Height="20px"
											Width="90px"></TD>
								</TR>
							</table>
							<table width="100%">
								<TR>
									<TD style="HEIGHT: 21px" width="100%" colSpan="4"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">
										<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="192px"></asp:label></TD>
								</TR>
								<TR>
									<TD width="100%"><asp:xml id="XmlFreezeInst" runat="server" TransformSource="css/FreezeInstruction.xslt"></asp:xml></TD>
								</TR>
							</table>
						</TD>
						<TD vAlign="top"></TD>
					</TR>
				</table>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>

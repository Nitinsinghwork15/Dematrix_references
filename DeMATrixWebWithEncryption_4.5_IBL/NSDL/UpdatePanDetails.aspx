<%@ Page language="c#" Codebehind="UpdatePanDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Resources.RPT.UpdatePanDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlips</title>
		<meta content="True" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>-->
		<script>
		function configOnclick() 
  		{  
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			SetReportConfig(oReturnValue);
			//SetReportTypeConfig(oReturnValue);
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
			//document.all("ExportType").value = "EXCEL";
			//alert(document.all("ExportType").value);
			
		}

	function cmdSearchLocations_onclick() 
	{
		var sUserId;
		var retVal;
		retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm"); 
		if(retVal == null)
		return;
		if(retVal != null)
		{	
		document.all("txtLocation").value=retVal.BranchCode; 
		}

    }

   	function cmdSearchClient_OnClick()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtRequesterId").value=retVal.ClientId;
			Client_LostFocus();
		}
		

	}
	
	function cmdFromClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtRequesterIdFrom").value=retVal.ClientId;
		}
		
	}
	
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtRequesterIdTo").value=retVal.ClientId;
		}
		
	}
	
	function lstsStatus_onChange()
	{
		//if(document.all("hdnMode").value=="UP")
		//{
		 //document.all("lstsStatus").value="R";
		//}
	}
	function body_onload()
	{
		
		 if(document.all("hdnMode").value=="UP")
		 {
			document.all("lblTitle").style.display="None";
		 	document.all("Table5").style.display="None"
			document.all("Table4").style.display="None"
			document.all("divResult").style.display="inline"
			//document.all("txtFromDate").value="dd/mm/yyyy";
			//document.all("txtToDate").value="dd/mm/yyyy";
			//document.all("lstsStatus").value="R";
			document.all("txtHoldingLimit").style.display="None";
			document.all("Valuation").style.display="None";
			document.all("CmdViewReport").style.display="None";
			document.all("cmdConfig").style.display="None";
			document.all("lblTitle").innerText="Authorised Pan Details";
			document.all("ReportChk").style.display="None";
			document.all("lblDate").innerText="Modify On Date From";
			
		 }
		 else
		 {
			if(document.all("hdnMode").value=="Report")
			{
				document.all("CmdPrev").style.display="None";
				document.all("cmdFirst").style.display="None";
				document.all("cmdLast").style.display="None";
				document.all("cmdNext").style.display="None";
				document.all("currentpg").style.display="None";
				document.all("TotalPg").style.display="None";
				document.all("Table5").style.display="None";
				document.all("Table4").style.display="None";
				document.all("NavigationButtons").style.display="None";
				document.all("divResult").style.display="None";
				//document.all("txtFromDate").value="dd/mm/yyyy";
				//document.all("txtToDate").value="dd/mm/yyyy";
				document.all("cmdSearch").style.display="None";
				document.all("lblDate").innerText="Statement Date From";
			
			}
			else
			{
			
	     		document.all("Table5").style.display="Block";
	     		document.all("Table4").style.display="Block";
	     		//document.all("txtFromDate").value="dd/mm/yyyy";
	     		document.all("ReportChk").style.display="None";
	     		document.all("lblDate").innerText="Modify On Date From";
	     		
				//document.all("txtToDate").value="dd/mm/yyyy";
				
				try
				{
				document.all("cmdAutho").style.display="None";
				}
				catch(e){}
				
				document.all("txtHoldingLimit").style.display="None";
				document.all("Valuation").style.display="None";
				document.all("CmdViewReport").style.display="None";
				document.all("cmdConfig").style.display="None";
				document.all("lblTitle").innerText="View Pan Details";
				
			}
	     }
		
	}
	
	function cmdClear_Click()
	{
		document.all("txtRequesterId").value="";
		document.all("txtFirstName").value="";
		document.all("txtFirstPan").value="";
		document.all("txtSecondName").value="";
		document.all("txtSecondPan").value="";
		document.all("txtThirdName").value="";
		document.all("txtThirdPan").value="";
		document.all("hdnStatus").value=""
		document.all("hdnFPan").value ="";
		document.all("hdnSPan").value = "";
		document.all("hdnTPan").value = "";
		document.all("txtFFlag").value ="";
		document.all("txtSFlag").value = "";
		document.all("txtTFlag").value = "";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
		
		document.all("cmdUpdate").disabled=true;
		document.all("hdnClientID").value="";
		
		document.all("Second_Name").style.display="Block";
		document.all("Third_Name").style.display="Block";
	}
	function cmdCler_Click()
	{
		document.all("txtLocation").value = "";
		document.all("txtPan").value = "";
		document.all("txtRequesterIdFrom").value = "";
		document.all("txtRequesterIdTo").value = "";
		document.all("txtHoldingLimit").value = "";
		document.all("lstsStatus").value = "ALL";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
	}
	
	function submitMe()
	{
	
	 var FClient_id;
	 var TClient_id;
	 var sError="";
	
		document.all("hdnClientID").value = "";
		document.all("txtRequesterId").value=""; 
		document.all("txtFirstName").value="";
		document.all("txtFirstPan").value="";
		document.all("txtSecondName").value="";
		document.all("txtSecondPan").value="";
		document.all("txtThirdName").value="";
		document.all("txtThirdPan").value="";
		document.all("hdnStatus").value=""
		document.all("hdnFPan").value ="";
		document.all("hdnSPan").value = "";
		document.all("hdnTPan").value = "";
		document.all("txtFFlag").value ="";
		document.all("txtSFlag").value = "";
		document.all("txtTFlag").value = "";
		document.all("cmdUpdate").disabled=true;
		document.all("txtFirstPan").readOnly=true;
		document.all("txtThirdPan").readOnly=true;
		document.all("txtSecondPan").readOnly=true;
		document.all("txtFFlag").readOnly=true;
		document.all("txtSFlag").readOnly=true;
		document.all("txtTFlag").readOnly=true;
		
	
	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date";
			
			}
		}
			
		
	 FClient_id=document.all("txtRequesterIdFrom").value
	 TClient_id=document.all("txtRequesterIdTo").value
	 
	 if(FClient_id=="" && TClient_id=="" && FromDate=="dd/mm/yyyy" && ToDate=="dd/mm/yyyy")
		sError=sError+"Enter Client ID Or Date Range";

	 
	 if(FClient_id!="" && TClient_id!="" )
	 {
		if(FClient_id!="" && TClient_id=="")
		sError+="Enter Valid To Client ID";
		   
		if(FClient_id=="" && TClient_id!="")
		sError+="Enter Valid From Client ID";
		   
		if(FClient_id > TClient_id)
			sError+="To Client ID Should Be Greater Than From Client ID";
	
	 }

	    if(sError=="")
			return true;
		else
		{
		alert(sError);
		return false;
		}
	 
	}

	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtRequesterId" 
					|| e.name == "txtRequesterIdFrom"  
					|| e.name == "txtRequesterIdTo" 
					|| e.name == "txtHoldingLimit" 
					|| e.name == "txtLocation" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			else if(e.name == "txtLocation")
			{
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
			} 
			else if (e.name == "txtFromDate"
					|| e.name == "txtToDate"
			) 
			{   
				e.onkeydown = new Function("date_onkeydown();");
			}  
			
			else if(e.name == "txtPan" || e.name == "txtFirstPan" || e.name == "txtSecondPan" || e.name == "txtThirdPan" )
			{
				e.onkeypress = new Function ("eventHandler('PAN','')") ;	
			} 
			else if(e.name == "txtFFlag" || e.name == "txtSFlag" || e.name == "txtTFlag")
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
				     
		}		      
			return true ; 
	}

	function Client_LostFocus()
	{

	  if(document.all("txtRequesterId").value=="")
	    return false;
	  else
	  {
		if(document.all("txtRequesterId").value==document.all("hdnClientID").value)
			return false;

		document.all("hdnClientID").value=document.all("txtRequesterId").value;
		var str="Search";
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		
		var sURL = "UpdatePanDetails.aspx?MODE=Release&InstCode=" + str +"&ClientId="+document.all("txtRequesterId").value;  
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
		
			var nodeFHolder = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_NAME");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
				alert("No Records Found");
				document.all("txtFirstName").value = "";
				document.all("txtSecondName").value = "";
				document.all("txtThirdName").value = "";
				
				document.all("txtFirstPan").value = "";
				document.all("txtSecondPan").value = "";
				document.all("txtThirdPan").value = "";
				
				document.all("txtFFlag").value = "";
				document.all("txtSFlag").value = "";
				document.all("txtTFlag").value = "";
				
				document.all("hdnSPan").value = "";
				document.all("hdnTPan").value = "";
				document.all("hdnFPan").value = "";
				
				document.all("hdnFFlag").value = "";
				document.all("hdnSFlag").value = "";
				document.all("hdnTFlag").value = "";

				document.all("hdnFFlagOld").value = "";
				document.all("hdnSFlagOld").value = "";
				document.all("hdnTFlagOld").value = "";
																
				return null;
			}
		
		
		
		//var nodeFHolder = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_NAME");
		var nodeSHolder = objXmlDom.getElementsByTagName("RES/SECOND_HOLDER_NAME");
		var nodeTHolder = objXmlDom.getElementsByTagName("RES/THIRD_HOLDER_NAME");
		
		var nodeFPHolder = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_PAN");
		var nodeSPHolder = objXmlDom.getElementsByTagName("RES/SECOND_HOLDER_PAN");
		var nodeTPHolder = objXmlDom.getElementsByTagName("RES/THIRD_HOLDER_PAN");
		var nodebo_status =	   objXmlDom.getElementsByTagName("RES/BO_STATUS");
		
		var nodeFFlag = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_PAN_FLAG");
		var nodeSFlag= objXmlDom.getElementsByTagName("RES/SECOND_HOLDER_PAN_FLAG");
		var nodeTFlag = objXmlDom.getElementsByTagName("RES/THIRD_HOLDER_PAN_FLAG");

		var nodeFFlag_Old = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_PAN_FLAG_OLD");
		var nodeSFlag_Old= objXmlDom.getElementsByTagName("RES/SECOND_HOLDER_PAN_FLAG_OLD");
		var nodeTFlag_Old= objXmlDom.getElementsByTagName("RES/THIRD_HOLDER_PAN_FLAG_OLD");		
		
		if(nodebo_status.item(0).text=='')
			document.all("hdnStatus").value="";
		else
			document.all("hdnStatus").value=nodebo_status.item(0).text;
	
		if(nodeFHolder.item(0).text!="")
		{
			document.all("hdnFPan").value =nodeFPHolder.item(0).text;
			document.all("txtFirstName").value = nodeFHolder.item(0).text;
			document.all("txtFirstPan").value = nodeFPHolder.item(0).text;
			document.all("txtFFlag").value = nodeFFlag.item(0).text;
			document.all("hdnFFlag").value = nodeFFlag.item(0).text;
			document.all("hdnFFlagOld").value = nodeFFlag_Old.item(0).text;
		}
		else
		{
			document.all("txtFirstName").value = "";
			document.all("txtFirstPan").value = "";
			document.all("hdnFPan").value ="";
			document.all("txtFFlag").value = "";
			document.all("hdnFFlag").value = "";
			document.all("hdnFFlagOld").value = "";
		}
		
		if(nodeSHolder.item(0).text!="")
		{
			
			document.all("Second_Name").style.display="Block";
			document.all("txtSecondName").value = nodeSHolder.item(0).text;
			document.all("txtSecondPan").value = nodeSPHolder.item(0).text;
			document.all("hdnSPan").value = nodeSPHolder.item(0).text;
			document.all("txtSFlag").value = nodeSFlag.item(0).text;
			document.all("hdnSFlag").value = nodeSFlag.item(0).text;
			document.all("hdnSFlagOld").value = nodeSFlag_Old.item(0).text;
		}
		else
		{
		 
		  document.all("Second_Name").style.display="NONE";
		  document.all("txtSecondName").value = "";
		  document.all("txtSecondPan").value = "";
		  document.all("hdnSPan").value ="";
		  document.all("txtSFlag").value ="";
		  document.all("hdnSFlag").value = "";
		  document.all("hdnSFlagOld").value = "";
		}
		
		if(nodeTHolder.item(0).text !="")
		{
			document.all("Third_Name").style.display="Block";
			document.all("txtThirdName").value = nodeTHolder.item(0).text;
			document.all("txtThirdPan").value = nodeTPHolder.item(0).text;
			document.all("hdnTPan").value = nodeTPHolder.item(0).text;
			document.all("txtTFlag").value = nodeTFlag.item(0).text;
			document.all("hdnTFlag").value = nodeTFlag.item(0).text;
			document.all("hdnTFlagOld").value = nodeTFlag_Old.item(0).text;
		}
		else
		{
			document.all("Third_Name").style.display="NONE";
			document.all("txtThirdName").value = "";
			document.all("txtThirdPan").value = "";			
			document.all("hdnTPan").value = "";
			document.all("txtTFlag").value ="";
			document.all("hdnTFlag").value = "";
			document.all("hdnTFlagOld").value = "";
		}
		
		document.all("cmdUpdate").disabled=true;
		document.all("txtFirstPan").readOnly=true;
		document.all("txtThirdPan").readOnly=true;
		document.all("txtSecondPan").readOnly=true;
		document.all("txtFFlag").readOnly=true;
		document.all("txtSFlag").readOnly=true;
		document.all("txtTFlag").readOnly=true;
				 			
	    return true;
	    
	  }
	}
	
	function IsValidFlag(mCtrl)
    {
		var flag=mCtrl.value;
		if(mCtrl.readOnly==true)
			return;
		if(flag!="")
		{
			//if(flag !="Y" && flag !=" " )
			if(flag !="Y")
			{
				alert("Only 'Y' Allowed");
				mCtrl.focus();
				return false;
			}
		}
		
    }
    
	function ValidatePanNoFormat(mCtrl)
	{	
	
		if(mCtrl.readOnly==true)
			return true;
			
			var mPAN = mCtrl.value;
			if(mPAN!="" && mPAN.length !=10)
			{
				alert("Invalid PAN");
				mCtrl.focus();
				return false;
			}
			
			for(var i=0;i<mPAN.length;i++)
			{
				if(i <=4 || i ==9)
				{
					if(!isNaN(mPAN.substr(i,1)))
					{
						alert("Invalid PAN Number");
						mCtrl.focus();
						return false;
					}
				}
				else
				{
					if(isNaN(mPAN.substr(i,1)))
					{
						alert("Invalid PAN Number");
						mCtrl.focus();
						return false;
					}
				}
			}
			return true;
	}
	
	function validateEntry()
	{
		var sError="";	


	
		if(document.all("txtFirstPan").value == "" && document.all("txtSecondPan").value =="" && document.all("txtThirdPan").value =="")
		{
			alert("Please Update Atleast one Pan Details");
			return false;	
		}
		
		if(document.all("txtFirstName").value!="")
		{		
//			if(document.all("txtFirstPan").value!="")
			{
				if(document.all("txtFirstPan").value.length<10 && document.all("txtFirstPan").value.length>0 )
				sError+="Enter Valid First Holder Pan No Min Length 10 Chars"+"\n";
			}
		}

		if(document.all("txtSecondName").value!="")
		{		
//			if(document.all("txtSecondPan").value!="")
			{
				if(document.all("txtSecondPan").value.length<10 && document.all("txtSecondPan").value.length>0)
				sError+="Enter Valid Second Holder Pan No Min Length 10 Chars"+"\n";
			}
		}

		if(document.all("txtThirdName").value!="")
		{		
			//if(document.all("txtThirdPan").value!="")
			{
				if(document.all("txtThirdPan").value.length<10 && document.all("txtThirdPan").value.length>0)
				sError+="Enter Valid Third Holder Pan No Min Length 10 Chars"+"\n";
			}
		}
		
		
		if(document.all("txtRequesterId").value=="")
			sError+="Enter Valid Client ID"+"\n";
		
		if(document.all("txtFFlag").value == "Y" && document.all("txtFirstPan").value == "")
			sError+="Enter Valid PAN For First Holder"+"\n";
		
		if(document.all("txtSFlag").value == "Y" && document.all("txtSecondPan").value == "")
			sError+="Enter Valid PAN For Second Holder"+"\n";

		if(document.all("txtTFlag").value == "Y" && document.all("txtThirdPan").value == "")
			sError+="Enter Valid PAN For Third Holder"+"\n";
			
			

		
		if(document.all("txtFFlag").value == "Y" && document.all("txtFirstPan").value != "")
			{
				if(!ValidatePanNoFormat(document.all("txtFirstPan")))
					return false;
					
			}

		if(document.all("txtSFlag").value == "Y" && document.all("txtSecondPan").value != "")
			{
				if(!ValidatePanNoFormat(document.all("txtSecondPan")))
					return false;
			}

		if(document.all("txtTFlag").value == "Y" && document.all("txtThirdPan").value != "")
			{
				if(!ValidatePanNoFormat(document.all("txtThirdPan")))
					return false;
			}	
			
		
			if(trim(document.all("txtFirstPan").value)!="")
			{
				if(document.all("txtFirstPan").value!=document.all("hdnFPan").value)
				{
					if(trim(document.all("txtFFlag").value)!="Y")
					{				
						sError+="Please Update The PAN Flag For First Holder "+"\n";
					}
				}
			}
		 	 
		
		if(trim(document.all("txtSecondName").value)!="")
		{
				if(trim(document.all("txtSecondPan").value)!="")
				{
					if(document.all("txtSecondPan").value != document.all("hdnSPan").value)
					{
						if(trim(document.all("txtSFlag").value)!="Y")
						{
							sError+="Please Update The PAN Flag For Second Holder "+"\n";
						}
					}
			}
		}
	
		if(trim(document.all("txtThirdName").value)!="")
		{

				if(trim(document.all("txtThirdPan").value) !="")
				{
					if(document.all("txtThirdPan").value != document.all("hdnTPan").value)
					{
						if(trim(document.all("txtTFlag").value)=="")
						{
							sError+="Please Update The PAN Flag For Third Holder "+"\n";
						}
					}
				}			
		}
		
		if(sError=="")
		{
			if(
				document.all("txtFirstPan").value==document.all("hdnFPan").value
				&&
				document.all("txtSecondPan").value==document.all("hdnSPan").value
				&&
				document.all("txtThirdPan").value==document.all("hdnTPan").value
				&&
				document.all("txtFFlag").value==document.all("hdnFFlag").value
				&&
				document.all("txtSFlag").value==document.all("hdnSFlag").value
				&&
				document.all("txtTFlag").value==document.all("hdnTFlag").value
			  )
			  {
				//alert("Please Update The Details");
				//return false;
			  }
			return true;
		}
		else
		{
		alert(sError);
		return false;
		}
	}
	
	function Modify()
	{
		
	if(document.all("hdnStatus").value ==1001 || document.all("hdnStatus").value =='' || document.all("hdnStatus").value ==1006 || document.all("hdnStatus").value ==1007)
	{
	 if(document.all("txtRequesterId").value!="")
	 {
				
		if(trim(document.all("txtFirstName").value)!="")
		   document.all("txtFirstPan").readOnly=false;
		if(trim(document.all("txtThirdName").value)!="")
		   document.all("txtThirdPan").readOnly=false;
		if(trim(document.all("txtSecondName").value)!="")
		   document.all("txtSecondPan").readOnly=false;
		
		  
		 if(trim(document.all("txtFFlag").value)=="Y" && document.all("txtFirstPan").value!="" && trim(document.all("hdnFFlagOld").value)=="Y"  )
		 {
			document.all("txtFirstPan").readOnly=true;
			document.all("txtFFlag").readOnly=true;
		 }
		 else
		 {
		 	document.all("txtFirstPan").readOnly=false;
			document.all("txtFFlag").readOnly=false;
		 }		 
		
		 if(trim(document.all("txtSFlag").value)=="Y" && document.all("txtSecondPan").value!="" && trim(document.all("hdnSFlagOld").value)=="Y"  )
		 {
			document.all("txtSecondPan").readOnly=true;
			document.all("txtSFlag").readOnly=true;
		 }
		 else
		 { 
		 	document.all("txtSecondPan").readOnly=false;
			document.all("txtSFlag").readOnly=false;
		 }
	
		 if(trim(document.all("txtTFlag").value)=="Y" && document.all("txtThirdPan").value!="" && trim(document.all("hdnTFlagOld").value)=="Y")
		 {
			document.all("txtThirdPan").readOnly=true;
			document.all("txtTFlag").readOnly=true;
		 }
		 else
		 {
		 	document.all("txtThirdPan").readOnly=false;
			document.all("txtTFlag").readOnly=false;
		 }
	
		 	 		 
		 document.all("cmdUpdate").disabled=false;
	 }
	 }
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD style="HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" ForeColor="Blue" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"> Update PAN Details</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 8px" align="left"></TD>
					</TR>
					<TR>
						<td>
							<table id="Table5" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="1" width="100%" border="1">
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 15px">Client ID</TD>
												<TD style="WIDTH: 287px; HEIGHT: 15px"><INPUT class="InputText" id="txtRequesterId" onblur="return Client_LostFocus();" style="WIDTH: 107px; HEIGHT: 20px"
														type="text" maxLength="8" size="12" name="txtRequesterId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
														tabIndex="0" type="button" value="Save">...</BUTTON></TD>
												<TD style="WIDTH: 151px; HEIGHT: 15px"><INPUT id="hdnUserID" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserID"
														runat="server" width="0px"><INPUT id="hdnClient" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnClient"
														runat="server" width="0px"><INPUT id="hdnMode" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
														runat="server" width="0px"><INPUT id="hdnStatus" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
														runat="server" width="0px"><INPUT id="hdnFPan" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnFPan"
														runat="server" width="0px"><INPUT id="hdnSPan" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSPan"
														runat="server" width="0px"><INPUT id="hdnTPan" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnTPan"
														runat="server"><INPUT id="hdnClientID" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientID"
														runat="server" width="0px"><INPUT id="hdnTimeStamp" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTimeStamp"
														runat="server" width="0px"><INPUT id="hdnRequestId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
														runat="server"><INPUT id="hdnFFlag" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnFFlag"
														runat="server" width="0px"><INPUT id="hdnSFlag" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSFlag"
														runat="server" width="0px"><INPUT id="hdnTFlag" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTFlag"
														runat="server" width="0px"><INPUT id="hdnFFlagOld" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnFFlagOld"
														runat="server" width="0px"><INPUT id="hdnSFlagOld" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSFlagOld"
														runat="server" width="0px"><INPUT id="hdnTFlagOld" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTFlagOld"
														runat="server" width="0px"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 25px">First Holder
												</TD>
												<TD style="WIDTH: 287px; HEIGHT: 25px"><INPUT class="InputText" id="txtFirstName" style="WIDTH: 297px; HEIGHT: 20px" disabled
														type="text" maxLength="16" size="44" name="txtFirstName" runat="server"></TD>
												<TD style="WIDTH: 151px" align="left">PAN <INPUT class="InputText" id="txtFirstPan" style="WIDTH: 112px; HEIGHT: 20px" readOnly type="text"
														maxLength="10" size="13" name="txtFirstPan" runat="server">
												</TD>
												<td style="HEIGHT: 25px">Flag <INPUT class="inputtext" id="txtFFlag" style="WIDTH: 37px; HEIGHT: 19px" readOnly type="text"
														size="1" name="txtFFlag" runat="server"></td>
											</TR>
											<TR id="Second_Name">
												<TD style="WIDTH: 97px; HEIGHT: 25px">Second Holder
												</TD>
												<TD style="WIDTH: 287px"><INPUT class="InputText" id="txtSecondName" style="WIDTH: 297px; HEIGHT: 20px" disabled
														type="text" maxLength="16" size="44" name="txtSecondName" runat="server"></TD>
												<TD style="WIDTH: 151px" align="left">PAN <INPUT class="InputText" id="txtSecondPan" style="WIDTH: 112px; HEIGHT: 20px" readOnly
														type="text" maxLength="10" size="13" name="txtSecondPan" runat="server">
												</TD>
												<td>Flag <INPUT class="inputtext" id="txtSFlag" style="WIDTH: 37px; HEIGHT: 19px" readOnly type="text"
														size="1" name="txtSFlag" runat="server"></td>
											</TR>
											<TR id="Third_Name">
												<TD style="WIDTH: 97px; HEIGHT: 25px">Third Holder
												</TD>
												<TD style="WIDTH: 287px"><INPUT class="InputText" id="txtThirdName" style="WIDTH: 297px; HEIGHT: 20px" disabled
														type="text" maxLength="16" size="44" name="txtThirdName" runat="server"></TD>
												<TD style="WIDTH: 151px">PAN <INPUT class="InputText" id="txtThirdPan" style="WIDTH: 111px; HEIGHT: 20px" readOnly type="text"
														maxLength="10" size="13" name="txtThirdPan" runat="server"></TD>
												<td>Flag <INPUT class="inputtext" id="txtTFlag" style="WIDTH: 37px; HEIGHT: 19px" readOnly type="text"
														size="1" name="txtTFlag" runat="server"></td>
											</TR>
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 25px"></TD>
												<TD align="right" colSpan="4"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnAllowedClientRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="100" name="hdnAllowedClientRange" runat="server"><INPUT id="hdnAllowedDateRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="-1" name="hdnAllowedDateRange" runat="server"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="Y" name="DisplayType" runat="server">&nbsp;<INPUT class="InputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
														onclick="Modify();" type="button" value="Modify" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="U"
														onclick="return validateEntry();" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="cmdClear_Click();" type="button" value="Clear" name="cmdNew"></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<TR>
									<TD>
										<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="0" border="1">
											<TR>
												<TD style="WIDTH: 134px; HEIGHT: 15px">Branch</TD>
												<TD style="WIDTH: 181px; HEIGHT: 15px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
														maxLength="6" size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
														type="button" value="..." name="cmdSearchLocations"></TD>
												<TD style="WIDTH: 81px; HEIGHT: 15px">Client ID
												</TD>
												<TD style="HEIGHT: 15px"><INPUT class="InputText" id="txtRequesterIdFrom" onblur="CopyTo(this.value,'txtRequesterIdTo')"
														style="WIDTH: 65px; HEIGHT: 20px" type="text" maxLength="8" size="5" name="txtRequesterIdFrom" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
														tabIndex="0" name="cmdFromClient" type="button" value="Save">...</BUTTON>&nbsp;To
													<INPUT class="InputText" id="txtRequesterIdTo" style="WIDTH: 65px; HEIGHT: 20px" type="text"
														maxLength="8" size="4" name="txtRequesterIdTo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
														tabIndex="0" name="cmdToClient" type="button" value="Save">...</BUTTON><FONT color="red"></FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 134px; HEIGHT: 4px">PAN</TD>
												<td style="WIDTH: 181px; HEIGHT: 4px"><INPUT class="InputText" id="txtPan" style="WIDTH: 111px; HEIGHT: 20px" type="text" maxLength="10"
														size="13" name="txtPan" runat="server"></td>
												<TD style="WIDTH: 81px; HEIGHT: 4px">Status&nbsp;</TD>
												<TD style="HEIGHT: 4px"><SELECT id="lstsStatus" style="WIDTH: 136px" tabIndex="0" onchange="lstsStatus_onChange();"
														name="lstStatus" runat="server">
														<OPTION value="ALL" selected>ALL</OPTION>
														<OPTION value="Y">With PAN</OPTION>
														<OPTION value="N">Without PAN</OPTION>
														<OPTION value="C">Captured</OPTION>
														<OPTION value="R">Released</OPTION>
														<OPTION value="FWP">Flag Without PAN</OPTION>
														<OPTION value="PWF">Pan Without Flag</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 134px; HEIGHT: 21px">
													<DIV id="lblDate" style="DISPLAY: inline; WIDTH: 128px; HEIGHT: 15px" ms_positioning="FlowLayout"></DIV>
												</TD>
												<TD style="WIDTH: 181px; HEIGHT: 21px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
														maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">
													To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
														size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
												<TD style="WIDTH: 81px; HEIGHT: 21px"><span id="Valuation">Valuation&nbsp;Limit&nbsp;</span></TD>
												<TD style="HEIGHT: 21px"><INPUT class="InputText" id="txtHoldingLimit" style="HEIGHT: 20px" type="text" maxLength="9"
														size="16" name="txtHoldingLimit" runat="server"></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px" colSpan="2"><span id="NavigationButtons">
														<asp:button id="cmdFirst" accessKey="{" designtimesp="12117" runat="server" CssClass="InputButton"
															Width="20px" Height="18px" Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="<" runat="server" Width="20px" CssClass="Inputbutton" Height="18px"
															Text="<" CausesValidation="False"></asp:button>&nbsp;Page
														<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>Of &nbsp;
														<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;&nbsp;
														<asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" CssClass="Inputbutton" Height="18px"
															Text=">" CausesValidation="False"></asp:button>
														<asp:button id="cmdLast" accessKey="}" designtimesp="23931" runat="server" CssClass="InputButton"
															Width="20px" Height="18px" Text=">>"></asp:button></span></TD>
												<TD style="HEIGHT: 20px" align="right" colSpan="2"><span id="ReportChk"><INPUT id="chkReport" disabled type="checkbox" name="chkReport">
														Text&nbsp;File&nbsp;&nbsp;</span><asp:button id="CmdViewReport" accessKey="E" runat="server" Width="80px" CssClass="InputButton"
														Height="20px" Text="View Report"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
														onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<asp:button id="cmdSearch" accessKey="E" runat="server" Width="80px" CssClass="InputButton"
														Height="20px" Text="Search"></asp:button>&nbsp;<INPUT class="inputbutton" id="cmdCler" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="cmdCler_Click();" type="button" value="Clear" name="cmdCler"> </SPAN></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 21px" colSpan="4"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px">Label</asp:label></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4">
													<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 210px"><asp:xml id="xmlSlipBookRequisition" runat="server" TransformSource="css/UpdatePanDetails.xslt"></asp:xml>&nbsp;
													</DIV>
												</TD>
											</TR>
											<TR>
												<TD colSpan="4" align="right"><INPUT class="InputButton" id="cmdAutho" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="L"
														onclick="Modify();" type="button" value="Authorise" name="cmdAutho" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
		&nbsp;
	</body>
</HTML>

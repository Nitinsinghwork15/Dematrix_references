<%@ Page language="c#" Codebehind="DTS_Inward.aspx.cs" AutoEventWireup="false"  Inherits="eDPBOS.NSDL.DTS_INWARD" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>DTS_INWARD</title>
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
		
		var RcvFrom = 1;
		var DocType = 1;
		var Status = 1;
		function cmdSearchDPId_Onclick()
		{
		var retVal; 
		retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 
			if(retVal != null)
			{
				document.all("txtClientName").style["display"]="none";
				document.all("txtDPName").style["display"]="inline";
				document.all("txtRegistrarName").style["display"]="none";
				
 				document.all("txtDPId").value=retVal.DPId ;
				document.all("txtDPName").value=retVal.DPName;
			}
		}
		function cmdViewDetails_Onclick()
		{
			if (document.all("txtClientId").value.trim().length < 8)
				{
					alert("Invalid Client ID");
					return false;
				}	
			else
			{
				/*var retVal;
				retVal = window.showModalDialog("../nsdl/frmClientDetails.aspx","","dialogHeight:450px;dialogWidth:990px; resizable=yes; scrollbars=yes;"); 
				return true;*/
				
				var sClient;
				//var sISIN;
				//var sDate;				
				sClient = document.all("txtClientId").value;					
				var retVal;
				var oArg = new Object();
				oArg.clientid=sClient;				
				retVal = window.showModalDialog("../NSDL/FrameClientDetails.htm",oArg,"dialogHeight:425px;dialogWidth:1000px; resizable=yes; scrollbars=yes;"); 
				if(retVal != null)
				{
					document.all("txtClientId").value=retVal.clientid;
					//document.all("txtISINShortName").value = retVal.CompanyName +" [" + retVal.IsinShortName +"]";
				}
				return;	
			}	
		}
		
		function getUserDetails(UserID)
		{
			//alert(UserID);
			if(UserID=="")
				return false;
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "../core/UserHelpList.aspx?MODE=GET&UserID="+UserID;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert(szReply);
			if (objHTTP.status != 200)
			{
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return false;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return false;
			}
			var nodes4=objXmlDom.getElementsByTagName("RES/User/UserID");

			if(nodes4.item(0).childNodes.item(0).text=="No Records Found")
			{
				alert("Invalid User ID");
				return false;
			}
			else if(nodes4.item(0).childNodes.item(0).text==UserID)
			{
				return true;
			}
		}
		
		function cmdSearchRegistrar_Onclick()
		{
			
			var retVal; 
			var IsinRegistrarList;
			var oArg = new Object();
			oArg.IsinRegistrarList = "";
			retVal = window.showModalDialog("FrameIsinRegistrarListSingleSel.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtClientName").style["display"]="none";
				document.all("txtDPName").style["display"]="none";
				document.all("txtRegistrarName").style["display"]="inline";
				
				document.all("txtRegistrarName").value =  retVal.RegistrarName
				document.all("txtSearchRegistrarCode").value = retVal.RegistrarCode;			
				
			}
			return ;
		}		

		function cmdSearchUsers_onclick()
		{
			
			var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 
			
			if(retVal == null)
				return;	
			document.all("txtForwardTo").value=retVal.UserId;
		}
		
	function cmdSearchClient_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
			{
				return;
			}	
			document.all("txtClientName").style["display"]="inline";
			document.all("txtDPName").style["display"]="none";
			document.all("txtRegistrarName").style["display"]="none";
			
			document.all("txtClientId").value=retVal.ClientId;
			document.all("txtClientName").value=retVal.FirstHolderName;
	}
	function txtClientId_onChange()
	{
		document.all("txtClientName").value="";
		var sClientId=document.all("txtClientID").value;
		GET_DECRIPTION_FOR_CODE('','HOLDER',sClientId,'txtClientName,null,null')
	}

	/*function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates  
               
            if (e.name == "txtRcvDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}   
		//txtClientId 	      
		if (e.name == "txtClientId" || e.name == "txtSearchRegistrarCode" )
		{
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;				
		}
		
		}  
		 return true ;
	}*/
	
	function cmbDocType_onChange()
	{		
		if (document.all("cmbDocType").value == "5")
		{//If document type is Other Check Inward Document Type Master
			document.all("pnlDesc").style.display = "inline";
			document.all("pnltxtDesc").style.display = "inline";
		}
		else
		{
			document.all("pnlDesc").style.display = "none";
			document.all("pnltxtDesc").style.display = "none";
		}
	}
	
	function cmbRcvFrom_onChange()
	{	//alert(document.all("cmbRcvFrom").selectedIndex = RcvFrom;
		 switch(document.all("cmbRcvFrom").value)
		 { 
			case "1":
				document.all("pnlClientID").style.display = "inline";
				document.all("pnlRcvOther").style.display = "none";	 
				document.all("pnlDPID").style.display = "none";	 
				document.all("pnlRegID").style.display = "none";
				document.all("pnltxtClientID").style.display = "inline";
				document.all("pnltxtRcvOther").style.display = "none";	 
				document.all("pnltxtDPID").style.display = "none";	 
				document.all("pnltxtRegID").style.display = "none";					
				break;
			case "2":
				document.all("pnlClientID").style.display = "none";
				document.all("pnlRcvOther").style.display = "none";	 
				document.all("pnlDPID").style.display = "inline";
				document.all("pnlRegID").style.display = "none";	
				document.all("pnltxtClientID").style.display = "none";
				document.all("pnltxtRcvOther").style.display = "none";	 
				document.all("pnltxtDPID").style.display = "inline";
				document.all("pnltxtRegID").style.display = "none";	
				break;
			case "4":
				document.all("pnlClientID").style.display = "none";
				document.all("pnlRcvOther").style.display = "none";	 
				document.all("pnlDPID").style.display = "none";
				document.all("pnlRegID").style.display = "none";
				document.all("pnltxtClientID").style.display = "none";
				document.all("pnltxtRcvOther").style.display = "none";	 
				document.all("pnltxtDPID").style.display = "none";
				document.all("pnltxtRegID").style.display = "none";		
				break;
			case "8":
				document.all("pnlClientID").style.display = "none";
				document.all("pnlRcvOther").style.display = "none";	 
				document.all("pnlDPID").style.display = "none";
				document.all("pnlRegID").style.display = "inline";
				document.all("pnltxtClientID").style.display = "none";
				document.all("pnltxtRcvOther").style.display = "none";	 
				document.all("pnltxtDPID").style.display = "none";
				document.all("pnltxtRegID").style.display = "inline";		
				break;												
			case "16":
				document.all("pnlClientID").style.display = "none";
				document.all("pnlRcvOther").style.display = "inline";	 
				document.all("pnlDPID").style.display = "none";
				document.all("pnlRegID").style.display = "none";	
				document.all("pnltxtClientID").style.display = "none";
				document.all("pnltxtRcvOther").style.display = "inline";	 
				document.all("pnltxtDPID").style.display = "none";
				document.all("pnltxtRegID").style.display = "none";	
				break;																
		 }
	}
	/*function body_onload()
	{
		document.all("cmbDocType").value = DocType;
		cmbDocType_onChange();
		document.all("cmbRcvFrom").value = RcvFrom;
		cmbRcvFrom_onChange();
		document.all("cmbStatus").value = Status;
	}*/
	
	
	
	function cmdSave_onClick()
	{	
		//if (document.all("cmbDocType").value == "5" ||document.all("cmbRcvFrom").value=="1")
		//{
		//	var bAns =confirm("Recieved from client account closure request.");
		//}
		
		
		/*if (document.all("txtInwardID").value == "" && !document.all("chkForwarded").checked)
		{
			document.all("cmbStatus").value = 1001;
			document.all("hdnStatus").value = 1001;
		}*/
		if( document.all("cmbStatus").value == 1002 && document.all("txtForwardTo").value == "")
		{
			alert("Please enter Forward To User");
			return false;
		}
		
		if ((document.all("hdnStatus").value == "1001"||document.all("txtInwardID").value == "") && document.all("chkForwarded").checked)
		{	
			document.all("cmbStatus").value = 1002;
			document.all("hdnStatus").value = 1002;
		}				
		if(document.all("hdnStatus").value != 1001)
		{
				if (document.all("cmbStatus").value * 1 < document.all("hdnStatus").value * 1 )
				{
					alert("Can not mark status to previous backward status");
					return false;
				}
				if ((document.all("cmbStatus").value == 1005) && (document.all("txtRemark").value.trim().length==0))
				{
					alert("Please enter remark");
					return false;					
				}
				if (document.all("cmbStatus").value == 1005)
				{
					var bAns = confirm("Do you wish to Reject Inward")
					//alert(bAns);
					return bAns;
				}
		}
		if (document.all("chkForwarded").checked && document.all("txtForwardTo").value.trim().length == 0 )
		{
			alert("Please enter Forward To User");
			return false;
		}
		 switch(document.all("cmbRcvFrom").value)
		 { 
			case "1":
				if (document.all("txtClientId").value.trim().length < 8)
				{
					alert("Enter 8 digits Client ID");
					return false;
				}				
				break;
			case "2": 
				if (document.all("txtDPId").value.trim().length < 8)
				{
					alert("Enter 8 digit DP ID");
					return false;
				}				
				break;
			case "4":
				return true;
				break;
			case "8":  
				if (document.all("txtSearchRegistrarCode").value.trim().length == 0)
				{
					alert("Please enter Registrar Code");
					return false;
				}				
				break;
			case "16":
			 
				if (document.all("txtRcvFromDesc").value.trim().length == 0)
				{
					alert("Please enter Received From Description");
					return false;
				}
				break;					
		 }
		 //Biz Date Validation
		 		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ReceiveDate = document.all("txtRcvDate").value;
				if((isDate(ReceiveDate,"dd-MM-yyyy")) || (isDate(ReceiveDate,"dd/MM/yyyy")))
				{
				var retValCompare = compareDates(ReceiveDate,BusinessDate);
					if(!retValCompare)
					{
						alert("Receive Date must be less than or equal to Business Date.");
						return false;
					}
				}
				else
				{
					alert("Invalid Receive Date Format");
					return false;
				}
		return true;
	}
	
	
	function cmdNew_onClick()
	{	
		var businessdate;
		businessdate= window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		//LockControls(false);
		document.all("txtRcvDate").value =  businessdate ; 
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("txtDescription").value="";
		document.all("txtDPId").value="";
		document.all("txtDPName").value="";
		document.all("txtInwardID").value="";
		document.all("pnlInwardID").style["display"]="none"; 
		document.all("pnltxtInwardID").style["display"]="none"; 		
		//document.all("pnlStatus").style["display"]="none"; 
		//document.all("pnltxtStatus").style["display"]="none"; 
		document.all("txtRcvFromDesc").value="";
		document.all("txtRegistrarName").value="";
		document.all("txtRemark").value="";
		document.all("txtSearchRegistrarCode").value="";
		document.all("chkDispatchToHo").checked=true;
		document.all("chkForwarded").checked=false;
		document.all("cmdSave").value = "Save";
		document.all("cmdSave").accessKey = "S";
		document.all("txtForwardTo").value = "";
		document.all("cmbDocType").value = 1;
		cmbDocType_onChange();
		document.all("cmbRcvFrom").value = 1;
		cmbRcvFrom_onChange();
		document.all("cmbStatus").value = 1001;
		document.all("hdnStatus").value="1001";
		document.all("tblSearch").style["display"]="none";
		document.all("cmdSave").disabled  = false;	
		//search clear
		document.all("txtLocationId").value="";
		document.all("txtRemarkView").value="";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("cmbStatusView").value=-1;
		//document.all("txtClientName").style["display"]="none";
		//document.all("txtDPName").style["display"]="none";
		//document.all("txtRegistrarName").style["display"]="none";
		//document.all("lblInstructionDetails").value= "0";
		//LockControls(false);
		//document.all("cmdBack").style["display"] = "none";
		
	}
		function LockControls(bLock)
		{
			document.all("txtDescription").disabled = bLock;
			document.all("txtRcvDate").disabled = bLock;
			document.all("cmbDocType").disabled = bLock;
			document.all("chkDispatchToHo").disabled = bLock;
			document.all("txtForwardTo").disabled = bLock;
			document.all("cmdSearchUser").disabled = bLock;
			document.all("cmbRcvFrom").disabled = bLock;
			document.all("txtClientId").disabled = bLock;
			document.all("cmdSearchClient").disabled = bLock;
			document.all("txtClientName").disabled = bLock;
			document.all("cmdSearchRegistrar").disabled = bLock;
			document.all("txtSearchRegistrarCode").disabled = bLock;
			document.all("txtDPId").disabled = bLock;
			document.all("cmdSearchDPId").disabled = bLock;
			document.all("txtDPName").disabled = bLock;
			document.all("txtRegistrarName").disabled = bLock;
			document.all("txtRcvFromDesc").disabled = bLock;
			document.all("txtRemark").disabled = bLock;
			document.all("pnlClientID").disabled = bLock;
			document.all("pnlDPID").disabled = bLock;
			document.all("pnlRegID").disabled = bLock;
			document.all("pnlRcvOther").disabled = bLock;
			document.all("pnlInwardID").disabled = bLock;
			document.all("pnlStatus").disabled = bLock;
			
			document.all("pnltxtClientID").disabled = bLock;
			document.all("pnltxtDPID").disabled = bLock;
			document.all("pnltxtRegID").disabled = bLock;
			document.all("pnltxtRcvOther").disabled = bLock;
			document.all("pnltxtInwardID").disabled = bLock;
			document.all("pnltxtStatus").disabled = bLock;
			
			document.all("txtInwardID").disabled = bLock;			
			document.all("cmbStatus").disabled = bLock;
			document.all("chkForwarded").disabled = bLock;
			document.all("cmdSave").disabled = bLock;
		}
		
		/*function chkForwarded_onClick()
		{
			if (document.all("hdnStatus").value*1 >= 1002)
			{
				//alert("");
				document.all("chkForwarded").checked = true; 
			}
		}*/
		
		
		///view script
		
			function cmdSearchLocations_onclick()
				{
					var retVal;
					retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
					
					if(retVal == null)
						return;
					
					document.all("txtLocationId").value=retVal.LocationId;
				}

		function body_onload()
			{
			//InitializeMenuArea();
			addhandlers(document.all);
			
			document.all("cmbDocType").value = DocType;
			cmbDocType_onChange();
			document.all("cmbRcvFrom").value = RcvFrom;
			cmbRcvFrom_onChange();
			document.all("cmbStatus").value = Status;
		
			/*var oArgrequest = window.dialogArguments;	
				if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
				{			
					var InstType=oArgrequest.InstType;
					
					for(i=0 ;i<document.all("ddlInstType").length;i++)
					{
						if(InstType == document.all("ddlInstType").item(i).value)
						{
						document.all("ddlInstType").selectedIndex = i;
						document.all("ddlInstType").disabled= "disabled";
						}
					}
					document.all("hdnInstType").value = InstType;
					
				}
				else
				{
				document.all("hdnInstType").value = "false";
				}								*/
			}
			
		function cmdClear_onClick()
		{
			document.all("txtLocationId").value="";
			document.all("txtRemarkView").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("cmbStatusView").value=-1;			
			document.all("tblSearch").style["display"]="none";
			document.all("cmdSave").disabled  = false;		
						
		}
	
		function cmdSearch_onClick()
		{		//clear save block
				var businessdate;
				businessdate= window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				//LockControls(false);
				document.all("txtRcvDate").value =  businessdate ; 
				document.all("txtClientId").value="";
				document.all("txtClientName").value="";
				document.all("txtDescription").value="";
				document.all("txtDPId").value="";
				document.all("txtDPName").value="";
				document.all("txtInwardID").value="";
				document.all("pnlInwardID").style["display"]="none"; 
				document.all("pnltxtInwardID").style["display"]="none"; 
				//document.all("pnlStatus").style["display"]="none"; 
				//document.all("pnltxtStatus").style["display"]="none"; 
				document.all("txtRcvFromDesc").value="";
				document.all("txtRegistrarName").value="";
				document.all("txtRemark").value="";
				document.all("txtSearchRegistrarCode").value="";
				document.all("chkDispatchToHo").checked=true;
				document.all("chkForwarded").checked=false;
				document.all("cmdSave").value = "Save";
				document.all("cmdSave").accessKey = "S";
				document.all("txtForwardTo").value = "";
				document.all("cmbDocType").value = 1;
				cmbDocType_onChange();
				document.all("cmbRcvFrom").value = 1;
				cmbRcvFrom_onChange();
				document.all("cmbStatus").value = 1;
				document.all("hdnStatus").value="1001";
				document.all("tblSearch").style["display"]="inline";
				document.all("cmdSave").disabled  = false;	
				// Clear ends. 
				
				
				
				var retVal = true;
				var sError = "";
				if(document.all("txtFromClientId").value !="" && document.all("txtToClientId").value !="")
				{
					if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
					sError = sError + "From Client Id can not be greater than To Client Id.\n";
					retVal =  false;
				}
				if((document.all("txtFromClientId").value== "" && document.all("txtToClientId").value!= "")
				|| (document.all("txtFromClientId").value != "" && document.all("txtToClientId").value== ""))
				{
					sError = sError + "Invalid Client Id range.\n";
					retVal =  false;
				}
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd-MM-yyyy") 
					&& isDate(sToDate,"dd-MM-yyyy");
					
				if(document.all("txtLocationId").value!="")
				{
					if(document.all("txtLocationId").value.length < 6)
					{
						sError = sError + "Location ID Must be 6 Digit.\n";						
						retVal = false;
					}	
				}
							
				
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
						sError = sError +"Error, From Date is greater than To Date.\n";
						retVal = false;
					}
				}	
				if((sFromDate == "dd/mm/yyyy") &&(sToDate == "dd/mm/yyyy"))
				{
					retVal = true;
				}							
				if(!retVal) 
				{
					sError = sError + "Enter valid date range\n";	
					retVal = false;
				}
				if(sError != "")
				{
					alert(sError);
					return false;
				}
				else
					return true;			
				
		}	
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];  
             
         
       // numbers  
        if (e.name == "txtClientId" || e.name == "txtSlipNo" || e.name == "txtLocationId"
			|| e.name == "txtFromClientId" || e.name == "txtToClientId")
        {        
        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
         else if (e.name == "txtSlipSeries" )
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
       else if (e.name == "txtFromDate" ||
					e.name == "txtToDate" ||
					e.name == "txtFromExeDate" ||
					e.name == "txtToExeDate"
					 )
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}
		 else if (e.name == "txtRcvDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}   
		      
		else if (e.name == "txtSearchRegistrarCode" )
		{
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;				
		}
		}      
		 return true ;
	}
		
	function cmdSearchFClientId_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
			{
				return;
			}	
			document.all("txtClientName").style["display"]="inline";
			document.all("txtDPName").style["display"]="none";
			document.all("txtRegistrarName").style["display"]="none";
			document.all("txtFromClientId").value=retVal.ClientId;
			
	}
	
	function cmdSearchTClientId_Onclick()
	{
		var retVal; 

		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
			{
				return;
			}	
			document.all("txtClientName").style["display"]="inline";
			document.all("txtDPName").style["display"]="none";
			document.all("txtRegistrarName").style["display"]="none";
			document.all("txtToClientId").value=retVal.ClientId;
			
	}
		
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);">
		<form id="DTS_INWARD" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px">&nbsp;
				<asp:label id="lblTitle" runat="server" Width="413px" CssClass="pageTitle" Font-Size="X-Small"
					Font-Bold="True">Inward Register</asp:label>
				<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
					borderColor="white" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<td style="WIDTH: 168px; HEIGHT: 9px"><asp:label id="lblMessage" runat="server" Width="160px" ForeColor="Red">lblMessage</asp:label></td>
						<td style="WIDTH: 393px; HEIGHT: 9px"><asp:label id="Label2" runat="server" Width="389px" ForeColor="InactiveCaptionText">.</asp:label></td>
						<td style="WIDTH: 80px; HEIGHT: 9px"><asp:label id="Label1" runat="server" Width="96px" CssClass="pageTitle" Font-Size="X-Small"
								Font-Bold="True" ForeColor="InactiveCaptionText" BackColor="Transparent">.</asp:label></td>
						<td style="HEIGHT: 9px"></td>
					</TR>
					<TR>
						<td style="WIDTH: 168px; HEIGHT: 19px">Received From:
						</td>
						<TD style="WIDTH: 393px; HEIGHT: 19px"><SELECT id="cmbRcvFrom" style="WIDTH: 112px" tabIndex="1" onchange="cmbRcvFrom_onChange()"
								name="cmbRcvFrom" runat="server"></SELECT>
						</TD>
						<td id="pnltxtInwardID" style="DISPLAY: none; WIDTH: 80px" runat="server">Inward 
							No:</td>
						<TD id="pnlInwardID" style="DISPLAY: none" runat="server"><INPUT class="InputText" id="txtInwardID" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="0"
								readOnly type="text" size="8" value=" " name="txtInwardID" runat="server">
						</TD>
					</TR>
					<TR>
						<td id="pnltxtClientID" style="WIDTH: 31.74%; HEIGHT: 18px" runat="server">Client 
							ID:</td>
						<TD id="pnlClientID" style=" HEIGHT: 18px" runat="server" colspan="2"><INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="2" onblur="txtClientId_onChange();"
								type="text" maxLength="8" size="8" name="txtClientId" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_Onclick();"
								tabIndex="3" type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtClientName" style="WIDTH: 270px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" size="40" name="txtClientName" runat="server" WIDTH="271px" Height="20px">&nbsp;<font color="red"><FONT color="red">*&nbsp;
									<BUTTON class="InputButton" id="cmdViewDetails" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdViewDetails_Onclick();"
										tabIndex="3" name="cmdViewDetails" type="button" runat="server" value="Save">View 
										Details</BUTTON></FONT></font></TD>
					</TR>
					<TR>
						<td id="pnltxtDPID" style="WIDTH: 31.74%; HEIGHT: 15px" runat="server">DP ID:</td>
						<TD id="pnlDPID" style="WIDTH: 393px; HEIGHT: 15px" runat="server"><INPUT class="InputText" id="txtDPId" style="WIDTH: 137px; HEIGHT: 20px" tabIndex="4" type="text"
								maxLength="8" onchange="ClearDescription('txtDPName')" size="17" name="txtDPId" runat="server" WIDTH="137" Height="20px">&nbsp;<BUTTON class="InputButton" id="cmdSearchDPId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchDPId_Onclick();"
								tabIndex="5" type="button" runat="server">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtDPName" style="WIDTH: 213px; HEIGHT: 20px" tabIndex="-1"
								readOnly type="text" size="30" name="txtDPName" runat="server" WIDTH="273px" Height="20px"><font color="red">&nbsp;<FONT color="red">*</FONT></font>
						</TD>
					</TR>
					<TR>
						<td id="pnltxtRegID" style="WIDTH: 31.74%; HEIGHT: 15px" runat="server">Registrar:</td>
						<TD id="pnlRegID" style="WIDTH: 393px; HEIGHT: 15px" runat="server"><INPUT class="InputText" id="txtSearchRegistrarCode" style="WIDTH: 136px; HEIGHT: 20px"
								tabIndex="6" type="text" maxLength="8" size="17" name="Text7" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchRegistrar" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchRegistrar_Onclick();"
								tabIndex="7" name="cmdSearchRegistrar" type="button" runat="server">...</BUTTON>&nbsp;<font color="red"><INPUT class="InputText" id="txtRegistrarName" style="WIDTH: 213px; HEIGHT: 20px" tabIndex="-1"
									readOnly type="text" size="30" name="txtRegistrarName" runat="server" WIDTH="273px" Height="20px">&nbsp;<FONT color="red">*</FONT></font>
						</TD>
					</TR>
					<TR>
						<td id="pnltxtRcvOther" style="WIDTH: 31.74%; HEIGHT: 15px" runat="server">Received 
							from Description:</td>
						<TD id="pnlRcvOther" style="WIDTH: 393px; HEIGHT: 15px" runat="server"><INPUT class="InputText" id="txtRcvFromDesc" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="40" size="25" name="txtRcvFromDesc" runat="server">
						</TD>
					</TR>
					<TR>
						<td style="WIDTH: 31.74%; HEIGHT: 13px">Document Type:</td>
						<TD style="WIDTH: 393px; HEIGHT: 13px"><SELECT id="cmbDocType" tabIndex="9" onchange="cmbDocType_onChange()" name="cmbDocType"
								runat="server"></SELECT>
						</TD>
						<td id="pnltxtDesc" style="DISPLAY: none; WIDTH: 180px; HEIGHT: 15px" runat="server">Document 
							Description:</td>
						<TD id="pnlDesc" style="DISPLAY: none; HEIGHT: 15px"><INPUT class="InputText" id="txtDescription" style="WIDTH: 184px; HEIGHT: 20px" tabIndex="10"
								type="text" maxLength="40" size="25" runat="server">
						</TD>
					</TR>
					<TR>
						<td style="WIDTH: 31.74%; HEIGHT: 7px">Receive Date:</td>
						<TD style="WIDTH: 393px; HEIGHT: 7px">
							<INPUT class="InputText" id="txtRcvDate" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" runat="server">
						</TD>
						<td style="WIDTH: 80px; HEIGHT: 37px" rowSpan="2">Remark:</td>
						<TD style="WIDTH: 100%; HEIGHT: 37px" rowSpan="2"><input id="txtRemark" style="WIDTH: 264px; HEIGHT: 24px" tabIndex="12" type="text" maxLength="100"
								size="38" runat="server" class="Inputtext">
						</TD>
					</TR>
					<TR>
						<td style="WIDTH: 31.74%; HEIGHT: 15px">Forward To:
						</td>
						<TD style="WIDTH: 393px; HEIGHT: 15px"><INPUT class="InputText" id="txtForwardTo" onblur="return getUserDetails(document.all('txtForwardTo').value);"
								style="WIDTH: 143px; HEIGHT: 20px" tabIndex="13" maxLength="8" size="18" name="txtForwardTo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								tabIndex="14" name="cmdSearchUsers" type="button" runat="server">...</BUTTON>
						</TD>
					</TR>
					<TR>
						<td id="pnltxtStatus" style="WIDTH: 31.74%; HEIGHT: 21px" runat="server">Status:
						</td>
						<TD id="pnlStatus" style="WIDTH: 393px; HEIGHT: 21px" runat="server"><SELECT id="cmbStatus" style="WIDTH: 152px" tabIndex="15" name="cmbStatus" runat="server"
								class="InputText" type="text"></SELECT>
							<INPUT id="hdnStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
								runat="server">
						</TD>
						<td style="HEIGHT: 21px" colSpan="2">Dispatch To HO?<INPUT id="chkDispatchToHo" tabIndex="16" type="checkbox" CHECKED name="chkDispatchToHo"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT class="InputButton" id="cmdNew" style="WIDTH: 72px; HEIGHT: 20px" accessKey="N"
								onclick="cmdNew_onClick()" tabIndex="18" type="button" value="New" runat="server">
							<INPUT class="InputButton" id="cmdSave" style="WIDTH: 72px; HEIGHT: 20px" accessKey="S"
								onclick="return cmdSave_onClick()" tabIndex="20" type="submit" value="Save" name="cmdSave"
								runat="server">
						</td>
						<TD style="HEIGHT: 21px"></TD>
					</TR>
					<TR>
						<TD style="DISPLAY: none">Forwarded <INPUT id="chkForwarded" onclick="chkForwarded_onClick()" tabIndex="17" type="checkbox"
								name="chkForwarded" runat="server">
						</TD>
					</TR>
				</TABLE>
				<table>
					<TR>
						<TD><asp:label id="Label3" runat="server" Width="160px" CssClass="pageTitle">DTS Inward View</asp:label></TD>
					</TR>
				</table>
				<TABLE id="tblFilter" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="WIDTH: 84px; HEIGHT: 17px">Location ID</TD>
						<TD style="WIDTH: 194px; HEIGHT: 17px"><asp:textbox id="txtLocationId" tabIndex="21" runat="server" Width="126px" CssClass="InputText"
								Height="20px" MaxLength="6"></asp:textbox>&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
								tabIndex="22" name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
						<TD style="HEIGHT: 17px">Remark</TD>
						<TD style="HEIGHT: 17px">
							<INPUT id="txtRemarkView" style="WIDTH: 192px; HEIGHT: 20px" tabIndex="24" type="text"
								name="txtRemarkView" runat="server" size="26" maxLength="100" class="inputtext"></TD>
						<!-- Added by chandni -->
                        <TD style="HEIGHT: 17px">Modification Status</TD>
                        <TD style="HEIGHT: 17px">
                             <asp:DropDownList ID="lstStatus" TabIndex="13" runat="server" Width="248px" Height="20px" DataSource="<%# oDVTransactionStatus %>" DataTextField="DESCRIPTION" DataValueField="STATUS_CODE"> </asp:DropDownList>
						</TD>
                         <!-- End -->
					</TR>
					<TR>
						<TD style="WIDTH: 84px; HEIGHT: 17px">From Client Id</TD>
						<TD style="WIDTH: 193px; HEIGHT: 17px"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="8" onchange="CopyTo(this.value,'txtToClientId')" size="9" name="txtFromClientId" runat="server" tabIndex="25">&nbsp;<BUTTON class="InputButton" id="cmdSearchFClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchFClientId_Onclick();"
								tabIndex="26" type="button" runat="server" value="Save">...</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD style="HEIGHT: 17px">To</TD>
						<TD style="HEIGHT: 17px"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 85px; HEIGHT: 20px" type="text"
								maxLength="8" size="8" name="txtToClientId" runat="server" tabIndex="27">&nbsp;<BUTTON class="InputButton" id="cmdSearchTClientId" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchTClientId_Onclick();"
								tabIndex="28" type="button" runat="server" value="Save">...</BUTTON></TD>
						<TD style="HEIGHT: 17px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 84px">Status</TD>
						<TD style="WIDTH: 193px"><SELECT id="cmbStatusView" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="29" name="cmbStatusView"
								runat="server"></SELECT><INPUT id="hdnInwardID" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnInwardID"
								runat="server"></TD>
						<TD>Received&nbsp;Date</TD>
						<TD>
							<INPUT class="inputText" id="txtFromDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="30"
								type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="Text1" runat="server">&nbsp; 
							To <INPUT class="inputText" id="txtToDate" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="31"
								type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="Text2" runat="server">
						</TD>
						<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 74px; HEIGHT: 20px" accessKey="E"
								onclick="return cmdSearch_onClick();" tabIndex="32" type="submit" value="Search" name="cmdSearch"
								runat="server">&nbsp;<INPUT class="InputButton" id="cmdCancel" style="WIDTH: 72px; HEIGHT: 20px" accessKey="N"
								onclick="cmdClear_onClick()" tabIndex="33" type="button" value="Cancel" name="cmdCancel" runat="server">&nbsp;
						</TD>
					</TR>
				</TABLE>
				<TABLE id="tblSearch" style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid"
					cellSpacing="0" cellPadding="0" width="100%" border="1">
					<TR>
						<TD style="HEIGHT: 21px"><asp:button id="cmdFirst" tabIndex="28" runat="server" Width="20px" CssClass="InputButton" Height="20px"
								Text="<<" Enabled="False"></asp:button><asp:button id="CmdPrev" accessKey="," tabIndex="29" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text="<" CausesValidation="False" Enabled="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." tabIndex="30" runat="server" Width="20px" CssClass="Inputbutton"
								Height="20px" Text=">" CausesValidation="False" Enabled="False"></asp:button><asp:button id="cmdLast" accessKey="]" tabIndex="31" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text=">>" Enabled="False"></asp:button>&nbsp;
							<asp:label id="lblInstructionDetails" runat="server" Width="378px"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:xml id="XmlDTSInwardDetails" runat="server" TransformSource="css/view_DTS_inward.xslt"></asp:xml></TD>
					</TR>
				</TABLE>
			</DIV>
		</form>
	</body>
</HTML>

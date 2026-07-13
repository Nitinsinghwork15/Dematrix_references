<%@ Page language="c#" Codebehind="FRM_RPT_AuditInstructionDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_AuditInstructionDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_AuditInstructionDetails</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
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
		<script>
		
		function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			}
 
        }
        
		function ChkAllDelInstOnclick()
		{
			var chkBoxListSimple = document.getElementById("chkInstTypes");
			var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
			var chkLabelSimple = chkBoxListSimple.getElementsByTagName("label");
			
			if(document.all("chkSelectDelInsts").checked)
			{
				for(var j=0; j < chkLabelSimple.length; j++)
				{
					if(chkLabelSimple[j].innerText.indexOf("Delivery") != -1)
					{
						chkInputSimple[j].checked = true;
						document.getElementById("hdnSelInstFlag").value="Y"; 	
					}
				}
			}
			else
			{
				for(var j=0; j < chkLabelSimple.length; j++)
				{
					if(chkLabelSimple[j].innerText.indexOf("Delivery") != -1)
					{
						chkInputSimple[j].checked = false;
						document.getElementById("hdnSelInstFlag").value="N"; 	
					}
				}
			}
			
		}
		
		function ChkAllRejectionsOnclick()
		{
			var chkBoxListSimple = document.getElementById("chkDPMStatus");
			var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
			var chkLabelSimple = chkBoxListSimple.getElementsByTagName("label");
			
			if(document.all("chkAllDPMRejections").checked)
			{
				for(var j=0; j < chkLabelSimple.length; j++)
				{
					if(chkLabelSimple[j].innerText.indexOf("Rejected") != -1)
					{
						chkInputSimple[j].checked = true;
					}
				}
			}
			else
			{
				for(var j=0; j < chkLabelSimple.length; j++)
				{
					if(chkLabelSimple[j].innerText.indexOf("Rejected") != -1)
					{
						chkInputSimple[j].checked = false;
					}
				}
			}
			
		}
		function EnableAllClients()
		{
		
			if(document.all("optAllClients").checked)
				{
					document.all("lstClients").innerHTML="";
					document.all("txtSingleEntry").value="";
					document.all("txtCopyClients").value="";
					document.all("txtFClientId").value="";
					document.all("txtTClientId").value="";
				
					document.all("txtFClientId").disabled=true;
					document.all("txtTClientId").disabled=true;
					document.all("cmdAdd").disabled=true;
					document.all("cmdAddInBulk").disabled=true;
					document.all("cmdRemoveAll").disabled=true;
					document.all("cmdRemove").disabled=true;
					document.all("txtSingleEntry").disabled=true;
					document.all("cmdSearchFClient").disabled=true;
					document.all("cmdSearchTClient").disabled=true;
					document.all("cmdSearchSingleClient").disabled=true;
					document.all("lstClients").disabled=true;
					document.all("txtCopyClients").disabled=true;
				}
		}
		function ClearFilter()
		{
			document.all("txtFClientId").value="";
			document.all("txtTClientId").value="";
			document.all("optAllGroups").checked=true;
			document.all("optAllClients").checked=true;
			document.all("txtBranch").value="";
			document.all("txtGroupId").value="";
			document.all("lstScanStatus").selectedIndex=0;
			document.all("lstReceiptMode").selectedIndex=0;
			document.all("lstReceivedAtHO").selectedIndex=0;
			document.all("lstClients").innerHTML="";
			document.all("txtSingleEntry").value="";
			document.all("txtCopyClients").value="";
			document.all("txtEntryBy").value="";
			document.all("txtLocation").value="";
			document.all("txtISIN").value="";
			document.all("chkDigi").checked=false;
			document.all("chkNonDigi").checked=false;
			
			document.all("chkAllBoStatus").checked=false;
			document.all("chkAllDPMRejections").checked=false;
			document.all("chkAllOutputColList").checked=false;
			document.all("chkAllSelections").checked=false;
			document.all("chkAllWarnings").checked=false;
			document.all("chkSelectAllInsts").checked=false;
			document.all("chkAllDPMStatus").checked=false;
			document.all("chkSelectDelInsts").checked=false;
			document.all("optAllGroups").checked=true;
			document.all("chkStaffAcct").checked=false;
			
					var chkBoxListSimple = document.getElementById("chkListSimple");
					var chkBoxListCorp = document.getElementById("chkListCorp");
					var chkBoxListCM = document.getElementById("chkListCm");
					var chkBoxListExceptions = document.getElementById("chkInstTypes");
					var chkBoxListOutPutFields = document.getElementById("chkOutputColumns");
					var chkBoxListSpecialAccts = document.getElementById("ChkSpecialAcct");
					var chkBoxListSelections = document.getElementById("chkSelections");
					var chkBoxListBoStatus = document.getElementById("chkBoStatus");
					var chkBoxListDPMStatus = document.getElementById("chkDPMStatus");
					var chkBoxListWarnings = document.getElementById("chkWarnings");
					
					var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
					var chkInputCorp = chkBoxListCorp.getElementsByTagName("input");
					var chkInputCM = chkBoxListCM.getElementsByTagName("input");
					var chkInputExceptions = chkBoxListExceptions.getElementsByTagName("input");
					var chkInputOutPutFields = chkBoxListOutPutFields.getElementsByTagName("input");
					var chkInputSpecialAccts = chkBoxListSpecialAccts.getElementsByTagName("input");
					
					var chkInputSelections = chkBoxListSelections.getElementsByTagName("input");
					var chkInputBoStatus = chkBoxListBoStatus.getElementsByTagName("input");
					var chkInputDPMStatus = chkBoxListDPMStatus.getElementsByTagName("input");
					var chkInputWarnings = chkBoxListWarnings.getElementsByTagName("input");
					
					
						
					for(var i=0; i < chkInputSimple.length; i++)
						chkInputSimple[i].checked = false;
					
					for(var i=0; i < chkInputCorp.length; i++)
								chkInputCorp[i].checked = false;
							
					for(var i=0; i < chkInputCM.length; i++)
						chkInputCM[i].checked = false;
						
					for(var i=0; i < chkInputExceptions.length; i++)
						chkInputExceptions[i].checked = false;
				
					for(var i=0; i < chkInputOutPutFields.length; i++)
						chkInputOutPutFields[i].checked = false;
						
					for(var i=0; i < chkInputSpecialAccts.length; i++)
						chkInputSpecialAccts[i].checked = false;
						
						for(var i=0; i < chkInputSelections.length; i++)
						chkInputSelections[i].checked = false;
						
						for(var i=0; i < chkInputBoStatus.length; i++)
						chkInputBoStatus[i].checked = false;
						
						for(var i=0; i < chkInputDPMStatus.length; i++)
						chkInputDPMStatus[i].checked = false;
						
						for(var i=0; i < chkInputWarnings.length; i++)
						chkInputWarnings[i].checked = false;
		}
		
		function chkSelectAllInsts_onclick()
		{
			if (document.all("chkSelectAllInsts").checked)
			{
				var oTable = document.getElementById('chkInstTypes');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;
						document.getElementById("hdnInstFlag").value="Y"; 					
					}	
			}
			else
			{
				var oTable = document.getElementById('chkInstTypes');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;		
						document.getElementById("hdnInstFlag").value="N"; 				
					}	
			}
		}
		
		function chkAllOutputColList_onclick()
		{
			if (document.all("chkAllOutputColList").checked)
			{
				var oTable = document.getElementById('chkOutputColumns');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;		
						document.getElementById("hdnOutputFlag").value="Y";
					}	
			}
			else
			{
				var oTable = document.getElementById('chkOutputColumns');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;	
						document.getElementById("hdnOutputFlag").value="N";				
					}	
			}
		}

		function chkAllSelections_onclick()
		{
			if (document.all("chkAllSelections").checked)
			{
				var oTable = document.getElementById('chkSelections');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;					
					}	
			}
			else
			{
				var oTable = document.getElementById('chkSelections');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;					
					}	
			}
		}
		
		function chkAllWarnings_onclick()
		{
			if (document.all("chkAllWarnings").checked)
			{
				var oTable = document.getElementById('chkWarnings');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;					
					}	
			}
			else
			{
				var oTable = document.getElementById('chkWarnings');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;					
					}	
			}
		}
		
		
		function chkAllBoStatus_onclick()
		{
			if (document.all("chkAllBoStatus").checked)
			{
				var oTable = document.getElementById('chkBoStatus');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;					
					}	
			}
			else
			{
				var oTable = document.getElementById('chkBoStatus');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;					
					}	
			}
		}
		
		function chkAllDPMStatus_onclick()
		{
			if (document.all("chkAllDPMStatus").checked)
			{
				var oTable = document.getElementById('chkDPMStatus');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;					
					}	
			}
			else
			{
				var oTable = document.getElementById('chkDPMStatus');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;					
					}	
			}
		}
		
		function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		
		function enableGroupID()
		{
			var sReportFor;
			var sGroupCmd;
			sReportFor = document.all("optGrouped");
			sGroupCmd = document.all("cmdGroupIdSearch");
			sGroup = document.all("txtGroupId");
			if (sReportFor.checked == true)
			{
				sGroup.readOnly = false;
				sGroupCmd.disabled=false;
				
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
				
			}
				
		}
		
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function doTable(i,spn){
		    if(document.getElementById(i).style.display=="none")
		        {
		        document.getElementById(i).style.display="block";
		        document.getElementById(spn).innerHTML="&nbsp;-&nbsp;";
		        }else
		        {
		        document.getElementById(i).style.display="none";
		        document.getElementById(spn).innerHTML="&nbsp;+&nbsp;";
		        }
		
		}
	function cmdSearchFClient_OnClick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtFClientId").value=retVal.ClientId.substring(8,16);
	}
	
	
	function cmdSearchTClient_OnClick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtTClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdSearchSingleClient_OnClick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtSingleEntry").value=retVal.ClientId.substring(8,16);
	}
	
	function EnableDisable()
		{
			if(document.all("optAllClients").checked)
			{
				document.all("lstClients").innerHTML="";
				document.all("txtSingleEntry").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFClientId").value="";
				document.all("txtTClientId").value="";
			
				document.all("txtFClientId").disabled=true;
				document.all("txtTClientId").disabled=true;
				document.all("cmdAdd").disabled=true;
				document.all("cmdAddInBulk").disabled=true;
				document.all("cmdRemoveAll").disabled=true;
				document.all("cmdRemove").disabled=true;
				document.all("txtSingleEntry").disabled=true;
				document.all("cmdSearchFClient").disabled=true;
				document.all("cmdSearchTClient").disabled=true;
				document.all("cmdSearchSingleClient").disabled=true;
				document.all("lstClients").disabled=true;
				document.all("txtCopyClients").disabled=true;
			}
			if(document.all("optRange").checked)
			{
			
				document.all("lstClients").innerHTML="";
				document.all("txtSingleEntry").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFClientId").value="";
				document.all("txtTClientId").value="";
				document.all("txtFClientId").disabled=false;
				document.all("txtTClientId").disabled=false;
				document.all("cmdAdd").disabled=true;
				document.all("cmdRemoveAll").disabled=true;
				document.all("cmdRemove").disabled=true;
				document.all("txtSingleEntry").disabled=true;
				document.all("cmdSearchFClient").disabled=false;
				document.all("cmdSearchTClient").disabled=false;
				document.all("cmdSearchSingleClient").disabled=true;
				document.all("cmdAddInBulk").disabled=true;
				document.all("lstClients").disabled=true;
				document.all("txtCopyClients").disabled=true;
			}
			if(document.all("optSelected").checked)
			{
				document.all("lstClients").innerHTML="";
				document.all("txtSingleEntry").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFClientId").value="";
				document.all("txtTClientId").value="";
				
				document.all("txtFClientId").disabled=true;
				document.all("txtTClientId").disabled=true;
				document.all("cmdAdd").disabled=false;
				document.all("cmdRemoveAll").disabled=false;
				document.all("cmdRemove").disabled=false;
				document.all("txtSingleEntry").disabled=false;
				document.all("cmdSearchFClient").disabled=true;
				document.all("cmdSearchTClient").disabled=true;
				document.all("cmdSearchSingleClient").disabled=false;
				document.all("cmdAddInBulk").disabled=false;
				document.all("lstClients").disabled=false;
				document.all("txtCopyClients").disabled=false;
			}
		}
		
	function cmdAddOnClick()
		{
		
			var txtCopyClients ;
			txtSingleEntry = document.getElementById("txtSingleDPId").value + document.getElementById("txtSingleEntry").value;
			var lstClients = document.all("lstClients");
			var newoption; 
			
			if (txtSingleEntry.length != 16)  
				{
					alert("Enter 8 digit Client Id.");
					document.all("txtSingleEntry").focus();
					return;
				}
				
			var bClientExists;
					for(var i = lstClients.length-1; i >= 0 ;--i)
					{
						if(lstClients[i].text == txtSingleEntry)
						{
							bClientExists = true;						
						}				
					}
					if(!bClientExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtSingleEntry;			
						lstClients.add(newoption);		
					}
					else
					{
						alert("This Client is already exist in list")
					}
		}
		
		function cmdRemoveOnClick()
		{
				var lstClients = document.all("lstClients");			
				for(var i = lstClients.length-1; i >= 0 ;--i)
				{			
					if(lstClients[i].selected == true )
					{
						lstClients.remove(i);				
					}							
				}		
		}
		
		function cmdRemoveAllOnClick()
		{
			document.all("lstClients").innerHTML="";
		}
		
		function cmdAddInBulk_onclick()
		{
			var sBulkClients = document.all("txtCopyClients").value;
			if(sBulkClients.length == 0)
			{
				alert("No Client data found.");
				document.all("txtCopyClients").focus();
				return;
			}
			var sBUlkBranchArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			for(var i=0; i<sBUlkBranchArray.length; i++)
			{
				if(document.all("lstClients").length<100)
				{
					if(count<100)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkBranchArray[i].substring(0,16);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClients").length; j++)
						{
							if(document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0,16))
							{
								sPresent = sBUlkBranchArray[i].substring(0,16);
							}
						}
						
						for(var j=1; j<7; j++)
						{
							if(sBUlkBranchArray[i].substring(0,j)== " ")
							{
								sSpace = "Y";
								sError = "Non numeric data excluded.";
							}
						}
						
						if(!isNaN(sBUlkBranchArray[i].substring(0,16)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClients").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkBranchArray[i].substring(0,16)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
			}
			if(sError != "")
			{
				alert(sError);
			}
		}
		
	function cmdView_onClick()
	{
		var sError = "";
		var iCnt=0
		var iCntOutPutfileds = 0;
		
		
		var chkBoxListInstTypes = document.getElementById("chkInstTypes");
		var chkInputInstTypes = chkBoxListInstTypes.getElementsByTagName("input");
		for (var i=0;i<chkInputInstTypes.length; i++) 
				{

					//var listControl = currentTd.childNodes[0];
					if(chkInputInstTypes[i].checked == true)
					{
						iCnt=1;
					}
					
					
				}
				if(iCnt==0)
				{
					sError ="Select atleast one Instruction Type.\n";
				}
				
		
		var chkBoxListOutPutFields = document.getElementById("chkOutputColumns");
		var chkInputOutPutFields = chkBoxListOutPutFields.getElementsByTagName("input");
		
		
		for (var i=0;i<chkInputOutPutFields.length; i++) 
			{

					//var listControl = currentTd.childNodes[0];
					if(chkInputOutPutFields[i].checked == true)
					{
						iCntOutPutfileds=1;
					}
					
					
				}
				if(iCntOutPutfileds==0)
				{
					sError =sError +"Select atleast one Output Column.\n";
				}
			if(trim(document.all("txtFClientId").value) == "" && trim(document.all("txtTClientId").value) != "")
			{
				sError =sError +"Invalid Client Id range.\n";
				document.all("txtFClientId").focus();
				
			}
			else if(trim(document.all("txtFClientId").value) != "" && trim(document.all("txtTClientId").value) == "")
			{
				sError =sError +"Invalid Client Id range.\n";
				document.all("txtFClientId").focus();
				
			}						
			else if(trim(document.all("txtFClientId").value) != "" && trim(document.all("txtTClientId").value) != "")
			{
				var ClientIdFrom =  parseInt(trim(document.all("txtFClientId").value));
				var ClientIdTo =  parseInt(trim(document.all("txtTClientId").value));
				
				if(ClientIdFrom > ClientIdTo)
				{
					sError =sError +"Client Id From cannot be greater than Client To.\n";
					document.all("txtFClientId").focus();
				}
				 
			}
			
			if((document.all("txtBusDateFrom").value !="dd/mm/yyyy") && (document.all("txtBusDateTo").value !="dd/mm/yyyy"))
			{
			
				if((isDate(document.all("txtBusDateFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtBusDateTo").value,'dd/mm/yyyy'))	
				{
					var retValCompare = compareDates(document.all("txtBusDateFrom").value,document.all("txtBusDateTo").value);
					if(!retValCompare)
					{
						sError = sError + "Bussiness from date is greater than To Date.\n";
						document.all("txtBusDateFrom").focus();
					}
				}
				else
				{
					document.all("txtBusDateFrom").focus();
					return false;
				}
			}
			
			if ((document.all("txtBusDateFrom").value =="dd/mm/yyyy") && (document.all("txtBusDateTo").value !="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid bussiness date range.\n";
				document.all("txtBusDateFrom").focus();
			}
			if ((document.all("txtBusDateFrom").value !="dd/mm/yyyy") && (document.all("txtBusDateTo").value =="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid bussiness date range.\n";
				document.all("txtBusDateFrom").focus();
			}
			
			
			if((document.all("txtExecDateFrom").value !="dd/mm/yyyy") && (document.all("txtExecDateTo").value !="dd/mm/yyyy"))
			{
			
				if((isDate(document.all("txtExecDateFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtExecDateTo").value,'dd/mm/yyyy'))	
				{
					var retValCompare = compareDates(document.all("txtExecDateFrom").value,document.all("txtExecDateTo").value);
					if(!retValCompare)
					{
						sError = sError + "Execution from date is greater than To Date.\n";
						document.all("txtExecDateFrom").focus();
					}
				}
				else
				{
					document.all("txtExecDateFrom").focus();
					return false;
				}
			}
			
			if ((document.all("txtExecDateFrom").value =="dd/mm/yyyy") && (document.all("txtExecDateTo").value !="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid execution date range.\n";
				document.all("txtExecDateFrom").focus();
			}
			if ((document.all("txtExecDateFrom").value !="dd/mm/yyyy") && (document.all("txtExecDateTo").value =="dd/mm/yyyy"))
			{
				sError = sError +"Enter valid execution date range.\n";
				document.all("txtExecDateFrom").focus();
			}
		
			
				var sClientList="";
				if(document.all("optSelected").checked)
				{
					for(var j=0; j<document.all("lstClients").length; j++)
					{
						sClientList +=document.all("lstClients")(j).text+",";
										
					}
					
					if(sClientList == "")
					{
						sError = sError +"Enter Selective Clients.\n";
						document.all("hdnClientList").value="";
						document.all("txtSingleEntry").focus();
					}
					else
					{
						
						sClientList=sClientList.substring(0,sClientList.length -1);
						document.all("hdnClientList").value=sClientList;
					}
				}
				
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			
			return true	;
	}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if ( e.name == "txtFClientId" || e.name == "txtTClientId" || e.name == "txtGroupId" 
 				|| e.name == "txtSingleEntry")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
					
				else if (e.name == "txtExecDateFrom" || e.name == "txtExecDateTo"
						||e.name == "txtBusDateFrom" || e.name == "txtBusDateTo"
						)
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtISIN")
				{
					e.onkeypress = new Function ("eventHandler('ISIN')");
				}
				else if(e.name == "txtBranch" || e.name == "txtEntryBy"  )
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
					
				}
				
			}  
			 return true ;
		}
		function BodyOnLoad()
		{
			EnableAllClients();
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			document.all("txtBusDateFrom").value=businessdate;
			document.all("txtBusDateTo").value=businessdate;
			//alert(document.all("chkSelectAllInsts").checked)
			
			if(document.getElementById("hdnInstFlag").value == "Y")
			{
				document.all("chkSelectAllInsts").checked=true
			}
			if(document.getElementById("hdnSelInstFlag").value == "Y")
			{
				document.all("chkSelectDelInsts").checked=true
			}
			
			if(document.getElementById("hdnOutputFlag").value == "Y")
			{
				document.all("chkAllOutputColList").checked=true
			}
			if(document.getElementById("hdnOutputFlag").value == "")
			{
				document.all("chkAllOutputColList").checked=true
				chkAllOutputColList_onclick();
			}
			
			var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtFromDPId").value =  CdslDpId ;
			document.all("txtToDPId").value =  CdslDpId ;
			document.all("txtSingleDPId").value =  CdslDpId ;
			
		}
		</script>
	</HEAD>
	<body onload="InitializeMenuArea(); addhandlers(document.all); enableGroupID();BodyOnLoad();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_AuditInstructionDetails" method="post" runat="server">
				<table id="outerTbl" cellSpacing="0" cellPadding="0" width="872">
					<TBODY>
						<tr>
							<td><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="280px" BackColor="Transparent"> Instruction Details Audit Report</asp:label><asp:label id="lblMsg" runat="server" Width="199px" ForeColor="Black"></asp:label></td>
						</tr>
						<tr>
							<td vAlign="top">
								<table id="mainTbl" cellSpacing="0" cellPadding="0">
									<TBODY>
										<tr>
											<td id="topRow" vAlign="top" width="1000">
												<table id="tblTop" cellSpacing="1" cellPadding="0">
													<tr>
														<td id="instrCodeRow" vAlign="top">
															<table id="instrCodeTbl" cellSpacing="0" cellPadding="0" width="750">
																<tr>
																	<td vAlign="top">Instr Code&nbsp;<input id="chkSelectAllInsts" onclick="chkSelectAllInsts_onclick();" type="checkbox" name="chkSelectAllInsts">Select 
																		All &nbsp;<input id="chkSelectDelInsts" onclick="ChkAllDelInstOnclick();" type="checkbox" name="chkSelectDelInsts">Select 
																		Delivery Instructions</td>
																</tr>
																<tr>
																	<td vAlign="top" height="100">
																		<div style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 90px"><asp:checkboxlist id="chkInstTypes" tabIndex="-1" runat="server" Height="90px" DESIGNTIMEDRAGDROP="534"
																				RepeatColumns="2"></asp:checkboxlist></div>
																	</td>
																</tr>
															</table>
														</td>
														<td vAlign="top" rowSpan="2">
															<table id="ColListtbl" cellSpacing="0" cellPadding="0">
																<tr>
																	<td>Column List<input id="chkAllOutputColList" onclick="chkAllOutputColList_onclick();" type="checkbox"
																			name="chkAllOutputColList">Select All</td>
																</tr>
																<tr>
																	<td vAlign="top" width="233">
																		<div style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000 1px solid; HEIGHT: 355px"><asp:checkboxlist id="chkOutputColumns" tabIndex="-1" runat="server" Height="355px" DESIGNTIMEDRAGDROP="534"
																				RepeatColumns="1"></asp:checkboxlist></div>
																	</td>
																</tr>
															</table>
														</td>
													</tr>
													<tr>
														<td id="fltrRow" vAlign="top" width="750" colSpan="2">
															<table id="fltrTbl" style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; BORDER-LEFT: #000 1px solid; BORDER-BOTTOM: #000 1px solid"
																cellSpacing="1" cellPadding="1" width="750">
																<tr>
																	<td>Business Date</td>
																	<td><input class="inputText" id="txtBusDateFrom" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																			maxLength="10" value="dd/mm/yyyy" name="txtBusDateFrom" runat="server"></td>
																	<td>To</td>
																	<td><input class="inputText" id="txtBusDateTo" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																			maxLength="10" value="dd/mm/yyyy" name="txtBusDateTo" runat="server"></td>
																	<td>Client Id</td>
																	<td colSpan="5">
																		<table cellSpacing="0" cellPadding="0">
																			<tr>
																				<td><input id="optAllClients" onclick="EnableDisable();" type="radio" CHECKED value="optAllClients"
																						name="optClients" runat="server">All</td>
																				<td><input id="optRange" onclick="EnableDisable();" type="radio" value="optRange" name="optClients"
																						runat="server">Range</td>
																				<td colSpan="2"><input id="optSelected" onclick="EnableDisable();" type="radio" value="optSelected" name="optClients"
																						runat="server">Selected</td>
																			</tr>
																		</table>
																	</td>
																<tr>
																	<td class="txtSize">Execution Date</td>
																	<td><input class="inputText" id="txtExecDateFrom" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																			maxLength="10" value="dd/mm/yyyy" name="txtExecDateFrom" runat="server"></td>
																	<td>To</td>
																	<td><input class="inputText" id="txtExecDateTo" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																			maxLength="10" value="dd/mm/yyyy" name="txtExecDateTo" runat="server"></td>
																	<td>From</td>
																	<td><INPUT class="inputText" id="txtFromDPId" style="WIDTH: 60px; HEIGHT: 20px" readOnly type="text"
																			maxLength="8" size="6" name="txtFromDPId" runat="server"><input class="inputText" id="txtFClientId" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																			maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtTClientId');" name="txtFClientId" runat="server"></td>
																	<td><input class="InputButton" id="cmdSearchFClient" onclick="cmdSearchFClient_OnClick();"
																			type="button" value="..." name="cmdSearchFClient"></td>
																	<td>To</td>
																	<td><INPUT class="inputText" id="txtToDPId" style="WIDTH: 60px; HEIGHT: 20px" readOnly type="text"
																			maxLength="8" size="6" name="txtToDPId" runat="server"><input class="inputText" id="txtTClientId" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																			maxLength="8" name="txtTClientId" runat="server"></td>
																	<td><input class="InputButton" id="cmdSearchTClient" onclick="cmdSearchTClient_OnClick();"
																			type="button" value="..." name="cmdSearchTClient"></td>
																</tr>
																<tr>
																	<td class="txtSize">Location</td>
																	<td colSpan="2"><input class="inputText" id="txtLocation" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																			maxLength="6" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
																			type="button" value="..." name="cmdSearchLocations" runat="server"></td>
																	<td>&nbsp;</td>
																	<td>Single Entry</td>
																	<td><INPUT class="inputText" id="txtSingleDPId" style="WIDTH: 60px; HEIGHT: 20px" readOnly
																			type="text" maxLength="8" size="6" name="txtSingleDPId" runat="server"><input class="inputText" id="txtSingleEntry" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																			maxLength="8" onblur="addZerosToLeft(this)" name="txtSingleEntry" runat="server"></td>
																	<td><input class="InputButton" id="cmdSearchSingleClient" onclick="cmdSearchSingleClient_OnClick();"
																			type="button" value="..." name="cmdSearchSingleClient"></td>
																	<td colSpan="3"><input class="InputButton" id="cmdAdd" style="WIDTH: 40px; HEIGHT: 20px" onclick="cmdAddOnClick();"
																			type="button" value="Add" name="cmdAdd"></td>
																</tr>
																<tr>
																	<td class="txtSize">Entry By</td>
																	<td colSpan="2"><input class="inputText" id="txtEntryBy" style="WIDTH: 78px; HEIGHT: 20px" type="text"
																			maxLength="8" name="txtEntryBy" runat="server">&nbsp;</td>
																	<td>&nbsp;</td>
																	<td rowSpan="3"><SELECT id="lstClients" style="WIDTH: 120px; HEIGHT: 90px" multiple size="8" name="lstClients"
																			runat="server"></SELECT></td>
																	<td colSpan="2"><input class="InputButton" id="cmdAddInBulk" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdAddInBulk_onclick();"
																			type="button" value="<< Add in Bulk" name="cmdAddInBulk">
																	<td colSpan="4" rowSpan="3"><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 120px; HEIGHT: 90px" tabIndex="6"
																			name="txtCopyClients" rows="7" cols="12"></TEXTAREA></td>
																</tr>
																<tr>
																	<td class="txtSize">Branch</td>
																	<td colSpan="2"><input class="inputText" id="txtBranch" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="6"
																			name="txtBranch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick()"
																			tabIndex="0" type="button" value="..." name="cmdSearchBranch"></td>
																	<td>&nbsp;</td>
																	<td colSpan="2"><input class="InputButton" id="cmdRemove" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRemoveOnClick();"
																			type="button" value="Remove" name="cmdRemove"></td>
																</tr>
																<tr>
																	<td class="txtSize">ISIN</td>
																	<td colSpan="2"><input class="inputText" id="txtISIN" style="WIDTH: 78px; HEIGHT: 20px" type="text" maxLength="12"
																			name="txtISIN" runat="server"></td>
																	<td>&nbsp;</td>
																	<td colSpan="2"><input class="InputButton" id="cmdRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllOnClick();"
																			type="button" value="Remove All" name="cmdRemoveAll"></td>
																</tr>
																<tr>
																	<td class="txtSize">Instruction Type</td>
																	<td style="DISPLAY: inline" colSpan="3"><input id="chkDigi" type="checkbox" name="chkDigi" runat="server">
																		Digi <input id="chkNonDigi" type="checkbox" name="chkNonDigi" runat="server"> Non 
																		Digi</td>
																	<td>Scan Status</td>
																	<td colSpan="2"><select id="lstScanStatus" style="WIDTH: 136px" name="lstScanStatus" runat="server">
																			<OPTION value="All" selected>ALL</OPTION>
																			<OPTION value="NS">Not Scanned</OPTION>
																			<OPTION value="SN">Scanned &amp; Not Authorised</OPTION>
																			<OPTION value="SA">Scanned &amp; Authorised</OPTION>
																		</select>
																	</td>
																</tr>
																<tr>
																	<td class="txtSize">Receipt Mode</td>
																	<td colSpan="2"><select id="lstReceiptMode" style="WIDTH: 100px" name="lstReceiptMode" runat="server">
																			<OPTION value="All" selected>All</OPTION>
																			<OPTION value="0">By Hand</OPTION>
																			<OPTION value="1">By Fax</OPTION>
																		</select>
																	</td>
																	<td>&nbsp;</td>
																	<td width="125">Received at HO</td>
																	<td colSpan="5"><select id="lstReceivedAtHO" style="WIDTH: 136px" name="lstReceivedAtHO" runat="server">
																			<OPTION value="All" selected>All</OPTION>
																			<OPTION value="Y">Received At Ho</OPTION>
																			<OPTION value="N">Not Received At Ho</OPTION>
																		</select>
																	</td>
																</tr>
																<tr>
																	<td>Group</td>
																	<td colSpan="4">
																		<table cellSpacing="0" cellPadding="0">
																			<tr>
																				<td><input id="optAllGroups" onclick="enableGroupID();" type="radio" CHECKED value="All" name="optGroups"
																						runat="server">All</td>
																				<td><input id="optNonGrouped" onclick="enableGroupID();" type="radio" value="Non Grouped" name="optGroups"
																						runat="server">Non Grouped</td>
																				<td><input id="optGrouped" onclick="enableGroupID();" type="radio" value="Grouped" name="optGroups"
																						runat="server">Grouped</td>
																				<td>&nbsp;</td>
																				<td valign="baseline">Id&nbsp;</td>
																				<td><input class="inputText" id="txtGroupId" style="HEIGHT: 20px" type="text" maxLength="8"
																						size="10" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled
																						onclick="cmdGroupIdSearch_onclick();" type="button" value="..." name="cmdGroupIdSearch"></td>
																			</tr>
																		</table>
																		&nbsp;</td>
																</tr>
																<TR>
																	<td noWrap>Client Selection <span id="spnAdd" style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; FONT-SIZE: 11px; BORDER-LEFT: #000 1px solid; CURSOR: pointer; BORDER-BOTTOM: #000 1px solid"
																			onclick="doTable('table5','spnAdd');&#13;&#10;return false;">&nbsp;+&nbsp;</span>
																	</td>
																	<td colSpan="5">
																		<table id="table5" style="DISPLAY: none">
																			<TR>
																				<TD>Individual</TD>
																				<TD><asp:checkboxlist id="chkListSimple" runat="server" Width="360px" RepeatColumns="5" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																			</TR>
																			<TR>
																				<TD valign="top">Corporate
																				</TD>
																				<TD><asp:checkboxlist id="chkListCorp" runat="server" RepeatColumns="5" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																			</TR>
																			<TR>
																				<TD>Clearing Member</TD>
																				<TD><asp:checkboxlist id="chkListCm" runat="server" Width="360px" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																			</TR>
																			<TR>
																				<TD>Misc.</TD>
																				<TD><INPUT id="chkStaffAcct" tabIndex="27" type="checkbox" name="chkStaffAcct" runat="server">Staff 
																					Accounts
																				</TD>
																			</TR>
																			<TR>
																				<TD>Special Account</TD>
																				<TD><asp:checkboxlist id="ChkSpecialAcct" tabIndex="6" runat="server" Width="344px" Height="24px" RepeatColumns="4"
																						RepeatDirection="Horizontal">
																						<asp:ListItem Value="1">Blind</asp:ListItem>
																						<asp:ListItem Value="2">Handicapped</asp:ListItem>
																						<asp:ListItem Value="4">Illiterate</asp:ListItem>
																						<asp:ListItem Value="64">Senior Citizen</asp:ListItem>
																					</asp:checkboxlist></TD>
																			</TR>
																		</table>
																	</td>
																</TR>
															</table>
														</td>
													</tr>
													<tr>
														<td id="midRow" vAlign="top" colSpan="2">
															<table id="tblMid" cellSpacing="1" cellPadding="0">
																<tr>
																	<td vAlign="top" width="330">Selections &nbsp;<input id="chkAllSelections" onclick="chkAllSelections_onclick();" type="checkbox" name="chkAllSelections"
																			runat="server">Select All</td>
																	<td vAlign="top" width="330">BO Status &nbsp;<input id="chkAllBoStatus" onclick="chkAllBoStatus_onclick();" type="checkbox" name="chkAllBoStatus"
																			runat="server">Select All</td>
																	<td vAlign="top" width="330">DPM Status&nbsp;<input id="chkAllDPMStatus" onclick="chkAllDPMStatus_onclick();" type="checkbox" name="chkAllDPMStatus"
																			runat="server">Select All&nbsp;<input id="chkAllDPMRejections" onclick="ChkAllRejectionsOnclick();" type="checkbox" name="chkAllDPMRejections"
																			runat="server">All Rejections</td>
																</tr>
																<tr>
																	<td vAlign="top" height="100">
																		<div style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000 1px solid; HEIGHT: 100px"><asp:checkboxlist id="chkSelections" tabIndex="-1" runat="server" Width="248px" Height="100px" DESIGNTIMEDRAGDROP="534"
																				RepeatColumns="1">
																				<asp:ListItem Value="1">Only High Value Instructions</asp:ListItem>
																				<asp:ListItem Value="2">Only POA</asp:ListItem>
																				<asp:ListItem Value="3">Only Electronic Instructions</asp:ListItem>
																				<asp:ListItem Value="4">Display Only Warning Records </asp:ListItem>
																				<asp:ListItem Value="5">Display Warning</asp:ListItem>
																			</asp:checkboxlist></div>
																	</td>
																	<td vAlign="top" height="100">
																		<div style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000 1px solid; HEIGHT: 100px"><asp:checkboxlist id="chkBoStatus" tabIndex="-1" runat="server" Height="100px" DESIGNTIMEDRAGDROP="534"
																				RepeatColumns="1"></asp:checkboxlist></div>
																	</td>
																	<td vAlign="top" height="100">
																		<div style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000 1px solid; HEIGHT: 100px"><asp:checkboxlist id="chkDPMStatus" tabIndex="-1" runat="server" Height="100px" DESIGNTIMEDRAGDROP="534"
																				RepeatColumns="1"></asp:checkboxlist></div>
																	</td>
																</tr>
															</table>
														</td>
													</tr>
													<tr>
														<td id="btmRow" vAlign="top" colSpan="2">
															<table id="tblBtm" cellSpacing="1" cellPadding="0">
																<tr>
																	<td vAlign="top" width="1000">Warnings &nbsp;<input id="chkAllWarnings" onclick="chkAllWarnings_onclick();" type="checkbox" name="chkAllWarnings"
																			runat="server">Select All
																	</td>
																</tr>
																<tr>
																	<td vAlign="top" width="900" height="100"><div style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000000 1px solid; WIDTH: 100%; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 90px"><asp:checkboxlist id="chkWarnings" tabIndex="-1" runat="server" Height="90px" DESIGNTIMEDRAGDROP="534"
																				RepeatColumns="1" width="900">
																				<asp:ListItem Value="72">Difference between Settlement Date and Business Date is more than 3 days.</asp:ListItem>
																				<asp:ListItem Value="73">Difference between Execution Date and Business Date is more than 3 days.</asp:ListItem>
																				<asp:ListItem Value="74">Valuation not found for entered ISIN.</asp:ListItem>
																				<asp:ListItem Value="75">Insufficient free balance for the selected ISIN</asp:ListItem>
																				<asp:ListItem Value="76">No free balance available for the selected ISIN</asp:ListItem>
																				<asp:ListItem Value="77">Client is dormant and has not performed transactions since last 6 months</asp:ListItem>
																				<asp:ListItem Value="78">First time high value delivery instruction to target DP account.</asp:ListItem>
																				<asp:ListItem Value="79">Previous Slip is Unused.</asp:ListItem>
																				<asp:ListItem Value="80">Client has outstanding</asp:ListItem>
																				<asp:ListItem Value="80">Minor Attaining Majority</asp:ListItem>
																			</asp:checkboxlist></div>
																	</td>
																</tr>
															</table>
														</td>
													</tr>
												</table>
											</td>
										</tr>
										<tr>
											<td align="right">
												<table id="btnTbl" cellSpacing="1" cellPadding="0">
													<tr>
														<td><INPUT id="hdnClientList" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnClientList"
																runat="server"><INPUT id="hdnInstFlag" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnInstFlag"
																runat="server"><INPUT id="hdnSelInstFlag" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnSelInstFlag"
																runat="server"> <INPUT id="hdnOutputFlag" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnOutputFlag"
																runat="server"> <input class="InputButton" id="cmdViewReport" style="WIDTH: 88px; HEIGHT: 20px" accessKey="V"
																onclick="return cmdView_onClick();" type="submit" value="View Report" name="cmdViewReport" runat="server"></td>
														<td></td>
														<td><input class="InputButton" id="cmdClear" style="WIDTH: 88px; HEIGHT: 20px" accessKey="C"
																onclick="ClearFilter();" type="button" value="Clear" name="cmdClear"></td>
													</tr>
												</table>
											</td>
										<tr>
										</tr>
									</TBODY>
								</table>
			</form>
			</TD></TR></TBODY></TABLE></DIV>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="FRM_RPT_BulkClientData.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_BulkClientData" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_BulkClientData</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function lstValuation_OnChange()
		{
			if(document.all("lstValuation").selectedIndex == 0)
			{
				document.all("txtValuationFrom").value="";
				document.all("txtValuationTo").value="";
				document.all("txtValuationFrom").disabled=true;
				document.all("txtValuationTo").disabled=true;
			}
			else
			{
				document.all("txtValuationFrom").value="";
				document.all("txtValuationTo").value="";
				document.all("txtValuationFrom").disabled=false;
				document.all("txtValuationTo").disabled=false;
			}
		}
		function lstOutstanding_OnChange()
		{
			if(document.all("lstOutstandingRange").selectedIndex == 0)
			{
				document.all("txtOutstandingFrom").value="";
				document.all("txtOutstandingTo").value="";
				document.all("txtOutstandingFrom").disabled=true;
				document.all("txtOutstandingTo").disabled=true;
			}
			else
			{
				document.all("txtOutstandingFrom").value="";
				document.all("txtOutstandingTo").value="";
				document.all("txtOutstandingFrom").disabled=false;
				document.all("txtOutstandingTo").disabled=false;
			}
		}
		function ChkAllAdhocOutputColsOnclick()
		{
			if (document.all("chkSelectAllCols").checked)
			{
				var oTable = document.getElementById('chkAdhocOutputCols');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						document.getElementById("hdnAdhocOutput").value="Y";
						i++;					
					}	
			}
			else
			{
				var oTable = document.getElementById('chkAdhocOutputCols');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;	
						document.getElementById("hdnAdhocOutput").value="N";				
					}	
			}
		}
		
		function ChkAllOutputColsOnclick()
		{
			if (document.all("chkSelectAllOutCols").checked)
			{
				var oTable = document.getElementById('chkOutputFields');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = true ;
						i++;				
						document.getElementById("hdnOutputFlag").value = "Y"	
					}	
			}
			else
			{
				var oTable = document.getElementById('chkOutputFields');
				var i = 0 ;
				while( i !=  oTable.all.length)		
					{		
						if (oTable.all.item(i).type == 'checkbox')							
						oTable.all.item(i).checked = false ;
						i++;					
						document.getElementById("hdnOutputFlag").value = "N"	
					}	
			}
		}
		
		function __doPostBack(eventTarget, eventArgument)
        {
			functionName = "__doPostBack";
            document.FRM_RPT_BulkClientData.__EVENTTARGET.value = eventTarget;
            document.FRM_RPT_BulkClientData.__EVENTARGUMENT.value = eventArgument;
            document.FRM_RPT_BulkClientData.submit();
        }
        
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		function EnableAllClients()
		{
			if(document.all("optAllClients").checked)
				{
					document.all("lstClients").innerHTML="";
					document.all("txtSingleClient").value="";
					document.all("txtCopyClients").value="";
					document.all("txtFromClient").value="";
					document.all("txtToClient").value="";
				
					document.all("txtFromClient").disabled=true;
					document.all("txtToClient").disabled=true;
					document.all("btnAdd").disabled=true;
					document.all("btnAddInBulk").disabled=true;
					document.all("btnRemoveAll").disabled=true;
					document.all("btnRemove").disabled=true;
					document.all("txtSingleClient").disabled=true;
					document.all("cmdFromSearchClient").disabled=true;
					document.all("cmdToSearchClient").disabled=true;
					document.all("cmdSearchClient").disabled=true;
					document.all("lstClients").disabled=true;
					document.all("txtCopyClients").disabled=true;
				}
		}
		function EnableDisable()
		{
			if(document.all("optAllClients").checked)
			{
				document.all("lstClients").innerHTML="";
				document.all("txtSingleClient").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFromClient").value="";
				document.all("txtToClient").value="";
			
				document.all("txtFromClient").disabled=true;
				document.all("txtToClient").disabled=true;
				document.all("btnAdd").disabled=true;
				document.all("btnAddInBulk").disabled=true;
				document.all("btnRemoveAll").disabled=true;
				document.all("btnRemove").disabled=true;
				document.all("txtSingleClient").disabled=true;
				document.all("cmdFromSearchClient").disabled=true;
				document.all("cmdToSearchClient").disabled=true;
				document.all("cmdSearchClient").disabled=true;
				document.all("lstClients").disabled=true;
				document.all("txtCopyClients").disabled=true;
				document.all("hdnClientList").value="";
			}
			if(document.all("optClientsRange").checked)
			{
			
				document.all("lstClients").innerHTML="";
				document.all("txtSingleClient").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFromClient").value="";
				document.all("txtToClient").value="";
			
				document.all("txtFromClient").disabled=false;
				document.all("txtToClient").disabled=false;
				document.all("btnAdd").disabled=true;
				document.all("btnRemoveAll").disabled=true;
				document.all("btnRemove").disabled=true;
				document.all("txtSingleClient").disabled=true;
				document.all("cmdFromSearchClient").disabled=false;
				document.all("cmdToSearchClient").disabled=false;
				document.all("cmdSearchClient").disabled=true;
				document.all("btnAddInBulk").disabled=true;
				document.all("lstClients").disabled=true;
				document.all("txtCopyClients").disabled=true;
				document.all("hdnClientList").value="";
			}
			if(document.all("optClientsSelected").checked)
			{
			
				document.all("lstClients").innerHTML="";
				document.all("txtSingleClient").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFromClient").value="";
				document.all("txtToClient").value="";
				
				document.all("txtFromClient").disabled=true;
				document.all("txtToClient").disabled=true;
				document.all("btnAdd").disabled=false;
				document.all("btnRemoveAll").disabled=false;
				document.all("btnRemove").disabled=false;
				document.all("txtSingleClient").disabled=false;
				document.all("cmdFromSearchClient").disabled=true;
				document.all("cmdToSearchClient").disabled=true;
				document.all("cmdSearchClient").disabled=false;
				document.all("btnAddInBulk").disabled=false;
				document.all("lstClients").disabled=false;
				document.all("txtCopyClients").disabled=false;
				document.all("hdnClientList").value="";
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
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function ClearFilter()
		{
			document.all("txtCriLike1").value="";
			document.all("txtCriLike2").value="";
			document.all("txtCriLike3").value="";
			document.all("txtFromClient").value="";
			document.all("txtToClient").value="";
			document.all("optClientsAll").checked=true;
			document.all("optAllClients").checked=true;
			document.all("txtBranch").value="";
			document.all("txtGroupId").value="";
			document.all("lstSeleCriteria1").selectedIndex=0;
			document.all("lstSeleCriteria2").selectedIndex=0;
			document.all("lstSeleCriteria3").selectedIndex=0;
			document.all("lstBeneficiaryStatus").selectedIndex=0;
			document.all("txtHoldingValFrom").value="";
			document.all("txtHoldingValTo").value="";
			document.all("lstClients").innerHTML="";
			document.all("txtSingleClient").value="";
			document.all("txtCopyClients").value="";
			
			document.all("txtValuationFrom").value="";
			document.all("txtValuationTo").value="";
			document.all("txtOutstandingFrom").value="";
			document.all("txtOutstandingTo").value="";
			document.all("txtOutstandingTo").value="";
			document.all("chkSelectAllCols").checked=false;
			document.all("chkSelectAllOutCols").checked=false;
			document.all("chkOperative").checked=false;
			document.all("chkNonOperative").checked=false;		
			document.all("chkStaffAcct").checked=false;
			//document.all("lstExceptionType").selectedIndex=0;
			//EnableMenu();
			document.all("lstOutstandingRange").selectedIndex=0;
			document.all("lstValuation").selectedIndex=0;
			document.all("txtFdate").value="dd/mm/yyyy";
			document.all("txtTdate").value="dd/mm/yyyy";
			document.all("txtIssuanceDateFrom").value="dd/mm/yyyy";
			document.all("txtIssuanceDateTo").value="dd/mm/yyyy";
			document.all("hdnFilterCSV").value="";
			
			// clearing Exceptions
			
			/*	sExceptions = chkExceptions.childNodes[0]; 

				for (var i=0;i<sExceptions.childNodes.length; i++) 
				{

				var currentTd = sExceptions.childNodes[i].childNodes[0]; 
				var listControl = currentTd.childNodes[0];

				listControl.checked = false; 
				}
			*/
					var chkBoxListSimple = document.getElementById("chkListSimple");
					var chkBoxListCorp = document.getElementById("chkListCorp");
					var chkBoxListCM = document.getElementById("chkListCm");
					var chkBoxListExceptions = document.getElementById("chkExceptions");
					var chkBoxListOutPutFields = document.getElementById("chkOutputFields");
					var chkBoxListSpecialAccts = document.getElementById("ChkSpecialAcct");
					var chkBoxListAdhocOutput = document.getElementById("chkAdhocOutputCols");
					
					var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
					var chkInputCorp = chkBoxListCorp.getElementsByTagName("input");
					var chkInputCM = chkBoxListCM.getElementsByTagName("input");
					var chkInputExceptions = chkBoxListExceptions.getElementsByTagName("input");
					var chkInputOutPutFields = chkBoxListOutPutFields.getElementsByTagName("input");
					var chkInputSpecialAccts = chkBoxListSpecialAccts.getElementsByTagName("input");
					var chkInputAdhoc = chkBoxListAdhocOutput.getElementsByTagName("input");
						
					for(var i=0; i < chkInputSimple.length; i++)
						chkInputSimple[i].checked = false;
					
					for(var i=0; i < chkInputCorp.length; i++)
								chkInputCorp[i].checked = false;
							
					for(var i=0; i < chkInputCM.length; i++)
						chkInputCM[i].checked = false;
						
						
					for(var i=0; i < chkInputExceptions.length; i++)
						chkInputExceptions[i].checked = false;
					for(var i=0; i < chkInputOutPutFields.length; i++)
					{
						chkInputOutPutFields[i].checked = false;
					}
					
					for(var i=0; i < chkInputSpecialAccts.length; i++)
						chkInputSpecialAccts[i].checked = false;
						
					for(var i=0; i < chkInputAdhoc.length; i++)
					{
					chkInputAdhoc[i].checked = false;
					}
					
					
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if ( e.name == "txtFromClient" || e.name == "txtToClient"|| e.name == "txtHoldingValFrom"
 				  || e.name == "txtHoldingValTo" ||  e.name == "txtGroupId" || e.name == "txtSingleClient"
 				  || e.name == "txtValuationFrom" || e.name == "txtValuationTo" 
 				  || e.name == "txtOutstandingFrom" || e.name == "txtOutstandingTo" )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
					
				else if(e.name == "txtCriLike1" || e.name == "txtCriLike2" || e.name == "txtCriLike3"
					|| e.name == "txtBranch" )
				{
					
					e.onkeypress = new Function ("eventHandler('STRING')");	
					
				}
				else if (e.name == "txtFdate" || e.name == "txtTdate" || e.name == "txtActivationFromDate" || e.name == "txtActivationToDate"
						||e.name == "txtIssuanceDateFrom" || e.name == "txtIssuanceDateTo"
						)
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				
			}  
			 return true ;
		}
	

		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "SINGLE")
				document.all("txtSingleClient").value=retVal.ClientId;
				
			return;
		}
	
	function cmdView_onClick()
	{
		var sError = "";
		var iCnt=0
		var iCntOutPutfileds = 0;
		
		var chkBoxListExceptions = document.getElementById("chkExceptions");
		var chkBoxListOutPutFields = document.getElementById("chkOutputFields");
		var chkBoxListAdhocOutput = document.getElementById("chkAdhocOutputCols");
					
		var chkInputExceptions = chkBoxListExceptions.getElementsByTagName("input");
		var chkInputOutPutFields = chkBoxListOutPutFields.getElementsByTagName("input");
		var chkInputAdhoc = chkBoxListAdhocOutput.getElementsByTagName("input");
						
		if(document.all("hdnMode").value != "ADHOC")
		{
			for(var i=0; i < chkInputExceptions.length; i++)
				{
					if(chkInputExceptions[i].checked == true)
					{
						iCnt=1;
					}
				}
				if(iCnt==0)
				{
					sError ="Select atleast one Exception.\n";
				}
				
		}	
		else{
				if(document.all("lstExceptionType").value=="cli")
				{
					var iCnt1="";
					
					
					tableBody1 = chkAdhocOutputCols.childNodes[0]; 
					
					for (var i=0;i<tableBody1.childNodes.length; i++) 
					{
						var currentTd = tableBody1.childNodes[i].childNodes[0]; 
						var listControl = currentTd.childNodes[0];
					//	alert(currentTd.childNodes.length);
						if(listControl.checked == true)
						{
							iCnt1=1;
						}
					}
					if(iCnt1==0)
					{
						sError ="Select atleast one option from special fields.\n";
					}
				
					if((document.all("txtFdate").value =="dd/mm/yyyy") && (document.all("txtTdate").value =="dd/mm/yyyy"))
					{
						sError = sError + "Enter holding date range.\n";
						document.all("txtFdate").focus();
					}
					if((document.all("txtFdate").value !="dd/mm/yyyy") && (document.all("txtTdate").value !="dd/mm/yyyy"))
					{
					
						if((isDate(document.all("txtFdate").value,'dd/mm/yyyy')) && isDate(document.all("txtTdate").value,'dd/mm/yyyy'))	
						{
							var retValCompare = compareDates(document.all("txtFdate").value,document.all("txtTdate").value);
							if(!retValCompare)
							{
								sError = sError + "Holding from date is greater than To Date.\n";
								document.all("txtFdate").focus();
							}
						}
						else
						{
							return false;
						}
					}
					
					if ((document.all("txtFdate").value =="dd/mm/yyyy") && (document.all("txtTdate").value !="dd/mm/yyyy"))
					{
						sError = sError +"Enter valid Holding date range.\n";
						document.all("txtFdate").focus();
					}
					if ((document.all("txtFdate").value !="dd/mm/yyyy") && (document.all("txtTdate").value =="dd/mm/yyyy"))
					{
						sError = sError +"Enter valid Holding date range.\n";
						document.all("txtFdate").focus();
					}
					
					if((document.all("txtValuationFrom").value !="") && (document.all("txtValuationTo").value !=""))
					{
						if(parseInt(document.all("txtValuationFrom").value) > parseInt(document.all("txtValuationTo").value))
							{
								sError = sError + "Valuation from is greater than Valuation To \n";
								document.all("txtValuationFrom").focus();
							}
						
					}
					
					if((document.all("txtOutstandingFrom").value !="") && (document.all("txtOutstandingTo").value !=""))
					{
						if(document.all("txtOutstandingFrom").value > document.all("txtOutstandingTo").value)
							{
								sError = sError + "Outstanding from is greater than Outstanding To.\n";
								document.all("txtOutstandingFrom").focus();
							}
						
					}
					
				}
				else
				{
				
					var iCnt1="";
					
					
					tableBody1 = chkAdhocOutputCols.childNodes[0]; 
					
					for (var i=0;i<tableBody1.childNodes.length; i++) 
					{
						var currentTd = tableBody1.childNodes[i].childNodes[0]; 
						var listControl = currentTd.childNodes[0];
					//	alert(currentTd.childNodes.length);
						if(listControl.checked == true)
						{
							iCnt1=1;
						}
					}
					if(iCnt1==0)
					{
						sError = sError + "Select atleast one option from special fields.\n";
					}
				
				if((document.all("txtIssuanceDateFrom").value =="dd/mm/yyyy") && (document.all("txtIssuanceDateFrom").value =="dd/mm/yyyy"))
					{
						sError = sError + "Enter Issuance date range.\n";
						document.all("txtIssuanceDateFrom").focus();
					}
					
				if((document.all("txtIssuanceDateFrom").value !="dd/mm/yyyy") && (document.all("txtIssuanceDateTo").value !="dd/mm/yyyy"))
					{
						if((isDate(document.all("txtIssuanceDateFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtIssuanceDateTo").value,'dd/mm/yyyy'))	
						{
							var retValCompare = compareDates(document.all("txtIssuanceDateFrom").value,document.all("txtIssuanceDateTo").value);
							if(!retValCompare)
							{
								sError = sError + "Issuance from date is greater than To Date.\n";
								document.all("txtIssuanceDateFrom").focus();
							}
						}
						else
						{
							return false;
						}
					}
					
					if ((document.all("txtIssuanceDateFrom").value =="dd/mm/yyyy") && (document.all("txtIssuanceDateTo").value !="dd/mm/yyyy"))
					{
						sError = sError +"Enter valid Issuance date range.\n";
						document.all("txtIssuanceDateFrom").focus();
					}
					if ((document.all("txtIssuanceDateFrom").value !="dd/mm/yyyy") && (document.all("txtIssuanceDateTo").value =="dd/mm/yyyy"))
					{
						sError = sError +"Enter valid Issuance date range.\n";
						document.all("txtIssuanceDateFrom").focus();
					}
				
				}
		
		}
		
		for(var i=0; i < chkInputOutPutFields.length; i++)
				{
					if(chkInputOutPutFields[i].checked == true)
					{
					iCntOutPutfileds=1;
					}
				}
				
		if(iCntOutPutfileds==0)
				{
					sError =sError +"Select atleast one option from client fields.\n";
				}
		
		if(trim(document.all("txtFromClient").value) == "" && trim(document.all("txtToClient").value) != "")
			{
				sError =sError +"Invalid Client Id range.\n";
				document.all("txtFromClient").focus();
			}
			else if(trim(document.all("txtFromClient").value) != "" && trim(document.all("txtToClient").value) == "")
			{
				sError =sError +"Invalid Client Id range.\n";
				document.all("txtFromClient").focus();
				
			}						
			else if(trim(document.all("txtFromClient").value) != "" && trim(document.all("txtToClient").value) != "")
			{
				var ClientIdFrom =  parseInt(trim(document.all("txtFromClient").value));
				var ClientIdTo =  parseInt(trim(document.all("txtToClient").value));
				
				if(ClientIdFrom > ClientIdTo)
				{
					sError =sError +"Client Id From cannot be greater than Client To.\n";
					document.all("txtFromClient").focus();
				}
				 
			}
			if(trim(document.all("txtHoldingValFrom").value) == "" && trim(document.all("txtHoldingValTo").value) != "")
			{
				sError =sError +"Invalid Holding Valuation range.\n";
				document.all("txtHoldingValFrom").focus();
				
			}
			else if(trim(document.all("txtHoldingValFrom").value) != "" && trim(document.all("txtHoldingValTo").value) == "")
			{
				sError =sError +"Invalid Holding Valuation range.\n";
				document.all("txtHoldingValFrom").focus();
				
			}						
			else if(trim(document.all("txtHoldingValFrom").value) != "" && trim(document.all("txtHoldingValTo").value) != "")
			{
				var HoldValFrom =  parseInt(trim(document.all("txtHoldingValFrom").value));
				var HoldValTo =  parseInt(trim(document.all("txtHoldingValTo").value));
				
				if(HoldValFrom > HoldValTo)
				{
					sError =sError +"Holding Valuation From cannot be greater than Holding Valuation To.\n";
					document.all("txtHoldingValFrom").focus();
				}
				
			}
		
			if((document.all("lstSeleCriteria1").value==document.all("lstSeleCriteria2").value) && 
				(document.all("lstSeleCriteria1").selectedIndex!=0) && 	(document.all("lstSeleCriteria2").selectedIndex!=0))
				{
					alert("Invalid selection,Two selection criteria can not be same.")
						return false;
				}
				
			if((document.all("lstSeleCriteria1").value==document.all("lstSeleCriteria3").value) && 
				(document.all("lstSeleCriteria1").selectedIndex!=0) && 	(document.all("lstSeleCriteria3").selectedIndex!=0))
				{
					alert("Invalid selection,Two selection criteria can not be same.")
						return false;
				}
				
			if((document.all("lstSeleCriteria2").value==document.all("lstSeleCriteria3").value) && 
				(document.all("lstSeleCriteria2").selectedIndex!=0) && 	(document.all("lstSeleCriteria3").selectedIndex!=0))
				{
					alert("Invalid selection,Two selection criteria can not be same.")
						return false;
				}
				
				if(document.all("lstSeleCriteria1").selectedIndex!=0 && document.all("txtCriLike1").value=="" )
				{
					alert("Enter 1st selection criteria.")
						return false;
				}
				if(document.all("lstSeleCriteria2").selectedIndex!=0 && document.all("txtCriLike2").value=="" )
				{
					alert("Enter 2nd selection criteria.")
						return false;
				}
				if(document.all("lstSeleCriteria3").selectedIndex!=0 && document.all("txtCriLike3").value=="" )
				{
					alert("Enter 3rd selection criteria.")
						return false;
				}
				var sClientList="";
				if(document.all("optClientsSelected").checked)
				{
					for(var j=0; j<document.all("lstClients").length; j++)
					{
						if(document.all("lstClients")(j).text !="")
						{
						sClientList +=document.all("lstClients")(j).text+",";
						}
										
					}
					
					if(sClientList == "")
					{
						sError = sError +"Enter Selective Clients.\n";
						document.all("hdnClientList").value="";
						document.all("txtSingleClient").focus();
					}
					else
					{
						sClientList=sClientList.substring(0,sClientList.length -1);
						document.all("hdnClientList").value=sClientList;
					}
				}
				if(document.all("hdnMode").value == "ADHOC")
				{
					var sExpType="";
					var sFHoldingDate="";
					var sTHoldingDate="";
					var sFIssuanceDate="";
					var sTIssuanceDate="";
					var sFValuationAmt="";
					var sTValuationAmt="";
					var sFOutstandingAmt="";
					var sTOutstandingAmt="";
					var sOperative="";
					var SFilterCSV="";
					var sFdate1="",sFdate2="",sFdate3="";
					var sTdate1="",sTdate2="",sTdate3="";
					var sIFdate1="",sIFdate2="",sIFdate3="";
					var sITdate1="",sITdate2="",sITdate3="";
					var sHoldingAvailble="";
					sExpType=document.all("lstExceptionType").value;
					sExpType=sExpType.toUpperCase();
					if(sExpType=="CLI")
						sExpType="H"
					else
						sExpType="I"
					if(document.all("txtFdate").value !="dd/mm/yyyy")
					{
						sFHoldingDate=document.all("txtFdate").value;
						
						sFdate1=sFHoldingDate.substring(0,2);
						sFdate2=sFHoldingDate.substring(3,5);
						sFdate3=sFHoldingDate.substring(6,10);
						sFHoldingDate=sFdate2 + "/" +sFdate1 + "/" + sFdate3;
						
					}
						
					else
						sFHoldingDate="NULL"
						
						
					if(document.all("txtTdate").value !="dd/mm/yyyy")
					{
						sTHoldingDate=document.all("txtTdate").value;
						
						sTdate1=sTHoldingDate.substring(0,2);
						sTdate2=sTHoldingDate.substring(3,5);
						sTdate3=sTHoldingDate.substring(6,10);
						sTHoldingDate=sTdate2 + "/" +sTdate1 + "/" + sTdate3;	
					}
					else
						sTHoldingDate="NULL"
						
					if(document.all("txtIssuanceDateFrom").value !="dd/mm/yyyy")
					{
						sFIssuanceDate=document.all("txtIssuanceDateFrom").value;
						
						sIFdate1=sFIssuanceDate.substring(0,2);
						sIFdate2=sFIssuanceDate.substring(3,5);
						sIFdate3=sFIssuanceDate.substring(6,10);
						sFIssuanceDate=sIFdate2 + "/" +sIFdate1 + "/" + sIFdate3;
						//alert(sFIssuanceDate);
					}
					else
						sFIssuanceDate="NULL"
						
					if(document.all("txtIssuanceDateTo").value !="dd/mm/yyyy")
					{
						sTIssuanceDate=document.all("txtIssuanceDateTo").value;
						
						sITdate1=sTIssuanceDate.substring(0,2);
						sITdate2=sTIssuanceDate.substring(3,5);
						sITdate3=sTIssuanceDate.substring(6,10);
						sTIssuanceDate=sITdate2 + "/" +sITdate1 + "/" + sITdate3;
						//alert(sTIssuanceDate);
					}
					else
						sTIssuanceDate="NULL"
						
					if(document.all("txtValuationFrom").value != "")
						sFValuationAmt=document.all("txtValuationFrom").value
					else
						sFValuationAmt="0";
						
					if(document.all("txtValuationTo").value != "")
						sTValuationAmt=document.all("txtValuationTo").value
					else
						sTValuationAmt="0";
						
					if(document.all("txtOutstandingFrom").value != "")
						sFOutstandingAmt=document.all("txtOutstandingFrom").value
					else
						sFOutstandingAmt="0";
						
					if(document.all("txtOutstandingTo").value != "")
						sTOutstandingAmt=document.all("txtOutstandingTo").value
					else
						sTOutstandingAmt="0";
						
					
					if(document.all("chkOperative").checked && document.all("chkNonOperative").checked == false)
					{
						sOperative="Y";
					}
					else if(document.all("chkOperative").checked == false && document.all("chkNonOperative").checked == true)
					{
						sOperative="N";
					}
					else if(document.all("chkOperative").checked == true && document.all("chkNonOperative").checked == true)
					{
						sOperative="B";
					}
					else
					{
						sOperative="B";
					}
				
					sHoldingAvailble=document.all("lstHoldingAvailable").value;
					
					
					SFilterCSV="@EXECPTION_TYPE="+ sExpType + "~" + "@FHOLD_DATE="+ sFHoldingDate + "~" + "@THOLD_DATE="+ sTHoldingDate  + "~" + "@FISSUANCE_DATE="+ sFIssuanceDate
					+ "~" + "@TISSUANCE_DATE="+ sTIssuanceDate + "~" + "@FVAL_AMT="+ sFValuationAmt + "~" + "@TVAL_AMT="+ sTValuationAmt + "~" + "@FOUTSTANDING_AMT="+ sFOutstandingAmt
					+ "~" + "@TOUTSTANDING_AMT="+ sTOutstandingAmt + "~" + "@OPERATIVE_FLAG="+ sOperative + "~" + "@HOLDING_AVAILABLITY="+ sHoldingAvailble;
					document.all("hdnFilterCSV").value= SFilterCSV;
									}
				
				
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			
			return true	;
	}
	
   
   	function enableGroupID()
		{
			var sReportFor;
			var sGroupCmd;
			sReportFor = document.all("optClientsGrouped");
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
		function cmdAddOnClick()
		{
		
			var txtCopyClients ;
			txtSingleClient = document.getElementById("txtSingleClient");
			var lstClients = document.all("lstClients");
			
			var newoption; 
			
			if (txtSingleClient.value.length != 8)  
				{
					alert("Enter 8 digit Client Id.");
					document.all("txtSingleClient").focus();
					return;
				}
				
			var bClientExists;
					for(var i = lstClients.length-1; i >= 0 ;--i)
					{
						if(lstClients[i].text == txtSingleClient.value)
						{
							bClientExists = true;						
						}				
					}
					if(!bClientExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtSingleClient.value;			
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
			if(sBUlkBranchArray.length>800)
			{
				alert("Only 800 client's bulk report generation is allowed.");
				document.all("txtCopyClients").focus();
				return;
			}
			
			for(var i=0; i<sBUlkBranchArray.length; i++)
			{
				if(document.all("lstClients").length<880)
				{
					if(count<800)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkBranchArray[i].substring(0,8);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClients").length; j++)
						{
							if(document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0,8))
							{
								sPresent = sBUlkBranchArray[i].substring(0,8);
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
						
						if(!isNaN(sBUlkBranchArray[i].substring(0,8)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClients").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkBranchArray[i].substring(0,8)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
				else
				{
					sError = "Only 800 client's bulk report generation is allowed.";
				}
			}
			
			if(sError != "")
			{
				alert(sError);
			}
		}
		
		
function EnableMenu(){
	var event = document.getElementById("lstExceptionType").value;
	if(event == 'cli')
	{
		document.getElementById("cliDiv").style.display="";
		document.getElementById("slpDiv").style.display="none";
		document.getElementById("chkOperative").checked=false;
		document.getElementById("chkNonOperative").checked=false;
	}
	if(event == 'slp')
	{
		document.getElementById("cliDiv").style.display="none";
		document.getElementById("slpDiv").style.display="";
		document.getElementById("chkOperative").checked=false;
		document.getElementById("chkNonOperative").checked=false;
	}
	
	javascript:__doPostBack('lstExceptionType','');
}
function BodyOnLoad()
{
    //Added by kajal
    if (document.all("hdnMode").value == "ADHOC") {
        document.getElementById("TrActivationDate").style["display"] = "inline";
    }
    //end
	//EnableDisable();
	EnableAllClients();
	if(document.all("lstValuation").selectedIndex == 0)
	{
		document.all("txtValuationFrom").disabled=true;
		document.all("txtValuationTo").disabled=true;
	}
			
	if(document.all("lstOutstandingRange").selectedIndex == 0)
	{
		document.all("txtOutstandingFrom").disabled=true;
		document.all("txtOutstandingTo").disabled=true;
	}
	//document.all("lstValuation").selectedIndex = 0
	try{
	//lstValuation_OnChange();
	//lstOutstanding_OnChange();
	if(document.getElementById("optClientsGrouped").checked == true)
	{
		document.getElementById("txtGroupId").readOnly=false;
		document.getElementById("cmdGroupIdSearch").disabled=false;
	}
	}
	catch(e){}
	
		if(document.getElementById("hdnOutputFlag").value == "Y")
			{
				document.all("chkSelectAllOutCols").checked=true
			}
		if(document.getElementById("hdnAdhocOutput").value == "Y")
			{
				document.all("chkSelectAllCols").checked=true
			}
		if(document.getElementById("hdnOutputFlag").value == "")
			{
				document.all("chkSelectAllOutCols").checked=true
				ChkAllOutputColsOnclick();
			}
			
}

		
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_BulkClientData" method="post" runat="server">
				<input type="hidden" name="__EVENTTARGET"> <input type="hidden" name="__EVENTARGUMENT">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> Exceptional Client Account Details </asp:label><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" cellSpacing="2" width="100%" border="0">
					<TR>
						<TD>
							<table id="tbException" cellSpacing="0" cellPadding="0" runat="server">
								<tr>
									<td><STRONG>Exception Type</STRONG></td>
									<td></td>
									<td></td>
								</tr>
							</table>
						</TD>
					<tr>
						<td vAlign="top" width="100%">
							<div id="chkList" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 90px"
								runat="server"><asp:checkboxlist id="chkExceptions" tabIndex="-1" runat="server" Height="90px" DESIGNTIMEDRAGDROP="534"
									RepeatColumns="2"></asp:checkboxlist></div>
							<div id="menuList" style="DISPLAY: none" runat="server">
								<table cellSpacing="0" cellPadding="0">
									<tr>
										<td><STRONG>Exception Type</STRONG></td>
										<td><select id="lstExceptionType" onchange="EnableMenu(this[this.selectedIndex].value);" name="lstExceptionType"
												runat="server">
												<option value="cli" selected>Client Holding Valuation</option>
												<option value="slp">Slip issuance within a month from client address modification</option>
											</select>
										</td>
									</tr>
								</table>
								<!--end of outerTbl//--></div>
						</td>
					</tr>
					<tr>
						<td>
							<table cellSpacing="0" cellPadding="0" width="100%">
								<tr>
									<td>
										<table id="tbCliSlipFilters" cellSpacing="0" cellPadding="0" width="100%" runat="server">
											<tr>
												<td>
													<table cellSpacing="0" cellPadding="0">
														<tr>
															<td>
																<table cellSpacing="2" cellPadding="0">
																	<tr>
																		<td><strong>Filters</strong></td>
																	</tr>
																	<tr>
																		<td style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; BORDER-LEFT: #000 1px solid; BORDER-BOTTOM: #000 1px solid"
																			vAlign="top" height="150">
																			<div id="cliDiv" runat="server">
																				<table cellSpacing="2" cellPadding="0">
																					<tr>
																						<td class="txtSize">Date</td>
																						<td><input class="inputtext" id="txtFdate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
																								value="dd/mm/yyyy" name="txtFdate" runat="server"></td>
																						<td>To</td>
																						<td><input class="inputtext" id="txtTdate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
																								value="dd/mm/yyyy" name="txtTdate" runat="server"></td>
																					</tr>
																					<tr>
																						<td>Valuation Amount Range</td>
																						<td><select id="lstValuation" style="WIDTH: 100px" onchange="lstValuation_OnChange();" name="lstValuation"
																								runat="server">
																								<option selected>ALL</option>
																								<option>Range</option>
																							</select>
																						</td>
																						<td>From</td>
																						<td><input class="inputtext" id="txtValuationFrom" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																								maxLength="8" onchange="CopyTo(this.value,'txtValuationTo');" name="txtValuationFrom"
																								runat="server"></td>
																						<td>To</td>
																						<td><input class="inputtext" id="txtValuationTo" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																								maxLength="8" name="txtValuationTo" runat="server"></td>
																					</tr>
																					<tr>
																						<td class="txtSize">Outstanding Amount Range</td>
																						<td><select id="lstOutstandingRange" style="WIDTH: 100px" onchange="lstOutstanding_OnChange();"
																								name="lstOutstandingRange" runat="server">
																								<option selected>ALL</option>
																								<option>Range</option>
																							</select>
																						</td>
																						<td>From</td>
																						<td><input class="inputtext" id="txtOutstandingFrom" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																								maxLength="8" onchange="CopyTo(this.value,'txtOutstandingTo');" name="txtOutstandingFrom"
																								runat="server"></td>
																						<td>To</td>
																						<td><input class="inputtext" id="txtOutstandingTo" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																								maxLength="8" name="txtOutstandingTo" runat="server"></td>
																					</tr>
																					<TR>
																						<TD class="txtSize">Holding Availability</TD>
																						<TD><SELECT id="lstHoldingAvailable" style="WIDTH: 100px" name="lstHoldingAvailable" runat="server">
																								<option value="B" selected>Both</option>
																								<option value="Y">Available</option>
																								<option value="N">Not Available</option>
																							</SELECT></TD>
																						<TD></TD>
																						<TD></TD>
																						<TD></TD>
																						<TD></TD>
																					</TR>
																					<tr>
																						<td class="txtSize"></td>
																						<td style="DISPLAY: inline" colSpan="5"><input id="chkOperative" type="checkbox" name="chkOperative" runat="server">
																							Operative accounts <input id="chkNonOperative" type="checkbox" name="chkNonOperative" runat="server">
																							Non-operative accounts</td>
																					</tr>
																				</table>
																				<!--end of outerTbl//--></div>
																			<div id="slpDiv" style="DISPLAY: none" runat="server">
																				<table cellSpacing="2" cellPadding="0">
																					<tr>
																						<td class="txtSize">Issuance Date Range</td>
																						<td><input class="inputtext" id="txtIssuanceDateFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																								maxLength="10" value="dd/mm/yyyy" name="txtIssuanceDateFrom" runat="server"></td>
																						<td>To</td>
																						<td><input class="inputtext" id="txtIssuanceDateTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																								maxLength="10" value="dd/mm/yyyy" name="txtIssuanceDateTo" runat="server"></td>
																					</tr>
																				</table>
																				<!--end of outerTbl//--></div>
																		</td>
																	</tr>
																</table>
																<!--end of outerTbl//--></td>
														</tr>
													</table>
													<!--end of outerTbl//--></td>
												<td>
													<table id="tbOutCols" cellSpacing="0" cellPadding="0" width="450" runat="server">
														<tr>
															<td vAlign="top"><strong>Special Fields</strong><input id="chkSelectAllCols" onclick="ChkAllAdhocOutputColsOnclick();" type="checkbox"
																	name="chkSelectAllCols">Select All</td>
														</tr>
														<tr>
															<td vAlign="top">
																<div id="Div1" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 151px"
																	runat="server"><asp:checkboxlist id="chkAdhocOutputCols" tabIndex="-1" runat="server" Height="150" DESIGNTIMEDRAGDROP="534"
																		RepeatColumns="1"></asp:checkboxlist></div>
															</td>
														</tr>
													</table>
													<!--end of outerTbl//--></td>
											</tr>
										</table>
									</td>
								</tr>
								<TR>
									<TD vAlign="top" width="100%"><STRONG>Filters</STRONG></TD>
								</TR>
								<tr>
									<td>
										<table style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
											width="100%">
											<tr>
												<td vAlign="top" width="59%">
													<TABLE>
														<tr>
															<TD>Branch Code</TD>
															<TD><asp:textbox id="txtBranch" runat="server" Width="80px" CssClass="inputtext" Height="20px" MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
																	type="button" value="..." name="cmdSearchBranch">&nbsp;Beneficiary Status
																<asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="153px" Height="20px" DataValueField="beneficiary_status_code" DataTextField="DESCRIPTION" DataSource="<%# oDVBeneficiaryStatus %>">
																</asp:dropdownlist></TD>
														</tr>
														<TR>
															<TD>Holding Valuation From</TD>
															<TD><INPUT class="inputtext" id="txtHoldingValFrom" style="WIDTH: 50px; HEIGHT: 20px" type="text"
																	maxLength="8" onchange="CopyTo(this.value,'txtHoldingValTo');" name="txtHoldingValFrom"
																	runat="server">&nbsp;To <INPUT class="inputtext" id="txtHoldingValTo" style="WIDTH: 50px; HEIGHT: 20px" type="text"
																	maxLength="8" name="txtHoldingValTo" runat="server">&nbsp;
															</TD>
														</TR>
                                                        <tr id="TrActivationDate" runat="server" style="display:none">
                                                            <td>Activation Date
															        From</td>
                                                            <td>
															        <input class="inputtext" id="txtActivationFromDate" style="WIDTH: 80px; HEIGHT: 20px;" type="text" maxLength="10"
																								value="dd/mm/yyyy" name="txtActivationFromDate" runat="server">&nbsp;To&nbsp;
															        <input class="inputtext" id="txtActivationToDate" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
																								value="dd/mm/yyyy" name="txtActivationToDate" runat="server"></td>
                                                        </tr>
														<TR>
															<TD vAlign="top" noWrap>Select Client types <span id="spnAdd" style="BORDER-RIGHT: #000 1px solid; BORDER-TOP: #000 1px solid; FONT-SIZE: 11px; BORDER-LEFT: #000 1px solid; CURSOR: pointer; BORDER-BOTTOM: #000 1px solid"
																	onclick="doTable('table5','spnAdd');&#13;&#10;return false;">&nbsp;+&nbsp;</span></TD>
															<td>
																<table id="table5" style="DISPLAY: none">
																	<TR>
																		<TD>Individual</TD>
																		<TD><asp:checkboxlist id="chkListSimple" runat="server" Width="360px" RepeatColumns="5" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																	</TR>
																	<TR>
																		<TD>Corporate</TD>
																		<TD><asp:checkboxlist id="chkListCorp" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
																	</TR>
																	<TR>
																		<TD>Clearing Member</TD>
																		<TD><asp:checkboxlist id="chkListCm" runat="server" Width="376px" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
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
														<TR>
															<TD>BSDA Flag</TD>
															<TD><INPUT id="optBSDAAll" type="radio" CHECKED value="optBSDAAll" name="optBSDA" runat="server">&nbsp;All
																<INPUT id="optNonBSDA" type="radio" value="optNonBSDA" name="optBSDA" runat="server">&nbsp;Non 
																BSDA <INPUT id="optBSDA" type="radio" value="optBSDA" name="optBSDA" runat="server">&nbsp;BSDA</TD>
														</TR>
														<tr>
															<td>FATCA Details</td>
															<td><INPUT id="optFATCAAll" type="radio" CHECKED value="optFATCAAll" name="optFATCA" runat="server">&nbsp;All
																<INPUT id="optFATCA" type="radio" value="optFATCA" name="optFATCA" runat="server">
																&nbsp; Yes&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="optNonFATCA" type="radio" value="optNonFATCA" name="optFATCA" runat="server">&nbsp;No</td>
														</tr>
														<TR>
															<TD>Group</TD>
															<TD><INPUT id="optClientsAll" onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
																	name="optGroup" runat="server">
																<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">All</DIV>
																<INPUT id="optClientsNonGrouped" dataSrc="optClientsNonGrouped" onclick="enableGroupID();"
																	type="radio" value="optClientsNonGrouped" name="optGroup" runat="server">
																<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Non Grouped
																</DIV>
																&nbsp;<INPUT id="optClientsGrouped" onclick="enableGroupID();" type="radio" value="optClientsGrouped"
																	name="optGroup" runat="server">
																<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Grouped</DIV>
																&nbsp; <span>Group ID <INPUT class="inputtext" id="txtGroupId" style="WIDTH: 76px; HEIGHT: 20px" readOnly type="text"
																		maxLength="7" size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled onclick="cmdGroupIdSearch_onclick();" type="button" value="..." name="cmdGroupIdSearch">
																</span>
															</TD>
														</TR>
														<TR>
															<TD>1st Selection Criteria</TD>
															<TD colSpan="5"><SELECT id="lstSeleCriteria1" style="WIDTH: 100px" name="lstSeleCriteria1" runat="server">
																	<OPTION value="ALL" selected>ALL</OPTION>
																	<OPTION value="ClientName">Client Name</OPTION>
																	<OPTION value="ShortName">Short Name</OPTION>
																	<OPTION value="BillScheme">Bill Scheme</OPTION>
																	<OPTION value="PAN">PAN</OPTION>
																	<OPTION value="AcctId">Acct Id</OPTION>
																</SELECT>&nbsp;Like <INPUT class="inputtext" id="txtCriLike1" style="WIDTH: 150px; HEIGHT: 20px" type="text"
																	maxLength="100" size="30" name="txtCriLike1" runat="server"></TD>
														</TR>
														<TR>
															<TD>2nd Selection Criteria</TD>
															<TD colSpan="5"><SELECT id="lstSeleCriteria2" style="WIDTH: 100px" name="lstSeleCriteria2" runat="server">
																	<OPTION value="ALL" selected>ALL</OPTION>
																	<OPTION value="ClientName">Client Name</OPTION>
																	<OPTION value="ShortName">Short Name</OPTION>
																	<OPTION value="BillScheme">Bill Scheme</OPTION>
																	<OPTION value="PAN">PAN</OPTION>
																	<OPTION value="AcctId">Acct Id</OPTION>
																</SELECT>&nbsp;Like <INPUT class="inputtext" id="txtCriLike2" style="WIDTH: 150px; HEIGHT: 20px" type="text"
																	maxLength="100" size="30" name="txtCriLike2" runat="server"></TD>
														</TR>
														<TR>
															<TD>3rd Selection Criteria</TD>
															<TD colSpan="5"><SELECT id="lstSeleCriteria3" style="WIDTH: 100px" name="lstSeleCriteria3" runat="server">
																	<OPTION value="ALL" selected>ALL</OPTION>
																	<OPTION value="ClientName">Client Name</OPTION>
																	<OPTION value="ShortName">Short Name</OPTION>
																	<OPTION value="BillScheme">Bill Scheme</OPTION>
																	<OPTION value="PAN">PAN</OPTION>
																	<OPTION value="AcctId">Acct Id</OPTION>
																</SELECT>&nbsp;Like <INPUT class="inputtext" id="txtCriLike3" style="WIDTH: 150px; HEIGHT: 20px" type="text"
																	maxLength="100" size="30" name="txtCriLike3" runat="server"></TD>
														</TR>
													</TABLE>
												</td>
												<td vAlign="top">
													<table cellSpacing="2" cellPadding="0">
														<TR>
															<TD width="29%">Client ID &nbsp;&nbsp;</TD>
															<TD colSpan="2"><INPUT id="optAllClients" onclick="EnableDisable();" type="radio" CHECKED value="optAllClients"
																	name="optClients" runat="server">
																<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">All</DIV>
																<INPUT id="optClientsRange" onclick="EnableDisable();" type="radio" value="optClientsRange"
																	name="optClients" runat="server">
																<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Range
																</DIV>
																<INPUT id="optClientsSelected" onclick="EnableDisable();" type="radio" value="optClientsSelected"
																	name="optClients" runat="server">
																<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Selected</DIV>
															</TD>
														</TR>
														<TR>
															<TD width="29%">From</TD>
															<TD colSpan="2"><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																	maxLength="8" onchange="CopyTo(this.value,'txtToClient');" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
																	type="button" value="..." name="cmdFromSearchClient">&nbsp;To <INPUT class="inputtext" id="txtToClient" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																	maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
																	type="button" value="..." name="cmdToSearchClient">
															</TD>
														</TR>
														<tr>
															<td>Single Entry</td>
															<td width="31%" colSpan="2"><INPUT class="inputtext" id="txtSingleClient" style="WIDTH: 60px; HEIGHT: 20px" type="text"
																	maxLength="8" name="txtSingleClient" runat="server"> <INPUT class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('SINGLE');"
																	type="button" value="..." name="cmdSearchClient"> <input class="InputButton" id="btnAdd" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdAddOnClick();"
																	type="button" value="Add" name="btnAdd"></td>
														</tr>
														<tr>
															<td width="29%"><SELECT id="lstClients" style="WIDTH: 90px; HEIGHT: 90px" multiple size="8" name="lstClients"
																	runat="server"></SELECT></td>
															<td vAlign="top">
																<table>
																	<tr>
																		<td><INPUT class="InputButton" id="btnAddInBulk" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdAddInBulk_onclick();"
																				type="button" value="<<Add in Bulk" name="btnAddInBulk">
																		</td>
																	</tr>
																	<tr>
																		<td><INPUT class="InputButton" id="btnRemove" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRemoveOnClick();"
																				type="button" value="Remove" name="btnRemove">
																		</td>
																	</tr>
																	<tr>
																		<td><INPUT class="InputButton" id="btnRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllOnClick();"
																				type="button" value="Remove All" name="btnRemoveAll">
																		</td>
																	</tr>
																</table>
															</td>
															<td width="40%"><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 90px; HEIGHT: 90px" tabIndex="6"
																	name="txtCopyClients" rows="7" cols="12"></TEXTAREA></td>
														</tr>
													</table>
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr>
									<TD vAlign="top" width="100%"><STRONG>Client Fields</STRONG><INPUT id="chkSelectAllOutCols" onclick="ChkAllOutputColsOnclick();" type="checkbox" name="chkSelectAllOutCols">&nbsp;Select 
										All</TD>
								</tr>
								<tr>
									<td vAlign="top" width="90%">
										<div style="BORDER-RIGHT: #000000 1px solid; PADDING-RIGHT: 20px; BORDER-TOP: #000000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 90px"
											ms_positioning="FlowLayout"><asp:checkboxlist id="chkOutputFields" tabIndex="-1" runat="server" RepeatColumns="4" RepeatDirection="Horizontal"></asp:checkboxlist></div>
									</td>
								</tr>
								<tr>
									<td align="right"><INPUT id="hdnOutputFlag" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnOutputFlag"
											runat="server"><INPUT id="hdnAdhocOutput" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnAdhocOutput"
											runat="server"><INPUT id="hdnOutputCSV" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnOutputCSV"
											runat="server"><INPUT id="hdnFilterCSV" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnFilterCSV"
											runat="server"><INPUT id="hdnMode" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnMode"
											runat="server"><INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="txthdnDpmStatus"
											runat="server"><INPUT id="hdnClientList" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnClientList"
											runat="server"> <INPUT id="HdnDpId" style="WIDTH: 20px" type="hidden" maxLength="2" size="1" name="HdnDpId"
											runat="server"> <INPUT id="hdnReportName" style="WIDTH: 20px" type="hidden" maxLength="2" size="1" name="hdnBottomMargin"
											runat="server"> <INPUT id="RptXml" style="WIDTH: 32px" type="hidden" size="1" name="RptXml" runat="server">
										<INPUT id="ExportType" style="WIDTH: 19px" type="hidden" maxLength="2" size="1" value="PDF"
											name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 20px" type="hidden" maxLength="2" size="1" value="Y"
											name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
											onclick="return cmdView_onClick();" tabIndex="0" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="ClearFilter()" tabIndex="0" type="button" value="Clear" name="cmdClear">
									</td>
								</tr>
							</table>
						</td>
					</tr>
				</TABLE>
			</form>
		</DIV>
		&nbsp;
	</body>
</HTML>

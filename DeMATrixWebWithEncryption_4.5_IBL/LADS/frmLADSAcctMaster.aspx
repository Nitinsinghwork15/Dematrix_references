<%@ Page language="c#" Codebehind="frmLADSAcctMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmLADSAcctMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmLADSAcctMaster</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<!--<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranchCode").value =retVal.BranchCode;
				document.all("txtBranchName").value =retVal.BranchName;
			}
		}
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			
			retVal = window.showModalDialog("../NSDL/FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			var DpId= "";
			DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
			
			document.all("txtClientID").value=retVal.ClientId.trim();
			document.all("txtAcctName").value=retVal.FirstHolderName.trim();
			document.all("txtFirstHolderName").value=retVal.FirstHolderName.trim();
			document.all("txtSecondHolderName").value=retVal.SecondHolderName.trim();
			document.all("txtThirdHolderName").value=retVal.ThirdHolderName.trim();
			document.all("txtDPID").value=DpId;
			
		}
		function ClearDetails()
		{
			document.all("txtAcctID").value = "";
			document.all("txtAcctName").value = "";
			document.all("txtBranchCode").value =  "";
			document.all("txtBranchName").value =  "";
			document.all("lstAcctCategory").selectedIndex = 1;
			document.all("lstAccountStatus").selectedIndex = 1;
			document.all("txtFirstHolderName").value = "";
			document.all("txtSecondHolderName").value =  "";
			document.all("txtThirdHolderName").value = "";
			document.all("txtAddress1").value = "";
			document.all("txtAddress2").value = "";
			document.all("txtAddress3").value =	 "";
			document.all("txtCity").value = "";
			document.all("txtPin").value =  "";
			document.all("txtPhoneNo").value = "";
			document.all("txtFaxNo").value = "";
			document.all("txtEmailID").value = "";
			document.all("txtDPID").value = "";
			document.all("txtClientID").value = "";
			document.all("txtODACNo").value = "";
			document.all("txtClientMargin").value = "";
			document.all("txtOutstandingLimit").value = "";
			document.all("txtSplMargin").value = "";
			document.all("txtReqOD").value =  "";
			document.all("txtbranchPropODLimit").value = "";
			document.all("txtBranchPropInterest").value = "";
			document.all("txtBranchProposedLimitDate").value = "dd/mm/yyyy";
			document.all("txtHOSanctionedLimitDate").value = "dd/mm/yyyy";
			document.all("txtHOSanctionedODLimit").value = "";
			document.all("txtHOSanctionedInterest").value = "";
			document.all("hdnBoStatus").value = "";
			document.all("hdnEntryBy").value = "";
			document.all("spnFootNote").innerHTML = "";
			document.all("lstAccountStatus").style.visibility = "hidden"; 
			document.all("lblAccountStatus").innerText= "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="";
			
		}
		function cmdNew_Click()
		{
			document.all("cmdDelete").style.display ="none";
			document.all("cmdRelease").style.display ="none";
			document.all("cmdUpdate").style.display ="none";
			document.all("cmdSave").style.display ="inline";
			
			document.all("spnEntryByOn").innerHTML="";
			document.all("spnLastModifiedByOn").innerHTML="";
			document.all("spnAuthorizedByOn").innerHTML="";
			document.all("lstAcctCategory").disabled = false;
			document.all("lstAcctCategory").selectedIndex = 0;
			
			document.all("txtAcctID").readOnly = true;
			document.all("txtAcctName").readOnly = false;
			document.all("chkIsGuarantor").readOnly = false;
			document.all("chkCurrentLimitExportFlag").readOnly = true;
			//document.all("txtBranchCode").readOnly = false;
			document.all("lstAcctCategory").readOnly = false;
			document.all("lstAccountStatus").readOnly = false;
			document.all("txtFirstHolderName").readOnly = false;
			document.all("txtSecondHolderName").readOnly = false;
			document.all("txtThirdHolderName").readOnly = false;
			document.all("txtAddress1").readOnly = false;
			document.all("txtAddress2").readOnly = false;
			document.all("txtAddress3").readOnly = false;
			document.all("txtCity").readOnly = false;
			document.all("txtPin").readOnly = false;
			document.all("txtPhoneNo").readOnly = false;
			document.all("txtFaxNo").readOnly = false;
			document.all("txtEmailID").readOnly = false;
			document.all("txtDPID").readOnly = false;
			document.all("txtClientID").readOnly = false;
			document.all("txtODACNo").readOnly = false;
			document.all("txtClientMargin").readOnly = false;
			document.all("txtSplMargin").readOnly = false;
			document.all("txtReqOD").readOnly = false;
			document.all("txtbranchPropODLimit").readOnly = false;
			document.all("txtBranchPropInterest").readOnly = false;
			document.all("txtBranchProposedLimitDate").readOnly = false;
			
			
			
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
			document.all("txtBranchCode").value = BranchCode ;
			if(BranchCode == "000000")
			{
				document.all("txtHOSanctionedODLimit").readOnly = false;
				document.all("txtHOSanctionedInterest").readOnly = false;
				document.all("txtHOSanctionedLimitDate").readOnly = false;
				
			}
			else
			{
				document.all("txtHOSanctionedODLimit").readOnly = true;
				document.all("txtHOSanctionedInterest").readOnly = true;
				document.all("txtHOSanctionedLimitDate").readOnly = true;
			}
			
		}	
		function cmdClear_onClick()
		{
			document.all("txtSearchBranch").value = "";
			document.all("txtSearchDPID").value = "";
			document.all("txtSearchAcctName").value = "";
			document.all("txtSearchODBankAC").value = "";
			document.all("txtSearchLADSAcctIDFrom1").value = "";
			document.all("txtSearchLADSAcctIDTo1").value = "";
			document.all("txtSearchClientIDFrom").value = "";
			document.all("txtSearchClientIDTo").value = "";
			document.all("txtSearchEntryOnFrom").value = "dd/mm/yyyy";
			document.all("txtSearchEntryOnTo").value = "dd/mm/yyyy";
			document.all("txtSearchOutstandingFrom").value = "";
			document.all("txtSearchOutstandingTo").value = "";
			document.all("txtSearchCurrentLimitFrom").value = "";
			document.all("txtSearchCurrentLimitTo").value = "";
			document.all("lstSearchStatus").selectedIndex = 0;
			
			
		}
		function disableControls()
		{
			//document.all("txtBranchCode").readOnly = true;
			document.all("txtAcctName").readOnly = true;
			document.all("txtFirstHolderName").readOnly = true;
			document.all("txtSecondHolderName").readOnly = true;
			document.all("txtThirdHolderName").readOnly = true;
			document.all("txtAddress1").readOnly = true;
			document.all("txtAddress2").readOnly = true;
			document.all("txtAddress3").readOnly = true;
			document.all("txtCity").readOnly = true;
			document.all("txtPin").readOnly = true;
			document.all("txtPhoneNo").readOnly = true;
			document.all("txtFaxNo").readOnly = true;
			document.all("txtEmailID").readOnly = true;
			
			document.all("txtDPID").readOnly = true;
			document.all("txtClientID").readOnly = true;
			document.all("chkIsGuarantor").readOnly = true;
			document.all("chkCurrentLimitExportFlag").readOnly = true;
			document.all("txtODACNo").readOnly = true;
			document.all("txtClientMargin").readOnly = true;
			document.all("txtSplMargin").readOnly = true;
			document.all("txtReqOD").readOnly = true;
			document.all("txtBranchPropODLimit").readOnly = true;
			document.all("txtHOSanctionedODLimit").readOnly = true;
			document.all("txtBranchPropInterest").readOnly = true;
			document.all("txtHOSanctionedInterest").readOnly = true;
			document.all("txtBranchProposedLimitDate").readOnly = true;
			document.all("txtHOSanctionedLimitDate").readOnly = true;
			document.all("txtCurrentLimit").readOnly = true;
			document.all("txtOutstandingLimit").readOnly = true;
			
			document.all("lstAcctCategory").disabled = true;
			document.all("lstAccountStatus").disabled = false;
			document.all("chkIsGuarantor").readOnly = true;
			document.all("chkCurrentLimitExportFlag").readOnly = true;
			
		}
		function DisableControlsForAccountModificationMode()
		{
			//document.all("txtBranchCode").readOnly = true;
			document.all("txtAcctName").readOnly = true;
			document.all("txtFirstHolderName").readOnly = true;
			document.all("txtSecondHolderName").readOnly = true;
			document.all("txtThirdHolderName").readOnly = true;
			document.all("txtAddress1").readOnly = false; //Modified By Kishor 2007/07/25
			document.all("txtAddress2").readOnly = false;
			document.all("txtAddress3").readOnly = false;
			document.all("txtCity").readOnly = false;
			document.all("txtPin").readOnly = false;
			document.all("txtPhoneNo").readOnly = false;
			document.all("txtFaxNo").readOnly = false;
			document.all("txtEmailID").readOnly = false;
			document.all("lstAcctCategory").disabled = true;
			document.all("txtDPID").readOnly = true;
			document.all("txtClientID").readOnly = true;
			document.all("chkIsGuarantor").readOnly = true;
			document.all("chkCurrentLimitExportFlag").readOnly = true;
			document.all("txtODACNo").readOnly = true;
			document.all("txtClientMargin").readOnly = false;
			//document.all("txtSplMargin").readOnly = true; Commented by Kishor
			//document.all("txtReqOD").readOnly = true; commented by Kishor
			document.all("txtBranchPropODLimit").readOnly = false;
			document.all("txtHOSanctionedODLimit").readOnly = false;
			document.all("txtBranchPropInterest").readOnly = false;
			document.all("txtHOSanctionedInterest").readOnly = false;
			document.all("txtBranchProposedLimitDate").readOnly = true;
			document.all("txtHOSanctionedLimitDate").readOnly = false; //Modified by Kishor 20070723
			document.all("txtCurrentLimit").readOnly = true;
			document.all("txtOutstandingLimit").readOnly = true;
			
			document.all("lstAccountStatus").style.visibility = "visible"; 
			document.all("lblAccountStatus").innerText= "";
			document.all("lstAccountStatus").disabled = true;
						
			document.all("cmdDelete").style.display ="none";
			document.all("cmdRelease").style.display ="none";
			document.all("cmdUpdate").style.display ="none";
			document.all("cmdSave").style.display ="none";
			document.all("cmdModifyAccount").style.display ="inline";
			var sBranchCode="";
			sBranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
			if(sBranchCode == "000000")
			{
				document.all("txtHOSanctionedODLimit").readOnly = false;
				document.all("txtHOSanctionedInterest").readOnly = false;
				document.all("txtHOSanctionedLimitDate").readOnly = false;
				
			}
			else
			{
				document.all("txtHOSanctionedODLimit").readOnly = true;
				document.all("txtHOSanctionedInterest").readOnly = true;
				document.all("txtHOSanctionedLimitDate").readOnly = true;
			}
		}
		function DisableControlsForAccountActivation()
		{
			//document.all("txtBranchCode").readOnly = true;
			document.all("txtAcctName").readOnly = true;
			document.all("txtFirstHolderName").readOnly = true;
			document.all("txtSecondHolderName").readOnly = true;
			document.all("txtThirdHolderName").readOnly = true;
			document.all("txtAddress1").readOnly = false; //Modified By Kishor 2007/07/25
			document.all("txtAddress2").readOnly = false;
			document.all("txtAddress3").readOnly = false;
			document.all("txtCity").readOnly = false;
			document.all("txtPin").readOnly = false;
			document.all("txtPhoneNo").readOnly = false;
			document.all("txtFaxNo").readOnly = false;
			document.all("txtEmailID").readOnly = false;
			document.all("lstAcctCategory").disabled = true;
			document.all("txtDPID").readOnly = true;
			document.all("txtClientID").readOnly = true;
			document.all("chkIsGuarantor").readOnly = true;
			document.all("chkCurrentLimitExportFlag").readOnly = true;
			document.all("txtODACNo").readOnly = true;
			document.all("txtClientMargin").readOnly = false;
			//document.all("txtSplMargin").readOnly = true; Commented by Kishor
			//document.all("txtReqOD").readOnly = true; commented by Kishor
			document.all("txtBranchPropODLimit").readOnly = false;
			document.all("txtHOSanctionedODLimit").readOnly = false;
			document.all("txtBranchPropInterest").readOnly = false;
			document.all("txtHOSanctionedInterest").readOnly = false;
			document.all("txtBranchProposedLimitDate").readOnly = false;
			document.all("txtHOSanctionedLimitDate").readOnly = false; //Modified by Kishor 20070723
			document.all("txtCurrentLimit").readOnly = true;
			document.all("txtOutstandingLimit").readOnly = true;
			
			document.all("lstAccountStatus").style.visibility = "visible"; 
			document.all("lblAccountStatus").innerText= "";
			document.all("lstAccountStatus").disabled = true;
						
			document.all("cmdDelete").style.display ="none";
			document.all("cmdRelease").style.display ="none";
			document.all("cmdUpdate").style.display ="none";
			document.all("cmdSave").style.display ="none";
			//document.all("cmdModifyAccount").style.display ="inline";
			var sBranchCode="";
			sBranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
			if(sBranchCode == "000000")
			{
				document.all("txtHOSanctionedODLimit").readOnly = false;
				document.all("txtHOSanctionedInterest").readOnly = false;
				document.all("txtHOSanctionedLimitDate").readOnly = false;
				
			}
			else
			{
				document.all("txtHOSanctionedODLimit").readOnly = true;
				document.all("txtHOSanctionedInterest").readOnly = true;
				document.all("txtHOSanctionedLimitDate").readOnly = true;
			}
		}

		function cmdRelease_onClick()
		{
			var retValue = true; 
			var BranchCode = "";
			BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
			//alert("BranchCode"+BranchCode);
			var BoStatus = document.all("hdnBoStatus").value.trim()
			//alert("BoStatus:"+BoStatus);
			var SessionUser = "";
			//SessionUser = window.parent.frames("Header").document.all('lblUser').innerText;
			SessionUser =  document.all("hdnSessionUser").value.trim() ; 
			//alert("SessionUser:"+SessionUser);
			var EntryBy = "";
			EntryBy= document.all("hdnEntryBy").value.trim();
			if (BoStatus == "1011")
			{
				if(BranchCode != "000000" )
				{
					
					alert("Only Head Office's user can do HO authorization.");
					//return false;
					retValue = false;
				}
				else
				{
					if(SessionUser == EntryBy)
					{
						alert("Maker and Checker cannot be same");
						//return false;
						retValue = false;
					}
					else
					{
						//return true;
						retValue = true;
					}
				}
			}	
			else
			{
				//alert("SessionUser:"+SessionUser);
				//alert("EntryBy:"+EntryBy);
				if(SessionUser == EntryBy)
				{
					alert("Maker and Checker cannot be same");
					//return false;
					retValue = false;
				}
				else
				{
					//return true;
					retValue = true;
				}
				//return true;
			}
			//jijijij
			if(retValue == true)
			{
				if(BranchCode == "000000" )
				{
					if(document.all("txtHOSanctionedODLimit").value.trim() == ""
					|| document.all("txtHOSanctionedInterest").value.trim() == ""
					|| document.all("txtHOSanctionedLimitDate").value.trim() == ""
					|| document.all("txtHOSanctionedLimitDate").value.trim() == "dd/mm/yyyy"
					)
					{
						alert("Please Enter HO Sanctioned Details, Update record and then Release Account.");
						return false;
					}
				}	
				else
				{
					return true;
				}
			} 
			else
			{
				return false;
			}
		}
		function ValidateEntry()
		{
			//alert(document.all("hdnOpMode").value);
			//return false;
			if(document.all("hdnOpMode").value == "CLOSURE" ||
			   document.all("hdnOpMode").value == "RENEW" ||
			   document.all("hdnOpMode").value == "REACTIVATE"		
			   )
			{
				SessionUser = window.parent.frames("Header").document.all('lblUser').innerText;
				//alert("SessionUser:"+SessionUser);
				var EntryBy = "";
				EntryBy= document.all("hdnEntryBy").value.trim()
				
				if(SessionUser == EntryBy)
				{
					alert("Maker and Checker cannot be same");
					return false;
				}
			}
			
			var sErrors="";
			var BusinessDate= "";
			/*if(document.all("hdnOpMode").value != "CLOSURE" &&
			   document.all("hdnOpMode").value != "SUSPEND" &&
			   document.all("hdnOpMode").value != "REACTIVATE"		
			   )
			 {
			 */  
					BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText
			
					if(document.all("txtBranchCode").value.trim() == "")
					{
						sErrors = sErrors + "<LI> Branch Code Missing.";			
					}
					if(document.all("txtAcctName").value.trim() == "")
					{
						sErrors = sErrors + "<LI> Account Name Missing.";			
					}
					if(document.all("txtFirstHolderName").value.trim() == "")
					{
						sErrors = sErrors + "<LI> First Holder Name Missing.";			
					}
					if(document.all("txtAddress1").value.trim() == "")
					{
						sErrors = sErrors + "<LI> Address Missing.";			
					}
					if(document.all("txtCity").value.trim() == "")
					{
						sErrors = sErrors + "<LI> City Missing.";			
					}
					if(document.all("txtPin").value.trim() == "")
					{
						sErrors = sErrors + "<LI> Pin Missing.";			
					}
					else
					{
						var Pin = document.all("txtPin").value.trim();
						if(Pin.length != 6)
						{
							sErrors = sErrors + "<LI> Pin should be of 6 digits.";		
						}
					}
					if(document.all("txtDPID").value.trim() == "")
					{
						sErrors = sErrors + "<LI> DPId Missing.";			
					}
					else
					{
						var sDPID = document.all("txtDPID").value.trim();
						if(sDPID.length != 8)
						{
							sErrors = sErrors + "<LI> DP ID should be of 8 digits.";		
						}
					}
					if(document.all("txtClientID").value.trim() == "")
					{
						sErrors = sErrors + "<LI> ClientId Missing.";			
					}
					else
					{
						var sClientID = document.all("txtClientID").value.trim();
						if(sClientID.length != 8)
						{
							sErrors = sErrors + "<LI> Client ID should be of 8 digits.";		
						}
					}
					if(document.all("txtODACNo").value.trim() == "")
					{
						sErrors = sErrors + "<LI> OD Account Number Missing.";			
					}
					else
					{
						if (document.all("txtODACNo").value.trim().length != 13)
						{
							sErrors = sErrors + "<LI> OD Account Number must be of 13 digits.";	
						}
					}
					var ClientMargin = 0;
					ClientMargin = document.all("txtClientMargin").value.trim();
					
					if(ClientMargin == 0 )
					{
						sErrors = sErrors + "<LI> Client Margin Missing.";			
					}
					var ReqOD = 0;
					ReqOD = document.all("txtReqOD").value.trim();
					if(ReqOD == 0)
					{
						sErrors = sErrors + "<LI> Requested OD Limit Missing.";			
					}
					var BranchPropODLimit = 0;
					BranchPropODLimit = document.all("txtBranchPropODLimit").value.trim();
					if(BranchPropODLimit == 0)
					{
						sErrors = sErrors + "<LI> Branch Proposed Limit Missing.";			
					}
					if(ReqOD != 0 && BranchPropODLimit != 0)
					{
						//alert(ReqOD);
						//alert(BranchPropODLimit);
						if(ReqOD*1 < BranchPropODLimit*1)
						{
							sErrors = sErrors + "<LI> Branch Proposed Limit cannot be greater than Requested OD.";			
						}
					}
					var BranchPropInterest = 0;
					BranchPropInterest = document.all("txtBranchPropInterest").value.trim();
					if(BranchPropInterest == 0)
					{
						sErrors = sErrors + "<LI> Branch Proposed Interest Missing.";			
					}
					if(document.all("txtBranchProposedLimitDate").value.trim() != "" &&
					document.all("txtBranchProposedLimitDate").value.trim() != "dd/mm/yyyy"
					)
					{
						var BranchPropLimitDate = document.all("txtBranchProposedLimitDate").value.trim();
						// changes done by Swami for not checking the dates, can enter any date
						//if(!compareDates(BusinessDate,BranchPropLimitDate))
						//{
						//	if(document.all("hdnOpMode").value != "CLOSURE" )
						//	{
						//		sErrors = sErrors +"<LI> Branch Proposed Limit Date Must be Greater than Business Date";
						//	}
						//}
					}
					//////////////////////////
					var HOSanctionedODLimit = 0;
					HOSanctionedODLimit  = document.all("txtHOSanctionedODLimit").value.trim();
					
					if(ReqOD != 0 && HOSanctionedODLimit != 0)
					{
						if(ReqOD*1 < HOSanctionedODLimit*1)
						{
							sErrors = sErrors + "<LI> HO Sanctioned OD cannot be greater than Requested OD .";			
						}
					}
					if(BranchPropODLimit != 0 && HOSanctionedODLimit != 0)
					{
						/*if(BranchPropODLimit > HOSanctionedODLimit)
						{
							sErrors = sErrors + "<LI> Branch Proposed OD cannot be greater than HO Sanctioned OD.";			
						}*/
					}
					////////////////////////
					if(document.all("txtHOSanctionedLimitDate").value.trim() != "" &&
					document.all("txtHOSanctionedLimitDate").value.trim() != "dd/mm/yyyy"
					)
					{
						var HOSanctionedLimitDate = document.all("txtHOSanctionedLimitDate").value.trim();
						if(!compareDates(BusinessDate,HOSanctionedLimitDate))
						{
							if(document.all("hdnOpMode").value != "CLOSURE" )
							{
								if(document.all("hdnOpMode").value == "SUSPEND" )
								//    sErrors = sErrors +"<LI> HO Sanctioned Limit Date Must be Greater than Business Date";
								//else
								    sErrors = sErrors +"<LI> HO Sanctioned Limit Date elapsed";
							}
						}
					}
					if(document.all("txtClientMargin").value.trim() != "" )
					{
						var ClientMargin = 0;
						ClientMargin= document.all("txtClientMargin").value.trim();
						if(ClientMargin > 100)
						{
							sErrors = sErrors + "<LI> Client Margin cannot be greater than 100.";			
						}
					}
					if(document.all("txtSplMargin").value.trim() != "" )
					{
						var SplMargin = 0;
						SplMargin= document.all("txtSplMargin").value.trim();
						if(SplMargin > 100)
						{
							sErrors = sErrors + "<LI>Special Margin cannot be greater than 100.";			
						}
					}
					if(document.all("txtBranchPropInterest").value.trim() != "" )
					{
						var BranchPropInterest = 0;
						BranchPropInterest= document.all("txtBranchPropInterest").value.trim();
						if(BranchPropInterest > 100)
						{
							sErrors = sErrors + "<LI>Branch Proposed Interest cannot be greater than 100.";
						}
					}
					if(document.all("txtHOSanctionedInterest").value.trim() != "" )
					{
						var HOSanctionedInterest = 0;
						HOSanctionedInterest= document.all("txtHOSanctionedInterest").value.trim();
						if(HOSanctionedInterest > 100)
						{
							sErrors = sErrors + "<LI>HO Sanctioned Interest cannot be greater than 100.";
						}
					}
			//}
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				//clearDetails();
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors ";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				document.all("lstAcctCategory").style.display = "none";
				return false;			
			}
			
		}
		function ValidateFilter()
		{
		
			var sErrors="";
			
			if((document.all("txtSearchEntryOnTo").value =="dd/mm/yyyy") || (document.all("txtSearchEntryOnTo").value==""))
			{
			
				if((document.all("txtSearchEntryOnFrom").value !="dd/mm/yyyy") && (document.all("txtSearchEntryOnFrom").value!=""))
				{
				
					sErrors = sErrors + "<LI> Enter Date In Search Filter.";			
				}
			}
			if((document.all("txtSearchEntryOnFrom").value =="dd/mm/yyyy") || (document.all("txtSearchEntryOnFrom").value==""))
			{
			
				if((document.all("txtSearchEntryOnTo").value !="dd/mm/yyyy") && (document.all("txtSearchEntryOnTo").value!=""))
				{
					sErrors = sErrors + "<LI> Enter Date In Search Filter.";			
				}
			}
			var FromDate = document.all("txtSearchEntryOnFrom").value;
			var ToDate = document.all("txtSearchEntryOnTo").value;
			
			if(!ValidateDate(FromDate))
			{
				sErrors = sErrors +"<LI> Invalid From Date";
			}
		
			if(!ValidateDate(ToDate))
			{
				sErrors = sErrors +"<LI>  Invalid To Date";
			}
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
					sErrors = sErrors +"<LI> To Date Must be Greater than From Date";
				
				}
				
			}
			var FClientId;
			var TClientId;
			
			FClientId= document.all("txtSearchClientIDFrom").value;
			TClientId = document.all("txtSearchClientIDTo").value;
			if(FClientId.length ==0 && TClientId.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid ClientId Range";
			}
			if(TClientId.length ==0 && FClientId.length != 0)
			{
				
				sErrors = sErrors + "<LI> Enter Valid ClientId Range";
			}
			if( FClientId > TClientId )
			{
				sErrors = sErrors + "<LI> Enter Valid ClientId Range";
			}
			var FAcctId;
			var TAcctId;
			FAcctId= document.all("txtSearchLADSAcctIDFrom1").value;
			TAcctId = document.all("txtSearchLADSAcctIDTo1").value;
			if(FAcctId.length ==0 && TAcctId.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid AccountId Range";
			}
			if(TAcctId.length ==0 && FAcctId.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid AccountId Range";
			}
			if( FAcctId > TAcctId )
			{
				sErrors = sErrors + "<LI> Enter Valid AccountId Range";
			}
			
			var FOutStanding;
			var TOutStanding;
			FOutStanding= document.all("txtSearchOutstandingFrom").value;
			TOutStanding = document.all("txtSearchOutstandingTo").value;
			if(FOutStanding.length ==0 && TOutStanding.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid outstanding Range";
			}
			if(TOutStanding.length ==0 && FOutStanding.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid outstanding Range";
			}
			if( FOutStanding > TOutStanding )
			{
				sErrors = sErrors + "<LI> Enter Valid outstanding Range";
			}
			
			var FCurrLimit;
			var TCurrLimit;
			FCurrLimit= document.all("txtSearchCurrentLimitFrom").value;
			TCurrLimit = document.all("txtSearchCurrentLimitTo").value;
			if(FCurrLimit.length ==0 && TCurrLimit.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid Current Limit Range";
			}
			if(TCurrLimit.length ==0 && FCurrLimit.length != 0)
			{
				sErrors = sErrors + "<LI> Enter Valid Current Limit Range";
			}
			if( FOutStanding > TOutStanding )
			{
				sErrors = sErrors + "<LI> Enter Valid Current Limit Range";
			}
			
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				//clearDetails();
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors ";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
			
		}
		function NameTxtOnChange(ctrl)
		{
		
			//alert(ctrl.value);
			//return;
			if(ctrl.value != "")
			{
				if(! ValidateName(ctrl.value))
				{
					alert("Invalid Name");	
					ctrl.value="";
					ctrl.focus();
				}
			}	
		}		
		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Errors";
			document.all("lstAcctCategory").style.display = "inline";
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors ";
			document.all("lstAcctCategory").style.display = "none";
			}
		}	
		
		
		function fnTabClick(TabNo)
		{
			document.all("Td1").className="clsTab";
			document.all("Td2").className="clsTab";
			document.all("hdnTabNo").value = TabNo;
			if(TabNo == 1)
			{
			document.all("pnlEntry").style.display="inline";
			document.all("pnlSearch").style.display="none";
			document.all("Td1").className="clsTabSelected1";
			}
			if(TabNo == 2)
			{
			document.all("pnlEntry").style.display="none";
			document.all("pnlSearch").style.display="inline";
			document.all("Td2").className="clsTabSelected1";
			
			}
		}
		
		function addhandlers(f)
		{ 
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];    
		        
		      	// numbers         
				if (e.name == "txtBranchPropInterest" ||
					e.name == "txtHOSanctionedInterest" ||
					e.name == "txtClientMargin" ||
					e.name == "txtSplMargin" 
					)
				{        
					
					e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
					continue;
				}  
				else if (e.name == "txtBranchPropODLimit" ||
						e.name == "txtHOSanctionedODLimit" ||
						e.name == "txtCurrentLimit" ||
						e.name == "txtOutstandingLimit"  ||
						e.name == "txtReqOD"  ||
						e.name == "txtSearchOutstandingFrom"  ||
						e.name == "txtSearchOutstandingTo"  ||
						e.name == "txtSearchCurrentLimitFrom"  ||
						e.name == "txtSearchCurrentLimitTo"  
						)
				{        
					e.onkeypress = new Function ("eventHandler('AMOUNT','.')") ;	
					continue;
				}
				else if (e.name == "txtBranchProposedLimitDate" ||
						 e.name == "txtHOSanctionedLimitDate"   || 
						 e.name == "txtSearchEntryOnFrom" ||
						 e.name == "txtSearchEntryOnTo" 
						) 
				{   
					//26-11
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if (e.name == "txtPin" ||
						e.name == "txtClientID" ||
						e.name == "txtBranchCode" ||
						e.name == "txtSearchBranch" ||
						e.name == "txtSearchClientIDFrom" ||
						e.name == "txtSearchClientIDTo"  ||
						e.name == "txtSearchLADSAcctIDFrom1" ||
						e.name == "txtSearchLADSAcctIDTo1"  
						)
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','.')") ;	
					continue;
				}
				else if (e.name == "txtDPID" ||
						 e.name == "txtSearchDPID" 
						)
				{        
					e.onkeypress = new Function ("eventHandler('CMBPID','.')") ;	
					continue;
				}
				else if(e.name == "txtEmailID")
				{
					
					var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailID'),document.all('txtEmailID').value)");
					continue;
				}      
				else if (e.name == "txtShortName")
				{	
						var genericMask  = "!@#$%^&*_\\'{}\\\\<>[]?+=|\"";            
						e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;							
						continue;			
				}
				else if ((e.name == "txtAddress1") || 
						(e.name == "txtAddress2") || 
						(e.name == "txtAddress3" )
						)
				{	
					
					//  var genericMask  = "!#$%&*\\'{}\\\\>[]=\"";            
						var genericMask  ="!#$%&;:*\{}\\>=";
						e.onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');") ;							
						continue;			
				}
				else if ((e.name == "txtPhoneNo") || 
						(e.name == "txtFaxNo" ) ||
						(e.name == "txtFirstHolderName" ) || 
						(e.name == "txtAcctName" ) ||  
						(e.name == "txtSecondHolderName" ) ||    
						(e.name == "txtThirdHolderName" )  || 
						(e.name == "txtCity" )  ||  
						(e.name == "txtODACNo" ) 
						
						)
				{	
						var genericMask  = "\\\\!#$%^&*\\';:{}<>[]?+=|\"";            
        				e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;        	
						continue;			
				}
				/*else if( e.name == "txtPhoneNo" ||
						e.name == "txtFaxNo" )
				{
					var genericMask  = "\\\\!#$%^&*\\';:{}<>[]?+=|\"";            
        			e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');") ;        	
					continue;
				}       
				else
				{
					
					var genericMask  = "!@#$%^&*_\\'{}<>[]-?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;
					continue;
				} */
			}               
				return true ;
		      
		}
			function setButtonVisibilityForClosure(ACCT_STATUS_CODE,BO_STATUS)
			{
				document.all("cmdSave").style.display = "none";	
				document.all("cmdUpdate").style.display = "none";
				if(ACCT_STATUS_CODE == 1 && BO_STATUS == 1002 )
				{
					
					document.all("cmdUpdate").style.display = "inline";
				}
				if( ACCT_STATUS_CODE == 4 && BO_STATUS == 1002 )
				{
					
					document.all("cmdUpdate").style.display = "inline";
				}		
				if (ACCT_STATUS_CODE == 2 && BO_STATUS == 1202)
				{
					document.all("cmdUpdate").style.display = "inline";
				}
				if(BO_STATUS == 1151)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					//alert(document.all("cmdUpdate").style.display);
					document.all("cmdUpdate").style.display = "none";
					//alert(document.all("cmdUpdate").style.display);
				}
				if(BO_STATUS == 1161)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					document.all("cmdUpdate").style.display = "none";
				}
				/*else 
				{
					
					document.all("cmdUpdate").style.display = "none";
					document.all("cmdSave").style.display = "none";		
				
				}*/
			}
		
			function setButtonVisibilityForSuspension(ACCT_STATUS_CODE,BO_STATUS)
			{
			
				var sBranchCode="";
				sBranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
				if(sBranchCode == "000000")
				{
					document.all("txtHOSanctionedODLimit").readOnly = false;
					document.all("txtHOSanctionedInterest").readOnly = false;
					document.all("txtHOSanctionedLimitDate").readOnly = false;
					
				}
				else
				{
					document.all("txtHOSanctionedODLimit").readOnly = true;
					document.all("txtHOSanctionedInterest").readOnly = true;
					document.all("txtHOSanctionedLimitDate").readOnly = true;
				}
				document.all("cmdSave").style.display = "none";	
				document.all("cmdUpdate").style.display = "none";
				if(ACCT_STATUS_CODE == 1 && BO_STATUS == 1002 )
				{
					document.all("cmdUpdate").style.display = "inline";
				}
				//Added By Kishor For Expired Accts
				if(ACCT_STATUS_CODE == 4 && BO_STATUS == 1002 )
				{
					document.all("cmdUpdate").style.display = "inline";
				}
				if(BO_STATUS == 1201)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					//alert(document.all("cmdUpdate").style.display);
					document.all("cmdUpdate").style.display = "none";
					//alert(document.all("cmdUpdate").style.display);
				}
				if(BO_STATUS == 1211)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					document.all("cmdUpdate").style.display = "none";
				}
				/*else 
				{
					
					document.all("cmdUpdate").style.display = "none";
					document.all("cmdSave").style.display = "none";		
				
				}*/
			}
			function setButtonVisibilityForReActivation(ACCT_STATUS_CODE,BO_STATUS)
			{
			
				var sBranchCode="";
				sBranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
				if(sBranchCode == "000000")
				{
					document.all("txtHOSanctionedODLimit").readOnly = false;
					document.all("txtHOSanctionedInterest").readOnly = false;
					document.all("txtHOSanctionedLimitDate").readOnly = false;
					
				}
				else
				{
					document.all("txtHOSanctionedODLimit").readOnly = true;
					document.all("txtHOSanctionedInterest").readOnly = true;
					document.all("txtHOSanctionedLimitDate").readOnly = true;
				}
			
				document.all("cmdSave").style.display = "none";	
				document.all("cmdUpdate").style.display = "none";
				/*if(ACCT_STATUS_CODE == 2 && BO_STATUS == 1002 )
				{
					
					document.all("cmdUpdate").style.display = "inline";
				}
				if(ACCT_STATUS_CODE == 3 && BO_STATUS == 1002 )
				{
					document.all("cmdUpdate").style.display = "inline";
				}*/		
				if (ACCT_STATUS_CODE == 3 && BO_STATUS == 1152)
				{
					document.all("cmdUpdate").style.display = "inline";
				}
				if (ACCT_STATUS_CODE == 2 && BO_STATUS == 1202)
				{
					document.all("cmdUpdate").style.display = "inline";
				}
				if(BO_STATUS == 1111 ||BO_STATUS == 1103||BO_STATUS == 1113||BO_STATUS == 1101)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					//alert(document.all("cmdUpdate").style.display);
					document.all("cmdUpdate").style.display = "none";
					//alert(document.all("cmdUpdate").style.display);
				}
				if(BO_STATUS == 1101 || BO_STATUS == 1111)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					document.all("cmdUpdate").style.display = "none";
				}
				/*else 
				{
					
					document.all("cmdUpdate").style.display = "none";
					document.all("cmdSave").style.display = "none";		
				
				}*/
			}
			function setButtonVisibilityForReNew(ACCT_STATUS_CODE,BO_STATUS)
			{

				var sBranchCode="";
				sBranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
				if(sBranchCode == "000000")
				{
					document.all("txtHOSanctionedODLimit").readOnly = false;
					document.all("txtHOSanctionedInterest").readOnly = false;
					document.all("txtHOSanctionedLimitDate").readOnly = false;
					
				}
				else
				{
					document.all("txtHOSanctionedODLimit").readOnly = true;
					document.all("txtHOSanctionedInterest").readOnly = true;
					document.all("txtHOSanctionedLimitDate").readOnly = true;
				}


				document.all("cmdSave").style.display = "none";	
				document.all("cmdUpdate").style.display = "none";
				if(ACCT_STATUS_CODE == 4 && BO_STATUS == 1002 )
				{
					
					document.all("cmdUpdate").style.display = "inline";
				}
				if(BO_STATUS == 1053 || BO_STATUS == 1063 )
				{
					
					document.all("cmdUpdate").style.display = "inline";
				}
				if(BO_STATUS == 1051)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					//alert(document.all("cmdUpdate").style.display);
					document.all("cmdUpdate").style.display = "none";
					//alert(document.all("cmdUpdate").style.display);
				}
				/*if(BO_STATUS == 1071)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					document.all("cmdUpdate").style.display = "inline";
				}
				if(BO_STATUS == 1061)
				{
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					document.all("cmdUpdate").style.display = "inline";
				}*/
				if(BO_STATUS == 1061 || BO_STATUS == 1071 )
				{
					enableControlsForRenewalHoEdit();
					document.all("cmdSave").style.display = "inline";
					document.all("cmdSave").innerText = "Edit";
					document.all("cmdAuthorize").style.display = "inline";
					document.all("cmdReject").style.display = "inline";
					//alert(document.all("cmdUpdate").style.display);
					document.all("cmdUpdate").style.display = "none";
					//alert(document.all("cmdUpdate").style.display);
				}
				
				if(BO_STATUS == 1052)
				{
					document.all("cmdAuthorize").style.display = "none";
					document.all("cmdReject").style.display = "none";
					document.all("cmdUpdate").style.display = "none";
				}
				/*else 
				{
					
					document.all("cmdUpdate").style.display = "none";
					document.all("cmdSave").style.display = "none";		
				
				}*/
			}
			function enableControlsForRenewal()
			{
				document.all("lstAccountStatus").style.visibility = "visible"; 
				document.all("lblAccountStatus").innerText= "Status";
				document.all("lstAcctCategory").disabled = true;
				document.all("txtBranchPropODLimit").readOnly = false;
				document.all("txtHOSanctionedODLimit").readOnly = false;
				document.all("txtBranchPropInterest").readOnly = false;
				document.all("txtHOSanctionedInterest").readOnly = false;
				document.all("txtBranchProposedLimitDate").readOnly = false;
				document.all("txtHOSanctionedLimitDate").readOnly = false;
				document.all("txtClientMargin").readOnly = false;
				document.all("txtSplMargin").readOnly = false;
				document.all("txtReqOD").readOnly = false;
			}
			function enableControlsForRenewalHoEdit()
			{
				document.all("lstAccountStatus").style.visibility = "visible"; 
				document.all("lblAccountStatus").innerText= "Status";
				document.all("txtHOSanctionedODLimit").readOnly = false;
				document.all("txtHOSanctionedInterest").readOnly = false;
				document.all("txtHOSanctionedLimitDate").readOnly = false;
				
				document.all("lstAcctCategory").disabled = true;
				document.all("txtBranchPropODLimit").readOnly = true;
				document.all("txtBranchPropInterest").readOnly = true;
				document.all("txtBranchProposedLimitDate").readOnly = true;
				document.all("txtClientMargin").readOnly = true;
				document.all("txtSplMargin").readOnly = true;
				document.all("txtReqOD").readOnly = true;
			}
			function body_onLoad()
			{
				addhandlers(document.all);
				var OpMode = document.all("hdnOpMode").value;
				var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				/*if(document.all("txtSearchEntryOnFrom").value=="dd/mm/yyyy" ||document.all("txtSearchEntryOnFrom").value=="")
				{
					document.all("txtSearchEntryOnFrom").value=businessdate;
				}
				if(document.all("txtSearchEntryOnTo").value=="dd/mm/yyyy" ||document.all("txtSearchEntryOnTo").value=="")
				{
					document.all("txtSearchEntryOnTo").value=businessdate;
				}*/
				try
				{
					var BranchCode = "";
					BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
					var SearchLADSAcctIDFrom = "";
					BranchCodeLen = BranchCode.length;
					if(BranchCodeLen == 6)
					{
						SearchLADSAcctIDFrom = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
						//document.all("txtSearchLADSAcctIDFrom").value = "L801"+SearchLADSAcctIDFrom;
						//document.all("txtSearchLADSAcctIDTo").value = "L801"+SearchLADSAcctIDFrom;
						
						if(SearchLADSAcctIDFrom != 000)
						{
						document.all("txtSearchLADSAcctIDFrom").readOnly = true;
						document.all("txtSearchLADSAcctIDTo").readOnly = true;
						}
					}
					
					
					var DpId = "";
					DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
					document.all("hdnDpId").value = DpId;
					
					
					if(BranchCode == "000000")
					{
						document.all("txtHOSanctionedODLimit").readOnly = false;
						document.all("txtHOSanctionedInterest").readOnly = false;
						document.all("txtHOSanctionedLimitDate").readOnly = false;
						//document.all("txtBranchCode").readOnly = false;
						
					}
					else
					{
						document.all("txtHOSanctionedODLimit").readOnly = true;
						document.all("txtHOSanctionedInterest").readOnly = true;
						document.all("txtHOSanctionedLimitDate").readOnly = true;
						//document.all("txtBranchCode").readOnly = true;
					}
					var mAcctId = document.all("txtAcctID").value;  
					
					if(document.all("txtAcctID").value !="" || document.all("DivToggleErros").style.visibility!="hidden" )
					{				
						//alert("calling row dbl click");
						//alert(document.all("row"+mAcctId));
						if(document.all("row"+mAcctId) != null && document.all("row"+mAcctId) != "" )
						{
							document.all("row"+mAcctId).ondblclick();
						}
						else
						{
						  //To display search panel of no maching row found for voucher
							fnTabClick(2);
						}
					}
					else
					{
						
						  //To display search panel of no maching row found for voucher
							fnTabClick(2);
					}
					var BO_STATUS = document.all("hdnBoStatus").value;
					if(mAcctId == "" || mAcctId == null)
					{
						document.all("lstAccountStatus").style.visibility = "hidden"; 
						document.all("lblAccountStatus").innerText= "";
						if(document.all("txtBranchCode").value==BranchCode || document.all("txtBranchCode").value == "")
							document.all("txtBranchCode").value = BranchCode ;
						document.all("cmdSave").style.display="inline";	
						document.all("cmdUpdate").style.display="none";
						document.all("cmdReject").style.display="none";
						document.all("cmdAuthorize").style.display="none";
						document.all("cmdModifyAccount").style.display="none";
					}
					else
					{
						document.all("cmdSave").style.display="none";	
						//document.all("cmdUpdate").style.display="inline";
					
					}
					//hhhhhh
					if(document.all("divErrors").style.display == "inline")
					{
						fnTabClick(1);
						
					}	
					var BoStatus = document.all("hdnBoStatus").value;
					if(OpMode == "CHANGEOD" && BoStatus == "")
					{
						document.all("cmdSave").style.display = "none";
					}
					if(OpMode == "CHANGEOD")
					{
						document.all("cmdUpdate").style.display = "none";
					}
					if(OpMode == "CHANGEOD" )
					{
						
						if(BoStatus != 1011)
						{
							document.all("cmdReject").style.display = "none";
							document.all("cmdAuthorize").style.display = "none";
						}	
						
					}
					if(OpMode == "CLOSURE" )
					{
						
						document.all("lstAccountStatus").style.visibility = "hidden"; 
						document.all("lblAccountStatus").innerText= "";
						document.all("cmdUpdate").innerText = "Close";
						document.all("cmdNew").style.display = "none";
						document.all("cmdSave").style.display = "none";
						//var BoStatus = document.all("hdnBoStatus").value;
						if(BoStatus == 1002)
						{
							document.all("cmdAuthorize").style.display = "none";
							document.all("cmdReject").style.display = "none";
							document.all("cmdModifyAccount").style.display = "none";
						}
						if(BoStatus == 1151)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							//alert(document.all("cmdUpdate").style.display);
							document.all("cmdUpdate").style.display = "none";
							//alert(document.all("cmdUpdate").style.display);
						}
						if(BoStatus == 1161)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							document.all("cmdUpdate").style.display = "none";
						}
						if(BoStatus == 1152)
						{
							document.all("cmdAuthorize").style.display = "none";
							document.all("cmdReject").style.display = "none";
							document.all("cmdUpdate").style.display = "none";
							document.all("cmdModifyAccount").style.display = "none";
							document.all("cmdSave").style.display = "none";
						}
						disableControls();
					}
					if(OpMode == "SUSPEND" )
					{
						
						document.all("lstAccountStatus").style.visibility = "hidden"; 
						document.all("lblAccountStatus").innerText= "";
						document.all("cmdUpdate").innerText = "Suspend";
						document.all("cmdNew").style.display = "none";
						document.all("cmdSave").style.display = "none";
						//var BoStatus = document.all("hdnBoStatus").value;
						if(BoStatus == 1201)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							//alert(document.all("cmdUpdate").style.display);
							document.all("cmdUpdate").style.display = "none";
							//alert(document.all("cmdUpdate").style.display);
						}
						if(BoStatus == 1211)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							document.all("cmdUpdate").style.display = "none";
						}
						if(BoStatus == 1202)
						{
							document.all("cmdAuthorize").style.display = "none";
							document.all("cmdReject").style.display = "none";
							document.all("cmdUpdate").style.display = "none";
							document.all("cmdModifyAccount").style.display = "none";
							document.all("cmdSave").style.display = "none";
						}
						disableControls();
					}
					else if(OpMode == "RENEW" )
					{
						//document.all("lstAccountStatus").style.visibility = "hidden"; 
						//document.all("lblAccountStatus").innerText= "";
						document.all("cmdUpdate").innerText = "Renew";
						document.all("cmdNew").style.display = "none";
						document.all("cmdSave").style.display = "none";
						
						//disableControls();
						if(BoStatus == 1061 || BoStatus == 1071 )
						{
							enableControlsForRenewalHoEdit();
							document.all("cmdSave").style.display = "inline";
							document.all("cmdSave").innerText = "Edit";
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							//alert(document.all("cmdUpdate").style.display);
							document.all("cmdUpdate").style.display = "none";
							//alert(document.all("cmdUpdate").style.display);
						}
						if(BoStatus == 1051)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							//alert(document.all("cmdUpdate").style.display);
							document.all("cmdUpdate").style.display = "none";
							//alert(document.all("cmdUpdate").style.display);
						}
						if(BoStatus == 1061)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							document.all("cmdUpdate").style.display = "none";
						}
						if(BoStatus == 1002)
						{
							enableControlsForRenewal();
							document.all("cmdAuthorize").style.display = "none";
							document.all("cmdReject").style.display = "none";
							document.all("cmdUpdate").style.display = "inline";
							document.all("cmdModifyAccount").style.display = "none";
						}
						if(BoStatus == 1052)
						{
							document.all("cmdAuthorize").style.display = "none";
							document.all("cmdReject").style.display = "none";
							//alert(document.all("cmdUpdate").style.display);
							document.all("cmdUpdate").style.display = "none";
							document.all("cmdModifyAccount").style.display = "none";
							document.all("cmdSave").style.display = "none";
						}
					}
					else if(OpMode == "REACTIVATE" )
					{
						document.all("lstAccountStatus").style.visibility = "hidden"; 
						document.all("lblAccountStatus").innerText= "";
						document.all("cmdUpdate").innerText = "Reactivate";
						document.all("cmdNew").style.display = "none";
						document.all("cmdSave").style.display = "none";
						//var BoStatus = document.all("hdnBoStatus").value;
						if(BoStatus == 1101)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							//alert(document.all("cmdUpdate").style.display);
							document.all("cmdUpdate").style.display = "none";
							//alert(document.all("cmdUpdate").style.display);
						}
						if(BoStatus == 1111)
						{
							document.all("cmdAuthorize").style.display = "inline";
							document.all("cmdReject").style.display = "inline";
							document.all("cmdUpdate").style.display = "none";
						}
						if(BoStatus == 1102)
						{
							document.all("cmdAuthorize").style.display = "none";
							document.all("cmdReject").style.display = "none";
							document.all("cmdUpdate").style.display = "none";
							document.all("cmdModifyAccount").style.display = "none";
							document.all("cmdSave").style.display = "none";
						}
						DisableControlsForAccountActivation();
					}
					/*else
					{
						document.all("cmdUpdate").innerText = "Update";
					}*/
				}
				catch(e)
				{
				}
				
				if(document.all("lstAccountStatus").style.visibility == "visible")
				{
					document.all("lstAccountStatus").disabled= true;
				}
			}
			function cmdAuthorize_onClick()
			{
				var BranchCode = "";
				BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
			
				var BoStatus = document.all("hdnBoStatus").value.trim()
				//alert("BoStatus:"+BoStatus);
				var SessionUser = "";
				SessionUser =  document.all("hdnSessionUser").value.trim() ; 
				
				var LastModifiedBy= "";
				LastModifiedBy =  document.all("hdnLastModifiedBy").value.trim() ; 
				
				var OpMode = document.all("hdnOpMode").value;
				
				if ( (OpMode == "CLOSURE" && BoStatus == "1161") ||
					 (OpMode == "RENEW" && BoStatus == "1061") ||
					 (OpMode == "REACTIVATE" && BoStatus == "1111") ||
					 (OpMode == "SUSPEND" && BoStatus == "1211") ||
					 (OpMode == "CHANGEOD" && BoStatus == "1011") 
				   ) 
				{
					
					//return false;
					if(BranchCode != "000000" )
					{
						
						alert("Only Head Office's user can do double authorization.");
						//return false;
						retValue = false;
					}
					else
					{
						//alert("SessionUser:"+SessionUser);
						//alert("LastModifiedBy:"+LastModifiedBy);
						
						if(SessionUser == LastModifiedBy)
						{
							alert("Maker and Checker cannot be same");
							//return false;
							retValue = false;
						}
						else
						{
							//return true;
							retValue = true;
						}
					}
				}	
				else
				{
					//alert("else");
					//alert("SessionUser:"+SessionUser);
					//alert("LastModifiedBy:"+LastModifiedBy);
					//alert("SessionUser:"+SessionUser);
					//alert("LastModifiedBy:"+LastModifiedBy);
					if(SessionUser == LastModifiedBy)
					{
						alert("Maker and Checker cannot be same");
						//return false;
						retValue = false;
					}
					else
					{
						//return true;
						retValue = true;
					}
					//return true;
				}
				return retValue;
				
			}
			function cmdDelete_click()
			{
				var retVal;
				retVal=prompt("Do you really want to delete the record, if yes the Enter Reason for Deletion else click on cancel","");
				if(retVal == null || retVal == "")
					return false;
				document.all("hdnAcctDeletionReason").value = retVal;
				return true;
			}
			function cmdReject_click()
			{
				var retVal;
					var BoStatus = document.all("hdnBoStatus").value.trim()
				//alert("BoStatus:"+BoStatus);
				var SessionUser = "";
				SessionUser =  document.all("hdnSessionUser").value.trim() ; 
				
				var LastModifiedBy= "";
				LastModifiedBy =  document.all("hdnLastModifiedBy").value.trim() ; 
				
				var OpMode = document.all("hdnOpMode").value;
					
				if(SessionUser == LastModifiedBy)
				{
					alert("Maker and Checker cannot be same");
					//return false;
					retValue = false;
				}
				else
				{
					//return true;
					retValue = true;
				}
					//return true;
				
				//return retValue;
				if(retValue == true)
				{
					retVal=prompt("Do you really want to Reject the record, if yes the Enter Reason for Rejection else click on cancel","");
					if(retVal == null || retVal=="")
					{
						alert("Rejection reason cannot be blank.")
						return false;
					}	
					document.all("hdnAcctDeletionReason").value = retVal;
					return true;
				}
				else
				{
					return false;
				}	
			}
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();body_onLoad();">
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 2px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><SPAN id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</SPAN>
		</DIV>
		<DIV id="divErrors" style="Z-INDEX: 103; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<FORM id="frmLADSAcctMaster" method="post" runat="server">
				<TABLE id="OuterFrame" width="100%" align="center" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Font-Bold="True" Width="413px" Font-Size="X-Small"
								CssClass="pageTitle">LADS Account Management</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
								size="1" value="1" name="hdnTabNo" runat="server"> <INPUT id="hdnVoucherDtlsValues" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnVoucherDtlsValues" runat="server"> <INPUT id="hdnAcctDeletionReason" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnVoucherDtlsValues" runat="server"><INPUT id="hdnStatusCode" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnVoucherDtlsValues"
								runat="server"><INPUT id="hdnCategory" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnVoucherDtlsValues"
								runat="server"></TD>
					</TR>
					<TR>
						<TD><!----Add the form contents and table here-->
							<TABLE>
								<TR>
									<TD style="HEIGHT: 54px" colSpan="2">
										<TABLE id="Table1" width="100%">
											<TR>
												<TD class="clsTab" id="Td1" style="CURSOR: hand" onclick="fnTabClick(1)" width="50%"><B>Account 
														Entry</B> <input class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="1" type="button"
														size="0">
												</TD>
												<TD class="clsTab" id="Td2" style="CURSOR: hand" onclick="fnTabClick(2)" width="50%"><b>Account 
														Search</b> <input class="inputbutton" style="WIDTH: 0px; HEIGHT: 0px" accessKey="2" type="button"
														size="0">
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD colSpan="2">
										<TABLE id="pnlEntry">
											<TR>
												<TD width="25%">Branch</TD>
												<TD><INPUT class="inputtext" id="txtBranchCode" style="WIDTH: 48px; HEIGHT: 20px" tabIndex="1"
														readOnly type="text" maxLength="6" size="2" name="Text2" runat="server">&nbsp;<INPUT class="inputtext" id="txtBranchName" style="WIDTH: 180px; HEIGHT: 20px" tabIndex="-1"
														readOnly type="text" maxLength="50" size="24" name="txtBranchName" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
														type="button" value="..." name="cmdSearchBranch" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD width="25%"><asp:label id="lblAcctId" runat="server" CssClass="cslmsg" ForeColor="Black" WIDTH="64px" EnableViewState="False">Account ID</asp:label></TD>
												<TD width="25%"><INPUT class="inputtext" id="txtAcctID" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="-1"
														readOnly type="text" maxLength="14" size="12" name="Text2" runat="server">&nbsp;&nbsp;&nbsp;
													<asp:label id="lblAccountStatus" runat="server" CssClass="cslmsg" ForeColor="Black" WIDTH="57px"
														EnableViewState="False">Status</asp:label></TD>
												<TD width="25%"><SELECT id="lstAccountStatus" style="WIDTH: 118px; HEIGHT: 20px" tabIndex="3" name="lstAcctCategory"
														runat="server">
														<option value="0" selected>&nbsp;&nbsp;</option>
														<option value="1">Active</option>
														<option value="2">Suspended</option>
														<option value="3">Closed</option>
														<option value="4">Expired</option>
													</SELECT>
												</TD>
												<TD width="25%">&nbsp;</TD>
											</TR>
											<TR>
												<TD>Account Name</TD>
												<TD><INPUT class="inputtext" id="txtAcctName" onblur="NameTxtOnChange(this);" style="WIDTH: 232px; HEIGHT: 20px"
														tabIndex="2" type="text" maxLength="50" size="33" name="txtAcctName" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														onclick="ShowLadsAcctHelpList(null,null,'txtAcctName','txtFirstHolderName','txtSecondHolderName','txtThirdHolderName');" type="button" runat="server" value="Save">...</BUTTON>&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD>Category</TD>
												<TD colSpan="2"><SELECT id="lstAcctCategory" style="WIDTH: 250px; HEIGHT: 20px" tabIndex="3" name="lstAcctCategory"
														runat="server"></SELECT></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>First Holder</TD>
												<TD><INPUT class="inputtext" id="txtFirstHolderName" onblur="NameTxtOnChange(this);" style="WIDTH: 256px; HEIGHT: 20px"
														tabIndex="4" type="text" maxLength="45" size="37" name="txtFirstHolderName" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD>Dp/Client Id</TD>
												<TD><INPUT class="inputtext" id="txtDPID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="15" type="text"
														maxLength="8" size="5" name="Text2" runat="server"><INPUT class="inputtext" id="txtClientID" style="WIDTH: 64px; HEIGHT: 20px" tabIndex="16"
														type="text" maxLength="8" size="10" name="Text2" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD><INPUT id="chkIsGuarantor" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="17" type="checkbox"
														name="chkIsGuarantor" runat="server">&nbsp;Is Guarantor</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Second Holder</TD>
												<TD><INPUT class="inputtext" id="txtSecondHolderName" onblur="NameTxtOnChange(this);" style="WIDTH: 256px; HEIGHT: 20px"
														tabIndex="5" type="text" maxLength="45" size="44" name="txtSecondHolderName" runat="server"></TD>
												<TD>OD A/C:</TD>
												<TD><INPUT class="inputtext" id="txtODACNo" style="WIDTH: 109px; HEIGHT: 20px" tabIndex="18"
														type="text" maxLength="13" size="12" name="txtODACNo" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD><INPUT id="chkCurrentLimitExportFlag" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="17" type="checkbox"
														name="chkCurrentLimitExportFlag" runat="server">&nbsp;Valuation to be 
													exported to Kapity</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Third Holder</TD>
												<TD><INPUT class="inputtext" id="txtThirdHolderName" onblur="NameTxtOnChange(this);" style="WIDTH: 256px; HEIGHT: 20px"
														tabIndex="6" type="text" maxLength="45" size="44" name="txtThirdHolderName" runat="server"></TD>
												<TD>Client Margin</TD>
												<TD colSpan="2"><INPUT class="inputtext" id="txtClientMargin" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="19"
														type="text" maxLength="9" size="4" name="Text2" runat="server">(%)<FONT color="red">*
													</FONT>Special Margin <INPUT class="inputtext" id="txtSplMargin" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="20"
														type="text" maxLength="9" size="4" name="Text2" runat="server">&nbsp;(%)</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD colSpan="2"><STRONG><STRONG>Correspondence Details</STRONG></STRONG></TD>
												<TD>OD Requested</TD>
												<TD><INPUT class="inputtext" id="txtReqOD" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="21"
														type="text" maxLength="9" size="13" name="Text2" runat="server">(Rs.)&nbsp;<FONT color="red">*</FONT></TD>
												<TD>Requested By Client
												</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Address</TD>
												<TD><INPUT class="inputtext" id="txtAddress1" style="WIDTH: 256px; HEIGHT: 20px" tabIndex="7"
														type="text" maxLength="50" size="44" name="txtAddress1" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD><STRONG>Details</STRONG></TD>
												<TD><STRONG>Branch Proposed</STRONG></TD>
												<TD><STRONG>HO Sanctioned</STRONG></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD><INPUT class="inputtext" id="txtAddress2" style="WIDTH: 256px; HEIGHT: 20px" tabIndex="8"
														type="text" maxLength="50" size="44" name="txtAddress2" runat="server"></TD>
												<TD>OD Limit
												</TD>
												<TD><INPUT class="inputtext" id="txtBranchPropODLimit" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="22"
														type="text" maxLength="9" size="10" name="txtBranchPropODLimit" runat="server">(Rs.)&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD><INPUT class="inputtext" id="txtHOSanctionedODLimit" style="WIDTH: 96px; HEIGHT: 20px"
														tabIndex="23" type="text" maxLength="9" size="10" name="txtHOSanctionedODLimit" runat="server">(Rs.)</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 25px"></TD>
												<TD style="HEIGHT: 25px"><INPUT class="inputtext" id="txtAddress3" style="WIDTH: 256px; HEIGHT: 20px" tabIndex="9"
														type="text" maxLength="50" size="44" name="txtAddress3" runat="server"></TD>
												<TD style="HEIGHT: 25px">Interest</TD>
												<TD style="HEIGHT: 25px"><INPUT class="inputtext" id="txtBranchPropInterest" style="WIDTH: 96px; HEIGHT: 20px" tabIndex="24"
														type="text" maxLength="8" size="10" name="txtBranchPropInterest" runat="server">(%)&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
												<TD style="HEIGHT: 25px"><INPUT class="inputtext" id="txtHOSanctionedInterest" style="WIDTH: 96px; HEIGHT: 20px"
														tabIndex="25" type="text" maxLength="8" size="10" name="txtHOSanctionedInterest" runat="server">(%)</TD>
												<TD style="HEIGHT: 25px"></TD>
											</TR>
											<TR>
												<TD>City</TD>
												<TD><INPUT class="inputtext" id="txtCity" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="10"
														type="text" maxLength="50" size="17" name="Text2" runat="server"><FONT color="red">*
													</FONT>Pin <INPUT class="inputtext" id="txtPin" style="WIDTH: 89px; HEIGHT: 20px" tabIndex="11" type="text"
														maxLength="6" size="10" name="Text2" runat="server"><FONT color="red">*</FONT>&nbsp;</TD>
												<TD>Limit Date&nbsp;</TD>
												<TD><INPUT class="inputtext" id="txtBranchProposedLimitDate" style="WIDTH: 96px; HEIGHT: 20px"
														tabIndex="26" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtBranchProposedLimitDate"
														runat="server">&nbsp;</TD>
												<TD><INPUT class="inputtext" id="txtHOSanctionedLimitDate" style="WIDTH: 96px; HEIGHT: 20px"
														tabIndex="27" type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtHOSanctionedLimitDate"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD>Phone No.</TD>
												<TD><INPUT class="inputtext" id="txtPhoneNo" style="WIDTH: 136px; HEIGHT: 20px" tabIndex="12"
														type="text" maxLength="50" size="16" name="Text2" runat="server">&nbsp; Fax<INPUT class="inputtext" id="txtFaxNo" style="WIDTH: 89px; HEIGHT: 20px" tabIndex="13"
														type="text" maxLength="50" size="9" name="Text2" runat="server"></TD>
												<TD>Current Limit</TD>
												<TD><INPUT class="inputtext" id="txtCurrentLimit" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="-1"
														readOnly type="text" maxLength="9" size="13" name="txtCurrentLimit" runat="server">(Rs.)</TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px">Email Id</TD>
												<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="txtEmailID" style="WIDTH: 256px; HEIGHT: 20px" tabIndex="14"
														type="text" maxLength="50" size="44" name="Text2" runat="server"></TD>
												<TD style="HEIGHT: 20px">Outstanding</TD>
												<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="txtOutstandingLimit" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="-1"
														readOnly type="text" maxLength="9" size="13" name="txtOutstandingLimit" runat="server">(Rs.)</TD>
												<TD style="HEIGHT: 20px"></TD>
												<TD style="HEIGHT: 20px"></TD>
											</TR>
											<TR>
												<TD class="clsTabSelected" style="HEIGHT: 14px" align="left" colSpan="2"><span id="spnFootNote"></span></TD>
												<TD class="clsTabSelected" style="HEIGHT: 14px" align="right" colSpan="3"><INPUT class="inputbutton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return cmdReject_click();" tabIndex="28" type="submit" value="Reject" name="cmdReject" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdAuthorize" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return cmdAuthorize_onClick();" tabIndex="28" type="submit" value="Authorize" name="cmdAuthorize" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdModifyAccount" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return ValidateEntry();" type="submit" value="Modify" name="cmdModifyAccount" runat="server" DESIGNTIMEDRAGDROP="1138">&nbsp;<INPUT class="inputbutton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="ClearDetails();cmdNew_Click();" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdAuthoOD" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" onclick="return cmdRelease_onClick();" tabIndex="28" type="submit" value="Release" name="cmdAuthoOD" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdRelease" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" onclick="return cmdRelease_onClick();" tabIndex="28" type="submit" value="Release" name="cmdRelease" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return ValidateEntry();" tabIndex="28" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" onclick="return ValidateEntry();" tabIndex="29" type="submit" value="Update" name="cmdSave" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" onclick="return cmdDelete_click()" tabIndex="30" type="submit" value="Delete" name="cmdDelete" runat="server"></TD>
												<TD style="HEIGHT: 14px"></TD>
											</TR>
											<TR>
												<TD align="left" colSpan="4"><span id="spnEntryByOn"></span></TD>
												<TD><INPUT id="hdnEntryBy" style="WIDTH: 16px; HEIGHT: 10px" type="hidden" size="1" name="hdnEntryBy"
														runat="server"><INPUT id="hdnDpId" style="WIDTH: 16px; HEIGHT: 10px" type="hidden" size="1" name="hdnDpId"
														runat="server"><INPUT id="hdnChangeRequetNo" style="WIDTH: 16px; HEIGHT: 10px" type="hidden" size="1"
														name="hdnChangeRequetNo" runat="server"><INPUT id="hdnSessionUser" style="WIDTH: 16px; HEIGHT: 10px" type="hidden" size="1" name="hdnSessionUser"
														runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD align="left" colSpan="4"><span id="spnLastModifiedByOn"></span></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD align="left" colSpan="4"><span id="spnAuthorizedByOn"></span></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD align="left" colSpan="4"><span id="spnAuthorized2ByOn"></span></TD>
												<TD></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD align="left" colSpan="4"><span id="spnRejectedByOn"></span></TD>
												<TD></TD>
												<TD></TD>
											</TR>
										</TABLE>
									</TD>
								<TR>
									<TD align="left" colSpan="2">
										<TABLE id="pnlSearch" style="WIDTH: 100%">
											<tr>
												<td>
													<TABLE style="WIDTH: 100%">
														<TR>
															<TD>Branch</TD>
															<TD><INPUT class="inputtext" id="txtSearchBranch" style="WIDTH: 100px; HEIGHT: 20px" type="text"
																	maxLength="8" size="18" name="Text2" runat="server"></TD>
															<TD>LADS Acct ID From</TD>
															<TD><INPUT class="inputtext" id="txtSearchLADSAcctIDFrom" style="WIDTH: 52px; HEIGHT: 20px"
																	type="text" maxLength="14" onchange="CopyTo(this.value,'txtSearchLADSAcctIDTo');" size="3"
																	name="txtSearchLADSAcctIDFrom" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLADSAcctIDFrom1" style="WIDTH: 55px; HEIGHT: 20px"
																	type="text" maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLADSAcctIDTo1');document.all('txtSearchLADSAcctIDTo1').focus();"
																	size="3" name="txtSearchLADSAcctIDFrom1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchFAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSearchLADSAcctIDFrom','txtSearchLADSAcctIDFrom1',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON> To <INPUT class="inputtext" id="txtSearchLADSAcctIDTo" style="WIDTH: 52px; HEIGHT: 20px" type="text"
																	maxLength="14" size="2" name="txtSearchLADSAcctIDTo" runat="server">&nbsp;<INPUT class="inputtext" id="txtSearchLADSAcctIDTo1" style="WIDTH: 55px; HEIGHT: 20px"
																	type="text" maxLength="7" onchange="addZerosToLeft(this);CopyTo(this.value,'txtSearchLADSAcctIDTo1');" size="3" name="txtSearchLADSAcctIDTo1" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchTAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSearchLADSAcctIDTo','txtSearchLADSAcctIDTo1',null,null,null,null);"
																	type="button" runat="server" value="Save">...</BUTTON></TD>
														</TR>
														<TR>
															<TD>DP ID</TD>
															<TD><INPUT class="inputtext" id="txtSearchDPID" style="WIDTH: 100px; HEIGHT: 20px" type="text"
																	maxLength="8" size="18" name="Text2" runat="server"></TD>
															<TD style="WIDTH: 112px; HEIGHT: 23px">Client ID From</TD>
															<TD><INPUT class="inputtext" id="txtSearchClientIDFrom" style="WIDTH: 111px; HEIGHT: 20px"
																	type="text" maxLength="8" size="19" name="Text2" runat="server"> To <INPUT class="inputtext" id="txtSearchClientIDTo" style="WIDTH: 111px; HEIGHT: 20px" type="text"
																	maxLength="8" size="18" name="Text2" runat="server"></TD>
														</TR>
														<TR>
															<TD>Account Name</TD>
															<TD><INPUT class="inputtext" id="txtSearchAcctName" style="WIDTH: 195px; HEIGHT: 20px" type="text"
																	maxLength="50" size="27" name="Text2" runat="server"></TD>
															<TD>Entry On From</TD>
															<TD><INPUT class="inputtext" id="txtSearchEntryOnFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																	maxLength="10" size="8" value="dd/mm/yyyy" name="txtSearchEntryOnFrom" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
																To <INPUT class="inputtext" id="txtSearchEntryOnTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
																	maxLength="10" size="18" value="dd/mm/yyyy" name="txtSearchEntryOnTo" runat="server"></TD>
														</TR>
														<TR>
															<TD>Status</TD>
															<TD><SELECT id="lstSearchStatus" style="WIDTH: 198px; HEIGHT: 20px" name="lstClientType" runat="server"></SELECT></TD>
															<TD>Outstanding From</TD>
															<TD><INPUT class="inputtext" id="txtSearchOutstandingFrom" style="WIDTH: 111px; HEIGHT: 20px"
																	type="text" maxLength="8" size="19" name="Text2" runat="server"> To <INPUT class="inputtext" id="txtSearchOutstandingTo" style="WIDTH: 111px; HEIGHT: 20px"
																	type="text" maxLength="8" size="18" name="Text2" runat="server"></TD>
														</TR>
														<TR>
															<TD>OD Bank Account
															</TD>
															<TD><INPUT class="inputtext" id="txtSearchODBankAC" style="WIDTH: 100px; HEIGHT: 20px" type="text"
																	maxLength="13" size="18" name="Text2" runat="server"></TD>
															<TD>Current Limit From</TD>
															<TD><INPUT class="inputtext" id="txtSearchCurrentLimitFrom" style="WIDTH: 111px; HEIGHT: 20px"
																	type="text" maxLength="8" size="19" name="Text2" runat="server"> To <INPUT class="inputtext" id="txtSearchCurrentLimitTo" style="WIDTH: 111px; HEIGHT: 20px"
																	type="text" maxLength="8" size="18" name="Text2" runat="server"></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD><INPUT id="hdnSearchLADSAcctIDFrom" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1"
																	name="hdnLastModifiedBy" runat="server"></TD>
															<TD><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnCurrentPage"
																	runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 12px" type="hidden" size="1" name="hdnTotalPage"
																	runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 8px" type="hidden" size="1" name="Hidden1"
																	runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnBoStatus"
																	runat="server"><INPUT id="hdnOpMode" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1" name="hdnOpMode"
																	runat="server"><INPUT id="hdnLastModifiedBy" style="WIDTH: 16px; HEIGHT: 15px" type="hidden" size="1"
																	name="hdnLastModifiedBy" runat="server"></TD>
															<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
																	onclick="return ValidateFilter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
																	onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server">
															</TD>
														</TR>
													</TABLE>
												</td>
											</tr>
											<tr>
												<td><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<" name="cmdFirst" runat="server">
													<asp:label id="lblPageDetails" runat="server" Width="124px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">>" name="cmdLast" runat="server">
													<asp:label id="lblTotalRecords" runat="server" Width="164px"></asp:label></td>
											</tr>
											<tr>
												<td><asp:xml id="XmlLADSAccountMaster" runat="server" TransformSource="css/AcctMasterList.xslt"></asp:xml></td>
											</tr>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2"></TD>
								</TR>
					</TR>
				</TABLE>
				</TD></TR></TABLE>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
			</FORM>
		</DIV>
	</BODY>
</HTML>

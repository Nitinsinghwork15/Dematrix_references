<%@ Page language="c#" Codebehind="AccountTransmissionInstruction.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.AccountTransmissionInstruction" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Account Transmission Instruction</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var strAccoutTransmissionClient; 		
		function chkAccountClosure_Ojnclick ()
		{
		
		if(document.getElementById("lstType").value == "AC")
		{
					
				if(document.getElementById("chkAccountClosure").checked==false)
					{
						document.getElementById("chkAccountClosure").checked=true;
						alert("Account Closure flag is mandatory for 'Transmission– Account Transfer(AC)'");
					}
					
		}
			
		if(strAccoutTransmissionClient == "Y")
		{
			if(document.getElementById("lstType").value == "AC")
			{
					document.getElementById("txtSlipSeries").value = "CL";
					document.getElementById("txtSlipNo").value = '9999999999';
					document.getElementById("txtSlipSeries").readOnly = true;
					document.getElementById("txtSlipNo").readOnly = true;
					
			}
			else if(document.getElementById("lstType").value == "TS" ||
					document.getElementById("lstType").value == "TN" ||
					document.getElementById("lstType").value == "TC")
			{
			   
			    document.getElementById("txtSlipSeries").value = "TR";
			    document.getElementById("txtSlipNo").value = '9999999999';
					document.getElementById("txtSlipSeries").readOnly = true;
					document.getElementById("txtSlipNo").readOnly = true;
					
			}
		
			else
			{
					document.getElementById("txtSlipSeries").value = "";
					document.getElementById("txtSlipNo").value = '';
			}
		}
			else if(strAccoutTransmissionClient == "N" )
			{
					document.getElementById("txtSlipSeries").value = "";
					document.getElementById("txtSlipNo").value = '';
			}
		}
		function getSignatureClientId()
		{
			return document.all("txtSourceClientId").value;
		}
		
		function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
			
				if (e.name == "txtSourceClientId" || e.name == "txtTargetClientId" ||
					e.name == "txtToClientId" || e.name == "txtSlipNo")
				{
							e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}				
				if (e.name == "txtSourceClientName" || e.name == "txtSecondHolderName" || 
                    e.name == "txtThirdHolderName" || e.name == "txtFourthHolderName" || e.name == "txtFifthHolderName" || e.name == "txtSixthHolderName" ||
                    e.name == "txtSeventhHolderName" || e.name == "txtEighthHolderName" || e.name == "txtNinthHolderName" || e.name == "txtTenthHolderName" || e.name == "txtSlipSeries" )
				{
							e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				if(e.name == "txtDPId")
				{
				e.onkeypress = new Function ("eventHandler('STRING1')") ;
				}
                if (e.name == "txtBusinessDate" || e.name == "txtExecutionDate" || e.name =="txtDocumentRecivedDate")
				{
						e.onkeydown = new Function("date_onkeydown();");	
				}
			}      
			return true ;
		}

		// Clear Details
            function ClearDetails()
            {
              

			document.all("txtSourceClientId").value = "";
			document.all("txtSourceClientName").value = "";
			document.all("txtSecondHolderName").value = "";
            document.all("txtThirdHolderName").value = "";

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.all("txtFourthHolderName").value = "";
            document.all("txtFifthHolderName").value = "";
            document.all("txtSixthHolderName").value = "";
            document.all("txtSeventhHolderName").value = "";
            document.all("txtEighthHolderName").value = "";
            document.all("txtNinthHolderName").value = "";
            document.all("txtTenthHolderName").value = "";
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

			document.all("txtNSDLClientName").value = "";
			document.all("txtNSDLDPName").value = "";
			document.all("txtSlipSeries").value = "";
			document.all("txtSlipNo").value = "";
			document.all("txtTargetClientId").value = "";
			document.all("txtDPId").value = "IN";
			document.all("txtToClientId").value = "";					
			document.all("txtRemarks").value = "";
			document.all("txtInstPurpose").value = ""; 
			document.all("txtInstConsideration").value = "";  		
			document.all("lstType").value	=	"0";
			document.all("chkAccountClosure").checked = false;
			document.all("chkDemiseFlagHolder1").checked = false;
			document.all("chkDemiseFlagHolder2").checked = false;
            document.all("chkDemiseFlagHolder3").checked = false;

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.all("chkDemiseFlagHolder4").checked = false;
            document.all("chkDemiseFlagHolder5").checked = false;
            document.all("chkDemiseFlagHolder6").checked = false;
            document.all("chkDemiseFlagHolder7").checked = false;
            document.all("chkDemiseFlagHolder8").checked = false;
            document.all("chkDemiseFlagHolder9").checked = false;
            document.all("chkDemiseFlagHolder10").checked = false;
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("divErrors").innerHTML="";
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			document.all("trXmlTransmissionSecurityDetails").style.display="none";
			
			document.getElementById("chkDPBillable").checked = false;
			document.getElementById("chkNSDLBillable").checked = false;	
			document.getElementById("cmdFirst").style.display="none";	
			document.getElementById("CmdPrev").style.display="none";
			document.getElementById("cmdNext").style.display="none";
            document.getElementById("cmdLast").style.display = "none";
            document.getElementById("cmdSave").style.display = "inline";
			document.all("lblPageDetails").innerText = "";
            document.all("lblTotalRecords").innerText = "";	
            //cleare nominee  field
            document.all("txtSharepercentNominee1").value = "";
            document.all("txtDpIdNominee2").value = "IN";
            document.all("txtTargetClientIdNominee2").value = "";
            document.all("txtCDSLClientIdNominee2").value = "";
            document.all("txtSharepercentNominee2").value = "";
            document.all("txtDPIdNominee3").value = "IN";
            document.all("txtTargetClientIdNominee3").value = "";
            document.all("txtCDSLClientIdNominee3").value = "";
            document.all("txtSharepercentNominee3").value = "";
            document.getElementById("optNSDLNominee2").checked = true;
            document.getElementById("optNSDLNominee3").checked = true;
            
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.all("txtDpIdNominee4").value = "IN";
            document.all("txtTargetClientIdNominee4").value = "";
            document.all("txtCDSLClientIdNominee4").value = "";
            document.all("txtSharepercentNominee4").value = "";

            document.all("txtDpIdNominee5").value = "IN";
            document.all("txtTargetClientIdNominee5").value = "";
            document.all("txtCDSLClientIdNominee5").value = "";
            document.all("txtSharepercentNominee5").value = "";

            document.all("txtDpIdNominee6").value = "IN";
            document.all("txtTargetClientIdNominee6").value = "";
            document.all("txtCDSLClientIdNominee6").value = "";
            document.all("txtSharepercentNominee6").value = "";

            document.all("txtDpIdNominee7").value = "IN";
            document.all("txtTargetClientIdNominee7").value = "";
            document.all("txtCDSLClientIdNominee7").value = "";
            document.all("txtSharepercentNominee7").value = "";

            document.all("txtDpIdNominee8").value = "IN";
            document.all("txtTargetClientIdNominee8").value = "";
            document.all("txtCDSLClientIdNominee8").value = "";
            document.all("txtSharepercentNominee8").value = "";

            document.all("txtDpIdNominee9").value = "IN";
            document.all("txtTargetClientIdNominee9").value = "";
            document.all("txtCDSLClientIdNominee9").value = "";
            document.all("txtSharepercentNominee9").value = "";

            document.all("txtDpIdNominee10").value = "IN";
            document.all("txtTargetClientIdNominee10").value = "";
            document.all("txtCDSLClientIdNominee10").value = "";
            document.all("txtSharepercentNominee10").value = "";

            document.getElementById("optNSDLNominee4").checked = true;
            document.getElementById("optNSDLNominee5").checked = true;
            document.getElementById("optNSDLNominee6").checked = true;
            document.getElementById("optNSDLNominee7").checked = true;
            document.getElementById("optNSDLNominee8").checked = true;
            document.getElementById("optNSDLNominee9").checked = true;
            document.getElementById("optNSDLNominee10").checked = true;

            // ========================================================================
            // RESET NOMINEE DROPDOWN TO 1
            // ========================================================================
            var ddlNominee = document.getElementById('<%= ddlNominee.ClientID %>');
            if (ddlNominee) {
                ddlNominee.value = "1";             
            }

            // ========================================================================
            // DIRECTLY HIDE NOMINEE2-10 SECTIONS 
            // ========================================================================

            // Show Nominee1
            if (document.getElementById("trNominee1"))
                document.getElementById("trNominee1").style.display = "";

            // Hide Nominee2-10
            if (document.getElementById("trNominee2"))
                document.getElementById("trNominee2").style.display = "none";
            if (document.getElementById("trNominee3"))
                document.getElementById("trNominee3").style.display = "none";
            if (document.getElementById("trNominee4"))
                document.getElementById("trNominee4").style.display = "none";
            if (document.getElementById("trNominee5"))
                document.getElementById("trNominee5").style.display = "none";
            if (document.getElementById("trNominee6"))
                document.getElementById("trNominee6").style.display = "none";
            if (document.getElementById("trNominee7"))
                document.getElementById("trNominee7").style.display = "none";
            if (document.getElementById("trNominee8"))
                document.getElementById("trNominee8").style.display = "none";
            if (document.getElementById("trNominee9"))
                document.getElementById("trNominee9").style.display = "none";
            if (document.getElementById("trNominee10"))
                document.getElementById("trNominee10").style.display = "none";

             // ========================================================================

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
			//
			var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
			var length =  chkBoxes.length;					
			for (var i=0 ;i<length; i++)    
			{			 	
				chkBoxes[i].checked = false;				
            }	


            //Name -: Nauman shaikh| 09 / 09 / 2025 | CIRCULAR - 109 
            document.all("txtDelayReforTraProces").value = "";
		}
		
		function chkDPBillable_OnClick()
		{
			if(document.all("chkDPBillable").checked)
			{
				document.all("chkNSDLBillable").checked = false;
			}			
		}
		
		function chkNSDLBillable_OnClick()
		{
			if(document.all("chkDPBillable").checked)
			{
				document.all("chkDPBillable").checked = false;
			}			
		}
		// Search Client.
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 

			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtSourceClientId").value		= retVal.ClientId;
            document.all("txtSourceClientName").value = retVal.FirstHolderName;
            document.all("txtSecondHolderName").value = retVal.SecondHolderName; 
            document.all("txtThirdHolderName").value = retVal.ThirdHolderName; 

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.all("txtFourthHolderName").value = retVal.FourthHolderName;
            document.all("txtFifthHolderName").value = retVal.FifthHolderName;
            document.all("txtSixthHolderName").value = retVal.SixthHolderName;
            document.all("txtSeventhHolderName").value = retVal.SeventhHolderName;
            document.all("txtEighthHolderName").value = retVal.EighthHolderName;
            document.all("txtNinthHolderName").value = retVal.NinthHolderName;
            document.all("txtTenthHolderName").value = retVal.TenthHolderName;
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

            document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");
           /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.getElementById("chkDemiseFlagHolder4").disabled = (document.getElementById("txtFourthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder5").disabled = (document.getElementById("txtFifthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder6").disabled = (document.getElementById("txtSixthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder7").disabled = (document.getElementById("txtSeventhHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder8").disabled = (document.getElementById("txtEighthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder9").disabled = (document.getElementById("txtNinthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder10").disabled = (document.getElementById("txtTenthHolderName").value.trim() == "");
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
		}
		// Search Target Client.
		function cmdSearchTargetClient_Onclick()
		{
			var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;

			if(document.all("txtDPId").value!= HouseDPID)
			{
				alert("Client Search is Allowed  only for House Dp ID");
				return;
			}

			var retVal; 
			var oArg = new Object();
				oArg.AcctType="NonCM";

			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal != null)
			{
				document.all("txtTargetClientId").value=retVal.ClientId;
				document.all("txtNSDLClientName").value=retVal.FirstHolderName;				
			}
		}

		// function To open Instruction Purpose Help List
		function cmdSearchInstPurpose_Onclick()
		{
			var retVal; 
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			retVal = window.showModalDialog("FrameInstPurposeHelpList.htm",oArg); 
			if(retVal != null)
			{			
				document.all("txtInstPurpose").value = retVal.sInstReason;
			}			
			return;
		}
		//Helplist for DPID
		function cmdSearchDPId_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("FrameDPIdHelpList.htm"); 
			if(retVal != null)
			{
 				document.all("txtDPId").value=retVal.DPId ;
				document.all("txtNSDLDPName").value=retVal.DPName;
			}
		}
		function optNSDL_OnChange(DPType)
		{
			if(DPType == "NSDL")
			{				
				document.all("trNSDLClient").style.display = "inline";
				document.all("trNSDLDP").style.display = "inline";
				document.all("txtDPId").value="IN";
				document.all("txtTargetClientId").value="";
				document.all("txtNSDLClientName").value="";
                document.all("trCDSLClient").style.display = "none";
                document.all("txtToClientId").value = "";
			}
			if(DPType == "CDSL")
			{
				document.all("trNSDLClient").style.display = "none";
				document.all("trNSDLDP").style.display = "none";
				document.all("trCDSLClient").style.display = "inline";
				document.all("txtDPId").value="";
				document.all("txtNSDLClientName").value="";
                document.all("txtNSDLDPName").value = "";
                
            }
            if (DPType == "NSDLNominee2")
            {
                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";

                document.all("txtCDSLClientIdNominee2").value = "";
                document.all("txtDpIdNominee2").value = "IN";
                //document.all("txtNSDLClientNameNominee2").value = "";
            }
            if (DPType == "CDSLNominee2")
            {
                document.all("trNSDLDPNOMINEE2").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";

                document.all("txtDpIdNominee2").value = "IN";
                document.all("txtDpIdNominee2").value = "";
                document.all("txtTargetClientIdNominee2").value = "";

                document.all("txtNSDLDPNameNominee2").value = "";
                document.all("txtNSDLClientNameNominee2").value = "";
            }
            
            if (DPType == "NSDLNominee3") {
                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                document.all("txtDPIdNominee3").value = "IN";
                document.all("txtCDSLClientIdNominee3").value = "";
                //document.all("txtNSDLClientNameNominee2").value = "";
            }
            if (DPType == "CDSLNominee3") {
                document.all("trNSDLDPNOMINEE3").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";


                document.all("txtDPIdNominee3").value = "IN";
                document.all("txtTargetClientIdNominee3").value = "";
                document.all("txtNSDLDPNameNominee3").value = "";
                document.all("txtNSDLClientNameNominee3").value = "";
                //document.all("txtCDSLClientIdNominee2").value = "";
                //document.all("txtNSDLClientNameNominee2").value = "";

            }

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            if (DPType == "NSDLNominee4") {
                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                document.all("txtDPIdNominee4").value = "IN";
                document.all("txtCDSLClientIdNominee4").value = "";
            }
            if (DPType == "CDSLNominee4") {
                document.all("trNSDLDPNOMINEE4").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                document.all("txtDPIdNominee4").value = "IN";
                document.all("txtTargetClientIdNominee4").value = "";
                document.all("txtNSDLDPNameNominee4").value = "";
                document.all("txtNSDLClientNameNominee4").value = "";
            }

            if (DPType == "NSDLNominee5") {
                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                document.all("txtDPIdNominee5").value = "IN";
                document.all("txtCDSLClientIdNominee5").value = "";
            }
            if (DPType == "CDSLNominee5") {
                document.all("trNSDLDPNOMINEE5").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                document.all("txtDPIdNominee5").value = "IN";
                document.all("txtTargetClientIdNominee5").value = "";
                document.all("txtNSDLDPNameNominee5").value = "";
                document.all("txtNSDLClientNameNominee5").value = "";
            }

            if (DPType == "NSDLNominee6") {
                document.all("trNSDLDPNOMINEE6").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE6").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE6").style.display = "none";
                document.all("txtDPIdNominee6").value = "IN";
                document.all("txtCDSLClientIdNominee6").value = "";
            }
            if (DPType == "CDSLNominee6") {
                document.all("trNSDLDPNOMINEE6").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE6").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE6").style.display = "inline";
                document.all("txtDPIdNominee6").value = "IN";
                document.all("txtTargetClientIdNominee6").value = "";
                document.all("txtNSDLDPNameNominee6").value = "";
                document.all("txtNSDLClientNameNominee6").value = "";
            }

            if (DPType == "NSDLNominee7") {
                document.all("trNSDLDPNOMINEE7").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE7").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE7").style.display = "none";
                document.all("txtDPIdNominee7").value = "IN";
                document.all("txtCDSLClientIdNominee7").value = "";
            }
            if (DPType == "CDSLNominee7") {
                document.all("trNSDLDPNOMINEE7").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE7").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE7").style.display = "inline";
                document.all("txtDPIdNominee7").value = "IN";
                document.all("txtTargetClientIdNominee7").value = "";
                document.all("txtNSDLDPNameNominee7").value = "";
                document.all("txtNSDLClientNameNominee7").value = "";
            }

            if (DPType == "NSDLNominee8") {
                document.all("trNSDLDPNOMINEE8").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE8").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE8").style.display = "none";
                document.all("txtDPIdNominee8").value = "IN";
                document.all("txtCDSLClientIdNominee8").value = "";
            }
            if (DPType == "CDSLNominee8") {
                document.all("trNSDLDPNOMINEE8").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE8").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE8").style.display = "inline";
                document.all("txtDPIdNominee8").value = "IN";
                document.all("txtTargetClientIdNominee8").value = "";
                document.all("txtNSDLDPNameNominee8").value = "";
                document.all("txtNSDLClientNameNominee8").value = "";
            }

            if (DPType == "NSDLNominee9") {
                document.all("trNSDLDPNOMINEE9").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE9").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE9").style.display = "none";
                document.all("txtDPIdNominee9").value = "IN";
                document.all("txtCDSLClientIdNominee9").value = "";
            }
            if (DPType == "CDSLNominee9") {
                document.all("trNSDLDPNOMINEE9").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE9").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE9").style.display = "inline";
                document.all("txtDPIdNominee9").value = "IN";
                document.all("txtTargetClientIdNominee9").value = "";
                document.all("txtNSDLDPNameNominee9").value = "";
                document.all("txtNSDLClientNameNominee9").value = "";
            }

            if (DPType == "NSDLNominee10") {
                document.all("trNSDLDPNOMINEE10").style.display = "inline";
                document.all("trNSDLclientidDPNOMINEE10").style.display = "inline";
                document.all("trCDSLclientidDPNOMINEE10").style.display = "none";
                document.all("txtDPIdNominee10").value = "IN";
                document.all("txtCDSLClientIdNominee10").value = "";
            }
            if (DPType == "CDSLNominee10") {
                document.all("trNSDLDPNOMINEE10").style.display = "none";
                document.all("trNSDLclientidDPNOMINEE10").style.display = "none";
                document.all("trCDSLclientidDPNOMINEE10").style.display = "inline";
                document.all("txtDPIdNominee10").value = "IN";
                document.all("txtTargetClientIdNominee10").value = "";
                document.all("txtNSDLDPNameNominee10").value = "";
                document.all("txtNSDLClientNameNominee10").value = "";
            }
           /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/


		}

            //added for show nominee details to be filled on the basis of type
            function ShowNominee(mode)
            {
                
                if (document.getElementById("lstType").value == "TN" || document.getElementById("lstType").value == "TC")
                {

                    document.all("trTotalnominee").style.display = "inline";
                    
                    Shownumnerofnominee(mode);
                    
                }
                else
                {

                    document.all("ddlNominee").value = "1";
                    document.all("trTotalnominee").style.display = "none";
                    document.all("lblNominee1").style.display = "none";
                    document.all("trNominee2").style.display = "none";
                    document.all("trNominee3").style.display = "none";
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                    document.all("trNominee4").style.display = "none";
                    document.all("trNominee5").style.display = "none";
                    document.all("trNominee6").style.display = "none";
                    document.all("trNominee7").style.display = "none";
                    document.all("trNominee8").style.display = "none";
                    document.all("trNominee9").style.display = "none";
                    document.all("trNominee10").style.display = "none";
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

                    document.all("trFirstNominee").style.display = "none";

                    document.all("txtDpIdNominee2").value = "";
                    document.all("optNSDLNominee2").checked = false;
                    document.all("optCDSLNOMINEE2").checked = false;
                    document.all("txtTargetClientIdNominee2").value = "";
                    document.all("txtCDSLClientIdNominee2").value = "";
                    document.all("txtSharepercentNominee2").value = "";

                    document.all("optNSDLNominee3").checked= false;
                    document.all("optCDSLNominee3").checked = false;
                    document.all("txtDPIdNominee3").value = "";
                    document.all("txtTargetClientIdNominee3").value = "";
                    document.all("txtCDSLClientIdNominee3").value = "";
                    document.all("txtSharepercentNominee3").value = "";

                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                    document.all("optNSDLNominee4").checked = false;
                    document.all("optCDSLNominee4").checked = false;
                    document.all("txtDPIdNominee4").value = "";
                    document.all("txtTargetClientIdNominee4").value = "";
                    document.all("txtCDSLClientIdNominee4").value = "";
                    document.all("txtSharepercentNominee4").value = "";

                    document.all("optNSDLNominee5").checked = false;
                    document.all("optCDSLNominee5").checked = false;
                    document.all("txtDPIdNominee5").value = "";
                    document.all("txtTargetClientIdNominee5").value = "";
                    document.all("txtCDSLClientIdNominee5").value = "";
                    document.all("txtSharepercentNominee5").value = "";

                    document.all("optNSDLNominee6").checked = false;
                    document.all("optCDSLNominee6").checked = false;
                    document.all("txtDPIdNominee6").value = "";
                    document.all("txtTargetClientIdNominee6").value = "";
                    document.all("txtCDSLClientIdNominee6").value = "";
                    document.all("txtSharepercentNominee6").value = "";

                    document.all("optNSDLNominee7").checked = false;
                    document.all("optCDSLNominee7").checked = false;
                    document.all("txtDPIdNominee7").value = "";
                    document.all("txtTargetClientIdNominee7").value = "";
                    document.all("txtCDSLClientIdNominee7").value = "";
                    document.all("txtSharepercentNominee7").value = "";

                    document.all("optNSDLNominee8").checked = false;
                    document.all("optCDSLNominee8").checked = false;
                    document.all("txtDPIdNominee8").value = "";
                    document.all("txtTargetClientIdNominee8").value = "";
                    document.all("txtCDSLClientIdNominee8").value = "";
                    document.all("txtSharepercentNominee8").value = "";

                    document.all("optNSDLNominee9").checked = false;
                    document.all("optCDSLNominee9").checked = false;
                    document.all("txtDPIdNominee9").value = "";
                    document.all("txtTargetClientIdNominee9").value = "";
                    document.all("txtCDSLClientIdNominee9").value = "";
                    document.all("txtSharepercentNominee9").value = "";

                    document.all("optNSDLNominee10").checked = false;
                    document.all("optCDSLNominee10").checked = false;
                    document.all("txtDPIdNominee10").value = "";
                    document.all("txtTargetClientIdNominee10").value = "";
                    document.all("txtCDSLClientIdNominee10").value = "";
                    document.all("txtSharepercentNominee10").value = "";
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

                }
                
            }
            //
            //added for showing no of nominee
            function Shownumnerofnominee(mode)
            {debugger
                if (document.getElementById("hdnNOOFNOMINEE").value != document.getElementById("ddlNominee").value && document.getElementById("hdnRequestMode").value == "MODIFY")
                {

                    if (document.getElementById("ddlNominee").value == "4" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee4").checked = true;
                    }    
                    /*
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start-- NEED TO CHECK
                    if (document.getElementById("ddlNominee").value == "4" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee4").checked = true;
                    }
                    if (document.getElementById("ddlNominee").value == "5" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee5").checked = true;
                    }
                    if (document.getElementById("ddlNominee").value == "6" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee6").checked = true;
                    }
                    if (document.getElementById("ddlNominee").value == "7" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee7").checked = true;
                    }
                    if (document.getElementById("ddlNominee").value == "8" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee8").checked = true;
                    }
                    if (document.getElementById("ddlNominee").value == "9" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee9").checked = true;
                    }
                    if (document.getElementById("ddlNominee").value == "10" && (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                        document.getElementById("optNSDLNominee10").checked = true;
                    } 
                     /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR END-- NEED TO CHECK*/
                }
                if (document.getElementById("ddlNominee").value == "1")
                {
                            document.all("lblNominee1").style.display = "inline";
                            document.all("trNominee2").style.display = "none";
                            document.all("trNominee3").style.display = "none";
                            document.all("trFirstNominee").style.display = "inline";

                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";

                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }
                            //document.all("txtSharepercentNominee1").value = "100";

                            //cleare nominee 2 and nominee2
                           
                            if (document.getElementById("hdnRequestMode").value == "ADD" || document.getElementById("hdnRequestMode").value == "" || (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange")) {
                                document.all("txtTargetClientIdNominee2").value = "";
                                document.all("txtCDSLClientIdNominee2").value = "";
                                document.all("txtSharepercentNominee2").value = "";
                                document.all("txtDPIdNominee3").value = "";
                                document.all("txtTargetClientIdNominee3").value = "";
                                document.all("txtCDSLClientIdNominee3").value = "";
                                document.all("txtSharepercentNominee3").value = "";
                                document.all("txtDpIdNominee2").value = "";
                                document.all("optNSDLNOMINEE2").checked = false;
                                document.all("optCDSLNOMINEE2").checked = false;
                                document.all("optNSDLNominee3").checked = false;
                                document.all("optCDSLNominee3").checked = false;
                                document.all("txtNSDLDPNameNominee2").value = "";
                                document.all("txtNSDLClientNameNominee2").value = "";
                                document.all("txtNSDLDPNameNominee3").value = "";
                                document.all("txtNSDLClientNameNominee3").value = "";
                            }                           
                            //document.all("ddlNominee").value = "";

                            //

                        }
                         if (document.getElementById("ddlNominee").value == "2")
                         {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "none";
                            document.all("trNominee4").style.display = "none"; 
                            document.all("trNominee5").style.display = "none";
                            document.all("trNominee6").style.display = "none";
                            document.all("trNominee7").style.display = "none";
                            document.all("trNominee8").style.display = "none";
                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";

                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";

                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }
                            //document.all("trNominee2").style.display = "inline";
                            //document.all("trNominee3").style.display = "none";
                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                //document.all("txtSharepercentNominee1").value = "";
                                document.all("txtTargetClientIdNominee3").value = "";
                                document.all("txtCDSLClientIdNominee3").value = "";
                                document.all("txtSharepercentNominee3").value = "";

                                document.all("optNSDLNOMINEE2").checked = true;
                                //cleare nominee3 details
                                document.all("optNSDLNominee3").checked = false;
                                document.all("optCDSLNominee3").checked = false;
                                document.all("txtDPIdNominee3").value = "";
                            }
                            

                            if (document.getElementById("hdnRequestMode").value == "ADD" || document.getElementById("hdnRequestMode").value == "" || (document.getElementById("hdnRequestMode").value == "MODIFY" && mode == "OnlstTypeChange" )) {
                                
                                document.all("txtDPIdNominee3").value = "";
                                document.all("txtTargetClientIdNominee3").value = "";
                                document.all("txtCDSLClientIdNominee3").value = "";
                                document.all("txtSharepercentNominee3").value = "";
                                document.all("optNSDLNominee3").checked = false;
                                document.all("optCDSLNominee3").checked = false;

                                document.all("txtNSDLDPNameNominee3").value = "";
                                document.all("txtNSDLClientNameNominee3").value = "";
                            } 
                            //document.all("ddlNominee").value = "";
                            //

                         }


                        if (document.getElementById("ddlNominee").value == "3") {
                           
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";

                            document.all("trNominee4").style.display = "none";
                            document.all("trNominee5").style.display = "none";
                            document.all("trNominee6").style.display = "none";
                            document.all("trNominee7").style.display = "none";
                            document.all("trNominee8").style.display = "none";
                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";

                            //kajal
                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";

                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }


                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                //document.all("txtSharepercentNominee1").value = "";
                            }
                         }


                        /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                        if (document.getElementById("ddlNominee").value == "4") {
                            //added temp
                            //document.all("trNominee1").style.display = "inline";

                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";   

                            document.all("trNominee5").style.display = "none";
                            document.all("trNominee6").style.display = "none";
                            document.all("trNominee7").style.display = "none";
                            document.all("trNominee8").style.display = "none";
                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";


                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }


                            /*

                              if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                //document.all("txtSharepercentNominee1").value = "";
                            */

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                            }
                        }

                        if (document.getElementById("ddlNominee").value == "5") {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";
                            document.all("trNominee5").style.display = "inline";

                            document.all("trNominee6").style.display = "none";
                            document.all("trNominee7").style.display = "none";
                            document.all("trNominee8").style.display = "none";
                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";

                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                            }
                            if (document.all("optCDSLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                            }

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                optNSDL_OnChange('NSDLNominee5');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                                document.all("optNSDLNominee5").checked = true;
                            }
                        }

                        if (document.getElementById("ddlNominee").value == "6") {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";
                            document.all("trNominee5").style.display = "inline";
                            document.all("trNominee6").style.display = "inline";

                            document.all("trNominee7").style.display = "none";
                            document.all("trNominee8").style.display = "none";
                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";


                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                            }
                            if (document.all("optCDSLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "none";
                            }
                            if (document.all("optCDSLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "inline";
                            }

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                optNSDL_OnChange('NSDLNominee5');
                                optNSDL_OnChange('NSDLNominee6');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                                document.all("optNSDLNominee5").checked = true;
                                document.all("optNSDLNominee6").checked = true;
                            }
                        }

                        if (document.getElementById("ddlNominee").value == "7") {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";
                            document.all("trNominee5").style.display = "inline";
                            document.all("trNominee6").style.display = "inline";
                            document.all("trNominee7").style.display = "inline";

                            document.all("trNominee8").style.display = "none";
                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";


                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                            }
                            if (document.all("optCDSLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "none";
                            }
                            if (document.all("optCDSLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "none";
                            }
                            if (document.all("optCDSLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "inline";
                            }

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                optNSDL_OnChange('NSDLNominee5');
                                optNSDL_OnChange('NSDLNominee6');
                                optNSDL_OnChange('NSDLNominee7');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                                document.all("optNSDLNominee5").checked = true;
                                document.all("optNSDLNominee6").checked = true;
                                document.all("optNSDLNominee7").checked = true;
                            }
                        }

                        
                        if (document.getElementById("ddlNominee").value == "8") {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";
                            document.all("trNominee5").style.display = "inline";
                            document.all("trNominee6").style.display = "inline";
                            document.all("trNominee7").style.display = "inline";
                            document.all("trNominee8").style.display = "inline";

                            document.all("trNominee9").style.display = "none";
                            document.all("trNominee10").style.display = "none";

                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                            }
                            if (document.all("optCDSLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "none";
                            }
                            if (document.all("optCDSLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "none";
                            }
                            if (document.all("optCDSLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee8").checked == true) {
                                document.all("trNSDLDPNOMINEE8").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE8").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE8").style.display = "none";
                            }
                            if (document.all("optCDSLNominee8").checked == true) {
                                document.all("trNSDLDPNOMINEE8").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE8").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE8").style.display = "inline";
                            }

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                optNSDL_OnChange('NSDLNominee5');
                                optNSDL_OnChange('NSDLNominee6');
                                optNSDL_OnChange('NSDLNominee7');
                                optNSDL_OnChange('NSDLNominee8');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                                document.all("optNSDLNominee5").checked = true;
                                document.all("optNSDLNominee6").checked = true;
                                document.all("optNSDLNominee7").checked = true;
                                document.all("optNSDLNominee8").checked = true;
                            }
                        }

                        if (document.getElementById("ddlNominee").value == "9") {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";
                            document.all("trNominee5").style.display = "inline";
                            document.all("trNominee6").style.display = "inline";
                            document.all("trNominee7").style.display = "inline";
                            document.all("trNominee8").style.display = "inline";
                            document.all("trNominee9").style.display = "inline";

                            document.all("trNominee10").style.display = "none";

                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                            }
                            if (document.all("optCDSLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "none";
                            }
                            if (document.all("optCDSLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "none";
                            }
                            if (document.all("optCDSLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee8").checked == true) {
                                document.all("trNSDLDPNOMINEE8").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE8").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE8").style.display = "none";
                            }
                            if (document.all("optCDSLNominee8").checked == true) {
                                document.all("trNSDLDPNOMINEE8").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE8").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE8").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee9").checked == true) {
                                document.all("trNSDLDPNOMINEE9").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE9").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE9").style.display = "none";
                            }
                            if (document.all("optCDSLNominee9").checked == true) {
                                document.all("trNSDLDPNOMINEE9").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE9").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE9").style.display = "inline";
                            }

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                optNSDL_OnChange('NSDLNominee5');
                                optNSDL_OnChange('NSDLNominee6');
                                optNSDL_OnChange('NSDLNominee7');
                                optNSDL_OnChange('NSDLNominee8');
                                optNSDL_OnChange('NSDLNominee9');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                                document.all("optNSDLNominee5").checked = true;
                                document.all("optNSDLNominee6").checked = true;
                                document.all("optNSDLNominee7").checked = true;
                                document.all("optNSDLNominee8").checked = true;
                                document.all("optNSDLNominee9").checked = true;
                            }
                        }

                        if (document.getElementById("ddlNominee").value == "10") {
                            document.all("trNominee2").style.display = "inline";
                            document.all("trNominee3").style.display = "inline";
                            document.all("trNominee4").style.display = "inline";
                            document.all("trNominee5").style.display = "inline";
                            document.all("trNominee6").style.display = "inline";
                            document.all("trNominee7").style.display = "inline";
                            document.all("trNominee8").style.display = "inline";
                            document.all("trNominee9").style.display = "inline";
                            document.all("trNominee10").style.display = "inline";

                            if (document.all("optNSDL").checked == true) {
                                document.all("trNSDLDP").style.display = "inline";
                                document.all("trNSDLClient").style.display = "inline";
                                document.all("trCDSLClient").style.display = "none";
                            }
                            if (document.all("optCDSL").checked == true) {
                                document.all("trNSDLDP").style.display = "none";
                                document.all("trNSDLClient").style.display = "none";
                                document.all("trCDSLClient").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "none";
                            }
                            if (document.all("optCDSLNominee2").checked == true) {
                                document.all("trNSDLDPNOMINEE2").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE2").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE2").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "none";
                            }
                            if (document.all("optCDSLNominee3").checked == true) {
                                document.all("trNSDLDPNOMINEE3").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE3").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE3").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "none";
                            }
                            if (document.all("optCDSLNominee4").checked == true) {
                                document.all("trNSDLDPNOMINEE4").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE4").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE4").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "none";
                            }
                            if (document.all("optCDSLNominee5").checked == true) {
                                document.all("trNSDLDPNOMINEE5").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE5").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE5").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "none";
                            }
                            if (document.all("optCDSLNominee6").checked == true) {
                                document.all("trNSDLDPNOMINEE6").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE6").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE6").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "none";
                            }
                            if (document.all("optCDSLNominee7").checked == true) {
                                document.all("trNSDLDPNOMINEE7").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE7").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE7").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee8").checked == true) {
                                document.all("trNSDLDPNOMINEE8").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE8").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE8").style.display = "none";
                            }
                            if (document.all("optCDSLNominee8").checked == true) {
                                document.all("trNSDLDPNOMINEE8").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE8").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE8").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee9").checked == true) {
                                document.all("trNSDLDPNOMINEE9").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE9").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE9").style.display = "none";
                            }
                            if (document.all("optCDSLNominee9").checked == true) {
                                document.all("trNSDLDPNOMINEE9").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE9").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE9").style.display = "inline";
                            }

                            if (document.all("optNSDLNominee10").checked == true) {
                                document.all("trNSDLDPNOMINEE10").style.display = "inline";
                                document.all("trNSDLclientidDPNOMINEE10").style.display = "inline";
                                document.all("trCDSLclientidDPNOMINEE10").style.display = "none";
                            }
                            if (document.all("optCDSLNominee10").checked == true) {
                                document.all("trNSDLDPNOMINEE10").style.display = "none";
                                document.all("trNSDLclientidDPNOMINEE10").style.display = "none";
                                document.all("trCDSLclientidDPNOMINEE10").style.display = "inline";
                            }

                            if (document.getElementById("hdnRequestMode").value == "" && document.getElementById("hdnInstCode").value == "" && document.getElementById("hdnstatus").value != "FAILED") {
                                optNSDL_OnChange('NSDLNominee2');
                                optNSDL_OnChange('NSDLNominee3');
                                optNSDL_OnChange('NSDLNominee4');
                                optNSDL_OnChange('NSDLNominee5');
                                optNSDL_OnChange('NSDLNominee6');
                                optNSDL_OnChange('NSDLNominee7');
                                optNSDL_OnChange('NSDLNominee8');
                                optNSDL_OnChange('NSDLNominee9');
                                optNSDL_OnChange('NSDLNominee10');
                                document.all("optNSDLNOMINEE2").checked = true;
                                document.all("optNSDLNominee3").checked = true;
                                document.all("optNSDLNominee4").checked = true;
                                document.all("optNSDLNominee5").checked = true;
                                document.all("optNSDLNominee6").checked = true;
                                document.all("optNSDLNominee7").checked = true;
                                document.all("optNSDLNominee8").checked = true;
                                document.all("optNSDLNominee9").checked = true;
                                document.all("optNSDLNominee10").checked = true;
                            }
                        }

                   

            }
            function NomineeSharePercentage()
            {


            }

            //

		function cmdSearchInwardSlips_onclick() 
		{	
			return true;
		}
		function ValidateClientIDFormat(TargetClientLen)
		{	
				var sErrors="";
				var mClientID = TargetClientLen;
			
				for(var i=0;i<mClientID.length;i++)
				{
					if(isNaN(mClientID.substr(i,1)))
					{
						return false;
					}
				}
				var res="";
				res=TargetClientLen * 1;
				if(res.toString().length<8)
				{
					return false;
				}						
				return true;
		}
		
/// Validate Input Form.
            function ValidateInputForm() {
                var sErrors = "";
                var TargetClientLen = "";
                var DpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;

                if (document.all("lstType").value == "0") {
                    sErrors = sErrors + "<LI>" + "Select Transmission Type";
                }

                if (document.all("txtSlipNo").value.length == 0)
                    sErrors = sErrors + "<LI>" + "Invalid SlipNo";

                if (document.all("txtDocumentRecivedDate").value == "dd/mm/yyyy")
                    sErrors = sErrors + "<LI>" + "Document Received Date  required ";

                if (document.all("txtSourceClientId").value.length != 8)
                    sErrors = sErrors + "<LI>" + "Invalid Source Client Id";

                if (document.getElementById("lstType").value == "AC" || document.getElementById("lstType").value == "TS")
                {

                    if (document.all("optNSDL").checked == true) {
                        TargetClientLen = document.all("txtTargetClientId").value.length;
                        var sDpId = document.all("txtDPId").value;

                        if (document.all("txtDPId").value.length != 8) {
                            sErrors = sErrors + "<LI>" + "Invalid DP ID";
                        }
                        else if (sDpId.indexOf("IN") != 0) {
                            sErrors = sErrors + "<LI>" + "Invalid DP ID.";
                        }
                        if (TargetClientLen == 0) {
                            sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                        }

                        if ((TargetClientLen > 0 && TargetClientLen != 8)) {
                            sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                        }
                        if ((TargetClientLen > 0 && TargetClientLen == 8)) {
                            if (!ValidateClientIDFormat(document.all("txtTargetClientId").value)) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                            }
                        }
                    }
                    else {
                        TargetClientLen = document.all("txtToClientId").value.length;

                        if (TargetClientLen == 0) {
                            sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                        }

                        if ((TargetClientLen > 0 && TargetClientLen != 16)) {
                            sErrors = sErrors + "<LI>" + "Invalid Target Client Id";
                        }
                    }
                }
                //kiran

                
                if (document.getElementById("lstType").value == "TN" || document.getElementById("lstType").value == "TC") {
                    if (document.getElementById("ddlNominee").value == "1")
                    {
                        validatenominee1();
                    }
                    if (document.getElementById("ddlNominee").value == "2") {
                        validatenominee1();
                        validatenominee2();
                    }
                    if (document.getElementById("ddlNominee").value == "3") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                    }
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                    if (document.getElementById("ddlNominee").value == "4") {
                        
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                    }
                    if (document.getElementById("ddlNominee").value == "5") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                        validatenominee5();
                    }
                    if (document.getElementById("ddlNominee").value == "6") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                        validatenominee5();
                        validatenominee6();
                    }
                    if (document.getElementById("ddlNominee").value == "7") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                        validatenominee5();
                        validatenominee6();
                        validatenominee7();
                    }
                    if (document.getElementById("ddlNominee").value == "8") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                        validatenominee5();
                        validatenominee6();
                        validatenominee7();
                        validatenominee8();
                    }
                    if (document.getElementById("ddlNominee").value == "9") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                        validatenominee5();
                        validatenominee6();
                        validatenominee7();
                        validatenominee8();
                        validatenominee9();
                    }
                    if (document.getElementById("ddlNominee").value == "10") {
                        validatenominee1();
                        validatenominee2();
                        validatenominee3();
                        validatenominee4();
                        validatenominee5();
                        validatenominee6();
                        validatenominee7();
                        validatenominee8();
                        validatenominee9();
                        validatenominee10();
                    }
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
                }
                    //validation for first nominee
                    function validatenominee1() {
                        if (document.all("optNSDL").checked == true) {
                            TargetClientLen = document.all("txtTargetClientId").value.length;
                            var sDpId = document.all("txtDPId").value;

                            if (document.all("txtSharepercentNominee1").value == "" || document.all("txtSharepercentNominee1").value < 1 ) {
                                sErrors = sErrors + "<LI>" + "Fill Share Percentage  for nominee 1";
                            }
                            if (document.all("txtSharepercentNominee1").value > 100) {
                                sErrors = sErrors + "<LI>" + "Fill correct Share Percentage  for nominee 1";
                            }
                            if (document.all("txtDPId").value.length != 8) {
                                sErrors = sErrors + "<LI>" + "Invalid DP ID for nominee 1";
                            }
                            else if (sDpId.indexOf("IN") != 0) {
                                sErrors = sErrors + "<LI>" + "Invalid DP ID for nominee 1.";
                            }
                            if (TargetClientLen == 0) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for nominee 1";
                            }

                            if ((TargetClientLen > 0 && TargetClientLen != 8)) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for nominee 1";
                            }
                            if ((TargetClientLen > 0 && TargetClientLen == 8)) {
                                if (!ValidateClientIDFormat(document.all("txtTargetClientId").value)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for nominee 1";
                                }
                            }
                        }
                        else {
                            TargetClientLen = document.all("txtToClientId").value.length;

                            if (document.all("txtSharepercentNominee1").value == "" || document.all("txtSharepercentNominee1").value < 1) {
                                sErrors = sErrors + "<LI>" + "Fill Share Percentage  for nominee 1";
                            }
                            if (TargetClientLen == 0) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for nominee 1";
                            }

                            if ((TargetClientLen > 0 && TargetClientLen != 16)) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for nominee 1";
                            }
                        }

                    }

                    function validatenominee2() {
                        var TargetClientNominee2Len = "";
                        var sDpIdNominee2 = "";
                        if (document.all("optNSDLNOMINEE2").checked == true) {
                            TargetClientNominee2Len = document.all("txtTargetClientIdNominee2").value.length;
                            var sDpIdNominee2 = document.all("txtDpIdNominee2").value;

                            if (document.all("txtSharepercentNominee2").value == "" || document.all("txtSharepercentNominee2").value < 1) {
                                sErrors = sErrors + "<LI>" + "Fill Share Percentage  for nominee 2";
                            }
                            if (document.all("txtDpIdNominee2").value.length != 8) {
                                sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 2";
                            }
                            else if (sDpIdNominee2.indexOf("IN") != 0) {
                                sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 2";
                            }
                            if (TargetClientNominee2Len == 0) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 2";
                            }

                            if ((TargetClientNominee2Len > 0 && TargetClientNominee2Len != 8)) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 2";
                            }
                            if ((TargetClientNominee2Len > 0 && TargetClientNominee2Len == 8)) {
                                if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee2").value)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 2";
                                }
                            }
                        }
                        else {
                            TargetClientNominee2Len = document.all("txtCDSLClientIdNominee2").value.length;

                            if (document.all("txtSharepercentNominee2").value == "" || document.all("txtSharepercentNominee2").value < 1) {
                                sErrors = sErrors + "<LI>" + "Fill Share Percentage  for nominee 2";
                            }
                            if (TargetClientNominee2Len == 0) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id for for Nominee 2";
                            }

                            if ((TargetClientNominee2Len > 0 && TargetClientNominee2Len != 16)) {
                                sErrors = sErrors + "<LI>" + "Invalid Target Client Id  for Nominee 2";
                            }
                        }

                    }

                    //validation for thired nominee
                    function validatenominee3() {

                       // if (document.all("ddlNominee").value > "3") {                           
                            var TargetClientNominee3Len = "";
                            var sDpIdNominee3 = "";
                            if (document.all("optNSDLNominee3").checked == true) {
                                TargetClientNominee3Len = document.all("txtTargetClientIdNominee3").value.length;
                                var sDpIdNominee3 = document.all("txtDPIdNominee3").value;

                                if (document.all("txtSharepercentNominee3").value == "" || document.all("txtSharepercentNominee3").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage  for nominee 3";
                                }
                                if (document.all("txtDPIdNominee3").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 3";
                                }
                                else if (sDpIdNominee3.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 3";
                                }
                                if (TargetClientNominee3Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 3";
                                }

                                if ((TargetClientNominee3Len > 0 && TargetClientNominee3Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 3";
                                }
                                if ((TargetClientNominee3Len > 0 && TargetClientNominee3Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee3").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 3";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee3Len = document.all("txtCDSLClientIdNominee3").value.length;


                                if (document.all("txtSharepercentNominee3").value == "" || document.all("txtSharepercentNominee3").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage  for nominee 3";
                                }
                                if (TargetClientNominee3Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for for Nominee 3";
                                }

                                if ((TargetClientNominee3Len > 0 && TargetClientNominee3Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id  for Nominee 3";
                                }
                            }

                      //}
                    }

                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                    //validation for fourth nominee
                    function validatenominee4() {
                        //if (document.all("ddlNominee").value == "4") {
                            var TargetClientNominee4Len = "";
                            var sDpIdNominee4 = "";
                            if (document.all("optNSDLNominee4").checked == true) {
                                TargetClientNominee4Len = document.all("txtTargetClientIdNominee4").value.length;
                                var sDpIdNominee4 = document.all("txtDPIdNominee4").value;

                                if (document.all("txtSharepercentNominee4").value == "" || document.all("txtSharepercentNominee4").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 4";
                                }
                                if (document.all("txtDPIdNominee4").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 4";
                                }
                                else if (sDpIdNominee4.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 4";
                                }
                                if (TargetClientNominee4Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 4";
                                }

                                if ((TargetClientNominee4Len > 0 && TargetClientNominee4Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 4";
                                }
                                if ((TargetClientNominee4Len > 0 && TargetClientNominee4Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee4").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 4";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee4Len = document.all("txtCDSLClientIdNominee4").value.length;

                                if (document.all("txtSharepercentNominee4").value == "" || document.all("txtSharepercentNominee4").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 4";
                                }
                                if (TargetClientNominee4Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 4";
                                }

                                if ((TargetClientNominee4Len > 0 && TargetClientNominee4Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 4";
                                }
                            }
                        //}
                    }

                    //validation for fifth nominee
                    function validatenominee5() {
                        //if (document.all("ddlNominee").value == "5") {
                            var TargetClientNominee5Len = "";
                            var sDpIdNominee5 = "";
                            if (document.all("optNSDLNominee5").checked == true) {
                                TargetClientNominee5Len = document.all("txtTargetClientIdNominee5").value.length;
                                var sDpIdNominee5 = document.all("txtDPIdNominee5").value;

                                if (document.all("txtSharepercentNominee5").value == "" || document.all("txtSharepercentNominee5").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 5";
                                }
                                if (document.all("txtDPIdNominee5").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 5";
                                }
                                else if (sDpIdNominee5.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 5";
                                }
                                if (TargetClientNominee5Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 5";
                                }

                                if ((TargetClientNominee5Len > 0 && TargetClientNominee5Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 5";
                                }
                                if ((TargetClientNominee5Len > 0 && TargetClientNominee5Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee5").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 5";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee5Len = document.all("txtCDSLClientIdNominee5").value.length;

                                if (document.all("txtSharepercentNominee5").value == "" || document.all("txtSharepercentNominee5").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 5";
                                }
                                if (TargetClientNominee5Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 5";
                                }

                                if ((TargetClientNominee5Len > 0 && TargetClientNominee5Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 5";
                                }
                            }
                       // }
                    }

                    //validation for sixth nominee
                    function validatenominee6() {
                       // if (document.all("ddlNominee").value == "6") {
                            var TargetClientNominee6Len = "";
                            var sDpIdNominee6 = "";
                            if (document.all("optNSDLNominee6").checked == true) {
                                TargetClientNominee6Len = document.all("txtTargetClientIdNominee6").value.length;
                                var sDpIdNominee6 = document.all("txtDPIdNominee6").value;

                                if (document.all("txtSharepercentNominee6").value == "" || document.all("txtSharepercentNominee6").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 6";
                                }
                                if (document.all("txtDPIdNominee6").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 6";
                                }
                                else if (sDpIdNominee6.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 6";
                                }
                                if (TargetClientNominee6Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 6";
                                }

                                if ((TargetClientNominee6Len > 0 && TargetClientNominee6Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 6";
                                }
                                if ((TargetClientNominee6Len > 0 && TargetClientNominee6Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee6").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 6";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee6Len = document.all("txtCDSLClientIdNominee6").value.length;

                                if (document.all("txtSharepercentNominee6").value == "" || document.all("txtSharepercentNominee6").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 6";
                                }
                                if (TargetClientNominee6Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 6";
                                }

                                if ((TargetClientNominee6Len > 0 && TargetClientNominee6Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 6";
                                }
                            }
                       // }
                    }

                    //validation for seventh nominee
                    function validatenominee7() {
                       // if (document.all("ddlNominee").value == "7") {
                            var TargetClientNominee7Len = "";
                            var sDpIdNominee7 = "";
                            if (document.all("optNSDLNominee7").checked == true) {
                                TargetClientNominee7Len = document.all("txtTargetClientIdNominee7").value.length;
                                var sDpIdNominee7 = document.all("txtDPIdNominee7").value;

                                if (document.all("txtSharepercentNominee7").value == "" || document.all("txtSharepercentNominee7").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 7";
                                }
                                if (document.all("txtDPIdNominee7").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 7";
                                }
                                else if (sDpIdNominee7.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 7";
                                }
                                if (TargetClientNominee7Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 7";
                                }

                                if ((TargetClientNominee7Len > 0 && TargetClientNominee7Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 7";
                                }
                                if ((TargetClientNominee7Len > 0 && TargetClientNominee7Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee7").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 7";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee7Len = document.all("txtCDSLClientIdNominee7").value.length;

                                if (document.all("txtSharepercentNominee7").value == "" || document.all("txtSharepercentNominee7").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 7";
                                }
                                if (TargetClientNominee7Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 7";
                                }

                                if ((TargetClientNominee7Len > 0 && TargetClientNominee7Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 7";
                                }
                            }
                       // }
                    }

                    //validation for eighth nominee
                    function validatenominee8() {
                        //if (document.all("ddlNominee").value == "8") {
                            var TargetClientNominee8Len = "";
                            var sDpIdNominee8 = "";
                            if (document.all("optNSDLNominee8").checked == true) {
                                TargetClientNominee8Len = document.all("txtTargetClientIdNominee8").value.length;
                                var sDpIdNominee8 = document.all("txtDPIdNominee8").value;

                                if (document.all("txtSharepercentNominee8").value == "" || document.all("txtSharepercentNominee8").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 8";
                                }
                                if (document.all("txtDPIdNominee8").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 8";
                                }
                                else if (sDpIdNominee8.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 8";
                                }
                                if (TargetClientNominee8Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 8";
                                }

                                if ((TargetClientNominee8Len > 0 && TargetClientNominee8Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 8";
                                }
                                if ((TargetClientNominee8Len > 0 && TargetClientNominee8Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee8").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 8";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee8Len = document.all("txtCDSLClientIdNominee8").value.length;

                                if (document.all("txtSharepercentNominee8").value == "" || document.all("txtSharepercentNominee8").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 8";
                                }
                                if (TargetClientNominee8Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 8";
                                }

                                if ((TargetClientNominee8Len > 0 && TargetClientNominee8Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 8";
                                }
                            }
                       // }
                    }

                    //validation for ninth nominee
                    function validatenominee9() {
                        //if (document.all("ddlNominee").value == "9") {
                            var TargetClientNominee9Len = "";
                            var sDpIdNominee9 = "";
                            if (document.all("optNSDLNominee9").checked == true) {
                                TargetClientNominee9Len = document.all("txtTargetClientIdNominee9").value.length;
                                var sDpIdNominee9 = document.all("txtDPIdNominee9").value;

                                if (document.all("txtSharepercentNominee9").value == "" || document.all("txtSharepercentNominee9").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 9";
                                }
                                if (document.all("txtDPIdNominee9").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 9";
                                }
                                else if (sDpIdNominee9.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 9";
                                }
                                if (TargetClientNominee9Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 9";
                                }

                                if ((TargetClientNominee9Len > 0 && TargetClientNominee9Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 9";
                                }
                                if ((TargetClientNominee9Len > 0 && TargetClientNominee9Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee9").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 9";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee9Len = document.all("txtCDSLClientIdNominee9").value.length;

                                if (document.all("txtSharepercentNominee9").value == "" || document.all("txtSharepercentNominee9").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 9";
                                }
                                if (TargetClientNominee9Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 9";
                                }

                                if ((TargetClientNominee9Len > 0 && TargetClientNominee9Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 9";
                                }
                            }
                        //}
                    }

                    //validation for tenth nominee
                    function validatenominee10() {
                        if (document.all("ddlNominee").value == "10") {
                            var TargetClientNominee10Len = "";
                            var sDpIdNominee10 = "";
                            if (document.all("optNSDLNominee10").checked == true) {
                                TargetClientNominee10Len = document.all("txtTargetClientIdNominee10").value.length;
                                var sDpIdNominee10 = document.all("txtDPIdNominee10").value;

                                if (document.all("txtSharepercentNominee10").value == "" || document.all("txtSharepercentNominee10").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 10";
                                }
                                if (document.all("txtDPIdNominee10").value.length != 8) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 10";
                                }
                                else if (sDpIdNominee10.indexOf("IN") != 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid DP ID for Nominee 10";
                                }
                                if (TargetClientNominee10Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 10";
                                }

                                if ((TargetClientNominee10Len > 0 && TargetClientNominee10Len != 8)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 10";
                                }
                                if ((TargetClientNominee10Len > 0 && TargetClientNominee10Len == 8)) {
                                    if (!ValidateClientIDFormat(document.all("txtTargetClientIdNominee10").value)) {
                                        sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 10";
                                    }
                                }
                            }
                            else {
                                TargetClientNominee10Len = document.all("txtCDSLClientIdNominee10").value.length;

                                if (document.all("txtSharepercentNominee10").value == "" || document.all("txtSharepercentNominee10").value < 1) {
                                    sErrors = sErrors + "<LI>" + "Fill Share Percentage for nominee 10";
                                }
                                if (TargetClientNominee10Len == 0) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 10";
                                }

                                if ((TargetClientNominee10Len > 0 && TargetClientNominee10Len != 16)) {
                                    sErrors = sErrors + "<LI>" + "Invalid Target Client Id for Nominee 10";
                                }
                            }
                        }
                    }
                   /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
                
		var sMANDATORY_FIU_FIELDS = getKeyValueSetting('MANDATORY_FIU_FIELDS','NSDL') ;
		if(sMANDATORY_FIU_FIELDS == 'Y')
		{
			if(document.all("txtInstPurpose").value.trim().length ==0)
				sErrors = sErrors + "<LI>" + "Invalid Instruction Reason.";
				
			var sReason = document.all("txtInstPurpose").value.trim().toUpperCase();
			
			if(IsConsiderationRequired(sReason))
			{
				if(document.all("txtInstConsideration").value.trim().length ==0)
					sErrors = sErrors + "<LI>" + "Invalid Instruction Consideration";
			}			
		}			
		if(document.all("txtInstPurpose").value.length >255)
			sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Reason.";
		
		if(document.all("txtInstConsideration").value.length >255)
			sErrors = sErrors + "<LI>" + "You can't Insert More Than 255 Characters For Inst Consideration.";
			
		var SourceClient = document.all("txtSourceClientId").value.trim();
		var TargetClient = document.all("txtTargetClientId").value.trim();
		var SourceDpId = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		var TargetDpId = document.all("txtDpId").value.trim();
		
		if(SourceClient != "" || TargetClient != "")
		{
			if(SourceClient == TargetClient && SourceDpId == TargetDpId)
			{
				sErrors = sErrors +"<LI>" + "Source & Target Client Id can not be same";
			}		
		}		


		if(document.all("txtExecutionDate").value.length==0)
		{
			sErrors = sErrors +"<LI>" + "Invalid Execution Date";				
		}
		else
		{	
				var BusinessDate ;
				if (document.all("hdnRequestMode").value == "MODIFY")
					BusinessDate= document.all("txtBusinessDate").value;
				else	
					BusinessDate= window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ExecutionDate = document.all("txtExecutionDate").value;
				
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
				
				if((document.all("txtRemarks").value!=document.all("txtSlipSeries").value +  document.all("txtSlipNo").value) && document.all("txtRemarks").value!="")
				{
					
					var RetVal = confirm("Remark Details Are Not Same As Slip Details,\n Do you want to continue ?");
					if(RetVal==false)
						return false;
				}
				
				if (document.all("txtRemarks").value=="")				
				{
					document.all("txtRemarks").value = document.all("txtSlipSeries").value +  document.all("txtSlipNo").value;
				}
				
		}	
				
		var chkBoxes = document.getElementById("chklstDocumentRecieved").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;		
		var bAllRecived = false; 
		for (var i=0 ;i<length; i++)    
		{			 	
			if(chkBoxes[i].checked)
			{						
				bAllRecived = true;
				break;
			}
		}				
		if(!bAllRecived)
		{			
			if(document.getElementById("chkDPBillable").checked == false)			
			{
				sErrors =  sErrors +"<LI>" + "Select required document(s) from checklist"; 
			}
		}

		SetDemiseDetails();
		if(document.getElementById("hdnTransferMode").value=="C" && document.getElementById("ddlTransferReasonCode").value =="0")
		{
				sErrors =  sErrors +"<LI>" + "Select Transfer Reason Code"; 
		}
		
		
		var retmsg = ValidateDemiseDetails();
		if(retmsg != "Success")
		{
			sErrors = sErrors + "<LI>" + retmsg;
		}
		
		if(sErrors=="")
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			
			document.getElementById("lstType").disabled = false;
			document.all("cmdSave").style.display = "none";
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
/// Body Onload		
	function BodyOnLaod()
	{
		var DP;
		if(document.all("optNSDL").checked== true)
		{
			document.all("trNSDLClient").style.display = "inline";
			document.all("trNSDLDP").style.display = "inline";
			document.all("trCDSLClient").style.display = "none";
		}
		else
		{
			document.all("trNSDLClient").style.display = "none";
			document.all("trNSDLDP").style.display = "none";
			document.all("trCDSLClient").style.display = "inline";
		}

		document.all("trReleaseAllInstXML").style.display="none";
		
		var BranchCode = "";
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
		document.all("cmdSlipSearch").style.display = "none";
	
		if(showSignatureToBranch(BranchCode)) 
		{
			if(document.all("txtSourceClientId").value.length==0)
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
			}
			else
			{
				
				//if(document.all("divErrors").style.display == "none")
				
					getClientSignature('',document.all("txtSourceClientId").value);
			}
		}
		else
		{
			document.all("SignatureFrame").style.display = "none";
			document.all("SignatureHead").style.display = "none";
		}
		
		EnableDisableControls();
		/*Transfer Reson code drop down need to show for only NSDL to CDSL Transmission*/
		if(document.getElementById("hdnTransferMode").value=="N")
		{
			document.getElementById("TransferReasonCode").style.display='none';
		}
		else
		{
			document.getElementById("TransferReasonCode").style.display='inline';
		}
		
	}	
	
	function EnableDisableControls()
	{
		if(document.all("hdnRequestMode").value == "MODIFY")
		{
			document.getElementById("lstType").disabled = true;
			document.getElementById("txtSlipSeries").readOnly = true;
			document.getElementById("txtSlipNo").readOnly = true;
			document.getElementById("txtExecutionDate").readOnly = true;
			document.getElementById("txtSourceClientId").readOnly = true;
		}
		else if(document.all("hdnRequestMode").value == "VIEW")
		{
			document.getElementById("lstType").disabled = true;
			document.getElementById("txtSlipSeries").readOnly = true;
			document.getElementById("txtSlipNo").readOnly = true;
			document.getElementById("txtExecutionDate").readOnly = true;
			document.getElementById("txtSourceClientId").readOnly = true;
			document.getElementById("txtDPId").readOnly = true;
            document.getElementById("txtDelayReforTraProces").readOnly = true;//Name -: Nauman shaikh| 09/09/2025|CIRCULAR-109 
		}
	}
///	Select All Check Boxes.
	function SelectAllReleaseCheckBoxes(Status)
	{			
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkStatus")
			{
				ele.checked=Status;
			}
			document.all("chkStatusALL").checked = Status;
		}
	}
	function SetBoStatus(BOStatus)
	{
			alert(BOStatus);
	}
		
/// Validation for Release Instructions
	function cmdRelease_OnClick()
	{
		var bCheck = CheckSelection("RELEASE");			
		if(!bCheck)
		{
			return false;
		}
						
		var numOfElements ;  
		var count ;
		
		chkCollection = document.getElementsByName("chkStatus")   ;
		
		count  = chkCollection.length;		
		for (i=0 ; i < count ; i ++)	
		{
			if (chkCollection.item(i).checked)  
			{	
				if(document.all("hdnHasWarnings").value == "Y")
				{
					var InstId =  chkCollection.item(i).value;
					alert(InstId);
					var sURL = "InstructionWarnings.aspx?InstId="+InstId.trim()+"&Token="+new Date().toUTCString();
					var retVal = window.showModalDialog(sURL);
				}
				return true ;
			}		
		}		
		
	}
/// Set Rejection Reason
	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstId").value;
		
		var instCode;
		if(document.all("optNSDL").checked==true)
			instCode="E";
		else
			instCode="D";
		
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = instCode;
		var retVal = window.showModalDialog("../nsdl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null || retVal==0)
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
/// Validation Check
	function CheckSelection(strMode)
	{		
		var sErrors = "";
		var chkFlag = 0;
		for(var i = 0; i < document.getElementsByName("chkstatus").length; i++)
		{
			if(document.getElementsByName("chkstatus").item(i).checked)
			{
				chkFlag = 1;
				break;
			}		
		
		}	
		if(strMode == "RELEASE")
		{	
			if(document.all("hdnTransMode").value == "NSDL")
			{
				if(document.all("hdnEntryBy").value == document.all("hdnSessionUserId").value )
				{
					alert("Maker checker can not be same.");
					return false;
				}
				return true;
			}
			if(chkFlag == 0)
			{
				alert("Select Instruction to Release");
				return false;					
			}
		}			
		if(strMode == "CANCEL")
		{	
			if(document.all("hdnTransMode").value == "NSDL")
			{
				if(document.all("hdnRejectionCode").value == "")
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
				else
				return true;
			}
			if(chkFlag == 0)
			{
				alert("Select Instruction to be Cancel");
				return false;				
			}
			else
			{
				if(document.all("hdnRejectionCode").value == "")
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
			}
		}	
		if(strMode == "REJECT")
		{	
			if(document.all("hdnTransMode").value == "NSDL")
			{
				if(document.all("hdnRejectionCode").value == "" || document.all("hdnRejectionCode").value==0)
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
				else
				return true;
			}
			if(chkFlag == 0)
			{
				alert("Select Instruction to be Reject");
				return false;
			}
			else
			{
				if(document.all("hdnRejectionCode").value == "" || document.all("hdnRejectionCode").value==0)
				{
					alert("Set Instruction Rejection Reason.");
					return false;
				}
			}
		}	
		return true;
	}
/// Hide Errors
	function HideErrors()
	{
		
		if(document.all("s1").innerText == "Show Errors")
		{
			var oMsgData = new Object();
			oMsgData.MsgHeader="";
			oMsgData.MsgDetails=document.all("trReleaseAllInstXML").innerHTML;
			window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:500px;dialogHeight:200px"); 
		}
		else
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
		
	}
/// Display Release Operation Result
	function DisplayOperationResult(sTableContent)
	{
		var	sContent = "Operation completed successfully, Following are the details<BR>";
		var sTableContent = "<Table border=1>" + sTableContent + "</Table>";
		sContent = sContent + sTableContent;
		
			var oMsgData = new Object();
			oMsgData.MsgHeader="";
			oMsgData.MsgDetails=sContent;
			var retVal = window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:450px;dialogHeight:400px"); 
	}
	function txtDpId_OnChange()
	{
		document.all("txtNSDLDPName").value="";
		GET_DECRIPTION_FOR_CODE('ACCTTRAN','DPNAME',document.all("txtDpId").value,'txtNSDLDPName,');
	}
//changes for nominee
            function txtDpIdNominee2_OnChange() {
                
                document.all("txtNSDLDPNameNominee2").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee2").value, 'txtNSDLDPNameNominee2,');
            }
            //function txtTargetClientIdNominee2_OnChange() {
                
            //    document.all("txtNSDLClientNameNominee2").value = "";
            //    GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtTargetClientIdNominee2").value, 'txtNSDLClientNameNominee2,');
            //}
            function txtDPIdNominee3_OnChange() {
                
                document.all("txtNSDLDPNameNominee3").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee3").value, 'txtNSDLDPNameNominee3,');
            }
            //function txtTargetClientIdNominee3_OnChange() {
               
            //    document.all("txtNSDLDPName").value = "";
            //    GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtTargetClientIdNominee3").value, 'txtNSDLDPName,');
            //}
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            function txtDpIdNominee4_OnChange() {
                document.all("txtNSDLDPNameNominee4").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee4").value, 'txtNSDLDPNameNominee4,');
            }

            function txtDpIdNominee5_OnChange() {
                document.all("txtNSDLDPNameNominee5").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee5").value, 'txtNSDLDPNameNominee5,');
            }

            function txtDpIdNominee6_OnChange() {
                document.all("txtNSDLDPNameNominee6").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee6").value, 'txtNSDLDPNameNominee6,');
            }

            function txtDpIdNominee7_OnChange() {
                document.all("txtNSDLDPNameNominee7").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee7").value, 'txtNSDLDPNameNominee7,');
            }

            function txtDpIdNominee8_OnChange() {
                document.all("txtNSDLDPNameNominee8").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee8").value, 'txtNSDLDPNameNominee8,');
            }

            function txtDpIdNominee9_OnChange() {
                document.all("txtNSDLDPNameNominee9").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee9").value, 'txtNSDLDPNameNominee9,');
            }

            function txtDpIdNominee10_OnChange() {
                document.all("txtNSDLDPNameNominee10").value = "";
                GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'DPNAME', document.all("txtDpIdNominee10").value, 'txtNSDLDPNameNominee10,');
            }
           /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

//
	function txtTargetClientId_OnChange()
	{
		/*var HouseDPID = window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		
			if(document.all("txtDPId").value!= HouseDPID)
			{
				alert("Client Search is Allowed  only for House Dp ID");
				return;
			}*/
			
		document.all("txtNSDLClientName").value="";
		//GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.all("txtTargetClientId").value,'txtNSDLClientName,null,null');
		
	}
	
//kiran
	function lstType_OnChanged(mode)
	{
		if(strAccoutTransmissionClient == "Y")
		{
			if(document.getElementById("lstType").value == "AC")
			{
		 		document.getElementById("chkAccountClosure").checked =true;
		 		document.getElementById("txtSlipSeries").value = "CL";
				document.getElementById("txtSlipNo").value = '9999999999';
				document.getElementById("txtSlipSeries").readOnly = true;
                document.getElementById("txtSlipNo").readOnly = true;
                document.getElementById("lblNominee1").style.display = "none";
                //if (document.getElementById("hdnRequestMode").value=="ADD")
                //document.getElementById("optNSDL").checked = true;
			}
			
		 	else if(document.getElementById("lstType").value == "TS" || document.getElementById("lstType").value == "TC" || document.getElementById("lstType").value == "TN")
		 	{
		 	  
		 	    //document.getElementById("chkAccountClosure").checked = true;
		 	    document.getElementById("txtSlipSeries").value = "TR";
		 	    document.getElementById("txtSlipNo").value = '9999999999';
		 	 
				if(document.getElementById("lstType").value == "TS")
				{
				
					document.getElementById("chkDemiseFlagHolder1").disabled = false;
					document.getElementById("chkDemiseFlagHolder2").disabled = false;
                    document.getElementById("chkDemiseFlagHolder3").disabled = false;	

                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                    document.getElementById("chkDemiseFlagHolder4").disabled = false;
                    document.getElementById("chkDemiseFlagHolder5").disabled = false;
                    document.getElementById("chkDemiseFlagHolder6").disabled = false;
                    document.getElementById("chkDemiseFlagHolder7").disabled = false;
                    document.getElementById("chkDemiseFlagHolder8").disabled = false;
                    document.getElementById("chkDemiseFlagHolder9").disabled = false;
                    document.getElementById("chkDemiseFlagHolder10").disabled = false;
                    /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

                    document.getElementById("lblNominee1").style.display = "none";
					SetDemiseDetails();
					
				}
			
				document.getElementById("txtSlipSeries").readOnly = true;
				document.getElementById("txtSlipNo").readOnly = true;
					
			}
		
			else 
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = true;
				document.getElementById("chkDemiseFlagHolder2").disabled = true;
                document.getElementById("chkDemiseFlagHolder3").disabled = true;

                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                document.getElementById("chkDemiseFlagHolder4").disabled = true;
                document.getElementById("chkDemiseFlagHolder5").disabled = true;
                document.getElementById("chkDemiseFlagHolder6").disabled = true;
                document.getElementById("chkDemiseFlagHolder7").disabled = true;
                document.getElementById("chkDemiseFlagHolder8").disabled = true;
                document.getElementById("chkDemiseFlagHolder9").disabled = true;
                document.getElementById("chkDemiseFlagHolder10").disabled = true;
                 /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/

			
				document.getElementById("chkDemiseFlagHolder1").checked = false;
				document.getElementById("chkDemiseFlagHolder2").checked = false;
                document.getElementById("chkDemiseFlagHolder3").checked = false;

                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                document.getElementById("chkDemiseFlagHolder4").checked = false;
                document.getElementById("chkDemiseFlagHolder5").checked = false;
                document.getElementById("chkDemiseFlagHolder6").checked = false;
                document.getElementById("chkDemiseFlagHolder7").checked = false;
                document.getElementById("chkDemiseFlagHolder8").checked = false;
                document.getElementById("chkDemiseFlagHolder9").checked = false;
                document.getElementById("chkDemiseFlagHolder10").checked = false;
                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
			
				document.getElementById("txtSlipSeries").value = "";
                document.getElementById("txtSlipNo").value = '';
                document.getElementById("lblNominee1").style.display = "none";
			
			}
		}
		else if(strAccoutTransmissionClient == "N" )
		{
				if(document.getElementById("lstType").value == "AC")
				{
		 			document.getElementById("chkAccountClosure").checked =true;
		 		}
				document.getElementById("txtSlipSeries").value = "";
				document.getElementById("txtSlipNo").value = '';	
        }	
            if (document.getElementById("lstType").value == "AC")
                document.getElementById("chkAccountClosure").checked = true;
            else
                document.getElementById("chkAccountClosure").checked = false;
            if (document.getElementById("hdnRequestMode").value == "ADD" || document.getElementById("hdnRequestMode").value == "") {
            //    document.getElementById("ddlNominee").value = '1';
            //    //changes for by default NSDL selection
                //document.getElementById("optCDSL").checked = false;
                //document.getElementById("optNSDL").checked = true;
           }

            ShowNominee(mode);
		
	}

    
	function ValidateDemiseDetails()
	{
		if(document.getElementById("lstType").value != "TS")
		{
			if
			(
				document.getElementById("chkDemiseFlagHolder1").checked ||
				document.getElementById("chkDemiseFlagHolder2").checked || 
                document.getElementById("chkDemiseFlagHolder3").checked ||

                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                document.getElementById("chkDemiseFlagHolder4").checked ||
                document.getElementById("chkDemiseFlagHolder5").checked ||
                document.getElementById("chkDemiseFlagHolder6").checked ||
                document.getElementById("chkDemiseFlagHolder7").checked ||
                document.getElementById("chkDemiseFlagHolder8").checked ||
                document.getElementById("chkDemiseFlagHolder9").checked ||
                document.getElementById("chkDemiseFlagHolder10").checked
                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
			)
			return "Demise indicators are allowed only for option Transmission – To Survivor(s)(TS)";
		}
		else
		{
			if(document.getElementById("txtSlipNo").value.trim() == "")
				return "Enter slip no";
			
			if(document.getElementById("txtSourceClientId").value.trim() == "")
				return "Enter source client id";
			
			if(document.getElementById("txtExecutionDate").value.trim() == "")
				return "Enter execution date";
			
            if (document.getElementById("chkDemiseFlagHolder2").disabled && document.getElementById("chkDemiseFlagHolder3").disabled && document.getElementById("chkDemiseFlagHolder4").disabled && document.getElementById("chkDemiseFlagHolder5").disabled && document.getElementById("chkDemiseFlagHolder6").disabled && document.getElementById("chkDemiseFlagHolder7").disabled && document.getElementById("chkDemiseFlagHolder8").disabled && document.getElementById("chkDemiseFlagHolder9").disabled && document.getElementById("chkDemiseFlagHolder10").disabled)
				return "Second holder must be present to use option Transmission – To Survivor(s)(TS)";
			
            if (!document.getElementById("chkDemiseFlagHolder1").checked && !document.getElementById("chkDemiseFlagHolder2").checked && !document.getElementById("chkDemiseFlagHolder3").checked &&
                !document.getElementById("chkDemiseFlagHolder4").checked &&
                !document.getElementById("chkDemiseFlagHolder5").checked &&
                !document.getElementById("chkDemiseFlagHolder6").checked &&
                !document.getElementById("chkDemiseFlagHolder7").checked &&
                !document.getElementById("chkDemiseFlagHolder8").checked &&
                !document.getElementById("chkDemiseFlagHolder9").checked &&
                !document.getElementById("chkDemiseFlagHolder10").checked
               )
				return "At least one demise indicator should be selected to use option Transmission – To Survivor(s)(TS)";

			if(
			((!document.getElementById("chkDemiseFlagHolder1").disabled && document.getElementById("chkDemiseFlagHolder1").checked) || document.getElementById("chkDemiseFlagHolder1").disabled) &&
			((!document.getElementById("chkDemiseFlagHolder2").disabled && document.getElementById("chkDemiseFlagHolder2").checked) || document.getElementById("chkDemiseFlagHolder2").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder3").disabled && document.getElementById("chkDemiseFlagHolder3").checked) || document.getElementById("chkDemiseFlagHolder3").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder4").disabled && document.getElementById("chkDemiseFlagHolder4").checked) || document.getElementById("chkDemiseFlagHolder4").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder5").disabled && document.getElementById("chkDemiseFlagHolder5").checked) || document.getElementById("chkDemiseFlagHolder5").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder6").disabled && document.getElementById("chkDemiseFlagHolder6").checked) || document.getElementById("chkDemiseFlagHolder6").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder7").disabled && document.getElementById("chkDemiseFlagHolder7").checked) || document.getElementById("chkDemiseFlagHolder7").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder8").disabled && document.getElementById("chkDemiseFlagHolder8").checked) || document.getElementById("chkDemiseFlagHolder8").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder9").disabled && document.getElementById("chkDemiseFlagHolder9").checked) || document.getElementById("chkDemiseFlagHolder9").disabled) &&
            ((!document.getElementById("chkDemiseFlagHolder10").disabled && document.getElementById("chkDemiseFlagHolder10").checked) || document.getElementById("chkDemiseFlagHolder10").disabled)
			)
				return "If all account holders are demised then use Transmission - To Nominee(TN) option";
		}
				
		return "Success";
	}
	
	function SetDemiseDetails()
	{
		if(document.getElementById("lstType").value == "TS")
		{
			document.getElementById("chkDemiseFlagHolder1").Checked = false;
			document.getElementById("chkDemiseFlagHolder2").Checked = false;
            document.getElementById("chkDemiseFlagHolder3").Checked = false;

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.getElementById("chkDemiseFlagHolder4").Checked = false;
            document.getElementById("chkDemiseFlagHolder5").Checked = false;
            document.getElementById("chkDemiseFlagHolder6").Checked = false;
            document.getElementById("chkDemiseFlagHolder7").Checked = false;
            document.getElementById("chkDemiseFlagHolder8").Checked = false;
            document.getElementById("chkDemiseFlagHolder9").Checked = false;
            document.getElementById("chkDemiseFlagHolder10").Checked = false;
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
			
			if(document.getElementById("hdnRequestMode").value.trim() == "VIEW")
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = true;
				document.getElementById("chkDemiseFlagHolder2").disabled = true;
                document.getElementById("chkDemiseFlagHolder3").disabled = true;

                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                document.getElementById("chkDemiseFlagHolder4").disabled = true;
                document.getElementById("chkDemiseFlagHolder5").disabled = true;
                document.getElementById("chkDemiseFlagHolder6").disabled = true;
                document.getElementById("chkDemiseFlagHolder7").disabled = true;
                document.getElementById("chkDemiseFlagHolder8").disabled = true;
                document.getElementById("chkDemiseFlagHolder9").disabled = true;
                document.getElementById("chkDemiseFlagHolder10").disabled = true;
                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
			}
			else
			{
				document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
				document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");

                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
                document.getElementById("chkDemiseFlagHolder4").disabled = (document.getElementById("txtFourthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder5").disabled = (document.getElementById("txtFifthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder6").disabled = (document.getElementById("txtSixthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder7").disabled = (document.getElementById("txtSeventhHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder8").disabled = (document.getElementById("txtEighthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder9").disabled = (document.getElementById("txtNinthHolderName").value.trim() == "");
                document.getElementById("chkDemiseFlagHolder10").disabled = (document.getElementById("txtTenthHolderName").value.trim() == "");
                /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
			}

			if(document.getElementById("chkDemiseFlagHolder1").disabled)
				document.getElementById("hdnDemiseFlagHolder1").value = ' ';
			else if(document.getElementById("chkDemiseFlagHolder1").checked)
				document.getElementById("hdnDemiseFlagHolder1").value = 'Y';
			else
				document.getElementById("hdnDemiseFlagHolder1").value = 'N';
			
			if(document.getElementById("chkDemiseFlagHolder2").disabled)
				document.getElementById("hdnDemiseFlagHolder2").value = ' ';
			else if(document.getElementById("chkDemiseFlagHolder2").checked)
				document.getElementById("hdnDemiseFlagHolder2").value = 'Y';
			else
				document.getElementById("hdnDemiseFlagHolder2").value = 'N';
			
			if(document.getElementById("chkDemiseFlagHolder3").disabled)
				document.getElementById("hdnDemiseFlagHolder3").value = ' ';
			else if(document.getElementById("chkDemiseFlagHolder3").checked)
				document.getElementById("hdnDemiseFlagHolder3").value = 'Y';
			else
                document.getElementById("hdnDemiseFlagHolder3").value = 'N';

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            if (document.getElementById("chkDemiseFlagHolder4").disabled)
                document.getElementById("hdnDemiseFlagHolder4").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder4").checked)
                document.getElementById("hdnDemiseFlagHolder4").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder4").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder5").disabled)
                document.getElementById("hdnDemiseFlagHolder5").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder5").checked)
                document.getElementById("hdnDemiseFlagHolder5").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder5").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder6").disabled)
                document.getElementById("hdnDemiseFlagHolder6").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder6").checked)
                document.getElementById("hdnDemiseFlagHolder6").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder6").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder7").disabled)
                document.getElementById("hdnDemiseFlagHolder7").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder7").checked)
                document.getElementById("hdnDemiseFlagHolder7").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder7").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder8").disabled)
                document.getElementById("hdnDemiseFlagHolder8").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder8").checked)
                document.getElementById("hdnDemiseFlagHolder8").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder8").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder9").disabled)
                document.getElementById("hdnDemiseFlagHolder9").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder9").checked)
                document.getElementById("hdnDemiseFlagHolder9").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder9").value = 'N';

            if (document.getElementById("chkDemiseFlagHolder10").disabled)
                document.getElementById("hdnDemiseFlagHolder10").value = ' ';
            else if (document.getElementById("chkDemiseFlagHolder10").checked)
                document.getElementById("hdnDemiseFlagHolder10").value = 'Y';
            else
                document.getElementById("hdnDemiseFlagHolder10").value = 'N';
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
		}
		else
		{
			document.getElementById("hdnDemiseFlagHolder1").value = ' ';
			document.getElementById("hdnDemiseFlagHolder2").value = ' ';
            document.getElementById("hdnDemiseFlagHolder3").value = ' ';

            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.getElementById("hdnDemiseFlagHolder4").value = ' ';
            document.getElementById("hdnDemiseFlagHolder5").value = ' ';
            document.getElementById("hdnDemiseFlagHolder6").value = ' ';
            document.getElementById("hdnDemiseFlagHolder7").value = ' ';
            document.getElementById("hdnDemiseFlagHolder8").value = ' ';
            document.getElementById("hdnDemiseFlagHolder9").value = ' ';
            document.getElementById("hdnDemiseFlagHolder10").value = ' ';
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
        }

        if (document.getElementById("hdnRequestMode").value.trim() != "VIEW") {
            document.getElementById("chkDemiseFlagHolder1").disabled = (document.getElementById("txtSourceClientName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder2").disabled = (document.getElementById("txtSecondHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder3").disabled = (document.getElementById("txtThirdHolderName").value.trim() == "");

           /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR start*/
            document.getElementById("chkDemiseFlagHolder4").disabled = (document.getElementById("txtFourthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder5").disabled = (document.getElementById("txtFifthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder6").disabled = (document.getElementById("txtSixthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder7").disabled = (document.getElementById("txtSeventhHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder8").disabled = (document.getElementById("txtEighthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder9").disabled = (document.getElementById("txtNinthHolderName").value.trim() == "");
            document.getElementById("chkDemiseFlagHolder10").disabled = (document.getElementById("txtTenthHolderName").value.trim() == "");
            /*Name -: SiddheshG| 21/11/2025|P3NomineeCIRCULAR End*/
        }
	}
	
	function txtSourceClientId_OnChange()
    {
		ClearDescription('txtSourceClientName');
            GET_DECRIPTION_FOR_CODE('ACCTTRAN', 'HOLDER', document.getElementById('txtSourceClientId').value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName,txtFourthHolderName,txtFifthHolderName,txtSixthHolderName,txtSeventhHolderName,txtEighthHolderName,txtNinthHolderName,txtTenthHolderName');
		SetDemiseDetails();
	}

	function BodyOnLoad()
	{
		InitializeMenuArea();
		addhandlers(document.all);
		BodyOnLaod();
		lstType_OnChanged("OnLoad");
		txtSourceClientId_OnChange();	
		strAccoutTransmissionClient = getKeyValueSetting('HardCodedSlipForTransmissionInst','NSDL') ;	

            //Naumans | 30 March 2026 | Phase 3 toggling add
            var NOMINEEPHASE3 = getKeyValueSetting('UDIFFDPM_SUPPORT_NOMINEEPHASE3', 'NSDL');
            alert(NOMINEEPHASE3);
            if (NOMINEEPHASE3 == 'N') {
                document.all("txtFourthHolderName").style.display = "none";
                document.all("txtFifthHolderName").style.display = "none";
                document.all("txtSixthHolderName").style.display = "none";
                document.all("txtSeventhHolderName").style.display = "none";
                document.all("txtEighthHolderName").style.display = "none";
                document.all("txtNinthHolderName").style.display = "none";
                document.all("txtTenthHolderName").style.display = "none";
                document.all("chkDemiseFlagHolder4").style.display = "none";
                document.all("chkDemiseFlagHolder5").style.display = "none";
                document.all("chkDemiseFlagHolder6").style.display = "none";
                document.all("chkDemiseFlagHolder7").style.display = "none";
                document.all("chkDemiseFlagHolder8").style.display = "none";
                document.all("chkDemiseFlagHolder9").style.display = "none";
                document.all("chkDemiseFlagHolder10").style.display = "none";
                document.all("trNominee4").style.display = "none";
                document.all("trNominee5").style.display = "none";
                document.all("trNominee6").style.display = "none";
                document.all("trNominee7").style.display = "none";
                document.all("trNominee8").style.display = "none";
                document.all("trNominee9").style.display = "none";
                document.all("trNominee10").style.display = "none";
                document.all("lblchkDemiseFlagHolder4").style.display = "none";
                document.all("lblchkDemiseFlagHolder5").style.display = "none";
                document.all("lblchkDemiseFlagHolder6").style.display = "none";
                document.all("lblchkDemiseFlagHolder7").style.display = "none";
                document.all("lblchkDemiseFlagHolder8").style.display = "none";
                document.all("lblchkDemiseFlagHolder9").style.display = "none";
                document.all("lblchkDemiseFlagHolder10").style.display = "none";
                

                var ddlNominee = document.getElementById("ddlNominee");
                // Clear all options
                ddlNominee.options.length = 0;

                // Add only 1, 2, 3
                ddlNominee.options.add(new Option("1", "1"));
                ddlNominee.options.add(new Option("2", "2"));
                ddlNominee.options.add(new Option("3", "3"));

                // ? Assign selected value (example: select "3")
                ddlNominee.value = "1";   // change to "1" or "2" if needed
            }
		
	}
		</script>
	</HEAD>
	<body onload="BodyOnLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 40px">
			<form id="AccountTransmissionInstruction" method="post" runat="server">
				<TABLE id="MainPanel" border="0" cellSpacing="0" cellPadding="0" width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Height="20px" Width="328px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Account Transfer Cum Transmission</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Height="8px" WIDTH="392px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
						<TD>
							<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="90%">
								<TR>
									<TD style="width:20%">Type</TD>
									<TD width="30%"><SELECT style="WIDTH: 213px" id="lstType" onchange="lstType_OnChanged('OnlstTypeChange')" name="lstType"
											runat="server">
											<OPTION selected value="0">--Select Type---</OPTION>
											<OPTION value="AC">Transmission– Account Transfer(AC)</OPTION>
											<OPTION value="TS">Transmission– To Survivor(s)(TS)</OPTION>
											<OPTION value="TN">Transmission– To Nominee(TN)</OPTION>
											<OPTION value="TC">Transmission– Court Order/Legal Heir(s)TC)</OPTION>
										</SELECT></TD>
									<TD width="20%">Business Date</TD>
									<TD align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtBusinessDate" class="InputText" tabIndex="-1"
											readOnly maxLength="10" size="8" name="txtBusinessDate" runat="server"></TD>
								</TR>
								<tr>
									<td>Slip No</td>
									<td><INPUT style="WIDTH: 46px; HEIGHT: 20px" id="txtSlipSeries" class="InputText" maxLength="8"
											size="4" name="txtSlipNo" runat="server"><INPUT style="WIDTH: 91px; HEIGHT: 20px" id="txtSlipNo" class="InputText" onchange="GET_DECRIPTION_FOR_CODE('ACCTTRAN','HOLDER',document.all('txtSourceClientId').value,'txtSourceClientName,txtSecondHolderName,txtThirdHolderName,txtFourthHolderName,txtFifthHolderName,txtSixthHolderName,txtSeventhHolderName,txtEighthHolderName,txtNinthHolderName,txtTenthHolderName');"
											maxLength="16" size="11" name="Text1" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSlipSearch" class="InputButton" onclick="cmdSearchInwardSlips_onclick();"
											runat="server" value="Save">...</BUTTON></td>
									<td>Execution Date</td>
									<td align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtExecutionDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtExecutionDate" runat="server"></td>
								</tr>
                             	<tr>
									<td></td>
									<td></td>
									<td>Document Received Date</td>
									<td align="left"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtDocumentRecivedDate" class="InputText" value="dd/mm/yyyy"
											maxLength="10" width="96" size="8" height="20" name="txtDocumentRecivedDate" runat="server"></td>
								</tr>
								<tr>
									<td style="HEIGHT: 28px">Client Id</td>
									<td style="HEIGHT: 28px"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtSourceClientId" class="InputText" onchange="txtSourceClientId_OnChange();"
											maxLength="8" width="137" height="20" name="txtSourceClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchSourceClient" class="InputButton"
											onclick="cmdSearchSourceClient_Onclick();" runat="server" value="Save">...</BUTTON></td>
									<td style="HEIGHT: 28px" colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSourceClientName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtSourceClientName" runat="server"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnSupressWarnings" value="N" size="1" type="hidden"
											name="hdnSupressWarnings" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRequestMode" size="1" type="hidden" name="hdnRequestMode"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="txtInstId" size="1" type="hidden" name="txtInstId"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnRejectionCode" size="1" type="hidden" name="hdnRejectionCode"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnInstCode"  type="hidden" name="hdnInstCode"
											runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnCcid" value="0" size="1" type="hidden"
											name="hdnCcid" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnMktType" value="0" size="1" type="hidden"
											name="hdnMktType" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder1" value=" " size="1" type="hidden"
											name="hdnDemiseFlagHolder1" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder2" value=" " size="1" type="hidden"
											name="hdnDemiseFlagHolder2" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder3" value=" " size="1" type="hidden"
											name="hdnDemiseFlagHolder3" runat="server">

                                            <%--Name -: SiddheshG| 21/11/2025|3NomineeCIRCULAR start --%>
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder4" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder4" runat="server">
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder5" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder5" runat="server">
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder6" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder6" runat="server">
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder7" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder7" runat="server">
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder8" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder8" runat="server">
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder9" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder9" runat="server">
                                            <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnDemiseFlagHolder10" value=" " size="1" type="hidden" name="hdnDemiseFlagHolder10" runat="server">
                                            <%--Name -: SiddheshG| 21/11/2025|3NomineeCIRCULAR End --%>
                                        
                                        
                                           <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnstatus" value=" " size="1" type="hidden"
											name="hdnstatus" runat="server"><INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnNOOFNOMINEE"   type="hidden"
											name="hdnNOOFNOMINEE" runat="server"></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSecondHolderName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtThirdHolderName" runat="server" Enabled="False"></td>
								</tr>
								<tr>
									<td></td>
									<td><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnLastModifiedOn" size="1" type="hidden"
											name="Hidden1" runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnClientId" size="1" type="hidden" name="Hidden1"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnInstCount" size="1" type="hidden" name="hdnInstCount"
											runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnSuppressWarnings" size="1" type="hidden"
											name="hdnSuppressWarnings" runat="server"><INPUT style="WIDTH: 13px; HEIGHT: 19px" id="hdnWarnings" size="1" type="hidden" name="hdnWarnings"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnBoStatus" size="1" type="hidden" name="hdnBoStatus"
											runat="server"><INPUT style="WIDTH: 8px; HEIGHT: 19px" id="hdnHasWarnings" size="1" type="hidden" name="hdnHasWarnings"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnEntryBy" size="1" type="hidden" name="hdnEntryBy"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnTransMode" size="1" type="hidden" name="hdnTransMode"
											runat="server"><INPUT style="WIDTH: 14px; HEIGHT: 19px" id="hdnSessionUserId" size="1" type="hidden" name="hdnSessionUserId"
											runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 14px; HEIGHT: 19px" id="hdnTransNo" size="1" type="hidden"
											name="hdnSessionUserId" runat="server"></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtThirdHolderName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtISINShortName" runat="server"></td>
								</tr>

                                <%--Name -: SiddheshG| 21/11/2025|3NomineeCIRCULAR start --%>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtFourthHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtFourthHolderName" runat="server"></td>
                               </tr>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtFifthHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtFifthHolderName" runat="server"></td>
                               </tr>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSixthHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtSixthHolderName" runat="server"></td>
                               </tr>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtSeventhHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtSeventhHolderName" runat="server"></td>
                               </tr>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtEighthHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtEighthHolderName" runat="server"></td>
                               </tr>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNinthHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtNinthHolderName" runat="server"></td>
                               </tr>
                               <tr>
                                   <td></td>
                                   <td></td>
                                   <td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtTenthHolderName" class="InputText" tabIndex="-1"
                                           readOnly width="271" size="44" height="20" name="txtTenthHolderName" runat="server"></td>
                               </tr>
                               <%--Name -: SiddheshG| 21/11/2025|3NomineeCIRCULAR End --%>


								<TR id="trAccountClosuer">
									<TD style="HEIGHT: 6px">Initiate Account Closure</TD>
									<TD style="HEIGHT: 6px" colSpan="1"><INPUT id="chkAccountClosure" onclick="chkAccountClosure_Ojnclick ()" type="checkbox" name="chkAccountClosure"
											runat="server"> &nbsp;
									</TD>
                                     <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-109 --%>
                                    <TD style="HEIGHT: 6px">Delay reason for Transaction Processing</TD>
                                    <TD style="HEIGHT: 6px" colSpan="1"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtDelayReforTraProces" class="InputText" tabIndex="-1"
											 width="271" size="100" height="20" name="txtDelayReforTraProces" runat="server"></TD>

                                     <%--Name -: Nauman shaikh| 09/09/2025|CIRCULAR-109 --%>
								</TR>
                                 <%--Name -: SiddheshG| 21/11/2025|3NomineeCIRCULAR start --%>
								<TR id="trDemiseFlags">
									<TD style="HEIGHT: 6px">Demise Indicator</TD>
									<TD style="HEIGHT: 6px" colSpan="3"><INPUT id="chkDemiseFlagHolder1" type="checkbox" runat="server">&nbsp;First 
										Holder <INPUT id="chkDemiseFlagHolder2" type="checkbox" runat="server">&nbsp;Second 
										Holder <INPUT id="chkDemiseFlagHolder3" type="checkbox" runat="server">&nbsp;Third Holder
                                        <INPUT id="chkDemiseFlagHolder4" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder4" id="lblchkDemiseFlagHolder4">Fourth Holder</label>
                                        <INPUT id="chkDemiseFlagHolder5" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder5" id="lblchkDemiseFlagHolder5">Fifth Holder</label> 
                                        <INPUT id="chkDemiseFlagHolder6" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder6" id="lblchkDemiseFlagHolder6">Sixth Holder</label>
                                        <INPUT id="chkDemiseFlagHolder7" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder7" id="lblchkDemiseFlagHolder7">Seventh Holder</label>
                                        <INPUT id="chkDemiseFlagHolder8" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder8" id="lblchkDemiseFlagHolder8">Eighth Holder</label>
                                        <INPUT id="chkDemiseFlagHolder9" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder9" id="lblchkDemiseFlagHolder9">Ninth Holder</label>
                                        <INPUT id="chkDemiseFlagHolder10" type="checkbox" runat="server">&nbsp;<label for="chkDemiseFlagHolder10" id="lblchkDemiseFlagHolder10">Tenth Holder</label>
									</TD>
								</TR>
                                    <%--Name -: SiddheshG| 21/11/2025|3NomineeCIRCULAR End --%>
								<TR style="DISPLAY: none" id="trInstType">
									<TD style="HEIGHT: 6px">Instruction Type</TD>
									<TD style="HEIGHT: 6px" colSpan="2"><INPUT id="optInterDP" onclick="optNSDL_OnChange('NSDL');" value="Inter DP" CHECKED type="radio"
											name="InstCode" runat="server">&nbsp;Inter DP <INPUT id="optAcctTransfer" onclick="optNSDL_OnChange('NSDL');" value="Account Transfer"
											type="radio" name="InstCode" runat="server">&nbsp;Account Transfer</TD>
									<TD style="HEIGHT: 6px"></TD>
								</TR>
								<tr id="trTotalnominee">
                                    <td>Total Number of nominee</td>
                                    <td><select id="ddlNominee" name="ddlNominee"  style="WIDTH: 100px" onchange="Shownumnerofnominee('OnlstTypeChange')" runat="server">
                                        <option selected value="1">1</option>
                                        <option value="2" >2</option>
                                        <option value="3" >3</option>
                                        <option value="4" >4</option>
                                        <option value="5" >5</option>
                                        <option value="6" >6</option>
                                        <option value="7" >7</option>
                                        <option value="8" >8</option>
                                        <option value="9" >9</option>
                                        <option value="10" >10</option>
                                        </select></td>
                                    </tr>
                                <tr>
                                    <td>
                                        <asp:label runat="server" ID="lblNominee1" Text="<B>NOMINEE1</B>"></asp:label>
                                    </td>
                                </tr>
									<td>Target Depository</td>
									<td><INPUT id="optNSDL" onclick="optNSDL_OnChange('NSDL');" value="NSDL" CHECKED type="radio"
											name="optTargetDepository" runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSL" onclick="optNSDL_OnChange('CDSL');" value="CDSL" type="radio" name="optTargetDepository"
											runat="server" style="width: 20px"> CDSL</td>
									<td></td>
									<td></td>
								</tr>
                                
                                
								<tr id="trNSDLDP" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDPId" class="InputText" onchange="txtDpId_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchDPId" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtNSDLDPName" runat="server"></td>
								</tr>
								<TR id="trNSDLClient" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientId" class="InputText" onchange="txtTargetClientId_OnChange();"
											maxLength="8" width="137" height="20" name="txtTargetClientId" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchTargetClient" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientName" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtNSDLClientName" runat="server"></TD>
								</TR>
								<tr id="trCDSLClient" runat="server">
									<td>CDSL Client Id</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtToClientId" class="InputText" maxLength="16"
											size="16" name="txtToClientId" runat="server">
                                        <INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdnLastPage" size="1" type="hidden"
											name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdnCurrentPage" size="1" type="hidden"
											name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdnTotalPage" size="1" type="hidden"
											name="hdnUserId" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 8px; HEIGHT: 20px" id="hdntotpage" size="1" type="hidden"
											name="hdnUserId" runat="server"></td>
									<td></td>
									<td></td>
								</tr>
                               <tr id="trFirstNominee"><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px"  id="txtSharepercentNominee1" class="InputText" maxLength="3" 
											size="16" name="txtSharepercentNominee1" runat="server"></td>
                                   </tr>
                               <tr id="trNominee2" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee2" Text="<B>NOMINEE2</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNOMINEE2" onclick="optNSDL_OnChange('NSDLNominee2')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE2"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNOMINEE2" onclick="optNSDL_OnChange('CDSLNominee2')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE2" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE2" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee2" class="InputText" onchange="txtDpIdNominee2_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee2" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON1" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee2" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee2" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE2" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee2" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee2" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON2" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee2" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee2" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE2" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee2" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee2" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee2" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee2" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>
                                <tr id="trNominee3" > 
                                   <td colspan="4" >
                                   <table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td>
                                        <asp:label runat="server" ID="Nominee3" Text="<B>NOMINEE3</B>"></asp:label>
                                    </td>
                                        <%--<td></td> <td></td><td></td>--%>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%"><INPUT id="optNSDLNominee3" onclick="optNSDL_OnChange('NSDLNominee3');" value="NSDL" CHECKED type="radio" name="optNominee3"
											 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee3" onclick="optNSDL_OnChange('CDSLNominee3');" value="CDSL" type="radio" name="optNominee3"
											runat="server"> CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE3" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDPIdNominee3" class="InputText" onchange="txtDPIdNominee3_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee3" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON3" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee3" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtNSDLDPNameNominee3" runat="server"></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE3" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee3" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee3" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON4" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee3" class="InputText" tabIndex="-1"
											readOnly width="271" size="44" height="20" name="txtNSDLClientNameNominee3" runat="server"></TD>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE3" runat="server">
									<td>CDSL Client Id</td>
									<td  colspan="2"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee3" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee3" runat="server">
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee3" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee3" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>
                    <%--SiddheshG|20112025|NSDL Circular start--%>
                                         <tr id="trNominee4" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee4" Text="<B>NOMINEE4</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee4" onclick="optNSDL_OnChange('NSDLNominee4')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE4"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee4" onclick="optNSDL_OnChange('CDSLNominee4')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE4" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE4" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee4" class="InputText" onchange="txtDpIdNominee4_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee4" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON5" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee4" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee4" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE4" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee4" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee4" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON6" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee4" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee4" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE4" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee4" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee4" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee4" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee4" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                           <tr id="trNominee5" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee5" Text="<B>NOMINEE5</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee5" onclick="optNSDL_OnChange('NSDLNominee5')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE5"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee5" onclick="optNSDL_OnChange('CDSLNominee5')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE5" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE5" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee5" class="InputText" onchange="txtDpIdNominee5_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee5" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON7" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee5" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee5" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE5" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee5" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee5" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON8" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee5" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee5" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE5" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee5" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee5" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee5" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee5" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                                 <tr id="trNominee6" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee6" Text="<B>NOMINEE6</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee6" onclick="optNSDL_OnChange('NSDLNominee6')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE6"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee6" onclick="optNSDL_OnChange('CDSLNominee6')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE6" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE6" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee6" class="InputText" onchange="txtDpIdNominee6_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee6" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON9" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee6" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee6" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE6" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee6" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee6" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON10" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee6" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee6" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE6" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee6" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee6" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee6" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee6" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                           <tr id="trNominee7" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee7" Text="<B>NOMINEE7</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee7" onclick="optNSDL_OnChange('NSDLNominee7')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE7"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee7" onclick="optNSDL_OnChange('CDSLNominee7')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE7" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE7" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee7" class="InputText" onchange="txtDpIdNominee7_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee7" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON11" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee7" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee7" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE7" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee7" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee7" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON12" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee7" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee7" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE7" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee7" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee7" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee7" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee7" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                    
         <tr id="trNominee8" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee8" Text="<B>NOMINEE8</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee8" onclick="optNSDL_OnChange('NSDLNominee8')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE8"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee8" onclick="optNSDL_OnChange('CDSLNominee8')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE8" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE8" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee8" class="InputText" onchange="txtDpIdNominee8_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee8" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON13" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee8" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee8" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE8" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee8" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee8" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON14" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee8" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee8" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE8" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee8" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee8" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee8" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee8" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                    
         <tr id="trNominee9" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee9" Text="<B>NOMINEE9</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee9" onclick="optNSDL_OnChange('NSDLNominee9')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE9"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee9" onclick="optNSDL_OnChange('CDSLNominee9')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE9" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE9" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee9" class="InputText" onchange="txtDpIdNominee9_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee9" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON15" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee9" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee9" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE9" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee9" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee9" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON16" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee9" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee9" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE9" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee9" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee9" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee9" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee9" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                           <tr id="trNominee10" > 
                                  <td colspan="4"  >
                                   <table  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellPadding="0" width="100%" >
                                       <tr>
                                    <td style="width:inherit">
                                        <asp:label runat="server" ID="Nominee10" Text="<B>NOMINEE10</B>"></asp:label>
                                    </td>
                                        <td></td> <td></td><td></td>
                                </tr>
                                    <tr>
									<td style="width:20%">Target Depository</td>
									<td style="width:30%">
                                        <INPUT id="optNSDLNominee10" onclick="optNSDL_OnChange('NSDLNominee10')" value="NSDL" CHECKED type="radio" 
										name="optNOMINEE10"	 runat="server">&nbsp;NSDL&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT id="optCDSLNominee10" onclick="optNSDL_OnChange('CDSLNominee10')" value="CDSL" type="radio"   
											runat="server" name="optNOMINEE10" > CDSL</td>
								</tr>
								<tr id="trNSDLDPNOMINEE10" runat="server">
									<td>NSDL&nbsp;DP ID</td>
									<td align="left"><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtDpIdNominee10" class="InputText" onchange="txtDpIdNominee10_OnChange();"
											value="IN" maxLength="8" width="137" height="20" name="txtDPIdNominee10" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON17" class="InputButton" onclick="cmdSearchDPId_Onclick();"
											runat="server">...</BUTTON></td>
									<td colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLDPNameNominee10" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLDPNameNominee10" runat="server"></td>
                                    <td></td>
								</tr>
								<TR id="trNSDLclientidDPNOMINEE10" runat="server">
									<TD>NSDL Client Id</TD>
									<TD align="left"><INPUT style="WIDTH: 137px; HEIGHT: 20px" id="txtTargetClientIdNominee10" class="InputText" 
											maxLength="8" width="137" height="20" name="txtTargetClientIdNominee10" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="BUTTON18" class="InputButton"
											onclick="cmdSearchTargetClient_Onclick();" runat="server" value="Save">...</BUTTON></TD>
									<TD colSpan="2"><INPUT style="WIDTH: 285px; HEIGHT: 20px" id="txtNSDLClientNameNominee10" class="InputText" tabIndex="-1"
											 width="271" size="44" height="20" name="txtNSDLClientNameNominee10" runat="server"></TD>
                                    <td></td>
								</TR>
								<tr id="trCDSLclientidDPNOMINEE10" runat="server">
									<td>CDSL Client Id</td>
									<td colspan="2" ><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtCDSLClientIdNominee10" class="InputText" maxLength="16"
											size="16" name="txtCDSLClientIdNominee10" runat="server">
                                        </td>
                                    
                                            </tr>
                                       <tr><td>Share Percentage(%)</td> 
                                   <td><INPUT style="WIDTH: 136px; HEIGHT: 20px" id="txtSharepercentNominee10" class="InputText" maxLength="2"
											size="16" name="txtSharepercentNominee10" runat="server"></td>
                                   </tr>
                                       </table>
                                       </td>
                                   </tr>

                    <%--SiddheshG|20112025|NSDL Circular start--%>
								<tr id="TransferReasonCode" runat="server">
									<td>Transfer Reason Code</td>
									<td style="HEIGHT: 21px"><SELECT id="ddlTransferReasonCode" name="ddlTransferReasonCode" runat="server">
											<option selected value="0">--Select--</option>
										</SELECT>
									</td>
									<td><input id="hdnTransferMode" type="hidden" runat="server"></td>
									<td></td>
								</tr>
								<TR>
									<TD >Remarks</TD>
									<TD colSpan="3" > <INPUT style="WIDTH: 507px; HEIGHT: 20px" id="txtRemarks" class="InputText" maxLength="20"
											width="202" size="77" height="20" name="txtRemarks" runat="server"></TD>
								</TR>
								<tr>
									<td style="width:20%">Reason &amp; Consideration</td>
									<td style="HEIGHT: 27px" colSpan="3"> <INPUT style="WIDTH: 264px; HEIGHT: 20px" id="txtInstPurpose" class="InputText" maxLength="255"
											width="202" size="38" height="20" name="txtInstPurpose" runat="server">&nbsp;<BUTTON style="WIDTH: 20px; HEIGHT: 20px" id="cmdInstPurposeHelp" class="InputButton" onclick="cmdSearchInstPurpose_Onclick();"
											name="cmd" runat="server" value="...">...</BUTTON>&nbsp;<INPUT style="WIDTH: 215px; HEIGHT: 20px" id="txtInstConsideration" class="InputText" maxLength="255"
											width="202" size="28" height="20" name="txtInstConsideration" runat="server"></td>
								</tr>
								<TR>
									<TD>Billable Flag</TD>
									<TD colSpan="3">
										<P><INPUT id="chkDPBillable" onclick="chkDPBillable_OnClick();" type="checkbox" runat="server">&nbsp;DP 
											Billable&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="chkNSDLBillable" onclick="chkNSDLBillable_OnClick();" type="checkbox" name="Checkbox1"
												runat="server">&nbsp;Applicable For NSDL Bill 
											Waiver&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										</P>
									</TD>
								</TR>
								<tr vAlign="top">
									<td>Document Checklist</td>
									<td colSpan="3"><asp:checkboxlist id=ChklstDocumentRecieved runat="server" Height="32px" Width="488px" DataTextField="DOCUMENT_DESCRIPTION" DataValueField="DOCUMENT_ID" RepeatColumns="2" RepeatDirection="Horizontal" DataSource="<%# oDVRequiredDocuments %>">
										</asp:checkboxlist></td>
								</tr>
								<tr>
									<td colSpan="4" align="right"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdSetRejectionReason" class="inputButton"
											onclick="return cmdSetRejectionReason_onclick();" value="Set Reason" type="button" name="cmdSetRejectionReason"
											runat="server">&nbsp; <INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton" onclick="return CheckSelection('CANCEL');"
											value="Cancel" type="submit" name="cmdCancel" runat="server">&nbsp; <INPUT style="WIDTH: 80px; HEIGHT: 20px" id="cmdReject" class="inputButton" onclick="return CheckSelection('REJECT');"
											value="Reject" type="submit" name="cmdReject" runat="server">&nbsp; <INPUT accessKey="L" style="WIDTH: 80px; HEIGHT: 20px" id="cmdRelease" class="inputbutton"
											onclick="return cmdRelease_OnClick();" value="Release" type="submit" name="cmdRelease" runat="server">&nbsp;
										<INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSave" class="InputButton"
											onclick="return ValidateInputForm();" value="Save" type="submit" name="cmdOnlySave"
											runat="server">&nbsp;<INPUT accessKey="F" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfirm" class="InputButton"
											onclick="return ValidateInputForm();" value="Confirm" type="submit" name="cmdConfirm" runat="server">&nbsp;<BUTTON accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
											onclick="ClearDetails()" runat="server">Clear</BUTTON>&nbsp;<BUTTON accessKey="B" style="WIDTH: 80px; HEIGHT: 20px" id="cmdBack" class="InputButton"
											runat="server">Back</BUTTON></td>
								</tr>
							</table>
					<TR>
						<TD>
							<asp:button accessKey="{" style="DISPLAY: none" id="cmdFirst" designtimesp="32050" runat="server"
								CssClass="InputButton" Width="24px" Height="18px" Text="<<"></asp:button><asp:button accessKey="<" style="DISPLAY: none" id="CmdPrev" runat="server" Height="18px" Width="24px"
								CssClass="Inputbutton" Text="<" CausesValidation="False"></asp:button><asp:label id="lblPageDetails" runat="server" Width="144px"></asp:label>&nbsp;&nbsp;
							<asp:button accessKey=">" style="DISPLAY: none" id="cmdNext" runat="server" Height="18px" Width="26px"
								CssClass="Inputbutton" Text=">" CausesValidation="False"></asp:button>
							<asp:button accessKey="}" style="DISPLAY: none" id="cmdLast" designtimesp="32054" runat="server"
								CssClass="InputButton" Width="23px" Height="18px" Text=">>"></asp:button><asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
					</TR>
					<tr id="trXmlTransmissionSecurityDetails" runat="server">
						<td colSpan="4">
							<div style="WIDTH: 100%; HEIGHT: 200px; OVERFLOW: auto" id="divXmlTransmissionSecurityDtls"><asp:xml id="xmlTransmissionSecurityDetails" runat="server" TransformSource="css/TransmissionSecurityDetails.xslt"></asp:xml></div>
						</td>
					</tr>
					<TR id="trReleaseAllInstXML">
						<TD colSpan="4">
							<div style="WIDTH: 100%; HEIGHT: 132px; OVERFLOW: auto" id="divResultForReleaseAllInst"><asp:xml id="XmlReleaseAllInst" runat="server" TransformSource="css/ReleaseAllInstruction.xslt"></asp:xml></div>
						</TD>
					</TR>
				</TABLE>
				<table style="WIDTH: 928px; HEIGHT: 237px" width="928">
					<TR id="SignatureHead">
						<TD width="50%" colSpan="2" align="left"><b>Client Signature</b></TD>
						<TD width="50%" colSpan="2" align="left"><b>POA Signature</b></TD>
					</TR>
					<TR id="SignatureFrame">
						<TD width="50%" colSpan="2" align="left"><IFRAME style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 220px" id="frmClientSignature"></IFRAME>
						</TD>
						<TD width="50%" colSpan="2" align="left"><IFRAME style="BACKGROUND-COLOR: transparent; WIDTH: 100%; HEIGHT: 220px" id="frmPOASignature"></IFRAME>
						</TD>
					</TR>
				</table>
				</TD></TR></TABLE></form>
		</DIV>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Messages</u></span>
		</div>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
	</body>
</HTML>

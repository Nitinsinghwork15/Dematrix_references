<%@ Page language="c#" Codebehind="INST_RecoView.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.INST_RecoView" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_Activity</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>

	var selectedCC ;
	var selectedMarket ;
		
	function getScannedSlipInputs()
	{
		var tdisp = document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value  + '~' + document.all("hdnSlipNo").value;
		return document.all("hdnInstructionCode").value + '~' + document.all("hdnSlipSeries").value  + '~' + document.all("hdnSlipNo").value  + '~' + document.all("hdnExecDate").value + '~' + "CDSL";
		
	}
	function getScannedSlip(InstCode,SlipSeries,SlipNo)
	{
		document.all("frmScanSign").style.display="inline";
		document.all("frmScanSign").src="../CDSL/ViewScannedSlip.aspx?reqId=VIEW_SLIP&INST_CODE="+InstCode +"&SLIP_SERIES="+SlipSeries +"&SLIP_NO=" + SlipNo;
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
	function SelectAll(action)
	{
		for(var i=0;i<document.all.length;i++)
		{
			var ele = document.all(i);
			if(ele.name == "cmbAction")
			{
				ele.options[0].selected = true;
				for(var j=0; j < ele.options.length; j++)
				{
					cmbAction_click(action,ele.options[j].title,false);
				}
				for(var j=0; j < ele.options.length; j++)
				{
					if(ele.options[j].text == action)
					{
						ele.options[j].selected = true;
						cmbAction_click(action,ele.options[j].title,true);
						break;
					}
				}
			}
		}
	}

	function cmdSearchLocations_onclick() 
		{
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{	
			document.all("txtLocation").value=retVal.LocationId; 
			}
        }
	function SelectAllPendingReleaseCheckBoxes(Status)
	{	
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkPendingRelease")
			{
				ele.checked=Status;
			}
		}
	}
	
	function SelectAllCancelCheckBoxes(Status)
	{	
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkCancelInst")
			{
				//chkCancelInst_Onclick(ele.title,Status);
				ele.checked=Status;
			}
		}
	}
	function SelectAllRejectCheckBoxes(Status)
	{	
		for(var i=0;i<document.all.length;i++)
		{
			var ele=document.all(i);
			if(ele.name=="chkRejectInst")
			{
				ele.checked=Status;
			}
		}
	}


function GetReasons(inst_code,REJ_REASON_CODE,inst_id)
{
				     
	URL="../CDSL/INST_RejectionReasons.aspx?MODE=Show&InstCode=" + inst_code +"&REASON_CODE=" + REJ_REASON_CODE +"&REJECTION_REASON_SUBTYPE="+document.all("chk_Rejections"+inst_id).value;
	window.showModalDialog(URL);
}

function cmdSetRejectionReason_onclick()
{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = document.all("hdnInstructionCode").value;		
		var retVal = window.showModalDialog("../CDSL/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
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

function onbodyload()
{
	addhandlers(document.all);
	
	for(var i=0;i<document.all.length;i++)
	{
		var ele = document.all(i);
		if(ele.name == "cmbAction")
		{
			if(ele.options.length == 1)
				ele.style.display = "none";
		}
	}
}

function HideErrors()
{
 	var oMsgData = new Object();
	oMsgData.MsgHeader="";
	oMsgData.MsgDetails=document.all("trReleaseAllInstXML").innerHTML;
	window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:500px;dialogHeight:200px"); 
}

function CancelInst()
{
	if(document.all("hdnRejectionCode").value == "0")
		{
			alert ("Please select reason for cancellation.");
			return false;		 
		}				
}

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       
       // numbers  
        if (e.name == "txtSlipNoFrm" ||
			e.name == "txtSlipNoTo" ||
			e.name == "txtFromClientId" ||
			e.name == "txtToClientId" )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;
        }	

        else if (e.name == "txtLocation" ||
				e.name == "txtSlipSeris" ||
				 e.name == "txtEntryBy" )
        {        
			e.onkeypress = new Function ("eventHandler('FILTER')") ;	
        }
        
        else if ( e.name == "txtInstructionNoFrm" || 
				 e.name == "txtInstructionNoTo" )
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER_FILTER')") ;	
        }
        else if (e.name == "txtINstructionIdFrm" ||
				 e.name == "txtINstructionIdTo" )
		{
		e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		}
        else if (e.name == "txtEntryOnFrm" ||
					e.name == "txtEntryOnTo")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
	}
	function cmdProcess_onclick()
	{
		var bIsRecordSelected = false;
		for(var i=0;i<document.all.length;i++)
		{
			var ele = document.all(i);
			try
			{
				if(ele.name == "cmbAction" && ele.options.length != 1)
				if(ele.options[1].selected || ele.options[2].selected || ele.options[3].selected)
				{
					bIsRecordSelected = true;
					break;
				}
			}
			catch(e){}
		}
		if(!bIsRecordSelected)
		{
			alert("Please atleast one record to Release, Reject or Cancel");
			return false;
		}
		return confirm('Are you sure to process?');
	}
		</script>
	</HEAD>
	<body onload="addhandlers(document.all);onbodyload();">
		<DIV style="Z-INDEX: 101; LEFT: 0px; VISIBILITY: visible; WIDTH: 100%; POSITION: absolute; TOP: 0px">
			<form id="INST_Activity" method="post" runat="server">
				<TABLE id="pnlResultDisplay" width="100%">
					<TR>
						<TD vAlign="top" noWrap align="left"><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 80px; HEIGHT: 20px"
								onclick="return cmdSetRejectionReason_onclick();" type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server">&nbsp;
							<INPUT class="inputButton" id="cmdProcess" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
								value="Process" name="cmdProcess" runat="server" onclick="return cmdProcess_onclick();">
						</TD>
						<TD align="left"><asp:label id="lblReleaseAll" style="DISPLAY: none" runat="server">ReleaseAll</asp:label></TD>
						<TD vAlign="top" align="right"><INPUT id="hdnPanelDisplay" type="hidden" size="5" name="Hidden1" runat="server"><INPUT id="hdn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdn" runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
								runat="server"><INPUT id="hdnSlipSeries" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="hdnSlipSeries" runat="server"><INPUT id="hdnSlipNo" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
								name="hdnSlipNo" runat="server"><INPUT id="hdnBoStatusForSlip" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="hdnSlipNo" runat="server"><INPUT id="hdnSlipOpMode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="hdnSlipOpMode" runat="server"><INPUT id="hdnInstCodeForSlip" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="hdnInstCodeForSlip" runat="server"><INPUT id="Text1" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
								name="hdnInstCodeForSlip" runat="server"><INPUT id="hdnExecDate" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
								name="hdnExecDate" runat="server"><INPUT id="hdnSlipMode1ForQ" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="hdnSlipMode1ForQ" runat="server">&nbsp;<INPUT id="hdnClientId" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text" size="1"
								name="hdnClientId" runat="server"><INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnRejectionCode" runat="server"> <INPUT id="hdnCommand" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnCommand"
								runat="server"> <INPUT id="hdnInstructionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnInstructionCode" runat="server"> <INPUT id="hdnCcid" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnCcid" runat="server"> <INPUT id="hdnMktType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
								name="hdnMktType" runat="server"><INPUT id="hdnInstId" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
								runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="txthdnDpmStatus" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnDpmStatus" runat="server"> <INPUT id="hdnSelectedItem" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="txthdnInstCode" style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type="text"
								size="1" name="txthdnInstCode" runat="server"> <INPUT id="hdnCurrentPage" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnNumberOfRecords" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnNumberOfRecords" runat="server"><INPUT id="hdnSetDefaultDates" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1"
								name="hdnSetDefaultDates" runat="server"><INPUT id="Hidden1" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnHasWarnings" style="WIDTH: 8px; HEIGHT: 19px" type="hidden" size="1" name="hdnHasWarnings"
								runat="server">
							<asp:label id="lblTotalRecords" runat="server" Width="144px"></asp:label></TD>
					</TR>
					<TR id="trInstSearchXML">
						<TD colSpan="3">
							<!--style="OVERFLOW: auto; WIDTH: 720px; HEIGHT: 210px"-->
							<div id="divResult" style="WIDTH: 100%"><asp:xml id="XmlInstructionLookup" runat="server"></asp:xml></div>
							<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
								value="../CDSL/Help/1033/help_InstructionSearch.htm" name="hdnHelpFileName"></TD>
					</TR>
					<TR id="trReleaseAllInstXML">
						<TD colSpan="3">
							<div id="divResultForReleaseAllInst" style="HEIGHT: 210px"><asp:xml id="XmlReleaseAllInst" runat="server" TransformSource="css/InstructionLookupSlipRecounciliation.xslt"></asp:xml></div>
						</TD>
					</TR>
				</TABLE>
				<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
					runat="server"></SPAN></div>
			</form>
		</DIV>
	</body>
</HTML>

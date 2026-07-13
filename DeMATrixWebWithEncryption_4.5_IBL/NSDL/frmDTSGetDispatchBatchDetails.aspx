<%@ Page language="c#" Codebehind="frmDTSGetDispatchBatchDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSGetDispatchBatchDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Existing Documents</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script> 
	function body_onload()
	{
	}
	
	function cmdSubmit_onclick()
	{
	
		var countAcc="";
		var countRej="";
		var countHold="";
		var iAcc=0;
		var iRej=0;
		var iHold=0;
		
		chkCollectionAcc = document.getElementsByName("optAcc");
		chkCollectionRej = document.getElementsByName("optRej");
		chkCollectionHold = document.getElementsByName("optHold");
		
		countAcc  = chkCollectionAcc.length;
		countRej  = chkCollectionRej.length;
		countHold  = chkCollectionHold.length;
		
		//alert(countRej)
		for (i=0 ; i < countAcc ; i ++)	
		{
			if (chkCollectionAcc.item(i).checked)  	
			iAcc=1;
		}
		for (i=0 ; i < countRej ; i ++)	
		{
			if (chkCollectionRej.item(i).checked)  	
			iRej=1;
		}
		for (i=0 ; i < countHold ; i ++)	
		{
			if (chkCollectionHold.item(i).checked)  	
			iHold=1;
		}
		if(iAcc==0 && iRej==0 && iHold==0)
		{
			alert ("Please select record(s) to Accept/Reject");
			return false;
		}
		else
		{
			return true;
		}
		
	}
	function cmdCancel_onclick()
	{
		//window.returnValue = null ;	
		//window.close(); 		
	
	}
	function cmdClear_onclick()
	{
		window.close(); 
	}
	
	function GetReasons(Doc_type,InwardId,REJ_REASON_CODE)
		{
			var URL="";
			if(document.all("hdnReasonType").value== "HOLD")
			{
				URL="../nsdl/DTS_RejectionReasons.aspx?MODE=ShowHold&DocType=" + Doc_type +"&InwardId=" + InwardId+"&REASON_CODE="+REJ_REASON_CODE;
			}
			else
			{
				URL="../nsdl/DTS_RejectionReasons.aspx?MODE=ShowRej&DocType=" + Doc_type +"&InwardId=" + InwardId+"&REASON_CODE="+REJ_REASON_CODE;
			}
			window.showModalDialog(URL);
		}
		
	function cmdSetRejectionReason_onclick(sDocTpe)
	{	
	
			var rejectionReasonCode ; 		
			var retVal ; 				
			rejReasonCode  = document.all("hdnRejectionCode").value ;
			document.all("hdnDocTypeCode").value=sDocTpe;
			
			var oArg = new Object();		 
			oArg.rejReasonCode  = rejReasonCode ;	
				
			oArg.DocumentCode  = document.all("hdnDocTypeCode").value;
			if(document.all("hdnReasonType").value != "")
			{
				oArg.ReasonType=document.all("hdnReasonType").value;
			}
			
			var retVal = window.showModalDialog("../nsdl/Frame_DTS_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
			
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

		</script>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="frmDTSGetDispatchBatchDetails" name="frmDTSGetDispatchBatchDetails" method="post"
			target="tmpFrame" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 688px; POSITION: absolute; TOP: 8px; HEIGHT: 108px"
				cellSpacing="1" cellPadding="1" width="688" border="1">
				<TR>
					<TD colSpan="4">
						<asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="328px">HO Received Batch Document Details</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="4"><asp:xml id="XmlDTSHOReceippt" runat="server" TransformSource="css/VIewDTSDispatchBatch.xslt"></asp:xml></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT id="hdnDocTypeCode" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnDocTypeCode" runat="server"><INPUT id="hdnReasonType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnReasonType" runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
							name="hdnRejectionCode" runat="server"><INPUT id="hdnBatchNo" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnBatchNo" runat="server"><INPUT id="hdnReceiptMode" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnReceiptMode" runat="server"><INPUT id="hdnUserId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							name="hdnUserId" runat="server"><INPUT class="inputbutton" id="cmdSubmit" style="WIDTH: 64px; HEIGHT: 20px" onclick="return cmdSubmit_onclick();"
							tabIndex="8" type="submit" value="Submit" name="cmdSubmit" runat="server"></TD>
				</TR>
			</TABLE>
		</form>
		<IFRAME id="tmpFrame" style="DISPLAY: none; Z-INDEX: 102; LEFT: 27px; WIDTH: 374px; POSITION: absolute; TOP: 295px; HEIGHT: 15px"
			name="tmpFrame"></IFRAME>
	</body>
</HTML>

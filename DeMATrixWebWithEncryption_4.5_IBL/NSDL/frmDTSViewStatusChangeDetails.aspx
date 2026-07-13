<%@ Page language="c#" Codebehind="frmDTSViewStatusChangeDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSViewStatusChangeDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Document Status Change</title>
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
	
	chkCollection = document.getElementById("chkAcc")   ;
		count  = chkCollection.length;
		alert(count);
		return false;
		/*
		
		for (i=0 ; i < count ; i ++)	
		{
		if (chkCollection.item(i).checked)  	
		return true ;
		
		}
		alert ("Please select record(s) to release ");		 
		return false ;
		var chkList ;
		var checkSum;
		checkSum = 0;
		chkList = document.all("chkStatus");
		
		for(var i=0;i<chkList.length;i++)
		{
			if(chkList[i].checked)
			{
				checkSum = (checkSum * 1) + (chkList[i].value * 1);
			}
		}
			
			if(checkSum == 0)
			{
				alert("Records not selected");
				return false;
			}
			var sSlipSeries;
			if(document.all("txtSlipSeries").value != "")
			{
				sSlipSeries	=document.all("txtSlipSeries").value;
			}
			else
			{
				sSlipSeries=null;
			}
			var sSlipNo;
			if(document.all("txtSlipNo").value !="")
			{
				sSlipNo =document.all("txtSlipNo").value;
			}*/
			//alert();
			//alert(Request.Form["chkAccept"]);
			/*var sBatchNo="1";
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var sURL = "frmDTSViewStatusChangeDetails.aspx?MODE=SUBMIT&BatchNo="+sBatchNo;
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;	
			alert(szReply);		
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
				//return false;
			}
			
			else
			{
				//alert("Details Saved Successfully.");
				window.close();
			}
		return false;*/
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
		</script>
</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="frmDTSViewStatusChangeDetails" name="frmDTSViewStatusChangeDetails" method="post"
			runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 688px; POSITION: absolute; TOP: 8px; HEIGHT: 56px"
				cellSpacing="1" cellPadding="1" width="688" border="1">
				<TR>
					<TD colSpan="4"><asp:xml id="XmlDTSStatusDetais" runat="server" TransformSource="css/VIewDTSStatusChange.xslt"></asp:xml></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

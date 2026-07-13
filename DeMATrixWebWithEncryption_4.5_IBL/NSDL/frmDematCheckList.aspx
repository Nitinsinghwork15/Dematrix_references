<%@ Page language="c#" Codebehind="frmDematCheckList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDematCheckList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Demat CheckList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script> 
	function body_onload()
	{
	}
	
	function cmdSave_onclick()
	{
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
			}
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
			var sURL = "frmDematCheckList.aspx?MODE=SAVE&SlipNo="+sSlipNo+"&SlipSeries="+sSlipSeries+"&ChkSum="+checkSum;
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
			
			else
			{
				//alert("Details Saved Successfully.");
				window.close();
			}
		return false;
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
		<form id="INST_RejectionReasons" name="INST_RejectionReasons" method="post" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; LEFT: 8px; WIDTH: 424px; POSITION: absolute; TOP: 8px; HEIGHT: 108px"
				cellSpacing="1" cellPadding="1" width="424" border="1">
				<TR>
					<TD style="HEIGHT: 15px" colSpan="4"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Width="272px">Demat CheckList</asp:label></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 16px" colSpan="3">Slip No</TD>
					<TD style="HEIGHT: 16px"><INPUT class="InputText" id="txtSlipSeries" style="WIDTH: 61px; HEIGHT: 20px" tabIndex="1"
							type="text" maxLength="8" size="4" name="txtSlipNo" runat="server" disabled>&nbsp;<INPUT class="inputText" id="txtSlipNo" style="WIDTH: 108px; HEIGHT: 20px" type="text"
							maxLength="18" size="12" name="txtSlipNo" runat="server" disabled></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 19px" colSpan="3"></TD>
					<TD style="HEIGHT: 20px"></TD>
				</TR>
				<TR>
					<TD colSpan="4"><asp:xml id="XmlDematCheckList" runat="server" TransformSource="css/DematCheckList.xslt"></asp:xml></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 64px; HEIGHT: 20px" onclick="return cmdSave_onclick();"
							tabIndex="8" type="submit" value="Save" name="cmdSave"> <INPUT class="inputbutton" id="cmdClear" onclick="cmdClear_onclick()" style="WIDTH: 64px; HEIGHT: 20px"
							type="button" value="Close" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

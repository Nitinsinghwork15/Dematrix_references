<%@ Page language="c#" Codebehind="frmDTSGetBatchDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmDTSGetBatchDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Existing Documents</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet >
<script> 
	function body_onload()
	{
	
	}
	
	function cmdDelete_onclick()
	{
	
		var count="";
		chkCollection = document.getElementsByName("chkDelete");
		count  = chkCollection.length;
		for (i=0 ; i < count ; i ++)	
		{
		if (chkCollection.item(i).checked)  	
		return true ;
		
		}
		alert ("Please select record(s) to Delete");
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
<body onload=body_onload() MS_POSITIONING="GridLayout">
<form id=frmDTSGetBatchDetails name=frmDTSGetBatchDetails method=post 
target=tmpFrame runat="server">
<TABLE id=PnlRejectionReason 
style="Z-INDEX: 101; LEFT: 8px; WIDTH: 688px; POSITION: absolute; TOP: 8px; HEIGHT: 108px" 
cellSpacing=1 cellPadding=1 width=688 border=1>
  <TR>
    <TD colSpan=4>
<asp:label id=lblTitle runat="server" Width="328px" CssClass="pageTitle">HO Dispatch Batch Document Details</asp:label></TD></TR>
  <TR>
    <TD colSpan=4><asp:xml id=XmlDTSBatchDetails runat="server" TransformSource="css/VIewDTSBatchDetails.xslt"></asp:xml></TD></TR>
  <TR>
    <TD align=right colSpan=4><INPUT id=hdnBatchNo 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      name=hdnBatchNo runat="server"><INPUT id=hdnUserId 
      style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
      name=hdnUserId runat="server"><INPUT 
      id=hdnDispatchMode style="WIDTH: 20px; HEIGHT: 19px" type=hidden 
      maxLength=2 size=1 name=hdnDispatchMode 
      runat="server"><INPUT class=inputbutton id=cmdDelete style="WIDTH: 64px; HEIGHT: 20px" onclick="return cmdDelete_onclick();" tabIndex=8 type=submit value=Delete name=cmdDelete runat="server"></TD></TR></TABLE></FORM><IFRAME 
id=tmpFrame 
style="DISPLAY: none; Z-INDEX: 102; LEFT: 27px; WIDTH: 374px; POSITION: absolute; TOP: 295px; HEIGHT: 15px" 
name=tmpFrame></IFRAME>
	</body>
</HTML>

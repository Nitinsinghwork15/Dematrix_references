<%@ Page language="c#" Codebehind="DTS_RejectionReasons.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.DTS_RejectionReasons" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>DTS_RejectionReasons</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script> 
	function body_onload()
	{
	
	if(document.all("hdnMode").value=="ShowHold" || document.all("hdnMode").value=="ShowRej")
	{
		document.all("cmdDone").style.display="NONE";
		document.all("cmdCancel").style.display="NONE";
		
		return;
	}
	else
	{
		document.all("cmdDone").style.display="inline";
		document.all("cmdCancel").style.display="inline";
	}
	var oArgrequest = window.dialogArguments;
	
	if (document.all("hdnDocCode").value=="" || document.all("hdnReasonType").value=="")
		{					
			document.all("hdnDocCode").value = oArgrequest.DocumentCode ;
			document.all("hdnReasonType").value = oArgrequest.ReasonType ;					
			document.forms("DTS_RejectionReasons").submit();							
		}		
	
	if (oArgrequest.rejReasonCode != "nothing"  )								
		{			
			var otable  ;			
			otable = document.all("tblRejReasons");			
			var count ;			
			count = otable.all.length;			
			for(var i=0 ;i<count ; i++)
				{			
					if (otable.all.item(i).type == 'checkbox')				
						{
							if ((otable.all.item(i).value & oArgrequest.rejReasonCode) !=0)
								{
									otable.all.item(i).checked = true ;						
								} 
						}
			
				 }
				 
		 }
	}
	
	function cmdDone_onclick()
	{
		var retValue ; 
		var oTable ;
		retValue =  0 ;
		oTable = document.getElementById("tblRejReasons");		
		var i = 0 ;
		while (i!= oTable.all.length )
		{		
			if (oTable.all.item(i).type == 'checkbox')							
			if (oTable.all.item(i).checked )			
			retValue  += oTable.all.item(i).value * 1;						
			i++;							
		}							
		window.returnValue = retValue;
		
		window.close(); 		
	}
	function cmdCancel_onclick()
	{
		window.returnValue = null ;	
		window.close(); 		
	
	}
		</script>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="DTS_RejectionReasons" name="DTS_RejectionReasons" method="post" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 8px"
				cellSpacing="1" cellPadding="1" width="70%" border="1">
				<TR>
					<TD colSpan="3">Document Rejection/ On Hold&nbsp;reason <INPUT id="hdnRejectionCode" style="WIDTH: 38px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
							runat="server"> <INPUT id="hdnDocCode" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1" name="hdnDocCode"
							runat="server"> <INPUT id="hdnMode" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
							runat="server"><INPUT id="hdnReasonType" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1" name="hdnReasonType"
							runat="server">
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">
						<TABLE id="tblRejReasons" cellSpacing="1" cellPadding="1" width="300" border="1" runat="server">
							<TR>
								<TD></TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">&nbsp;</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD><INPUT class="inputButton" id="cmdDone" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdDone_onclick()"
							type="button" value="Done" name="cmdDone"></TD>
					<TD><INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdCancel_onclick()"
							type="button" value="Cancel" name="cmdCancel"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

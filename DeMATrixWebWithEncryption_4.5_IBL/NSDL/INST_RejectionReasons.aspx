<%@ Page language="c#" Codebehind="INST_RejectionReasons.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_RejectionReasons" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_RejectionReasons</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<script> 
	function body_onload()
	{
	if(document.all("hdnMode").value=="Show")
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
	if (document.all("hdnInstCode").value=="")
		{					
			document.all("hdnInstCode").value = oArgrequest.InstructionCode ;					
			document.forms("INST_RejectionReasons").submit();							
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
			retValue  = retValue + oTable.all.item(i).value * 1+",";					
			i++;							
		}	
		retValue=retValue.substring(0,retValue.length-1)	
		if(retValue.length>=31)	
		alert("These many rejection reason not supported, please deselect few of them.");	
		else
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
	<body MS_POSITIONING="GridLayout" onload="body_onload()">
		<form id="INST_RejectionReasons" name="INST_RejectionReasons" method="post" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; POSITION: absolute; TOP: 8px; LEFT: 8px"
				cellSpacing="1" cellPadding="1" width="70%" border="1">
				<TR>
					<TD colSpan="3">Rejection reason <INPUT id="hdnRejectionCode" style="WIDTH: 38px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
							runat="server"> <INPUT id="hdnInstCode" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstCode"
							runat="server"> <INPUT id="hdnMode" style="WIDTH: 36px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
							runat="server">
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">
						<div style="HEIGHT:275px; OVERFLOW:auto">
							<TABLE id="tblRejReasons" cellSpacing="1" cellPadding="1" width="300" border="1" runat="server">
								<TR>
									<TD></TD>
								</TR>
							</TABLE>
						</div>
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">&nbsp;</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD>
						<INPUT class="inputButton" id="cmdDone" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdDone_onclick()"
							type="button" value="Done" name="cmdDone"></TD>
					<TD>
						<INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdCancel_onclick()"
							type="button" value="Cancel" name="cmdCancel"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

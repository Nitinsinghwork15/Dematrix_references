<%@ Page language="c#" Codebehind="RejectionReasons.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.RejectionReasons" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RejectionReasons</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT>
		var bflag;	
	function body_onload() 
	{
	
	var oArgrequest = window.dialogArguments;	
	bflag="LOAD"
	if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
	{	
	if (oArgrequest.operation != "nothing"  )								
	{
		document.all("hdnRejectionCode").value 
			= oArgrequest.rejReasonCode;					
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
  }
		
			
	function cmdDone_onclick()
	{
		
		var retValue ; 
		var oTable ;
		bflag="DONE";
		retValue =  0 ;
		oTable = document.getElementById("tblRejReasons");		
		var i = 0 ;
		while (i!= oTable.all.length )
		{		
			if (oTable.all.item(i).type == 'checkbox')							
			if (oTable.all.item(i).checked )		
			retValue  = retValue + oTable.all.item(i).value * 1+",";								
			//retValue  += oTable.all.item(i).value * 1;						
			i++;							
		}	
		retValue=retValue.substring(0,retValue.length-1)
		if(retValue.length>=31)	
		alert("These many rejection reason not supported, please deselect few of them.");	
		else
		{						
			window.returnValue = retValue;	
			window.close(); 
		}		
	}		
	function cmdCancel_onclick()
	{
		if(bflag!="DONE")
		{
			window.returnValue = null ;
			window.close();
		}
	}
		</SCRIPT>
	</HEAD>
	<body onload="body_onload()" onunload="cmdCancel_onclick();" MS_POSITIONING="GridLayout">
		<form id="RejectionReasons" method="post" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 8px" cellSpacing="1" cellPadding="1" width="70%" border="1">
				<TR>
					<TD colSpan="3">Rejection reason <INPUT id="hdnRejectionCode" style="WIDTH: 38px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode" runat="server" value=" 0">
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">
						<TABLE id="tblRejReasons" cellSpacing="1" cellPadding="1" width="300" border="1" runat="server">
							<tr>
								<td></td>
							</tr>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD colSpan="3">&nbsp;</TD>
				</TR>
				<TR>
					<TD></TD>
					<TD><INPUT class="inputButton" id="cmdDone" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdDone_onclick()" type="button" value="Done"></TD>
					<TD><INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdCancel_onclick()" type="button" value="Cancel"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

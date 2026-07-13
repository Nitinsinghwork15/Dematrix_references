<%@ Page language="c#" Codebehind="PMLARejectionReasons.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.PMLARejectionReasons" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>PMLARejectionReasons</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<SCRIPT>
				if(!Array.prototype.indexOf) {
					Array.prototype.indexOf = function(needle) {
						for(var i = 0; i < this.length; i++) {
							if(this[i] === needle) {
								return i;
							}
						}
						return -1;
					};
				}
				function body_onload() 
				{
					
					var oArgrequest = window.dialogArguments;	
					if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown")	
					{	
						document.all("hdnRejectionCode").value = oArgrequest.rejReasonCode;
						var ReasonCodes=oArgrequest.rejReasonCode.split(",");		
						var otable  ;
						otable = document.getElementsByTagName("input");			
						var count ;			
						count = otable.length;			
						for(var i=0 ;i<count ; i++)
						{			
							if (otable[i].type == 'checkbox')				
							{
								if (ReasonCodes.indexOf(otable[i].value)!=-1)
								{
									otable[i].checked = true ;						
								}
							}
						}
					}
				}		
				function cmdDone_onclick()
				{
					var retValue ; 
					var oTable ;
					var retDescription='';
					retValue = '' ;
					oTable = document.getElementById("tblRejReasons");		
					var i = 0 ;
					while (i!= oTable.all.length )
					{		
						if (oTable.all.item(i).type == 'checkbox')							
							if (oTable.all.item(i).checked )	
							{
								retValue  = retValue + oTable.all.item(i).value * 1+",";							
								retDescription = retDescription + oTable.all.item(i+1).innerHTML+",";
							}
						//retValue  += oTable.all.item(i).value * 1;						
						i++;							
					}
					if(retValue!='')
					{							
						retValue=retValue.substring(0,retValue.length-1)
						retDescription =retDescription.substring(0,retDescription.length-1)
					}
					var Obj = new Object();
					Obj.retValue = retValue;
					Obj.retDescription = retDescription
					if(retValue.length>=31)	
					alert("These many rejection reason not supported, please deselect few of them.");	
					else
					{
						window.returnValue = Obj;	
						window.close(); 		
					}
				}		
				function cmdCancel_onclick()
				{
					window.returnValue = null ;
					window.close();
				}
		</SCRIPT>
	</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<form id="RejectionReasons" method="post" runat="server">
			<TABLE id="PnlRejectionReason" style="Z-INDEX: 101; POSITION: absolute; TOP: 8px; LEFT: 8px"
				cellSpacing="1" cellPadding="1" width="70%" border="1">
				<TR>
					<TD colSpan="3">Rejection reason <INPUT id="hdnRejectionCode" style="WIDTH: 38px; HEIGHT: 19px" type="hidden" size="1" name="hdnRejectionCode"
							runat="server">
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
					<TD><INPUT class="inputButton" id="cmdDone" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdDone_onclick()"
							type="button" value="Done"></TD>
					<TD><INPUT class="inputbutton" id="cmdCancel" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdCancel_onclick()"
							type="button" value="Cancel"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

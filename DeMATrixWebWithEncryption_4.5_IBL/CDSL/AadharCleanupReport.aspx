<%@ Page language="c#" Codebehind="AadharCleanupReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AadharCleanupReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AadharCleanupReport</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script type="text/javascript">
		
		function onLoad()
		{
		 InitializeMenuArea();
		 var genericMask  = ",.[]!@#$%^&*_\\'{}<>?+=|-/\"";    
		 document.getElementById("txtToDate").onkeydown =new Function("date_onkeydown();");
		 document.getElementById("txtFromDate").onkeydown =new Function("date_onkeydown();");
		 document.getElementById("txtFromClientId").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
		 document.getElementById("txtToClientId").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
		 document.getElementById("txtToClientDPID").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
		 document.getElementById("txtFromClientDPID").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
		}
		function cmdSearchClient_OnClick(Id)
		{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{ 
				if(Id=="cmdSearchFromClient")
				{
				 document.getElementById("txtFromClientId").value=retVal.ClientId.substring(8,16);
				 }
				 if(Id=="cmdSearchToClient")
				{
				 document.getElementById("txtToClientId").value=retVal.ClientId.substring(8,16);
				}
			
			}
	    }
	    function Validation()
		{
		      var strMsg="";
		      var Flag=false;
		      if(document.getElementById("txtFromClientId").value=="")
		      {
					// Do Nothing
					//Flag=true;
					//strMsg+="Please Enter From Client Id.\n";		      
		      }		
		      else
		      {
				if(document.getElementById("txtFromClientId").value.length <8)
  					{
  						alert("Invalid From Client Id");
  						return false;
  					}
		      }
		      if(document.getElementById("txtToClientId").value=="")
		      {
					// Do Nothing
					//Flag=true;
					//strMsg+="Please Enter To Client Id.\n";		      
		      }  
		      else
		      {
				if(document.getElementById("txtToClientId").value.length <8)
  					{
  						alert("Invalid To Client Id");
  						return false;
  					}
		      } 
		      if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
				{
					var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
					if(!retValCompare)
					{
						Flag=true;
						strMsg = strMsg + "From Date is greater than To Date.\n";
					}
				}   
		      if(document.getElementById("txtFromDate").value=="dd/mm/yyyy")
		      {
		      		// Do Nothing
		      		//Flag=true;
					//strMsg+="Please Enter From Date\n";		      
		      }
		      if(document.getElementById("txtToDate").value=="dd/mm/yyyy")
		      {
		      		// Do Nothing
		      		//Flag=true;
					//strMsg+="Please Enter To Date.\n";		      
		      }		      
		      
		      if(Flag)
		      {
				alert(strMsg);
		        return false;
		      }
		   return true;  
		}
		function onClear()
		{
		  document.getElementById("txtToDate").value="dd/mm/yyyy";
		  document.getElementById("txtFromDate").value="dd/mm/yyyy";
		  document.getElementById("txtFromClientId").value="";
		  document.getElementById("txtToClientId").value="";
		}
		</script>
	</HEAD>
	<body onload="onLoad()">
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
				<h4 class="pagetitle">Aadhar Cleanup Report</h4>
				<br>
				<asp:label id="lblMessage" runat="server" Font-Bold="True" Font-Size="10" Width="80%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<div style="WIDTH: 60%; FLOAT: left">
						<fieldset>
							<table width="100%">
								<tr>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								</tr>
								<tr>
									<td>From Date
									</td>
									<td><input class="inputtext" id="txtFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
											value="dd/mm/yyyy" runat="server" tabindex="1" NAME="txtFromDate"><!--<font color="#ff3333">*</font>-->
									</td>
									<td colspan="2">To <input class="inputtext" id="txtToDate" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy"
											runat="server" tabindex="1" NAME="txtToDate"><!--<font color="#ff3333">*</font>--></td>
								</tr>
								<tr>
									<td align="left" width="20%">From Client Id</td>
									<td align="left">
										<INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext" readOnly
											maxLength="16" size="6" name="txtFromDPID" runat="server"> <input class="inputtext" id="txtFromClientId" style="HEIGHT: 20px" tabIndex="1" maxLength="8"
											size="10" name="txtFromClientId" runat="server" onchange="CopyTo(this.value,'txtToClientId');">
										<INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchFromClient');"
											tabIndex="2" type="button" value="..." name="cmdSearchClient"><!--<font color="#ff3333">*</font>-->
									</td>
									<td colspan="2">To <INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext" readOnly
											maxLength="16" size="6" name="txtToClientDPID" runat="server"> <input class="inputtext" id="txtToClientId" style="HEIGHT: 20px" tabIndex="3" maxLength="8"
											size="10" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchToClient');"
											tabIndex="4" type="button" value="..." name="cmdSearchClient"><!--<font color="#ff3333">*</font>-->
									</td>
								</tr>
								<tr>
									<td colspan="2" align="right">
									</td>
									<td align="right" colspan="2"><INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											onclick="return Validation();" type="submit" value="View Report" name="cmdView" runat="server" tabindex="11">
										<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="return onClear();" type="submit" value="Clear" name="cmdClear" runat="server"
											tabindex="12">
									</td>
								</tr>
							</table>
						</fieldset>
					</div>
				</div>
			</form>
		</div>
	</body>
</HTML>

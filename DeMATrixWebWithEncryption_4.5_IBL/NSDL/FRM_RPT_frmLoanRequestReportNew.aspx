<%@ Page language="c#" Codebehind="FRM_RPT_frmLoanRequestReportNew.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_frmLoanRequestReportNew" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_frmLoanRequestReportNew</title>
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
		<!-- -->
		<script type="text/javascript">
		function onLoad()
		{				
				InitializeMenuArea();
				
		var genericMask  = ",.[]!@#$%^&*_\\'{}<>?+=|-/\"";    
				document.getElementById("txtToDate").onkeydown =new Function("date_onkeydown();");
				document.getElementById("txtFromDate").onkeydown =new Function("date_onkeydown();");
				document.getElementById("txtFromClientId").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
				document.getElementById("txtToClientId").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
				document.getElementById("txtISIN").onkeypress = new Function ("eventHandler('ISIN','"+genericMask +"');");
				
		}
		function cmdSearchClient_OnClick(Id)
		{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{ 
				if(Id=="cmdSearchFromClient")
				{
				 document.getElementById("txtFromClientId").value=retVal.ClientId;
				 }
				 if(Id=="cmdSearchToClient")
				{
				 document.getElementById("txtToClientId").value=retVal.ClientId;
				}
			
			}
	    }
	    function ClearISINDetails()
				{
						document.getElementById("txtISINShortName").value="";
				}
	   
	   function cmdSearchISIN_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{ 
					document.getElementById("txtISIN").value = retVal.Isin;
					document.getElementById("txtISINShortName").value 
					= retVal.CompanyName + "[" + retVal.IsinShortName+"]";						  
			} 			
		}
		function Validation()
		{
		      var strMsg="";
		      var Flag=false;
		      if(document.getElementById("txtFromClientId").value=="")
		      {
					Flag=true;
					strMsg+="Please Enter From Client Id.\n";		      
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
					Flag=true;
					strMsg+="Please Enter To Client Id.\n";		      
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
		      		Flag=true;
					strMsg+="Please Enter From Date\n";		      
		      }
		      if(document.getElementById("txtToDate").value=="dd/mm/yyyy")
		      {
		      		Flag=true;
					strMsg+="Please Enter To Date.\n";		      
		      }
		      if(Flag)
		      {
				alert(strMsg);
		        return false;
		      }
		   onViewReport(); 
		   return true;  
		}
		function onViewReport()
		{			
		   var xml1="";
		   var ExpType="";
		   
		   var FromClientId=document.getElementById("txtFromClientId").value;
		   var ToClientId=document.getElementById("txtToClientId").value;
		   var ISIN=document.getElementById("txtISIN").value;
		   var ISINName=document.getElementById("txtISINName").value;
		   var FromDate=document.getElementById("txtFromDate").value;
		   var ToDate=document.getElementById("txtToDate").value;
		   var BusinessDate=new Date().getDate() +"-"+ (new Date().getMonth()+1) +"-"+ new Date().getFullYear();
			
			
		    ExpType=document.getElementById("ExportType").value;
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_ISINWiseLoanRequestDetailsForClient.rpt\">";	
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" + FromClientId + "\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + ToClientId + "\" TYPE=\"INT\" SIZE=\"8\" />";
			//xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";
			//xml1 += "<PARAM NAME=\"@ISINShortName\" VALUE=\"" + ISINName + "\" TYPE=\"STRING\" SIZE=\"255\" />";
			xml1 += "<PARAM NAME=\"@FromDate\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@ToDate\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@Remarks\" VALUE=\"\" TYPE=\"STRING\" SIZE=\"255\" />";
			xml1 += "<PARAM NAME=\"@ReportType\" VALUE=\"S\" TYPE=\"STRING\" SIZE=\"10\" />";
			
			
			xml1 += "</PARAMETERS>";			
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			document.getElementById("Rptxml").value = escape(xml1);
			
		}
		
		function onClear()
		{
		  document.getElementById("txtToDate").value="dd/mm/yyyy";
		  document.getElementById("txtFromDate").value="dd/mm/yyyy";
		  document.getElementById("txtFromClientId").value="";
		  document.getElementById("txtISIN").value="";
		  document.getElementById("txtISINShortName").value="";
		  document.getElementById("txtToClientId").value="";
		  document.getElementById("chkPDFExcel").Checked=false;
		}
		
		</script>
</HEAD>
	<body onload="onLoad()">
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
				
				<asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Loan Request Detail Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
				
				<br>
				<asp:label id="lblMessage" runat="server" Font-Bold="True" Font-Size="10" Width="80%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<div style="WIDTH: 50%; FLOAT: left">
						<fieldset>
							<table width="100%">
								<tr>
									<td align="left" width="20%">From Client Id</td>
									<td align="left"><input class="inputtext" id="txtFromClientId" style="HEIGHT: 20px" tabIndex="1" maxLength="8"
											size="10" name="txtFromClientId" runat="server" onchange="CopyTo(this.value,'txtToClientId');">
										<INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchFromClient');"
											tabIndex="2" type="button" value="..." name="cmdSearchClient"><font color="#ff3333">*</font>
									</td>
									<td colspan=2>To 
									<input class="inputtext" id="txtToClientId" style="HEIGHT: 20px" tabIndex="3" maxLength="8"
											size="10" name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchToClient');"
											tabIndex="4" type="button" value="..." name="cmdSearchClient"><font color="#ff3333">*</font>
									</td>
								</tr>
								<tr>
									<TD>ISIN</TD>
									<TD colSpan="3" ><input class="inputtext" id="txtISIN" style="HEIGHT: 20px" tabIndex="5" maxLength="12"
											onchange="ClearISINDetails(); GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',this.value,'txtISINShortName,');"
											size="14" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
											tabIndex="6" name="cmd" runat="server" value="...">...</BUTTON>
										<input class="inputtext" id="txtISINShortName" style="HEIGHT: 20px" readOnly maxLength="140" size="26" name="txtISINShortName" runat="server">
									</TD>
								</tr>
								<tr>
									<td>ISIN Name</td>
									<td colspan="3"><input id="txtISINName" name="txtISINName" tabindex=7 runat="server" class="inputtext" style="HEIGHT: 20px"
											maxlength="255" size="47"></INTPUT>
									</td>
								</tr>
								<tr>
									<td>From Date
									</td>
									<td><input class="inputtext" id="txtFromDate" style="HEIGHT: 20px" maxLength="10"
											size="12" value="dd/mm/yyyy" runat="server" tabindex=8><font color="#ff3333">*</font>
									</td>
									<td colspan=2>To 
									<input class="inputtext" id="txtToDate" style="HEIGHT: 20px" maxLength="10"
											size="12" value="dd/mm/yyyy" runat="server" tabindex=9><font color="#ff3333">*</font></td>
								</tr>
								<tr>
									<td colSpan="4"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="PDF"
											name="ExportType" runat="server"> <INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
											runat="server">
									</td>
								</tr>
								<tr>
									<td colspan="2" align="right">
										<input type="checkbox" runat="server" id="chkPDFExcel" tabindex=10><label for=chkPDFExcel>Excel Export</label>
									</td>
									<td align="right" colspan=2><INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											onclick="return Validation();" type="submit" value="View Report" name="cmdView" runat="server" tabindex=11>
										<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="return onClear();" type="submit" value="Clear" name="cmdClear" runat="server" tabindex=12>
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

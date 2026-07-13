<%@ Page language="c#" Codebehind="FRM_RPT_DematExptionalReport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_DematExptionalReport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_DematExptionalReport</title>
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
				document.getElementById("txtISIN").onkeypress = new Function ("eventHandler('ISIN','"+genericMask +"');");
				document.getElementById("txtNoOfDays").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
				document.getElementById("txtToClientDPID").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
				document.getElementById("txtFromClientDPID").onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
				
				
				if(document.getElementById("hdnModification").value != "")
				{
					var strMod=document.getElementById("hdnModification").value;
					var res=strMod.split(",");											
					for(var i = 0; i < res.length; i++)
					{
							var x=document.getElementById("chk"+res[i]);
							if(x!=null)
							x.checked=true;	
					}						
				}
				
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
		      if(document.getElementById("txtNoOfDays").value=="")
		      {
		      		Flag=true;
					strMsg+="Please Enter No Of Days.\n";		      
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
		   
		   var FromClientId=document.getElementById("txtFromClientDPID").value+document.getElementById("txtFromClientId").value;
		   var ToClientId=document.getElementById("txtToClientDPID").value+document.getElementById("txtToClientId").value;
		   var ISIN=document.getElementById("txtISIN").value;		   
		   if(ISIN == "")
		   {
		   ISIN="NULL";
		   }
		   var NoOfDays=document.getElementById("txtNoOfDays").value;		   
		   var FromDate=document.getElementById("txtFromDate").value;
		   var ToDate=document.getElementById("txtToDate").value;
		   //var BusinessDate=new Date().getDate() +"-"+ (new Date().getMonth()+1) +"-"+ new Date().getFullYear();
		      var ReportType="2";
		   if(document.getElementById("rdType1").checked)
		   {
				ReportType=1;
		   }	
			
		    ExpType=document.getElementById("ExportType").value;
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_DematExceptionReport.rpt\">";	
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FROM_CLIENT\" VALUE=\"" + FromClientId + "\" TYPE=\"INT\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT\" VALUE=\"" + ToClientId + "\" TYPE=\"INT\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\"" + ISIN + "\" TYPE=\"STRING\" SIZE=\"12\" />";			
			xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@NoOfDays\" VALUE=\""+ NoOfDays+ "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@ModificationFor\" VALUE=\"\" TYPE=\"STRING\" SIZE=\"255\" />";			
			xml1 += "<PARAM NAME=\"@ReportType\" VALUE=\""+ ReportType +"\" TYPE=\"INT\" SIZE=\"8\" />";
			
			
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
		  document.getElementById("txtNoOfDays").value="30";		   
		  document.getElementById("chkPDFExcel").Checked=false;
		}
		</script>
	</HEAD>
	<body onload="onLoad()">
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
				<h4>Demat Exception Report</h4>
				<br>
				<asp:label id="lblMessage" runat="server" Font-Bold="True" Font-Size="10" Width="80%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<div style="WIDTH: 60%; FLOAT: left">
						<fieldset>
							<table width="100%">
								<tr>
									<td>Report type</td>
									<td colspan="3">
										<input type="radio" runat="server" id="rdType1" name="ReportType" value="1" checked><label for="rdType1">Changes 
											take place before or after 30 days of Demat request date</label> <input type="radio" runat="server" id="rdType2" name="ReportType" value="2"><label for="rdType2">Off 
											market transaction done within 30 days after dematerializations</label>
									</td>
								</tr>
								<tr>
									<td>From Date
									</td>
									<td><input class="inputtext" id="txtFromDate" style="HEIGHT: 20px" maxLength="10" size="12"
											value="dd/mm/yyyy" runat="server" tabindex="1" NAME="txtFromDate"><font color="#ff3333">*</font>
									</td>
									<td colspan="2">To <input class="inputtext" id="txtToDate" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy"
											runat="server" tabindex="1" NAME="txtToDate"><font color="#ff3333">*</font></td>
								</tr>
								<tr>
									<td align="left" width="20%">From Client Id</td>
									<td align="left">
										<INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext" readOnly
											maxLength="16" size="6" name="txtFromDPID" runat="server"> <input class="inputtext" id="txtFromClientId" style="HEIGHT: 20px" tabIndex="1" maxLength="8"
											size="10" name="txtFromClientId" runat="server" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');">
										<INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchFromClient');"
											tabIndex="2" type="button" value="..." name="cmdSearchClient"><font color="#ff3333">*</font>
									</td>
									<td colspan="2">To <INPUT style="WIDTH: 70px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext" readOnly
											maxLength="16" size="6" name="txtToClientDPID" runat="server"> <input class="inputtext" id="txtToClientId" style="HEIGHT: 20px" tabIndex="3" maxLength="8"
											size="10" name="txtToClientId" runat="server" onchange="addZerosToLeft(this);">
										<INPUT class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchToClient');"
											tabIndex="4" type="button" value="..." name="cmdSearchClient"><font color="#ff3333">*</font>
									</td>
								</tr>
								<tr>
									<TD>ISIN</TD>
									<TD colSpan="3"><input class="inputtext" id="txtISIN" style="HEIGHT: 20px" tabIndex="5" maxLength="12"
											onchange="ClearISINDetails(); GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',this.value,'txtISINShortName');"
											size="14" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
											tabIndex="6" name="cmd" runat="server" value="...">...</BUTTON> <input class="inputtext" id="txtISINShortName" style="HEIGHT: 20px" readOnly maxLength="140"
											size="26" name="txtISINShortName" runat="server">
									</TD>
								</tr>
								<tr>
									<td>No Of Days
									</td>
									<td colspan="3">
										<input class="inputtext" id="txtNoOfDays" runat="server" style="HEIGHT: 20px" tabIndex="6"
											maxLength="12" value="30">
									</td>
								</tr>
								<tr>
									<td>Modification For</td>
									<td colspan="3">
										<input type="checkbox"  id="chk4" Name="ModificationFor" value="4" tabIndex="6"><label for="chk4">Dividend Bank A/c Details</label>
										<input type="checkbox"  id="chk8" Name="ModificationFor" value="8" tabIndex="7"><label for="chk8">Email Id Details</label><br>
										<input type="checkbox"  id="chk16" Name="ModificationFor" value="16" tabIndex="7"><label for="chk16">Contact Phone Information</label>
										<input type="checkbox"  id="chk1024" Name="ModificationFor" value="1024" tabIndex="8"><label for="chk1024">Permanent Address</label><br>
										 <input type="checkbox"  id="chk2048" Name="ModificationFor" value="2048" tabIndex="9"><label for="chk2048">Correspondence Address</label> 
										 <input type="checkbox"  id="chk4096" Name="ModificationFor" value="4096" tabIndex="9"><label for="chk4096">Other Addresses (NRI/Corporate/Holders)</label> 
										 <input type="hidden" id="hdnModification" runat="server" value="4,8,16,1024,2048,4096">
									</td>
								</tr>
								<tr>
									<td colspan="2" align="right">
										<input type="checkbox" runat="server" id="chkPDFExcel" tabindex="10" NAME="chkPDFExcel"><label for="chkPDFExcel">Excel 
											Export</label>
									</td>
									<td align="right" colspan="2"><INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											onclick="return Validation();" type="submit" value="View Report" name="cmdView" runat="server" tabindex="11">
										<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="return onClear();" type="submit" value="Clear" name="cmdClear" runat="server"
											tabindex="12">
									</td>
								</tr>
								<tr>
									<td colSpan="4"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="PDF"
											name="ExportType" runat="server"> <INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
											runat="server">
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

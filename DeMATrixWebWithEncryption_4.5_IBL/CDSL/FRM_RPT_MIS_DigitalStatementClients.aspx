<%@ Page language="c#" Codebehind="FRM_RPT_MIS_DigitalStatementClients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_MIS_DigitalStatementClients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_MIS_DigitalStatementClients</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../Scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function cmdSearchClient_OnClick(Dest)
		{ 
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClient").value=retVal.ClientId.substring(8,16);
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId.substring(8,16);
			return;
		}
		function cmdClear_onclick()
		{			
			document.all("txtFromClient").value = "";
			document.all("txtToClient").value = "";
			document.all("txtEmailId").value = "";	
			document.all("txtStartDate").value = "dd/mm/yyyy";						
			document.all("txtEndDate").value = "dd/mm/yyyy";	
			document.all("lstStatus").value = "All";
			document.all("chkHistData").checked=false;
			return ;
		}
		function configOnclick() 
		{
			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			SetReportConfig(oReturnValue);
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		
		function txtClientId_onBlur(ClientId)
		{
			var isNumber = ClientId.value;
			if(isNumber.length <8 && isNumber.length!=0)
			{
				alert("Invalid Client Id");
				return false;
			}
			else
				return (true);
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClient" || e.name == "txtToClient")
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtStartDate" || e.name == "txtEndDate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				/*
				else if (e.name == "txtEmailId")
				{
					var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmailId').value)");
				}
				*/
			}
			return true;
		}
		function cmdView_onClick()
		{
		
			var Errors ="";
			var sFromCliId=document.all("txtFromClient").value ;
			var sToCliId = document.all("txtToClient").value ;
			var FromDate = document.all("txtStartDate").value; 
			var ToDate = document.all("txtEndDate").value;
			
			if(FromDate=="dd/mm/yyyy" || ToDate=="dd/mm/yyyy")
			{
				alert("Start and End date are mandatory, Enter valid Date details");
				return false;
			}
			if(trim(sFromCliId) == "" && trim(sToCliId) != "")
				{
					Errors =Errors +"Invalid Client Id range.\n";
					document.all("txtFromClient").focus();
				}
			else if(trim(sFromCliId) != "" && trim(sToCliId) == "")
				{
					Errors =Errors +"Invalid Client Id range.\n";
					document.all("txtFromClient").focus();
					
				}	
			else if(trim(sFromCliId) != "" && trim(sToCliId) != "")
				{
					var ClientIdFrom =  parseInt(trim(document.all("txtFromClientDPID").value+sFromCliId));
					var ClientIdTo =  parseInt(trim(document.all("txtToClientDPID").value+sToCliId));
					
					if(ClientIdFrom > ClientIdTo)
					{
						Errors =Errors +"Client Id From cannot be greater than Client To.\n";
						document.all("txtFromClient").focus();
					}
					/*
					else
					{
						return (txtClientId_onBlur(document.all("txtFromClient")));
						return (txtClientId_onBlur(document.all("txtToClient")));
					}
					*/
					 
				}
			if(!ValidateDate(FromDate))
				Errors = Errors + "\n Invalid Serach Filter From Date";
			if(FromDate != "dd/mm/yyyy" || ToDate != "dd/mm/yyyy")
			{
				if (FromDate == "dd/mm/yyyy")
				{
					alert("Enter valid Start Date");
					return false;
				}
				if (ToDate == "dd/mm/yyyy")
				{
					alert("Enter valid End Date");
					return false;
				}
			
			}
			if(!ValidateDate(ToDate))
				Errors = Errors + "\n Invalid Serach Filter To Date";			
				if((FromDate != "dd/mm/yyyy") || (ToDate != "dd/mm/yyyy"))
				{
					var retValCompare = compareDates(FromDate,ToDate);
					if(retValCompare==false)
					{
					alert("Error, Start Date is greater than End Date.");
					return false;
					}
				}
			if(Errors != "")
			{
				alert(Errors);
				return false;
			}
			
			var ClientIdFrom;
			var ClientIdTo;
			var FromDate;
			var ToDate;
			var EmailId;
			var Status;
			var HistData;
			var Display;
			
			if(document.all("txtFromClient").value!="")
				ClientIdFrom= document.all("txtFromClientDPID").value+document.all("txtFromClient").value;
			else
				ClientIdFrom = document.all("txtFromClientDPID").value+'00000000';
			if(document.all("txtToClient").value!="")
				ClientIdTo = document.all("txtToClientDPID").value+document.all("txtToClient").value;
			else
				ClientIdTo =document.all("txtToClientDPID").value+'99999999';
				
			if(document.all("txtStartDate").value!="dd/mm/yyyy")
				FromDate = document.all("txtStartDate").value;
			else
				FromDate=null;
			if(document.all("txtEndDate").value!="dd/mm/yyyy")
				ToDate=document.all("txtEndDate").value;
			else
				ToDate=null;
				
			if(document.all("txtEmailId").value!="")
			EmailId = document.all("txtEmailId").value;
			else
			EmailId=null;
			
			if(document.all("lstStatus").value!="All")
			Status = document.all("lstStatus").value;
			else
			Status="All";
			
			if(document.all("chkHistData").checked)
			HistData = "Y";
			else
			HistData="N";
			
			Display=document.all("DisplayType").value;
			var ExpType=document.all("ExportType").value;
			var xml1="";
		    xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_MIS_DigitalStatementClients.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@FROM_CLIENTID\" VALUE=\"" + ClientIdFrom + "\" TYPE=\"VARCHAR\" SIZE=\"16\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENTID\" VALUE=\"" + ClientIdTo + "\" TYPE=\"VARCHAR\" SIZE=\"16\" />";
		    xml1 += "<PARAM NAME=\"@Email_id\" VALUE=\"" + EmailId + "\" TYPE=\"VARCHAR\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@Status\" VALUE=\"" + Status + "\" TYPE=\"VARCHAR\" SIZE=\"30\" />";
			xml1 += "<PARAM NAME=\"@IncludeHistData\" VALUE=\"" + HistData + "\" TYPE=\"VARCHAR\" SIZE=\"1\" />";
			xml1 += "</PARAMETERS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("RptXml").value = escape(xml1);
			return true	;
		}
		 
		function body_onload()
		{
			var businessDate = window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			if(document.all("txtStartDate").value == "dd/mm/yyyy")
			{
				document.all("txtStartDate").value =  businessDate;
				document.all("txtEndDate").value= businessDate;
			}
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload()">
		<DIV style="POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="FRM_RPT_Inst_NRITransactions" method="post" runat="server">
				<table>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="264px">Digital Statement Clients Report</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 20px" colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="142px"></asp:label><INPUT style="WIDTH: 16px; HEIGHT: 20px" id="hdnSessionUserId" size="1" type="hidden" name="Hidden1"
								runat="server"></TD>
					</TR>
				</table>
				<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 540px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
					id="Table2" border="0" cellSpacing="0" cellPadding="1">
					<TR>
						<TD style=" HEIGHT: 23px">Client Id</TD>
						<TD style="HEIGHT: 23px"><INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext"
								readOnly maxLength="16" size="6" name="txtFromDPID" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtFromClient" class="inputtext"
								onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" maxLength="8" name="txtFromClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('FROM');" value="..." type="button" name="cmdFromSearchClient">&nbsp;To
							<INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext"
								readOnly maxLength="16" size="6" name="txtToClientDPID" runat="server"> <INPUT style="Z-INDEX: 0; WIDTH: 70px; HEIGHT: 20px" id="txtToClient" class="inputtext"
								onchange="addZerosToLeft(this);" maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton"
								onclick="cmdSearchClient_OnClick('TO');" value="..." type="button" name="cmdToSearchClient"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 61px; HEIGHT: 3px">Email Id</TD>
						<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT style="Z-INDEX: 0; WIDTH: 200px; HEIGHT: 20px" id="txtEmailId" class="inputtext"
								maxLength="50" name="txtEmailId" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 61px; HEIGHT: 3px">Status</TD>
						<TD style="WIDTH: 309px; HEIGHT: 3px"><SELECT id="lstStatus" runat="server" NAME="lstStatus">
							</SELECT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 61px; HEIGHT: 23px">Start Date</TD>
						<TD style="WIDTH: 309px; HEIGHT: 23px"><INPUT style="Z-INDEX: 0; WIDTH: 77px; HEIGHT: 20px" id="txtStartDate" class="inputtext"
								value="dd/mm/yyyy" maxLength="10" size="7" name="txtFromDate" runat="server">&nbsp;<font color="red">*</font>&nbsp;End&nbsp;Date
							<INPUT style="Z-INDEX: 0; WIDTH: 77px; HEIGHT: 20px" id="txtEndDate" class="InputText"
								value="dd/mm/yyyy" maxLength="10" size="7" name="txtToDate" runat="server">&nbsp;<font color="red">*</font></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 61px; HEIGHT: 3px">Report For</TD>
						<TD style="WIDTH: 309px; HEIGHT: 3px"><INPUT id="chkHistData" type="checkbox">History 
							Data</TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 23px" colSpan="2" align="right"><INPUT style="Z-INDEX: 0; HEIGHT: 19px" id="RptXml" size="1" type="hidden" name="RptXml"
								runat="server"><INPUT style="HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1" type="hidden"
								name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnFormFeed" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnTopMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnTopMargin" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnCharsPerRow" value="90" maxLength="2" size="1"
								type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnPrintedStny" value="Y" maxLength="2" size="1"
								type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 29px; HEIGHT: 19px" id="hdnLinesPerPage" value="70" maxLength="2"
								size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
								type="hidden" name="hdnLeftMargin" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
								type="hidden" name="DisplayType" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="ExportType" value="PDF" maxLength="2"
								size="1" type="hidden" name="ExportType" runat="server">&nbsp; <INPUT accessKey="V" style="WIDTH: 88px; HEIGHT: 20px" id="cmdView" class="InputButton"
								tabIndex="0" onclick="return cmdView_onClick();" value="View Report" type="submit" name="cmdView" runat="server">
							<INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
								onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
								onclick="cmdClear_onclick()" value="Clear" type="button" name="cmdClear"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

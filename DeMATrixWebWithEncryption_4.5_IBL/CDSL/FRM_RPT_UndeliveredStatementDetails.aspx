<%@ Page language="c#" Codebehind="FRM_RPT_UndeliveredStatementDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_UndeliveredStatementDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_UndeliveredStatementDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;									
		}
		
		function ClearFilter()
		{
			document.all("txtFromClientId").value="";
			document.all("txtToClientId").value="";
			document.all("txtYear").value="";
			document.all("txtNoOfUndeliveredStmts").value="";
			document.all("cboActionStatus").selectedIndex=0;
			document.all("cboMonth").selectedIndex=0;
			document.all("lstDispatchMode").selectedIndex=0;
			document.all("lstFollowupStatus").selectedIndex=0;
			document.all("lstStmtType").selectedIndex=0;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				if (e.name == "txtFromClientId" || e.name == "txtToClientId" ||
 					e.name == "txtBranch" || e.name == "txtYear" || e.name == "txtNoOfUndeliveredStmts")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;
				} 
			}  
			 return true ;
		}
	
	function cmdClientIDFrom_Onclick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdClientIDTo_Onclick()
	{	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="All";
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
	}
	
	function cmdView_onClick()
	{
		var sError = "";
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value != ""))
		{
		   if((document.all("txtFromClientId").value.length < 8) || (document.all("txtToClientId").value.length < 8))
		   {
				sError = sError + "Enter 8 digits Client ID\n";
				document.all("txtFromClientId").focus();
		   }
		   if(parseInt(document.all("txtFromClientId").value)==0 || parseInt(document.all("txtToClientId").value)== 0)
		   {
				sError = sError + "Enter Valid ClientId Range\n";
				document.all("txtFromClientId").focus();
		   }
		   else if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
		   {
				sError = sError + "From client Id should be less than To client id.\n";
				document.all("txtFromClientId").focus();
		   }
		}
			
		if((document.all("txtFromClientId").value != "") && (document.all("txtToClientId").value == ""))
		{
			sError = sError + "Enter valid client range.\n";
		}
		if((document.all("txtFromClientId").value == "") && (document.all("txtToClientId").value != ""))
		{
			sError = sError + "Enter valid Client range.\n";
		}
		if(document.all("txtYear").value!="")
		{
			if(document.all("txtYear").value.length < 4 || parseInt(document.all("txtYear").value)== 0)
			{
				sError = sError + "Enter valid statement year.\n";
			}
		}
		if(document.all("cboMonth").selectedIndex != 0)
		{
			if(document.all("txtYear").value =="")
			{
				sError = sError + "Enter statement year.\n";
			}
		}		
		if(sError != "")
		{
			alert(sError);
			return false;
		}
		
		// Get DP Details	
		Get_DP_Details();
								
		var ExpType="";
		ExpType=document.all("ExportType").value;
		var xml1="";
		
		var FClientId="";
		var TClientId="";
		var StatementMonth="";
		var StatementYear="";
		var StatementType="";
		var ActionStatus="";
		var FollowupStatus="";
		var UndeliveredStmNo="";
		var DispatchMode="";
		var FClientDesc="";
		var TClientDesc="";
		
		Display			= document.all("DisplayType").value;
		if(document.all("txtFromClientId").value!="")
		{
			FClientId	= document.all("txtDPIdFrom").value + document.all("txtFromClientId").value;
			FClientDesc = document.all("txtDPIdFrom").value + document.all("txtFromClientId").value;
		}
		else
		{
			FClientId	= "NULL";
			FClientDesc	= "ALL";
		}
		if(document.all("txtToClientId").value!="")
		{
			TClientId	=	document.all("txtDPIdTo").value + document.all("txtToClientId").value;
			TClientDesc	=	document.all("txtDPIdTo").value + document.all("txtToClientId").value;
		}
		else
		{
			TClientId="NULL";
			TClientDesc="ALL";
		}
		if(document.all("txtYear").value!="")
		{
			StatementYear = document.all("txtYear").value;
		}		
		else
		{
			StatementYear = "NULL";
		}
		
		if(document.all("txtNoOfUndeliveredStmts").value!="")
		{
			UndeliveredStmNo = document.all("txtNoOfUndeliveredStmts").value;
		}
		else
		{
			UndeliveredStmNo = "null";
		}
		if(document.all("cboActionStatus").value=="A")
		{
			ActionStatus="NULL";
		}
		else
		{
			ActionStatus =  document.all("cboActionStatus").value
		}
		if(document.all("cboMonth").value==0)
		{
			StatementMonth	=	"NULL";
		}
		else
		{
			StatementMonth=document.all("cboMonth").value;
		}
		if(document.all("lstFollowupStatus").value=="")
		{
			FollowupStatus	=	"NULL";
		}
		else
		{
			FollowupStatus=document.all("lstFollowupStatus").value
		}
		
		DispatchMode	=	document.all("lstDispatchMode").value;
		
		if(document.all("lstStmtType").value==0)
		{
			StatementType = "NULL";
		}
		else
		{
			StatementType = document.all("lstStmtType").value;
		}
		xml1 += "<REQUEST>";
		xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
		if(ExpType == "EXCEL")
		{
			ExpType = "EXCELRECORD";
		}
		xml1 +=ExpType;
		
		if(ExpType=="EXCEL")
		{
			xml1 +="\" RPTNAME=\"Rpt_UndeliverdStatementDetailsExcel.rpt\">";
		}
		else
		{
			xml1 +="\" RPTNAME=\"Rpt_UndeliverdStatementDetails.rpt\">";
		}
		xml1 += "<PARAMETERS>";
		xml1 += "<PARAM NAME=\"@StatementType\" VALUE=\"" + StatementType + "\" TYPE=\"INT\" SIZE=\"2\" />";
		xml1 += "<PARAM NAME=\"@DispatchMode\" VALUE=\"" + DispatchMode + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		xml1 += "<PARAM NAME=\"@StatementMonth\" VALUE=\"" + StatementMonth + "\" TYPE=\"INT\" SIZE=\"5\" />";
		xml1 += "<PARAM NAME=\"@StatementYear\" VALUE=\"" + StatementYear + "\" TYPE=\"INT\" SIZE=\"5\" />";
		xml1 += "<PARAM NAME=\"@FromClientId\" VALUE=\"" + FClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		xml1 += "<PARAM NAME=\"@ToClientId\" VALUE=\"" + TClientId + "\" TYPE=\"STRING\" SIZE=\"16\" />";
		xml1 += "<PARAM NAME=\"@NoOfUndeliveredStatements\" VALUE=\"" + UndeliveredStmNo + "\" TYPE=\"INT\" SIZE=\"50\" />";
		xml1 += "<PARAM NAME=\"@FollowupStatus\" VALUE=\"" + FollowupStatus + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		xml1 += "<PARAM NAME=\"@ActionStatus\" VALUE=\"" + ActionStatus + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		xml1 += "<PARAM NAME=\"@DispatchFlag\" VALUE=\"" + "NULL" + "\" TYPE=\"STRING\" SIZE=\"1\" />";
		xml1 += "<PARAM NAME=\"@CurrentPageNo\" VALUE=\"" + "1" + "\" TYPE=\"INT\" SIZE=\"5\" />";
		xml1 += "<PARAM NAME=\"@TotalNoOfPages\" VALUE=\"" + "-1" + "\" TYPE=\"INT\" SIZE=\"5\" />";
		xml1 += "</PARAMETERS>";
		xml1 += "<FORMULAFIELDS>";
		xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
		xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
		xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
		xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
		xml1 += "<FRMFLD NAME=\"sFClientId\" VALUE=\""+FClientDesc+"\" />";
		xml1 += "<FRMFLD NAME=\"sTClientId\" VALUE=\""+TClientDesc+"\" />";
		xml1 += "</FORMULAFIELDS>";
		xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
		xml1 += "</REPORT>";
		xml1 += "</REQUEST>";
		//alert(xml1);
		document.all("Rptxml").value = escape(xml1);
		return true;
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_RPT_UndeliveredStatementDetails" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="336px" CssClass="pagetitle"> Report on Undelivered Statement Details</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 112px"
					cellSpacing="0" cellPadding="1" width="90%" border="0">
					<TR>
						<TD>Statement&nbsp;Month</TD>
						<TD><SELECT id="cboMonth" style="WIDTH: 64px; HEIGHT: 17px" tabIndex="1" name="cboMonth" runat="server">
								<OPTION value="0" selected>Select</OPTION>
								<OPTION value="1">Jan</OPTION>
								<OPTION value="2">Feb</OPTION>
								<OPTION value="3">Mar</OPTION>
								<OPTION value="4">Apr</OPTION>
								<OPTION value="5">May</OPTION>
								<OPTION value="6">Jun</OPTION>
								<OPTION value="7">Jul</OPTION>
								<OPTION value="8">Aug</OPTION>
								<OPTION value="9">Sep</OPTION>
								<OPTION value="10">Oct</OPTION>
								<OPTION value="11">Nov</OPTION>
								<OPTION value="12">Dec</OPTION>
							</SELECT>
							<INPUT class="inputText" id="txtYear" style="WIDTH: 48px; HEIGHT: 20px" tabIndex="2" type="text"
								maxLength="4" size="2" name="txtYear" runat="server"></TD>
						<TD>Statement Type</TD>
						<TD><SELECT id="lstStmtType" style="WIDTH: 111px" tabIndex="3" name="lstStmtType" runat="server">
								<OPTION value="0" selected>All</OPTION>
								<OPTION value="1">Transaction</OPTION>
								<OPTION value="2">Holding</OPTION>
							</SELECT></TD>
						<TD>Dispatch Mode</TD>
						<TD><SELECT id="lstDispatchMode" style="WIDTH: 112px" tabIndex="4" name="lstDispatchMode" runat="server">
								<OPTION value="" selected>All</OPTION>
								<OPTION value="P">Physical</OPTION>
								<OPTION value="E">Email</OPTION>
							</SELECT>
						</TD>
					</TR>
					<TR>
						<TD>Client ID From</TD>
						<TD><INPUT class="InputText" id="txtDPIdFrom" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="5" name="txtDPIdFrom" runat="server"><INPUT class="inputText" id="txtFromClientId" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="9" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDFrom" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDFrom_Onclick();"
								tabIndex="6" name="cmdClientIDFrom" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD>To</TD>
						<TD><INPUT class="InputText" id="txtDPIdTo" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
								maxLength="8" size="5" name="txtDPIdTo" runat="server"><INPUT class="inputText" id="txtToClientId" style="WIDTH: 60px; HEIGHT: 20px" tabIndex="7"
								onchange="addZerosToLeft(this);" type="text" maxLength="8" size="8" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClientIDTo_Onclick();"
								tabIndex="8" name="cmd" type="button" runat="server" value="...">...</BUTTON></TD>
						<TD rowSpan="2">No.Of Undelivered Statements &gt;=
						</TD>
						<TD rowSpan="2"><INPUT class="inputtext" id="txtNoOfUndeliveredStmts" style="WIDTH: 56px; HEIGHT: 17px"
								type="text" maxLength="5" size="4" name="Text2" runat="server" tabIndex="9"></TD>
					</TR>
					<TR>
						<TD>Follow up Status</TD>
						<TD><SELECT id="lstFollowupStatus" style="WIDTH: 115px" tabIndex="10" name="lstFollowupStatus"
								runat="server">
								<OPTION value="" selected>All</OPTION>
								<OPTION value="D">Done</OPTION>
								<OPTION value="P">Pending For Followup</OPTION>
							</SELECT></TD>
						<TD>Action Taken Status</TD>
						<TD><SELECT id="cboActionStatus" style="WIDTH: 112px; HEIGHT: 17px" tabIndex="11" name="cboActionStatus"
								runat="server">
								<OPTION value="A" selected>All</OPTION>
								<OPTION value="Y">Yes</OPTION>
								<OPTION value="N">No</OPTION>
							</SELECT></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onClick();"
								tabIndex="12" type="submit" value="View Report" name="cmdView" runat="server" accessKey="v">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
								tabIndex="13" type="button" value="Config" name="cmdConfig" accessKey="f">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

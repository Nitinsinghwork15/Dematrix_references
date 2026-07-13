<%@ Page language="c#" Codebehind="FRM_RPT_statusOfInwardRequets.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_statusOfInwardRequets" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_statusOfInwardRequets</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<!--
		<SCRIPT language=Javascript src="../../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT> 
		
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../scripts/IndividualAccnt.js"></SCRIPT>-->
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<script language="javascript">
		var sError;
		
		function configOnclick()
		{
			var oArg = new Object();
			var oArgType= new Object();	
			
				oArgType.ExportType=document.all("ExportType").value;
				var oReturnValue= window.showModalDialog("../../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
				//SetReportConfig(oRetValue);
				//SetReportConfig(oReturnValue);
				//SetReportTypeConfig(oReturnValue);
				
				document.all("ExportType").value= oReturnValue.ExportType;
				document.all("DisplayType").value= oReturnValue.Download;
				
				//document.all("ExportType").value = "EXCEL";
				//alert(document.all("ExportType").value);	
			
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "TxtClientId" ||e.name == "TxtToClientId" )
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER')");
				}        
				else if (e.name == "TxtfromDate" || e.name == "TxtToDate" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				
				
				//else if (e.name == "TxtMarketType")
				//{
				//	e.onkeypress = new Function ("eventHandler('NUMBER')");	
				//} 
				else if (e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");
				}            
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchLocations_onclick()
				{
					var retVal;
					retVal = window.showModalDialog("../../Core/frameLocationHelpList.htm"); 
					if (retVal != null)
				   {				
					document.all("txtLocation").value=retVal.LocationId;
				   }
			    }

        
        function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
				{				
					document.all("txtBranch").value =retVal.BranchCode;
					document.all("hdnBranchName").value = retVal.BranchName
				}
		}
		
		function cmdSearchSourceClient_Onclick()
		{
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if(retVal == null)
			{
				return;
			}	
			document.all("TxtClientId").value=retVal.ClientId;
	   }
		function cmdSearchToClient_Onclick()
		{
			var retVal;
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
				if(retVal == null)
				{
					return;
				}	
				document.all("TxtToClientId").value=retVal.ClientId;
		}
		function TxtfromInwardNo_onChange()
		{
			var TxtfromInwardNo = document.all("TxtfromInwardNo"); 
			CopyTo(TxtfromInwardNo.value, "TxtToInwardNo");
		}
		function TxtClientId_onChange()
		{ 
			var txtFromClient = document.all("TxtClientId"); 
			//var txtToClient = document.all("txtToClient"); 
			CopyTo(txtFromClient.value, "TxtToClientId");
			
			//var sClient_ID = document.all("TxtClientId").value;
			//if(sClient_ID!="")
			//	if(sClient_ID.length < 8 )
			//	{
			//		sError="Enter 8 digit Client ID";
			//		alert(sError);
			//		document.all("TxtClientId").value="";
			//		document.all("TxtClientId").focus();
			//		return false;
			//	}		
				
			//	if(sClient_ID!="" )
			//	{
			//		document.all("TxtToClientId").value=sClient_ID;
			//	}
		}
		
		function TxtToClientId_onChange()
		{ 
			//var sClient_ID = document.all("TxtToClientId").value;
			//if(sClient_ID!="")
			//	if(sClient_ID.length < 8 )
			//	{
			//		sError="Enter 8 digit Client ID";
			//		alert(sError);
			//		document.all("TxtToClientId").value="";
			//		document.all("TxtToClientId").focus();
			//		return false;
			//	}
				
		}
		function cmdClear_onClick()
		{
		 document.all("CmbReceivedFrom").selectedIndex =0; 
		 document.all("CmbDocType").selectedIndex =0; 
		 document.all("CmbStatus").selectedIndex =0; 
		 document.all("TxtClientId").value="";
		 document.all("txtLocation").value=""; 
		 document.all("txtBranch").value=""; 
		 document.all("TxtfromInwardNo").value=""; 
		 document.all("TxtToInwardNo").value=""; 
		 document.all("TxtToClientId").value=""; 
		 document.all("TxtfromDate").value="dd/mm/yyyy"; 
		 document.all("TxtToDate").value="dd/mm/yyyy"; 
		}
		
		function submitMe()
		{
			
			var retVal = false;
			var sFromClient = document.all("TxtClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			var sFromDate = document.all("TxtfromDate").value;
			var sToDate = document.all("TxtToDate").value;
			var sFInward=document.all("TxtfromInwardNo").value;
			var sTInward=document.all("TxtToInwardNo").value;
			var sError = "";
			
		
			try
			{
				if(sFromClient != "" &&  sFromClient.length < 8 )	
				{
					sError = sError + " Enter 8 digits Client ID ";
					document.all("TxtClientId").value="";
					document.all("TxtToClientId").value="";
					//document.all("TxtClientId").focus();
					return sError;
				}
				if(sToClient != "" && sToClient.length < 8 )	
				{
					sError = sError + " Enter 8 digits Client ID ";
					document.all("TxtToClientId").value="";
					return sError;
				}
				
				if(sFromClient * 1 > sToClient * 1)
				{
					sError = sError + " From Client ID cannot be greater than To Client ID";
					return sError;
				}
			
				if(sFInward * 1 > sTInward * 1)
				{
					sError = sError + " From Inward No. cannot be greater than To Inward No.";
					return sError;
				}
				var retValCompare = false; 
				
					if(sFromDate != "dd/mm/yyyy" && sToClient != "dd/mm/yyyy")
					{
						retValCompare = compareDates(sFromDate,sToDate);
						if(!retValCompare)
						{
							sError = sError + "\nFrom Date cannot be greater than To Date.";
						    //document.all("TxtfromDate").value = "dd/mm/yyyy";
							//document.all("TxtToDate").value = "dd/mm/yyyy";
							return sError;
						}
					}
			}
			catch(err)
			{
				alert("Invalid Date");
			}
			
			return sError;
		}
		
		function cmdView_onclick()
		{
		
		    var sError = "";
			var sFromClient = document.all("TxtClientId").value;
			var sToClient = document.all("TxtToClientId").value;
			var sBranch = document.all("txtBranch").value;
			var sTInward = document.all("TxtToInwardNo").value;
			var sFInward = document.all("TxtfromInwardNo").value;
			var sFDate= document.all("TxtfromDate").value;
			var sTDate= document.all("TxtToDate").value;
			
			if(sFromClient== "" && sToClient== "" && sBranch== "" && sTInward== "" && sFInward== "" && sFDate== "dd/mm/yyyy" &&  sTDate== "dd/mm/yyyy" )
			   sError = "Enter Atleast One Of Following: " + "\nClient Range,Branch,Inward No,Date Range";
					
			if(sFDate== "dd/mm/yyyy" && sTDate!= "dd/mm/yyyy" || sFDate!= "dd/mm/yyyy" && sTDate== "dd/mm/yyyy")
			   sError = "Enter Both Date From and Date To.";
			  
			if(sFromClient== "" && sToClient!= "" || sFromClient!= "" && sToClient== "")
			   sError = "Enter Both Client ID From and  Client ID To.";
			   
			if(sFInward== "" &&  sTInward!= "" || sFInward!= "" &&  sTInward== "")
			   sError = "Enter Both Inward No From and Inward No To.";
			  
			   if(sError == "")
			  {
				//return true;
			  }
			else
			 {
				alert(sError);
				//document.all("TxtClientId").focus();
				return false;
				
			 }
			  var sError = submitMe();
		   
		    if(sError == "")
			{
				//return true;
			}
			else
			{
				alert(sError);
				return false;
			}	
			
		
			Get_DP_DetailsForReport();
			var ExpType="";
			ExpType="PDF";
		
			var xml1="";
			Display=document.all("DisplayType").value;
			var ClientId="";
			var ToClientId="";
			var ClientIdDesc="";
			var ToClientIdDesc="";
			var FromDate="NULL";
			var ToDate="NULL";
			var FromDateDesc="NULL";
			var ToDateDesc="NULL";
			var Location="";
			var locationDesc = "";
			var Branch ="";
			var BranchDesc ="";
			var Status="";
			var FInwardNo="";
			var FInwardNoDesc="";
			var TInwardNo="";
			var TInwardNoDesc="";
			var ReqFrom="";
			var DocType="";
			var sBranchName = "";
			
			
			if(document.all("CmbStatus").value == "-1")
				Status = "NULL";
			else
				Status=document.all("CmbStatus").value;
			
			if(document.all("TxtfromInwardNo").value != "")
			{
				FInwardNo=document.all("TxtfromInwardNo").value;
				FInwardNoDesc=document.all("TxtfromInwardNo").value;
			}
			else
			{
				FInwardNo="NULL";
				FInwardNoDesc="ALL";
			}
			if(document.all("TxtToInwardNo").value != "")
			{
				TInwardNo=document.all("TxtToInwardNo").value;
				TInwardNoDesc=document.all("TxtToInwardNo").value;
			}
			else
			{
				TInwardNo="NULL";
				TInwardNoDesc="ALL";
			}
			ReqFrom=document.all("CmbReceivedFrom").value;
			DocType=document.all("CmbDocType").value;
			
			if(document.all("TxtClientId").value=="")
			{
				ClientId= "NULL";
				ClientIdDesc="ALL";
			}
			else
			{
				ClientId = document.all("TxtClientId").value;
				ClientIdDesc= document.all("TxtClientId").value;
			}
			if(document.all("TxtToClientId").value=="")
			{
				ToClientId= "NULL";
				ToClientIdDesc="ALL";
			}
			else
			{
				ToClientId = document.all("TxtToClientId").value;
				ToClientIdDesc= document.all("TxtToClientId").value;
			}
			
			
			
			if(document.all("TxtfromDate").value=="dd/mm/yyyy")
			{
				FromDate= "NULL";
				FromDateDesc="ALL";
			}
			else
			{
				FromDate = document.all("TxtfromDate").value;
				FromDateDesc= document.all("TxtfromDate").value;
			}
			
			if(document.all("TxtToDate").value=="dd/mm/yyyy")
			{
				ToDate= "NULL";
				ToDateDesc="ALL";
			}
			else
			{
				ToDate = document.all("TxtToDate").value;
				ToDateDesc=document.all("TxtToDate").value;
			}
			if(document.all("txtBranch").value=="")
			{
				Branch= "NULL";
				BranchDesc="ALL";
			}
			else
			{
				Branch = document.all("txtBranch").value;
				BranchDesc=document.all("txtBranch").value;
			}
			
			if(document.all("txtLocation").value=="")
			{
				Location= "NULL";
				locationDesc="ALL";
			}
			else
			{
				Location = document.all("txtLocation").value;
				locationDesc = document.all("txtLocation").value;
			}
			if(document.all("hdnBranchName").value == "")
				sBranchName = "";
			else
				sBranchName = document.all("hdnBranchName").value;	
			
			var ReqTypeDesc = "";
			var RecFromDesc = "";
			var statusDesc = "";
			
			ReqTypeDesc=document.all("CmbDocType").options[document.all("CmbDocType").selectedIndex].text;
			RecFromDesc=document.all("CmbReceivedFrom").options[document.all("CmbReceivedFrom").selectedIndex].text;
			statusDesc=document.all("CmbStatus").options[document.all("CmbStatus").selectedIndex].text;
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"InwardReqStatus.rpt\">";
			xml1 += "<PARAMETERS>";
		    xml1 += "<PARAM NAME=\"@DOC_TYPE\" VALUE=\"" + DocType + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@REQUEST_FROM\" VALUE=\"" + ReqFrom + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@FROM_DATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@TO_DATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@STATUS\" VALUE=\"" + Status + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@FROM_INWARD_NO\" VALUE=\"" + FInwardNo + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@TO_INWARD_NO\" VALUE=\"" + TInwardNo + "\" TYPE=\"STRING\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@FROM_CLIENT_ID\" VALUE=\"" + ClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT_ID\" VALUE=\"" + ToClientId + "\" TYPE=\"INT\" SIZE=\"50\" />";
			xml1 += "<PARAM NAME=\"@LOCATION_ID\" VALUE=\"" + Location + "\" TYPE=\"STRING\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@BRANCH_CODE\" VALUE=\"" + Branch  + "\" TYPE=\"STRING\" SIZE=\"6\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			xml1 += "<FRMFLD NAME=\"ReqType\" VALUE=\""+ReqTypeDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"Location\" VALUE=\""+locationDesc+"\" />";
			if(BranchDesc=="ALL")
			{
			xml1 += "<FRMFLD NAME=\"Branch\" VALUE=\""+BranchDesc + "\" />";
			}
			else
			{
			xml1 += "<FRMFLD NAME=\"Branch\" VALUE=\""+BranchDesc + "  " + sBranchName+"\" />";
			document.all("hdnBranchName").value="";
			}
			xml1 += "<FRMFLD NAME=\"Fclient\" VALUE=\""+ClientIdDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TClient\" VALUE=\""+ToClientIdDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"FInwardNo\" VALUE=\""+FInwardNoDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"TInwardNo\" VALUE=\""+TInwardNo+"\" />";
			xml1 += "<FRMFLD NAME=\"RecFrom\" VALUE=\""+RecFromDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"status\" VALUE=\""+statusDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateFrom\" VALUE=\""+FromDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sDateTo\" VALUE=\""+ToDate+"\" />";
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
	<body onload="addhandlers(document.all);">
		<form id="FRM_RPT_statusOfInwardRequets" method="post" runat="server">
			<table>
				<tr>
					<td><asp:label id="lblTitle" tabIndex="21" runat="server" BackColor="Transparent" CssClass="pagetitle"
							Width="264px">INWARD REGISTER REPORT </asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
							runat="server">
					</td>
				</tr>
				<tr>
					<td><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></td>
				</tr>
			</table>
			<TABLE id="Table1" style="Z-INDEX: 101; LEFT: 8px; POSITION: absolute; TOP: 64px" tabIndex="0"
				cellSpacing="1" cellPadding="1" border="1">
				<TR>
					<TD style="HEIGHT: 24px">Location</TD>
					<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 112px; HEIGHT: 20px" tabIndex="1"
							type="text" maxLength="6" size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
							tabIndex="2" type="button" value="..." name="cmdSearchLocations" runat="server"></TD>
				</TR>
				<TR>
					<TD>Branch</TD>
					<TD><asp:textbox id="txtBranch" tabIndex="3" runat="server" CssClass="inputtext" Width="112px" Height="20px"
							MaxLength="6"></asp:textbox>&nbsp;<INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
							tabIndex="4" type="button" value="..." name="cmdSearchBranch" runat="server"></TD>
				</TR>
				<TR>
					<TD>Received From</TD>
					<TD><SELECT id="CmbReceivedFrom" style="WIDTH: 152px" tabIndex="5" name="CmbReceivedFrom" runat="server"></SELECT></TD>
				</TR>
				<TR>
					<TD>Inward No</TD>
					<TD><INPUT class="inputtext" id="TxtfromInwardNo" onblur="return TxtfromInwardNo_onChange();"
							style="WIDTH: 104px; HEIGHT: 19px" tabIndex="6" type="text" maxLength="9" size="12"
							name="TxtfromInwardNo" runat="server">&nbsp;To <INPUT class="inputtext" id="TxtToInwardNo" style="WIDTH: 104px; HEIGHT: 19px" tabIndex="7"
							type="text" maxLength="9" size="12" name="TxtToInwardNo" runat="server"></TD>
				</TR>
				<TR>
					<TD>Client Id</TD>
					<TD><INPUT class="inputtext" id="TxtClientId" onblur="return TxtClientId_onChange();" style="WIDTH: 104px; HEIGHT: 19px"
							tabIndex="8" type="text" maxLength="8" size="12" name="TxtClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchSourceClient" style="WIDTH: 20px; HEIGHT: 20px"
							accessKey="S" onclick="cmdSearchSourceClient_Onclick();" tabIndex="9" type="button" runat="server" value="Save">...</BUTTON>&nbsp;To&nbsp;<INPUT class="inputtext" id="TxtToClientId" onblur="return TxtToClientId_onChange();" style="WIDTH: 104px; HEIGHT: 19px"
							tabIndex="10" type="text" maxLength="8" size="12" name="TxtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchToClient_Onclick();"
							tabIndex="11" type="button" runat="server" value="Save">...</BUTTON></TD>
				</TR>
				<TR>
					<TD>Document type</TD>
					<TD><SELECT id="CmbDocType" style="WIDTH: 208px" tabIndex="12" name="CmbDocType" runat="server"></SELECT></TD>
				</TR>
				<TR>
					<TD>Receive Date</TD>
					<TD><INPUT class="inputtext" id="TxtfromDate" style="WIDTH: 80px; HEIGHT: 19px" tabIndex="13"
							type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="TxtfromDate" runat="server">&nbsp;To
						<INPUT class="inputtext" id="TxtToDate" style="WIDTH: 80px; HEIGHT: 19px" tabIndex="14"
							type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="TxtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD style="HEIGHT: 22px">Status</TD>
					<TD style="HEIGHT: 22px"><SELECT id="CmbStatus" style="WIDTH: 152px" tabIndex="15" name="CmbStatus" runat="server"></SELECT></TD>
				</TR>
				<TR>
					<TD align="right" colSpan="2"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
							tabIndex="16" type="submit" value="View Report" name="cmdView" runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" onclick="configOnclick();"
							tabIndex="17" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick=" cmdClear_onClick();"
							tabIndex="18" type="button" value="Clear" name="cmdClear" runat="server"></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnBottomMargin" runat="server"><INPUT id="hdnCharsPerRow" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="85" name="hdnCharsPerRow" runat="server"><INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnLeftMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"><INPUT id="hdnLinesPerPage" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"><INPUT id="Hidden1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
							runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"><INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"><INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server"><INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
							runat="server"><INPUT id="Hidden2" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"><INPUT id="Hidden3" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="DisplayType" runat="server">&nbsp;<INPUT id="hdnBranchName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" name="hdnBranchName" runat="server"> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

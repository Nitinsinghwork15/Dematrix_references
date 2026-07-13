<%@ Page language="c#" Codebehind="RPT_CLI_KYCCompliance.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.RPT_CLI_KYCCompliance" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>KYC Compliance Report</title> 
		<!-- <meta content=False name=vs_snapToGrid>
<meta content=True name=vs_showGrid> -->
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../CDSL/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>-->
		<script language="javascript">


		function Export_Click()
		{
			if(document.all("optHtml").checked == true )
			{
				var win=window.open("KYC Compliance");
				win.document.write("<FONT size="+'"'+"1"+'"' +">"+ document.all("Details").innerHTML + "</FONT>");
				document.all("cmdExport").disabled=true;
				document.all("Details").style.display="none";
			}
			else
			{
				var fso = new ActiveXObject("Scripting.FileSystemObject");
				
				var a = fso.CreateTextFile("C:\\temp\\KYCInfo.xls", true);

				tbl=document.getElementById(tblKYCDetails);
				a.write(spnKYCdetails.innerHTML);
			
				a.close();
				alert("Records Successfully Exported to C:\\temp\\KYCInfo.xls file.");
				
			
/*
				
				 var objReportData = document.getElementById( 'Details' ) ;

      var winExport = window.open ("kyc.xls") 
      
      winExport.document.write( '<html>\n' ) 
      winExport.document.write('<head>\n')

      winExport.document.write('<meta http-equiv="Content-Type" content="application/vnd.ms-excel">\n')
     winExport.document.write('<meta http-equiv="Content-Disposition" content="attachment; filename=file.xls">\n')

      winExport.document.write('</head>\n' )
      winExport.document.write( '<body>\n' )
 alert(objReportData.innerHTML);
      winExport.document.write( objReportData.innerHTML );
      winExport.document.write('</body>\n');
      winExport.document.write('</html>\n' );
      winExport.document.close();
      winExport.focus();

			
		
			
			
			
			var fso = new ActiveXObject("Scripting.FileSystemObject");
				
				var a = fso.CreateTextFile("c:\\table1.xls", true);

				tbl=document.getElementById(tblKYCDetails);
				var sep="|";
				
				for(var i=0;i<tblKYCDetails.children[0].children.length;i++)
				{
					var r=tblKYCDetails.children[0].children[i];
					var rowData="";
					for (var j=0;j<r.children.length;j++) 
					{
						//if(i == 0 and j == 5)
						//	rowData += "\"" + r.children[j].innerText + "\"" + sep + sep + sep ;
							
						rowData += "\"" + r.children[j].innerText + "\"" + sep  ;
					}
					a.writeLine(rowData);
				}
				alert(1);
				a.close();
				*/	
			}
		}
		
		function validateSelectiveClients()
		{
			
			if ((event.keyCode >= 48 && event.keyCode <= 57) || event.keyCode==44)
			{// valid input char
		
			}
			else
			{// invalid character
				event.keyCode = 0; 
			}
		}
		
		
		function cmdView_onclick()
		{
			
			if(document.all("optClientId").checked == true)
			{
				var strFromClient = document.all("txtDpId1").value + document.all("txtFromClient").value; 
				var strToClient = document.all("txtDpId2").value + document.all("txtToClient").value; 
				
				if(strFromClient.length != 16 || strToClient.length != 16)
				{
					alert("Enter valid Client Id Range");	
					return false;
				}
				
				if(document.all("txtFromClient").value > document.all("txtToClient").value)
				{
					alert("ClientId From cannot be greater than Client Id To");	
					return false;
				}
			}
			if(document.all("optFile").checked == true)
			{
				
				if(trim(document.all("MyFile").value) == "")
				{	
					alert("Enter the file path and name");	
					return false;
				}
			}
			
			try
			{
				
					var retVal = false;
					var ActFromDate = document.all("txtActivationDateFrom").value;
					var ActToDate = document.all("txtActivationDateTo").value;
					retVal = isDate(ActFromDate,"dd/MM/yyyy") 
						&& isDate(ActToDate,"dd/MM/yyyy");			
					if((ActFromDate == "dd/mm/yyyy") && (ActToDate !="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((ActFromDate != "dd/mm/yyyy") && (ActToDate =="dd/mm/yyyy"))
					{
						alert("Enter Valid Date Range");
						return(false);
					}
					else if((ActFromDate == "dd/mm/yyyy") && (ActToDate =="dd/mm/yyyy"))
					{
						ActiDateFrom = "null";
						ActiDateTo = "null";
					}
					
					if((ActFromDate != "dd/mm/yyyy") && (ActToDate !="dd/mm/yyyy"))
					{
					var retValCompare = compareDates(ActFromDate, ActToDate);
					if(!retValCompare)
					{
							alert("Activation From Date is greater than Activation To Date.");
							return false;
					}
					
						
					}
			}
			catch(err)
			{
				alert("Invalid Date Range");
				return false;
			}
			if(document.all("optSelectiveClientIds").checked == true)
			{
			
				if(trim(document.all("txtSelectiveClientIds").value) == "")
				{
					alert("Enter Selective Client Id(s) ");	
					return false;	
				}
				
				
				var arr = new Array();
				var i=0; 
				var tmpClients;
				var strSelectiveClients = document.all("txtSelectiveClientIds").value;
				/*
				if(trim(document.all("txtSelectiveClientIds").value) != "")
				{	
					alert("Enter Selective Client Id(s)");	
					return false;
				}
				*/
				arr = strSelectiveClients.split(",");
				
				for(i=0;i<arr.length; i++)
				{
					
					if(arr[i].length != 16)
					{
						alert("Invalid Client Id(s)");
						return false;
						
					}
					
				}
			}
			return true;
		}
		
		function cmdClear_Onclick()
		{
			
			document.all("txtBranch").value = "";
			document.all("txtActivationDateFrom").value = "dd/mm/yyyy";
			document.all("txtActivationDateTo").value = "dd/mm/yyyy";
			document.all("txtNonComplianceReason").value = "";
			document.all("txtClientName").value = "";
			
			if(document.all("txtFromClient").readOnly == false )
				document.all("txtFromClient").value = "";
			if(document.all("txtToClient").readOnly == false )	
				document.all("txtToClient").value = "";
			if(document.all("txtSelectiveClientIds").readOnly == false )					
				document.all("txtSelectiveClientIds").value = "";
			if(document.all("MyFile").readOnly == false)	
				document.all("MyFile").value = "";

			document.all("lstKycCompliance").value = "ALL";
			document.all("lstStatus").selectedIndex = 0;
			
			
		
			
		
			
		}
		
			function cmdSearchBranch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
			if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			
			var oArg = new Object();
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClient").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClient").value=retVal.ClientId;
			return;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				
				if (e.name == "txtBranch")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')");
				}    
				else if (e.name == "txtFromClient" 
					|| e.name == "txtToClient"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER','')");		
				}            
				
				else if (e.name == "txtActivationDateFrom"
				|| e.name == "txtActivationDateTo")
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;	
				}  
				        
			}
			return true;
		}
		
		function EnableDisableFilters(evt)
		{
			if(evt.id == "optClientId")
			{
				document.all("optSelectiveClientIds").checked = false;
				document.all("optFile").checked = false;
				
				document.all("txtFromClient").readOnly = false;
				document.all("txtToClient").readOnly = false;
				document.all("cmdFromSearchClient").disabled = false;
				document.all("cmdToSearchClient").disabled = false;
				
				document.all("txtSelectiveClientIds").value = "";
				
				
				document.all("txtSelectiveClientIds").readOnly = true;
				document.all("MyFile").disabled = true;
				
			}
			else if(evt.id == "optSelectiveClientIds")
			{
				document.all("optClientId").checked = false;
				document.all("optFile").checked = false;
				
				document.all("txtSelectiveClientIds").readOnly = false;
				
				document.all("txtFromClient").value = "";
				document.all("txtToClient").value = "";
				document.all("MyFile").value = "";
				
				document.all("txtFromClient").readOnly = true;
				document.all("txtToClient").readOnly = true;
				document.all("cmdFromSearchClient").disabled = true;
				document.all("cmdToSearchClient").disabled = true;
				document.all("MyFile").disabled = true;
				
			}
			else if(evt.id == "optFile")
			{
				document.all("optSelectiveClientIds").checked = false;
				document.all("optClientId").checked = false;
				
				document.all("MyFile").disabled = false;
				
				
				document.all("txtFromClient").value = "";
				document.all("txtToClient").value = "";
				document.all("txtSelectiveClientIds").value = "";
				
				document.all("txtFromClient").readOnly = true;
				document.all("txtToClient").readOnly = true;
				document.all("cmdFromSearchClient").disabled = true;
				document.all("cmdToSearchClient").disabled = true;
				document.all("txtSelectiveClientIds").readOnly = true;
			}
		}
		function cmdBrowse_Click()
		{
			var retVal;
			//var retVal = window.showModalDialog("../CDSL/frameFileUpload.htm"); 
			 retVal = window.showModalDialog("../CDSL/frameFileUpload.htm","File Upload","dialogHeight:150px;status:no;dialogWidth:500px"); 
			/*
			if(retVal.FilePathName != "")
			{
				
			}*/
				document.all("txtFile").value = retVal.FilePathName;
		}
		function optValidate(evt)
		{
			if(evt.name == "optAllRecords")
				document.all("opt20Records").checked = false;
			else if(evt.name == "opt20Records")
				document.all("optAllRecords").checked = false;
		}
		
		function Body_onload()
		{
			if(document.all("optClientId").checked==true)
			{
				EnableDisableFilters(document.all("optClientId"));
				
			}

			if(document.all("optSelectiveClientIds").checked==true)
			{
				EnableDisableFilters(document.all("optSelectiveClientIds"));
						
			}
				
			if(document.all("optFile").checked==true)
			{
				EnableDisableFilters(document.all("optFile"));								
												
			}
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);Body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="frmKYCComplianceReport" method="post" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">KYC Compliance Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
								runat="server">
						</td>
					</tr>
					<tr>
						<td><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></td>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 688px; BORDER-BOTTOM: black 1px solid; HEIGHT: 195px"
					cellSpacing="0" cellPadding="0" border="0">
					<TR>
						<TD style="WIDTH: 201px">Branch</TD>
						<td colSpan="3"><asp:textbox id="txtBranch" tabIndex="1" runat="server" CssClass="inputtext" MaxLength="6" Height="20px"></asp:textbox><INPUT class="inputbutton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
								tabIndex="1" type="button" value="..." name="cmdSearchBranch"></td>
					</TR>
					<tr>
						<td>Activation Date From
						</td>
						<td colSpan="3"><INPUT class="inputtext" id="txtActivationDateFrom" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" name="txtActivationDateFrom"
								runat="server"> To <INPUT class="inputtext" id="txtActivationDateTo" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" onchange="CopyTo(this.value,'txtToDate');" value="dd/mm/yyyy" name="txtActivationDateFrom"
								runat="server">
						</td>
					</tr>
					<tr>
						<td style="HEIGHT: 14px">Beneficiary Status
						</td>
						<td style="WIDTH: 238px; HEIGHT: 14px"><asp:dropdownlist id=lstStatus tabIndex=5 runat="server" Width="176px" Height="20px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>"></asp:dropdownlist></td>
						<td style="HEIGHT: 14px">KYC Compliance
						</td>
						<td style="HEIGHT: 14px"><SELECT id="lstKycCompliance" style="WIDTH: 120px; HEIGHT: 20px" tabIndex="6" name="lstPoaFlag"
								runat="server">
								<OPTION value="ALL" selected>ALL</OPTION>
								<OPTION value="Y">Yes</OPTION>
								<OPTION value="N">No</OPTION>
							</SELECT>
						</td>
					</tr>
					<tr>
						<td>Non Compliance Reason
						</td>
						<td colSpan="3"><INPUT class="inputtext" id="txtNonComplianceReason" style="WIDTH: 456px; HEIGHT: 20px"
								tabIndex="7" type="text" maxLength="255" size="70" name="txtNonComplianceReason" runat="server">
						</td>
					</tr>
					<tr>
						<td>Client Name
						</td>
						<td colSpan="3"><INPUT class="inputtext" id="txtClientName" style="WIDTH: 224px; HEIGHT: 20px" tabIndex="8"
								type="text" maxLength="50" size="32" name="txtClientName" runat="server">
						</td>
					</tr>
					<tr>
						<td><INPUT id="optClientId" onclick="EnableDisableFilters(this)" tabIndex="9" type="radio"
								CHECKED value="" name="ClientId" runat="server"> Client ID
						</td>
						<td colSpan="3"><INPUT class="InputText" id="txtDpId1" style="WIDTH: 68px; HEIGHT: 20px" disabled tabIndex="10"
								type="text" maxLength="8" size="6" name="txtDpId1" runat="server"><INPUT class="inputtext" id="txtFromClient" style="WIDTH: 75px; HEIGHT: 20px" tabIndex="11"
								type="text" maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClient');" name="txtFromClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
								tabIndex="12" type="button" value="..."> To <INPUT class="InputText" id="txtDpId2" style="WIDTH: 68px; HEIGHT: 20px" disabled tabIndex="13"
								type="text" maxLength="8" size="6" name="txtDpId2" runat="server"> <INPUT class="inputtext" id="txtToClient" onchange="addZerosToLeft(this)" style="WIDTH: 79px; HEIGHT: 20px" tabIndex="13"
								type="text" maxLength="8" size="7" name="txtToClient" runat="server">&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
								tabIndex="14" type="button" value="...">
						</td>
					</tr>
					<tr>
						<td><INPUT id="optSelectiveClientIds" onclick="EnableDisableFilters(this)" tabIndex="15" type="radio"
								value="" name="ClientId" runat="server"> Selective Client IDs&nbsp;
						</td>
						<td colSpan="3"><INPUT class="inputtext" onkeypress="validateSelectiveClients();" id="txtSelectiveClientIds"
								style="WIDTH: 225px; HEIGHT: 20px" tabIndex="16" type="text" maxLength="180" size="32" name="txtSelectiveClientIds"
								runat="server">
						</td>
					</tr>
					<tr>
						<td><INPUT id="optFile" onclick="EnableDisableFilters(this)" tabIndex="17" type="radio" value=""
								name="ClientId" runat="server"> File
						</td>
						<TD colSpan="3"><INPUT class="inputtext" id="MyFile" style="WIDTH: 456px; HEIGHT: 20px" tabIndex="18" type="file"
								size="56" name="MyFile" runat="server">&nbsp;</TD>
						<!--		
						<td colSpan="3"><INPUT class="inputtext" id="txtFile" style="WIDTH: 491px; HEIGHT: 20px" type="text" size="76"
								name="txtFile" runat="server">&nbsp;<INPUT class="InputButton" id="cmdBrowse" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdBrowse_Click()"
								type="button" value="..." name="cmdBrowse">
						</td>
						--></tr>
					<tr>
						<td style="WIDTH: 439px" colSpan="2"><INPUT id="optAllRecords" onclick="optValidate(this);" tabIndex="19" type="radio" value=""
								name="optAllRecords" runat="server"> All Records &nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="opt20Records" onclick="optValidate(this);" tabIndex="20" type="radio" value=""
								name="opt20Records" runat="server"> 20 Records Per Page
						</td>
						<td align="right" colSpan="2"><INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" onclick="return cmdView_onclick();"
								tabIndex="21" type="submit" value="View Report" name="cmdView" runat="server">
							<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdClear_Onclick();"
								tabIndex="22" type="button" value="Clear" name="cmdClear">
						</td>
					</tr>
				</TABLE>
				<table width="100%">
					<TR>
						<TD><asp:button id="cmdFirst" accessKey="{" tabIndex="23" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text="<<" Visible="False"></asp:button><asp:button id="cmdPrev" accessKey="<" tabIndex="24" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text="<" Visible="False"></asp:button>&nbsp;Page
							<asp:label id="currentpg" runat="server" Width="32px"></asp:label>&nbsp;of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="32px"></asp:label>&nbsp;&nbsp;
							<asp:button id="cmdNext" accessKey=">" tabIndex="25" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text=">" Visible="False"></asp:button><asp:button id="cmdLast" accessKey="}" tabIndex="26" runat="server" Width="20px" CssClass="InputButton"
								Height="20px" Text=">>" Visible="False"></asp:button>&nbsp;&nbsp; Total 
							Records&nbsp; :&nbsp;
							<asp:label id="lblTotalRecs" runat="server"></asp:label>&nbsp; <INPUT id="optHtml" tabIndex="27" type="radio" CHECKED value="" name="optExportType" runat="server">
							HTML <INPUT id="optCSV" tabIndex="28" type="radio" value="" name="optExportType" runat="server">
							Excel &nbsp;&nbsp; <INPUT class="InputButton" id="cmdExport" style="WIDTH: 64px; HEIGHT: 20px" onclick="Export_Click();"
								tabIndex="29" type="button" value="Export" name="cmdExport" runat="server"></TD>
					</TR>
					<TR>
						<TD colSpan="5"><span id="Details">
								<table>
									<asp:xml id="XmlKYCCompliance" runat="server" TransformSource="css/KYCCompliance.xslt"></asp:xml></table>
							</span>
							<DIV></DIV>
						</TD>
					</TR>
				</table>
				</TABLE></form>
		</DIV>
	</body>
</HTML>

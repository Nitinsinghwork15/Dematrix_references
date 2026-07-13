<%@ Page language="c#" Codebehind="FRM_RPT_CLI_AccountDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_CLI_AccountDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>RPT_CLI_AccountDetails</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="../css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="../css/menu.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../scripts/CLI_SimpleAcct.js"></SCRIPT>
		<script language="javascript">
		function cmdClear_onclick()
		{	
			document.all("txtBranch").value = "";
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("txtPAN").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("lstClients").innerHTML="";
			document.all("txtSingleClient").value="";
			document.all("txtCopyClients").value="";
		    return ;
		}		
		function configOnclick() 
		{
				var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{			
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						

			  //max value 
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				
				document.all("DisplayType").value= oRetValue.DisplayType;
				//SetReportConfig(oRetValue);	
			}
			else
			{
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
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtFromClientId" 
					|| e.name == "txtToClientId" 
					|| e.name == "txtBranch"
					)
				{   
					e.onkeypress = new Function ("eventHandler('NUMBER','')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
				) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				//else if (e.name == "txtBranch")
				//{
				//	e.onkeypress = new Function ("eventHandler('SLIP')");	
				//}      
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;
				}      
				
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
			else if (retVal != null && Dest == "SINGLE")
				document.all("txtSingleClient").value=retVal.ClientId.substring(8,16);
			return;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function OpenPrintWin()
			{
			window.open("PrintFile.aspx");	
			}
			function submitMe()
			{
				var sError="";
				var retVal = false;
				var sFromCliId=document.all("txtFromClientId").value ;
				var sToCliId = document.all("txtToClientId").value ;
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				var sPan = document.all("txtPAN").value;
				  
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
					&& isDate(sToDate,"dd/MM/yyyy");
		
				if(trim(sFromCliId) == "" && trim(sToCliId) != "")
				{
					sError =sError +"Invalid Client Id range.\n";
					document.all("txtFromClientId").focus();
				}
				else if(trim(sFromCliId) != "" && trim(sToCliId) == "")
				{
					sError =sError +"Invalid Client Id range.\n";
					document.all("txtFromClientId").focus();
					
				}						
				else if(trim(sFromCliId) != "" && trim(sToCliId) != "")
				{
					var ClientIdFrom =  parseInt(trim(sFromCliId));
					var ClientIdTo =  parseInt(trim(sToCliId));
					
					if(sFromCliId > sToCliId)
					{
						sError =sError +"Client Id From cannot be greater than Client To.\n";
						document.all("txtFromClientId").focus();
					}
					 
				}
				var sClientList="";
				if(document.all("optClientsSelected").checked)
				{
					for(var j=0; j<document.all("lstClients").length; j++)
					{
						if(document.all("lstClients")(j).text !="")
						{
						sClientList +=document.all("lstClients")(j).text+",";
						}
										
					}
					
					if(sClientList == "")
					{
						sError = sError +"Enter Selective Clients.\n";
						document.all("hdnClientList").value="";
						document.all("txtSingleClient").focus();
					}
					else
					{
						sClientList=sClientList.substring(0,sClientList.length -1);
						document.all("hdnClientList").value=sClientList;
					}
				}
				if (document.all("optClientsRange").checked)
				{
					if (document.all("txtFromClientId").value=="" || document.all("txtToClientId").value=="")
					{
						alert("Please Enter Valid Client Range");
						return false;
					}
				}
				if(sToCliId == "" && sFromCliId == "" && sToDate == "dd/mm/yyyy" && sFromDate == "dd/mm/yyyy" && sClientList==""  && (sPan == "" || sPan.length < 10))
				 {
				  alert("Enter either valid Client id or Date or PAN.");
				  return false;
				 }
				/*if(!retVal) 
				{
					alert("Enter valid date range")
				}*/
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}
			if(sError != "")
			{
				alert(sError);
				return(false);
			}
			else
				return(true);
				
			}
			
		function optNormal_Click()
		{
		  if(document.all("optNormal").checked==true)
			{
				document.all("cmdConfig").disabled=false;
				document.all("DetailsType").style.display="None";
			}
		}
		
		function optChanged_Click()
		{
			if(document.all("optChanged").checked==true)
			{
				document.all("cmdConfig").disabled=true;
				document.all("DetailsType").style.display="Block";
				document.all("chkPAN").checked=false;
			}
		}
		
			function body_onload()
			{
			EnableAllClients();
			var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
			document.all("txtFromClientDPID").value = CdslDpId;
			document.all("txtToClientDPID").value = CdslDpId;
			document.all("txtSingleDPId").value =  CdslDpId ;
			//document.all("TempHide").style.display="none";
			if(document.all("optNormal").checked==true)
				optNormal_Click();
			
				var businessDate = window.parent.parent.frames("Header").document.all('lblcdslBusinessDate').innerText;
				if(document.all("txtFromDate").value == "dd/mm/yyyy")
				{
					//document.all("txtFromDate").value =  businessDate;
					//document.all("txtToDate").value= businessDate;
				}
				EnableDisable();
			}
			function EnableAllClients()
			{
				if(document.all("optAllClients").checked)
					{
						document.all("lstClients").innerHTML="";
						document.all("txtSingleClient").value="";
						document.all("txtCopyClients").value="";
						document.all("txtFromClientId").value="";
						document.all("txtToClientId").value="";
					
						document.all("txtFromClientId").disabled=true;
						document.all("txtToClientId").disabled=true;
						document.all("btnAdd").disabled=true;
						document.all("btnAddInBulk").disabled=true;
						document.all("btnRemoveAll").disabled=true;
						document.all("btnRemove").disabled=true;
						document.all("txtSingleClient").disabled=true;
						document.all("cmdFromSearchClient").disabled=true;
						document.all("cmdToSearchClient").disabled=true;
						document.all("cmdSearchClient").disabled=true;
						document.all("lstClients").disabled=true;
						document.all("txtCopyClients").disabled=true;
					}
			}
			function EnableDisable()
		{
			if(document.all("optAllClients").checked)
			{
				document.all("lstClients").innerHTML="";
				document.all("txtSingleClient").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";
			
				document.all("txtFromClientId").disabled=true;
				document.all("txtToClientId").disabled=true;
				document.all("btnAdd").disabled=true;
				document.all("btnAddInBulk").disabled=true;
				document.all("btnRemoveAll").disabled=true;
				document.all("btnRemove").disabled=true;
				document.all("txtSingleClient").disabled=true;
				document.all("cmdFromSearchClient").disabled=true;
				document.all("cmdToSearchClient").disabled=true;
				document.all("cmdSearchClient").disabled=true;
				document.all("lstClients").disabled=true;
				document.all("txtCopyClients").disabled=true;
				document.all("hdnClientList").value="";
			}
			if(document.all("optClientsRange").checked)
			{
			
				document.all("lstClients").innerHTML="";
				document.all("txtSingleClient").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";
			
				document.all("txtFromClientId").disabled=false;
				document.all("txtToClientId").disabled=false;
				document.all("btnAdd").disabled=true;
				document.all("btnRemoveAll").disabled=true;
				document.all("btnRemove").disabled=true;
				document.all("txtSingleClient").disabled=true;
				document.all("cmdFromSearchClient").disabled=false;
				document.all("cmdToSearchClient").disabled=false;
				document.all("cmdSearchClient").disabled=true;
				document.all("btnAddInBulk").disabled=true;
				document.all("lstClients").disabled=true;
				document.all("txtCopyClients").disabled=true;
				document.all("hdnClientList").value="";
			}
			if(document.all("optClientsSelected").checked)
			{
			
				document.all("lstClients").innerHTML="";
				document.all("txtSingleClient").value="";
				document.all("txtCopyClients").value="";
				document.all("txtFromClientId").value="";
				document.all("txtToClientId").value="";
				
				document.all("txtFromClientId").disabled=true;
				document.all("txtToClientId").disabled=true;
				document.all("btnAdd").disabled=false;
				document.all("btnRemoveAll").disabled=false;
				document.all("btnRemove").disabled=false;
				document.all("txtSingleClient").disabled=false;
				document.all("cmdFromSearchClient").disabled=true;
				document.all("cmdToSearchClient").disabled=true;
				document.all("cmdSearchClient").disabled=false;
				document.all("btnAddInBulk").disabled=false;
				document.all("lstClients").disabled=false;
				document.all("txtCopyClients").disabled=false;
				document.all("hdnClientList").value="";
			}
		}
		function cmdAddOnClick()
		{
			var ClientId ;
			ClientId = document.getElementById("txtSingleDPId").value + document.getElementById("txtSingleClient").value;
			var lstClients = document.all("lstClients");
			
			var newoption; 
			if (ClientId.length != 16)  
				{
					alert("Enter 8 digit Client Id.");
					document.all("txtSingleClient").focus();
					return;
				}
				
			var bClientExists;
					for(var i = lstClients.length-1; i >= 0 ;--i)
					{
						if(lstClients[i].text == ClientId)
						{
							bClientExists = true;						
						}				
					}
					if(!bClientExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = ClientId;			
						lstClients.add(newoption);		
					}
					else
					{
						alert("This Client is already exist in list")
					}
		}
		
		function cmdRemoveOnClick()
		{
				var lstClients = document.all("lstClients");			
				for(var i = lstClients.length-1; i >= 0 ;--i)
				{			
					if(lstClients[i].selected == true )
					{
						lstClients.remove(i);				
					}							
				}		
		}
		
		function cmdRemoveAllOnClick()
		{
			document.all("lstClients").innerHTML="";
		}
		
		function cmdAddInBulk_onclick()
		{
			var sBulkClients = document.all("txtCopyClients").value;
			if(sBulkClients.length == 0)
			{
				alert("No Client data found.");
				document.all("txtCopyClients").focus();
				return;
			}
			var sBUlkBranchArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			if(sBUlkBranchArray.length>888)
			{
				alert("Only 888 client's bulk report generation is allowed.");
				document.all("txtCopyClients").focus();
				return;
			}
			
			for(var i=0; i<sBUlkBranchArray.length; i++)
			{
				if(document.all("lstClients").length<889)
				{
					if(count<889)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkBranchArray[i].substring(0,16);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClients").length; j++)
						{
							if(document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0,16))
							{
								sPresent = sBUlkBranchArray[i].substring(0,16);
							}
						}
						
						for(var j=1; j<7; j++)
						{
							if(sBUlkBranchArray[i].substring(0,j)== " ")
							{
								sSpace = "Y";
								sError = "Non numeric data excluded.";
							}
						}
						
						if(!isNaN(sBUlkBranchArray[i].substring(0,16)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClients").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkBranchArray[i].substring(0,16)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
				else
				{
					sError = "Only 800 client's bulk report generation is allowed.";
				}
			}
			
			if(sError != "")
			{
				alert(sError);
			}
		}
		
		</script>
	</HEAD>
	<body onload="body_onload();addhandlers(document.all)">
		<form id="RPT_CLI_AccountDetails" method="post" runat="server">
			<table style="WIDTH: 354px; HEIGHT: 30px">
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" Width="213px" CssClass="pagetitle">Client Account Details Report</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="3"><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
				</TR>
			</table>
			<TABLE style="Z-INDEX: 101; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; HEIGHT: 165px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid; LEFT: 8px"
				id="Table1" border="0" cellSpacing="0" cellPadding="1" width="65%">
				<TR id="TempHide">
					<TD style="WIDTH: 112px"></TD>
					<TD colSpan="4"><INPUT style="VISIBILITY: hidden" id="optNormal" onclick="optNormal_Click();" value=""
							CHECKED type="radio" name="optNormal1" runat="server"> &nbsp;&nbsp;&nbsp; <INPUT style="VISIBILITY: hidden" id="optChanged" onclick="optChanged_Click();" value=""
							type="radio" name="optNormal1" runat="server">&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 112px; HEIGHT: 9px">
						<P>Branch</P>
					</TD>
					<TD style="HEIGHT: 9px" colSpan="4"><asp:textbox id="txtBranch" tabIndex="1" runat="server" Width="53px" CssClass="inputtext" Height="20px"
							MaxLength="6"></asp:textbox><INPUT accessKey="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" class="inputbutton"
							onclick="cmdSearchBranch_onclick();" value="..." type="button">&nbsp;</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 112px">Acct Opening Date From</TD>
					<TD style="WIDTH: 185px" colSpan="2"><INPUT style="WIDTH: 79px; HEIGHT: 20px" id="txtFromDate" class="inputtext" value="dd/mm/yyyy"
							maxLength="10" size="7" name="txtFromDate" runat="server">&nbsp; 
						&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD>To
					</TD>
					<TD><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtToDate" class="inputtext" value="dd/mm/yyyy"
							maxLength="10" size="8" name="txtToDate" runat="server">&nbsp;
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 112px">Client ID &nbsp;&nbsp;</TD>
					<TD style="WIDTH: 180px"><INPUT id="optAllClients" onclick="EnableDisable();" value="optAllClients" CHECKED type="radio"
							name="optClients" runat="server">
						<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">All</DIV>
						<INPUT id="optClientsRange" onclick="EnableDisable();" value="optClientsRange" type="radio"
							name="optClients" runat="server">
						<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Range
						</DIV>
						<INPUT id="optClientsSelected" onclick="EnableDisable();" value="optClientsSelected" type="radio"
							name="optClients" runat="server">
						<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Selected</DIV>
					</TD>
					<td style="WIDTH: 1px"></td>
				</TR>
				<TR>
					<TD style="WIDTH: 112px; HEIGHT: 10px">Client Id From</TD>
					<TD style="WIDTH: 185px; HEIGHT: 10px" colSpan="2"><INPUT style="WIDTH: 63px; HEIGHT: 20px" id="txtFromClientDPID" class="inputtext" readOnly
							maxLength="16" size="5" name="txtFromDPID" runat="server"> <INPUT style="WIDTH: 63px; HEIGHT: 20px" id="txtFromClientId" class="inputtext" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');"
							maxLength="8" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdFromSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('FROM');"
							value="..." type="button" name="Button1"></TD>
					<TD style="HEIGHT: 10px">To
					</TD>
					<TD style="HEIGHT: 10px"><INPUT style="WIDTH: 62px; HEIGHT: 20px" id="txtToClientDPID" class="inputtext" readOnly
							maxLength="16" size="5" name="txtFromDPID" runat="server"> <INPUT style="WIDTH: 63px; HEIGHT: 20px" id="txtToClientId" class="inputtext" onchange="addZerosToLeft(this);"
							maxLength="8" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdToSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('TO');"
							value="..." type="button" name="Button2"></TD>
				</TR>
				<tr>
					<td style="WIDTH: 112px">Single Entry</td>
					<td colspan="2"><INPUT style="Z-INDEX: 0; WIDTH: 63px; HEIGHT: 20px" id="txtSingleDPId" class="inputText"
							readOnly maxLength="8" size="6" name="txtSingleDPId" runat="server">&nbsp;<INPUT style="WIDTH: 60px; HEIGHT: 20px" id="txtSingleClient" class="inputtext" maxLength="8"
							onchange="addZerosToLeft(this);" name="txtSingleClient" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdSearchClient" class="InputButton" onclick="cmdSearchClient_OnClick('SINGLE');"
							value="..." type="button" name="cmdSearchClient">&nbsp; <input style="WIDTH: 60px; HEIGHT: 20px" id="btnAdd" class="InputButton" onclick="cmdAddOnClick();"
							value="Add" type="button" name="btnAdd"></td>
					<td></td>
				</tr>
				<tr>
					<td style="WIDTH: 112px"></td>
					<td colSpan="4">
						<table>
							<tr>
								<td colSpan="3">&nbsp;<SELECT style="Z-INDEX: 0; WIDTH: 120px; HEIGHT: 90px" id="lstClients" multiple size="16"
										name="lstClients" runat="server"></SELECT>
								</td>
								<td>
									<table>
										<tr>
											<td><INPUT style="WIDTH: 90px; HEIGHT: 20px" id="btnAddInBulk" class="InputButton" onclick="cmdAddInBulk_onclick();"
													value="<<Add in Bulk" type="button" name="btnAddInBulk">
											</td>
										</tr>
										<tr>
											<td><INPUT style="WIDTH: 60px; HEIGHT: 20px" id="btnRemove" class="InputButton" onclick="cmdRemoveOnClick();"
													value="Remove" type="button" name="btnRemove">
											</td>
										</tr>
										<tr>
											<td><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="btnRemoveAll" class="InputButton" onclick="cmdRemoveAllOnClick();"
													value="Remove All" type="button" name="btnRemoveAll">
											</td>
										</tr>
									</table>
								</td>
								<td><TEXTAREA style="Z-INDEX: 0; WIDTH: 137px; HEIGHT: 80px; OVERFLOW: auto" id="txtCopyClients"
										tabIndex="6" rows="5" cols="14" name="txtCopyClients"></TEXTAREA></td>
							</tr>
						</table>
					</td>
				</tr>
				</TD></TR>
				<TR>
					<td style="WIDTH: 112px">PAN
					</td>
					<td colSpan="4"><INPUT style="WIDTH: 96px; HEIGHT: 20px" id="txtPAN" class="inputtext" maxLength="10" size="10"
							name="txtPAN" runat="server">
					</td>
				</TR>
				<TR id="DetailsType">
					<TD style="WIDTH: 112px; HEIGHT: 9px">Modified</TD>
					<TD style="WIDTH: 185px; HEIGHT: 9px; hidden: " colSpan="2"><INPUT id="chkPAN" onclick="chkPAN_OnClick();" value="" type="checkbox" name="chkPAN" runat="server">&nbsp;Only 
						Pan Modification</TD>
					<TD style="HEIGHT: 9px"></TD>
					<TD style="HEIGHT: 9px"><INPUT style="WIDTH: 20px; HEIGHT: 19px" id="ExportType" value="PDF" maxLength="2" size="1"
							type="hidden" name="ExportType" runat="server"><INPUT style="WIDTH: 15px; HEIGHT: 19px" id="DisplayType" value="VIEW" maxLength="2" size="1"
							type="hidden" name="DisplayType" runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="5" align="right"><INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="hdnClientList" maxLength="2" size="1"
							type="hidden" name="hdnClientList" runat="server"><INPUT style="WIDTH: 21px; HEIGHT: 19px" id="hdnLeftMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnLeftMargin" runat="server"> <INPUT style="WIDTH: 29px; HEIGHT: 19px" id="hdnLinesPerPage" value="75" maxLength="2"
							size="1" type="hidden" name="hdnLinesPerPage" runat="server"> <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnPrintedStny" value="N" maxLength="2" size="1"
							type="hidden" name="hdnPrintedStny" runat="server"> <INPUT style="WIDTH: 27px; HEIGHT: 19px" id="hdnCharsPerRow" value="97" maxLength="2" size="1"
							type="hidden" name="hdnCharsPerRow" runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnTopMargin" value="2" maxLength="2" size="1"
							type="hidden" name="hdnTopMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnBottomMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnBottomMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnRightMargin" value="0" maxLength="2" size="1"
							type="hidden" name="hdnRightMargin" runat="server"> <INPUT style="WIDTH: 20px; HEIGHT: 19px" id="hdnFormFeed" value="Y" maxLength="2" size="1"
							type="hidden" name="hdnFormFeed" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="68px" Height="16px" Enabled="False" Text="Text File"></asp:checkbox><asp:button accessKey="v" id="cmdView" runat="server" Width="80px" CssClass="inputbutton" Height="20px"
							Text="View Report"></asp:button><INPUT accessKey="f" style="WIDTH: 80px; HEIGHT: 20px" id="cmdConfig" class="inputButton"
							onclick="configOnclick()" value="Configure" type="button" name="cmdConfig"> <INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="inputButton"
							onclick="cmdClear_onclick()" value="Clear" type="button" name="cmdClear"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

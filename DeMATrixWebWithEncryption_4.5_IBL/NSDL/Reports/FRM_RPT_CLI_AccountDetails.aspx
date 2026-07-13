<%@ Page language="c#" Codebehind="FRM_RPT_CLI_AccountDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Reports.FRM_RPT_CLI_AccountDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>RPT_CLI_AccountDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<!--<SCRIPT language="Javascript" src="../scripts/IndividualAccnt.js"></SCRIPT>-->
		<script language="javascript">
		function cmdView_onClick()
		{	
			
		}
		function configOnclick() 
  		{
			var oArg = new Object();
			var oArgType= new Object();	
			if(document.all("chkTextFile").checked)
			{						
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						
				oArg.DisplayType= document.all("DisplayType").value;	
			  //max value 
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
				
			 //min value 
				oArg.colPerLineMin = 90; 
				oArg.linesPerPageMin = 75;				
				oArg.topMarginMin  = 5;					 
			     //new 
				oArg.leftMarginMin = 5;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;				
								
							  								
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				document.all("DisplayType").value=oRetValue.DisplayType;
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
				
				
				/*
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{				
					// set values 	
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;										
	                // new values set 				                
					document.all("hdnBottomMargin").value = oRetValue.bottomMargin ;					
					document.all("hdnRightMargin").value=  oRetValue.RightMargin ;
					document.all("hdnFormFeed").value=  oRetValue.formFeed ;				
					return ;
				}
				*/
		}
		function cmdClear_Onclick()
		{
			document.all("txtBranch").value = "";
			document.all("txtFromClientId").value = "";
			document.all("txtToClientId").value = "";
			document.all("txtFromDate").value = "dd/mm/yyyy";
			document.all("txtToDate").value = "dd/mm/yyyy";
			document.all("txtPAN").value = "";
			document.all("optNormal").checked=true
			document.all("txtSingleClient").value = "";
			document.all("lstClients").innerHTML="";
			document.all("txtCopyClients").innerHTML="";
			optNormal_Click()
			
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
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}        
				else if (e.name == "txtFromDate"
						|| e.name == "txtToDate"
				) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				else if(e.name == "txtPAN")
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;	
				}       
				else
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} 
			}
			return true;
		}
		function cmdSearchClient_OnClick(Dest)
		{ 
			var retVal; 
			retVal = window.showModalDialog("../FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
				document.all("txtFromClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			else if (retVal != null && Dest == "SINGLE")
				document.all("txtSingleClient").value=retVal.ClientId;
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
		
		function optNormal_Click()
		{
		  if(document.all("optNormal").checked==true)
			{
				document.all("chkTextFile").disabled=true;
				//document.all("cmdConfig").disabled=false;
				document.all("chkTextFile").checked=true;
				document.all("chkTextFile").disabled=false;
				document.all("ReportType").style.display="None";
                document.all("DetailsType").style.display = "None";
                document.all("txtBranch").disabled = false;
                document.all("txtPAN").disabled = false;
                document.getElementById("Label2").innerHTML = "Acct Opening Date From :";
			}
		}
	
		function optChanged_Click()
		{
			if(document.all("optChanged").checked==true)
			{
				//document.all("cmdConfig").disabled=true;
				document.all("chkTextFile").checked=false;
				document.all("ReportType").style.display="Block";
				document.all("DetailsType").style.display="Block";
                document.all("optLetter").disabled = false;
                document.all("optReport").disabled = false;
                document.all("chkPAN").checked = false;
                document.all("chkPAN").disabled = false;
				chkPAN_OnClick();
                document.all("chkTextFile").disabled = true;
                document.all("txtBranch").disabled = false;
                document.all("txtPAN").disabled = false;
                document.getElementById("Label2").innerHTML = "Acct Opening Date From :";
			}
		}
            function dpmmodify_Click() {
                if (document.all("dpmmodification").checked == true) {
                    document.all("txtBranch").disabled = true;
                    document.all("txtPAN").disabled = true;
                    document.all("optLetter").disabled = true;
                    document.all("optReport").disabled = true;
                    document.all("chkPAN").disabled = true;
                    document.all("chkPAN").checked = false;
                    document.all("chkTextFile").disabled = true;
                    document.all("chkTextFile").checked = false;
                    document.all("optReport").checked = true;
                    document.getElementById("Label2").innerHTML = "Modification Date From :";
                }
            }
		function Body_onLoad()
		{
		 EnableAllClients();
		 if(document.all("optNormal").checked==true)
			optNormal_Click();
		//document.all("chkTextFile").checked=false;
		}
		
		function chkPAN_OnClick()
		{
			   
		   if(document.all("chkPAN").checked==true)
			{
			   document.all("chkTextFile").disabled=true;
		       document.all("chkTextFile").checked=false;
		       document.all("optLetter").disabled=true;
		       document.all("optReport").checked=true;
		    }
		   else
			{
			   document.all("optLetter").disabled=false;
			   document.all("chkTextFile").disabled=false;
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
				var sYear = new String()
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				var sBranch = document.all("txtBranch").value ;
				var sFromCliId=document.all("txtFromClientId").value ;
				var sToCliId = document.all("txtToClientId").value ;
				var sPan = document.all("txtPAN").value;
				var retClieId = true ;
				var retBranch = true ;
				var retAll = true ;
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
					
					if(ClientIdFrom > ClientIdTo)
					{
						sError =sError +"Client Id From cannot be greater than Client To.\n";
						document.all("txtFromClientId").focus();
					}
					else
					{
						return txtClientId_onBlur(document.all("txtFromClientId"));
						return txtClientId_onBlur(document.all("txtToClientId"));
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
		
				if(document.all("optChanged").checked==true)
				{
					if(document.all("txtFromDate").value == "dd/mm/yyyy" || document.all("txtToDate").value == "dd/mm/yyyy")
					{
						alert("Enter the Date Range.");
						return false;
					}
                }
                if (sToDate != "dd/mm/yyyy" && sFromDate != "dd/mm/yyyy" && document.all("dpmmodification").checked == true) {
                    //debugger;
                    if (getDateDiff(sFromDate, sToDate) > 30) {
                        alert("Enter date range for 30 days only.");
                        return false;
                    }
                }
			
				retVal = isDate(sFromDate,"dd/MM/yyyy") 
						&& isDate(sToDate,"dd/MM/yyyy") ;
						
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					alert("Error, From Date is greater than To Date.");
					return(retValCompare);
					}
				}				
				if(retVal) 
				{
					sYear = sFromDate;
					if (sYear.substr(6,4)*1 < 1753)
					{
						alert("Invalid From Date");
						return false;	
					}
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
			return( retAll);				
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
		
			var txtCopyClients ;
			txtSingleClient = document.getElementById("txtSingleClient");
			var lstClients = document.all("lstClients");
			
			var newoption; 
			
			if (txtSingleClient.value.length != 8)  
				{
					alert("Enter 8 digit Client Id.");
					document.all("txtSingleClient").focus();
					return;
				}
				
			var bClientExists;
					for(var i = lstClients.length-1; i >= 0 ;--i)
					{
						if(lstClients[i].text == txtSingleClient.value)
						{
							bClientExists = true;						
						}				
					}
					if(!bClientExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtSingleClient.value;			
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
						newoption.text = sBUlkBranchArray[i].substring(0,8);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClients").length; j++)
						{
							if(document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0,8))
							{
								sPresent = sBUlkBranchArray[i].substring(0,8);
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
						
						if(!isNaN(sBUlkBranchArray[i].substring(0,8)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClients").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkBranchArray[i].substring(0,8)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
				else
				{
					sError = "Only 888 client's bulk report generation is allowed.";
				}
			}
			
			if(sError != "")
			{
				alert(sError);
			}
		}
		function txtClientId_onBlur(ClientId)
		{
			var isNumber = ClientId.value;
			if(isNumber.length <8 && isNumber.length!=0)
			{
				alert("Invalid Client Id");
				return(false);
			}
			else
				return(true);
			
		}
		</script>
</HEAD>
	<body onload="addhandlers(document.all);Body_onLoad();" ms_positioning="GridLayout">
		<form id="RPT_CLI_AccountDetails" method="post" target="RptFrame" runat="server">
			<iframe style="Z-INDEX: 102; POSITION: absolute; WIDTH: 300px; DISPLAY: none; HEIGHT: 42px; TOP: 312px; LEFT: 8px"
				name="framex"></iframe>
			<table>
				<TR>
					<TD colSpan="3"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="226px">Client Account Details Report</asp:label></TD>
				</TR>
				<TR>
					<TD colSpan="3"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
				<TR>
				</TR>
			</table>
			<TABLE id="Table2" style="Z-INDEX: 103; BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid; LEFT: 80px"
				cellSpacing="0" cellPadding="1" border="0">
				<TR>
					<TD>Report Type</TD>
					<TD style="WIDTH: 325px"><INPUT id="optNormal" onclick="optNormal_Click();" type="radio" CHECKED name="optChanged1"
							runat="server" tabIndex="1">&nbsp;Client Master&nbsp; <INPUT id="optChanged" onclick="optChanged_Click();" type="radio" value="Radio1" name="optChanged1"
							runat="server" tabIndex="2">&nbsp;Modification
                        <INPUT id="dpmmodification" onclick="dpmmodify_Click();" type="radio" value="Radio2" name="optChanged1"
							runat="server" tabIndex="2">&nbsp;DPM Modification

					</TD>

					<td></td>
					<td></td>
				</TR>
				<TR>
					<TD><asp:label id="Label1" runat="server">Branch :</asp:label></TD>
					<TD style="WIDTH: 250px"><asp:textbox id="txtBranch" tabIndex="3" runat="server" CssClass="inputtext" Width="76px" MaxLength="6"
							Height="20px"></asp:textbox>&nbsp;<INPUT class="inputbutton" style="WIDTH: 20px; HEIGHT: 20px" accessKey="cmdSearchBranch"
							onclick="cmdSearchBranch_onclick();" type="button" value="..." tabIndex="4"></TD>
					<td></td>
					<td></td>
				</TR>
				<TR>
					<TD>Client ID &nbsp;&nbsp;</TD>
					<TD style="WIDTH: 250px"><INPUT id="optAllClients" onclick="EnableDisable();" type="radio" CHECKED value="optAllClients"
							name="optClients" runat="server">
						<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">All</DIV>
						<INPUT id="optClientsRange" onclick="EnableDisable();" type="radio" value="optClientsRange"
							name="optClients" runat="server">
						<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Range
						</DIV>
						<INPUT id="optClientsSelected" onclick="EnableDisable();" type="radio" value="optClientsSelected"
							name="optClients" runat="server">
						<DIV style="DISPLAY: inline" ms_positioning="FlowLayout">Selected</DIV>
					</TD>
					<td></td>
					<td></td>
				</TR>
				<TR>
					<TD><asp:label id="Label4" runat="server">Client Id From</asp:label></TD>
					<TD style="WIDTH: 250px"><asp:textbox id="txtFromClientId" onblur="txtClientId_onBlur(this);" tabIndex="5" runat="server" CssClass="inputtext" Width="75px"
							MaxLength="8" Height="20px" onchange="CopyTo(this.value,'txtToClientId');" Columns="14"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
							type="button" value="..." name="Button1" tabIndex="6">&nbsp;<FONT color="red">* </FONT>
						To
						<asp:textbox id="txtToClientId" onblur="txtClientId_onBlur(this);" tabIndex="7" runat="server" CssClass="inputtext" Width="75px"
							MaxLength="8" Height="20px" Columns="14"></asp:textbox>&nbsp;<INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
							type="button" value="..." name="Button2" tabIndex="8">&nbsp;<FONT color="red">*</FONT></TD>
					<td></td>
					<td></td>
				</TR>
				<tr>
					<td>Single Entry</td> 
					<td style="WIDTH: 250px"><INPUT class="inputtext" id="txtSingleClient" onblur="txtClientId_onBlur(this);" style="WIDTH: 60px; HEIGHT: 20px" maxLength="8"
							name="txtSingleClient" runat="server"> <INPUT class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('SINGLE');"
							type="button" value="..." name="cmdSearchClient"> <input class="InputButton" id="btnAdd" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdAddOnClick();"
							type="button" value="Add" name="btnAdd"></td>
					<td></td>
					<td></td>
				</tr>
				<tr>
					<td></td>
					<td>
						<table>
							<tr>
								<td colspan="3"><SELECT id="lstClients" style="WIDTH: 90px; HEIGHT: 90px" multiple size="8" name="lstClients"
										runat="server"></SELECT>
								</td>
								<td>
									<table>
										<tr>
											<td><INPUT class="InputButton" id="btnAddInBulk" style="WIDTH: 90px; HEIGHT: 20px" onclick="cmdAddInBulk_onclick();"
													type="button" value="<<Add in Bulk" name="btnAddInBulk">
											</td>
										</tr>
										<tr>
											<td><INPUT class="InputButton" id="btnRemove" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRemoveOnClick();"
													type="button" value="Remove" name="btnRemove">
											</td>
										</tr>
										<tr>
											<td><INPUT class="InputButton" id="btnRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllOnClick();"
													type="button" value="Remove All" name="btnRemoveAll">
											</td>
										</tr>
									</table>
								</td>
								<td>
									<TEXTAREA id="txtCopyClients" style="WIDTH: 90px; HEIGHT: 90px; OVERFLOW: auto" tabIndex="6"
										name="txtCopyClients" rows="7" cols="12"></TEXTAREA></td>
							</tr>
						</table>
					</td>
				</tr></TD></TR>
				<TR>
					<TD><asp:label id="Label2" runat="server">Acct Opening Date From :</asp:label></TD>
					<TD style="WIDTH: 250px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 75px; HEIGHT: 20px" maxLength="10"
							value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="9"> &nbsp;To <INPUT class="inputtext" id="txtToDate" style="WIDTH: 75px; HEIGHT: 20px" maxLength="10"
							value="dd/mm/yyyy" name="txtToDate" runat="server" tabIndex="10">&nbsp;
					</TD>
					<td></td>
					<td></td>
				</TR>
				<TR>
					<td>
						PAN
					</td>
					<td>
						<INPUT class="inputtext" id="txtPAN" style="WIDTH: 96px; HEIGHT: 20px" maxLength="10" name="txtPAN"
							runat="server" size="10" tabIndex="11">&nbsp;
					</td>
				</TR>
				<TR id="ReportType">
					<TD>Type</TD>
					<TD style="WIDTH: 250px"><INPUT id="optLetter" onclick="optNormal_Click();" type="radio" CHECKED value="" name="optType"
							runat="server" tabIndex="12">&nbsp;Letter <INPUT id="optReport" onclick="optChanged_Click();" type="radio" value="" name="optType"
							runat="server" tabIndex="13">&nbsp;Report</TD>
					<td></td>
					<td></td>
				</TR>
				<TR id="DetailsType">
					<TD>Modified</TD>
					<TD style="WIDTH: 250px"><INPUT id="chkPAN" onclick="chkPAN_OnClick();" type="checkbox" value="" name="chkPAN" runat="server"
							tabIndex="14">&nbsp;Only Pan Modification</TD>
					<td></td>
					<td></td>
				</TR>
				<TR>
					<TD style="WIDTH: 359px; HEIGHT: 16px" colSpan="2"><asp:checkbox id="chkTextFile" runat="server" Width="71px" Text="Text File" tabIndex="15"></asp:checkbox><asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputbutton" Width="80px" Height="20px"
							Text="View Report" tabIndex="16"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
							onclick="configOnclick()" type="button" value="Configure" name="cmdConfig" tabIndex="17">
						<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							onclick="cmdClear_Onclick()" type="button" value="Clear" name="cmdClear" CssClass="inputbutton"
							Width="90" Height="20" Text="Clear" tabIndex="18"></TD>
					<td></td>
					<td></td>
				</TR>
				<TR>
					<TD style="WIDTH: 359px; HEIGHT: 16px" colSpan="2"><INPUT id="hdnLeftMargin" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="110" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="2" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="ExportType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"><INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="hdnClientList" maxLength="2" size="1"
							type="hidden" name="hdnClientList" runat="server"></TD>
					<td></td>
					<td></td>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

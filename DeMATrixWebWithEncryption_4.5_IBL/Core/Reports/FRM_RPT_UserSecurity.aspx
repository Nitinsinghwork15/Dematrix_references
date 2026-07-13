<%@ Page language="c#" Codebehind="FRM_RPT_UserSecurity.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.FRM_RPT_UserSecurity" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<TITLE>FRM_RPT_USM_UserSecurity</TITLE>
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../nsdl/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript">
		function cmdClear_onClick()
		{
			document.all("txtUserId").value = "";
			document.all("txtLocationId").value = "";
			document.all("txtRole").value = ""; 
			document.all("cmbDPOperation").selectedIndex =0;
			document.all("cmbReportType").selectedIndex = 0;
			document.all("lstBranch").innerHTML="";
			document.all("txtCopyClients").value = ""; 
			document.all("txtPeriodFrom").value = "dd/mm/yyyy"; 
			document.all("txtPeriodTo").value = "dd/mm/yyyy"; 
			document.all("hdnCSVList").value = ""; 
			document.all("chkCSVOutput").checked=true;
			document.all("chkText").checked=true;
			document.all("pnFormat").style.display = "none";
			EnableDisable();
		}
		
		function cmdRemoveBranches_onclick()	
		{
			var lstBranch = document.all("lstBranch");			
			for(var i = lstBranch.length-1; i >= 0 ;--i)
			{			
				if(lstBranch[i].selected == true )
				{
					lstBranch.remove(i);				
				}							
			}		
		}
		
		function cmdRemoveAlBranches_onclick()	
		{
			document.all("lstBranch").innerHTML="";
		}
		function cmdAddBranches_onclick()
		{
			var txtLocationId = document.getElementById("txtLocationId");
			var txtRole = document.getElementById("txtRole");
			var txtUserId = document.getElementById("txtUserId");
			var lstBranch = document.all("lstBranch");
			var newoption; 
			
			/*if(document.all("cmbReportType").value == "A")
			{
				if (txtLocationId.value.length < 6)  
				{
					alert("Enter 6 digit location");
					return;
				}
				if(txtLocationId.value != "" )
				{
					var bBranchExists;
					for(var i = lstBranch.length-1; i >= 0 ;--i)
					{
						if(lstBranch[i].text == txtLocationId.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtLocationId.value;			
						lstBranch.add(newoption);		
					}
					else
					{
						alert("This location already exist in list")
					}
				}
			}*/
			
			if(document.all("cmbReportType").value == "B" || document.all("cmbReportType").value == "C")
			{
				if (txtRole.value.length == 0)  
				{
					alert("Enter Role.");
					return;
				}
				if(txtRole.value != "" )
				{
					var bBranchExists;
					for(var i = lstBranch.length-1; i >= 0 ;--i)
					{
						if(lstBranch[i].text == txtRole.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						if(!isNaN(txtRole.value))
						{
						newoption = document.createElement("OPTION");			
						newoption.text = txtRole.value;			
						lstBranch.add(newoption);	
						}
						else
						{
						alert("Enter Numeric Role Id")
						}	
					}
					else
					{
						alert("This Role already exist in list")
					}
				}
			}
			else if(document.all("cmbReportType").value == "A" || document.all("cmbReportType").value == "D")
			{
				if (txtUserId.value.length == 0)  
				{
					alert("Enter User Id.");
					return;
				}
				if(txtUserId.value != "" )
				{
					var bBranchExists;
					for(var i = lstBranch.length-1; i >= 0 ;--i)
					{
						if(lstBranch[i].text == txtUserId.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtUserId.value;			
						lstBranch.add(newoption);		
					}
					else
					{
						alert("This User Id already exist in list")
					}
				}
			}
			
			else
			{
				if (txtLocationId.value.length != 6)  
				{
					alert("Enter 6 digit location");
					return;
				}
				if(txtLocationId.value != "" )
				{
					var bBranchExists;
					for(var i = lstBranch.length-1; i >= 0 ;--i)
					{
						if(lstBranch[i].text == txtLocationId.value)
						{
							bBranchExists = true;						
						}				
					}
					if(!bBranchExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtLocationId.value;			
						lstBranch.add(newoption);		
					}
					else
					{
						alert("This location already exist in list")
					}
				}
			}
		}
		function cmdAddClientsInBulk_onclick()
		{
			var sBulkClients = document.all("txtCopyClients").value;
			if(sBulkClients.length == 0)
			{
				alert("No data found.");
				return;
			}
			var sBUlkBranchArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			
			/*if(document.all("cmbReportType").value == "A")
			{
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstBranch").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							newoption.text = sBUlkBranchArray[i].substring(0,6);
							//alert(1);
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstBranch").length; j++)
							{
								if(document.all("lstBranch")(j).text == sBUlkBranchArray[i].substring(0,6))
								{
									sPresent = sBUlkBranchArray[i].substring(0,6);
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
							
							if(!isNaN(sBUlkBranchArray[i].substring(0,6)))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstBranch").add(newoption);
										count = count+1;
									}
								}	
							if(isNaN(sBUlkBranchArray[i].substring(0,6)))
							{
								sError = "Non numeric data excluded.";
							}
						}
					}
				}
			}*/
			if(document.all("cmbReportType").value == "B" || document.all("cmbReportType").value == "C")
			{
				
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstBranch").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							
							newoption.text = sBUlkBranchArray[i];
							
						
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstBranch").length; j++)
							{
							
								if(document.all("lstBranch")(j).text == sBUlkBranchArray[i])
								{
									sPresent = sBUlkBranchArray[i];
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
							
							if(!isNaN(sBUlkBranchArray[i]))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstBranch").add(newoption);
										count = count+1;
									}
								}	
							if(isNaN(sBUlkBranchArray[i]))
							{
								sError = "Non numeric data excluded.";
							}
						}
					}
				}
			}
			else if(document.all("cmbReportType").value == "A" || document.all("cmbReportType").value == "D")
			{
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstBranch").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							newoption.text = sBUlkBranchArray[i].substring(0,8);
							//alert(1);
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstBranch").length; j++)
							{
								if(document.all("lstBranch")(j).text == sBUlkBranchArray[i].substring(0,8))
								{
									sPresent = sBUlkBranchArray[i].substring(0,8);
								}
							}
							
							for(var j=1; j<9; j++)
							{
								if(sBUlkBranchArray[i].substring(0,j)== " ")
								{
									sSpace = "Y";
									sError = "Non numeric data excluded.";
								}
							}
							
							//if(isNaN(sBUlkBranchArray[i].substring(0,8)))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstBranch").add(newoption);
										count = count+1;
									}
								}	
							/*if(isNaN(sBUlkBranchArray[i].substring(0,8)))
							{
								sError = "Non numeric data excluded.";
							}*/
						}
					}
				}
			}
			else
			{
				for(var i=0; i<sBUlkBranchArray.length; i++)
				{
					if(document.all("lstBranch").length<100)
					{
						if(count<100)
						{
							newoption = document.createElement("OPTION");
							newoption.text = sBUlkBranchArray[i].substring(0,6);
							//alert(1);
							sPresent ="";
							sSpace="";
							for(var j=0; j<document.all("lstBranch").length; j++)
							{
								if(document.all("lstBranch")(j).text == sBUlkBranchArray[i].substring(0,6))
								{
									sPresent = sBUlkBranchArray[i].substring(0,6);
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
							
							if(!isNaN(sBUlkBranchArray[i].substring(0,6)))
								if(sSpace == "")
								{
									if(sPresent == "")
									{
										document.all("lstBranch").add(newoption);
										count = count+1;
									}
								}	
							if(isNaN(sBUlkBranchArray[i].substring(0,6)))
							{
								sError = "Non numeric data excluded.";
							}
						}
					}
				}
			}
			if(sError != "")
			{
				alert(sError);
			}
			
			}
			function submitMe()
			{
				var retVal = false;
				document.all("hdnCSVList").value="";
				if(document.all("chkText").checked==true && document.all("chkCSVOutput").checked==true)
				{
					alert("Invalid Selection,Select either Text file or CSV output.");
					return false;
				}
				if(document.all("cmbReportType").value=="E")
				{
					if(document.all("txtPeriodFrom").value == "dd/mm/yyyy" && document.all("txtPeriodTo").value == "dd/mm/yyyy")
					{
						alert("Enter date range.");
						return false;
					}
					if(document.all("txtPeriodFrom").value == "dd/mm/yyyy" && document.all("txtPeriodTo").value != "dd/mm/yyyy")
					{
						alert("Enter valid date range.");
						return false;
					}
					if(document.all("txtPeriodFrom").value != "dd/mm/yyyy" && document.all("txtPeriodTo").value == "dd/mm/yyyy")
					{
						alert("Enter valid date range.");
						return false;
					}
					if((document.all("txtPeriodFrom").value !="dd/mm/yyyy") && (document.all("txtPeriodTo").value !="dd/mm/yyyy"))
					{
						var retValCompare = compareDates(document.all("txtPeriodFrom").value,document.all("txtPeriodTo").value);
						if(!retValCompare)
						{
							alert("From Date is greater than To Date.");
							return false;
						}
					}
				}
				var sCSVList="";
				for(var j=0; j<document.all("lstBranch").length; j++)
				{
					sCSVList +=document.all("lstBranch")(j).text+",";
									
				}
				document.all("hdnCSVList").value =sCSVList;
				return true;
			}
		function EnableDisable()
		{
		
			if(document.all("chkText").checked)
			{
			
				//document.all("chkTextFile").disabled =false;
				document.all("cmdConfig").disabled =false;
				document.all("chkCSVOutput").checked=false;
				document.all("chkText").checked=true;
				document.all("optFormat1").checked=true;
				document.all("optFormat1").disabled=false;
				document.all("optFormat2").disabled=false;
			}
			else
			{
			
				document.all("chkText").checked=false;
				document.all("chkCSVOutput").checked=true;
				document.all("cmdConfig").disabled=true;
				document.all("optFormat1").checked=true;
				document.all("optFormat1").disabled=true;
				document.all("optFormat2").disabled=true;
			}
		}
		
		function EnableTextFile()
		{
		
			//document.all("chkCSVOutput").checked=false;
			//document.all("cmdConfig").disabled=false;
			if(document.all("chkText").checked)
			{
			document.all("chkCSVOutput").checked=false;
			document.all("cmdConfig").disabled=false;
			document.all("optFormat1").checked=true;
			document.all("optFormat1").disabled=false;
			document.all("optFormat2").disabled=false;
			}
			else
			{
			document.all("chkCSVOutput").checked=true;
			document.all("cmdConfig").disabled=true;
			document.all("optFormat1").checked=true;
			document.all("optFormat1").disabled=true;
			document.all("optFormat2").disabled=true;
			}
		}
		
		function EnableCSVFile()
		{
			//alert(12);
			//document.all("chkTextFile").checked=false;
			//document.all("cmdConfig").disabled=true;
			if(document.all("chkCSVOutput").checked)
			{
			document.all("chkText").checked=false;
			document.all("cmdConfig").disabled=true;
			document.all("optFormat1").checked=true;
			document.all("optFormat1").disabled=true;
			document.all("optFormat2").disabled=true;
			}
			else
			{
			document.all("chkText").checked=true;
			document.all("cmdConfig").disabled=false;
			document.all("optFormat1").checked=true;
			document.all("optFormat1").disabled=false;
			document.all("optFormat2").disabled=false;
			}
		}
		function configOnclick()
		{
			var oArg = new Object();		 				
				/*oArg.colPerLine = 80; 
				oArg.linesPerPage = 70 ;				
				oArg.printedStationary = 'N' ;
				oArg.topMargin  = 2;
				oArg.leftMargin = 2;		
				*/				
				oArg.topMargin = document.all("hdnTopMargin").value 
				oArg.leftMargin = document.all("hdnLeftMargin").value  
				oArg.colPerLine = document.all("hdnCharsPerRow").value 
				oArg.linesPerPage  = document.all("hdnLinesPerPage").value  
				if (document.all("hdnPrintedStny").checked)
					oArg.printedStationary   =  "Y";
				else 
					oArg.printedStationary   =  "N";
												
				oArg.colPerLineMax = 100; 
				oArg.linesPerPageMax = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMax  = 2;
				oArg.leftMarginMax = 2;			
				
				oArg.colPerLineMin = 85; 
				oArg.linesPerPageMin = 70 ;				
				///oArg.printedStationaryMax = 'N' ;
				oArg.topMarginMin  = 0;
				oArg.leftMarginMin = 0;							
							  								
							  								
							  								
				var oRetValue = window.showModalDialog("../POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");
				if(oRetValue == null)
				{							
					return ;
				}
				else 
				{					
				 	document.all("hdnTopMargin").value = oRetValue.topMargin ;
					document.all("hdnLeftMargin").value = oRetValue.leftMargin;
					document.all("hdnCharsPerRow").value = oRetValue.colPerLine;
					document.all("hdnLinesPerPage").value = oRetValue.linesPerPage;
					document.all("hdnPrintedStny").value = oRetValue.printedStationary;
					return ;
				}
		}
		
		function cmdSearchLocations_onclick()
		{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtLocationId").value=retVal.LocationId;
			//document.all("txtLocationName").value=retVal.LocationName;
		}

		function cmdSearchUsers_onclick()
		{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../frameUserList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtUserId").value=retVal.UserId;
		}
		
		function cmdSearchRole_onclick()
		{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../frameRoleList.htm"); 
			
			if(retVal == null)
				return;
			
			document.all("txtRole").value=retVal.RoleId;
		}

		
		function body_onLoad()
		{ 
			document.all("pnlLocID").style.display = "none";
			document.all("pnlDPOp").style.display = "inline";
			document.all("pnlRoleID").style.display = "none"; 
			document.all("pnlUserID").style.display = "inline";
			document.all("pnDate").style.display = "none";
			document.all("pnFormat").style.display = "none";
			
			
			EnableDisable();
		}

		function cmbReportType_onClick()
		{
			document.all("lstBranch").innerHTML="";
			document.all("txtUserId").value="";
			document.all("txtRole").value="";
			document.all("txtLocationId").value="";
			
			switch(document.all("cmbReportType").value)
			{
			case "A":
				document.all("pnlLocID").style.display = "none";
				document.all("pnlDPOp").style.display = "inline";
				document.all("pnlRoleID").style.display = "none"; 
				document.all("pnlUserID").style.display = "inline";
				document.all("pnDate").style.display = "none";
				document.all("pnFormat").style.display = "none";
				break; 
			case "B":
				document.all("pnlLocID").style.display = "none";
				document.all("pnlDPOp").style.display = "none";
				document.all("pnlRoleID").style.display = "inline"; 
				document.all("pnlUserID").style.display = "none";
				document.all("pnDate").style.display = "none";
				document.all("pnFormat").style.display = "none";
				break;
			case "C":
				document.all("pnlLocID").style.display = "none";
				document.all("pnlDPOp").style.display = "none";
				document.all("pnlRoleID").style.display = "inline"; 
				document.all("pnlUserID").style.display = "none";
				document.all("pnDate").style.display = "none";
				document.all("pnFormat").style.display = "none";
				break;
			case "D":
				document.all("pnlLocID").style.display = "none";
				document.all("pnlDPOp").style.display = "none";
				document.all("pnlRoleID").style.display = "none"; 
				document.all("pnlUserID").style.display = "inline";
				document.all("pnDate").style.display = "none";
				document.all("pnFormat").style.display = "none";
				break;	
			case "E":
				document.all("pnlLocID").style.display = "inline";
				document.all("pnlDPOp").style.display = "none";
				document.all("pnlRoleID").style.display = "none"; 
				document.all("pnlUserID").style.display = "none";
				document.all("pnDate").style.display = "inline";
				document.all("pnFormat").style.display = "inline";
				break;												
			}
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtPeriodFrom" || e.name == "txtPeriodTo" ) 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				}
				else if (e.name == "txtLocationId" || e.name == "tx	tUserId")
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				}
				
				
			}
			return true;
			
		}
		
		</SCRIPT>
</HEAD>
	<body onload="addhandlers(document.all);body_onLoad()">
		<form id="FRM_RPT_BILL_BrwisechrgSummary" method="post" target="RptFrame" runat="server">
			<table cellSpacing="0" cellPadding="0">
				<tr>
					<td>
						<table id="tblTop" cellSpacing="0" cellPadding="0">
							<tr>
								<td><asp:label id="lblTitle" runat="server" Font-Size="X-Small" Font-Bold="True" Width="168px"
										CssClass="pagetitle" Height="5px">User Security Report</asp:label></td>
								<td><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></td>
							</tr>
						</table>
						<!--end of tblTop--></td>
				</tr>
				<tr>
					<td vAlign="top" colSpan="2">
						<table id="Table1" style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
							cellSpacing="0" cellPadding="0">
							<tr>
								<td colSpan="2">&nbsp;&nbsp;Report Type&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<SELECT id="cmbReportType" style="WIDTH: 256px" onchange="cmbReportType_onClick()" runat="server">
										<OPTION value="A" selected>USER FUNCTION ACCESS</OPTION>
										<OPTION value="B">ROLE FUNCTION ACCESS REPORT</OPTION>
										<OPTION value="C">ROLE USER REPORT</OPTION>
										<OPTION value="D">USER LOCATION ACCESS</OPTION>
										<OPTION value="E">SUMMARY FOR USER CREATED/CLOSED</OPTION>
									</SELECT>
								</td>
							</tr>
							<tr>
								<td>
									<table cellSpacing="0" cellPadding="0">
										<tr>
											<td id="lftCol">
												<table id="tblLeft" cellSpacing="0" cellPadding="3">
													<TR id="pnlLocID">
														<TD>&nbsp;Location ID</TD>
														<TD><input class="InputText" id="txtLocationId" style="WIDTH: 75px; HEIGHT: 20px" maxLength="8"
																size="5" name="txtLocationId" runat="server"> &nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick();"
																name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
														<TD><INPUT class="InputButton" id="cmdAddLocation" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdAddBranches_onclick();"
																tabIndex="0" type="button" value="Add" name="cmdAddLocation" runat="server"></TD>
													</TR>
													<TR id="pnlRoleID">
														<TD>&nbsp;Role ID</TD>
														<TD><INPUT class="InputText" id="txtRole" style="WIDTH: 75px; HEIGHT: 20px" maxLength="8" size="10"
																name="txtRole" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchRole" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchRole_onclick();"
																name="cmdSaveBtn" type="button" runat="server">...</BUTTON> &nbsp;</TD>
														<TD style="WIDTH: 146px; HEIGHT: 21px"><INPUT class="InputButton" id="cmdAddRole" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdAddBranches_onclick();"
																tabIndex="0" type="button" value="Add" name="cmdAddRole" runat="server"></TD>
													</TR>
													<TR id="pnlUserID">
														<TD>&nbsp;User ID</TD>
														<TD><INPUT class="InputText" id="txtUserId" style="WIDTH: 75px; HEIGHT: 20px" maxLength="8"
																size="10" name="txtUserId" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
																name="cmdSaveBtn" type="button" runat="server">...</BUTTON></TD>
														<TD><INPUT class="InputButton" id="AddUserId" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdAddBranches_onclick();"
																tabIndex="0" type="button" value="Add" name="AddUserId" runat="server"></TD>
													</TR>
													<tr>
														<TD vAlign="top">&nbsp;Multi-Line Entry</TD>
														<td><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 100px; HEIGHT: 128px" tabIndex="0"
																name="txtCopyClients" rows="8" cols="11"></TEXTAREA>
														</td>
														<td vAlign="top"><INPUT class="InputButton" id="cmdAddInBulk" style="WIDTH: 100px; HEIGHT: 20px" onclick="cmdAddClientsInBulk_onclick();"
																tabIndex="0" type="button" value="Add in Bulk >>" name="cmdAddInBulk" runat="server">
														</td>
														<td></td>
													</tr>
												</table>
												<!--end of tblLeft--></td>
											<td id="rgtCol" vAlign="top">
												<table id="tblRgt" cellSpacing="0" cellPadding="3">
													<tr>
														<td rowSpan="2"><SELECT id="lstBranch" style="WIDTH: 112px; HEIGHT: 128px" multiple size="8" name="lstBranch"
																runat="server"></SELECT>
														</td>
														<td vAlign="top">
															<table cellSpacing="0" cellPadding="2">
																<tr>
																	<td><INPUT class="InputButton" id="cmdRemove" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveBranches_onclick();"
																			tabIndex="0" type="button" value="Remove" name="cmdRemove" runat="server">
																	</td>
																</tr>
																<tr>
																	<td vAlign="top"><INPUT class="InputButton" id="cmdRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAlBranches_onclick();"
																			tabIndex="0" type="button" value="Remove All" name="cmdRemoveAll" runat="server">
																	</td>
																</tr>
															</table>
														</td>
													</tr>
												</table>
												<!--end of tblRgt"--></td>
										</tr>
									</table>
								</td>
							</tr>
							<TR id="pnlDPOp">
								<td colSpan="2" style="HEIGHT: 37px">
									<table cellSpacing="0" cellPadding="0">
										<tr>
											<TD>&nbsp;DP Operation&nbsp;&nbsp;&nbsp;&nbsp;
												<select id="cmbDPOperation" style="WIDTH: 144px" name="Select1" runat="server">
													<option value="BOTH" selected>BOTH</option>
													<option value="NSDL">NSDL</option>
													<option value="CDSL">CDSL</option>
												</select>
											</TD>
											<TD><INPUT id="hdnUserId" style="WIDTH: 16px; HEIGHT: 22px" type="hidden" size="1" name="hdnUserId"
													runat="server"><INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
													size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
													size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
													size="1" value="95" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
													size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
													size="1" value="N" name="hdnPrintedStny" runat="server"><INPUT id="hdnSessionUserId" type="hidden" size="1" name="Hidden1" runat="server">
											</TD>
										</tr>
									</table>
								</td>
							</TR>
							<TR id="pnDate">
								<TD>&nbsp;From 
            Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <input class="inputtext" id="txtPeriodFrom" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="0"
										type="text" maxLength="10" value="dd/mm/yyyy" name="txtPeriodFrom" runat="server">
									&nbsp;To <input class="inputtext" id="txtPeriodTo" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="0"
										type="text" maxLength="10" value="dd/mm/yyyy" name="txtPeriodTo" runat="server">
									<font color="red">*</font></TD>
							</TR>
							<TR id="pnFormat">
								<TD>Output Format&nbsp;&nbsp;&nbsp; <INPUT id="optFormat1" style="WIDTH: 16px; HEIGHT: 20px"  tabIndex="0"
										type="radio" CHECKED value="optFormat1" name="optReportType" runat="server">Format 
									1&nbsp; <INPUT id="optFormat2" style="WIDTH: 16px; HEIGHT: 20px" tabIndex="0"
										type="radio" value="optFormat2" name="optReportType" runat="server">Format 
									2</TD>
							</TR>
							<TR>
								<TD></TD>
							</TR>
							<tr>
								<td align="right" colSpan="2"><INPUT id="chkText" onclick="EnableTextFile();" type="checkbox" name="chkText" runat="server"
										CHECKED>&nbsp;Text File &nbsp;<INPUT id="chkCSVOutput" onclick="EnableCSVFile();" type="checkbox" name="chkCSVOutput"
										runat="server"> &nbsp;CSV&nbsp;File
									<asp:button id="cmdView" accessKey="V" runat="server" Width="80px" CssClass="InputButton" Height="20px"
										Text="View Report"></asp:button>&nbsp;<input class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
										onclick="configOnclick()" type="button" value="Configure" name="cmdConfig"> <input class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
										onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear"> <input id="hdnCSVList" style="WIDTH: 16px; HEIGHT: 22px" type="hidden" size="1" name="hdnCSVList"
										runat="server">
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>

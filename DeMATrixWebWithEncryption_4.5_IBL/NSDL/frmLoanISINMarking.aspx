<%@ Page language="c#" Codebehind="frmLoanISINMarking.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmLoanISINMarking" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmLoanISINMarking</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function cmdSearchISIN_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{								
				document.getElementById("txtISIN").value = retVal.Isin;	
				//document.getElementById("txtScripName").value 
				//= retVal.CompanyName + retVal.IsinShortName;					
			} 			
		}	
		
	function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors ";
		}
	
	}	
		function bodyOnLoad()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtFromDate").value = businessdate ;
			document.all("txtToDate").value = businessdate ;
			document.all("hdnBusinessDate").value = businessdate ;
			addhandlers(document.all);
			InitializeMenuArea();
		}
		function ClearSearchFields()
		{
			document.all("txtFromId").value = "";
			document.all("txtToId").value = "";
			document.all("txtFromIsin").value = "";
			document.all("txtToIsin").value = "";
			document.all("txtSearchFDate").value ="dd/mm/yyyy";
			document.all("txtSearchTDate").value = "dd/mm/yyyy" ;
			document.all("lstStatus").selectedIndex  = 0 ;
			
			
		}
		function cmdUnmark_click()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			var FromDate =document.all("txtFromDate").value;
			
			var oldDate=document.all("hdnClosureDate").value;
			
			var ToDate =document.all("txtToDate").value ;
			
			var cnf;
		
			if(oldDate == ToDate)
			{
				
				cnf = confirm("You have not updated Closure Date, Do you want to update?");
				if(cnf == true)
				{
					//alert("1");
					//document.all("txtToDate").value ="dd/mm/yyyy";
					return false;
				}
				else
				{
					//alert("2");
					document.all("txtToDate").value = oldDate ;
					
					//return true;
				}
			}
			else
			{
				
				return ValidateFromToDate();
			}
			
			
		}
		function ValidateFromToDate()
		{
			var FromDate =document.all("txtFromDate").value;
			var oldDate=document.all("hdnClosureDate").value;
			var ToDate =document.all("txtToDate").value ;
			
			var sErrors="";
			
			var retValCompare = compareDates(FromDate,ToDate);
			
			if(!retValCompare)
			{
				sErrors = sErrors +"<LI>" + "Error, ToDate must be greater than or equal to From Date.";
				
			}
					
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
		}
		function validateSearchFilter()
		{
		
			var sErrors="";
			// 20-11
			var FromId = 0;
			var ToId = 0;
			FromId = document.all("txtFromId").value ; 
			ToId = document.all("txtToId").value ; 
			if( FromId > ToId)
			{
				sErrors = sErrors + "<LI> FromID cannot be greater than ToID.";			
			}
			if((document.all("txtSearchTDate").value =="dd/mm/yyyy") || (document.all("txtSearchTDate").value==""))
			{
			
				if((document.all("txtSearchFDate").value !="dd/mm/yyyy") && (document.all("txtSearchFDate").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				}
			}
			
			
			if((document.all("txtSearchFDate").value =="dd/mm/yyyy") || (document.all("txtSearchFDate").value==""))
			{
			
				if((document.all("txtSearchTDate").value !="dd/mm/yyyy") && (document.all("txtSearchTDate").value!=""))
				{
				
				sErrors = sErrors + "<LI> Please Enter Date In Search Filter.";			
				}
			}
			
			var FromDate =document.all("txtFromDate").value;
			var ToDate =document.all("txtToDate").value ;
			
			var retValCompare = compareDates(FromDate,ToDate);
			
			if(!retValCompare)
			{
				sErrors = sErrors +"<LI>" + "Error, ToDate must be greater than or equal to From Date.";
				
			}
			
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				
				document.all("cmdNew").style.display="inline";
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
			
		}
		function ValidateForm()
		{
			var sErrors="";
			
			if(document.all("txtISIN").value.length==0)
			sErrors = sErrors +"<LI>" + "Required : ISIN";
			
			
			if(document.all("txtHairCut").value.length==0) 
			  	
			{
				sErrors = sErrors +"<LI>" + "Required : HairCut %";
			}
			if (document.all("txtHairCut").value=="0") 
			{
				sErrors = sErrors +"<LI>" + "Hair Cut % can not be zero(0)";
			}
			
			if(document.all("txtMaxCap").value.length==0)
			{
				sErrors = sErrors +"<LI>" + "Max Cap can not be zero(0)";
			}
			if(document.all("txtMaxCap").value=="0")
			{
				sErrors = sErrors +"<LI>" + "Required : Max Cap %";
			}
			
		
			var fdate =  document.all("txtFromDate").value;
		
			if(fdate.length==0)
			{
				sErrors = sErrors +"<LI>" + "Required : FromDate";	
			}	
			else
			{
				if (isDate(fdate)==0)
				{
				  sErrors = sErrors +"<LI>" + "Invalid FromDate";
				}
			}	  
		
			var tdate =  document.all("txtFromDate").value;
			if(tdate.length==0)
			{
				sErrors = sErrors +"<LI>" + "Required : ToDate";	
			}
			else
			{
				if (isDate(tdate)==0)
				{
				 sErrors = sErrors +"<LI>" + "Invalid ToDate";	
				}
			}
			var FromDate =document.all("txtFromDate").value;
			var oldDate=document.all("hdnClosureDate").value;
			var ToDate =document.all("txtToDate").value ;
			
			var sErrors="";
			
			var retValCompare = compareDates(FromDate,ToDate);
			
			if(!retValCompare)
			{
				sErrors = sErrors +"<LI>" + "Error, ToDate must be greater than or equal to From Date.";
				
			}
			
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";		
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML = sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";		
				return false;			
			}
		
		}
function addhandlers(f)
{
	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];             
	 
	 	if ((e.name == "txtFromDate")
	 		||(e.name == "txtToDate")
	 		||(e.name == "txtSearchFDate")
	 		||(e.name == "txtSearchTDate")
	 		)
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
		// numbers         
		else if ( (e.name == "txtFromId") 
				  ||(e.name == "txtToId") 			
						  
				 )
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}  
		else if ( (e.name == "txtHairCut")
				  ||(e.name == "txtMaxCap") 
				 )		
				 
		{        
			
			e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
			continue;
		}  
		else if ((e.name == "txtISIN")
				||(e.name == "txtFromIsin")
				||(e.name == "txtToIsin"))
		{    
			e.onkeypress = new Function ("eventHandler('ISIN','')") ;	
			continue;
		}     	
		 
	  }

	}

		function clearDetails()
		{	
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			document.all("txtFromDate").value = businessdate ;
			document.all("txtToDate").value = businessdate ;
			document.all("txtISIN").value="";
			document.all("txtScripName").value="";
			document.all("txtHairCut").value="";
			document.all("txtMaxCap").value="";
			document.all("txtStatus").value="";
			document.all("txtAvailable").value="";
			document.all("txtId").value="";
			
			// making other fileds invisible
			document.all("txtId").style.display	="none";
			document.all("lblId").style.display	="none";

			document.all("txtStatus").style.display	="none";
			document.all("lblStatus").style.display	="none";

			document.all("txtAvailable").style.display	="none";
			document.all("lblAvaibility").style.display	="none";

			document.all("txtEntryByOn").style.display	="none";
			document.all("lblEntryByOn").style.display	="none";

			document.all("txtAuthoByOn").style.display ="none";
			document.all("lblAuthoriseByOn").style.display	="none";

			document.all("txtLastModByOn").style.display="none";
			document.all("lblLastModifiedByOn").style.display="none";
			
			document.all("cmdUpdate").style.display	="none";
			document.all("cmdAuthorise").style.display="none";
			document.all("cmdCancel").style.display="none";
			document.all("cmdUnmark").style.display="none";
			document.all("cmdDelete").style.display="none";
			document.all("cmdSave").style.display="inline";
			document.all("cmdClearDetails").style.display="inline";
			
			document.all("divErrors").innerHTML =  "";
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			
			document.all("cmdNew").style.display="inline";
			
		
			
		}
		</script>
	</HEAD>
	<body onload="bodyOnLoad();">
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 103; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
		<DIV style="Z-INDEX: 101; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<FORM id="frmLoanISINMarking" method="post" runat="server">
				<TABLE id="mainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD style="HEIGHT: 13px" colSpan="2">
							<asp:label id="lblTitle" runat="server" Height="20px" CssClass="pageTitle" Width="328px" Font-Size="X-Small"
								Font-Bold="True">LOAN ISIN MARKING</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2">
							<asp:label id="lblMessage" runat="server" CssClass="clsMsg" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="maintbl" width="100%" border="1" bordercolor="#ffffff">
					<TR>
						<TD id="inputFlds" vAlign="top">
							<TABLE id="inputTbl" width="50%">
								<TR>
									<TD width="30%">
										<asp:label id="lblId" runat="server" Width="56px">Id</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtId" style="WIDTH: 104px; HEIGHT: 20px" readOnly size="12"
											name="txtId" runat="server">&nbsp;</TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD width="30%" colSpan="3"><INPUT class="inputtext" id="txtISIN" style="WIDTH: 104px; HEIGHT: 20px" maxLength="12"
											size="12" name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
											tabIndex="0" name="cmd" type="button" runat="server" value="...">...</BUTTON>
									</TD>
								</TR>
								<TR>
									<TD>Scrip Name</TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtScripName" style="WIDTH: 104px; HEIGHT: 20px" maxLength="50"
											size="12" name="txtScripName" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>From Date</TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
											size="9" name="txtFromDate" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>To Date</TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
											size="9" name="txtToDate" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>Hair Cut %</TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtHairCut" style="WIDTH: 104px; HEIGHT: 20px" maxLength="6"
											size="12" name="txtHairCut" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>Max Cap</TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtMaxCap" style="WIDTH: 104px; HEIGHT: 20px" maxLength="6"
											size="12" name="txtMaxCap" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>
										<asp:label id="lblStatus" runat="server" Width="64px">Status</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtStatus" style="WIDTH: 104px; HEIGHT: 20px" size="12" name="txtStatus"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD>
										<asp:label id="lblAvaibility" runat="server" Width="72px">Avaibility</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtAvailable" style="WIDTH: 104px; HEIGHT: 20px" size="12"
											name="txtAvailable" runat="server">
									</TD>
								</TR>
								<TR>
									<TD colSpan="4" align="right">&nbsp;<INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="clearDetails();" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return ValidateForm();" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" onclick="return validateForm();"
											type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearDetails();" type="button" runat="server">Clear</BUTTON>&nbsp;<INPUT class="inputbutton" id="cmdAuthorise" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
											value="Authorise" name="cmdAuthorise" runat="server">&nbsp;<INPUT class="inputButton" id="cmdCancel" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
											value="Cancel" name="cmdCancel" runat="server">&nbsp;<INPUT class="inputButton" id="cmdUnmark" style="WIDTH: 80px; HEIGHT: 20px" onclick="return cmdUnmark_click();return ValidateFromToDate();"
											type="submit" value="Unmark" name="cmdUnmark" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
											value="Delete" name="cmdDelete" runat="server">
									</TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"></TD>
								</TR>
								<TR>
									<TD>
										<asp:label id="lblEntryByOn" runat="server" Width="72px">Entry By</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtEntryByOn" style="WIDTH: 200px; HEIGHT: 20px" readOnly
											size="26" name="txtEntryByOn" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>
										<asp:label id="lblAuthoriseByOn" runat="server" Width="80px">Authorised By</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtAuthoByOn" style="WIDTH: 200px; HEIGHT: 20px" readOnly
											size="12" name="txtAuthoByOn" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>
										<asp:label id="lblLastModifiedByOn" runat="server" Width="80px">Last Modified By</asp:label></TD>
									<TD colSpan="3"><INPUT class="inputtext" id="txtLastModByOn" style="WIDTH: 200px; HEIGHT: 20px" readOnly
											size="12" name="txtLastModByOn" runat="server">
									</TD>
								</TR>
								<tr>
									<td colspan="4">
										<INPUT id="hdnLastPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnLastModifiedOn" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="Hidden1" runat="server"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnInstId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnInstId"
											runat="server"><INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnRejectionCode" runat="server"><INPUT id="hdnBusinessDate" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBusinessDate"
											runat="server"><INPUT id="hdnBoStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBoStatus"
											runat="server"><INPUT id="hdnCurrentPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnCurrentPage"
											runat="server"><INPUT id="hdnTotalPage" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnTotalPage"
											runat="server"> <INPUT id="hdnClosureDate" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnFromDate"
											runat="server">
									</td>
								</tr>
							</TABLE>
						</TD>
						<TD id="searchFlds" vAlign="top" width="50%">
							<TABLE id="tblSearch">
								<TR>
									<TD>ID</TD>
									<TD><INPUT class="inputtext" id="txtFromId" style="WIDTH: 91px; HEIGHT: 20px" onchange="CopyTo(this.value,'txtToId')"
											size="12" name="txtFromId" runat="server">
									</TD>
									<TD>To</TD>
									<TD><INPUT class="inputtext" id="txtToId" style="WIDTH: 91px; HEIGHT: 20px" size="12" name="txtToId"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD>ISIN</TD>
									<TD><INPUT class="inputtext" id="txtFromIsin" style="WIDTH: 91px; HEIGHT: 20px" onchange="CopyTo(this.value,'txtToIsin')"
											size="10" name="txtFromIsin" runat="server">
									</TD>
									<TD>To</TD>
									<TD><INPUT class="inputtext" id="txtToIsin" style="WIDTH: 91px; HEIGHT: 20px" size="12" name="txtToIsin"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD>From Date</TD>
									<TD><INPUT class="inputtext" id="txtSearchFDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
											size="9" value="dd/mm/yyyy" name="txtSearchFDate" runat="server">
									</TD>
									<TD>To</TD>
									<TD><INPUT class="inputtext" id="txtSearchTDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
											size="9" value="dd/mm/yyyy" name="txtSearchTDate" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 15px">Status</TD>
									<TD style="HEIGHT: 15px" colSpan="3">
										<asp:dropdownlist id=lstStatus runat="server" Height="20px" Width="226px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
										</asp:dropdownlist></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearchClient" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 90px; HEIGHT: 20px" accessKey="c"
											onclick="ClearSearchFields();" type="button" value="Clear" name="cmdClear" Height="20px" Width="90px">&nbsp;
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 21px" width="100%" colSpan="4"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<<" name="cmdFirst" runat="server">&nbsp;<INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value="<" name="cmdFirst" runat="server">
										<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label>&nbsp;<INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">" name="cmdNext" runat="server">&nbsp;<INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											disabled type="button" value=">>" name="cmdLast" runat="server">
										<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
								</TR>
								<TR>
									<TD colSpan="4">
										<asp:xml id="XmlLoanISINMarking" runat="server" TransformSource="css/LoanIsinMarking.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
						</TD></TR>
				</TABLE>
			</FORM>
		</DIV>
	</body>
</HTML>

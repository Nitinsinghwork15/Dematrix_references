<%@ Page language="c#" Codebehind="frmLoanAllowdISINs_New.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmLoanAllowdISINs_New" %>
<!DOCTYPE HTML >
<HTML xmlns="http://www.w3.org/1999/xhtml">
  <HEAD>
		<title>frmLoanAllowdISINs_New</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR"/>
		<meta content="C#" name="CODE_LANGUAGE"/>
		<meta content="JavaScript" name="vs_defaultClientScript"/>
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema"/>
		<link href="css/eDPBOSS.css" type="text/css" rel="stylesheet"/>
		<link href="css/menu.css" type="text/css" rel="stylesheet"/>
		<script lang="Javascript" src="../core/scripts/menu.js"></script>
		<script lang="Javascript" src="../core/scripts/maskcontrols.js"></script>
		<script lang="Javascript" src="../core/scripts/util.js"></script>
		<script lang="Javascript" src="scripts/util.js"></script>
		<script type="text/javascript">
            <!-- -->
		function cmdSearchISIN_onclick(id)
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{		
			  if(id=="txtISIN")
			  {
				if(document.getElementById("txtISIN").value == "")
				{
					document.getElementById("txtISIN").value = retVal.Isin;
					document.getElementById("txtISINShortName").value 
					= retVal.CompanyName + "[" + retVal.IsinShortName+"]";	
				}
			  }
			  if(id=="btSearchISIN")	
			  {
			  document.getElementById("txtSearchISIN").value = retVal.Isin;			  
			  document.getElementById("txtSearchISINName").value 
				= retVal.CompanyName + "[" + retVal.IsinShortName+"]";	
			  }								
			} 			
		}
		
		function onClear()
		{
			document.getElementById("txtSearchISIN").focus();
			document.getElementById("txtCompName").value="";
			document.getElementById("txtSearchFDate").value="dd/mm/yyyy";
			document.getElementById("txtSearchISIN").value="";
			document.getElementById("txtSearchISINName").value="";
			document.getElementById("txtSearchTDate").value="dd/mm/yyyy";
			document.getElementById("txtSearchallowedPerFrom").value="";
			document.getElementById("txtSearchallowedPerTo").value="";			
			document.getElementById("ddlstatus").value=-1;
			return false;
		}
		function onLoad()
		{
		InitializeMenuArea();
		
		
		var genericMask  = ",.[]!@#$%^&*_\\'{}<>?+=|-/\"";            
		var genericMaskN  = ",[]!@#$%^&*_\\'{}<>?+=|-/\"";            
		document.getElementById("txtISIN").onkeypress = new Function ("eventHandler('ISIN','"+genericMask +"');");
		document.getElementById("txtSearchISIN").onkeypress = new Function ("eventHandler('ISIN','"+genericMask +"');");
		document.getElementById("txtCompName").onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');");
		document.getElementById("txtSearchFDate").onkeydown =new Function("date_onkeydown();");		
		document.getElementById("txtSearchTDate").onkeydown =new Function("date_onkeydown();");		
		document.getElementById("txtFromDate").onkeydown =new Function("date_onkeydown();");		
		document.getElementById("txtToDate").onkeydown =new Function("date_onkeydown();");	
		document.getElementById("txtAllowed").onkeypress =new Function("eventHandler('QUANTITY','"+ genericMaskN +"');");			
		document.getElementById("txtSearchallowedPerTo").onkeypress =new Function("eventHandler('QUANTITY','"+ genericMaskN +"');");			
		document.getElementById("txtSearchallowedPerFrom").onkeypress =new Function("eventHandler('QUANTITY','"+ genericMaskN +"');");			
		document.getElementById("txtremark").onkeypress = new Function ("eventHandler('REMARK','"+genericMask +"');");
							
							
		document.getElementById("cmdSave").style["display"]="inline";
		if(document.getElementById("txtISIN").value != "")
		{
				document.getElementById("cmdSave").style["display"]="none";
				document.getElementById("txtISIN").readOnly=true;
		}
		document.getElementById("cmdUpdate").style["display"]="none";
		if(document.getElementById("txtISIN").value != "")
		{
			document.getElementById("cmdUpdate").style["display"]="inline";
		}
		if(document.getElementById("txtFromDate").value != "dd/mm/yyyy")
		{
			document.getElementById("txtFromDate").readOnly=true;
		}		
		document.getElementById("cmdAuthorise").style["display"]="none";
		document.getElementById("cmdReject").style["display"]="none";
		document.getElementById("txtISIN").focus();
		
		}
		
		function oncmdNewClick()
		{
			document.getElementById("txtISIN").focus();
			document.getElementById("txtISINShortName").value="";
			document.getElementById("txtISIN").readOnly=false;
			document.getElementById("txtFromDate").readOnly=false;
			document.getElementById("txtISIN").value="";
			document.getElementById("txtFromDate").value="dd/mm/yyyy";
			document.getElementById("txtAllowed").value="";
			document.getElementById("txtremark").value="";
			document.getElementById("txtToDate").value="dd/mm/yyyy";
			document.getElementById("txtentryby").value="";
			document.getElementById("txtentryon").value="";
			document.getElementById("txtAuthorisedby").value="";
			document.getElementById("txtAuthorisedon").value="";
			document.getElementById("txtLastModifiedOn").value="";
			document.getElementById("txtLastModifiedBy").value="";
			document.getElementById("lblMessage").innerText="";
		document.getElementById("cmdSave").style["display"]="inline";
		document.getElementById("cmdUpdate").style["display"]="none";
		document.getElementById("cmdAuthorise").style["display"]="none";
		document.getElementById("cmdReject").style["display"]="none";
		
			return false;
		}
		
		function Validation()
		{
		    var strMsg = "";
		    var flag = false;
		    if (document.getElementById("txtISIN").value == "")
		    {
		        flag = true;
		        strMsg += "Please Enter ISIN Number \n";
		    }
		    if (document.getElementById("txtFromDate").value == "dd/mm/yyyy")
		    {

		        flag = true;
		        strMsg += "Please Enter From Date\n";
		    }

		    if (document.getElementById("txtAllowed").value == "")
		    {
		        flag = true;
		        strMsg += "Please Enter Allowed Percentage value.\n"
		    }
		    else
		    {/*To check validation for percentage*/
		        var x = parseFloat(document.getElementById("txtAllowed").value);

		        if (isNaN(x) || x < 0 || x > 99.999)
		        {
		            flag = true;
		            strMsg += "Allowed percentage is out of range.\n"
		        }
		        else
		        {
		            var val = "" + x;
		            var decimalSeparator = ".";
		            if (val.length - val.indexOf(decimalSeparator) > 4)
		            {
		                flag = true;
		                strMsg += "Allowed percentage is out of range after point.\n"
		            }
		        }
		    }

		    if (flag)
		    {
		        alert(strMsg);
		        return false;
		    }

		    return true;
				if(document.getElementById("txtFromDate").value !="dd/mm/yyyy" && document.getElementById("txtToDate").value != "dd/mm/yyyy")		    
				{
				  return DateValidationFor();
				}   
		    	
					//if(document.getElementById("txtremark").value == "")
					//{
					//	flag=true;
					//	strMsg += "Please enter Remarks."
					//}					
					//if(flag)
					//{
					//	alert(strMsg);  
					//	return false;
					//}	
					//return true;
			}
		
	
		
		
		function ValidationForSearch()
		{
		
				var AFrom = document.getElementById("txtSearchallowedPerFrom").value ;
				var ATo  = document.getElementById("txtSearchallowedPerTo").value ;
				
				if((AFrom != "" && ATo == "") || (AFrom == "" && ATo != ""))
				{
					alert("Please enter both allowed % From and To ");
					 document.getElementById("txtSearchallowedPerTo").value="";
				     document.getElementById("txtSearchallowedPerFrom").value="";
				  return false;
				}
				if((AFrom != "" && ATo != ""))
				{
				   if((AFrom > ATo) )
				   { 
				     alert("Please enter valid allowed% range.");
				     document.getElementById("txtSearchallowedPerTo").value="";
				     document.getElementById("txtSearchallowedPerFrom").value="";
				     return false;
				   }
				   else
				   {
						var x = parseFloat(document.getElementById("txtSearchallowedPerFrom").value); 						 
							if (isNaN(x) || x < 0 || x > 99.999) 
							{ 
								  alert("From Allowed percentage is out of range.");	
								  return false;							  
							}
						var x = parseFloat(document.getElementById("txtSearchallowedPerTo").value); 						 
							if (isNaN(x) || x < 0 || x > 99.999) 
							{ 
								  alert("To Allowed percentage is out of range.");								  
								  return false;
							}
				   }
				   
				}
		// To Validate Entry From Or Entry To Date Field For Search
				var bDateFilter=true; 
				
					var fromDate = document.getElementById("txtSearchFDate").value ;
					var toDate  = document.getElementById("txtSearchTDate").value ;
				
					if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
					{
						return true;
					} 
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect From date ");
					return (false);
				}
				if(toDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry TO Date")
					return false;
				}
				
			}
			else
			{
				bDateFilter=false;
				
			}
												
			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect To date");
					return (false);	
				}
				if(fromDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry From Date");
				return false;
				}
			}
			else
			{
				bDateFilter=false;
				
			}
			if(bDateFilter)
			{		//date Comparision fromDate is Greater or not
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than From date");
					document.getElementById("txtSearchFDate").value="dd/mm/yyyy";
					//document.getElementById("txtSearchTDate").value="dd/mm/yyyy";
					return(false);
				}
				else
				{
					
					return true;
				}				
			}
		}
		function DateValidationFor()
		{
		// To Validate Entry From Or Entry To Date Field For Search
				var bDateFilter=true; 
				
					var fromDate = document.getElementById("txtFromDate").value ;
					var toDate  = document.getElementById("txtToDate").value ;
				
					if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
					{
						
						return true;
					} 
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect From date ");
					return (false);
				}
				if(toDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry TO Date")
					return false;
				}
				
			}
			else
			{
				bDateFilter=false;
				
			}
												
			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect To date");
					return (false);	
				}
				if(fromDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry From Date");
				return false;
				}
			}
			else
			{
				bDateFilter=false;
				
			}
			if(bDateFilter)
			{		//date Comparision fromDate is Greater or not
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than From date");
					//document.getElementById("txtFromDate").value="dd/mm/yyyy";
					document.getElementById("txtToDate").value="dd/mm/yyyy";
					return(false);
				}
				else
				{
					
					return true;
				}				
			}
		}
		function ClearISINDetails()
				{
						document.getElementById("txtISINShortName").value="";
				}
				function ClearISINDetails1()
				{
						document.getElementById("txtSearchISINName").value="";
				}
				
		</script>
</HEAD>
	<body onload="onLoad()">
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Loan Allowed ISIN Wise</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
				runat="server">
				<br>
				<asp:label id="lblMessage" runat="server" Font-Bold="True" Font-Size="10" Width="80%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<div style="WIDTH: 43%; FLOAT: left">
						<fieldset><legend>Information</legend>
							<TABLE id="inputTbl" width="100%">
								<TR>
									<TD>ISIN</TD>
									<TD><input class="inputtext" style="HEIGHT: 20px" id="txtISIN" maxLength="12" size="14"
											name="txtISIN" onchange="ClearISINDetails(); GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',this.value,'txtISINShortName,');"
											runat="server" tabindex="1"><font color="#ff3333">*</font>&nbsp;<BUTTON class="InputButton" id="cmdSearchISIN" onclick="cmdSearchISIN_onclick('txtISIN')"
											name="cmd" runat="server" tabindex="2" value="...">...</BUTTON>
										<input class="inputtext" id="txtISINShortName" style="HEIGHT: 20px" maxLength="140"
											runat="server">
									</TD>
								</TR>
								<TR>
									<TD>From Date</TD>
									<TD><input class="inputtext" style="HEIGHT: 20px" id="txtFromDate" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabindex="3"><font color="#ff3333">*</font>
									</TD>
								</TR>
								<TR>
									<TD>To Date</TD>
									<TD><input class="inputtext" style="HEIGHT: 20px" id="txtToDate" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtToDate" runat="server" tabindex="4">
									</TD>
								</TR>
								<TR>
									<TD width="23%">Allowed %</TD>
									<TD><input class="inputtext" style="HEIGHT: 20px" id="txtAllowed" maxLength="7"
											size="9" name="txtAllowed" runat="server" tabindex="5"><font color="#ff3333">*</font>
									</TD>
								</TR>
								<TR>
									<TD>Remarks</TD>
									<TD><textarea class="InputTextArea" tabindex="6" id="txtremark" name="txtremark" rows="4" cols="39"
											runat="server"></textarea>
									</TD>
								</TR>
								<TR>
									<TD>Entry By
									</TD>
									<td><input class="inputtext" style="HEIGHT: 20px" id="txtentryby" readonly maxlength="25"
											size="12"></td>
								</TR>
								<tr>
									<td>Entry On</td>
									<td><input class="inputtext" style="HEIGHT: 20px" id="txtentryon" readonly maxlength="30"
											></td>
								</tr>
								<TR>
									<TD>Last Modify By
									</TD>
									<td><input class="inputtext" style="HEIGHT: 20px" id="txtLastModifiedBy" readonly maxlength="25" size="12"></td>
								</TR>
								<tr>
									<td>Last Modify On</td>
									<td><input class="inputtext" style="HEIGHT: 20px" id="txtLastModifiedOn" readonly maxlength="30" ></td>
								</tr>
								<TR>
									<TD>Authorised By
									</TD>
									<td><input class="inputtext" style="HEIGHT: 20px" id="txtAuthorisedby" readonly maxlength="25" size="12"></td>
								</TR>
								<tr>
									<td>Authorised On</td>
									<td><input class="inputtext" style="HEIGHT: 20px" id="txtAuthorisedon" readonly maxlength="30" ></td>
								</tr>
								<TR>
									<TD align="right" colSpan="2">&nbsp;<INPUT class="InputButton" tabindex="7" id="cmdNew" accessKey="N" onclick="return oncmdNewClick()"
											type="button" value="New" name="cmdNew" runat="server" style="WIDTH: 70px; HEIGHT: 20px">&nbsp;<INPUT class="InputButton" id="cmdSave" accessKey="S" onclick="return Validation(); " type="submit"
											value="Save" tabindex="8" name="cmdSave" runat="server" style="WIDTH: 70px; HEIGHT: 20px">&nbsp;<INPUT class="InputButton" id="cmdUpdate" type="submit" value="Update" name="cmdUpdate"
											onclick=" return Validation(); " runat="server" style="WIDTH: 70px; HEIGHT: 20px">&nbsp;<INPUT class="inputbutton" tabindex="9" id="cmdAuthorise" type="submit" value="Authorise"
											name="cmdAuthorise" onclick="return Validation(); " runat="server" accessKey="A" style="WIDTH: 70px; HEIGHT: 20px">&nbsp;<INPUT class="inputButton" id="cmdReject" type="submit" value="Reject" name="cmdReject"
											onclick="return Validation(); " runat="server" style="WIDTH: 70px; HEIGHT: 20px" tabindex="10" accessKey="R">
									</TD>
								</TR>
							</TABLE>
						</fieldset>
					</div>
					<div style="WIDTH: 54%; FLOAT: right">
						<fieldset><legend>Search</legend>
							<TABLE id="tblSearch" width="100%">
								<TR>
									<TD>ISIN</TD>
									<TD colspan="3"><INPUT class="inputtext" tabindex="11" style="HEIGHT: 20px" id="txtSearchISIN" maxLength="12" size="12" name="txtFromIsin" onchange="ClearISINDetails1(); GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',this.value,'txtSearchISINName,');"
											runat="server">&nbsp;<BUTTON class="InputButton" id="btSearchISIN" onclick="cmdSearchISIN_onclick('btSearchISIN')"
											name="cmd" style="HEIGHT: 20px" tabindex="12" runat="server" value="...">...</BUTTON>
										<INPUT class="inputtext" id="txtSearchISINName" style="HEIGHT: 20px" readonly maxLength="140"
											name="txtSearchISINName" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>From Date</TD>
									<TD><INPUT class="inputtext" id="txtSearchFDate" tabindex="13" style="HEIGHT: 20px" maxLength="10" size="12" value="dd/mm/yyyy" name="txtSearchFDate" runat="server"></TD>
									<TD>To</TD>
									<TD>
										<INPUT class="inputtext" id="txtSearchTDate" tabindex="14" style="HEIGHT: 20px" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtSearchTDate" runat="server">
									</TD>
								</TR>
								<TR>
									<td>Allow % From</td>
									<td><INPUT class="inputtext" id="txtSearchallowedPerFrom" tabindex="15" style="HEIGHT: 20px"
											maxLength="7" size="9" name="txtSearchallowedPer" runat="server"></td>
									<td>To
									</td>
									<td><INPUT class="inputtext" id="txtSearchallowedPerTo" tabindex="16" style="HEIGHT: 20px"
											maxLength="7" size="9" name="txtSearchallowedPerTo" runat="server"></td>
								</TR>
								<TR>
									<TD>Company Name</TD>
									<TD><INPUT class="inputtext" id="txtCompName" tabindex="17" style="HEIGHT: 20px" maxLength="255" size="9" name="txtCompName" runat="server">
									</TD>
									<TD height="15">Status</TD>
									<TD height="15"><asp:dropdownlist id="ddlstatus" tabindex="18" Runat="server" CssClass="InputSelect"></asp:dropdownlist></TD>
								</TR>
								<TR>	
										<td >Security Status</td>
										<td colspan="3" ><asp:DropDownList ID=ddlSecurityType tabindex="19" Runat="server" CssClass="InputSelect"></asp:DropDownList></td>	
										
								</TR>									
								<TR>
									<TD align="right" colSpan="4"><INPUT class="inputbutton" tabindex="20" id="cmdSearch" accessKey="e" onclick="   return ValidationForSearch();"
											type="submit" value="Search" name="cmdSearchClient" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" accessKey="c" onclick="return onClear()" type="button"
											value="Clear" name="cmdClear" Width="90" Height="20" tabindex="21">&nbsp;
									</TD>
								</TR>							
								<TR>
									<td colSpan="4"><asp:label id="lblSearMessage" runat="server" Width="100%"></asp:label></td>
								</TR>
								<TR>
									<TD align="left" colSpan="4"><asp:button id="cmdFirst" accessKey tabIndex=22 runat="server" Width="20px" CssClass="InputButton" Text="<<" Height="20px"></asp:button>&nbsp;
										<asp:button id="cmdPrev" tabindex="23" accessKey="<" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text="<"></asp:button>Page:<asp:label id="lblcurr" runat="server" Width="15px"></asp:label>Of
										<asp:label id="lbltotal" runat="server" Width="15px"></asp:label><asp:button id="cmdNext" accessKey=">" tabindex="24" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text=">"></asp:button>&nbsp;
										<asp:button id="cmdLast" accessKey tabIndex=25 runat="server" Width="22px" CssClass="InputButton" Text=">>" Height="20px"></asp:button>
										<asp:label id="lblTotRecs" runat="server" Width="100%"></asp:label><INPUT id="hdnlast" type="hidden" size="1" name="hdnlast" runat="server">
										<INPUT id="hdnpage" type="hidden" size="1" value="1" name="hdnpage" runat="server">
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"><asp:xml id="XmlLoanISINLoan" runat="server" TransformSource="css/ISINLoanAllowedNew.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</fieldset>
					</div>
				</div>
			</form>
		</div>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="BILL_Scheme_Autho.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BILL_Scheme_Autho" %>
<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>BILL_Scheme_Autho</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script> 
	
	function cmdFromClient_Click()
	{  
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtFromClientId").value=retVal.ClientId.substring(8,16);
		}
	}
	
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtToClientId").value=retVal.ClientId.substring(8,16);
		}
	}
	
	function addhandlers(f)
	{
	cmdToggleFilter_Onclick(document.all("hdnFilterFlag").value);
      for(var i = 0; i < f.length; i++){
         var e = f[i];      

        // Dates      
               if (e.name == "txtFromDate" ||  
				 e.name == "txtToDate") 

			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
			    
			else if (e.name == "txtSchemeCode")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			}    
			else if (e.name == "txtFromClientId" ||
					 e.name == "txtToClientId" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	function chkReleaseAll_onchange(chkflag)
	{
		alert(1);
		if(chkflag)
		{	
			if(document.all("hdnUnRelease").value == 0)
			{
				document.all("cmdRelease").disabled = false;
			}
			else
			{
				document.all("cmdUnRelease").disabled = false;
			}
		}
		else
		{
			if(document.all("hdnUnRelease").value == 0)
			{
				document.all("cmdRelease").disabled = true;
			}
			else
			{
				document.all("cmdUnRelease").disabled = true;
			}
		}
	}
	
	
	function ValidateRelease()
	{
	
		if(ValidateNavigationUpdate())
		{
			if(document.all("hdnSelectAll").value!="")
			{
				if(document.all("hdnUnRelease").value == 0)
				{
					var retflag = confirm("You have selected release all option, are you sure");
					if(retflag)
					{
						document.all("cmdRelease").disabled=false;
						return true;
					}
					else
						return false;
				}
				else
				{
					var retflag = confirm("You have selected unrelease all option, are you sure");
					if(retflag)
					{
						document.all("cmdUnRelease").disabled=false;
						return true;
					}
					else
						return false;
				}
			}
		}
		else
		{
		return false;
		}
	}
	function ValidateNavigationUpdate()
	{
		/*if(!document.all("cmdUpdate").disabled)
		{
		var retflag = confirm("There are some unsaved records on the page.\nClick Ok to proceed without saving or \nclick cancel and then Update button to save the changes");
		if(retflag)
			return true;
		else
			return false;
		}*/
		
		return true;
	}
	
	function cmdToggleFilter_Onclick(flag)
	{
		document.all("hdnFilterFlag").value =flag;
		if(flag == "-")
		{
			document.all("pnlFilter").style.display="none"
			document.all("cmdToggleFilter").value = "+";
			document.all("divResult").style.height="260"
		}
		else
		{
			document.all("pnlFilter").style.display="inline"
			document.all("cmdToggleFilter").value = "-";
			document.all("divResult").style.height="150"
		}
	}
		
	function ClearAll()
	{
	}
	
	function getBillSchemes()
	{
	var retVal; 
	
	retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	
	document.all("txtSchemeCode").value=retVal.SchemeCode;
	document.all("txtSchemeDesc").value=retVal.SchemeDesc;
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
document.all("s1").innerText="Hide Errors";
}
}		

function ValidateInputs()
{

var sErrors="";

var FromDate = document.all("txtFromDate").value; 
var ToDate = document.all("txtToDate").value;
			
	var FromClientId = trim(document.all("txtFromClientId").value);
	var ToClientId = trim(document.all("txtToClientId").value);

	if((FromClientId.length != 0) && (FromClientId.length != 8)||(ToClientId.length != 0) && (ToClientId.length != 8))
	sErrors = sErrors + "<LI> Invalid client ids";

		
	if((FromClientId.length == 8) && (ToClientId.length != 8))
	sErrors = sErrors + "<LI> Invalid to client id";

	if((FromClientId.length != 8) && (ToClientId.length == 8))
	sErrors = sErrors + "<LI> Invalid from client id";

	if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	{

	sErrors = sErrors + "<LI> Missing Search Filter To Date";
	}

	if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	{
	sErrors = sErrors + "<LI> Missing Search Filter From Date ";
	}
	
	if(FromDate != 'dd/mm/yyyy')
	{
		if(!ValidateDate(FromDate))
		sErrors = sErrors + "<LI> Invalid Serach Filter From Date";
	}
	if(ToDate != 'dd/mm/yyyy')
	{		
		if(!ValidateDate(ToDate))
		sErrors = sErrors + "<LI> Invalid Serach Filter To Date";
	}	
	
	if((FromDate != 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	{

		if(!compareDates(FromDate,ToDate))
		{
			sErrors+="<LI> From Date is greater than To Date.";
		}
	}

	if(sErrors != "")
	{
		ShowErros(sErrors);
		return false;
	}
	else
	{
	HideErrors();
	return true;
	}
}

function ShowErros(sErrors)
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
	}

function SelectAll()
{
	RlsCount=0;	
	DltCount=0;
	var isSameUser="";
	for (var i=0;i<document.all.length;i++)
	{
	var e=document.all(i);
	var r=document.all(i);
	
		if (e.name == 'chkRelease')
		{
			e.checked=document.all("chkSelectAll").checked;					
			chkrls(e,e.checked,"");
			if (e.checked==true)
			{	
				if(document.all("hdnUnRelease").value==0)
				{
					document.all("cmdRelease").disabled=false;
					document.all("cmdDelete").disabled=false;		
				}
				else
					document.all("cmdUnRelease").disabled=false;
			}
			else
			{
				if(document.all("hdnUnRelease").value==0)
				{
					document.all("cmdRelease").disabled=true;
					document.all("cmdDelete").disabled=true;	
				}
				else
					document.all("cmdUnRelease").disabled=true;		

			}		
		
		}
		if (r.name == 'chkRelease1')
		{	
			if(r.value.trim()== document.all("hdnSessionUser").value.trim())
			{	
				isSameUser=1;
				if(document.all("hdnUnRelease").value==0)
				{
					document.all("cmdRelease").disabled=true;
				}
				else
					document.all("cmdUnRelease").disabled=true;

				//document.all("cmdDelete").disabled=true;				
			}
		
		}
	}
	if (isSameUser==1 && document.all("hdnUnRelease").value==0)
	alert("Maker and Checker cannot be same. Therefore cannot release scheme assignment.");			
	
 }

function body_onload()
{
	document.all ("txtDpId1").readOnly=true;
	document.all ("txtDpId2").readOnly=true;
	var oArgrequest = window.dialogArguments;		
		if (oArgrequest != null && typeof(oArgrequest) != "undefined" && typeof(oArgrequest) != "unknown"
		&& document.all("hdnDoRefresh").value == "" )	
		{
			
			var FromClientId = "";
			var ToClientId = "";
			//FromClientId = querySt("FromClientId");
			//ToClientId = querySt("ToClientId");
			FromClientId = oArgrequest.FromClientId;
			ToClientId = oArgrequest.ToClientId;
			
			if(FromClientId != "" && FromClientId != null )
			{
				
				document.all("txtFromClientId").value = FromClientId;
				document.all("txtToClientId").value = ToClientId;
				
				document.all("hdnIsPopUp").value = "Y";
				
				//document.all("pnlFilter").style.display="none"
				//document.all("cmdToggleFilter").value = "+";
				//document.all("cmdToggleFilter").style.display = "none";
				//document.all("divResult").style.height="260"; 				
				//document.all("lblReleaseAll").style.display = "none";
				//checked for null below. [PPS:13-03-2013]
				 var jlblRelAll =  document.all("lblReleaseAll");
				if(jlblRelAll != null)
				jlblRelAll.style.display="none";
				var jchkRelAll =  document.all("chkReleaseAll");
				if(jchkRelAll != null)
				jchkRelAll.style.display = "none";
				var jcmdRel = document.all("cmdRelease");
				if(jcmdRel != null)
				jcmdRel.style.display = "none";
				
				
				//document.all("cmdUpdate").style.display = "none";
				document.all("cmdDelete").style.display = "none";
				
			
			}
			document.all("hdnDoRefresh").value = "Y";
			document.forms[0].submit();
		}	
	try{setErrorDescription(document.all("tblRlsClientScheme"));}
	catch(exception){}
}

function setErrorDescription(obj)
{
	
	var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
	if(document.all("XMLERRORS") == null)
		return;
	if(!objTypesXMLDOM.loadXML(XMLERRORS.xml))
	{		
		var Err = "XML string incorrect " ;
		alert(Err);		
	}
	else
	{
	var nodes = objTypesXMLDOM.getElementsByTagName("Error");						
	for(var i=0 ; i < nodes.length ; i++)
	{	
	var eleErr = nodes.item(i);
	var clientId = eleErr.getElementsByTagName("ClientID").item(0).text;
	var scheme = eleErr.getElementsByTagName("ScmCode").item(0).text;
	var frmdt = eleErr.getElementsByTagName("FromDate").item(0).text;
	var err = eleErr.getElementsByTagName("Err_Desc").item(0).text;
	document.all("SCM"+clientId).value= scheme;
	document.all("FDT"+clientId).value= frmdt;
	document.all("ERR"+clientId).innerText= err;
	setUpdatedValues(clientId,'');
	}	
	}		
}
		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 96.02%; HEIGHT: 439px; VISIBILITY: visible; TOP: 5px; LEFT: 35px">
			<form id="BranchMaster" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TR>
						<TD>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblTitle" runat="server" Width="298px" CssClass="pagetitle" Height="14px">Scheme Authorization</asp:label>&nbsp;
													<INPUT id="hdnDoRefresh" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1" name="hdnDoRefresh"
														runat="server"><INPUT id="hdnIsPopUp" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1" name="hdnIsPopUp"
														runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server"></STRONG></FONT></DIV>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
											type="button" value="-" name="cmdSchemeSearch"> <INPUT class="InputText" id="hdnFilterFlag" style="WIDTH: 18px; DISPLAY: none; HEIGHT: 19px"
											maxLength="2" size="1" name="txtSchemeCode" runat="server">
										<asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="#C00000"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE class="clsErrMsg" id="pnlFilter" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD>From Client&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtDpId1" style="WIDTH: 61px; HEIGHT: 20px" readOnly maxLength="8"
												onchange="CopyTo(this.value,'txtSearchToClientId')" size="4" name="Text8" runat="server"
												tabIndex="0"><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 61px; HEIGHT: 20px" maxLength="8"
												onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="10" name="txtFromClientId"
												runat="server" tabIndex="1">&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
												tabIndex="3" name="cmdFromClient" value="Save">...</BUTTON></TD>
										<TD>To&nbsp;&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtDpId2" style="WIDTH: 61px; HEIGHT: 20px" readOnly maxLength="8"
												onchange="CopyTo(this.value,'txtSearchToClientId')" size="4" name="Text8" runat="server"
												tabIndex="4"><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 61px; HEIGHT: 20px" maxLength="8"
												size="5" name="txtToClientId" runat="server" tabIndex="5">&nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
												tabIndex="6" name="cmdToClient" value="Save">...</BUTTON></TD>
										<TD>Bill Scheme&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 30px; HEIGHT: 20px" maxLength="2"
												onchange="ClearDescription('txtSchemeDesc');" size="1" name="txtSchemeCode" runat="server"
												tabIndex="7"> <INPUT class="inputtext" id="txtSchemeDesc" style="WIDTH: 113px; HEIGHT: 20px" readOnly maxLength="30" size="13" name="txtSchemeDesc" runat="server" tabIndex="8"> <INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemes()"
												type="button" value="..." name="cmdSchemeSearch" tabIndex="9"></TD>
									</TR>
									<tr>
										<td colSpan="6">Account Types</td>
									</tr>
									<TR vAlign="top">
										<td>Simple</td>
										<TD id="TdSimple" colSpan="5" runat="server"><asp:checkboxlist id="chkListSimple" runat="server" RepeatDirection="Horizontal" RepeatColumns="5"
												tabIndex="10"></asp:checkboxlist></TD>
									</TR>
									<TR>
										<td>Corporate</td>
										<TD colSpan="5"><asp:checkboxlist id="chkListCorp" runat="server" RepeatDirection="Horizontal" tabIndex="11"></asp:checkboxlist></TD>
									</TR>
									<TR>
										<td>CM</td>
										<TD colSpan="5"><asp:checkboxlist id="chkListCm" runat="server" RepeatDirection="Horizontal" tabIndex="12"></asp:checkboxlist></TD>
									</TR>
					</TR>
					<TR>
						<TD>From Date</TD>
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 93px; HEIGHT: 20px" maxLength="10"
								size="5" value="dd/mm/yyyy" name="txtFromDate" runat="server" tabIndex="13"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 93px; HEIGHT: 20px" maxLength="10"
								size="5" value="dd/mm/yyyy" name="txtToDate" runat="server" tabIndex="14"></TD>
						<TD id="tdUnReleased" runat="server"><INPUT id="chkUnReleased" type="checkbox" runat="server" tabIndex="15">Only&nbsp;Unreleased</TD>
						<TD align="right"><INPUT class="inputButton" id="cmdSchemeDetails" style="WIDTH: 90px" onclick="return ValidateInputs()"
								type="submit" value="Show Details" name="cmdSchemeDetails" runat="server" accesskey="e" tabIndex="16"></TD>
					</TR>
				</TABLE>
				<table width="100%" border="1">
					<TR>
						<TD><INPUT accessKey="{" id="cmdFirst" class="InputButton"
								disabled onclick="return ValidateNavigationUpdate();" value="<<" type="submit" name="Submit1"
								runat="server" style="WIDTH: 20px; HEIGHT: 20px">&nbsp; <INPUT class="InputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey="<"
								onclick="return ValidateNavigationUpdate();" type="submit" value="<" name="Submit1" runat="server">&nbsp; 
							Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT class="InputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=">"
								onclick="return ValidateNavigationUpdate();" type="submit" value=">" name="Submit1"
								runat="server"> <INPUT accessKey="}" id="cmdLast" class="InputButton"
								disabled onclick="return ValidateNavigationUpdate();" value=">>" type="submit" name="Submit1" runat="server" style="WIDTH: 20px; HEIGHT: 20px">&nbsp;&nbsp;&nbsp;&nbsp; 
            <INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id=hdnUnRelease 
            value=0 size=1 type=hidden name=Hidden1 runat="server">
						</TD>
						<TD align="right"><INPUT id="hdnFromClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="hdnToClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnAcctTypes" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden2"
								runat="server"> <INPUT id="hdnBillSchemeCode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden3" runat="server"> <INPUT id="hdnFromDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden4"
								runat="server"> <INPUT id="hdnToDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="hdnStatus" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnSelectAll" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnSessionUser" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnSessionUser"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<tr vAlign="top">
						<td colSpan="2">
							<div id="divResult" style="HEIGHT: 150px; OVERFLOW: auto"><asp:xml id="xmlClientScheme" runat="server" TransformSource="css/BillSchemeAutho.xslt"></asp:xml></div>
						</td>
					</tr>
					<tr>
						<td><INPUT class="InputButton" id="cmdDelete" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="d"
								type="submit" value="Delete" name="Submit2" runat="server" tabIndex="17">&nbsp;
						</td>
						<td align="right"><INPUT accessKey="r" style="Z-INDEX: 0; WIDTH: 90px; HEIGHT: 20px" id="cmdUnRelease" class="InputButton"
								disabled onclick="return ValidateRelease();" value="UnRelease" type="submit" name="Submit1" runat="server">&nbsp;<INPUT class="InputButton" id="cmdRelease" style="WIDTH: 90px; HEIGHT: 20px" disabled onclick="return ValidateRelease();"
								type="submit" value="Release" runat="server" accessKey="l" tabIndex="18"></td>
					</tr>
				</table></TD></TR></TBODY></TABLE></form>
		</DIV>
		<DIV id="DivToggleErros" style="Z-INDEX: 100; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="Z-INDEX: 101; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></DIV>
	</body>
</HTML>

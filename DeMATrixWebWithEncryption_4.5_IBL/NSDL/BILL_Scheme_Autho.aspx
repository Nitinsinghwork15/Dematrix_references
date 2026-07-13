<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>
<%@ Page language="c#" Codebehind="BILL_Scheme_Autho.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BILL_Scheme_Autho" %>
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
		function txtFromClientId_onBlur()
		{
			document.all("txtToClientId").value = document.all("txtFromClientId").value;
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
			if(document.all("hdnReleaseAll").value == 1)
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
var bDateFilter=true; 
var fromDate = document.all("txtFromDate").value; 
var toDate = document.all("txtToDate").value;
			
	var FromClientId = trim(document.all("txtFromClientId").value);
	var ToClientId = trim(document.all("txtToClientId").value);

	if((FromClientId.length != 0) && (FromClientId.length != 8)||(ToClientId.length != 0) && (ToClientId.length != 8))
	sErrors = sErrors + "<LI> Invalid client ids";

	if(FromClientId  > ToClientId)
	sErrors = sErrors + "<LI> To ClientId should be greater than From ClientId.";
		
	if((FromClientId.length == 8) && (ToClientId.length != 8))
	sErrors = sErrors + "<LI> Invalid to client id";

	if((FromClientId.length != 8) && (ToClientId.length == 8))
	    sErrors = sErrors + "<LI> Invalid from client id";


	if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
	{
	    return true;
	} 
	if(fromDate == "dd/mm/yyyy" &&  toDate !="dd/mm/yyyy" )
	{
	    alert("Incorrect From date ");
	    return false;
	}
	if(fromDate != "dd/mm/yyyy" &&  toDate =="dd/mm/yyyy" )
	{
	    alert("Incorrect To date ");
	    return false;
	}
	if (fromDate.toString()!= "dd/mm/yyyy" )
	{		
	    if (isDate(fromDate)!=1 )		
	    {
	        alert("Incorrect From date ");
	        return (false);
	    }
	}
	else
	{
	    bDateFilter=false;
	    //alert("Please enter Entry On Date Range");
	    //return (false);
	}

	if (toDate.toString()!= "dd/mm/yyyy" )
	{		
	    if (isDate(toDate)!=1)		
	    {
	        alert("Incorrect To date");
	        return (false);	
	    }
	}
	else
	{
	    bDateFilter=false;
	    //alert("Please enter Entry On Date Range");
	    //return (false);
	}
	if (bDateFilter) {
	    if (!compareDates(fromDate, toDate)) {
	        alert("To date must be greater than From date");
	        return (false);
	    }
	    else {

	        return true;
	    }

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
	var isSameUser="";
	RlsCount=0;	
	DltCount=0;
	for (var i=0;i<document.all.length;i++)
	{
	var e=document.all(i);
	var r=document.all(i);
		if (e.name == 'chkRelease')
		{
			e.checked=document.all("chkSelectAll").checked;
			chkrls(e.checked,"",e);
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
				//document.all("cmdDelete").disabled=true;	
				}
				else
					document.all("cmdUnRelease").disabled=true;		
			}
		}
	if (r.name == 'chkRelease1')
		{	
			if(r.value.trim()== document.all("hdnCurrentUserId").value.trim())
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
 
function querySt(ji) 
{
	a = window.location.search.substring(1);
	b = a.split("&");
	for (i=0;i<b.length;i++) 
	{
		ft = b[i].split("=");
		if (ft[0] == ji) 
		{
			return ft[1];
		}
	}
}
function body_onload()
{
	//alert(document.all("hdnDoRefresh").value);
	//if(document.all("hdnDoRefresh").value == "N")
	//{
		
		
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
				
				document.all("pnlFilter").style.display="none"
				document.all("cmdToggleFilter").value = "+";
				document.all("cmdToggleFilter").style.display = "none";
				document.all("divResult").style.height="260";
				//alert(document.all("lblReleaseAll").title);
				document.all("lblReleaseAll").style.display = "none";
				//checked for null below. [PPS:13-03-2013]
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
		
		
	//}	
	
	try{setErrorDescription(document.all("tblRlsClientScheme"));}
	catch(exception){}
}

function cmdSearchClientID_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtFromClientId").value=retVal.ClientId;
		}
		
		function cmdSearchClientIDTo_Onclick()
		{
			var retVal; 
			var oArg = new Object();
			oArg.AcctType="All";
			retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
			if(retVal == null)
			{
				return;
			}	
			document.all("txtToClientId").value=retVal.ClientId;
		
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
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 97%; VISIBILITY: visible; TOP: 5px; LEFT: 35px">
			<form id="BranchMaster" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TR>
						<TD>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG>
													<asp:Label id="lblTitle" runat="server" Width="298px" CssClass="pagetitle" Height="14px">Scheme Authorization</asp:Label>&nbsp;
													<INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server"> <INPUT id="hdnCurrentUserId" style="WIDTH: 24px; HEIGHT: 16px" type="hidden" size="1" name="hdnCurrentUserId"
														runat="server"></STRONG></FONT></DIV>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4">
										<INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
											type="button" value="-" name="cmdSchemeSearch" runat="server"> <INPUT class="InputText" id="hdnFilterFlag" style="WIDTH:18px; DISPLAY:none; HEIGHT:19px"
											maxLength="2" size="1" name="txtSchemeCode" runat="server">
										<asp:label id="lblMessage" runat="server" ForeColor="#C00000" CssClass="clsMsg"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlFilter" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0" class="clsErrMsg">
								<TBODY>
									<TR>
										<TD style="HEIGHT: 20px">From Client&nbsp;</TD>
										<TD style="HEIGHT: 20px">&nbsp;<INPUT class="inputtext" id="txtFromClientId" onblur="txtFromClientId_onBlur();" style="WIDTH: 93px; HEIGHT: 20px"
												maxLength="8" size="10" name="txtFromClientId" runat="server">&nbsp; <BUTTON class="InputButton" id="cmdClientID" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientID_Onclick();"
												name="cmd" runat="server" value="...">...</BUTTON></TD>
										<TD style="HEIGHT: 20px">To&nbsp;&nbsp;</TD>
										<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 93px; HEIGHT: 20px" maxLength="8"
												size="5" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdClientIDTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientIDTo_Onclick();"
												name="cmd" runat="server" value="...">...</BUTTON></TD>
										<TD style="HEIGHT: 20px">Bill Scheme&nbsp;</TD>
										<TD style="HEIGHT: 20px"><INPUT class="InputText" id="txtSchemeCode" style="WIDTH: 30px; HEIGHT: 20px" maxLength="2"
												size="1" name="txtSchemeCode" runat="server"> <INPUT class="inputtext" id="txtSchemeDesc" style="WIDTH: 113px; HEIGHT: 20px" readOnly
												maxLength="30" size="13" name="txtSchemeDesc" runat="server"> <INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" type="button" value="..."
												name="cmdSchemeSearch" onclick="getBillSchemes()"></TD>
									</TR>
									<tr>
										<td colSpan="6">Account Types</td>
									</tr>
									<TR vAlign="top">
										<td>Simple</td>
										<TD id="TdSimple" colSpan="5" runat="server"><asp:checkboxlist id="chkListSimple" runat="server" RepeatDirection="Horizontal" RepeatColumns="5"></asp:checkboxlist></TD>
									</TR>
									<TR>
										<td>Corporate</td>
										<TD colSpan="5"><asp:checkboxlist id="chkListCorp" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
									</TR>
									<TR>
										<td>CM</td>
										<TD colSpan="5"><asp:checkboxlist id="chkListCm" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
									</TR>
					</TR>
					<TR>
						<TD>From Date</TD>
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 93px; HEIGHT: 20px" maxLength="10"
								size="5" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 93px; HEIGHT: 20px" maxLength="10"
								size="5" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD id="tdUnReleased" runat="server">
							<INPUT id="chkUnReleased" type="checkbox" runat="server">&nbsp; Unreleased
						</TD>
						<TD align="right"><INPUT class="inputButton" id="cmdSchemeDetails" style="WIDTH: 90px" onclick="return ValidateInputs()"
								type="submit" value="Show Details" name="cmdSchemeDetails" runat="server" accessKey="v"></TD>
					</TR>
				</TABLE>
				<table width="100%" border="1">
					<TR>
						<TD><INPUT accessKey="{" runat="server" style="WIDTH: 20px; HEIGHT: 20px" id="cmdFirst" class="InputButton"
								disabled onclick="return ValidateNavigationUpdate();" value="<<" type="submit" name="Submit1">
							<INPUT class="InputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey="<"
								type="submit" value="<" name="Submit1" runat="server" onclick="return ValidateNavigationUpdate();">&nbsp; 
							Page &nbsp;
							<asp:Label id="currentpg" runat="server" Width="16px">1</asp:Label>&nbsp;of&nbsp;&nbsp;
							<asp:Label id="TotalPg" runat="server" Width="19px">1</asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT class="InputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=">"
								type="submit" value=">" name="Submit1" runat="server" onclick="return ValidateNavigationUpdate();">
							<INPUT class="InputButton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=">>"
								onclick="return ValidateNavigationUpdate();" type="submit" value=">>" name="Submit1"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD align="right"><INPUT id="hdnDoRefresh" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1" name="hdnDoRefresh"
								runat="server"><INPUT id="hdnIsPopUp" style="WIDTH: 7px; HEIGHT: 19px" type="hidden" size="1" name="hdnIsPopUp"
								runat="server"> <INPUT id="hdnFromClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="hdnToClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnAcctTypes" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden2"
								runat="server"> <INPUT id="hdnBillSchemeCode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden3" runat="server"> <INPUT id="hdnFromDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden4"
								runat="server"> <INPUT id="hdnToDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="hdnReleaseAll" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnReleaseAll"
								runat="server"> <INPUT id="hdnStatus" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<INPUT style="Z-INDEX: 0; WIDTH: 15px; HEIGHT: 19px" id="hdnUnRelease" value="0" size="1"
								type="hidden" name="Hidden1" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT id="chkReleaseAll" visible="false" type="checkbox" runat="server" onclick="chkReleaseAll_onchange(this.checked)">
							<DIV id="lblReleaseAll" title="ReleaseAll" style="BORDER-BOTTOM: 0px; BORDER-LEFT: 0px; WIDTH: 71px; DISPLAY: inline; HEIGHT: 13px; BORDER-TOP: 0px; BORDER-RIGHT: 0px"
								ms_positioning="FlowLayout" runat="server"></DIV>
							&nbsp;
						</TD>
					</TR>
					<tr vAlign="top">
						<td colSpan="2"><div style="HEIGHT: 150px; OVERFLOW: auto" id="divResult">
								<asp:xml id="xmlClientScheme" runat="server" TransformSource="css/BillSchemeAutho.xslt"></asp:xml>
							</div>
						</td>
					</tr>
					<tr>
						<td><INPUT class="InputButton" id="cmdDelete" style="WIDTH: 90px; HEIGHT: 20px" disabled type="submit"
								value="Delete" name="Submit2" runat="server" accessKey="d">&nbsp;</td>
						<td align="right"><INPUT accessKey="r" style="Z-INDEX: 0; WIDTH: 90px; HEIGHT: 20px" id="cmdUnRelease" class="InputButton"
								disabled onclick="return ValidateRelease();" value="UnRelease" type="submit" name="Submit1" runat="server">&nbsp;<INPUT class="InputButton" id="cmdRelease" style="WIDTH: 90px; HEIGHT: 20px" disabled type="submit"
								value="Release" runat="server" onclick="return ValidateRelease();" accessKey="r"></td>
					</tr>
				</table>
				</TD></TR></TBODY></TABLE></form>
		</DIV>
		<DIV id="DivToggleErros" style="Z-INDEX: 100; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="Z-INDEX: 101; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			runat="server"></SPAN></DIV>
	</body>
</HTML>

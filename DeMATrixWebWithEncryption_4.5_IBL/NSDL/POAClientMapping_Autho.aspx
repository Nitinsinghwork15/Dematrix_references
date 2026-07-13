<%@ Page language="c#" Codebehind="POAClientMapping_Autho.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.POAClientMapping_Autho" %>
<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>POA_Autho</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		var genericMaskXSLT  = "!@#$%^&*_\\'{}<>?+=|/\"";	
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
			    
			else if (e.name == "txtPOACode")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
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
			document.all("cmdRelease").disabled = false;
		}
		else
		{
			document.all("cmdRelease").disabled = true;
		}
	}
	
	function ValidateDelete()
	{
	
	
		var mChekRelease=document.getElementsByName("chkRelease");
		if(mChekRelease.length==0)
		{
			alert("Please Select Recprd To Delete");
			return false;
		}
		return true;
	}
	function ValidateUpdate()
	{
	
		if(validateToDate(document.all))
			return false;
	
		return true;
	}
	
	function ValidateRelease()
	{
		if(ValidateFromdate(document.all))
			return false;
			
		if(ValidateNavigationUpdate())
		{
			if(document.all("chkReleaseAll").checked)
			{
			var retflag = confirm("You have selected release all option, are you sure");
			if(retflag)
				return true;
			else
				return false;
			}
			else
				return true;
		}
		else
		{
		return false;
		}
	}
	function ValidateNavigationUpdate()
	{
		
		if(!document.all("cmdUpdate").disabled)
		{	
			alert("There are some unsaved records on the page.\nClick Update button to save the changes and then click Release button.");
			return false;
		}
		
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
	
	retVal = window.showModalDialog("FrameInternalPOAHelpList.htm"); 
	if(retVal == null)
		{
			return;
		}	
	document.all("txtPOACode").value=retVal.SchemeCode;
	document.all("txtPOADesc").value=retVal.SchemeDesc;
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

if(parseInt(FromClientId) > parseInt(ToClientId))
	sErrors = sErrors + "<LI> From Client Id cannot be greater then To Client Id";
	
	if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	sErrors = sErrors + "<LI> Missing Search Filter To Date";

	if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	sErrors = sErrors + "<LI> Missing Search Filter From Date ";
	
	if(!ValidateDate(FromDate))
		sErrors = sErrors + "<LI> Invalid Serach Filter From Date";
			
	if(!ValidateDate(ToDate))
		sErrors = sErrors + "<LI> Invalid Serach Filter To Date";			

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
	for (var i=0;i<document.all.length;i++)
	{
	var e=document.all(i);
		if (e.name == 'chkRelease' && e.disabled == false)
		{
			e.checked=document.all("chkSelectAll").checked;
			chkrls(e.checked);
		}
	}
 }

function body_onload()
{
	try
	{
		setErrorDescription(document.all("tblRlsClientScheme"));
		
	
	}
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
	
	//var scheme = eleErr.getElementsByTagName("ScmCode").item(0).text;
	
	var frmdt = eleErr.getElementsByTagName("FromDate").item(0).text;

	var err = eleErr.getElementsByTagName("Err_Desc").item(0).text;
	
	if(err != '')
	{
		ShowErros("Invalid POA Code");
		return;
	}
		
	document.all("SCM"+clientId).value= scheme;
	document.all("FDT"+clientId).value= frmdt;
	document.all("ERR"+clientId).innerText= err;
	setUpdatedValues(clientId,'');
	}	
	}		
}

	function cmdSearchClientsTo_OnClick()
	{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtToClientId").value=retVal.ClientId;
				
			}
	}
	
	function cmdSearchClientsFrom_OnClick()
	{
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtFromClientId").value=retVal.ClientId;
				
			}
	}
	function ValidateFromdate(f)
	{
		try
		{
			
			var controlName;
			var StringPart;	
			
			for(var i = 0; i < f.length; i++)
			{
				
				e = f[i];   
				controlName = e.id;
				StringPart = controlName.match("FDT");
				
				
				if(StringPart == "FDT")
				{   
					
					var retval;     
					  
					var sTxtFromdate = e.value;
					var sHdnFromDate = document.all("hdnCurrentDate").value;
					retval = isDate(sTxtFromdate,"dd/MM/yyyy");
					
					var ReleaseId = controlName.replace(/FDT/,"chkRelease");
					var ele = document.getElementById(ReleaseId);
					try{
					if(ele.checked)
					{
						if(sTxtFromdate != "dd/mm/yyyy" && sHdnFromDate != "dd/mm/yyyy")
						{
							
							var DateDiff;
							
							DateDiff=getDateDiff(sTxtFromdate, sHdnFromDate); 
							/*if(DateDiff > 0)
							{
								alert(e.value + " is less than current date for Client Id : " + controlName.replace(/FDT/, ""));
								e.focus();
								return true;
							}*/
						}
						if(document.all(controlName.replace(/FDT/,"TDT")) != null)
						{
							var sTxtToDate = document.all(controlName.replace(/FDT/,"TDT")).value;
							retval = isDate(sTxtToDate,"dd/MM/yyyy");
								
							if(sTxtFromdate != "dd/mm/yyyy" && sTxtToDate != "dd/mm/yyyy")
							{
								var DateDiff;
								DateDiff=getDateDiff(sTxtFromdate, sTxtToDate); 
										
								if(DateDiff < 0)
								{
									alert(sTxtToDate + " is less than From Date for Client Id : " + controlName.replace(/FDT/, ""));
									document.all(controlName.replace(/FDT/,"TDT")).focus();
									return true;
								}
							}
						}
					}
					}
					catch(e){}	
				} 
			}
			return false;	
		}
		catch(err)
		{
			alert(err);
			alert("Invalid date");
			return true;
		}		
	}
	function validateToDate(f)
	{
		try
		{
			var controlName;
			var StringPart;	
			
			for(var i = 0; i < f.length; i++)
			{
				
				e = f[i];   
				controlName = e.id;
				StringPart = controlName.match("FDT");
				
				
				if(StringPart == "FDT")
				{   
					
					var retval;     
					  
					var sTxtFromdate = e.value;
					var sHdnFromDate = document.all("hdnCurrentDate").value;
					retval = isDate(sTxtFromdate,"dd/MM/yyyy");
					
					var ReleaseId = controlName.replace(/FDT/,"chk");
					var ele = document.getElementById(ReleaseId);
					if(ele.checked)
					{
						if(sTxtFromdate != "dd/mm/yyyy" && sHdnFromDate != "dd/mm/yyyy")
						{
								
								var DateDiff;
								DateDiff=getDateDiff(sTxtFromdate, sHdnFromDate); 
								
							/*if(DateDiff > 0)
							{
								alert(e.value + " is less than current date for Client Id : " + controlName.replace(/FDT/, ""));
								e.focus();
								return true;
							}*/
						}
						if(document.all(controlName.replace(/FDT/,"TDT")) != null)
						{
							var sTxtToDate = document.all(controlName.replace(/FDT/,"TDT")).value;
							retval = isDate(sTxtToDate,"dd/MM/yyyy");
								
							if(sTxtFromdate != "dd/mm/yyyy" && sTxtToDate != "dd/mm/yyyy")
							{
								var DateDiff;
								DateDiff=getDateDiff(sTxtFromdate, sTxtToDate); 
										
								if(DateDiff < 0)
								{
									alert(sTxtToDate + " is less than From Date for Client Id : " + controlName.replace(/FDT/, ""));
									document.all(controlName.replace(/FDT/,"TDT")).focus();
									return true;
								}
							}
						}
					}
				}			
			}
		}
		catch(err)
		{
			alert("Invalid Date");
			return true;
		}	
	}
	
		
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="BranchMaster" method="post" runat="server">
				<TABLE id="Table1" style="WIDTH: 100%" align="left">
					<TR>
						<TD>
							<TABLE width="100%">
								<TR>
									<TD colSpan="4">
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblTitle" runat="server" Height="14px" CssClass="pagetitle" Width="298px">POA Authorization</asp:label>&nbsp;
													<INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server"></STRONG></FONT></DIV>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4"><INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
											type="button" value="-" name="cmdSchemeSearch"> <INPUT class="InputText" id="hdnFilterFlag" style="DISPLAY: none; WIDTH: 18px; HEIGHT: 19px"
											type="text" maxLength="2" size="1" name="txtPOACode" runat="server">
										<asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="#C00000"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE class="clsErrMsg" id="pnlFilter" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD>From Client&nbsp;</TD>
										<TD><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 93px; HEIGHT: 20px" type="text"
												maxLength="8" size="10" name="txtFromClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientsFrom" style="WIDTH: 20px; HEIGHT: 20px"
												onclick="cmdSearchClientsFrom_OnClick();" name="cmdSearchClientsFrom" type="button">...</BUTTON></TD>
										<TD>To&nbsp;&nbsp;</TD>
										<TD><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 93px; HEIGHT: 20px" type="text"
												maxLength="8" size="5" name="txtToClientId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClientsTo" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClientsTo_OnClick();"
												name="cmdSearchClientsTo" type="button">...</BUTTON></TD>
										<TD>&nbsp; POA &nbsp;</TD>
										<TD><INPUT class="InputText" id="txtPOACode" style="HEIGHT: 20px" type="text" maxLength="16"
												size="10" name="txtPOACode" runat="server"> <INPUT class="inputtext" id="txtPOADesc" style="WIDTH: 113px; HEIGHT: 20px" readOnly type="text"
												maxLength="30" size="13" name="txtPOADesc" runat="server"> <INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemes()"
												type="button" value="..." name="cmdSchemeSearch"></TD>
									</TR>
									<tr>
										<td colSpan="6">Account Types</td>
									</tr>
									<TR vAlign="top">
										<td>Simple</td>
										<TD id="TdSimple" colSpan="5" runat="server"><asp:checkboxlist id="chkListSimple" runat="server" RepeatColumns="5" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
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
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 93px; HEIGHT: 20px" type="text"
								maxLength="10" size="5" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD>To</TD>
						<TD><INPUT class="inputtext" id="txtToDate" style="WIDTH: 93px; HEIGHT: 20px" type="text" maxLength="10"
								size="5" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD><INPUT id="chkUnReleased" type="checkbox" runat="server" NAME="chkUnReleased">&nbsp;Unreleased</TD>
						<TD align="right"><INPUT class="inputButton" id="cmdSchemeDetails" style="WIDTH: 90px" onclick="return ValidateInputs()"
								type="submit" value="Show Details" name="cmdSchemeDetails" runat="server"></TD>
					</TR>
				</TABLE>
				<table width="100%" border="1">
					<TR>
						<TD><INPUT class=InputButton id=cmdFirst style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey={ onclick="return ValidateNavigationUpdate();" type=submit value="<<" name=Submit1 DESIGNTIMESP="24141" runat="server">&nbsp; <INPUT class="InputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey="<"
								onclick="return ValidateNavigationUpdate();" type="submit" value="<" name="Submit1" runat="server">&nbsp; 
							Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT class="InputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=">"
								onclick="return ValidateNavigationUpdate();" type="submit" value=">" name="Submit1"
								runat="server">&nbsp; 
<INPUT class=InputButton id=cmdLast style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=} onclick="return ValidateNavigationUpdate();" type=submit value=">>" name=Submit1 DESIGNTIMESP="29388" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD align="right"><INPUT id="hdnFromClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server" NAME="hdnFromClientId">
							<INPUT id="hdnToClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnAcctTypes" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden2"
								runat="server"> <INPUT id="hdnBillSchemeCode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden3" runat="server"> <INPUT id="hdnFromDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden4"
								runat="server"> <INPUT id="hdnToDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server" NAME="hdnToDate">
							<INPUT id="hdnStatus" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnCurrentDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentDate"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp; <INPUT id="chkReleaseAll" style="VISIBILITY: hidden" onclick="chkReleaseAll_onchange(this.checked)"
								type="checkbox" runat="server" NAME="chkReleaseAll"> &nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<tr vAlign="top">
						<td colSpan="2">
							<div id="divResult" style="OVERFLOW: auto; HEIGHT: 150px"><asp:xml id="xmlClientScheme" runat="server" TransformSource="css/POAAutho.xslt"></asp:xml></div>
						</td>
					</tr>
					<tr>
						<td><INPUT class="InputButton" id="cmdDelete" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="d"
								onclick="return ValidateDelete();" type="submit" value="Delete" name="Submit2" runat="server">&nbsp;
							<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 90px; HEIGHT: 20px" disabled accessKey="u"
								onclick="return ValidateUpdate();" type="submit" value="Update" name="Submit1" runat="server"></td>
						<td align="right"><INPUT class="InputButton" id="cmdRelease" style="WIDTH: 90px; HEIGHT: 20px" disabled onclick="return ValidateRelease();"
								type="submit" value="Release" runat="server" NAME="cmdRelease"></td>
					</tr>
				</table></TD></TR></TBODY></TABLE></form>
		</DIV>
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 100; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 101; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</body>
</HTML>

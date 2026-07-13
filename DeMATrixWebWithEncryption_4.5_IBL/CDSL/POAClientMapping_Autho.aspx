<%@ Page language="c#" Codebehind="POAClientMapping_Autho.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.POAClientMapping_Autho" %>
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
	function ValidateUpdate()
	{
		if(ValidateUpdateDate(document.all))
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
	
	retVal = window.showModalDialog("FramePOAHelpList.htm"); 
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
			
	var FromClientId = document.all("txtDpId1").value + trim(document.all("txtFromClientId").value);
	var ToClientId =  document.all("txtDpId2").value + trim(document.all("txtToClientId").value);

	if((FromClientId.length != 0) && (FromClientId.length != 16)||(ToClientId.length != 0) && (ToClientId.length != 16))
	sErrors = sErrors + "<LI> Invalid client ids";

		
	if((FromClientId.length == 16) && (ToClientId.length != 16))
	sErrors = sErrors + "<LI> Invalid to client id";

	if((FromClientId.length != 16) && (ToClientId.length == 16))
	sErrors = sErrors + "<LI> Invalid from client id";

	if(parseInt(FromClientId) > parseInt(ToClientId))
	sErrors = sErrors + "<LI> From Client Id cannot be greater than To Client Id";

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
					if(ele.checked)
					{
					
						if(sTxtFromdate != "dd/mm/yyyy" && sHdnFromDate != "dd/mm/yyyy")
						{
							
							var DateDiff;
							DateDiff=getDateDiff(sTxtFromdate, sHdnFromDate); 
							
							if(DateDiff >= 0)
							{
								alert(e.value + " is less than or equal to current date for Client Id : " + controlName.replace(/FDT/, ""));
								e.focus();
								return true;
							}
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
			return false;	
		}
		catch(err)
		{
			alert(err);
			alert("Invalid date");
			return true;
		}		
	}
	function ValidateUpdateDate(f)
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
								
							if(DateDiff >= 0)
							{
								alert(e.value + " is less than or equal to current date for Client Id : " + controlName.replace(/FDT/, ""));
								e.focus();
								return true;
							}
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
										<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG>
													<asp:Label id="lblTitle" runat="server" Width="298px" CssClass="pagetitle" Height="14px">POA Authorization</asp:Label>&nbsp;
													<INPUT id="hdnLastModifiedOn" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnLastModifiedOn" runat="server"></STRONG></FONT></DIV>
									</TD>
								</TR>
								<TR>
									<TD colSpan="4">
										<INPUT class="InputButton" id="cmdToggleFilter" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleFilter_Onclick(this.value)"
											type="button" value="-" name="cmdSchemeSearch"> <INPUT class="InputText" id="hdnFilterFlag" style="DISPLAY:none; WIDTH:18px; HEIGHT:19px"
											type="text" maxLength="2" size="1" name="txtPOACode" runat="server">
										<asp:label id="lblMessage" runat="server" ForeColor="#C00000" CssClass="clsMsg"></asp:label></TD>
								</TR>
							</TABLE>
							<TABLE id="pnlFilter" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0" class="clsErrMsg">
								<TBODY>
									<TR>
										<TD style="WIDTH: 420px; HEIGHT: 35px" height="35" colspan="4">From Client&nbsp; <INPUT class="InputText" id="txtDpId1" style="WIDTH: 61px; HEIGHT: 20px" readOnly type="text"
												maxLength="8" size="4" name="txtDpId1" runat="server"> <INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 61px; HEIGHT: 20px" type="text"
												maxLength="8" onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" size="10" name="txtFromClientId" runat="server">
											To <INPUT class="InputText" id="txtDpId2" style="WIDTH: 61px; HEIGHT: 20px" readOnly type="text"
												maxLength="8" size="4" name="txtDpId2" runat="server"> <INPUT class="inputtext" id="txtToClientId" style="WIDTH: 61px; HEIGHT: 20px" type="text"
												maxLength="8" size="5" name="txtToClientId" runat="server">
										</TD>
										<TD style="WIDTH: 255px">&nbsp; POA &nbsp; <INPUT class="InputText" id="txtPOACode" style="HEIGHT: 20px" type="text" maxLength="16"
												size="10" name="txtPOACode" runat="server"> <INPUT class="inputtext" id="txtPOADesc" style="WIDTH: 90px; HEIGHT: 20px" readOnly type="text"
												maxLength="30" size="13" name="txtPOADesc" runat="server"> <INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" type="button" value="..."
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
						<TD><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 93px; HEIGHT: 20px" type="text"
								maxLength="10" size="5" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
						<TD>To</TD>
						<TD style="WIDTH: 149px"><INPUT class="inputtext" id="txtToDate" style="WIDTH: 93px; HEIGHT: 20px" type="text" maxLength="10"
								size="5" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
						<TD style="WIDTH: 255px">
							<INPUT id="chkUnReleased" type="checkbox" runat="server">&nbsp;Unreleased</TD>
						<TD align="right"><INPUT class="inputButton" id="cmdSchemeDetails" style="WIDTH: 90px" onclick="return ValidateInputs()"
								type="submit" value="Show Details" name="cmdSchemeDetails" runat="server"></TD>
					</TR>
				</TABLE>
				<table width="100%" border="1">
					<TR>
						<TD><INPUT class=InputButton id=cmdFirst style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey={ onclick="return ValidateNavigationUpdate();" type=submit value="<<" name=Submit1 DESIGNTIMESP="23742" runat="server">&nbsp; <INPUT class="InputButton" id="cmdPrev" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey="<"
								onclick="return ValidateNavigationUpdate();" type="submit" value="<" name="Submit1" runat="server">&nbsp; 
							Page &nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp;&nbsp;
							<asp:Label id="TotalPg" runat="server" Width="19px">1</asp:Label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
							<INPUT class="InputButton" id="cmdNext" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=">"
								type="submit" value=">" name="Submit1" runat="server" onclick="return ValidateNavigationUpdate();">&nbsp;
							<INPUT class="InputButton" id="cmdLast" style="WIDTH: 20px; HEIGHT: 20px" disabled accessKey=""
								type="submit" value=">>" name="Submit1" runat="server" onclick="return ValidateNavigationUpdate();">&nbsp;&nbsp;&nbsp;&nbsp;
						</TD>
						<TD align="right"><INPUT id="hdnFromClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="hdnToClientId" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"> <INPUT id="hdnAcctTypes" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden2"
								runat="server"> <INPUT id="hdnBillSchemeCode" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1"
								name="Hidden3" runat="server"> <INPUT id="hdnFromDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden4"
								runat="server"> <INPUT id="hdnToDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" runat="server">
							<INPUT id="hdnStatus" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
								runat="server"><INPUT id="hdnCurrentDate" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" size="1" name="hdnCurrentDate"
								runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp; <INPUT id="chkReleaseAll" type="checkbox" runat="server" onclick="chkReleaseAll_onchange(this.checked)" style="VISIBILITY: hidden"> &nbsp;&nbsp;&nbsp;
						</TD>
					</TR>
					<tr vAlign="top">
						<td colSpan="2"><div style="OVERFLOW: auto; HEIGHT: 150px" id="divResult">
								<asp:xml id="xmlClientScheme" runat="server" TransformSource="css/POAAutho.xslt"></asp:xml>
							</div>
						</td>
					</tr>
					<tr>
						<td><INPUT class="InputButton" id="cmdDelete" style="WIDTH: 90px; HEIGHT: 20px" disabled type="submit"
								value="Delete" name="Submit2" runat="server" accessKey="d">&nbsp; <INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 90px; HEIGHT: 20px" disabled type="submit"
								value="Update" name="Submit1" runat="server" onclick="return ValidateUpdate();" accessKey="u"></td>
						<td align="right"><INPUT class="InputButton" id="cmdRelease" style="WIDTH: 90px; HEIGHT: 20px" disabled type="submit"
								value="Release" runat="server" onclick="return ValidateRelease();"></td>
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

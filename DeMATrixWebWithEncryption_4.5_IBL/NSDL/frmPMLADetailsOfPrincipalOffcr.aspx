<%@ Page language="c#" Codebehind="frmPMLADetailsOfPrincipalOffcr.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmPMLADetailsOfPrincipalOffcr" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>POA Master</title>
		<meta content="True" name="vs_showGrid">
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
		<script language="Javascript">

	function body_onload()
	{
		document.all("cmdModify").disabled=true;
		//document.all("cmdSave").disabled=true;
	}
	
	function ValidateEntry()
	{
	
		var sNameOfIntermediary=document.all("txtNameOfIntermediary").value;
		var sSEBIRegNo=document.all("txtSEBIRegNo").value;
		var sFIUINDId=document.all("txtFIUINDId").value;
		var sIntermediaryCategory=document.all("txtIntermediaryCategory").value;
		var sPrincipalOffcrName=document.all("txtPrincipalOffcrName").value;
		var sDesignation=document.all("txtDesignation").value;
		var sAddress=document.all("txtAddress").value;
		var sStreetRd=document.all("txtStreetRd").value;
		var sLocality=document.all("txtLocality").value;
		var sCityTownDist=document.all("txtCityTownDist").value;
		var sStateCountry=document.all("txtStateCountry").value;
		var sPinCode=document.all("txtPinCode").value;
		var sTelNo=document.all("txtTelNo").value;
		var sFax=document.all("txtFax").value;
		var sEmail=document.all("txtEmail").value;
		
		var sErrors="";
		if(!ValidateContols(sNameOfIntermediary))
		{
			sErrors += "Enter Valid Name Of Intermediary.\n";
		}
		if(sNameOfIntermediary == "" )
		{
			sErrors +="Enter Name Of Intermediary.\n";
		}
		
		if(!ValidateContols(sSEBIRegNo))
		{
			sErrors += "Enter Valid SEBI Registration No.\n";
		}
		if(sSEBIRegNo == "" )
		{
			sErrors +="Enter SEBI Registration No.\n";
		}
		
		if(!ValidateContols(sFIUINDId))
		{
			sErrors += "Enter Valid FIU-IND.\n" 
		}
		if(sFIUINDId == "" )
		{
			sErrors +="Enter FIU-IND Id.\n" ;
		}
		
		if(!ValidateContols(sIntermediaryCategory))
		{
			sErrors += "Enter Valid Intermediary Category.\n" 
		}
		if(sIntermediaryCategory == "" )
		{
			sErrors +="Enter Intermediary Category.\n";
		}
		
		if(!ValidateContols(sPrincipalOffcrName))
		{
			sErrors += "Enter Valid Principal Officer Name.\n" 
		}
		if(sPrincipalOffcrName == "" )
		{
			sErrors +="Enter Principal Officer Name.\n";
		}
		
		if(!ValidateContols(sDesignation))
		{
			sErrors += "Enter Valid Principal Officer Designation.\n" 
		}
		if(sDesignation == "" )
		{
			sErrors += "Enter Principal Officer Designation.\n";
		}
		
		if(!ValidateContols(sAddress))
		{
			sErrors += "Enter Valid Address.\n" 
		}
		if(sAddress == "")
		{
			sErrors +="Enter Address.\n";
		}
		
		if(!ValidateContols(sStreetRd))
		{
			sErrors += "Enter Valid Street/Road.\n" 
		}
		if(sStreetRd == "")
		{
			sErrors +="Enter Street/Road.\n";
		}
		
		if(!ValidateContols(sLocality))
		{
			sErrors += "Enter Valid Locality.\n" 
		}
		if(sLocality == "")
		{
			sErrors +="Enter Locality.\n";
		}
		
		if(!ValidateContols(sCityTownDist))
		{
			sErrors += "Enter Valid City/Town,District.\n" 
		}
		if(sCityTownDist == "")
		{
			sErrors +="Enter City/Town,District.\n";
		}
		
		if(!ValidateContols(sStateCountry))
		{
			sErrors += "Enter Valid State,Country.\n" 
		}
		if(sStateCountry == "")
		{
			sErrors +="Enter State,Country.\n";
		}
		
		if(!ValidateContols(sPinCode))
		{
			sErrors += "Enter Valid Pin code.\n" 
		}
		if(sPinCode == "")
		{
			sErrors +="Enter Pin code.\n";
		}
		
		if(!ValidateContols(sTelNo))
		{
			sErrors += "Enter Valid Tel (with STD code).\n" 
		}
		if(sTelNo == "")
		{
			sErrors +="Enter Tel (with STD code).\n";
		}
		
		if(!ValidateContols(sTelNo))
		{
			sErrors += "Enter Valid Fax.\n" 
		}
		if(sFax == "")
		{
			sErrors +="Enter Fax.\n";
		}
		
		if(sEmail == "")
		{
			sErrors +="Enter Email.\n";
		}
		
		if(sErrors == "")
		{
			return true;
		}
		else
		{
			alert(sErrors);
			return false;
		}
	}
	
	function ValidateContols(sControlValue)
	{
		if((sControlValue.indexOf("!") >= 0)||
			(sControlValue.indexOf("@") >= 0)||
			(sControlValue.indexOf("#") >= 0)||
			(sControlValue.indexOf("$") >= 0)||
			(sControlValue.indexOf("%") >= 0)||
			(sControlValue.indexOf("^") >= 0)||
			(sControlValue.indexOf("&") >= 0)||
			(sControlValue.indexOf("*") >= 0)||
			(sControlValue.indexOf("~") >= 0)||
			(sControlValue.indexOf("`") >= 0)||
			(sControlValue.indexOf("(") >= 0)||
			(sControlValue.indexOf("-") >= 0)||
			(sControlValue.indexOf("=") >= 0)||
			(sControlValue.indexOf("_") >= 0)||
			(sControlValue.indexOf("+") >= 0)||
			(sControlValue.indexOf(")") >= 0))
			{
				return false;
			}
			else
			{
				return true;
			}
	}	
	
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtPinCode")
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			 
			else if(e.name == "txtAddress" || e.name == "txtCityTownDist" || e.name == "txtDesignation"
					|| e.name == "txtIntermediaryCategory" || e.name == "txtNameOfIntermediary" || e.name == "txtPrincipalOffcrName" 
					|| e.name == "txtCityTownDist" || e.name == "txtStateCountry" || e.name == "txtStreetRd" 
					|| e.name == "txtLocality" || e.name == "txtSEBIRegNo" || e.name == "txtFIUINDId")
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
			
			else if(e.name == "txtEmail")
				{
					
					var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').value)");
				} 
			else if(e.name == "txtTelNo" || e.name == "txtFax")
				{    
					var genericMask  = "\\\\,!#$%^&*\\';:{}<>[]?+=|\"";            
        			e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');")    
					//e.onkeypress = new Function ("eventHandler('PHONE','')") ;
				}
				     
		}		      
		
			return true ; 
	}

  function NewEntry()
  {
	document.all("txtNameOfIntermediary").value="";
	document.all("txtAddress").value="";
	document.all("txtDesignation").value="";
	document.all("txtEmail").value="";
	document.all("txtTelNo").value="";
	document.all("txtFax").value="";
	document.all("txtFIUINDId").value="";
	document.all("txtIntermediaryCategory").value="";
	document.all("txtLocality").value="";
	document.all("txtPinCode").value="";
	document.all("txtPinCode").value="";
	document.all("txtPrincipalOffcrName").value="";
	document.all("txtSEBIRegNo").value="";
	document.all("txtStateCountry").value="";
	document.all("txtStreetRd").value="";
	document.all("txtCityTownDist").value="";
	document.all("cmdSave").disabled=false;
	document.all("cmdModify").disabled=true;
	document.all("txtNameOfIntermediary").focus();
  }
	
		</script>
</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 65.39%; POSITION: absolute; TOP: 10px; HEIGHT: 400px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE>
					<TR>
						<TD style="WIDTH: 760px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"
								Font-Size="X-Small" Font-Bold="True" Width="413px" ForeColor="Blue"> Details Of Principal Officer</asp:label></TD>
					</TR>
					<TR>
						<td style="WIDTH: 760px" vAlign="top">
							<table style="WIDTH: 939px; HEIGHT: 336px" border="0">
								<tr>
									<td style="WIDTH: 930px" vAlign="top">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 936px; BORDER-BOTTOM: 1px solid; HEIGHT: 304px"
											borderColor="aliceblue">
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 23px">Name of Intermediary</TD>
												<TD style="WIDTH: 377px; HEIGHT: 23px"><INPUT class="InputText" id="txtNameOfIntermediary" style="WIDTH: 283px; HEIGHT: 20px"
														tabIndex="1" type="text" maxLength="80" size="41" name="txtNameOfIntermediary" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD>
<asp:button id=cmdFirst accessKey={ designtimesp="97853" runat="server" Width="20px" CssClass="InputButton" Text="<<" Height="18px"></asp:button></SPAN></SPAN>
													<asp:button id="CmdPrev" accessKey="<" runat="server" CssClass="Inputbutton" Width="20px" Text="<"
														Height="18px" CausesValidation="False"></asp:button>&nbsp;Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>Of &nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>
													<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="Inputbutton" Width="20px" Text=">"
														Height="18px" CausesValidation="False"></asp:button>
<asp:button id=cmdLast accessKey=} designtimesp="97908" runat="server" Width="20px" CssClass="InputButton" Text=">>" Height="18px"></asp:button>
													<INPUT id="HdnSrNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnSrNo"
														runat="server"><asp:label id="lblMessage" runat="server" Width="140px" ForeColor="Red" Height="8px">Label</asp:label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 15px">SEBI Registration No.</TD>
												<TD style="WIDTH: 377px"><INPUT class="InputText" id="txtSEBIRegNo" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="12" size="24" name="txtSEBIRegNo" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD vAlign="top" rowSpan="8">
													<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 176px"><asp:xml id="XMlViewPMLADetails" runat="server" TransformSource="css/ViewPMLADetails.xslt"></asp:xml></DIV>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">ID alloted by FIU-IND</TD>
												<TD style="WIDTH: 377px"><INPUT class="InputText" id="txtFIUINDId" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="3"
														type="text" maxLength="10" size="24" name="txtFIUINDId" runat="server">&nbsp;Category 
													of intermediary <INPUT class="InputText" id="txtIntermediaryCategory" style="HEIGHT: 20px" tabIndex="4"
														type="text" maxLength="1" size="4" name="txtIntermediaryCategory" runat="server"><FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 18px">Name of principal officer</TD>
												<TD style="WIDTH: 377px"><INPUT class="InputText" id="txtPrincipalOffcrName" style="WIDTH: 283px; HEIGHT: 20px"
														tabIndex="5" type="text" maxLength="80" size="41" name="txtPrincipalOffcrName" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 13px">Designation</TD>
												<TD style="WIDTH: 377px"><INPUT class="InputText" id="txtDesignation" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="6"
														type="text" maxLength="80" size="41" name="txtDesignation" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">Address (No.,Building)</TD>
												<TD style="WIDTH: 377px"><INPUT class="InputText" id="txtAddress" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="7"
														type="text" maxLength="45" size="41" name="txtAddress" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">Street/Road</TD>
												<TD style="WIDTH: 377px; HEIGHT: 24px"><FONT color="red"><FONT color="red"><INPUT class="InputText" id="txtStreetRd" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="8"
																type="text" maxLength="45" size="41" name="txtStreetRd" runat="server">&nbsp;<FONT color="red">*</FONT></FONT></FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 18px">Locality</TD>
												<TD style="WIDTH: 377px; HEIGHT: 18px"><INPUT class="InputText" id="txtLocality" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="9"
														type="text" maxLength="45" size="41" name="txtLocality" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">City/Town District</TD>
												<TD style="WIDTH: 377px"><INPUT class="InputText" id="txtCityTownDist" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="10"
														type="text" maxLength="45" size="41" name="txtCityTownDist" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">State,Country</TD>
												<TD colSpan="2"><INPUT class="InputText" id="txtStateCountry" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="11"
														type="text" maxLength="45" size="41" name="txtStateCountry" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">Pin code</TD>
												<TD colSpan="2"><INPUT class="InputText" id="txtPinCode" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="12"
														type="text" maxLength="6" size="24" name="txtPinCode" runat="server">&nbsp;<FONT color="red">*</FONT>&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">Tel (with STD code)</TD>
												<TD colSpan="2"><INPUT class="InputText" id="txtTelNo" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="13"
														type="text" maxLength="30" size="24" name="txtTelNo" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">Fax</TD>
												<TD style="HEIGHT: 24px" colSpan="2"><INPUT class="InputText" id="txtFax" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="14" type="text"
														maxLength="30" size="24" name="txtFax" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 135px; HEIGHT: 24px">E-mail&nbsp;&nbsp;</TD>
												<TD style="HEIGHT: 24px" colSpan="2"><INPUT class="InputText" id="txtEmail" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="15"
														type="text" maxLength="45" size="24" name="txtEmail" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 539px; HEIGHT: 24px" align="right" colSpan="2">&nbsp;&nbsp;<INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="NewEntry();"
														tabIndex="16" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateEntry();"
														tabIndex="17" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateEntry();"
														tabIndex="18" type="submit" value="Modify" name="cmdModify" runat="server">&nbsp;</TD>
											</TR>
										</table>
									</td>
								</tr>
							</table>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

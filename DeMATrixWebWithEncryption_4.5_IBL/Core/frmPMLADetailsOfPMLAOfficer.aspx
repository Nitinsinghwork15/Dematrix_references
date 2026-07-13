<%@ Page language="c#" Codebehind="frmPMLADetailsOfPMLAOfficer.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmPMLADetailsOfPMLAOfficer" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmPMLADetailsOfPMLAOfficer</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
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
		InitializeMenuArea();
		document.getElementById("cmdModify").disabled=true;
        if(document.getElementById("txtFIUINDId").value !="")
        {
        document.all("cmdSave").disabled=true;
        document.getElementById("cmdModify").disabled=false;
        }
		//document.all("cmdSave").disabled=true;
	}
	
	function cmd_DisplayErrDialog_onclick()
			{
			//	showPopupErrorDialog();		
				var errDlg = parent.frames("main").Tblerror ;	
				if (errDlg.style.display == "none")
					errDlg.style.display = "inline";
				
				else		
					errDlg.style.display = "none";
			
			}
			
		 function isNewValidation(strValidationMsg)
			{
					//To check Duplicate error message
			
				oTable = document.all("Tblerror");
				var nrows = oTable.rows.length ;
				var i = 0 ;			
				var strTmpMsg ;
				for (i=0 ;i<nrows ;i++)
				{
					strTmpMsg =  oTable.rows(i).cells(0).innerHTML.trim();
					if(strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim())
						{
						 return false; 			 
						}
				}
				return true;				
			}
	
	
	function populateErrorTable(sErrMsg) 	
	{	
	//-----------------------------------Validation Summary Error Table	
		var newErrorRow;
		var newErrorCell;	
		var oTable;		
		oTable = document.all("Tblerror");
		var innrHtml = "";
		innrHtml = "<font color=red size=1>"+ sErrMsg + "</font>" ;		 
		if (isNewValidation(innrHtml))
				{
					newErrorRow = oTable.insertRow();	
					newErrorCell =  newErrorRow.insertCell();
					newErrorCell.innerHTML = innrHtml;						
				}		
		return false;
	}
	function clearErrorTable()
	{
		//To Clear The Error Table
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length-1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
	}	
	
	
	
	function ValidateEntry()
	{
	   clearErrorTable();
		var sNameOfIntermediary=document.getElementById("txtNameOfIntermediary").value;
		var sSEBIRegNo=document.getElementById("txtSEBIRegNo").value;
		var sFIUINDId=document.getElementById("txtFIUINDId").value;
		var sIntermediaryCategory=document.getElementById("txtIntermediaryCategory").value;
		var sPrincipalOffcrName=document.getElementById("txtPrincipalOffcrName").value;
		var sDesignation=document.getElementById("txtDesignation").value;
		var sAddress=document.getElementById("txtAddress").value;
		var sStreetRd=document.getElementById("txtStreetRd").value;
		var sLocality=document.getElementById("txtLocality").value;
		var sCityTownDist=document.getElementById("txtCityTownDist").value;
		var sStateCountry=document.getElementById("txtStateCountry").value;
		var sPinCode=document.getElementById("txtPinCode").value;
		var sTelNo=document.getElementById("txtTelNo").value;
		var sFax=document.getElementById("txtFax").value;
		var sEmail=document.getElementById("txtEmail").value;
		var sOfficerCategory=document.getElementById("ddlofficertype").value;
		var sDematrxUserId=document.getElementById("txtdematrixuserid").value;
		
		var sErrors=false;
		if(sOfficerCategory ==-1 )
		{
			populateErrorTable("Select Officer Category.");
			sErrors =true;
		
		}
		if(!ValidateContols(sNameOfIntermediary))
		{
			populateErrorTable("Fill Valid Name Of Intermediary.");
			sErrors =true;
		}
		if(sNameOfIntermediary == "" )
		{
		
			populateErrorTable("Fill Name Of Intermediary.");
			sErrors =true;
		}
		
		if(!ValidateContols(sSEBIRegNo))
		{
	
			populateErrorTable("Fill Valid SEBI Registration No.");
			sErrors =true;
		}
		if(sSEBIRegNo == "" )
		{
	
			populateErrorTable("Fill SEBI Registration No.");
			sErrors =true;
		}
		
		if(!ValidateContols(sFIUINDId))
		{
			
			populateErrorTable("Fill Valid FIU-IND.");
			sErrors =true;
		}
		if(sFIUINDId == "" )
		{
		
			populateErrorTable("Fill FIU-IND Id.");
			sErrors =true;
		}
		
		if(!ValidateContols(sIntermediaryCategory))
		{
			populateErrorTable("Fill Valid Intermediary Category.");
			sErrors =true;
		}
		if(sIntermediaryCategory == "" )
		{		
			populateErrorTable("Fill Intermediary Category.");
			sErrors =true;
		}
		
		if(!ValidateContols(sPrincipalOffcrName))
		{
			
			populateErrorTable("Fill Valid PMLA Officer Name." );
			sErrors =true;
		}
		if(sPrincipalOffcrName == "" )
		{
			populateErrorTable("Fill PMLA Officer Name.");
			sErrors =true;
		}
		
		if(!ValidateContols(sDesignation))
		{
	 
			populateErrorTable("Fill Valid Principal Officer Designation.");
			sErrors =true;
		}
		if(sDesignation == "" )
		{
			populateErrorTable("Fill Principal Officer Designation.");
			sErrors =true;
		}
		
		if(!ValidateContols(sAddress))
		{
			 
			populateErrorTable("Fill Valid Address.");
			sErrors =true;
		}
		if(sAddress == "")
		{
			populateErrorTable("Fill Address.");
			sErrors =true;
		}
		
		if(!ValidateContols(sStreetRd))
		{
			
			populateErrorTable("Fill Valid Street/Road.");
			sErrors =true;
		}
		if(sStreetRd == "")
		{
		
			populateErrorTable("Fill Street/Road.");
			sErrors =true;
		}
		
		if(!ValidateContols(sLocality))
		{
	
			populateErrorTable("Fill Valid Locality.");
			sErrors =true;
		}
		if(sLocality == "")
		{
			
			populateErrorTable("Fill Locality.");
			sErrors =true;
		}
		
		if(!ValidateContols(sCityTownDist))
		{
			
			populateErrorTable("Fill Valid City/Town,District.");
			sErrors =true;
		}
		if(sCityTownDist == "")
		{
			
			populateErrorTable("Fill City/Town,District.");
			sErrors =true;
		}
		
		if(!ValidateContols(sStateCountry))
		{
			
			populateErrorTable("Fill Valid State,Country.");
			sErrors =true;
		}
		if(sStateCountry == "")
		{
			populateErrorTable("Fill State,Country.");
			sErrors =true;
		}
		
		if(!ValidateContols(sPinCode) || sPinCode.length < 6)
		{
			populateErrorTable("Fill Valid Pin code.");
			sErrors =true;
		}
		if(sPinCode == "")
		{
			populateErrorTable("Fill Pin code.");
			sErrors =true;
		}
		
		if(!ValidateContols(sTelNo))
		{
  			populateErrorTable("Fill Valid Tel (with STD code).");
			sErrors =true;
		}
		if(sTelNo == "")
		{
			
			populateErrorTable("Fill Tel (with STD code).");
			sErrors =true;
		}
		
		if(!ValidateContols(sTelNo))
		{
			populateErrorTable("Fill Valid Fax.");
			sErrors =true;
		}
		if(sFax == "")
		{
			populateErrorTable("Fill Fax.");
			sErrors =true;
		}
		
		if(sEmail == "")
		{
			
			populateErrorTable("Fill Email.");
			sErrors =true;
		}
		if(sDematrxUserId == "")
		{
		    populateErrorTable("Fill Dematrix User Id.");
			sErrors =true;
		}
				
		if(sErrors)
		{
			document.getElementById("errorDialog").style.visibility = "visible" ;	   
					cmd_DisplayErrDialog_onclick();
					window.scrollTo(0, 0);	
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
					
					var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					
					e.onblur = new Function ("ValidateEmailId(document.getElementById('txtEmail'),document.getElementById('txtEmail').value)");
				
				} 
			else if(e.name == "txtTelNo" || e.name == "txtFax")
				{    
					var genericMask  = "\\\\,!#$%^&*\\';:{}<>[]?+()=|\"";            
        			e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');")    
					//e.onkeypress = new Function ("eventHandler('PHONE','')") ;
				}
				     
		}		      
		
			return true ; 
	}

  function NewEntry()
  {
	document.getElementById("txtdematrixuserid").value="";
	document.getElementById("txtNameOfIntermediary").value="";
	document.getElementById("txtAddress").value="";
	document.getElementById("txtDesignation").value="";
	document.getElementById("txtEmail").value="";
	document.getElementById("txtTelNo").value="";
	document.getElementById("txtFax").value="";
	document.getElementById("txtFIUINDId").value="";
	
	document.getElementById("txtIntermediaryCategory").value="";
	document.getElementById("txtLocality").value="";
	document.getElementById("txtPinCode").value="";
	document.getElementById("txtPinCode").value="";
	document.getElementById("txtPrincipalOffcrName").value="";
	document.getElementById("txtSEBIRegNo").value="";
	document.getElementById("txtStateCountry").value="";
	document.getElementById("txtStreetRd").value="";
	document.getElementById("txtCityTownDist").value="";
	document.getElementById("cmdSave").disabled=false;
	document.getElementById("cmdModify").disabled=true;
	document.getElementById("ddlofficertype").value=-1
	document.getElementById("ddlofficertype").focus();
	document.getElementById("lblMessage").innerHTML="";
	document.getElementById("errorDialog").style.visibility ="hidden"; 
	window.scrollTo(0,0);
  }
	
		</script>
</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; POSITION: absolute; TOP: 10px; HEIGHT: 400px">
			<form id="frmPMLADetailsOfPMLAOfficer" method="post" runat="server">
				<h4>Details Of PMLA Officer</h4>
				<asp:label id="lblMessage" runat="server" Font-Bold="True" Width="80%" ForeColor="#3300ff"
					Height="8px"></asp:label>
					
				<div id="Controls" style="FLOAT: left; WIDTH: 49%; TOP: 0px">
				<fieldset> <legend>Officer Details </legend>
					<table width="100%">
						<!--1-->
						<tr>
							<td>Officer Type</td>
							<td><asp:dropdownlist id="ddlofficertype" Runat="server" tabIndex="1">
									<asp:ListItem Value="-1">--Select--</asp:ListItem>
									<asp:ListItem Value="V">Verification Officer</asp:ListItem>
									<asp:ListItem Value="C">Compliance Officer</asp:ListItem>
									<asp:ListItem Value="P">Principal Officer</asp:ListItem>
								</asp:dropdownlist></td>
						</tr>
						<!--2-->
						<tr>
							<td>Name of Intermediary</td>
							<td><INPUT class="InputText" id="txtNameOfIntermediary" style="WIDTH: 283px" tabIndex="2" type="text"
									maxLength="80" size="41" name="txtNameOfIntermediary" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--3-->
						<tr>
							<td>SEBI Registration No.</td>
							<td><INPUT class="InputText" id="txtSEBIRegNo" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="3"
									type="text" maxLength="12" size="24" name="txtSEBIRegNo" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--4-->
						<tr>
							<td>ID alloted by FIU-IND</td>
							<td><INPUT class="InputText" id="txtFIUINDId" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="4"
									type="text" maxLength="10" size="24" name="txtFIUINDId" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--5-->
						<tr>
							<td >Category of Intermediary</td>
							<td><INPUT class="InputText" id="txtIntermediaryCategory" style="HEIGHT: 20px" tabIndex="5"
									type="text" maxLength="1" size="4" name="txtIntermediaryCategory" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--6-->
						<tr>
							<td>
								Name of&nbsp;PMLA Officer</td>
							<td><INPUT class="InputText" id="txtPrincipalOffcrName" style="WIDTH: 283px; HEIGHT: 20px"
									tabIndex="6" type="text" maxLength="80" size="41" name="txtPrincipalOffcrName" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--7-->
						<tr>
							<td>Designation</td>
							<td><INPUT class="InputText" id="txtDesignation" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="7"
									type="text" maxLength="80" size="41" name="txtDesignation" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--8-->
						<tr>
							<td>Address (No.,Building)</td>
							<td><INPUT class="InputText" id="txtAddress" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="8"
									type="text" maxLength="45" size="41" name="txtAddress" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--9-->
						<tr>
							<td>Street/Road</td>
							<td><INPUT class="InputText" id="txtStreetRd" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="9"
									type="text" maxLength="45" size="41" name="txtStreetRd" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--10-->
						<tr>
							<td>Locality</td>
							<td><INPUT class="InputText" id="txtLocality" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="10"
									type="text" maxLength="45" size="41" name="txtLocality" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--11-->
						<tr>
							<td>City/Town District</td>
							<td><INPUT class="InputText" id="txtCityTownDist" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="11"
									type="text" maxLength="45" size="41" name="txtCityTownDist" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--12-->
						<tr>
							<td>State,Country</td>
							<td><INPUT class="InputText" id="txtStateCountry" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="12"
									type="text" maxLength="45" size="41" name="txtStateCountry" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--13-->
						<tr>
							<td>Pin code</td>
							<td><INPUT class="InputText" id="txtPinCode" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="13"
									type="text" maxLength="6" size="24" name="txtPinCode" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--14-->
						<tr>
							<td>Tel (with STD code)</td>
							<td><INPUT class="InputText" id="txtTelNo" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="14"
									type="text" maxLength="30" size="24" name="txtTelNo" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--15-->
						<tr>
							<td>Fax</td>
							<td><INPUT class="InputText" id="txtFax" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="15" type="text"
									maxLength="30" size="24" name="txtFax" runat="server"><FONT color="red">*</FONT></td>
						</tr>
						<!--16-->
						<tr>
							<td>E-mail</td>
							<td><INPUT class="InputText" id="txtEmail" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="16"
									type="text" maxLength="45" size="24" name="txtEmail" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--11-->
						<tr>
							<td>Dematrix user Id</td>
							<td><input class="InputText" id="txtdematrixuserid" type="text" maxLength="8" name="txtdematrixuserid"
									tabIndex="17" runat="server">&nbsp;<FONT color="red">*</FONT></td>
						</tr>
						<!--17-->
						<tr>
							<TD align="right" colSpan="2"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
									onclick="NewEntry();" tabIndex="18" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
									onclick="return ValidateEntry();" tabIndex="19" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" accessKey="m"
									onclick="return ValidateEntry();" tabIndex="20" type="submit" value="Modify" name="cmdModify" runat="server"></TD>
						</tr>
					</table>
					</fieldset>
				</div>
				<div id="grid" style="FLOAT: right; WIDTH: 50%; TOP: 0px">
				<fieldset> <legend>Officers List </legend>
					<table width="100%">
						<tr>
							<td><asp:label id="lblsearchmessage" Width="152px" ForeColor="#ff0066" Runat="server"></asp:label></td>
						</tr>
						<tr>
							<td>
<asp:button id=cmdFirst accessKey={ designtimesp="19042" runat="server" Height="18px" Width="20px" CssClass="InputButton" Text="<<"></asp:button>&nbsp;</SPAN></SPAN><asp:button id="CmdPrev" accessKey="<" runat="server" CssClass="Inputbutton" Width="20px" Height="18px"
									Text="<" CausesValidation="False"></asp:button>&nbsp;Page
								<asp:label id="currentpg" runat="server" Font-Bold="True" Width="21px">1</asp:label>Of 
								&nbsp;
								<asp:label id="TotalPg" runat="server" Font-Bold="True" Width="23px">1</asp:label><asp:button id="cmdNext" accessKey=">" runat="server" CssClass="Inputbutton" Width="20px" Height="18px"
									Text=">" CausesValidation="False"></asp:button>&nbsp; 
<asp:button id=cmdLast accessKey=} designtimesp="19047" runat="server" Height="18px" Width="20px" CssClass="InputButton" Text=">>"></asp:button><INPUT id="HdnSrNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnSrNo"
									runat="server"></td>
						</tr>
						<tr>
							<td><asp:label id="lblTotRecs" runat="server" Font-Bold="True" Width="360px"></asp:label></td>
						</tr>
						<tr>
							<td><asp:xml id="XMlViewPMLADetails" TransformSource="css/DetailsOfPMLAOfficer.xslt" runat="server"></asp:xml></td>
						</tr>
					</table>
						</fieldset>
				</div>
			</form>
			<div id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 18px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 350px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
				runat="server">
				<table id="TblerrorHeader">
					<tr>
						<th>
							<font color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								&nbsp;&nbsp;&nbsp;</font></th>
						<th>
							<A id="DisplayErrDialog" accessKey="V" onclick="return cmd_DisplayErrDialog_onclick()"
								href="#" name="DisplayErrDialog">V </A>
						</th>
					</tr>
					<tr>
						<th>
							<table id="Tblerror" style="DISPLAY: none" runat="server">
							</table>
						</th>
					</tr>
				</table>
			</div>
		</DIV>
	</body>
</HTML>

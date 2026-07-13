<%@ Page language="c#" Codebehind="BankBranchMgmt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.BankBranchMgmt" smartNavigation ="True" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>BankBranchMgmt</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT>
	function cmdClear_onClick()
	{
		document.all("txtBankCode").value="";
		document.all("txtBranchCode").value="";
		document.all("txtBranchName").value="";
		document.all("txtMICR").value=""  
		document.all("txtIFSC").value=""  
	}	
	
	function cmdAddNew_onclick()	
	{
		document.all("cmdAddNew").style.display = "none";
		document.all("cmdDelete").style.display = "none";
		document.all("cmdSave").style.display = "inline";		
		document.all("cmdCancel").style.display="inline";		
		document.all("cmdModify").style.display="none";
			
		document.all("txtAddress1").value  = "";
		document.all("txtAddress2").value = "";
		document.all("txtAddress3").value = ""; 	
		document.all("txtNewBankCode").value  ="" ; 
		document.all("txtNewBranchCode").value  = "" ;
		document.all("hdnBranchCode").value  = "" ;
		document.all("hdnBankCode").value  = "" ;
		
		document.all("txtNewBranchName").value  =""; 
		document.all("txtNewBankName").value  =""; 
		document.all("txtNewPin").value  =""; 
		document.all("txtNSDLFranchiseeRatio").value = "";
		document.all("txtCDSLFranchiseeRatio").value = "";
		document.all("txtGSTINNo").value = "";		
		document.all("txtNewMICR").value = ""; 
		document.all("txtIFSC").value=""  

		document.all("txtAddress1").disabled = false;
		document.all("txtAddress2").disabled = false;
		document.all("txtAddress3").disabled = false; 	
		document.all("txtNewBankCode").disabled = false; ; 
		document.all("txtNewBranchCode").disabled = false; 
		document.all("txtNewBranchName").disabled = false; 
		document.all("txtNewBankName").disabled = false;
		document.all("txtNewPin").disabled = false; 
		document.all("txtNSDLFranchiseeRatio").disabled = false;
		document.all("txtCDSLFranchiseeRatio").disabled = false;
		document.all("txtGSTINNo").disabled = false;
		document.all("txtNewMICR").disabled = false; 
		document.all("txtIFSC").disabled = false; 

		
	}	
	
	function cmdCancel_onclick()
	{	
		document.all("cmdAddNew").style.display = "inline";
		document.all("cmdDelete").style.display = "inline";
		
		document.all("cmdSave").style.display = "none";		
		
		document.all("cmdCancel").style.display="none";		
		document.all("cmdModify").style.display="inline";	
		document.all("cmdUpdate").style.display="none";	
		
		document.all("txtAddress1").disabled   = true ;
		document.all("txtAddress2").disabled   = true ;
		document.all("txtAddress3").disabled   = true ;
		document.all("txtNewBankCode").disabled   = true ;
		document.all("txtNewBranchCode").disabled   = true ;
		document.all("txtNewBranchName").disabled   = true ;
		document.all("txtNewBankName").disabled   = true ;
		document.all("txtNewPin").disabled   = true ;
		document.all("txtNSDLFranchiseeRatio").disabled   = true ;
		document.all("txtCDSLFranchiseeRatio").disabled = true;
		document.all("txtGSTINNo").disabled = true;
		document.all("txtNewMICR").disabled   = true ;
		document.all("txtIFSC").disabled   = true ;
	}
	
	function cmdModify_onclick()
	{
		document.all("cmdAddNew").style.display = "none";
		document.all("cmdDelete").style.display = "none";
		document.all("cmdSave").style.display = "none";		
		document.all("cmdUpdate").style.display="inline";		
		document.all("cmdCancel").style.display="inline";		
		document.all("cmdModify").style.display="none";	
		
		document.all("txtAddress1").disabled   = false ;
		document.all("txtAddress2").disabled   = false ;
		document.all("txtAddress3").disabled   = false ;		
		
		document.all("txtNewBankCode").disabled = false ;			
		document.all("txtNewBranchCode").disabled   = false ;		
		document.all("txtNewBankCode").readOnly = true ;		
		document.all("txtNewBranchCode").readOnly   = true ;
		
		document.all("txtNewBranchName").disabled   = false ;
		document.all("txtNewBankName").disabled   = false ;
		document.all("txtNewPin").disabled   = false ;
		document.all("txtNSDLFranchiseeRatio").disabled   = false ;
		document.all("txtCDSLFranchiseeRatio").disabled = false;
		document.all("txtGSTINNo").disabled = false;
		document.all("txtNewMICR").disabled   = false ;
		document.all("txtIFSC").disabled   = false ;
		
	}
	
function cmdFilterpnlToggle_onclick()
	{
	var pnlsrchRslt  = document.all("pnlSearchResult") ; 
	var pnlFltr  = document.all("pnlFilter") ;
	if(pnlFltr.style.display == "inline" )	
	 {	
		//pnlsrchRslt.style.display  = "none";
		pnlFltr.style.display = "none";					
	 }
	 else 
	 {
		//pnlsrchRslt.style.display  = "inline";
		pnlFltr.style.display = "inline";					
	 }
	}
function body_onload()
{	
	addhandlers(document.all("pnlNewBranch").all);
	InitializeMenuArea();
}
	
function addhandlers(f)
{	

	for(var i = 0; i < f.length; i++)
	{	
	var e = f[i];             
	// check for input control 
	if(e.tagName.toUpperCase() != "INPUT")
	{
	continue;
	}        

	// numbers         
	else if (e.name == "txtNewPin")
	{        
		e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		continue;
	}   
	//quantity 
	else if (e.name == "txtNSDLFranchiseeRatio" || e.name == "txtCDSLFranchiseeRatio")
	{        
		e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
		continue;
	}   
	
	// address		
	else if (e.name == "txtAddress1" || 		  
		e.name == "txtAddress2" || 
		e.name == "txtAddress3"  			
		)
	{
			var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');") ;
			continue;
	}
	    //GSTIN Added by Kajal
	else if (e.name == "txtGSTINNo")
	{
	    e.onkeypress = new Function("eventHandler('GSTIN','" + genericMask + "');");
	    continue;
	}

	else
	{
	    /*		
        txtNewBankCode
        txtNewBranchCode
        txtNewBranchName
        txtNewBankName		
        txtNewMICR	
        */
	    var genericMask = "!@#$%^&*_\\'{}<>?+=|/\"";
	    e.onkeypress = new Function("eventHandler('STRING2','" + genericMask + "');");
	    continue;
	}
	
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
	document.all("s1").innerText="Hide Errors";
	}
}		

function ValidateInputForm()
{
var sErrors=""; 
//if(document.all("txtNewMICR").value.length==0)
//	sErrors = sErrors + "Enter MICR";

if(document.all("txtNewBankCode").value.length==0)
	sErrors = sErrors + "<BR> Enter Bank Code";

if(document.all("txtNewBranchCode").value.length==0)
	sErrors = sErrors + "<BR> Enter Branch Code";

if(document.all("txtNewBranchName").value.length==0)
	sErrors = sErrors + "<BR>" + "Enter Branch Name";

if(document.all("txtAddress1").value.length==0)
	sErrors = sErrors +"<BR>" + "Enter Address1";
	
if(document.all("txtNewPin").value.length==0)
    sErrors = sErrors + "<BR>" + "PIN required";

if (document.all("txtGSTINNo").value.length != 0) {
    if (document.all("txtGSTINNo").value.length < 15)
        sErrors = sErrors + "<BR>" + "GSTIN No must be of 15 digit";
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

		</SCRIPT>
        <style type="text/css">
            .auto-style1 {
                height: 21px;
            }
            .auto-style2 {
                height: 23px;
            }
            .auto-style3 {
                height: 11px;
            }
        </style>
</HEAD>
	<body onload="body_onload()" MS_POSITIONING="GridLayout">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px"
			DESIGNTIMEDRAGDROP="1141">
			<form id="BankBranchMgmt" method="post" runat="server">
				<TABLE id="pnlSeek" style="Z-INDEX: 102; LEFT: 7px; WIDTH: 100%; POSITION: absolute; TOP: 6px"
					cellSpacing="0" cellPadding="0" width="322" border="0">
					<TR>
						<TD colSpan="3"><FONT color="#3366ff"><STRONG><span id="lblTitle"> Bank Branch&nbsp;Master </span>
								</STRONG></FONT>
						</TD>
					</TR>
					<TR>
						<TD colSpan="3"><INPUT class="inputButton" id="cmdFilterpnlToggle" style="WIDTH: 20px; HEIGHT: 19px" onclick="cmdFilterpnlToggle_onclick()"
								type="button" value="+">
							<asp:label id="lblMessage" runat="server" ForeColor="Black" Width="80%"></asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="3">
							<TABLE id="pnlFilter" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="1" cellPadding="0" width="100%" border="0" name="pnlFilter">
								<TR>
									<TD></TD>
									<TD>Bank code</TD>
									<TD><INPUT class="inputText" id="txtBankCode" style="HEIGHT: 20px" type="text" maxLength="6"
											runat="server"></TD>
									<TD>Branch Name</TD>
									<TD><INPUT class="inputText" id="txtBranchName" style="HEIGHT: 20px" type="text" maxLength="36"
											runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>Branch code
									</TD>
									<TD><INPUT class="inputText" id="txtBranchCode" style="HEIGHT: 20px" type="text" maxLength="6"
											runat="server"></TD>
									<TD>MICR</TD>
									<TD><INPUT class="inputText" id="txtMICR" style="HEIGHT: 20px" type="text" maxLength="9" name="Text1"
											runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
									<TD align="right"><INPUT class="inputText" id="hdnCurrentpg" style="WIDTH: 43px; HEIGHT: 17px" type="hidden"
											size="1" name="hdnCurrentpg" runat="server"> <INPUT id="hdnBranchCode" style="WIDTH: 20px; HEIGHT: 20px" type="hidden"   runat="server">
											<INPUT id="hdnBankCode" style="WIDTH: 20px; HEIGHT: 20px" type="hidden"  runat="server" NAME="hdnBankCode">
										<INPUT id="hdnLastPage" style="WIDTH: 20px; HEIGHT: 20px" type="hidden" size="1" name="hdnLastPage"
											runat="server"></TD>
									<TD></TD>
									<TD align="right"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="button"
											value="Search" name="cmdSearch" runat="server" accessKey="E" tabIndex="0"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											type="button" value="Clear" name="cmdClear" onclick="cmdClear_onClick()"></TD>
								</TR>
							</TABLE>
							&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<TD vAlign="top" align="left">
							<TABLE id="pnlSearchResult" style="WIDTH: 100%; HEIGHT: 50px" borderColor="#000303" cellSpacing="0"
								cellPadding="0" width="354" align="center" border="0" name="pnlSearchResult">
								<TR>
									<TD colSpan="3"><asp:button id="cmdFirst" runat="server" Width="20px" Height="20px" Text="<<" CssClass="inputButton"
											accessKey="["></asp:button>&nbsp;
										<asp:button id="cmdprev" runat="server" Width="20px" Height="20px" Text="<" CssClass="inputButton"
											accessKey="<"></asp:button>&nbsp;
										<asp:label id="lblPage" runat="server" Width="112px"></asp:label>&nbsp;
										<asp:button id="cmdnext" runat="server" Width="20px" Height="20px" Text=">" CssClass="inputButton"
											accessKey=">"></asp:button>&nbsp;
										<asp:button id="cmdLast" runat="server" Width="20px" Height="20px" Text=">>" CssClass="inputButton"
											accessKey="]"></asp:button>
										<asp:label id="lblTotalRecords" runat="server" Width="176px"></asp:label>&nbsp;
										<asp:xml id="XmlBranchSearchResult" runat="server" TransformSource="css/BankBranchSearch.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="left" colSpan="3">
							<TABLE id="pnlNewBranch" style="WIDTH: 100%; HEIGHT: 218px" cellSpacing="0" cellPadding="0"
								width="368" border="0">
								<TR>
									<TD>MICR
									</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtNewMICR" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text"
											maxLength="9" name="Text1" runat="server">&nbsp;</TD>
								</TR>
								<TR>
									<TD>Bank&nbsp;Code&nbsp;&nbsp;</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtNewBankCode" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text" maxLength="6" name="Text2" runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD>Bank Name
									</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtNewBankName" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text" maxLength="36" runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD>Branch Code</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtNewBranchCode" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text" maxLength="6" name="txtNewBranchCode" runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD>Branch Name</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtNewBranchName" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text" maxLength="36" name="Text4" runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD>Address 1</TD>
									<TD style="COLOR: red"><INPUT class="inputText" id="txtAddress1" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text"
											maxLength="36" name="Text5" runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 22px">Address 2</TD>
									<TD style="HEIGHT: 22px"><INPUT class="inputText" id="txtAddress2" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text"
											maxLength="36" name="Text6" runat="server"></TD>
								</TR>
								<TR>
									<TD class="auto-style1">Address 3</TD>
									<TD class="auto-style1"><INPUT class="inputText" id="txtAddress3" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text"
											maxLength="36" name="Text7" runat="server"></TD>
								</TR>
								<TR>
									<TD class="auto-style3">Pin
									</TD>
									<TD style="COLOR: red" class="auto-style3"><INPUT class="inputText" id="txtNewPin" style="WIDTH: 190px; HEIGHT: 20px" disabled type="text"
											maxLength="6" name="Text8" runat="server">&nbsp;*</TD>
								</TR>
								<TR>
									<TD class="auto-style2">IFSC</TD>
									<TD style="COLOR: red" class="auto-style2"><INPUT class="inputText" id="txtIFSC" style="WIDTH: 150px; HEIGHT: 20px" disabled type="text"
											maxLength="15" size="13" name="txtIFSC" runat="server"></TD>
								</TR>
                                 <!-- Added Kajal -->
                                	<TR>
									<TD>GSTIN No</TD>
									<TD><INPUT class="InputText" id="txtGSTINNo" style="WIDTH: 150px; HEIGHT: 20px"
											disabled type="text" maxLength="15" name="txtGSTINNo" runat="server"></TD>
								</TR>
                                <!--END-->
								<TR>
									<TD colSpan="2">NSDL Franchisee 
										Ratio&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT class="inputText" id="txtNSDLFranchiseeRatio" style="WIDTH: 72px; HEIGHT: 19px"
											disabled type="text" maxLength="5" size="6" name="txtNSDLFranchiseeRatio" runat="server"></TD>
								</TR>
								<TR>
									<TD colSpan="2">CDSL Franchisee 
										Ratio&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
										<INPUT class="InputText" id="txtCDSLFranchiseeRatio" style="WIDTH: 72px; HEIGHT: 20px"
											disabled type="text" maxLength="5" size="6" name="txtCDSLFranchiseeRatio" runat="server"></TD>
								</TR>                               
								<TR>
									<TD colSpan="2" align="left"><INPUT class="inputButton" id="cmdDelete" style="WIDTH: 90px" type="button" value="Delete"
											name="Button3" runat="server" accessKey="D">&nbsp;<INPUT class="inputButton" id="cmdModify" style="WIDTH: 90px" onclick="cmdModify_onclick()"
											type="button" size="90" value="Modify" name="cmdModify" runat="server" accessKey="M">&nbsp;<INPUT class="inputButton" id="cmdAddNew" style="WIDTH: 90px" onclick="cmdAddNew_onclick()"
											type="button" size="90" value="New" name="cmdAddNew" runat="server" accessKey="N">
										<INPUT class="inputButton" id="cmdSave" style="DISPLAY: none; WIDTH: 90px" onclick="return ValidateInputForm();"
											type="submit" size="90" value="Save" name="cmdSave" runat="server" accessKey="S">
										<INPUT class="inputButton" id="cmdCancel" style="DISPLAY: none; WIDTH: 90px" onclick="cmdCancel_onclick()"
											type="button" size="90" value="Cancel" name="Button3" runat="server" accessKey="X">
										<INPUT class="inputButton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 90px" onclick="return ValidateInputForm();"
											type="submit" size="90" value="Update" name="cmdUpdate" runat="server" accessKey="U"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 100; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 101; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</body>
</HTML>

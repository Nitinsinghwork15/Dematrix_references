<%@ Page language="c#" Codebehind="View_Signature.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_Signature" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_Signature</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/IndividualAccnt.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>
	var gAcctId ="";
	var gClientId = ""; 
	
	function getSignatureClientId()
	{
		return document.all("hdnClientId").value;
		//alert(document.all("hdnClientId").value)
		//return document.all("txtSearchClientId").value;
	}
		
	function cmdClear_onclick()
	{
		document.all("txtSearchAcctId").value  = "";
		document.all("txtSearchClientId").value =  "";
		document.all("txtSearchShortName").value = "";
		document.all("txtSearchFirstHolderName").value =  "";
		document.all("hdnAccountTypeChecks").value = "" ;			
		document.getElementById("lstBeneficiaryStatus").selectedIndex = 0;
	}
	function getClientSignature(AcctId,ClientId)
	{
		try{
				gAcctId =AcctId;
				gClientId = ClientId;
						
				if(AcctId=='' && ClientId=='')
				{
					alert('Either account id or client id is missing');
					return ;
				}
					document.all("hdnClientId").value=ClientId;
					//document.all("frmClientSignature").src="ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
					//document.all("frmClientSignature").src="../NSDL/ViewScannedSignature.aspx?reqId=VIEW&SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId;	
					document.all("frmClientSignature").src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;		
			}
			catch(e){
			alert('Error in getClientSignature: '+ e)}
		}
	function getPOASignature(AcctId,ClientId)
	{	
	try{	
			if(AcctId=='' && ClientId=='')
			{			
				alert('Either account id or client id is missing');
				return ;
			}
			document.all("hdnClientId").value=ClientId;		
			//document.all("frmPOASignature").src="../NSDL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
			document.all("frmPOASignature").src="../NSDL/SignatureMPOA.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;
		}
		catch(e){
			alert('Error in getPOASignature: '+ e)}
	}
		
	function cmdAdvView_onclick()
	{
	try{
			var oArg = new Object();
			
			var reqId="VIEW";
			var SIGTYPE="";
			var AcctId=gAcctId;
			var ClientId = gClientId
			//alert("clientId: "+gClientId);
			var optSignClient = document.all("optSignClient");		
			var optSignPoa = document.all("optSignPoa");				
			if(optSignClient.checked)	
				SIGTYPE="CLIENT";
			else 	
				SIGTYPE="POA";
			

			//var retVal = window.showModalDialog("signature.aspx",oArg);		
			
			var retVal = window.showModalDialog("../NSDL/ViewScannedSignature.aspx?reqId=VIEW&SIGTYPE=CLIENT&ACCT_ID="+AcctId +"&ClientId=" + ClientId);		
		}
		catch(e){
			alert('Error in cmdAdvView_onclick: '+ e)}
	}
	function cmdAdvanceView_onclick()
	{
		try{
		var oArg = new Object();
		oArg.AcctId = gAcctId;
		oArg.ClientId = gClientId;
		var optSignClient = document.all("optSignClient");		
		var optSignPoa = document.all("optSignPoa");				
		if(optSignClient.checked)	
			oArg.SigType="CLIENT";
		else 	
			oArg.SigType="POA";
			
		oArg.Command = "VIEW";		
		var retVal = window.showModalDialog("signature.aspx",oArg);	
		}
		catch(e){
			alert('Error in cmdAdvanceView_onclick: '+ e)}			
	}	
	function showSignature(sigType)
	{
	try{
			if(sigType == "POA")
			{
			document.all("rowPOASign").style.display = "inline"		
			document.all("rowClientSign").style.display = "none"
			}
			else
			{
			document.all("rowPOASign").style.display = "none"				
			document.all("rowClientSign").style.display = "inline"
			}
		}
		catch(e){
			alert('Error in showSignature: '+ e)}	
	}


function cmdSearchClient_Onclick()
{
	try{
		var retVal; 
		//document.all("cmdSearchCMBPId").disabled=false;
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if(retVal == null)
		{
			return;
		}	
		document.all("txtSearchClientId").value=retVal.ClientId;
		document.all("txtSearchFirstHolderName").value=retVal.FirstHolderName;					
		document.all("txtSearchShortName").value=retVal.ShortName;	
	}	
	catch(e){
			alert('Error in cmdSearchClient_Onclick: '+ e)}				
}
function body_onLoad()
{	
	try
	{
		document.all("cmdAdvView").style.display = "none";
		document.all("cmdAdvanceView").style.display = "none";
		
		if(document.all("optSignClient").checked==true)
			showSignature(document.all("optSignClient").value);
		
		if(document.all("optSignPoa").checked==true)
			showSignature(document.all("optSignPoa").value);
	}
	catch(e){
			alert('Error in body_onLoad: '+ e)}	
	
}
function addhandlers(f)
{  
    for(var i = 0; i < f.length; i++)
    {
         var e = f[i];      
         if(e.tagName.toUpperCase() != "INPUT")
         {
			continue;
         }
         switch(e.name)
         {			
			case "txtSearchAcctId" :			 				 				
			case "txtSearchClientId" :			 				 
				 e.onkeypress = new Function ("eventHandler('NUMBER_FILTER','.');") ;											 
				break; 
			case "txtSearchShortName" : 
			case "txtSearchFirstHolderName" : 
			
				var genericMask  = "!@#$%^&_\\'{}\\\\<>+=|\"";            
				e.onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');") ;							
				break;			
															
			default:
			{	
				var genericMask  = "!@#$%^&*_\\'{}<>?+=|/\"";            
				e.onkeypress = new Function ("eventHandler('FILTER','"+genericMask +"');") ;							
				break;			         
			}
         }          
      }              
	return true ;      
}
		</script>
</HEAD>
<body onload=InitializeMenuArea();addhandlers(document.all);body_onLoad();>
<DIV 
style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
<form id=View_Signature method=post runat="server">
<TABLE id=MainPanel cellSpacing=0 cellPadding=0 width="100%" border=0>
  <TR>
    <TD vAlign=top width="50%">
      <table width="95%">
        <TR>
          <TD><asp:label id=lblTitle runat="server" Height="20px" Font-Size="X-Small" Font-Bold="True">View Signature</asp:label></TD></TR>
        <TR>
          <TD><asp:label id=lblMessage runat="server" ForeColor="Red"></asp:label></TD></TR>
        <TR>
          <TD align=right><INPUT class=InputButton id=cmdAdvView style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px" onclick=cmdAdvView_onclick(); type=button value="Adv View" name=cmdAdvView><INPUT class=InputButton id=cmdAdvanceView style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px" onclick=cmdAdvanceView_onclick(); type=button value="Advanced View" name=cmdAdvanceView></TD></TR>
        <tr id=rowClientSign>
          <td width="100%"><iframe id=frmClientSignature 
            style="WIDTH: 100%; HEIGHT: 330px" width="100%" 
            ></iframe></td></tr>
        <tr id=rowPOASign style="DISPLAY: none">
          <td><iframe id=frmPOASignature 
            style="WIDTH: 100%; HEIGHT: 330px" width="100%" 
            ></iframe></td></tr>
        <tr>
          <td>Signature Type : <INPUT id=optSignClient 
            onclick=showSignature(this.value); type=radio CHECKED value=Client 
            name=optSign runat="server">&nbsp;Client&nbsp; 
            <INPUT id=optSignPoa onclick=showSignature(this.value); type=radio 
            value=POA name=optSign runat="server">&nbsp;POA 
          </td></tr></table></TD>
    <TD vAlign=top>
      <TABLE id=Table2 
      style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-BOTTOM: lightsteelblue 1px solid" 
      width="100%" border=0>
        <TR>
          <TD>Account Id</TD>
          <TD><asp:textbox id=txtSearchAcctId runat="server" Height="20px" Width="100px" CssClass="InputText" MaxLength="14"></asp:textbox></TD>
          <TD>Client Id</TD>
          <TD><asp:textbox id=txtSearchClientId runat="server" Height="20px" Width="100px" CssClass="InputText" MaxLength="8"></asp:textbox>&nbsp; 
<INPUT class=InputButton id=cmdSearchClient style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchClient_Onclick(); type=button value=...></TD></TR>
        <TR>
          <TD>Short Name</TD>
          <TD><asp:textbox id=txtSearchShortName runat="server" Height="20px" Width="130px" CssClass="InputText" MaxLength="10"></asp:textbox></TD>
          <TD>Name</TD>
          <TD><asp:textbox id=txtSearchFirstHolderName runat="server" Height="20px" Width="151px" CssClass="InputText" MaxLength="20"></asp:textbox>&nbsp;&nbsp; 
            <INPUT id=hdnAccountTypeChecks style="WIDTH: 23px" type=hidden 
            size=1 name=hdnAccountTypeChecks 
            runat="server"><INPUT id=hdnClientId 
            style="DISPLAY: none; WIDTH: 10px; HEIGHT: 19px" type=text size=1 
            name=hdnClientId runat="server"></TD></TR>
        <TR>
          <TD>Status</TD>
          <TD><asp:dropdownlist id=lstBeneficiaryStatus runat="server" Width="129px" DataSource="<%# oDVBenificiaryStatus %>">
										</asp:dropdownlist></TD>
          <TD></TD>
          <TD align=right><INPUT class=inputbutton id=cmdSearch style="WIDTH: 90px; HEIGHT: 20px" accessKey=e type=submit value=Search name=cmdSearch runat="server">&nbsp; 
<INPUT class=inputButton id=cmdClear style="WIDTH: 85px; HEIGHT: 20px" accessKey=c onclick=cmdClear_onclick() type=button value=Clear name=cmdClear Height="20px" Width="90px" CssClass="inputButton" Text="Clear"></TD></TR>
        <TR>
          <TD colSpan=4><asp:checkboxlist id=chkLstAcctType runat="server" Width="100%" RepeatDirection="Horizontal" RepeatColumns="3"></asp:checkboxlist>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
          </TD></TR></TABLE>
      <TABLE id=Table1 
      style="BORDER-RIGHT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 100%; BORDER-BOTTOM: lightsteelblue 1px solid" 
      border=1>
        <TR>
          <TD vAlign=top colSpan=4><asp:button id=cmdFirst accessKey=[ runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<<"></asp:button><asp:button id=cmdPrev accessKey=, runat="server" Height="20px" Width="20px" CssClass="InputButton" Text="<"></asp:button>&nbsp;page&nbsp; 
<asp:label id=currentpg runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
            of&nbsp; <asp:label id=TotalPg runat="server" Width="19px">1</asp:label>&nbsp;&nbsp; 
<asp:button id=cmdNext accessKey=. runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">"></asp:button><asp:button id=cmdLast accessKey=] runat="server" Height="20px" Width="20px" CssClass="InputButton" Text=">>"></asp:button></TD></TR>
        <TR>
          <TD colSpan=4><asp:xml id=XmlBoClientLookup runat="server" TransformSource="css/View_signature.xslt"></asp:xml></TD></TR></TABLE></TD></TR></TABLE></form></DIV>
	</body>
</HTML>

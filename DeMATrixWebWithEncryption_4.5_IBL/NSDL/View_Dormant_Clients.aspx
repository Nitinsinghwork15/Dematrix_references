<%@ Page language="c#" Codebehind="View_Dormant_Clients.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.View_Dormant_Clients" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>View_Dormant_Clients</title>
<meta content="Microsoft Visual Studio .NET 7.1" name=GENERATOR>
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
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("../NSDL/FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		
		function changeDormancyStatus(flag,sClientId,chkStatus)
		{
			var ActivatedClients='';
			var DeActivatedClients='';
			ActivatedClients = document.all("hdnActivaed").value;
			DeActivatedClients = document.all("hdnDeActivaed").value;
			if (chkStatus.checked==true)
			{
				document.all("cmdSave").disabled=false;
			}
			else
			{
				document.all("cmdSave").disabled=true;
			}
			
			if(flag=="Deactivate")
			{
				
				ActivatedClients = ActivatedClients.replace(sClientId + ',','')
				DeActivatedClients=DeActivatedClients+sClientId+',';
			}
			else
			{
				DeActivatedClients = DeActivatedClients.replace(sClientId + ',','')
				ActivatedClients=ActivatedClients+ sClientId+',';	
				document.all("cmdSave").value="Activate";
				
			}
			document.all("hdnActivaed").value=ActivatedClients;
			document.all("hdnDeActivaed").value=DeActivatedClients;
						
		}
		
		function cmdClose_onclick()
		{
		 document.all("txtFromClientId").value="";
		 document.all("txtToClientId").value="";		
		 document.all("txtToDate").value="dd/mm/yyyy";	
		 document.all("txtFromDate").value="dd/mm/yyyy";	 
		 document.all("txtBranch").value="";	 
		 document.all("txtAccBillAmt").value="";	 
		}
		
		function body_Onload()
		{			
			var windowName = window.name;
				if(windowName != "HoldingWindow") 
				InitializeMenuArea();	
				addhandlers(document.all);				
				document.all("hdnActivaed").value="";
			document.all("hdnDeActivaed").value="";
			document.all("hdnActivaed").style.display="none";
		}
		
			function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtFromClientId" || e.name == "txtToClientId" || e.name == "txtBranch" ||e.name == "txtAccBillAmt")
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }

        else if (e.name == "txtFromDate" ||
				 e.name == "txtToDate")
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}         
			
		}      
		 return true ;
	}
	
	function CmdSearch()
        {
      		var StartDate = trim(document.all("txtFromDate").value) ;
			var EndDate = trim(document.all("txtToDate").value);
			 
			var Errors ="";
	
			if(!ValidateDate(StartDate))
			{
				Errors = Errors + " Invalid  From Date.";
			//	document.all("txtFromDate").value="dd/mm/yyyy";
			}

			if(EndDate != 'dd/mm/yyyy') 
			{			
				if(!ValidateDate(EndDate))
				{
					Errors = Errors + " Invalid  To Date.";
				//	document.all("txtToDate").value="dd/mm/yyyy";			
				}
				else
				{
					if(EndDate != 'dd/mm/yyyy' && StartDate != 'dd/mm/yyyy') 
					{
						if(!compareDates(StartDate,EndDate))
							Errors = Errors + "From Date is greater than To Date.";	
					}		
				}
			}
			if(Errors != "")
			{
				alert(Errors);
				Errors="";
				return false;
			}
			else
			{
				Errors="";
				return true;
			}
	    }
		</script>
</HEAD>
<body onload=body_Onload()>
<DIV 
style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
<form id=Form1 method=post runat="server">
<table width="100%">
  <TR>
    <TD><asp:label id=lblTitle runat="server" CssClass="pageTitle" Height="20px" Width="328px" Font-Size="X-Small" Font-Bold="True">Dormant Client Details</asp:label></TD></TR>
  <TR>
    <TD><asp:label id=lblMessage runat="server" CssClass="clsMsg" ForeColor="Red" WIDTH="526px"></asp:label></TD></TR></table>
<TABLE id=MainPanel cellSpacing=1 cellPadding=1 width="100%" border=0>
  <tr>
    <td>
      <TABLE 
      style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; WIDTH: 552px; BORDER-BOTTOM: white 1px solid; HEIGHT: 74px" 
      width=552>
        <TBODY>
        <tr>
          <td style="WIDTH: 148px">Client Id From</td>
          <TD style="WIDTH: 209px" height=10><INPUT 
            class=inputtext id=txtFromClientId style="WIDTH: 61px; HEIGHT: 20px" 
            type=text maxLength=8 
            onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId');" 
            size=10 name=txtFromClientId 
            runat="server" tabIndex=1>&nbsp;&nbsp;<BUTTON class=InputButton id=cmdClientID 
            style="WIDTH: 20px; HEIGHT: 20px" 
            onclick=cmdSearchClientID_Onclick(); name=cmd type=button 
             runat="server" value="..." tabIndex=2>...</BUTTON>&nbsp;To 
            <INPUT class=inputtext id=txtToClientId 
            style="WIDTH: 61px; HEIGHT: 20px" type=text maxLength=8 size=5 
            name=txtToClientId runat="server" tabIndex=3>&nbsp;<BUTTON 
            class=InputButton id=cmdClientIDTo style="WIDTH: 20px; HEIGHT: 20px" 
            onclick=cmdSearchClientIDTo_Onclick(); name=cmd type=button 
             runat="server" value="..." tabIndex=4>...</BUTTON> </TD>
          <td style="WIDTH: 55px">Branch&nbsp;</td>
          <td><INPUT class=InputText id=txtBranch 
            style="WIDTH: 88px; HEIGHT: 20px" tabIndex=5 type=text maxLength=6 
            size=9 name=txtBranch runat="server" 
            Height="20px" WIDTH="80px">&nbsp;<INPUT class=inputbutton id=cmdSearchBranch style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchBranch_onclick(); tabIndex=6 type=button value=...></td></td></tr>
        <tr>
          <td style="WIDTH: 148px; HEIGHT: 18px">Period 
            From</td>
          <td style="WIDTH: 209px; HEIGHT: 18px"><INPUT 
            class=InputText id=txtFromDate style="WIDTH: 80px; HEIGHT: 20px" 
            tabIndex=7 type=text maxLength=10 size=8 value="dd/mm/yyyy" 
            name=txtFromDate runat="server"> &nbsp;&nbsp;To 
            <INPUT class=InputText id=txtToDate 
            style="WIDTH: 80px; HEIGHT: 20px" tabIndex=8 type=text maxLength=10 
            size=8 value="dd/mm/yyyy" name=txtToDate 
            runat="server"></td>
          <td style="WIDTH: 55px; HEIGHT: 18px">Status</td>
          <td style="HEIGHT: 18px"><asp:dropdownlist id=lstStatus tabIndex=9 runat="server" Height="24px" Width="104px">
<asp:ListItem Value="ALL" Selected="True">ALL</asp:ListItem>
<asp:ListItem Value="A">Activated</asp:ListItem>
<asp:ListItem Value="D">Deactivated</asp:ListItem>
							</asp:dropdownlist></td></tr>
        <tr>
          <td style="WIDTH: 148px">Accumulated Bill 
          Amount</td>
          <td style="WIDTH: 209px"><INPUT class=InputText 
            id=txtAccBillAmt style="WIDTH: 80px; HEIGHT: 20px" tabIndex=10 
            type=text maxLength=10 size=8 name=txtAccBillAmt 
            runat="server"><INPUT id=hdnActivaed style="WIDTH: 16px; HEIGHT: 19px" 
            type=hidden size=1 runat="server"><INPUT 
            id=hdnDeActivaed style="WIDTH: 16px; HEIGHT: 19px" type=hidden 
            size=1 name=hdnDeActivaed runat="server"></td>
          <TD align=right colSpan=2>&nbsp;&nbsp;&nbsp;<INPUT class=Inputbutton id=cmdSearch onclick="CmdSearch();" style="WIDTH: 80px; HEIGHT: 20px" accessKey=e tabIndex=11 type=submit value=Search name=cmdSearch runat="server">&nbsp;&nbsp;<INPUT class=Inputbutton id=cmdClear style="WIDTH: 80px; HEIGHT: 20px" accessKey=C onclick="return cmdClose_onclick();" tabIndex=12 type=submit value=Clear name=cmdClose runat="server"></TD></tr></TABLE></TD>
  <TR>
    <TD></TD></TR>
  <tr>
    <td align=right>
      <TABLE width="100%">
        <TR>
          <TD><asp:button id=cmdFirst accessKey=[ runat="server" CssClass="InputButton" Height="20px" Width="20px" Text="<<" tabIndex=13></asp:button>&nbsp; 
<asp:button id=cmdPrev accessKey=, runat="server" CssClass="InputButton" Height="20px" Width="20px" Text="<" tabIndex=14></asp:button>&nbsp;Page 
<asp:label id=currentpg runat="server" Width="16px">1</asp:label>&nbsp;of&nbsp; 
<asp:label id=TotalPg runat="server" Width="19px">1</asp:label><asp:button id=cmdNext accessKey=. runat="server" CssClass="InputButton" Height="20px" Width="20px" Text=">" tabIndex=15></asp:button>&nbsp; 
<asp:button id=cmdLast accessKey=] runat="server" CssClass="InputButton" Height="20px" Width="20px" Text=">>" tabIndex=16></asp:button>&nbsp;</TD></TR>
        <TR>
          <TD>
            <DIV id=divResult 
            style="OVERFLOW: auto; WIDTH: 880px; HEIGHT: 200px" 
            ><asp:xml id=XmlViewDormantClient runat="server" TransformSource="css/Update_Dormant_Client.xslt"></asp:xml></DIV></TD></TR></TABLE><INPUT class=Inputbutton id=cmdSave style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey=s onclick="return cmdClose_onclick();" tabIndex=17 type=submit value=Activate name=cmdSave runat="server"> 
    </td></tr></TBODY></TABLE>
<TABLE>
  <tr>
    <td></td></tr></TABLE></TABLE></form></DIV>
	</body>
</HTML>

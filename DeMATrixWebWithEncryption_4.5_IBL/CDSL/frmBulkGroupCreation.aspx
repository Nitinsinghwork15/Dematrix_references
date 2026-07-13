<%@ Page language="c#" Codebehind="frmBulkGroupCreation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmBulkGroupCreation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BulkGroupCreation</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../CDSL/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<script>		
	function addhandlers(f)
	{		
      for(var i = 0; i < f.length; i++)
      {
        var e = f[i];        
		if (e.name == "txtClientId" || e.name == "txtGroupId" )
		{
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
		}
		if (e.name == "txtClientName" || e.name == "txtGroupDesc" )
		{
			var genericMask  = "";
			if( e.name == "txtGroupDesc" )
				genericMask  = "~():!@#$%^&*\\'{}\\\\<>[]?+=|\"";            
			else
				genericMask  = "~():!@#$%^&*_\\'{}\\\\<>[]?+=|\"";            
				
			e.onkeypress = new Function ("eventHandler('STRING','"+genericMask +"');") ;										
			
		}			
		else if (e.name == "txtActivationDateFrom" || e.name == "txtActivationDateTo")
		{ 			
			e.onkeydown = new Function("date_onkeydown();");			
		}   
	  }      
	  return true ;
	}
	
	function cmdSearchGroups_onclick() 
	{		
		var oArg = null;
		var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
		if (retVal != null)
		{						
			document.getElementById("txtGroupDesc").value   = retVal.GroupName;		
			document.getElementById("txtGroupId").value		= retVal.GroupId ;					
		}	
    }
	function cmdSearchClients_OnClick()
	{ 
		var oArg = new Object();
		oArg.AcctType = "All" ;
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);;
			document.all("txtClientName").value=retVal.FirstHolderName;
		}
		
	} 
	function ClearDetails()
	{
		document.getElementById("lblMessage").innerText="";
		document.all("txtClientId").value="";
		document.all("txtClientName").value="";
		document.all("txtGroupId").value="";
		document.all("txtGroupDesc").value="";
		document.all("txtActivationDateFrom").value="dd/mm/yyyy";
		document.all("txtActivationDateTo").value="dd/mm/yyyy";
		document.all("chkIncludePAN").checked = false;
		document.all("lstGroupType").value = "N";
	}
	
	function ValidateEntry()
	{
		
		var sRetValue = true 
		var FromDate = document.all("txtActivationDateFrom").value ;
		var ToDate  = document.all("txtActivationDateTo").value ;
		var sError="" ;
	
		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid serach filter Activation From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid serach filter Activation To Date";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"Activation To date must be greater than From Date";
			
			}
		}
		if(document.all("txtClientId").value != "")
		{
			if(document.all("txtClientId").value.length < 8)
			{
				sError = sError +"Enter valid Client Id";			
			}
		}			
		if(sError.length!=0)
		{
			alert(sError);
			return false;
		}
		else
		{
			return true;
		}	
	}

	function SaveOnClick(OpMode)
	{		
		var chkFlag = 0;
		for(var i = 0; i < document.getElementsByName("chkClients").length; i++)
		{
			if(document.getElementsByName("chkClients").item(i).checked)
			{
				chkFlag = 1;
				break;
			}
		}		
		if(chkFlag == 0)
		{
			if(OpMode == "M")
				alert("Select Client(s) to be create group.");
			else
				alert("Select Client(s) to be UnMapped from group.");
				
			return false;	
		}
		else
		{				
			if(OpMode != "M")
			{
				var bVal = confirm("Do you want to unmap selected Client(s) from group");	
				if(!bVal)		
				{
					return false;
				}
			}	
			return true; 
		}
	}
	
	function SelectClientsGroup(TempGroupId)
	{	
		var sName = "";
		var  iCtrlLength = document.getElementsByName("chkClients").length;
			
		for(var i = 0; i < iCtrlLength+1 ; i++)
		{	
			sName = "chkClients" +TempGroupId;														
			//document.getElementsById(sName).checked = true;
			
		}			
	}
	function Body_Onload()
	{
		if(document.all("lstGroupType").value == "N")
		{
			document.all("cmdUnMapped").disabled = true;
		}
		else
		{
			document.all("cmdUnMapped").disabled = false;
		}	
	}
	
	function txtClientId_onChange()
		{
			document.all("txtClientName").value="";
			GET_DECRIPTION_FOR_CODE('PledgeInit','HOLDER',document.all("txtClientId").value,'txtClientName,null,null')
	
		}
	
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all); Body_Onload();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="frmBulkGroupCreation" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="15px" Width="208px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">Bulk Group Creation</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="85%"></asp:label></TD>
					</TR>
					<TR width="100%">
						<TD vAlign="top" width="100%">
							<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 138px"
								cellSpacing="0" cellPadding="0" width="75%" border="0">
								<TR>
									<TD width="25%" style="HEIGHT: 25px">Activation Date From</TD>
									<TD><INPUT class="InputText" id="txtActivationDateFrom" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="10" size="10" value="dd/mm/yyyy" name="txtActivationDateFrom" runat="server"
											Height="20px" Width="138px">&nbsp;&nbsp;</TD>
									<TD align="left" style="WIDTH: 80px; HEIGHT: 25px">To&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD align="left"><INPUT class="InputText" id="txtActivationDateTo" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											maxLength="10" size="10" value="dd/mm/yyyy" name="txtActivationDateTo" runat="server" Width="138px"
											Height="20px"></TD>
								</TR>
								<TR>
									<TD>Group Id</TD>
									<TD align="left"><INPUT class="InputText" id="txtGroupId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											size="8" maxLength="6" name="txtGroupCd" runat="server" Height="20px" Width="138px">&nbsp;<INPUT class="InputButton" id="cmdSearchGroups" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchGroups_onclick()"
											type="button" value="..."></TD>
									<TD>Group&nbsp;Name&nbsp;</TD>
									<TD><INPUT class="inputtext" id="txtGroupDesc" style="WIDTH: 216px; HEIGHT: 20px" type="text"
											maxLength="50" size="30" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 24px">Client Id</TD>
									<TD style="HEIGHT: 24px"><INPUT class="InputText" id="txtDPId" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="8"
											size="8" name="txtDPId" runat="server" Width="138px" Height="20px" readOnly><INPUT class="InputText" id="txtClientId" style="WIDTH: 80px; HEIGHT: 20px" type="text"
											size="8" name="txtGroupCd"  onchange="txtClientId_onChange();addZerosToLeft(this);" maxLength="8" runat="server" Height="20px" Width="138px">&nbsp;<INPUT class="InputButton" id="cmdSearchClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClients_OnClick()"
											type="button" value="..." name="cmdSearchClient"></TD>
									<TD style="HEIGHT: 24px">Client Name&nbsp;&nbsp;</TD>
									<TD style="HEIGHT: 24px"><INPUT class="inputtext" id="txtClientName" style="WIDTH: 216px; HEIGHT: 20px" type="text"
											maxLength="135" size="31" name="txtClientName" runat="server"></TD>
								</TR>
								<TR>
									<TD>Status</TD>
									<TD colSpan="3" style="WIDTH: 185px; HEIGHT: 27px">
										<SELECT id="lstGroupType" style="WIDTH: 216px" onchange="Body_Onload();" name="ddlInstType" runat="server">
											<OPTION value="N" selected>New Groups</OPTION>
											<OPTION value="E">Existing Groups With New Clients</OPTION>
											<OPTION value="ALL">ALL</OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD>Include PAN in Group Criteria</TD>
									<TD colSpan="3"><INPUT id="chkIncludePAN" type="checkbox" name="chkIncludePAN" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right"><INPUT id="hdnClientCSV" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientCSV"
											runat="server"></TD>
									<TD align="right" colSpan="2">
										<INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
											onclick="return ValidateEntry();" type="submit" value="Search" name="cmdSearch" runat="server">
										<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
											onclick="ClearDetails()" type="button" value="Clear" name="cmdClear" runat="server">
									</TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top"></TD>
					</TR>
				</TABLE>
				<TABLE id="trBulkGroupDetails" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; DISPLAY: none; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
					cellSpacing="0" cellPadding="0" width="95%" border="0" runat="server">
					<tr>
						<td width="100%" vAlign="top" colSpan="2">
							<asp:button id="cmdFirst" runat="server" accessKey="[" CssClass="InputButton" Width="20px" Height="20px" Text="<<"></asp:button>
							<asp:button id="CmdPrev" accessKey="," runat="server" CssClass="Inputbutton" Width="20px" Height="20px"
								Text="<" CausesValidation="False"></asp:button>&nbsp;&nbsp; Page
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;Of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label>&nbsp;
							<asp:button id="cmdNext" accessKey="." runat="server" CssClass="Inputbutton" Width="20px" Height="20px"
								Text=">" CausesValidation="False"></asp:button>
							<asp:button id="cmdLast" accessKey="]" runat="server" CssClass="InputButton" Width="20px" Height="20px"
								Text=">>"></asp:button>&nbsp;
							<asp:label id="lblReocrds" runat="server" Width="320px"></asp:label>
						</td>
					</tr>
					<TR>
						<TD width="100%" vAlign="top" colSpan="2" style="HEIGHT: 45px"><asp:xml id="XmlBulkGroupDetails" runat="server" TransformSource="css/BulkGroupCreation.xslt"></asp:xml></TD>
					</TR>
					<TR>
						<TD align="right" vAlign="bottom" width="100%" colSpan="2"></TD>
					</TR>
					<TR>
						<TD vAlign="bottom" align="right" width="100%" colSpan="2"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="m"
								onclick="return SaveOnClick('M');" type="submit" value="Map" name="cmdSave" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdUnMapped" style="WIDTH: 80px; HEIGHT: 20px" accessKey="u"
								onclick="return SaveOnClick('U');" type="submit" value="UnMap" name="cmdUnMapped" runat="server"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

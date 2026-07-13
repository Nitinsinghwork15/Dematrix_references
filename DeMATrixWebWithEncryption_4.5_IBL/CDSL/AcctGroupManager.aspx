<%@ Page language="c#" Codebehind="AcctGroupManager.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.AcctGroupManager"  %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AcctGroupManager</title>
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
			
	function cmdClear_onclick()		
	{
		document.all("txtSrchGroupHead").value = "" ;
		document.all("txtSrchGroupName").value = "" ;
		document.all("txtSrchGroupID").value = "" ;	
	}
	
	function cmdModifyRemoveClients_onclick()
	{
	document.all("hdnUserList").value = "";
			document.all("hdnModifyOperation").value  = "REMOVE";
	var retVal;
	var oTable = document.getElementById("main");
	var i = 0 ;	
	var selRadio;
	
	while( i !=  oTable.all.length)		
	 {	
	 	if(oTable.all.item(i).type == 'radio' && oTable.all.item(i).checked)
	 	{
	 	 selRadio = oTable.all.item(i).value;
	 	}	
	 	i++;
	 }
	 i=0;
	while( i !=  oTable.all.length)		
	 {		
		
		 if (oTable.all.item(i).type == 'checkbox' && oTable.all.item(i).checked)	
		 {
			document.all("hdnUserList").value  = document.all("hdnUserList").value + oTable.all.item(i).value + "," ;				 		 
			if(oTable.all.item(i).value == selRadio)
			{
			alert("Group Head can not be Removed");
			return false;
			}
		}	
		i++;
	  }			
	  if(document.all("hdnUserList").value=="")
	  {
		alert("Please select client(s)");	  
		return false ;	
  	 }
		
	  else 
	  {
		//document.all("pnlModifyConfirm").style.display = "none"; 	  		
		document.all("lblModifyConfirm").innerHTML = "Remove selected users from Group";
		if (confirm("Remove selected users from Group"))	   		
	    return true ;
	    else 
	    return false;
	  }  
	}
	function cmdClients_onclick()
	{
		var oArg = new Object();		 						
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);								
		if (retVal!=null)
			document.all("txtAddGroupHead").value= retVal.AcctId;				
		
	}
	function body_onload()
	{	addhandlers(document.all);
		InitializeMenuArea();			
		var genericMask  = "~!@#$%^&*_()\\'{}<>[]-?+=|/\""; 
		document.all("txtAddGroupName").onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');") ;	
			
	}
	function selectPane()
	{
	switch(event.srcElement.id)
		{
		case "cmdAdd":			
			//document.all("lblModify").innerHTML = "";
			document.all("hdnOperation").value = "ADD";
			document.all("pnlAddnew").style.display = "inline";
			document.all("pnlModify").style.display = "none";
		break;		
		case "cmdDelete" :						
			//document.all("lblModify").innerHTML = "";
			document.all("hdnOperation").value = "DELETE";					
		break;
		case "cmdModify" :			
			//document.all("lblModify").innerHTML = "";
			document.all("hdnOperation").value = "MODIFY";			
		break ;
		}	
	}
function cmdToggleFilter_onclick()
	{
	var fltrTable = document.all("pnlGroupFilter");
	
		if (fltrTable.style.display=="none")
		fltrTable.style.display = "inline";  
		else 		
		fltrTable.style.display = "none";  
		
	}
function cmdModifyAddClients_onclick()	
	{
		var oArg = new Object();		 		
		oArg.operation = "GROUP_ACCOUNTS_ADD";		
		document.all("hdnModifyOperation").value  = "ADD";		
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);		
		if(retVal  != null )
		{ 
			document.all("hdnUserList").value= retVal.SelectedAccounts; 		
			document.all("pnlModifyConfirm").style.display = "none"; 	
			document.all("lblModifyConfirm").innerHTML = "Add selected users into Group";			  
			if (confirm("Add selected users from Group"))	   	   
			{
				 document.all("cmdModifyOk").onclick();
				 return true;
			}
			else
			{
				return false;
			}
		}
		return false;		
	}
function cmdModifyRemoveClients_onclickold()
	{
		var oArg = new Object();		 		
		oArg.operation = "GROUP_ACCOUNTS_REMOVE";		
		document.all("hdnModifyOperation").value  = "REMOVE";	
		var retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg);				
		if(retVal  != null )		
		document.all("hdnUserList").value= retVal.SelectedAccounts; 						
	}
//function cmdModifyChangeHead_onclick()
function optStatusOnclick()
	{
				
		var oTable = document.getElementById("main");
		var i = 0 ;	
		var radioBox = 0 ;
		document.all("hdnModifyOperation").value  = "CHANGE_HEAD";	
		document.all("hdnUserList").value = "";
		while( i !=  oTable.all.length)		
		{		
		 if (oTable.all.item(i).type == 'radio' && oTable.all.item(i).checked)	
		 {
			document.all("hdnUserList").value  = document.all("hdnUserList").value + oTable.all.item(i).value + "," ;				 		 
			radioBox = radioBox+1;			
		 }	
			i++;			
		}		
		if(radioBox>1)				
		   {
			alert("Please select a single client");	  							
			//document.all("pnlModifyConfirm").style.display = "none"; 	  		
		  }
		else if(document.all("hdnUserList").value=="")
		 {
			alert("Please select a client");	  
			//document.all("pnlModifyConfirm").style.display = "none"; 	  		
		 }
		else 
			{
				//document.all("pnlModifyConfirm").style.display = "none"; 	  		
				document.all("lblModifyConfirm").innerHTML = "Set selected users as Group Head";
				if (confirm("Set selected user as Group Head"))	   	   
				document.all("cmdModifyOk").onclick();
				 else 
				 {
				  event.srcElement.checked = false;
				  document.all("hdnUserList").value = "";
				  document.all("cmdDisplayClnt").onclick();
				 }		 				 				
		     }  	  			
	}	
	
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
        // numbers  
        if (e.name == "txtSrchGroupID" || e.name == "txtSrchGroupHead" || e.name == "txtAddGroupHead") 
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
		}  
	 }
	 		return true ;
	}
	function cmdAddNewOk_Click()
	{
		if (document.all("txtAddGroupName").value.trim() == "")
		{
			alert("Please enter Group Name");
			return false;
		}
		else 
		{
			if (document.all("txtAddGroupHead").value.trim() == "")
			{
		  		alert("Please select Group Head");	
		  		return false;
			}
			return true;		
		 } 	
			
	}
	
	function DeleteOnClick()
	{
		var sGrpName =document.all("hdnGroupName").value;
		var sGrpId =document.all("hdnSelectedItem").value;
		
		var retflag =confirm("Do You want to delete group " + sGrpId + "?");
			if(retflag)
			{
				return true;
			}
			else
			{
				return false;
			}
	}
	
	
	
		</script>
		<!-- MS_POSITIONING="GridLayout"-->
	</HEAD>
	<body onload="body_onload();">
		<form id="AcctGroupManager" method="post" runat="server">
			<TABLE id="pnlMain" style="Z-INDEX: 101; LEFT: 40px; POSITION: absolute; TOP: 8px" cellSpacing="0"
				cellPadding="0" width="90%" border="0">
				<TR>
					<TD id="lblFormName">
						<asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="301px" Font-Size="X-Small"
							Font-Bold="True">Group Manager</asp:label>
					</TD>
				</TR>
				<TR>
					<TD vAlign="top" align="left" width="50%"><BR>
						<INPUT id="hdnSelectedItem" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnSelectedItem"
							runat="server"> <INPUT id="hdnOperation" style="WIDTH: 82px; HEIGHT: 19px" type="hidden" size="8" value="ADD"
							name="hdnOperation" runat="server"> <INPUT id="hdnGroupName" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="hdnGroupName"
							runat="server">
						<TABLE id="pnlModify" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; DISPLAY: none; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
							cellSpacing="0" cellPadding="0" width="80%" border="1" runat="server">
							<TR>
								<TD><STRONG>Modify Group [&nbsp;&nbsp;
										<asp:label id="lblGroupName" runat="server"></asp:label>&nbsp; ] <INPUT class="inputButton" id="cmdDisplayClnt" style="DISPLAY: none; WIDTH: 90px; HEIGHT: 20px"
											type="button" value="Display Clients" runat="server"></STRONG></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 16px">&nbsp;<asp:button id="csCmdPrev" runat="server" Width="20px" Visible="False" Height="20px" CssClass="InputButton"
										Text="<"></asp:button>
									<asp:button id="csCmdNext" runat="server" Width="20px" Visible="False" Height="20px" CssClass="InputButton"
										Text=">"></asp:button>&nbsp; <INPUT id="csHdnCurrentpg" style="WIDTH: 72px; HEIGHT: 16px" type="hidden" size="6" name="currentpg"
										runat="server"><BR>
									<asp:xml id="XmlClientLookUp" runat="server" TransformSource="css/GroupClientAccountLookupForm2.xslt"></asp:xml></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 16px" align="left"><INPUT id="hdnModifyOperation" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1"
										runat="server"> <INPUT id="hdnUserList" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
										runat="server"> <INPUT class="inputButton" id="cmdModifyAddClients" style="WIDTH: 120px; HEIGHT: 20px"
										onclick="return cmdModifyAddClients_onclick();" type="submit" value="Add Clients" runat="server">
									<INPUT class="inputButton" id="cmdModifyRemoveClients" style="WIDTH: 120px; HEIGHT: 20px"
										onclick="return cmdModifyRemoveClients_onclick();" type="submit" value="Remove Clients"
										name="cmdModifyRemoveClients" runat="server"></TD>
							</TR>
							<TR>
								<TD align="right"></TD>
							</TR>
						</TABLE>
						<TABLE id="pnlAddnew" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
							cellSpacing="1" cellPadding="1" width="80%" border="1" runat="server">
							<TR>
								<TD colSpan="2"><STRONG>Add new Group </STRONG>
								</TD>
							</TR>
							<TR>
								<TD>Group Name</TD>
								<TD><INPUT class="inputText" id="txtAddGroupName" style="HEIGHT: 20px" type="text" maxLength="50"
										runat="server"></TD>
							</TR>
							<TR>
								<TD style="HEIGHT: 16px">Group Head Id
								</TD>
								<TD style="HEIGHT: 18px"><INPUT class="inputText" id="txtAddGroupHead" style="HEIGHT: 20px" type="text" maxLength="10"
										runat="server">&nbsp; <INPUT class="inputButton" id="cmdClients" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdClients_onclick()"
										type="button" value="..."></TD>
							</TR>
							<TR>
								<TD></TD>
								<TD align="right"><INPUT class="inputButton" id="cmdAddNewOk" style="WIDTH: 90px; HEIGHT: 20px" accessKey="k"
										onclick="return cmdAddNewOk_Click();" type="submit" value="OK" runat="server"></TD>
							</TR>
						</TABLE>
						<TABLE id="pnlModifyConfirm" style="DISPLAY: none" cellSpacing="1" cellPadding="1" width="80%"
							border="1" runat="server">
							<TR>
								<TD><STRONG>Confirm&nbsp; Modify </STRONG>
								</TD>
							</TR>
							<TR>
								<TD><asp:label id="lblModifyConfirm" runat="server" Width="384px" Font-Size="XX-Small"></asp:label></TD>
							</TR>
							<TR>
								<TD align="right"><INPUT class="inputButton" id="cmdModifyOk" style="WIDTH: 90px; HEIGHT: 20px" accessKey="k"
										type="button" value="OK" name="Button1" runat="server"></TD>
							</TR>
						</TABLE>
						<P>&nbsp;</P>
					</TD>
					<TD vAlign="top" align="left">
						<TABLE id="pnlGroupFilter" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
							cellSpacing="0" cellPadding="0" border="1" runat="server" name="pnlGroupFilter">
							<TR>
								<TD colSpan="4"><STRONG>Group</STRONG></TD>
							</TR>
							<TR>
								<TD>ID</TD>
								<TD><INPUT class="InputText" id="txtSrchGroupID" style="WIDTH: 120px; HEIGHT: 20px" type="text"
										maxLength="10" name="txtSrchGroupID" runat="server">
								</TD>
								<TD>Name</TD>
								<TD><INPUT class="InputText" id="txtSrchGroupName" style="WIDTH: 120px; HEIGHT: 20px" type="text"
										maxLength="50" name="Text1" runat="server">&nbsp;</TD>
							</TR>
							<TR>
								<TD>Head</TD>
								<TD><INPUT class="InputText" id="txtSrchGroupHead" style="WIDTH: 120px; HEIGHT: 20px" type="text"
										maxLength="10" name="txtSrchGroupHead" runat="server">
								</TD>
								<TD></TD>
								<TD vAlign="baseline" align="right">&nbsp;</TD>
							</TR>
							<TR>
								<TD></TD>
								<TD align="right" colSpan="3">&nbsp;
									<asp:button id="cmdGroupSearch" accessKey="E" runat="server" Width="80px" Height="20px" CssClass="inputButton"
										Text="Search"></asp:button>&nbsp; <input class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
										onclick="cmdClear_onclick()" type="button" value="Clear" Width="90px" Height="20px" CssClass="inputButton" Text="Clear"></BUTTON></TD>
							</TR>
							<TR>
								<TD colSpan="4">&nbsp;<asp:button id="cmdPrev" runat="server" Width="20px" Visible="False" Height="20px" CssClass="InputButton"
										Text="<"></asp:button>&nbsp;<asp:button id="cmdNext" runat="server" Width="20px" Visible="False" Height="20px" CssClass="InputButton"
										Text=">"></asp:button>
									<INPUT id="currentpg" style="WIDTH: 72px; HEIGHT: 20px" type="hidden" size="6" value="1"
										name="currentpg" runat="server"></TD>
							</TR>
							<TR>
								<TD vAlign="top" align="left" colSpan="5"><asp:xml id="XmlGroupLookup" runat="server" TransformSource="css/GroupLookUp.xslt"></asp:xml></TD>
								<TD align="right"></TD>
							</TR>
							<TR>
								<TD vAlign="top" align="right" colSpan="5">
									<INPUT class="inputButton" id="cmdAdd" style="WIDTH: 90px; HEIGHT: 20px" accessKey="N"
										onclick="selectPane()" type="button" value="Add New" runat="server"><INPUT class="inputButton" id="cmdModify" style="WIDTH: 90px; HEIGHT: 20px" onclick="selectPane();"
										type="button" value="Modify" runat="server" disabled><INPUT class="inputButton" id="cmdDelete" style="WIDTH: 90px; HEIGHT: 20px" accessKey="X"
										onclick="selectPane(); return DeleteOnClick();" type="submit" value="Delete" runat="server" disabled>
								</TD>
								<TD align="right"></TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

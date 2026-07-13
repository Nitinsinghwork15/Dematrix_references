<%@ Page language="c#" Codebehind="frmSpeedeInstructionImport.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSpeedeInstructionImport" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>frmSpeedeInstructionImport</title>
<meta content="Microsoft Visual Studio .NET 7.1" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>
		<!--SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT-->
<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/tabsheet.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/IndividualAccnt.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script lang=javascript>


	function cmdProcess_Click()
	{
	
		if(document.all("MyFile").value == "")
		{
			alert("Enter the File to be uploaded"); 
			return false;
		}
		var DPId= window.parent.frames("Header").document.all('lblNSDLDpId').innerText;
		var FilePath = document.all("MyFile").value.toString();
		var strChar = "\\";
		var FileName = FilePath.substring(FilePath.lastIndexOf(strChar) + 1) ;
		var FileDPId = FileName.substring(0,8);
		if(FileDPId !=  DPId)
		{
			alert("Invalid File. DP Id in the file name is different.");
			return false;
		}
		var iBatchNo = FileName.substring(8,FileName.lastIndexOf("."));
		if(isNaN(iBatchNo))
		{
			alert("Invalid File. File Name does not contain Batch No." );
			return false;
		}
		
		return true;
	}

	function fnToggleRecords(mode)
	{
		if(mode == 'Valid')
		{
			document.all("tblDetailValidRecords").style.display = "inline";
			document.all("tblDetailInvalidRecords").style.display = "none";	
		}
		else
		{
			document.all("tblDetailValidRecords").style.display = "none";
			document.all("tblDetailInvalidRecords").style.display = "inline";	
		}
	}
		
		
		function body_onload()
		{
			InitializeMenuArea();
			if(document.all("MyFile").value  != "")
			{
				//document.all("cmdProcess").disabled = false;
			}
		}
		
		function ShowErrors()
		{
		//Error.innerText innerHTML
			document.all("Error").innerHTML=document.all("ErrorTable").innerHTML;
		}
		
		function cmdReject_onlick()
		{
			var rejReason;
			if(document.all("hdnRejectionCode").value.trim() == "")
			{ 
				rejReason = window.prompt("Please Enter Rejection Reason.","");
				//alert(rejReason);
				if(rejReason.trim() == null || rejReason.trim() == "")
				{
					//alert(1);
					document.all("hdnRejectionCode").value =""; 
					alert("Please Enter Valid Rejeaction Reason.");
					return false;
				}
				else
				{
					//alert(2);
					document.all("hdnRejectionCode").value = rejReason;
					return true;
				}
			}
			//alert("hdnRejReason:  "+document.all("hdnRejectionCode").value);
		}
		
		function cmdImport_onlick()
		{
			
			if(document.all("TdWarning")!=null)
			{
				if(document.all("TdWarning").innerText!="")
				{
					var RetVal = confirm(document.all("TdWarning").innerText+ "\n Do you want to continue ?");
					if(RetVal==false)
						return false;
				}
			}
			return true;

			
		}
		</script>
</HEAD>
<BODY onload=body_onload();>
<DIV 
style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px"><input id=hdnHelpFileName type=hidden 
value=..\nsdl\help\1033\help_AccountTransfer.htm name=hdnHelpFileName> 
<TABLE id=Table2 width="100%" align=center border=0>
  <TR>
    <TD><asp:label id=lblTitle CssClass="pageTitle" runat="server" Font-Size="X-Small" Width="413px" Font-Bold="True">Instruction Upload</asp:label></TD></TR>
  <TR>
    <TD>
      <form id=frmSpeedeInstructionImport method=post 
      runat="server">
      <TABLE id=Table3 
      style="BORDER-TOP-STYLE: none; BORDER-RIGHT-STYLE: none; BORDER-LEFT-STYLE: none; BORDER-BOTTOM-STYLE: none" 
      cellSpacing=0 cellPadding=0 width="100%">
        <TR>
          <TD><asp:label id=lblMessage CssClass="cslmsg" runat="server" ForeColor="#C00000" WIDTH="526px" EnableViewState="False"></asp:label></TD></TR></TABLE>
      <TABLE 
      style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid" 
      >
        <tr>
          <td>File Name:</td>
          <td>&nbsp;<INPUT class=inputtext id=MyFile 
            style="WIDTH: 352px; HEIGHT: 20px" type=file size=39 name=MyFile 
             runat="server"> </td>
          <td>&nbsp;<INPUT id=Hidden1 
            style="WIDTH: 8px; HEIGHT: 19px" type=hidden size=1 name=hdnFileName 
             runat="server"> </td>
          <TD><INPUT class=InputButton id=cmdProcess style="WIDTH: 90px; HEIGHT: 20px" accessKey=e onclick="return cmdProcess_Click()" type=submit value=Process name=cmdProcess runat="server">&nbsp;</TD></tr></TABLE>
      <TABLE width="100%">
        <TR>
          <TD colSpan=4><asp:label id=Label1 CssClass="pageTitle" runat="server" Font-Size="X-Small" Width="413px" Font-Bold="True">File Details</asp:label><INPUT 
            id=hdnRejectionCode style="WIDTH: 8px; HEIGHT: 19px" type=hidden 
            size=1 name=hdnRejectionCode 
            runat="server">&nbsp;<INPUT id=hdnRefNo 
            style="WIDTH: 8px; HEIGHT: 19px" type=hidden size=1 name=hdnRefNo 
             runat="server"><INPUT id=hdnFileName 
            style="WIDTH: 8px; HEIGHT: 19px" type=hidden size=1 name=hdnFileName 
             runat="server"></TD></TR></TABLE>
      <TABLE 
      style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid" 
      width="100%"></TABLE>
      <TABLE 
      style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid" 
      >
        <TR>
          <TD colSpan=6>
            <table id=tblToggler style="DISPLAY: none" width="100%" 
            >
              <tr class=clsTabSelected1>
                <td class=clsTab id=tdValidRecords style="CURSOR: hand" 
                onclick="fnToggleRecords('Valid')" width="50%" 
                ><b>Valid 
                Records</b></td>
                <td class=clsTab id=tdErrors style="CURSOR: hand" 
                onclick="fnToggleRecords('Errors')"><b 
                  >Errors</b></td></tr></table></TD></TR>
        <tr>
          <td colSpan=6>
            <div style="OVERFLOW: auto; WIDTH: 880px; HEIGHT: 344px" align=left 
            ><asp:xml id=xmlElectonicInstructions runat="server" TransformSource="css/SpeedeInstructions.xslt"></asp:xml></div>&nbsp; 
          </td></tr>
        <TR>
          <TD align=right colSpan=6><INPUT class=InputButton id=cmdImport style="WIDTH: 90px; HEIGHT: 20px" accessKey=e onclick="return cmdImport_onlick();" type=submit value=Import name=cmdImport runat="server">&nbsp; 
<INPUT class=InputButton id=cmdReject style="WIDTH: 90px; HEIGHT: 20px" accessKey=e onclick="return cmdReject_onlick();" type=submit value=Reject name=cmdReject runat="server"> 
          </TD></TR>
        <tr>
          <td></td></tr></TABLE></form></TD></TR></TABLE></DIV>
	</BODY>
</HTML>

<%@ Page language="c#" Codebehind="DTS_BulkInwardForClosure.aspx.cs" AutoEventWireup="false"  Inherits="eDPBOS.NSDL.DTS_BulkInwardForClosure" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>DTS_BulkInwardForClosure</title>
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
		
		var RcvFrom = 1;
		var DocType = 1;
		var Status = 1;
		
		
		function cmdRemoveClients_onclick()
		{
			var lstClients = document.all("lstClients");			
			for(var i = lstClients.length-1; i >= 0 ;--i)
			{			
				if(lstClients[i].selected == true )
				{
					lstClients.remove(i);				
				}							
			}		
		}
		function cmdRemoveAll_onclick()	
		{
			document.all("lstClients").innerHTML="";
		}
		
		function cmdAddClientsInBulk_onclick()
		{
			var sBulkClients = document.all("txtCopyClients").value;
			if(sBulkClients.length == 0)
			{
				alert("No Client data found.");
				return;
			}
			var sBUlkBranchArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			for(var i=0; i<sBUlkBranchArray.length; i++)
			{
				if(document.all("lstClients").length<100)
				{
					if(count<100)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkBranchArray[i].substring(0,8);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstClients").length; j++)
						{
							if(document.all("lstClients")(j).text == sBUlkBranchArray[i].substring(0,8))
							{
								sPresent = sBUlkBranchArray[i].substring(0,8);
							}
						}
						
						for(var j=1; j<9; j++)
						{
							if(sBUlkBranchArray[i].substring(0,j)== " ")
							{
								sSpace = "Y";
								sError = "Non numeric data excluded.";
							}
						}
						
						if(!isNaN(sBUlkBranchArray[i].substring(0,8)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstClients").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkBranchArray[i].substring(0,8)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
			}
			if(sError != "")
			{
				alert(sError);
			}
		}
		
		function getUserDetails(UserID)
		{
			if(UserID=="")
				return false;
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "../core/UserHelpList.aspx?MODE=GET&UserID="+UserID;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert(szReply);
			if (objHTTP.status != 200)
			{
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return false;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return false;
			}
			var nodes4=objXmlDom.getElementsByTagName("RES/User/UserID");

			if(nodes4.item(0).childNodes.item(0).text=="No Records Found")
			{
				alert("Invalid User ID");
				return false;
			}
			else if(nodes4.item(0).childNodes.item(0).text==UserID)
			{
				return true;
			}
		}
		
		

	function ImportOnClick()
	{	
		var sClients="";
		var sErrors="";
		if(document.all("txtRcvDate").value == "dd/mm/yyyy")
		{
			alert("Enter Receive Date.");
			return false;
		}
		
		var MobileNo = document.getElementById("txtMobileNo").value;
				if(MobileNo != "")
				{
					sErrors= ValidateMobNumber(MobileNo);
				}
				if(sErrors != "")
				{
				alert(sErrors);
				return false;
				}
				
		for(var j=0; j<document.all("lstClients").length; j++)
		{
			sClients +=document.all("lstClients")(j).text+",";
								
		}
		if(sClients == "")
		{
			alert("Enter Client Ids.");
			return false;
		}
		else
		{
			sClients=sClients.substring(0,sClients.length -1);
			document.all("hdnClientList").value=sClients;
			return true;
		}
	}
	
	function ValidateMobNumber(MobileNo)
	{
		var sError = "";
		var sMobNo=document.all("txtMobileNo").value.toString().trim();
		var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT','NSDL') ;
		var arr = new Array();
		var iCnt=0;
		
		if(MobileNo.length < 10)
		{
			sError += "Please Enter at least 10 digit mobile no.";
		}
		else
		{
			if(sMobNumbers != "")
			{
				arr = sMobNumbers.split(",");
				var j=0;
				for(j=0;j < arr.length; j++)
				{
					if(arr[j] == sMobNo.substring(0,1))
					{
						iCnt=1;
					}
				}
				if(iCnt == 0)
				{
					sError += "Invalid Mobile No.";
				}
			}
		}
		return sError;
	}
		
	function cmdSave_onClick()
	{	
		//if (document.all("lstDocType").value == "5" ||document.all("cmbRcvFrom").value=="1")
		//{
		//	var bAns =confirm("Recieved from client account closure request.");
		//}
		
		
		/*if (document.all("txtInwardID").value == "" && !document.all("chkForwarded").checked)
		{
			document.all("cmbStatus").value = 1001;
			document.all("hdnStatus").value = 1001;
		}*/
		if( document.all("cmbStatus").value == 1002 && document.all("txtForwardTo").value == "")
		{
			alert("Please enter Forward To User");
			return false;
		}
		
		if ((document.all("hdnStatus").value == "1001"||document.all("txtInwardID").value == "") && document.all("chkForwarded").checked)
		{	
			document.all("cmbStatus").value = 1002;
			document.all("hdnStatus").value = 1002;
		}				
		if(document.all("hdnStatus").value != 1001)
		{
				if (document.all("cmbStatus").value * 1 < document.all("hdnStatus").value * 1 )
				{
					alert("Can not mark status to previous backward status");
					return false;
				}
				if ((document.all("cmbStatus").value == 1005) && (document.all("txtRemark").value.trim().length==0))
				{
					alert("Please enter remark");
					return false;					
				}
				if (document.all("cmbStatus").value == 1005)
				{
					var bAns = confirm("Do you wish to Reject Inward")
					//alert(bAns);
					return bAns;
				}
		}
		if (document.all("chkForwarded").checked && document.all("txtForwardTo").value.trim().length == 0 )
		{
			alert("Please enter Forward To User");
			return false;
		}
		 switch(document.all("cmbRcvFrom").value)
		 { 
			case "1":
				if (document.all("txtClientId").value.trim().length < 8)
				{
					alert("Enter 8 digits Client ID");
					return false;
				}				
				break;
			case "2": 
				if (document.all("txtDPId").value.trim().length < 8)
				{
					alert("Enter 8 digit DP ID");
					return false;
				}				
				break;
			case "4":
				return true;
				break;
			case "8":  
				if (document.all("txtSearchRegistrarCode").value.trim().length == 0)
				{
					alert("Please enter Registrar Code");
					return false;
				}				
				break;
			case "16":
			 
				if (document.all("txtRcvFromDesc").value.trim().length == 0)
				{
					alert("Please enter Received From Description");
					return false;
				}
				break;					
		 }
		 //Biz Date Validation
		 		var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var ReceiveDate = document.all("txtRcvDate").value;
				if((isDate(ReceiveDate,"dd-MM-yyyy")) || (isDate(ReceiveDate,"dd/MM/yyyy")))
				{
				var retValCompare = compareDates(ReceiveDate,BusinessDate);
					if(!retValCompare)
					{
						alert("Receive Date must be less than or equal to Business Date.");
						return false;
					}
				}
				else
				{
					alert("Invalid Receive Date Format");
					return false;
				}
		return true;
	}
	
	
	function cmdNew_onClick()
	{	
		var businessdate;
		businessdate= window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		document.all("txtRcvDate").value =  businessdate ; 
		document.all("txtRemark").value="";
		document.all("chkDispatchToHo").checked=true;
		//document.all("chkForwarded").checked=false;
		document.all("txtForwardTo").value = "";
		document.all("cmbStatus").value = 1001;
		document.all("hdnStatus").value="1001";
		document.all("txtCopyClients").value="";
		document.all("lstClients").innerHTML="";
		//document.all("trConfirm").style["display"]="none";
		}
		function LockControls(bLock)
		{
			document.all("txtDescription").disabled = bLock;
			document.all("txtRcvDate").disabled = bLock;
			document.all("lstDocType").disabled = bLock;
			document.all("chkDispatchToHo").disabled = bLock;
			document.all("txtForwardTo").disabled = bLock;
			document.all("cmdSearchUser").disabled = bLock;
			document.all("cmbRcvFrom").disabled = bLock;
			document.all("txtClientId").disabled = bLock;
			document.all("cmdSearchClient").disabled = bLock;
			document.all("txtClientName").disabled = bLock;
			document.all("cmdSearchRegistrar").disabled = bLock;
			document.all("txtSearchRegistrarCode").disabled = bLock;
			document.all("txtDPId").disabled = bLock;
			document.all("cmdSearchDPId").disabled = bLock;
			document.all("txtDPName").disabled = bLock;
			document.all("txtRegistrarName").disabled = bLock;
			document.all("txtRcvFromDesc").disabled = bLock;
			document.all("txtRemark").disabled = bLock;
			document.all("pnlClientID").disabled = bLock;
			document.all("pnlDPID").disabled = bLock;
			document.all("pnlRegID").disabled = bLock;
			document.all("pnlRcvOther").disabled = bLock;
			document.all("pnlInwardID").disabled = bLock;
			document.all("pnlStatus").disabled = bLock;
			
			document.all("pnltxtClientID").disabled = bLock;
			document.all("pnltxtDPID").disabled = bLock;
			document.all("pnltxtRegID").disabled = bLock;
			document.all("pnltxtRcvOther").disabled = bLock;
			document.all("pnltxtInwardID").disabled = bLock;
			document.all("pnltxtStatus").disabled = bLock;
			
			document.all("txtInwardID").disabled = bLock;			
			document.all("cmbStatus").disabled = bLock;
			document.all("chkForwarded").disabled = bLock;
			document.all("cmdSave").disabled = bLock;
		}
		
		
		///view script
		
			function cmdSearchLocations_onclick()
				{
					var retVal;
					retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
					
					if(retVal == null)
						return;
					
					document.all("txtLocationId").value=retVal.LocationId;
				}

		function cmdSearch_onClick()
		{		//clear save block
				var businessdate;
				businessdate= window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				//LockControls(false);
				document.all("txtRcvDate").value =  businessdate ; 
				document.all("txtClientId").value="";
				document.all("txtClientName").value="";
				document.all("txtDescription").value="";
				document.all("txtDPId").value="";
				document.all("txtDPName").value="";
				document.all("txtInwardID").value="";
				document.all("pnlInwardID").style["display"]="none"; 
				document.all("pnltxtInwardID").style["display"]="none"; 
				//document.all("pnlStatus").style["display"]="none"; 
				//document.all("pnltxtStatus").style["display"]="none"; 
				document.all("txtRcvFromDesc").value="";
				document.all("txtRegistrarName").value="";
				document.all("txtRemark").value="";
				document.all("txtSearchRegistrarCode").value="";
				document.all("chkDispatchToHo").checked=true;
				document.all("chkForwarded").checked=false;
				document.all("cmdSave").value = "Save";
				document.all("cmdSave").accessKey = "S";
				document.all("txtForwardTo").value = "";
				document.all("lstDocType").value = 1;
				
				document.all("cmbRcvFrom").value = 1;
				cmbRcvFrom_onChange();
				document.all("cmbStatus").value = 1;
				document.all("hdnStatus").value="1001";
				document.all("tblSearch").style["display"]="inline";
				document.all("cmdSave").disabled  = false;	
				// Clear ends. 
				
				
				
				var retVal = true;
				var sError = "";
				if(document.all("txtFromClientId").value !="" && document.all("txtToClientId").value !="")
				{
					if(document.all("txtFromClientId").value > document.all("txtToClientId").value)
					sError = sError + "From Client Id can not be greater than To Client Id.\n";
					retVal =  false;
				}
				if((document.all("txtFromClientId").value== "" && document.all("txtToClientId").value!= "")
				|| (document.all("txtFromClientId").value != "" && document.all("txtToClientId").value== ""))
				{
					sError = sError + "Invalid Client Id range.\n";
					retVal =  false;
				}
				
				var sFromDate = document.all("txtFromDate").value;
				var sToDate = document.all("txtToDate").value;
				
				retVal = isDate(sFromDate,"dd-MM-yyyy") 
					&& isDate(sToDate,"dd-MM-yyyy");
					
				if(document.all("txtLocationId").value!="")
				{
					if(document.all("txtLocationId").value.length < 6)
					{
						sError = sError + "Location ID Must be 6 Digit.\n";						
						retVal = false;
					}	
				}
							
				
				if(retVal) 
				{
				var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
						sError = sError +"Error, From Date is greater than To Date.\n";
						retVal = false;
					}
				}	
				if((sFromDate == "dd/mm/yyyy") &&(sToDate == "dd/mm/yyyy"))
				{
					retVal = true;
				}							
				if(!retVal) 
				{
					sError = sError + "Enter valid date range\n";	
					retVal = false;
				}
				if(sError != "")
				{
					alert(sError);
					return false;
				}
				else
					return true;			
				
		}	
	function addhandlers(f)
	{
      for(var i = 0; i < f.length; i++){
         var e = f[i];  
             
         
       // numbers  
        if (e.name == "txtRemark" || e.name == "txtForwardTo" )
        {        
        
			e.onkeypress = new Function ("eventHandler('STRING')") ;	
        }
         
		else if (e.name == "txtRcvDate" )
		{        
			e.onkeydown = new Function("date_onkeydown();");			
		}
		else if (e.name == "txtMobileNo" )
		{        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;		
		}
		
	
		}      
		 return true ;
	}

	function cmdSearchUsers_onclick()
		{
			
			var retVal;
			retVal = window.showModalDialog("../Core/frameUserList.htm"); 
			
			if(retVal == null)
				return;	
			document.all("txtForwardTo").value=retVal.UserId;
		}
		
		
		function Export_Click()
		{
			try
			{
			var fso = new ActiveXObject("Scripting.FileSystemObject");
			}
			catch(e)
			{
				alert("Problem related to either Internet setting or Permissions to C or D drive. Please contact admin.");
			}
				
			var a ;
			try
			{
			a = fso.CreateTextFile("C:\\temp\\BulkInward.xls", true);

			tbl=document.getElementById(tblBulkInward);
			a.write(spnBulkInward.innerHTML);
			
			a.close();
			alert("Records Successfully Exported to C:\\temp\\BulkInward.xls file.");
			}
			catch(e)
			{
				try
				{
				a = fso.CreateTextFile("D:\\BulkInward.xls", true);

				tbl=document.getElementById(tblBulkInward);
				a.write(spnBulkInward.innerHTML);
				
				a.close();
				alert("Records Successfully Exported to D:\\BulkInward.xls file.");
				}
				catch(e1)
				{
					alert("Failed to export in excel format : " + e1.details);
				}
			}
		}
		
		function Confirm_Click()
		{
			if(document.all("hdnConfmClientList").value=="")
			{
				alert("No Client ids Present for Confirm");
				return false;
			}
			else
			
				return true;
			
			
		}
		
		</script>
</HEAD>
<body onload=InitializeMenuArea();addhandlers(document.all);>
<form id=DTS_BulkInwardForClosure method=post 
runat="server">
<DIV 
style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 38.24%; POSITION: absolute; TOP: 8px; HEIGHT: 488px">&nbsp; <asp:label id=lblTitle runat="server" Height="24px" Width="413px" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True">Bulk Inward For Closure Requests</asp:label>
<TABLE id=Table1 
style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; WIDTH: 864px; BORDER-BOTTOM: black 1px solid; HEIGHT: 136px" 
borderColor=white cellSpacing=1 cellPadding=0 width=864 border=0>
  <TR>
    <TD style="WIDTH: 177px; HEIGHT: 21px" 
      cellPadding="1">&nbsp;Document&nbsp;Type&nbsp;</TD>
    <TD style="WIDTH: 126px; HEIGHT: 21px"><SELECT 
      id=lstDocType style="WIDTH: 170px" disabled tabIndex=1 name=lstDocType 
       runat="server"> <OPTION value=2 selected 
        >Account Closure Request</OPTION></SELECT><FONT 
      color=red>*</FONT></TD>
    <TD style="WIDTH: 555px; HEIGHT: 21px">Status<INPUT 
      id=hdnStatus style="WIDTH: 16px; HEIGHT: 19px" type=hidden size=1 
      name=hdnStatus runat="server"></TD>
    <TD style="WIDTH: 164px; HEIGHT: 21px"><SELECT 
      class=InputText id=cmbStatus style="WIDTH: 152px" tabIndex=2 
      name=cmbStatus runat="server" 
type="text"></SELECT></TD>
    <TD style="WIDTH: 164px; HEIGHT: 21px"><b 
      >Enter Multiple Client IDs:</B></TD></TR>
  <TR vAlign=top>
    <TD style="HEIGHT: 1px">&nbsp;Receive Date<br 
      ><br>&nbsp;Remark <br 
      ><br>&nbsp;Dispatch To HO </TD>
    <TD style="HEIGHT: 1px"><INPUT class=InputText 
      id=txtRcvDate style="WIDTH: 75px; HEIGHT: 20px" tabIndex=3 type=text 
      maxLength=10 size=8 value="dd/mm/yyyy" name=txtRcvDate 
      runat="server"> <FONT color=red>*</FONT> <br 
      ><INPUT class=Inputtext id=txtRemark 
      style="WIDTH: 216px; HEIGHT: 20px" tabIndex=6 type=text maxLength=100 
      size=30 name=txtRemark runat="server"><br 
      ><INPUT id=chkDispatchToHo tabIndex=8 type=checkbox 
      CHECKED name=chkDispatchToHo runat="server"> </TD>
    <TD style="WIDTH: 555px; HEIGHT: 1px">Forward To <br 
      ><br>Mobile No. </TD>
    <TD><INPUT class=InputText id=txtForwardTo 
      onblur="return getUserDetails(document.all('txtForwardTo').value);" 
      style="WIDTH: 96px; HEIGHT: 20px" tabIndex=4 maxLength=8 size=10 
      name=txtForwardTo runat="server">&nbsp;<BUTTON 
      class=InputButton id=cmdSearchUser style="WIDTH: 20px; HEIGHT: 20px" 
      onclick=cmdSearchUsers_onclick(); tabIndex=5 name=cmdSearchUsers 
      type=button runat="server">...</BUTTON><br 
      ><INPUT class=InputText id=txtMobileNo 
      style="WIDTH: 119px; HEIGHT: 20px" tabIndex=7 type=text maxLength=13 
      size=14 name=txtMobileNo runat="server"> </TD>
    <TD vAlign=top align=left rowSpan=3>
      <table>
        <tr>
          <td style="WIDTH: 23px" rowSpan=3><TEXTAREA id=txtCopyClients style="OVERFLOW: auto; WIDTH: 90px; HEIGHT: 90px" tabIndex=9 name=txtCopyClients rows=7 cols=12></TEXTAREA></TD>
          <td style="HEIGHT: 11px"><INPUT class=InputButton id=cmdRemove style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdRemoveClients_onclick(); tabIndex=10 type=button value=Remove name=cmdRemove runat="server"></TD>
          <td rowSpan=3>&nbsp;<SELECT id=lstClients 
            style="WIDTH: 90px; HEIGHT: 90px" tabIndex=13 multiple size=8 
            name=lstClients runat="server"></SELECT><FONT 
            color=red>*</FONT></TD></TR>
        <tr>
          <td style="WIDTH: 23px; HEIGHT: 15px"><INPUT class=InputButton id=cmdRemoveAll style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdRemoveAll_onclick(); tabIndex=11 type=button value="Remove All" name=cmdRemoveAll runat="server"></TD></TR>
        <tr>
          <td style="WIDTH: 23px"><INPUT class=InputButton id=cmdAddClientsInBulk style="WIDTH: 100px; HEIGHT: 20px" onclick=cmdAddClientsInBulk_onclick(); tabIndex=12 type=button value="Add in Bulk >>" name=cmdAddClientsInBulk runat="server"> 
          </TD></TR>
        <tr>
          <td align=right colSpan=3><INPUT class=InputButton id=cmdImport style="WIDTH: 74px; HEIGHT: 20px" accessKey=I onclick="return ImportOnClick()" tabIndex=14 type=submit value=Import name=cmdImport runat="server">&nbsp;<INPUT class=InputButton id=cmdClear style="WIDTH: 74px; HEIGHT: 20px" accessKey=L onclick=cmdNew_onClick() tabIndex=15 type=button value=Clear name=cmdClear runat="server"></TD></TR></TABLE></TD></TR>
  <TR>
    <TD colSpan=4><asp:label id=lblMessage runat="server" Width="160px" ForeColor="Red">lblMessage</asp:label><INPUT 
      id=hdnClientList style="DISPLAY: none; WIDTH: 12px; HEIGHT: 19px" 
      type=text size=1 name=hdnClientList 
      runat="server"><INPUT id=hdnConfmClientList 
      style="DISPLAY: none; WIDTH: 12px; HEIGHT: 19px" type=text size=1 
      name=hdnConfmClientList 
runat="server"></TD></TR></TABLE>
<TABLE id=trConfirm1 style="WIDTH: 867px; HEIGHT: 313px" 
runat="server">
  <TR>
    <TD style="HEIGHT: 300px" vAlign=top>
      <div 
      style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; OVERFLOW: auto; BORDER-LEFT: #000000 1px solid; WIDTH: 864px; BORDER-BOTTOM: #000000 1px solid; HEIGHT: 300px" 
      ><asp:xml id=XmlDTSInwardDetails runat="server" TransformSource="css/view_DTS_BulkInward.xslt"></asp:xml>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</DIV></TD></TR>
  <tr id=trConfirm runat="server">
    <td align=right width="100%"><INPUT class="inputbutton" id="cmdExportToExcel" style="WIDTH: 98px; HEIGHT: 20px" accessKey="E"
								onclick="Export_Click();" tabIndex="15" type="button" value="Export To Excel" name="cmdExportToExcel" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdCofirm" style="WIDTH: 74px; HEIGHT: 20px" accessKey="C"
								tabIndex="16" type="submit" onclick="return Confirm_Click();" value="Confirm" name="cmdCofirm" runat="server"> 
    </TD></TR></TABLE></DIV></FORM>
	</body>
</HTML>

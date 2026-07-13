<%@ Page language="c#" Codebehind="frmFranchiseMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.frmFranchiseMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Franchise Master</title>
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
		//document.all("cmdSave").disabled=true;
		//document.all("cmdUpdate").disabled=true;
		/*if(document.all("hdnStatus").value==1001)
		{
		document.all("cmdUpdate").disabled=false;
		}
		else
		{
		document.all("cmdUpdate").disabled=true;
		}
		if(document.all("txtFranchiseCode").value == "")
		{
		document.all("cmdUpdate").disabled=true;
		}
		else
		{
		document.all("cmdUpdate").disabled=false;
		}*/
		if(document.all("cmdSave").disabled==false)
		{
		document.all("txtFranchiseCode").focus();
		document.all("txtFranchiseCode").readOnly=false;
		document.all("txtFranchiseName").readOnly=false;
		document.all("txtContactPerson").readOnly=false;
		document.all("txtAddress1").readOnly=false;
		document.all("txtAddress2").readOnly=false;
		document.all("txtAddress3").readOnly=false;
		document.all("txtAddress4").readOnly=false;
		document.all("txtPinCode").readOnly=false;
		document.all("txtTelNo").readOnly=false;
		document.all("txtPAN").readOnly=false;
		document.all("txtEmail").readOnly=false;
		document.all("txtEntryBy").readOnly=false;
		document.all("txtEntryOn").readOnly=false;
		document.all("txtAuthOn").readOnly=false;
		document.all("txtAuthBy").readOnly=false;
		document.all("chkCCFlag").disabled=false;
		}
		else
		{
		document.all("txtFranchiseCode").readOnly=true;
		document.all("txtFranchiseName").readOnly=true;
		document.all("txtContactPerson").readOnly=true;
		document.all("txtAddress1").readOnly=true;
		document.all("txtAddress2").readOnly=true;
		document.all("txtAddress3").readOnly=true;
		document.all("txtAddress4").readOnly=true;
		document.all("txtPinCode").readOnly=true;
		document.all("txtTelNo").readOnly=true;
		document.all("txtPAN").readOnly=true;
		document.all("txtEmail").readOnly=true;
		document.all("txtEntryBy").readOnly=true;
		document.all("txtEntryOn").readOnly=true;
		document.all("txtAuthOn").readOnly=true;
		document.all("txtAuthBy").readOnly=true;
		document.all("chkCCFlag").disabled=true;
		}
		
		document.all("cmdUpdate").disabled=true;
		document.all("cmdAuthorise").disabled=true;
		document.all("cmdEditedUpdate").disabled=true;
		document.all("cmdEdit").disabled=true;
		
		if(document.all("txtAuthOn").value=="")
			document.all("txtAuthOn").value="dd/mm/yyyy";
	}
	function ClearControls()
	{
		document.all("txtSearchCode").value="";
		document.all("txtSearchName").value="";
	}
	function ValidateEntry()
	{
		var sFranchiesCode=document.all("txtFranchiseCode").value;
		var sFranchiseName=document.all("txtFranchiseName").value;
		var sContactPerson=document.all("txtContactPerson").value;
		var sAddress1=document.all("txtAddress1").value;
		var sAddress2=document.all("txtAddress2").value;
		var sAddress3=document.all("txtAddress3").value;
		var sAddress4=document.all("txtAddress4").value;
	
		var sPinCode=document.all("txtPinCode").value;
		var sTelNo=document.all("txtTelNo").value;
		var sEmail=document.all("txtEmail").value;
		var sPAN=document.all("txtPAN").value;
		
		var sErrors="";
		/*if(!ValidateContols(sContactPerson))
		{
			sErrors += "Enter Valid Name Of Contach Person.\n";
		}*/
		
		if(sContactPerson == "" )
		{
			sErrors +="Enter Contact Person.\n";
		}
		
		if(sFranchiesCode == "" )
		{
			sErrors +="Enter Franchise Code.\n";
		}
		
		if(sFranchiseName == "" )
		{
			sErrors +="Enter Franchise Name.\n";
		}
		
		if(sAddress1 == "" )
		{
			sErrors +="Enter Address 1.\n";
		}
		
		if(sPinCode.length != 6 )
		{
			sErrors +="Enter Valid Pin Code.\n";
		}
		if(sTelNo == "" )
		{
			sErrors +="Enter Phone.\n";
		}
		
		if(sPAN == "" )
		{
			sErrors +="Enter PAN.\n";
		}
		
		if(sEmail == "" )
		{
			sErrors +="Enter Email.\n";
		}
		
		if(document.all("txtPAN").value != "")
			{
				if(!ValidatePanNoFormat(document.all("txtPAN")))
					return false;
					
			}
		if(!ValidateContols(sPinCode))
		{
			sErrors += "Enter Valid Pin code.\n" 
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
	
	function ValidatePanNoFormat(mCtrl)
	{	
	
		if(mCtrl.readOnly==true)
			return true;
			
			var mPAN = mCtrl.value;
			if(mPAN!="" && mPAN.length !=10)
			{
				alert("Invalid PAN");
				mCtrl.focus();
				return false;
			}
			
			for(var i=0;i<mPAN.length;i++)
			{
				if(i <=4 || i ==9)
				{
					if(!isNaN(mPAN.substr(i,1)))
					{
						alert("Invalid PAN Number");
						mCtrl.focus();
						return false;
					}
				}
				else
				{
					if(isNaN(mPAN.substr(i,1)))
					{
						alert("Invalid PAN Number");
						mCtrl.focus();
						return false;
					}
				}
			}
			return true;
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
			 
			else if(e.name == "txtAddress1" || e.name == "txtAddress2" || e.name == "txtAddress3"
					|| e.name == "txtAddress4" || e.name == "txtContactPerson" || e.name == "txtFranchiseName" 
					|| e.name == "txtSearchCode" || e.name == "txtSearchName")
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
			
			else if(e.name == "txtEmail")
				{
					
					var genericMask  = "!#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
					e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').value)");
				} 
			else if(e.name == "txtTelNo")
				{    
					var genericMask  = "\\\\,!#$%^&*\\';:{}<>[]?+=|\"";            
        			e.onkeypress = new Function ("eventHandler('PHONE','"+genericMask +"');")    
				}
				
				else if(e.name == "txtPAN")  
				{
					e.onkeypress = new Function ("eventHandler('PAN','')") ;
					
				} 
				else if (e.name == "txtFranchiseCode")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				} 
				 
		}		      
		
			return true ; 
	}

  function NewEntry()
  {
	document.all("txtFranchiseCode").value="";
	document.all("txtFranchiseName").value="";
	document.all("txtContactPerson").value="";
	document.all("txtPAN").value="";
	document.all("txtAddress1").value="";
	document.all("txtAddress2").value="";
	document.all("txtAddress3").value="";
	document.all("txtAddress4").value="";
	document.all("txtEmail").value="";
	document.all("txtTelNo").value="";
	document.all("txtPinCode").value="";
	document.all("txtEntryBy").value="";
	document.all("txtAuthBy").value="";
	document.all("txtEntryOn").value="dd/mm/yyyy";
	document.all("txtAuthOn").value="dd/mm/yyyy";
	document.all("cmdSave").disabled=false;
	document.all("cmdUpdate").disabled=true;
	document.all("txtFranchiseCode").readOnly=false;
	document.all("cmdAuthorise").disabled=true;
	document.all("cmdEditedUpdate").disabled=true;
	document.all("cmdEdit").disabled=true;
	document.all("chkCCFlag").checked=false;
	body_onload();
	document.all("txtFranchiseCode").focus();
  }
  function EditEmail()
  {
  		document.all("txtEmail").readOnly=false;
  		document.all("cmdEditedUpdate").disabled=false;
  		document.all("chkCCFlag").disabled=false;
  		document.all("txtEmail").focus();
  		return false;
  }

function validateMail()
{
	if(document.all("txtEmail").value=="")
	{
	alert("Enter Emali Id");
	return false;
	}
	return true;
}	

function ValidateEmailId(Ctrl,sEmailId)
{
	//ErrorHandlerPageName = "NSDL/Scripts/CMAccnt.js";
	//ErrorHandlerFunctionName = "ValidateEmailId";

	if(sEmailId.length ==0)
		return;
	
	if(	(sEmailId.indexOf("@") == 0)||
		(sEmailId.indexOf("@") < 0)||
		(sEmailId.indexOf(".") < 0)||
		(sEmailId.indexOf("@@") >= 0)||
		(sEmailId.indexOf("@.") >= 0)||
		(sEmailId.indexOf(".@") >= 0)||
		(sEmailId.indexOf("..") >= 0)||
		(sEmailId.indexOf("_@") >= 0)||
		(sEmailId.indexOf("@_") >= 0)||
		(sEmailId.indexOf("_.") >= 0)||
		(sEmailId.indexOf("._") >= 0)||
		(sEmailId.indexOf("__") >= 0) ||
		(sEmailId.indexOf("#") > 0) || (sEmailId.indexOf("~") > 0)|| (sEmailId.indexOf("`") > 0) ||
		(sEmailId.indexOf("!") > 0) || (sEmailId.indexOf("$") > 0)|| (sEmailId.indexOf("%") > 0) ||
		(sEmailId.indexOf("^") > 0) || (sEmailId.indexOf("&") > 0)|| (sEmailId.indexOf("*") > 0) ||
		(sEmailId.indexOf("(") > 0) || (sEmailId.indexOf(")") > 0)|| (sEmailId.indexOf("[") > 0) ||
		(sEmailId.indexOf("{") > 0) || (sEmailId.indexOf("}") > 0)|| (sEmailId.indexOf("]") > 0) ||
		(sEmailId.indexOf(",") > 0) || (sEmailId.indexOf(";") > 0)|| (sEmailId.indexOf(":") > 0) ||
		(sEmailId.indexOf("'") > 0) || (sEmailId.indexOf("?") > 0)|| (sEmailId.indexOf("/") > 0) ||
		(sEmailId.indexOf("+") > 0) || (sEmailId.indexOf("=") > 0)|| (sEmailId.indexOf("|") > 0) ||
		(sEmailId.indexOf("\\") > 0) || (sEmailId.indexOf("<") > 0)|| (sEmailId.indexOf(">") > 0) 
		)
	{
		alert("Invalid Email Id");
		Ctrl.focus();
		return;
	}
	
	var FirstOccur = sEmailId.indexOf("@");
	var LastOccur = sEmailId.lastIndexOf("@");

	if(FirstOccur != LastOccur)
		{
		alert("Invalide Email Id");
		Ctrl.focus();
		return;
	}
	
	var LastDOTOccur = sEmailId.lastIndexOf(".");
	var LastATOccur = sEmailId.lastIndexOf("@");
	
	if (((LastDOTOccur + 1)== sEmailId.length) ||
		((LastATOccur + 1) == sEmailId.length))
	{
		alert("Invalid Email Id");
		Ctrl.focus();
	}
	if(sEmailId.indexOf(".") == 0)
	{
		alert("Invalid Email Id, Email id should not start with dot.");			
		Ctrl.focus();
	}
	else if(sEmailId.indexOf(" ", 0) > 0)
	{
		alert("Invalid Email Id, Space(s) are not allowed");			
		Ctrl.focus();
	}
	return;
}

		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 52%; POSITION: absolute; TOP: 10px; HEIGHT: 399px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE style="WIDTH: 942px; HEIGHT: 360px">
					<TR>
						<TD style="WIDTH: 760px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"
								Font-Size="X-Small" Font-Bold="True" Width="413px" ForeColor="Blue"> Franchise Master</asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<td style="WIDTH: 760px" vAlign="top">
							<table style="WIDTH: 939px; HEIGHT: 336px" border="0">
								<tr>
									<td style="WIDTH: 930px" vAlign="top">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 912px; BORDER-BOTTOM: 1px solid; HEIGHT: 338px"
											borderColor="aliceblue">
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 23px">Franchise Code</TD>
												<TD style="WIDTH: 336px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtFranchiseCode" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="1"
														type="text" maxLength="15" size="12" name="txtFranchiseCode" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD id="tdPaging" style="WIDTH: 100px" runat="server"></SPAN>Franchise Code</SPAN></TD>
												<TD><INPUT class="InputText" id="txtSearchCode" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="20"
														type="text" maxLength="15" size="20" name="txtSearchCode" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 23px">Franchise Name</TD>
												<TD style="WIDTH: 336px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtFranchiseName" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="125" size="41" name="txtFranchiseName" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 100px">Franchise Name</TD>
												<TD><INPUT class="InputText" id="txtSearchName" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="21"
														type="text" maxLength="125" size="41" name="txtSearchName" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 23px">Contact Person</TD>
												<TD style="WIDTH: 336px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtContactPerson" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="3"
														type="text" maxLength="50" size="41" name="txtContactPerson" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD align="right" colSpan="2"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E" onclick="NewEntry();"
														tabIndex="22" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="return ClearControls();" tabIndex="23" type="button" value="Clear" name="cmdClear" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 23px">Address 1</TD>
												<TD style="WIDTH: 336px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtAddress1" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="4"
														type="text" maxLength="50" size="41" name="txtAddress1" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD id="trPaging" colSpan="2" runat="server"><asp:button id="cmdFirst" accessKey="(" tabIndex="24" runat="server" CssClass="InputButton"
														Width="20px" Height="18px" Text="<<"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="<" tabIndex="25" runat="server" CssClass="Inputbutton" Width="20px"
														Height="18px" Text="<" CausesValidation="False"></asp:button>&nbsp;Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>Of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" accessKey=">" tabIndex="26" runat="server" CssClass="Inputbutton" Width="20px"
														Height="18px" Text=">" CausesValidation="False"></asp:button>&nbsp;
													<asp:button id="cmdLast" accessKey=")" tabIndex="27" runat="server" CssClass="InputButton" Width="20px"
														Height="18px" Text=">>"></asp:button><INPUT id="HdnSrNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnSrNo"
														runat="server">
													<asp:label id="lblMessage" runat="server" Width="140px" ForeColor="Red" Height="8px">Label</asp:label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 15px">Address 2</TD>
												<TD style="WIDTH: 336px" colSpan="2"><INPUT class="InputText" id="txtAddress2" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="5"
														type="text" maxLength="50" size="41" name="txtAddress2" runat="server"></TD>
												<TD style="HEIGHT: 194px" vAlign="top" colSpan="2" rowSpan="8">
													<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 168px"><asp:xml id="XMlFranchiseDetails" runat="server" TransformSource="css/ViewFranchiseDetails.xslt"></asp:xml></DIV>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 14px">Address 3</TD>
												<TD style="WIDTH: 336px; HEIGHT: 14px" colSpan="2"><INPUT class="InputText" id="txtAddress3" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="6"
														type="text" maxLength="50" size="41" name="txtAddress3" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 24px">Address 4</TD>
												<TD style="WIDTH: 336px" colSpan="2"><INPUT class="InputText" id="txtAddress4" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="7"
														type="text" maxLength="50" size="41" name="txtAddress4" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 24px">Pin code</TD>
												<TD style="WIDTH: 336px; HEIGHT: 24px" colSpan="2"><INPUT class="InputText" id="txtPinCode" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="8"
														type="text" maxLength="6" size="24" name="txtPinCode" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 18px">Phone</TD>
												<TD style="WIDTH: 336px; HEIGHT: 18px" colSpan="2"><INPUT class="InputText" id="txtTelNo" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="9"
														type="text" maxLength="15" size="24" name="txtTelNo" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 26px">PAN</TD>
												<TD style="WIDTH: 336px; HEIGHT: 26px" colSpan="2"><INPUT class="InputText" id="txtPAN" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="10" type="text"
														maxLength="10" size="24" name="txtPAN" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 24px">E-mail&nbsp;&nbsp;</TD>
												<TD style="WIDTH: 187px"><INPUT class="InputText" id="txtEmail" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="11"
														type="text" maxLength="45" size="24" name="txtEmail" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 102px" colSpan="2"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 24px">Allow Client Mails</TD>
												<TD><INPUT id="chkCCFlag" type="checkbox" name="chkCCFlag" tabIndex="11" runat="server">&nbsp;<INPUT class="InputButton" id="cmdEdit" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
														onclick="EditEmail();" tabIndex="11" type="button" value="Edit" name="cmdEdit">
													<INPUT class="InputButton" onclick="return validateMail();" id="cmdEditedUpdate" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="U" tabIndex="11" type="submit" value="Update" name="cmdEditedUpdate" runat="server">
												</TD>
												<TD style="WIDTH: 102px; HEIGHT: 24px" colSpan="2"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 19px">Entry By</TD>
												<TD style="WIDTH: 459px; HEIGHT: 19px" colSpan="3"><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="12"
														readOnly type="text" maxLength="8" size="8" name="txtEntryBy" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
													On <INPUT class="InputText" id="txtEntryOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
														readOnly type="text" maxLength="10" size="8" value="dd/mm/yyyy " name="txtEntryOn" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 101px; HEIGHT: 24px">Authorise&nbsp;By</TD>
												<TD style="WIDTH: 459px" colSpan="3"><INPUT class="InputText" id="txtAuthBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
														readOnly type="text" maxLength="8" size="8" name="txtAuthBy" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;On
													<INPUT class="InputText" id="txtAuthOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
														readOnly type="text" maxLength="10" size="8" value="dd/mm/yyyy " name="txtAuthOn" runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 450px" align="right" colSpan="3">&nbsp;&nbsp; <INPUT id="hdnStatus" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
														size="1" name="hdnStatus" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="NewEntry();" tabIndex="16" type="button" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return ValidateEntry();" tabIndex="17" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
														onclick="return ValidateEntry();" tabIndex="18" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="InputButton" id="cmdAuthorise" style="WIDTH: 88px; HEIGHT: 20px" accessKey="A"
														onclick="return ValidateEntry();" tabIndex="19" type="submit" value="Authorise" name="cmdAuthorise" runat="server"></TD>
												<TD style="WIDTH: 100px" align="right"></TD>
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

<%@ Page language="c#" Codebehind="frmFranchiseMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CORE.frmFranchiseMaster" %>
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
		document.all("cmdSave").disabled=true;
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
		
		if(document.all("txtFranchiseCode").value == "")
		{
		document.all("cmdAuthorise").disabled=true;
		}
		
	}
	function ClearControls()
	{
		document.all("txtSearchCode").value="";
		document.all("txtSearchName").value="";
	}
	function ValidateEntry()
	{
	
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
					
					e.onblur = new Function ("ValidateEmailId(document.all('txtEmail'),document.all('txtEmail').					value)");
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
	document.all("txtFranchiseName").focus();

  }
	
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 52%; POSITION: absolute; TOP: 10px; HEIGHT: 399px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE style="WIDTH: 942px; HEIGHT: 360px">
					<TR>
						<TD style="WIDTH: 760px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" ForeColor="Blue" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"> Franchise Master</asp:label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					</TR>
					<TR>
						<td style="WIDTH: 760px" vAlign="top">
							<table style="WIDTH: 939px; HEIGHT: 336px" border="0">
								<tr>
									<td style="WIDTH: 930px" vAlign="top">
										<table style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 912px; BORDER-BOTTOM: 1px solid; HEIGHT: 338px"
											borderColor="aliceblue">
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 23px">Franchise Code</TD>
												<TD style="WIDTH: 359px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtFranchiseCode" style="WIDTH: 104px; HEIGHT: 20px" tabIndex="1"
														readOnly type="text" maxLength="80" size="12" name="txtFranchiseCode" runat="server"></TD>
												<TD id="tdPaging" style="WIDTH: 100px" runat="server"></SPAN>Franchise Code</SPAN></TD>
												<TD><INPUT class="InputText" id="txtSearchCode" style="WIDTH: 152px; HEIGHT: 20px" tabIndex="20"
														type="text" maxLength="5" size="20" name="txtSearchCode" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 23px">Franchise Name</TD>
												<TD style="WIDTH: 359px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtFranchiseName" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="2"
														type="text" maxLength="125" size="41" name="txtFranchiseName" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 100px">Franchise Name</TD>
												<TD><INPUT class="InputText" id="txtSearchName" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="21"
														type="text" maxLength="125" size="41" name="txtSearchName" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 23px">Cotact Person</TD>
												<TD style="WIDTH: 359px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtContactPerson" style="WIDTH: 282px; HEIGHT: 20px" tabIndex="3"
														type="text" maxLength="50" size="41" name="txtContactPerson" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD align="right" colSpan="2"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="22"
														type="submit" value="Search" name="cmdSearch" runat="server" accessKey="E">&nbsp;<INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ClearControls();"
														tabIndex="23" type="button" value="Clear" name="cmdClear" runat="server" accessKey="C"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 23px">Address 1</TD>
												<TD style="WIDTH: 359px; HEIGHT: 23px" colSpan="2"><INPUT class="InputText" id="txtAddress1" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="4"
														type="text" maxLength="50" size="41" name="txtAddress1" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD colSpan="2" id="trPaging" runat="server"><asp:button id="cmdFirst" accessKey="(" runat="server" CssClass="InputButton" Width="20px" Text="<<"
														Height="18px" tabIndex="24"></asp:button>&nbsp;<asp:button id="CmdPrev" accessKey="<" runat="server" Width="20px" CssClass="Inputbutton" Height="18px"
														Text="<" CausesValidation="False" tabIndex="25"></asp:button>&nbsp;Page
													<asp:label id="currentpg" runat="server" Width="21px">1</asp:label>Of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">1</asp:label><asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" CssClass="Inputbutton" Height="18px"
														Text=">" CausesValidation="False" tabIndex="26"></asp:button>&nbsp;
													<asp:button id="cmdLast" accessKey=")" runat="server" CssClass="InputButton" Width="20px" Text=">>"
														Height="18px" tabIndex="27"></asp:button><INPUT id="HdnSrNo" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="HdnSrNo"
														runat="server">
													<asp:label id="lblMessage" runat="server" ForeColor="Red" Width="140px" Height="8px">Label</asp:label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 15px">Address 2</TD>
												<TD style="WIDTH: 359px" colSpan="2"><INPUT class="InputText" id="txtAddress2" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="5"
														type="text" maxLength="50" size="41" name="txtAddress2" runat="server"></TD>
												<TD style="HEIGHT: 172px" vAlign="top" colSpan="2" rowSpan="8">
													<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 168px"><asp:xml id="XMlFranchiseDetails" runat="server" TransformSource="css/ViewFranchiseDetails.xslt"></asp:xml></DIV>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 14px">Address 3</TD>
												<TD style="WIDTH: 359px; HEIGHT: 14px" colSpan="2"><INPUT class="InputText" id="txtAddress3" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="6"
														type="text" maxLength="50" size="41" name="txtAddress3" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 24px">Address 4</TD>
												<TD style="WIDTH: 359px" colSpan="2"><INPUT class="InputText" id="txtAddress4" style="WIDTH: 283px; HEIGHT: 20px" tabIndex="7"
														type="text" maxLength="50" size="41" name="txtAddress4" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 24px">Pin code</TD>
												<TD style="WIDTH: 359px; HEIGHT: 24px" colSpan="2"><INPUT class="InputText" id="txtPinCode" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="8"
														type="text" maxLength="6" size="24" name="txtPinCode" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 18px">Phone</TD>
												<TD style="WIDTH: 359px; HEIGHT: 18px" colSpan="2"><INPUT class="InputText" id="txtTelNo" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="9"
														type="text" maxLength="15" size="24" name="txtTelNo" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 26px">PAN</TD>
												<TD style="WIDTH: 359px; HEIGHT: 26px" colSpan="2"><INPUT class="InputText" id="txtPAN" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="10" type="text"
														maxLength="10" size="24" name="txtPAN" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 24px">E-mail&nbsp;&nbsp;</TD>
												<TD style="WIDTH: 187px"><INPUT class="InputText" id="txtEmail" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="11"
														type="text" maxLength="45" size="24" name="txtEmail" runat="server">&nbsp;<FONT color="red">*</FONT></TD>
												<TD style="WIDTH: 102px" colSpan="2"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 96px; HEIGHT: 19px">Entry By</TD>
												<TD style="WIDTH: 459px; HEIGHT: 19px" colSpan="3"><INPUT class="InputText" id="txtEntryBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="12"
														readOnly type="text" maxLength="8" size="8" name="txtEntryBy" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
													On <INPUT class="InputText" id="txtEntryOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="13"
														readOnly type="text" maxLength="10" size="8" value="dd/mm/yyyy " name="txtEntryOn" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 95px; HEIGHT: 24px">Authorise&nbsp;By</TD>
												<TD style="WIDTH: 459px" colSpan="3"><INPUT class="InputText" id="txtAuthBy" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="14"
														readOnly type="text" maxLength="8" size="8" name="txtAuthBy" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;On
													<INPUT class="InputText" id="txtAuthOn" style="WIDTH: 80px; HEIGHT: 20px" tabIndex="15"
														readOnly type="text" maxLength="10" size="8" value="dd/mm/yyyy " name="txtAuthOn" runat="server"></TD>
												<TD></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="3"><INPUT id="hdnStatus" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
														size="1" name="hdnStatus" runat="server"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" onclick="NewEntry();"
														tabIndex="16" type="button" value="New" name="cmdNew" runat="server" accessKey="N">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateEntry();"
														tabIndex="17" type="submit" value="Save" name="cmdSave" runat="server" accessKey="S">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateEntry();"
														tabIndex="18" type="submit" value="Update" name="cmdUpdate" runat="server" accessKey="U">&nbsp;<INPUT class="InputButton" id="cmdAuthorise" style="WIDTH: 88px; HEIGHT: 20px" onclick="return ValidateEntry();"
														tabIndex="19" type="submit" value="Authorise" name="cmdAuthorise" runat="server" accessKey="A"></TD>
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

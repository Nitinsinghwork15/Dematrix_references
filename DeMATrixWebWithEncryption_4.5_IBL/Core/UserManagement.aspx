<%@ Page language="c#" Codebehind="UserManagement.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.UserManagement" %>
<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>UserManagement</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		function cmdClear_onClick()
		{
			document.all("txtUserName").value = "";
			document.all("txtUserID").value = "";
			document.all("txtLocation").value = "";
			document.all("lstStatus").SelectedIndex = 0;
			
		}
		
		function fToggleFilterTbl()
			{
				var ele = document.all('pnlFilterUser');			
				if (ele.style.display == 'none')
				{
					ele.style.display = 'block';
					ele.style.visibility = 'visible';
				}
				else 
				{
					ele.style.display = 'none';
					ele.style.visibility = 'hidden';
				}		
			}
			function fHideFilterTbl()
			{
				var ele = document.all('pnlFilterUser');			
					ele.style.display = 'none';
					ele.style.visibility = 'hidden';
				
			}
		function pass()
		{
		document.all("txtPassword").value="";
		document.all("txtPassword2").value="";
		}
		
		function CheckValidity()
		{
		
		var sErrors="";
			
			if(document.all("ChkCdsl").checked==true)
				{
					if(document.all("txtCDSLdate").value =='dd/mm/yyyy' || document.all("txtCDSLdate").value =='')
						sErrors="Please Enter Valid CDSL Validity" + "\n";
				}
				
			if(document.all("ChkNcfm").checked==true)
				{
					if(document.all("txtNCFMdate").value =='dd/mm/yyyy' || document.all("txtNCFMdate").value =='')
						sErrors +="Please Enter Valid NCFM Validity" ;
				}
			
			if(document.all("txtNCFMdate").value == "dd/mm/yyyy" || document.all("txtNCFMdate").value == "")
			{	
			}
			else
			{
				document.all("ChkNcfm").checked=true
			}
		
			if(document.all("txtCDSLdate").value == "dd/mm/yyyy" || document.all("txtCDSLdate").value =="")
			{
			}
			else
			{
					document.all("ChkCdsl").checked=true
			}
				

		 if(document.all("ChkIpRestrict").checked==true)
		 {
		    if(document.all("TxtIP").Text=="")
		    {
		       sErrors+="Please Enter The Valid IP Address" +"\n";
		       
		    }
		 }
		  
		 if(document.all("ChkCdsl").checked==true)
		 {
		    if(document.all("txtNCFMdate").Text=="dd/mm/yyyy")
		    {
		       sErrors+="Please Enter The Valid Validation Date For CDSL Certification"+"\n";
		    
		    }
		 }
		 
		 if(document.all("ChkNcfm").checked==true)
		 {
		    if(document.all("txtCDSLdate").Text=="dd/mm/yyyy")
		    {
		       sErrors+="Please Enter The Valid Validation Date For NCFM Certification";
		    }
		 }
		 
		 	if(sErrors=="")
				return true;
			else
				{
					alert(sErrors);
					return false;
				}
		}
		
		function IPStateChanged()
		{
		  if( document.all("ChkIpRestrict").checked==true) 
		  {
		   
		   document.all("TxtIP").Visible=true;
		//   alert("Enabled True");
		  }
		  else
		  {
		    document.all("TxtIP").Visible=false;
		  //  alert("Enabled False");
		  }
		  
		}
			
		function pnlFilterUser_click()
		{
			var ele = document.all("pnlFilterUser");
			var ele1 = document.all("pnlFilterUserHide");
			
			if(ele.style.display == "none")
			{
				ele.style.display = "block";				
			}
			else
			{
				ele.style.display = "none";							
			}		
		}
		function enableDisableRights()
		{  
			if(document.all("hdnUserCategoryCode").value == "2")
			{
				document.all("cmdAccessRights").disabled=true;
				document.all("cmdFranchiseRights").disabled=false;
			}
			else
			{
				//document.all("cmdAccessRights").disabled=false;
				document.all("cmdFranchiseRights").disabled=true;	
			}
		}
		function cmdSaveUser_onClick()
		{ 
			if(document.all("selectedPanel").value=="pnlEditUser ")
			{
				if(document.all("hdnUserCategoryCode").value == "2")
				{
					if(document.all('lstUserCategory').value != "2")
					{
						if(confirm("Do you want to remove all franchisees rights of this user and proceed to continue?"))
							return true;
						return false;
					}
				}
				else
				{
					if(document.all('lstUserCategory').value == "2")
					{
						if(confirm("Do you want to remove all access rights of this user and proceed to continue?"))
							return true;
						return false;
					}
				}
            }
            var ENABLE_TWO_FACTOR_AUTH = getKeyValueSetting('ENABLE_TWO_FACTOR_AUTH', 'SYS');

            if (ENABLE_TWO_FACTOR_AUTH.trim().toUpperCase() == 'Y') {
                var priPhoneValue = document.getElementById("txtContactNumber").value.trim();
                //if (priPhone == "M" && document.getElementById("txtHldrCountry").value.trim().toUpperCase() == "INDIA") {
                if (priPhoneValue.length == 10) {
                    var sMobNumbers = getKeyValueSetting('MOBILE_NO_START_DIGIT', 'SYS');
                    var arr = new Array();
                    var iCnt = 0;

                    if (sMobNumbers != "") {
                        arr = sMobNumbers.split(",");
                        var j = 0;
                        for (j = 0; j < arr.length; j++) {
                            if (arr[j] == priPhoneValue.substring(0, 1)) {
                                iCnt = 1;
                            }
                        }
                        if (iCnt == 0) {
                            sErrors += "Invalid Mobile number start digit";
                        }
                    }
                    //}
                    else {
                        sErrors += "Invalid Mobile number start digit";
                    }

                    if (sErrors == "")
                        return true;
                    else {
                        alert(sErrors);
                        return false;
                    }
                } else {
                    alert("Mobile Number must be of 10 digits");
                }
            }
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				if (e.name == "txtCDSLdate" || e.name == "txtNCFMdate") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				/*if (e.name == "txtUserId") 
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				} */
			}
			return true;
		}


		</script>
</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);enableDisableRights()" topMargin="0">
		<INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnHelpFileName" value="Help/1033/ps_p10_A_ManageUsers.htm"
			size="1" type="hidden">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px"
			DESIGNTIMEDRAGDROP="1141">
			<TABLE width="100%" align="center">
				<FORM id="Form1" runat="server">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="533px" Font-Size="X-Small" Font-Bold="True"
								CssClass="pagetitle"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="527px" CssClass="LabelError" EnableViewState="False"
								ForeColor="Red"></asp:label></TD>
					</TR>
					<TR>
					</TR>
			</TABLE>
			<TABLE>
				<TR>
					<TD vAlign="top" colSpan="7"><asp:button accessKey="V" id="cmdViewUsers" runat="server" Width="90px" CssClass="Inputbutton"
							Height="20px" CausesValidation="False" Text="View Users"></asp:button>&nbsp;<asp:button id="cmdNew" runat="server" Width="90px" CssClass="Inputbutton" Height="20px" CausesValidation="False"
							Text="Add User"></asp:button>&nbsp;<asp:button accessKey="M" id="cmdEdit" runat="server" Width="90px" CssClass="Inputbutton" Height="20px"
							CausesValidation="False" Text="Modify User"></asp:button>&nbsp;<asp:button id="cmdAccessRights" runat="server" Width="90px" CssClass="Inputbutton" Height="20px"
							CausesValidation="False" Text="Access rights"></asp:button>&nbsp;<asp:button id="cmdLocationRights" runat="server" Width="90px" CssClass="Inputbutton" Height="20px"
							CausesValidation="False" Text="Location rights"></asp:button>&nbsp;<asp:button id="cmdFranchiseRights" runat="server" Width="88px" CssClass="Inputbutton" Height="20px"
							CausesValidation="False" Text="Franchise rights"></asp:button>&nbsp;<asp:button id="cmdClientRights" runat="server" Width="60px" CssClass="InputButton" Height="20px"
							CausesValidation="False" Text="Client rights" Visible="False"></asp:button>&nbsp;<INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnUserCategoryCode" size="1" type="hidden"
							name="hdnUserCategoryCode" runat="server"> <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnIsViewOnly" size="1" type="hidden" name="hdnIsViewOnly"
							runat="server"> <INPUT style="WIDTH: 25px; HEIGHT: 19px" id="hdnLastModifiedDate" size="1" type="hidden"
							name="Hidden1" runat="server"> <INPUT style="WIDTH: 35px; HEIGHT: 18px" id="selectedPanel" size="1" type="hidden" name="selectedPanel"
							runat="server"><INPUT style="WIDTH: 45px; HEIGHT: 18px" id="selectedItem" size="2" type="hidden" name="selectedItem"
							runat="server"> <INPUT style="WIDTH: 34px; HEIGHT: 19px" id="hdnLastModifyLocations" size="1" type="hidden"
							name="hdnLastModifyLocations" runat="server"> <INPUT style="WIDTH: 30px; HEIGHT: 19px" id="hdnLastModifyRoles" size="1" type="hidden"
							name="hdnLastModifyRoles" runat="server"> <INPUT style="WIDTH: 30px; HEIGHT: 19px" id="hdnLastModifyFranchise" size="1" type="hidden"
							name="hdnLastModifyFranchise" runat="server">
							 <INPUT style="WIDTH: 30px; HEIGHT: 19px" id="hdnSecurityKeyValue" size="1" type="hidden"
							name="hdnSecurityKeyValue" runat="server">
							</TD>
					<TD style="HEIGHT: 12px" vAlign="top" colSpan="4"></TD>
				</TR>
			</TABLE></TR><TR>
				<TD style="BORDER-RIGHT: #567878 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
					<TABLE style="BORDER-RIGHT: #567878 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; WIDTH: 640px; BORDER-BOTTOM: #999999 1px solid; HEIGHT: 76px"
						id="pnlFilterUser" border="0" width="640" runat="server">
						<TR>
							<TD style="HEIGHT: 23px" colSpan="5"><B><U>Search Input:</U></B></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 66px"><FONT color="#000099">User name</FONT></TD>
							<TD style="WIDTH: 227px"><asp:textbox id="txtUserName" runat="server" Width="170px" CssClass="inputText" Height="20px"
									MaxLength="50"></asp:textbox></TD>
							<TD style="WIDTH: 59px"><FONT color="#000099">User ID</FONT></TD>
							<TD style="WIDTH: 95px"><asp:textbox id="txtUserID" runat="server" Width="100px" CssClass="inputText" Height="20px" MaxLength="8"></asp:textbox></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 66px"><FONT color="#000099">Location</FONT></TD>
							<TD style="WIDTH: 227px"><asp:textbox id="txtLocation" runat="server" Width="100px" CssClass="inputText" Height="20px"
									MaxLength="50"></asp:textbox>&nbsp;<INPUT style="WIDTH: 20px; HEIGHT: 20px" id="cmdLocationHelpList" class="inputButton" onclick="cmdLocationHelpList_Onclick();"
									value="..." type="button"> <INPUT style="WIDTH: 16px; HEIGHT: 19px" id="hdnSessionId" size="1" type="hidden" name="Hidden1"
									runat="server">
							</TD>
							<TD style="WIDTH: 59px"><FONT color="#000099">Status</FONT></TD>
							<TD style="WIDTH: 95px"><asp:dropdownlist id="lstStatus" runat="server" Width="100px" CssClass="inputText" Height="20px"></asp:dropdownlist></TD>
							<TD align="right">&nbsp;<asp:button accessKey="E" id="cmdSearchUser" runat="server" Width="80px" CssClass="InputButton"
									Height="20px" CausesValidation="False" Text="Search"></asp:button>&nbsp;<INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"
									onclick="cmdClear_onClick()" value="Clear" type="button" name="cmdClear"></TD>
						</TR>
					</TABLE>
				</TD>
			</TR>
			<TR>
				<TD>
					<TABLE style="WIDTH: 640px; HEIGHT: 236px" id="pnlSearchUser" border="0" cellSpacing="0"
						cellPadding="0" width="640" runat="server">
						<TR>
							<TD style="WIDTH: 349px; HEIGHT: 19px" vAlign="top" colSpan="6"><B><U>Search Result:</U></B></FONT></TD>
							<TD style="WIDTH: 87px; HEIGHT: 19px" vAlign="top"></TD>
							<TD style="WIDTH: 9px; HEIGHT: 19px" vAlign="top" colSpan="4"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 565px; HEIGHT: 8px" colSpan="11"><asp:datagrid id="DGUsers" runat="server" Width="640px" ForeColor="Black" Height="132px" DataKeyField="USER_ID"
									OnItemCommand="DataGrid_ItemCommand" AutoGenerateColumns="False" AllowPaging="True" OnPageIndexChanged="DataGrid_PageChange">
									<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>
									<ItemStyle Font-Size="Smaller" Width="10%" BackColor="#AABBCC"></ItemStyle>
									<HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>
									<Columns>
										<asp:TemplateColumn></asp:TemplateColumn>
										<asp:ButtonColumn DataTextField="USER_ID" HeaderText="USER ID" CommandName="select"></asp:ButtonColumn>
										<asp:BoundColumn DataField="NAME" HeaderText="NAME"></asp:BoundColumn>
										<asp:BoundColumn DataField="LOCATION_ID" HeaderText="LOCATION"></asp:BoundColumn>
										<asp:BoundColumn DataField="STATUS" HeaderText="STATUS"></asp:BoundColumn>
										<asp:BoundColumn DataField="USER_CATEGORY_CODE" HeaderText="USER_CATEGORY_CODE" Visible="False"></asp:BoundColumn>
										<asp:BoundColumn DataField="IS_VIEWONLY" HeaderText="IS_VIEWONLY" Visible="False"></asp:BoundColumn>
									</Columns>
									<PagerStyle NextPageText="Next &amp;gt;" PrevPageText="&amp;lt; Previous "></PagerStyle>
								</asp:datagrid></TD>
						</TR>
						<TR style="DISPLAY: none; visiblity: hidden">
							<TD style="WIDTH: 349px" colSpan="6"><FONT color="#330099">Mark all selected users as 
									&nbsp;
									<asp:dropdownlist id="lstUserStatusEdit" runat="server" Width="119px" CssClass="inputText">
										<asp:ListItem Value="A">Active</asp:ListItem>
										<asp:ListItem Value="S">Suspended</asp:ListItem>
										<asp:ListItem Value="B">Blocked</asp:ListItem>
									</asp:dropdownlist></FONT></TD>
							<TD style="WIDTH: 87px"></TD>
							<TD colSpan="3"></TD>
							<TD style="WIDTH: 3px"></TD>
						</TR>
						<TR style="DISPLAY: none; visiblity: hidden">
							<TD style="WIDTH: 349px" colSpan="6"></TD>
							<TD style="WIDTH: 87px"><asp:button accessKey="S" id="cmdSaveStatus" runat="server" Width="80px" CssClass="inputbutton"
									Height="20px" Text="Save"></asp:button></TD>
							<TD colSpan="3"></TD>
							<TD style="WIDTH: 3px"></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 565px" colSpan="11">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
								<asp:label id="lblClientOperationName" runat="server" Width="152px"></asp:label></TD>
						</TR>
					</TABLE>
					<TABLE style="WIDTH: 68.8%; HEIGHT: 350px" id="pnlAddModifyUser" border="0" cellSpacing="0"
						cellPadding="0" runat="server">
						<TR>
							<TD style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; WIDTH: 598px; BORDER-BOTTOM: #999999 1px solid">
								<TABLE style="WIDTH: 632px; HEIGHT: 335px" width="632">
                                    <tr>
                                        <TD style="WIDTH: 140px; HEIGHT: 22px"><FONT color="#000099">LDAP User ID</FONT></TD>
										<TD style="WIDTH: 181px; HEIGHT: 22px"><asp:textbox id="txtLDAPUserId" tabIndex="2" runat="server" Width="170px" CssClass="InputText" Height="20px"
												MaxLength="50" AutoPostBack="True"></asp:textbox></TD>
                                        <TD style="WIDTH: 140px"></TD>
                                        <TD style="WIDTH: 181px; HEIGHT: 13px"><FONT color="#000099"></FONT></TD>
                                    </tr>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">User Id:</FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtUserID2" tabIndex="1" runat="server" Width="170px" CssClass="InputText" Height="20px"
												MaxLength="8"></asp:textbox></TD>
										<TD style="WIDTH: 140px"><FONT style="COLOR: red" color="#000099">*
												<asp:requiredfieldvalidator id="RequiredFieldValidator1" runat="server" Width="74px" Height="4px" ControlToValidate="txtUserID2"></asp:requiredfieldvalidator><asp:regularexpressionvalidator id="RegularExpressionValidator2" runat="server" Width="108px" ControlToValidate="txtUserID2"
													ValidationExpression="\w*" ErrorMessage="Invalid Format"></asp:regularexpressionvalidator></FONT></TD>
										<TD style="WIDTH: 181px; HEIGHT: 13px"><FONT color="#000099"></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">Name: </FONT>
										</TD>
										<TD style="WIDTH: 186px; HEIGHT: 13px"><asp:textbox id="txtUserName2" tabIndex="1" runat="server" Width="170px" CssClass="inputText"
												Height="20px" MaxLength="50"></asp:textbox></TD>
										<TD style="WIDTH: 140px; COLOR: red; HEIGHT: 13px">*
											<asp:requiredfieldvalidator id="RequiredFieldValidator3" runat="server" Height="3px" ControlToValidate="txtUserName2"></asp:requiredfieldvalidator></TD>
										<TD style="WIDTH: 181px; HEIGHT: 13px"><asp:regularexpressionvalidator id="RegularExpressionValidator3" runat="server" ControlToValidate="txtPassword"
												ValidationExpression="\w*" ErrorMessage="Invalid Password Format."></asp:regularexpressionvalidator></TD>
									</TR>
									<TR id="passwordrow" runat="server">
										<TD style="WIDTH: 149px"><FONT color="#330099">Password:</FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtPassword" tabIndex="1" runat="server" Width="170px" CssClass="InputText"
												Height="20px" MaxLength="100" TextMode="Password"></asp:textbox><FONT color="#330099"></FONT></TD>
										<TD style="WIDTH: 140px"><font color="red">*</font><FONT color="#330099">Confirm 
												Password:</FONT></FONT></TD>
										<TD style="WIDTH: 181px"><FONT color="#330099"><asp:textbox id="txtPassword2" tabIndex="1" runat="server" Width="160px" CssClass="InputText"
													Height="20px" MaxLength="100" TextMode="Password"></asp:textbox><FONT color="red">*</FONT></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">Address 1:</FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtAddress1" tabIndex="1" runat="server" Width="170px" CssClass="InputText"
												Height="20" MaxLength="120"></asp:textbox><FONT color="#000099"></FONT></TD>
										<TD style="WIDTH: 140px"><FONT style="COLOR: red" color="#000099"><asp:requiredfieldvalidator id="RequiredFieldValidator2" runat="server" Width="128px" ControlToValidate="txtPassword2"></asp:requiredfieldvalidator></FONT></TD>
										<TD style="WIDTH: 181px"><FONT color="#000099"><asp:comparevalidator id="CompareValidator1" runat="server" Width="135px" ControlToValidate="txtPassword2"
													ControlToCompare="txtPassword"></asp:comparevalidator></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">Address 2:</FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtAddress2" tabIndex="1" runat="server" Width="170px" CssClass="InputText"
												Height="20px" MaxLength="120"></asp:textbox><FONT color="#000099"></FONT></TD>
										<TD style="WIDTH: 140px"><FONT color="#000099"><FONT color="#000099"></FONT></FONT></TD>
										<TD style="WIDTH: 181px"><FONT color="#000099"><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="HdnMinChar" size="1" type="hidden" name="HdnmChar"
													runat="server"><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="HdnMinNum" size="1" type="hidden" name="HdnmChar"
													runat="server"><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="HdnMinSpl" size="1" type="hidden" name="HdnmChar"
													runat="server"><INPUT style="WIDTH: 18px; HEIGHT: 19px" id="HdnPassLen" size="1" type="hidden" name="HdnmChar"
													runat="server"></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">Address 3:</FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtAddress3" tabIndex="1" runat="server" Width="171px" CssClass="InputText"
												Height="20" MaxLength="120"></asp:textbox><FONT color="#000099"></FONT></TD>
										<TD style="WIDTH: 140px"><FONT color="#000099"><FONT color="#000099"><BR>
												</FONT></FONT>
										</TD>
										<TD style="WIDTH: 181px"><FONT color="#000099"><asp:regularexpressionvalidator id="RegularExpressionValidator1" runat="server" Width="128px" ControlToValidate="txtemail"
													ValidationExpression="\w+([-+.]\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid E-Mail Id."></asp:regularexpressionvalidator></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">City:</FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtCity" tabIndex="1" runat="server" Width="100px" CssClass="InputText" Height="20px"
												MaxLength="50"></asp:textbox></TD>
										<TD style="WIDTH: 140px"><FONT color="#000099">E-Mail:</FONT>
										</TD>
										<TD style="WIDTH: 181px"><asp:textbox id="txtemail" tabIndex="2" runat="server" Width="170px" CssClass="InputText" Height="20px"
												MaxLength="50"></asp:textbox></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099">PIN:</FONT></TD>
										<TD style="WIDTH: 186px"><FONT color="#000099"><asp:textbox id="txtPIN" tabIndex="1" runat="server" Width="100px" CssClass="InputText" EnableViewState="False"
													Height="20px" MaxLength="6"></asp:textbox></FONT></TD>
										<TD style="WIDTH: 140px"><FONT color="#000099"><FONT color="#000099">Contact Number:</FONT></FONT></TD>
										<TD style="WIDTH: 181px"><FONT color="#000099"><asp:textbox id="txtContactNumber" tabIndex="2" runat="server" Width="100px" CssClass="InputText"
													Height="20px" MaxLength="14"></asp:textbox></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px"><FONT color="#000099"><FONT color="#000099">State:</FONT></FONT></TD>
										<TD style="WIDTH: 186px"><asp:textbox id="txtState" tabIndex="1" runat="server" Width="100px" CssClass="InputText" Height="20"
												MaxLength="50"></asp:textbox></TD>
										<TD style="WIDTH: 140px"><FONT color="#000099">Branch Location:</FONT></TD>
										<TD style="WIDTH: 181px"><asp:dropdownlist id=lstBranchLocation tabIndex=2 runat="server" Width="170px" Height="20px" DataValueField="LOCATION_ID" DataTextField="NAME" DataSource="<%# oDVLocations %>">
											</asp:dropdownlist></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px; HEIGHT: 17px"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099"><FONT color="#000099">IP 
																Restriction:</FONT></FONT></FONT></FONT>&nbsp;&nbsp;&nbsp;</FONT></TD>
										<TD style="WIDTH: 186px; HEIGHT: 17px"><INPUT onpropertychange="IPStateChanged()" id="ChkIpRestrict" type="checkbox" name="ChkIpRestrict"
												runat="server"><asp:textbox id="TxtIP" tabIndex="1" runat="server" Width="100px" CssClass="InputText" Height="20"
												MaxLength="50"></asp:textbox></TD>
										<TD style="WIDTH: 140px; HEIGHT: 17px"><FONT color="#000099">Status:</FONT></TD>
										<TD style="WIDTH: 181px; HEIGHT: 17px"><FONT color="#000099"><asp:dropdownlist id="lstStatus3" tabIndex="2" runat="server" Width="100px" Height="20px"></asp:dropdownlist></FONT></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px; HEIGHT: 22px"><SPAN style="FONT-SIZE: 10pt; COLOR: #993300; FONT-FAMILY: Arial; mso-fareast-font-family: 'Arial Unicode MS'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA"><SPAN style="COLOR: #000099"><FONT color="#000099"><FONT color="#000099">NCFM 
															Certified</FONT></FONT>:</SPAN></SPAN></TD>
										<TD style="WIDTH: 186px; HEIGHT: 22px" borderColor="#000099"><INPUT id="ChkNcfm" type="checkbox" name="ChkNcfm" runat="server"><INPUT style="WIDTH: 81px; HEIGHT: 20px" id="txtNCFMdate" class="inputtext" value="dd/mm/yyyy"
												maxLength="10" size="8" name="txtNCFMdate" runat="server"></TD>
										<TD style="WIDTH: 140px; HEIGHT: 22px"><SPAN style="FONT-SIZE: 10pt; COLOR: #993300; FONT-FAMILY: Arial; mso-fareast-font-family: 'Arial Unicode MS'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA"><SPAN style="COLOR: #000099">CDSL 
													Certified:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<SPAN style="FONT-SIZE: 10pt; COLOR: #993300; FONT-FAMILY: Arial; mso-fareast-font-family: 'Arial Unicode MS'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA"><SPAN style="COLOR: #000099"></SPAN></SPAN></SPAN></SPAN></TD>
										<TD style="WIDTH: 181px; HEIGHT: 22px"><SPAN style="FONT-SIZE: 10pt; COLOR: #993300; FONT-FAMILY: Arial; mso-fareast-font-family: 'Arial Unicode MS'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA"><SPAN style="COLOR: #000099"><INPUT id="ChkCdsl" type="checkbox" name="ChkCdsl" runat="server"></SPAN></SPAN><INPUT style="WIDTH: 81px; HEIGHT: 20px" id="txtCDSLdate" class="inputtext" value="dd/mm/yyyy"
												maxLength="10" size="8" name="txtCDSLdate" runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px; HEIGHT: 22px"><SPAN style="FONT-SIZE: 10pt; COLOR: #993300; FONT-FAMILY: Arial; mso-fareast-font-family: 'Arial Unicode MS'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA"><SPAN style="COLOR: #000099"><FONT color="#000099"><FONT color="#000099">View&nbsp;Only</FONT></FONT>:</SPAN></SPAN>
										</TD>
										<TD style="WIDTH: 186px; HEIGHT: 22px" borderColor="#000099"><INPUT onpropertychange="IPStateChanged()" id="ChkViewOnly" type="checkbox" name="ChkViewOnly"
												runat="server"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 149px; HEIGHT: 22px"><SPAN style="FONT-SIZE: 10pt; COLOR: #993300; FONT-FAMILY: Arial; mso-fareast-font-family: 'Arial Unicode MS'; mso-ansi-language: EN-US; mso-fareast-language: EN-US; mso-bidi-language: AR-SA"><SPAN style="COLOR: #000099">User 
													Category:</SPAN></SPAN>
										</TD>
										<TD style="WIDTH: 186px; HEIGHT: 22px" borderColor="#000099"><asp:dropdownlist id=lstUserCategory runat="server" Width="170px" Height="20px" DataValueField="USER_CATEGORY_CODE" DataTextField="USER_CATEGORY_DESCRIPTION" DataSource="<%# oDVUserCategory %>">
											</asp:dropdownlist></TD>
										<TD style="WIDTH: 140px; HEIGHT: 22px"></TD>
										<TD style="WIDTH: 181px; HEIGHT: 22px"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 440px; HEIGHT: 17px" colSpan="3"><FONT color="#000099"><asp:label id="lnlMsgAddModifyUser" runat="server" Width="284px" EnableViewState="False" ForeColor="Black"></asp:label></FONT></TD>
										<TD style="WIDTH: 181px; HEIGHT: 17px" align="right"><asp:button accessKey="S" id="cmdSaveUser" tabIndex="2" runat="server" Width="80px" CssClass="inputButton"
												Height="20px" Text="Save"></asp:button></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TABLE>
					<TABLE id="pnlAccessRights" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
						<TR>
							<TD style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
								<TABLE width="100%">
									<TR>
										<TD style="HEIGHT: 23px"><FONT color="#330099"><asp:button id="cmdDisplayRoleManager" runat="server" Width="100px" CssClass="InputButton" Height="20px"
													Text="Assign Roles "></asp:button><asp:button id="cmdDisplayOperationManager" runat="server" Width="100px" CssClass="InputButton"
													Height="20px" Text="Assign Operations"></asp:button>&nbsp;For User Id:
												<asp:textbox id="txtRoleUserId" runat="server" Width="115px" CssClass="InputText" Height="20px"
													MaxLength="8" ReadOnly="True"></asp:textbox>&nbsp;Name:
												<asp:textbox id="txtRoleUserName" runat="server" Width="173px" CssClass="InputText" Height="20px"
													MaxLength="50" ReadOnly="True"></asp:textbox></FONT></TD>
									</TR>
									<TR>
										<TD style="HEIGHT: 23px"><FONT color="#330099">Role&nbsp;Manager&nbsp;&nbsp;</FONT></TD>
									</TR>
									<TR>
										<TD>
											<TABLE id="pnlRoleManager" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
												<TR>
													<TD><FONT color="#330099"><asp:checkbox id="chkSelectAllRoles" runat="server" Text="Select All Roles" AutoPostBack="True"></asp:checkbox></FONT></TD>
												</TR>
												<TR>
													<TD><asp:checkboxlist id=ChkLstRoles runat="server" Width="100%" ForeColor="Black" DataValueField="ROLE_ID" DataTextField="NAME" DataSource="<%# oDVRolesDetails %>" RepeatColumns="4" RepeatDirection="Horizontal">
														</asp:checkboxlist></TD>
												</TR>
												<TR>
													<TD align="right"><asp:button id="cmdSaveRoles" runat="server" Width="80px" CssClass="inputButton" Height="20px"
															Text="Save"></asp:button></TD>
												</TR>
											</TABLE>
											<TABLE id="pnlOperationManager" border="0" cellSpacing="0" cellPadding="0" width="100%"
												runat="server">
												<TR>
													<TD style="WIDTH: 582px"><FONT color="#330099">Operation Manager</FONT></TD>
													<TD></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 379px" colSpan="2"><iewc:treeview id="TVOperation" runat="server" Width="100%"></iewc:treeview></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 582px"><asp:label id="lblMsgAccessRights" runat="server" Width="382px" ForeColor="Black"></asp:label></TD>
													<TD align="right"><asp:button id="cmdSaveOperations" DESIGNTIMEDRAGDROP="862" runat="server" Width="80px" CssClass="inputButton"
															Height="20px" Text="Save"></asp:button></TD>
												</TR>
											</TABLE>
										</TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TABLE>
					<TABLE id="pnlLocationRights" border="0" cellSpacing="0" cellPadding="0" width="100%" runat="server">
						<TR>
							<TD style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
								<TABLE width="100%">
									<TR>
										<TD style="WIDTH: 390px; HEIGHT: 23px"><FONT color="#330099">&nbsp;Location 
												rights&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;For User Id. :
												<asp:textbox id="txtLocationUserId" runat="server" Width="115px" CssClass="InputText" Height="20px"
													MaxLength="8" ReadOnly="True"></asp:textbox></FONT></TD>
										<TD style="WIDTH: 325px; HEIGHT: 23px">&nbsp;Name:
											<asp:textbox id="txtLocationUserName" runat="server" Width="173px" CssClass="InputText" Height="20px"
												MaxLength="50" ReadOnly="True"></asp:textbox></TD>
										<TD style="HEIGHT: 23px"></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 390px; HEIGHT: 23px"><asp:checkbox id="chkAccessAll" runat="server" Width="157px" Text="Access To all Locations "></asp:checkbox></TD>
										<TD style="HEIGHT: 23px" colSpan="2"><asp:label id="lblLocationRightMsg" Runat="server">Only View-Only locations will be available for View-Only users.</asp:label></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 390px; HEIGHT: 17px">OR</TD>
										<TD style="WIDTH: 325px; HEIGHT: 17px"></TD>
										<TD style="HEIGHT: 17px"></TD>
									</TR>
									<TR>
										<TD colSpan="3"><asp:checkbox id="chkallLocations" runat="server" Text="Select All Locations." AutoPostBack="True"></asp:checkbox><asp:checkboxlist id=ChkLstLocations runat="server" Width="100%" ForeColor="Black" DataSource="<%# oDSLocationDetails %>" RepeatColumns="3" RepeatDirection="Horizontal">
											</asp:checkboxlist></TD>
									</TR>
									<TR>
										<TD colSpan="2"><asp:label id="lblMsgLocationsRights" runat="server" Width="351px" ForeColor="#404040"></asp:label></TD>
										<TD align="right"><asp:button id="cmdSaveLocations" DESIGNTIMEDRAGDROP="862" runat="server" Width="80px" CssClass="inputButton"
												Height="20px" Text="Save"></asp:button></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TABLE>
					<TABLE id="pnlFranchiseRights" border="0" cellSpacing="0" cellPadding="0" width="100%"
						runat="server">
						<TR>
							<TD style="BORDER-RIGHT: #999999 1px solid; BORDER-TOP: #999999 1px solid; BORDER-LEFT: #999999 1px solid; BORDER-BOTTOM: #999999 1px solid">
								<TABLE width="100%">
									<TR>
										<TD style="WIDTH: 390px; HEIGHT: 23px"><FONT color="#330099">&nbsp;Franchise 
												rights&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;For User Id. :
												<asp:textbox id="txtFranchiseUserId" runat="server" Width="115px" CssClass="InputText" Height="20px"
													MaxLength="8" ReadOnly="True"></asp:textbox></FONT></TD>
										<TD style="WIDTH: 325px; HEIGHT: 23px">&nbsp;Name:
											<asp:textbox id="txtFranchiseUserName" runat="server" Width="173px" CssClass="InputText" Height="20px"
												MaxLength="50" ReadOnly="True"></asp:textbox></TD>
										<TD style="HEIGHT: 23px"></TD>
									</TR>
									<TR>
										<TD colSpan="3"><asp:checkbox id="chkallFranchisees" runat="server" Text="Select All Franchisees." AutoPostBack="True"></asp:checkbox><asp:checkboxlist id=ChkLstFranchisees runat="server" Width="100%" ForeColor="Black" DataSource="<%# oDSFranchiseesDetails %>" RepeatColumns="3" RepeatDirection="Horizontal">
											</asp:checkboxlist></TD>
									</TR>
									<TR>
										<TD colSpan="2"><asp:label id="lblMsgFranchiseesRights" runat="server" Width="351px" ForeColor="#404040"></asp:label></TD>
										<TD align="right"><asp:button id="cmdSaveFranchisees" DESIGNTIMEDRAGDROP="862" runat="server" Width="80px" CssClass="inputButton"
												Height="20px" Text="Save"></asp:button></TD>
									</TR>
								</TABLE>
							</TD>
						</TR>
					</TABLE>
					<TABLE style="WIDTH: 572px; HEIGHT: 39px" id="pnlClientRights" border="0" cellSpacing="0"
						cellPadding="0" width="572" runat="server">
						<TR>
							<TD style="WIDTH: 163px"><FONT color="#330099">&nbsp;Client rights</FONT></TD>
							<TD></TD>
							<TD></TD>
							<TD style="WIDTH: 18px"></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 163px"></TD>
							<TD></TD>
							<TD></TD>
							<TD style="WIDTH: 18px"></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
						<TR>
							<TD style="WIDTH: 163px"></TD>
							<TD></TD>
							<TD></TD>
							<TD style="WIDTH: 18px"></TD>
							<TD></TD>
							<TD></TD>
							<TD></TD>
						</TR>
					</TABLE></FORM></TD>
			</TR></TBODY></TABLE></DIV>
		<!--<DIV id="idHelpFrameDiv" style="DISPLAY: none; Z-INDEX: 1; LEFT: 600px; VISIBILITY: visible; WIDTH: 160px; POSITION: absolute; TOP: 10px; HEIGHT: 350px">
			<table height="100%" width="100%" border="1">
				<tr height="10">
					<td width="95%">Help</td>
					<td onclick="idHelpFrameDiv.style.display='none';" align="right" width="5%"><font style="CURSOR: hand">X</font></td>
				</tr>
				<tr height="100%">
					<td colSpan="2"><iframe class="clsHelpFrame" id="idHelpFrame" marginWidth="0" marginHeight="0" src="Help/1033/ps_p10_A_ManageUsers.htm" frameBorder="NO" noResize height="100%">
						</iframe>
					</td>
				</tr>
			</table>
		</DIV>-->
		<script>
		function cmdLocationHelpList_Onclick()
		{
		var sUserId;
		sUserId = document.all("hdnSessionId").value;
		var	retVal;
		retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
		if(retVal != null)
		{
		document.all("txtLocation").value=retVal.LocationId;
		}
		}
		
		</script>
	</body>
</HTML>

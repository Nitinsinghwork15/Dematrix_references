<%@ Page language="c#" Codebehind="ConfigurationMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.ConfigurationMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>WebForm1</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="javascript">
		 function but1()
		 {
		  alert("asd");
		 }
		 
		 function addhandlers(f)
		{
			//  document.all("TxtPwdSusPeriod").readOnly = true;
		   
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				
				if (e.name == "txtfromtime"
						|| e.name == "txttotime") 
				{   
					e.onkeydown = new Function("date_onkeydown();");
				} 
				
			}
			
			
			return true;
		}
		
		function submitMe()
			{
			
			/*if(document.all("ChkHrs").checked==false && document.all("ChkHrs").checked==false)
			{
				   alert("Either");
				   return false;
			}*/
				if(document.all("TxtFromMin").value > 60)
				{
				   alert("Enter Valid From Minutes");
				   return false;
				}

				if(document.all("TxtUserInActive").value =="")
				{
				   alert("User Inactive Period Can't Null & Should Be Greater Than 3");
				   return false;
				}
			     
				if(document.all("TxtUserInActive").value < 3)
				{
				   alert("User Inactive Period Can't Be Less Than 3");
				   return false;
				} 
				
				 
				if(document.all("TxtToMin").value > 60)
				{
				   alert("Enter Valid To Minutes");
				   return false;
				}
				
				if(document.all("TxtHR").value!="")
				{
				 if(document.all("TxtHR").value>23)
				 {
				    alert("Enter Valid From Hours");
				   return false;
				 }
				}
				
				if(document.all("TxtHR").value > document.all("TxtToHR").value)
				{
				    alert("From Time Shouldn't Be Greater Than To Date");
				   return false;
				}
				
				
				if(document.all("TxtToHR").value!="")
				{
				 if(document.all("TxtToHR").value>23)
				 {
				    alert("Enter Valid To Hours");
				   return false;
				 }
				}
				
				if(document.all("TxtHR").value==00 && document.all("TxtToHR").value==00 && document.all("TxtToMin").value == 00 && document.all("TxtFromMin").value ==00 )
				 {
				   alert("Market Time Couldn't Be Zero");
				   return false;
				 }   
				 
				if(document.all("TxtHR").value=="" && document.all("TxtToHR").value=="")
				 {
				   alert("Market Time Is Mandatory");
				   return false;
				 }   
				
				if(document.all("TxtHR").value!="" && document.all("TxtToHR").value=="")
				 {
				   alert("Enter Valid To Market Time");
				   return false;
				 }   
		
		        if(document.all("TxtHR").value=="" && document.all("TxtToHR").value!="")
				 {
				   alert("Enter Valid From Market Time");
				   return false;
				 }  
				   
				 if(document.all("TxtHR").value!="" && document.all("TxtToHR").value!="")
				 {  
				  if((document.all("TxtHR").value > document.all("TxtToHR").value) && (document.all("TxtFromMin").value > document.all("TxtToMin").value))
				    {
				      alert(" From Market Time Shouldn't Be Greater Than To Market Time");
				      return false;
				    }
				 } 
				 
				 if(document.all("TxtPwdExp").value!="")
				 {
				   if(document.all("TxtPwdExp").value>360)
				     {
				       alert("Enter valid Password Expiration Period (Should Be Less Than 360)");
				       return false;
				     }
				     
				 }
				 
				 if(document.all("TxtPwdLogPeriod").value!="")
				 {
				   if(document.all("TxtPwdLogPeriod").value>23)
				     {
				       alert("Enter valid Invalid Login Period");
				       return false;
				     }
				 }
				 
				 if(document.all("ChkHrs").checked==true)
				 {
				   if(document.all("TxtPwdSusPeriod").value=="")
				     {
				       alert("Enter valid Suspention Period");
				       return false;
				     }
				 }
				 
				 if(document.all("ChkHrs").checked==true && document.all("ChkAdmin").checked==true)
				 {
				       alert("Select Valid Suspention Period Options \n Either You can Select Suspention Period or You Can Give Change Status Responsibility To Admin");
				       return false;
				 }
			}
			
			function TxtHR_Leave()
			{
			  if(document.all("TxtHR").value>24)
			  {
			    alert("Enter Valid From Market Time");
			    document.all("TxtHR").value="";
			    return;  
			  }
			}
			
			function ChangeState()
			{
			
			//document.all("ChkHrs");
			
			 if(document.all("ChkHrs").checked==true )
				document.all("TxtPwdSusPeriod").readOnly = false;
			 else
			    document.all("TxtPwdSusPeriod").readOnly = true;
			}
			
			function TxtToHR_Leave()
			{
			  if(document.all("TxtToHR").value>24)
			  {
			    alert("Enter Valid From Market Time");
			    document.all("TxtToHR").value="";
			    return;  
			  }
			}
			
			function Clear()
			{
			   document.all("TxtHR").value ="";
			   document.all("TxtToHR").value ="";
			   document.all("TxtPwdLogAtmpt").value="";
			   document.all("TxtPwdLogPeriod").value ="";
			   document.all("TxtPwdRept").value ="";
			   document.all("TxtPwdExp").value ="";
			   document.all("TxtUserInActive").value ="";
			   document.all("TxtPwdSusPeriod").value ="";
			   document.all("TxtFromMin").value ="";
			   document.all("TxtToMin").value ="";
			   document.all("TxtPwdLen").value=""  ;
			   document.all("ChkAdmin").checked=false;
			   document.all("ChkHrs").checked=false;
			   document.all("ChkMinalpha").checked=false;
			   document.all("ChkMinNum").checked=false;
			   document.all("ChkMinSpl").checked=false;
			}
			
		function addhandlers(f)
		{
		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				// numbers  
				if ((e.name == "TxtPwdRept") ||
					(e.name == "TxtPwdLogAtmpt") ||
					(e.name == "TxtHR") ||
					(e.name == "TxtToHR") ||
					(e.name == "TxtPwdLogAtmpt") ||
					(e.name == "TxtPwdLogPeriod") ||
					(e.name == "TxtPwdRept") ||
					(e.name == "TxtPwdExp") ||
					(e.name == "TxtUserInActive") ||
					(e.name == "TxtPwdSusPeriod") ||
					(e.name == "TxtFromMin") ||
					(e.name == "TxtFromMin") ||
					(e.name == "TxtPwdLen"))

				{
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
			}
        }
		function body_onLoad()
		{
		//alert(document.all("TxtPwdSusPeriod").disabled); 
		//alert(document.all("chkHrs").checked );
			if(document.all("chkHrs").checked == true )
			{
				document.all("TxtPwdSusPeriod").readOnly = false;
			}
			else
			{
				document.all("TxtPwdSusPeriod").value="";
			    document.all("TxtPwdSusPeriod").readOnly = true;
			 }
			
		}
			
		
		</script>
	</HEAD>
	<body topMargin="0" onload="InitializeMenuArea();addhandlers(document.all);body_onLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px; HEIGHT: 352px"
			DESIGNTIMEDRAGDROP="1141">
			<form id="WebForm1" method="post" runat="server">
				<table>
					<tr>
						<td><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="312px" Font-Bold="True">Security Policy Configuration</asp:label></td>
					</tr>
					<tr>
						<td><asp:label id="LblMessage" runat="server" CssClass="LabelError" Width="464px" Height="8px"></asp:label></td>
					</tr>
				</table>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 656px; BORDER-BOTTOM: 1px solid; HEIGHT: 280px"
					width="656" border="0">
					<TR>
						<TD style="HEIGHT: 19px" width="25%"><font color="#333399" size="2">Allowed Login 
								Period</font>
						</TD>
						<TD style="HEIGHT: 19px"><FONT color="#333399" size="2"><INPUT class="inputtext" id="TxtHR" style="WIDTH: 24px; HEIGHT: 20px" type="text" maxLength="2"
									size="1" name="TxtHR" runat="server">&nbsp;Hrs.</FONT> <INPUT class="inputtext" id="TxtFromMin" style="WIDTH: 24px; HEIGHT: 20px" type="text"
								maxLength="2" size="1" name="TxtFromMin" runat="server">&nbsp;<FONT color="#333399" size="2">Mins&nbsp;&nbsp;&nbsp;</FONT><font color="#333399" size="2">To</font>&nbsp;&nbsp;&nbsp;&nbsp; 
							&nbsp; <INPUT class="inputtext" id="TxtToHR" style="WIDTH: 24px; HEIGHT: 20px" type="text" maxLength="2"
								size="1" name="TxtToHR" runat="server">&nbsp;<FONT color="#333399" size="2">Hrs.<INPUT class="inputtext" id="TxtToMin" style="WIDTH: 24px; HEIGHT: 20px" type="text" maxLength="2"
									size="1" name="Text1" runat="server">&nbsp;</FONT>M<FONT color="#333399" size="2">ins</FONT>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 26px"><FONT color="#333399" size="2">Password Details</FONT></TD>
						<TD style="HEIGHT: 26px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 26px"><font color="#333399" size="2">Password History, 
								Do not allow user to repeat last&nbsp;</font>
						</TD>
						<TD style="HEIGHT: 26px"><input class="inputtext" id="TxtPwdRept" style="WIDTH: 48px; HEIGHT: 20px" type="text"
								maxLength="2" size="2" name="TxtPwdRept" runat="server">&nbsp;<font color="#333399" size="2">Password(s)</font></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 8px"><font color="#333399" size="2">Password Expiry 
								Period</font>
						</TD>
						<TD style="HEIGHT: 8px"><input class="inputtext" id="TxtPwdExp" style="HEIGHT: 20px" type="text" maxLength="3"
								size="3" name="TxtPwdExp" runat="server">&nbsp;<font color="#333399" size="2">Days</font></TD>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 25px"><font color="#333399" size="2">Minimum Password 
								Length</font>
						</TD>
						<TD style="HEIGHT: 25px"><input class="inputtext" id="TxtPwdLen" style="WIDTH: 48px; HEIGHT: 22px" type="text" maxLength="1"
								size="2" name="TxtPwdLen" runat="server">&nbsp;<font color="#333399" size="2">Characters</font></TD>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 40px"><font color="#333399" size="2">Password Scheme, 
								password should contain</font></TD>
						<TD>
							<table>
								<tr>
									<td><input id="ChkMinalpha" type="checkbox" name="ChkMinalpha" runat="server">&nbsp;<font color="#333399" size="2">Minimum 
											One Alphabet</font></td>
								</tr>
								<tr>
									<td><input id="ChkMinNum" type="checkbox" name="ChkMinNum" runat="server">&nbsp;<font color="#333399" size="2">Minimum 
											One Number</font></td>
								</tr>
								<tr>
									<td><input id="ChkMinSpl" type="checkbox" name="ChkMinSpl" runat="server">&nbsp;<font color="#333399" size="2">Minimum 
											One Special Character</font></td>
								</tr>
							</table>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 25px"><FONT color="#333399" size="2"><FONT color="#333399" size="2">User 
									Id Suspension&nbsp;</FONT></FONT>
						</TD>
						<TD style="HEIGHT: 25px"><FONT color="#333399" size="2"></FONT></TD>
					</TR>
					<tr>
						<TD style="WIDTH: 338px; HEIGHT: 25px"><font color="#333399" size="2"><FONT color="#333399" size="2">Maximum 
									Invalid Login&nbsp;Attempts</FONT></font>
						</TD>
						<TD style="HEIGHT: 25px"><INPUT class="inputtext" id="TxtPwdLogAtmpt" style="WIDTH: 48px; HEIGHT: 20px" type="text"
								maxLength="1" size="2" name="TxtPwdLogAtmpt" runat="server">&nbsp;&nbsp;<FONT color="#333399" size="2">in
								<INPUT class="inputtext" id="TxtPwdLogPeriod" style="WIDTH: 48px; HEIGHT: 20px" type="text"
									size="2" name="TxtPwdLogPeriod" runat="server">&nbsp;<FONT color="#333399" size="2">Minutes</FONT></FONT></TD>
					</tr>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 20px"><FONT color="#333399" size="2">Or User is 
								Inactive for</FONT></TD>
						<TD style="HEIGHT: 20px"><INPUT class="inputtext" id="TxtUserInActive" style="HEIGHT: 20px" accessKey="TxtUserInActive"
								type="text" maxLength="3" size="3" name="TxtPwdLogPeriod" runat="server">&nbsp;<FONT color="#333399" size="2">Days</FONT></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 338px; HEIGHT: 23px"><font color="#333399" size="2">then Suspend User 
								Id for</font>
						</TD>
						<TD style="HEIGHT: 23px">
							<P><input class="inputtext" id="TxtPwdSusPeriod" style="WIDTH: 48px; HEIGHT: 20px" type="text"
									maxLength="2" size="2" name="TxtPwdSusPeriod" runat="server"><font color="#333399" size="2"><input id="ChkHrs" onpropertychange="ChangeState()" type="checkbox" name="ChkHrs" runat="server">&nbsp;Minutes 
									&nbsp;or </font><input id="ChkAdmin" type="checkbox" name="ChkAdmin" runat="server">&nbsp;<font color="#333399" size="2">Admin&nbsp;will 
									activate the User Id</font>
							</P>
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 338px"></TD>
						<TD align="right" width="50%"><asp:button id="CmdApply" runat="server" CssClass="inputButton" Width="80" Height="22" Text="Apply"></asp:button>&nbsp;<INPUT class="inputButton" id="CmdClear1" style="WIDTH: 80px; HEIGHT: 22px" onclick="Clear()"
								type="button" value="Clear">
						</TD>
					</TR>
				</TABLE>
				</TBODY></TABLE></form>
		</DIV>
	</body>
</HTML>

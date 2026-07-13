<%@ Page language="c#" Codebehind="FRM_NSDL_View_POA_Client_MApping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_NSDL_View_POA_Client_MApping" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>InwardSlips</title>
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
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script>
	
		
	function cmdSearchClient_OnClick()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtClientID").value=retVal.ClientId;
			//GetHolders();
		}
	}


	function cmdSetRejectionReason_onclick()
	{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		var oArg = new Object();		  
		oArg.rejReasonCode  = rejReasonCode ;		
		var retVal = window.showModalDialog("../nsdl/Frame_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null)
		{		
			
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;						
			return 
		}
	}
	function body_onload()
	{
	}
	
	function cmdClear_Click()
	{
		document.all("txtClientID").value="";
		document.all("lstHolder").value="0";	
		document.all("lstsStatus").value="0";	
	}
	function cmdCler_Click()
	{
	}
	
	function submitMe()
	{
		document.all("hdnSelectedClient").value="";
		document.all("hdnSelectedHolder").value="";
		return true;
	}

	function cmdAuthorise_onClientClick()
	{
		if(document.all("chkRelease")==null)
			{
				alert("Please Select Record(s) to Release");
				return false;
			}
			
		var csvRelase=document.getElementsByName("chkRelease");
		
		/*block to Enforce user to select DeActivation Record release befor Activation Record release Starts*/
		
		for (var i=0;i<csvRelase.length;i++)
		{	
			var splValue=csvRelase[i].SPLValue;
			if(csvRelase[i].checked==true)
			{
				for (var j=0;j<csvRelase.length;j++)
				{
					var splValue1=csvRelase[j].SPLValue;
					if((splValue.substring(0,9)==splValue1.substring(0,9)) && (splValue1.substring(9,10)=="D"))
					{
						//alert(splValue.substring(0,9));
						//alert(splValue1.substring(0,9));
						if(csvRelase[j].checked==false)
						{
							alert("Please Select Deactivation Record For Client [" + splValue.substring(0,8) + "] And Holder [" + splValue.substring(8,9) + "]");
							return false;
						}
					}
				}
			}	
		}
		
		
		/*block to Enforce user to select DeActivation Record release befor Activation Record release Ends*/
		
		var flag="0";
		for (var i=0;i<csvRelase.length;i++)
		{
			if(csvRelase[i].checked==true)
			{
				flag="1";
			}
		}
		
		if(flag=="0")
		{
			alert("Please Select Record(s) to Release");
			return false;
		}
		return true;
		
	}
	
	function cmdCancel_onClientClick()
	{
		if(document.all("chkRelease")==null)
			{
				alert("Please Select Record to Cancel");
				return false;
			}
			
		var csvRelase=document.getElementsByName("chkRelease");
		var flag="0";
		for (var i=0;i<csvRelase.length;i++)
		{
			if(csvRelase[i].checked==true)
			{
				flag="1";
			}
		}
		
		if(flag=="0")
		{
			alert("Please Select Record to Cancel");
			return false;
		}
		
		if(document.all("hdnRejectionCode").value=="" || document.all("hdnRejectionCode").value=="0")
		{
			alert("Please Select Rejection Reason");
			return false;
		}
		
		var RetVal = confirm("Cancelling Deactivation Entry will Cancel Activation Entry for Selected Client"  + "\n Do you want to continue ?");
		if(RetVal==false)
			return false;
			
		return true;	
	}
	
	function DisplayOperationResult(sTableContent)
	{
		sContent = "Operation completed successfully, Following are the details<BR>";
		sTableContent = "<Table border=1>" + sTableContent + "</Table>";
		sContent = sContent + sTableContent;
		
			var oMsgData = new Object();
			oMsgData.MsgHeader="";
			oMsgData.MsgDetails=sContent;
			var retVal = window.showModalDialog("frmMessage.htm",oMsgData,"dialogWidth:450px;dialogHeight:200px"); 
	}
		
	function cmdReject_onClientClick()
	{
		if(document.all("chkRelease")==null)
			{
				alert("Please Select Record to Reject");
				return false;
			}
			
		var csvRelase=document.getElementsByName("chkRelease");
		var flag="0";
		for (var i=0;i<csvRelase.length;i++)
		{
			if(csvRelase[i].checked==true)
			{
				flag="1";
			}
		}
		
		if(flag=="0")
		{
			alert("Please Select Record to Reject");
			return false;
		}
		
		if(document.all("hdnRejectionCode").value=="" || document.all("hdnRejectionCode").value=="0")
		{
			alert("Please Select Rejection Reason");
			return false;
		}
		
		var RetVal = confirm("Rejecting Deactivation Entry will Reject Activation Entry for Selected Client"  + "\n Do you want to continue ?");
		if(RetVal==false)
			return false;
			
		return true;	
	}
		
	function cmdView_onClientClick()
	{
		if(document.all("hdnSelectedClient").value=="")
		{
			alert("Please Select Record to View");
			return false;
		}
		return true;
	}

	function cmdModify_onClientClick()
	{
		if(document.all("hdnSelectedClient").value=="")
		{
			alert("Please Select Record to Modify");
			return false;
		}
		return true;	
	}
				
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtClientID")		 
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
		}		      
		return true ; 
	}

	function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("ErrorHead").innerText="Show Messages";
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("ErrorHead").innerText="Hide Messages";
		}
	}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD style="HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"
								Font-Size="X-Small" Font-Bold="True" Width="413px" ForeColor="Blue">POA Client Mappings</asp:label></TD>
					</TR>
					<TR>
						<TD style="HEIGHT: 8px" align="left"></TD>
					</TR>
					<TR>
						<td>
							<table id="Table5" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="1" width="100%" border="1">
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 15px">Client Id</TD>
												<TD style="WIDTH: 135px; HEIGHT: 15px"><INPUT class="InputText" id="txtClientID" style="WIDTH: 107px; HEIGHT: 20px" type="text"
														maxLength="8" size="12" name="txtClientID" runat="server" tabIndex="1">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
														tabIndex="2" type="button" value="Save">...</BUTTON></TD>
												<TD style="WIDTH: 151px; HEIGHT: 15px">Holder Indicator</TD>
												<TD><SELECT id="lstHolder" style="WIDTH: 136px" tabIndex="3" name="lstHolder" runat="server"><OPTION value="0" selected>ALL</OPTION>
														<OPTION value="1">First Holder</OPTION>
														<OPTION value="2">Second Holder</OPTION>
														<OPTION value="3">Third Holder</OPTION>
													</SELECT><INPUT id="hdnSelectedClient" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnSelectedClient" runat="server" width="0px"><INPUT id="hdnSelectedHolder" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnSelectedHolder" runat="server" width="0px"><INPUT id="hdnRejectionCode" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="0"
														name="hdnRejectionCode" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 25px">Status</TD>
												<TD style="WIDTH: 135px; HEIGHT: 25px"><SELECT id="lstsStatus" style="WIDTH: 136px" tabIndex="4" name="lstStatus" runat="server">
														<OPTION value="0" selected>ALL</OPTION>
														<OPTION value="1001">Captured</OPTION>
														<OPTION value="1002">Released</OPTION>
														<OPTION value="1003">Cancelled At BO</OPTION>
														<OPTION value="1013">Rejected At Bo</OPTION>
														<OPTION value="1004">Exported To DPM</OPTION>
														<OPTION value="1007">Accepted By NSDL</OPTION>
														<OPTION value="1006">Rejected By NSDL</OPTION>
													</SELECT></TD>
												<TD style="WIDTH: 151px" align="left">&nbsp;
												</TD>
												<td style="HEIGHT: 25px">&nbsp;<asp:button id="cmdSearch" accessKey="E" runat="server" CssClass="InputButton" Width="80px"
														Text="Search" Height="20px" tabIndex="5"></asp:button>&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="cmdClear_Click();" type="button" value="Clear" name="cmdNew" tabIndex="6"></td>
											</TR>
											<TR>
												<TD colSpan="5"><span id="OperationButtons" runat="server"><asp:button id="cmdModify" accessKey="m" runat="server" CssClass="inputButton" Width="80px"
															Text="Modify" Height="20px" tabIndex="7"></asp:button><asp:button id="cmdView" accessKey="v" runat="server" CssClass="inputButton" Width="80px" Text="View"
															Height="20px" tabIndex="8"></asp:button><asp:button id="cmdAuthorise" accessKey="l" runat="server" CssClass="inputButton" Width="80px"
															Text="Release" Height="20px" tabIndex="9"></asp:button><asp:button id="cmdReject" accessKey="j" runat="server" CssClass="inputButton" Width="80px"
															Text="Reject" Height="20px" tabIndex="10"></asp:button><asp:button id="cmdCancel" accessKey="x" runat="server" CssClass="inputButton" Width="80px"
															Text="Cancel" Height="20px" tabIndex="11"></asp:button><INPUT class="inputButton" id="cmdSetRejectionReason" style="WIDTH: 150px; HEIGHT: 20px"
															accessKey="o" onclick="cmdSetRejectionReason_onclick()" type="button" value="Set Rejection Reason" name="cmdSetRejectionReason" runat="server"
															tabIndex="12"></span></TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
							<TABLE style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid">
								<TR>
									<TD align="right">
										<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="0" border="1">
											<TR>
												<TD style="HEIGHT: 21px" colSpan="4"><SPAN id="NavigationButtons"><asp:button id="cmdFirst" accessKey="{" tabIndex="13" runat="server" Width="20px" CssClass="InputButton"
															Height="18px" Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="<" runat="server" CssClass="Inputbutton" Width="20px" Text="<"
															Height="18px" CausesValidation="False" tabIndex="14"></asp:button>&nbsp;Page
														<asp:label id="currentpg" runat="server" Width="21px">0</asp:label>Of &nbsp;
														<asp:label id="TotalPg" runat="server" Width="23px">0</asp:label>&nbsp;&nbsp;
														<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="Inputbutton" Width="20px" Text=">"
															Height="18px" CausesValidation="False" tabIndex="15"></asp:button><asp:button id="cmdLast" accessKey="}" tabIndex="16" runat="server" Width="20px" CssClass="InputButton"
															Height="18px" Text=">>"></asp:button></SPAN></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 21px" colSpan="4"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4">
													<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 224px" align="left"><asp:xml id="xmlViewPOAClientDetails" runat="server" TransformSource="css/ViewPOAClientMappingDetails.xslt"></asp:xml>&nbsp;
													</DIV>
												</TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4"></TD>
											</TR>
										</TABLE>
										&nbsp;
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 205; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="ErrorHead" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 210; LEFT: 500px; WIDTH: 35%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>

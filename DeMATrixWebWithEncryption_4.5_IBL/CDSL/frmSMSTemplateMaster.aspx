<%@ Page language="c#" Codebehind="frmSMSTemplateMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CSDL.frmSMSTemplateMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>SMS Template Master</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script>
		function DisplayTemplateDtls()
		{			
			var strTemplate = document.all("txtTemplateDesc").value = document.all("lstTemplateList").value;
			if (strTemplate == 'Bill' || strTemplate == 'Outstanding')
			{
				document.all("cmdMove").disabled = true;
				document.all("cmdGrpStart").disabled = true;
				document.all("cmdGrpEnd").disabled = true;
			}
			else
			{
				document.all("cmdMove").disabled = false;
				document.all("cmdGrpStart").disabled = false;
				document.all("cmdGrpEnd").disabled = false;
			}
			if(strTemplate.length > 0)
			{
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");	
				var sURL = "frmSMSTemplateMaster.aspx?TEMPLATE="+ strTemplate;	
				objHTTP.Open('POST',sURL,false)
				objHTTP.Send()
							
				var sResponse = objHTTP.ResponseText;
				if (objHTTP.status != 200)
				{
					sResponse = "";
					alert("Error in Processing Request. Status Code " + objHTTP.status);
					return null;
				}
				else
				{						
					var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");		
					if (!objXmlDom.loadXML(sResponse))
					{
						var sErr = "Response String is not valid" ;
						alert(sErr);		
						return null;
					}					
					var node1 = objXmlDom.getElementsByTagName("RESPONSE/TEMPLATE");										
					var node2 = objXmlDom.getElementsByTagName("RESPONSE/SMSBODY");										
					var node3 = objXmlDom.getElementsByTagName("RESPONSE/TAGS/TAG");	
					document.all("txtTemplateName").value = node1.item(i).text;
					document.all("txtSMSBody").value = node2.item(i).text;
					
					var OptionSize = document.all("lstTagList").options.length-1 ;
					for (var i= OptionSize; i>=0; i--)		  
						document.all("lstTagList").remove(i);			
					
					for(var i = 0 ; i < node3.length ;i++)
					{
						newoption = document.createElement("OPTION");
						newoption.value = node3.item(i).text ;
						newoption.text = node3.item(i).text ;
						document.all("lstTagList").add(newoption);	
					}
				}	
			}	
		}
		
		function AddTemplateTagNames()
		{		
			document.all("txtSMSBody").value = document.all("txtSMSBody").value + "#" + document.all("lstTagList").value + "#";
		}
		
		function AddGroupStart()
		{		
			document.all("txtSMSBody").value = document.all("txtSMSBody").value + "(GRP)";
			document.all("cmdGrpStart").disabled = true;
			document.all("txtSMSBody").focus();
		}
		
		function AddGroupEnd()
		{		
			document.all("txtSMSBody").value = document.all("txtSMSBody").value + "(/GRP)";
			document.all("cmdGrpEnd").disabled = true;
			document.all("txtSMSBody").focus();
		}
		
		function addhandlers(f)
		{		
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      		 
				if (e.name == "txtTemplateName")
					e.onkeypress = new Function ("eventHandler('STRING')");	
			}      
			return true ;
		}
			
		function ClearDetails()
		{		
			document.getElementById("lblMessage").innerText="";
			document.all("txtSMSBody").value = "";
		}
	
		function ValidateEntry(strOPMode)
		{
			var sErrors="";
			if(document.all("txtTemplateName").value.length==0)
			{
				sErrors=sErrors + "Missing Template Name\n";
			}
			if(document.all("txtSMSBody").value.length==0)
			{
				sErrors=sErrors + "Missing SMS Body Details\n";
			}		
			if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
			else
			{					
				var strMessage = "";	
				var bResult = true;				
				if(strOPMode == 'D')
				{					
					strMessage = "Are you sure that you want to delete SMS Template?";
					bResult	 = confirm(strMessage);
				}
				if(strOPMode == 'U')
				{					
					strMessage = "Are you sure that you want to update SMS Template?";
					bResult	 = confirm(strMessage);
				}	
				if(strOPMode == 'S')
				{
					 bResult = true;						
				}
				if(!bResult)
					return false;
				else
					return true;
			}		
		}
		function BodyOnLoad()
		{
			var lstTags = document.all("lstTagList");		
			var lstTemplate = document.all("lstTemplateList");			
			if(	lstTemplate[0].text != "")
			{		
				lstTemplate[0].selected = true;
				DisplayTemplateDtls();
			}
		}		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px; HEIGHT: 464px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
								Width="328px" Height="20px">SMS Templates</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" WIDTH="526px" ForeColor="Red"></asp:label></TD>
					</TR>
				</TABLE>
				<table>
					<tr>
						<td>
							<table borderColor="white" border="0">
								<tr>
									<TD style="WIDTH: 292px; HEIGHT: 181px" vAlign="top" align="left">
										<FIELDSET style="VERTICAL-ALIGN: super; WIDTH: 269px; HEIGHT: 176px; TEXT-ALIGN: left"><LEGEND>Available 
												Templates</LEGEND><SELECT id="lstTemplateList" style="BORDER-RIGHT: black thin solid; BORDER-TOP: black thin solid; BORDER-LEFT: black thin solid; WIDTH: 264px; BORDER-BOTTOM: black thin solid; HEIGHT: 176px"
												onchange="DisplayTemplateDtls();" tabIndex="1" size="11" name="lstTemplateList" runat="server"></SELECT>
										</FIELDSET>
									</TD>
									<TD vAlign="top" align="left" rowSpan="2">
										<FIELDSET style="WIDTH: 29%; HEIGHT: 360px" align="top"><LEGEND>Details</LEGEND>
											<table>
												<tr>
													<td>Template Name :</td>
												</tr>
												<TR>
													<TD></TD>
												</TR>
												<tr>
													<td>
														<P><INPUT class="InputText" id="txtTemplateName" style="DISPLAY: none; WIDTH: 272px; HEIGHT: 20px"
																tabIndex="3" maxLength="50" size="40" name="txtTemplateName" runat="server" width="138"
																height="20"></P>
														<P><INPUT class="InputText" id="txtTemplateDesc" style="WIDTH: 272px; HEIGHT: 20px" tabIndex="3"
																maxLength="50" size="40" name="txtTemplateName" runat="server" height="20" width="138"
																readOnly></P>
													</td>
												</tr>
												<tr>
													<td>SMS Body:</td>
												</tr>
												<TR>
													<TD><TEXTAREA class="InputText" id="txtSMSBody" style="WIDTH: 272px; HEIGHT: 235px" tabIndex="4"
															name="txtSMSBody" rows="14" cols="31" runat="server"></TEXTAREA>
													</TD>
												</TR>
												<TR align="right">
													<TD>
														<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: inline; WIDTH: 80px; HEIGHT: 20px"
															accessKey="u" onclick="return ValidateEntry('U');" tabIndex="7" type="submit" value="Update"
															name="Submit1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
															onclick="ClearDetails();" tabIndex="5" type="button" value="Clear" name="Submit1"></TD>
												</TR>
											</table>
											&nbsp;
										</FIELDSET>
									</TD>
								</tr>
								<tr>
									<td style="WIDTH: 292px" vAlign="top" align="left">
										<FIELDSET style="VERTICAL-ALIGN: super; WIDTH: 323px; HEIGHT: 131px; TEXT-ALIGN: left"><LEGEND>Available 
												Tags</LEGEND>
											<table>
												<tr>
													<td align="right"><SELECT id="lstTagList" style="BORDER-RIGHT: black thin solid; BORDER-TOP: black thin solid; BORDER-LEFT: black thin solid; WIDTH: 208px; BORDER-BOTTOM: black thin solid; HEIGHT: 124px"
															tabIndex="1" size="7" name="lstTemplateList" runat="server"></SELECT>
													</td>
													<td>
														<P><INPUT class="inputbutton" id="cmdGrpStart" style="WIDTH: 48px; HEIGHT: 20px" accessKey="g"
																onclick="AddGroupStart()" tabIndex="2" type="button" value="(GRP)" name="cmdGrpStart"></P>
														<P><INPUT class="inputbutton" id="cmdMove" style="WIDTH: 32px; HEIGHT: 20px" accessKey="n"
																onclick="AddTemplateTagNames()" tabIndex="2" type="button" value=">>" name="cmdMove"></P>
														<P><INPUT class="inputbutton" id="cmdGrpEnd" style="WIDTH: 48px; HEIGHT: 20px" accessKey="g"
																onclick="AddGroupEnd()" tabIndex="2" type="button" value="(/GRP)" name="cmdGrpEnd"></P>
													</td>
												</tr>
											</table>
										</FIELDSET>
									</td>
								</tr>
								<tr>
								</tr>
							</table>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
	</body>
</HTML>

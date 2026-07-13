<%@ Page language="c#" Codebehind="frmSMSTemplateMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmSMSTemplateMaster" %>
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

		var IsSMSCategory = false;

		function DisplayTemplates()
		{
			IsSMSCategory = true;
			DisplayTemplateDtls();
			IsSMSCategory = false;
		}
		function DisplayTemplateDtls()
		{
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "DisplayTemplateDtls";

			var strTemplate = document.all("txtTemplateDesc").value = document.all("lstTemplateList").value;
			if (strTemplate == 'Bill' || strTemplate == 'Outstanding')
			{
				document.all("cmdGrpStart").disabled = true;
				document.all("cmdGrpEnd").disabled = true;
			}
			else
			{
				document.all("cmdGrpStart").disabled = false;
				document.all("cmdGrpEnd").disabled = false;
			}

			if (strTemplate == 'Account Opening Form Inward Request')
			{
				document.getElementById("tdAccountTypes").disabled = true;
			}
			else
			{
				document.getElementById("tdAccountTypes").disabled = false;
			}

			if(strTemplate.length > 0 || IsSMSCategory)
			{
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");	
				var sURL = "";
				if(IsSMSCategory)
					sURL = "frmSMSTemplateMaster.aspx?SMS_CATEGORY="+ document.all("cmbSMSCategory").value;
				else
					sURL = "frmSMSTemplateMaster.aspx?SMS_CATEGORY="+ document.all("cmbSMSCategory").value + "&TEMPLATE="+ strTemplate;	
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

					var node0 = objXmlDom.getElementsByTagName("RESPONSE/TEMPLATE_NAME");
					var node1 = objXmlDom.getElementsByTagName("RESPONSE/TEMPLATE");										
					var node2 = objXmlDom.getElementsByTagName("RESPONSE/SMSBODY");										
					var node3 = objXmlDom.getElementsByTagName("RESPONSE/TAGS/TAG");	
					var node4 = objXmlDom.getElementsByTagName("RESPONSE/ISALLOWED");
					var node5 = objXmlDom.getElementsByTagName("RESPONSE/SMSCANCELFREQUENCY");
					var node6 = objXmlDom.getElementsByTagName("RESPONSE/BNF");
					
					if(IsSMSCategory)
						document.all("txtTemplateDesc").value = node0.item(i).text;	
					document.all("txtTemplateName").value = node1.item(i).text;
					document.all("txtSMSBody").value = node2.item(i).text;
					document.all("chkIsAllowed").checked = (node4.item(i).text == "Y");
					document.all("cmbSMSCancelFrequncy").value = node5.item(i).text;
					
					var OptionSize = document.all("lstTemplateList").options.length-1 ;
					for (var i= OptionSize; i>=0; i--)		  
						document.all("lstTemplateList").remove(i);
					
					for(var i = 0 ; i < node0.length ;i++)
					{
						newoption = document.createElement("OPTION");
						newoption.value = node0.item(i).text ;
						newoption.text = node0.item(i).text ;
						document.all("lstTemplateList").add(newoption);	
					}
					document.all("lstTemplateList").value = document.all("txtTemplateDesc").value;	
						
					OptionSize = document.all("lstTagList").options.length-1 ;
					for (var i= OptionSize; i>=0; i--)		  
						document.all("lstTagList").remove(i);			
					
					for(var i = 0 ; i < node3.length ;i++)
					{
						newoption = document.createElement("OPTION");
						newoption.value = node3.item(i).text ;
						newoption.text = node3.item(i).text ;
						document.all("lstTagList").add(newoption);	
					}
					
					// CheckBoxList Assignment
					var chkBoxListSimple = document.getElementById("chkListSimple");
					var chkBoxListCorp = document.getElementById("chkListCorp");
					var chkBoxListCM = document.getElementById("chkListCm");
					
					var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
					var chkInputCorp = chkBoxListCorp.getElementsByTagName("input");
					var chkInputCM = chkBoxListCM.getElementsByTagName("input");
					
					var chkLabelSimple = chkBoxListSimple.getElementsByTagName("label");
					var chkLabelCorp = chkBoxListCorp.getElementsByTagName("label");
					var chkLabelCM = chkBoxListCM.getElementsByTagName("label");
					
					for(var i=0; i < chkInputSimple.length; i++)
						chkInputSimple[i].checked = false;
					
					for(var i=0; i < chkInputCorp.length; i++)
						chkInputCorp[i].checked = false;
					
					for(var i=0; i < chkInputCM.length; i++)
						chkInputCM[i].checked = false;

					if(node6 != null)
					{
						var nodeSimple = objXmlDom.getElementsByTagName("RESPONSE/BNF/ACCT00");
						var nodeCorp = objXmlDom.getElementsByTagName("RESPONSE/BNF/ACCT01");
						var nodeCM = objXmlDom.getElementsByTagName("RESPONSE/BNF/ACCT02");

						if(nodeSimple != null)
						{
							for(var i=0; i < nodeSimple.length; i++)
								for(var j=0; j < chkLabelSimple.length; j++)
								{
									if(nodeSimple.item(i).text == chkLabelSimple[j].innerText)
									{
										chkInputSimple[j].checked = true;
										break;
									}
								}
						}
						
						if(nodeCorp != null)
						{
							for(var i=0; i < nodeCorp.length; i++)
								for(var j=0; j < chkLabelCorp.length; j++)
								{
									if(nodeCorp.item(i).text == chkLabelCorp[j].innerText)
									{
										chkInputCorp[j].checked = true;
										break;
									}
								}
						}
						
						if(nodeCM != null)
						{
							for(var i=0; i < nodeCM.length; i++)
								for(var j=0; j < chkLabelCM.length; j++)
								{
									if(nodeCM.item(i).text == chkLabelCM[j].innerText)
									{
										chkInputCM[j].checked = true;
										break;
									}
								}
						}
					}
				}	
			}
		}

		function chkAll(chkId)
		{
			// CheckBoxList Assignment
			var chkBoxListSimple = document.getElementById("chkListSimple");
			var chkBoxListCorp = document.getElementById("chkListCorp");
			var chkBoxListCM = document.getElementById("chkListCm");
			
			var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
			var chkInputCorp = chkBoxListCorp.getElementsByTagName("input");
			var chkInputCM = chkBoxListCM.getElementsByTagName("input");
			
			var chkLabelSimple = chkBoxListSimple.getElementsByTagName("label");
			var chkLabelCorp = chkBoxListCorp.getElementsByTagName("label");
			var chkLabelCM = chkBoxListCM.getElementsByTagName("label");
			
			if(chkId == "chkSimpleAll")
				for(var i=0; i < chkInputSimple.length; i++)
					chkInputSimple[i].checked = document.getElementById(chkId).checked;
			
			if(chkId == "chkCorpAll")
				for(var i=0; i < chkInputCorp.length; i++)
					chkInputCorp[i].checked = document.getElementById(chkId).checked;
			
			if(chkId == "chkCMAll")
				for(var i=0; i < chkInputCM.length; i++)
					chkInputCM[i].checked = document.getElementById(chkId).checked;
		}
		
		function insertAtCursor(myField, myValue)
		{
			//IE support
			if (document.selection)
			{
				myField.focus();
				sel = document.selection.createRange();
				sel.text = myValue;
			}
			//MOZILLA/NETSCAPE support
			else if (myField.selectionStart || myField.selectionStart == '0')
			{
				var startPos = myField.selectionStart;
				var endPos = myField.selectionEnd;
				myField.value = myField.value.substring(0, startPos)
				+ myValue
				+ myField.value.substring(endPos, myField.value.length);
			}
			else
			{
				myField.value += myValue;
			}
		}
		
		function AddTemplateTagNames()
		{		
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "AddTemplateTagNames";

			if(document.all("lstTagList").value == "")
			{
				alert("Please select SMS tag");
				document.all("lstTagList").focus();
			}
			else
			{
				var Tag = "#" + document.all("lstTagList").value + "#";
				insertAtCursor(document.getElementById("txtSMSBody"), Tag);
			}
		}
		
		function AddGroupStart()
		{	
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "AddGroupStart";
	
			document.all("txtSMSBody").value = document.all("txtSMSBody").value + "(GRP)";
			document.all("cmdGrpStart").disabled = true;
			document.all("txtSMSBody").focus();
		}
		
		function AddGroupEnd()
		{		
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "AddGroupEnd";

			document.all("txtSMSBody").value = document.all("txtSMSBody").value + "(/GRP)";
			document.all("cmdGrpEnd").disabled = true;
			document.all("txtSMSBody").focus();
		}
		
		function addhandlers(f)
		{		
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "addhandlers";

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
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "ClearDetails";

			document.getElementById("lblMessage").innerText="";
			document.all("txtSMSBody").value = "";
			document.all("cmbSMSCancelFrequncy").selectedIndex = 0;
			
			var strTemplate = document.all("txtTemplateDesc").value = document.all("lstTemplateList").value;
			if (strTemplate != 'Bill' && strTemplate != 'Outstanding')
				document.all("cmdGrpStart").disabled = document.all("cmdGrpEnd").disabled = false;

			var chkBoxListSimple = document.getElementById("chkListSimple");
			var chkBoxListCorp = document.getElementById("chkListCorp");
			var chkBoxListCM = document.getElementById("chkListCm");
			
			var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
			var chkInputCorp = chkBoxListCorp.getElementsByTagName("input");
			var chkInputCM = chkBoxListCM.getElementsByTagName("input");
			
			for(var i=0; i < chkInputSimple.length; i++)
				chkInputSimple[i].checked = false;
			
			for(var i=0; i < chkInputCorp.length; i++)
						chkInputCorp[i].checked = false;
					
			for(var i=0; i < chkInputCM.length; i++)
				chkInputCM[i].checked = false;
			
			document.all("txtSMSBody").focus();
		}
	
		function ValidateEntry(strOPMode)
		{
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "ValidateEntry";

			var sErrors="";
			if(document.all("txtTemplateName").value.length==0)
			{
				sErrors=sErrors + "Missing Template Name\n";
			}
			if(document.all("txtSMSBody").value.length==0)
			{
				sErrors=sErrors + "Missing SMS Body Details\n";
				document.all("txtSMSBody").focus();
			}
			var chkBoxListSimple = document.getElementById("chkListSimple");
			var chkBoxListCorp = document.getElementById("chkListCorp");
			var chkBoxListCM = document.getElementById("chkListCm");
			
			var chkInputSimple = chkBoxListSimple.getElementsByTagName("input");
			var chkInputCorp = chkBoxListCorp.getElementsByTagName("input");
			var chkInputCM = chkBoxListCM.getElementsByTagName("input");
			
			var cnt = 0;
			
			for(var i=0; i < chkInputSimple.length; i++)
				if(chkInputSimple[i].checked)
				{
					cnt++;
					break;
				}

			if(cnt == 0)
			for(var i=0; i < chkInputCorp.length; i++)
				if(chkInputCorp[i].checked)
				{
					cnt++;
					break;
				}

			if(cnt == 0)		
			for(var i=0; i < chkInputCM.length; i++)
				if(chkInputCM[i].checked)
				{
					cnt++;
					break;
				}
			
			if(cnt == 0 && !document.getElementById("tdAccountTypes").disabled)
			{
				sErrors = sErrors + "Atleast one value should be selected in Individual, Corporate, Clearing Member checkboxes\n";
				document.all("txtSMSBody").focus();
			}
			
			if(sErrors.length!=0)
			{
				alert(sErrors);
				return false;
			}
			if(!document.all("chkIsAllowed").checked)
				if(!confirm("'Send this type of SMS' checkbox is not checked, SMS will not be generated for the selected template type"))
					return false;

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
			{
				document.getElementById("hdnSMSCategory").value = document.getElementById("cmbSMSCategory").value;
				document.getElementById("hdnTemplateName").value = document.getElementById("lstTemplateList").value;
				return true;
			}
		}
		function BodyOnLoad()
		{
			ErrorHandlerPageName = "NSDL/frmSMSTemplateMaster.aspx";
			ErrorHandlerFunctionName = "BodyOnLoad";

			if(document.getElementById("hdnSMSCategory").value != "")
				document.getElementById("cmbSMSCategory").value = document.getElementById("hdnSMSCategory").value;
			
			DisplayTemplates();
				
			if(document.getElementById("hdnTemplateName").value != "")
			{
				document.getElementById("lstTemplateList").value = document.getElementById("hdnTemplateName").value;
				DisplayTemplateDtls();
				if (document.getElementById("hdnTemplateName").value == 'Account Opening Form Inward Request')
					document.getElementById("tdAccountTypes").disabled = true;
			}
			
			document.all("cmbSMSCategory").focus();
		}
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all);BodyOnLoad();">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 89.34%; POSITION: absolute; TOP: 10px; HEIGHT: 467px">
			<form id="View_Courier_master" method="post" runat="server">
				<TABLE id="MainPanel" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD colSpan="2"><asp:label id="lblTitle" runat="server" Height="20px" Width="136px" CssClass="pagetitle" Font-Size="X-Small"
								Font-Bold="True">SMS Templates</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" ForeColor="Red" WIDTH="526px"></asp:label></TD>
					</TR>
				</TABLE>
				<table borderColor="white" border="0">
					<tr>
						<td align="center">SMS Category:
							<SELECT id="cmbSMSCategory" style="WIDTH: 210px" tabIndex="1" onchange="DisplayTemplates()"
								name="cmbSMSCategory" runat="server">
							</SELECT>
						</td>
						<td align="center">Template Name :<SELECT id="lstTemplateList" style="WIDTH: 288px" tabIndex="1" onchange="DisplayTemplateDtls()"
								name="lstTemplateList" runat="server"></SELECT>
						</td>
					</tr>
					<tr>
						<td>&nbsp;
						</td>
					</tr>
					<tr>
						<td style="WIDTH: 272px" vAlign="top" align="left">
							<FIELDSET style="WIDTH: 304px; HEIGHT: 192px"><LEGEND>Available Tags</LEGEND>
								<table style="WIDTH: 296px; HEIGHT: 168px">
									<tr>
										<td align="right"><SELECT id="lstTagList" style="BORDER-RIGHT: black thin solid; BORDER-TOP: black thin solid; BORDER-LEFT: black thin solid; WIDTH: 208px; BORDER-BOTTOM: black thin solid; HEIGHT: 160px"
												tabIndex="2" size="10" name="lstTagList" runat="server"></SELECT>
										</td>
										<td>
											<P><INPUT class="inputbutton" id="cmdGrpStart" style="WIDTH: 85px; HEIGHT: 20px" accessKey="g"
													onclick="AddGroupStart()" tabIndex="3" type="button" value="Group Start" name="cmdGrpStart"></P>
											<P><INPUT class="inputbutton" id="cmdMove" style="WIDTH: 32px; HEIGHT: 20px" accessKey="n"
													onclick="AddTemplateTagNames()" tabIndex="4" type="button" value=">>" name="cmdMove"></P>
											<P><INPUT class="inputbutton" id="cmdGrpEnd" style="WIDTH: 85px; HEIGHT: 20px" accessKey="g"
													onclick="AddGroupEnd()" tabIndex="5" type="button" value="Group End" name="cmdGrpEnd"></P>
										</td>
									</tr>
								</table>
							</FIELDSET>
						</td>
						<TD vAlign="top" align="left" rowSpan="2">
							<FIELDSET style="WIDTH: 98.42%; HEIGHT: 136px" align="top"><LEGEND>SMS Body</LEGEND>
								<table style="WIDTH: 304px; HEIGHT: 168px">
									<TR>
										<TD style="HEIGHT: 161px" vAlign="top"><TEXTAREA class="InputText" id="txtSMSBody" style="WIDTH: 376px; HEIGHT: 147px" tabIndex="10"
												name="txtSMSBody" rows="9" cols="44" runat="server"></TEXTAREA>
										</TD>
									</TR>
								</table>
							</FIELDSET>
						</TD>
					</tr>
				</table>
				<table>
					<tr>
						<td style="WIDTH: 317px">
							<fieldset style="WIDTH: 312px; HEIGHT: 144px"><legend>SMS Details</legend>
								<p>Auto cancel unsent SMS
									<SELECT id="cmbSMSCancelFrequncy" tabIndex="7" name="cmbSMSCancelFrequncy" runat="server">
										<OPTION selected>Daily</OPTION>
										<OPTION>Weekly</OPTION>
										<OPTION>Monthly</OPTION>
									</SELECT></p>
								Send this type of SMS <INPUT id="chkIsAllowed" tabIndex="8" type="checkbox" CHECKED name="chkIsAllowed" runat="server">
							</fieldset>
						</td>
						<td id="tdAccountTypes">
							<FIELDSET style="VERTICAL-ALIGN: super; WIDTH: 632px; HEIGHT: 154px; TEXT-ALIGN: left"><LEGEND>Applicable 
									Account Types</LEGEND>
								<TABLE style="WIDTH: 624px; HEIGHT: 126px" width="624">
									<tr>
										<td style="WIDTH: 105px">&nbsp;</td>
									</tr>
									<TR>
										<TD style="WIDTH: 105px; HEIGHT: 21px">Individual
										</TD>
										<td style="WIDTH: 45px; HEIGHT: 21px"><INPUT id="chkSimpleAll" onclick="chkAll('chkSimpleAll')" tabIndex="11" type="checkbox">&nbsp;All</td>
										<TD style="HEIGHT: 21px"><asp:checkboxlist id="chkListSimple" tabIndex="12" runat="server" RepeatColumns="5" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 105px; HEIGHT: 26px">Corporate
										</TD>
										<td style="WIDTH: 45px"><INPUT id="chkCorpAll" onclick="chkAll('chkCorpAll')" tabIndex="13" type="checkbox">&nbsp;All</td>
										<TD style="HEIGHT: 26px"><asp:checkboxlist id="chkListCorp" tabIndex="14" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
									</TR>
									<TR>
										<TD style="WIDTH: 105px">Clearing Member
										</TD>
										<td style="WIDTH: 45px"><INPUT id="chkCMAll" onclick="chkAll('chkCMAll')" tabIndex="15" type="checkbox">&nbsp;All</td>
										<TD><asp:checkboxlist id="chkListCm" tabIndex="16" runat="server" RepeatDirection="Horizontal"></asp:checkboxlist></TD>
									</TR>
								</TABLE>
							</FIELDSET>
						</td>
					</tr>
				</table>
				<div style="WIDTH: 100%" align="right"><INPUT id="hdnSMSCategory" style="DISPLAY: none; WIDTH: 50px; HEIGHT: 20px" type="hidden"
						name="hdnSMSCategory" runat="server"><INPUT id="hdnTemplateName" style="DISPLAY: none; WIDTH: 50px; HEIGHT: 20px" type="hidden"
						name="hdnTemplateName" runat="server"> <INPUT class="InputText" id="txtTemplateName" style="DISPLAY: none; WIDTH: 50px; HEIGHT: 20px"
						tabIndex="9" maxLength="50" size="40" name="txtTemplateName" runat="server" height="20" width="138">
					<INPUT class="InputText" id="txtTemplateDesc" style="DISPLAY: none; WIDTH: 50px; HEIGHT: 20px"
						tabIndex="6" readOnly maxLength="50" name="txtTemplateDesc" runat="server" height="20"
						width="138"><INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: inline; WIDTH: 80px; HEIGHT: 20px"
						accessKey="u" onclick="return ValidateEntry('U');" tabIndex="17" type="submit" value="Update" name="Submit1"
						runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="c"
						onclick="ClearDetails();" tabIndex="18" type="button" value="Clear" name="Submit1"></div>
				</TD></TR></TABLE></form>
		</DIV>
	</body>
</HTML>

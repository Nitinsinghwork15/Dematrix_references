<%@ Page language="c#" Codebehind="LetterBodyTemplate.aspx.cs" ValidateRequest="false" AutoEventWireup="false" Inherits="eDPBOS.CDSL.LetterBodyTemplate" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_IPVDetails</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<script language="javascript">
		
		function onCopy_Click()
		{
			document.all('hdnSubject').value=document.all('txtSubject').value;
			document.all('hdnSaluation').value=document.all('txtSaluation').value;
			document.all('hdnParagraph1').value=document.all('txtParagraph1').value;
			document.all('hdnParagraph2').value=document.all('txtParagraph2').value;
			document.all('hdnParagraph3').value=document.all('txtParagraph3').value;
			document.all('hdnParagraph4').value=document.all('txtParagraph4').value;
			document.all('hdnComplimentryClose').value=document.all('txtComplimentryClose').value;
			document.all('hdnSignatureLine').value=document.all('txtSignatureLine').value;
			//document.all('hdnEntryBy').value=document.all('txtEntryBy').value;
			//document.all('hdnEntryOn').value=document.all('txtEntryOn').value;
			//document.all('hdnLastModifiedBy').value=document.all('txtLastModifiedBy').value;
			//document.all('hdnLastModifiedOn').value=document.all('txtLastModifiedOn').value;
			
			document.all('hdnSubjectBold').value=document.all('chkSubjectBold').checked;
			document.all('hdnSubjectItalic').value=document.all('chkSubjectItalic').checked;
			document.all('hdnSubjectUnderline').value=document.all('chkSubjectUnderline').checked;
			
			document.all('hdnSaluationBold').value=document.all('chkSaluationBold').checked;
			document.all('hdnSaluationItalic').value=document.all('chkSaluationItalic').checked;
			document.all('hdnSaluationUnderline').value=document.all('chkSaluationUnderline').checked;
			
			document.all('hdnParagraph1Bold').value=document.all('chkParagraph1Bold').checked;
			document.all('hdnParagraph1Italic').value=document.all('chkParagraph1Italic').checked;
			document.all('hdnParagraph1Underline').value=document.all('chkParagraph1Underline').checked;
			
			document.all('hdnParagraph2Bold').value=document.all('chkParagraph2Bold').checked;
			document.all('hdnParagraph2Italic').value=document.all('chkParagraph2Italic').checked;
			document.all('hdnParagraph2Underline').value=document.all('chkParagraph2Underline').checked;
			
			document.all('hdnParagraph3Bold').value=document.all('chkParagraph3Bold').checked;
			document.all('hdnParagraph3Italic').value=document.all('chkParagraph3Italic').checked;
			document.all('hdnParagraph3Underline').value=document.all('chkParagraph3Underline').checked;
			
			document.all('hdnParagraph4Bold').value=document.all('chkParagraph4Bold').checked;
			document.all('hdnParagraph4Italic').value=document.all('chkParagraph4Italic').checked;
			document.all('hdnParagraph4Underline').value=document.all('chkParagraph4Underline').checked;
			
			document.all('hdnComplimentryCloseBold').value=document.all('chkComplimentryCloseBold').checked;
			document.all('hdnComplimentryCloseItalic').value=document.all('chkComplimentryCloseItalic').checked;
			document.all('hdnComplimentryCloseUnderline').value=document.all('chkComplimentryCloseUnderline').checked;
			
			document.all('hdnSignatureLineBold').value=document.all('chkSignatureLineBold').checked;
			document.all('hdnSignatureLineItalic').value=document.all('chkSignatureLineItalic').checked;
			document.all('hdnSignatureLineUnderline').value=document.all('chkSignatureLineUnderline').checked;
			
			document.all('cmdCopy').disabled=true;
		}
		function onPaste_Click()
		{//alert(document.all('txtSubject').value);alert(document.all('hdnSubject').value);
			if(document.all('txtSubject').value !='' || document.all('txtSaluation').value !='' || document.all('txtParagraph1').value !='' || document.all('txtComplimentryClose').value !='' || document.all('txtSignatureLine').value !='')
			{
				if(!confirm('Are you sure, Do you want to clear the existing body template'))
				{
					return;
				}
			}
			document.all('txtSubject').value=document.all('hdnSubject').value;
			document.all('txtSaluation').value=document.all('hdnSaluation').value;
			document.all('txtParagraph1').value=document.all('hdnParagraph1').value;
			document.all('txtParagraph2').value=document.all('hdnParagraph2').value;
			document.all('txtParagraph3').value=document.all('hdnParagraph3').value;
			document.all('txtParagraph4').value=document.all('hdnParagraph4').value;
			document.all('txtComplimentryClose').value=document.all('hdnComplimentryClose').value;
			document.all('txtSignatureLine').value=document.all('hdnSignatureLine').value;
			document.all('txtEntryBy').value='';//document.all('hdnEntryBy').value;
			document.all('txtEntryOn').value='dd/mm/yyyy';//document.all('hdnEntryOn').value;
			document.all('txtLastModifiedBy').value='';//document.all('hdnLastModifiedBy').value;
			document.all('txtLastModifiedOn').value='dd/mm/yyyy';//document.all('hdnLastModifiedOn').value;
			
			document.all('chkSubjectBold').checked=(document.all('hdnSubjectBold').value=='true')? true : false;
			document.all('chkSubjectItalic').checked=(document.all('hdnSubjectItalic').value=='true')? true : false;
			document.all('chkSubjectUnderline').checked=(document.all('hdnSubjectUnderline').value=='true')? true : false;
			
			document.all('chkSaluationBold').checked=(document.all('hdnSaluationBold').value=='true')? true : false;
			document.all('chkSaluationItalic').checked=(document.all('hdnSaluationItalic').value=='true')? true : false;
			document.all('chkSaluationUnderline').checked=(document.all('hdnSaluationUnderline').value=='true')? true : false;
			
			document.all('chkParagraph1Bold').checked=(document.all('hdnParagraph1Bold').value=='true')? true : false;
			document.all('chkParagraph1Italic').checked=(document.all('hdnParagraph1Italic').value=='true')? true : false;
			document.all('chkParagraph1Underline').checked=(document.all('hdnParagraph1Underline').value=='true')? true : false;
			
			document.all('chkParagraph2Bold').checked=(document.all('hdnParagraph2Bold').value=='true')? true : false;
			document.all('chkParagraph2Italic').checked=(document.all('hdnParagraph2Italic').value=='true')? true : false;
			document.all('chkParagraph2Underline').checked=(document.all('hdnParagraph2Underline').value=='true')? true : false;
			
			document.all('chkParagraph3Bold').checked=(document.all('hdnParagraph3Bold').value=='true')? true : false;
			document.all('chkParagraph3Italic').checked=(document.all('hdnParagraph3Italic').value=='true')? true : false;
			document.all('chkParagraph3Underline').checked=(document.all('hdnParagraph3Underline').value=='true')? true : false;
			
			document.all('chkParagraph4Bold').checked=(document.all('hdnParagraph4Bold').value=='true')? true : false;
			document.all('chkParagraph4Italic').checked=(document.all('hdnParagraph4Italic').value=='true')? true : false;
			document.all('chkParagraph4Underline').checked=(document.all('hdnParagraph4Underline').value=='true')? true : false;
			
			document.all('chkComplimentryCloseBold').checked=(document.all('hdnComplimentryCloseBold').value=='true')? true : false;
			document.all('chkComplimentryCloseItalic').checked=(document.all('hdnComplimentryCloseItalic').value=='true')? true : false;
			document.all('chkComplimentryCloseUnderline').checked=(document.all('hdnComplimentryCloseUnderline').value=='true')? true : false;
			
			document.all('chkSignatureLineBold').checked=(document.all('hdnSignatureLineBold').value=='true')? true : false;
			document.all('chkSignatureLineItalic').checked=(document.all('hdnSignatureLineItalic').value=='true')? true : false;
			document.all('chkSignatureLineUnderline').checked=(document.all('hdnSignatureLineUnderline').value=='true')? true : false;
			
			document.all('cmdPaste').disabled=true;
			
			changeFont('txtSubject');
			changeFont('txtSaluation');
			changeFont('txtParagraph1');
			changeFont('txtParagraph2');
			changeFont('txtParagraph3');
			changeFont('txtParagraph4');
			changeFont('txtComplimentryClose');
			changeFont('txtSignatureLine');
		}
		function onClear_Click()
		{
			clearControls();
			document.all('ddlDocumentDispatchType').selectedIndex=0;
		}
		function clearControls()
		{
			document.all('txtSubject').value='';
			document.all('txtSaluation').value='';
			document.all('txtParagraph1').value='';
			document.all('txtParagraph2').value='';
			document.all('txtParagraph3').value='';
			document.all('txtParagraph4').value='';
			document.all('txtComplimentryClose').value='';
			document.all('txtSignatureLine').value='';
			document.all('txtEntryBy').value='';
			document.all('txtEntryOn').value='';
			document.all('txtLastModifiedBy').value='';
			document.all('txtLastModifiedOn').value='';
			
			document.all('chkSubjectBold').checked=false;
			document.all('chkSubjectItalic').checked=false;
			document.all('chkSubjectUnderline').checked=false;
			
			document.all('chkSaluationBold').checked=false;
			document.all('chkSaluationItalic').checked=false;
			document.all('chkSaluationUnderline').checked=false;
			
			document.all('chkParagraph1Bold').checked=false;
			document.all('chkParagraph1Italic').checked=false;
			document.all('chkParagraph1Underline').checked=false;
			
			document.all('chkParagraph2Bold').checked=false;
			document.all('chkParagraph2Italic').checked=false;
			document.all('chkParagraph2Underline').checked=false;
			
			document.all('chkParagraph3Bold').checked=false;
			document.all('chkParagraph3Italic').checked=false;
			document.all('chkParagraph3Underline').checked=false;
			
			document.all('chkParagraph4Bold').checked=false;
			document.all('chkParagraph4Italic').checked=false;
			document.all('chkParagraph4Underline').checked=false;
			
			document.all('chkComplimentryCloseBold').checked=false;
			document.all('chkComplimentryCloseItalic').checked=false;
			document.all('chkComplimentryCloseUnderline').checked=false;
			
			document.all('chkSignatureLineBold').checked=false;
			document.all('chkSignatureLineItalic').checked=false;
			document.all('chkSignatureLineUnderline').checked=false;
			
			document.all('cmdCopy').disabled=true;
			document.all('cmdPaste').disabled=true;
		}
		function onSave_Click()
		{
			if(document.all('ddlDocumentDispatchType').value==0)
			{
				alert('Please Select Dispatch Type');
				return false;
			}
			if(document.all('txtSubject').value=='' || document.all('txtSaluation').value=='' || document.all('txtParagraph1').value=='' || document.all('txtComplimentryClose').value=='' || document.all('txtSignatureLine').value=='')
			{
				alert('Please Enter Mandatory Fields Subject, Saluation, Paragraph1, Complimentory Close and Signatory Line');
				return false;
			}
			else
			{
				return true;
			}
		}
		function on_changeDocumentDispatchType()
		{	
			
			if((document.all('ddlDocumentDispatchType').value=='0') || (document.all('ddlDocumentDispatchType').value !='0' || document.all('txtSubject').value.length==0 || document.all('txtSaluation').value.length==0))
			{
				document.all('cmdCopy').disabled=true;
				document.all('cmdPaste').disabled=true;
			}
			else
			{
				document.all('cmdCopy').disabled=false;
				document.all('cmdPaste').disabled=false;
				//document.all('cmdClear').disabled=false;
				
			}
			clearControls();
			
			if(document.all('ddlDocumentDispatchType').value!= 0)
				document.forms["FRM_LETTER_BODY_TEMPLATE"].submit();
			else
				document.all('ddlDocumentDispatchType').selectedIndex=0;
			//	onClear_Click();
		}
		function setParagraph1MaxSize()
		{ 
			var txtRemark = document.all('txtParagraph1').innerText;
			if(txtRemark.length>999)
				return false;
		}
		function setParagraph2MaxSize()
		{ 
			var txtRemark = document.all('txtParagraph2').innerText;
			if(txtRemark.length>999)
				return false;
		}
		function setParagraph3MaxSize()
		{ 
			var txtRemark = document.all('txtParagraph3').innerText;
			if(txtRemark.length>999)
				return false;
		}
		function setParagraph4MaxSize()
		{ 
			var txtRemark = document.all('txtParagraph4').innerText;
			if(txtRemark.length>999)
				return false;
		}
		function on_bodyLoad()
		{
			changeFont('txtSubject');
			changeFont('txtSaluation');
			changeFont('txtParagraph1');
			changeFont('txtParagraph2');
			changeFont('txtParagraph3');
			changeFont('txtParagraph4');
			changeFont('txtComplimentryClose');
			changeFont('txtSignatureLine');
		}	 
		function changeFont(txt)
		{
			var chk = txt.replace('txt','chk');
			document.getElementById(txt).style.fontWeight = document.getElementById(chk + 'Bold').checked ? 'bold' : 'normal';
			document.getElementById(txt).style.fontStyle = document.getElementById(chk + 'Italic').checked ? 'italic' : 'normal';
			document.getElementById(txt).style.textDecoration = document.getElementById(chk + 'Underline').checked ? 'underline' : 'none';
		}
	
		</script>
</HEAD>
	<body language="javascript" onload="on_bodyLoad();InitializeMenuArea();">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="FRM_LETTER_BODY_TEMPLATE" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Letter Body Template</asp:label></TD>
					</TR>
					<TR>
						<TD><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSessionUserId"
								runat="server"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Font-Size="XX-Small"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 632px; BORDER-BOTTOM: 1px solid; HEIGHT: 114px"
					cellSpacing="0" cellPadding="1" width="632" border="0">
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 21px">Dispatch Type</TD>
						<TD style="WIDTH: 10px; HEIGHT: 21px" align="right"></TD>
						<TD style="WIDTH: 323px; HEIGHT: 21px" colSpan="3"><SELECT id="ddlDocumentDispatchType" style="WIDTH: 385px; HEIGHT: 17px" tabIndex="0" onchange="on_changeDocumentDispatchType();"
								name="ddlDocumentDispatchType" runat="server"></SELECT></TD>
						<TD style="WIDTH: 185px; HEIGHT: 21px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 21px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 21px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 21px">
						</TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 23px"><STRONG>Part</STRONG></TD>
						<TD style="WIDTH: 10px; HEIGHT: 23px" align="right"></TD>
						<TD style="WIDTH: 323px; HEIGHT: 23px" colSpan="3"><STRONG>Content</STRONG></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><STRONG>B</STRONG></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><STRONG><EM>I</EM></STRONG></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><STRONG><U>U</U></STRONG></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 23px">Subject</TD>
						<TD style="WIDTH: 10px; HEIGHT: 23px" align="right"><FONT color="#ff0066">*</FONT></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px" colSpan="3"><INPUT class="inputtext" id="txtSubject" style="WIDTH: 384px; HEIGHT: 20px" tabIndex="1"
								type="text" maxLength="256" size="58" name="txtSubject" runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><INPUT id="chkSubjectBold" tabIndex="2" type="checkbox" value="on" name="chkSubjectBold"
								runat="server" onclick="changeFont('txtSubject')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><INPUT id="chkSubjectItalic" tabIndex="3" type="checkbox" name="chkSubjectItalic" runat="server" onclick="changeFont('txtSubject')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><INPUT id="chkSubjectUnderline" tabIndex="4" type="checkbox" name="chkSubjectUnderline"
								runat="server" onclick="changeFont('txtSubject')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 23px"><INPUT id="hdnSubject" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSubject"
								runat="server"><INPUT id="hdnSubjectBold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSubjectBold"
								runat="server"><INPUT id="hdnSubjectItalic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSubjectItalic"
								runat="server"><INPUT id="hdnSubjectUnderline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSubjectUnderline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Saluation</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"><FONT color="#ff0066">*</FONT></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="3"><INPUT class="InputText" id="txtSaluation" style="WIDTH: 384px; HEIGHT: 20px" tabIndex="5"
								type="text" maxLength="256" size="58" name="txtSaluation" runat="server" Height="20px" WIDTH="134px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkSaluationBold" tabIndex="6" type="checkbox" name="chkSaluationBold" runat="server" onclick="changeFont('txtSaluation')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkSaluationItalic" tabIndex="7" type="checkbox" name="chkSaluationItalic" runat="server" onclick="changeFont('txtSaluation')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkSaluationUnderline" tabIndex="8" type="checkbox" name="chkSaluationUnderline" onclick="changeFont('txtSaluation')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="hdnSaluation" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSaluation"
								runat="server"><INPUT id="hdnSaluationBold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSaluationBold"
								runat="server"><INPUT id="hdnSaluationItalic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSaluationItalic"
								runat="server"><INPUT id="hdnSaluationUnderline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSaluationUnderline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Paragraph1</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"><FONT color="#ff0066">*</FONT></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="3"><TEXTAREA runat="server" class="inputtext" onkeypress="return setParagraph1MaxSize();" id="txtParagraph1"
								style="WIDTH: 384px; HEIGHT: 55px" tabIndex="9" name="txtParagraph1"></TEXTAREA></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph1Bold" tabIndex="10" type="checkbox" name="chkParagraph1Bold" runat="server" onclick="changeFont('txtParagraph1')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph1Italic" tabIndex="11" type="checkbox" name="chkParagraph1Italic" onclick="changeFont('txtParagraph1')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph1Underline" tabIndex="12" type="checkbox" name="chkParagraph1Underline" onclick="changeFont('txtParagraph1')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="hdnParagraph1" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph1"
								runat="server"><INPUT id="hdnParagraph1Bold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph1Bold"
								runat="server"><INPUT id="hdnParagraph1Italic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph1Italic"
								runat="server"><INPUT id="hdnParagraph1Underline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph1Underline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Paragraph2</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="3"><TextArea class="inputText" onkeypress="return setParagraph2MaxSize();" id="txtParagraph2"
								style="WIDTH: 384px; HEIGHT: 55px" tabIndex="13" name="txtParagraph2" runat="server"></TextArea></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph2Bold" tabIndex="14" type="checkbox" name="chkParagraph2Bold" runat="server" onclick="changeFont('txtParagraph2')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph2Italic" tabIndex="15" type="checkbox" name="chkParagraph2Italic" onclick="changeFont('txtParagraph2')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph2Underline" tabIndex="16" type="checkbox" name="chkParagraph2Underline" onclick="changeFont('txtParagraph2')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="hdnParagraph2" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph2"
								runat="server"><INPUT id="hdnParagraph2Bold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph2Bold"
								runat="server"><INPUT id="hdnParagraph2Italic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph2Italic"
								runat="server"><INPUT id="hdnParagraph2Underline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph2Underline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Paragraph3</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="3"><textarea class="inputText" onkeypress="return setParagraph3MaxSize();" id="txtParagraph3"
								style="WIDTH: 384px; HEIGHT: 55px" tabIndex="17" name="txtParagraph3" runat="server"></textarea></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph3Bold" tabIndex="18" type="checkbox" name="chkParagraph3Bold" runat="server" onclick="changeFont('txtParagraph3')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph3Italic" tabIndex="19" type="checkbox" name="chkParagraph3Italic" onclick="changeFont('txtParagraph3')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph3Underline" tabIndex="20" type="checkbox" name="chkParagraph3Underline" onclick="changeFont('txtParagraph3')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="hdnParagraph3" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph3"
								runat="server"><INPUT id="hdnParagraph3Bold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph3Bold"
								runat="server"><INPUT id="hdnParagraph3Italic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph3Italic"
								runat="server"><INPUT id="hdnParagraph3Underline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph3Underline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Paragraph4</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="3"><textarea class="inputText" onkeypress="return setParagraph4MaxSize();" id="txtParagraph4"
								style="WIDTH: 384px; HEIGHT: 55px" tabIndex="21" name="txtParagraph4" runat="server"></textarea></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph4Bold" tabIndex="22" type="checkbox" name="chkParagraph4Bold" runat="server" onclick="changeFont('txtParagraph4')"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph4Italic" tabIndex="23" type="checkbox" name="chkParagraph4Italic" onclick="changeFont('txtParagraph4')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkParagraph4Underline" tabIndex="24" type="checkbox" name="chkParagraph4Underline" onclick="changeFont('txtParagraph4')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="hdnParagraph4" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph4"
								runat="server"><INPUT id="hdnParagraph4Bold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph4Bold"
								runat="server"><INPUT id="hdnParagraph4Italic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph4Italic"
								runat="server"><INPUT id="hdnParagraph4Underline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnParagraph4Underline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 27px">Complimentry Close</TD>
						<TD style="WIDTH: 10px; HEIGHT: 27px" align="right"><FONT color="#ff0066">*</FONT></TD>
						<TD style="WIDTH: 185px; HEIGHT: 27px" colSpan="3"><INPUT class="inputText" id="txtComplimentryClose" style="WIDTH: 384px; HEIGHT: 20px" tabIndex="25"
								type="text" maxLength="256" size="53" name="txtComplimentryClose" runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 27px"><INPUT id="chkComplimentryCloseBold" tabIndex="26" type="checkbox" name="chkComplimentryCloseBold" onclick="changeFont('txtComplimentryClose')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 27px"><INPUT id="chkComplimentryCloseItalic" tabIndex="27" type="checkbox" name="chkComplimentryCloseItalic" onclick="changeFont('txtComplimentryClose')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 27px"><INPUT id="chkComplimentryCloseUnderline" tabIndex="28" type="checkbox" name="chkComplimentryCloseUnderline" onclick="changeFont('txtComplimentryClose')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 27px"><INPUT id="hdnComplimentryClose" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnComplimentryClose"
								runat="server"><INPUT id="hdnComplimentryCloseBold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnComplimentryCloseBold"
								runat="server"><INPUT id="hdnComplimentryCloseItalic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden"
								name="hdnComplimentryCloseItalic" runat="server"><INPUT id="hdnComplimentryCloseUnderline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden"
								name="hdnComplimentryCloseUnderline" runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Signature Line</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"><FONT color="#ff0066">*</FONT></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="3"><INPUT class="inputText" id="txtSignatureLine" style="WIDTH: 384px; HEIGHT: 20px" tabIndex="29"
								type="text" maxLength="256" size="50" name="txtSignatureLine" runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkSignatureLineBold" tabIndex="30" type="checkbox" name="chkSignatureLineBold" onclick="changeFont('txtSignatureLine')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkSignatureLineItalic" tabIndex="31" type="checkbox" name="chkSignatureLineItalic" onclick="changeFont('txtSignatureLine')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="chkSignatureLineUnderline" tabIndex="32" type="checkbox" name="chkSignatureLineUnderline" onclick="changeFont('txtSignatureLine')"
								runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT id="hdnSignatureLine" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSignatureLine"
								runat="server"><INPUT id="hdnSignatureLineBold" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSignatureLineBold"
								runat="server"><INPUT id="hdnSignatureLineItalic" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSignatureLineItalic"
								runat="server"><INPUT id="hdnSignatureLineUnderline" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnSignatureLineUnderline"
								runat="server"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Entry By</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"></TD>
						<TD style="WIDTH: 197px; HEIGHT: 25px"><INPUT class="inputText" id="txtEntryBy" style="WIDTH: 168px; HEIGHT: 20px" tabIndex="1"
								readOnly type="text" maxLength="10" size="22" name="txtEntryBy" runat="server"></TD>
						<TD style="WIDTH: 38px; HEIGHT: 25px">On</TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px" colSpan="1" rowSpan="1"><INPUT class="inputText" id="txtEntryOn" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="1"
								readOnly type="text" maxLength="10" size="24" name="txtEntryOn" runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 216px; HEIGHT: 25px">Last Modified By</TD>
						<TD style="WIDTH: 10px; HEIGHT: 25px" align="right"></TD>
						<TD style="WIDTH: 197px; HEIGHT: 25px"><INPUT class="inputText" id="txtLastModifiedBy" style="WIDTH: 168px; HEIGHT: 20px" tabIndex="1"
								readOnly type="text" maxLength="10" size="22" name="txtLastModifiedBy" runat="server"></TD>
						<TD style="WIDTH: 38px; HEIGHT: 25px">On</TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"><INPUT class="inputText" id="txtLastModifiedOn" style="WIDTH: 176px; HEIGHT: 20px" tabIndex="1"
								readOnly type="text" maxLength="10" size="22" name="txtLastModifiedOn" runat="server"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
						<TD style="WIDTH: 185px; HEIGHT: 25px"></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="5"><INPUT class="InputButton" id="cmdCopy" style="WIDTH: 80px; HEIGHT: 20px" accessKey="O"
								onclick="return onCopy_Click();" tabIndex="33" type="button" value="Copy" name="cmdCopy" runat="server">&nbsp;<INPUT class="InputButton" id="cmdPaste" style="WIDTH: 80px; HEIGHT: 20px" accessKey="P"
								onclick="return onPaste_Click();" tabIndex="34" type="button" value="Paste" name="cmdPaste" runat="server">&nbsp;<INPUT class="InputButton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
								onclick="return onSave_Click();" tabIndex="35" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="onClear_Click();" tabIndex="36" type="button" value="Clear" name="cmdClear">&nbsp;</TD>
						<TD align="left"></TD>
						<TD align="left"></TD>
						<TD align="left"></TD>
						<TD align="left"></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

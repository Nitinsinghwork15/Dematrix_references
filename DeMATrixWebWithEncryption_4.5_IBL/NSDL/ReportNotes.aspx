<%@ Page language="c#" Codebehind="ReportNotes.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.ReportNotes" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>Report Notes</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="Javascript">

var retVal = new Object();
function cmdOk_onclick() 
{

	retVal.Note1 = document.all("txtNote1").value.replace("&","and").replace("&","and").replace("&","and");
	retVal.Note2 = document.all("txtNote2").value.replace("&","and").replace("&","and").replace("&","and");
	retVal.Note3 = document.all("txtNote3").value.replace("&","and").replace("&","and").replace("&","and");
	retVal.Note4 = document.all("txtNote4").value.replace("&","and").replace("&","and").replace("&","and");
	window.close(); 		
}
function window_onunload() 
{
	retVal.Note1 = document.all("txtNote1").value.replace("&","and").replace("&","and").replace("&","and");
	retVal.Note2 = document.all("txtNote2").value.replace("&","and").replace("&","and").replace("&","and");
	retVal.Note3 = document.all("txtNote3").value.replace("&","and").replace("&","and").replace("&","and");
	retVal.Note4 = document.all("txtNote4").value.replace("&","and").replace("&","and").replace("&","and");
	window.returnValue = retVal;

    return true;    
}
function cmdCancel_onclick() 
{

	retVal.Note1 = "";
	retVal.Note2 = "";
	retVal.Note3 = "";
	retVal.Note4 = "";
	window.returnValue = retVal;
	window.close(); 
	
}
function window_onload()
{
	document.all("txtNote1").value = retVal.Note1  ;
	document.all("txtNote2").value = retVal.Note2  ;
	document.all("txtNote3").value = retVal.Note3  ;
	document.all("txtNote4").value = retVal.Note4  ;
}

function DisplayNotes(note1,note2,note3,note4)
{
	retVal.Note1 = note1;
	retVal.Note2 = note2;
	retVal.Note3 = note3;
	retVal.Note4 = note4;
}
function addhandlers(f)
		{
	
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				
				if (e.name == "txtNote1")
				{   
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}    
			}
			
			return true;
		}
		
		
		function CmdsaveOnClick()
		{
		
		//alert(document.all("txtNote1").value);
		return true
		}

		</script>
</HEAD>
	<BODY onload="addhandlers(document.all); window_onload();" onunload="window_onunload();">
		<form id="ReportNotes" method="post" runat="server">
			<TABLE id="Table1" style="WIDTH: 520px; HEIGHT: 160px" height="160" cellSpacing="0" cellPadding="0"
				width="520" align="center" border="0">
				<TR>
					<TD style="HEIGHT: 19px" align="center" width="642" colSpan="2"><FONT size="2"><STRONG>Notes 
								for&nbsp;Report
								<asp:dropdownlist id="ddlReportType" runat="server" Width="221px">
									<asp:ListItem Value="StatementTransaction">Statement Transaction</asp:ListItem>
									<asp:ListItem Value="CrDrNotes">Cr Dr Notes</asp:ListItem>
								</asp:dropdownlist></STRONG></FONT><INPUT class="inputbutton" id="cmdGetDefaultValues" style="WIDTH: 80px; HEIGHT: 20px" accessKey="g"
							type="submit" value="Get" name="cmdGetDefaultValues" runat="server">
					</TD>
				</TR>
				<TR>
					<TD align="left" width="642" colSpan="2">
						<table>
							<tr>
								<td><STRONG>Sr. No</STRONG></td>
								<td><STRONG>&nbsp;Note Description</STRONG></td>
							</tr>
							<tr>
								<td>1</td>
								<td><INPUT class="InputText" id="txtNote1" style="WIDTH: 464px; HEIGHT: 20px" type="text" maxLength="252"
										size="72" name="txtNote1" runat="server"></td>
							</tr>
							<tr>
								<td>2</td>
								<td><INPUT class="inputtext" id="txtNote2" style="WIDTH: 464px; HEIGHT: 20px" type="text" maxLength="252"
										size="72" name="txtNote2" runat="server"></td>
							</tr>
							<tr>
								<td>3</td>
								<td><INPUT class="inputtext" id="txtNote3" style="WIDTH: 464px; HEIGHT: 20px" type="text" maxLength="252"
										size="72" name="txtNote3" runat="server"></td>
							</tr>
							<tr>
								<td>4</td>
								<td><INPUT class="inputtext" id="txtNote4" style="WIDTH: 464px; HEIGHT: 20px" type="text" maxLength="252"
										size="72" name="txtNote4" runat="server"></td>
							</tr>
						</table>
					</TD>
				</TR>
				<TR>
					<TD align="center" width="642" colSpan="2"><INPUT class="inputbutton" id="cmdSaveDefaultValues" style="WIDTH: 80px; HEIGHT: 20px"
							accessKey="s" onclick="return CmdsaveOnClick();" type="submit" value="Set" name="cmdSaveDefaultValues" runat="server">
						<INPUT class="inputbutton" id="cmdClr" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
							accessKey="c" type="button" value="Clear" name="cmdClr" runat="server"> <INPUT class="inputbutton" id="cmdOk" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
							accessKey="o" onclick="return cmdOk_onclick()" type="button" value="OK" name="cmdOk" runat="server">
						<INPUT class="inputbutton" id="CmdCancel" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
							onclick="return cmdCancel_onclick()" type="button" value="Cancel" name="cmdCancel"
							runat="server"></TD>
				</TR>
			</TABLE>
			<INPUT id="hdnReortNotesXml" style="WIDTH: 18px; HEIGHT: 22px" type="hidden" size="1" name="hdnReortNotesXml"
				runat="server">
		</form>
		<IFRAME id="tmpFrame" style="DISPLAY: none; Z-INDEX: 102; LEFT: 27px; WIDTH: 380px; POSITION: absolute; TOP: 295px; HEIGHT: 15px"
			name="tmpFrame"></IFRAME>
	</BODY>
</HTML>

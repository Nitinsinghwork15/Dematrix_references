<%@ Page language="c#" Codebehind="HolidayMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.HolidayMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>HolidayMaster</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		var orgStatusIndex;			

function makeReadOnly(sArg)
		{	
			document.all("cmdSave").disabled=false	
			if(sArg == "NES" )	
			{		
				// date not before and sunday 		
				//alert('date not before and sunday ');
				document.all("chkHolidayForDP").disabled=false ;									
				document.all("cmdSave").disabled=false;	
			}
			else if (sArg == "ES")
			{ 	
				//alert("date  before and sunday ");
				// date  before and sunday 									
				//document.all("chkHolidayForDP").disabled= true ;													
				document.all("txtHolidayDate").readOnly=false;							
				document.all("cmdSave").value="Save";
			}
			else 
			{				
				//document.all("chkHolidayForDP").disabled= true ;													
				document.all("txtHolidayDate").readOnly=false;							
				document.all("cmdSave").value="Save";
			}
		}
	
		function ClearAll()
		{
				document.all("txtHolidayDate").value="";				
				document.all("lblMessage").innerHTML="";
				document.all("divErrors").innerHTML =  "";
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";			
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
		}	

function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		}
	}		
		
		function cmdSearch_onClick()
		{
			var sErrors="";
			if(document.all("txtMonth").value.length==0)
			{
				sErrors = sErrors + "Enter Month";
			}
			else	
			{
			if(document.all("txtMonth").value > 13)
				sErrors = sErrors + "Invalid Month";	

			}
			if(document.all("txtYear").value.length==0)
			{
					sErrors = sErrors + "<BR> Enter Year";	
			}
			else
			{
				if(document.all("txtYear").value.length < 4)
					sErrors = sErrors + " <BR> Invalid Year";				
			}		
			
			
			if(sErrors=="")
			{
					
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";			
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.display="inline";
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.display="inline";
				return false;			
			}	
		}
		function cmdCancel_onClick()
		{
			ClearAll();
			//document.all("cmdNew").style.display ="inline";
			document.all("cmdModify").style.display="none";
			document.all("cmdSave").value="Save";				
			document.all("hdnIsNew").value="0"; 
			
			document.all("cmdSave").disabled=false
			document.all("cmdSearch").disabled=false;			
			return;
		}
		
		
	function New_holiday()
	{	
		
		ClearAll();
		document.all("txtHolidayDate").readOnly=false;		
		document.all("cmdSave").disabled=false;
		//document.all("cmdNew").style.display="none"
		document.all("cmdModify").style.display="none"
		document.all("cmdCancel").style.display="inline"
		document.all("cmdSave").disabled =false;
		document.all("cmdSave").value="Save";
		document.all("hdnIsNew").value="1";
		//document.all("chkHolidayForDP").disabled=true ;
		//alert(document.hdnIsNew);
	}	
	
		
		function cmdModify_onClick()
		{ 
			
			document.all("cmdModify").style.display="none"
			//document.all("cmdModify").disabled="disabled";
			document.all("txtHolidayDate").readOnly=true;			
			document.all("cmdSave").disabled=false;
			document.all("cmdSave").value="Update";
			
			document.all("hdnIsNew").value = "0";
			//alert(document.all("hdnIsNew").value);
			//document.all("cmdNew").style.display="none"
			document.all("cmdCancel").disabled=false;
		}
		
	function ValidateInputForm()
	{
		var sErrors="";				
		if (document.all("txtHolidayDate").value=="")
				sErrors = sErrors +"\n" + "Error, Missing Date";
		
		if(!document.all("chkHolidayForNSDL").checked &&
		   !document.all("chkHolidayForStkExchange").checked &&
		   !document.all("chkHolidayForDP").checked )
			{
				if(document.all("cmdSave").value != "Update")
					sErrors = sErrors + "Error, Select Holiday For" +"\n";
			}
		if(sErrors=="")
		{
			var result = true;
			if(document.all("chkHolidayForNSDL").checked)
			{
				result = result && confirm("Please confirm that depository has holiday and there are no files available for download from depository, marking depository holiday will not allow uploading any Transaction/COD, holding files for the day and will also not allow the process the instruction with execution date same as holiday.");
			}
			if (document.all("chkHolidayForStkExchange").checked)
			{
				result = result && confirm("System will not allow uploading valuation files for the trade holiday and will not be allowed any inter-depository instructions with execution date same as holiday.");
			}
			if (document.all("chkHolidayForDP").checked && !document.all("chkHolidayForNSDL").checked)
			{
				result = result && confirm("You have selected only head office holiday, kindly confirm that the depository are working on the specified date and transaction/COD, holding files will be available for date,  transaction/holding/COD files are mandatory for this selection, in case the depository has holiday then please select Depository holiday in holiday marking ");
			}
			return result;
		}
		else
		{
			alert(sErrors);
			return false;			
		}	
	}
	
var RlsCount = 0 ;
var RecordCount =0;
var retVal = new Object();
var lastRowSelected = null; 
var sel = 0;





function setReturnValue(date_of_holiday,holiday_for ,entry_by ,last_modified_on, HoliDayForCodes,HolidayReason)
{
	retVal.date_of_holiday = date_of_holiday ;
	retVal.holiday_for = holiday_for ;
	retVal.entry_by = entry_by  ;
	
	document.all("txtReason").value = HolidayReason;
	document.all("hdnLastModifiedOn").value = last_modified_on;
	document.all("txtHolidayDate").style.display="inline";
	document.all("txtHolidayDate").style.visibility="visible";
	document.all("txtHolidayDate").value =date_of_holiday ;	
	
	document.all("txtHolidayDate").readOnly=true;		
	if((HoliDayForCodes & 1) != 0)
	{
		document.all("chkHolidayForNSDL").checked = true;
		document.all("hdnIsNew").value = "0";
		document.all("cmdSave").value = "Update";
	}
	else
	{
		document.all("chkHolidayForNSDL").checked = false;
	}
	if((HoliDayForCodes & 2) != 0)
	{
		document.all("chkHolidayForStkExchange").checked = true;
		document.all("hdnIsNew").value = "0";
		document.all("cmdSave").value = "Update";
	}
	else
	{
		document.all("chkHolidayForStkExchange").checked = false;
		
	}	
	if((HoliDayForCodes & 4) != 0)
	{	
		document.all("chkHolidayForDP").checked = true;
		document.all("hdnIsNew").value = "0";
		document.all("cmdSave").value = "Update";
	}
	else
	{		
		document.all("chkHolidayForDP").checked = false;
	}	
}
		
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; LEFT: 8px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 8px">
			<form id="HolidayMaster" method="post" runat="server">
				<asp:label id="lblMessage" runat="server" Width="563px" ForeColor="#C00000"></asp:label>
				<TABLE id="Table1" style="WIDTH: 625px; HEIGHT: 460px" width="625" align="center">
					<TBODY>
						<TR>
							<TD>
								<DIV id="lblTitle" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG>Holiday&nbsp;Master</STRONG></FONT></DIV>
								<DIV id="Div1" style="DISPLAY: inline" runat="server">
									<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
										cellSpacing="0" cellPadding="0" width="100%" border="0">
										<TR>
											<TD>Date of Holiday</TD>
											<TD colSpan="2">
												<INPUT class="InputText" id="txtHolidayDate" style="WIDTH: 80px; HEIGHT: 20px" type="text"
													maxLength="10" size="7" name="txtHolidayDate" runat="server"> <INPUT id="hdnLastModifiedOn" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" size="1"
													name="hdnLastModifiedOn" runat="server"> <INPUT id="hdnIsNew" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" value="2"
													name="hdnIsNew" runat="server">&nbsp;Reason <INPUT class="InputText" id="txtReason" onkeypress="eventHandler('STRING')" style="HEIGHT: 20px"
													type="text" maxLength="50" size="50" name="txtHolidayDate" runat="server"></TD>
										</TR>
										<TR>
											<TD>Holiday For</TD>
											<TD colspan="2">
												<asp:checkbox id="chkHolidayForNSDL" runat="server" Text="Depository Holiday(NSDL)"></asp:checkbox>&nbsp;
												<asp:checkbox id="chkHolidayForStkExchange" runat="server" Text="Trade Holiday(Stock Exchange)"></asp:checkbox>&nbsp;
												<asp:checkbox id="chkHolidayForDP" runat="server" Text="Head Office Holiday"></asp:checkbox>
											</TD>
											
										</TR>
										<tr>
												<TD colspan="3" align="center">&nbsp;<INPUT class="inputbutton" id="cmdModify" onclick="cmdModify_onClick();" type="button"
													value="Modify" name="cmdModify" runat="server" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M">&nbsp;<INPUT class="inputButton" id="cmdSave" onclick="return(ValidateInputForm());" type="submit"
													value="Save" name="cmdSave" runat="server" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S">&nbsp;<INPUT class="inputButton" id="cmdCancel" onclick="cmdCancel_onClick()" type="button" value="Cancel"
													name="cmdCancel" runat="server" style="WIDTH: 80px; HEIGHT: 20px" accessKey="X"></TD>
										</tr>
									</TABLE>
								</DIV>
								<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; HEIGHT: 423px"
									cellSpacing="0" align="center" border="0" width="100%">
									<TR>
										<TD>Month <INPUT id="txtMonth" type="text" maxLength="2" size="1" name="txtMonth" runat="server"
												class="InputText" style="WIDTH: 30px; HEIGHT: 20px">&nbsp;&nbsp; Year <INPUT id="txtYear" type="text" maxLength="4" size="2" name="txtYear" runat="server" class="InputText"
												style="WIDTH: 46px; HEIGHT: 20px"></TD>
										<TD align="right">
											<INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
												onclick="return cmdSearch_onClick();" type="submit" value="Search" runat="server"></TD>
									</TR>
									<TR>
										<TD colSpan="2" vAlign="top"><asp:calendar id="calHolidays" runat="server" Width="100%" ForeColor="Black" BorderColor="Black"
												Font-Names="Verdana" Font-Size="9pt" Height="250px" CellSpacing="1" BackColor="White" NextPrevFormat="ShortMonth" BorderStyle="Solid">
												<TodayDayStyle ForeColor="White" BackColor="#999999"></TodayDayStyle>
												<DayStyle BackColor="#CCCCCC"></DayStyle>
												<NextPrevStyle Font-Size="8pt" Font-Bold="True" ForeColor="White"></NextPrevStyle>
												<DayHeaderStyle Font-Size="8pt" Font-Bold="True" Height="8pt" ForeColor="#333333"></DayHeaderStyle>
												<SelectedDayStyle ForeColor="White" BackColor="#333399"></SelectedDayStyle>
												<TitleStyle Font-Size="12pt" Font-Bold="True" Height="12pt" ForeColor="White" BackColor="#333399"></TitleStyle>
												<OtherMonthDayStyle ForeColor="#999999"></OtherMonthDayStyle>
											</asp:calendar></TD>
									</TR>
									<TR>
										<TD colSpan="2"><asp:xml id="XmlHolidayMaster" runat="server" TransformSource="css/HolidayMaster.xslt"></asp:xml></TD>
									</TR>
								</TABLE>
								</TD></TR></TBODY></TABLE></DIV>
			</form>
			
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
		<div id="divNotes" style="POSITION:absolute;">
			<ul id = "DPHoliday" style="POSITION:absolute; margin-LEFT: 154px; margin-top: 50px;width:625px">
					<li>
						Depository Holiday : System will not allow to upload any Transaction, Holding, COD for the day
						<br/>
					</li>
					
					<li>
						Trade Holiday : Stock Exchange System will not allow processing the instruction with execution date of Depository holiday.
						<br/>
					</li>
					
					<li>
						Head Office Holiday : No Business Day will be process for this date i.e. no EOD BOD process for the holiday date
					</li>
			</ul>
		</div>	
	</BODY>
</HTML>

<%@ Page language="c#" Codebehind="HolidayMaster.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.HolidayMaster" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>HolidayMaster</title>
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/tabsheet.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script> 
		var orgStatusIndex;			

		
		function ClearAll()
		{
				document.all("txtHolidayDate").value="";				
				document.all("txtReason").value="";
				document.all("lblMessage").innerHTML="";
				document.all("divErrors").innerHTML =  "";
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";			
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				document.all("txtReason").value="";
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
			
			document.all("cmdSave").disabled="disabled"
			document.all("cmdSearch").disabled=false;			
			return;
		}
		
		
	function New_holiday()
	{	ClearAll();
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
			
		function makeReadOnly(sArg)
		{	
			document.all("cmdSave").disabled=false;					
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
		function cmdModify_onClick()
		{ 
			
			document.all("cmdModify").style.display="none"
			//document.all("cmdModify").disabled="disabled";
			document.all("txtHolidayDate").readOnly=true;			
			document.all("cmdSave").disabled=false;
			document.all("cmdSave").value="Update";						
			document.all("hdnIsNew").value = "0";			
			document.all("cmdCancel").disabled=false;
		}
		
	function ValidateInputForm()
	{
		var sErrors="";				
		if (document.all("txtHolidayDate").value=="")
				sErrors = sErrors +"<BR>" + "Enter Date";
		
		if(!document.all("chkHolidayForCDSL").checked &&
		   !document.all("chkHolidayForStkExchange").checked &&
		   !document.all("chkHolidayForDP").checked )
			{
				if(document.all("cmdSave").value != "Update")
					sErrors = sErrors + "Error, Select Holiday For" +"\n";
			}

		if(sErrors=="")
		{
			var result = true;
			if(document.all("chkHolidayForCDSL").checked)
			{
				result = result && confirm("Please confirm that depository has holiday and there are no files available for download from depository, marking depository holiday will not allow uploading any Transaction/DP57, holding files for the day and will also not allow the process the instruction with execution date same as holiday.");
			}
			if (document.all("chkHolidayForStkExchange").checked)
			{
				result = result && confirm("System will not allow uploading valuation files for the trade holiday and will not be allowed any inter-depository instructions with execution date same as holiday.");	
			}
			if (document.all("chkHolidayForDP").checked && (!document.all("chkHolidayForCDSL").checked))
			{
				result = result && confirm("You have selected only head office holiday, kindly confirm that the depository are working on the specified date and transaction/COD, holding files will be available for date,  transaction/holding/DP57 files are mandatory for this selection, in case the depository has holiday then please select Depository holiday in holiday marking ");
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

function setReturnValue(date_of_holiday,holiday_for ,entry_by ,last_modified_on, HoliDayForCodes, HolidayReason )
{
	alert
	retVal.date_of_holiday = date_of_holiday ;
	retVal.holiday_for = holiday_for ;
	retVal.entry_by = entry_by  ;
	
	document.all("hdnLastModifiedOn").value = last_modified_on;
	document.all("txtReason").value = HolidayReason;
	document.all("txtHolidayDate").style.display="inline";
	document.all("txtHolidayDate").style.visibility="visible";
	document.all("txtHolidayDate").value =date_of_holiday ;	
	
	document.all("txtHolidayDate").readOnly=true;		
	if((HoliDayForCodes & 1) != 0)
	{
		document.all("chkHolidayForCDSL").checked = true;
		document.all("hdnIsNew").value = "0";
		document.all("cmdSave").value = "Update";

	}
	else
	{
		document.all("chkHolidayForCDSL").checked = false;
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
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 8px; LEFT: 8px">
			<form id="HolidayMaster" method="post" runat="server">
				<asp:label id="lblMessage" runat="server" Width="563px" ForeColor="#C00000"></asp:label>
				<TABLE style="WIDTH: 625px; HEIGHT: 460px" id="Table1" width="625" align="center">
					<TBODY>
						<TR>
							<TD>
								<DIV style="DISPLAY: inline" id="lblTitle" runat="server"><STRONG>Holiday&nbsp;Master</STRONG></FONT></DIV>
								<DIV style="DISPLAY: inline" id="Div1" runat="server">
									<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
										id="Table3" border="0" cellSpacing="0" cellPadding="0" width="100%">
										<TR>
											<TD>Date of Holiday</TD>
											<TD colSpan="2"><INPUT style="WIDTH: 80px; HEIGHT: 20px" id="txtHolidayDate" class="InputText" maxLength="10"
													size="7" name="txtHolidayDate" runat="server">&nbsp; <INPUT style="WIDTH: 22px; HEIGHT: 19px" id="hdnLastModifiedOn" size="1" type="hidden"
													name="hdnLastModifiedOn" runat="server">&nbsp; <INPUT style="WIDTH: 24px; HEIGHT: 19px" id="hdnIsNew" value="2" size="1" type="hidden"
													name="hdnIsNew" runat="server">&nbsp;Reason <INPUT id="txtReason" class="InputText" onkeypress="eventHandler('STRING');" maxLength="50"
													name="txtReason" runat="server"></TD>
										</TR>
										<TR>
											<TD>Holiday For</TD>
											<TD colspan="2"><asp:checkbox id="chkHolidayForCDSL" runat="server" Text="Depository Holiday(CDSL)"></asp:checkbox>&nbsp;
												<asp:checkbox id="chkHolidayForStkExchange" runat="server" Text="Trade Holiday(Stock Exchange)"></asp:checkbox>&nbsp;
												<asp:checkbox id="chkHolidayForDP" runat="server" Text="Head Office Holiday"></asp:checkbox>
											</TD>
											
										</TR>
										<tr>
										<TD colspan="3" align="center"><INPUT accessKey="M" style="WIDTH: 80px; HEIGHT: 20px" id="cmdModify" class="inputbutton"
													onclick="cmdModify_onClick();" value="Modify" type="button" name="cmdModify" runat="server">
												<INPUT accessKey="S" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSave" class="inputButton"
													onclick="return ValidateInputForm();" value="Save" type="submit" name="cmdSave" runat="server">
												<INPUT accessKey="X" style="WIDTH: 80px; HEIGHT: 20px" id="cmdCancel" class="inputButton"
													onclick="cmdCancel_onClick()" value="Cancel" type="button" name="cmdCancel" runat="server">
											</TD>
										</tr>
									</TABLE>
								</DIV>
								<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; HEIGHT: 423px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
									id="Table2" border="0" cellSpacing="0" width="100%" align="center">
									<TR>
										<TD>Month <INPUT style="WIDTH: 27px; HEIGHT: 20px" id="txtMonth" class="InputText" onkeypress="eventHandler('NUMBER');"
												maxLength="2" size="1" name="txtMonth" runat="server">&nbsp; Year <INPUT style="WIDTH: 44px; HEIGHT: 20px" id="txtYear" class="InputText" onkeypress="eventHandler('NUMBER');"
												maxLength="4" size="2" name="txtYear" runat="server">
										</TD>
										<TD align="right"><INPUT accessKey="E" style="WIDTH: 80px; HEIGHT: 20px" id="cmdSearch" class="inputButton"
												onclick="return cmdSearch_onClick();" value="Search" type="submit" runat="server"></TD>
									</TR>
									<TR>
										<TD></TD>
										<TD></TD>
									</TR>
									<TR>
										<TD vAlign="top" colSpan="2"><asp:calendar id="calHolidays" runat="server" Width="100%" ForeColor="Black" BorderColor="Black"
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
									<TR>
										<TD colSpan="2"></TD>
									</TR>
								</TABLE>
								</TD></TR></TBODY></TABLE></DIV>
			</form>
			
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px"
			id="DivToggleErros" runat="server"><span style="CURSOR: hand" id="s1" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px"
			id="divErrors" runat="server"></SPAN></div>
				<div id="divNotes" style="POSITION: absolute;">
			<ul id = "DPHoliday" style="POSITION: absolute; margin-LEFT: 154px; margin-top: 50px;width:625px">
					<li>
						Depository Holiday : System will not allow to upload any Transaction/DP57, Holding for the day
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

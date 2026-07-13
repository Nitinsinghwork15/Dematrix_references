<%@ Page language="c#" Codebehind="INST_BlockCfg.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.INST_BlockCfg" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>INST_BlockCfg</title>
		<META content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<META content="C#" name="CODE_LANGUAGE">
		<META content="JavaScript" name="vs_defaultClientScript">
		<META content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT>
		function cmdSearchLocations_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = 
			window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{
			 document.all("txtLocationId").value=retVal.LocationId; 
			 document.all("txtLocationName").value=retVal.LocationName; 
			
			} 
		}
		function body_onload()
		{
			document.all("txtLocationId").focus();
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			
			if(document.all("txtFDate").value == "dd/mm/yyyy")
				document.all("txtFDate").value = businessdate;
			
			if(document.all("txtTDate").value == "dd/mm/yyyy")
				document.all("txtTDate").value = businessdate;
			
			//if(document.all("txtDateFrom").value == "dd/mm/yyyy")
			//	document.all("txtDateFrom").value = businessdate;
			  
			///document.all("txtDateTo").value = "dd/mm/yyyy";
			//document.all("txtDateTo").value = "dd/mm/yyyy";
			
			if(document.all("TxtAutFrmDt").value == "dd/mm/yyyy")
				document.all("TxtAutFrmDt").value = businessdate;
				
			if(document.all("TxtAutToDt").value == "dd/mm/yyyy")
				document.all("TxtAutToDt").value = businessdate;
				
			if(document.all("ChkApplyAutho").checked==false)
			{
			  document.all("TxtAutFrmDt").disabled=true;
			  document.all("TxtAutToDt").disabled=true;
			  document.all("TxtAutFHrs").disabled=true;
			  document.all("TxtAutFMin").disabled=true;
			  document.all("TxtAutFSec").disabled=true;
			  document.all("TxtAutTHrs").disabled=true;
			  document.all("TxtAutTMin").disabled=true;
			  document.all("TxtAutTSec").disabled=true;
			}
		
		}
	
		function cmdSearchLocations1_onclick() 
		{
			var sUserId; 
			sUserId = document.all("hdnSessionUserId").value; 
			var retVal;
			retVal = 
			window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal != null)
			{
			
			 document.all("txtSearchLocationId").value=retVal.LocationId; 
			 document.all("txtSearchLocationName").value=retVal.LocationName;
			} 
		}
		function clearSearch()
		{
			document.all("txtSearchLocationId").value=""; 
			document.all("txtSearchLocationName").value=""; 
			document.all("txtDateFrom").value="dd/mm/yyyy";
			document.all("txtDateTo").value="dd/mm/yyyy";
			document.all("lstSearchInstCode").selectedIndex=0;
			document.all("lstBlockStatus").selectedIndex=0;
		}
		function cmdNew1()
		{
			document.all("txtLocationId").value=""; 
			document.all("txtLocationName").value=""; 
			document.all("lstInstructionCode").selectedIndex=0;
			document.all("txtLocationId").focus();
			return false;
		}
		
		function addHandler(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
				// numbers  
				
		       if (
					e.name == "txtFHour" ||
					e.name == "txtFMin" ||
					e.name == "txtFSec" ||
					e.name == "txtTHour" ||
					e.name == "txtTMin" ||
					e.name == "txtTSec" 
        		  )
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
				}
				//Date
				else if (e.name == "txtFDate" ||
						 e.name == "txtTDate" ||
						 e.name == "txtDateFrom" ||
						 e.name == "txtDateTo" ||
						 e.name == "TxtAutFrmDt" || 
						 e.name == "TxtAutToDt"  
						)
				{   
						e.onkeydown = new Function("date_onkeydown();");			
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
				document.all("s1").innerText="Show Errors";
		
			}
			else
			{
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				document.all("s1").innerText="Hide Errors";
			}
		}
		function ShowResult()
		{
			
		}
		function dateFrom_onChange()
		{
			alert("1");
			document.all("txtTDate").value=document.all("txtFDate").value;
		}
		function dateFromSearch_onChange()
		{
			alert("2");
			document.all("txtDateTo").value=document.all("txtDateFrom").value;
		}
		function validateSearchFilter()
		{
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var sErrors="";
			
			var FromDate = document.all("txtDateFrom").value;
			var ToDate = document.all("txtDateTo").value;
			
			
			if(!ValidateDate(FromDate))
			{
				sErrors = sErrors +"Invalid Serach Filter From Date";
			}
			
			if(!ValidateDate(ToDate))
			{
				sErrors = sErrors +" Invalid Serach Filter To Date";
			}
	
			if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FromDate,ToDate))
				{
				sErrors = sErrors +"To Date Must be Greater than From Date";
				document.all("txtDateFrom").value="dd/mm/yyyy";
				document.all("txtDateTo").value="dd/mm/yyyy";
				}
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
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				
				return false;			
			}
			
		}
		
		function ChkApplyAutho_Click()
		{
		
			if(document.all("ChkApplyAutho").checked==true)
			 {
			  document.all("TxtAutFrmDt").disabled=false;
			  document.all("TxtAutToDt").disabled=false;
			  document.all("TxtAutFHrs").disabled=false;
			  document.all("TxtAutFMin").disabled=false;
			  document.all("TxtAutFSec").disabled=false;
			  document.all("TxtAutTHrs").disabled=false;
			  document.all("TxtAutTMin").disabled=false;
			  document.all("TxtAutTSec").disabled=false;
			 }
			
			if(document.all("ChkApplyAutho").checked==false)
			 {
			  document.all("TxtAutFrmDt").disabled=true;
			  document.all("TxtAutToDt").disabled=true;
			  document.all("TxtAutFHrs").disabled=true;
			  document.all("TxtAutFMin").disabled=true;
			  document.all("TxtAutFSec").disabled=true;
			  document.all("TxtAutTHrs").disabled=true;
			  document.all("TxtAutTMin").disabled=true;
			  document.all("TxtAutTSec").disabled=true;
			 }
		}
		
		function Warning()
		{
			 var RetVal = confirm("Are you sure, you want to Block an Instruction");
			 return RetVal;
		}
		
		function validateForm()
		{
		    var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			var sErrors="";
			var FDate=trim((document.all("txtFDate").value));
			var TDate=trim((document.all("txtTDate").value));
			
			var AutFDate=trim((document.all("TxtAutFrmDt").value));  
			var AutTDate=trim((document.all("TxtAutToDt").value));
			var AutFHour=trim((document.all("TxtAutFHrs").value));
			var AutFMin=trim((document.all("TxtAutFMin").value));
			var AutFSec=trim((document.all("TxtAutFSec").value));
			var AutTHour=trim((document.all("TxtAutTHrs").value));
			var AutTMin=trim((document.all("TxtAutTMin").value));
			var AutTSec=trim((document.all("TxtAutTSec").value));
			
			var FHour=trim((document.all("txtFHour").value));
			var FMin=trim((document.all("txtFMin").value));
			var FSec=trim((document.all("txtFSec").value));
			var THour=trim((document.all("txtTHour").value));
			var TMin=trim((document.all("txtTMin").value));
			var TSec=trim((document.all("txtTSec").value));
			var LocId=trim((document.all("txtLocationId").value));
			
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				
		
			
				
			if(!ValidateDate(FDate))
				sErrors = sErrors + "<LI> Invalid From Date";
			
			if(!ValidateDate(TDate))
				sErrors = sErrors + "<LI> Invalid To Date";			
			 
			if(!ValidateDate(AutFDate))
				sErrors = sErrors + "<LI> Invalid From Date";
			
			if(!ValidateDate(AutTDate))
				sErrors = sErrors + "<LI> Invalid To Date";			
				
		
			//alert(document.all("hdnOPID").value);
			//if(document.all("chkApplyAllDays").Checked == false)
			//{
				if(document.all("hdnOPID").value=='N')
				{
					if(isDate(FDate,'dd/mm/yyyy'))		
					{
						if(!compareDates(businessdate,FDate))
						{
						sErrors = sErrors +"<LI>From Date Must be Greater than Business Date";
						}
					}
				}
				
				if(document.all("hdnOPID").value=='N')
				{
					if(isDate(TDate,'dd/mm/yyyy'))		
					{
						if(!compareDates(businessdate,TDate))
						{
							sErrors = sErrors +"<LI> To Date Must be Greater than Business Date";
						}
					}
				}
			
				if(document.all("hdnOPID").value=='N')
				{
					if(document.all("ChkApplyAutho").checked==true)
					{
						if(isDate(AutFDate,'dd/mm/yyyy'))		
							{
								if(!compareDates(businessdate,AutFDate))
								{
								sErrors = sErrors +"<LI>Authorized From Date Must be Greater than Business Date";
								}
							}
					}
				}
				if(document.all("hdnOPID").value=='N')
				{
					if(document.all("ChkApplyAutho").checked==true)
					{
						if(isDate(AutTDate,'dd/mm/yyyy'))		
						{
						if(!compareDates(businessdate,AutTDate))
							{
								sErrors = sErrors +"<LI>Authorized To Date Must be Greater than Business Date";
							}
						}
					}
				}
			//}
	
			if((isDate(FDate,'dd/mm/yyyy')) && isDate(TDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(FDate,TDate))
					sErrors = sErrors + "<LI> To Date Must be Greater than From Date";			
			}
			
			if((FDate == TDate) && (FHour == THour) && (FMin == TMin)&&(FSec==TSec))
			{
				sErrors = sErrors + "<LI>" + "Invalid Entry, Range is Same.";
			}
			
			if(FDate=="dd/mm/yyyy" )
			{
				sErrors=sErrors + "<LI>" + "Invalid Entry, From Date.";
			} 
			if(TDate=="dd/mm/yyyy")
			{
				sErrors=sErrors + "<LI>" + "Invalid Entry, To Date.";
			}
			/*if(FDate >TDate)
			{
				sErrors=sErrors + "<LI>" + "Invalid Entry, From Date Can Not Be Greater Than To Date.";
			}*/
			if((FDate == TDate) && (FHour > THour))
			{
				sErrors=sErrors + "<LI>" + "Invalid Entry, From Hour Can Not Be Greater Than To Hour.";
			}
			if((FDate == TDate) && (FHour == THour) && (FMin > TMin))
			{
				sErrors=sErrors + "<LI>" + "Invalid Entry, From Min Can Not Be Greater Than To Min.";
			}
			if((FDate == TDate) && (FHour == THour) && (FMin == TMin) && (FSec > TSec))
			{
				sErrors=sErrors + "<LI>" + "Invalid Entry, From Sec Can Not Be Greater Than To Sec.";
			}
			if((FHour.length == 0) ||(THour.length == 0))
				sErrors = sErrors + "<LI>" + "Invalid Entry, From Hours";
			else
			{
				if(((FHour * 1) > 23) || ((THour * 1) > 23) )  
					sErrors = sErrors + "<li>Invalid Input, Hours must between 0 and 23";
			}
			if((FMin.length == 0) ||(TMin.length == 0))
				sErrors = sErrors + "<LI>" + "Invalid Entry, From Minutes";
			else
			{		
				if(((FMin * 1) > 59) || ((TMin * 1) > 59) )  
					sErrors = sErrors + "<li>Invalid Input, Minutes must between 0 and 59";
			}
			if((FSec.length == 0) || (TSec.length == 0))
					sErrors = sErrors + "<LI>" + "Invalid Entry, From Seconds";
			else
			{
				if(((FSec * 1) > 59 ) || ((TSec * 1) > 59) )  
					sErrors = sErrors + "<li>Invalid Input, Seconds must between 0 and 59";
			}	
			
			///////////////////////////////
			if(document.all("ChkApplyAutho").checked==true)
			{
				if((isDate(AutFDate,'dd/mm/yyyy')) < isDate(businessdate,'dd/mm/yyyy'))
						sErrors = sErrors + "<LI> From Authorization Date Must be Greater than Business Date";			
				//if(!compareDates(businessdate,TDate))
				if((isDate(AutTDate,'dd/mm/yyyy')) < isDate(businessdate,'dd/mm/yyyy'))
						sErrors = sErrors + "<LI> To Authorization Date Must be Greater than Business Date.";		
						
				if((isDate(AutFDate,'dd/mm/yyyy')) && isDate(AutTDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(AutFDate,AutTDate))
						sErrors = sErrors + "<LI> To Authorization Date Must be Greater than From Authorization  Date";			
				}
				
				if((AutFDate == AutTDate) && (AutFHour == AutTHour) && (AutFMin == AutTMin)&&(AutFSec==AutTSec))
				{
					sErrors = sErrors + "<LI>" + "Invalid Entry,Authorization Range is Same.";
				}
				
				if(AutFDate =="dd/mm/yyyy" )
				{
					sErrors=sErrors + "<LI>" + "Invalid Entry, Authorization From Date.";
				} 
				if(AutTDate =="dd/mm/yyyy")
				{
					sErrors=sErrors + "<LI>" + "Invalid Entry, Authorization To Date.";
				}

			/*	if(AutFDate >AutTDate)
				{
					sErrors=sErrors + "<LI>" + "Invalid Entry, Authorization From Date Can Not Be Greater Than Authorization To Date.";
				}*/
				if((AutFDate == AutTDate) && (AutFHour > AutTHour))
				{
					sErrors=sErrors + "<LI>" + "Invalid Entry, From Authorization Hour Can Not Be Greater Than To Authorization Hour.";
				}
				if((AutFDate == AutTDate) && (AutFHour == AutTHour) && (AutFMin > AutTMin))
				{
					sErrors=sErrors + "<LI>" + "Invalid Entry, From Authorization Min Can Not Be Greater Than To Authorization Min.";
				}
				if((AutFDate == AutTDate) && (AutFHour == AutTHour) && (AutFMin == AutFMin) && (AutFSec > AutTSec))
				{
					sErrors=sErrors + "<LI>" + "Invalid Entry, From Authorization Sec Can Not Be Greater Than To Authorization Sec.";
				}
				if((AutFHour.length == 0) ||(AutTHour.length == 0))
					sErrors = sErrors + "<LI>" + "Invalid Entry, From Authorization Hours";
				else
				{
					if(((AutFHour * 1) > 23) || ((AutTHour * 1) > 23) )  
						sErrors = sErrors + "<li>Invalid Input,Authorization Hours must between 0 and 23";
				}
				if((AutFMin.length == 0) ||(AutTMin.length == 0))
					sErrors = sErrors + "<LI>" + "Invalid Entry, From Authorization Minutes";
				else
				{		
					if(((AutFMin * 1) > 59) || ((AutFMin * 1) > 59) )  
						sErrors = sErrors + "<li>Invalid Input, Authorization Minutes must between 0 and 59";
				}
				if((AutFSec.length == 0) || (AutTSec.length == 0))
						sErrors = sErrors + "<LI>" + "Invalid Entry, From Authorization Seconds";
				else
				{
					if(((AutFSec * 1) > 59 ) || ((AutTSec * 1) > 59) )  
						sErrors = sErrors + "<li>Invalid Input, Authorization Seconds must between 0 and 59";
				}
			}
			
		///////////////////////////////
		
		//	if(LocId.length == 0) 
		//		sErrors = sErrors + "<LI>" + "Invalid Entry, Location Id";
				
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";
				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";
				return Warning();
				//return true;
			}
			else
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";
				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";
				return false;			
			}
			
		}
		
		</SCRIPT>
	</HEAD>
	<BODY language="javascript" onload="InitializeMenuArea();addHandler(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 45px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<FORM id="INST_BlockCfg" method="post" runat="server">
				<asp:label id="lblTitle" runat="server" Width="413px" Height="20px" Font-Bold="True" Font-Size="X-Small"
					CssClass="pageTitle">Block Instruction Punching for Location</asp:label><asp:label id="lblMessage" runat="server" Width="464px" ForeColor="Red"></asp:label><INPUT id="hdnTabNo" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
					size="1" value="1" name="hdnTabNo" runat="server">
				<TABLE width="100%">
					<TR>
						<TD vAlign="top" width="50%"><STRONG>Block or Unblock Instruction Punching</STRONG></TD>
						<TD vAlign="top" width="50%"><STRONG>Search Filter</STRONG></TD>
					</TR>
					<TR>
						<TD id="fillDtls" vAlign="top" width="50%">
							<TABLE id="tblFillDtls" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<TR>
									<TD>Location
									</TD>
									<TD><INPUT class="InputText" id="txtLocationId" style="WIDTH: 88px; HEIGHT: 20px" maxLength="15"
											size="9" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchLocations" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtLocationName" style="WIDTH: 177px; HEIGHT: 20px" readOnly
											maxLength="20" size="24" name="txtLocationName" runat="server">
									</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px">Instruction</TD>
									<TD><SELECT id="lstInstructionCode" style="WIDTH: 286px" name="lstInstructionCode" runat="server">
											<OPTION selected></OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 14px" colSpan="2">Block Instruction For Period</TD>
								</TR>
								<TR>
									<TD>From</TD>
									<TD><INPUT class="inputText" id="txtFDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtFDate" runat="server">&nbsp;Hrs
										<INPUT class="InputText" id="txtFHour" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtFHour" runat="server">&nbsp;Min <INPUT class="InputText" id="txtFMin" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2" size="13"
											value="00" name="txtMin" runat="server">&nbsp;Sec <INPUT class="InputText" id="txtFSec" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2" size="13"
											value="00" name="txtFSec" runat="server">
									</TD>
								</TR>
								<TR>
									<TD>To</TD>
									<TD><INPUT class="inputText" id="txtTDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="dateFrom_onChange();" size="11" value="dd/mm/yyyy"
											name="txtTDate" runat="server">&nbsp;Hrs <INPUT class="InputText" id="txtTHour" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtTHour" runat="server">&nbsp;Min <INPUT class="InputText" id="txtTMin" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2" size="13"
											value="00" name="txtTMin" runat="server"> Sec <INPUT class="InputText" id="txtTSec" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2" size="13"
											value="00" name="txtTSec" runat="server">
									</TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 16px" colSpan="2"><INPUT id="ChkApplyAutho" type="checkbox" name="ChkApplyAutho" onclick="ChkApplyAutho_Click();"
											runat="server">&nbsp;Block Instruction&nbsp;Authorization For&nbsp;Period</TD>
									<TD style="HEIGHT: 16px"></TD>
								</TR>
								<TR>
									<TD>From</TD>
									<TD><INPUT class="inputText" id="TxtAutFrmDt" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtFDate" runat="server">&nbsp;Hrs
										<INPUT class="InputText" id="TxtAutFHrs" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtFHour" runat="server">&nbsp;Min <INPUT class="InputText" id="TxtAutFMin" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtMin" runat="server">&nbsp;Sec&nbsp;<INPUT class="InputText" id="TxtAutFSec" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtFSec" runat="server"></TD>
								</TR>
								<TR>
									<TD>To</TD>
									<TD><INPUT class="inputText" id="TxtAutToDt" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="dateFrom_onChange();" size="11" value="dd/mm/yyyy"
											name="txtTDate" runat="server">&nbsp;Hrs <INPUT class="InputText" id="TxtAutTHrs" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtTHour" runat="server">&nbsp;Min <INPUT class="InputText" id="TxtAutTMin" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtTMin" runat="server">&nbsp;Sec <INPUT class="InputText" id="TxtAutTSec" style="WIDTH: 20px; HEIGHT: 20px" maxLength="2"
											size="13" value="00" name="txtTSec" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 23px"></TD>
									<TD style="HEIGHT: 23px"><INPUT id="hdnSessionUserId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
											runat="server"><INPUT id="hdnBlockId" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" value="0"
											name="hdnBlockId" runat="server"><INPUT id="hdnBlockStatus" style="WIDTH: 18px; HEIGHT: 19px" type="hidden" size="1" name="hdnBlockStatus"
											runat="server"><INPUT id="hdnOPID" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" value="N" name="hdnOPID" runat="server"><INPUT id="hdnBlkStatus" style="DISPLAY: none; WIDTH: 13px; HEIGHT: 19px" type="text" maxLength="2"
											size="1" name="hdnBlkStatus" runat="server"></TD>
								</TR>
								<TR>
									<TD style="HEIGHT: 16px"></TD>
									<TD style="HEIGHT: 16px">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
										OR</TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;
										<asp:checkbox id="chkApplyAllDays" runat="server" Width="290px" Text="Apply To All Days(For Above Selected Period)"></asp:checkbox></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdRemove" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
											type="submit" value="Unblock" name="cmdRemove" runat="server">&nbsp;<INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="return cmdNew1();" type="submit" value="New" name="cmdNew" runat="server">&nbsp;<INPUT class="inputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
											onclick="return validateForm();" type="submit" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="inputButton" id="cmdBlock" style="WIDTH: 80px; HEIGHT: 20px" accessKey="B"
											onclick="return validateForm();" type="submit" value="Block" name="cmdBlock" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD id="searchDtls" vAlign="top" width="50%">
							<TABLE id="tblSearchDtls" style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
								width="100%">
								<TR>
									<TD>Location
									</TD>
									<TD><INPUT class="InputText" id="txtSearchLocationId" style="WIDTH: 88px; HEIGHT: 20px" maxLength="20"
											onchange="ClearDescription('txtLocationName')" size="13" name="txtLocationId" runat="server">&nbsp;<BUTTON class="InputButton" id="Button1" style="WIDTH: 21px; HEIGHT: 20px" accessKey="S"
											onclick="cmdSearchLocations1_onclick();" name="cmdSaveBtn" type="button" runat="server">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtSearchLocationName" style="WIDTH: 177px; HEIGHT: 20px"
											readOnly maxLength="20" size="24" name="txtLocationName" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD>&nbsp;
									</TD>
								</TR>
								<TR>
									<TD>Instruction</TD>
									<TD><SELECT id="lstSearchInstCode" style="WIDTH: 286px" name="lstInstructionCode" runat="server">
											<OPTION selected></OPTION>
										</SELECT></TD>
								</TR>
								<tr>
									<td>Date From</td>
									<td><INPUT class="inputText" id="txtDateFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" onchange="return dateFromSearch_onChange();" size="11" value="dd/mm/yyyy"
											name="txtDateFrom" runat="server">&nbsp; To <INPUT class="inputText" id="txtDateTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
											type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtDateTo" runat="server"></td>
								</tr>
								<tr>
									<td>Block Status</td>
									<td><SELECT id="lstBlockStatus" style="WIDTH: 156px" name="lstBlockStatus" runat="server">
											<OPTION value="All" selected>All</OPTION>
											<OPTION value="B">Blocked</OPTION>
											<OPTION value="U">UnBlock</OPTION>
										</SELECT>
									</td>
								</tr>
								<TR>
									<TD align="right" colSpan="2">&nbsp;<INPUT class="inputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="e"
											onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearch" runat="server">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
											onclick="clearSearch();" type="button" value="Clear" name="cmdClear">
									</TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:button id="cmdFirst" accessKey="[" runat="server" Width="20px" Height="20px" CssClass="InputButton"
											Text="<<"></asp:button>&nbsp;<asp:button id="cmdPrev" accessKey="," runat="server" Width="20px" Height="20px" CssClass="InputButton"
											Text="<"></asp:button>&nbsp;Page&nbsp;
										<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
										of&nbsp;
										<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
										<asp:button id="cmdNext" accessKey="." runat="server" Width="20px" Height="20px" CssClass="InputButton"
											Text=">"></asp:button>&nbsp;<asp:button id="cmdLast" accessKey="]" runat="server" Width="20px" Height="20px" CssClass="InputButton"
											Text=">>"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="2"><asp:xml id="XmlInstBlockDtls" runat="server" TransformSource="css/InstructionBlockCnf.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
		<DIV id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><SPAN id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><U>Hide 
					Errors</U></SPAN>
		</DIV>
		<DIV id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></DIV>
	</BODY>
</HTML>

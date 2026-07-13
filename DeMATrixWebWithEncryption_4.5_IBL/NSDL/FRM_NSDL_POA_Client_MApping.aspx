<%@ Page language="c#" Codebehind="FRM_NSDL_POA_Client_MApping.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_NSDL_POA_Client_MApping" %>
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
			GetHolders();
		}
	}


	function body_onload()
	{
		
		if(document.all("txtClientID").value!="")
		{
			GetHolders();
			document.all("lstHolder").value=document.all("hdnSelectedHolderType").value;
		}
		
		if(document.all("cmdAddMapping")!=null && document.all("cmdAddMapping").style.display!="none")
		{
			if(document.all("hdnCreation").value=="Y")
			{
				document.all("cmdAddMapping").disabled=true;
			}
			else
			{
				document.all("cmdAddMapping").disabled=false;
			}
		}
	}
	
	function cmdClear_Click()
	{
		document.all("txtClientID").value="";
		document.all("lstHolder").value=="1";	
	}
	function cmdCler_Click()
	{
	}
	
	function submitMe()
	{
	
		if(document.all("txtClientID").value=="" || document.all("lstHolder").value=="")
		{
			alert("Please Enter All Details");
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

	function addNewMapping()
	{
		
			
			var oTable = document.getElementById("PoaClientDetails");				
			newRow = oTable.insertRow();
			var id = newRow.uniqueID ;
			
			newRow.id = "AddNew";
			newRow.style.display="inline";
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "<input type='checkBox' style='display:none' id='chk_New' name='chk_New' checked='true'> <span id='spnMappingIDNew'></span>";
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = document.all("txtClientID").value;
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = document.all("lstHolder").value;
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = document.all("Holder_Name").innerText;
				
			newCell =  newRow.insertCell();	
			
			var PoaIDText="<input type='text' class='inputtext' style='WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc' maxLength='100' id='txtPOAID_New' name='txtPOAID_New' value='0'  onkeypress=eventHandler('NUMBER','') onChange=GetPOAType(this,'spnPOATypeNew'); >";
			//alert(escape(PoaIDText))
			//alert(unescape(escape(PoaIDText)))
			//newCell.innerHTML = unescape(escape(PoaIDText));
			newCell.innerHTML = PoaIDText;
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "<span id='spnPOATypeNew'></span>";
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "<input type='text' class='inputtext' style='WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc' maxLength='10' id='txtActivationDate_New' value='dd/mm/yyyy' onkeypress='date_onkeydown();'>";
			
			newCell =  newRow.insertCell();	
			newCell.innerHTML = "<input type='text' class='inputtext' readOnly style='WIDTH: 78px; HEIGHT: 20px;BACKGROUND-COLOR:#aabbcc' maxLength='10' id='txtDeActivationDate_New' value='dd/mm/yyyy' onkeypress='date_onkeydown();'>";

			newCell =  newRow.insertCell();	
			newCell.innerHTML = "";
			
			document.all("cmdAddMapping").disabled=true;
			document.all("cmdRemoveMapping").style.display="inline";
		
	}
	
	function RemoveMapping()
	{
		document.all("AddNew").style.display="none";
		document.all("cmdAddMapping").disabled=false;
		document.all("cmdRemoveMapping").style.display="none";
	}
	
	function ValidateForm()
	{
		var sErrors=""
		
		if(document.all("AddNew") !=null && document.all("AddNew").style.display=="inline")
		{
			var currentActivationDate=trim(document.all("txtActivationDate_Current").value);
			var newActivationDate=trim(document.all("txtActivationDate_New").value);
			
			var currentDeActivationDate=trim(document.all("txtDeActivationDate_Current").value);
			
			var currentPOA=trim(document.all("txtPOAID_Current").value);
			var newPOA=trim(document.all("txtPOAID_New").value);
			
			if(currentDeActivationDate=="dd/mm/yyyy" || currentDeActivationDate=="")
			{
				sErrors = sErrors +"<LI>"+"To Create New Mapping Previous Mapping Should Be DeActive,Please Enter DeActivation Date for Previous Mapping";				
			}
		
			
			if(newActivationDate=="dd/mm/yyyy" || newActivationDate=="")
			{
				sErrors = sErrors +"<LI>"+"Enter Activation Date For New Mapping";				
			}

			if((isDate(currentDeActivationDate,'dd/mm/yyyy')) && isDate(currentActivationDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(currentActivationDate,currentDeActivationDate))
				{
					sErrors = sErrors +"<LI>"+"DeActivation Date Should Be Greater Than Activation Date";
				}
			}
						
			if((isDate(currentActivationDate,'dd/mm/yyyy')) && isDate(newActivationDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(currentActivationDate,newActivationDate))
				{
					sErrors = sErrors +"<LI>"+"New Mapping Activation Date Should Be Greater Than old Activation Date";
				}
			}

			if((isDate(currentDeActivationDate,'dd/mm/yyyy')) && isDate(newActivationDate,'dd/mm/yyyy'))		
			{
				if(!compareDates(currentDeActivationDate,newActivationDate))
				{
					sErrors = sErrors +"<LI>"+"New Mapping Activation Date Should Be Greater Than old DeActivation Date";
				}
				
				if(currentDeActivationDate==newActivationDate)
				{
					sErrors = sErrors +"<LI>"+"New Mapping Activation Date Should Be Greater Than old DeActivation Date";
				}
			}
			
			if(currentPOA==newPOA)
			{
				sErrors = sErrors +"<LI>"+"POA For new Mapping is same as OLD Mapping POA";
			}
					
		}
		else
		{
			var current_ActivationDate=trim(document.all("txtActivationDate_Current").value);
			var current_DeActivationDate=trim(document.all("txtDeActivationDate_Current").value);
			var currentPOA=trim(document.all("txtPOAID_Current").value);	

			if(document.all("hdnCreation").value=="N")
			{
				if(current_DeActivationDate=="dd/mm/yyyy" || current_DeActivationDate=="")
				{
					sErrors = sErrors +"<LI>"+"Please Enter DeActivation Date To Proceed";				
				}

				if((isDate(current_ActivationDate,'dd/mm/yyyy')) && isDate(current_DeActivationDate,'dd/mm/yyyy'))		
				{
					if(!compareDates(current_ActivationDate,current_DeActivationDate))
					{
						sErrors = sErrors +"<LI>"+"DeActivation Date Should Be Greater Than Activation Date";
					}
				}
			}
			else
			{
				if(current_ActivationDate=="dd/mm/yyyy" || current_ActivationDate=="")
				{
					sErrors = sErrors +"<LI>"+"Please Enter Activation Date To Proceed";				
				}			
				
				if(currentPOA=="" || currentPOA=="0")
				{
					sErrors = sErrors +"<LI>"+"Please Enter POA ID To Proceed";				
				}			
			}
					
		}
		
		
		
		
		if(sErrors=="")
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			UpdateDelimitedValues();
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
		
		function GetSQlFormattedDate(dateValue)
		{
			if(dateValue=="" || dateValue=="NULL")
				return dateValue;
			var dateParts=	dateValue.split('/');
			var FormatedDate="";
			FormatedDate=dateParts[2]+"/"+dateParts[1]+"/"+dateParts[0];
			return FormatedDate;
		}
		
		function UpdateDelimitedValues()
		{
			var client_id=document.all("txtClientID").value;
			var Holder_Indicator=document.all("lstHolder").value;
			
			if(document.all("AddNew") !=null && document.all("AddNew").style.display=="inline")
			{
				var currentActivationDate=trim(document.all("txtActivationDate_Current").value);
				var currentDeActivationDate=trim(document.all("txtDeActivationDate_Current").value);
				var currentPOA=trim(document.all("txtPOAID_Current").value);
				
				var CurrentMappingID=trim(document.all("spnMappingIDCurrent").innerText);
				var NewMappingID=trim(document.all("spnMappingIDNew").innerText);
				
				var newActivationDate=trim(document.all("txtActivationDate_New").value);
				var newPOA=trim(document.all("txtPOAID_New").value);
				
				if(CurrentMappingID=="")
					CurrentMappingID="NULL";

				if(NewMappingID=="")
					NewMappingID="NULL";
									
				if(currentDeActivationDate=="" || currentDeActivationDate=="dd/mm/yyyy")
					currentDeActivationDate="NULL";			
										
				document.all("chk_Current").value=CurrentMappingID+"*"+client_id+"~"+Holder_Indicator+"|"+currentPOA+"$"+GetSQlFormattedDate(currentActivationDate)+"^"+GetSQlFormattedDate(currentDeActivationDate);
				document.all("chk_New").value=NewMappingID+"*"+client_id+"~"+Holder_Indicator+"|"+newPOA+"$"+GetSQlFormattedDate(newActivationDate)+"^"+"NULL";
				document.all("chk_Current").checked=true;
				document.all("chk_New").checked=true;
				document.all("hdnEntryType").value="MODIFIED";
			}
			else
			{
			
				var current_ActivationDate=trim(document.all("txtActivationDate_Current").value);
				var current_DeActivationDate=trim(document.all("txtDeActivationDate_Current").value);
				var current_POA=trim(document.all("txtPOAID_Current").value);
				var Current_MappingID=trim(document.all("spnMappingIDCurrent").innerText);
				
				if(Current_MappingID=="")
					Current_MappingID="NULL";

				if(current_DeActivationDate=="" || current_DeActivationDate=="dd/mm/yyyy")
					current_DeActivationDate="NULL";						
					
				document.all("chk_Current").value=Current_MappingID+"*"+client_id+"~"+Holder_Indicator+"|"+current_POA+"$"+GetSQlFormattedDate(current_ActivationDate)+"^"+GetSQlFormattedDate(current_DeActivationDate);
				document.all("chk_Current").checked=true;
				document.all("hdnEntryType").value="NEW";
			}
			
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
			
		function GetHolders()
		{
			if(document.all("txtClientID").value!="")
			{
			
				var OptionSize = document.all("lstHolder").options.length ;
				for (var i= OptionSize; i>0; i--)
				{	
					document.all("lstHolder").remove(i-1);			
				}
									
				GET_DECRIPTION_FOR_CODE('POA','GETHOLDERNUMER',document.all("txtClientID").value,'lstHolder,');
			}
		}
		
		function GetPOAType(mCtrl,ctrlName)
		{	
			GET_DECRIPTION_FOR_CODE("POA","POATYPE",mCtrl.value,ctrlName+",");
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
														maxLength="8" onchange="GetHolders();" size="12" name="txtClientID" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
														tabIndex="5" type="button" value="Save">...</BUTTON></TD>
												<TD style="WIDTH: 151px; HEIGHT: 15px">Holder Indicator</TD>
												<TD><SELECT id="lstHolder" style="Z-INDEX: 100; WIDTH: 136px" tabIndex="12" name="lstHolder"
														runat="server"><OPTION value="1" selected>First Holder</OPTION>
														<OPTION value="2">Second Holder</OPTION>
														<OPTION value="3">Third Holder</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 25px"></TD>
												<TD style="WIDTH: 135px; HEIGHT: 25px"><INPUT id="hdnEntryType" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnEntryType"
														runat="server" width="0px"><INPUT id="hdnCreation" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnCreation"
														runat="server" width="0px"><INPUT id="hdnSelectedHolderType" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1"
														name="hdnSelectedHolderType" runat="server" width="0px"></TD>
												<TD style="WIDTH: 151px" align="left">&nbsp;
												</TD>
												<td style="HEIGHT: 25px">&nbsp;<asp:button id="cmdSearch" accessKey="E" runat="server" CssClass="InputButton" Width="80px"
														Text="Search" Height="20px"></asp:button><INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="cmdClear_Click();" type="button" value="Clear" name="cmdNew" runat="server"></td>
											</TR>
											<TR>
												<TD style="WIDTH: 97px; HEIGHT: 25px" colSpan="5"><INPUT class="inputbutton" id="cmdAddMapping" style="WIDTH: 112px; HEIGHT: 20px" accessKey="C"
														onclick="addNewMapping();" type="button" value="Add New Mapping" name="cmdAddMapping" runat="server"></TD>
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
												<TD style="HEIGHT: 21px" colSpan="4"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4">
													<DIV id="divResult" style="OVERFLOW: auto; WIDTH: 100%; HEIGHT: 224px"><asp:xml id="xmlPOAClientDetails" runat="server" TransformSource="css/POAClientDetails.xslt"></asp:xml>&nbsp;
													</DIV>
												</TD>
											</TR>
											<TR>
												<TD align="right" colSpan="4"></TD>
											</TR>
										</TABLE>
										<asp:button id="cmdBack" accessKey="B" runat="server" Width="80px" CssClass="inputButton" Height="20px"
											Text="Back" BorderStyle="Groove"></asp:button>&nbsp; <INPUT class="InputButton" id="cmdRemoveMapping" style="WIDTH: 104px; HEIGHT: 20px" accessKey="L"
											onclick="return RemoveMapping();" type="button" value="Remove Mapping" name="cmdRemoveMapping" runat="server">&nbsp;<INPUT class="InputButton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="L"
											onclick="return ValidateForm();" type="submit" value="Update" name="cmdUpdate" runat="server">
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

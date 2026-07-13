<%@ Page language="c#" Codebehind="frmExceptionalClient.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmExceptionalClient" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmExceptionalClient</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.CSS" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script type="text/javascript">
		function on_load()
		{
			InitializeMenuArea(); 
			document.getElementById("txtDpId").readOnly=true;		
			document.getElementById("txtsearchdpid").readOnly=true;
			
				document.getElementById("txtsearchclientid").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
				document.getElementById("txtClientId").onkeypress = new Function ("eventHandler('NUMBER','')") ;
			GetDpId();
			GetDpIdForSearch();
			document.getElementById("txtdatefrom").onkeydown =new Function("date_onkeydown();");		
			document.getElementById("txtdateto").onkeydown =new Function("date_onkeydown();");	
		    if(document.getElementById("txtClientId").value!="")
		    {
		    		document.getElementById("txtClientId").readOnly=true;
		    		document.getElementById("bclientidhelp").disabled=true;		
		    }
			
		}
		
		
		function GetDpId()
		{	
			if(document.getElementById("optDpCDSL").checked)
			{
				document.getElementById("txtDpId").value=window.parent.frames("Header").document.getElementById('lblCDSLDpId').innerText;
			}
			else
			{
				document.getElementById("txtDpId").value=window.parent.frames("Header").document.getElementById('lblNSDLDpId').innerText;
			}
		}
		function GetDpIdForSearch()
		{	
			if(document.getElementById("optSDpCDSL").checked)
			{  	document.getElementById("txtsearchdpid").disabled=false;
				document.getElementById("bSeacrchhelp").disabled=false;
				document.getElementById("txtsearchclientid").disabled=false;
				document.getElementById("txtsearchdpid").value=window.parent.frames("Header").document.getElementById('lblCDSLDpId').innerText;
			}
			else
			{
			    	document.getElementById("txtsearchdpid").disabled=false;
				document.getElementById("bSeacrchhelp").disabled=false;
				document.getElementById("txtsearchclientid").disabled=false;
				document.getElementById("txtsearchdpid").value=window.parent.frames("Header").document.getElementById('lblNSDLDpId').innerText;
			}
			if(document.getElementById("optall").checked)
			{
				document.getElementById("txtsearchdpid").value="";
				document.getElementById("txtsearchclientid").value="";
				document.getElementById("txtsearchdpid").disabled=true;
				document.getElementById("bSeacrchhelp").disabled=true;
				document.getElementById("txtsearchclientid").disabled=true;
			}
		}
		function ClearForm()
		{
				document.getElementById("txtfirstholder").value="";				
				document.getElementById("txtsecondholder").value="";				
				document.getElementById("txtthirdholder").value="";
				document.getElementById("txtClientId").value="";
				document.getElementById("txtremark").value="";	
			document.getElementById("cmdSave").style["display"]="inline";
	        document.getElementById("cmdUpdate").style["display"]="none";
	        document.getElementById("cmdAuthorise").style["display"]="none";
	        document.getElementById("cmdCancel").style["display"]="none";
	        document.getElementById("bclientidhelp").disabled=false;	
	        document.getElementById("lblMessage").innerText="";
	        document.getElementById("txtClientId").readOnly=false;		
				return false;
		}
		
		function clearSearch()
		{
		// On Client Search Clear cmdButton
 				document.getElementById("txtseacrhRemarks").value="";
				document.getElementById("txtsearchclientid").value="";
				document.getElementById("txtdatefrom").value="dd/mm/yyyy";
				document.getElementById("txtdateto").value="dd/mm/yyyy";
				return false;

		}
		
		function DateValidationForSearch()
		{
		// To Validate Entry From Or Entry To Date Field For Search
				var bDateFilter=true; 

					var fromDate = document.getElementById("txtdatefrom").value ;
					var toDate  = document.getElementById("txtdateto").value ;
					
					if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
					{
						
						return true;
					} 
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect From date ");
					return (false);
				}
				if(toDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry TO Date")
					return false;
				}
				
			}
			else
			{
				bDateFilter=false;
				
			}
												
			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect To date");
					return (false);	
				}
				if(fromDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry From Date");
				return false;
				}
			}
			else
			{
				bDateFilter=false;
				
			}
			if(bDateFilter)
			{		//date Comparision fromDate is Greater or not
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than From date");
					//document.getElementById("txtdatefrom").value="dd/mm/yyyy";
					//document.getElementById("txtdateto").value="dd/mm/yyyy";
					return(false);
				}
				else
				{
					
					return true;
				}				
			}
		}
		
		
		
		
		function bclientidhelp_Onclick()
		{		
		//On Client Info HelpBUtton	
			if(document.getElementById("optDpCDSL").checked)
			{
				var retVal = window.showModalDialog("../CDSL/FrameBOClientHelpList.htm");
			
				if(retVal != null)
				{
					document.getElementById("txtClientId").value = retVal.ClientId.trim().substring(8);
					document.getElementById("txtfirstholder").value = retVal.FirstHolderName.trim();
					document.getElementById("txtsecondholder").value = retVal.SecondHolderName.trim();
					document.getElementById("txtthirdholder").value = retVal.ThirdHolderName.trim();
				}
			}
			if(document.getElementById("optDpNSDL").checked)
			{			
				var retVal = window.showModalDialog("../NSDl/FrameBOClientHelpList.htm");
				if(retVal != null)
				{
					document.getElementById("txtClientId").value = retVal.ClientId.trim();
					document.getElementById("txtfirstholder").value = retVal.FirstHolderName.trim();
					document.getElementById("txtsecondholder").value = retVal.SecondHolderName.trim();
					document.getElementById("txtthirdholder").value = retVal.ThirdHolderName.trim();
				}		
			}
		}
		
		function bSeacrchhelp_onclick()
		{
		//On Client Search HelpBUtton	
			if(document.getElementById("optSDpCDSL").checked)
			{
				var retVal = window.showModalDialog("../CDSL/FrameBOClientHelpList.htm");
			
				if(retVal != null)
				{	
					document.getElementById("txtsearchdpid").value = retVal.ClientId.trim().substring(0,8);
					document.getElementById("txtsearchclientid").value = retVal.ClientId.trim().substring(8);
				}
			}
			if(document.getElementById("optSDpNSDL").checked)
			{
				
				var retVal = window.showModalDialog("../NSDl/FrameBOClientHelpList.htm");
				if(retVal != null)
				{
					document.getElementById("txtsearchdpid").value = retVal.ClientId.trim().substring(0,8);
					document.getElementById("txtsearchclientid").value = retVal.ClientId.trim();
				}				
			}		
		}
		
		
		function Validation_onCmdSaveClick()
		{
		//Validation On Save and Modify
						var serror="";
						if(document.getElementById("txtClientId").value == "")
						{	
								serror="Select Client Id \n";
						}
					
						if(serror != "")
						{
						alert(serror);
						return false;
						}
		}
						
						
			function onBlurOf_ClientId()
			{
					/*On Blur Of Client Id*/
						addZerosToLeft(document.getElementById("txtClientId"));

					if(document.getElementById("optDpCDSL").checked)
					{
						var value=document.getElementById("txtDpId").value+document.getElementById("txtClientId").value;
						var URL="../CDSL/FRM_DescriptionByCode.aspx";
						GetHolder_DetailsCode('',value,URL);
					}
					if(document.getElementById("optDpNSDL").checked)
					{
						var value=document.getElementById("txtClientId").value;
						var URL="../NSDL/FRM_DescriptionByCode.aspx";
						GetHolder_DetailsCode('',value,URL);
					}
					return false;
			}			
				function OnBLurOf_SearchClientId()
				{
				
				/*On Blur Of Search Client Id*/
				addZerosToLeft(document.getElementById("txtsearchclientid"));

				}		
						
function GetHolder_DetailsCode(Instruction,value,URL)
{

	/* To Retive NSDL HOLDER DETAILS*/
	try
	{
			if(value=="")
				return;
			var code="HOLDER_DETAILS";	
	
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = URL+"?MODE=GETINFO&CODE=HOLDER_DETAILS&CODE_VALUE="+value; 
			objHTTP.Open('POST',sURL,false)


			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		

			if (objHTTP.status != 200)
			{
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");

			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert("NSDL : Execption in Get Description by Code Module : [" + sErr + "] Parameters : [" + Instruction +"] ,["+code+"] , ["+value+"] ");
				return null;
			}

			var nodes = objXmlDom.getElementsByTagName("RESPONSE/REQUEST/INFO");	
			var InstCount=null;
			var	ActualInst=null;
			for(var i=0 ; i < nodes.length ; i++)
			{
				if(nodes.item(i).attributes.item(0).text=="ERROR")
				{	
					alert(nodes.item(i).attributes.item(1).text);
					 ClearForm();
					return;	
				}
				
				if(nodes.item(i).attributes.item(0).text=="FIRST_HOLDER_NAME"	)
				{	
					if(document.getElementById("txtfirstholder")!=null)
						document.getElementById("txtfirstholder").value=nodes.item(i).attributes.item(1).text;
				}
				 
				if(nodes.item(i).attributes.item(0).text=="SECOND_HOLDER_NAME"	)
				{
					if(document.getElementById("txtsecondholder")!=null)
						document.getElementById("txtsecondholder").value=nodes.item(i).attributes.item(1).text;
				}
				 
				if(nodes.item(i).attributes.item(0).text=="THIRD_HOLDER_NAME"	)
				{
					if(document.getElementById("txtthirdholder")!=null)
						document.getElementById("txtthirdholder").value=nodes.item(i).attributes.item(1).text;
				}	
			
			}							 
	}
	catch(e)
	{
		alert(" Execption in Get Description by Code Module : [" + e.description + "] Parameters : [" + Instruction +"] , ["+code+"] , ["+value+"] ]");
				
	}						
}
	
	
	


function addZerosToLeft(ctrl)
{	
// TO Zero Padding On ClientId text Blur event
	if(ctrl.value.length==0)
		return;
	var ctrlValue = ctrl.value;
	var Zeros= '';
	for(var i=0;i < ctrl.maxLength - ctrlValue.length;i++)
	{
		Zeros=Zeros+'0';
	}
	ctrl.value= Zeros + ctrl.value;
}

		</script>
	</HEAD>
	<body onload="on_load()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="frmExceptionalClient" method="post" runat="server">
				<h4>Exceptional Clients</h4>
				<!--Exceptional Client INformation--><asp:label id="lblMessage" Runat="server" ForeColor="#0000ff" Font-Bold="True" Width="99%"></asp:label>
				<div style="FLOAT: left; WIDTH: 43%">
					<fieldset style="WIDTH: 100%"><legend><b>Client Information</b></legend>
						<table cellSpacing="0" width="100%" border="0">
							<tr>
								<td>DP
								</td>
								<td><INPUT id="optDpCDSL" onclick="GetDpId();ClearForm();" type="radio" CHECKED name="optDp"
										runat="server"> <LABEL for="optDpCDSL">CDSL</LABEL> <INPUT id="optDpNSDL" onclick="GetDpId();ClearForm();" type="radio" value="optDpNSDL" name="optDp"
										runat="server"><LABEL for="optDpNSDL">NSDL</LABEL></td>
							</tr>
							<tr>
								<td width="30%">
									Client Id</td>
								<td align="left"><input class="InputText" id="txtDpId" style="WIDTH: 66px; HEIGHT: 20px" readOnly type="text"
										maxLength="8" size="8" name="txtDpId" runat="server"> <input class="InputText" id="txtClientId" onblur="return onBlurOf_ClientId()" style="WIDTH: 65px; HEIGHT: 20px"
										maxLength="8" size="5" name="txtClientId" runat="server"> <input class="INPUTBUTTON" id="bclientidhelp" style="WIDTH: 20px" onclick="bclientidhelp_Onclick();"
										type="button" value="..." name="bclientidhelp" runat="server">
								</td>
							</tr>
							<tr>
								<td>Holder Name&nbsp;
								</td>
								<td align="left"><input class="INPUTTEXT" id="txtfirstholder" readOnly type="text" maxLength="100" size="40"
										name="txtfirstholder" runat="server">
								</td>
							</tr>
							<tr>
								<td></td>
								<td><input class="INPUTTEXT" id="txtsecondholder" readOnly type="text" maxLength="100" size="40"
										name="txtsecondholder" runat="server">
								</td>
							</tr>
							<tr>
								<td></td>
								<td><input class="INPUTTEXT" id="txtthirdholder" readOnly type="text" maxLength="100" size="40"
										name="txtthirdholder" runat="server"></td>
							</tr>
							<tr>
								<td>
									Remarks</td>
								<td><textarea class="InputTextArea" id="txtremark" name="txtremark" rows="4" cols="39" runat="server"></textarea></td>
							</tr>
							<tr>
								<td></td>
								<td align="left"><input class="INPUTBUTTON" id="cmdSave" accessKey="s" onclick="return Validation_onCmdSaveClick()"
										type="submit" value="Save" name="cmdSave" runat="server"> <input class="INPUTBUTTON" id="cmdNew" accessKey="n" onclick="return ClearForm();" type="submit"
										value="New" name="cmdNew" runat="server"> <input class="INPUTBUTTON" id="cmdUpdate" style="DISPLAY: none" accessKey="u" type="submit"
										value="Update" name="cmdUpdate" runat="server" onclick="return Validation_onCmdSaveClick()">
									<input class="INPUTBUTTON" id="cmdAuthorise" style="DISPLAY: none" accessKey="a" type="submit"
										value="Authorise" name="cmdAuthorise" runat="server"> <input class="INPUTBUTTON" id="cmdCancel" style="DISPLAY: none" accessKey="c" type="submit"
										value="Cancel" name="cmdCancel" runat="server">
								</td>
							</tr>
						</table>
					</fieldset>
				</div>
				<!--Exceptional Client Search-->
				<div style="FLOAT: right; WIDTH: 56.5%">
					<fieldset><legend><b>Client Search</b></legend>
						<table>
							<tr>
								<td>DP
								</td>
								<td><INPUT id="optall" onclick="GetDpIdForSearch();" type="radio" value="optall" name="optsDp"
										runat="server" CHECKED> <LABEL for="optall">All</LABEL><INPUT id="optSDpCDSL" onclick="GetDpIdForSearch();" type="radio" value="optDpCDSL" name="optsDp"
										runat="server"> <LABEL for="optSDpCDSL">CDSL</LABEL> <INPUT id="optSDpNSDL" onclick="GetDpIdForSearch();" type="radio" value="optSDpNSDL" name="optsDp"
										runat="server"> <LABEL for="optSDpNSDL">NSDL</LABEL>
								</td>
							</tr>
							<tr>
								<td width="30%">
									Client Id</td>
								<td align="left"><input class="InputText" id="txtsearchdpid" style="WIDTH: 66px; HEIGHT: 20px" readOnly
										type="text" maxLength="8" size="8" name="txtsearchdpid" runat="server"> <input class="InputText" id="txtsearchclientid" onblur="OnBLurOf_SearchClientId()" style="WIDTH: 65px; HEIGHT: 20px"
										maxLength="8" size="5" name="txtsearchclientid" runat="server"> <input class="INPUTBUTTON" id="bSeacrchhelp" style="WIDTH: 20px" onclick="bSeacrchhelp_onclick()"
										type="button" value="..." name="bSeacrchhelp" runat="server">
								</td>
							</tr>
							<tr>
								<td>Remarks</td>
								<td><input class="INPUTTEXT" id="txtseacrhRemarks" style="HEIGHT: 19px" type="text" maxLength="255"
										size="40" name="txtseacrhRemarks" runat="server">
								</td>
							</tr>
							<tr>
								<td>Marked Between</td>
								<td><input class="inputtext" id="txtdatefrom" style="WIDTH: 80px" type="text" maxLength="10"
										size="12" value="dd/mm/yyyy" name="txtdatefrom" runat="server"> To <input class="inputtext" id="txtdateto" style="WIDTH: 80px" type="text" maxLength="10"
										size="12" value="dd/mm/yyyy" name="txtdateto" runat="server">
								</td>
							</tr>
							<tr>
								<td><asp:label id="lblsearchmessage" Runat="server" Width="152px" ForeColor="#ff0066"></asp:label></td>
								<td align="right"><input id="hdnpage" style="WIDTH: 10px" type="hidden" value="1" name="hdnpage" runat="server">
									<input id="hdnlast" style="WIDTH: 10px" type="hidden" name="hdnlast" runat="server">
									<input class="inputbutton" id="cmdsearch" accessKey="e" type="submit" value="Search" name="cmdsearch"
										runat="server" onclick="return DateValidationForSearch()"> <input class="inputbutton" id="cmdclear" accessKey="l" onclick="return clearSearch();"
										type="submit" value="Clear" name="cmdclear" runat="server">
								</td>
							</tr>
							<tr>
								<td colSpan="2">
									<asp:button id="cmdFirst" accessKey="{" designtimesp="24602" runat="server" Width="20px" CssClass="InputButton"
										Text="<<" Height="20px"></asp:button>&nbsp;
									<asp:button id="cmdPrev" accessKey="<" runat="server" Width="20px" Height="20px" Text="<" CssClass="InputButton"></asp:button>Page:<asp:label id="lblcurr" runat="server" Width="15px"></asp:label>Of
									<asp:label id="lbltotal" runat="server" Width="15px"></asp:label><asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" Height="20px" Text=">" CssClass="InputButton"></asp:button>&nbsp;
									<asp:button id="cmdLast" accessKey="}" designtimesp="24607" runat="server" Width="22px" CssClass="InputButton"
										Text=">>" Height="20px"></asp:button><asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label></td>
							</tr>
							<tr>
								<td colSpan="2"><asp:xml id="xmlExceptional" Runat="server" TransformSource="css/ExceptinalClients.xslt"></asp:xml></td>
							</tr>
						</table>
					</fieldset>
				</div>
			</form>
		</div>
	</body>
</HTML>

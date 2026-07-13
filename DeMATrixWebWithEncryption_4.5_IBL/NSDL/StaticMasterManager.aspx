<%@ Page language="c#" Codebehind="StaticMasterManager.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.StaticMasterManager" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Default</title>
		<meta content="False" name="vs_showGrid">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript">  			
		/*
		txtAcctRejReasonDesc
		txtDocReqDesc
		txtInstRejReasonDesc
		*/
		//txtAcctRejReasonDesc.onkeypress  = alert('dsf');
		//txtDocReqDesc.onkeypress  = alert('dsf');
		//txtInstRejReasonDesc.onkeypress  = alert('dsf');
		
		var accntSubType = "";
		var accntType = "";
function mask(maskArray)
{
var i;
	for(i=0;i<maskArray.length;++i)
	{
		if(maskArray.charCodeAt(i) == event.keyCode)
		{			
			event.keyCode = 0;
		}
	}

}
		
	function EnableDisable()
	{
		if(document.all("optMissing").checked)
		{
			//document.getElementById("lstViewCCID").selectedIndex=-1;
			document.all("lstViewCCID").disabled=true;
		}
		else
		{
			document.all("lstViewCCID").disabled=false;
		}
	}
function cmdAcctRejReasonSave_onclick()
{
	if (document.all("txtAcctRejReasonDesc2").value.trim() =="")
	{
		alert( "Enter Description") ;
		return false ;
	}
	else
	{
	
		if (document.all("txtAcctRejReasonDesc2").value.length > 255 )
		{
				alert( "Description should be less than 255 characters") ;
				return false ;

		}
		
	}
	if (document.all("lstDocReqAccntType").selectedIndex = 0)
	{
		alert("Select Account Type");
		return false;
	}
}
function  cmdInstRejReasonSave_Onclick()
{
	if (document.all("txtInstRejReasonDesc").value.trim() == "")
	{
		alert( "Enter Description") ;
		return false;
	}
	if (document.all("txtInstRejReasonDesc").value.trim().length > 255)
	{
		alert( "Description should be less than 255 character") ;
		return false;
	}	
}

function  cmdDocReqSave_Onclick()
{
	if (document.all("txtDocReqDesc").value.trim() == "")
	{	
		alert( "Enter Description") ;
		return false ;
	}

}
		// instruction 
		function cmdInstRejReasonAdd_onclick()
			{
				document.all("txtInstRejReasonCode").value = "";
				document.all("txtInstRejReasonDesc").value = "";
				document.all("pnlAddModifyInst").style.display = "inline";			
				//document.all("pnlSearchInst").style.display = "none";			
			}
		function cmdInstRejReasonModify_onclick()
			{
				document.all("pnlAddModifyInst").style.display = "inline";			
				//document.all("pnlSearchInst").style.display = "none";			
				document.all("lstRejReasonInst").value  =  document.all("lstInstructionCode").value  ;
			}
// doc recvd 
	function cmdDocReqAdd_onclick()
		{
			document.all("txtDocReqCode").value = "";
			document.all("txtDocReqDesc").value = "";
			document.all("pnlAddModifyDocReq").style.display = "inline";			
			//document.all("pnlDocReqSearch").style.display = "none";			
		}
	function cmdDocReqModify_onclick()
		{
			document.all("pnlAddModifyDocReq").style.display = "inline";			
			//document.all("pnlDocReqSearch").style.display = "none";						
			document.all("lstDocReqAccntType").value = document.all("lstDocReqSearchAcctType").value  ; 			
		}
					
	function cmdAcctRejReasonAdd_onclick()
		{
			document.all("txtAcctRejReasonCode").value = "";
			document.all("txtAcctRejReasonDesc2").value = "";
			document.all("pnlAddModAcctRejReason").style.display = "inline";			
			//document.all("pnlSearchRsltAcctRejReason").style.display = "none";			
		}		
		function body_onload()
		{
		
			InitializeMenuArea();			
			if ( 'A'== document.all("hdnCurrentPanel").value)			
				fnTabClick('0');	
			else if ( 'I'== document.all("hdnCurrentPanel").value)			
				fnTabClick('1');	
			else if ( 'D'== document.all("hdnCurrentPanel").value)			
				fnTabClick('2');						
			else
				fnTabClick('3');
			if(document.all("hdnMktType").value == "M")	
			{
			document.all("cmdSave").disabled=false;
			document.all("cmdUpdate").disabled=true;	
			}
			else
			{
			document.all("cmdSave").disabled=true;
			document.all("cmdUpdate").disabled=true;	
			}
			populatelstAccntType();
			populatelstSaveAccntType();						
		}
		
function cmdNew_OnClick()
		{
		document.all("cmdUpdate").disabled = true;
		document.all("cmdSave").disabled = false;
		document.all("cmdNew").disabled = true;
		document.all("txtDesc").disabled = false;
		document.all("txtMkType").disabled = false;
		document.all("txtMkType").readOnly = false;
		document.all("txtDesc").value = "";
		document.all("txtMkType").value= "";
		document.all("lstCCID").disabled = false;
		document.all("lstCCID").selectedIndex = 0;
		document.all("lstStatus").disabled = false;
		document.all("lstStatus").selectedIndex = 0
		}
		function DocumentRequiredPanel()
		{
			
		
		}
		function cmdSave_OnClick()
		{
			if(document.all("txtDesc").value == "" || document.all("txtMkType").value== "")
			{
				alert("Please Fill Complete Details");
				return false;		
			}		 
		return true;	
		}
		function AcctRejectionpanel()
		{
			document.all("pnlAddModAcctRejReason").style["display"] = "inline";
			//document.all("pnlSearchRsltAcctRejReason").style["display"] = "none";
		}
		function InstRejectionpanel()
		{
			document.all("pnlAddModifyInst").style["display"] = "inline";
			//document.all("pnlSearchInst").style["display"] = "none";		
		}
		function DocumentRequiredPanel()
		{		
			//document.all("pnlDocReqSearch").style["display"] = "none";
			document.all("pnlAddModifyDocReq").style["display"] = "inline";
		}
		function RejReasonDesc_onKeypress(str)
		{
			if (str.length >= 255)
			{
				return false;
			}
		}
		
		function populatelstAccntType()
		{		
			
			var lstElement = document.getElementById("lstDocReqSearchAcctType")
			var CliType = document.all("lstDocReqSearchAcctType").value  ;
			var selectedItem = lstElement.value;
			var OptionSize = document.getElementById("lstAccntType").options.length-1 ;
			
			if(CliType == "ALL")
			{
				
				addnewoption = document.createElement("OPTION");
				addnewoption.text = "ALL";
				addnewoption.value = "ALL";
				addnewoption.selected = true ;	
				
				addnewoption1 = document.createElement("OPTION");
				addnewoption1.text = "ALL";
				addnewoption1.value = "ALL";
				addnewoption1.selected = true ;	
				
				document.all("lstAccntType").add(addnewoption);
				document.all("lstAcctSubType").add(addnewoption1);
	
				document.all("lstAccntType").value= "ALL";
				document.all("lstAcctSubType").value= "ALL";
				document.all("lstAccntType").disabled = true;
				document.all("lstAcctSubType").disabled = true;
				return;
			}
			else
			{
				document.all("lstAccntType").disabled = false;
				document.all("lstAcctSubType").disabled = false;
			}
			
			
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "StaticMasterManager.aspx?MODE=Release&AcctCode=" + selectedItem +"";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			if(!objTypesXMLDOM.loadXML(szReply))
			{
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				for (var i= OptionSize; i>=0; i--)		  
					document.getElementById("lstAccntType").remove(i);
			
				//var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				for(var i=0 ; i < nodes.length ; i++)
				{	//	alert(nodes.item(i).childNodes.item(0).text)
					//if (nodes.item(i).childNodes.item(0).text == selectedItem )
					{	
						newoption = document.createElement("OPTION");
						newoption.text = nodes.item(i).childNodes.item(1).text  ;
						newoption.value = nodes.item(i).childNodes.item(0).text ;
						if (accntType != null &&   newoption.value == accntType )	
						{								
							newoption.selected = true ;		
						}
						document.getElementById("lstAccntType").add(newoption);											
					}
				}				
				lstAccntType_onchange();
			}		 
		}			
		
		function populatelstSaveAccntType()
		{		
		
			var lstElement = document.getElementById("lstDocReqAccntType")
			var CliType = document.all("lstDocReqAccntType").value  ;
			var selectedItem = lstElement.value;
			var OptionSize = document.getElementById("lstSaveAccntType").options.length-1 ;
			
			
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "StaticMasterManager.aspx?MODE=Release&AcctCode=" + selectedItem +"";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			if(!objTypesXMLDOM.loadXML(szReply))
			{
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				for (var i= OptionSize; i>=0; i--)		  
					document.getElementById("lstSaveAccntType").remove(i);
			
				//var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				for(var i=0 ; i < nodes.length ; i++)
				{	//	alert(nodes.item(i).childNodes.item(0).text)
					//if (nodes.item(i).childNodes.item(0).text == selectedItem )
					{	
						newoption = document.createElement("OPTION");
						newoption.text = nodes.item(i).childNodes.item(1).text  ;
						newoption.value = nodes.item(i).childNodes.item(0).text ;
						if (accntType != null &&   newoption.value == accntType )	
						{								
							newoption.selected = true ;		
						}
						document.getElementById("lstSaveAccntType").add(newoption);											
					}
				}				
				lstSaveAccntType_onchange();
			}		 
		}			
		
		
		function lstSaveAccntType_onchange()
		{
			var lstElement = document.getElementById("lstDocReqAccntType")
			var CliType = document.all("lstDocReqAccntType").value  ;
			var selectedItem = lstElement.value;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "StaticMasterManager.aspx?MODE=Release&AcctCode=" + selectedItem +"";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;	

			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var CliType = document.all("lstSaveAccntType").value  ;
			
			var OptionSize = document.getElementById("lstSaveAcctSubType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
				document.getElementById("lstSaveAcctSubType").remove(i);			
		
			if(!objTypesXMLDOM.loadXML(szReply))
			{
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");						
				var listsize = document.getElementById("lstSaveAcctSubType").options.length-1
						
				for(var i=0 ; i < nodes.length ; i++)
				{			
				
					if (nodes.item(i).childNodes.item(0).text == CliType )
					{
				
						//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
						newoption = document.createElement("OPTION");			
						newoption.text = nodes.item(i).childNodes.item(2).text  ;			
						newoption.value = nodes.item(i).childNodes.item(1).text ;										
						if (accntSubType != null &&  newoption.value == accntSubType)	
							{								
							newoption.selected = true ;	
							}
						document.getElementById("lstSaveAcctSubType").add(newoption);				
					}			
				}
			}
		}
		
		function lstAccntType_onchange()
		{
			var lstElement = document.getElementById("lstDocReqSearchAcctType")
			var CliType = document.all("lstDocReqSearchAcctType").value  ;
			var selectedItem = lstElement.value;
			
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "StaticMasterManager.aspx?MODE=Release&AcctCode=" + selectedItem +"";  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			if (objHTTP.status != 200)
			{
				//failure
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return null;
			}

			//alert(szReply)
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			
			var CliType = document.all("lstAccntType").value  ;
			
			var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
				document.getElementById("lstAcctSubType").remove(i);			
		
			if(!objTypesXMLDOM.loadXML(szReply))
			{
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master/beneficiary_subType_master");						
				var listsize = document.getElementById("lstAcctSubType").options.length-1
						
				for(var i=0 ; i < nodes.length ; i++)
				{			
				
					if (nodes.item(i).childNodes.item(0).text == CliType )
					{
				
						//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
						newoption = document.createElement("OPTION");			
						newoption.text = nodes.item(i).childNodes.item(2).text  ;			
						newoption.value = nodes.item(i).childNodes.item(1).text ;										
						if (accntSubType != null &&  newoption.value == accntSubType)	
							{								
							newoption.selected = true ;	
							}
						document.getElementById("lstAcctSubType").add(newoption);				
					}			
				}
			}
		}
	
		</SCRIPT>
	</HEAD>
	<body class="Body" leftMargin="0" topMargin="0" onload="body_onload()">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 16px; LEFT: 50px">
			<form id="StaticMasterManager" method="post" runat="server">
				<TABLE class="clsTabSelected" id="idTabs" style="DISPLAY: inline; COLOR: #ffffff" cellSpacing="0"
					cellPadding="0" width="95%" border="0">
					<TR align="center">
					</TR>
					<TR vAlign="middle">
						<TD class="clsTab" id="tabs" onclick="AcctRejectionpanel();fnTabClick('0');">Account 
							Rejection &nbsp; <A class="clsTabLink" onclick="this.blur(); return fnTabClick('0');" href="javscript:void();">
								<FONT face="Verdana">&nbsp;</FONT></A><FONT face="Verdana"> </FONT>
						</TD>
						<TD class="clsTab" id="tabs" onclick="InstRejectionpanel();fnTabClick('1');">&nbsp;Instruction 
							Rejection Details <FONT face="Verdana"></FONT>
						</TD>
						<TD class="clsTab" id="tabs" onclick="DocumentRequiredPanel();fnTabClick('2'); populatelstAccntType();">&nbsp;Document 
							Required <A class="clsTabLink" onclick="this.blur(); return fnTabClick('2');" href="javscript:void();">
								<FONT face="Verdana">&nbsp;</FONT></A> <FONT face="Verdana"></FONT>
						</TD>
						<TD class="clsTab" id="tabs" onclick="DocumentRequiredPanel();fnTabClick('3');">Market&nbsp;Type
							<A class="clsTabLink" onclick="this.blur(); return fnTabClick('3');" href="javscript:void();">
								<FONT face="Verdana">&nbsp;</FONT></A> <FONT face="Verdana"></FONT>
						</TD>
					</TR>
				</TABLE>
				<INPUT id="hdnCurrentPanel" type="hidden" name="hdnCurrentPanel" runat="server" size="1">
				<asp:label id="lblMsg" runat="server" Width="562px"></asp:label>
				<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD id="AcctRej">
							<TABLE id="tabContent" width="100%" border="0" name="tabContent">
								<TR>
									<TD vAlign="top" align="left" width="50%">&nbsp;
										<TABLE id="pnlAddModAcctRejReason" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 336px; DISPLAY: none; HEIGHT: 186px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="336" border="0" runat="server">
											<TR>
												<TD></TD>
												<TD><INPUT id="hdnAcctRejReasonPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
														name="hdnAcctRejReasonPage" runat="server"> <INPUT id="hdnAcctRejReasonLastPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
														name="hdnAcctRejReasonLastPage" runat="server"></TD>
											</TR>
											<TR>
												<TD>Code</TD>
												<TD style="COLOR: red"><INPUT class="inputText" id="txtAcctRejReasonCode" style="HEIGHT: 20px" readOnly maxLength="50"
														name="txtAcctRejReasonCode" runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD vAlign="top" align="left">Description</TD>
												<TD style="COLOR: red"><TEXTAREA onkeypress="return RejReasonDesc_onKeypress(this.value)" id="txtAcctRejReasonDesc2"
														style="WIDTH: 251px; HEIGHT: 144px" name="txtAcctRejReasonDesc2" rows="9" cols="29" runat="server"></TEXTAREA>
													*
												</TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right"><INPUT class="inputButton" id="cmdAcctRejReasonAdd" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="cmdAcctRejReasonAdd_onclick()" type="button" value="New">&nbsp; <INPUT class="inputButton" id="cmdAcctRejReasonSave" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" onclick="return cmdAcctRejReasonSave_onclick();" type="submit" value="Save" name="cmdAcctRejReasonSave" runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
									<TD vAlign="top" align="left" width="50%"><INPUT class="inputButton" id="cmdAcctRejReasonSearch" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="E" type="button" value="Search" name="cmdAcctRejReasonSearch" runat="server">
										<TABLE id="pnlSearchRsltAcctRejReason" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="100%" border="0">
											<TR>
												<TD vAlign="top" align="left"><INPUT class="inputButton" id="cmdRejReasonFirst" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="[" type="button" value="<<" name="Button2" runat="server">&nbsp; <INPUT class="inputButton" id="cmdRejReasonPrev" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="<" type="button" value="<" name="cmdRejReasonPrev" runat="server">&nbsp;
													<asp:label id="lblAcctRejReasonPageDetails" runat="server"></asp:label>&nbsp; <INPUT class="inputButton" id="cmdRejReasonNext" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey=">" type="button" value=">" name="cmdRejReasonNext" runat="server">&nbsp;
													<INPUT class="inputButton" id="cmdRejReasonLast" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="]" type="button" value=">>" name="cmdRejReasonLast" runat="server">&nbsp;
													<asp:label id="lblAcctRejReasonLastPage" runat="server" Width="110px"></asp:label><BR>
													<asp:xml id="XMLRejectionReason" runat="server" TransformSource="css/XMLRejectionReason.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="tabContent" style="DISPLAY: none" width="100%" border="0" name="tabContent">
								<TR>
									<TD vAlign="top" align="left" width="50%">&nbsp; <INPUT id="hdnInstRejReasonPage" style="WIDTH: 46px" type="hidden" size="2" name="hdnAcctRejReasonPage"
											runat="server"> <INPUT id="hdnInstRejReasonLastPage" style="WIDTH: 46px" type="hidden" size="2" name="hdnInstRejReasonLastPage"
											runat="server"><BR>
										<TABLE id="pnlAddModifyInst" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="100%" border="0">
											<TR>
												<TD colSpan="3"></TD>
											</TR>
											<TR>
												<TD>Code
												</TD>
												<TD style="COLOR: red"><INPUT class="inputText" id="txtInstRejReasonCode" style="HEIGHT: 20px" readOnly name="Text1"
														runat="server">&nbsp;</TD>
												<TD></TD>
											</TR>
											<TR>
												<TD vAlign="top" align="left">Description
												</TD>
												<TD style="COLOR: red" colSpan="2"><TEXTAREA onkeypress="return RejReasonDesc_onKeypress(this.value)" id="txtInstRejReasonDesc"
														style="WIDTH: 268px; HEIGHT: 153px" name="txtInstRejReasonDesc" rows="9" cols="31" runat="server"></TEXTAREA>*</TD>
											</TR>
											<TR>
												<TD>Instruction</TD>
												<TD style="COLOR: red" colSpan="2"><SELECT id="lstRejReasonInst" style="WIDTH: 269px; HEIGHT: 20px" name="lstInstructionCode"
														runat="server"></SELECT>&nbsp;*</TD>
											</TR>
											<TR>
												<TD></TD>
												<TD style="COLOR: red" colSpan="2"></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right"><INPUT class="inputButton" id="cmdInstRejReasonAdd" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="cmdInstRejReasonAdd_onclick()" type="button" value="New" name="Button5">&nbsp;
													<INPUT class="inputButton" id="cmdInstRejReasonSave" style="Z-INDEX: 0; WIDTH: 80px; HEIGHT: 20px"
														accessKey="S" onclick="return cmdInstRejReasonSave_Onclick();" type="submit" value="Save"
														name="cmdInstRejReasonSave" runat="server"></TD>
												<TD></TD>
											</TR>
										</TABLE>
									</TD>
									<TD vAlign="top" align="left" width="50%">Inst Type<SELECT id="lstInstructionCode" style="WIDTH: 199px" name="lstInstructionCode" runat="server">
											<OPTION selected></OPTION>
										</SELECT>
										<INPUT class="inputButton" id="cmdInstRejReasonSearch" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="E" type="button" value="Search" name="Button1" runat="server">
										<TABLE id="pnlSearchInst" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="100%" border="0">
											<TR>
												<TD vAlign="top" align="left"><INPUT class="inputButton" id="cmdInstRejReasonFirst" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="[" type="button" value="<<" name="cmdInstRejReasonFirst" runat="server">&nbsp;
													<INPUT class="inputButton" id="cmdInstRejReasonPrev" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="<" type="button" value="<" name="Button9" runat="server">&nbsp;
													<asp:label id="lblInstRejReasonPageDetails" runat="server"></asp:label><INPUT class="inputButton" id="cmdInstRejReasonNext" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey=">" type="button" value=">" name="Button10" runat="server">&nbsp; <INPUT class="inputButton" id="cmdInstRejReasonLast" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="]" type="button" value=">>" name="cmdInstRejReasonLast" runat="server">
													<asp:label id="lblInstRejReasonLastPage" runat="server"></asp:label><BR>
													<asp:xml id="XMLInstRejectionReason" runat="server"></asp:xml></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="tabContent" style="DISPLAY: none; HEIGHT: 148px" cellSpacing="0" cellPadding="0"
								width="100%" name="tabContent">
								<TR>
									<TD vAlign="top" align="left" width="50%">&nbsp; <INPUT id="hdnDocReqPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2" name="hdnDocReqPage"
											runat="server"> <INPUT id="hdnDocReqLastPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
											name="hdnDocReqLastPage" runat="server"> <INPUT id="hdnAcType" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2" name="hdnAcType"
											runat="server">
										<TABLE id="pnlAddModifyDocReq" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 311px; HEIGHT: 85px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="311" border="0">
											<TR>
												<TD>Code</TD>
												<TD style="COLOR: red"><INPUT class="inputText" id="txtDocReqCode" style="HEIGHT: 20px" readOnly name="Text1"
														runat="server">&nbsp;</TD>
											</TR>
											<TR>
												<TD>Description
												</TD>
												<TD style="COLOR: red"><INPUT class="inputText" onkeypress="mask('!@#$%^&amp;*()[]{}:-////')" id="txtDocReqDesc"
														style="WIDTH: 190px; HEIGHT: 20px" maxLength="50" name="txtDocReqDesc" runat="server">&nbsp;*</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px">Account
												</TD>
												<TD style="HEIGHT: 20px; COLOR: red"><SELECT id="lstDocReqAccntType" style="WIDTH: 136px" onchange="populatelstSaveAccntType()"
														name="Select1" runat="server"></SELECT>&nbsp;*</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px">Account Type</TD>
												<TD style="HEIGHT: 20px; COLOR: red"><SELECT id="lstSaveAccntType" style="WIDTH: 136px" tabIndex="0" onchange="lstSaveAccntType_onchange()"
														name="lstSaveAccntType" runat="server">
														<OPTION selected></OPTION>
													</SELECT>
												</TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px">Account Sub Type</TD>
												<TD style="HEIGHT: 20px; COLOR: red"><SELECT id="lstSaveAcctSubType" style="WIDTH: 135px; HEIGTH: 20px" tabIndex="0" name="lstSaveAcctSubType"
														runat="server">
														<OPTION selected></OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="HEIGHT: 20px">Mandatory&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
												<TD style="HEIGHT: 20px; COLOR: red"><INPUT id="chkMandatory" type="checkbox" name="chkMandatory" runat="server"></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right"><INPUT class="inputButton" id="cmdDocReqAdd" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="cmdDocReqAdd_onclick()" type="button" value="New" name="Button7">&nbsp;
													<INPUT class="inputButton" id="cmdDocReqSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return cmdDocReqSave_Onclick();" type="submit" value="Save" name="cmdDocReqSave"
														runat="server"></TD>
											</TR>
										</TABLE>
									</TD>
									<TD vAlign="top" align="left" width="50%">
										<table border="0">
											<tr>
												<td width="30%">Client Type
												</td>
												<td><SELECT id="lstDocReqSearchAcctType" style="WIDTH: 136px" onchange="populatelstAccntType();"
														name="lstDocReqSearchAcctType" runat="server">
														<OPTION selected></OPTION>
													</SELECT>
												</td>
												<td><INPUT class="inputButton" id="cmdDocReqSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
														type="button" value="Search" name="Button2" runat="server">&nbsp;&nbsp;
												</td>
											</tr>
											<tr>
												<td width="30%">Account Type
												</td>
												<td colSpan="2"><SELECT id="lstAccntType" style="WIDTH: 136px" tabIndex="0" onchange="lstAccntType_onchange()"
														name="lstAccntType" runat="server">
														<OPTION selected></OPTION>
													</SELECT>
												</td>
											</tr>
											<tr>
												<td width="30%">Account Sub Type
												</td>
												<td colSpan="2"><SELECT id="lstAcctSubType" style="WIDTH: 135px; HEIGTH: 20px" tabIndex="0" name="lstAcctSubType"
														runat="server">
														<OPTION selected></OPTION>
													</SELECT>
												</td>
											</tr>
										</table>
										<TABLE id="pnlDocReqSearch" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" width="100%" border="0">
											<TR>
												<TD><INPUT class="inputButton" id="cmdDocReqFirst" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="[" type="button" value="<<" name="cmdDocReqFirst" runat="server">&nbsp;
													<INPUT class="inputButton" id="cmdDocReqPrev" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="<" type="button" value="<" name="Button11" runat="server">&nbsp;
													<asp:label id="lblDocReqPageDetails" runat="server"></asp:label><INPUT class="inputButton" id="cmdDocReqNext" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey=">" type="button" value=">" name="Button12" runat="server">&nbsp; <INPUT class="inputButton" id="cmdDocReqLast" style="WIDTH: 20px; DISPLAY: none; HEIGHT: 20px"
														accessKey="]" type="button" value=">>" name="Button12" runat="server">
													<asp:label id="lblDocReqLastPage" runat="server"></asp:label><BR>
													<asp:xml id="XMLDocReq" runat="server" TransformSource="css/XMLDocReq.xslt" EnableViewState="False"></asp:xml></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
								<TR>
									<TD id="Market_Master" vAlign="top" align="left" width="50%"></TD>
									<TD vAlign="top" align="left" width="50%"></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
					<TR>
						<TD>
							<TABLE id="tabContent" cellSpacing="1" cellPadding="1" width="100%" border="0" name="tabContent">
								<TR>
									<TD vAlign="top" style="WIDTH: 465px">
										<TABLE id="Table2" style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="1" cellPadding="1" width="100%" border="0">
											<TR>
												<TD>CC ID</TD>
												<TD><SELECT id="lstCCID" style="WIDTH: 348px" name="lstCCID" runat="server"></SELECT></TD>
											</TR>
											<TR>
												<TD>Market Type Code</TD>
												<TD><INPUT class="inputText" onkeypress="eventHandler('NUMBER')" id="txtMkType" style="WIDTH: 98px; HEIGHT: 20px"
														maxLength="4" size="11" name="txtDocReqDesc" runat="server"></TD>
											</TR>
											<TR>
												<TD>Description</TD>
												<TD><INPUT class="inputText" id="txtDesc" style="WIDTH: 190px; HEIGHT: 20px" maxLength="24"
														name="txtDocReqDesc" runat="server"></TD>
											</TR>
											<TR>
												<TD>Status</TD>
												<TD><SELECT id="lstStatus" style="WIDTH: 96px" name="lstStatus" runat="server">
														<option value="A" selected>Active</option>
														<option value="C">Closed</option>
													</SELECT></TD>
											</TR>
											<TR>
												<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
														onclick="cmdNew_OnClick()" type="button" value="New" name="Button7">&nbsp; <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
														onclick="return cmdSave_OnClick();" type="submit" value="Save" runat="server">&nbsp;
													<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
														onclick="return cmdSave_OnClick();" type="submit" value="Update" runat="server">&nbsp;<INPUT class="inputbutton" id="CmdCMBPCache" style="WIDTH: 85px; HEIGHT: 20px" type="submit"
														value="Update Cache" name="CmdCMBPCache" runat="server"></TD>
											</TR>
											<TR>
												<TD colSpan="3">&nbsp;&nbsp;&nbsp;</TD>
											</TR>
										</TABLE>
										&nbsp;&nbsp;&nbsp;
									</TD>
									<TD vAlign="top" align="left">
										<TABLE id="Table3" style="HEIGHT: 84px" cellSpacing="1" cellPadding="1" width="100%" border="0">
											<TR>
												<TD style="HEIGHT: 15px"></TD>
												<TD style="HEIGHT: 15px"><INPUT id="optAvailable" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="EnableDisable();"
														tabIndex="18" type="radio" CHECKED value="optAvailable" name="optMktType" runat="server">&nbsp;Available 
													Market Types&nbsp;&nbsp; <INPUT id="optMissing" title="Entry" style="WIDTH: 16px; HEIGHT: 16px" onclick="EnableDisable();"
														tabIndex="18" type="radio" value="optMissing" name="optMktType" runat="server">Missing 
													Market Types&nbsp;<INPUT id="hdnMktType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnMktType"
														runat="server"><INPUT id="hdnCCID" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnCCID"
														runat="server"></TD>
											</TR>
											<TR>
												<TD>CC ID
												</TD>
												<TD><SELECT id="lstViewCCID" style="WIDTH: 414px" name="lstViewCCID" runat="server"></SELECT></TD>
											</TR>
											<TR>
												<TD></TD>
												<TD align="right">
													<asp:button id="cmdSearch" accessKey="E" runat="server" Width="80px" Text="Search" Height="20px"
														CssClass="inputbutton"></asp:button></TD>
											</TR>
											<TR>
												<TD colSpan="2">
													<div style="HEIGHT: 250px; OVERFLOW: auto"><asp:xml id="XmlMkMst" runat="server" TransformSource="css/MarketTypeMngr.xslt"></asp:xml></div>
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="WIDTH: 658px" cellSpacing="0" cellPadding="0" width="658" border="0">
					<TR>
						<TD></TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
		<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
			value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
	</body>
</HTML>

<%@ Page language="c#" Codebehind="StaticMasterManager.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.StaticMasterManager" %>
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
		
		function cmdSave_OnClick()
		{
			if(document.all("txtDesc").value == "" || document.all("txtMkType").value== "")
			{
				alert("Please Fill Complete Details");
				return false;		
			}		 
		return true;	
		}
		
		function lstAcctSubTypeOnchange()
		{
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
		
		
function cmdAcctRejReasonSave_onclick()
{
	if (document.all("txtAcctRejReasonDesc2").value.trim() =="")
	{
		alert( "Enter Description") ;
		return false ;
	}

}
function  cmdInstRejReasonSave_Onclick()
{
	if (document.all("txtInstRejReasonDesc").value.trim() == "")
	{
		alert( "Enter Description") ;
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
			if ( 'I'== document.all("hdnCurrentPanel").value)			
				fnTabClick('1');	
			if ( 'D'== document.all("hdnCurrentPanel").value)			
				fnTabClick('2');
			if ( 'M'== document.all("hdnCurrentPanel").value)			
				fnTabClick('3');						
			
			populatelstAccntType();
			populatelstSaveAccntType();
							
		}
		
		function cmdNew_OnClick()
		{
			document.all("lstCCID").disabled=false;
			document.all("lstCCID").selectedIndex=0;
			document.all("txtMkType").value="";
			document.all("txtDesc").value="";
			document.all("txtMkType").disabled=false;
			document.all("txtMkType").readOnly=false;
			document.all("txtDesc").disabled=false;
			document.all("cmdSave").disabled = false;
			document.all("cmdUpdate").disabled = true;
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
		function MarketTypePanel()
		{		
			//document.all("pnlDocReqSearch").style["display"] = "none";
			document.all("pnlAddModifyMktType").style["display"] = "inline";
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
				
					if (nodes.item(i).childNodes.item(1).text == document.all("lstAccntType").value )
					{
				
						//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
						newoption = document.createElement("OPTION");			
						newoption.text = nodes.item(i).childNodes.item(2).text  ;			
						newoption.value = nodes.item(i).childNodes.item(0).text ;										
						if (accntSubType != null &&  newoption.value == accntSubType)	
							{								
							newoption.selected = true ;	
							}
						document.getElementById("lstAcctSubType").add(newoption);				
					}			
				}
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
				
					if (nodes.item(i).childNodes.item(1).text == document.all("lstSaveAccntType").value )
					{
				
						//alert(nodes.item(i).childNodes.item(0).text +":"+nodes.item(i).childNodes.item(2).text +":"+ nodes.item(i).childNodes.item(1).text );						
						newoption = document.createElement("OPTION");			
						newoption.text = nodes.item(i).childNodes.item(2).text  ;			
						newoption.value = nodes.item(i).childNodes.item(0).text ;										
						if (accntSubType != null &&  newoption.value == accntSubType)	
							{								
							newoption.selected = true ;	
							}
						document.getElementById("lstSaveAcctSubType").add(newoption);
										
					}			
				}
			}
		}
		
		</SCRIPT>
	</HEAD>
	<body class="Body" leftMargin="0" topMargin="0" onload="body_onload()">
		<INPUT id="hdnHelpFileName" style="WIDTH: 105px; HEIGHT: 19px" type="hidden" size="12"
			value="../CDSL/Help/1033/help_AccountEntry.htm" name="hdnHelpFileName">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 16px"><asp:label id="lblTitle" CssClass="pageTitle" Height="8px" Font-Size="X-Small" Font-Bold="True"
				runat="server">Master Misc</asp:label>
			<FORM id="StaticMasterManager" method="post" runat="server">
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
						<TD class="clsTab" id="tabs" style="WIDTH: 225px" onclick="DocumentRequiredPanel();fnTabClick('2');">&nbsp;Document 
							Required <A class="clsTabLink" onclick="this.blur(); return fnTabClick('2');" href="javscript:void();">
								<FONT face="Verdana">&nbsp;</FONT></A> <FONT face="Verdana"></FONT>
						</TD>
						<TD class="clsTab" id="tabs" onclick="MarketTypePanel();fnTabClick('3');">&nbsp;Market 
							Types <A class="clsTabLink" onclick="this.blur(); return fnTabClick('3');" href="javscript:void();">
								<FONT face="Verdana">&nbsp;</FONT></A> <FONT face="Verdana"></FONT>
						</TD>
					</TR>
					<TR>
						<TD class="clsTab" width="30%"><INPUT id="hdnCurrentPanel" type="hidden" name="hdnCurrentPanel" runat="server"></TD>
						<TD class="clsTab" width="30%"></TD>
						<TD class="clsTab" style="WIDTH: 225px" width="225"></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="WIDTH: 658px" cellSpacing="0" cellPadding="0" width="658" border="0">
					<TR>
						<TD><asp:label id="lblMsg" runat="server" Width="562px"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" width="100%" border="0" name="tabContent">
					<TR>
						<TD vAlign="top" align="left" width="50%"><INPUT class="inputButton" id="cmdAcctRejReasonAdd" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
								onclick="cmdAcctRejReasonAdd_onclick()" type="button" value="Add New">
							<TABLE id="pnlAddModAcctRejReason" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; DISPLAY: none; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="90%" border="1" runat="server">
								<TR>
									<TD></TD>
									<TD><INPUT id="hdnAcctRejReasonPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
											name="hdnAcctRejReasonPage" runat="server"> <INPUT id="hdnAcctRejReasonLastPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
											name="hdnAcctRejReasonLastPage" runat="server"></TD>
								</TR>
								<TR>
									<TD>Code</TD>
									<TD><INPUT class="inputText" id="txtAcctRejReasonCode" style="HEIGHT: 20px" readOnly type="text"
											maxLength="50" name="txtAcctRejReasonCode" runat="server"></TD>
								</TR>
								<TR>
									<TD>Description</TD>
									<TD><TEXTAREA onkeypress="return RejReasonDesc_onKeypress(this.value)" id="txtAcctRejReasonDesc2"
											style="WIDTH: 180px; HEIGHT: 85px" name="txtAcctRejReasonDesc2" rows="5" runat="server"></TEXTAREA>
										<font color="red">*</font></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT class="inputButton" id="cmdAcctRejReasonSave" style="WIDTH: 80px; HEIGHT: 20px"
											accessKey="S" onclick="return cmdAcctRejReasonSave_onclick();" type="submit" value="Save"
											name="cmdAcctRejReasonSave" runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="left" width="50%"><INPUT class="inputButton" id="cmdAcctRejReasonSearch" style="WIDTH: 80px; HEIGHT: 20px"
								accessKey="E" type="button" value="Search" name="cmdAcctRejReasonSearch" runat="server">
							<TABLE id="pnlSearchRsltAcctRejReason" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="90%" border="1">
								<TR>
									<TD vAlign="top" align="left"><INPUT class="inputButton" id="cmdRejReasonFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="[" type="button" value="<<" name="Button2" runat="server"> <INPUT class="inputButton" id="cmdRejReasonPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="<" type="button" value="<" name="cmdRejReasonPrev" runat="server">&nbsp;
										<asp:label id="lblAcctRejReasonPageDetails" runat="server"></asp:label>&nbsp; <INPUT class="inputButton" id="cmdRejReasonNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey=">" type="button" value=">" name="cmdRejReasonNext" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdRejReasonLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="]" type="button" value=">>" name="cmdRejReasonLast" runat="server">&nbsp;
										<asp:label id="lblAcctRejReasonLastPage" runat="server" Width="110px"></asp:label><BR>
										<asp:xml id="XMLRejectionReason" runat="server" TransformSource="css/XMLRejectionReason.xslt"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" style="DISPLAY: none" width="100%" border="0" name="tabContent">
					<TR>
						<TD vAlign="top" align="left" width="50%"><INPUT class="inputButton" id="cmdInstRejReasonAdd" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
								onclick="cmdInstRejReasonAdd_onclick()" type="button" value="Add New" name="Button5">
							<INPUT id="hdnInstRejReasonPage" style="WIDTH: 46px" type="hidden" size="2" name="hdnAcctRejReasonPage"
								runat="server"> <INPUT id="hdnInstRejReasonLastPage" style="WIDTH: 46px" type="hidden" size="2" name="hdnInstRejReasonLastPage"
								runat="server"><BR>
							<TABLE id="pnlAddModifyInst" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="90%" border="1">
								<TR>
									<TD colSpan="3"></TD>
								</TR>
								<TR>
									<TD>Code
									</TD>
									<TD><INPUT class="inputText" id="txtInstRejReasonCode" style="HEIGHT: 20px" readOnly type="text"
											name="Text1" runat="server"></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD>Description
									</TD>
									<TD colSpan="2"><TEXTAREA onkeypress="return RejReasonDesc_onKeypress(this.value)" id="txtInstRejReasonDesc"
											style="WIDTH: 303px; HEIGHT: 85px" name="txtInstRejReasonDesc" runat="server" rows="5" cols="35"></TEXTAREA><font color="red">*</font></TD>
								</TR>
								<TR>
									<TD>Instruction Type</TD>
									<TD colSpan="2"><SELECT id="lstRejReasonInst" style="WIDTH: 304px; HEIGHT: 20px" name="lstInstructionCode"
											runat="server">
											<OPTION selected></OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT class="inputButton" id="cmdInstRejReasonSave" style="WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdInstRejReasonSave_Onclick();" type="submit" value="Save" name="cmdInstRejReasonSave"
											runat="server"></TD>
									<TD></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="left" width="50%"><INPUT class="inputButton" id="cmdInstRejReasonSearch" style="WIDTH: 80px; HEIGHT: 20px"
								accessKey="E" type="button" value="Search" name="Button1" runat="server">&nbsp;Inst 
							Type<SELECT id="lstInstructionCode" style="WIDTH: 264px" name="lstInstructionCode" runat="server">
								<OPTION selected></OPTION>
							</SELECT>
							<TABLE id="pnlSearchInst" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="90%" border="1">
								<TR>
									<TD vAlign="top" align="left"><INPUT class="inputButton" id="cmdInstRejReasonFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="[" type="button" value="<<" name="cmdInstRejReasonFirst" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdInstRejReasonPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="<" type="button" value="<" name="Button9" runat="server">&nbsp;
										<asp:label id="lblInstRejReasonPageDetails" runat="server"></asp:label><INPUT class="inputButton" id="cmdInstRejReasonNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey=">" type="button" value=">" name="Button10" runat="server">&nbsp; <INPUT class="inputButton" id="cmdInstRejReasonLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="]" type="button" value=">>" name="cmdInstRejReasonLast" runat="server">
										<asp:label id="lblInstRejReasonLastPage" runat="server"></asp:label><BR>
										<asp:xml id="XMLInstRejectionReason" runat="server"></asp:xml></TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" style="DISPLAY: none; HEIGHT: 148px" cellSpacing="0" cellPadding="0"
					width="100%" name="tabContent">
					<TR>
						<TD vAlign="top" align="left" width="50%" colSpan="1" rowSpan="1"><INPUT class="inputButton" id="cmdDocReqAdd" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
								onclick="cmdDocReqAdd_onclick()" type="button" value="Add New" name="Button7">
							<INPUT id="hdnDocReqPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2" name="hdnDocReqPage"
								runat="server"> <INPUT id="hdnDocReqLastPage" style="WIDTH: 46px; HEIGHT: 19px" type="hidden" size="2"
								name="hdnDocReqLastPage" runat="server">
							<TABLE id="pnlAddModifyDocReq" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="90%" border="1">
								<TR>
									<TD>Code</TD>
									<TD><INPUT class="inputText" id="txtDocReqCode" style="HEIGHT: 20px" readOnly type="text" name="Text1"
											runat="server"></TD>
								</TR>
								<TR>
									<TD>Description
									</TD>
									<TD><INPUT class="inputText" onkeypress="mask('!@#$%^&amp;*()[]{}:-////')" id="txtDocReqDesc"
											style="WIDTH: 190px; HEIGHT: 20px" type="text" maxLength="50" name="txtDocReqDesc"
											runat="server"><font color="red">*</font></TD>
								</TR>
								<TR>
									<TD>Account
									</TD>
									<TD><SELECT id="lstDocReqAccntType" style="WIDTH: 190px" onchange="populatelstSaveAccntType()"
											name="Select1" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD>Account Type&nbsp;</TD>
									<TD><SELECT class="Listbox" id="lstSaveAccntType" style="WIDTH: 190px" tabIndex="0" onchange="lstSaveAccntType_onchange()"
											name="lstSaveAccntType" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD>Account Sub Type&nbsp;</TD>
									<TD><SELECT id="lstSaveAcctSubType" style="WIDTH: 190px" tabIndex="0" name="lstSaveAcctSubType"
											runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD>Mandatory&nbsp;</TD>
									<TD><INPUT id="chkMandatory" type="checkbox" name="chkMandatory" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD><INPUT class="inputButton" id="cmdDocReqSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return cmdDocReqSave_Onclick();" type="submit" value="Save" name="cmdDocReqSave"
											runat="server"></TD>
								</TR>
							</TABLE>
						</TD>
						<TD vAlign="top" align="left" width="50%">
							<table>
								<tr>
									<td>Client Type</td>
									<td>
										<SELECT id="lstDocReqSearchAcctType" style="WIDTH: 144px" onchange="populatelstAccntType()"
											name="lstDocReqSearchAcctType" runat="server">
											<OPTION selected></OPTION>
										</SELECT>&nbsp; &nbsp;&nbsp; &nbsp;<INPUT class="inputButton" id="cmdDocReqSearch" style="WIDTH: 80px; HEIGHT: 20px" accessKey="E"
											type="button" value="Search" name="Button2" runat="server"></td>
								</tr>
								<tr>
									<td>Account Type</td>
									<td>
										<SELECT class="Listbox" id="lstAccntType" style="WIDTH: 144px" tabIndex="0" onchange="lstAccntType_onchange()"
											name="lstAccntType" runat="server">
										</SELECT></td>
								<tr>
									<td>Acct Sub Type</td>
									<td>
										<SELECT id="lstAcctSubType" style="WIDTH: 144px" tabIndex="0" onchange="lstAcctSubTypeOnchange()"
											name="lstAcctSubType" runat="server">
										</SELECT></td>
								</tr>
							</table>
							<br>
							<TABLE id="pnlDocReqSearch" style="BORDER-RIGHT: #000000 1px solid; BORDER-TOP: #000000 1px solid; BORDER-LEFT: #000000 1px solid; BORDER-BOTTOM: #000000 1px solid"
								cellSpacing="0" cellPadding="0" width="90%" border="0">
								<TR>
									<TD><INPUT class="inputButton" id="cmdDocReqFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="[" type="button" value="<<" name="cmdDocReqFirst" runat="server">&nbsp;
										<INPUT class="inputButton" id="cmdDocReqPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="<" type="button" value="<" name="Button11" runat="server">&nbsp;
										<asp:label id="lblDocReqPageDetails" runat="server"></asp:label><INPUT class="inputButton" id="cmdDocReqNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey=">" type="button" value=">" name="Button12" runat="server">&nbsp; <INPUT class="inputButton" id="cmdDocReqLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
											accessKey="]" type="button" value=">>" name="Button12" runat="server">
										<asp:label id="lblDocReqLastPage" runat="server"></asp:label><BR>
										<asp:xml id="XMLDocReq" runat="server" TransformSource="css/XMLDocReq.xslt" EnableViewState="False"></asp:xml></TD>
								</TR>
							</TABLE>
							<P></P>
						</TD>
					</TR>
				</TABLE>
				<TABLE id="tabContent" cellSpacing="1" cellPadding="1" width="100%" border="0" name="tabContent">
					<TR>
						<TD style="WIDTH: 445px" vAlign="top">
							<TABLE id="pnlAddModifyMktType" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="1" cellPadding="1" width="100%" border="0">
								<TR>
									<TD>Exchange&nbsp;ID</TD>
									<TD><SELECT id="lstCCID" style="WIDTH: 352px" name="lstCCID" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD>Market Type Code</TD>
									<TD><INPUT class="inputText" onkeypress="eventHandler('NUMBER')" id="txtMkType" style="WIDTH: 98px; HEIGHT: 20px"
											type="text" maxLength="4" size="11" name="txtMkType" runat="server"></TD>
								</TR>
								<TR>
									<TD>Description</TD>
									<TD><INPUT class="inputText" id="txtDesc" style="WIDTH: 190px; HEIGHT: 20px" type="text" maxLength="24"
											name="txtDesc" runat="server"></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD></TD>
								</TR>
								<TR>
									<TD align="right" colSpan="2"><INPUT class="inputButton" id="cmdNew" style="WIDTH: 80px; HEIGHT: 20px" accessKey="N"
											onclick="cmdNew_OnClick()" type="button" value="New" name="Button7">&nbsp; <INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="S"
											onclick="return cmdSave_OnClick();" type="submit" value="Save" name="cmdSave" runat="server">&nbsp;
										<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" accessKey="U"
											onclick="return cmdSave_OnClick();" type="submit" value="Update" name="cmdUpdate" runat="server">&nbsp;<INPUT class="inputbutton" id="CmdCMBPCache" style="WIDTH: 85px; HEIGHT: 20px" type="submit"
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
										Market Types&nbsp;<INPUT id="hdnCCID" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnCCID"
											runat="server"><INPUT id="hdnMktType" style="WIDTH: 11px; HEIGHT: 19px" type="hidden" size="1" name="hdnMktType"
											runat="server"></TD>
								</TR>
								<TR>
									<TD>Exchange&nbsp;ID
									</TD>
									<TD><SELECT id="lstViewCCID" style="WIDTH: 396px" name="lstCcInfo" runat="server"></SELECT></TD>
								</TR>
								<TR>
									<TD></TD>
									<TD align="right"><asp:button id="cmdSearch" accessKey="E" CssClass="inputbutton" Height="20px" runat="server"
											Width="67px" Text="Search"></asp:button></TD>
								</TR>
								<TR>
									<TD colSpan="2">
										<DIV style="OVERFLOW: auto; HEIGHT: 250px">
											<asp:xml id="XmlMkMst" runat="server" TransformSource="css/MarketTypeMngr.xslt"></asp:xml></DIV>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
	</body>
</HTML>

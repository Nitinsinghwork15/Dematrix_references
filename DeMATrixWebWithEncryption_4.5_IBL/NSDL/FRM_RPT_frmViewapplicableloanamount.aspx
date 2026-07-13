<%@ Page language="c#" Codebehind="FRM_RPT_frmViewapplicableloanamount.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_frmViewapplicableloanamount" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_frmViewapplicableloanamount</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="Scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		var accntType = ""; 
		var accntSubType = "";
		
		function onLoad()
		{
			InitializeMenuArea();
			var genericMask  = ",.[]!@#$%^&*_\\'{}<>?+=|-/\"";
			document.getElementById("txtHoldDate").onkeydown =new Function("date_onkeydown();");    
			
			document.getElementById("txtPAN").onkeypress = new Function ("eventHandler('PAN','')") ;	
			document.getElementById("txtISIN").onkeypress = new Function ("eventHandler('ISIN','')") ;	
			document.getElementById("txtFromClientId").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			document.getElementById("txtClientName").onkeypress = new Function ("eventHandler('STRING','"+genericMask +"')") ;	
			document.getElementById("txtToClientId").onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			
			populatelstAccntType();
		}
		
		function cmdClear_onClick()
		{
			
			document.getElementById("txtFromClientId").value="";
			document.getElementById("txtToClientId").value=""; 
			document.getElementById("txtPAN").value=""; 
			document.getElementById("txtClientName").value=""; 
			document.getElementById("txtISIN").value=""; 
			document.getElementById("txtISINShortName").value=""; 
			
			if (document.getElementById("lstAccntType") != null)	
			{
				document.getElementById("lstAccntType").selectedIndex = 0  ;	
			}
			if (document.getElementById("lstAcctSubType") != null)	
			{
				document.getElementById("lstAcctSubType").selectedIndex = 0  ;	
			}
			document.getElementById("txtHoldDate").value="dd/mm/yyyy";
			
			document.getElementById("optClientsAll").checked=true;
			document.getElementById("optSummary").checked=true;
			document.getElementById("optSummary").focus();
			
			
			enableGroupID();
			
		}
		function enableGroupID()
		{
			var sReportFor;
			
			sReportFor = document.getElementById("optClientsGrouped");
			sGroupCmd = document.getElementById("cmdGroupIdSearch");
			sGroup = document.getElementById("txtGroupId");
			if (sReportFor.checked == true)
			{
				sGroup.readOnly = false;
				sGroupCmd.disabled=false;
				document.getElementById("txtFromClientId").readOnly= true;
				document.getElementById("txtToClientId").readOnly= true;
				document.getElementById("txtFromClientId").value= "";
				document.getElementById("txtToClientId").value= "";
				document.getElementById("cmdFromSearchClient").disabled= true;
				document.getElementById("cmdToSearchClient").disabled= true;
				
			}
			else
			{
				sGroup.readOnly = true;
				sGroupCmd.disabled=true;
				sGroup.value = "";
				document.getElementById("txtFromClientId").readOnly= false;
				document.getElementById("txtToClientId").readOnly= false;
				document.getElementById("cmdFromSearchClient").disabled= false;
				document.getElementById("cmdToSearchClient").disabled= false;
				
			}
				
		}
			function cmdGroupIdSearch_onclick()
		{
			var oArg = null;
			var retVal = window.showModalDialog("FrameGroupHelpList.htm",oArg);			
			if (retVal != null)
			{						
				document.all("txtGroupId").value = retVal.GroupId;		
			}
		}
		
		function cmdSearchClient_OnClick(Dest,Type)
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null && Dest == "FROM")
			{
				document.all("txtFromClientId").value=retVal.ClientId;
				document.all("txtToClientId").value=retVal.ClientId;
			}
			else if (retVal != null && Dest == "TO")
				document.all("txtToClientId").value=retVal.ClientId;
			return;
		}
		
		function Validation()
		{
		  var strMsg="";
		  var Flag=false;
		  if(document.getElementById("optClientsGrouped").checked==false)
		  {
			if(document.getElementById("txtFromClientId").value=="")
			{
					strMsg+="Please Enter From Client Id. \n";
					Flag=true;		  
  			}
  			else
  			{  			
  				if(document.getElementById("txtFromClientId").value.length <8)
  				{
  				alert("Invalid From Client Id");
  				return false;
  				}
  			}
  			
  			
  			if(document.getElementById("txtToClientId").value=="")
			{
					strMsg+="Please Enter To Client Id. \n";
					Flag=true;		  
  			}
  			else
  			{
  				if(document.getElementById("txtToClientId").value.length <8)
  				{
  				alert("Invalid To Client Id");
  				return false;
  				}
  			}
  			
  			if (trim(document.all("txtFromClientId").value) != "" && trim(document.all("txtToClientId").value) != "")
  			{
  			    var ClientIdFrom = parseInt(trim(document.all("txtFromClientId").value));
  			    var ClientIdTo = parseInt(trim(document.all("txtToClientId").value));
				
  			    if(ClientIdFrom > ClientIdTo)
  			    {
  			        alert("Client Id From cannot be greater than Client To");
  			        return false;
  			    }
				 
  			}
  			
  		  }
  		  if(document.getElementById("txtHoldDate").value=="dd/mm/yyyy")
		  {
				strMsg+="Please Enter Hold Date. \n";
				Flag=true;		  
  		  }
  		  if(Flag)
  		  {
  		    alert(strMsg);
  		    return false;
  		  }
  		  onView();
		}
		
		function onView()
		{
		   var xml1="";
		   var ExpType="";
		   
		   var FromClientId=null
		   if(document.getElementById("txtFromClientId").value!="")
		   {
				FromClientId=document.getElementById("txtFromClientId").value;
		   }
		   var ToClientId=null;
		   if(document.getElementById("txtToClientId").value!="")		   		   
		   {ToClientId=document.getElementById("txtToClientId").value;}
		   var HoldDate=null;
		   if(document.getElementById("txtHoldDate").value!="dd/mm/yyyy")
		   {
				HoldDate=document.getElementById("txtHoldDate").value;	   
		   }
		   var ClientName=null;
		   if(document.getElementById("txtClientName").value!="")
		   {
		    ClientName=document.getElementById("txtClientName").value;
		   }
		   var PAN=null;
		   if(document.getElementById("txtPAN").value!="")
		   {
					PAN=document.getElementById("txtPAN").value;
		   }
		   var GroupClient=null;
		   if(document.getElementById("optClientsAll").checked==true)
		   {
		     GroupClient="A";
		   }
		   if(document.getElementById("optClientsGrouped").checked==true)
		   {
		     GroupClient="G";
		   }
		   if(document.getElementById("optClientsNonGrouped").checked==true)
		   {
		     GroupClient="N";
		   } 
		  var GroupId=-1;
		  if(document.getElementById("txtGroupId").value!="")
		  {
			 GroupId=document.getElementById("txtGroupId").value;	  
		  }
		  var AccType=null;
		  var AccSubType=null; 
		  if(document.getElementById("lstAccntType").value!=-1)
		  {
				 AccType=document.getElementById("lstAccntType").value;
		  }
		  
		  if(document.getElementById("lstAcctSubType").value!=-1)
		  {
				AccSubType=document.getElementById("lstAcctSubType").value;
		  }		  
		   
		  var RptType="S";
		  var RPTName="PRC_CalculateISINWiseLoanAmountForClient_Summary.rpt";
		  if(document.getElementById("optSummary").checked==true)
		  {
		    RptType="S";
		    RPTName="PRC_CalculateISINWiseLoanAmountForClient_Summary.rpt";
		  }   
		  if(document.getElementById("optDetail").checked==true)
		  {
		    RptType="D";
		    RPTName="RPT_CalculateISINWiseLoanAmountForClient.rpt";
		  }
		  var ISIN=null;
		  if(document.getElementById("txtISIN").value!="")
		  {
			ISIN=document.getElementById("txtISIN").value;
		  }	
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"PDF\"" ;			
			xml1 += " RPTNAME=\""+ RPTName +"\">";	
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@HOLD_DATE\" VALUE=\"" + HoldDate + "\" TYPE=\"DATETIME\" SIZE=\"20\" />";
			xml1 += "<PARAM NAME=\"@FROM_CLIENT\" VALUE=\"" + FromClientId + "\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@TO_CLIENT\" VALUE=\"" + ToClientId + "\" TYPE=\"INT\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ClientName\" VALUE=\"" + ClientName + "\" TYPE=\"STRING\" SIZE=\"255\" />";
			xml1 += "<PARAM NAME=\"@PAN_NO\" VALUE=\"" + PAN + "\" TYPE=\"STRING\" SIZE=\"10\" />";			
			xml1 += "<PARAM NAME=\"@ISIN\" VALUE=\""+ ISIN +"\" TYPE=\"STRING\" SIZE=\"12\" />";			
			xml1 += "<PARAM NAME=\"@ACCT_TYPE\" VALUE=\""+ AccType +"\" TYPE=\"INT\" SIZE=\"10\" />";
			xml1 += "<PARAM NAME=\"@ACCT_SUBTYPE\" VALUE=\""+ AccSubType +"\" TYPE=\"INT\" SIZE=\"5\" />";			
			xml1 += "<PARAM NAME=\"@GroupClient\" VALUE=\""+ GroupClient +"\" TYPE=\"STRING\" SIZE=\"2\" />";			
			xml1 += "<PARAM NAME=\"@GroupID\" VALUE=\""+ GroupId +"\" TYPE=\"INT\" SIZE=\"5\" />";
			xml1 += "<PARAM NAME=\"@Mode\" VALUE=\""+ RptType +"\" TYPE=\"STRING\" SIZE=\"5\" />";
			
			xml1 += "</PARAMETERS>";			
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			document.getElementById("Rptxml").value = escape(xml1);			
		}
		
		function populatelstAccntType()
		{			
		
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml))
			{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				var OptionSizelstAccntType = document.getElementById("lstAccntType").options.length-1 ;
				// remove all items 
				for (var i= OptionSizelstAccntType; i>=0; i--)		  
				document.getElementById("lstAccntType").remove(i);	
				
				var nodes = objTypesXMLDOM.getElementsByTagName("beneficiary_type_master");						
				for(var i=0 ; i < nodes.length ; i++)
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
				lstAccntType_onchange();
			}		 
		}		
		
		function lstAccntType_onchange()
		{		
			document.all("hdnAcType").value = document.all("lstAccntType").value  ;
			var lstElement = document.getElementById("lstAccntType")
			var selectedItem = lstElement.value;			
			//alert("Acct Type:"+selectedItem);
			//alert(document.all("hdnAcType").value );
			var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");	
			var OptionSize = document.getElementById("lstAcctSubType").options.length-1 ;
			// remove all items 
			for (var i= OptionSize; i>=0; i--)		  
			document.getElementById("lstAcctSubType").remove(i);			
			
			if(!objTypesXMLDOM.loadXML(XMLAccntTypesDetails.xml ))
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
			if (nodes.item(i).childNodes.item(0).text == selectedItem )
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
			lstAcctSubType_onchange();			
			return true
		}
		
		function lstAcctSubType_onchange()
		{
			//alert(document.all("lstAcctSubType").value);
			document.all("HdnAcctSubType").value = document.all("lstAcctSubType").value ;
			//alert(document.all("HdnAcctSubType").value);
		}
		
		 function ClearISINDetails()
				{
						document.getElementById("txtISINShortName").value="";
				}
	   
	   function cmdSearchISIN_onclick()
		{
			var oArg = new Object();	
			oArg.AcctType = 'ACTIVE';
			var retVal = window.showModalDialog("FrameISINHelpList.htm",oArg); 
			if (retVal != null)
			{ 
					document.getElementById("txtISIN").value = retVal.Isin;
					document.getElementById("txtISINShortName").value 
					= retVal.CompanyName + "[" + retVal.IsinShortName+"]";						  
			} 			
		}
		</script>
</HEAD>
	<body onload="onLoad();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 95%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
				
				<asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">View Applicable Loan Amount</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="Hidden1"
				runat="server">
				<br>
				<asp:label id="lblMessage" runat="server" Font-Bold="True" Font-Size="10" Width="80%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<div style="WIDTH: 70%; FLOAT: left">
						<fieldset>
							<table width="100%">
								<tr>
									<td style="WIDTH: 129px; HEIGHT: 20px">&nbsp;Report Type
									</td>
									<td colspan="4">
										<input id="optSummary" type="radio" value="S" tabindex=1 checked runat="server" name="optRptType">
										Summary <input id="optDetail" type="radio" tabindex=2 value="D" runat="server" name="optRptType">
										Detail
									</td>
								</tr>
								<tr style="display:none;">
									<TD style="WIDTH: 129px; HEIGHT: 20px">&nbsp;Report For</TD>
									<TD style=" HEIGHT: 20px" colSpan="4"><INPUT id="optClientsAll" tabindex=3 onclick="enableGroupID();" type="radio" CHECKED value="optClientsAll"
											name="optClients" runat="server">All <INPUT id="optClientsGrouped" tabindex=4 onclick="enableGroupID();" type="radio" value="optClientsGrouped"
											name="optClients" runat="server">&nbsp;Grouped <INPUT id="optClientsNonGrouped" tabindex=5 onclick="enableGroupID();" type="radio" value="optClientsNonGrouped"
											name="optClients" runat="server">&nbsp;Non 
										Group&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Group 
										&nbsp;ID <INPUT class="inputtext" id="txtGroupId" tabindex=6 style="WIDTH: 76px; HEIGHT: 20px" readOnly maxLength="7"
											size="7" name="txtGroupId" runat="server">&nbsp;<INPUT class="InputButton" id="cmdGroupIdSearch" style="WIDTH: 20px; HEIGHT: 20px" disabled onclick="cmdGroupIdSearch_onclick();" tabindex=7 type="button" value="..." name="cmdGroupIdSearch" runat="server"></TD>
								</tr>
								<tr>
									<TD style="WIDTH: 129px; HEIGHT: 20px">&nbsp;Holding Date&nbsp;</TD>
									<TD style="HEIGHT: 20px" colspan="4"><INPUT class="inputtext" tabindex=8 id="txtHoldDate" style="WIDTH: 78px; HEIGHT: 20px" maxLength="10"
											size="7" value="dd/mm/yyyy" name="txtHoldDate" runat="server">&nbsp;<font color="red">*</font>
										&nbsp;&nbsp;&nbsp;ISIN <input class="inputtext" tabindex=9 id="txtISIN" style="HEIGHT: 20px"  maxLength="12"
											onchange="ClearISINDetails(); GET_DECRIPTION_FOR_CODE('DEMAT','ISIN',this.value,'txtISINShortName,');" size="14"
											name="txtISIN" runat="server">&nbsp;<BUTTON class="InputButton" tabindex=10 id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_onclick()"
											 name="cmd" runat="server" value="...">...</BUTTON>
										<input class="inputtext" id="txtISINShortName" style="HEIGHT: 20px" readOnly maxLength="140" size="26" name="txtISINShortName" runat="server">
									</TD>
								</tr>
								<TR>
									<TD style=" HEIGHT: 17px">&nbsp;From&nbsp;Client&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
									<TD style=" HEIGHT: 17px" colspan="4"><INPUT class="InputText" id="txtFromClientId" tabindex=11 style="WIDTH: 77px; HEIGHT: 20px" maxLength="8"
											onchange="CopyTo(this.value,'txtToClientId');" size="7" name="txtFromClientId" runat="server">&nbsp;
										<INPUT class="InputButton" id="cmdFromSearchClient" tabindex=12 style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('FROM');"
											type="button" value="..." name="Button1"><font color="red">*</font>&nbsp;&nbsp; To&nbsp;<INPUT class="InputText" tabindex=13 id="txtToClientId" style="WIDTH: 71px; HEIGHT: 20px" maxLength="8"
											name="txtToClientId" runat="server"> <INPUT class="InputButton" id="cmdToSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('TO');"
											type="button" value="..." name="Button2" tabindex=14><font color="red">*</font></TD>
								</TR>
								<tr>
									<td>&nbsp;Client Name</td>
									<td><input maxlength="255" size="30" tabindex=15 id="txtClientName" class="inputtext" name="txtClientName"
											runat="server"></td>
									<TD style=" HEIGHT: 17px" colspan="2">PAN <INPUT tabindex=16 class="InputText" id="txtPAN" style="WIDTH: 96px; HEIGHT: 20px" maxLength="10" size="10"
											name="txtPAN" runat="server">
									</TD>
								</tr>
								<TR>
									<TD style="WIDTH: 129px; HEIGHT: 17px">&nbsp;Type &amp; Sub Type</TD>
									<TD style=" HEIGHT: 17px" colSpan="3"><SELECT id="lstAccntType" tabindex=17 style="WIDTH: 124px"  onchange="lstAccntType_onchange()"
											name="lstAccntType" runat="server">
											<OPTION selected></OPTION>
										</SELECT><SELECT id="lstAcctSubType" style="WIDTH: 252px"  tabIndex=18 onchange="lstAcctSubType_onchange()"
											name="lstAcctSubType" runat="server">
											<OPTION selected></OPTION>
										</SELECT></TD>
								</TR>
								<TR>
									<td colspan="5" align="right">
										<input type="checkbox" id="chkExcelPDF" name="chlExcelPD" tabIndex=19 runat="server" ><label for="chkExcelPDF">Excel 
											Export</label> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <INPUT class="InputButton" id="cmdView" style="WIDTH: 80px; HEIGHT: 20px" accessKey="V"
											onclick="return Validation();" type="submit" value="View Report" name="cmdView" runat="server" tabIndex=20>
										<INPUT class="INputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accesskey="C"
											onclick="cmdClear_onClick()" type="button" value="Clear" name="cmdClear" runat="server" tabIndex=21>
									</td>
								</TR>
								<tr>
									<td colspan="5">
										<INPUT id="HdnAcctSubType" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctSubType"
											runat="server"><INPUT id="hdnAcType" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcType"
											runat="server"><INPUT id="HdnAcctTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="HdnAcctTypeValue"
											runat="server"><INPUT id="HdnAcctSubTypeValue" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1"
											name="HdnAcctSubTypeValue" runat="server"> <input type="hidden" runat="server" id="Rptxml">
									</td>
								</tr>
							</table>
						</fieldset>
					</div>
				</div>
			</form>
		</DIV>
	</body>
</HTML>

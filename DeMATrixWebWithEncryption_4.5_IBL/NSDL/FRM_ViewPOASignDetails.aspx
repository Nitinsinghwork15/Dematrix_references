<%@ Page language="c#" Codebehind="FRM_ViewPOASignDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_ViewPOASignDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>POA Details</title>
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
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="Javascript">

	function body_onload()
	{
		document.all("TotalSignatories").style.display="NONE";
		document.all("MinSignatories").style.display="NONE";
		document.all("MappingDetails").style.display="NONE";
	}
	function getSign(AuthSigId)
	{
		try
		{
		var BranchCode = "000000";
		//BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
		//alert( window.parent.frames("Header"))
		var sClientId=document.all("hdnClientId").value;
		var sPOASigId=AuthSigId;
		//if(showSignatureToBranch(BranchCode)) 
		//{
			if(sClientId==0)
			{
				document.all("SignatureFrame").style.display = "none";
				document.all("SignatureHead").style.display = "none";
			}
			else
			{
				
				//if(document.all("divErrors").style.display == "none")
				
					getPOASignatureMPOA('',sPOASigId,sClientId);
					
			}
		//}
		//else
		//{
		//	document.all("SignatureFrame").style.display = "none";
		//	document.all("SignatureHead").style.display = "none";
		//}
		}
		catch(e)
		{}
	}
	
	/// Get POA Signature
	function getPOASignatureMPOA(AcctId,POAId,ClientId)
	{
		try{
			if(AcctId=='' && ClientId=='')
			{
				alert('Either account id or Client id is missing');
				return ;
			}	
			if(ClientId !=  "" )			
				document.all("frmPOASignature").src="../NSDL/ViewSignature.aspx?reqId=GET&SIGTYPE=HOLDERPOA&TYPE=TIFF&ACCT_ID="+AcctId +"&POAId="+ POAId+"&ClientId=" + ClientId;	
			}
			catch(e){
			alert('Error in getPOASignatureMPOA: '+ e)}
	}	
	
	function addhandlers(f)
	{
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			
			if (e.name == "txtFromPOAID" 
					|| e.name == "txtToPOAID"  
					)
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			else if (e.name == "txtFromDate"
					|| e.name == "txtToDate"
			) 
			{   
				e.onkeydown = new Function("date_onkeydown();");
			}  
			else if(e.name == "txtPOAName")
			{
				e.onkeypress = new Function ("eventHandler('STRING','')") ;	
			} 
				     
		}		      
		
			return true ; 
	}

	
    
	function getSignatoryLinkings(POA_ID)
	{
	
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "FRM_ViewPOASignDetails.aspx?MODE=GETSIGNATORYDETAILS&POA_ID=" + POA_ID ;  
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		
		objHTTP.onreadystatechange=function()
		{
		if(objHTTP.readyState==4)
			{
				var szReply = objHTTP.ResponseText;		
				
				if (!objXmlDom.loadXML(szReply))
				{
					var sErr = "Response String is not valid" ;
					alert(sErr);		
					return null;
				}
				
				RenderXslt(szReply,"css/ViewSignatoryDetails.xslt","ShowXslt")
			}
		}
 

		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		if (objHTTP.status != 200)
		{
			//failure
			szReply = "";
			alert("Error in Processing Request. Status Code " + objHTTP.status);
			return null;
		}

		

		
		
	}
	
		</script>
	</HEAD>
	<body language="javascript" onload="body_onload();addhandlers(document.all);InitializeMenuArea();">
		<DIV style="Z-INDEX: 1; POSITION: absolute; WIDTH: 91.31%; HEIGHT: 681px; VISIBILITY: visible; TOP: 10px; LEFT: 40px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD style="WIDTH: 761px; HEIGHT: 16px" align="left"><asp:label id="lblTitle" runat="server" ForeColor="Blue" Width="413px" Font-Bold="True" Font-Size="X-Small"
								CssClass="&#13;&#10;&#9;&#9;&#9;&#9;&#9;&#9;Title"> POA Details</asp:label></TD>
					</TR>
					<TR>
						<td>
							<table>
								<tr>
									<td>
										<TABLE style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; HEIGHT: 136px; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
											cellSpacing="0" cellPadding="0" border="1">
											<TR>
												<TD vAlign="top" align="left" colSpan="4"><asp:label id="lblMessage" runat="server" ForeColor="Red" Width="330px">Label</asp:label>
													<DIV id="divResult" style="WIDTH: 100%; HEIGHT: 120px; OVERFLOW: auto"><asp:xml id="XMlViewPOAMaster" runat="server" TransformSource="css/ViewCLIPOAMaster.xslt"></asp:xml>&nbsp;
													</DIV>
													&nbsp;
												</TD>
											</TR>
										</TABLE>
										<div id="dvPOADetails" runat="server">
											<table style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid"
												borderColor="aliceblue">
												<TR>
													<TD style="WIDTH: 100px">POA ID</TD>
													<TD style="WIDTH: 379px"><INPUT class="InputText" id="txtPOAID" style="WIDTH: 64px; HEIGHT: 20px" readOnly maxLength="8"
															size="5" name="txtPOAID" runat="server"> &nbsp;<STRONG>Type :</STRONG> &nbsp;
														<STRONG><span id="spnPOAType"></span>&nbsp;</STRONG>
													</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 100px">Name</TD>
													<TD style="WIDTH: 379px"><INPUT class="InputText" id="txtPOAVName" style="WIDTH: 295px; HEIGHT: 20px" readOnly maxLength="8"
															size="43" name="txtPOAVName" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 100px; HEIGHT: 17px">Short Name</TD>
													<TD style="WIDTH: 379px; HEIGHT: 17px"><INPUT class="InputText" id="txtPOAShrtName" style="WIDTH: 295px; HEIGHT: 20px" readOnly
															maxLength="8" size="44" name="txtPOAShrtName" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 100px">Description</TD>
													<TD style="WIDTH: 379px"><INPUT class="InputText" id="txtPOADesc" style="WIDTH: 295px; HEIGHT: 20px" readOnly maxLength="8"
															size="44" name="txtPOADesc" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 100px">Activation Date</TD>
													<TD style="WIDTH: 379px"><INPUT class="inputtext" id="txtActivationDate" style="WIDTH: 78px; HEIGHT: 20px" readOnly
															maxLength="10" size="7" value="dd/mm/yyyy" name="txtActivationDate" runat="server">&nbsp;Closure 
														Date <INPUT class="inputtext" id="txtClosureSuspensionDate" style="WIDTH: 78px; HEIGHT: 20px"
															readOnly maxLength="10" size="7" value="dd/mm/yyyy" name="txtClosureSuspensionDate" runat="server"></TD>
												</TR>
												<TR>
													<TD style="WIDTH: 100px">Remarks</TD>
													<TD style="WIDTH: 379px"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 208px; HEIGHT: 20px" readOnly maxLength="8"
															size="29" name="txtRemarks" runat="server">&nbsp;</TD>
												</TR>
												<TR>
													<TD style="WIDTH: 100px; HEIGHT: 16px">Status
													</TD>
													<TD style="WIDTH: 379px; HEIGHT: 16px"><INPUT class="InputText" id="txtPOAStatus" style="WIDTH: 120px; HEIGHT: 20px" readOnly
															maxLength="8" size="14" name="txtPOAStatus" runat="server"> <STRONG><span id="spnSignatureType">
																Signature Type : </span></STRONG>
													</TD>
												</TR>
												<TR id="TotalSignatories">
													<TD style="WIDTH: 100px; HEIGHT: 23px">Total Signatories</TD>
													<TD style="WIDTH: 379px; HEIGHT: 23px"><INPUT class="InputText" id="txtTotalSignatories" style="WIDTH: 44px; HEIGHT: 20px" readOnly
															maxLength="8" size="8" name="txtTotalSignatories" runat="server">
													</TD>
												</TR>
												<tr id="MinSignatories">
													<TD style="WIDTH: 100px; HEIGHT: 23px">Minimum No Of</TD>
													<TD style="WIDTH: 379px; HEIGHT: 23px"><INPUT class="InputText" id="txtMinNoOfSignatories" style="WIDTH: 44px; HEIGHT: 20px" readOnly
															maxLength="8" size="8" name="txtMinNoOfSignatories" runat="server"> Authorised 
														Signatories required for Signing
													</TD>
												</tr>
											</table>
										</div>
									</td>
									<td vAlign="top" align="left">
										<div id="dvPOASign" runat="server">
											<table style="WIDTH: 355px; HEIGHT: 237px" width="355">
												<TR id="SignatureHead">
													<!--<TD align="left" width="50%" colSpan="2"><b>Client Signature</b></TD>-->
													<TD align="left" width="50%" colSpan="2"><b>POA Signature</b></TD>
												</TR>
												<TR id="SignatureFrame">
													<!--<TD align="left" width="50%" colSpan="2"><IFRAME id="frmClientSignature" style="WIDTH: 100%; HEIGHT: 220px; BACKGROUND-COLOR: transparent"></IFRAME>
							</TD>-->
													<TD vAlign="top" align="left" width="30%" colSpan="2"><IFRAME id="frmPOASignature" style="WIDTH: 363px; HEIGHT: 218px"></IFRAME>
													</TD>
												</TR>
											</table>
										</div>
										<INPUT id="hdnClientId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientId"
											runat="server"></td>
								</tr>
								<TR id="MappingDetails">
									<TD colSpan="2"><strong>Mapping Details</strong></TD>
								</TR>
								<TR>
									<TD vAlign="top" colSpan="2">
										<TABLE style="WIDTH: 100%;">
											<TR>
												<TD style="WIDTH: 100%" align="right" colSpan="4">
													<DIV id="ShowXslt" style="WIDTH: 97.76%; OVERFLOW: auto"></DIV>
												</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</table>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

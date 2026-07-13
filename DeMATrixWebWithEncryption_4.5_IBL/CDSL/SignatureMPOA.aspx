<%@ Page language="c#" Codebehind="SignatureMPOA.aspx.cs" AutoEventWireup="false" Inherits="CDSL.scanner.SignatureMPOA" %>
<HTML>
	<HEAD>
		<title>New Page 1</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<meta http-equiv="Content-Type" content="text/html; charset=windows-1252">
		<meta content="Microsoft FrontPage 4.0" name="GENERATOR">
		<meta content="FrontPage.Editor.Document" name="ProgId">
		<script>
	
	function body_Onload()
	{
		var iImageNo1	= document.all("hdnSignatureNo").value;
		var AcctId1		= document.all("hdnAcctId").value;
		var ClientId1   = document.all("hdnClient").value;
		var SigType1    = document.all("hdnSignatureType").value;
		document.all("hdnMappedPOAId").value = document.all("lstPOANumber").value;
				
		document.all("rowlstPOA").style.display = "none";	   
		
		document.all("divClientId").innerHTML = ClientId1 + " (" + document.all("hdnClientName").value + ")";
			
		var POAAccountId = document.getElementById("hdnMappedPOAId").value;
		var ArrPOADetails = POAAccountId.split('~');
				
		var POAAcctID1 =ArrPOADetails[0];
		var TotalNoOfSig = ArrPOADetails[1];
		var POAID = ArrPOADetails[2];
		
		if(SigType1 =="POA")
		{
			document.all("rowlstPOA").style.display = "inline";
			document.all("ClientIdRow").style.display = "none";			
			getPOASignatureMPOA(POAAcctID1,POAID,iImageNo1);
			lstPOANumber_OnClick();
		}
		else if(SigType1 =="CLIENT")
		{
			document.all("rowlstPOA").style.display = "none";
			getClientSignatureMPOA(AcctId1,ClientId1,iImageNo1);
		}
	}
	function getClientSignatureMPOA(AcctId,ClientId,SignatureNo)
	{			
		if(AcctId=='' && ClientId=='')
		{		
			return ;
		}	
		
		document.all("rowlstPOA").style.display = "none";	
		document.all("rowlstPOA").style.display = "none";		
			
		document.all("divClientId").innerHTML = ClientId + " (" + document.all("hdnClientName").value + ")";	
			
		if(AcctId !=0)								
			document.all("frmClientSignatureMPOA").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId+"&IMAGE_NO= "+SignatureNo;
		
	}
	function getPOASignatureMPOA(AcctId,ClientId,SignatureNo)
	{
		if(AcctId=='' && ClientId=='')
		{
			alert('Either account id or client id is missing');
			return ;
		}	
		if(AcctId !=0)			
			document.all("frmClientSignatureMPOA").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+SignatureNo;
	}	
	function lstPOANumber_OnClick()
	{			
		document.all("lstImageSrc").value = 1;
		var iImageNo = document.all("lstImageSrc").value;
		document.all("hdnMappedPOAId").value = document.all("lstPOANumber").value;
		
		var POAAccountId = document.getElementById("hdnMappedPOAId").value;
		var ArrPOADetails = POAAccountId.split('~');
				
		var AcctId =ArrPOADetails[0];
		var TotalNoOfSig = ArrPOADetails[1];
		var POAID = ArrPOADetails[2];
		if(AcctId !=0);			
			document.all("frmClientSignatureMPOA").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + POAID +"&IMAGE_NO= "+iImageNo;
		
		document.all("txtTotalNoSign").value = TotalNoOfSig;
	}
	function lstImageSrc_OnClick()
	{		
		var iImageNo = document.all("lstImageSrc").value;
		var AcctId   = document.all("hdnAcctId").value;		
		var ClientId = document.all("hdnClient").value;		
		var SigType  = document.all("hdnSignatureType").value;
	
		var POAAccountId = document.getElementById("hdnMappedPOAId").value;
		
		var ArrPOADetails = POAAccountId.split('~');
				
		var POAAcctID =ArrPOADetails[0];	
		var POAID = ArrPOADetails[2];
				
		if(SigType =="CLIENT")	
			document.all("frmClientSignatureMPOA").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId +"&IMAGE_NO= "+iImageNo;
		
		else if(SigType =="POA")
		{	
			if(POAAcctID !=0 );	
			document.all("frmClientSignatureMPOA").src="../CDSL/signature.aspx?reqId=GET&SIGTYPE=POA&TYPE=TIFF&ACCT_ID="+POAAcctID +"&ClientId=" + POAID +"&IMAGE_NO= "+iImageNo;
		}
	}
		</script>
	</HEAD>
	<body onload="body_Onload();">
		<table width="100%">
			<TR id="ClientIdRow">
				<TD align="left" colSpan="1">Client Id :</TD>
				<TD>
					<div id="divClientId"></div>
				</TD>
			</TR>
			<TR id="rowlstPOA">
				<TD align="left">Client POA's</TD>
				<TD align="left"><SELECT id="lstPOANumber" style="WIDTH: 285px" tabIndex="1" onchange="lstPOANumber_OnClick();"
						name="lstImageNoClient" runat="server">
						<option value="0" selected>-- Select POA --</option>
					</SELECT>
				</TD>
			</TR>
			<tr>
				<TD align="left">Signature No</TD>
				<td align="left"><SELECT id="lstImageSrc" style="WIDTH: 110px" tabIndex="1" onchange="lstImageSrc_OnClick();"
						name="lstImageSrc" runat="server">
						<OPTION value="1" selected>Signature 1</OPTION>
						<OPTION value="2">Signature 2</OPTION>
						<OPTION value="3">Signature 3</OPTION>
						<OPTION value="4">Signature 4</OPTION>
						<OPTION value="5">Signature 5</OPTION>
						<OPTION value="6">Signature 6</OPTION>
						<OPTION value="7">Signature 7</OPTION>
						<OPTION value="8">Signature 8</OPTION>
						<OPTION value="9">Signature 9</OPTION>
					</SELECT>Total No Of Signatures <input id="txtTotalNoSign" style="WIDTH: 40px" readOnly type="text" name="txtTotalNoSign"
						runat="server"> <INPUT id="hdnAcctId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctId"
						runat="server"> <INPUT id="hdnClient" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnClient"
						runat="server"> <INPUT id="hdnSignatureNo" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="1"
						name="hdnSignatureNo" runat="server"> <INPUT id="hdnSignatureType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="CLIENT"
						name="hdnSignatureType" runat="server"> <INPUT id="hdnMappedPOAId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnMappedPOAId"
						runat="server"> <INPUT id="hdnTotalPOASig" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnTotalPOASig"
						runat="server">
				</td>
			</tr>
			<TR>
				<TD align="left" colSpan="2"><iframe id="frmClientSignatureMPOA" style="WIDTH: 100%; HEIGHT: 291px"></iframe>
				</TD>
				<TD align="left"></TD>
			</TR>
			<tr id="rowClientSign">
				<td colSpan="2"><INPUT id="hdnClientName" style="WIDTH: 56px; HEIGHT: 19px" type="hidden" size="4" name="hdnAcctId"
						runat="server">
				</td>
			</tr>
		</table>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="SignatureMPOA.aspx.cs" AutoEventWireup="false" Inherits="NSDL.SignatureMPOA" %>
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
		<style>
		 table td{ padding:2px; width : 50%; }
		 .error{
			color: red;
		 }
		</style>
		<script>
	
	function body_Onload()
	{
	/// Get Values from Hidden Field.
	try{
			var AcctId1		= document.all("hdnAcctId").value;
			var ClientId1   = document.all("hdnClient").value;
			var SigType1    = document.all("hdnSignatureType").value;
			
			document.all("rowlstPOA").style.display = "none";
			document.all("rowSignatory").style.display = "none";	
			document.all("rowSignType").style.display = "none";	
			
			
			document.all("divClientId").innerHTML = ClientId1 + " (" + document.all("hdnClientName").value + ")";
								
			var POAAcctID1 = "";
			var POAID="";
			//alert(document.all("lstNoOfSignatories").value)
			if(document.all("lstNoOfSignatories").value =="")	
			{	
			POAID = document.all("lstNoOfSignatories").value;
			}
			else
			{
			POAID = document.all("lstPOANumber").value;
			}
			
		/// Get POA Signature	
			if(SigType1 =="POA")
			{			
				if(document.all("lstPOANumber").value != "")
					document.all("rowlstPOA").style.display = "inline";
				document.all("ClientIdRow").style.display = "none";	
				document.all("rowSignatory").style.display = "inline";	
				document.all("rowSignType").style.display = "inline";		
				getPOASignatureMPOA(POAAcctID1,POAID,ClientId1);
				lstNoOfSignatories_OnClick();
				
				
			}
		/// Get Client Signature.
			else if(SigType1 =="CLIENT")
			{			
				document.all("rowlstPOA").style.display = "none";
				document.all("rowSignatory").style.display = "none";
				getClientSignatureMPOA(AcctId1,ClientId1);
				
			}
		}
		catch(e)
		{
			alert('Error in body_Onload: '+ e)
		}
		
		try{
			if(SigType1 =="POA")
			{	
				document.all("td_TotalSignatory").innerText = "Total Signatories: " + document.all("lstPOANumber").all.item(document.all("lstPOANumber").selectedIndex).getAttribute("TOTAL_NO_OF_SIGNATORY");
				document.all("td_ActiveSignatory").innerText =  " Active Signatories : " + document.getElementById("lstNoOfSignatories").length;
				document.all("td_MinNoOfSignatory").innerText = "Min No Of Signatories: " + document.all("lstPOANumber").all.item(document.all("lstPOANumber").selectedIndex).getAttribute("MIN_NO_OF_SIGNATORY");
				document.all("td_OperationMode").innerText = "Mode of Operation: " + document.all("lstPOANumber").all.item(document.all("lstPOANumber").selectedIndex).getAttribute("MODE_OF_OPERATION");
				document.all("td_Remarks1").innerText =  "Remarks: ";
				document.all("td_Remarks").innerText =  document.all("lstPOANumber").all.item(document.all("lstPOANumber").selectedIndex).getAttribute("REMARKS");
			}
		}
		catch(e){}
	}
/// Get Client Signature.
	function getClientSignatureMPOA(AcctId,ClientId)
	{	
	try{		
		if(AcctId=='' && ClientId=='')
		{		
			return ;
		}			
		document.all("rowlstPOA").style.display = "none";	
						
		document.all("divClientId").innerHTML ="Client Id : " + ClientId + " (" + document.all("hdnClientName").value + ")";	
			
		if(AcctId !=0)								
			document.all("frmClientSignatureMPOA").src="ViewSignature.aspx?reqId=GET&SIGTYPE=CLIENT&TYPE=TIFF&ACCT_ID="+AcctId +"&ClientId=" + ClientId;			
		}
		catch(e){
			alert('Error in getClientSignatureMPOA: '+ e)}
		
	}
/// Get POA Signature
	function getPOASignatureMPOA(AcctId,POAId,ClientId)
	{
		try{
			if(AcctId=='' && ClientId=='')
			{
				alert('Either account id or POA id is missing');
				return ;
			}	
			if(ClientId !=  "" )	
			{	
				//alert( "ClientId : " + ClientId +"\n" + "POAId : " + POAId +"\n" + "ACCT_ID" + AcctId);
				if(document.all("optCorpPOA").checked) 
					document.all("frmClientSignatureMPOA").src="../NSDL/ViewSignature.aspx?reqId=GET&SIGTYPE=HOLDERPOA&TYPE=TIFF&ACCT_ID="+AcctId +"&POAId="+ POAId+"&ClientId=" + ClientId;	
				else
					document.all("frmClientSignatureMPOA").src="../NSDL/ViewSignature.aspx?reqId=GET&SIGTYPE=SIGNATORYMEMBER&TYPE=TIFF&ACCT_ID="+AcctId +"&POAId="+ POAId+"&ClientId=" + ClientId;	
				
			}
			
			}
			catch(e){
			alert('Error in getPOASignatureMPOA: '+ e)}
	}	
/// Get POA Signature on POA ID Changed
	function lstPOANumber_OnClick()
	{	
		/*try
		{				
			var POAId = document.all("lstPOANumber").value;	
			var AcctId = "";		
			var ClientId   = document.all("hdnClient").value;
			getPOASignatureMPOA(AcctId,POAId,ClientId);
		}
		catch(e){
			alert('Error in lstPOANumber_OnClick: '+ e)}*/
			//alert(document.all("lstPOANumber").value);
			//
//						    oClientPOAId.Attributes["TOTAL_NO_OF_SIGNATORY"] = dr[2].ToString();	
							//oClientPOAId.Attributes["MODE_OF_OPERATION"] = dr[3].ToString();	
			document.all("hdnSigPOAID").value=document.all("lstPOANumber").value;
	}
	
	function lstNoOfSignatories_OnClick()
	{	
		try
		{		
			var POAId="";		
			if(document.all("lstNoOfSignatories").value == "")
			{
				POAId = document.all("lstPOANumber").value;	
				document.all("rowSignatory").style.display = "none";
			}
			else
			{
				document.all("rowSignatory").style.display = "inline";
				POAId = document.all("lstNoOfSignatories").value;
				
			}
			var AcctId = "";		
			var ClientId   = document.all("hdnClient").value;
 			getPOASignatureMPOA(AcctId,POAId,ClientId);
		}
		catch(e){
			alert('Error in lstPOANumber_OnClick: '+ e)}
	}
            //Function added to disable right click function on signature IFrames
            function disableContextMenu() {
                window.frames["frmClientSignatureMPOA"].document.oncontextmenu = function () { return false; };
            }
		</script>
	</HEAD>
	<body onload="body_Onload();">
		<form id="SignatureMPOA" method="post" runat="server">
			<input type="hidden" name="__EVENTTARGET"> <input type="hidden" name="__EVENTARGUMENT">
			<table width="100%">
			<TR id="ErrorRow"> 
					<TD id="td_Error" align="left" colSpan="2" runat="server" class="error">
					</TD>
				</TR>
				<TR id="ClientIdRow">
					<TD align="left" colSpan="2">
						<div id="divClientId"></div>
					</TD>
				</TR>
				<TR id="rowSignType">
					<TD align="left">Type</TD>
					<TD align="left"><INPUT id="optCorpPOA" type="radio" CHECKED name="optGrpSignatoryType" runat="server" onclick="document.SignatureMPOA.submit();">&nbsp;POA
						<INPUT id="optCorpSignatory" type="radio" name="optGrpSignatoryType" runat="server" onclick="document.SignatureMPOA.submit();">&nbsp;Corporate 
						Signatory</TD>
				</TR>
				<TR id="rowlstPOA" runat="server">
					<TD align="left"><span id='spnPoaOrSignatory' runat="server">Mapped POA's</span></TD>
					<TD align="left"><SELECT id="lstPOANumber" style="WIDTH: 237px" tabIndex="1" onchange="lstPOANumber_OnClick();document.SignatureMPOA.__EVENTTARGET.value = 'lstPOANumber'; document.SignatureMPOA.__EVENTARGUMENT.value = ''; document.SignatureMPOA.submit();"
							name="lstImageNoClient" runat="server"></SELECT>
					</TD>
				</TR>
				<TR>
					<TD align="left" id="td_TotalSignatory" runat="server"></TD>
					<TD align="left" id="td_ActiveSignatory" runat="server"></TD>
				</TR>
				<TR>
					<TD align="left" id="td_MinNoOfSignatory" runat="server" colspan="2"></TD>
				</TR>
				<TR>
					<TD align="left" id="td_OperationMode" runat="server" colspan="2"></TD>
				</TR>
				<tr>
					<td align="left" id="td_Remarks1" runat="server"></td>
					<td align="left" id="td_Remarks" runat="server"></td>
				</tr>
				<TR id="rowSignatory" runat="server">
					<TD align="left" style="HEIGHT: 20px">Signatories</TD>
					<TD align="left" style="HEIGHT: 20px"><SELECT id="lstNoOfSignatories" style="WIDTH: 237px" tabIndex="1" onchange="lstNoOfSignatories_OnClick();"
							name="lstNoOfSignatories" runat="server"></SELECT></TD>
				</TR>
				<TR>
					<TD align="left" colSpan="2"><iframe id="frmClientSignatureMPOA" onload="disableContextMenu();" style="WIDTH: 100%; HEIGHT: 258px"></iframe>
					</TD>
					<TD align="left"></TD>
				</TR>
				<tr id="rowClientSign">
					<td colSpan="2"><INPUT id="hdnClientName" style="WIDTH: 56px; HEIGHT: 19px" type="hidden" size="4" name="hdnAcctId"
							runat="server">&nbsp;<INPUT id="hdnAcctId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnAcctId"
							runat="server"> <INPUT id="hdnClient" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnClient"
							runat="server"> <INPUT id="hdnPOAId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="1"
							name="hdnPOAId" runat="server"> <INPUT id="hdnSignatureType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" value="CLIENT"
							name="hdnSignatureType" runat="server"> <INPUT id="hdnMappedPOAId" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnMappedPOAId"
							runat="server"> <INPUT id="hdnTotalPOASig" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnTotalPOASig"
							runat="server"><INPUT id="hdnSigPOAID" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" size="1" name="hdnSigPOAID"
							runat="server">
					</td>
				</tr>
			</table>
		</form>
	</body>
</HTML>

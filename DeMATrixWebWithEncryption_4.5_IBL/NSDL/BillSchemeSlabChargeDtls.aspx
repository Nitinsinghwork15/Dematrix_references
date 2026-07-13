	<%@ Page language="c#" Codebehind="BillSchemeSlabChargeDtls.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BillSchemeSlabChargeDtls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BillSchemeSlabChargeDtls</title>
		<meta name="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" Content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		
		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc.async = false;
		var retVal = new Object();		
		var EventCode;
		function visibleCertAdd(mode)
		{
			var eleCertificateDetails = document.all("cmdSlabDetails")
			eleCertificateDetails.style.display	= mode
		}
		
		function cmdRemoveSlab_onClick(targetRow)
		{
			SrNo = document.getElementsByName("txtSrNo");
			if(SrNo.length != targetRow.rowIndex)
			{
			return;
			}
			oTable = document.all("tblCertDetails");				
			oTable.deleteRow(targetRow.rowIndex);
			
			for (i=0; i < SrNo.length; i++)
			{
				SrNo[i].value = i * 1 + 1;
			}
		}
		
		function cmdSlabDetails_OnClick()
		{
			var newFromAmt = 1;
				var r = document.getElementsByName("txtSrNo");
				if(r.length > 0)
				{
				var mSlabRow =  r(r.length -1).parentElement.parentElement;
				var AmtTo = mSlabRow.all("txtAmtTo").value;
					if(AmtTo == 999999999)
					{
					alert("Error,For the addition further slabs, Amount To in slab ["+ r.length +"]  must be less than 999999999 ");
					return;
					}
					else
					{
					newFromAmt = ((AmtTo * 1 )+ (1 *1));
					}
				}
			
				
				var oTable;
				var newRow;
				var newCell;
				var curr_row;
				var SrNo;
				var row_nos;
				var sTmp;
				var i;
				oTable = document.all("tblCertDetails");				
				curr_row = oTable.rows.length;
				curr_row = curr_row * 1;
				row_nos = 0 * 1;
				sTmp = 10;
				SrNo = document.getElementsByName("txtSrNo");
				for (i=0; i < SrNo.length; i++)
				{
					SrNo[i].value = i * 1 + 1;
					row_nos = SrNo[i].value * 1
					
				}
				row_nos = row_nos * 1 + 1;
				if (sTmp.length == 0)
				{
					alert("Cannot add cerficate details, No of Certificates not defined.");
					return false;
				}
				

				newRow = oTable.insertRow();
				var id = newRow.uniqueID ;
				newRow.id = id;
				newRow.name = "RowSlab";
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class = 'inputText' maxLength='9' id='txtSrNo' name= 'txtSrNo' style='HEIGHT: 20px;width:30px' tabIndex='10' type='text' maxLength='9' value = " + row_nos * 1 + " readonly = 'true' size='9'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<SELECT style='WIDTH: 74px' id='lstChargeType' name='lstChargeType' > <option value='F'> Flat </option> <option value='P'> Percent </option> </SELECT>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtAmtFrom' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtAmtFrom' readonly = 'true' value="+newFromAmt+">"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtAmtTo' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtAmtTo' value='999999999' onblur='ValidateToAmt(this)'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtCharge' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtCharge'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtMinCharge' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtMinCharge'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtMaxCharge' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtMaxCharge'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSlab' tabIndex='10' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSlab_onClick("+id+")' type='button' value='-' name='cmdRemoveSlab'>" ;	
		}
		
		function ValidateToAmt(ctrlToAmt)
		{
		var r = document.getElementsByName("txtSrNo");
		var mSlabRow =  ctrlToAmt.parentElement.parentElement;
		var CurrAmtTo = ctrlToAmt.value;
		var CurrFromAmt = mSlabRow.all("txtAmtFrom").value;
		var SrNo = mSlabRow.all("txtSrNo").value;
		//var mPrevRow =   r(SrNo - 2).parentElement.parentElement;	
		if((CurrFromAmt*1) > (CurrAmtTo*1))
		{
		alert("To amount must be greater than from amount for slab["+SrNo+"]");
		ctrlToAmt.focus();
		return;
		}
		if(r.length > SrNo)
		{
			var mNextRow =  r(SrNo*1).parentElement.parentElement;	
			var NxtAmtFrom = mNextRow.all("txtAmtFrom").value;
			var NxtAmtTo = mNextRow.all("txtAmtTo").value;
		
			if((NxtAmtTo*1) <= (CurrAmtTo*1))
			{
			alert("To amount of slab["+SrNo+"] must be less than  To Amount of slab["+((SrNo*1)+1)+"]");
			ctrlToAmt.focus();
			}
			else
			{
			mNextRow.all("txtAmtFrom").value = ((CurrAmtTo*1) + 1);
			}
			
		}
		}
		function Trim(str)
		{
			while (str.substring(0,1) == ' ') // check for white spaces from beginning
			{
				str = str.substring(1, str.length);
			}
			while (str.substring(str.length-1, str.length) == ' ') // check white space from end
			{
				str = str.substring(0,str.length-1);
			}
		   
			return str;
		}
		
		function ValidateSlabDetails()
		{
			var r = document.getElementsByName("txtSrNo");
			if(r.length <= 0)
			{
				alert("Atleast one slab must be added.");
				return false;
			}
			var sErrors="";
			for(var i =0; i< r.length;i++)
			{
				var mSlabRow =  r(i).parentElement.parentElement;
				var SrNo = mSlabRow.all("txtSrNo").value;
				var Charge = Trim(mSlabRow.all("txtCharge").value);
				if(Charge == "")
				{
					sErrors = sErrors + "Enter Charge Details for Serial No : " + SrNo + "\n";
				}
				var MaxCharge = Trim(mSlabRow.all("txtMaxCharge").value);
				var MinCharge = Trim(mSlabRow.all("txtMinCharge").value);
				
				if(MinCharge != "" && MaxCharge != "")
				{
					if(((MinCharge) *1)  > ((MaxCharge)*1))
					{
						sErrors = sErrors + "Min Charge cannot be greater than Max Charge for Serial No : " + SrNo + "\n";
					}
				}
			}
			if(sErrors != "")
			{
				alert(sErrors);
				return false;
			}
			if(r.length == 1)
			{
				var mSlabRow =  r(0).parentElement.parentElement;				
				var AmtFrom = mSlabRow.all("txtAmtFrom").value;
				var AmtTo = mSlabRow.all("txtAmtTo").value;

				if(AmtFrom == "1" && AmtTo == "999999999")
				if(!confirm("You have selected to set the default Charge details. Do you want to continue?"))
				{
					return false;
				}
			}
			var SlabDetails = xmlDoc.createElement("SlabDetails");
			var MinMaxErr ="";
			/*
			for(var i =0; i< r.length;i++)
			{
				var mSlabRow =  r(i).parentElement.parentElement;
				var SrNo = mSlabRow.all("txtSrNo").value;
				var AmtFrom = mSlabRow.all("txtAmtFrom").value;
				var AmtTo = mSlabRow.all("txtAmtTo").value;
				var Charge = mSlabRow.all("txtCharge").value;
				var MaxCharge = mSlabRow.all("txtMaxCharge").value;
				var MinCharge = mSlabRow.all("txtMinCharge").value;
				if((MaxCharge*1) < (MinCharge*1))
					MinMaxErr = MinMaxErr+ SrNo +"  ";
			}
			if(MinMaxErr != "")
			{
			alert("Error, Min value is greater than Max value for following slabs: "+"\n"+MinMaxErr );;
			return false;
			}
			*/
			window_onunload();
			window.close()
			return true;
		}
		
		function window_onunload() 
		{
			var r = document.getElementsByName("txtSrNo");
			
			var SlabDetails = xmlDoc.createElement("SlabDetails");
			SlabDetails.setAttribute("EventCode",EventCode);
			
			for(var i =0; i< r.length;i++)
			{
				var mSlabRow =  r(i).parentElement.parentElement;
				var SrNo = mSlabRow.all("txtSrNo").value;
				var ChargeType = mSlabRow.all("lstChargeType").value;
				var AmtFrom = mSlabRow.all("txtAmtFrom").value;
				var AmtTo = mSlabRow.all("txtAmtTo").value;
				var Charge = mSlabRow.all("txtCharge").value;
				var MaxCharge = mSlabRow.all("txtMaxCharge").value;
				var MinCharge = mSlabRow.all("txtMinCharge").value;
				
				var EleSlab = xmlDoc.createElement("Slab");
				EleSlab.setAttribute("SrNo",SrNo);
				EleSlab.setAttribute("ChargeType",ChargeType);
				EleSlab.setAttribute("AmtFrom",AmtFrom);
				EleSlab.setAttribute("AmtTo",AmtTo);
				EleSlab.setAttribute("Charge",Charge);
				EleSlab.setAttribute("MaxCharge",MaxCharge);
				EleSlab.setAttribute("MinCharge",MinCharge);
				SlabDetails.appendChild(EleSlab);		
			}
			retVal.SlabDetails = SlabDetails;
			retVal.NoOfSlabs = r.length;
			window.returnValue = retVal;
			return true;    
		}
		
		function window_cancel() 
		{
			window.returnValue = null;	
			return false;    
		}
		
		function body_onload()
		{
			oArgrequest = window.dialogArguments;	
			EventCode = oArgrequest.EvtCode;
			if(oArgrequest.SlabDetails != null)
			{
				//alert(oArgrequest.EvtCode);			
				//return;	
				FillSlabDetails(oArgrequest)
			}
			else
			{
				cmdSlabDetails_OnClick();
			}
				
			if(oArgrequest.IsReleased == "Y")
			{
				var r = document.getElementsByName("txtSrNo");
				for(var i =0; i< r.length;i++)
				{
					var mSlabRow =  r(i).parentElement.parentElement;
					mSlabRow.all("txtSrNo").readOnly = true;
					mSlabRow.all("lstChargeType").disabled = true;
					mSlabRow.all("txtAmtFrom").readOnly = true;
					mSlabRow.all("txtAmtTo").readOnly = true;
					mSlabRow.all("txtCharge").readOnly = true;
					mSlabRow.all("txtMaxCharge").readOnly = true;
					mSlabRow.all("txtMinCharge").readOnly = true;
					mSlabRow.all("cmdRemoveSlab").disabled = true;
					
				}
				document.all("cmdOk").disabled = true;
				document.all("cmdSlabDetails").disabled = true;
			}
			
			//else
			//	document.all("cmdOk").disabled = true;
		}

		function FillSlabDetails(oArgrequest)
		{
			var xmlSlabDetails = new ActiveXObject("MSXML2.DOMDocument");
			xmlSlabDetails.async = false;
			
			
			xmlSlabDetails.loadXML(oArgrequest.SlabDetails);
			
			
			var EleSlabs = xmlSlabDetails.getElementsByTagName("Slab");
			
			
			var SlabDetails = xmlDoc.createElement("SlabDetails");
			for(var i =0; i< EleSlabs.length;i++)
			{
				
				cmdSlabDetails_OnClick();
				
				var r = document.getElementsByName("txtSrNo");
				
				var mSlabRow =  r(i).parentElement.parentElement;
				
				var EleSlab = EleSlabs(i);
				
				mSlabRow.all("lstChargeType").value = EleSlab.getAttribute("ChargeType");
				mSlabRow.all("txtAmtFrom").value = EleSlab.getAttribute("AmtFrom");
				mSlabRow.all("txtAmtTo").value = EleSlab.getAttribute("AmtTo");
				mSlabRow.all("txtCharge").value = EleSlab.getAttribute("Charge");
				mSlabRow.all("txtMaxCharge").value = EleSlab.getAttribute("MaxCharge");
				mSlabRow.all("txtMinCharge").value = EleSlab.getAttribute("MinCharge");
		    }
				
		}
		</script>
	</HEAD>
	<body onload="body_onload();">
		<form id="BillSchemeSlabChargeDtls" method="post" runat="server">
			<table width="80%">
				<TR>
					<TD style="FONT-WEIGHT: bold; CURSOR: hand; BACKGROUND-COLOR: #d0d5d0"><U tabIndex="15">Charge 
							Slab Details </U>
					</TD>
					<TD></TD>
					<!--<TD style="WIDTH: 65px; CURSOR: hand; HEIGHT: 16px; BACKGROUND-COLOR: #999999" colspan="3" onkeypress="toggleTblCertDetail()" onclick="toggleTblCertDetail()"><U tabIndex="9">CertificateDetails</U>!-->
					<!--<TD><INPUT class="InputButton" id="cmdSlabDetails" style="DISPLAY: none" onclick="cmdSlabDetails_OnClick(),addhandlers(document.all);" type="button" value="+"></TD>!-->
					<TD></TD>
				</TR>
				<TR id="trCertDetails" style="DISPLAY: inline" runat="server">
					<TD style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid" colSpan="4">
						<TABLE id="tblCertDetails" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
							<TR>
								<TD>SR NO</TD>
								<TD>CHARGE TYPE</TD>
								<TD>AMT FROM</TD>
								<TD>AMT TO</TD>
								<TD>CHARGE</TD>
								<TD>MIN</TD>
								<TD>MAX</TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD align="middle">
						<INPUT class="InputButton" id="cmdSlabDetails" style="DISPLAY: inline; WIDTH: 80px; HEIGHT: 20px" accessKey="a" onclick="cmdSlabDetails_OnClick()" tabIndex="0" type="button" value="Add Slab" name="cmdSlabDetails" runat="server"></TD>
				</TR>
				<TR>
					<TD align="middle">
						<input id="cmdOk" type="button" value="   OK    " class="inputButton" onclick="return ValidateSlabDetails();" style="WIDTH: 80px; HEIGHT: 20px">
						<input type="button" value=" Cancel  " class="inputButton" onclick="window_cancel();window.close()" style="WIDTH: 80px; HEIGHT: 20px">
					</TD>
				</TR>
			</table>
		</form>
	</body>
</HTML>

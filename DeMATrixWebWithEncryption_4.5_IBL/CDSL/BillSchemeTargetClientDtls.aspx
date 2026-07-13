<%@ Page language="c#" Codebehind="BillSchemeTargetClientDtls.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.BillSchemeTargetClientDtls" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Bill Scheme Target Client Details</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
		var isClicked =true;
		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		xmlDoc.async = false;
		var retVal = new Object();		
		var EventCode;
		function visibleCertAdd(mode)
		{
			var eleCertificateDetails = document.all("cmdSlabDetails")
			eleCertificateDetails.style.display	= mode
		}
		function setsrno() //added PPS:13-03-2013
		{
			var SrNo = document.getElementsByName("txtSrNo");
		    if(SrNo != null)
			{ 			  
			   var pp=0;
			   var mppsSlabRow ;
				for (i=0; i < SrNo.length; i++)
				{  
					 mppsSlabRow =  SrNo(i).parentElement.parentElement;
					 
					if(mppsSlabRow.style.display != "none")
					{
						SrNo[i].readOnly =false;
						SrNo[i].value = pp * 1 + 1;
						pp++;
						SrNo[i].readOnly =true;
					}
					 
				}
			}  
		}
		function cmdRemoveSlab_onClick(targetRow)
		{
			SrNo = document.getElementsByName("txtSrNo");
			
			if(SrNo.length != targetRow.rowIndex)
			{
			 //return;
			}
			oTable = document.all("tblCertDetails");				
			oTable.deleteRow(targetRow.rowIndex);
			
			//for (i=0; i < SrNo.length; i++)
			//{
				//SrNo[i].value = i * 1 + 1;
			//}
			setsrno();//PPS:13-03-2013
		}
		
		function AddNewClientOnClick()
		{
			//document.all("optNonCM").checked=true;
			document.all("txtClientId").readOnly=false;
			document.all("txtClientId").value="";
			//document.all("txtDPID").value="";
			
			var oTable;
			var SrNo;
			oTable = document.all("tblCertDetails");
			
			SrNo = document.getElementsByName("txtSrNo");
			//alert(document.getElementsByName("txtSrNo")); //=null;
			for (curr_row = oTable.rows.length -1 ; curr_row >= 1  ; curr_row--)
                 {	 
					//oTable.deleteRow(curr_row);  
					oTable.rows[curr_row].style.display = 'none';
				 }	
 
			/*
						for (i=0; i < SrNo.length; i++)
						{
							r1 = SrNo[i];
							//alert(r1.name)
							mSlabRow2 =  r1.parentElement.parentElement;
							mSlabRow2.all("txtSrNo").value="1";
							mSlabRow2.all("txtAmtFrom").value="1";
							mSlabRow2.all("txtAmtTo").value="999999999";
							mSlabRow2.all("txtCharge").value="";
							mSlabRow2.all("txtMinCharge").value="";
							mSlabRow2.all("txtMaxCharge").value="";
							mSlabRow2.all("txtDummyclient").value="";
							//alert(mSlabRow2.all("txtAmtFrom").value);
							//alert(mSlabRow2.all("txtAmtFrom").value);
							//alert(mSlabRow2.all("txtCharge").value);
						}
				alert(document.getElementsByName("txtSrNo").length);			
				for (curr_row = document.getElementsByName("txtSrNo").length -1 ; curr_row >= 1  ; curr_row--)
				{	 
				document.getElementsByName("txtSrNo").deleteRow(curr_row);  	 
				}	*/
			/*newRow = oTable.insertRow();
				var id = newRow.uniqueID ;
				var row_nos=1;	
				var newFromAmt = 1;
				var cli=document.all("txtClientId").value="";
				newRow.id = id;
				newRow.name = "RowSlab";
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class = 'inputText' maxLength='9' id='txtSrNo' name= 'txtSrNo' style='HEIGHT: 20px;width:30px' tabIndex='10' type='text' maxLength='9' value = " + row_nos * 1 + " readonly = 'true' size='9'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<SELECT style='WIDTH: 74px' id='lstChargeType' name='lstChargeType' > <option value='F'> Flat </option> <option value='P'> Percent </option> </SELECT>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtAmtFrom' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtAmtFrom' readonly = 'true' value="+newFromAmt+">"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtAmtFrom' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtAmtTo' value='999999999' onblur='ValidateToAmt(this)'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtCharge' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtCharge'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtMinCharge' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtMinCharge'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtMaxCharge' onkeypress = eventHandler('QUANTITY') style='HEIGHT: 20px' tabIndex='10' type='text'   size='11' name='txtMaxCharge'>"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtDummyclient' onkeypress = eventHandler('NUMBER') style='HEIGHT: 20px' tabIndex='10' type='text' size='11' name='txtDummyclient' value="+cli+" >"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSlab' tabIndex='10' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSlab_onClick("+id+")' type='button' value='-' name='cmdRemoveSlab'>" ;	*/
				
		}
		
		function ClearClient()
		{
			document.all("txtClientId").value = ""
		}
		
		function Validate()
		{
			if(document.all("txtClientId").value != "")
			{
				var SlabDetails = xmlDoc.createElement("TargetClientDetails");
				var MinMaxErr ="";
				//alert("in validate 1");
				var sClient;
				if(document.all("txtClientId").value != "")
				{
					sClient	=document.all("txtDPID").value + document.all("txtClientId").value;
				}
				else
				{
					sClient=null;
				}
				var sType;
				if(document.all("optCM").checked)
				{
					sType ="CM";
				}
				else
				{
					sType ="NONCM";
				}
				var objHTTP = new ActiveXObject("Microsoft.XMLHTTP");
				var sURL = "BillSchemeTargetClientDtls.aspx?MODE=VALIDATE&ClientId="+sClient+"&ClientType="+sType;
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
				
				else
				{
					var xml_dom1 = new ActiveXObject("MSXML2.DOMDocument")	;
					xml_dom1.loadXML(szReply);
					var sMsg= xml_dom1.selectSingleNode("MSG");
					var mMsg="";
					mMsg = sMsg.nodeTypedValue ;		
					if(mMsg !="")
					{
						alert(mMsg);
						return false;
					}
					else
					{
						return true;
					}
				}
		    }
		}
		
		function cmdSlabDetails_OnClick()
		{
				//added to check client is avlbl before adding slab [PPS:18-03-2013]
				var cli=document.all("txtClientId").value;
				if(cli == null || cli == '' )
				{
					if(isClicked)
					{
					  alert('Please select client to add slab!'); 
					  return;
					}
				}	
				var newFromAmt = 1;
				var r = document.getElementsByName("txtSrNo");
				if(r.length > 0)
				{
				var mSlabRow =  r(r.length -1).parentElement.parentElement;
				
				//PPS
				var arrVslbRows = new Array();				
				var vsblCnt = 0;
				var cRw ;
				var j=0;
				for(j=0;j < r.length; j++)
				{
				  cRw = r(j).parentElement.parentElement;
			      if(cRw != null && cRw.style.display != 'none')
			        arrVslbRows[vsblCnt] = cRw;						
				}            
				      				
				mSlabRow = arrVslbRows[arrVslbRows.length-1];
				//PPS	
				
				var AmtTo = mSlabRow.all("txtAmtTo").value;
				//alert(mSlabRow.all("txtDummyclient").value);
					if(AmtTo == 999999999)
					{
						if(isClicked)//PPS:13-03-2013
						{
							alert("Error,For the addition further slabs, Amount To in slab ["+ arrVslbRows.length +"]  must be less than 999999999 ");
							return;
						}
					}
					else
					{
					newFromAmt = ((AmtTo * 1 )+ (1 *1));
						/*var MinAmt;
						SrNo = document.getElementsByName("txtSrNo");
						for (i=0; i < SrNo.length; i++)
						{
							r1 = SrNo[i];
							alert(r1.name)
							mSlabRow2 =  r1.parentElement.parentElement;
							alert(mSlabRow2.all("txtDummyclient").value);
							alert(document.all("txtClientId").value);
							if(mSlabRow2.all("txtDummyclient").value == document.all("txtClientId").value)
							{
								//alert(11)
								MinAmt=mSlabRow2.all("txtAmtTo").value;
							}
							else
							{
								MinAmt=0;
							}
						}
					//alert(MinAmt);
						
						newFromAmt=((MinAmt * 1 )+ (1 *1));
						*/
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
				/*if(document.all("txtClientId").value=="")
				{
					alert("Enter Client Id");
					return false;
				}*/
				//var cli=document.all("txtClientId").value;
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
				newCell.innerHTML = "<INPUT class='INPUTTEXT' maxLength='9' id='txtDummyclient' onkeypress = eventHandler('NUMBER') style='DISPLAY: none'; HEIGHT: 20px' tabIndex='10' type='text' size='11' name='txtDummyclient' value="+cli+" >"
				newCell =  newRow.insertCell();	
				newCell.innerHTML = "<INPUT class='inputButton' id='cmdRemoveSlab' tabIndex='10' style='WIDTH: 15px; HEIGHT: 18px' onclick='cmdRemoveSlab_onClick("+id+")' type='button' value='-' name='cmdRemoveSlab'>" ;	
					 
				//document.all("txtDummyclient").value=document.all("txtClientId").value;
				//alert(document.all("txtAmtFrom").value);
				
				setsrno();	//PPS:13-03-2013
				
		}
		
		function ValidateToAmt(ctrlToAmt)
		{
		setsrno();//PPS
		//PPS:13-03-2013 START
		var r = document.getElementsByName("txtSrNo");
		var arrVslbRows = new Array();				
		var vsblCnt = 0;
		var cRw ;
		var j=0;
		for(j=0;j < r.length; j++)
		{
			cRw = r(j).parentElement.parentElement;
			if(cRw != null && cRw.style.display != 'none')
			arrVslbRows[vsblCnt] = cRw;						
		}     
		r = arrVslbRows;  
		//END  [commented below line of var r=..]
		
		
		//var r = document.getElementsByName("txtSrNo");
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
			if(document.all("txtDPID").value.length != 8)
			{
				sErrors = sErrors + "Enter Valid DP Id."+ "\n";
			}
			if(document.all("txtClientId").value.length != 8)
			{
				sErrors = sErrors + "Enter Valid Client Id."+ "\n";
			}
			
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
			var SlabDetails = xmlDoc.createElement("TargetClientDetails");
			var MinMaxErr ="";
			if(!Validate())
			{
				return false;
			}
			window_onunload();
			window.close()
			return true;
		}
		
		function window_onunload() 
		{
			var r = document.getElementsByName("txtSrNo");
			var clntlst ="";
			var SlabDetails = xmlDoc.createElement("TargetClientDetails");
			SlabDetails.setAttribute("EventCode",EventCode);
			var ClientType=""
			if(document.all("optNonCM").checked== true)
				ClientType="NONCM";
			else
				ClientType="CM";
				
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
				var DpId = document.all("txtDPID").value;
				var ClientId = mSlabRow.all("txtDummyclient").value;
				if(clntlst != null)
				{
				 if(clntlst.indexOf(ClientId) == -1)
				  clntlst += ClientId + ',';
				}
				var EleSlab = xmlDoc.createElement("Slab");
				EleSlab.setAttribute("SrNo",SrNo);
				EleSlab.setAttribute("ChargeType",ChargeType);
				EleSlab.setAttribute("AmtFrom",AmtFrom);
				EleSlab.setAttribute("AmtTo",AmtTo);
				EleSlab.setAttribute("Charge",Charge);
				EleSlab.setAttribute("MaxCharge",MaxCharge);
				EleSlab.setAttribute("MinCharge",MinCharge);
				EleSlab.setAttribute("DpId",DpId);
				EleSlab.setAttribute("ClientId",ClientId);
				EleSlab.setAttribute("ClientType",ClientType);
				SlabDetails.appendChild(EleSlab);
				/*if(mSlabRow.all("txtDummyclient").value != "")
				{
			
					var ClientId = mSlabRow.all("txtDummyclient").value;
					if(ClientId == document.all("txtClientId").value)
					{
						var EleSlab = xmlDoc.createElement("Slab");
						EleSlab.setAttribute("SrNo",SrNo);
						EleSlab.setAttribute("ChargeType",ChargeType);
						EleSlab.setAttribute("AmtFrom",AmtFrom);
						EleSlab.setAttribute("AmtTo",AmtTo);
						EleSlab.setAttribute("Charge",Charge);
						EleSlab.setAttribute("MaxCharge",MaxCharge);
						EleSlab.setAttribute("MinCharge",MinCharge);
						EleSlab.setAttribute("DpId",DpId);
						EleSlab.setAttribute("ClientId",ClientId);
						EleSlab.setAttribute("ClientType",ClientType);
						SlabDetails.appendChild(EleSlab);	
					}
				}
				else
				{
				
					var ClientId = document.all("txtClientId").value;
					var EleSlab = xmlDoc.createElement("Slab");
						EleSlab.setAttribute("SrNo",SrNo);
						EleSlab.setAttribute("ChargeType",ChargeType);
						EleSlab.setAttribute("AmtFrom",AmtFrom);
						EleSlab.setAttribute("AmtTo",AmtTo);
						EleSlab.setAttribute("Charge",Charge);
						EleSlab.setAttribute("MaxCharge",MaxCharge);
						EleSlab.setAttribute("MinCharge",MinCharge);
						EleSlab.setAttribute("DpId",DpId);
						EleSlab.setAttribute("ClientId",ClientId);
						EleSlab.setAttribute("ClientType",ClientType);
						SlabDetails.appendChild(EleSlab);	
				}*/
			} 
			retVal.SlabDetails = SlabDetails;
			retVal.NoOfSlabs = r.length;
			
			retVal.ClientId = clntlst;
			/*if(document.all("hdnClientId").value !="")
				retVal.ClientId = document.all("hdnClientId").value;
			else
				retVal.ClientId = document.all("txtClientId").value;*/
			window.returnValue = retVal;
			//alert(SlabDetails);
			return true;    
		}
		
		function window_cancel() 
		{
			window.returnValue = null;	
			return false;    
		}
		function FillClientDetails(CLIENT_ID,CLIENT_TYPE)
		{
			document.all("hdnClientId").value=CLIENT_ID;
			document.all("txtClientId").readOnly=true;
			document.all("txtClientId").value=CLIENT_ID.substring(8,16);
			
			
			if(CLIENT_TYPE=="CM")
				document.all("optCM").checked=true;
										
			else
				document.all("optNonCM").checked=true;
			
			oArgrequest = window.dialogArguments;	
			EventCode = oArgrequest.EvtCode;
			if(oArgrequest.SlabDetails != null)
			{
				var xmlSlabDetails = new ActiveXObject("MSXML2.DOMDocument");
				xmlSlabDetails.async = false;
				xmlSlabDetails.loadXML(oArgrequest.SlabDetails);
				
				var EleSlabs = xmlSlabDetails.getElementsByTagName("Slab");
				var SlabDetails = xmlDoc.createElement("TargetClientDetails");
			}
			//alert(document.all("tblCertDetails").rows.length-1);
			//for(var i =0; i< document.all("tblCertDetails").rows.length-1;i++)

			for(var i =0; i< EleSlabs.length;i++)
			{

				var r;
				var mSlabRow
				var oTable;
				var EleSlab = EleSlabs(i);

				r = document.getElementsByName("txtSrNo");
				 if(r(i) != null)   //PPS:18-03-2013
				    {
						mSlabRow =  r(i).parentElement.parentElement;

						mSlabRow.all("lstChargeType").value = EleSlab.getAttribute("ChargeType");
						mSlabRow.all("txtAmtFrom").value = EleSlab.getAttribute("AmtFrom");
						mSlabRow.all("txtAmtTo").value = EleSlab.getAttribute("AmtTo");
						mSlabRow.all("txtCharge").value = EleSlab.getAttribute("Charge");
						mSlabRow.all("txtMaxCharge").value = EleSlab.getAttribute("MaxCharge");
						mSlabRow.all("txtMinCharge").value = EleSlab.getAttribute("MinCharge");
					//	mSlabRow.all("txtMinCharge").value =
						document.all("txtDPID").value = EleSlab.getAttribute("DpId");
						mSlabRow.all("txtDummyclient").value =EleSlab.getAttribute("ClientId").substring(8,16)
						if(EleSlab.getAttribute("ClientId").substring(8,16) == CLIENT_ID)
						{
							document.all("txtClientId").value = EleSlab.getAttribute("ClientId").substring(8,16);
							
						}
						//alert(CLIENT_ID.substring(8,16));
						//mSlabRow.all("txtDummyclient").value =CLIENT_ID.substring(8,16);
						/*if(EleSlab.getAttribute("ClientType")=="CM")
							document.all("optCM").checked=true;
						else
							document.all("optNonCM").checked=true;*/
						//alert(CLIENT_ID.substring(8,16))
						//alert(mSlabRow.all("txtDummyclient").value)
					 
						if(EleSlab.getAttribute("ClientId") != CLIENT_ID)
						{
							mSlabRow.style.display = "none";
							//document.all("txtClientId").value="";
						}
						else
						{
							mSlabRow.style.display = "inline";
						}
					}
			}

			/*for(var i =0; i< document.all("tblCertDetails").rows.length-1;i++)
			{
				r = document.getElementsByName("txtSrNo");
				mSlabRow =  r(i).parentElement.parentElement;
				
				if(mSlabRow.all("txtDummyclient").value != CLIENT_ID.substring(8,16))
					mSlabRow.style.display = "none";
				else
					mSlabRow.style.display = "inline";
			}  */
			
			//to delele recently add new slab row for another client
			r = document.getElementsByName("txtSrNo");
			if(r != null)
			{ 			  
				
				for (i=0; i < r.length; i++)
				{  
					mppsSlabRow =  r(i).parentElement.parentElement;
						
					if(mppsSlabRow.style.display != "none")
					{
							if(mppsSlabRow.all("txtDummyclient").value != CLIENT_ID.substring(8,16))
							{
								oTable = document.all("tblCertDetails");  			  
								oTable.deleteRow(mppsSlabRow.rowIndex);
							}
					}
						
				}
			}  
			
			setsrno();//PPS:13-03-2013
		}
		function body_onload()
		{
			oArgrequest = window.dialogArguments;	
			EventCode = oArgrequest.EvtCode;
			//alert(oArgrequest.SlabDetails)
			if(oArgrequest.SlabDetails != null)
			{
				FillSlabDetails(oArgrequest)
			}
			else
			{
				//cmdSlabDetails_OnClick();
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
		}

		function cmdSearchClient_OnClick()
		{ 
			var retVal; 
			retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
			if (retVal != null)
			{
				document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			}
			return;
		}
		
		function FillSlabDetails(oArgrequest)
		{
			var xmlSlabDetails = new ActiveXObject("MSXML2.DOMDocument");
			xmlSlabDetails.async = false;
			
			
			xmlSlabDetails.loadXML(oArgrequest.SlabDetails);
			
			
			var EleSlabs = xmlSlabDetails.getElementsByTagName("Slab");
			var EleClient=EleSlabs[0].attributes.item(9).value;
			var SlabDetails = xmlDoc.createElement("TargetClientDetails");
			for(var i =0; i< EleSlabs.length;i++)
			{
					isClicked = false;
					cmdSlabDetails_OnClick();
					isClicked = true;
					var r = document.getElementsByName("txtSrNo");
					
					var mSlabRow =  r(i).parentElement.parentElement;
					
					var EleSlab = EleSlabs(i);
					//alert(EleSlab.getAttribute("ClientId"));
					//alert(EleSlabs[0].attributes.item(9).value)
					//if(EleSlabs[0].attributes.item(9).value == EleSlab.getAttribute("ClientId"))
					//{
					//alert(EleSlab.getAttribute("ChargeType"));
					//alert(EleSlab.getAttribute("DpId"));
					mSlabRow.all("lstChargeType").value = EleSlab.getAttribute("ChargeType");
					mSlabRow.all("txtAmtFrom").value = EleSlab.getAttribute("AmtFrom");
					mSlabRow.all("txtAmtTo").value = EleSlab.getAttribute("AmtTo");
					mSlabRow.all("txtCharge").value = EleSlab.getAttribute("Charge");
					mSlabRow.all("txtMaxCharge").value = EleSlab.getAttribute("MaxCharge");
					mSlabRow.all("txtMinCharge").value = EleSlab.getAttribute("MinCharge");
					document.all("txtDPID").value = EleSlab.getAttribute("DpId");
					  if(i == 0)
					 { 
						document.all("txtClientId").value = EleSlab.getAttribute("ClientId").substring(8,16);
						document.all("hdnClientId").value = EleSlab.getAttribute("ClientId").substring(8,16);
					  }
					mSlabRow.all("txtDummyclient").value = EleSlab.getAttribute("ClientId").substring(8,16);//PPS:15-03-2013
					
					if(EleSlab.getAttribute("ClientType")=="CM")
						document.all("optCM").checked=true;
					else
						document.all("optNonCM").checked=true;
						//document.all("hdnSchemeCode").value=EleSlab.getAttribute("SchemeCode");
						//alert(document.all("hdnSchemeCode").value);
			  //}
					//if((EleSlab.getAttribute("ClientId") != EleSlabs[0].attributes.item(9).value) &&
					  // (EleSlab.getAttribute("ClientId") != EleSlabs[0].attributes.item(8).value))
					if(document.all("txtClientId").value != mSlabRow.all("txtDummyclient").value)
					{
						mSlabRow.style.display = "none";
						//document.all("txtClientId").value="";
					}
					else
					{
						mSlabRow.style.display = "inline";
						/*if(EleSlab.getAttribute("ClientId").length > 8)
						{
						document.all("txtClientId").value = EleSlab.getAttribute("ClientId").substring(8,16);
						mSlabRow.all("txtDummyclient").value = EleSlab.getAttribute("ClientId").substring(8,16);
						}
						else
						{
						document.all("txtClientId").value = EleSlab.getAttribute("ClientId");
						mSlabRow.all("txtDummyclient").value = EleSlab.getAttribute("ClientId");
						}   */
					}
			  
		    }
			setsrno();//PPS	
		}
		
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i];      
		         
				// numbers  
		        if ( e.name == "txtClientId" )
				{        
					e.onkeypress = new Function ("eventHandler('STRING')") ;	
				}
				else if(e.name == "txtDPID")
				{
					e.onkeypress = new Function ("eventHandler('STRING')") ;
				}
			}
		        
				return true ;
		}
	
		</script>
	</HEAD>
	<body onload="body_onload();addhandlers(document.all)">
		<form id="BillSchemeTargetClientDtls" method="post" runat="server">
			<asp:label id="lblMsg" runat="server" Width="240px"></asp:label>
			<table width="80%">
				<TR>
					<TD style="FONT-WEIGHT: bold; CURSOR: hand; BACKGROUND-COLOR: #d0d5d0"><U tabIndex="15">Enter 
							Client Details </U>
					</TD>
					<TD></TD>
					<TD></TD>
				</TR>
				<TR id="Tr1" style="DISPLAY: inline" runat="server">
					<TD style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						colSpan="4">
						<TABLE id="Table1" cellSpacing="1" cellPadding="1" width="100%" border="0" runat="server">
							<TR>
								<TD style="WIDTH: 72px">Client Type</TD>
								<TD><INPUT id="optNonCM" type="radio" CHECKED value="optNonCM" onchange="ClearClient();Validate();AddNewClientOnClick();"
										name="optClients" runat="server">Non CM <INPUT id="optCM" type="radio" value="optCM" onchange="ClearClient();Validate();AddNewClientOnClick();" name="optClients"
										runat="server">CM <INPUT id="hdnSchemeCode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnSchemeCode"  
										runat="server"><INPUT id="hdnClientId" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientId"
										runat="server"></TD>
								<TD vAlign="top" colSpan="5" rowSpan="3">
									<div align="left"><asp:xml id="XmlClients" runat="server" TransformSource="css/TargetClietnDetails.xslt"></asp:xml></div>
								</TD>
							</TR>
							<TR>
								<TD style="WIDTH: 72px; HEIGHT: 26px">DP ID</TD>
								<TD style="HEIGHT: 26px"><INPUT class="inputtext" id="txtDPID" style="WIDTH: 75px; HEIGHT: 20px" type="text" maxLength="8"
										name="txtDPID" runat="server"> <FONT color="red">*</FONT>
								</TD>
							</TR>
							<TR>
								<TD style="WIDTH: 72px">Client ID</TD>
								<TD><INPUT class="inputtext" id="txtClientId" style="WIDTH: 75px; HEIGHT: 20px" type="text"
										maxLength="8" onchange="addZerosToLeft(this);Validate();" name="txtClientId" runat="server"
										readOnly>&nbsp;<INPUT class="InputButton" id="cmdFromSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
										type="button" value="..." name="cmdFromSearchClient">&nbsp;<FONT color="red">*</FONT></TD>
							</TR>
							<TR>
								<TD style="WIDTH: 72px"></TD>
								<TD><INPUT class="inputButton" id="Button1" style="WIDTH: 104px; HEIGHT: 20px" onclick="AddNewClientOnClick();"
										type="button" value="Add New Client" name="Button1"></TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				<TR>
					<TD style="FONT-WEIGHT: bold; CURSOR: hand; BACKGROUND-COLOR: #d0d5d0"><U tabIndex="15">Charge 
							Slab Details </U>
					</TD>
					<TD style="WIDTH: 3px"></TD>
					<!--<TD style="WIDTH: 65px; CURSOR: hand; HEIGHT: 16px; BACKGROUND-COLOR: #999999" colspan="3" onkeypress="toggleTblCertDetail()" onclick="toggleTblCertDetail()"><U tabIndex="9">CertificateDetails</U>!-->
					<!--<TD><INPUT class="InputButton" id="cmdSlabDetails" style="DISPLAY: none" onclick="cmdSlabDetails_OnClick(),addhandlers(document.all);" type="button" value="+"></TD>!-->
					<TD></TD>
				</TR>
				<TR id="trCertDetails" style="DISPLAY: inline" runat="server">
					<TD style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
						colSpan="4">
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
					<TD align="center"><INPUT class="InputButton" id="cmdSlabDetails" style="DISPLAY: inline; WIDTH: 80px; HEIGHT: 20px"
							accessKey="a" onclick="cmdSlabDetails_OnClick()" tabIndex="0" type="button" value="Add Slab" name="cmdSlabDetails"
							runat="server"></TD>
				</TR>
				<TR>
					<TD align="center"><input class="inputButton" id="cmdOk" style="WIDTH: 80px; HEIGHT: 20px" onclick="return ValidateSlabDetails();"
							type="button" value="   OK    "> <input class="inputButton" style="WIDTH: 80px; HEIGHT: 20px" onclick="window_cancel();window.close()"
							type="button" value=" Cancel  ">
					</TD>
				</TR>
			</table>
		</form>
	</body>
</HTML>

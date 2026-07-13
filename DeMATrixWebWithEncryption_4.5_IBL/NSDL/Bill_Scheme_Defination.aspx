<%@ Page language="c#" Codebehind="Bill_Scheme_Defination.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.Bill_Scheme_Defination" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>Bill_Scheme_Defination</title>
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

		function chkSelectAllCheckBoxes(Status)
		{	
			for(var i=0;i<document.all.length;i++)
			{ 
				var ele=document.all(i);
				if(ele.name=="chkEventCode")
				{
					ele.checked=Status;
				}
			}
		}
		function txtSchemeCode_onBlur()
		{
			document.all("txtSourceSchemeDesc").value = "";
		}
		function lstSchemeChange_onchange()
		{
			var SchemeChange = document.all("lstSchemeChange").value;
			document.all("rowHoldingLimit").style.display= "none";
			document.all("rowMaxTrans").style.display= "none";
			if((SchemeChange == "M") || (SchemeChange == "D"))
			{
			}
			else if(SchemeChange == "H")
			{
				document.all("rowHoldingLimit").style.display= "inline";
			}
			else if(SchemeChange == "T")
			{
			document.all("rowMaxTrans").style.display= "inline";
			}
		}
		function lstSchemeType_onchange()
		{
			var SchemeType = document.all("lstSchemeType").value; 
			if(SchemeType == "Regular")
			{
				document.all("txtAmount").value="";
				document.all("txtAmount").readOnly=true;
			}
			else
			{
				document.all("txtAmount").readOnly=false;
			}
		
		}
		function ValidateEntryForCopyDtls()
		{
			var Errors ="";
			var BillSchemeCode = "";
			var BillSchemeName = "";
			var FromDate = "";
			//var EndDate = "";
			var SourceSchemeCode="";
			
			BillSchemeCode = document.all("txtBillSchemeCode").value;
			BillSchemeName = document.all("txtBillSchemeName").value;
			FromDate = document.all("txtStartDate").value;
			//EndDate = document.all("txtEndDate").value;
			SourceSchemeCode = document.all("txtSchemeCode").value;
			
			if(BillSchemeCode.length == 0) 
				Errors = Errors + "<LI> Missing Bill Scheme Code";
			if(BillSchemeName.length == 0) 
				Errors = Errors + "<LI> Missing Bill Scheme Name";
			/*
			commented on 15-12-2006 as told by ajitsir
			start
			*/	
			//if(FromDate.length == 0 || FromDate == "dd/mm/yyyy") 
			//	Errors = Errors + "<LI> Missing Start Date";
			//if(EndDate.length == 0 || EndDate == "dd/mm/yyyy") 
			//	Errors = Errors + "<LI> Missing End Date";	
			if(SourceSchemeCode.length == 0) 
				Errors = Errors + "<LI> Missing Source Scheme Code.";
			
			if(Errors != "")
			{
				ShowErros(Errors);
				Errors="";
				return false;
			}
			else
			{
				HideErrors();
				Errors="";
				return true;
			}	
					
		}
	function getBillSchemeName(SchemeCode)
	{	
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		var sURL = "../NSDL/BillSchemeHelpList.aspx?MODE=GET&SchemeCode="+SchemeCode;  
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		document.all("hdnSchemeCode").value= SchemeCode; 
		
		var szReply = objHTTP.ResponseText;		
		
		if (objHTTP.status != 200)
		{
			szReply = "";
			//alert("Error in Processing Request. Status Code " + objHTTP.status);
			alert("Session Expired.Please Login again.");
			return false;
		}
		
		
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		var SchemeDesc=objXmlDom.getElementsByTagName("RES/BillScheme/SCHEME_DESC");
		var StartDate=objXmlDom.getElementsByTagName("RES/BillScheme/START_DATE");
		var EndDate=objXmlDom.getElementsByTagName("RES/BillScheme/END_DATE");
		var	IsReleaseFlag=objXmlDom.getElementsByTagName("RES/BillScheme/BO_STATUS");
		var	IsBillGeneratedFlag=objXmlDom.getElementsByTagName("RES/BillScheme/BILL_STATUS");
		var sNoRecords;
	
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response String is not valid" ;
			alert(sErr);		
			return false;
		}

		document.all("txtBillSchemeName").value=SchemeDesc.item(0).childNodes.item(0).text;
		document.all("txtStartDate").value=StartDate.item(0).childNodes.item(0).text;
		document.all("txtEndDate").value=EndDate.item(0).childNodes.item(0).text;
		
		sNoRecords=SchemeDesc.item(0).childNodes.item(0).text
		if(sNoRecords=="No Records Found")
		{
			document.all("txtBillSchemeName").value=""
			document.all("txtStartDate").value="dd/mm/yyyy";
			document.all("txtEndDate").value="dd/mm/yyyy";
			return false;
		}	
		 if (( IsReleaseFlag.item(0).childNodes.item(0).text==1003)||(IsReleaseFlag.item(0).childNodes.item(0).text==1002 && IsBillGeneratedFlag.item(0).childNodes.item(0).text==1))
		{
		     document.all("hdnIsSchemeReleased").value='Y';
			 document.all("hdnIsBillGenerated").value='Y';
			  for(var i=0;i<document.all.length;i++)
				{
						document.all(i).readOnly="readonly";
						document.all("txtBillSchemeCode").readOnly=false;
						document.all("txtBillSchemeName").readOnly=false;
						document.all("txtStartDate").readOnly=false;
						document.all("txtEndDate").readOnly=false;
				}
		}
		else
		{
			document.all("hdnIsSchemeReleased").value='N';
			document.all("hdnIsBillGenerated").value='N';
				for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
						document.all(i).readOnly=false;
				}
		}
		return true;
	}
		function getBillSchemes()
		{
			var retVal; 
			
			retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
			if(retVal == null)
				{
					return;
				}	
			document.all("txtAlternateSchemeCode").value=retVal.SchemeCode;
			document.all("txtAltSchemeName").value=retVal.SchemeDesc;
		}

		function getBillSchemesSource()
		{
			var retVal; 
			
			retVal = window.showModalDialog("FrameBillSchemeHelpList.htm"); 
			if(retVal == null)
				{
					return;
				}	 
			document.all("txtSchemeCode").value=retVal.SchemeCode;
			document.all("txtSourceSchemeDesc").value=retVal.SchemeDesc;
		}
		function cmdToggleHeader_Onclick(flag)
		{
			if(flag == "+")
			{
			document.all("tblSchemeOtherDetails").style.display="inline";
			document.all("cmdToggleHeader").value ="-";
			}
			else
			{
			document.all("tblSchemeOtherDetails").style.display="none";
			document.all("cmdToggleHeader").value ="+";
			}
		}
		function ShowTargetClients(mEvtCode, mEvtDesc)
		{
		var oArg = new Object();
			
			
			var IsReleased="N";
			if(document.all("cmdSave").disabled)
				IsReleased = "Y";
			
			
			oArg.EvtCode = mEvtCode ;
			oArg.EvtDesc = mEvtDesc ;
			oArg.IsReleased = IsReleased;
			//alert(mEvtCode)
			//alert(document.all("hdnTargetClients"+mEvtCode).value);
			
			if(document.all("hdnTargetClients"+mEvtCode).value != "")
			{	
				
				oArg.SlabDetails = unescape(document.all("hdnTargetClients"+mEvtCode).value);
				
			}
			else
				oArg.SlabDetails = null;
			//alert(document.all("hdnSchemeCode").value);
			var sSchemeCode=document.all("hdnSchemeCode").value;
		
			retVal = window.showModalDialog("BillSchemeTargetClientDtls.aspx?SCHEME_CODE="+sSchemeCode+"&EVENT_CODE="+mEvtCode,oArg,"dialogWidth:600px;dialogHeight:410px");
			
			var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
			//alert(retVal);
			//alert(retVal.NoOfSlabs);
			xmlDoc.async = false;
			if(retVal != null)
			{											
				var TargetClientDetails = xmlDoc.createElement("TargetClientDetails");
				
				if(retVal.NoOfSlabs == 0)
				{
					//EvtNode.removeChild(EleSlab);
					return;
				}
				TargetClientDetails = retVal.SlabDetails;
				document.all("hdnTargetClients"+mEvtCode).value = escape(TargetClientDetails.xml);
				//alert(retVal.ClientId);
				document.all("hdnSelectedClient").value=retVal.ClientId;
				
			}
			else
			{
				
			}
			//alert(EvtNode.xml);
			return;
		}
		
		function ShowSlabDetails(mEvtCode, mEvtDesc)
		{
			var oArg = new Object();
			
			
			/*
			if(MaxCharge == "") 
				FreqMaxCharge = 0;
			if(MinCharge =="")
				FreqMinCharge =0;
				*/
			
				
			
			/*
			var oArg = new Object();
			var EvtNode = xmlDoc.selectSingleNode("GROUPS/-*-/EVENT[@EvtCode = '"+ mEvtCode +"']");
			
			//xmlDoc.childNodes.
			var EleSlab = EvtNode.selectSingleNode("SlabDetails");
			
			oArg = EleSlab ;
			*/
			//var retVal; 
			
			var IsReleased="N";
			if(document.all("cmdSave").disabled)
				IsReleased = "Y";
			
			
			oArg.EvtCode = mEvtCode ;
			oArg.EvtDesc = mEvtDesc ;
			oArg.IsReleased = IsReleased;
			//alert(document.all("hdnSlabDetails"+mEvtCode).value);
			if(document.all("hdnSlabDetails"+mEvtCode).value != "")
			{	
				
				oArg.SlabDetails = unescape(document.all("hdnSlabDetails"+mEvtCode).value);
				
			}
			else
				oArg.SlabDetails = null;
			
			retVal = window.showModalDialog("BillSchemeSlabChargeDtls.aspx",oArg,"dialogWidth:550px;dialogHeight:410px");
			
			var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
			
			
			xmlDoc.async = false;
			if(retVal != null)
			{
				var SlabDetails = xmlDoc.createElement("SlabDetails");
				
				if(retVal.NoOfSlabs == 0)
				{
					//EvtNode.removeChild(EleSlab);
					return;
				}
				SlabDetails = retVal.SlabDetails;
				document.all("hdnSlabDetails"+mEvtCode).value = escape(SlabDetails.xml);
				
			}
			else
			{
				/*
				document.all("lstChargeType"+mEvtCode).selectedIndex = 0;
				document.all("txtCharge"+mEvtCode).readOnly = false;		
				document.all("txtChargeMin"+mEvtCode).readOnly = false;
				document.all("txtChargeMax"+mEvtCode).readOnly = false;
				document.all("cmdSlabDetails"+mEvtCode).style.display="none";
				*/
			}
			//alert(EvtNode.xml);
			return;
		}

		function ShowPeriodicInfo(mEvtCode, mEvtDesc)
		{
			var oArg = new Object();
			oArg.SchemeCode = document.all("txtBillSchemeCode").value  ;
			oArg.EvtCode = mEvtCode;
			oArg.Descr = mEvtDesc;
			//alert("txtFreqMax : "+document.all("txtFreqMax"+mEvtCode).value);
			//alert("txtFreqMin : "+document.all("txtFreqMin"+mEvtCode).value);
			
			var FreqMaxCharge = "";
			FreqMaxCharge = document.all("txtFreqMax"+mEvtCode).value;
			//alert("FreqMaxCharge "+FreqMaxCharge );
			var FreqMinCharge = "";
			FreqMinCharge = document.all("txtFreqMin"+mEvtCode).value;
			//alert("FreqMinCharge "+FreqMinCharge );
			
			//var MinCharge = ParentRow.getElementById("txtMinCharge").value;
			if(FreqMaxCharge == "") 
				FreqMaxCharge = 0;
			if(FreqMinCharge =="")
				FreqMinCharge =0;
			
			if((FreqMaxCharge != 0) || (FreqMinCharge != 0)) 
			{
				
				if(!confirm("Selection of periodic charges will remove the current frequency charge details on the screen for event code ["+mEvtCode +"] press ok to continue"))
					return ;
			}	 	
			
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
			oArg.BizDate = businessdate;
			//alert("businessdate"+businessdate);
			
			var retVal; 
			retVal = window.showModalDialog("BillSchemePeriodicDtls.aspx",oArg,"dialogWidth:450px;dialogHeight:350px");
					
			return;
		}
		
		function cmdSearchISIN_Onclick(mEvtCode, mEvtDesc)
		{
			var retVal; 
			var oArg = new Object();
			oArg.SchemeCode = document.all("txtBillSchemeCode").value  ;
			oArg.EvtCode = mEvtCode;
			oArg.Descr = mEvtDesc;
			oArg.IsinList = "";
			retVal = window.showModalDialog("FrameDiscountedIsinList.htm",oArg); 
			if(retVal != null)
			{
				//EvtNode.setAttribute("DiscIsinList",retVal.IsinList);
			}
			return;
		}		

		function body_onload()
		{
		
		document.all("lstFreeStatFreq").value ="N";
		cmdToggleHeader_Onclick(document.all("cmdToggleHeader").value);
		if(document.all("hdnSchemeCode").value !="")
		{	
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "../NSDL/BillSchemeHelpList.aspx?MODE=GET&SchemeCode="+  document.all("hdnSchemeCode").value;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send() 
			
			var szReply = objHTTP.ResponseText;		
		
			if (objHTTP.status != 200)
			{
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return false;
			}
			
			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			var SchemeDesc=objXmlDom.getElementsByTagName("RES/BillScheme/SCHEME_DESC");
			var StartDate=objXmlDom.getElementsByTagName("RES/BillScheme/START_DATE");
			var EndDate=objXmlDom.getElementsByTagName("RES/BillScheme/END_DATE");
			var	IsReleaseFlag=objXmlDom.getElementsByTagName("RES/BillScheme/BO_STATUS");
			var	IsBillGeneratedFlag=objXmlDom.getElementsByTagName("RES/BillScheme/BILL_STATUS");
			var sNoRecords;
			
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return false;
			}
			if (( IsReleaseFlag.item(0).childNodes.item(0).text==1003)||(IsReleaseFlag.item(0).childNodes.item(0).text==1002 && IsBillGeneratedFlag.item(0).childNodes.item(0).text==1))
			{
				document.all("hdnIsSchemeReleased").value='Y';
				document.all("hdnIsBillGenerated").value='Y';
				for(var i=0;i<document.all.length;i++)
					{
							document.all(i).readOnly="readonly";
							document.all("txtBillSchemeCode").readOnly=false;
							document.all("txtBillSchemeName").readOnly=false;
							document.all("txtStartDate").readOnly=false;
							document.all("txtEndDate").readOnly=false;
					}
			}
			else
			{
				document.all("hdnIsSchemeReleased").value='N';
				document.all("hdnIsBillGenerated").value='N';
					for(var i=0;i<document.all.length;i++)
					{
						var ele=document.all(i);
							document.all(i).readOnly=false;
					}
			}
		}	
			if(document.all("hdnIsSchemeReleased").value=='Y' && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkGroupCode" ||ele.name=="chkGroupCodeQts" || ele.name=="chkEventCode" ||ele.name=="chkEventDetail" || ele.name=="chkCancel" || ele.name=="chkReject" || ele.name=="chkBonded" || ele.name=="chkDiscounted" || ele.name=="chkSelectAll" )//
					{
						document.all(i).disabled=true;
					}
						document.all(i).readOnly="readonly";
						
						document.all("txtBillSchemeCode").readOnly=false;
				}
			}
			else
			{
				for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					
						document.all(i).readOnly=false;
				}
			}
			
			if(document.all("hdnCompleteSlabDetails").value != "")
			{

				var xmlSlabDetails = unescape(document.all("hdnCompleteSlabDetails").value);
				xmlSlabDetails = xmlSlabDetails.replace(/\+/gi, " ");
				var xmlSlabDetailsDoc = new ActiveXObject("MSXML2.DOMDocument");
				xmlSlabDetailsDoc.async = false;
				//alert(xmlSlabDetails)
				xmlSlabDetailsDoc.loadXML(xmlSlabDetails);
				var EleSlabs = xmlSlabDetailsDoc.getElementsByTagName("SlabDetails");
				
				
				for(i=0;i<EleSlabs.length;i++)
				{
					
					var eleSlab = EleSlabs(i);
					var iEventCode = eleSlab.getAttribute("EventCode");
					if(document.all("cmdSlabDetails"+iEventCode) != null)
						document.all("cmdSlabDetails"+iEventCode).style.display="inline";
						
					if(document.all("hdnSlabDetails"+iEventCode) != null)
						document.all("hdnSlabDetails" + iEventCode).value = escape(eleSlab.xml);
				}	
			}
		
			if(document.all("hdnTargetClienDetails").value != "")
			{
			
				var xmlTarClientDetails = unescape(document.all("hdnTargetClienDetails").value);
				xmlTarClientDetails = xmlTarClientDetails.replace(/\+/gi, " ");
				var xmlTarClientDetailsDoc = new ActiveXObject("MSXML2.DOMDocument");
				xmlTarClientDetailsDoc.async = false;
				xmlTarClientDetailsDoc.loadXML(xmlTarClientDetails);   
				var EleSlabs = xmlTarClientDetailsDoc.getElementsByTagName("ClientDetails");
				//alert(EleSlabs.length)
				//alert(xmlTarClientDetails);
				for(i=0;i<EleSlabs.length;i++)
				{
					var eleSlab = EleSlabs(i);
					//var iEventCode = eleSlab.getAttribute("ClientId");
					var iEventCode = eleSlab.getAttribute("EventCode");
					//alert(iEventCode)
					if(document.all("cmdSlabDetails"+iEventCode) != null)
						//document.all("cmdSlabDetails"+iEventCode).style.display="inline";
						
					if(document.all("hdnTargetClients"+iEventCode) != null)
						document.all("hdnTargetClients" + iEventCode).value = escape(eleSlab.xml);
						 
				}	
			}
			
		}
		function ShowErros(sErrors)
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";
		}

		function HideErrors()
		{
			if(document.all("divErrors").style.display=="block")
			{
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";
			document.all("s1").innerText="Show Errors";
			}
			else
			{
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("s1").innerText="Hide Errors";
			}
		}

		function cmdGoToGroupCodes_onClick()
		{
			var BillSchemeCode = trim(document.all("txtBillSchemeCode").value);
			var BillSchemeName = trim(document.all("txtBillSchemeName").value);
			var StartDate = trim(document.all("txtStartDate").value) ;
			var EndDate = trim(document.all("txtEndDate").value);
			var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText; 
			var Errors ="";
			
			if(BillSchemeCode.length == 0) 
				Errors = Errors + "<LI> Invalid Entry, Missing Bill Scheme Code";
			else
			{
				var scm = (BillSchemeCode * 1);
				if(BillSchemeCode/BillSchemeCode == 1)
					Errors = Errors + "<LI> Invalid Entry, Bill scheme code cannot be numeric";
				else
				{
					if(scm == 0)
					{
						Errors = Errors + "<LI> Invalid Entry, Bill scheme code cannot be numeric";
					}				
				}	
			}
				
		
			if(BillSchemeName.length == 0) 
				Errors = Errors + "<LI> Invalid Entry, Missing Bill Scheme Name";
	
			
			if(StartDate == 'dd/mm/yyyy') 
				Errors = Errors + "<LI> Missing Scheme Start Date.";
	
			if(!ValidateDate(StartDate))
				Errors = Errors + "<LI> Invalid Scheme Start Date.";
			
			if(EndDate != 'dd/mm/yyyy') 
			{			
				if(!ValidateDate(EndDate))
				{
					Errors = Errors + "<LI> Invalid Scheme End Date.";			
				}
				else
				{
					if(!compareDates(StartDate,EndDate))
						Errors = Errors + "<LI> End Date Must be Greater than Start Date";			
				}
					
			}
			if(Errors != "")
			{
				ShowErros(Errors);
				Errors="";
				return false;
			}
			else
			{
				HideErrors();
				Errors="";
				/*Nxt3();
				if(!getFinalXml())
					return false;
				document.all("hdnUpdate").value="TRUE";
				*/
				return true;
			}
			//document.all("divGroupCodes").style.display ="inline";
			//document.all("rowBillScheme").style.display ="none";
		}
		function cmdGoBackToBillSchHeader_onClick()
		{
			
			if(document.all("hdnIsSchemeReleased").value=='Y' && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkGroupCode")
					{
							document.all(i).disabled=false;
					}
				}
			 }
		}
		function cmdGoNextToQuestions_onClick()
		{
			var csvGroupCode="";
	
			if(document.all("hdnIsSchemeReleased").value=='Y' && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkGroupCode")
					{
							document.all(i).disabled=false;
					}
				}
			 }
			
			csvGroupCode = document.getElementsByName("chkGroupCode");
			var cnt = 0;
			for(var i=0; i < csvGroupCode.length;i++)
			{
				if(csvGroupCode(i).checked)
					cnt++;
			}
			//alert("cnt:"+cnt);
			if(cnt == 0)
			{	
				alert("Please select atleast one Group Code.");
				return false;
			}
			else
				return true;
				
			//document.all("trGroupCodes").style.display ="none";
			//document.all("trQuestions").style.display ="inline";
		}
		function cmdGoBackToGroupCode_onClick()
		{
			
			if(document.all("hdnIsSchemeReleased").value=='Y' && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkGroupCodeQts")//
					{
							document.all(i).disabled=false;
					}
				}
			}
		}
		function cmdGoNextToCRDB_onClick()
		{
			if(document.all("hdnIsSchemeReleased").value=='Y' && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkGroupCodeQts")//
					{
							document.all(i).disabled=false;
					}
				}
			}
		}
		function cmdGoBackToQuestions_onClick()
		{
			if(document.all("hdnIsSchemeReleased").value=='Y'  && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkEventCode" || ele.name=="chkCancel" || ele.name=="chkReject" || ele.name=="chkBonded" || ele.name=="chkDiscounted" || ele.name=="chkSelectAll")//
					{
							document.all(i).disabled=false;
					}
				}
			}
		}
		function cmdGoNextToSchemeDtls_onClick()
		{

			var csvEventCode="";
			csvEventCode = document.getElementsByName("chkEventCode");
			var cnt = 0;
			
			if(document.all("hdnIsSchemeReleased").value=='Y'  && document.all("hdnIsBillGenerated").value=='Y')
			{
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkEventCode" || ele.name=="chkCancel" || ele.name=="chkReject" || ele.name=="chkBonded" || ele.name=="chkDiscounted" || ele.name=="chkSelectAll")//
					{
							document.all(i).disabled=false;
					}
				}
			}
			
			for(var i=0; i < csvEventCode.length;i++)
			{
				
				if(csvEventCode(i).checked)
				{
					cnt++;
				}
			}
		
			if(cnt == 0)
			{	
				alert("No event selected, Please select atleast one event.");
				return false;
			}
			else
				return true;
		}
		function cmdGoBackToCRDB_onClick()
		{	
			if(document.all("hdnIsSchemeReleased").value=='Y'  && document.all("hdnIsBillGenerated").value=='Y')
			{
			
			  for(var i=0;i<document.all.length;i++)
				{
					var ele=document.all(i);
					if(ele.name=="chkEventDetail")//
					{
							document.all(i).disabled=false;
					}
				}
			}
			if(document.all("hdnIsSchemePresent").value == "N")
			{
				var RetVal = confirm("All entered details will be discarded, are you sure you want to go to previous step?");
				return RetVal;
			}
			/*
			var csvEventDetail="";
			csvEventDetail = document.getElementsByName("chkEventDetail");
			var cnt = 0;
			for(var i=0; i < csvEventDetail.length;i++)
			{
				if(csvEventDetail(i).checked)
					cnt++;
			}
			//alert("cnt:"+cnt);
			if(cnt == 0)
			{	
				alert("Please select atleast one Scheme Details option.");
				return false;
			}
			else
				return true;
			*/	
			//document.all("trCRDB").style.display ="inline";
			//document.all("trSchemeDetails").style.display ="none";
		}
		function cmdSave_onClick()
		{
			var sErrors = "";
			var StartDate = trim(document.all("txtStartDate").value) ;
			var EndDate = trim(document.all("txtEndDate").value);

			if(StartDate == 'dd/mm/yyyy') 
				sErrors = sErrors + "<LI> Missing Scheme Start Date.";
	
			if(!ValidateDate(StartDate))
				sErrors = sErrors + "<LI> Invalid Scheme Start Date.";
			
			if(EndDate != 'dd/mm/yyyy') 
			{			
				if(!ValidateDate(EndDate))
				{
					sErrors = sErrors + "<LI> Invalid Scheme End Date.";			
				}
				else
				{
					if(!compareDates(StartDate,EndDate))
						sErrors = sErrors + "<LI> End Date Must be Greater than Start Date";			
				}
					
			}
			
			var cnt = 0;
			var csvEventDetail="";
			csvEventDetail = document.getElementsByName("chkEventDetail");
			var csvEvtName="";
			csvEvtName = document.getElementsByName("txtEvtName");
			var csvMinCharge = "";
			csvMinCharge = document.getElementsByName("txtChargeMin");
			var csvMaxCharge = "";
			csvMaxCharge = document.getElementsByName("txtChargeMax");
			var csvCharge = "";
			csvCharge = document.getElementsByName("txtCharge");
			var csvExtraCharge = "";
			csvExtraCharge = document.getElementsByName("txtExtraCharge");
			var csvMinFreq = "";
			csvMinFreq = document.getElementsByName("txtFreqMin");
			var csvMaxFreq  = "";
			csvMaxFreq = document.getElementsByName("txtFreqMax");
			var csvFreqType  = "";
			csvFreqType = document.getElementsByName("lstFreqType");
			var csvChargeType ="";
			csvChargeType =document.getElementsByName("lstChargeType");
			
			var csvpreference ="";
			csvpreference =document.getElementsByName("txtPreference");
			
			var FinalSlabDetails="<CompleteSlabDetails>";
			var FinalTargetClientsDetails="<CompleteTargetClientDetails>";
			var csvPreference1="";
			for(var i=0; i < csvEventDetail.length;i++)
			{
				if(csvEventDetail(i).checked)
				{
					try{
					var Preference=csvpreference(i).value;
					if(Preference != "")
					{
						if(csvPreference1.indexOf(Preference)!= -1)
						{
						alert("Preference " +Preference +" is already used." );
						return false; 	
						}
						csvPreference1 += csvpreference(i).value+",";
						
						}
					}
					catch(e){}
				}
			}
			
			for(var i=0; i < csvEventDetail.length;i++)
			{
				if(csvEventDetail(i).checked)
				{
					cnt++;
					var EvtCode = csvEventDetail(i).title;//document.getElementsByName("chkEventDetail").title;
					var EvtName = csvEvtName(i).value;
					var ChargeMin = csvMinCharge(i).value;
					var ChargeMax = csvMaxCharge(i).value;
					var Charge = csvCharge(i).value;
					var ExtraCharge = csvExtraCharge(i).value;
					var FreqType = csvFreqType(i).value;
					var FreqMin = csvMinFreq(i).value;
					var FreqMax = csvMaxFreq(i).value;
					var ChargeType = csvChargeType(i).value;
					var Preference=csvpreference(i).value;
					//var DPID = csvDPID(i).value;
				//	var ClientId = csvClientID(i).value;
					
					/*if((Charge == 0) ||(Charge == ''))
					{
						sErrors = sErrors +"<LI>"+ EvtName + " : Charge cannot be zero.";
					}*/
					if (
							(parseInt(EvtCode)  >= 1000 && parseInt(EvtCode)  <= 3999 ) ||
							(parseInt(EvtCode)  >= 7000 && parseInt(EvtCode)  <= 8999 )
						)
					{
						if(Preference == "")
						{
							sErrors = sErrors +"<LI>"+ EvtName + " : Preference not set for special event.";
						}
					}
					if(ChargeType != "A")
					{
						if (EvtCode!='1001')
						{
							if((Charge == ''))
							{
								if(( ExtraCharge == 0) ||(ExtraCharge == ''))
								{
									sErrors = sErrors +"<LI>"+ EvtName + " : Enter Charge or Additional Charge Details.";
								}
								else
								{
									csvCharge(i).value = ExtraCharge;
								}
							}
						}
						if (EvtName=='')
						{
							sErrors = sErrors +"<LI>"+" Event Name Can Not Be Blank ";
						}
						if (EvtCode =='1001')
						{
							if(((Charge*1) > 0) ||((Charge*1) < 0) )
							{
								sErrors = sErrors +"<LI>"+ EvtName + " : Charge for Free Event Should be Zero";
							}
							if((( ExtraCharge*1) > 0) ||(( ExtraCharge*1) < 0) )
							{
								sErrors = sErrors +"<LI>"+ EvtName + " : ExtraCharge for Free Event Should be Zero";
							}
						}		
						if(((ChargeMin) *1)  > ((ChargeMax)*1))
						{
							if (ChargeMax==0 || ChargeMax=='')
							{
								SetDefaultMaxCharge(EvtCode);
							}
							else
							{
							
							sErrors =  sErrors +"<LI>"+ EvtName + " : Min charge cannot be greater than Max charge.";
							}   
						}
					
						ChargeMax = csvMaxCharge(i).value;		
						if (ChargeType=="P")
						{
							if( (ChargeMin * 1)  > (ChargeMax * 1)  )
							{
							sErrors =  sErrors +"<LI>"+ EvtName + " :  Min Charge cannot be greater than Max charge ";
							}
						}
						
						try{
						if(document.all("hdnTargetClients"+EvtCode).value != "")
							FinalTargetClientsDetails = FinalTargetClientsDetails + unescape(document.all("hdnTargetClients"+EvtCode).value); 
						else
							sErrors =  sErrors +"<LI>"+ EvtName + " :  Target Client Details not specified.";
						}
						catch(e){}
					}
					if(ChargeType == "A")
					{
						if(document.all("hdnSlabDetails"+EvtCode).value != "")
							FinalSlabDetails = FinalSlabDetails + unescape(document.all("hdnSlabDetails"+EvtCode).value); 
						else
							sErrors =  sErrors +"<LI>"+ EvtName + " :  Slab Details not specified.";
					}
					
					if(FreqType == "N")
					{
						if( ( FreqMin.length > 0 && FreqMin != 0 )|| 
						    ( FreqMax.length > 0 && FreqMax != 0 )
						   )
						{
							sErrors =  sErrors +"<LI>"+ EvtName + " :Please Select Freq Type, if you want to enter Min/Max Freq.";
						}
					}
					if(FreqType != "N")
					{
					
						if(parseInt(FreqMin)  > parseInt(FreqMax))
						{
							sErrors =  sErrors +"<LI>"+ EvtName + " : Min Freq cannot be greater than Max Freq.";
						}
					}	
					
					
				}
				
			}
			FinalSlabDetails = FinalSlabDetails + "</CompleteSlabDetails>";
			FinalTargetClientsDetails = FinalTargetClientsDetails + "</CompleteTargetClientDetails>";    
			document.all("hdnCompleteSlabDetails").value = escape(FinalSlabDetails);
			document.all("hdnTargetClienDetails").value = escape(FinalTargetClientsDetails);
			if(cnt == 0)
			{	
				sErrors =  sErrors +"<LI>"+ "Please select atleast one Scheme Details option.";
			}	
						
			if(sErrors != "")
			{
				ShowErros(sErrors);
				sErrors="";
				return false;
			}
			else
			{
				HideErrors();
				sErrors="";
				return true;
			}
			
			
			
		}
		function SetDefaultMaxCharge()
		{
			
			if(confirm("Max Charge for some event is not set.Do you want to set to default value[999999]. Press Ok to continue"))
			{
				csvEventDetail = document.getElementsByName("chkEventDetail");
				var csvEvtName="";
				csvEvtName = document.getElementsByName("txtEvtName");
				var csvMinCharge = "";
				csvMinCharge = document.getElementsByName("txtChargeMin");
				var csvMaxCharge = "";
				csvMaxCharge = document.getElementsByName("txtChargeMax");
				var csvCharge = "";
				csvCharge = document.getElementsByName("txtCharge");
			
			for(var i=0; i < csvEventDetail.length;i++)
			{
				if(csvEventDetail(i).checked)
				{
				    if (csvMinCharge(i).value!="" && csvMinCharge(i).value!= 0 )
				    {
					if (csvMaxCharge(i).value=="" || csvMaxCharge(i).value== 0 )
						{
							csvMaxCharge(i).value="999999.00";
							UpdateEventDetails(csvEventDetail(i).title,csvMaxCharge(i));
						}
					 }
				}
				
			}
			}
			else
			{
			  HideErrors();
			  sErrors="";
			  return 0;
			}
				
		}
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();">
		<DIV id="DIV3" style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="Bill_Scheme_Defination" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD colSpan="4">
							<DIV class="PageTitle" id="Div1" style="DISPLAY: inline" runat="server"><FONT color="#3366ff"><STRONG><asp:label id="lblTitle" runat="server" CssClass="pagetitle" Width="406px">Bill Scheme Definition</asp:label></STRONG></FONT></DIV>
						</TD>
					</TR>
					<TR>
						<TD colSpan="4"><asp:label id="lblMessage" runat="server" CssClass="clsMsg" ForeColor="#C00000"></asp:label></TD>
					</TR>
				</TABLE>
				<table style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
					width="100%">
					<TR>
						<TD>
							<table width="100%">
								<TR id="rowBillScheme">
									<TD colSpan="8">
										<div id="Div2" runat="server">
											<table id="divSchemeHeader" width="100%" runat="server">
												<tr>
													<td colSpan="8">
														<table id="tblSchemeOtherDetails">
															<tr>
																<td colSpan="8"><INPUT class="InputButton" id="cmdToggleHeader" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
																		onclick="cmdToggleHeader_Onclick(this.value)" type="button" value="+" name="cmdSchemeSearch" runat="server">
																</td>
															</tr>
															<tr>
																<td width="100">Code &amp; Name</td>
																<td style="WIDTH: 235px" width="235"><input class="inputtext" onkeypress="eventHandler('SLIP')" id="txtBillSchemeCode" onblur="return getBillSchemeName(this.value);"
																		style="WIDTH: 64px; HEIGHT: 20px" tabIndex="1" type="text" maxLength="2" size="5" name="txtBillSchemeCode" runat="server"><font color="red">
																	</font><input class="inputtext" onkeypress="eventHandler('STRING')" id="txtBillSchemeName" style="WIDTH: 136px; HEIGHT: 20px"
																		tabIndex="2" type="text" maxLength="20" size="17" name="txtBillSchemeName" runat="server"><font color="red">
																		*</font></td>
																<td style="WIDTH: 75px" width="75">Date From</td>
																<td style="WIDTH: 130px" width="130"><INPUT class="inputtext" id="txtStartDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
																		tabIndex="3" type="text" maxLength="10" value="dd/mm/yyyy" name="txtStartDate" runat="server"><font color="red">*</font>&nbsp;&nbsp;To</td>
																<td colSpan="4"><INPUT class="inputtext" id="txtEndDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
																		tabIndex="4" type="text" maxLength="10" value="dd/mm/yyyy" name="txtEndDate" runat="server"></td>
															</tr>
															<TR>
																<TD width="100">Scheme Type</TD>
																<TD style="WIDTH: 240px" width="240"><SELECT id="lstSchemeType" style="WIDTH: 183px" tabIndex="5" onchange="lstSchemeType_onchange();"
																		name="lstSchemeType" runat="server">
																		<OPTION value="Regular" selected>Regular</OPTION>
																		<OPTION value="Advance">Advance</OPTION>
																		<OPTION value="Deposit">Deposit</OPTION>
																	</SELECT></TD>
																<TD style="WIDTH: 116px" width="116">Amount</TD>
																<TD colSpan="5"><INPUT class="inputtext" onkeypress="eventHandler('AMOUNT')" id="txtAmount" style="WIDTH: 80px; HEIGHT: 20px"
																		tabIndex="6" type="text" maxLength="8" size="8" name="txtAmount" runat="server"></TD>
															</TR>
															<TR>
																<TD>Scheme&nbsp; Change</TD>
																<TD style="WIDTH: 240px"><SELECT id="lstSchemeChange" style="WIDTH: 183px" tabIndex="7" onchange="lstSchemeChange_onchange()"
																		name="lstSchemeChange" runat="server">
																		<OPTION value="M" selected>Manual</OPTION>
																		<OPTION value="D">Auto-Based on Date</OPTION>
																		<OPTION value="T">Auto-Based on Max Transactons</OPTION>
																		<OPTION value="H">Auto-Based on Holding Limit</OPTION>
																	</SELECT></TD>
																<TD style="WIDTH: 116px">Alternate Scheme</TD>
																<TD colSpan="5"><INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtAlternateSchemeCode"
																		style="WIDTH: 34px; HEIGHT: 20px" tabIndex="8" type="text" maxLength="2" onchange="ClearDescription('txtAltSchemeName');"
																		size="1" name="txtAltSchemeCode" runat="server">&nbsp; <INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtAltSchemeName" style="WIDTH: 140px; HEIGHT: 20px"
																		tabIndex="9" readOnly type="text" maxLength="20" name="txtAltSchemeName" runat="server">&nbsp;
																	<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemes()"
																		tabIndex="10" type="button" value="..." name="cmdSchemeSearch"></TD>
															</TR>
															<TR id="rowHoldingLimit" style="DISPLAY: none">
																<TD>Holding Limit</TD>
																<TD style="WIDTH: 240px" colSpan="7"><INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtHoldingLimit" style="WIDTH: 80px; HEIGHT: 20px"
																		tabIndex="11" type="text" maxLength="8" size="8" name="txtHoldingLimit" runat="server"></TD>
															</TR>
															<TR id="rowMaxTrans" style="DISPLAY: none">
																<TD>Max Transactions</TD>
																<TD style="WIDTH: 240px"><INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtMaxTransactions" style="WIDTH: 80px; HEIGHT: 20px"
																		tabIndex="12" type="text" maxLength="8" size="8" name="txtMaxTransactions" runat="server"></TD>
																<TD style="WIDTH: 116px">For</TD>
																<TD colSpan="5"><SELECT id="lstFor" style="WIDTH: 183px" tabIndex="13" name="lstFor" runat="server">
																		<OPTION value="R" selected>Regular</OPTION>
																	</SELECT></TD>
															</TR>
															<TR>
																<TD>Statement Freq.</TD>
																<TD style="WIDTH: 240px"><SELECT id="lstFreeStatFreq" style="WIDTH: 183px" tabIndex="14" name="lstFreeStatFreq" runat="server"></SELECT></TD>
																<td>Copy&nbsp;Scheme</td>
																<td colSpan="5"><INPUT class="InputText" onkeypress="eventHandler('STRING')" id="txtSchemeCode" onblur="txtSchemeCode_onBlur();"
																		style="WIDTH: 34px; HEIGHT: 20px" tabIndex="15" type="text" maxLength="2" size="10" name="txtSchemeCode"
																		runat="server">&nbsp; <INPUT class="inputtext" id="txtSourceSchemeDesc" style="WIDTH: 140px; HEIGHT: 20px" tabIndex="16"
																		readOnly type="text" maxLength="30" size="13" name="txtSourceSchemeDesc" runat="server">&nbsp;
																	<INPUT class="InputButton" id="Button1" style="WIDTH: 20px; HEIGHT: 20px" onclick="getBillSchemesSource()"
																		tabIndex="17" type="button" value="..." name="cmdSchemeSearch">&nbsp;<INPUT class="inputbutton" id="cmdCopyDetails" style="WIDTH: 35px; HEIGHT: 20px" accessKey="n"
																		onclick="return ValidateEntryForCopyDtls();" tabIndex="18" type="submit" value="Copy" name="cmdCopyDetails" runat="server"></td>
															</TR>
														</table>
														<INPUT id="hdnFlag" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnFlag"
															runat="server"> <INPUT id="hdnSelectedGroupCodes" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnSelectedGroupCodes" runat="server"><INPUT id="hdnSelectedQueryCodes" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnSelectedQueryCodes" runat="server"><INPUT id="hdnCsvCRBD" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnCsvCRBD"
															runat="server"><INPUT id="hdnIsSchemePresent" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnIsSchemePresent" runat="server"><INPUT id="hdnIsSchemeReleased" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnIsSchemeReleased" runat="server"><INPUT id="hdnIsBillGenerated" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnIsBillGenerated" runat="server"><INPUT id="hdnSchemeCode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
															runat="server"><INPUT id="hdnCompleteSlabDetails" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnCompleteSlabDetails" runat="server"><INPUT id="hdnTargetClienDetails" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnTargetClienDetails" runat="server"><INPUT id="hdnSelectedClient" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
															name="hdnSelectedClient" runat="server"><INPUT id="hdnExServiceTax" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1" name="hdnExServiceTax"
															runat="server"></td>
												</tr>
												<tr>
													<td align="right" colSpan="8"><INPUT class="inputbutton" id="cmdGoToGroupCodes" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
															onclick="return cmdGoToGroupCodes_onClick();" tabIndex="19" type="submit" value="Next" name="cmdGoToGroupCodes"
															runat="server">
													</td>
												</tr>
											</table>
										</div>
									</TD>
								</TR>
								<tr id="trGroupCode" runat="server">
									<td>
										<table id="divGroupCode" width="100%" runat="server" name="divGroupCode">
											<tr>
												<td style="HEIGHT: 57px" colSpan="2"><asp:xml id="xmlSchemeEventGroup" runat="server" TransformSource="css/SchemeEventGroup.xslt"></asp:xml></td>
											</tr>
											<tr>
												<td><b><asp:label id="lblStep2SchLbl" runat="server" Width="56px">Scheme</asp:label><asp:label id="lblStep2SchCodeDesc" runat="server" Width="104px"></asp:label>Step 
														2 Of 5 : Select Charges are to be billed through this scheme?</b>
												</td>
												<td align="right"><INPUT class="inputbutton" id="cmdGoBackToBillSchHeader" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="n" onclick="return cmdGoBackToBillSchHeader_onClick();" type="submit" value="Prev" name="cmdGoBackToBillSchHeader"
														runat="server"><INPUT class="inputbutton" id="cmdGoNextToQuestions" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="n" onclick="return cmdGoNextToQuestions_onClick();" type="submit" value="Next" name="cmdGoNextToQuestions"
														runat="server">
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr id="trQuestions">
									<td>
										<table id="divQuestions" width="100%" runat="server">
											<tr>
												<td colSpan="2"><asp:xml id="xmlSchemeEventGroupQuestions" runat="server" TransformSource="css/SchemeEventGroupQuestions.xslt"></asp:xml></td>
											</tr>
											<tr>
												<td><b><asp:label id="lblStep3SchLbl" runat="server" Width="56px">Scheme</asp:label><asp:label id="lblStep3SchCodeDesc" runat="server" Width="104px"></asp:label>Step 
														3 Of 5 : Please Answer the above questions for charge event selection.</b>
												</td>
												<td align="right"><INPUT class="inputbutton" id="cmdGoBackToGroupCode" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="p" onclick="return cmdGoBackToGroupCode_onClick();" type="submit" value="Prev" name="cmdGoBackToGroupCode"
														runat="server"><INPUT class="inputbutton" id="cmdGoNextToCRDB" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
														onclick="cmdGoNextToCRDB_onClick();" type="submit" value="Next" name="cmdGoNextToCRDB" runat="server">
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr id="trCRDB">
									<td>
										<table id="divCRDB" width="100%" runat="server">
											<tr>
												<td colSpan="2"><asp:xml id="xmlCRBDSelection" runat="server" TransformSource="css/SchemeCRBDSelection.xslt"></asp:xml></td>
											</tr>
											<tr>
												<td><b><B><asp:label id="lblStep4SchLbl" runat="server" Width="56px">Scheme</asp:label></B><asp:label id="lblStep4SchCodeDesc" runat="server" Width="104px"></asp:label>Step 
														4 Of 5 : Select&nbsp;Rejection,Cancellation,
														<br>
														&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Bond, Discount 
														charging.</b>
												</td>
												<td align="right"><INPUT class="inputbutton" id="cmdGoBackToQuestions" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="p" onclick="return cmdGoBackToQuestions_onClick();" type="submit" value="Prev" name="cmdGoBackToQuestions"
														runat="server"> <INPUT class="inputbutton" id="cmdGoNextToSchemeDtls" style="WIDTH: 80px; HEIGHT: 20px"
														accessKey="n" onclick="return cmdGoNextToSchemeDtls_onClick();" type="submit" value="Next" name="cmdGoNextToSchemeDtls"
														runat="server">
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr id="trSchemeDetails">
									<td>
										<table id="divSchemeDetails" width="100%" runat="server">
											<tr>
												<td colSpan="2"><asp:xml id="xmlSchemeEventDetails" runat="server" TransformSource="css/SchemeEventDetails.xslt"></asp:xml></td>
											</tr>
											<tr>
												<td><b><asp:label id="lblStep5SchLbl" runat="server" Width="56px">Scheme</asp:label><B><B><asp:label id="lblStep5SchCodeDesc" runat="server" Width="96px">Scheme</asp:label></B></B>Step 
														5 Of 5 : Update Charge Details</b>
												</td>
												<td align="right"><INPUT class="inputbutton" id="cmdGoBackToCRDB" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p"
														onclick="return cmdGoBackToCRDB_onClick();" type="submit" value="Prev" name="cmdGoBackToCRDB" runat="server"><INPUT class="inputbutton" id="cmdSave" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n"
														onclick="return cmdSave_onClick();" type="submit" value="Save" name="cmdSave" runat="server">
												</td>
											</tr>
										</table>
									</td>
								</tr>
								<tr>
									<td colSpan="2"></td>
								</tr>
							</table>
						</TD>
					</TR>
				</table>
				</TD></TR></TABLE></TD></TR></TABLE></form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; OVERFLOW: auto; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; OVERFLOW: auto; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
		<script> 
			
		</script>
	</body>
</HTML>

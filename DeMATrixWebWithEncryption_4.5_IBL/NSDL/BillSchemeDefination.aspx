<%@ Page language="c#" Codebehind="BillSchemeDefination.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.BillSchemeDefination" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>BillSchemeDefination</title>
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
		var LastBtn = "";
		//----------------------------
		var xmlDoc = new ActiveXObject("MSXML2.DOMDocument");
		
		xmlDoc.async = false;
		//---------------------------
		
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
	
	function setLastBtn(BtnName)
	{
	LastBtn = BtnName;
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

	function fillEventListForClassicMode()
	{
		var Events = xmlDoc.selectNodes("GROUPS/*/EVENT");
		
		var mlstClassicEvents = document.all("lstClassicEvents");//document.getElementById(lstClassicEvents);
		var OptionSize = mlstClassicEvents.options.length-1 ;
		
		for (var i= OptionSize; i>=0; i--)		  
			mlstClassicEvents.remove(i);			

		for(var j = 0; j <  Events.length ; j++)
		{
			var Event = Events(j);
			var EvtCode = Event.getAttribute("EvtCode");
			var EvtDescr = Event.text;
			
			newoption = document.createElement("OPTION");			
			newoption.value = EvtCode;										
			newoption.text = EvtDescr;			
			mlstClassicEvents.add(newoption);				
		}	
		
		lstClassicEvents_onchange(mlstClassicEvents);
	}
	
	function lstClassicEvents_onchange(mlstEvts)
	{
	
		var EvtCode = mlstEvts.value;
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ EvtCode +"']");
		

		var mEvtCode = EvtNode.getAttribute("EvtCode");
		document.all("txtEvtCode").value = mEvtCode;

		var mSelected = EvtNode.getAttribute("Selected");

		var mChargeType = EvtNode.getAttribute("ChargeCode");
		var mEvtType = EvtNode.getAttribute("EvtType");

		var mCancCode = EvtNode.getAttribute("CancellationCode");
		var mRejCode = EvtNode.getAttribute("RejectionCode");
		var mIsBonded = EvtNode.getAttribute("IsBonded");
		var mIsDiscounted = EvtNode.getAttribute("IsDiscounted");
	
		
		if(mEvtType != "E")
			document.all("cmdSlab").disabled = true;  
		else
			document.all("cmdSlab").disabled = false;  
			
		if(mEvtType != "P")
			document.all("cmdPeriodic").disabled = true;  
		else
			document.all("cmdPeriodic").disabled = false;  
			
		
		
		//set the rejection , bond, cancellation, bond checkboxes.
		if(mCancCode != "")
			document.all("chkClassicCanc").disabled = false;  
		else
			document.all("chkClassicCanc").disabled = true;  
		
		if(mRejCode != "")
			document.all("chkClassicRej").disabled = false;  
		else
			document.all("chkClassicRej").disabled = true;  

		if(mIsBonded != "")
			document.all("chkClassicBond").disabled = false;  
		else
			document.all("chkClassicBond").disabled = true;  

		if(mIsDiscounted != "")
			document.all("chkClassicDisc").disabled = false;  
		else
			document.all("chkClassicDisc").disabled = true;  
		
		
		//code to fill the charge types
		var mChargeType = EvtNode.getAttribute("ChargeCode");
		var sOptions="";
		var ChargeType;
		var ChargeTypes= xmlDoc.getElementsByTagName("GROUPS/CHARGETYPES/CHARGE");

		var mlstClassicChargeTypes = document.all("lstClassicChargeType");//document.getElementById(lstClassicEvents);
		var OptionSize = mlstClassicChargeTypes.options.length-1 ;
		
		for (var i= OptionSize; i>=0; i--)		  
			mlstClassicChargeTypes.remove(i);			

			for(var i=0 ; i < ChargeTypes.length ; i++)
			{	
				ChargeType = ChargeTypes.item(i);
				var mChrgCode = ChargeType.getAttribute("ChrgCode");
				var mChrgDesc = ChargeType.text;
				if((mChargeType & mChrgCode) > 0)
				{
					newoption = document.createElement("OPTION");			
					newoption.value = mChrgCode;										
					newoption.text = mChrgDesc;			
					mlstClassicChargeTypes.add(newoption);				
				}
			}
			lstChargeType_onchange(mlstClassicChargeTypes);
	}
		
	function fillFrequencyCodesForClassicFreq()
	{
			//code to fill up frequency types
			var mlstClassicFreqType = document.all("lstClassicFreqType");//document.getElementById(lstClassicEvents);
			var OptionSize = mlstClassicFreqType.options.length-1 ;
		
			for (var i= OptionSize; i>=0; i--)		  
				mlstClassicFreqType.remove(i);			

			var sOptions="";
			var FreqType;
			var FreqTypes = xmlDoc.getElementsByTagName("GROUPS/FREQUENCY_TYPES/FREQUENCY");
			 
			for(var i=0 ; i < FreqTypes.length ; i++)
			{	
			    FreqType = FreqTypes.item(i);
				var mFreqCode = FreqType.getAttribute("FreqCode");
				var mFreqDesc = FreqType.text;
				newoption = document.createElement("OPTION");			
				newoption.value = mFreqCode;										
				newoption.text = mFreqDesc;			
				mlstClassicFreqType.add(newoption);				
			}
			mlstClassicFreqType.value = "N";
			lstFreqType_onchange(mlstClassicFreqType);
	}
		
	function cmdClassicAddEvent_Onclick()
	{
		
	
	}
		
	function cmdSearchISIN_Onclick(mEvtCode)
	{
		var retVal; 
		var oArg = new Object();
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"']");
		oArg.IsinList = EvtNode.getAttribute("DiscIsinList");	retVal = window.showModalDialog("FrameDiscountedIsinList.htm",oArg); 
		if(retVal != null)
		{
		EvtNode.setAttribute("DiscIsinList",retVal.IsinList);
		}
		return;
	}		
		
	function SelectAll(chkflag)
	{

		for (var i=0;i<document.all.length;i++)
		{
		var e=document.all(i);
			if (e.name == 'chkGrpCode')
			{
			e.checked=chkflag;
			SelectGrp(e.value,chkflag); 
			}
		}
	}
			
	function cmdModify_onClick()
	{
		//alert(document.all("chkDelete").checked);
		if (RlsCount > 1 )//&& document.all("chkDelete").checked == true)
		{
			alert("Please select only one Record for modification.");	
			return false;
		}
		else
		{
			return true;
		}
	}
		function SelectGrp(GrpCode,chkflag) 
		{
		
		var EleGrp;
		var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		  for(var i=0 ; i < EleLstGrp.length ; i++)
				{	
				  if(EleLstGrp.item(i).attributes.item(0).text == GrpCode)
				  {
				  EleGrp = EleLstGrp.item(i);
				  }
				}
				
			if(chkflag==true)
			{
			 EleGrp.setAttribute("Selected","Y");
			}
			else
			{
			EleGrp.setAttribute("Selected","N");
			}
		}
		function body_onload()
		{
		
		try{
		xmlDoc.loadXML(XMLBILLSCHEME.xml);  
		}
		catch(e){}
		
		if(document.all("hdnMode").value == "MODIFY")
		{
		document.all("rowSearchBillScheme").style.display="inline";
		document.all("rowBillScheme").style.display="none";		
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="none";
		document.all("txtBillSchemeCode").readOnly=true;
		
		}
		
		}
		function showStep0()
		{
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="none";
		document.all("stp2").style.display="none";
		document.all("stp3").style.display="none";
		document.all("DivInfo").innerHTML="";
		document.all("tdQuestion").innerText="";
		}
		function BindGroupTable()
		{
		var GrpCode;
		var GrpDesc;
		var isSelected;
		var PgSize = 15;
		var ColCtr = 2;
		var MainTbl ="<table border='1' width='100%'><tr bgcolor='#aabbcc'>";
		for(var ctr=0 ; ctr < ColCtr ;ctr++)
		{
		MainTbl = MainTbl + "<td width='33%' valign='top'>";
		var tbl="<table  width='100%'>";
		var row="";
		 if(ctr==0)
		 {
		 row=row+"<tr bgcolor='silver' height='20px'><td><input type='checkbox' onclick='SelectAll(this.checked);'></td><th>Description</th>";
		}
		else
		{
		row=row+"<tr bgcolor='silver' height='20px'><th></th><th>Description</th>";
		}
		
		var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		PgSize = (EleLstGrp.length + 1) / 2;
		
		  for(var i=0 ; i < EleLstGrp.length ; i++)
				{
				if((i >= ctr * PgSize )&&(i < ((ctr/1) +1) * PgSize))
				{
				  EleGrp = EleLstGrp.item(i);
				 GrpCode= EleGrp.getAttribute("code");
				 isSelected =EleGrp.getAttribute("Selected");
				
				 GrpDesc= EleGrp.childNodes.item(0).text;
				row=row+"<tr><td><input type='checkbox' id='chkGrpCode' name='chkGrpCode' ";
				row=row+" value ='"+GrpCode+"'";
				row=row+" onclick='SelectGrp(this.value,this.checked)'";
				if(isSelected =="Y")
					row=row+" checked>"; 
				else
				 row=row+">";
				 row=row+"</td><td>"+GrpDesc+"</td>";
				 }
				 
				}
			tbl = tbl+row;
			tbl = tbl + "</table>"
		MainTbl = MainTbl + tbl;
		MainTbl = MainTbl + "</td>";	
		}
		MainTbl = MainTbl + "</tr></table>"
			document.all("DivInfo").innerHTML = MainTbl;
		}
		

		
		function f0()
		{
		document.all("stp0_0").style.display="inline";
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="none";
		document.all("stp2").style.display="none";
		document.all("stp3").style.display="none";
 		document.all("tdQuestion").innerText="";
 		document.all("DivInfo").innerHTML = "";
 		document.all("trInfo").style.display = "none";
 		document.all("tblSchemeOtherDetails").style.display = "inline";
   		}
	
		
		function f1()
		{
		BindGroupTable();
		document.all("stp0_0").style.display="none";
		document.all("stp0_1").style.display="inline";
		document.all("stp1").style.display="none";
		document.all("stp2").style.display="none";
		document.all("stp3").style.display="none";
 		document.all("tdQuestion").innerText="Which of the following Charges are billed through this scheme?";
 		document.all("trInfo").style.display = "inline";
 		document.all("tblSchemeOtherDetails").style.display = "none";
   		}
	
		function ValidateInputsStep1()
		{
			var cnt=0;
			var chkGrpCodes = document.getElementsByName("chkGrpCode");
				if(chkGrpCodes.length ==0) 
					return true;
			for(var i=0; i < chkGrpCodes.length;i++)
			{
				if(chkGrpCodes(i).checked)
					cnt++;
			}
			if(cnt == 0)
			{	
				alert("Please select one or more options");
				return false;
			}
			else
				return true;
		}
		
		function ShowQueries()
		{
		if(!ValidateInputsStep1())
			return;

		document.all("tdQuestion").innerText="Answer the following questions for further details details :"
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="inline";
		document.all("stp2").style.display="none";
		document.all("stp3").style.display="none";
		var out="";
		var EvtRow=0;
		var strTblData="<table border='1' id='tblQueries' width='100%'>";
		var EleGrp;
		var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		  for(var i=0 ; i < EleLstGrp.length ; i++)
				{	
				  if(EleLstGrp.item(i).attributes.item(1).text == 'Y')
				  {
				  EleGrp = EleLstGrp.item(i);
				 var mGrpCode = EleGrp.attributes.item(0).text;
				 
				 var mGrpName = EleGrp.childNodes.item(0).text;

				 out=BindQueries(mGrpCode,mGrpName);
				 
				 if(out != "")
					{
					EvtRow = EvtRow + 1;
					}
				 strTblData = strTblData + out ;
				
				   }
				}
			var strTblData= strTblData + "</table>"; 
			
			divInfo.innerHTML = strTblData;
			if(EvtRow == 0)
			{
				if(LastBtn != "P2")
					showEvents();
				else
					f1();
			}
		} 
		
		/*888888888*/
		function BindQueries(mGrpCode,mGrpName)
		{
		var out="";	
		var QryTbl = "<table id='TblGrpQry" + mGrpCode + "' width='100%'>";
		var QryNode = xmlDoc.selectSingleNode("GROUPS/GROUP[@code = '"+ mGrpCode+"' ]");
		out = out + "<tr bgcolor='#aabbcc'><td valign='top' width='100%'><b>Group : "+mGrpName+"</b></td></tr>";
		out = out + "<tr bgcolor='#aabbcc' width='100%'><td width='100%'>";
		var Queries = QryNode.getElementsByTagName("Query");
		if(Queries.length == 0)
			return "";
		for(var i=0; i< Queries.length;i++)
		{
		var Qry =Queries(i);
		var mQryCode = Qry.getAttribute("QryCode");
		var mQueryText = Qry.text;
		if(mQueryText == "")
		{
			out ="";
			return out;
		}
		
		QryTbl = QryTbl + "<tr><td width='10%' align='center'>"+(i+1)+"</td><td width='80%'>"+mQueryText + "</td><td width='10%'>";
		QryTbl = QryTbl + "<input type='checkBox' name='chkQry' value='"+mQryCode+"' onclick='chkQry_onclick(this.value,this.checked,"+mGrpCode+")' ";
		if(Qry.getAttribute("Selected") == "Y")
			QryTbl = QryTbl + " Checked " ;
		QryTbl = QryTbl + "></td></tr>";
		}
		QryTbl = QryTbl+ "</table>"
		
		out = out + QryTbl + "</td></tr>";
		return out;
		}
		
		
		function chkQry_onclick(mQryCode,chkFlag,mGrpCode)
		{
		
		var QryNode = xmlDoc.selectSingleNode("GROUPS/GROUP[@code = '"+ mGrpCode+"' ]/Query[@QryCode = '"+ mQryCode+"']");
		if(chkFlag)
			QryNode.setAttribute("Selected","Y");
		else
			QryNode.setAttribute("Selected","N");
		}
		/*888888888*/
		
		function showEvents()
		{
		if(!ValidateInputsStep1())
			return;

		document.all("tdQuestion").innerText="Please specify the charges for the following events :"
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="none";
		document.all("stp2").style.display="inline";
		document.all("stp3").style.display="none";
		var out="";
		var strTblData="<table border='1' id='tblSecond' width='100%'>";
				var tblHead = "<THEAD ALIGN='CENTER' BGCOLOR='SILVER'>";

				tblHead = tblHead + "<TR>";
				tblHead = tblHead + "<TH rowspan='2'></TH>";
				tblHead = tblHead + "<TH rowspan='2'>Description</TH>";
				tblHead = tblHead + "<TH rowspan='2' title='Cancellation'>C</TH>";
				tblHead = tblHead + "<TH rowspan='2' title='Rejection'>R</TH>";
				tblHead = tblHead + "<TH rowspan='2' title='Bond'>B</TH>";
				tblHead = tblHead + "<TH rowspan='2' title='Discount'>D</TH>";
				tblHead = tblHead + "<TH colspan='3'>Charge</TH>";
				tblHead = tblHead + "<TH colspan='3'>Frequency</TH>";
				tblHead = tblHead + "</TR>";
				tblHead = tblHead + "<TR>";
				tblHead = tblHead + "<TH>Type</TH>";
			 	tblHead = tblHead + "<TH>Min</TH>";
				tblHead = tblHead + "<TH>Max</TH>";
				tblHead = tblHead + "<TH>Type</TH>";
				tblHead = tblHead + "<TH>Min</TH>";
				tblHead = tblHead + "<TH>Max</TH>";
				tblHead = tblHead + "</TR>";
				tblHead = tblHead + "</THEAD>";

		
		strTblData = strTblData + tblHead;
		
		var EleGrp;
		var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		  for(var i=0 ; i < EleLstGrp.length ; i++)
				{	
				  var SubGrpCnt=0;
				  if(EleLstGrp.item(i).attributes.item(1).text == 'Y')
				  {
				  EleGrp = EleLstGrp.item(i);
				  var mGrpCode = EleGrp.getAttribute("code");
				  var GrpQry = EleGrp.getElementsByTagName("Query");
					for(var QryCnt = 0;QryCnt < GrpQry.length;QryCnt++)
					{
					var Qry = GrpQry(QryCnt);
					if(Qry.getAttribute("Selected") == "Y")
					{
					var mQryCode = Qry.getAttribute("QryCode");
					SubGrpCnt = (SubGrpCnt * 1 + mQryCode * 1);
					}
					}
					if(SubGrpCnt == 0 )
						SubGrpCnt = 1;
					 
					var SubGroups = xmlDoc.selectNodes("GROUPS/SubGrpEvents/SubGrpEvt[@GrpCode = '"+ mGrpCode +"' ]");
					
					
					
					for(var j = 0; j <  SubGroups.length ; j++)
					{
						SubGrp=SubGroups(j);
						var SubGrpNo = SubGrp.getAttribute("SubGrpCode");
						var EvtCode = SubGrp.getAttribute("EvtCode");
						var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ EvtCode+"' ]");
						
						if(SubGrpNo  == SubGrpCnt)
						{
						out=BindEventRow(EvtCode,SubGrpCnt);
						//SubGrpCnt
						strTblData = strTblData + out ;
						}
					}
				 }
			   }
			var strTblData= strTblData + "</table>"; 
			divInfo.innerHTML = strTblData;
		} 
		
		function fxx(GrpCode,SubGrpCnt)
		{
			var EleGrp;
			var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		   for(var i=0 ; i < EleLstGrp.length ; i++)
				{	
				  EleGrp = EleLstGrp.item(i);
				  var mGrpCode = EleGrp.getAttribute("code");
				  if(mGrpCode == GrpCode)
				  {
				  var GrpQry = EleGrp.getElementsByTagName("Query");
					for(var QryCnt = 0;QryCnt < GrpQry.length;QryCnt++)
					{
						var Qry = GrpQry(QryCnt);
						var mQryCode = Qry.getAttribute("QryCode");
						if((mQryCode & SubGrpCnt) > 0)
						{
						Qry.setAttribute("Selected","Y");
						}
					}
				  }
				}
		}
		
		function showEvents1()
		{
		removeAllUnSelectedBondDisEvents();
		var out="";
		var strTblData="<table border='1' id='tblThird'>";
				var tblHead = "<THEAD ALIGN='CENTER' BGCOLOR='SILVER'>";

				tblHead = tblHead + "<TR>";
				//tblHead = tblHead + "<TH rowspan='2'>Event</TH>";
				tblHead = tblHead + "<TH rowspan='2'>Description</TH>";
				tblHead = tblHead + "<TH colspan='3'>Charge</TH>";
				tblHead = tblHead + "<TH rowspan='2'>Charge</TH>";
				tblHead = tblHead + "<TH colspan='3'>Frequency</TH>";
				tblHead = tblHead + "<TH rowspan='2'>Extra Charges</TH>";
				tblHead = tblHead + "<TH rowspan='2'></TH>";
				tblHead = tblHead + "</TR>";
				tblHead = tblHead + "<TR>";
				tblHead = tblHead + "<TH>Type</TH>";
				tblHead = tblHead + "<TH>Min</TH>";
				tblHead = tblHead + "<TH>Max</TH>";
				tblHead = tblHead + "<TH>Type</TH>";
				tblHead = tblHead + "<TH>Min</TH>";
				tblHead = tblHead + "<TH>Max</TH>";
				tblHead = tblHead + "</TR>";
				tblHead = tblHead + "</THEAD>";

		
		strTblData = strTblData + tblHead;
		
		var TblRows =""; 
		var EleGrp;
		var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		  for(var i=0 ; i < EleLstGrp.length ; i++)
				{	
				  if(EleLstGrp.item(i).attributes.item(1).text == 'Y')
				  {
				  EleGrp = EleLstGrp.item(i);
				 var mGrpCode = EleGrp.attributes.item(0).text;
				  
			//	  TblRows = getEvents(mGrpCode);
			//	  strTblData = strTblData +  TblRows ;
				   }
				}
				  TblRows = getEvents();
				  strTblData = strTblData +  TblRows ;
			
			 strTblData= strTblData + "</table>"; 
			
			divInfo.innerHTML = strTblData;
			
		}
		
		function getEvents()
		{
		var EleGrp;
		var TblRows =""; 
		var EleLstGrp = xmlDoc.getElementsByTagName("GROUP");
		  for(var i=0 ; i < EleLstGrp.length ; i++)
				{	
				  var SubGrpCnt=0;
				  if(EleLstGrp.item(i).attributes.item(1).text == 'Y')
				  {
				  EleGrp = EleLstGrp.item(i);
				  var mGrpCode = EleGrp.getAttribute("code");
				  var GrpQry = EleGrp.getElementsByTagName("Query");
				   var SubGroups = xmlDoc.selectNodes("GROUPS/SubGrpEvents/SubGrpEvt[@GrpCode = '"+ mGrpCode +"' ]");
				   TblRows = TblRows +getEvents1(mGrpCode);
				 }
			   }
			   return TblRows;
		}
		
		
		function getEvents1(mGrpCode)
		{
		var TblRows =""; 
	
		var EvtNodes = xmlDoc.selectNodes("GROUPS/*/EVENT[@GrpCode = '"+ mGrpCode +"' and @Selected = 'Y'  ]");
		for(var i=0; i < EvtNodes.length ;i++)
		{

		var EvtCode = EvtNodes(i).getAttribute("EvtCode");

		//if((EvtCode /1 ) > 1000)
			TblRows = TblRows + BindEventRow3(EvtCode);
		}
		return TblRows;
		}
		
		function BindEventRow3(EvtCode)
		{
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ EvtCode +"']");
		
		var mSelected = EvtNode.getAttribute("Selected");

		if(mSelected == "N")
			return "";
		
		var mEvtCode = EvtNode.getAttribute("EvtCode");
		var mChargeType = EvtNode.getAttribute("ChargeCode");
		
		ChargeType = EvtNode.getAttribute("ChargeType");
		var mEvtType =  EvtNode.getAttribute("EvtType");
		Charge = EvtNode.getAttribute("Charge");

		MinCharge =EvtNode.getAttribute("MinCharge");
		MaxCharge =EvtNode.getAttribute("MaxCharge");
		

		FreqType = EvtNode.getAttribute("FreqType");
		FreqMinCharge =EvtNode.getAttribute("FreqMinCharge");
		FreqMaxCharge =EvtNode.getAttribute("FreqMaxCharge");
		AdditionalCharges = EvtNode.getAttribute("AdditionalCharges");
		
		var out="";
		out = out + "<tr bgcolor='#aabbcc'>";
		
		//out = out + "<td id='tdEvtCode'>";
		//out = out + EvtNode.getAttribute("EvtCode");
		//out = out + "</td>";
		
		out = out + "<td id='tdEvtDesc' title='";
		out = out + EvtNode.getAttribute("EvtCode");
		out = out + "'>";
		out = out + "<font size='1' id='fntDesc'>";
		out = out + EvtNode.text;
		out = out + "</font>";
		out = out + "</td>";
		
	
		var ChargeTypes = fillChargeType(mEvtCode,mChargeType);
		
		var ChargeReadOnlyFlag = '';
		if(ChargeType != '')
		ChargeTypes= ChargeTypes.replace(ChargeType+"'",ChargeType+"' selected");
		
		if(ChargeType == '2')
		ChargeReadOnlyFlag = 'readOnly';
		
		/*if change chage types in case of canc or rej evnts */
		if(ChargeType != '')
		{
			if((mChargeType & ChargeType) == 0)
			{
			if(checkFlatCharge(mEvtCode,mChargeType)) 
				ChargeReadOnlyFlag = 'readOnly';
			}
		}
		

		out = out + "<td>";
		out = out + "<select id='lstChargeType' style='width=60px' onchange='lstChargeType_onchange(this)'>" + ChargeTypes + "</select>";
		out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtMinCharge' size='6'  maxLength='9'   "+ ChargeReadOnlyFlag +" value='" + MinCharge + "' onkeypress='ValidateChargeDetails(this);'/>";
		out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtMaxCharge' size='6'  maxLength='9'   "+ ChargeReadOnlyFlag +" value='" + MaxCharge + "' onkeypress='ValidateChargeDetails(this);' />";
		out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtCharge' size='6'    maxLength='9'   value='" + Charge + "' onkeypress='ValidateChargeDetails(this);' />";
		if(mEvtType == "E")
			out = out + "<input type='button' value='S' title='Slab Details' class='inputbutton' onclick='ShowSlabDetails("+mEvtCode+");'>";
		out = out + "</td>";
		
		var FreqReadOnlyFlag = '';
		var FreqTypes = fillFreqTypes();
		
		if(FreqType != '')
		{
			FreqTypes=FreqTypes.replace(FreqType+"'",FreqType+"' selected");
		}
		else
		{
			FreqTypes=FreqTypes.replace("'N'","'N' selected");
			FreqReadOnlyFlag = 'readOnly';
		}
		if(FreqType == 'N')
			FreqReadOnlyFlag = 'readOnly';
		
		out = out + "<td>";
		out = out + "<select  id='lstFreqType' onchange='lstFreqType_onchange(this)' >"+FreqTypes+"</select>";
		out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtFreqMinCharge' size='6'  maxLength='9'    "+FreqReadOnlyFlag+" value='" + FreqMinCharge + "' onkeypress=eventHandler('QUANTITY') />";
		out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtFreqMaxCharge' size='6'  maxLength='9'   "+FreqReadOnlyFlag+" value='" + FreqMaxCharge + "' onkeypress=eventHandler('QUANTITY') />";
		
		if(mEvtType == "P")
			out = out + "<input type='button' value='P'  title='Periodic Details' class='inputbutton' onclick='ShowPeriodicInfo("+mEvtCode+");'>";
		out = out + "</td>";

		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtAdditionalCharges' size='6'  maxLength='9'   value='" + AdditionalCharges + "' onkeypress=eventHandler('QUANTITY') />";
		out = out + "</td>";
		out = out + "<td>";
		if((mEvtCode> 1000)&&(mEvtCode< 2000))
		{
		out = out + "<input type='button' class='inputbutton' onclick='cmdSearchISIN_Onclick("+mEvtCode+");' id='cmdSearchISIN' value='I'>";
		}
		out = out + "</td>";
		out = out + "</tr>";
		return out;
		
		
		}
		
		function checkSelection(mEvtCode)
		{
		var EvtNodes = xmlDoc.selectNodes("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"' and @Selected = 'Y' ]");
		 if(EvtNodes.length == 1)
			return true;
		 else
			return false;
		 
		 
		}
		
		//bind the table structure for screen 3
		function BindEventRow(mEvtCode,mSubGrpCnt)
		{
		var out="";	
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode+"' ]");
		
		
		if(EvtNode.getAttribute("Selected")== null)
			EvtNode.setAttribute("Selected","Y");
		
		EvtNode.setAttribute("SubGrpCnt",mSubGrpCnt);
		out = out + "<tr id='row" + mEvtCode + "' bgcolor='#aabbcc'>";
		var mCancCode = EvtNode.getAttribute("CancellationCode");
		var mRejCode = EvtNode.getAttribute("RejectionCode");
		var mChargeType = EvtNode.getAttribute("ChargeCode");
		var ChargeType="";
		var Charge=EvtNode.getAttribute("Charge");
		var MinCharge="";
		var MaxCharge="";
		var FreqDtls="";
		var FreqType="";
		var FreqMinCharge="";
		var FreqMaxCharge="";
		
		//var ChargeDtls = qry.getElementsByTagName("CHARGE_DETAILS");
		//if(ChargeDtls.length > 0)
		{
		ChargeType = EvtNode.getAttribute("ChargeType");
		var mEvtType = EvtNode.getAttribute("EvtType");
		Charge = EvtNode.getAttribute("Charge");
		MinCharge =EvtNode.getAttribute("MinCharge");
		MaxCharge =EvtNode.getAttribute("MaxCharge");
		}
		
		//FreqDtls = qry.getElementsByTagName("FREQUENCY_DETAILS");
		//if(FreqDtls.length > 0)
		{
		FreqType = EvtNode.getAttribute("FreqType");
		FreqMinCharge =EvtNode.getAttribute("FreqMinCharge");
		FreqMaxCharge =EvtNode.getAttribute("FreqMaxCharge");
		}
		 
		//out = out + "<td id='tdEvtCode'>";
		//out = out + EvtNode.getAttribute("EvtCode");
		//out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='checkbox' id='chkEvt' value='"+ mEvtCode +"' onclick='chkEvt_OnClick(this)' ";
		if(EvtNode.getAttribute("Selected") == "Y")
		{
			EvtNode.setAttribute("Selected","Y");
			out = out + " checked ";
		}
		else
		{
			EvtNode.setAttribute("Selected","Y");	
		}
		out = out + "/></td>";
		
				
		out = out + "<td id='tdEvtDesc' title='";
		out = out + EvtNode.getAttribute("EvtCode");
		out = out + "'>";
		out = out + "<font size='1'>";
		out = out + EvtNode.text;
		out = out + "</font>";
		out = out + "</td>";
		
		out = out + "<td>";
		if(EvtNode.getAttribute("CancellationCode") == "")
		{
			out = out + "<input type='checkbox' id='chkCanc' disabled />";
		}
		else
		{
			if(checkSelection(mCancCode))
				out = out + "<input type='checkbox' id='chkCanc' name='Canc'  value="+ mCancCode + " Checked />";
			else
				out = out + "<input type='checkbox' id='chkCanc' name='Canc'  value="+ mCancCode + "  />";
		}
		out = out + "</td>";
		
		out = out + "<td>";
		if(EvtNode.getAttribute("RejectionCode") == "")
		{
			out = out + "<input type='checkbox' id='chkRej' disabled />";
		}
		else
		{ if(checkSelection(mRejCode))
			out = out + "<input type='checkbox' id='chkRej'  name='Rej'  value="+ mRejCode + " checked />";
		  else
			out = out + "<input type='checkbox' id='chkRej'  name='Rej'  value="+ mRejCode + " />";
		}
		out = out + "</td>";
		
		out = out + "<td>";
		if(EvtNode.getAttribute("IsBonded") == "")
			out = out + "<input type='checkbox' id='chkBond' disabled />";
		else
		{   if(checkSelection(3000 + (mEvtCode * 1)))
				out = out + "<input type='checkbox' id='chkBond' name='Bond'  value="+ mEvtCode +" checked />";
			else
				out = out + "<input type='checkbox' id='chkBond' name='Bond'  value="+ mEvtCode +" />";	
		}
		out = out + "</td>";
		
		out = out + "<td>";
		
		
		if(EvtNode.getAttribute("IsDiscounted") == "")
			out = out + "<input type='checkbox' id='chkDiscount' disabled />";
		else	
		{ if(checkSelection(1000 + (mEvtCode * 1)))
			out = out + "<input type='checkbox' id='chkDiscount' name='Disc'  value="+ mEvtCode +" checked />";
		  else
		    out = out + "<input type='checkbox' id='chkDiscount' name='Disc'  value="+ mEvtCode +" />";
		}
		out = out + "</td>";	
		out = out + "</td>";
		
		
		var ChargeType = EvtNode.getAttribute("ChargeType");
		var ChargeTypes = fillChargeType(mEvtCode,mChargeType);
		if(ChargeType != '')
		ChargeTypes = ChargeTypes.replace(ChargeType+"'",ChargeType+"' selected");
		
		out = out + "<td>";
		out = out + "<select id='lstChargeType' style='width=60px' onchange='lstChargeType_onchange(this)'>" + ChargeTypes + "</select>";
		out = out + "</td>";
		
		out = out + "<td>";
		if((checkFlatCharge(mEvtCode,mChargeType)) || (ChargeType == '2') || (ChargeType == 'selected2'))
			out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtMinCharge' size='6'  maxLength='9'   readOnly value='" + MinCharge + "' onkeypress='ValidateChargeDetails(this);' />";
		else
			out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtMinCharge' size='6'  maxLength='9'   value='" + MinCharge + "' onkeypress='ValidateChargeDetails(this);' />";
		out = out + "</td>";

		
		out = out + "<td>";
		if((checkFlatCharge(mEvtCode,mChargeType)) || (ChargeType == '2') || (ChargeType == 'selected2'))
			out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtMaxCharge' size='6'  maxLength='9'   readOnly value='" + MaxCharge + "' onkeypress='ValidateChargeDetails(this);' />";
		else
			out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtMaxCharge' size='6'  maxLength='9'   value='" + MaxCharge + "' onkeypress='ValidateChargeDetails(this);' />";
		
		if(mEvtType == "E")
			out = out + "<input type='button' value='S' title='Slab Details' class='inputbutton' onclick='ShowSlabDetails("+mEvtCode+");'>";
		out = out + "</td>";
		
		var FreqType = EvtNode.getAttribute("FreqType");
		var FreqTypes = fillFreqTypes();
		
		var FreqReadOnlyFlag='';
		
		if(FreqType != '')
		FreqTypes=FreqTypes.replace(FreqType+"'",FreqType+"' selected");
		else
		{
			FreqTypes=FreqTypes.replace("'N'","'N' selected");
			FreqReadOnlyFlag = 'readOnly';
		}
		if(FreqType == 'N')
		FreqReadOnlyFlag = 'readOnly';
		
		
		out = out + "<td>";
		out = out + "<select  id='lstFreqType' onchange='lstFreqType_onchange(this)' >"+FreqTypes+"</select>";
		out = out + "</td>";
		
		out = out + "<td>";
		
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtFreqMinCharge' size='6'  maxLength='9'   "+FreqReadOnlyFlag+" value='" + FreqMinCharge + "' onkeypress=eventHandler('QUANTITY') />";
		out = out + "</td>";
		
		out = out + "<td>";
		out = out + "<input type='text'  class='inputtext' style='BACKGROUND-COLOR:#aabbcc'  id='txtFreqMaxCharge' size='6'  maxLength='9'   "+FreqReadOnlyFlag+" value='" + FreqMaxCharge + "' onkeypress=eventHandler('QUANTITY') />";
		
		if(mEvtType == "P")
			out = out + "<input type='button' value='P' title='Periodic Details' class='inputbutton' onclick='ShowPeriodicInfo("+mEvtCode+");'>";
		
		out = out + "</td>";


		
		out = out + "</tr>";
		return out;
		}
		
		
		function lstFreqType_onchange(lstctrl)
		{
			var EleRow = lstctrl.parentElement.parentElement;
			var eleFreqMinCharge = EleRow.all('txtFreqMinCharge');
			var eleFreqMaxCharge = EleRow.all('txtFreqMaxCharge');
			if((lstctrl.value == 'N')|| (lstctrl.value == ' selectedN'))
			{
			eleFreqMinCharge.readOnly = true;
			eleFreqMaxCharge.readOnly = true;
			eleFreqMinCharge.value = "";
			eleFreqMaxCharge.value = "";
			}
			else
			{
			eleFreqMinCharge.readOnly = false;
			eleFreqMaxCharge.readOnly = false;
			}
		}
		
		function lstChargeType_onchange(lstctrl)
		{
			var EleRow = lstctrl.parentElement.parentElement;
			var eleMinCharge = EleRow.all('txtMinCharge');
			var eleMaxCharge = EleRow.all('txtMaxCharge');
			if((lstctrl.value == '2')|| (lstctrl.value == ' selected2'))
			{
			eleMinCharge.readOnly = true;
			eleMaxCharge.readOnly = true;
			eleMinCharge.value = "";
			eleMaxCharge.value = "";
			}
			else
			{
			eleMinCharge.readOnly = false;
			eleMaxCharge.readOnly = false;
			}
		}
		
		function checkFlatCharge(EvtCode,mChargeType)
		{
			var sOptions="";
			var ChargeType;
			var ChargeTypes= xmlDoc.getElementsByTagName("GROUPS/CHARGETYPES/CHARGE");
			ChargeType = ChargeTypes.item(0);
			var mChrgCode = ChargeType.getAttribute("ChrgCode");
			if((mChargeType & mChrgCode) > 0)
				{
				 if(mChrgCode=='2')
					{
					return true;
					}
				}
		}
		
		function fillChargeType(EvtCode,mChargeType)
		{

			var sOptions="";
			var ChargeType;
			var ChargeTypes= xmlDoc.getElementsByTagName("GROUPS/CHARGETYPES/CHARGE");
			
			for(var i=0 ; i < ChargeTypes.length ; i++)
			{	
			    ChargeType = ChargeTypes.item(i);
				var mChrgCode = ChargeType.getAttribute("ChrgCode");
				var mChrgDesc = ChargeType.text;
				if((mChargeType & mChrgCode) > 0)
				{
				sOptions = sOptions + "<option value='" + mChrgCode +"'>" + mChrgDesc +"</option>";
				}
			}
			
			 return sOptions;
		}
		
		
		function fillFreqTypes()
		{
			var sOptions="";
			var FreqType;
			var FreqTypes = xmlDoc.getElementsByTagName("GROUPS/FREQUENCY_TYPES/FREQUENCY");
			 
			for(var i=0 ; i < FreqTypes.length ; i++)
			{	
			    FreqType = FreqTypes.item(i);
				var mFreqCode = FreqType.getAttribute("FreqCode");
				var mFreqDesc = FreqType.text;
				
				sOptions = sOptions + "<option value='" + mFreqCode +"'>" + mFreqDesc +"</option>";
			}
			 return sOptions;
		}
	
		function f3()
		{
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="none";
		document.all("stp2").style.display="none";
		document.all("stp3").style.display="inline";
			var AllEventRows="";
			var TblRows = document.all("tblSecond").getElementsByTagName("TR");
			for(var i=2; i < TblRows.length ; i++)
			{
			var TblRow = TblRows(i);
			
			//var EvtCode = TblRow.all("tdEvtCode").innerText;
			var EvtCode = TblRow.all("tdEvtDesc").title;
			var EvtDesc = TblRow.all("tdEvtDesc").innerText;

			var Evt = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ EvtCode +"' ]");
			
			var ChargeCode = Evt.getAttribute("ChargeCode");
			var mGrpCode = Evt.getAttribute("GrpCode");
			var mEvtType = Evt.getAttribute("EvtType");
			var CancCode;
			var RejCode;
			var Bond;
			var Discount;
			var Charge = Evt.getAttribute("Charge");
			//alert();
			var mSelected = "N";
			
			//check whether the event is selected or deselected by user
			if(TblRow.all("chkEvt").checked) 
			{
				mSelected = "Y";
				Evt.setAttribute("Selected","Y");
			}
			else
			{
				mSelected = "N";
				Evt.setAttribute("Selected","N");
			}
			

			//if deseleted then skip the event
			if(mSelected == "N")
				continue;
			
			var MinCharge = TblRow.all("txtMinCharge").value;
			var MaxCharge = TblRow.all("txtMaxCharge").value;
			
			var FreqMinCharge = TblRow.all("txtFreqMinCharge").value;
			var FreqMaxCharge = TblRow.all("txtFreqMaxCharge").value;
			var ChargeType = TblRow.all("lstChargeType").value;
			var FreqType = TblRow.all("lstFreqType").value;
			
			
			SetNormal(EvtCode,EvtDesc,CancCode,RejCode,Charge,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge);


				if(TblRow.all("chkCanc").checked)
				{  	CancCode = TblRow.all("chkCanc").value;
					
					var EvtCanc = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ CancCode +"' ]");
					var CancChargeCode = EvtCanc.getAttribute("ChargeCode");
				
					SetCancellation(RejCode,EvtCode,EvtDesc,CancCode,RejCode,Charge,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge)			
				}
				else
				{
					CancCode = TblRow.all("chkCanc").value;
					ReSetEvent(CancCode);
				}
				
				if(TblRow.all("chkRej").checked)
				{
					RejCode = TblRow.all("chkRej").value;
					var EvtRej = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ RejCode +"' ]");
					var RejChargeCode = EvtRej.getAttribute("ChargeCode");
					
					SetRejection(RejCode,EvtCode,EvtDesc,CancCode,RejCode,Charge,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge)			
				}
				else
				{
					RejCode = TblRow.all("chkRej").value;
					ReSetEvent(RejCode);
				}
				
				if(TblRow.all("chkBond").checked)
				{
					Bond = "Y";
					
					if(TblRow.all("chkRej").checked)
					{
					AddNewEvent('BondRej',EvtCode,EvtDesc,CancCode,RejCode,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge,RejChargeCode,mEvtType,mGrpCode);
					}
					AddNewEvent('Bond',EvtCode,EvtDesc,CancCode,RejCode,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge,ChargeCode,mEvtType,mGrpCode);
				}
				else
				{
					Bond="N";
					RemoveEvent('Bond',EvtCode,CancCode,RejCode);
					RemoveEvent('BondRej',EvtCode,CancCode,RejCode);
				}
			
				if(TblRow.all("chkDiscount").checked)
				{
					Discount = "Y";
					if(TblRow.all("chkRej").checked)
					{
					AddNewEvent('DiscRej',EvtCode,EvtDesc,CancCode,RejCode,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge,RejChargeCode,mEvtType,mGrpCode);
					}
					AddNewEvent('Disc',EvtCode,EvtDesc,CancCode,RejCode,ChargeType,MinCharge,MaxCharge,FreqType,FreqMinCharge,FreqMaxCharge,ChargeCode,mEvtType,mGrpCode);
				}
				else
				{
					Discount="N";
					RemoveEvent('Disc',EvtCode,CancCode,RejCode);
					RemoveEvent('DiscRej',EvtCode,CancCode,RejCode);
				}
			
			}
			showEvents1();
		}
		
		function AddNewEvent(mEventType,mEvtCode,mEvtDesc,mCancCode,mRejCode,mChargeType,mMinCharge,mMaxCharge,mFreqType,mFreqMinCharge,mFreqMaxCharge,mChargeCode,mEvtType,mGrpCode)
		{
		
		var Ele;
		var NewEvtCode;
				
		if(mEventType == "Bond") 
		{
		 Ele = xmlDoc.selectSingleNode("GROUPS/NORMAL");
		 NewEvtCode= 3000 + (mEvtCode * 1);
		 mEvtDesc = "BOND "+ mEvtDesc;
		}
		if(mEventType == "Disc")
		{
		 Ele = xmlDoc.selectSingleNode("GROUPS/NORMAL");
		 NewEvtCode= 1000 + (mEvtCode * 1);
		 mEvtDesc = "DISCOUNTED "+ mEvtDesc;
		} 
		
		 
		if(mEventType == "BondRej")
		{ Ele = xmlDoc.selectSingleNode("GROUPS/REJECTIONS");
		NewEvtCode= 3000 + (mRejCode * 1);
		mEvtDesc = "BOND "+ mEvtDesc + " REJECTION";
		}
		
		if(mEventType == "DiscRej")
		{ Ele = xmlDoc.selectSingleNode("GROUPS/REJECTIONS");
		NewEvtCode= 1000 + (mRejCode * 1);
		mEvtDesc = "DISCOUNTED "+ mEvtDesc + " REJECTION";
		}
		if(mEventType == "BondCanc")
		{ Ele = xmlDoc.selectSingleNode("GROUPS/CANCELLATIONS");
		NewEvtCode= 3000 + (mCancCode * 1);
		mEvtDesc = "BOND "+ mEvtDesc + " CANCELLATION";
		}
		if(mEventType == "DiscCanc")
		{ Ele = xmlDoc.selectSingleNode("GROUPS/CANCELLATIONS");
		NewEvtCode= 1000 + (mCancCode * 1);
		mEvtDesc = "DISCOUNTED "+ mEvtDesc + " CANCELLATION";
		}
		
		var Evt = xmlDoc.createElement("EVENT");
		Evt.setAttribute("Selected","Y");
		Evt.setAttribute("GrpCode",mGrpCode);
		
		Evt.setAttribute("EvtCode",NewEvtCode);
		Evt.setAttribute("EvtType",mEvtType);
		var SlabDetails = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"' ]/SlabDetails");
		
		if(SlabDetails != null)
			var newSlabDetails = SlabDetails.cloneNode(true);
		var EvtDescrition = xmlDoc.createElement("EVENT_DESCRIPTION");
		EvtDescrition.text = mEvtDesc;
		Evt.appendChild(EvtDescrition);
		
		if(SlabDetails != null)
			Evt.appendChild(newSlabDetails);
		
		//var ChargeDtls = xmlDoc.createElement("CHARGE_DETAILS");		
		
		Evt.setAttribute("ChargeCode",mChargeCode);
		Evt.setAttribute("ChargeType",mChargeType);
		Evt.setAttribute("Charge","");
		Evt.setAttribute("MinCharge",mMinCharge);
		Evt.setAttribute("MaxCharge",mMaxCharge);
		//Evt.appendChild(ChargeDtls);
		
		
		//var FreqDtls = xmlDoc.createElement("FREQUENCY_DETAILS");
		Evt.setAttribute("FreqType",mFreqType);
		Evt.setAttribute("FreqMinCharge",mFreqMinCharge);
		Evt.setAttribute("FreqMaxCharge",mFreqMaxCharge);
		Evt.setAttribute("AdditionalCharges","");
		//Evt.appendChild(FreqDtls);
		
		var EvtNodes = xmlDoc.selectNodes("GROUPS/*/EVENT[@EvtCode = '"+ NewEvtCode +"' ]");
		if(EvtNodes.length == 0)
		{
		Ele.appendChild(Evt);
		}
		}
		
		
		function RemoveEvent(mEventType,mEvtCode,mCancCode,mRejCode)
		{
		
		var Ele;
		var NewEvtCode;
					
			if(mEventType == "Bond") 
			{
			Ele = xmlDoc.selectSingleNode("GROUPS/NORMAL");
			NewEvtCode= 3000 + (mEvtCode * 1);
			}
			if(mEventType == "Disc")
			{
			Ele = xmlDoc.selectSingleNode("GROUPS/NORMAL");
			NewEvtCode= 1000 + (mEvtCode * 1);
			} 
			
			 
			if(mEventType == "BondRej")
			{ Ele = xmlDoc.selectSingleNode("GROUPS/REJECTIONS");
			NewEvtCode= 3000 + (mRejCode * 1);
			}
			
			if(mEventType == "DiscRej")
			{ Ele = xmlDoc.selectSingleNode("GROUPS/REJECTIONS");
			NewEvtCode= 1000 + (mRejCode * 1);
			}
			if(mEventType == "BondCanc")
			{ Ele = xmlDoc.selectSingleNode("GROUPS/CANCELLATIONS");
			NewEvtCode= 3000 + (mCancCode * 1);
			}
			if(mEventType == "DiscCanc")
			{ Ele = xmlDoc.selectSingleNode("GROUPS/CANCELLATIONS");
			NewEvtCode= 1000 + (mCancCode * 1);
			}
			
			var eleEvt  = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ NewEvtCode +"' ]");
			if(eleEvt != null)
				Ele.removeChild(eleEvt);
		}
		
		function removeAllUnSelectedBondDisEvents()
		{
		return;
		var EvtNodes = xmlDoc.selectNodes("GROUPS/*/EVENT[@Selected = 'N' ]");
		for(var i =0; i< EvtNodes.length;i++)
		{
		var EvtNode = EvtNodes(i);
		var EvtCode = EvtNode.getAttribute("EvtCode");
			if((EvtCode * 1) < 1000)
			{
				var delEvtCode = (3000 + (EvtCode * 1));
				var delNode1 = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ delEvtCode +"' ]");
				if(delNode1 != null)
				{
					var parent1 = delNode1.parentNode;
					parent1.removeChild(delNode1);
				}
				
				delEvtCode = (1000 + (EvtCode * 1));
				var delNode2 = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ delEvtCode +"' ]");
				
				if(delNode2 != null)
				{
					var parent2 = delNode2.parentNode;
					parent2.removeChild(delNode2);
				}
				
					
					
			}
		}
		
		}
		
		function SetNormal(mEvtCode,mEvtDesc,mCancCode,mRejCode,mCharge,mChargeType,mMinCharge,mMaxCharge,mFreqType,mFreqMinCharge,mFreqMaxCharge)
		{

		var Evt = xmlDoc.selectSingleNode("GROUPS/NORMAL/EVENT[@EvtCode = '"+ mEvtCode +"' ]");
		Evt.setAttribute("Selected","Y");
		//var ChargeDtls = xmlDoc.createElement("CHARGE_DETAILS");
		Evt.setAttribute("ChargeType",mChargeType);
		Evt.setAttribute("Charge",mCharge);
		Evt.setAttribute("MinCharge",mMinCharge);
		Evt.setAttribute("MaxCharge",mMaxCharge);
		//Evt.appendChild(ChargeDtls);
		
		//var FreqDtls = xmlDoc.createElement("FREQUENCY_DETAILS");
		Evt.setAttribute("FreqType",mFreqType);
		Evt.setAttribute("FreqMinCharge",mFreqMinCharge);
		Evt.setAttribute("FreqMaxCharge",mFreqMaxCharge);
		//Evt.appendChild(FreqDtls);
		
		}
		
		function SetRejection(mRejCode,mEvtCode,mEvtDesc,mCancCode,mRejCode,mCharge,mChargeType,mMinCharge,mMaxCharge,mFreqType,mFreqMinCharge,mFreqMaxCharge)
		{

		var Evt = xmlDoc.selectSingleNode("GROUPS/REJECTIONS/EVENT[@EvtCode = '"+ mRejCode +"' ]");
		
		Evt.setAttribute("Selected","Y");

		Evt.setAttribute("ChargeType",mChargeType);
		Evt.setAttribute("Charge",mCharge);
		Evt.setAttribute("MinCharge",mMinCharge);
		Evt.setAttribute("MaxCharge",mMaxCharge);
		
		
		
		Evt.setAttribute("FreqType",mFreqType);
		Evt.setAttribute("FreqMinCharge",mFreqMinCharge);
		Evt.setAttribute("FreqMaxCharge",mFreqMaxCharge);
		Evt.setAttribute("AdditionalCharges","");
		
		}
		
		function SetCancellation(mRejCode,mEvtCode,mEvtDesc,mCancCode,mRejCode,mCharge,mChargeType,mMinCharge,mMaxCharge,mFreqType,mFreqMinCharge,mFreqMaxCharge)
		{
		var Evt = xmlDoc.selectSingleNode("GROUPS/CANCELATIONS/EVENT[@EvtCode = '"+ mCancCode +"' ]");
		Evt.setAttribute("Selected","Y");
		
		Evt.setAttribute("ChargeType",mChargeType);
		Evt.setAttribute("Charge",mCharge);
		Evt.setAttribute("MinCharge",mMinCharge);
		Evt.setAttribute("MaxCharge",mMaxCharge);
		//Evt.appendChild(ChargeDtls);
		
		//var FreqDtls = xmlDoc.createElement("FREQUENCY_DETAILS");
		Evt.setAttribute("FreqType",mFreqType);
		Evt.setAttribute("FreqMinCharge",mFreqMinCharge);
		Evt.setAttribute("FreqMaxCharge",mFreqMaxCharge);
		Evt.setAttribute("AdditionalCharges","");
		////Evt.appendChild(FreqDtls);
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
		
		function ValidateSchemeDetails()
		{
			var BillSchemeCode = trim(document.all("txtBillSchemeCode").value);
			var BillSchemeName = trim(document.all("txtBillSchemeName").value);
			var StartDate = trim(document.all("txtStartDate").value) ;
			var EndDate = trim(document.all("txtEndDate").value);
			 
			var FreeStatFreq  = document.all("lstFreeStatFreq").value;
			var ForFreq  = document.all("lstFor").value;
			var SchemeChange = document.all("lstSchemeChange").value;
			var SchemeType = document.all("lstSchemeType").value; 
			
			var HoldingLimit = document.all("txtHoldingLimit").value.trim();
			var AlternateSchemeCode = document.all("txtAlternateSchemeCode").value.trim();
			var Amount = document.all("txtAmount").value.trim();
			var MaxTransactions = document.all("txtMaxTransactions").value.trim();
			
			
			
			var Errors ="";

			if(BillSchemeCode.length == 0) 
				Errors = Errors + "<LI> Invalid Entry, Missing Bill Scheme Code";
			else
			{
				var scm = (BillSchemeCode * 1);
				if(BillSchemeCode/BillSchemeCode == 1)
					Errors = Errors + "<LI> Invalid Entry, Bill scheme code must not be numeric";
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
			
			if(SchemeType != "Regular")
			{
			if((Amount == "") || ((Amount * 1) == 0))
				Errors = Errors + "<LI> Invalid Amount, for scheme type";			
			}
			if(SchemeChange != "M")
			{
			if(AlternateSchemeCode == "")
					Errors = Errors + "<LI> Invalid alternate scheme code";			
			}
			if(SchemeChange == "D")
			{
				if((EndDate == 'dd/mm/yyyy')||(!ValidateDate(EndDate))) 
					Errors = Errors + "<LI> Invalid scheme end date, for an auto change scheme";			
			}
			if(SchemeChange == "H")
			{
				if((HoldingLimit == '')||((HoldingLimit*1) == 0))
					Errors = Errors + "<LI> Invalid Amount , for an auto change scheme";			
			}
			
			if(SchemeChange == "T")
			{
				if((MaxTransactions == '')||((MaxTransactions*1) == 0))
					Errors = Errors + "<LI> Invalid Max Transactions, for an auto change scheme";			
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
			f1();
		
		document.all("hdnUpdate").value="TRUE";
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("divErrors").innerHTML="";
			return true;
		}
	}
		
		
		function ValidateEntry()
		{
			var BillSchemeCode = trim(document.all("txtBillSchemeCode").value);
			var BillSchemeName = trim(document.all("txtBillSchemeName").value);
			var StartDate = trim(document.all("txtStartDate").value) ;
			var EndDate = trim(document.all("txtEndDate").value);
			 
			var FreeStatFreq  = document.all("lstFreeStatFreq").value;
			var ForFreq  = document.all("lstFor").value;
			var SchemeChange = document.all("lstSchemeChange").value;
			var SchemeType = document.all("lstSchemeType").value; 
			
			var HoldingLimit = document.all("txtHoldingLimit").value.trim();
			var AlternateSchemeCode = document.all("txtAlternateSchemeCode").value.trim();
			var Amount = document.all("txtAmount").value.trim();
			var MaxTransactions = document.all("txtMaxTransactions").value.trim();
			
			
			
			var Errors ="";

			if(BillSchemeCode.length == 0) 
				Errors = Errors + "<LI> Invalid Entry, Missing Bill Scheme Code";
			else
			{
				var scm = (BillSchemeCode * 1);
				if(BillSchemeCode/BillSchemeCode == 1)
					Errors = Errors + "<LI> Invalid Entry, Bill scheme code must not be numeric";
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
			
			if(SchemeType != "Regular")
			{
			if((Amount == "") || ((Amount * 1) == 0))
				Errors = Errors + "<LI> Invalid Amount, for scheme type";			
			}
			if(SchemeChange != "M")
			{
			if(AlternateSchemeCode == "")
					Errors = Errors + "<LI> Invalid alternate scheme code";			
			}
			if(SchemeChange == "D")
			{
				if((EndDate == 'dd/mm/yyyy')||(!ValidateDate(EndDate))) 
					Errors = Errors + "<LI> Invalid scheme end date, for an auto change scheme";			
			}
			if(SchemeChange == "H")
			{
				if((HoldingLimit == '')||((HoldingLimit*1) == 0))
					Errors = Errors + "<LI> Invalid Amount , for an auto change scheme";			
			}
			
			if(SchemeChange == "T")
			{
				if((MaxTransactions == '')||((MaxTransactions*1) == 0))
					Errors = Errors + "<LI> Invalid Max Transactions, for an auto change scheme";			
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
			Nxt3();
			if(!getFinalXml())
				return false;
			document.all("hdnUpdate").value="TRUE";
			return true;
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

	function chkEvt_OnClick(ctrlchkEvt)
	{
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ ctrlchkEvt.value +"']");
		
		if(!ctrlchkEvt.checked)
		{
			EvtNode.setAttribute("Selected","N");
		}
		else
		{
			EvtNode.setAttribute("Selected","Y");
		}
	}
	function ReSetEvent(mEvtCode)
	{
			var Evt = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"' ]");
			if(Evt)
				{
				Evt.setAttribute("Selected","N");
				}
				
	}
		
	function ShowPeriodicInfo(mEvtCode)
	{
		var oArg = new Object();	
		var ParentRow = event.srcElement.parentElement.parentElement;
		var lstFreqCtrl = ParentRow.all("lstFreqType");
		var FreqMaxCharge = ParentRow.all("txtFreqMaxCharge").value.trim();
		var FreqMinCharge = ParentRow.all("txtFreqMinCharge").value.trim();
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
		
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"']");
		oArg.EvtCode = EvtNode.getAttribute("EvtCode");
		oArg.Descr = EvtNode.text;
		oArg.FreqType = EvtNode.getAttribute("FreqType");
		if(oArg.FreqType =="")
		{
			oArg.FreqType = lstFreqCtrl.value;
		}
		oArg.IsPeriodProRata = EvtNode.getAttribute("IsPeriodProRata");
		oArg.ProRataPeriod = EvtNode.getAttribute("ProRataPeriod");
		oArg.ProRataAcDateFixed = EvtNode.getAttribute("ProRataAcDateFixed");
		oArg.BillUpFrontEnd = EvtNode.getAttribute("BillUpFrontEnd");
		oArg.PeriodProRataDate = EvtNode.getAttribute("PeriodProRataDate");
		var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
		oArg.BizDate = businessdate;
		var retVal; 
		retVal = window.showModalDialog("BillSchemePeriodicDtls.aspx",oArg,"dialogWidth:450px;dialogHeight:250px");
				
		if(retVal != null)
		{
		 EvtNode.setAttribute("FreqType")=retVal.FreqType ;
		 lstFreqCtrl.value =retVal.FreqType;
		 lstFreqType_onchange(lstFreqCtrl);
		 
		 EvtNode.setAttribute("PeriodProRataDate") = retVal.PeriodProRataDate;
		 EvtNode.setAttribute("IsPeriodProRata") = retVal.IsPeriodProRata ;
		 EvtNode.setAttribute("ProRataPeriod") = retVal.ProRataPeriod ;
		 EvtNode.setAttribute("ProRataAcDateFixed") = retVal.ProRataAcDateFixed ;
		 EvtNode.setAttribute("BillUpFrontEnd") = retVal.BillUpFrontEnd ;
		 ParentRow.all("txtFreqMaxCharge").value ="";
		 ParentRow.all("txtFreqMinCharge").value ="";
		}
		return;
	}
		
		function ValidateChargeDetails(ctrl)
		{
		var TblRow = ctrl.parentElement.parentElement;
		var mEvtCode = TblRow.all("tdEvtDesc").title;
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"']");
		var EleSlab = EvtNode.selectSingleNode("SlabDetails");
		if(EleSlab != null)
		{
			event.keyCode=0;
			return;
		}
		eventHandler('QUANTITY')
		}
		
		function ShowSlabDetails(mEvtCode)
		{
		var ParentRow = event.srcElement.parentElement.parentElement;
		var MaxCharge = ParentRow.all("txtMaxCharge").value.trim();
		var MinCharge = ParentRow.all("txtMinCharge").value.trim();
		var Charge =0;
		try{
		Charge = ParentRow.all("txtCharge").value.trim();
		if(Charge == "") 
			Charge = 0;
		}
		catch(e)
		{}
		if(MaxCharge == "") 
			FreqMaxCharge = 0;
		if(MinCharge =="")
			FreqMinCharge =0;
			
		if((MaxCharge > 0) || (MinCharge > 0) || (Charge > 0)) 
		{
			if(!confirm("Selection of slab charge will remove the current charge details on the screen for event code ["+mEvtCode +"] press ok to continue"))
				return ;
		}
		var oArg = new Object();
		var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"']");
		
		//xmlDoc.childNodes.
		var EleSlab = EvtNode.selectSingleNode("SlabDetails");
		var retVal; 
		oArg = EleSlab ;
		retVal = window.showModalDialog("BillSchemeSlabChargeDtls.aspx",oArg,"dialogWidth:550px;dialogHeight:410px");
				
		if(retVal != null)
		{
			var SlabDetails = xmlDoc.createElement("SlabDetails");
			if(retVal.NoOfSlabs == 0)
			{
			EvtNode.removeChild(EleSlab);
			return;
			}
			SlabDetails = retVal.SlabDetails;
			if(EleSlab != null)
				EvtNode.removeChild(EleSlab);
			
			EvtNode.appendChild(SlabDetails);
			
			ParentRow.all("txtMaxCharge").value ="";
			ParentRow.all("txtMinCharge").value="";
			try{ParentRow.all("txtCharge").value=""}
			catch(e){}
		}
		//alert(EvtNode.xml);
	return;
		}
		
		
		
		function Nxt3()
		{
		document.all("stp0_1").style.display="none";
		document.all("stp1").style.display="none";
		document.all("stp2").style.display="none";
		document.all("stp3").style.display="inline";

			var AllEventRows="";
			var TblRows = document.all("tblThird").getElementsByTagName("TR");
			var tbldata = document.all("tblThird").innerHTML;
				
			for(var i=2; i < TblRows.length ; i++)
			{
				var TblRow = TblRows(i);
			
				//var EvtCode = TblRow.all("tdEvtCode").innerText;
				var EvtCode = TblRow.all("tdEvtDesc").title;
				var EvtDesc = TblRow.all("tdEvtDesc").innerText;
				
				var Charge = trim(TblRow.all("txtCharge").value);
				if(Charge == '')
					Charge = 0;
				

				var MinCharge = trim(TblRow.all("txtMinCharge").value);
				if(MinCharge == '')
					MinCharge = 0;
				
				var MaxCharge = trim(TblRow.all("txtMaxCharge").value);
				if(MaxCharge == '')
					MaxCharge = 0;
				
				var FreqMinCharge = trim(TblRow.all("txtFreqMinCharge").value);
				if(FreqMinCharge == '')
					FreqMinCharge = 0;
					
				var FreqMaxCharge = trim(TblRow.all("txtFreqMaxCharge").value);
				if(FreqMaxCharge == '')
					FreqMaxCharge = 0;
				
				var AdditionalCharges = trim(TblRow.all("txtAdditionalCharges").value);
				if(AdditionalCharges == '')
					AdditionalCharges = 0;
		
		
				var ChargeType = TblRow.all("lstChargeType").value;
				var FreqType = TblRow.all("lstFreqType").value;
				
				var EvtNode = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ EvtCode +"']");

				EvtNode.setAttribute("ChargeType",ChargeType);
				EvtNode.setAttribute("Charge",Charge);

				EvtNode.setAttribute("MinCharge",MinCharge);
				EvtNode.setAttribute("MaxCharge",MaxCharge);
				
				EvtNode.setAttribute("FreqType",FreqType);
				EvtNode.setAttribute("FreqMinCharge",FreqMinCharge);
				EvtNode.setAttribute("FreqMaxCharge",FreqMaxCharge);
				EvtNode.setAttribute("AdditionalCharges",AdditionalCharges);
				
			}
		//	getFinalXml();
			return true;
		}
		
		function getFinalXml()
		{
		var FinalXml="<EVENTS></EVENTS>";
		var FinalXmlDoc = new ActiveXObject("Msxml2.DOMDocument");
		FinalXmlDoc.async = false;
		FinalXmlDoc.resolveExternals = false;
		FinalXmlDoc.loadXML(FinalXml);
		var FinalXmlRoot=FinalXmlDoc.documentElement;

		var TblRows = document.all("tblThird").getElementsByTagName("TR");
			
			var ErrCharge = "";
			var ErrIsin = '';
			var SelFlag='';
			var ErrMinMaxCharge='';
			var ErrMinMaxFreqCharge='';
			
			for(var i=2; i < TblRows.length ; i++)
			{
				var TblRow = TblRows(i);
				//var EvtCode = TblRow.all("tdEvtCode").innerText;
				var EvtCode = TblRow.all("tdEvtDesc").title;
			
				var Evt = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ EvtCode +"' ]");
				
				var FinalEvt = Evt.cloneNode(true);;
				FinalXmlRoot.appendChild(FinalEvt);
			}

			for(var i=2; i < TblRows.length ; i++)
			{
				var TblRow = TblRows(i);
				//var EvtCode = TblRow.all("tdEvtCode").innerText;
				var EvtCode = TblRow.all("tdEvtDesc").title;
				var Evt = FinalXmlDoc.selectSingleNode("EVENTS/EVENT[@EvtCode = '"+ EvtCode +"' ]");
				var Charge = Evt.getAttribute("Charge");
				var MinCharge = Evt.getAttribute("MinCharge");
				var MaxCharge = Evt.getAttribute("MaxCharge");
				var MinFreqCharge = Evt.getAttribute("MinFreqCharge");
				var MaxFreqCharge = Evt.getAttribute("MaxFreqCharge");
				var EleSlab = Evt.selectSingleNode("SlabDetails");
			
	
				TblRow.all("fntDesc").color="black"; 
				
				if((MinCharge * 1) > (MaxCharge * 1))
				{
					ErrMinMaxCharge = ErrMinMaxCharge + " "+ EvtCode;
				}
					
				if((MinFreqCharge * 1) > (MaxFreqCharge * 1))
				{
					ErrMinMaxFreqCharge = ErrMinMaxFreqCharge + " "+ EvtCode;
				}
				
				if(((Charge == 0) ||(Charge == ''))&&(EleSlab == null))
				{
				ErrCharge = ErrCharge + " " + EvtCode;
				TblRow.all("fntDesc").color="red";
				}
				
				if((EvtCode > 1000) && (EvtCode < 2000))
				{
					var DiscIsin = Evt.getAttribute("DiscIsinList");
					if(trim(DiscIsin).length == 0)
						ErrIsin = ErrIsin  +  " " + EvtCode;
					if(DiscIsin == null)
						ErrIsin = ErrIsin  + " " + EvtCode;
				}
				
			}
			
			var Errors ="";
			Errors = ErrCharge + "\n" + ErrIsin ;
			if((ErrCharge != "")||(ErrIsin != "")||(ErrMinMaxCharge != "")||(ErrMinMaxFreqCharge != ""))
				{
					if(ErrCharge != "")
						ErrCharge = "Charge is not selected for the following events : \n" + ErrCharge ;
					if(ErrIsin != "")						
						ErrIsin = "Discounted Isin(s) not selected for the following events :\n" +ErrIsin;
					
					if(ErrMinMaxCharge != "")	
						ErrMinMaxCharge = "Invalid entry, minimum charge is greater than the maximum charge for the following events : \n" + ErrMinMaxCharge ;						
					
					if(ErrMinMaxFreqCharge != "")	
						ErrMinFreqMaxCharge = "Invalid entry, minimum frequency charge is greater than the maximum frequency charge for the following events : \n" + ErrMinMaxFreqCharge ;
				
				Errors = ErrCharge + "\n" + ErrIsin + "\n" +  ErrMinMaxCharge + "\n" + ErrMinMaxFreqCharge ;
				alert(Errors);
				return false;
				}
			
			var mData = escape(FinalXmlDoc.xml);
			document.all("hdnFinalXml").value = mData;
			return true;
		}
				
		function MergeXml()
		{
		var FinalXmlDoc = new ActiveXObject("Msxml2.DOMDocument");
		FinalXmlDoc.async = false;
		FinalXmlDoc.resolveExternals = false;
		
		FinalXmlDoc.loadXML(document.all("hdnFinalXml").value);  
		//FinalXmlDoc.loadXML(document.all("HdnMergeFlag").value);  
		var FinalXmlRoot=FinalXmlDoc.documentElement;
		var Evts = FinalXmlDoc.getElementsByTagName("EVENT");
			for(var i=0;i<Evts.length;i++)
			{
			var FinalEvt = Evts.item(i).cloneNode(true);
			var mEvtCode = FinalEvt.getAttribute("EvtCode"); 
			var mGrpCode = FinalEvt.getAttribute("GrpCode"); 
			var SubGrpCnt = FinalEvt.getAttribute("SubGrpCnt"); 
			//alert(SubGrpCnt);
			fxx(mGrpCode,SubGrpCnt);
				if((mEvtCode >= 1000)&& (mEvtCode <= 2000))
				{
				parent.appendChild(FinalEvt);
				}
				else if((mEvtCode >= 3000)&& (mEvtCode <= 4000))
				{
				parent.appendChild(FinalEvt);
				}
				else 
				{
				var oldEvt = xmlDoc.selectSingleNode("GROUPS/*/EVENT[@EvtCode = '"+ mEvtCode +"' ]");
				var oldGrp = xmlDoc.selectSingleNode("GROUPS/GROUP[@code = '"+ mGrpCode +"' ]");	
				oldGrp.setAttribute("Selected","Y");
				var parent = oldEvt.parentNode;
				parent.replaceChild(FinalEvt,oldEvt);
				}
			}
		}
		
		function cmdReset_onclick()
		{
			document.all("hdnSchemeCode").value=document.all("txtBillSchemeCode").value;
			if(document.all("txtEndDate").value == '')
			{
			document.all("txtEndDate").value = 'dd/mm/yyyy';
			}
			document.all("hdnFinalXml").value = "";
			document.all("hdnUpdate").value = "FALSE";
			document.forms[0].submit(); 
		}
		function cmdBack_onclick()
		{
			document.all("hdnSchemeCode").value="";
			document.all("hdnFinalXml").value = "";
			document.forms[0].submit(); 
		}
		function CmdSearch()
        {
      		var StartDate = trim(document.all("txtFromDate").value) ;
			var EndDate = trim(document.all("txtToDate").value);
			 
			var Errors ="";
	
			if(StartDate != "dd/mm/yyyy")
			{
				if(!isDate(StartDate,"dd/MM/yyyy"))
				{
					
					Errors = Errors + " Invalid  From Date.";
					//document.all("txtFromDate").value="dd/mm/yyyy";
				}
			}
			
			if(EndDate != "dd/mm/yyyy")
			{
				if(!isDate(EndDate,"dd/MM/yyyy"))
				{
							
					Errors = Errors + " Invalid  To Date.";
					//document.all("txtToDate").value="dd/mm/yyyy";			
				}
			}
			
			if(EndDate != 'dd/mm/yyyy' && StartDate != 'dd/mm/yyyy') 
			{
			if(isDate(StartDate,"dd/MM/yyyy") && isDate(EndDate,"dd/MM/yyyy"))
				{
					if(!compareDates(StartDate,EndDate))
					{
					Errors = Errors + "From Date is greater than To Date.";	
					//document.all("txtToDate").value="dd/mm/yyyy"		
					}
				}
			}
			
		
			if(Errors != "")
			{
		
				alert(Errors);
				//ShowErros(Errors);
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

	
		</script>
	</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<form id="BillSchemeDefination" method="post" runat="server">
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
								<TR>
									<TD id="rowSearchBillScheme" style="DISPLAY: none" colSpan="8">
										<TABLE id="Table1" cellSpacing="0" cellPadding="0" width="100%" border="0">
											<TR>
												<TD colSpan="8">
													<TABLE id="Table2" style="BORDER-BOTTOM: black 1px solid" cellSpacing="0" cellPadding="0"
														width="100%" border="0">
														<TR>
															<TD style="WIDTH: 80px">Scheme code</TD>
															<TD style="WIDTH: 100px"><INPUT class="inputText" id="txtSchemeCode" style="WIDTH: 62px; HEIGHT: 20px" type="text"
																	maxLength="2" size="5" name="txtSchemeCode" runat="server"></TD>
															<TD style="WIDTH: 60px">Scheme</TD>
															<TD><INPUT class="inputText" id="txtScheme" style="WIDTH: 151px; HEIGHT: 20px" type="text"
																	size="19" name="txtScheme" runat="server">
															</TD>
															<TD>Status</TD>
															<TD><asp:dropdownlist id="ddlStatus" runat="server" Width="88px" Height="20px">
																	<asp:ListItem Value="0">All</asp:ListItem>
																	<asp:ListItem Value="1002">Released</asp:ListItem>
																	<asp:ListItem Value="1001">Unreleased</asp:ListItem>
																</asp:dropdownlist></TD>
														</TR>
														<TR>
															<TD>Date</TD>
															<TD><INPUT class="inputtext" id="txtFromDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"></TD>
															<TD>To</TD>
															<TD><INPUT class="inputtext" id="txtToDate" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="10" size="12" value="dd/mm/yyyy" name="txtToDate" runat="server">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
															<TD align="right"><INPUT id="hdnSchemeCode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																	runat="server">&nbsp; <INPUT id="hdnMode" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																	runat="server"><INPUT id="hdnIsBillGenerated" style="WIDTH: 16px; HEIGHT: 16px" type="hidden" size="1"
																	name="hdnIsBillGenerated" runat="server">
															</TD>
															<TD align="right"><INPUT class="inputbutton" id="cmdSearch" style="WIDTH: 90px; HEIGHT: 20px" accessKey="e"
																	onclick="return CmdSearch();" type="submit" value="Search" name="cmdSearch" runat="server"></TD>
														</TR>
													</TABLE>
												</TD>
											</TR>
											<TR>
												<TD colSpan="8"><asp:button id="cmdFirst" runat="server" CssClass="InputButton" Text="<<"></asp:button><asp:button id="cmdPrev" runat="server" CssClass="InputButton" Width="21px" Text="<"></asp:button>&nbsp; 
													Page&nbsp;
													<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp;&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;&nbsp;
													<asp:button id="cmdNext" runat="server" CssClass="InputButton" Width="21px" Text=">"></asp:button><asp:button id="cmdLast" runat="server" CssClass="InputButton" Text=">>"></asp:button></TD>
											</TR>
											<TR>
												<TD colSpan="8"><asp:xml id="xmlBillSchemes" runat="server" TransformSource="css/BillSchemeDefnModify.xslt"></asp:xml></TD>
											</TR>
											<tr>
												<td align="right"><input class="inputbutton" id="cmdModify" onclick="return cmdModify_onClick();" style="WIDTH: 80px; HEIGHT: 20px"
														disabled accessKey="d" type="submit" value="Modify" name="cmdModify" runat="server"><input class="inputbutton" id="cmdDelete" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="d"
														type="submit" value="Delete" name="cmdDelete" runat="server"></td>
											</tr>
										</TABLE>
									</TD>
								</TR>
								<TR id="rowBillScheme">
									<TD colSpan="8">
										<table width="100%">
											<tr>
												<td colSpan="8">
													<table>
														<tr>
															<TD><INPUT class="InputButton" id="cmdToggleHeader" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToggleHeader_Onclick(this.value)"
																	type="button" value="-" name="cmdSchemeSearch"></TD>
															<td style="WIDTH: 95px">Code &amp; Name</td>
															<td width="200"><input class="inputtext" onkeypress="eventHandler('STRING')" id="txtBillSchemeCode" style="WIDTH: 34px; HEIGHT: 20px"
																	type="text" maxLength="2" size="1" name="txtBillSchemeCode" runat="server">&nbsp;<input class="inputtext" onkeypress="eventHandler('STRING')" id="txtBillSchemeName" style="VISIBILITY: hidden; WIDTH: 150px; HEIGHT: 20px"
																	type="text" maxLength="20" name="txtBillSchemeName" runat="server"></td>
															<td width="130">Date From</td>
															<td><INPUT class="inputtext" id="txtStartDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="10" value="dd/mm/yyyy" name="txtStartDate" runat="server"></td>
															<td>To</td>
															<td><INPUT class="inputtext" id="txtEndDate" onkeydown="date_onkeydown();" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="10" value="dd/mm/yyyy" name="txtEndDate" runat="server"></td>
															<TD></TD>
															<td></td>
														</tr>
													</table>
												</td>
											</tr>
											<tr>
												<td colSpan="8">
													<table id="tblSchemeOtherDetails" style="DISPLAY: none">
														<TR>
															<TD></TD>
															<TD width="100">Scheme Type</TD>
															<TD width="200"><SELECT id="lstSchemeType" style="WIDTH: 183px" onchange="lstSchemeType_onchange();" name="lstSchemeType"
																	runat="server">
																	<OPTION value="Regular" selected>Regular</OPTION>
																	<OPTION value="Advance">Advance</OPTION>
																	<OPTION value="Deposit">Deposit</OPTION>
																</SELECT></TD>
															<TD width="130">Amount</TD>
															<TD><INPUT class="inputtext" onkeypress="eventHandler('NUMBER')" id="txtAmount" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="8" size="8" name="txtAmount" runat="server"></TD>
															<TD></TD>
															<TD></TD>
															<TD></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD>Scheme&nbsp; Change</TD>
															<TD><SELECT id="lstSchemeChange" style="WIDTH: 183px" onchange="lstSchemeChange_onchange()"
																	name="lstSchemeChange" runat="server">
																	<OPTION value="M" selected>Manual</OPTION>
																	<OPTION value="D">Auto-Based on Date</OPTION>
																	<OPTION value="T">Auto-Based on Max Transactons</OPTION>
																	<OPTION value="H">Auto-Based on Holding Limit</OPTION>
																</SELECT></TD>
															<TD>Alternate Scheme</TD>
															<TD colSpan="3"><INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtAlternateSchemeCode"
																	style="WIDTH: 34px; HEIGHT: 20px" type="text" maxLength="2" onchange="ClearDescription('txtAltSchemeName');"
																	size="1" name="txtAltSchemeCode" runat="server"> <INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtAltSchemeName" style="WIDTH: 150px; HEIGHT: 20px"
																	readOnly type="text" maxLength="20" name="txtAltSchemeName" runat="server">&nbsp;
																<INPUT class="InputButton" id="cmdSchemeSearch" style="HEIGHT: 20px" onclick="getBillSchemes()"
																	type="button" value="..." name="cmdSchemeSearch"></TD>
															<TD></TD>
															<TD></TD>
														</TR>
														<TR id="rowHoldingLimit" style="DISPLAY: none">
															<TD style="HEIGHT: 23px"></TD>
															<TD style="HEIGHT: 23px">Holding Limit</TD>
															<TD style="HEIGHT: 23px"><INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtHoldingLimit" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="8" size="8" name="txtHoldingLimit" runat="server"></TD>
															<TD style="HEIGHT: 23px"></TD>
															<TD style="HEIGHT: 23px" colSpan="3"></TD>
															<TD style="HEIGHT: 23px"></TD>
															<TD style="HEIGHT: 23px"></TD>
														</TR>
														<TR id="rowMaxTrans" style="DISPLAY: none">
															<TD></TD>
															<TD>Max Transactions</TD>
															<TD><INPUT class="inputtext" onkeypress="eventHandler('STRING')" id="txtMaxTransactions" style="WIDTH: 80px; HEIGHT: 20px"
																	type="text" maxLength="8" size="8" name="txtMaxTransactions" runat="server"></TD>
															<TD>For</TD>
															<TD colSpan="3"><SELECT id="lstFor" style="WIDTH: 183px" name="lstFor" runat="server"></SELECT></TD>
															<TD></TD>
															<TD></TD>
														</TR>
														<TR>
															<TD></TD>
															<TD>Free Statement Freq</TD>
															<TD><SELECT id="lstFreeStatFreq" style="WIDTH: 183px" name="lstFreeStatFreq" runat="server"></SELECT></TD>
															<TD></TD>
															<TD colSpan="3"></TD>
															<TD></TD>
															<TD></TD>
														</TR>
													</table>
												</td>
											</tr>
											<TR>
												<TD id="tdQuestion" style="FONT-WEIGHT: bold" colSpan="8"></TD>
											</TR>
											<TR>
												<TD id="tdClassicSelection" style="FONT-WEIGHT: bold" colSpan="8">
													<table id="tblClassic" style="DISPLAY: none" border="1">
														<TBODY>
															<tr>
																<td>Event:
																</td>
																<td colSpan="13"><select id="lstClassicEvents" onchange="lstClassicEvents_onchange(this)" name="lstClassicEvents"></select>
																</td>
															</tr>
															<TR align="center" bgColor="silver">
																<TH rowSpan="2">
																	Event</TH>
																<TH title="Cancellation" rowSpan="2">
																	Ca<br>
																	nc</TH>
																<TH title="Rejection" rowSpan="2">
																	Re<br>
																	j</TH>
																<TH title="Bond" rowSpan="2">
																	Bo<br>
																	nd</TH>
																<TH title="Discount" rowSpan="2">
																	Di<br>
																	sc</TH>
																<TH colSpan="3">
																	Charge</TH>
																<TH rowSpan="2">
																	Charge</TH>
																<TH colSpan="3">
																	Frequency</TH>
																<TH rowSpan="2">
																	Extra Charges</TH>
																<TH rowSpan="2">
																</TH>
															</TR>
															<TR align="center" bgColor="silver">
																<TH>
																	Type</TH>
																<TH>
																	Min</TH>
																<TH>
																	Max</TH>
																<TH>
																	Type</TH>
																<TH>
																	Min</TH>
																<TH>
																	Max</TH></TR>
															<TBODY>
																<tr>
																	<td><input class="inputtext" id="txtEvtCode" type="text" maxLength="5" size="5">
																	<td>
																	<td><input id="chkClassicCanc" disabled type="checkbox"></td>
																	<td><input id="chkClassicRej" disabled type="checkbox"></td>
																	<td><input id="chkClassicBond" disabled type="checkbox"></td>
																	<td><input id="chkClassicDisc" disabled type="checkbox"></td>
																	<td><select id="lstClassicChargeType" style="WIDTH: 60px" onchange="lstChargeType_onchange(this)"></select>
																	</td>
																	<td><input class="inputtext" onkeypress="ValidateChargeDetails(this);" id="txtMinCharge" type="text"
																			maxLength="9" size="6">
																	</td>
																	<td><input class="inputtext" onkeypress="ValidateChargeDetails(this);" id="txtMaxCharge" type="text"
																			maxLength="9" size="6">
																	</td>
																	<td><input class="inputtext" onkeypress="ValidateChargeDetails(this);" id="txtCharge" type="text"
																			maxLength="9" size="6"> <input class="inputbutton" id="cmdSlab" title="Slab Details" onclick='ShowSlabDetails(document.all("txtEvtCode").value);'
																			type="button" value="S">
																	</td>
																	<td><select id="lstClassicFreqType" onchange="lstFreqType_onchange(this)"></select>
																	</td>
																	<td><input class="inputtext" onkeypress="eventHandler('QUANTITY')" id="txtFreqMinCharge" type="text"
																			maxLength="9" size="6">
																	</td>
																	<td><input class="inputtext" onkeypress="eventHandler('QUANTITY')" id="txtFreqMaxCharge" type="text"
																			maxLength="9" size="6"> <input class="inputbutton" id="cmdPeriodic" title="Periodic Details" onclick='ShowPeriodicInfo(document.all("txtEvtCode").value);'
																			type="button" value="P">
																	</td>
																	<td><input class="inputtext" onkeypress="eventHandler('QUANTITY')" id="txtAdditionalCharges"
																			type="text" maxLength="9" size="6">
																	</td>
																	<td></td>
																</tr>
																<tr>
																	<td align="right" colSpan="14"><input class="inputbutton" id="cmdClassicAddEvent" style="WIDTH: 80px; HEIGHT: 20px" accessKey="a"
																			onclick="cmdClassicAddEvent_Onclick()" type="button" value="Add">
																	</td>
																</tr>
															</TBODY>
													</table>
												</TD>
											</TR>
											<TR id="trInfo" height="265">
												<TD colSpan="9">
													<div id="divInfo" style="OVERFLOW: auto; HEIGHT: 265px" runat="server"></div>
												</TD>
											</TR>
										</table>
									</TD>
								</TR>
								<tr>
									<td>
										<table id="Table3" width="100%">
											<tr>
												<td vAlign="top"><INPUT class="inputbutton" id="cmdBack" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="b" onclick="setLastBtn(this.id);cmdBack_onclick()" type="submit" value="Back" name="Button1"
														runat="server"> <INPUT class="inputbutton" id="cmdReset" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
														accessKey="r" onclick="setLastBtn(this.id);cmdReset_onclick()" type="submit" value="Reset" name="Button1">
												</td>
												<td>
													<table id="Table4" width="100%" align="right">
														<TR id="stp0_0" style="DISPLAY: none">
															<TD align="right"><INPUT class="inputbutton" id="N0" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n" onclick="setLastBtn(this.id);ValidateSchemeDetails();"
																	type="button" value="Next" name="N0"></TD>
														</TR>
														<tr id="stp0_1" style="DISPLAY: none" align="right">
															<td><INPUT class="inputbutton" id="p0_1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p" onclick="setLastBtn(this.id);f0();"
																	type="button" value="Prev" name="P0_1">&nbsp;<input class="inputbutton" id="N0_1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n" onclick="setLastBtn(this.id);ShowQueries();"
																	type="button" value="Next" name="N0_1"></td>
														</tr>
														<tr id="stp1" style="DISPLAY: none" align="right">
															<td><input class="inputbutton" id="P1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p" onclick="setLastBtn(this.id);f1();"
																	type="button" value="Prev" name="P1"> <input class="inputbutton" id="N1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n" onclick="setLastBtn(this.id);showEvents();"
																	type="button" value="Next" name="N1"></td>
														</tr>
														<tr id="stp2" style="DISPLAY: none" align="right">
															<td><INPUT id="hdnSchemeStatus" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																	runat="server"> <INPUT id="hdnErrorOnSave" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																	runat="server"> <INPUT id="hdnUpdate" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																	runat="server">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<input class="inputbutton" id="P2" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p" onclick="setLastBtn(this.id);f3();ShowQueries();"
																	type="button" value="Prev" name="P2"> <input class="inputbutton" id="N2" style="WIDTH: 80px; HEIGHT: 20px" accessKey="n" onclick="setLastBtn(this.id);f3()"
																	type="button" value="Next" name="N2"></td>
														</tr>
														<tr id="stp3" style="DISPLAY: none" align="right">
															<td><INPUT id="HdnMergeFlag" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
																	runat="server"> <INPUT id="hdnFinalXml" style="WIDTH: 24px; HEIGHT: 19px" type="hidden" size="1" name="hdnFinalXml"
																	runat="server">&nbsp;&nbsp;<input class="inputbutton" id="P3" style="WIDTH: 80px; HEIGHT: 20px" accessKey="p" onclick="setLastBtn(this.id);Nxt3();showEvents()"
																	type="button" value="Prev" name="P3"> <INPUT class="inputbutton" id="cmdFinish" style="WIDTH: 80px; HEIGHT: 20px" accessKey="s"
																	onclick="return ValidateEntry();" type="submit" value="Finish" name="Button1" runat="server">
																<INPUT class="inputbutton" id="cmdUpdate" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
																	accessKey="s" onclick="return ValidateEntry();" type="submit" value="Update" name="Button1"
																	runat="server"></td>
														</tr>
													</table>
												</td>
											</tr>
										</table>
									</td>
								</tr>
							</table>
						</TD>
					</TR>
				</table>
			</form>
		</DIV>
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
			runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
					Errors</u></span>
		</div>
		<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>

<%@ Page language="c#" Codebehind="SlipBookInventory.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.SlipBookInventory" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>SlipBookInventory</title>
<meta name=GENERATOR content="Microsoft Visual Studio 7.0">
<meta name=CODE_LANGUAGE content=C#>
<meta name=vs_defaultClientScript content=JavaScript>
<meta name=vs_targetSchema content=http://schemas.microsoft.com/intellisense/ie5><LINK rel=stylesheet type=text/css href="css/eDPBOSS.css" ><LINK rel=stylesheet type=text/css href="css/menu.css" ><LINK rel=stylesheet type=text/css href="css/tab&#9;&#9;sheet.css" >
<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<script>
		var countForGeneral=0;
		function SelectAll()
		{
			var objRetVal= new Object();
			
			objRetVal.retVal="";
			//alert("retVal 1 : "+retVal);
			for (var i=0;i<document.all.length;i++)
			{
				var e=document.all(i);
				if (e.name == 'chkRelease')
				{
				e.checked=document.all("chkSelectAll").checked;
				chkrls(e,e.checked,e.tag);
				}
				
			}
			
		} 
		 
		function chkDefLocation_onclick(bLocFlag)
		{
			if(bLocFlag)
			{
				document.all("txtLocationId").disabled=false; 
				document.all("cmdSearchLocations").disabled=false;
			}
			else
			{
				document.all("txtLocationId").value = "";
				document.all("txtLocationId").disabled=true; 
				document.all("cmdSearchLocations").disabled=true;
			}
			
		}
		function cmdSearchLocations_onclick()
		{
			var sUserId;
			sUserId = document.all("hdnUserId").value;
			var retVal;
			retVal = window.showModalDialog("../Core/frameLocationHelpList.htm"); 
			if(retVal == null)
				return;
			document.all("txtLocationId").value=retVal.LocationId;
			//document.all("txtLocationName").value=retVal.LocationName;
		}
			function cmdDelete_OnClick()
			{
			var RetVal = confirm("Are you sure, you want to delete an entry");
			return RetVal;
			}
			function fToggleFilterTbl()
			{
				var ele = document.all('tblFilter');			
				if (ele.style.display == 'none')
				{
					ele.style.display = 'block';
					document.all("cmdFilterToggle").value = "-";
				}
				else 
				{
					ele.style.display = 'none';
					document.all("cmdFilterToggle").value = "+";
				}		
			}
			function fHideFilterTbl()
			{
					var ele = document.all('tblFilter');			
					ele.style.display = 'none';
					ele.style.visibility = 'hidden';
			}	
			
	function body_onload()
	{
		
		var mPresonlizedInvSupport = getKeyValueSetting('AllPersonnalizeSlipInv','NSDL') ;
		if(mPresonlizedInvSupport == 'Y')
		{
			document.all("trInventoryMode").style.display= "inline";
		}
		
		/*var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

		if(document.all("txtSearchFromDate").value == "dd/mm/yyyy")
			document.all("txtSearchFromDate").value = businessdate ;
		if(document.all("txtSearchToDate").value == "dd/mm/yyyy")
			document.all("txtSearchToDate").value =businessdate ;
		*/
		var InstType = document.all("ddlInstType").value;
		if(InstType == 'GN' || InstType == 'GP')
		{
			document.all("rowAllowedInst").style.display="inline";
			SetInstTypes(0);
		}
		else if(InstType == 'GD')
		{
			document.all("rowAllowedInst").style.display="inline";
			SetInstTypesForAccountInterDPTransfer(0);
		}
		else
		{
			document.all("rowAllowedInst").style.display="none";
		
		}
		var BranchCode = "";
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
		document.all("txtLocationId").value=BranchCode;
		//cmdNew_OnClick();
	}		
			
	function cmdNew_OnClick()
	{
	
		document.all("DivOprInfo").innerHTML="";
		document.all("ddlInstType").style.display="block";
		document.all("ddlInstType").style.visibility="visible";
		document.all("txtInstruction").style.display="none";
		document.all("txtInstruction").style.visibility="hidden";
		document.all("txtSeries").value='';
		document.all("txtFromSlipNo").value='';
		document.all("txtToSlipNo").value='';
		document.all("txtNoOfBooks").value='1';
		document.all("txtNoOfPages").value='1';
		document.all("txtLocationId").value='';
		document.all("cmdCreateSlipBooks").value="Create";
		document.all("hdnSaveMode").value="Create";

		document.all("txtSeries").disabled=false;
		document.all("txtFromSlipNo").disabled=false;
		document.all("txtToSlipNo").disabled=false;
		document.all("txtNoOfBooks").disabled=false;
		document.all("txtNoOfPages").disabled=false;
		document.all("cmdCreateSlipBooks").disabled=false;
		document.all("cmdDelete").disabled=true;
		
		var InstType = document.all("ddlInstType").value;
		// For General Pledge remove this commented part...
		/*
		if(InstType == 'GN' || InstType == 'GP')
		{
			if(InstType == 'GP')
			{
				SetPledgeInstTypes(0);
				document.all("rowAllowedInst").style.display="inline";
			}
			else
			{
				
				SetInstTypes(0);
				document.all("rowAllowedInst").style.display="inline";
			}
		}
		else
		{
			document.all("rowAllowedInst").style.display="none";
		}
		*/
		// for General pledge comment this part 
		//start
		if(InstType == 'GN')
		{
			SetInstTypes(0);
			document.all("rowAllowedInst").style.display="inline";
		
		}
		else if(InstType == 'GD')
		{
			SetInstTypesForAccountInterDPTransfer(0);
			document.all("rowAllowedInst").style.display="inline";
		
		}
		else
		{
			document.all("rowAllowedInst").style.display="none";
		}
		//end
		
		
		var chkBoxes = document.getElementById("chkLstInst").getElementsByTagName("INPUT");
		var length =  chkBoxes.length;
		countForGeneral = length;
		//alert("countForGeneral: "+countForGeneral);
		/*
		for (var i=0 ;i<length; i++)    
		{			 	
			chkBoxes[i].checked = false;
		}*/
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("DivToggleErros").style.display="none";
		var BranchCode = "";
		BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText;
		document.all("txtLocationId").value=BranchCode;
		document.getElementById("optNewFormat").checked = true;
		document.getElementById("optNormalInventoryBook").checked=true;
		//document.all("s1").innerText="";
	}
	
function validateNoOfBooks()
{		
		if(document.all("txtNoOfBooks").value == '')
		{
		
		return false;
		}
		return true;
}	

function SetPledgeInstTypes(InstAllowed)
{
		var nodes;
		
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XMLINSTVALUE.xml))
		{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			}
			else
			{
				nodes = objTypesXMLDOM.getElementsByTagName("INSTRUNCTIONS");						
				//alert(XMLINSTVALUE.xml);
				
			}	
	
	var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
	
	for (var i=1 ;i<length; i++)    
	{		
		chkBoxes[i].checked=false;
	}
	var num =1;
	var ele = "ChkLstInst_"+"0";
	var h = "ChkLstInst_"+"0";
		if((InstAllowed & num)>0)
		{
		document.all(ele).checked=true;
		}
		var e1 = objTypesXMLDOM.selectNodes("INSTRUNCTIONS/INST");
		var InstCnt = e1.length;
		
		for(var i = 0 ; i<InstCnt-2; i++)
		{
		ele = "chkLstInst_"+i;
		var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
		
		num = e.getAttribute("InstValue");
		//alert(document.all(ele).parentElement);
		//alert(ele);
		//alert(document.all(ele).parentElement);
		
		if(i<9)
		document.all(ele).parentElement.parentElement.style.display="none";
	//	if(i==9)
	//	document.all(ele).parentElement.parentElement.style.display="none";
		if(i>17)
		document.all(ele).parentElement.parentElement.style.display="none";
		//if(i==17)
	//	document.all(ele).parentElement.parentElement.style.display="none";
		
		icode = e.getAttribute("InstCode");
		
		if(icode=='GP'&& num==0)
		{
			document.all("chkLstInst_0").style.display="none";
			document.all("chkLstInst_0").style.display="none";
			document.all("chkLstInst_1").style.display="none";
			document.all("chkLstInst_2").style.display="none";
			document.all("chkLstInst_3").style.display="none";
			document.all("chkLstInst_4").style.display="none";
			document.all("chkLstInst_5").style.display="none";
			document.all("chkLstInst_6").style.display="none";
			document.all("chkLstInst_7").style.display="none";
			document.all("chkLstInst_8").style.display="none";
			document.all("chkLstInst_9").style.display="none";
			document.all("chkLstInst_10").style.display="none";
			document.all("chkLstInst_17").style.display="none";	
			document.all("chkLstInst_19").style.display="none";	
					
		}
		
		if((InstAllowed & num)>0)
		{
			//alert(1);
			document.all(ele).checked=true;
		}
		
	}

	}
	
	function SetInstTypesForAccountInterDPTransfer(InstAllowed)
	{
		var nodes;
		 
		var sArray = document.getElementById("ChkLstInst").getElementsByTagName("LABEL");
		
		
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XMLINSTVALUE.xml))
		{		
			var Err = "XML string incorrect " ;
			alert(Err);		
		}
		else
		{	
			nodes = objTypesXMLDOM.getElementsByTagName("INSTRUNCTIONS");						
			
		}	
	
		var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
	
		for (var i=1 ;i<length; i++)    
		{		
			chkBoxes[i].checked=false;
		}
		
		var num =1;
		var ele = "ChkLstInst_"+"0";
		var h = "ChkLstInst_"+"0";
		if((InstAllowed & num)>0)
		{
			document.all(ele).checked=true;
		}
		
		var e1 = objTypesXMLDOM.selectNodes("INSTRUNCTIONS/INST");
		var InstCnt = e1.length;

		for(var i = 0 ; i<3; i++)
		{
			ele = "chkLstInst_"+i;
			var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
			
			num = e.getAttribute("InstValue");
			icode = e.getAttribute("InstCode");
			var slabel = sArray[i];
			slabel.style.display = "inline";
			document.all(ele).checked=true;
			document.all(ele).style.display = "inline";
			
		}
		for(var i = 3 ; i<InstCnt; i++)
		{
			ele = "chkLstInst_"+i;
			var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
			
			num = e.getAttribute("InstValue");
			icode = e.getAttribute("InstCode");
			var slabel = sArray[i];
			slabel.style.display = "none";
			document.all(ele).style.display = "none";
			
		}

	}

	function SetInstTypes(InstAllowed)
	{
		var nodes;
		
		var sArray = document.getElementById("ChkLstInst").getElementsByTagName("LABEL");
		
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");		
		if(!objTypesXMLDOM.loadXML(XMLINSTVALUE.xml))
		{		
			var Err = "XML string incorrect " ;
			alert(Err);		
		}
		else
		{	
			nodes = objTypesXMLDOM.getElementsByTagName("INSTRUNCTIONS");						
			
		}	
	
		var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
	
		for (var i=1 ;i<length; i++)    
		{		
			chkBoxes[i].checked=false;
		}
		var num =1;
		var ele = "ChkLstInst_"+"0";
		var h = "ChkLstInst_"+"0";
		if((InstAllowed & num)>0)
		{
			document.all(ele).checked=true;
		}
		var e1 = objTypesXMLDOM.selectNodes("INSTRUNCTIONS/INST");
		var InstCnt = e1.length;
		
		for(var i = 0 ; i<3; i++)
		{
			ele = "chkLstInst_"+i;
			var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
			
			num = e.getAttribute("InstValue");
			icode = e.getAttribute("InstCode");
			var slabel = sArray[i];
			slabel.style.display = "none";
		
			document.all(ele).style.display = "none";
			
		}

		for(var i = 3 ; i<InstCnt; i++)
		{
			ele = "chkLstInst_"+i;
			var e = objTypesXMLDOM.selectSingleNode("INSTRUNCTIONS/INST[@DESC = '"+ ele +"']");
			
			num = e.getAttribute("InstValue");
			icode = e.getAttribute("InstCode");
			
			var slabel = sArray[i];
			slabel.style.display = "inline";
		
			document.all(ele).checked=true;
			document.all(ele).style.display = "inline";
			
		}
	
	}
	

function validateNoOfPages()
{
		if((document.all("txtNoOfPages").value == '')||(document.all("txtNoOfPages").value * 1== 0))
		{
		return false;
		}
		return true;
}		


function validateSeries()
{	
	var SeriesLen;
	var Series = document.all("txtSeries").value;
	SeriesLen = document.all("txtSeriesPartLen").value ;
		if((Series.length != SeriesLen))
		{
			return  false;
		}
		return true;
}
	
	function calculateToSlip()
	{
			if(validate())
			{
				calculateToSlipNo();
			}
	
	}
	
	function CreateSlipBook()
	{
		
		if(validate())
		{
		document.all("hdnvalid").value="true";
		return true ;
		}
		else
		{
		document.all("hdnvalid").value="false";
		return false ;
		}
	}
	

	function calculateToSlipNo()
	{
		NoOfBooks= document.all("txtNoOfBooks").value;
		FromSlipNo= document.all("txtFromSlipNo").value; 
		if(NoOfBooks.length != 0 && FromSlipNo.length != 0 )
		{
		NoOfBooks= document.all("txtNoOfBooks").value;
		NoOfPages= document.all("txtNoOfPages").value;
		FromSlipNo=document.all("txtFromSlipNo").value;
		TotalSlips = NoOfBooks * NoOfPages;
		ToSlipNo = FromSlipNo/1 + TotalSlips/1 - 1;
		document.all("txtToSlipNo").value = ToSlipNo
	   }
	}
	
function HideErrors()
	{
		if(document.all("divErrors").style.display=="block")
		{
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		document.all("s1").innerText="Show Errors";
		document.all("ddlInstType").style.display = "inline";
		
		}
		else
		{
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		document.all("s1").innerText="Hide Errors";
		document.all("ddlInstType").style.display = "none";
		}
	}
		
function validateEntry()
{
//return false;

var count =0;	
var sErrors =""
	
	if(!validateNoOfBooks()) 
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"No. of Books can't be blank";
	}
	if(!validateNoOfPages()) 
	{ 
		count = count + 1;
		sErrors = sErrors + "<LI>" +"No. of pages can't be blank ";
	}
var FromSlip = trim(document.all("txtFromSlipNo").value);
var ToSlip = trim(document.all("txtToSlipNo").value);
	if(FromSlip.length == 0)
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"Invalid / Missing From Slip No.";
	}
	
	
	if(FromSlip * 1 > ToSlip * 1) 
	{ 
		count = count + 1;
		sErrors = sErrors + "<LI>" +"To Slip No must be greater than from slip no.";
	}
	var InstTypeType = document.all("ddlInstType").value;
	//if((InstTypeType == 'GN' || InstType == 'GP')&&(document.all("txtInstruction").value == "General"))
	if(document.getElementById("hdnSaveMode").value !="Update")
	{
		if(InstTypeType == 'GN' || InstTypeType == 'GD')//&&(document.all("txtInstruction").value == "General"))
		{
			var chkBoxes = document.getElementById("ChkLstInst").getElementsByTagName("INPUT");
			var length =  chkBoxes.length;
			var checked=0;
			for (var i=0 ;i<length; i++)    
			{		
				if(chkBoxes[i].checked ==true)
				{
					checked = checked+1;
				}
			}
			if(checked == 0) 
			{ 
			count = count + 1;	
			sErrors = sErrors + "<LI>" +"No Instrunctions selected for General category";
			}
		}
	}
	var BranchCode = "";
	BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
	var LocationId = trim(document.all("txtLocationId").value);
	if(LocationId.length == 0)
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"Invalid / Missing Location Id.";
	}
	if(BranchCode != "000000" && LocationId == "000000")
	{
		count = count + 1;
		sErrors = sErrors + "<LI>" +"Branch User cannot create Slip Book for Location HO.";
	}
	if(BranchCode != "000000" && LocationId != "000000")
	{
		if(BranchCode != LocationId)
		{
			count = count + 1;
			sErrors = sErrors + "<LI>" +"Branch User cannot create Slip Book for other branch.";
		}
	}
		if(document.all("optNewFormat").checked==true)
		{
			var Series = document.all("txtSeries").value;
			if(Series.length>2)
			{
				document.all("txtSeries").value="";
				alert("As per new DIS format Slip series can be of maximum 2 character long.");
				return false;
			}
		}
	if(sErrors=="")
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="none";
		document.all("divErrors").style.visibility="hidden";
		
		document.all("DivToggleErros").style.display="none";
		document.all("DivToggleErros").style.visibility="hidden";
		document.all("ddlInstType").style.display = "inline";
		
	
		return true;
		
	}
	else
	{
		document.all("divErrors").innerHTML =  sErrors;
		document.all("divErrors").style.display="block";
		document.all("divErrors").style.visibility="visible";
		
		document.all("DivToggleErros").style.display="block";
		document.all("DivToggleErros").style.visibility="visible";
		if(count > 3)
		{
			document.all("ddlInstType").style.display = "none";
		}
		else
		{
			document.all("ddlInstType").style.display = "inline";
		}
		return false;			
	}
	
	
}
function ValidateInputs()
{
	document.all("divErrors").innerHTML =  "";
	document.all("divErrors").style.display="none";
	document.all("divErrors").style.visibility="hidden";
	
	document.all("DivToggleErros").style.display="none";
	document.all("DivToggleErros").style.visibility="hidden";
	
	
var Errors ="";
var FromDate = document.all("txtSearchFromDate").value;
var ToDate = document.all("txtSearchToDate").value;

var FromSlip = trim(document.all("txtsearchFromSlip").value);
var ToSlip = trim(document.all("txtSearchToSlip").value);

if((FromSlip.length != 0) && (ToSlip.length == 0))
	Errors = Errors + "<LI> Missing Search Filter To Slip No";

if((FromSlip.length == 0) && (ToSlip.length != 0))
	Errors = Errors + "<LI> Missing Search Filter From Slip No";

if((FromDate != 'dd/mm/yyyy') && (ToDate == 'dd/mm/yyyy'))
	Errors = Errors + "<LI> Missing Search Filter To Date";

if((FromDate == 'dd/mm/yyyy') && (ToDate != 'dd/mm/yyyy'))
	Errors = Errors + "<LI> Missing Search Filter From Date ";


	if(!ValidateDate(FromDate))
		Errors = Errors + "<LI> Invalid Serach Filter From Date";
			
	if(!ValidateDate(ToDate))
		Errors = Errors + "<LI> Invalid Serach Filter To Date";			
		
	if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
	{
	if(!compareDates(FromDate,ToDate))
		Errors = Errors + "<LI> To Date Must be Greater than From Date";			
	}
	
	if(FromSlip != "" && ToSlip != "")
	{
		if(FromSlip > ToSlip)
		Errors = Errors + "<LI> From Slip Number can not be greater than To Slip Number.";
	}
	
	if(Errors != "")
	{
		ShowErros(Errors);
		return false;
	}
	else
	{
	HideErrors();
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
		
		document.all("ddlInstType").style.display = "none";
	}



function addhandlers(f)
{
	try{document.all("lstSearchInstType").focus();} 
	catch(e){}
	
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
       // numbers  
        if (e.name == "txtFromSlipNo" ||
				 e.name == "txtToSlipNo" ||
				 e.name == "txtNoOfBooks" ||
				 e.name == "txtNoOfPages" ||
				 e.name == "txtsearchFromSlip" ||
				e.name == "txtSearchToSlip" ||
				e.name == "txtGoToPgNo" 
        	)
        {        
			e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
        }
         else if (e.name == "txtSearchSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('FILTER')") ;	
		 }    
		 else if (e.name == "txtSeries")
		 {        
				e.onkeypress = new Function ("eventHandler('SLIP')") ;	
		 }    
		       
		 else if (e.name == "txtSearchFromDate" ||
				   e.name == "txtSearchToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}          
		
		}      
		 return true ;
}

	function ValidateGoToPgNo()
	{
	var TotPg = document.all("TotalPg").innerText;
	var GoToPg = document.all("txtGoToPgNo").value;
	if(GoToPg * 1 == 0)
	{
	alert("Invalid value in Go To Page #");
	return false;
	}
	
		if(TotPg * 1 < GoToPg * 1)
		{
		alert("Go to page no. must be less than total pages i.e. "+TotPg);
		return false;
		}
		else
		{
		return true;
		}
	}
	function ClearFilter()
	{
	document.all("txtsearchFromSlip").value="";
	document.all("txtSearchToSlip").value="";
	document.all("txtSearchSeries").value="";
	document.all("txtSearchFromDate").value="dd/mm/yyyy";
    document.all("txtSearchToDate").value = "dd/mm/yyyy";
    document.all("lstSearchInstType").selectedIndex = 0;
	}
	
	function optOldFormat_click()
	{
		document.getElementById("txtFromSlipNo").value="";
		document.getElementById("txtToSlipNo").value="";
		document.getElementById("txtFromSlipNo").maxLength="8";
	}
	function optNewFormat_click()
	{
	var Series = document.all("txtSeries").value;
		if(Series.length>2)
		{
			document.all("txtSeries").value="";
			alert("As per new DIS format Slip series can be of maximum 2 character long.");
		}
		document.getElementById("txtFromSlipNo").maxLength="10";
		document.getElementById("txtFromSlipNo").value="";
		document.getElementById("txtToSlipNo").value="";
	}

		</script>
</HEAD>
<body language=javascript 
onload=InitializeMenuArea();addhandlers(document.all);body_onload()>
<DIV 
style="Z-INDEX: 1; POSITION: absolute; WIDTH: 98%; VISIBILITY: visible; TOP: 10px; LEFT: 30px">
<form id=SlipBookInventory method=post runat="server">
<TABLE id=Table2 border=0 cellSpacing=1 cellPadding=1 width="100%">
  <TR>
    <TD width="100%"><asp:label id=lblTitle runat="server" CssClass="pagetitle" Font-Bold="True" Font-Size="X-Small" Height="20px" Width="348px">Create Slip Book</asp:label><asp:label id=lblMessage runat="server" CssClass="lblerror" Height="8px" Width="233px" ForeColor="Red"></asp:label></TD></TR>
  <TR>
    <TD style="HEIGHT: 15px" width="100%"></TD></TR>
  <TR>
    <TD width="100%">
      <TABLE style="WIDTH: 731px" id=Table5 border=0 cellSpacing=0 cellPadding=0 
      width=731>
        <TR>
          <TD vAlign=top width=470>
            <TABLE 
            style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; DISPLAY: block; VISIBILITY: visible; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid" 
            id=tblFilter border=0 cellSpacing=1 cellPadding=1 width="100%" 
             runat="server">
              <TR>
                <TD colSpan=4><STRONG 
                  ></STRONG></TD></TR>
              <TR>
                <TD>Instruction</TD>
                <TD><SELECT style="WIDTH: 168px" 
                  id=lstSearchInstType name=lstSearchInstType 
                   runat="server"></SELECT></TD>
                <TD>Slip&nbsp;Series&nbsp;like</TD>
                <TD><INPUT 
                  style="WIDTH: 86px; HEIGHT: 20px" id=txtSearchSeries 
                  class=InputText maxLength=8 size=12 name=txtSearchSeries 
                   runat="server"></TD></TR>
              <TR>
                <TD>Slip No. From</TD>
                <TD><INPUT 
                  style="WIDTH: 86px; HEIGHT: 20px" id=txtsearchFromSlip 
                  class=InputText 
                  onchange="CopyTo(this.value,'txtSearchToSlip');" maxLength=16 
                  size=12 name=txtsearchFromSlip 
                  runat="server"></TD>
                <TD>To</TD>
                <TD><INPUT 
                  style="WIDTH: 86px; HEIGHT: 20px" id=txtSearchToSlip 
                  class=InputText maxLength=16 size=12 name=txtSearchToSlip 
                   runat="server"></TD></TR>
              <TR>
                <TD>Date&nbsp;from</TD>
                <TD><INPUT style="HEIGHT: 20px" 
                  id="txtSearchFromDate" class="InputText" value="dd/mm/yyyy" 
                  maxLength="10" size="12" name="txtSearchFromDate" 
                   runat="server"></TD>
                <TD>To</TD>
                <TD><INPUT 
                  style="WIDTH: 86px; HEIGHT: 20px" id=txtSearchToDate 
                  class="InputText" value="dd/mm/yyyy" maxLength="10" size="12" 
                  name="txtSearchToDate" 
runat="server"></TD></TR>
              <TR>
                <td><INPUT 
                  style="WIDTH: 8px; HEIGHT: 20px" id=hdnReleaseStatus size=1 
                  type=hidden name=hdnReleaseStatus 
                  runat="server"> <INPUT style="WIDTH: 8px; HEIGHT: 20px" 
                  id=hdnSlipNoFormatId size=1 type=hidden name=hdnSlipNoFormatId 
                   runat="server"> <INPUT 
                  style="WIDTH: 8px; HEIGHT: 20px" id=hdnInventoryId size=1 
                  type=hidden name=hdnInventoryId 
                  runat="server"> <INPUT style="WIDTH: 12px; HEIGHT: 19px" 
                  id=hdnUserId size=1 type=hidden name=Hidden1 
                   runat="server"> </td>
                <td><asp:checkbox id=chkMode runat="server" Width="176px" Text="View Pending Requests"></asp:checkbox>&nbsp; 
                </td>
                <TD colSpan=2 align=right><INPUT accessKey=e style="WIDTH: 80px; HEIGHT: 20px" id=cmdSearchBookInvDetails class=InputButton title="Release Accounts" onclick="return ValidateInputs();" value=Search type=submit name=cmdSearchBookInvDetails runat="server"> 
<INPUT accessKey=c style="WIDTH: 80px; HEIGHT: 20px" id=cmdClear class=inputbutton onclick=ClearFilter() value=Clear type=button></TD></TR></TABLE>
            <TABLE 
            style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; WIDTH: 100%; HEIGHT: 84px; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid" 
            id=pnlSlipBookSearch border=1 cellSpacing=0 cellPadding=0 
             runat="server">
              <TR>
                <TD><asp:button accessKey=[ id=cmdFirst runat="server" CssClass="InputButton" Height="20px" Width="20px" Text="<<"></asp:button>&nbsp;<asp:button accessKey=, id=CmdPrev runat="server" CssClass="Inputbutton" Height="20px" Width="20px" Text="<" CausesValidation="False"></asp:button>&nbsp;&nbsp; 
                  Page: <asp:label id=currentpg runat="server" Width="21px">1</asp:label>&nbsp;&nbsp;of&nbsp; 
<asp:label id=TotalPg runat="server" Width="23px">1</asp:label>&nbsp;&nbsp; 
<asp:button accessKey=. id=cmdNext runat="server" CssClass="Inputbutton" Height="20px" Width="20px" Text=">" CausesValidation="False"></asp:button>&nbsp;<asp:button accessKey=] id=cmdLast runat="server" CssClass="InputButton" Height="20px" Width="20px" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp; 
                  <INPUT style="WIDTH: 51px; DISPLAY: none; HEIGHT: 20px" 
                  id=txtGoToPgNo class=InputText maxLength=5 size=3 
                  name=txtsearchFromSlip 
                  runat="server">&nbsp; <INPUT accessKey=g style="WIDTH: 31px; DISPLAY: none; HEIGHT: 20px" id=cmdGoToPg class=InputButton onclick="return ValidateGoToPgNo();" value=Go type=submit name=Submit1 runat="server">&nbsp;</TD></TR>
              <TR>
                <TD><asp:xml id=XmlBookInvDetails runat="server" TransformSource="css/BookInvDetailsEntry.xslt"></asp:xml></TD></TR>
              <TR style="DISPLAY: none" id=rowAutho align=right 
               runat="server">
                <TD>Release All Checked Books <asp:button accessKey=L id=cmdReleaseBooks runat="server" CssClass="Inputbutton" Height="23px" Width="83px" Text="Release" CausesValidation="False" Enabled="False"></asp:button></TD></TR></TABLE><asp:label id=lblSearchResult runat="server" Height="15px" Width="243px" ForeColor="Red"></asp:label></TD>
          <TD vAlign=top>
            <TABLE 
            style="BORDER-BOTTOM: lightsteelblue 1px solid; BORDER-LEFT: lightsteelblue 1px solid; BORDER-TOP: lightsteelblue 1px solid; BORDER-RIGHT: lightsteelblue 1px solid" 
            id=pnlSlipBookInvDetails cellSpacing=0 cellPadding=0 width=350 
             runat="server">
              <TR>
                <TD colSpan=2><STRONG 
                  ></STRONG></TD></TR>
              <TR>
                <TD>Inst Code</TD>
                <TD><SELECT style="WIDTH: 207px" 
                  id=ddlInstType onchange=cmdNew_OnClick(); name=ddlInstType 
                   runat="server"></SELECT> <INPUT 
                  style="WIDTH: 204px; DISPLAY: none; HEIGHT: 20px; VISIBILITY: hidden" 
                  id=txtInstruction class=inputtext readOnly size=28 name=Text1 
                   runat="server"></TD></TR>
              <TR id=rowAllowedInst>
                <TD colSpan=2>
                  <TABLE 
                  style="BORDER-BOTTOM: 1px solid; BORDER-LEFT: 1px solid; BORDER-TOP: 1px solid; BORDER-RIGHT: 1px solid" 
                  id=Table4 border=0 cellSpacing=0 cellPadding=0 width="100%" 
                  >
                    <TR>
                      <TD></TD></TR>
                    <TR>
                      <TD><asp:checkboxlist id=chkLstInst runat="server" Enabled="False" RepeatColumns="1" RepeatDirection="Horizontal"></asp:checkboxlist></TD></TR></TABLE></TD></TR>
              <TR>
                <TD>No. Of Books</TD>
                <TD><INPUT onblur=calculateToSlipNo() 
                  style="WIDTH: 67px; HEIGHT: 20px" id=txtNoOfBooks 
                  class=inputtext value=1 maxLength=8 size=5 name=txtNoOfBooks 
                   runat="server">&nbsp;</TD></TR>
              <TR>
                <TD>No. Of Pages </TD>
                <TD><INPUT onblur=calculateToSlipNo() 
                  style="WIDTH: 68px; HEIGHT: 20px" id=txtNoOfPages 
                  class=inputtext value=1 maxLength=8 size=6 name=txtNoOfPages 
                   runat="server"></TD></TR>
              <TR>
                <TD>Series Part</TD>
                <TD><INPUT 
                  style="WIDTH: 68px; HEIGHT: 20px" id=txtSeries class=InputText 
                  maxLength=8 width=77 size=6 height=20 name=txtSeries 
                   runat="server"></TD></TR>
              <TR>
                <TD>Number From </TD>
                <TD><INPUT onblur=calculateToSlipNo() 
                  style="WIDTH: 130px; HEIGHT: 20px" id=txtFromSlipNo 
                  class=inputtext maxLength=8 size=16 name=txtNoOfBooks 
                   runat="server"></TD></TR>
              <TR>
                <TD>Number To</TD>
                <TD><INPUT 
                  style="WIDTH: 130px; HEIGHT: 20px" id=txtToSlipNo 
                  class=InputText readOnly size=16 name=txtToSlipNo 
                   runat="server"></TD></TR>
              <TR>
                <TD style="HEIGHT: 14px">Location</TD>
                <TD style="HEIGHT: 14px"><INPUT 
                  style="WIDTH: 143px; HEIGHT: 20px" id=txtLocationId 
                  class=InputText maxLength=20 size=18 name=txtLocationId 
                   runat="server">&nbsp;<BUTTON 
                  style="WIDTH: 20px; HEIGHT: 20px" id=cmdSearchLocations 
                  class=InputButton onclick=cmdSearchLocations_onclick(); 
                  name=cmdSaveBtn 
                  runat="server">...</BUTTON></TD></TR>
              <TR style="DISPLAY: none" id=trInventoryMode 
                ><TD style="HEIGHT: 14px" 
                >Inventory Mode</TD>
                <TD style="HEIGHT: 14px"><SELECT 
                  style="WIDTH: 144px" id=lstInventoryMode name=lstInventoryMode 
                   runat="server"><OPTION selected value=S 
                    >Stamped</OPTION><OPTION value=P 
                    >Preprinted</OPTION></SELECT></TD></TR>
              <TR>
                <TD>Inventory Format</TD>
                <TD><INPUT id="optOldFormat" value="Old" 
                   type="radio" name="optOldFormat" 
                  runat="server" onclick="return optOldFormat_click();">Old &nbsp; <INPUT id="optNewFormat" value="New" CHECKED 
                  type=radio name="optOldFormat" onclick="return optNewFormat_click();"
                  runat="server">New</TD></TR>
              <TR>
                <TD>Booklet Type</TD>
                <TD><INPUT id=optNormalInventoryBook 
                  value="Normal Inventory Book" CHECKED type=radio 
                  name=optNormalInventoryBook 
                  runat="server">Normal Inventory Book &nbsp; <INPUT 
                  id=optLooseSlip value="Loose Slip" type=radio 
                  name=optNormalInventoryBook runat="server">Loose 
                  Slip</TD></TR>
              <TR>
                <TD colSpan=2>
                  <div id=DivOprInfo></div></TD></TR>
              <TR>
                <TD colSpan=2 align=right><INPUT 
                  style="WIDTH: 15px; HEIGHT: 19px" id=hdnMode size=1 
                  type=hidden name=hdnMode runat="server"> 
                  <INPUT style="WIDTH: 16px; HEIGHT: 20px" id=hdnSlipSeries 
                  size=1 type=hidden name=hdnSlipSeries 
                  runat="server"> <INPUT style="WIDTH: 16px; HEIGHT: 20px" 
                  id=hdnFromSlipNo size=1 type=hidden name=Hidden1 
                   runat="server"> <INPUT 
                  style="WIDTH: 16px; HEIGHT: 20px" id=hdnLastModifiedOn size=1 
                  type=hidden name=Hidden1 runat="server"> 
                  <INPUT style="WIDTH: 16px; HEIGHT: 20px" id=hdnvalid 
                  value=true size=1 type=hidden name=hdnvalid 
                   runat="server"> <INPUT 
                  style="WIDTH: 16px; HEIGHT: 20px" id=hdnSaveMode value=Create 
                  size=1 type=hidden name=hdnSaveMode 
                  runat="server"> <INPUT accessKey=n style="WIDTH: 80px; HEIGHT: 20px" id=cmdNew class=Inputbutton onclick=cmdNew_OnClick(); value=" New " type=button name=cmdNew runat="server"> 
<INPUT accessKey=S style="WIDTH: 80px; HEIGHT: 20px" id=cmdCreateSlipBooks class=Inputbutton onclick="return validateEntry();" value=Create type=submit name=cmdCreateSlipBooks runat="server"> 
<INPUT accessKey=d style="WIDTH: 80px; HEIGHT: 20px" id=cmdDelete class=Inputbutton disabled onclick="return cmdDelete_OnClick();" value=Delete type=submit name=cmdDelete runat="server"></TD></TR></TABLE></TD></TR></TABLE></TD></TR></TABLE>
<TABLE id=Table1 border=0 cellSpacing=0 cellPadding=0 width="100%">
  <TR>
    <TD></TD></TR></TABLE></form><INPUT 
id=hdnHelpFileName value=..\nsdl\help\1033\Help_Slip_inventory.htm type=hidden 
name=hdnHelpFileName> </DIV>
<div 
style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 5px; LEFT: 550px" 
id=DivToggleErros runat="server"><span style="CURSOR: hand" 
id=s1 onclick=HideErrors(); runat="server"><u>Hide Errors</u></span> </div>
<div 
style="Z-INDEX: 102; POSITION: absolute; BACKGROUND-COLOR: gainsboro; DISPLAY: none; COLOR: #ff0033; TOP: 18px; LEFT: 550px" 
id=divErrors runat="server"></SPAN></div>
	</body>
</HTML>

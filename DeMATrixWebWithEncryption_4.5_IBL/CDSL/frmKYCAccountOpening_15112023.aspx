<%@ Page language="c#" Codebehind="frmKYCAccountOpening.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmKYCAccountOpening"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>KYC Account Opening</title>
		<META http-equiv="Content-Type" content="text/html; charset=utf-8">
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="./scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<script language="javascript" type="text/javascript">
var xmlKRA = "";
var xmlKRAData = "";
var xmlDOMKRAMasters = "";
var xmlDOMKRADATA = "";

function fnKRATabClick( nTab )
 {      
	ErrorHandlerPageName = "frmKYCAccountOpening.aspx";
	ErrorHandlerFunctionName = "fnKRATabClick";
   if(event!=null)
   { 
	event.cancelBubble = true;
 	el = event.srcElement;
 
	document.all("tabs1").className = "clsTab";
	document.all("tabs2").className = "clsTab";
	document.all("tabs3").className = "clsTab";
	document.all("tabs4").className = "clsTab";
	document.all("tabs5").className = "clsTab";
	
	document.all("tabs"+nTab).className = "clsTabSelected";
	event.returnValue = false;
   }
 }
function DetailsDiv() 
       { 
         if (document.getElementById("DetailsDiv").style.display == "none") 
         { 
           document.getElementById("DetailsDiv").style.display = "block";
		   document.getElementById("applDetailsDiv").style.display = "none";
		   document.getElementById("contactDetailsDiv").style.display = "none";
		   document.getElementById("signatoryDiv").style.display = "none";
		   document.getElementById("otherDetailsDiv").style.display = "none"; 
		   
		   fnKRATabClick('1');
         } 
         else 
         { 
           document.getElementById("DetailsDiv").style.display = "block"; 
         } 
       } 

function applDetailsDiv() 
       { 
         if (document.getElementById("applDetailsDiv").style.display == "none") 
         { 
           document.getElementById("DetailsDiv").style.display = "none";
		   document.getElementById("applDetailsDiv").style.display = "block";
		   document.getElementById("contactDetailsDiv").style.display = "none";
		   document.getElementById("signatoryDiv").style.display = "none";
		   document.getElementById("otherDetailsDiv").style.display = "none"; 
		   fnKRATabClick('2');
         } 
         else 
         { 
           document.getElementById("applDetailsDiv").style.display = "block"; 
         } 
       }

function contactDetailsDiv() 
       { 
         if (document.getElementById("contactDetailsDiv").style.display == "none") 
         { 
           document.getElementById("DetailsDiv").style.display = "none";
		   document.getElementById("applDetailsDiv").style.display = "none";
		   document.getElementById("contactDetailsDiv").style.display = "block";
		   document.getElementById("signatoryDiv").style.display = "none";
		   document.getElementById("otherDetailsDiv").style.display = "none"; 
		   fnKRATabClick('3');
         } 
         else 
         { 
           document.getElementById("contactDetailsDiv").style.display = "block"; 
         } 
       }

function signatoryDiv() 
       { 
		var EntityType = document.all("ENTITY_TYPE").value;
		if(EntityType == "I")
		{
			document.getElementById("signatoryDiv").style.display = "none"; 
			alert("Signatory Details are not allowed for Individual Entity");
			return;
		}
         if (document.getElementById("signatoryDiv").style.display == "none") 
         { 
           document.getElementById("DetailsDiv").style.display = "none";
		   document.getElementById("applDetailsDiv").style.display = "none";
		   document.getElementById("contactDetailsDiv").style.display = "none";
		   document.getElementById("signatoryDiv").style.display = "block";
		   document.getElementById("otherDetailsDiv").style.display = "none"; 
		   fnKRATabClick('4');
         } 
         else 
         { 
           document.getElementById("signatoryDiv").style.display = "block"; 
         } 
       }

function otherDetailsDiv() 
       { 
         if (document.getElementById("otherDetailsDiv").style.display == "none") 
         { 
           document.getElementById("DetailsDiv").style.display = "none";
		   document.getElementById("applDetailsDiv").style.display = "none";
		   document.getElementById("contactDetailsDiv").style.display = "none";
		   document.getElementById("signatoryDiv").style.display = "none";
		   document.getElementById("otherDetailsDiv").style.display = "block"; 
		   fnKRATabClick('5');
         } 
         else 
         { 
           document.getElementById("otherDetailsDiv").style.display = "block"; 
         } 
       }
function ToggleFieldsForEntityType(mCurrentEntityType)
	{	
		addhandlers(document.all);
	  	var oEleList = document.getElementsByTagName("TR");
		oEleList = document.getElementsByTagName("TR");
		for(var i =0;i<oEleList.length;i++)
		{
		    if(oEleList[i].fieldCatg == 'Ind' || oEleList[i].fieldCatg == 'nonInd')
		    {
		    }
			if(mCurrentEntityType == 'Ind' && oEleList[i].fieldCatg == 'Ind')
				oEleList[i].style.display = "inline";
			if(mCurrentEntityType == 'nonInd' && oEleList[i].fieldCatg == 'Ind')
				oEleList[i].style.display = "none";
			if(mCurrentEntityType == 'Ind' && oEleList[i].fieldCatg == 'nonInd')
				oEleList[i].style.display = "none";
			if(mCurrentEntityType == 'nonInd' && oEleList[i].fieldCatg == 'nonInd')
				oEleList[i].style.display = "inline";
		}
		
		showHideRegistrationNo();
		DetailsDiv();
		fnSetControlPropertiesForKRAType();
		
	}
		
	function showHideRegistrationNo()
	{
	 	var EntityType = document.all("ENTITY_TYPE").value; 
	 	if(EntityType == 'I')
		{
			document.all("lblID_PROOF_OTHERS").innerText  = "PASSPORT / PIO Card / OCI Card no.";
			document.all("lblID_PROOF_OTHERS_REMARKS").innerText  = "";
		}
		else
		{
			document.all("lblID_PROOF_OTHERS").innerText  = "Entity Registration Number";
			document.all("lblID_PROOF_OTHERS_REMARKS").innerHTML  = '<span style="color:red;font-weight:bold">*</span> Mandatory for Non-Individual Accounts, enter PAN For HUF accounts';
		}
	}
    function populateExmpt(_EXEMPTION_FLAG,_EXEMPTION_CATEGORY)
	{
		var mExmpt = document.getElementById(_EXEMPTION_FLAG);
		var xml = mainWindow.parent.frames("Footer").document.all('xmlExptDtls');
		var objTypesXMLDOM = new ActiveXObject("Microsoft.XMLDOM");
		
	
		if(!objTypesXMLDOM.loadXML(xml.innerText))
		{
			var Err = "XML string incorrect";
			alert (Err);
		}
		else
		{
			var nodes = objTypesXMLDOm.document.getElementsByTagName("_EXEMPTION_FLAG/_EXEMPTION_CATEGORY");
			for(var i=0 ; i < nodes.length ; i++)
			{
				newoption = document.createElement("OPTION");
				newoption.value = nodes.item(i).attributes.item(0).text;
				newoption.text = nodes.item(i).attributes.item(1).text + " ("+ newoption.value +")";
				mIdProof.add(newoption);
			}
		}
	}
 

function body_onload()
{
	//var windowName = window.name;
	//if(windowName != "KYCAccountOpeningWindow") 
	addhandlers(document.all);
	
	xmlKRA = document.all('hdnKRAMasterData').value; //xml data is defined 
	xmlKRAData = document.all('hdnKRAXML').value; //xml data is defined 
	document.all('hdnKRAXML').value = "";
	document.all('hdnKRAMasterData').value = "";
	
	xmlDOMKRAMasters = new ActiveXObject("Microsoft.XMLDOM");
	if(!xmlDOMKRAMasters.loadXML('<X>'+xmlKRA+'</X>'))//why <X> is mentioned
	{
			var Err = "XML string incorrect";
			alert(Err);
	}
	
	populateKRAMASTERS();
	
	if(xmlKRAData != "")
	{
		xmlDOMKRADATA = new ActiveXObject("Microsoft.XMLDOM");
		if(!xmlDOMKRADATA.loadXML('<X>'+xmlKRAData+'</X>'))//why <X> is mentioned
		{
				var Err = "XML string incorrect";
				alert(Err);
		}
		PopulateFormControlData();
	}
 
	disablePanExemtionDetails();
	disableOtherFields();
	showHideRegistrationNo();
	enableDisableIPVDetail();
	enableDisableOldClientDetail()
	MakeReadOnlyWriteOnly();
	fnSetControlPropertiesForKRAType();
	fnKRATabClick('1');	
	
	
	if(document.all("hdnMenu").value == "NDML")
	{
		loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
		loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
		loadjscssfile("../NSDL/css/menu.css", "css") ;
	}
	else
	{
		loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
		loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
		loadjscssfile("../CDSL/css/menu.css", "css") ;
	}
	
}

function PopulateFormControlData()
{
	if(xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA"))
	{
		var KRANode = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA");
				//alert(KRANode);
				//alert(KRANode.xml);
				//alert(xmlKRAData);
		if(KRANode.childNodes.length == 0)
			return "";
		for(var i=0; i< KRANode.childNodes.length;i++)
		{
			try
			{
					var ctrlType="";
					try
					{
						ctrlType=document.all(KRANode.childNodes.item(i).tagName).ctrlType;
					}
					catch(e){ctrlType = "";}

					if(ctrlType == "date")
					{
						if(KRANode.childNodes.item(i).text.length > 9)
						{
							var dtValue = KRANode.childNodes.item(i).text.substring(8,10) + "/"+ KRANode.childNodes.item(i).text.substring(5,7) +"/" + KRANode.childNodes.item(i).text.substring(0,4);
							
							if(dtValue == "01/01/1900")
								dtValue = "dd/mm/yyyy";
							
							document.all(KRANode.childNodes.item(i).tagName).value= dtValue;	
						}
					}
					else
					{
						if(document.all(KRANode.childNodes.item(i).tagName).type=="checkbox")
						{
							var bChecked=false;
							if(KRANode.childNodes.item(i).text == "Y")
								bChecked= true;
							document.all(KRANode.childNodes.item(i).tagName).checked= bChecked;
						}
						else
						{
							document.all(KRANode.childNodes.item(i).tagName).value= KRANode.childNodes.item(i).text;
						}
					}
			}
		catch(e)
			{
				//alert(KRANode.childNodes.item(i).tagName + ":" + KRANode.childNodes.item(i).text + ":" + e.description);
			}
		}//for
		document.all('hdnKRAType').innerText=document.all("KRA_CODE").options[document.all("KRA_CODE").selectedIndex].text;
		document.all('hdnIsIndividualOrNonIndividual').value=document.all('ENTITY_TYPE').value;
		
		if(document.all('ENTITY_TYPE').value=='')
		 document.all('ENTITY_TYPE').value='I';
		 
		
	}//if
}

function populateKRAMASTERS()//KRACode,EntityType
{  
		var InvalidCtrlName="";//why this variable is defined
			//here the control names are added to var name nodes
			var nodes = xmlDOMKRAMasters.getElementsByTagName("FIELDMASTERMAP");
			for(var i=0; i < nodes.length ; i++)//loop is created to find all the control names present
			{
				var fldName =  nodes.item(i).attributes.item(0).text;
				var masterName = nodes.item(i).attributes.item(1).text; 	

				var mlstCtrlName = document.getElementById(fldName);
	
				//here checking if any controls if not present then alert msg appears
				if (mlstCtrlName == null)
				{
					alert("mlstCtrlName is null : " + fldName + " : " + masterName);
					InvalidCtrlName = InvalidCtrlName + " ,  " + fldName; 
				}
				//otherwise it goea ahead with othe controls & removes the already present options
				else
				{	
					var OptionSize = mlstCtrlName.options.length-1 ;
					for (var a= OptionSize; a>=0; a--)		  
						mlstCtrlName.remove(a);	
					
					// a new var is defined for all the masternames containing the options
					var nodesData = xmlDOMKRAMasters.getElementsByTagName(masterName);
					
					var EntityType = document.all("ENTITY_TYPE").value;
					var KRACode = document.all("KRA_CODE").value ;
						if(EntityType == "I")
							EntityType=1;
						if(EntityType == "N")
							EntityType=2;
							
					//alert("EntityType : " + EntityType + " & KRACode : " + KRACode);
					
					//code add to insert 'select' option in masters
					newoption = document.createElement("OPTION");
					newoption.value = 0 ;
					newoption.text = "--Select--" ;
					mlstCtrlName.add(newoption);
					
					for(var j=0 ; j< nodesData.length ; j++)
					{	
						var MasterKRACode = nodesData.item(j).attributes.item(0).text;
						var MasterEntityType= nodesData.item(j).attributes.item(1).text;
						
						if(MasterEntityType == "I")
							MasterEntityType=1;
						if(MasterEntityType == "N")
							MasterEntityType=2;
						
						if(KRACode== MasterKRACode || EntityType == "")
						{
							if(EntityType == MasterEntityType || MasterEntityType =="0" || EntityType=="")
							{
								newoption = document.createElement("OPTION");//defining new option with a loop & adding it to the list
								newoption.value = nodesData.item(j).attributes.item(2).text ;
								newoption.text = nodesData.item(j).attributes.item(3).text + " (" + newoption.value +")" ;
								mlstCtrlName.add(newoption);											
							}
						}
					}
					mlstCtrlName.value=0;//to select defalul value as '--Select--'
				}
			}
		
		if (InvalidCtrlName != "")
		{
			alert(InvalidCtrlName);//dint understand the last alert
		}
		
	if(document.all("saveBtn").style.display == "inline" && document.all("saveBtn").disabled==false)
		document.all("saveBtn").focus();
		
	if(document.all('hdnMode').value=='NEW')
	{
		setIndiaAsDefaultCountry();
	}
	
}
function fnSetControlPropertiesForKRAType() 
{  
		var xmlControlLength="";
		var xmlDOMControl = new ActiveXObject("Microsoft.XMLDOM");		
		if(!xmlDOMControl.loadXML(document.all("xmlKYCContrls").innerHTML))
		{		
			var Err = "XML string incorrect " ;
			alert(Err);		
			return;
		}

		var EntityType = document.all("ENTITY_TYPE").value;
		var KRACode = document.all("KRA_CODE").value ;
			if(EntityType == "I")
				EntityType=1;
			if(EntityType == "N")
				EntityType=2;
			

	 	var nodes = xmlDOMControl.getElementsByTagName("CONTROL");
		for(var i=0; i < nodes.length ; i++) 
		{
			var fldName =  nodes.item(i).attributes.item(0).text;
			var KRACatg =  nodes.item(i).attributes.item(1).text;
			var NDMLMaxLength =  nodes.item(i).attributes.item(2).text;
			var CVLMaxLength =  nodes.item(i).attributes.item(3).text;
			var mlstCtrlName = document.getElementById(fldName);
			if (mlstCtrlName == null)
			{
				alert("mlstCtrlName is null : " + fldName + " : " + masterName);
				InvalidCtrlName = InvalidCtrlName + " ,  " + fldName; 
			}
			else
			{ 
				if( EntityType == 2 && fldName =='ID_PROOF_OTHERS' )
				{ 
						NDMLMaxLength=50;   
						CVLMaxLength=50;   
				}
				
				if( KRACode == 1)
				{
					if( EntityType == 2 && fldName =='HOLDER_NAME' )
					{ 
						NDMLMaxLength=250;   //for Non-Individual NDML Holder   
					}
					mlstCtrlName.maxLength = NDMLMaxLength;
				}
				else
				{
					mlstCtrlName.maxLength = CVLMaxLength;
				}
				
				
				
				if(( EntityType == 1 && KRACatg == 2)|| ( EntityType == 2 && KRACatg == 1))
				{
					mlstCtrlName.parentElement.parentElement.style["display"]="none";
				}
				else
				{
					mlstCtrlName.parentElement.parentElement.style["display"]="inline";
				}
				
			}
		}
					 
}
function MakeReadOnlyWriteOnly()
{//document.all('hdnMode').value='View';
	if(document.all('hdnFormAction').value=='VIEW' || document.all('hdnFormAction').value=='CANCEL' || document.all('hdnFormAction').value=='RELEASE' || document.all('hdnFormAction').value=='REJECT')
	{
			//To disable master controls  
			var nodes = xmlDOMKRAMasters.getElementsByTagName("FIELDMASTERMAP");
			for(var i=0; i < nodes.length ; i++)//loop is created to find all the control names present
			{
				try
				{
				var fldName =  nodes.item(i).attributes.item(0).text;
				document.getElementById(fldName).disabled=true;
				}
				catch(e){}
			}
			//To disable Holder info's other controls   
			if(xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA")) 
			{  
				var nodes = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA"); 
				for(var i=0; i < nodes.childNodes.length ; i++)//loop is created to find all the control names present
				{
					try
					{
					var fldName =  nodes.childNodes.item(i).tagName;
					document.getElementById(fldName).disabled=true;
					}
					catch(e1){}
				}
			}
			//To disable Signatory info's other controls   
			if(xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA1"))//for Non-Indivdual case only
			{
				var nodes = xmlDOMKRADATA.selectSingleNode("X/NewDataSet/KRADATA1"); 
				for(var i=0; i < nodes.childNodes.length ; i++)//loop is created to find all the control names present
				{
					try
					{//alert(nodes.childNodes.item(i).tagName);
					var fldName =  nodes.childNodes.item(i).tagName;
					document.getElementById(fldName).disabled=true;
					}
					catch(e1){}
				}
			}
			document.all("cmdNew").disabled=true;
			document.all("cmdSave").disabled=true;
			document.all("cmdClear").disabled=true;
			document.all("cmdDelete").disabled=true;
			document.all("RESIDENTIAL_STATUS_PROOF").disabled=true;
			document.all("PAN_EXEMPTION_PROOF").disabled=true;
		 
			
	}
	
}
function clearHolderInfo()
{
document.all("PAN").value='';
document.all("KRA_CODE").selectedIndex=0;
document.all("ENTITY_TYPE").selectedIndex=0;
document.all("APPLICATION_NO").value='';
document.all("DATE_OF_APPLICATION").value='dd/mm/yyyy';
document.all("HOLDER_NAME").value='';
document.all("PAN_EXEMPTION_FLAG").selectedIndex=0;
document.all("PAN_EXEMPTION_CATEGORY").selectedIndex=0;
document.all("PAN_EXEMPTION_PROOF").selectedIndex=0;
document.all("ENTITY_STATUS").selectedIndex=0;
document.all("ENTITY_STATUS_OTHERS").value='';
document.all("RESIDENTIAL_STATUS_PROOF").selectedIndex=0;
document.all("HOLDER_FATHER_NAME").value='';
document.all("GENDER").selectedIndex=0;
document.all("MARITAL_STATUS").selectedIndex=0;
document.all("DATE_OF_BIRTH").value='dd/mm/yyyy';
document.all("DATE_OF_COMMENCEMENT").value='dd/mm/yyyy';
document.all("NATIONALITY_FLAG").selectedIndex=0;
document.all("NATIONALITY").value='';
document.all("UID_DID").value='';
document.all("ID_PROOF").selectedIndex=0;
document.all("ID_PROOF_OTHERS").value='';
document.all("CORR_ADD_PROOF").selectedIndex=0;
document.all("CORR_ADD_PROOF_OTHERS").value='';
document.all("CORR_ADD_PROOF_REF").value='';
document.all("CORR_ADD_PROOF_REF_EXPIRY").value='dd/mm/yyyy';
document.all("CORR_ADDRESS_1").value='';
document.all("CORR_ADDRESS_2").value='';
document.all("CORR_ADDRESS_3").value='';
document.all("CORR_CITY").value='';
document.all("CORR_COUNTRY").selectedIndex=0;
document.all("CORR_COUNTRY_OTHERS").value='';
document.all("CORR_PIN").value='';
document.all("CORR_STATE").selectedIndex=0;
document.all("CORR_STATE_OTHERS").value='';
document.all("RES_TEL_ISD").value='';
document.all("RES_TEL_NO").value='';
document.all("RES_TEL_STD").value='';
document.all("OFF_TEL_ISD").value='';
document.all("OFF_TEL_NO").value='';
document.all("OFF_TEL_STD").value='';
document.all("MOB_TEL_ISD").value='';
document.all("MOB_TEL_NO").value='';
document.all("FAX_TEL_ISD").value='';
document.all("FAX_TEL_NO").value='';
document.all("FAX_TEL_STD").value='';
document.all("GROSS_ANNUAL_INCOME").selectedIndex=0;
document.all("HOLDER_EMAIL_ID").value='';
document.all("IPV_DATE").value='dd/mm/yyyy';
document.all("IPV_PERFORMED").selectedIndex=0;
document.all("NETWORTH").value='';
document.all("NETWORTH_DATE").value='dd/mm/yyyy';
document.all("OCCUPATION").selectedIndex=0;
document.all("OCCUPATION_OTHERS").value='';
document.all("PERM_FORN_ADD_PROOF").selectedIndex=0;
document.all("PERM_FORN_ADD_PROOF_OTHERS").value='';
document.all("PERM_FORN_ADD_PROOF_REF").value='';
document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value='dd/mm/yyyy';
document.all("PERM_FORN_ADD_SAME_AS_CORR").checked=false;
document.all("PERM_FORN_ADDRESS_1").value='';
document.all("PERM_FORN_ADDRESS_2").value='';
document.all("PERM_FORN_ADDRESS_3").value='';
document.all("PERM_FORN_CITY").value='';
document.all("PERM_FORN_PIN").value='';
document.all("PERM_FORN_STATE").selectedIndex=0;
document.all("PERM_FORN_STATE_OTHERS").value='';
document.all("PERM_FORN_COUNTRY").selectedIndex=0;
document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value='';
document.all("PLACE_OF_INCORPORATION").value='';
document.all("POLITICAL_CONNECTION").selectedIndex=0;
document.all("RECEIVED_SELF_CERTIFIED_COPIES").checked=false;
document.all("RECEIVED_TRUE_COPIES").checked=false;
document.all("OTHER_INFO_FLAG").selectedIndex=0;

}
function clearSignatoryDetails()
{  
		document.all("hdn_SERIAL_NO").value=0;
		document.all("SIGNATORY_NAME").value='';
		document.all("SIGNATORY_UID_DID").value='';
		document.all("RELATION_WITH_APPLICANT").selectedIndex=0;
		document.all("RELATION_WITH_APPLICANT_OTHERS").value='';
		document.all("SIGNATORY_PAN").value='';
		document.all("SIGNATORY_POLITICAL_CONNECTION").selectedIndex=0;
		document.all("PERM_ADDRESS_LINE_1").value='';
		document.all("PERM_ADDRESS_LINE_2").value='';
		document.all("PERM_ADDRESS_LINE_3").value='';
		document.all("PERM_CITY").value='';
		document.all("PERM_PIN").value='';
		document.all("PERM_STATE").selectedIndex=0;
		document.all("PERM_STATE_OTHERS").value='';
		document.all("PERM_COUNTRY").selectedIndex=0;
		document.all("PERM_COUNTRY_OTHERS").value='';
		document.all("SIGNATORY_PAN_EXEMPTION_PROOF").selectedIndex=0;
		document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled=false;
		
		document.all("cmdSave").innerText="Save";
		document.all("hdnIsSaveOrUpdateSignatory").value="Save";
		
		if(document.all("cmdDelete"))
			document.all("cmdDelete").style.display="none";
		
		
		
}
function ManageNewButton()
{
 if(confirm('Do you want to clear the form for new entry, Changes will be lost?'))
 {
	clearHolderInfo();
	document.all('hdnFormAction').value="";
	return true;
 }
 else
 {
	return false;
 }
}

// function to validate email id
function ValidateEmailId(Ctrl,sEmailId)
{
	if(sEmailId.length ==0)
		return;
	//var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";    
	
	if(	(sEmailId.indexOf("@") == 0)||
		(sEmailId.indexOf("@") < 0)||
		(sEmailId.indexOf(".") < 0)||
		(sEmailId.indexOf("@@") >= 0)||
		(sEmailId.indexOf("@.") >= 0)||
		(sEmailId.indexOf(".@") >= 0)||
		(sEmailId.indexOf("..") >= 0)||
		(sEmailId.indexOf("_@") >= 0)||
		(sEmailId.indexOf("@_") >= 0)||
		(sEmailId.indexOf("_.") >= 0)||
		(sEmailId.indexOf("._") >= 0)||
		(sEmailId.indexOf("__") >= 0)||
		(sEmailId.indexOf("#") > 0) || (sEmailId.indexOf("~") > 0)|| (sEmailId.indexOf("`") > 0) ||
		(sEmailId.indexOf("!") > 0) || (sEmailId.indexOf("$") > 0)|| (sEmailId.indexOf("%") > 0) ||
		(sEmailId.indexOf("^") > 0) || (sEmailId.indexOf("&") > 0)|| (sEmailId.indexOf("*") > 0) ||
		(sEmailId.indexOf("(") > 0) || (sEmailId.indexOf(")") > 0)|| (sEmailId.indexOf("[") > 0) ||
		(sEmailId.indexOf("{") > 0) || (sEmailId.indexOf("}") > 0)|| (sEmailId.indexOf("]") > 0) ||
		(sEmailId.indexOf(",") > 0) || (sEmailId.indexOf(";") > 0)|| (sEmailId.indexOf(":") > 0) ||
		(sEmailId.indexOf("'") > 0) || (sEmailId.indexOf("?") > 0)|| (sEmailId.indexOf("/") > 0) ||
		(sEmailId.indexOf("+") > 0) || (sEmailId.indexOf("=") > 0)|| (sEmailId.indexOf("|") > 0) ||
		(sEmailId.indexOf("\\") > 0) || (sEmailId.indexOf("<") > 0)|| (sEmailId.indexOf(">") > 0) 
		)
	
	{
		alert("Invalid Email Id");
		Ctrl.focus();
		return;
	}
	
	var FirstOccur = sEmailId.indexOf("@");
	var LastOccur = sEmailId.lastIndexOf("@");

	if(FirstOccur != LastOccur)
		{
		alert("Invalide Email Id");
		Ctrl.focus();
		return;
	}
	
	var LastDOTOccur = sEmailId.lastIndexOf(".");
	var LastATOccur = sEmailId.lastIndexOf("@");
	
	if (((LastDOTOccur + 1)== sEmailId.length) ||
		((LastATOccur + 1) == sEmailId.length))
	{
		alert("Invalid Email Id");
		Ctrl.focus();
	}		
	if(sEmailId.indexOf(".") == 0)
	{
		alert("Invalid Email Id, Email id should not start with dot.");			
		Ctrl.focus();
	}
	else if(sEmailId.indexOf(" ", 0) > 0)
	{
		alert("Invalid Email Id, Space(s) are not allowed");
		Ctrl.focus();					
	}
		
	return;
}

function addhandlers(f)
{

 	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];
		             
		//Date
	 	if ((e.name == "DATE_OF_APPLICATION")
	 		||(e.name == "DATE_OF_BIRTH")
	 		||(e.name == "DATE_OF_COMMENCEMENT")
	 		||(e.name == "CORR_ADD_PROOF_REF_EXPIRY")
	 		||(e.name == "PERM_FORN_ADD_PROOF_REF_EXPIRY")
	 		||(e.name == "NETWORTH_DATE")
	 		||(e.name == "IPV_DATE")
	 		||(e.name == "DATE_OF_DECLARATION")
	 		||(e.name == "CLIENT_ACTIVATION_DATE")
	 		||(e.name == "CLIENT_UPDATION_DATE")
	 		||(e.name == "DOC_RECEIPT_DATE_AT_KRA")
	 		)
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
		//Numbers         
		else if ( 
				  (e.name == "CORR_PIN") 	
				  ||(e.name == "RES_TEL_ISD") 	
				  ||(e.name == "RES_TEL_NO") 	
				  ||(e.name == "RES_TEL_STD") 	
				  ||(e.name == "OFF_TEL_ISD") 	
				  ||(e.name == "OFF_TEL_NO") 	
				  ||(e.name == "OFF_TEL_STD") 	
				  ||(e.name == "MOB_TEL_ISD") 	
				  ||(e.name == "MOB_TEL_NO") 
				  ||(e.name == "FAX_TEL_ISD") 
				  ||(e.name == "FAX_TEL_NO")  
				  ||(e.name == "FAX_TEL_STD") 
				  ||(e.name == "PERM_FORN_PIN") 
				  ||(e.name == "PERM_PIN") 
				  ||(e.name == "NETWORTH") 
				  ||(e.name == "SIGNATORY_UID_DID") 
				  ||(e.name == "UID_DID") 
				 )
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}  
		//String mask
		else if ((e.name == "APPLICATION_NO") 
				  ||(e.name == "ID_PROOF_OTHERS") 			
				  ||(e.name == "HOLDER_NAME")
				  ||(e.name == "ENTITY_STATUS_OTHERS")  
				  ||(e.name == "HOLDER_FATHER_NAME")  
				  ||(e.name == "NATIONALITY")  
				  ||(e.name == "ID_PROOF_OTHERS")  
				  ||(e.name == "CORR_ADD_PROOF_OTHERS")  
				  ||(e.name == "CORR_ADDRESS_1")  
				  ||(e.name == "CORR_ADDRESS_2")  
				  ||(e.name == "CORR_ADDRESS_3")  
				  ||(e.name == "CORR_CITY")  
				  ||(e.name == "CORR_COUNTRY_OTHERS")  
				  ||(e.name == "CORR_STATE_OTHERS")  
				  ||(e.name == "OCCUPATION_OTHERS")  
				  ||(e.name == "PERM_FORN_ADD_PROOF_OTHERS")  
				  ||(e.name == "PERM_FORN_ADD_PROOF_REF")  
				  ||(e.name == "PERM_FORN_ADDRESS_1")  
				  ||(e.name == "PERM_FORN_ADDRESS_2")  
				  ||(e.name == "PERM_FORN_ADDRESS_3")  
				  ||(e.name == "PERM_FORN_CITY")  
				  ||(e.name == "PERM_FORN_STATE_OTHERS")  
				  ||(e.name == "PERM_FORN_ADD_COUNTRY_OTHERS")  
				  ||(e.name == "PLACE_OF_INCORPORATION")  				
				  ||(e.name == "SIGNATORY_NAME")  	
				  ||(e.name == "PERM_ADDRESS_LINE_1")  	
				  ||(e.name == "PERM_ADDRESS_LINE_2")  	
				  ||(e.name == "PERM_ADDRESS_LINE_3")  	
				  ||(e.name == "PERM_CITY")  	
				  ||(e.name == "PERM_STATE_OTHERS")  	
				  ||(e.name == "PERM_COUNTRY_OTHERS")  	
				)
		{        
				e.onkeypress = new Function ("eventHandler('STRING')") ;
				continue;	
		}   
		//Pan Mask
		else if (e.name == "PAN" || (e.name =="SIGNATORY_PAN"))
				{       
					e.onkeypress = new Function ("eventHandler('PAN')");
					continue;	
				}
		//Email Mask
		else if(e.name == "HOLDER_EMAIL_ID")
        {
			var genericMask  = " !#$%^&*\\'{}<>[]\\\\`~,;:()?+=|/\"";            
			e.onkeypress = new Function ("eventHandler('EMAIL','"+genericMask +"');") ;
			e.onblur = new Function ("ValidateEmailId(document.all('HOLDER_EMAIL_ID'),document.all('HOLDER_EMAIL_ID').value)");
			continue;
        } 
       
		
	  }

}
function setCORR_ADD_TO_PERM_ADD()
{
	if(document.all("PERM_FORN_ADD_SAME_AS_CORR").checked==true)
	{
		document.all("PERM_FORN_ADDRESS_1").value=document.all("CORR_ADDRESS_1").value;
		document.all("PERM_FORN_ADDRESS_2").value=document.all("CORR_ADDRESS_2").value;
		document.all("PERM_FORN_ADDRESS_3").value=document.all("CORR_ADDRESS_3").value;
		document.all("PERM_FORN_CITY").value=document.all("CORR_CITY").value;
		document.all("PERM_FORN_PIN").value=document.all("CORR_PIN").value;
		document.all("PERM_FORN_COUNTRY").value=document.all("CORR_COUNTRY").value;
		document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value=document.all("CORR_COUNTRY_OTHERS").value;
		document.all("PERM_FORN_STATE").value=document.all("CORR_STATE").value;
		document.all("PERM_FORN_STATE_OTHERS").value=document.all("CORR_STATE_OTHERS").value;
		document.all("PERM_FORN_ADD_PROOF").value=document.all("CORR_ADD_PROOF").value;
		document.all("PERM_FORN_ADD_PROOF_OTHERS").value=document.all("CORR_ADD_PROOF_OTHERS").value;
		document.all("PERM_FORN_ADD_PROOF_REF").value=document.all("CORR_ADD_PROOF_REF").value;
		document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value=document.all("CORR_ADD_PROOF_REF_EXPIRY").value;
		
	}
	else
	{
		document.all("PERM_FORN_ADDRESS_1").value="";
		document.all("PERM_FORN_ADDRESS_2").value="";
		document.all("PERM_FORN_ADDRESS_3").value="";
		document.all("PERM_FORN_CITY").value="";
		document.all("PERM_FORN_PIN").value="";
		document.all("PERM_FORN_COUNTRY").selectedIndex=0;
		document.all("PERM_FORN_ADD_COUNTRY_OTHERS").value="";
		document.all("PERM_FORN_STATE").selectedIndex=0;
		document.all("PERM_FORN_STATE_OTHERS").value="";
		document.all("PERM_FORN_ADD_PROOF").selectedIndex=0;
		document.all("PERM_FORN_ADD_PROOF_OTHERS").value="";
		document.all("PERM_FORN_ADD_PROOF_REF").value="";
		document.all("PERM_FORN_ADD_PROOF_REF_EXPIRY").value="dd/mm/yyyy";
	}
	 disableOtherFields();
}

function cmdReject_onlick()
{
	var retVal = window.showModalDialog("../NSDL/frameKYCRejectionReason.htm","","dialogHeight:200px;dialogWidth:350px");
	if(retVal == null || retVal.reason == null || retVal.reason.trim().length==0)
	{	 
	   return false;
	}
	else
	{
		document.all("hdnRejectionCode").value=retVal.reason; 
		return true
	}
	return false;
}
		
function disableOtherFields()
{ 
	document.all("PERM_FORN_ADD_PROOF_OTHERS").disabled=false;
	
	if(document.all("KRA_CODE").value==1 && (document.all("NATIONALITY_FLAG").selectedIndex==0 || document.all("NATIONALITY_FLAG").value!=99))
		document.all("NATIONALITY").disabled=true;
	if(document.all("KRA_CODE").value==2 && (document.all("NATIONALITY_FLAG").selectedIndex==0 || document.all("NATIONALITY_FLAG").value!=2))
		document.all("NATIONALITY").disabled=true;
	if(document.all("ENTITY_STATUS").selectedIndex==0 || document.all("ENTITY_STATUS").value!=99)
		document.all("ENTITY_STATUS_OTHERS").disabled=true;
	if(document.all("CORR_COUNTRY").selectedIndex==0 || document.all("CORR_COUNTRY").value!=-1)
		document.all("CORR_COUNTRY_OTHERS").disabled=true;
	if(document.all("CORR_STATE").selectedIndex==0 || document.all("CORR_STATE").value!=99)
		document.all("CORR_STATE_OTHERS").disabled=true;
	if(document.all("CORR_ADD_PROOF").selectedIndex==0 || document.all("CORR_ADD_PROOF").value!=99)
		document.all("CORR_ADD_PROOF_OTHERS").disabled=true;
	if(document.all("PERM_FORN_COUNTRY").selectedIndex==0 || document.all("PERM_FORN_COUNTRY").value!=-1)
		document.all("PERM_FORN_ADD_COUNTRY_OTHERS").disabled=true;
	if(document.all("PERM_FORN_STATE").selectedIndex==0 || document.all("PERM_FORN_STATE").value!=99)
		document.all("PERM_FORN_STATE_OTHERS").disabled=true;
	if(document.all("PERM_FORN_ADD_PROOF").selectedIndex==0 || document.all("PERM_FORN_ADD_PROOF").value!=99)
		document.all("PERM_FORN_ADD_PROOF_OTHERS").disabled=true;
	if(document.all("PERM_COUNTRY").selectedIndex==0 || document.all("PERM_COUNTRY").value!=-1)
		document.all("PERM_COUNTRY_OTHERS").disabled=true;
	if(document.all("PERM_STATE").selectedIndex==0 || document.all("PERM_STATE").value!=99)
		document.all("PERM_STATE_OTHERS").disabled=true;
	if(document.all("OCCUPATION").selectedIndex==0 || document.all("OCCUPATION").value!=99)
		document.all("OCCUPATION_OTHERS").disabled=true;
}
function disableSignatoryPanExemtion()
{
	if(document.all("SIGNATORY_PAN").value.length==0)
	{
		document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled=false;
	}
	else 
	{
		document.all("SIGNATORY_PAN_EXEMPTION_PROOF").disabled=true;
		document.all("SIGNATORY_PAN_EXEMPTION_PROOF").value=0;
	}
}
function disablePanExemtionDetails()
{
	if(document.all("PAN").value.length==0)
	{
	document.all("PAN_EXEMPTION_FLAG").disabled=false;
	document.all("PAN_EXEMPTION_CATEGORY").disabled=false;
	document.all("PAN_EXEMPTION_PROOF").disabled=false; 
	}
	else 
	{
	document.all("PAN_EXEMPTION_FLAG").disabled=true;
	document.all("PAN_EXEMPTION_CATEGORY").disabled=true;
	document.all("PAN_EXEMPTION_PROOF").disabled=true;
 	
	document.all("PAN_EXEMPTION_FLAG").value=0;
	document.all("PAN_EXEMPTION_CATEGORY").value=0;
	document.all("PAN_EXEMPTION_PROOF").value=0;
 
	}
}
function manageSpecifyOtherFields(ddl,Other_ctl)
{  
	disableOtherFields();
	if(document.all(ddl).value==99 || (document.all('NATIONALITY_FLAG').value==2 && document.all('KRA_CODE').value ==2) || ((document.all('CORR_COUNTRY').value==-1 || document.all('PERM_FORN_COUNTRY').value==-1 || document.all('PERM_COUNTRY').value==-1) || document.all(ddl).value==-1))//Country_master contain -1 for Other 
	{
		document.all(Other_ctl).disabled=false;
	}
	else
	{
		document.all(Other_ctl).value="";
		document.all(Other_ctl).disabled=true; 
		if(Other_ctl == 'NATIONALITY')
			document.all('NATIONALITY').selectedIndex=0;
	}
}

function changeCountryAsPerNationality()
{
	if(document.all('NATIONALITY_FLAG').value==1)
	{
		setIndiaAsDefaultCountry();
	}
	else  
	{
		document.all('CORR_COUNTRY').selectedIndex=0;
		document.all('PERM_FORN_COUNTRY').selectedIndex=0;
		document.all('PERM_COUNTRY').selectedIndex=0;
		
	}
}
function setIndiaAsDefaultCountry()
{ 
		if(document.all('KRA_CODE').value==1)
		{ 
		document.all('CORR_COUNTRY').value=85;
		document.all('PERM_FORN_COUNTRY').value=85;
		document.all('PERM_COUNTRY').value=85;
		}
		else
		{ 
		document.all('CORR_COUNTRY').value=101;
		document.all('PERM_FORN_COUNTRY').value=101;
		document.all('PERM_COUNTRY').value=101;
		}
}
function setRemarksMaxSize()
{ 
	var txtRemark = document.all('OTHER_INFO_REMARKS').innerText;
	if(txtRemark.length>99)
		return false;
}
function ValidateSignatory()
{
			var sErrors="";
			if(document.all("SIGNATORY_NAME").value.length==0)
			{
				sErrors="Signatory Details: Missing Signatory Name.";
				populateErrorTable(sErrors);
			}
			if(document.all("SIGNATORY_PAN").value.length==0 && (document.all('SIGNATORY_PAN_EXEMPTION_PROOF').selectedIndex==0  || document.all('SIGNATORY_PAN_EXEMPTION_PROOF').value==''))
			{
				sErrors="Signatory Details: Signatory Pan Exemption Proof is Missing, if Signatory Pan is not available.";
				populateErrorTable(sErrors);
			}
			else
			{
				disableSignatoryPanExemtion();
			}
			if( (document.all('KRA_CODE').value=='2') && (document.all("SIGNATORY_PAN").value.length==0) && (document.all("SIGNATORY_UID_DID").value.length==0))
			{ 
				sErrors="Signatory Details: Missing Signatory UID DID No, if Signatory Pan is not available.";
				populateErrorTable(sErrors);
			}
			if(document.all("PERM_ADDRESS_LINE_1").value.length==0)
			{
				sErrors="Signatory Details: Missing Signatory Address1.";
				populateErrorTable(sErrors);
			}	
			if(document.all("PERM_CITY").value.length==0)
			{
				sErrors="Signatory Details: Missing Signatory City.";
				populateErrorTable(sErrors);
			}	
			if(document.all("PERM_PIN").value.length==0)
			{
				sErrors="Signatory Details: Missing Signatory Pin.";
				populateErrorTable(sErrors);
			}		
			if(document.all("PERM_COUNTRY").value==0)
			{
				sErrors="Signatory Details: Please Select Country.";
				populateErrorTable(sErrors);
			}
			if(document.all("PERM_STATE").value==0)
			{
				sErrors="Signatory Details: Please Select State.";
				populateErrorTable(sErrors);
			}
					
			if(sErrors.length!=0)
			{
				return false;
			}
			else
				return true;
}

function ValidateHolder()
{
			var sErrors="";
			if(document.all("HOLDER_NAME").value.length==0)
			{
				sErrors="Please Enter Holder Name.";
				populateErrorTable(sErrors);
			}
			if(document.all("DATE_OF_APPLICATION").value == "dd/mm/yyyy")
			{
				sErrors="Please Enter Application Date.";
				populateErrorTable(sErrors);
			}
			if(document.all("DATE_OF_APPLICATION").value != "dd/mm/yyyy")
			{
				var BusinessDate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				var AppDate = document.all("DATE_OF_APPLICATION").value;

					if((isDate(AppDate,"dd-MM-yyyy")) || (isDate(AppDate,"dd/MM/yyyy")))
					{
						var retValCompare = compareDates(AppDate,BusinessDate);

						if(!retValCompare)
						{
							sErrors = "Application Date must be Less than or equal to Business Date.";
						}
					}
					else
					{
					sErrors ="Invalid Application Date Format.";
					}
				populateErrorTable(sErrors);
			}
			if(document.all("PAN").value.length==0 && document.all("PAN_EXEMPTION_CATEGORY").value==0)
			{
				sErrors="Please Enter PAN Either Select Exemption Details.";
				populateErrorTable(sErrors);
			}
			if(document.all("PAN").value.length==0)
			{
			   if(document.all("PAN_EXEMPTION_FLAG").value==0)
			   {
					sErrors="Exemption Details: Please Select Pan Exemption Type.";
					populateErrorTable(sErrors);
			   } 
			   if(document.all("PAN_EXEMPTION_CATEGORY").value==0)
			   {
					sErrors="Exemption Details: Please Select Pan Exemption Category.";
					populateErrorTable(sErrors);
			   } 
			   if(document.all("PAN_EXEMPTION_PROOF").value==0)
			   {
					sErrors="Exemption Details: Please Select Pan Exemption Proof.";
					populateErrorTable(sErrors);
			   } 
			   if(document.all("RESIDENTIAL_STATUS_PROOF").value==0)
			   {
					sErrors="Exemption Details: Please Select Residential Status Proof.";
					populateErrorTable(sErrors);
			   }
			   
			}
			
			if(document.all("ENTITY_STATUS").value==0)
			{
				sErrors="Applicant Details: Please Select Applicant Status.";
				populateErrorTable(sErrors);
			}
			
			if(document.all("CORR_COUNTRY").value==0)
			{
				sErrors="Contact Details: Please Select Correspondence Country.";
				populateErrorTable(sErrors);
			}
			if(document.all("CORR_PIN").value.length==0)
			{
				sErrors="Contact Details: Please Select Correspondence Pin.";
				populateErrorTable(sErrors);
			}		
			if(document.all("CORR_STATE").value==0)
			{
				sErrors="Contact Details: Please Select Correspondence State.";
				populateErrorTable(sErrors);
			}	
			if(document.all("CORR_ADD_PROOF").value==0)
			{
				sErrors="Contact Details: Please Select Correspondence Address Proof.";
				populateErrorTable(sErrors);
			}	
			if(document.all("PERM_FORN_COUNTRY").value==0)
			{
				sErrors="Contact Details: Please Select Permanent Country.";
				populateErrorTable(sErrors);
			}	
			if(document.all("PERM_FORN_STATE").value==0)
			{
				sErrors="Contact Details: Please Select Permanent State.";
				populateErrorTable(sErrors);
			}	
			if(document.all("PERM_FORN_ADD_PROOF").value==0)
			{
				sErrors="Contact Details: Please Select Permanent Address Proof.";
				populateErrorTable(sErrors);
			}	
			if(document.all("POLITICAL_CONNECTION").value=='0')
			{
				sErrors="Other Details: Holder Politically Exposed Person code is missing.";
				populateErrorTable(sErrors);
			}	
			if(document.all("DATE_OF_DECLARATION").value=="dd/mm/yyyy")
			{
				sErrors="Other Details: Please Enter Declaration Date.";
				populateErrorTable(sErrors);
			}	
			
			if(sErrors.length!=0)
			{
				return false;
			}
			else
				return true;
}
function enableDisableOldClientDetail()
{
	if(document.all("IS_OLD_CLIENT").value=='Y')
	{
		document.all("CLIENT_ID").disabled=false;
		document.all("CLIENT_ACTIVATION_DATE").disabled=false;
		document.all("CLIENT_UPDATION_DATE").disabled=false;
	}
	else
	{
		document.all("CLIENT_ID").disabled=true;
		document.all("CLIENT_ACTIVATION_DATE").disabled=true;
		document.all("CLIENT_UPDATION_DATE").disabled=true;
		
		document.all("CLIENT_ID").value='';
		document.all("CLIENT_ACTIVATION_DATE").value='dd/mm/yyyy';
		document.all("CLIENT_UPDATION_DATE").value='dd/mm/yyyy';
	}
}

function enableDisableIPVDetail()
{
	if(document.all("IPV_PERFORMED").value=='Y')
	{
		document.all("IPV_OFFICER_NAME").disabled=false;
		document.all("IPV_DATE").disabled=false;
		document.all("IPV_OFFICER_DESIGNATION").disabled=false;
		document.all("IPV_ORGANIZATION").disabled=false;
	}
	else
	{
		document.all("IPV_OFFICER_NAME").disabled=true;
		document.all("IPV_DATE").disabled=true;
		document.all("IPV_OFFICER_DESIGNATION").disabled=true;
		document.all("IPV_ORGANIZATION").disabled=true;
		
		document.all("IPV_OFFICER_NAME").value='';
		document.all("IPV_DATE").value='dd/mm/yyyy';
		document.all("IPV_OFFICER_DESIGNATION").value='';
		document.all("IPV_ORGANIZATION").value='';
	}
}
function ValidateServerSideErrors()
{	//debugger; alert('hi');
	var strErrors=document.all("hdnErrorMessages").value;
	var errorString=strErrors.split("~"); 
	for(var i=0; i<errorString.length; i++)
	{
		populateErrorTable(errorString[i]);
	}
	document.getElementById("errorDialog").style.visibility = "visible" ;	   	
	var errDlg = parent.frames("main").Tblerror ;	
	if (errDlg.style.display == "none")
	errDlg.style.display = "inline";			
	//document.all("cmdSave").style.display="inline";
	//return false ;		
}
	
function isSignatoryValid()
{ 
			clearErrorTable();		
			var isDateValid ; 			
			isDateValid = ValidateSignatory();
			if (isDateValid)
			{		
						
				return true ;
			}
			else 		
			{
			document.getElementById("errorDialog").style.visibility = "visible" ;	   	
			var errDlg = parent.frames("main").Tblerror ;	
			if (errDlg.style.display == "none")
			errDlg.style.display = "inline";			
			document.all("cmdSave").style.display="inline";
			return false ;		
			}
}

function isHolderValid()
{ 
			clearErrorTable();		
			var isDateValid ; 			
			isDateValid = ValidateHolder();
			if (isDateValid)
			{		
						
				return true ;
			}
			else 		
			{
			document.getElementById("errorDialog").style.visibility = "visible" ;	   	
			var errDlg = parent.frames("main").Tblerror ;	
			if (errDlg.style.display == "none")
			errDlg.style.display = "inline";			
			document.all("cmdSave").style.display="inline";
			return false ;		
			}
}
        
        //To Hide Validation Summary
function cmd_DisplayErrDialog_onclick()
{	
		var errDlg = parent.frames("main").Tblerror ;	
		if (errDlg.style.display == "none")
			errDlg.style.display = "block";
		else		
			errDlg.style.display = "none";
}
        
function populateErrorTable(sErrMsg) 	
{   
			var newErrorRow ;
			var newErrorCell ;	
			var oTable;		
			oTable = document.all("Tblerror");
			var innrHtml = "";
			innrHtml = "<font color=red size=1>"+ sErrMsg + "</font>" ;		 
			if (isNewValidation(innrHtml))
					{
						newErrorRow = oTable.insertRow();	
						newErrorCell =  newErrorRow.insertCell();
						newErrorCell.innerHTML = innrHtml;						
					}
			return ;				
}
		//----------------
function isNewValidation(strValidationMsg)
{		
			oTable = document.all("Tblerror");
			var nrows = oTable.rows.length ;
			var i = 0 ;			
			var strTmpMsg ;
			for (i=0 ;i<nrows ;i++)
			{
			  strTmpMsg =  oTable.rows(i).cells(0).innerHTML.trim();
			  ///alert(strTmpMsg.toUpperCase() +":::::"+strValidationMsg.toUpperCase());
			  if(strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim())
				{
			
					return false; 			 
				}
			}
			return true;				
}
	//----------------
function clearErrorTable()
{
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length -1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
}

function loadjscssfile(filename, filetype){
 if (filetype=="js"){ //if filename is a external JavaScript file
  var fileref=document.createElement('script')
  fileref.setAttribute("type","text/javascript")
  fileref.setAttribute("src", filename)
 }
 else if (filetype=="css"){ //if filename is an external CSS file
  var fileref=document.createElement("link")
  fileref.setAttribute("rel", "stylesheet")
  fileref.setAttribute("type", "text/css")
  fileref.setAttribute("href", filename)
 }
 if (typeof fileref!="undefined")
  document.getElementsByTagName("head")[0].appendChild(fileref)
}


		</script>
	</HEAD>
	<body onload="InitializeMenuArea();body_onload();">
		<div id="outerDiv" style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="KRAform" method="post" runat="server">
				<label class="PageTitle">KYC Registration Details </label>
				<br>
				<asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
				<div id="mainDetailsDiv">
					<table id="mainDetailstTbl" cellSpacing="0" cellPadding="0" width="100%">
						<tr>
							<td width="60%">
								<table id="lftTbl" cellSpacing="0" cellPadding="2" width="100%">
									<tr>
										<td width="20%">KYC Agency</td>
										<td width="20%"><select id="KRA_CODE" dir="ltr" style="WIDTH: 129px" onchange="populateKRAMASTERS();fnSetControlPropertiesForKRAType();"
												name="KRA_CODE" runat="server">
												<%--<option value="1" selected>NDML</option>
												<option value="2">CVL-KRA</option>--%>
											</select></td>
										<td width="20%">Applicant Type<INPUT id="hdnIsIndividualOrNonIndividual" style="WIDTH: 16px; HEIGHT: 20px" type="hidden"
												size="1" value="I" name="hdnIsIndividualOrNonIndividual" runat="server"></td>
										<td width="30%"><select id="ENTITY_TYPE" style="WIDTH: 155px" onchange="ToggleFieldsForEntityType(this.value);populateKRAMASTERS()"
												name="ENTITY_TYPE" runat="server">
												<option value="I" selected>Individual</option>
												<option value="N">Non-Individual</option>
											</select></td>
									</tr>
									<tr>
										<td>Name of Applicant</td>
										<td style="WIDTH: 4px" colSpan="4"><input class="InputText" id="HOLDER_NAME" style="WIDTH: 330px; HEIGHT: 20px" type="text"
												maxLength="100" size="49" name="HOLDER_NAME" runat="server"><FONT color="red">*</FONT></FONT></td>
									</tr>
									<tr>
										<td>Pan No</td>
										<td><input class="InputText" id="PAN" onblur="disablePanExemtionDetails();" style="HEIGHT: 20px"
												type="text" maxLength="10" size="19" name="PAN" runat="server"><FONT color="red">*</FONT></FONT></td>
										<td>Appl No/Date</td>
										<td><input class="InputText" id="APPLICATION_NO" style="WIDTH: 70px; HEIGHT: 20px" type="text"
												maxLength="20" size="5" name="APPLICATION_NO" runat="server"> <input class="InputText" id="DATE_OF_APPLICATION" style="WIDTH: 80px; HEIGHT: 20px" type="text"
												maxLength="10" size="8" value="dd/mm/yyyy" name="DATE_OF_APPLICATION" runat="server" ctrlType="date"><FONT color="red">*</FONT></td>
									</tr>
								</table> <!--end of lftTbl--></td>
							<td width="40%">
								<table id="rgtTbl" cellSpacing="0" cellPadding="2" align="right" border="1">
									<tr>
										<td style="BACKGROUND-COLOR: #99ccff" colSpan="4"><label id="lblHolderInfoTitle" runat="server"><strong>Other 
													Holders in this Applicant's selected account</strong></label>
										</td>
									</tr>
									<TR>
										<TD colSpan="4"><asp:datagrid id="grdHolderInfo" runat="server" Font-Names="Courier New" OnItemCommand="DataGrid_ItemCommand"
												AutoGenerateColumns="False" Width="100%" DataKeyField="KRA_KEY">
												<HeaderStyle BackColor="#99CCFF"></HeaderStyle>
												<Columns>
													<asp:ButtonColumn DataTextField="ACCT_ID" HeaderText="ACCT ID" CommandName="select"></asp:ButtonColumn>
													<asp:BoundColumn DataField="HOLDER" HeaderText="HOLDER"></asp:BoundColumn>
													<asp:BoundColumn DataField="HOLDER_NAME" HeaderText="HOLDER_NAME"></asp:BoundColumn>
													<asp:BoundColumn DataField="PAN" HeaderText="PAN"></asp:BoundColumn>
													<asp:BoundColumn DataField="KYC_STATUS" HeaderText="KYC_STATUS"></asp:BoundColumn>
													<asp:BoundColumn Visible="False" DataField="BO_KYC_REF_NO" HeaderText="KYC_ID"></asp:BoundColumn>
													<asp:BoundColumn Visible="False" DataField="KRA_KEY" HeaderText="KRA_KEY"></asp:BoundColumn>
												</Columns>
											</asp:datagrid></TD>
									</TR>
								</table> <!--end of rgtTbl--></td>
						</tr>
					</table> <!--end of mainTbl--></div>
				<div id="buttonsDiv">
					<table class="clsTabSelected" id="buttonTbl" width="100%">
						<tr>
							<td class="clsTab" id="tabs1" style="WIDTH: 20%" onclick="DetailsDiv()">Exemption 
								Details</td>
							<td class="clsTab" id="tabs2" style="WIDTH: 20%" onclick="applDetailsDiv()">Applicant 
								Details</td>
							<td class="clsTab" id="tabs3" style="WIDTH: 20%" onclick="contactDetailsDiv()">Contact 
								Details</td>
							<td class="clsTab" id="tabs4" style="WIDTH: 20%" onclick="signatoryDiv()" width="20%">Signatory 
								Details</td>
							<td class="clsTab" id="tabs5" style="WIDTH: 20%" onclick="otherDetailsDiv()" width="20%">Other 
								Details</td>
						</tr>
					</table>
					<div>
						<table id="tblFrm" cellSpacing="0" cellPadding="5" width="100%" border="1">
							<tr>
								<td>
									<div id="DetailsDiv" style="DISPLAY: block">
										<table id="DetailsTbl" cellSpacing="0" cellPadding="3" width="100%">
											<tr>
												<td colSpan="2"><strong>A. Exemption Details</strong></td>
											</tr>
											<tr>
												<td width="27%">Exempt Type</td>
												<td width="73%"><select id="PAN_EXEMPTION_FLAG" style="WIDTH: 150px" name="PAN_EXEMPTION_FLAG" runat="server">
														<option value="0" selected>--Select--</option>
														<option value="1">Regular</option>
														<option value="2">Non-Regular</option>
													</select>
												</td>
											</tr>
											<tr>
												<td>Exempt Category</td>
												<td><select id="PAN_EXEMPTION_CATEGORY" style="WIDTH: 472px" name="PAN_EXEMPTION_CATEGORY" runat="server"></select></td>
											</tr>
											<tr>
												<td>Proof of ID for exempt cases</td>
												<td><select id="PAN_EXEMPTION_PROOF" style="WIDTH: 472px" name="PAN_EXEMPTION_PROOF" runat="server"></select></td>
											</tr>
										</table> <!--end DetailsTbl--></div> <!--end DetailsDiv-->
									<div id="applDetailsDiv" style="DISPLAY: none">
										<table id="appDetailsTbl" cellSpacing="0" cellPadding="3" width="100%">
											<tr>
												<td colSpan="2"><strong>B. Applicant Details</strong></td>
											</tr>
											<tr>
												<td width="30%"></td>
												<td width="70%"></td>
											</tr>
											<tr fieldCatg="Ind">
												<td>Father/ Husband Name</td>
												<td><input class="InputText" id="HOLDER_FATHER_NAME" style="WIDTH: 238px; HEIGHT: 20px" type="text"
														maxLength="100" size="33" name="HOLDER_FATHER_NAME" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr fieldCatg="Ind">
												<td>Gender</td>
												<td><select id="GENDER" style="WIDTH: 72px" name="GENDER" runat="server">
														<option value="M" selected>Male</option>
														<option value="F">Female</option>
													</select></td>
											</tr>
											<tr fieldCatg="Ind">
												<td>Marital Status</td>
												<td><select id="MARITAL_STATUS" name="MARITAL_STATUS" runat="server">
														<option value="01" selected>Married</option>
														<option value="02">UnMarried</option>
													</select></td>
											</tr>
											<tr fieldCatg="Ind">
												<td>Nationality</td>
												<td><select id="NATIONALITY_FLAG" style="WIDTH: 240px" onchange="manageSpecifyOtherFields(this.name,'NATIONALITY');changeCountryAsPerNationality();"
														name="NATIONALITY_FLAG" runat="server"></select>&nbsp;Specify if 
													others&nbsp;<SELECT id="NATIONALITY" style="WIDTH: 360px" name="NATIONALITY" runat="server"></SELECT></td>
											<tr>
												<td>Applicant Status
												</td>
												<td><select id="ENTITY_STATUS" style="WIDTH: 240px" onchange="manageSpecifyOtherFields(this.name,'ENTITY_STATUS_OTHERS');"
														name="ENTITY_STATUS" runat="server"></select>&nbsp;Specify if others&nbsp;<input class="InputText" id="ENTITY_STATUS_OTHERS" style="HEIGHT: 20px" type="text" maxLength="70"
														name="ENTITY_STATUS_OTHERS" runat="server">
												</td>
											</tr>
											<tr>
												<td>ID Proof
												</td>
												<td><select id="ID_PROOF" style="WIDTH: 700px" name="ID_PROOF" runat="server"></select><FONT color="red">*</FONT>
												</td>
											</tr>
											<tr>
												<td>Residential Status Proof</td>
												<td><select id="RESIDENTIAL_STATUS_PROOF" style="WIDTH: 240px" name="RESIDENTIAL_STATUS_PROOF"
														runat="server"></select></td>
											</tr>
											<tr>
												<td style="HEIGHT: 18px"><span id="lblID_PROOF_OTHERS">PASSPORT / PIO Card / OCI Card 
														no.</span></td>
												<td style="HEIGHT: 18px"><input class="InputText" id="ID_PROOF_OTHERS" style="HEIGHT: 20px" type="text" maxLength="75"
														name="ID_PROOF_OTHERS" runat="server"> <span id="lblID_PROOF_OTHERS_REMARKS"></span>
												</td>
											</tr>
											<tr>
												<td>Aadhar No.(UID No)/ Registration No</td>
												<td><input class="InputText" id="UID_DID" style="HEIGHT: 20px" type="text" maxLength="12" name="UID_DID"
														runat="server"></td>
											</tr>
											<tr>
												<td>Date Of Birth /
													<br>
													Date Of Incorporation
												</td>
												<td><input class="InputText" id="DATE_OF_BIRTH" style="WIDTH: 80px; HEIGHT: 20px" type="text"
														maxLength="10" size="8" value="dd/mm/yyyy" name="DATE_OF_BIRTH" runat="server" ctrlType="date"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Place of Incorporation</td>
												<td><input class="InputText" id="PLACE_OF_INCORPORATION" style="HEIGHT: 20px" type="text" maxLength="100"
														name="PLACE_OF_INCORPORATION" runat="server"></td>
											</tr>
											<tr fieldCatg="nonInd">
												<td>Date of Commencement</td>
												<td><input class="InputText" id="DATE_OF_COMMENCEMENT" style="WIDTH: 80px; HEIGHT: 20px" type="text"
														maxLength="10" size="10" value="dd/mm/yyyy" name="DATE_OF_COMMENCEMENT" runat="server"
														ctrlType="date"></td>
											</tr>
										</table> <!--end appDetailsTbl--></div> <!--end appDetailsDiv-->
									<div id="contactDetailsDiv" style="DISPLAY: none">
										<table id="contactDetailsTbl" cellSpacing="0" cellPadding="3" width="100%">
											<tr>
												<td colSpan="2"><strong>C1. Address for Correspondence </strong>
												</td>
											</tr>
											<tr>
												<td width="30%">Address1</td>
												<td width="70%"><input class="InputText" id="CORR_ADDRESS_1" style="HEIGHT: 20px" type="text" maxLength="120"
														name="CORR_ADDRESS_1" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Address2</td>
												<td><input class="InputText" id="CORR_ADDRESS_2" style="HEIGHT: 20px" type="text" maxLength="120"
														name="CORR_ADDRESS_2" runat="server"></td>
											</tr>
											<tr>
												<td>Address3</td>
												<td><input class="InputText" id="CORR_ADDRESS_3" style="HEIGHT: 20px" type="text" maxLength="120"
														name="CORR_ADDRESS_3" runat="server"></td>
											</tr>
											<tr>
												<td>City</td>
												<td><input class="InputText" id="CORR_CITY" style="HEIGHT: 20px" type="text" maxLength="30"
														name="CORR_CITY" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Postal Code</td>
												<td><input class="InputText" id="CORR_PIN" style="HEIGHT: 20px" type="text" maxLength="10"
														name="CORR_PIN" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Country</td>
												<td><select id="CORR_COUNTRY" style="WIDTH: 350px" onchange="manageSpecifyOtherFields(this.name,'CORR_COUNTRY_OTHERS');"
														name="CORR_COUNTRY" runat="server"></select>&nbsp;Specify if others&nbsp;<input class="InputText" id="CORR_COUNTRY_OTHERS" type="text" maxLength="30" name="CORR_COUNTRY_OTHERS"
														runat="server">
												</td>
											</tr>
											<tr>
												<td>State</td>
												<td><select id="CORR_STATE" style="WIDTH: 350px" onchange="manageSpecifyOtherFields(this.name,'CORR_STATE_OTHERS');"
														name="CORR_STATE" runat="server"></select>&nbsp;Specify if others&nbsp;<input class="InputText" id="CORR_STATE_OTHERS" type="text" maxLength="30" name="CORR_STATE_OTHERS"
														runat="server">
												</td>
											</tr>
											<tr>
												<td><strong>C2. Contact Details </strong>
												</td>
												<td>&nbsp;ISD&nbsp;&nbsp;&nbsp; STD &nbsp; No.</td>
											<tr>
											<tr>
												<td>Tel.(Off)</td>
												<td><input class="InputText" id="OFF_TEL_ISD" style="WIDTH: 58px; HEIGHT: 20px" type="text"
														maxLength="9" name="OFF_TEL_ISD" runat="server"> <input class="InputText" id="OFF_TEL_STD" style="WIDTH: 60px; HEIGHT: 20px" type="text"
														maxLength="9" name="OFF_TEL_STD" runat="server"> <input class="InputText" id="OFF_TEL_NO" style="WIDTH: 138px; HEIGHT: 20px" type="text"
														maxLength="13" name="OFF_TEL_NO" runat="server"></td>
											</tr>
											<tr>
												<td>Tel.(Res)</td>
												<td><input class="InputText" id="RES_TEL_ISD" style="WIDTH: 58px; HEIGHT: 20px" type="text"
														maxLength="9" name="RES_TEL_ISD" runat="server"> <input class="InputText" id="RES_TEL_STD" style="WIDTH: 60px; HEIGHT: 20px" type="text"
														maxLength="9" name="RES_TEL_STD" runat="server"> <input class="InputText" id="RES_TEL_NO" style="WIDTH: 138px; HEIGHT: 20px" type="text"
														maxLength="13" name="RES_TEL_NO" runat="server"></td>
											</tr>
											<tr>
												<td>Mobile</td>
												<td><input class="InputText" id="MOB_TEL_ISD" style="WIDTH: 58px; HEIGHT: 20px" type="text"
														maxLength="9" name="MOB_TEL_ISD" runat="server">&nbsp; <input class="InputText" id="MOB_TEL_NO" style="MARGIN-LEFT: 60px; WIDTH: 138px; HEIGHT: 20px"
														type="text" maxLength="13" name="MOB_TEL_NO" runat="server"></td>
											</tr>
											<tr>
												<td>Office Fax</td>
												<td><input class="InputText" id="FAX_TEL_ISD" style="WIDTH: 58px; HEIGHT: 20px" type="text"
														maxLength="9" name="FAX_TEL_ISD" runat="server"> <input class="InputText" id="FAX_TEL_STD" style="WIDTH: 60px; HEIGHT: 20px" type="text"
														maxLength="9" name="FAX_TEL_STD" runat="server"> <input class="InputText" id="FAX_TEL_NO" style="WIDTH: 138px; HEIGHT: 20px" type="text"
														maxLength="13" name="FAX_TEL_NO" runat="server"></td>
											</tr>
											<tr>
												<td>Email</td>
												<td><input class="InputText" id="HOLDER_EMAIL_ID" style="WIDTH: 352px; HEIGHT: 18px" type="text"
														maxLength="50" size="53" name="HOLDER_EMAIL_ID" runat="server"></td>
											</tr>
											<tr>
												<td colSpan="2"><strong>C3.Proof of Correspondence Address</strong></td>
											</tr>
											<tr>
												<td colSpan="2">Proof of Address Provided by Applicant</td>
											</tr>
											<tr>
												<td colSpan="2"><select id="CORR_ADD_PROOF" style="WIDTH: 900px" onchange="manageSpecifyOtherFields(this.name,'CORR_ADD_PROOF_OTHERS');"
														name="CORR_ADD_PROOF" runat="server"></select>
												</td>
											</tr>
											<TR>
												<TD width="27%">Specify if others</TD>
												<TD width="73%"><INPUT class="InputText" id="CORR_ADD_PROOF_OTHERS" style="WIDTH: 500px; HEIGHT: 20px"
														type="text" name="CORR_ADD_PROOF_OTHERS" runat="server"></TD>
											</TR>
											<tr>
												<td width="27%">Proof Ref. No.</td>
												<td width="73%"><input class="InputText" id="CORR_ADD_PROOF_REF" style="HEIGHT: 20px" type="text" maxLength="100"
														name="CORR_ADD_PROOF_REF" runat="server">&nbsp;Expiry Date&nbsp; <input class="InputText" id="CORR_ADD_PROOF_REF_EXPIRY" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="CORR_ADD_PROOF_REF_EXPIRY" runat="server" ctrlType="date"><FONT color="red">*</FONT>
												</td>
											</tr>
											<tr>
												<td colSpan="2"><strong>C4. Register Address (Permanent Address Details of Resident 
														Applicant/ Overseas Address for Non-Resident) </strong>
												</td>
											</tr>
											<tr>
												<td></td>
												<td><input id="PERM_FORN_ADD_SAME_AS_CORR" onclick="setCORR_ADD_TO_PERM_ADD();" type="checkbox"
														name="PERM_FORN_ADD_SAME_AS_CORR" runat="server"> <i>Permanent Address same as 
														above</i></td>
											</tr>
											<tr>
												<td>Address1</td>
												<td><input class="InputText" id="PERM_FORN_ADDRESS_1" style="WIDTH: 200px; HEIGHT: 20px" type="text"
														maxLength="100" name="PERM_FORN_ADDRESS_1" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Address2</td>
												<td><input class="InputText" id="PERM_FORN_ADDRESS_2" style="WIDTH: 200px; HEIGHT: 20px" type="text"
														maxLength="100" name="PERM_FORN_ADDRESS_2" runat="server"></td>
											</tr>
											<tr>
												<td>Address3</td>
												<td><input class="InputText" id="PERM_FORN_ADDRESS_3" style="WIDTH: 200px; HEIGHT: 20px" type="text"
														maxLength="100" name="PERM_FORN_ADDRESS_3" runat="server"></td>
											</tr>
											<tr>
												<td>City</td>
												<td><input class="InputText" id="PERM_FORN_CITY" style="HEIGHT: 20px" type="text" maxLength="30"
														name="PERM_FORN_CITY" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Postal Code</td>
												<td><input class="InputText" id="PERM_FORN_PIN" style="HEIGHT: 20px" type="text" maxLength="10"
														name="PERM_FORN_PIN" runat="server"><FONT color="red">*</FONT></FONT></td>
											</tr>
											<tr>
												<td>Country</td>
												<td><select id="PERM_FORN_COUNTRY" style="WIDTH: 350px" onchange="manageSpecifyOtherFields(this.name,'PERM_FORN_ADD_COUNTRY_OTHERS');"
														name="PERM_FORN_COUNTRY" runat="server"></select>&nbsp;Specify if 
													others&nbsp;<input class="InputText" id="PERM_FORN_ADD_COUNTRY_OTHERS" type="text" maxLength="30" name="PERM_FORN_ADD_COUNTRY_OTHERS"
														runat="server">
												</td>
											</tr>
											<tr>
												<td>State</td>
												<td><select id="PERM_FORN_STATE" style="WIDTH: 350px" onchange="manageSpecifyOtherFields(this.name,'PERM_FORN_STATE_OTHERS');"
														name="PERM_FORN_STATE" runat="server"></select>&nbsp;Specify if 
													others&nbsp;<input class="InputText" id="PERM_FORN_STATE_OTHERS" type="text" maxLength="30" name="PERM_FORN_STATE_OTHERS"
														runat="server">
												</td>
											</tr>
											<tr>
												<td colSpan="2"><strong>C5.Proof of Permanent Address</strong></td>
											</tr>
											<tr>
												<td colSpan="2">Proof of Address Provided by Applicant</td>
											</tr>
											<tr>
												<td colSpan="2"><select id="PERM_FORN_ADD_PROOF" style="WIDTH: 900px" onchange="manageSpecifyOtherFields(this.name,'PERM_FORN_ADD_PROOF_OTHERS');"
														name="PERM_FORN_ADD_PROOF" runat="server"></select>
												</td>
											</tr>
											<tr>
												<td>Specify if others</td>
												<td><input class="InputText" id="PERM_FORN_ADD_PROOF_OTHERS" style="WIDTH: 500px; HEIGHT: 20px"
														type="text" name="PERM_FORN_ADD_PROOF_OTHERS" runat="server">
												</td>
											</tr>
											<tr>
												<td>Proof Ref. No.</td>
												<td><input class="InputText" id="PERM_FORN_ADD_PROOF_REF" style="HEIGHT: 20px" type="text"
														maxLength="100" name="PERM_FORN_ADD_PROOF_REF" runat="server">&nbsp;Expiry 
													Date&nbsp; <input class="InputText" id="PERM_FORN_ADD_PROOF_REF_EXPIRY" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="PERM_FORN_ADD_PROOF_REF_EXPIRY"
														runat="server" ctrlType="date"><FONT color="red">*</FONT>
												</td>
											</tr>
										</table> <!--end contactDetailsTbl--></div> <!--end contactDetailsDiv-->
									<div id="signatoryDiv" style="DISPLAY: none">
										<table id="signatoryTbl" cellSpacing="0" cellPadding="3" width="100%">
											<tr>
												<td colSpan="2"><strong>D. Signatory Details </strong>
												</td>
											</tr>
											<tr>
												<td colSpan="7"><strong>Promoters / Partner / Karta / Trustees &amp; Whole Time 
														Directors forming a part of KYC Application Form</strong></td>
											</tr>
											<tr>
												<td vAlign="top" width="35%">
													<table cellSpacing="0" cellPadding="3" width="100%">
														<tr>
															<td class="tab1" colSpan="3"><strong>Signatory List</strong></td>
														</tr>
														<tr>
															<td><asp:xml id="XmlSignatoryDetails" runat="server" TransformSource="css/KYCSignatoryDetails.xslt"></asp:xml></td>
														</tr>
													</table> <!--end of signatoryAddnTbl--><INPUT id="HdnProcessTokenNo" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" name="HdnProcessTokenNo"
														runat="server"><INPUT id="hdnKRAXML" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" name="hdnKRAXML"
														runat="server"><INPUT id="hdnKRAMasterData" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnKRAMasterData"
														runat="server"></td>
												<td style="BORDER-LEFT: #999 1px solid" vAlign="top" width="65%">
													<table id="signatoryDetailsTbl" cellSpacing="0" cellPadding="3" width="100%">
														<!--<tr>
                                    <td cols="3"><strong>Details of Promoters / Partner / Karta / Trustees & Whole Time signatoryectors</strong></td>
                                </tr>-->
														<tr>
															<td class="tab1" colSpan="2"><strong>Signatory Information</strong></td>
														</tr>
														<tr>
															<td>Name</td>
															<td><input class="InputText" id="SIGNATORY_NAME" style="WIDTH: 366px; HEIGHT: 20px" type="text"
																	maxLength="100" size="55" name="SIGNATORY_NAME" runat="server"><FONT color="red">*</FONT></FONT></td>
														</tr>
														<tr>
															<td width="35%">Pan No</td>
															<td width="65%"><input class="InputText" id="SIGNATORY_PAN" onkeyup="disableSignatoryPanExemtion();" style="WIDTH: 138px; HEIGHT: 20px"
																	type="text" maxLength="10" size="17" name="SIGNATORY_PAN" runat="server"><FONT color="red">*</FONT></td>
														</tr>
														<tr>
															<td>DIN No / Aadhar No.</td>
															<td><input class="InputText" id="SIGNATORY_UID_DID" style="WIDTH: 138px; HEIGHT: 20px" type="text"
																	maxLength="12" size="17" name="SIGNATORY_UID_DID" runat="server"></td>
														</tr>
														<tr>
															<td>Relationship With Company</td>
															<td><select id="RELATION_WITH_APPLICANT" style="WIDTH: 258px" onchange="manageSpecifyOtherFields(this.name,'RELATION_WITH_APPLICANT_OTHERS');"
																	name="RELATION_WITH_APPLICANT" runat="server"></select><FONT color="red">*</FONT></td>
														</tr>
														<tr>
															<td>Relationship Others</td>
															<td><input class="InputText" id="RELATION_WITH_APPLICANT_OTHERS" style="WIDTH: 258px; HEIGHT: 20px"
																	type="text" maxLength="75" size="37" name="RELATION_WITH_APPLICANT_OTHERS" runat="server">
															</td>
														</tr>
														<tr>
															<td>Political Connection</td>
															<td><select id="SIGNATORY_POLITICAL_CONNECTION" style="WIDTH: 258px" name="SIGNATORY_POLITICAL_CONNECTION"
																	runat="server"></select><FONT color="red">*</FONT></td>
														</tr>
														<tr>
															<td>Provided Evidence / Documents in case of PAN exemption</td>
															<td><select id="SIGNATORY_PAN_EXEMPTION_PROOF" style="WIDTH: 368px; HEIGHT: 20px" name="SIGNATORY_PAN_EXEMPTION_PROOF"
																	runat="server"></select></td>
														</tr>
														<tr>
															<td style="FONT-WEIGHT: bold" colSpan="2">Residential / Registered Address :</td>
														</tr>
														<tr>
															<td>Address1</td>
															<td><input class="InputText" id="PERM_ADDRESS_LINE_1" style="WIDTH: 258px; HEIGHT: 20px" type="text"
																	maxLength="36" size="37" name="PERM_ADDRESS_LINE_1" runat="server"><FONT color="red">*</FONT></FONT></td>
														</tr>
														<tr>
															<td>Address2</td>
															<td><input class="InputText" id="PERM_ADDRESS_LINE_2" style="WIDTH: 258px; HEIGHT: 20px" type="text"
																	maxLength="36" size="37" name="PERM_ADDRESS_LINE_2" runat="server"></td>
														</tr>
														<tr>
															<td>Address3</td>
															<td><input class="InputText" id="PERM_ADDRESS_LINE_3" style="WIDTH: 258px; HEIGHT: 20px" type="text"
																	maxLength="36" size="37" name="PERM_ADDRESS_LINE_3" runat="server"></td>
														</tr>
														<tr>
															<td>City</td>
															<td><input class="InputText" id="PERM_CITY" style="HEIGHT: 20px" type="text" maxLength="36"
																	name="PERM_CITY" runat="server"><FONT color="red">*</FONT></FONT></td>
														</tr>
														<tr>
															<td>Postal Code</td>
															<td><input class="InputText" id="PERM_PIN" style="HEIGHT: 20px" type="text" maxLength="10"
																	name="PERM_PIN" runat="server"><FONT color="red">*</FONT></FONT></td>
														</tr>
														<tr>
															<td>Country</td>
															<td><select id="PERM_COUNTRY" style="WIDTH: 168px" onchange="manageSpecifyOtherFields(this.name,'PERM_COUNTRY_OTHERS');"
																	name="PERM_COUNTRY" runat="server"></select>&nbsp; if others&nbsp;<input class="InputText" id="PERM_COUNTRY_OTHERS" style="WIDTH: 134px" type="text" maxLength="30"
																	size="17" name="PERM_COUNTRY_OTHERS" runat="server">
															</td>
														</tr>
														<tr>
															<td>State</td>
															<td><select id="PERM_STATE" style="WIDTH: 168px" onchange="manageSpecifyOtherFields(this.name,'PERM_STATE_OTHERS');"
																	name="PERM_STATE" runat="server"></select>&nbsp; if others&nbsp;<input class="InputText" id="PERM_STATE_OTHERS" type="text" maxLength="30" name="PERM_STATE_OTHERS"
																	runat="server">
															</td>
														</tr>
														<tr>
															<td>&nbsp;<INPUT id="hdn_SERIAL_NO" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" value="0" name="hdn_SERIAL_NO"
																	runat="server"><INPUT id="hdnIsSaveOrUpdateSignatory" style="WIDTH: 16px; HEIGHT: 20px" type="hidden"
																	value="Save" name="hdnIsSaveOrUpdateSignatory" runat="server"></td>
															<td align="right"><input class="InputButton" id="cmdNew" onclick="clearSignatoryDetails();" type="button"
																	value="New" name="cmdNew" runat="server">&nbsp; <input class="InputButton" id="cmdSave" style="WIDTH: 56px; HEIGHT: 18px" onclick="return isSignatoryValid();"
																	type="submit" value="Save" name="cmdSave" runat="server" onserverclick="cmdSave_ServerClick">&nbsp;
																<input class="InputButton" id="cmdClear" onclick="clearSignatoryDetails();" type="button"
																	value="Clear" name="cmdClear">&nbsp; <input class="InputButton" id="cmdDelete" accessKey="D" onclick="return confirm('Are you sure, Do you want to delete this signatory permanently?');"
																	type="submit" value="Delete" name="cmdDelete" runat="server" onserverclick="cmdDelete_ServerClick">&nbsp;</td>
														</tr>
													</table> <!--end of signatoryAddnTbl--></td>
											</tr>
										</table> <!--end of signatoryTbl--></div> <!--end of signatoryDiv-->
									<div id="otherDetailsDiv" style="DISPLAY: none">
										<table id="otherDetailsTbl" cellSpacing="0" cellPadding="3" width="100%">
											<tr>
												<td colSpan="2"><strong>D. Other Details</strong></td>
											</tr>
											<tr>
												<td width="27%">Gross Annual Income Details</td>
												<td width="73%"><select id="GROSS_ANNUAL_INCOME" style="WIDTH: 281px" name="GROSS_ANNUAL_INCOME" runat="server"></select>
												</td>
											</tr>
											<tr>
												<td>Net Worth Details</td>
												<td><input class="InputText" id="NETWORTH" style="WIDTH: 152px; HEIGHT: 20px" type="text" maxLength="17"
														size="20" name="NETWORTH" runat="server">&nbsp;as on&nbsp; <input class="InputText" id="NETWORTH_DATE" style="WIDTH: 83px; HEIGHT: 20px" type="text"
														maxLength="10" size="8" value="dd/mm/yyyy" name="NETWORTH_DATE" runat="server" ctrlType="date"><FONT color="red">*</FONT>
												</td>
											</tr>
											<tr>
												<td>Occupation Details</td>
												<td><select id="OCCUPATION" style="WIDTH: 281px" onchange="manageSpecifyOtherFields(this.name,'OCCUPATION_OTHERS');"
														name="OCCUPATION" runat="server"></select>&nbsp;Specify if others&nbsp;<input class="InputText" id="OCCUPATION_OTHERS" style="WIDTH: 258px; HEIGHT: 20px" type="text"
														maxLength="50" size="37" name="OCCUPATION_OTHERS" runat="server">
												</td>
											</tr>
											<TR>
												<TD>Political Connection</TD>
												<TD><SELECT id="POLITICAL_CONNECTION" style="WIDTH: 281px" name="POLITICAL_CONNECTION" runat="server"></SELECT><FONT color="red">*</FONT></TD>
											</TR>
											<tr>
												<td>Additionally Applicable</td>
												<td><select id="OTHER_INFO_FLAG" style="WIDTH: 150px" name="OTHER_INFO_FLAG" runat="server">
														<option value="Y" selected>Applicable</option>
														<option value="N">Not-Applicable</option>
													</select>
												</td>
											</tr>
											<tr>
												<td>Any other Information</td>
												<td><textarea class="InputText" onkeypress="return setRemarksMaxSize();" id="OTHER_INFO_REMARKS"
														style="WIDTH: 282px; HEIGHT: 74px" name="OTHER_INFO_REMARKS" rows="4" cols="32" runat="server"></textarea></td>
											</tr>
											<TR>
												<TD>Declaration Date</TD>
												<TD><INPUT class="InputText" id="DATE_OF_DECLARATION" style="WIDTH: 80px; HEIGHT: 20px" type="text"
														maxLength="10" size="8" value="dd/mm/yyyy" name="DATE_OF_DECLARATION" runat="server"
														ctrlType="date"><FONT color="red">*</FONT></TD>
											</TR>
											<tr>
												<td>In-Person Verification (IPV) Performed</td>
												<td><select id="IPV_PERFORMED" style="WIDTH: 56px" name="IPV_PERFORMED" onchange="enableDisableIPVDetail();"
														runat="server">
														<option value="Y">Yes</option>
														<option value="N" selected>No</option>
													</select>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;IPV 
													done on&nbsp; <input class="InputText" id="IPV_DATE" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="10"
														size="8" value="dd/mm/yyyy" name="IPV_DATE" runat="server" ctrlType="date"></td>
											</tr>
											<TR>
												<TD>IPV Officer Name</TD>
												<TD><INPUT class="InputText" id="IPV_OFFICER_NAME" style="WIDTH: 282px; HEIGHT: 20px" type="text"
														maxLength="30" size="41" name="IPV_OFFICER_NAME" runat="server"></TD>
											</TR>
											<TR>
												<TD>IPV Officer Designation</TD>
												<TD><INPUT class="InputText" id="IPV_OFFICER_DESIGNATION" style="WIDTH: 282px; HEIGHT: 20px"
														type="text" maxLength="20" size="41" name="IPV_OFFICER_DESIGNATION" runat="server"></TD>
											</TR>
											<TR>
												<TD>IPV <SPAN lang="EN-US">Organization</SPAN> Name</TD>
												<TD><INPUT class="InputText" id="IPV_ORGANIZATION" style="WIDTH: 282px; HEIGHT: 20px" type="text"
														maxLength="70" size="41" name="IPV_ORGANIZATION" runat="server"></TD>
											</TR>
											<TR>
												<TD>Old Client</TD>
												<TD><SELECT id="IS_OLD_CLIENT" style="WIDTH: 56px" name="IS_OLD_CLIENT" onchange="enableDisableOldClientDetail();"
														runat="server">
														<OPTION value="Y">Yes</OPTION>
														<OPTION value="N" selected>No</OPTION>
													</SELECT>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Client activation on <INPUT class="InputText" id="CLIENT_ACTIVATION_DATE" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="CLIENT_ACTIVATION_DATE" runat="server" ctrlType="date">&nbsp;Client 
													updation on <INPUT class="InputText" id="CLIENT_UPDATION_DATE" style="WIDTH: 80px; HEIGHT: 20px" type="text"
														maxLength="10" size="8" value="dd/mm/yyyy" name="CLIENT_UPDATION_DATE" runat="server" ctrlType="date"></TD>
											</TR>
											<TR>
												<TD>Client ID</TD>
												<TD><INPUT class="InputText" id="CLIENT_ID" style="WIDTH: 282px; HEIGHT: 20px" type="text"
														maxLength="16" size="41" name="CLIENT_ID" runat="server"></TD>
											</TR>
											<TR>
												<TD>No. of Document Received</TD>
												<TD><INPUT class="InputText" id="NO_OF_DOCUMENTS_SUBMITTED" style="WIDTH: 56px; HEIGHT: 20px"
														type="text" maxLength="4" name="NO_OF_DOCUMENTS_SUBMITTED" runat="server">&nbsp;&nbsp; 
													Document received on <INPUT class="InputText" id="DOC_RECEIPT_DATE_AT_KRA" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" value="dd/mm/yyyy" name="DOC_RECEIPT_DATE_AT_KRA" runat="server" ctrlType="date"></TD>
											</TR>
											<tr>
												<td>Documents Verification Checklist</td>
												<td><input id="RECEIVED_TRUE_COPIES" type="checkbox" name="RECEIVED_TRUE_COPIES" runat="server">&nbsp;True 
													copies of documents received (Originals verified)<FONT color="red">*</FONT></FONT>
													<br>
													<input id="RECEIVED_SELF_CERTIFIED_COPIES" type="checkbox" name="RECEIVED_SELF_CERTIFIED_COPIES"
														runat="server">&nbsp;Self Certified Document copies received 
													(Self-Attested)<FONT color="red">*</FONT></FONT>
												</td>
											</tr>
										</table> <!--end otherDetailsTbl--></div> <!--end of otherDetailsDiv --></td>
							</tr>
						</table> <!--end of tblForm--></div>
					<div id="statusDiv">
						<table id="statusTbl" cellSpacing="0" cellPadding="0" width="100%" bgColor="#cccccc">
							<tr>
								<td style="TEXT-ALIGN: right">BO KYC ID:</td>
								<td style="TEXT-ALIGN: left"><asp:label id="BO_KYC_REFERENCE_NO1" Runat="server">[NEW]</asp:label></td>
								<td style="TEXT-ALIGN: right">ACKNOWLEDGEMENT NO:</td>
								<td style="TEXT-ALIGN: left"><asp:label id="KRA_ACKNOWLEDGEMENT_NO1" Runat="server">[NEW]</asp:label></td>
								<td style="TEXT-ALIGN: right">CURRENT STATUS:</td>
								<td style="TEXT-ALIGN: left"><asp:label id="CURRENT_STATUS" Runat="server">[NEW]</asp:label></td>
								<td style="TEXT-ALIGN: right">BO STATUS:</td>
								<td style="TEXT-ALIGN: left"><asp:label id="BO_STATUS1" Runat="server">[NEW]</asp:label></td>
								<td style="TEXT-ALIGN: right">UPDATE TYPE:[NEW]</td>
								<td align="right"><input class="InputButton" id="saveBtn" accessKey="S" onclick="return isHolderValid();"
										type="submit" value="Save" name="saveBtn" runat="server" onserverclick="saveBtn_ServerClick">
									<input class="InputButton" id="NewBtn" accessKey="N" onclick="return ManageNewButton();"
										type="submit" value="New" name="NewBtn" runat="server" onserverclick="NewBtn_ServerClick">
									<input class="InputButton" id="ModifyBtn" accessKey="M" onclick="return isHolderValid();"
										type="submit" value="Modify" name="ModifyBtn" runat="server" onserverclick="ModifyBtn_ServerClick">
									<input class="InputButton" id="ReleaseBtn" accessKey="L" type="submit" value="Release"
										name="ReleaseBtn" runat="server" onserverclick="ReleaseBtn_ServerClick"> <input class="InputButton" id="RejectBtn" accessKey="R" onclick="return cmdReject_onlick();"
										type="submit" value="Reject" name="RejectBtn" runat="server" onserverclick="RejectBtn_ServerClick">
									<input class="InputButton" id="CancelBtn" accessKey="C" onclick="return cmdReject_onlick();"
										type="submit" value="Cancel" name="CancelBtn" runat="server" onserverclick="CancelBtn_ServerClick">
									<input class="InputButton" id="BackBtn" accessKey="B" type="submit" value="Back" name="BackBtn"
										runat="server" onserverclick="BackBtn_ServerClick">
								</td>
							</tr>
						</table> <!--end of statusTbl--></div>
					<!--start of errortable-->
					<DIV id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; FILTER: CheckerBoard; LEFT: 550px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 0px; BACKGROUND-COLOR: #ffffcc"
						runat="server">
						<TABLE id="TblerrorHeader">
							<TR>
								<TH align="left">
									<FONT color="#0000f">Validation summary </FONT>
								</TH>
								<TH align="right">
									<A id="DisplayErrDialog" onclick="return cmd_DisplayErrDialog_onclick()" href="#" name="DisplayErrDialog">
										V </A>
								</TH>
							</TR>
							<TR>
								<TH>
									<TABLE id="Tblerror" runat="server">
									</TABLE>
								</TH>
							</TR>
						</TABLE>
					</DIV>
					<!--end of errortable--><input id="hdnErrorMessages" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnErrorMessages"
						runat="server"><INPUT id="hdnDatabase" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnDatabase"
						runat="server"> <INPUT id="hdnBoKYCRefNo" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnBoKYCRefNo"
						runat="server"><INPUT id="hdnKRAType" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnKRAType"
						runat="server"><INPUT id="hdnMode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnMode"
						runat="server"><INPUT id="hdnFormAction" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnFormAction"
						runat="server"> <INPUT id="hdnMenu" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnMenu"
						runat="server"> <INPUT id="hdnHolderIndicator" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1"
						name="hdnHolderIndicator" runat="server"> <INPUT id="hdnRejectionCode" style="WIDTH: 16px; HEIGHT: 20px" type="hidden" size="1" name="hdnRejectionCode"
						runat="server">
			</form>
		</div>
		</DIV><xml id="xmlKYCContrls">
			<CONTROLS>
				<CONTROL CONTROLNAME="HOLDER_NAME" KRACATG="0" NDMLMaxLength="45" CVLMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="HOLDER_FATHER_NAME" KRACATG="1" NDMLMaxLength="45" CVLMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="GENDER" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="CORR_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="PERM_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_PIN" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="RES_TEL_ISD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="RES_TEL_STD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="RES_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="OFF_TEL_ISD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="OFF_TEL_STD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="OFF_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="MOB_TEL_ISD" KRACATG="0" NDMLMaxLength="5" CVLMaxLength="5"></CONTROL>
				<CONTROL CONTROLNAME="MOB_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="FAX_TEL_ISD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="FAX_TEL_STD" KRACATG="0" NDMLMaxLength="4" CVLMaxLength="4"></CONTROL>
				<CONTROL CONTROLNAME="FAX_TEL_NO" KRACATG="0" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="PLACE_OF_INCORPORATION" KRACATG="2" NDMLMaxLength="75" CVLMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="DATE_OF_COMMENCEMENT" KRACATG="2" NDMLMaxLength="10" CVLMaxLength="10"></CONTROL>
				<CONTROL CONTROLNAME="MARITAL_STATUS" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="NATIONALITY_FLAG" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="ID_PROOF" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="UID_DID" KRACATG="1" NDMLMaxLength="12" CVLMaxLength="12"></CONTROL>
				<CONTROL CONTROLNAME="OCCUPATION" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADDRESS_1" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADDRESS_2" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADDRESS_3" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="CORR_CITY" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="30"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADDRESS_1" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADDRESS_2" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADDRESS_3" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="120"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_CITY" KRACATG="0" NDMLMaxLength="36" CVLMaxLength="30"></CONTROL>
				<CONTROL CONTROLNAME="ID_PROOF_OTHERS" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="75"></CONTROL>
				<CONTROL CONTROLNAME="CORR_ADD_PROOF_OTHERS" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="PERM_FORN_ADD_PROOF_OTHERS" KRACATG="0" NDMLMaxLength="75" CVLMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="HOLDER_EMAIL_ID" KRACATG="0" NDMLMaxLength="50" CVLMaxLength="100"></CONTROL>
				<CONTROL CONTROLNAME="RESIDENTIAL_STATUS_PROOF" KRACATG="1" NDMLMaxLength="0" CVLMaxLength="0"></CONTROL>
			</CONTROLS>
		</xml>
	</body>
</HTML>

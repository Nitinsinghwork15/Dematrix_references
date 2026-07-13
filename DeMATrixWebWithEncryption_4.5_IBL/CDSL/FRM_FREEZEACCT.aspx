<%@ Page language="c#" Codebehind="FRM_FREEZEACCT.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_FREEZEACCT" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_FREEZEACCT</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
		
		function getSignatureClientId()
		{
			if(document.all("txtClientId").value=="")
			{
				return "";	
			}
			return document.all("txtDPId").value+document.all("txtClientId").value;
		}
		
		var retValCompare ;	 
	 
	function clearDetails()
	{
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		document.all("txtInstNo").value = "";
		document.all("txtClientId").value = "" ;
		document.all("lstFrzLevel").selectedIndex  = 0 ;
		document.all("lstFreezeInitiatedBy").selectedIndex  = 0 ;
		document.all("txtExecutionDate").value = businessdate;
		document.all("lstFrzReason").selectedIndex  = 0 ;
		document.all("lstFrzSubOpt").selectedIndex  = 0 ;
		document.all("txtFrzDesc").value = "" ;
		document.all("txtRemark").value = "" ;
		document.getElementById("txtFirstHolderName").value  = "";
		document.getElementById("txtSecondHolderName").value  = "";
		document.getElementById("txtThirdHolderName").value  = "";
		document.all("txtExpiryDate").value = businessdate ;
		document.all("txtInstNo").value = "" ;
		document.all("txtStatus").value = "" ;
		document.all("trStatus").style.display="none";
		document.all("trInstNo").style.display="none";
		document.all("cmdSave").style.display="inline";
		document.all("cmdUpdate").style.display="none";
		document.all("cmdSetRejectionReason").style.display="none";
		document.all("txtReceiptDate").value="dd/mm/yyyy";
		return true;			
	}  
	function clearFreezeID()
	{
		document.all("txtFreezeID").value = "" ;
		return true;			
	}  
	
	function clearSearchDetails()
	{
		var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
		document.all("lstSrFrozenFor").selectedIndex  = 0 ;
		document.all("lstSrFrzReason").selectedIndex  = 0 ;
		document.all("txtFromClientId").value = "" ;
		document.all("txtToClientId").value = "" ;
		document.all("lstStatus").selectedIndex  = 0 ;
		document.all("txtInstIdFrom").value = "" ;
		document.all("txtInstIdTo").value = "" ;
		document.all("txtInstructionNoFrom").value = "" ;
		document.all("txtInstructionNoTo").value = "" ;
		document.all("lstInstType").selectedIndex  = 0 ;
		document.all("txtExecDtFrom").value = "dd/mm/yyyy";
		document.all("txtExecDtTo").value = "dd/mm/yyyy";
		document.all("txtEntryOnFrm").value=businessdate;
		document.all("txtEntryOnTo").value=businessdate;
	}
		function validateSearchFilter()
		{	
			clearDetails();
			var sErrors="";
			var EntryDateFrom = document.all("txtEntryOnFrm").value ;
			var EntryDateTo = document.all("txtEntryOnTo").value ;
			var ExeDateFrom =  document.all("txtExecDtFrom").value ;
			var ExeDateTo =  document.all("txtExecDtTo").value ;
			

			if (EntryDateFrom.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(EntryDateFrom)!=1 )		
				{
				alert("Incorrect from entry date ");
				return (false);
				}
			}
			
			if (EntryDateTo.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(EntryDateTo)!=1)		
				{
				alert("Incorrect to entry date");
				return (false);	
				}
			}	
			
			if (ExeDateFrom.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(ExeDateFrom)!=1 )		
				{
				alert("Incorrect from activation date ");
				return (false);
				}
			}
			
			if (ExeDateTo.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(ExeDateTo)!=1)		
				{
				alert("Incorrect to activation date");
				return (false);	
				}
			}	
			
			if((document.all("txtEntryOnFrm").value=="dd/mm/yyyy") && (document.all("txtFromClientId").value=="") &&
				(document.all("txtEntryOnTo").value=="dd/mm/yyyy") && (document.all("txtToClientId").value=="") &&
				(document.all("txtInstIdFrom").value=="") && (document.all("txtInstIdTo").value=="") &&
				(document.all("txtInstructionNoFrom").value=="") && (document.all("txtInstructionNoTo").value=="") &&
				(document.all("txtExecDtFrom").value=="dd/mm/yyyy") && (document.all("txtExecDtTo").value=="dd/mm/yyyy"))
			{
				sErrors = sErrors + " Please Enter one of the following.\n Client Id From & To. \n Entry On Date , Execution Date \n Inst Id , Instruction No.";				
			}
			if(document.all("txtEntryOnFrm").value=="dd/mm/yyyy" && (document.all("txtEntryOnTo").value != "dd/mm/yyyy"))
			{
			sErrors = sErrors + " Please Enter From Entry date.";			
			}
			if(document.all("txtEntryOnFrm").value != "dd/mm/yyyy" && (document.all("txtEntryOnTo").value == "dd/mm/yyyy"))
			{
			sErrors = sErrors + " Please Enter To Entry date.";			
			}			
			
			if(document.all("txtInstIdFrom").value > document.all("txtInstIdTo").value)
			 {
			 sErrors = sErrors  + "From Inst Id Could not greater than To Inst Id.\n";	
			 }
			 if(document.all("txtInstIdFrom").value == "" && document.all("txtInstIdTo").value != "")
			 {
			 sErrors = sErrors  + "Enter From Inst Id.\n";	
			 }
			 if(document.all("txtInstIdFrom").value != "" && document.all("txtInstIdTo").value=="")
			 {
			 sErrors = sErrors  + "Enter To Inst Id.\n";	
			 }
			if(document.all("txtInstructionNoFrom").value > (document.all("txtInstructionNoTo").value))
			{
			 sErrors = sErrors  + "From Instruction No Could not greater than To Instruction No.\n";	
			}
			if(document.all("txtInstructionNoFrom").value =="" && document.all("txtInstructionNoTo").value != "")
			{
			 sErrors = sErrors  + "Enter FromInstruction No.\n";	
			}
			if(document.all("txtInstructionNoFrom").value != "" && (document.all("txtInstructionNoTo").value ==""))
			{
			 sErrors = sErrors  + "Enter To Instruction No.\n";	
			}
			if(document.all("txtFromClientId").value != "" && document.all("txtToClientId").value =="")
			{
			 sErrors = sErrors  + "Enter To Client Id.\n";	
			}
			if(document.all("txtFromClientId").value == "" && document.all("txtToClientId").value != "")
			{
			 sErrors = sErrors  + "Enter From Client Id.\n";	
			}
			if(document.all("txtFromClientId").value > document.all("txtToClientId").value )
			{
			 sErrors = sErrors  + "From Client Id sholuld not be greater than To Client Id .\n";	
			}
			if(document.all("txtExecDtFrom").value != "dd/mm/yyyy" && (document.all("txtExecDtTo").value == "dd/mm/yyyy"))
			{
			sErrors = sErrors + " Please Enter To Activation date.";			
			}	
			if(document.all("txtExecDtFrom").value == "dd/mm/yyyy" && (document.all("txtExecDtTo").value != "dd/mm/yyyy"))
			{
			sErrors = sErrors + " Please Enter From Activation date.";			
			}	
				
			if((document.all("txtEntryOnFrm").value != "dd/mm/yyyy") && (document.all("txtEntryOnTo").value!= "dd/mm/yyyy"))
			{
				retValCompare = compareDates(EntryDateFrom,EntryDateTo);			
				if(retValCompare == false)
				{
				sErrors = sErrors  + "Entry From Date Can Not Be greater Than Entry To Date.\n";	
				}				
			}
			if(document.all("txtExecDtFrom").value != "dd/mm/yyyy" && (document.all("txtExecDtTo").value != "dd/mm/yyyy"))
			{
				retValCompare = compareDates(ExeDateFrom,ExeDateTo);					
				if(retValCompare == false)
				{
				sErrors = sErrors  + "Activation Date from Can Not Be greater Than Activation Date To.\n";	
				}
			}
			if(sErrors=="")
			{
				document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="none";
				document.all("divErrors").style.visibility="hidden";				
				document.all("DivToggleErros").style.display="none";
				document.all("DivToggleErros").style.visibility="hidden";				
				return true;
			}
			else
			{
				/*document.all("divErrors").innerHTML =  sErrors;
				document.all("divErrors").style.display="block";
				document.all("divErrors").style.visibility="visible";				
				document.all("DivToggleErros").style.display="block";
				document.all("DivToggleErros").style.visibility="visible";	*/
				alert(sErrors);			
				return false;			
			}
			//alert(sErrors);			
			//return false;
		}
		
	function cmdSearchClient_onClick()
	{
	
		var retVal; 
		var oArg = new Object();

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			document.all("txtDpId").value=retVal.ClientId.substring(0,8);
			document.all("txtClientId").value=retVal.ClientId.substring(8,16);
			document.getElementById("txtFirstHolderName").value  = retVal.FirstHolderName			
			document.getElementById("txtSecondHolderName").value  = retVal.SecondHolderName	
			document.getElementById("txtThirdHolderName").value  = retVal.ThirdHolderName	
			
		}
	}
	
	function GetHolderInfo()
	{
		if(document.all('txtClientID').value != "")
		{
			GET_DECRIPTION_FOR_CODE('','HOLDER',document.all('txtClientId').value,'txtFirstHolderName,txtSecondHolderName,txtThirdHolderName')
		}
	}
	
	function setActivationType()
	{
		if(document.getElementById("hdnActivationType").value=="1")
		{
			document.all("rdoCurrent").checked=true;
			document.all("rdoFutureDated").checked=false;
		}
		else
		{
			document.all("rdoCurrent").checked=false;
			document.all("rdoFutureDated").checked=true;
		}
		document.getElementById("hdnActivationType").value="";
	}
	function GetFreezeAccountInfo()
	{
		var sFreezeType="";
			if(document.getElementById("optCDSL").checked==true && document.getElementById("hdnFormType").value=="FREEZE")
			{
				sFreezeType="F";
			}
			else if(document.getElementById("optCDSL").checked==true  && document.getElementById("hdnFormType").value=="UNFREEZE")
			{
				sFreezeType="F";
			}
			else if(document.getElementById("optBackOffice").checked==true && document.getElementById("hdnFormType").value=="FREEZE")
			{
				sFreezeType="B";
			}
			else//if(sFreezeType=="BackOffice" && Request.QueryString["TYPE"]=="UNFREEZE")
			{
				sFreezeType="B";
			}
			
		if(document.all('txtFreezeID').value != "")
		{
			clearDetails();
			GET_DECRIPTION_FOR_CODE('','FREEZEINFO',document.all('txtFreezeID').value+','+sFreezeType,'txtClientId,txtInstNo,,txtExecutionDate,txtExpiryDate,lstFreezeInitiatedBy,lstFrzLevel,lstFrzReason,txtStatus,txtFrzDesc,hdnBoStatus,,lstFrzSubOpt,txtRemark,txtBusinessDate,txtFirstHolderName,txtSecondHolderName,txtThirdHolderName,hdnActivationType')
			
		}
	}
	
	/*
	function cmdSearchClient1_OnClick()
	{
	
		var retVal; 
		var oArg = new Object();
		oArg.AcctType="CM";

		retVal = window.showModalDialog("FrameBOClientHelpList.htm",oArg); 
		if(retVal != null)
		{
			
			document.all("txtSrCId").value=retVal.ClientId;
		}
	}
	
	*/
function optFreeze_onClick()
{
	document.all("optFreeze").checked=true;
	document.all("hdnInstCode").value="F";
	document.all("trStatus").style.display="none";
	document.all("trFreezeId").style.display="none";
	document.all("trInstNo").style.display="none";
	document.all("trFreezeReason").style.display="inline";
}
function optUnfreeze_onClick()
{
	document.all("optUnfreeze").checked=true;
	document.all("hdnInstCode").value = "U";	
	document.all("trFreezeReason").style.display="inline";
	document.all("trStatus").style.display="none";
	document.all("trFreezeId").style.display="inline";
	document.all("trInstNo").style.display="none";
	
	document.all("txtFrzDesc").readOnly = true ;
	document.all("txtRemark").readOnly = true ;
	document.all("txtClientId").readOnly = true ;
	document.all("txtExecutionDate").readOnly = true ;
	document.all("txtExpiryDate").readOnly = true ;
	document.all("cmdSearchClient").disabled = true ;
	document.all("lstFrzReason").disabled = true ;
	document.all("lstFreezeInitiatedBy").disabled = true ;
	document.all("lstFrzSubOpt").disabled = true ;
	document.all("lstFrzLevel").disabled = true ;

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
	document.all("s1").innerText="Hide Errors ";
	}
}	
function bodyonload()
{
	var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
	document.all("txtExecutionDate").value = businessdate ;
	document.all("txtExpiryDate").value = businessdate ;
	document.all("txtBusinessDate").value = businessdate ;
	document.all("hdnBusinessDate").value = businessdate ;
	document.all("txtExpiryDate").value= businessdate;
	document.all("txtEntryOnFrm").value=businessdate;
	document.all("txtEntryOnTo").value=businessdate;
	document.all("optCDSL").checked=true;
	
	addhandlers(document.all);  
	InitializeMenuArea();
	if(document.all("hdnInstCode").value== "F")
		optFreeze_onClick();
	if(document.all("hdnInstCode").value== "U")	
		optUnfreeze_onClick();
}

function addhandlers(f)
{
	for(var i = 0; i < f.length; i++)
	{	
		var e = f[i];             
	 
	 	if (e.name == "txtExecutionDate" || e.name == "txtExpiryDate" || e.name =="txtBusinessdate" || e.name=="txtReceiptDate")
		{        
			//e.onkeypress = new Function ("eventHandler('DATE','')") ;		
			e.onkeydown = new Function("date_onkeydown();");
			continue;				
		}        
		// numbers         
		else if (e.name == "txtClientId")
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}   
		else if ( (e.name == "txtFromClientId")||
				  (e.name == "txtToClientId") ||
				  (e.name == "txtFromDPClientId")||
				  (e.name == "txtInstIdFrom")||
				  (e.name == "txtInstIdTo")||
				  (e.name == "txtInstructionNoFrom")||
				  (e.name == "txtInstructionNoTo"))
		{        
			
			e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			continue;
		}  
		//else if (e.name == "txtQty")
		//{        
		//	e.onkeypress = new Function ("eventHandler('QUANTITY','')") ;	
		//	continue;
		//}        
	}

}


function cmdSetRejectionReason_onclick()
{	
		var rejectionReasonCode ; 		
		var retVal ; 				
		var currInstId =  document.all("txtInstNo").value;
		//var instCode = currInstId.substring(0,1);
		//alert("Inst Code Is:"+instCode);
		//var instCode="Y";
		rejReasonCode  = document.all("hdnRejectionCode").value ;
		
		var oArg = new Object();		 
		oArg.rejReasonCode  = rejReasonCode ;				
		oArg.InstructionCode  = "Y";
		var retVal = window.showModalDialog("../cdsl/Frame_INST_RejectionReason.htm",oArg,"dialogWidth:450px;dialogHeight:400px");			
		if(retVal == null)
		{	
			if(document.all("hdnRejectionCode").length!=0)
				document.all("hdnRejectionCode").value ="0";
			return;
		}
		else 
		{
			document.all("hdnRejectionCode").value = retVal;									
			return ;
		}
 } 
	
	function RejectInst()
	{
		if (document.all("txtInstNo").value == "0" || document.all("txtInstNo").value == "")
	    {
			alert("Please Select Record to Reject");
			return false;
	    }
	   if (document.all("hdnRejectionCode").value == "0" || document.all("hdnRejectionCode").value == "")
	    {
			alert("Please select Rejection Reason");
			return false;
	    }
	    else
	    {
			return true;
	    }
	}
	
	function ReleaseInst()
	{
	  validateForm();
	  if (document.all("txtInstNo").value == "0" || document.all("txtInstNo").value == "")
	  {
	     alert("Please Select Record to Release");
	     return false;
	  }
	  if(document.all("hdnEntryBy").value == document.all("hdnSessionUserId").value)
	  {
		alert("Maker Can Not Be Checker");
	     return false;
	  }
	  else
	   {
	    return true;
	   }
	}
function validateForm()
{ 
	var sErrors="";		
		if(document.all("txtClientId").value.length==0)
		sErrors = sErrors + "Required : Client Id and \n";		
		if(document.all("txtClientId").value.length < 8)
		sErrors = sErrors + "Client Id should not be less than 8 digit \n";
		var ExeDate = document.all("txtExecutionDate").value ;
		var expdate =  document.all("txtExpiryDate").value;
		var businessdate = document.all("txtBusinessdate").value; //window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;		
		
		if(document.all("rdoFutureDated").checked==true)
		{
			var sdate =  document.all("txtExecutionDate").value
			if(sdate.length==0)
			sErrors = sErrors + "Required : Actvation Date\n";	
			else if (isDate(sdate)==0)
			sErrors = sErrors + "Activation date Invalid \n";		
		}
		if(expdate != "dd/mm/yyyy")
		 {
			if(expdate.length==0)
			sErrors = sErrors + "Required : Expiry Date \n";	
			else if (isDate(expdate)==0)
			sErrors = sErrors + "Expiry date Invalid \n";
			
			retValCompare = compareDates(businessdate,expdate);		
			if(retValCompare == false)
			{
			sErrors = sErrors + "Expiry Date Can Not Be Less Than Businessdate.\n";	
			}	
		}
		if(ExeDate != "dd/mm/yyyy")
		{
			retValCompare = compareDates(businessdate,ExeDate);
			if(retValCompare == false)
			{
			sErrors = sErrors + "Activation Date Can Not Be Less Than Businessdate.\n";	
			}	
			
			if (isDate(ExeDate)==0)
			sErrors = sErrors + "Activation date Invalid \n";	
		}
		
		if(document.all("txtInstIdFrom").value !="" && document.all("txtInstIdTo").value !="")
		{
			if(document.all("txtInstIdFrom").value*1 >  document.all("txtInstIdTo").value*1)
			{
			sErrors = sErrors + "From Inst Id should not be greater than To Inst Id.\n";	
			}	
		}
		if(document.all("txtInstructionNoFrom").value !="" && document.all("txtInstructionNoTo").value !="")
		{
			if(document.all("txtInstructionNoFrom").value*1 >  document.all("txtInstructionNoTo").value*1)
			{
			sErrors = sErrors + "From Freeze Id/Instruction No should not be greater than To Freeze Id/Instruction No.\n";	
			}	
		}
		if(document.all("txtFreezeID").value =="" && document.all("optUnfreeze").checked ==true)
		{
			sErrors = sErrors + "Please Enter Freeze Id.\n";	
		}
		if((document.all("txtExecutionDate").value != "dd/mm/yyyy") && (document.all("txtExpiryDate").value!= "dd/mm/yyyy"))
		{
			retValCompare = compareDates(document.all("txtExecutionDate").value,document.all("txtExpiryDate").value);			
			if(retValCompare == false)
			{
			sErrors = sErrors  + "Activation Date Can Not Be greater Than Expiry Date.\n";	
			}				
		}
		if(document.all("txtReceiptDate").value.trim()=="dd/mm/yyyy")
		{
			sErrors = sErrors + "Please Enter Receipt Date.\n";
		}
		else
		{			
			if (isDate(document.getElementById("txtReceiptDate").value.trim())!=1 )		
				{
					sErrors = sErrors + " Receipt date is incorrect";					
				}
				else
				{						
					var CurrentDate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;			
					if(!compareDates(document.all("txtReceiptDate").value.trim(),CurrentDate))
					{
							sErrors = sErrors + " Receipt date must be less than future date.";							
					}
				}
		}					
		if(sErrors=="")
		{
			document.all("divErrors").innerHTML =  sErrors;
			document.all("divErrors").style.display="none";
			document.all("divErrors").style.visibility="hidden";		
			document.all("DivToggleErros").style.display="none";
			document.all("DivToggleErros").style.visibility="hidden";
			return true;
		}
		else
		{
			/*document.all("divErrors").innerHTML = sErrors;
			document.all("divErrors").style.display="block";
			document.all("divErrors").style.visibility="visible";
			document.all("DivToggleErros").style.display="block";
			document.all("DivToggleErros").style.visibility="visible";	*/
			alert(sErrors);	
			return false;			
		}	
		
}	
		</script>
	</HEAD>
	<body onload="bodyonload()">
		<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 101; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="s1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 97%; POSITION: absolute; TOP: 5px">
			<FORM id="FRM_FREEZEACCT" method="post" runat="server">
				<TABLE id="mainPanel">
					<TR>
						<TD colSpan="3"><asp:label id="lblTitle" runat="server" Height="20px" CssClass="pageTitle" Width="328px" Font-Size="X-Small"
								Font-Bold="True">Freeze Account</asp:label></TD>
					</TR>
					<TR>
						<TD colSpan="2"><asp:label id="lblMessage" runat="server" Height="8px" CssClass="clsMsg" WIDTH="384px" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top">
						<TD>
							<TABLE id="TblInputFld" borderColor="#ffffff" width="50%" border="1">
								<TR>
									<TD vAlign="top">
										<TABLE style="WIDTH: 516px; HEIGHT: 462px">
											<TR>
												<TD style="WIDTH: 116px" width="116">Freeze Type/Level</TD>
												<TD style="WIDTH: 348px">
													<div><INPUT id="optCDSL" type="radio" value="CDSL" name="FreezeType" runat="server">&nbsp;CDSL&nbsp;&nbsp;<INPUT id="optBackOffice" type="radio" value="BackOffice" name="FreezeType" runat="server">&nbsp;BackOffice</div>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px" width="116">Instruction Type</TD>
												<TD style="WIDTH: 348px">
													<div><INPUT id="optFreeze" onclick="optFreeze_onClick();" type="radio" value="freeze" name="RadioGroup"
															runat="server">&nbsp;Freeze <INPUT id="optUnfreeze" onclick="optUnfreeze_onClick();" type="radio" value="unfreeze"
															name="RadioGroup" runat="server">&nbsp;Unfreeze</div>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px" width="116">Business Date</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtBusinessDate" style="WIDTH: 88px; HEIGHT: 20px" readOnly
														type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtBusinessDate" runat="server"></TD>
											</TR>
											<TR id="trInstNo" runat="server">
												<TD style="WIDTH: 116px">Inst Id</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtInstNo" style="WIDTH: 88px; HEIGHT: 20px" readOnly maxLength="14"
														size="9" name="txtInstNo" runat="server">
												</TD>
											</TR>
											<TR id="trStatus" runat="server">
												<TD style="WIDTH: 116px">Status</TD>
												<TD style="WIDTH: 348px; HEIGHT: 19px">&nbsp;<INPUT class="inputtext" id="txtStatus" style="WIDTH: 275px; HEIGHT: 20px" readOnly size="40"
														name="txtStatus" runat="server"></TD>
											</TR>
											<TR id="trFreezeId" runat="server">
												<TD style="WIDTH: 116px">Freeze Id</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtFreezeID" onblur="GetFreezeAccountInfo();setActivationType();" style="WIDTH: 88px; HEIGHT: 20px"
														maxLength="10" size="9" name="txtFreezeID" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Client Id</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="InputText" id="txtDpId" style="WIDTH: 88px; HEIGHT: 20px" tabIndex="0" maxLength="8"
														size="9" name="txtDpId" runat="server" Height="20px" Width="137"><INPUT class="InputText" id="txtClientId" onblur="GetHolderInfo();" style="WIDTH: 88px; HEIGHT: 20px"
														tabIndex="0" maxLength="8" onchange="addZerosToLeft(this);" size="9" name="txtClientId" runat="server" Height="20px" Width="137">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_onClick();"
														tabIndex="0" type="button" runat="server" value="Save">...</BUTTON>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">1st Holder</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtFirstHolderName" style="WIDTH: 272px; HEIGHT: 20px" readOnly
														size="40" name="txtInstNo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">2nd Holder</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtSecondHolderName" style="WIDTH: 272px; HEIGHT: 20px" readOnly
														size="40" name="txtInstNo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">3rd Holder</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtThirdHolderName" style="WIDTH: 272px; HEIGHT: 20px" readOnly
														size="40" name="txtInstNo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Freeze Initiated By</TD>
												<TD style="WIDTH: 348px">&nbsp;<select id="lstFreezeInitiatedBy" style="WIDTH: 65px" name="lstFreezeIniBy" runat="server">
														<option value="1" selected>BO</option>
														<option value="2">CDS</option>
														<option value="3">DP</option>
													</select>&nbsp;&nbsp;&nbsp;&nbsp;
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Sub Option</TD>
												<TD style="WIDTH: 348px">&nbsp;<SELECT id="lstFrzSubOpt" name="lstFrzSubOpt" runat="server">
														<OPTION value="1" selected>Lien</OPTION>
														<OPTION value="2">Statutory Bodies</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px; HEIGHT: 20px">Frozen For</TD>
												<TD style="WIDTH: 348px; HEIGHT: 20px">&nbsp;<SELECT id="lstFrzLevel" style="WIDTH: 123px" name="lstFrzenFor" runat="server"></SELECT>&nbsp;</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px; HEIGHT: 20px">Freeze Activation Type</TD>
												<TD style="WIDTH: 348px; HEIGHT: 20px"><INPUT id="rdoCurrent" type="radio" CHECKED value="Current"
														name="ActivationType" runat="server">&nbsp;Current <INPUT id="rdoFutureDated"  type="radio" value="FutureDated"
														name="ActivationType" runat="server">&nbsp;Future Dated</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px; HEIGHT: 23px">Freeze Activation Date</TD>
												<TD style="WIDTH: 348px; HEIGHT: 23px">&nbsp;<INPUT class="inputtext" id="txtExecutionDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
														size="9" value="dd/mm/yyyy" name="txtExecutionDate" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Freeze Expiry Date</TD>
												<TD style="WIDTH: 348px">&nbsp;<input class="inputtext" id="txtExpiryDate" style="WIDTH: 91px; HEIGHT: 20px" maxLength="10"
														size="9" value="dd/mm/yyyy" name="txtExpiryDate" runat="server">
												</TD>
											</TR>
											<TR id="trFreezeReason" runat="server">
												<TD style="WIDTH: 116px; HEIGHT: 20px">Freeze Reason</TD>
												<TD style="WIDTH: 348px; HEIGHT: 20px">&nbsp;<SELECT id="lstFrzReason" style="WIDTH: 277px" name="lstFrzLevel" runat="server"></SELECT>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">User Remark</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtRemark" style="WIDTH: 275px; HEIGHT: 20px" maxLength="100"
														size="40" name="txtRemark" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 116px">Description</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT class="inputtext" id="txtFrzDesc" style="WIDTH: 275px; HEIGHT: 20px" maxLength="50"
														size="40" name="txtFrzDesc" runat="server">
												</TD>
											</TR>
											<tr>
											<td>Receipt Date</td>
											<td>&nbsp;<input class="InputText" id="txtReceiptDate" style="WIDTH: 99px; HEIGHT: 19px" onkeydown="date_onkeydown()" 
											maxLength="10" size="8" name="txtReceiptDate" runat="server" Value="dd/mm/yyyy"></td>
											</tr>
											<TR>
												<TD style="WIDTH: 116px">&nbsp;</TD>
												<TD style="WIDTH: 348px">&nbsp;<INPUT id="hdnTotalPage" type="hidden" size="1" name="hdnTotalPage" runat="server">
													<INPUT id="hdnCurrentPage" type="hidden" size="1" name="hdnCurrentPage" runat="server">
													<INPUT id="hdnBoStatus" type="hidden" size="1" name="hdnBoStatus" runat="server">
													<INPUT id="hdnBusinessDate" type="hidden" size="1" name="hdnBusinessDate" runat="server">
													<INPUT id="hdnRejectionCode" type="hidden" size="1" value="0" name="hdnRejectionCode" runat="server">
													<INPUT id="hdnInstId" type="hidden" size="1" name="hdnInstId" runat="server"> <INPUT id="hdnSessionUserId" type="hidden" size="1" name="hdnSessionUserId" runat="server">
													<INPUT id="hdnEntryBy" type="hidden" size="1" name="hdnEntryBy" runat="server"> <INPUT id="hdnInstCode" style="DISPLAY: none" type="text" size="1" value="F" name="hdnInstCode"
														runat="server"> <INPUT id="hdnLastModifiedOn" type="hidden" size="1" name="hdnLastModifiedOn" runat="server">
													<INPUT id="hdnLastPage" type="hidden" size="1" name="hdnLastPage" runat="server">
													<INPUT id="hdnSelType" type="hidden" size="1" name="hdnSelType" runat="server"> <INPUT id="hdnFormType" type="hidden" size="1" name="hdnFormType" runat="server"><INPUT id="hdnActivationType" type="hidden" size="1" name="hdnActivationType" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 529px; HEIGHT: 29px" align="right" colSpan="2"><INPUT class="InputButton" id="cmdNew" style="WIDTH: 53px; HEIGHT: 18px" accessKey="N"
														onclick="return clearDetails();clearFreezeID();" type="button" value="New" name="cmdNew" runat="server"><INPUT class="InputButton" id="cmdSave" style="WIDTH: 52px; HEIGHT: 18px" accessKey="S"
														onclick="return(validateForm());" tabIndex="0" type="submit" value="Save" name="cmdSave" runat="server"><INPUT class="InputButton" id="cmdUpdate" accessKey="U" onclick="return(validateForm());"
														tabIndex="0" type="submit" value="Update" name="cmdUpdate" runat="server"><BUTTON class="InputButton" id="cmdClearDetails" style="WIDTH: 56px; HEIGHT: 18px" accessKey="C"
														onclick="clearDetails();clearFreezeID();" type="button" runat="server">Clear</BUTTON><INPUT class="inputButton" id="cmdSetRejectionReason" onclick="return cmdSetRejectionReason_onclick();"
														type="button" value="Set Reason" name="cmdSetRejectionReason" runat="server"><INPUT class="inputButton" id="cmdReject" accessKey="R" onclick=" return RejectInst();"
														type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="inputbutton" id="cmdRelease" accessKey="x" onclick="return ReleaseInst();"
														type="submit" value="Release" name="cmdRelease" runat="server">
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 529px" align="right" width="529" colSpan="2">&nbsp;&nbsp;&nbsp;&nbsp;</TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
						<TD>&nbsp;</TD>
						<TD>
							<TABLE borderColor="#ffffff" cellSpacing="0" cellPadding="0" border="1">
								<TR>
									<TD vAlign="top" width="50%">
										<TABLE>
											<TR>
												<TD colSpan="4"><asp:label id="Label1" runat="server" Height="8px" CssClass="clsMsg" WIDTH="384px" ForeColor="blue"><b>Search 
															Details</b></asp:label></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Freeze Level</TD>
												<TD><SELECT id="lstSrFrzLevel" style="WIDTH: 269px" name="lstFrzLevel" runat="server">
														<OPTION value="All" selected>ALL</OPTION>
														<OPTION value="CDSL">CDSL</OPTION>
														<OPTION value="BackOffice">BackOffice</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Frozen For</TD>
												<TD><SELECT id="lstSrFrozenFor" style="WIDTH: 269px" name="lstFrzLevel" runat="server">
														<OPTION selected>ALL</OPTION>
													</SELECT>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Freeze Reason</TD>
												<TD><SELECT id="lstSrFrzReason" style="WIDTH: 270px" name="lstFrzLevel" runat="server">
														<OPTION selected>ALL</OPTION>
													</SELECT>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px; HEIGHT: 27px">Client Id From</TD>
												<TD style="HEIGHT: 27px"><INPUT class="inputtext" id="txtFromDPClientId" style="WIDTH: 60px; HEIGHT: 20px" readOnly
														maxLength="16" onchange="CopyTo(this.value,'txtToClientId')" size="4" name="txtFromDPClientId" runat="server"><INPUT class="inputtext" id="txtFromClientId" style="WIDTH: 68px; HEIGHT: 20px" maxLength="8"
														onchange="addZerosToLeft(this);CopyTo(this.value,'txtToClientId')" size="6" name="txtFromClientId" runat="server">To<INPUT class="inputtext" id="txtToDPClientId" style="WIDTH: 60px; HEIGHT: 20px" readOnly
														maxLength="16" size="4" name="txtToDPClientId" runat="server"><INPUT class="inputtext" id="txtToClientId" style="WIDTH: 68px; HEIGHT: 20px" maxLength="8"
														size="6" name="txtToClientId" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px; HEIGHT: 17px">BO Status</TD>
												<TD style="HEIGHT: 17px"><asp:dropdownlist id=lstStatus runat="server" Height="20px" Width="270px" DataValueField="STATUS_CODE" DataTextField="DESCRIPTION" DataSource="<%# oDVTransactionStatus %>">
													</asp:dropdownlist></TD>
											</TR>
											<TR id="trSrFreezeStatus" style="DISPLAY: none" runat="server">
												<TD style="WIDTH: 115px; HEIGHT: 27px">Freeze Status</TD>
												<TD style="HEIGHT: 27px"><SELECT id="lstInstType" style="WIDTH: 179px" name="lstInstType" runat="server">
														<OPTION value="All" selected>All</OPTION>
														<OPTION value="F">Freeze</OPTION>
														<OPTION value="U">Unfreeze</OPTION>
													</SELECT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Entry On</TD>
												<TD><INPUT class="inputText" id="txtEntryOnFrm" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" onchange="CopyTo(this.value,'txtEntryOnTo')" size="11" value="dd/mm/yyyy"
														name="txtEntryOnFrm" runat="server">To <INPUT class="inputText" id="txtEntryOnTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" value="dd/mm/yyyy" name="txtEntryOnTo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Freeze Activation&nbsp;Date</TD>
												<TD><INPUT class="inputText" id="txtExecDtFrom" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" size="11" value="dd/mm/yyyy" name="txtExecDtFrom" runat="server">To
													<INPUT class="inputText" id="txtExecDtTo" onkeydown="date_onkeydown()" style="WIDTH: 80px; HEIGHT: 20px"
														type="text" maxLength="10" value="dd/mm/yyyy" name="txtExecDtTo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Inst Id</TD>
												<TD><INPUT class="inputtext" id="txtInstIdFrom" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
														onchange="CopyTo(this.value,'txtInstIdTo')" size="8" name="txtInstIdFrom" runat="server">To
													<INPUT class="inputtext" id="txtInstIdTo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
														size="8" name="txtInstIdTo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px">Freeze Id/ Instruction No</TD>
												<TD><INPUT class="inputtext" id="txtInstructionNoFrom" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
														onchange="CopyTo(this.value,'txtInstructionNoTo')" size="8" name="txtInstructionNoFrom"
														runat="server">To <INPUT class="inputtext" id="txtInstructionNoTo" style="WIDTH: 110px; HEIGHT: 20px" maxLength="14"
														size="8" name="txtInstructionNoTo" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 115px"></TD>
												<TD align="right"><INPUT class="inputbutton" id="cmdSearchClients" style="WIDTH: 81px; HEIGHT: 20px" accessKey="e"
														onclick="return validateSearchFilter();" type="submit" value="Search" name="cmdSearchClient" runat="server"><INPUT class="inputButton" id="cmdClear" style="WIDTH: 81px; HEIGHT: 20px" accessKey="c"
														onclick="clearSearchDetails();" type="button" value="Clear" name="cmdClear" Height="20px" Width="90px"></TD>
											</TR>
											<TR>
												<TD colSpan="2"><INPUT class="inputButton" id="cmdFirst" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<<" name="cmdFirst" runat="server"><INPUT class="inputButton" id="cmdPrev" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value="<" name="cmdFirst" runat="server">
													<asp:label id="lblPageDetails" runat="server" Width="96px"></asp:label><INPUT class="inputButton" id="cmdNext" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">" name="cmdNext" runat="server"><INPUT class="inputButton" id="cmdLast" style="DISPLAY: none; WIDTH: 20px; HEIGHT: 20px"
														disabled type="button" value=">>" name="cmdLast" runat="server">
													<asp:label id="lblTotalRecords" runat="server" Width="106px"></asp:label></TD>
											</TR>
											<TR>
												<TD colSpan="2"><asp:xml id="XmlFreezeInst" runat="server" TransformSource="css/FreezeAccount.xslt"></asp:xml></TD>
											</TR>
										</TABLE>
									</TD>
								</TR>
							</TABLE>
						</TD>
					</TR>
				</TABLE>
			</FORM>
		</DIV>
		<div id="Div1" style="DISPLAY: none; Z-INDEX: 102; LEFT: 500px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
			runat="server"><span id="Span1" style="CURSOR: hand; BACKGROUND-COLOR: gainsboro" onclick="HideErrors();"
				runat="server">Hide Errors</span>
		</div>
		<div id="divErrors" style="Z-INDEX: 102; LEFT: 500px; WIDTH: 46.8%; COLOR: #ff0000; POSITION: absolute; TOP: 18px; HEIGHT: 0.01%; BACKGROUND-COLOR: gainsboro"
			runat="server"></SPAN></div>
	</body>
</HTML>

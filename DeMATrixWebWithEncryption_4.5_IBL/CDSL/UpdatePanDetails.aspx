<%@ Page language="c#" Codebehind="UpdatePanDetails.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Resources.RPT.UpdatePanDetails" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>InwardSlips</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/CLI_SimpleAcct.js"></SCRIPT>
		<script>
		
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			//SetReportConfig(oReturnValue);
			//SetReportTypeConfig(oReturnValue);
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
			//document.all("ExportType").value = "EXCEL";
			//alert(document.all("ExportType").value);
			
		}

	function cmdSearchLocations_onclick() 
	{
	
		var sUserId;
		var retVal;
		retVal = window.showModalDialog("../CDSL/FrameBranchHelpList.htm"); 
		if(retVal == null)
		return;
		if(retVal != null)
		{	
		document.all("txtLocation").value=retVal.BranchCode; 
		}

    }
		
	function cmdSearchClient_OnClick()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtRequesterId").value=retVal.ClientId.substring(8,16);
		}
		
	}
	
	function cmdFromClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtRequesterIdFrom").value=retVal.ClientId.substring(8,16);
		}
		
	}
	
	function cmdToClient_Click()
	{ 
		var retVal; 
		retVal = window.showModalDialog("FrameBOClientHelpList.htm"); 
		if (retVal != null)
		{
			document.all("txtRequesterIdTo").value=retVal.ClientId.substring(8,16);
		}
		
	}
	
	function body_onload()
	{
	    if(document.all("hdnMode").value=="Report")
	     {
	     	document.all("Table1").style.display="None"
			document.all("Table4").style.display="None"	
			document.all("Table6").style.display="None"	
	     }
	     else
	     {
	        document.all("Table1").style.display="Block"
	     	document.all("Table4").style.display="Block"
	     }
	
	/*
	     document.all("Second_Name").style.display="Block";
		 document.all("Third_Name").style.display="Block";
	*/	 
		 var CdslDpId = window.parent.parent.frames("Header").document.all('lblCDSLDpId').innerText;
		 document.all("txtDpId").value = CdslDpId;
		 document.all("txtFromDPID").value = CdslDpId;
		 document.all("txtToDPID").value = CdslDpId;
	}
	
	
	function cmdClear_Click()
	{
		document.all("txtRequesterId").value="";
		document.all("txtFirstName").value="";
		document.all("txtFirstPan").value="";
		document.all("txtSecondName").value="";
		document.all("txtSecondPan").value="";
		document.all("txtThirdName").value="";
		document.all("txtThirdPan").value="";
		document.all("hdnStatus").value=""
		document.all("cmdUpdate").disabled=true;
		document.all("hdnClientID").value="";
		document.all("Second_Name").style.display="Block";
		document.all("Third_Name").style.display="Block";
		document.all("hdnFPan").value ="";
		document.all("hdnSPan").value = "";
		document.all("hdnTPan").value = "";
		document.all("hdnClient").value==""
	}
	
	function submitMe()
	{
	 var FClient_id;
	 var TClient_id;
	 var sError="";
	 
	 	 	var FromDate = document.all("txtFromDate").value;
		var ToDate = document.all("txtToDate").value;

		if(!ValidateDate(FromDate))
		{
			sError = sError +"Invalid Serach Filter From Date";
		}
		
		if(!ValidateDate(ToDate))
		{
			sError = sError +" Invalid Serach Filter To Date";
		}
		
		
		if((FromDate=="dd/mm/yyyy" && ToDate!= "dd/mm/yyyy") || (ToDate=="dd/mm/yyyy" && FromDate!= "dd/mm/yyyy"))
		{
			sError = sError +"Enter Valid Date Range";
		}

		if((isDate(FromDate,'dd/mm/yyyy')) && isDate(ToDate,'dd/mm/yyyy'))		
		{
			if(!compareDates(FromDate,ToDate))
			{
			sError = sError +"To Date Must be Greater than From Date";
			
			}
		}
		
	 FClient_id=document.all("txtRequesterIdFrom").value
	 TClient_id=document.all("txtRequesterIdTo").value
	 if(FClient_id=="" && TClient_id=="")
		sError="Enter Client ID Range";
	 else
	 {
	 if(FClient_id!="" && TClient_id=="")
	   sError+="Enter Valid To Client ID";
	   
	  if(FClient_id=="" && TClient_id!="")
	   sError+="Enter Valid From Client ID";
	   
	  if(FClient_id > TClient_id)
	    sError+="To Client ID Should Be Greater Than From Client ID";
	  }
	    
	    if(sError=="")
			return true;
		else
		{
		alert(sError);
		return false;
		}
	 
	}

	function addhandlers(f)
	{
		
		for(var i = 0; i < f.length; i++)
		{
			var e = f[i];      
			if (e.name == "txtRequesterId" || e.name == "txtRequesterIdFrom"  || e.name == "txtRequesterIdTo" || e.name == "txtLocation")
			{        
				
				e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
			}
			else if (e.name == "txtFromDate"
					|| e.name == "txtToDate"
			) 
			{   
				e.onkeydown = new Function("date_onkeydown();");
			}
			//else if(e.name == "txtLocation" || e.name == "txtPan")
			//{
		//		e.onkeypress = new Function ("eventHandler('FILTER','')") ;	
		//	}  
			else if(e.name == "txtPan" || e.name == "txtFirstPan" || e.name == "txtSecondPan" || e.name == "txtThirdPan" )
			{
				e.onkeypress = new Function ("eventHandler('PAN','')") ;
			}  
				     
		}		      
			return true ; 
	}

	function Client_LostFocus()
	{

	  if(document.all("txtRequesterId").value=="")
	    return false;
	  else
	  {
		if(document.all("txtRequesterId").value==document.all("hdnClientID").value)
			return false;

		document.all("hdnClientID").value=document.all("txtRequesterId").value;
		var str="Search";
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
		
		var sURL = "UpdatePanDetails.aspx?MODE=Release&InstCode=" + str +"&ClientId="+( document.all("txtDpId").value + document.all("txtRequesterId").value );  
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

		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response String is not valid" ;	
			alert(sErr);		
			return null;
		}
		
			var nodeFHolder = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_NAME");
			if(nodeFHolder.item(0).text=="No Records Found")
			{ 
			alert("No Records Found");
			document.all("txtFirstName").value = "";
			document.all("txtSecondName").value = "";
			document.all("txtThirdName").value = "";
			
			document.all("txtFirstPan").value = "";
			document.all("txtSecondPan").value = "";
			document.all("txtThirdPan").value = "";
			
			return null;
			}
		
		
		
		//var nodeFHolder = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_NAME");
		var nodeSHolder = objXmlDom.getElementsByTagName("RES/SECOND_HOLDER_NAME");
		var nodeTHolder = objXmlDom.getElementsByTagName("RES/THIRD_HOLDER_NAME");
		
		var nodeFPHolder = objXmlDom.getElementsByTagName("RES/FIRST_HOLDER_PAN");
		var nodeSPHolder = objXmlDom.getElementsByTagName("RES/SECOND_HOLDER_PAN");
		var nodeTPHolder = objXmlDom.getElementsByTagName("RES/THIRD_HOLDER_PAN");
		var nodebo_status =	   objXmlDom.getElementsByTagName("RES/BO_STATUS");
		
		if(nodebo_status.item(0).text=='')
			document.all("hdnStatus").value="";
		else
			document.all("hdnStatus").value=nodebo_status.item(0).text;
		
		
		document.all("hdnFPan").value =nodeFPHolder.item(0).text;
		//document.all("hdnSPan").value = nodeSPHolder.item(0).text;
		//document.all("hdnTPan").value = nodeTPHolder.item(0).text;
		
		document.all("txtFirstName").value = nodeFHolder.item(0).text;
		document.all("txtFirstPan").value = nodeFPHolder.item(0).text;
		
		if(nodeSHolder.item(0).text!="")
		{
			document.all("Second_Name").style.display="Block";
			document.all("txtSecondName").value = nodeSHolder.item(0).text;
			document.all("txtSecondPan").value = nodeSPHolder.item(0).text;
			document.all("hdnSPan").value = nodeSPHolder.item(0).text;
		}
		else
		{
		  document.all("Second_Name").style.display="NONE";
		  document.all("txtSecondName").value = "";
		  document.all("txtSecondPan").value = "";
		  document.all("hdnSPan").value ="";		  
		}
		
		if(nodeTHolder.item(0).text !="")
		{
			document.all("Third_Name").style.display="Block";
			document.all("txtThirdName").value = nodeTHolder.item(0).text;
			document.all("txtThirdPan").value = nodeTPHolder.item(0).text;
			document.all("hdnTPan").value = nodeTPHolder.item(0).text;
		}
		else
		{
			document.all("Third_Name").style.display="NONE";
			document.all("txtThirdName").value = "";
			document.all("txtThirdPan").value = "";		
			document.all("hdnTPan").value = "";	
		}
		
		
		
		document.all("cmdUpdate").disabled=true;
		document.all("txtFirstPan").disabled=true;
		document.all("txtThirdPan").disabled=true;
		document.all("txtSecondPan").disabled=true;
		 			
	    return true;
	    
	  }
	}
	
	function validateEntry()
	{
		
		var sError="";	
		if(document.all("txtFirstName").value!="")
		{
			//if(document.all("txtFirstPan").value!="")
			{
				
				if(document.all("txtFirstPan").value.length<10)
				sError+="Enter Valid First Holder Pan No Min Length 10 Chars"+"\n";
			}
		}
		
		if(document.all("txtSecondName").value!="")
		{
	//		if(document.all("txtSecondPan").value!="")
			{
				if(document.all("txtSecondPan").value.length<10)
				sError+="Enter Valid Second Holder Pan No Min Length 10 Chars"+"\n";
			}
		}
		
		if(document.all("txtThirdName").value!="")
		{		
			//if(document.all("txtThirdPan").value!="")
			{
				if(document.all("txtThirdPan").value.length<10)
				sError+="Enter Valid Third Holder Pan No Min Length 10 Chars"+"\n";
			}
		}
		
		if(document.all("txtRequesterId").value=="")
			sError+="Enter Valid Client ID"+"\n";
		
		if(sError=="")
		{
			if(
				document.all("txtFirstPan").value==document.all("hdnFPan").value
				&&
				document.all("txtSecondPan").value==document.all("hdnSPan").value
				&&
				document.all("txtThirdPan").value==document.all("hdnTPan").value
			  )
			  {
				alert("Please Update The Details");
				
				return false;
			  }
			return true;
		}
		else
		{
		alert(sError);
		return false;
		}
		
		
	}
	
	function Modify()
	{
	if(document.all("hdnStatus").value=="1001" || document.all("hdnStatus").value=="")
	{
	 if(document.all("txtRequesterId").value!="")
	 {
		if(trim(document.all("txtFirstName").value)!="")
		   document.all("txtFirstPan").disabled=false;
		if(trim(document.all("txtThirdName").value)!="")
		   document.all("txtThirdPan").disabled=false;
		if(trim(document.all("txtSecondName").value)!="")
		   document.all("txtSecondPan").disabled=false;
		 document.all("cmdUpdate").disabled=false;
	 }
	}
	}
	
	function Autho_Process()
	{	
		if( document.all("hdnClient").value=="")
		{
			alert("Please Select Records For Authorization")
			return false;	
		}
		else
		return true;
	}
	
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();body_onload();addhandlers(document.all);">
		<DIV style="Z-INDEX: 1; LEFT: 40px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
			<form id="InwardSlips" method="post" runat="server">
				<TABLE id="Table2" style="WIDTH: 100%" cellSpacing="0" cellPadding="0" align="center" border="0">
					<TR>
						<TD align="left"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Font-Bold="True"
								Width="413px"> Update PAN Details</asp:label></TD>
					</TR>
					<TR>
						<TD align="left"><asp:label id="lblMessage" runat="server" Width="330px" ForeColor="Red">Label</asp:label></TD>
					</TR>
					<TR>
						<td>
							<table id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<tr>
									<td>
										<TABLE id="Table4" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="1" width="100%" border="1">
											<TR>
												<TD style="WIDTH: 125px; HEIGHT: 7px">Client ID</TD>
												<TD style="HEIGHT: 7px" colSpan="3"><INPUT class="inputText" id="txtDpId" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtDpId" runat="server">&nbsp;<INPUT class="InputText" id="txtRequesterId" onblur="return Client_LostFocus();" style="WIDTH: 62px; HEIGHT: 20px"
														type="text" maxLength="8" onchange="addZerosToLeft(this);" size="12" name="txtRequesterId" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick();"
														tabIndex="5" type="button" value="Save">...</BUTTON>&nbsp;&nbsp;&nbsp;&nbsp;</TD>
												<TD style="HEIGHT: 7px" colSpan="5"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 125px; HEIGHT: 9px"><STRONG>Holder Names</STRONG></TD>
												<TD style="WIDTH: 294px; HEIGHT: 9px">&nbsp;</TD>
												<TD style="HEIGHT: 9px">&nbsp;<STRONG> PAN</STRONG></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 125px; HEIGHT: 25px">First Holder Name</TD>
												<TD style="WIDTH: 294px; HEIGHT: 25px"><INPUT class="InputText" id="txtFirstName" style="WIDTH: 297px; HEIGHT: 20px" disabled type="text" maxLength="16" size="44" name="txtFirstName" runat="server"></TD>
												<TD style="HEIGHT: 25px"><INPUT class="InputText" id="txtFirstPan" style="WIDTH: 224px; HEIGHT: 20px" disabled type="text"
														maxLength="10" size="32" name="txtFirstPan" runat="server"></TD>
											</TR>
											<TR id="Second_Name">
												<TD style="WIDTH: 125px; HEIGHT: 25px">Second Holder Name</TD>
												<TD style="WIDTH: 294px; HEIGHT: 25px"><INPUT class="InputText" id="txtSecondName" style="WIDTH: 297px; HEIGHT: 20px" disabled type="text" maxLength="16" size="44" name="txtSecondName" runat="server"></TD>
												<TD style="HEIGHT: 25px"><INPUT class="InputText" id="txtSecondPan" style="WIDTH: 224px; HEIGHT: 20px" disabled type="text" maxLength="10" size="32" name="txtSecondPan" runat="server"></TD>
											</TR>
											<TR id="Third_Name">
												<TD style="WIDTH: 125px; HEIGHT: 25px">Third Holder Name</TD>
												<TD style="WIDTH: 294px; HEIGHT: 25px"><INPUT class="InputText" id="txtThirdName" style="WIDTH: 297px; HEIGHT: 20px" disabled type="text" maxLength="16" size="44" name="txtThirdName" runat="server"></TD>
												<TD style="HEIGHT: 25px"><INPUT class="InputText" id="txtThirdPan" style="WIDTH: 223px; HEIGHT: 20px" disabled type="text"
														maxLength="10" size="31" name="txtThirdPan" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 125px"></TD>
												<TD align="right" colSpan="5"><INPUT id="hdnUserID" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnUserID"
														runat="server" width="0px"><INPUT id="hdnClient" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnClient"
														runat="server" width="0px"><INPUT id="hdnMode" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnMode"
														runat="server" width="0px"><INPUT id="hdnStatus" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnStatus"
														runat="server" width="0px"><INPUT id="hdnFPan" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnFPan"
														runat="server" width="0px"><INPUT id="hdnSPan" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnSPan"
														runat="server" width="0px"><INPUT id="hdnTPan" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="hdnTPan"
														runat="server"><INPUT id="hdnClientID" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnClientID"
														runat="server" width="0px"><INPUT id="hdnTimeStamp" style="WIDTH: 17px; HEIGHT: 19px" type="hidden" size="1" name="hdnTimeStamp"
														runat="server" width="0px"><INPUT id="hdnRequestId" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" size="1" name="Hidden1"
														runat="server">&nbsp;<INPUT class="InputButton" id="cmdModify" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
														onclick="Modify();" type="button" value="Modify" name="cmdModify" runat="server">&nbsp;<INPUT class="InputButton" id="cmdAutho" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="M"
														onclick="return Autho_Process();" type="submit" value="Authorise" name="cmdAutho" runat="server">
													<INPUT class="inputbutton" id="cmdUpdate" style="WIDTH: 80px; HEIGHT: 20px" disabled accessKey="U"
														onclick="return validateEntry();" type="submit" value="Update" name="Submit1" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
														onclick="cmdClear_Click();" type="button" value="Clear" name="cmdNew">&nbsp; 
													&nbsp;</TD>
											</TR>
										</TABLE>
									</td>
								</tr>
							</table>
							<TABLE id="Table5" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
								borderColor="black">
								<TR>
									<TD>
										<TABLE id="Table3" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 100%; BORDER-BOTTOM: 1px solid"
											cellSpacing="0" cellPadding="0" border="1">
											<TR>
												<TD style="WIDTH: 71px; HEIGHT: 15px">Branch</TD>
												<TD style="WIDTH: 184px; HEIGHT: 15px"><INPUT class="inputtext" id="txtLocation" style="WIDTH: 110px; HEIGHT: 20px" type="text"
														maxLength="6" size="13" name="txtLocation" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchLocations" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchLocations_onclick()"
														type="button" value="..." name="cmdSearchLocations"></TD>
												<TD style="WIDTH: 54px; HEIGHT: 15px">Client ID From&nbsp;
												</TD>
												<TD style="HEIGHT: 15px"><INPUT class="inputText" id="txtFromDPID" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtFromDPID" runat="server">&nbsp; <INPUT class="InputText" id="txtRequesterIdFrom" style="WIDTH: 63px; HEIGHT: 20px" type="text"
														maxLength="8" name="txtRequesterIdFrom" onchange="addZerosToLeft(this);CopyTo(this.value,'txtRequesterIdTo')" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdFromClient_Click();"
														tabIndex="0" name="cmdFromClient" type="button" value="Save">...</BUTTON>&nbsp;<FONT color="red">*</FONT>To
													<INPUT class="inputText" id="txtToDPID" style="WIDTH: 62px; HEIGHT: 20px" readOnly type="text"
														maxLength="8" size="5" name="txtToDPID" runat="server">&nbsp;<INPUT class="InputText" id="txtRequesterIdTo" style="WIDTH: 62px; HEIGHT: 20px" type="text"
														maxLength="8" onchange="addZerosToLeft(this);" size="8" name="txtRequesterIdTo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdToClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdToClient_Click();"
														tabIndex="0" name="cmdToClient" type="button" value="Save">...</BUTTON><FONT color="red">*</FONT></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 71px; HEIGHT: 21px">
													PAN</TD>
												<td style="WIDTH: 184px; HEIGHT: 21px"><INPUT class="InputText" id="txtPan" style="WIDTH: 176px; HEIGHT: 20px" type="text" maxLength="10"
														size="24" name="txtPan" runat="server"></td>
												<TD style="WIDTH: 54px; HEIGHT: 21px">Status&nbsp;</TD>
												<TD style="HEIGHT: 21px" colSpan="4"><SELECT id="lstsStatus" style="WIDTH: 118px" tabIndex="0" name="lstStatus" runat="server">
														<OPTION value="ALL" selected>ALL</OPTION>
														<OPTION value="C">
															Captured</OPTION>
														<OPTION value="R">
															Released</OPTION>
														<OPTION value="Y">With PAN</OPTION>
														<OPTION value="N">Without PAN</OPTION>
													</SELECT><INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="PDF" name="ExportType" runat="server"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 71px; HEIGHT: 21px">From Date</TD>
												<TD style="WIDTH: 184px; HEIGHT: 21px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
														maxLength="10" size="7" value="dd/mm/yyyy" name="txtFromDate" runat="server">&nbsp;To&nbsp;
													<INPUT class="inputtext" id="txtToDate" style="WIDTH: 77px; HEIGHT: 20px" type="text" maxLength="10"
														size="7" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
												<TD style="WIDTH: 54px; HEIGHT: 21px">&nbsp;</TD>
												<TD style="HEIGHT: 21px" colSpan="4"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 71px"></TD>
												<TD align="right" colSpan="4"><INPUT id="hdnLeftMargin" style="WIDTH: 14px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="75" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="2" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="0" name="hdnRightMargin" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnAllowedClientRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="100" name="hdnAllowedClientRange" runat="server"><INPUT id="hdnAllowedDateRange" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
														size="1" value="-1" name="hdnAllowedDateRange" runat="server"> <INPUT id="Hidden1" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														value="view" name="DisplayType" runat="server"><asp:button id="CmdView" accessKey="v" runat="server" CssClass="InputButton" Width="80px" Text="View Report"
														Height="20px"></asp:button>&nbsp;<INPUT class="inputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="F"
														onclick="configOnclick()" type="button" value="Configure" name="cmdConfig">&nbsp;<asp:button id="cmdSearch" accessKey="E" runat="server" CssClass="InputButton" Width="80px"
														Text="Search" Height="20px"></asp:button>&nbsp;</TD>
											</TR>
										</TABLE>
										<table id="Table6" style="WIDTH: 672px; HEIGHT: 128px">
											<TR>
												<TD style="HEIGHT: 4px" colSpan="2">
<asp:button id=cmdFirst accessKey={ designtimesp="10515" runat="server" Width="24px" CssClass="InputButton" Height="18px" Text="<<"></asp:button><asp:button id="CmdPrev" accessKey="<" runat="server" CssClass="Inputbutton" Width="24px" Text="<"
														Height="18px" CausesValidation="False"></asp:button>Page
													<asp:label id="currentpg" runat="server" Width="21px">0</asp:label>&nbsp;of&nbsp;
													<asp:label id="TotalPg" runat="server" Width="23px">0</asp:label>&nbsp;&nbsp;
													<asp:button id="cmdNext" accessKey=">" runat="server" CssClass="Inputbutton" Width="26px" Text=">"
														Height="18px" CausesValidation="False"></asp:button>
<asp:button id=cmdLast accessKey=} designtimesp="10520" runat="server" Width="23px" CssClass="InputButton" Height="18px" Text=">>"></asp:button></TD>
											</TR>
											<TR>
												<TD colSpan="2"><asp:xml id="xmlSlipBookRequisition" runat="server" TransformSource="css/UpdatePanDetails.xslt"></asp:xml></TD>
											</TR>
											<!--
											<TR>
												<TD align="right" colSpan="2"></TD>
											</TR>--></table>
									</TD>
								</TR>
							</TABLE>
						</td>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

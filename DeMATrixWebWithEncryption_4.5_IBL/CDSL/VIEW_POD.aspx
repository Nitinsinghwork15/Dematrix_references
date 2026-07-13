<%@ Page language="c#" Codebehind="VIEW_POD.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.VIEW_POD" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>VIEW_POD</title>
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
		
		function cmdSearch_Click()
		{
			if((document.all("txtDispSrNoFrom").value == "" && document.all("txtDispSrNoTo").value == "") 
				&& (document.all("txtDispDateFrom").value == "dd/mm/yyyy" && document.all("txtDispDateTo").value == "dd/mm/yyyy")
				&& (document.all("txtConsignNoFrom").value == "" && document.all("txtConsignNoTo").value == "")
				&& (document.all("txtDrnFrom").value == "" && document.all("txtDrnTo").value == "")
				)
			{
				alert("Please Select Either Dispatch Sr. No Range OR Dispatch Date Range \nOR Consign No Range OR DRN No Range."); 
				return false;
			}
			if ((document.all("txtDispSrNoFrom").value != "") && (document.all("txtDispSrNoTo").value == "")) {
			    alert("Enter Valid Dispatch Sr. number");
			    return false;
			}
			if ((document.all("txtDrnFrom").value != "") && (document.all("txtDrnTo").value == "")) {
			    alert("Enter Valid DRN number");
			    return false;
			}
			if(document.all("txtDispSrNoFrom").value!="" && document.all("txtDispSrNoTo").value!="")
			{
				if(document.all("txtDispSrNoFrom").value * 1 > document.all("txtDispSrNoTo").value * 1)
					{
						alert("From Dispatch Sr. No should not be greater than To Dispatch Sr. No");	
						return false;
					}	
			}
			
			if(document.all("txtConsignNoFrom").value!="" && document.all("txtConsignNoTo").value!="")
			{
				if(document.all("txtConsignNoFrom").value * 1 > document.all("txtConsignNoTo").value * 1)
					{
						alert("From Consign No should not be greater than To Consign No");	
						return false;
					}	
			}
			
			if(document.all("txtDrnFrom").value!="" && document.all("txtDrnTo").value!="")
			{
				if(document.all("txtDrnFrom").value * 1 > document.all("txtDrnTo").value * 1)
					{
						alert("From Document Reference No should not be greater than To Document Reference No");	
						return false;
					}	
			}
			
			// validate Entry date range
			if((document.all("txtDispDateFrom").value != "dd/mm/yyyy") && (document.all("txtDispDateTo").value == "dd/mm/yyyy"))
			{
				alert("Enter Valid Dispatch Date range.");
				return false;
			}
			if((document.all("txtDispDateFrom").value == "dd/mm/yyyy") && (document.all("txtDispDateTo").value != "dd/mm/yyyy"))
			{
				alert("Enter Valid Dispatch Date range.");
				return false;
			}
			
			if(document.all("txtDispDateFrom").value != "dd/mm/yyyy" && document.all("txtDispDateTo").value  != "dd/mm/yyyy")
			{
				if((isDate(document.all("txtDispDateFrom").value,'dd/mm/yyyy')) && isDate(document.all("txtDispDateTo").value ,'dd/mm/yyyy'))		
				{
					if(!compareDates(document.all("txtDispDateFrom").value,document.all("txtDispDateTo").value ))
					{
						alert("From Dispatch date should not be greater than To Dispatch date");
						return false;
					}
				}
				else
				{
					return false;
				}
			}
			
			return true;
		}
		
		
		
		function GetDispatchDetails(DispatchSrNo)
		{
			var retVal;
			retVal = window.showModalDialog("VIEW_POD_DETAILS.aspx?DispSrNo="+DispatchSrNo,null,"dialogHeight:400px;dialogWidth:800px"); 
		}
	var count=0;
	function autoFillConsignNos(SeedCtrl)
	{
	return;
	// not reuired 
	var SeedCtrlName = SeedCtrl.name;
	var SeedCtrlValue = SeedCtrl.value;
	var CtrlList = document.all(SeedCtrlName);
		if(CtrlList(0) == SeedCtrl)
		{
		if(!confirm("Do you want to fill the remaining values automatically"))
			return;
			for(var i=1;i<CtrlList.length;i++)
			{
				CtrlList(i).value = (SeedCtrlValue * 1)+ (i*1);
				setConsignNo(CtrlList(i).DispSrNo);
			}
		}
	}

function cmdDeleteHeader_onclick()
		{
			var chkcnt=0;
			var chkDisp = document.getElementsByName("chkDeleteHeader");
			for(var i=0;i<chkDisp.length;i++)
			{
				if(chkDisp[i].checked)
					chkcnt = chkcnt + 1;
			}
			if(chkcnt ==0)
			{
				alert("No record(s) selected");
				return false;
			}
			else
				return true;
		}

		function cmdDeleteDtls_onclick()
		{
			var chkcnt=0;
			var chkDisp = document.getElementsByName("chkDeleteDtls");
			for(var i=0;i<chkDisp.length;i++)
			{
				if(chkDisp[i].checked)
					chkcnt = chkcnt + 1;
			}
			if(chkcnt ==0)
			{
				alert("No record(s) selected");
				return false;
			}
			else
				return true;
		}

	function setConsignNo(DispSrNo)
	{
	var ele = document.getElementById(DispSrNo);
	var consignNo = document.getElementById('cnsgn'+DispSrNo).value;
	ele.value=DispSrNo+"$"+consignNo;
	ele.checked=true;
	}
	function cmdSetConsignNo_onclick()
	{
	var eleConsignList = document.getElementsByName("chkConsignNo");
	var chkCount = 0;
	var dtErr="";
	var dtErr1="";
	var dtErr2="";
	  for(var i = 0; i < eleConsignList.length; i++)
      {
		if(eleConsignList[i].checked)
		{
		chkCount=chkCount+ 1;
		var DispSrNo = eleConsignList[i].id;
		setConsignNo(DispSrNo);
		}       
      }  
      if(chkCount == 0)
      {
      alert("Please enter consignment no");
      return false;
      }
      else
      {
      return true;
      }
	}
		
		function addhandlers(f)
		{
      for(var i = 0; i < f.length; i++){
         var e = f[i];      
         
        // Dates      
               if (e.name == "txtDispDateFrom" ||  
				 e.name == "txtDispDateTo") 

			{        
				//old event e.onkeypress = new Function ("eventHandler('DATE')") ;		
				e.onkeydown = new Function("date_onkeydown();");								
			}        
 
			else if (e.name == "txtSearchLocationId" ||
				 e.name == "txtConsignNoFrom" ||
				 e.name == "txtConsignNoTo" ||
				 e.name == "txtCourierCode")
			{        
				e.onkeypress = new Function ("eventHandler('STRING1')") ;	
			} 
		 else if (e.name == "txtDispSrNoFrom" ||
		 e.name == "txtDispSrNoTo" )
			{        
				e.onkeypress = new Function ("eventHandler('NUMBER')") ;	
			}    
		}  
		 return true ;
	}
	
		function body_onload()
		{
			try{InitializeMenuArea()} catch(e){}
			var businessdate = window.parent.frames("Header").document.all('lblCDSLBusinessDate').innerText;
			if(document.all("txtDispDateFrom").value=="dd/mm/yyyy")
				document.all("txtDispDateFrom").value = businessdate;
			if(document.all("txtDispDateTo").value=="dd/mm/yyyy")
				document.all("txtDispDateTo").value = businessdate;
		}
		
		function cmdSearchCourier_onclick()
		{
		
		var retVal;
		retVal = window.showModalDialog("../core/frameCourierMasterHelpList.htm"); 
		if(retVal == null)
			return;
		document.all("txtCourierCode").value=retVal.CourierCode;
		document.all("txtCourierName").value=retVal.CourierName;
		}
		function getCourierDetails(courierCode)
		{
			//alert(courierCode);
			if(courierCode=="")
			{
				document.all("txtCourierName").value="";
				return true;
			}
			var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")	
			var sURL = "../core/CourierMasterHelpList.aspx?MODE=GET&CourierCode="+courierCode;  
			objHTTP.Open('POST',sURL,false)
			objHTTP.Send()
			var szReply = objHTTP.ResponseText;		
			//alert(szReply);
			if (objHTTP.status != 200)
			{
				szReply = "";
				alert("Error in Processing Request. Status Code " + objHTTP.status);
				return false;
			}

			var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
			if (!objXmlDom.loadXML(szReply))
			{
				var sErr = "Response String is not valid" ;
				alert(sErr);		
				return false;
			}

			
			var nodes1=objXmlDom.getElementsByTagName("RES/Courier/Courier_Name");
			var nodes2=objXmlDom.getElementsByTagName("RES/Courier/PIN");
			var nodes4=objXmlDom.getElementsByTagName("RES/Courier/Courier_Code");
			
			if(nodes4.item(0).childNodes.item(0).text=="No Records Found")
			{
				alert("Invalid Courier ID");
				return false;
			}
			document.all("txtCourierName").value=nodes1.item(0).childNodes.item(0).text;
			return true;
		}

		</script>
	</HEAD>
	<body language="javascript" onload="addhandlers(document.all);body_onload();">
		<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
			<form id="VIEW_POD" method="post" runat="server">
				<TABLE id="pnlMain" cellSpacing="0" cellPadding="0" width="100%" border="0">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="328px" CssClass="pagetitle"> DTS View</asp:label>
							<INPUT id="hdnFrmSubOnload" style="WIDTH: 28px; HEIGHT: 19px" type="hidden" size="1" value="true"
								name="hdnFrmSubOnload" runat="server"></B></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" ForeColor="Red"></asp:label></TD>
					</TR>
					<TR vAlign="top" id="pnlSearch">
						<TD>
							<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
								cellSpacing="0" cellPadding="0" width="100%" border="0">
								<TBODY>
									<TR>
										<TD>Document Type</TD>
										<TD><SELECT id="lstDocumentType" style="WIDTH: 300px" name="lstDocumentType" runat="server"></SELECT></TD>
										<TD>Disp Sr. No From</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" name="txtDispSrNoFrom" runat="server"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispSrNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" name="txtDispSrNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Dispatch Mode</TD>
										<TD><SELECT id="lstDispatchMode" style="WIDTH: 167px" name="Select1" runat="server"></SELECT></TD>
										<TD>Disp Entry On From</TD>
										<TD><INPUT class="InputText" id="txtDispDateFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server" onkeydown="date_onkeydown();"></TD>
										<TD>To</TD>
										<TD><INPUT class="InputText" id="txtDispDateTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="10" value="dd/mm/yyyy" name="txtDispDateTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Status</TD>
										<TD><asp:dropdownlist id="lstStatus" runat="server" Width="111px">
												<asp:ListItem Value="All">All</asp:ListItem>
												<asp:ListItem Value="Confirmed">Confirmed</asp:ListItem>
												<asp:ListItem Value="Pending">Pending</asp:ListItem>
											</asp:dropdownlist></TD>
										<TD>Consign No From</TD>
										<TD><INPUT class="InputText" id="txtConsignNoFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtConsignNoFrom" runat="server"></TD>
										<TD>To&nbsp;</TD>
										<TD><INPUT class="InputText" id="txtConsignNoTo" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtConsignNoTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Courier Code</TD>
										<TD><INPUT class="InputText" id="txtCourierCode" onblur="return getCourierDetails(document.all('txtCourierCode').value);"
												style="WIDTH: 36px; HEIGHT: 20px" type="text" maxLength="6" name="txtCourierCode" runat="server"
												size="1"> <INPUT class="InputText" id="txtCourierName" style="WIDTH: 151px; HEIGHT: 20px" type="text"
												maxLength="10" size="19" name="Text1" runat="server">&nbsp; <INPUT class="InputButton" id="cmdSearchCourier" onclick="cmdSearchCourier_onclick();"
												type="button" value="..." name="cmdSearchFormatIds"></TD>
										<TD>Document Reference No From</TD>
										<TD>
											<INPUT class="InputText" id="txtDrnFrom" style="WIDTH: 95px; HEIGHT: 20px" type="text"
												maxLength="20" name="txtDrnFrom" runat="server"></TD>
										<TD>To</TD>
										<TD align="left">
											<INPUT class="InputText" id="txtDrnTo" style="WIDTH: 95px; HEIGHT: 20px" type="text" maxLength="20"
												name="txtDrnTo" runat="server"></TD>
									</TR>
									<TR>
										<TD>Dispatch To</TD>
										<TD colSpan="3"><INPUT class="InputText" id="txtDispatchTo" style="WIDTH: 408px; HEIGHT: 20px" type="text"
												maxLength="500" size="62" name="Text1" runat="server"></TD>
										<TD></TD>
										<TD align="left"></TD>
									</TR>
									<TR>
										<TD></TD>
						</TD>
						<TD></TD>
						<TD></TD>
						&nbsp;</TD>
						<TD></TD>
						<TD></TD>
						<TD align="right"><INPUT class="InputButton" id="cmdSearch" style="WIDTH: 80px; HEIGHT: 20px" type="submit"
								value="Search" name="cmdSearch" onclick="return cmdSearch_Click()" runat="server" accessKey="e"></TD>
					</TR>
				</TABLE>
				</TD></TR>
				<TR>
					<TD>
						<TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid"
							cellSpacing="0" cellPadding="0" width="100%" border="0">
							<TR style="DISPLAY: none">
								<TD style="HEIGHT: 12px"></TD>
							</TR>
							<TR id="pnlDispatchHeader" runat="server">
								<TD>
									<TABLE id="Table4" cellSpacing="0" cellPadding="0" width="100%" border="0">
										<TR>
											<TD>
												<asp:button id="cmdFirst" accessKey="{" designtimesp="18766" runat="server" CssClass="InputButton"
													Width="20px" Height="20px" Text="<<"></asp:button>
												<asp:button id="cmdPrev" runat="server" Width="20px" CssClass="InputButton" Text="<" Height="20px"
													accessKey="<"></asp:button>&nbsp;Page&nbsp;
												<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
												of&nbsp;
												<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label>&nbsp;&nbsp;
												<asp:button id="cmdNext" runat="server" Width="20px" CssClass="InputButton" Text=">" Height="20px"
													accessKey=">"></asp:button>
												<asp:button id="cmdLast" accessKey="}" designtimesp="18771" runat="server" CssClass="InputButton"
													Width="20px" Height="20px" Text=">>"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp; <INPUT id="hdnDispSrNo" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" size="1" name="hdnDispSrNo"
													runat="server">&nbsp;<INPUT id="hdnDispatchType" style="WIDTH: 26px; HEIGHT: 19px" type="hidden" size="1" name="hdnDispatchType"
													runat="server"></TD>
										</TR>
										<TR>
											<TD><asp:xml id="XmlPOD" runat="server" TransformSource="css/VIEW_DTS_header.xslt"></asp:xml></TD>
										</TR>
										<TR>
											<TD align="right">
												<INPUT class="InputButton" id="cmdSetConsignNo" style="WIDTH: 90px; HEIGHT: 20px" onclick="return cmdSetConsignNo_onclick();"
													type="submit" value="Set Consign" name="cmdConfirm" runat="server"></TD>
										</TR>
									</TABLE>
								</TD>
							</TR>
							<TR id="pnlDispatchDetails" style="DISPLAY:none" runat="server">
								<TD>
									<TABLE id="Table3" cellSpacing="1" cellPadding="1" width="100%" border="1">
										<TR>
											<TD style="BACKGROUND-COLOR: silver">
												<asp:button id="cmdFirst2" runat="server" Width="20px" CssClass="InputButton" Text="<<" Height="20px"></asp:button>
												<asp:button id="cmdPrev2" runat="server" Width="20px" CssClass="InputButton" Text="<" Height="20px"></asp:button>&nbsp;Page&nbsp;
												<asp:label id="currentpg2" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
												of&nbsp;
												<asp:label id="TotalPg2" runat="server" Width="19px">1</asp:label>&nbsp;
												<asp:button id="cmdNext2" runat="server" Width="20px" CssClass="InputButton" Text=">" Height="20px"></asp:button>
												<asp:button id="cmdLast2" runat="server" Width="20px" CssClass="InputButton" Text=">>" Height="20px"></asp:button></TD>
										</TR>
										<TR>
											<TD>
												<asp:Xml id="xmlDispatchDetails" runat="server" TransformSource="css/VIEW_DTS_detail.xslt"></asp:Xml></TD>
										</TR>
										<TR>
											<TD align="right" style="BACKGROUND-COLOR: silver">
												<INPUT class="InputButton" id="Submit1" style="WIDTH: 80px; HEIGHT: 20px" accessKey="b"
													type="submit" value="Back" name="cmdSearch" runat="server">&nbsp; <INPUT class="InputButton" id="cmdDeleteDtls" style="WIDTH: 80px; HEIGHT: 20px" accessKey="d"
													onclick="return cmdDeleteDtls_onclick();" type="submit" value="Delete" name="cmdDeleteDtls" runat="server"></TD>
										</TR>
									</TABLE>
								</TD>
							</TR>
						</TABLE>
					</TD>
				</TR>
				</TBODY></TABLE></form>
		</DIV>
	</body>
</HTML>

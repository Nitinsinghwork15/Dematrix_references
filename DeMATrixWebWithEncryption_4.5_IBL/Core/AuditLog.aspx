<%@ Page language="c#" Codebehind="AuditLog.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.AuditLog" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>AudiLog</title>
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<script>
		var depost=""
		function cmd_configuration()
		{
			
			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType="PDF";
			//depost="../NSDL/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px";
			var oReturnValue= window.showModalDialog(depost,oArgType,"dialogWidth:400px;dialogHeight:300px");
			if(oReturnValue!=null)
			{
			document.all("hdnExportType").value= oReturnValue.ExportType;
			document.all("hdnDisplayType").value= oReturnValue.Download;
			}
		return false;
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++){
				var e = f[i];      
		         
				if (e.name == "txtDateOccuredBefore" ||
							e.name == "txtDateCoccuredAfter")
				{   
				
					e.onkeydown = new Function("date_onkeydown();");			
				}         
					
				}      
		return true ;
		}
		function cmdToggleFilter_Onclick(flag)
		{
			document.all("hdnFilterFlag").value = flag
			
				if(flag == "-")
				{
					document.all("Table1").style.display="none"
					document.all("cmdToggleFilter").value = "+";
					document.all("xmldiv").style.height="340"
				}
				else
				{
					document.all("Table1").style.display="inline"
					document.all("cmdToggleFilter").value = "-";
					document.all("xmldiv").style.height="250"
				}
			}

			function cmdSearchUsers_onclick()
			{
				var sUserId;
				sUserId = "";//document.all("hdnUserId").value;
				var retVal;
				retVal = window.showModalDialog("../Core/frameUserList.htm"); 
				
				if(retVal == null)
					return;
				
				document.all("txtSearchUserName").value=retVal.UserId;
			}

		function loadjscssfile(filename, filetype)
		{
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
		function load_CSS()
		{
		if(document.all("hdnMenu").value == "NSDL")
		{
			loadjscssfile("../NSDL/css/eDPBOSS.css", "css") ;
			loadjscssfile("../NSDL/css/tabsheet.css", "css") ;
			loadjscssfile("../NSDL/css/menu.css", "css") ;
			depost="../NSDL/RPT_ExportType.aspx";
		}
		else if(document.all("hdnMenu").value == "CDSL")
		{
			loadjscssfile("../CDSL/css/eDPBOSS.css", "css");
			loadjscssfile("../CDSL/css/tabsheet.css", "css") ;
			loadjscssfile("../CDSL/css/menu.css", "css") ;
			 depost="../CDSL/RPT_ExportType.aspx";
		}
		else
		{
			loadjscssfile("../Core/css/eDPBOSS.css", "css") ;
			loadjscssfile("../Core/css/menu.css", "css") ;
			depost="../NSDL/RPT_ExportType.aspx";
			if(document.all("lblTitle").innerText =="Audit Log View")
			{
				document.all("xmldiv").style.backgroundColor="#AABBCC";
			}
		 
		}
		}
		function submitMe()
		{
				
			var retVal = false;
			var sLogAfterDate = document.all("txtDateCoccuredAfter").value;
			var sLogUptoDate = document.all("txtDateOccuredBefore").value;			
			
			if(sLogAfterDate != "dd/mm/yyyy")
			{
				retVal = isDate(sLogAfterDate,"dd/MM/yyyy") ;
				if(!retVal) 
				{
					alert("Enter valid Log After date range")
					return false;
				}
			}
			if(sLogUptoDate != "dd/mm/yyyy")
			{
				retVal = isDate(sLogUptoDate,"dd/MM/yyyy") ;
				if(!retVal) 
				{
					alert("Enter valid Log Upto date range")
					return false;
				}
			}	
			if(sLogAfterDate != "dd/mm/yyyy" && sLogUptoDate != "dd/mm/yyyy")
			{
				
					var	retValCompare = compareDates(sLogAfterDate,sLogUptoDate);
					if(!retValCompare)
					{
					alert("Error,LogAfter  Date is greater than LogUpto.");
					return(retValCompare);
					}			
				
			}	
			if(document.all("optInsert").checked==false && document.all("optUpdate").checked==false && document.all("optDelete").checked==false )	
			{
				alert("Please select atleast one event");
				return false;
			}				
			
			return true;
		}
		
	function Get_DP_DetailsForReport(DpName)
	{
		var str="Search";
		var Address=new Object;
		var objHTTP = new ActiveXObject("Microsoft.XMLHTTP")
		var sURL="";
		
		if(DpName=="NSDL")
			sURL = "../NSDL/FRM_DescriptionByCode.aspx?MODE=DPInfo";  
		if(DpName=="CDSL")
			sURL = "../CDSL/FRM_DescriptionByCode.aspx?MODE=DPInfo"; 
		else
			sURL = "../NSDL/FRM_DescriptionByCode.aspx?MODE=DPInfo"; 
			
		objHTTP.Open('POST',sURL,false)
		objHTTP.Send()
		var szReply = objHTTP.ResponseText;		
		//alert(szReply);
		if (objHTTP.status != 200)
		{
			//failure
			szReply = "";
			alert("Error in Processing Request. Status Code " + objHTTP.status);
			return null;
		}
		var objXmlDom = new ActiveXObject("Microsoft.XMLDOM");
		//Replacing special characters
		for (var i = 0; i < szReply.length; i++)
				if(szReply.indexOf("&") != -1)
					szReply=szReply.replace("&","amp;")
					
		if (!objXmlDom.loadXML(szReply))
		{
			var sErr = "Response String is not valid" ;
			alert(sErr);		
			return null;
		}
		var nodeFHolder = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0");
		if(nodeFHolder.item(0).text=="No Records Found")
		{ 
			alert("No Records Found");
			return null;
		}
			
		address0 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS0").item(0).text;
		address1 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS1").item(0).text;
		address2 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS2").item(0).text;
		address3 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS3").item(0).text;
		address4 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS4").item(0).text;
		address5 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS5").item(0).text;
		address6 = objXmlDom.getElementsByTagName("ADDRESS/ADDRESS6").item(0).text;
		//alert(address0);
		return true;
	}
		function cmdView_onclick()
		{
		
			if(submitMe()!=true)
			{

			return false;
			}
			else
			{
			
				var db_Name;
				if(hdnConnectionMode.value=="NSDL")
				{
					Get_DP_DetailsForReport("NSDL");	
				}
				else if(hdnConnectionMode.value=="CDSL")
				{
					Get_DP_DetailsForReport("CDSL");	
				}
				else	
				{	Get_DP_DetailsForReport("NSDL");	
				}
				
				db_Name=hdnDatabaseName.value
				
				//if(Get_DP_DetailsForReport()!=true)
				//{
					//return false;
				//}
			
				//var address0="";
				//var address1="";
				//var address2="";
				//var address3="";
				//var address4="";
				//var address5="";
				
				
				var ExpType="";
				var Display="";
				ExpType=document.all("hdnExportType").value;
				Display=document.all("hdnDisplayType").value;
				
				var MISFlag="";
				var RPTName="";			
				var xml1="";
				var Table="";
				var Column="";
				var WorkStation="";
				var Application="";	
				var EventInsert="";
				var EventUpdate="";
				var EventDelete="";
				var User="";	
				var dtOccuredAfter = "Null";	
				var dtOccuredBefore = "Null" ;
				if(document.all("txtDateCoccuredAfter").value=="dd/mm/yyyy")
				{
					dtOccuredAfter= "Null";
				}
				else
				{
					dtOccuredAfter = document.all("txtDateCoccuredAfter").value;
				}
				if(document.all("txtDateOccuredBefore").value=="dd/mm/yyyy")
				{
					dtOccuredBefore= "Null";
				}
				else
				{
					dtOccuredBefore = document.all("txtDateOccuredBefore").value;
				}
				
					
				if(document.all("txtSearchUserName").value=="")
				{
					User= "Null";
				}
				else
				{
					User = document.all("txtSearchUserName").value;
				}
				if(document.all("lstTable").value=="All")
				{
			
					Table="Null";
				}
				else
				{
				
					Table = document.all("lstTable").value; 
				}
				
				if(document.all("lstColumn").value=="ALL")
				{
				
					Column="Null";
				}
				else
				{
			
					Column = document.all("lstColumn").value; 
				}
				
				if(document.all("lstWorkstation").value=="All")
				{
				
					WorkStation="Null";
				}
				else
				{
				
					WorkStation = document.all("lstWorkstation").value; 
				}
				
				if(document.all("lstApplication").value=="All")
				{
			
					Application="Null";
				}
				else
				{
			
					Application = document.all("lstApplication").value;
				}			
				if(document.all("optInsert").checked==true)
					EventInsert = document.all("optInsert").value;
				else
					EventInsert = "Null";
				if(document.all("optUpdate").checked==true)		
					EventUpdate = document.all("optUpdate").value;
				else
					EventUpdate="Null";
				if(document.all("optDelete").checked==true)		
					EventDelete = document.all("optDelete").value; 	
				else
					EventDelete="Null";	
								
				RPTName="RPT_AuditDetails.rpt";			
				Display=document.all("hdnDisplayType").value;
				
				//---------------------------------------------------------------------------------------//		
				xml1 += "<REQUEST>";
				xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
				xml1 +=ExpType;
				xml1 +="\" RPTNAME=\"";
				xml1 +=RPTName;
				xml1 +="\">";
				xml1 += "<PARAMETERS>";
				xml1 += "<PARAM NAME=\"@TableName\" VALUE=\"" +Table+ "\" TYPE=\"STRING\" SIZE=\"250\" />";
				xml1 += "<PARAM NAME=\"@ColumnName\" VALUE=\"" +Column+ "\" TYPE=\"STRING\" SIZE=\"250\" />";
				xml1 += "<PARAM NAME=\"@UserName\" VALUE=\"" +User+ "\" TYPE=\"STRING\" SIZE=\"250\" />";
				xml1 += "<PARAM NAME=\"@AppName\" VALUE=\"" +Application+ "\" TYPE=\"STRING\" SIZE=\"250\" />";
				xml1 += "<PARAM NAME=\"@HostName\" VALUE=\"" +WorkStation+ "\" TYPE=\"STRING\" SIZE=\"250\" />";
				xml1 += "<PARAM NAME=\"@bInsert\" VALUE=\"" +EventInsert+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@bUpdate\" VALUE=\"" +EventUpdate+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@bDelete\" VALUE=\"" +EventDelete+ "\" TYPE=\"STRING\" SIZE=\"1\" />";
				xml1 += "<PARAM NAME=\"@dtOccuredAfter\" VALUE=\"" +dtOccuredAfter+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"8\" />";
				xml1 += "<PARAM NAME=\"@dtOccuredBefore\" VALUE=\"" +dtOccuredBefore+ "\" TYPE=\"DATETIMECHAR\" SIZE=\"8\" />";
				
				xml1 += "</PARAMETERS>";
				xml1 += "<FORMULAFIELDS>";
				xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
				xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
				xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
				xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address4+"\" />";
				xml1 += "<FRMFLD NAME=\"a4\" VALUE=\""+address5+"\" />";
				xml1 += "<FRMFLD NAME=\"b_Date\" VALUE=\""+address6+"\" />";
				xml1 += "<FRMFLD NAME=\"db_Name\" VALUE=\""+db_Name+"\" />";
				xml1 += "</FORMULAFIELDS>";
				xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
				xml1 += "</REPORT>";
				xml1 += "</REQUEST>";	
				
				document.all("Rptxml").value = escape(xml1);
				
				return true;
			}	
		}
		
		
		</script>
	</HEAD>
	<body onload="InitializeMenuArea();addhandlers(document.all); load_CSS()">
		<DIV style="Z-INDEX: 1; LEFT: 35px; VISIBILITY: visible; WIDTH: 90%; POSITION: absolute; TOP: 5px">
			<form id="AudiLog" method="post" runat="server">
				<table width="100%">
					<tr>
						<td>
							<asp:Label id="lblTitle" runat="server" CssClass="pagetitle">Audit Log View</asp:Label>&nbsp;
						</td>
					</tr>
					<tr>
						<td>
							<asp:label id="lblMessage" runat="server" Width="107px"></asp:label><INPUT id="hdnLastPage" style="WIDTH: 76px; HEIGHT: 19px" type="hidden" size="7" name="hdnLastPage"
								runat="server"> <INPUT id="hdnMenu" style="WIDTH: 41px; HEIGHT: 19px" type="hidden" name="hdnMenu" runat="server">
							<INPUT id="RptXml" style="WIDTH: 76px; HEIGHT: 19px" type="hidden" size="7" name="RptXml"
								runat="server"> <INPUT id="hdnExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="PDF" name="ExportType" runat="server"><INPUT id="hdnDisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" value="Y" name="DisplayType" runat="server">
						</td>
					</tr>
				</table>
				<table width="100%" border="1">
					<tr>
						<td>Table</td>
						<td><asp:dropdownlist id="lstTable" runat="server" Width="200px" Height="20px" AutoPostBack="True">
								<asp:ListItem Value="All">All</asp:ListItem>
							</asp:dropdownlist></td>
						<td>Work Station</td>
						<td><SELECT id="lstWorkstation" style="WIDTH: 151px; HEIGHT: 20px" name="Select1" runat="server">
								<option value="All" selected>All</option>
							</SELECT></td>
						<td>&nbsp;Log After</td>
						<td>
							<INPUT class="InputText" id="txtDateCoccuredAfter" onkeydown="date_onkeydown();" style="WIDTH: 96px; HEIGHT: 20px"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></td>
					</tr>
					<tr>
						<td>Column</td>
						<td><asp:dropdownlist id="lstColumn" runat="server" Width="200px" Height="20px">
								<asp:ListItem Value="All">All</asp:ListItem>
							</asp:dropdownlist></td>
						<td>Applications</td>
						<td><SELECT id="lstApplication" style="WIDTH: 151px; HEIGHT: 20px" name="Select1" runat="server"><OPTION selected>All</OPTION>
							</SELECT></td>
						<td>&nbsp;Log Upto</td>
						<td>
							<INPUT class="InputText" id="txtDateOccuredBefore" onkeydown="date_onkeydown();" style="WIDTH: 96px; HEIGHT: 20px"
								type="text" maxLength="10" size="10" value="dd/mm/yyyy" name="txtDispDateFrom" runat="server"></td>
					</tr>
					<tr>
						<td style="HEIGHT: 16px">User Name</td>
						<td style="HEIGHT: 16px"><INPUT class="inputText" id="txtSearchUserName" style="WIDTH: 86px; HEIGHT: 20px" type="text"
								maxLength="20" size="9" name="txtAddGroupName" runat="server">&nbsp;<BUTTON class="InputButton" id="txtSearchUser" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchUsers_onclick();"
								name="cmdSaveBtn" type="button" runat="server">...</BUTTON></td>
						<td style="HEIGHT: 16px">Events</td>
						<td style="HEIGHT: 16px" colSpan="2"><INPUT id="optInsert" type="checkbox" CHECKED value="I" runat="server">&nbsp;Insert
							<INPUT id="optUpdate" type="checkbox" CHECKED value="U" runat="server">&nbsp;Update
							<INPUT id="optDelete" type="checkbox" CHECKED value="D" runat="server">&nbsp;Delete</td>
						<td style="HEIGHT: 16px" align="right">
							<INPUT class="InputButton" id="cmdSearch" onclick="return submitMe();" accesskey="e" style="WIDTH: 90px; HEIGHT: 20px"
								type="submit" align="right" value="Search" name="cmdSearch" runat="server"> <INPUT class="InputButton" id="cmdViewReport" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
								onclick="return cmdView_onclick();" align="right" value="View Report" name="cmdViewReport" runat="server" accessKey="v">
							<INPUT class="InputButton" id="cmdConfiguration" style="WIDTH: 90px; HEIGHT: 20px" type="submit"
								align="right" value="Configuration" onclick="return cmd_configuration();" name="cmdConfiguration"
								runat="server" accessKey="f">
						</td>
					</tr>
				</table>
				<table id="pnlView" runat="server" width="100%">
					<tr>
						<td>
							&nbsp;
							<asp:button id="cmdFirst" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text="<<"></asp:button>
							<asp:button id="cmdPrev" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text="<"></asp:button>&nbsp;Page&nbsp;
							<asp:label id="currentpg" runat="server" Width="16px">1</asp:label>&nbsp;&nbsp; 
							of&nbsp;
							<asp:label id="TotalPg" runat="server" Width="19px">1</asp:label><asp:button id="cmdNext" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text=">"></asp:button>
							<asp:button id="cmdLast" runat="server" Width="20px" Height="20px" CssClass="inputbutton" Text=">>"></asp:button><INPUT id="hdnCurrentpg" style="WIDTH: 41px; HEIGHT: 19px" type="hidden" size="1" value="1"
								name="Hidden1" runat="server">
							<asp:label id="lblTotalRecords" runat="server"></asp:label><asp:label id="lblPage" runat="server"></asp:label>
						</td>
					</tr>
					<tr>
						<td>
							<div id="xmldiv" style="OVERFLOW:none; WIDTH: 100%; HEIGHT: auto" align="left"><asp:xml id="XmlAuditLogs" runat="server" TransformSource="css/AuditLog.xslt"></asp:xml></div>
						</td>
					</tr>
				</table>
			</form>
		</DIV>
		<INPUT id="hdnDatabaseName" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" size="10" name="hdnDatabaseName"
			runat="server"> <INPUT id="hdnConnectionMode" style="WIDTH: 16px; HEIGHT: 19px" type="hidden" name="hdnConnectionMode"
			runat="server" size="10">
	</body>
</HTML>

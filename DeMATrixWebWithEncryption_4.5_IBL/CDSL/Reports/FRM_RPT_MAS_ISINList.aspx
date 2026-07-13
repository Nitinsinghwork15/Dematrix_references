<%@ Page language="c#" Codebehind="FRM_RPT_MAS_ISINList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.Reports.FRM_RPT_MAS_ISINList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>FRM_RPT_MAS_ISINList</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="../css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="../css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../../core/scripts/util.js"></SCRIPT>
		<script language="javascript">
	function cmdAddOnClick()
		{
		
			var txtCopyClients ;
			txtSingleISIN = document.getElementById("txtISIN").value;
			var lstISINs = document.all("lstISINs");
			
			var newoption; 
			
			if (txtSingleISIN.length != 12)  
				{
					alert("Invalid ISIN.");
					document.all("txtISIN").focus();
					return;
				}
				
			var bISINExists;
					for(var i = lstISINs.length-1; i >= 0 ;--i)
					{
						if(lstISINs[i].text == txtSingleISIN)
						{
							bISINExists = true;						
						}				
					}
					if(lstISINs.length>=10)
					{
						alert("Only 10 ISIN is allowed to add")
						return;
					}
					if(!bISINExists)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = txtSingleISIN;			
						lstISINs.add(newoption);
						document.all("txtISIN").value="";		
					}
					else
					{
						alert("This ISIN is already exist in list")
					}
		}
		function loadISINListOnAutoPostBack()
		{
			if(document.all("optISINSelected").checked==true)
			{
				if(document.all("hdnISINList").value!="")
				{	
					var lstISINs = document.all("lstISINs");
					var ISINs=document.all("hdnISINList").value;
					var ArrISIN=ISINs.split(',');
					for(var i = 0; i<ArrISIN.length ;i++)
					{
						newoption = document.createElement("OPTION");			
						newoption.text = ArrISIN[i];			
						lstISINs.add(newoption);
						document.all("txtISIN").value="";	
					}
				}
			}
			else
			{
				document.all("hdnISINList").value="";
			}
		}
		function cmdRemoveOnClick()
		{
				var lstISINs = document.all("lstISINs");			
				for(var i = lstISINs.length-1; i >= 0 ;--i)
				{			
					if(lstISINs[i].selected == true )
					{
						lstISINs.remove(i);				
					}							
				}		
		}
		
		function cmdRemoveAllOnClick()
		{
			document.all("lstISINs").innerHTML="";
		}
	function EnableDisable()
	{ 
		if(document.all("optAllISINs").checked==true)
		{
		document.all("txtISIN").disabled=true;
		document.all("cmdSearchISIN").disabled=true;
		document.all("btnAdd").disabled=true;
		document.all("lstISINs").disabled=true;
		document.all("btnRemove").disabled=true;
		document.all("btnRemoveAll").disabled=true;
		document.all("txtISIN").value="";
		document.all("lstISINs").innerHTML="";
		document.all("hdnISINList").value="";
		}
		else
		{
		document.all("txtISIN").disabled=false;
		document.all("cmdSearchISIN").disabled=false;
		document.all("btnAdd").disabled=false;
		document.all("lstISINs").disabled=false;
		document.all("btnRemove").disabled=false;
		document.all("btnRemoveAll").disabled=false;
		}
		 
	}		
	function cmdClear_onClick()
	{
		document.all("txtISIN").value="";
		document.all("txtISINShortName").value=""; 
		document.all("cmbSecStatus").selectedIndex=0
		document.all("cmbSecType").selectedIndex = 0 
		document.all("txtToDate").value="dd/mm/yyyy";
		document.all("txtFromDate").value="dd/mm/yyyy";
		document.all("lstISINs").innerHTML="";
	}	
		
	function cmdSearchISIN_Onclick()
	{
		var retVal; 
		retVal = window.showModalDialog("../FrameISINHelpList.htm"); 
		if (retVal != null)
		{

			document.all("txtISIN").value=retVal.Isin;
			//document.all("txtISINShortName").value = retVal.IsinShortName;
		}
		return;
	}
	function configOnclick() 
		{
				var oArg = new Object();		
			// default values  								
				oArg.topMargin   = document.all("hdnTopMargin").value ;
				oArg.leftMargin  = document.all("hdnLeftMargin").value  ;
				oArg.colPerLine  = document.all("hdnCharsPerRow").value ;
				oArg.linesPerPage= document.all("hdnLinesPerPage").value  ;																												
				oArg.bottomMargin = document.all("hdnBottomMargin").value ;				
				oArg.RightMargin = document.all("hdnRightMargin").value ;
				oArg.formFeed = document.all("hdnFormFeed").value  ;								
				oArg.printedStationary = document.all("hdnPrintedStny").value ;						

			  //max value 
			    
				oArg.colPerLineMax = 90; 
				oArg.linesPerPageMax = 75;				
				oArg.topMarginMax  = 15;			
				
				oArg.leftMarginMax = 15;													
				oArg.bottomMarginMax = 11 ;
				oArg.RightMarginMax = 15;
			
			 //min value 
				oArg.colPerLineMin = 80; 
				oArg.linesPerPageMin = 50;				
				oArg.topMarginMin  = 0;					 
			     //new 
				oArg.leftMarginMin = 0;													
				oArg.bottomMarginMin= 0 ;
				oArg.RightMarginMin = 0;	
							
				var oRetValue = window.showModalDialog("../../core/POP_RPT_Config.aspx",oArg,"dialogWidth:400px;dialogHeight:300px");		  								
				SetReportConfig(oRetValue);
				document.all("DisplayType").value=oRetValue.DisplayType;	
		}	
		
function submitMe()
			{ 
			var sErrors = "";
			var sFromDate = document.all("txtFromDate").value;
			var sToDate = document.all("txtToDate").value;

			if (((sFromDate != "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy")) ||  ((sFromDate == "dd/mm/yyyy") && (sToDate != "dd/mm/yyyy")))
			{
				sErrors+="Enter valid Date range"+"\n";
			}
			if((sFromDate != "dd/mm/yyyy") && (sToDate !="dd/mm/yyyy"))
			{
				if(isDate(sFromDate,"dd/mm/yyyy") && isDate(sToDate,"dd/mm/yyyy"))
				{
					var retValCompare = compareDates(sFromDate,sToDate);
					if(!retValCompare)
					{
					sErrors+="From Date is greater than To Date."+"\n";
					}
				}
				else
				{
					sErrors+="Invalid Date";
					return false;
				}
			}
			if((sFromDate != "dd/mm/yyyy") && (sToDate !="dd/mm/yyyy"))
			{
				if((sFromDate!=sToDate)&& document.all("optAllISINs").checked==true)
				{
					sErrors+="Please enter same valuation from and to date, if all ISIN is selected.";
				}
			}
			if((sFromDate == "dd/mm/yyyy") && (sToDate == "dd/mm/yyyy") && (document.all("optAllISINs").checked))
			{
			 sErrors+="Please enter valuation date range.";
			}
			var sISINList="";
			if(document.all("optISINSelected").checked)
			{
				for(var j=0; j<document.all("lstISINs").length; j++)
				{
					sISINList +=document.all("lstISINs")(j).text+",";
									
				}
				
				if(sISINList == "")
				{
					sErrors = sErrors +"Enter Selective ISINs.\n";
					document.all("hdnISINList").value="";
				}
				else
				{
					
					sISINList=sISINList.substring(0,sISINList.length -1);
					document.all("hdnISINList").value=sISINList;
				}
			}
				
			if(sErrors=="")
			{
				return true;
			}
			else
			{
				alert(sErrors);
				return false;
			}
		}

function addhandlers(f)
{
      for(var i = 0; i < f.length; i++)
      {
         var e = f[i];      
         
        // Dates       
           
        if (e.name == "txtFromDate" || e.name == "txtToDate")
			{        
				e.onkeydown = new Function("date_onkeydown();");								
			}        
		}  
		 return true ;
}

		</script>
	</HEAD>
	<body onload="addhandlers(document.all);EnableDisable();loadISINListOnAutoPostBack();">
		<form id="FRM_RPT_MAS_ISINList" method="post" runat="server">
			<table>
				<TR>
					<TD colSpan="6"><asp:label id="lblTitle" runat="server" CssClass="pagetitle" BackColor="Transparent">ISIN List Report</asp:label><INPUT id="hdnSessionUserId" style="WIDTH: 16px" type="hidden" size="1" name="hdnSessionUserId"
							runat="server"></TD>
				</TR>
				<TR>
					<TD colSpan="6"><asp:label id="lblMessage" runat="server" CssClass="LabelError" Width="131px"></asp:label></TD>
				</TR>
			</table>
			<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; Z-INDEX: 101; VISIBILITY: visible; BORDER-LEFT: 1px solid; BORDER-BOTTOM: 1px solid; POSITION: absolute"
				cellSpacing="0" cellPadding="1">
				<TR>
					<TD style="WIDTH: 121px">ISIN List</TD>
					<TD><INPUT id="optAllISINs" onclick="EnableDisable();" type="radio" CHECKED value="optAllISINs"
							name="optISINs" runat="server">All&nbsp;&nbsp;<INPUT id="optISINSelected" onclick="EnableDisable();" type="radio" value="optISINSelected"
							name="optISINs" runat="server"> Selected
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 121px"></TD>
					<TD><INPUT class="inputtext" id="txtISIN" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="12"
							size="9" name="txtISIN" runat="server">&nbsp;<INPUT class="inputbutton" id="cmdSearchISIN" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchISIN_Onclick()"
							type="button" value="..." name="cmdSearchISIN" runat="server">&nbsp;<INPUT class="InputButton" id="btnAdd" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdAddOnClick();"
							type="button" value="Add" name="btnAdd">&nbsp;&nbsp;
					</TD>
					</SELECT></TR>
				<TR>
					<TD style="WIDTH: 121px; HEIGHT: 135px"></TD>
					<TD style="HEIGHT: 135px">
						<P>
							<TABLE id="Table2" cellSpacing="0" cellPadding="0" width="300">
								<TR>
									<TD style="WIDTH: 88px; HEIGHT: 24px" rowSpan="6"><SELECT id="lstISINs" style="WIDTH: 128px; HEIGHT: 112px" multiple size="10" name="lstISINs"
											runat="server"></SELECT></TD>
									<TD style="HEIGHT: 24px">&nbsp;<INPUT class="InputButton" id="btnRemove" style="WIDTH: 60px; HEIGHT: 20px" onclick="cmdRemoveOnClick();"
											type="button" value="Remove" name="btnRemove"></TD>
								</TR>
								<TR>
									<TD>&nbsp;<INPUT class="InputButton" id="btnRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAllOnClick();"
											type="button" value="Remove All" name="btnRemoveAll"></TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
								</TR>
								<TR>
									<TD>&nbsp;</TD>
								</TR>
							</TABLE>
						</P>
					</TD>
				</TR>
				<TR>
					<TD style="WIDTH: 121px; HEIGHT: 22px">Company Name</TD>
					<TD style="HEIGHT: 22px"><INPUT class="InputText" id="txtISINShortName" style="WIDTH: 266px; HEIGHT: 20px" tabIndex="0"
							type="text" maxLength="49" size="39" name="txtISINShortName" runat="server"></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 121px; HEIGHT: 9px">Security Type</TD>
					<TD style="WIDTH: 143px; HEIGHT: 9px"><SELECT id="cmbSecType" style="WIDTH: 166px" name="cmbSecType" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD style="WIDTH: 121px; HEIGHT: 20px">Security 
						Status&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</TD>
					<TD style="WIDTH: 143px; HEIGHT: 20px"><SELECT id="cmbSecStatus" style="WIDTH: 166px" name="cmbSecStatus" runat="server">
							<OPTION selected></OPTION>
						</SELECT></TD>
				</TR>
				<TR>
					<TD width="121" style="WIDTH: 121px">Valuation Date From</TD>
					<TD><INPUT class="InputText" id="txtFromDate" style="WIDTH: 90px; HEIGHT: 20px" type="text"
							maxLength="10" size="8" value="dd/mm/yyyy" name="txtFromDate" runat="server">
						To <INPUT class="InputText" id="txtToDate" style="WIDTH: 90px; HEIGHT: 20px" type="text" maxLength="10"
							size="8" value="dd/mm/yyyy" name="txtToDate" runat="server"></TD>
				</TR>
				<TR>
					<TD width="121" style="WIDTH: 121px"></TD>
					<TD><asp:checkbox id="chkShowRate" runat="server" Width="232px" Text="Print Valuation Rates" Checked="True"
							Height="16px"></asp:checkbox></TD>
				</TR>
				<TR>
					<TD colSpan="2">&nbsp;<INPUT id="hdnISINList" style="DISPLAY: none; WIDTH: 10px" type="text" size="1" name="hdnISINList"
							runat="server">&nbsp;<INPUT id="DisplayType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="VIEW" name="DisplayType" runat="server"> <INPUT id="hdnFormFeed" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="Y" name="hdnFormFeed" runat="server"> <INPUT id="hdnLeftMargin" style="WIDTH: 21px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnLeftMargin" runat="server"> <INPUT id="hdnLinesPerPage" style="WIDTH: 27px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="70" name="hdnLinesPerPage" runat="server"> <INPUT id="hdnCharsPerRow" style="WIDTH: 25px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="90" name="hdnCharsPerRow" runat="server"> <INPUT id="hdnPrintedStny" style="WIDTH: 22px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="N" name="hdnPrintedStny" runat="server"> <INPUT id="hdnTopMargin" style="WIDTH: 23px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnTopMargin" runat="server"> <INPUT id="hdnBottomMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnBottomMargin" runat="server"> <INPUT id="hdnRightMargin" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
							size="1" value="0" name="hdnRightMargin" runat="server">
						<asp:checkbox id="chkTextFile" runat="server" Width="101px" Height="16px" Checked="True" Text="Text File"></asp:checkbox>
						<asp:button id="cmdView" accessKey="V" runat="server" CssClass="inputbutton" Height="20px" Text="View Report"></asp:button>&nbsp;
						<INPUT class="inputButton" id="cmdConfig" style="HEIGHT: 20px" accessKey="F" onclick="configOnclick()"
							type="button" value="Configure" name="cmdConfig"> <INPUT id="ExportType" style="WIDTH: 15px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
							value="PDF" name="ExportType" runat="server"> <INPUT class="InputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
							type="button" value="Clear" onclick="cmdClear_onClick()"></TD>
				</TR>
			</TABLE>
		</form>
	</body>
</HTML>

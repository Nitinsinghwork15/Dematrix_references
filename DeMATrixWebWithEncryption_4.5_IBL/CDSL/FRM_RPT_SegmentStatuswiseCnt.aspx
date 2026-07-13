<%@ Page language="c#" Codebehind="FRM_RPT_SegmentStatuswiseCnt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.CDSL.FRM_RPT_SegmentStatuswiseCnt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_SegmentStatuswiseCnt</title>
		<meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<script language="javascript">
		
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("../nsdl/RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
			document.all("ExportType").value= oReturnValue.ExportType;
			document.all("DisplayType").value= oReturnValue.Download;
		}
		function cmdSearchBranch_onclick()
		{
		var oArg = null;
		var retVal = window.showModalDialog("FrameBranchHelpList.htm",oArg);			
		if (retVal != null)
			{				
				document.all("txtBranch").value =retVal.BranchCode;
			}
		}
		function ClearFilter()
		{
			document.all("txtBranch").value="";
			document.all("txtFromDate").value="dd/mm/yyyy";
			document.all("txtToDate").value="dd/mm/yyyy";
			document.all("txtCopyClients").value="";
			document.all("hdnBranchList").value="";
			document.all("lstBranch").innerHTML="";
			document.all("chkCSVFile").checked=false;
		}
		function cmdAddBranches_onclick()
		{
			var txtBranch = document.getElementById("txtBranch");
			var lstBranch = document.all("lstBranch");
			var newoption; 
			if (txtBranch.value.length < 6)  
			{
				alert("Enter 6 digit branch");
				return;
			}
			if(txtBranch.value != "" )
			{
				var bBranchExists;
				for(var i = lstBranch.length-1; i >= 0 ;--i)
				{
					if(lstBranch[i].text == txtBranch.value)
					{
						bBranchExists = true;						
					}				
				}
				if(!bBranchExists)
				{
					newoption = document.createElement("OPTION");			
					newoption.text = txtBranch.value;			
					lstBranch.add(newoption);		
				}
				else
				{
					alert("This branch already exist in list")
				}
			}
		}
		function cmdAddClientsInBulk_onclick()
		{
			var sBulkClients = document.all("txtCopyClients").value;
			if(sBulkClients.length == 0)
			{
				alert("No Client data found.");
				return;
			}
			var sBUlkBranchArray = sBulkClients.split("\n");
			var newoption;
			var sError = ""; 
			var sPresent;
			var sSpace;
			count=0;
			for(var i=0; i<sBUlkBranchArray.length; i++)
			{
				if(document.all("lstBranch").length<100)
				{
					if(count<100)
					{
						newoption = document.createElement("OPTION");
						newoption.text = sBUlkBranchArray[i].substring(0,6);
						//alert(1);
						sPresent ="";
						sSpace="";
						for(var j=0; j<document.all("lstBranch").length; j++)
						{
							if(document.all("lstBranch")(j).text == sBUlkBranchArray[i].substring(0,6))
							{
								sPresent = sBUlkBranchArray[i].substring(0,6);
							}
						}
						
						for(var j=1; j<7; j++)
						{
							if(sBUlkBranchArray[i].substring(0,j)== " ")
							{
								sSpace = "Y";
								sError = "Non numeric data excluded.";
							}
						}
						
						if(!isNaN(sBUlkBranchArray[i].substring(0,6)))
							if(sSpace == "")
							{
								if(sPresent == "")
								{
									document.all("lstBranch").add(newoption);
									count = count+1;
								}
							}	
						if(isNaN(sBUlkBranchArray[i].substring(0,6)))
						{
							sError = "Non numeric data excluded.";
						}
					}
				}
			}
			if(sError != "")
			{
				alert(sError);
				//cmdRemoveAlBranches_onclick();
				//document.all("lstBranch").innerHTML="";
			}
		}
		function cmdRemoveBranches_onclick()	
		{
			var lstBranch = document.all("lstBranch");			
			for(var i = lstBranch.length-1; i >= 0 ;--i)
			{			
				if(lstBranch[i].selected == true )
				{
					lstBranch.remove(i);				
				}							
			}		
		}
		function cmdRemoveAlBranches_onclick()	
		{
			document.all("lstBranch").innerHTML="";
		}
		function addhandlers(f)
		{
			for(var i = 0; i < f.length; i++)
			{
				var e = f[i]; 
 				
 				if (e.name == "txtFromDate" || e.name == "txtToDate")
				{        
					e.onkeydown = new Function("date_onkeydown();");								
				}
				else if(e.name == "txtBranch")
				{
					e.onkeypress = new Function ("eventHandler('STRING')");	
				}
				
			}  
			 return true ;
		}
	
	
	
	function cmdView_onClick()
	{
		var sError = "";
		
		if((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
				sError = sError + "Enter date range.\n";
		}
		
		if((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
		
			//if((isDate(document.all("txtFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtToDate").value,'dd/mm/yyyy'))	
			//{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Date is greater than To Date.\n";
				}
			//}
		}
		
		if ((document.all("txtFromDate").value =="dd/mm/yyyy") && (document.all("txtToDate").value !="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range.\n";
		}
		if ((document.all("txtFromDate").value !="dd/mm/yyyy") && (document.all("txtToDate").value =="dd/mm/yyyy"))
		{
			sError = sError +"Enter valid date range.\n";
		}
		var sBrancheList="";
		for(var j=0; j<document.all("lstBranch").length; j++)
		{
			sBrancheList +=document.all("lstBranch")(j).text+",";
							
		}
		
		if(sBrancheList == "")
		{
			sError = sError +"Enter online branches.\n";
		}
		if(sError != "")
		{
			alert(sError);
			return false;
		}
			Get_DP_Details();
			
			var ExpType="";
			ExpType=document.all("ExportType").value;
			var xml1="";
			var ReportCriteria="";
			var ReportCriteriaDesc="";
			var FromDate="";
			var FromDateDesc="";
			var ToDate="";
			var ToDateDesc="";
			var BranchCSV="";
			var BranchCSVDesc="";
			
			Display=document.all("DisplayType").value;
			var sBranches="";
			for(var j=0; j<document.all("lstBranch").length; j++)
			{
				sBranches +=document.all("lstBranch")(j).text+",";
								
			}
			BranchCSV=sBranches;
			if(BranchCSV != "")
			{
				BranchCSV=BranchCSV.substring(0,BranchCSV.length -1)
				document.all("hdnBranchList").value= BranchCSV;
			}
			BranchCSVDesc=sBranches;
			if(BranchCSVDesc != "")
			BranchCSVDesc=BranchCSVDesc.substring(0,BranchCSVDesc.length -1)
			
			if(document.all("txtFromDate").value =="dd/mm/yyyy")
			{
				FromDate="NULL";
				FromDateDesc="ALL";
			}
			else
			{
				FromDate=document.all("txtFromDate").value;
				FromDateDesc=document.all("txtFromDate").value;
			}
			if(document.all("txtToDate").value =="dd/mm/yyyy")
			{
				ToDate="NULL";
				ToDateDesc="ALL";
			}
			else
			{
				ToDate=document.all("txtToDate").value;
				ToDateDesc =document.all("txtToDate").value;
			}
			
			xml1 += "<REQUEST>";
			xml1 += "<REPORT REPORTNAME=\"XYZ\" EXPORTTYPE=\"";
			if(ExpType=="EXCEL")
			{
				ExpType="EXCELRECORD";
			}
			xml1 +=ExpType;
			xml1 +="\" RPTNAME=\"RPT_MIS_SegmentStatuswiseClientCnt.rpt\">";
			xml1 += "<PARAMETERS>";
			xml1 += "<PARAM NAME=\"@FROMDATE\" VALUE=\"" + FromDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
		    xml1 += "<PARAM NAME=\"@TODATE\" VALUE=\"" + ToDate + "\" TYPE=\"DATETIME\" SIZE=\"8\" />";
			xml1 += "<PARAM NAME=\"@ONLLINEBRANCHLISTCSV\" VALUE=\"" + BranchCSV + "\" TYPE=\"STRING\" SIZE=\"1\" />";
			xml1 += "</PARAMETERS>";
			xml1 += "<FORMULAFIELDS>";
			
		
			xml1 += "<FRMFLD NAME=\"a0\" VALUE=\""+address0+"\" />";
			xml1 += "<FRMFLD NAME=\"a1\" VALUE=\""+address1+"\" />";
			xml1 += "<FRMFLD NAME=\"a2\" VALUE=\""+address2+"\" />";
			xml1 += "<FRMFLD NAME=\"a3\" VALUE=\""+address3+"\" />";
			/*xml1 += "<FRMFLD NAME=\"sReportCriteria\" VALUE=\""+ReportCriteriaDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sFromDate\" VALUE=\""+FromDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sToDate\" VALUE=\""+ToDateDesc+"\" />";
			xml1 += "<FRMFLD NAME=\"sCSV\" VALUE=\""+BranchCSVDesc+"\" />"; 
			*/
			
			xml1 += "</FORMULAFIELDS>";
		    xml1 += "<DISPLAYSETTING TYPE=\""+Display+"\" />";
			xml1 += "</REPORT>";
			xml1 += "</REQUEST>";
			//alert(xml1);
			document.all("Rptxml").value = escape(xml1);
			return true	;
	}
	
	function AddBranchToList()
		{
			var SelBranch = document.all("txtSelBranch").value.toString() + '';
			if(document.all("optBranch").checked)
			{
				if (SelBranch.length != 6)
				{
				alert("Enter Valid Branch");
				return;
				}
			}
			
			document.all("hdnBranchList").value = document.all("hdnBranchList").value + SelBranch.toString() + '' + ',';
			var divHtml = document.all("divBranchList").innerHTML ;
		
			divHtml = divHtml+ "<input type='checkbox' onclick=RemoveBranchFromList('"+SelBranch +"',this.checked) checked>" +SelBranch;
			document.all("divBranchList").innerHTML =divHtml;
			document.all("txtSelBranch").value="";
			document.all("txtSelBranch").focus();
		}
		
		function RemoveBranchFromList(BranchLoc,chkFlag)
		{
			var SelectionList = document.all("hdnBranchList").value;
			if(chkFlag == true)
				SelectionList = SelectionList + BranchLoc + ',';
			else
				SelectionList = SelectionList.replace(BranchLoc + ',','');
			document.all("hdnBranchList").value = SelectionList; 
			
		}
	function chkCSVFile_OnClick()
	{
		if(document.all("chkCSVFile").checked)
			{
				document.all("cmdConfig").disabled=true
			}
			else
			{
			document.all("cmdConfig").disabled=false;
			}
	}
	
		</script>
</HEAD>
	<body language="javascript" onload="InitializeMenuArea();addhandlers(document.all);">
		<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 57.62%; POSITION: absolute; TOP: 5px; HEIGHT: 216px">
			<form id="FRM_RPT_SegmentStatuswiseCnt" method="post" runat="server">
				<TABLE width="100%">
					<TR>
						<TD><asp:label id="lblTitle" runat="server" BackColor="Transparent" Width="416px" CssClass="pagetitle"> Report on Segment Status wise Client Count</asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="131px" CssClass="LabelError"></asp:label></TD>
					</TR>
				</TABLE>
				<TABLE id="Table1" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 568px; BORDER-BOTTOM: 1px solid; HEIGHT: 184px"
					cellSpacing="0" cellPadding="1" width="568" border="0">
					<TR>
						<TD style="WIDTH: 95px; HEIGHT: 17px">From Date</TD>
						<TD style="WIDTH: 112px; HEIGHT: 17px"><INPUT class="inputtext" id="txtFromDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="3"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtFromDate" runat="server"><FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 146px; HEIGHT: 17px">&nbsp;To&nbsp; <INPUT class="inputtext" id="txtToDate" style="WIDTH: 78px; HEIGHT: 20px" tabIndex="4"
								type="text" maxLength="10" value="dd/mm/yyyy" name="txtToDate" runat="server"><FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 174px; HEIGHT: 17px"></TD>
					</TR>
					<TR>
						<TD style="WIDTH: 95px; HEIGHT: 23px" vAlign="top">Online Branches</TD>
						<TD style="WIDTH: 112px" vAlign="top"><SELECT id="lstBranch" style="WIDTH: 112px; HEIGHT: 128px" multiple size="8" name="lstBranch"
								runat="server"></SELECT><FONT color="red">*</FONT></TD>
						<TD style="WIDTH: 146px" vAlign="top">
							<P><INPUT class="InputText" id="txtBranch" style="WIDTH: 80px; HEIGHT: 20px" type="text" maxLength="6"
									size="4" name="txtBranch" runat="server" tabIndex="5">&nbsp;<INPUT class="InputButton" id="cmdSearchBranch" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchBranch_onclick();"
									type="button" value="..." name="cmdSearchBranch" runat="server" tabIndex="6"><INPUT class="InputButton" id="cmdAdd" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdAddBranches_onclick();"
									type="button" value="Add" name="cmdAdd" runat="server" tabIndex="7"><INPUT class="InputButton" id="cmdRemove" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveBranches_onclick();"
									type="button" value="Remove" name="cmdRemove" runat="server" tabIndex="8"><INPUT class="InputButton" id="cmdRemoveAll" style="WIDTH: 80px; HEIGHT: 20px" onclick="cmdRemoveAlBranches_onclick();"
									type="button" value="Remove All" name="cmdRemoveAll" runat="server" tabIndex="9"></P>
							<P><INPUT class="InputButton" id="cmdAddClientsInBulk" style="WIDTH: 144px; HEIGHT: 20px"
									onclick="cmdAddClientsInBulk_onclick();" type="button" value="<< Add Branch in Bulk"
									name="cmdAddClientsInBulk" runat="server" tabIndex="10"></P>
						</TD>
						<TD style="WIDTH: 174px"><TEXTAREA id="txtCopyClients" style="OVERFLOW: auto; WIDTH: 112px; HEIGHT: 120px" name="txtCopyClients"
								rows="7" cols="11" tabIndex="9"></TEXTAREA></TD>
					</TR>
					<TR>
						<TD align="right" colSpan="6"><INPUT id="hdnBranchList" style="DISPLAY: none" type="text" size="10" name="hdnBranchList"
								runat="server"><INPUT id="HdnDpId" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								name="HdnDpId" runat="server"><INPUT id="hdnReportName" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2"
								size="1" name="hdnBottomMargin" runat="server"><INPUT id="RptXml" style="WIDTH: 32px; HEIGHT: 19px" type="hidden" size="1" name="RptXml"
								runat="server"><INPUT id="ExportType" style="WIDTH: 19px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="PDF" name="ExportType" runat="server"><INPUT id="DisplayType" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
								value="Y" name="DisplayType" runat="server"> <INPUT id="chkCSVFile" tabIndex="11" type="checkbox"  onclick="chkCSVFile_OnClick();" name="chkCSVFile" runat="server">CSV 
							file <INPUT class="InputButton" id="cmdView" style="WIDTH: 88px; HEIGHT: 20px" accessKey="v"
								onclick="return cmdView_onClick();" tabIndex="12" type="submit" value="View Report" name="cmdView"
								runat="server">&nbsp;<INPUT class="InputButton" id="cmdConfig" style="WIDTH: 80px; HEIGHT: 20px" accessKey="f"
								onclick="configOnclick();" tabIndex="13" type="button" value="Config" name="cmdConfig">&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
								onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear">
						</TD>
					</TR>
				</TABLE>
			</form>
		</DIV>
	</body>
</HTML>

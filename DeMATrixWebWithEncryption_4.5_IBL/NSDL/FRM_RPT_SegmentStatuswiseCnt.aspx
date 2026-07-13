<%@ Page language="c#" Codebehind="FRM_RPT_SegmentStatuswiseCnt.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.FRM_RPT_SegmentStatuswiseCnt" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
  <HEAD>
		<title>FRM_RPT_SegmentStatuswiseCnt</title>
<meta content="Microsoft Visual Studio 7.0" name=GENERATOR>
<meta content=C# name=CODE_LANGUAGE>
<meta content=JavaScript name=vs_defaultClientScript>
<meta content=http://schemas.microsoft.com/intellisense/ie5 name=vs_targetSchema><LINK href="css/eDPBOSS.css" type=text/css rel=stylesheet ><LINK href="css/menu.css" type=text/css rel=stylesheet ><LINK href="css/tabsheet.css" type=text/css rel=stylesheet >
<SCRIPT language=Javascript src="../core/scripts/maskcontrols.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/util.js"></SCRIPT>

<SCRIPT language=Javascript src="../core/scripts/menu.js"></SCRIPT>

<SCRIPT language=Javascript src="scripts/util.js"></SCRIPT>

<script language=javascript>
		
		function configOnclick() 
  		{
  			var oArg = new Object();
			var oArgType= new Object();	
			oArgType.ExportType=document.all("ExportType").value;
			var oReturnValue= window.showModalDialog("RPT_ExportType.aspx",oArgType,"dialogWidth:400px;dialogHeight:300px");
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
			document.all("chkCSVFile").checked=false;
			document.all("lstBranch").innerHTML="";
			document.all("cmdConfig").disabled=false;
		}
		function EnableDisable()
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
		
			if((isDate(document.all("txtFromDate").value,'dd/mm/yyyy')) && isDate(document.all("txtToDate").value,'dd/mm/yyyy'))	
			{
				var retValCompare = compareDates(document.all("txtFromDate").value,document.all("txtToDate").value);
				if(!retValCompare)
				{
					sError = sError + "From Date is greater than To Date.\n";
				}
			}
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
	
	
		</script>
</HEAD>
<body language=javascript onload=InitializeMenuArea();addhandlers(document.all);>
	<DIV style="LEFT: 50px; VISIBILITY: visible; WIDTH: 70%; POSITION: absolute; TOP: 5px; HEIGHT: 216px">
		<form id=FRM_RPT_SegmentStatuswiseCnt method=post runat="server">
            <table cellpadding="0" cellspacing="0">
                <tr>
                    <td><asp:label id=lblTitle runat="server" CssClass="pagetitle" Width="416px" BackColor="Transparent"> Report on Segment Status wise Client Count</asp:label>
                    </td>
                </tr>
                <tr>
                    <td><asp:label id=lblMessage runat="server" CssClass="LabelError" Width="131px"></asp:label>
                    </td>
                </tr>
                <tr>
                <td>
                    <table cellpadding="0" cellspacing="0" style="BORDER-RIGHT:white 1px solid; BORDER-TOP:white 1px solid; BORDER-LEFT:white 1px solid; BORDER-BOTTOM:white 1px solid">
                        <tr>
                            <td>
                                <table cellpadding="0" cellspacing="0">
              <TR>
                                   <td>&nbsp;From Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                                   <td><INPUT class=inputtext id=txtFromDate style="WIDTH: 78px; HEIGHT: 20px" tabIndex=1 type=text maxLength=10 value="dd/mm/yyyy" name=txtFromDate runat="server"><FONT color=red>*</FONT>
                                  </td>
                                  <td>To&nbsp; 
                                  <INPUT class=inputtext id=txtToDate style="WIDTH: 78px; HEIGHT: 20px" tabIndex=2 type=text maxLength=10 value="dd/mm/yyyy" name=txtToDate runat="server"><FONT color=red>*</FONT>
                                   </td></TR>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td>
                            	<table cellpadding="0" cellspacing="0">
                                	<tr>
                                    	<td colspan="2"><strong>&nbsp;Online Branches</strong></td>
                                    </tr>
                                	<tr>
                                    	<td>
                                            <table cellpadding="3" cellspacing="0" tblLft??>
                                                <tr>
                                                    <td>
                                                        <table cellpadding="0" cellspacing="0">
                                                            <tr>
                                                                <td>Single Entry&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                                                                <td><INPUT class=InputText id=txtBranch style="WIDTH: 95px; HEIGHT: 20px" tabIndex=3 type=text maxLength=6 size=4 name=txtBranch runat="server">
                                                                <INPUT class=InputButton id=cmdSearchBranch style="WIDTH: 20px; HEIGHT: 20px" onclick=cmdSearchBranch_onclick(); tabIndex=4 type=button value=... name=cmdSearchBranch runat="server">
                                                                </td>
                                                                <td>&nbsp;<INPUT class=InputButton id=cmdAdd style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdAddBranches_onclick(); tabIndex=5 type=button value=Add name=cmdAdd runat="server">
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td>
                                                        <table cellpadding="0" cellspacing="0">
                                                            <tr>
                                                                <td valign="top">Multi-line Entry&nbsp;&nbsp;&nbsp;</td>
                                                                <td><TEXTAREA id=txtCopyClients style="OVERFLOW: auto; WIDTH: 120px; HEIGHT: 120px" tabIndex=6 name=txtCopyClients rows=7 cols=12></TEXTAREA></td>
                                                                <td valign="bottom" style="PADDING-BOTTOM:7px">&nbsp;<INPUT class=InputButton id=cmdAddClientsInBulk style="WIDTH: 144px; HEIGHT: 20px" onclick=cmdAddClientsInBulk_onclick(); tabIndex=7 type=button value="Add Branch in Bulk >>" name=cmdAddClientsInBulk runat="server" >
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                        <td valign="top">
                                            <table cellpadding="3" cellspacing="0" tblRgt??>
                                                <tr>
                                                    <td></td>
                                                </tr>
                    <TR>
                      <TD>Online Branches</TD></TR>
                                                <tr>
                                                    <td>
                                                        <SELECT id=lstBranch style="WIDTH: 120px; HEIGHT: 130px" multiple size=7 
                                          name=lstBranch runat="server" tabIndex=8></SELECT>
                                                    </td>
                                                    <td valign="top">
                                                        <table cellpadding="0" cellspacing="0">
                                                        	<tr>
                                                                <td style="PADDING-BOTTOM:5px"><INPUT class=InputButton id=cmdRemove style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdRemoveBranches_onclick(); tabIndex=9 type=button value="Remove" name=cmdRemove runat="server">
                                                                </td>
                                                             </tr>
                                                             <tr>   
                                                                <td><INPUT class=InputButton id=cmdRemoveAll style="WIDTH: 80px; HEIGHT: 20px" onclick=cmdRemoveAlBranches_onclick(); tabIndex=10 type=button value="Remove All" name=cmdRemoveAll runat="server">
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        
                        <tr>
                            <td align="right" colspan="2" style="PADDING-TOP:10px">
                                <table cellpadding="0" cellspacing="0">
                                    <TR>
                                        <TD align=right colSpan=6><INPUT id=hdnBranchList 
                                          style="DISPLAY: none" type=text size=10 name=hdnBranchList 
                                           runat="server"><INPUT id=HdnDpId 
                                          style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
                                          name=HdnDpId runat="server"><INPUT id=hdnReportName 
                                          style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 
                                          name=hdnBottomMargin runat="server"><INPUT id=RptXml 
                                          style="WIDTH: 32px; HEIGHT: 19px" type=hidden size=1 name=RptXml 
                                           runat="server"><INPUT id=ExportType 
                                          style="WIDTH: 19px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=PDF 
                                          name=ExportType runat="server"><INPUT id=DisplayType 
                                          style="WIDTH: 20px; HEIGHT: 19px" type=hidden maxLength=2 size=1 value=Y 
                                          name=DisplayType runat="server"> <INPUT id=chkCSVFile 
                                          tabIndex=11 type=checkbox name=chkCSVFile onclick="EnableDisable();"
                                          runat="server">CSV File <INPUT class=InputButton id=cmdView style="WIDTH: 88px; HEIGHT: 20px" accessKey=v onClick="return cmdView_onClick();" tabIndex=12 type=submit value="View Report" name=cmdView runat="server">&nbsp;<INPUT class=InputButton id=cmdConfig style="WIDTH: 80px; HEIGHT: 20px" accessKey=f onclick=configOnclick(); tabIndex=13 type=button value="Report Type" name=cmdConfig>&nbsp;<INPUT class="inputButton" id="cmdClear" style="WIDTH: 80px; HEIGHT: 20px" accessKey="C"
                                                                    onclick="ClearFilter()" tabIndex="14" type="button" value="Clear" name="cmdClear"> 
                                        </TD>
                                    </TR>
                                
                                	</table>
                            	</td>
                        	</tr>
                    	</table>
            		</td>
            	</tr>
            </table>
		</form>
	</DIV>
</body>
</HTML>

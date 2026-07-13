<%@ Page language="c#" Codebehind="frmLoanLiquidation.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.LADS.frmLoanLiquidation" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmLoanLiquidation</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/tabsheet.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/IndividualAccnt.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script language="Javascript">

		function AddLoanRequestToList()
		{
			var sErrors="";
			
			if(document.all("txtLadsAcctID").value=="")
			{
				sErrors = "Please Select Account ID " + "\n";
			}
			
			if(document.all("txtPledgeNo").value=="")
			{
				sErrors = sErrors + "Please Select Pledge No ";
			}
			
			
			if(sErrors !="")
			{
				alert(sErrors);
				return;
			}
			
			var PledgeNo = document.all("txtPledgeNo").value;
			var cnt=0;
			var PrevRecs = document.getElementsByName("chkLoanLiqInput");
			for(var i=0; i < PrevRecs.length;i++)
			{
				if(PrevRecs(i).value==PledgeNo)
					cnt++;
			}
			if(cnt>0)
			{
				alert("Can't Insert Same Record Again");
				return;
			}
			PrepareLoanRequestInputList(PledgeNo);
	    }
	
		function PrepareLoanRequestInputList(PledgeNo)
		{
			var divHtml = document.all("divLoanLiqDetails").innerHTML ;
			divHtml = divHtml+ "<input name='chkLoanLiqInput' type='checkbox'  checked value='" +PledgeNo+ "'>" +PledgeNo;
			document.all("divLoanLiqDetails").innerHTML =divHtml;
			document.all("txtPledgeNo").value="";
		}
		
		
		function PrepareInputListFromLoanDetails()
		{
			var csvLoanRequestDetails="";
			csvLoanRequestDetails = document.getElementsByName("chkPledge");
			var cnt = 0;
			
			for(var i=0; i < csvLoanRequestDetails.length;i++)
			{
				var LoanDetails = csvLoanRequestDetails(i).value;
				var sepratedLoanDetails= LoanDetails.split(',') ;
				var SelPle = sepratedLoanDetails[0];
				PrepareLoanRequestInputList(SelPle);
			}
		}
		
		function UpdateLiqQty(mCtrl)
		{  
			var LiqQty = mCtrl.value; 
			var PledgeNo = mCtrl.SPLVALUE; 
			mCtrlCsvArr = document.all("chkcsv"+PledgeNo);
			mCtrlCsv = mCtrlCsvArr;
			var CaretPos = mCtrlCsv.value.indexOf('^');
			mCtrlCsv.value = mCtrlCsv.value.replace(mCtrlCsv.value.substring(CaretPos,mCtrlCsv.value.length),"^"+LiqQty);
			//alert(((IvokedQty * 1) - (ClosedQty * 1) ));
			
			CaretPos = mCtrlCsv.SPLVALUE.indexOf('%')+1;
			var CaretPosTo = mCtrlCsv.SPLVALUE.indexOf('$');
			var Qty=mCtrlCsv.SPLVALUE.substring(CaretPos,CaretPosTo);
			
			CaretPos = mCtrlCsv.SPLVALUE.indexOf('$')+1;
			CaretPosTo = mCtrlCsv.SPLVALUE.indexOf('^');
			var InvokedQty = mCtrlCsv.SPLVALUE.substring(CaretPos,CaretPosTo);
			
			CaretPos = mCtrlCsv.SPLVALUE.indexOf('^')+1;
			var ClosedQty = mCtrlCsv.SPLVALUE.substring(CaretPos,mCtrlCsv.SPLVALUE.length);
			var k = 0;
			k=(Qty * 1 - InvokedQty * 1 - ClosedQty * 1 );
			if ((Qty * 1 - InvokedQty * 1 - ClosedQty * 1 )< LiqQty * 1 )
			{
				alert ("Quantity cannot be greater than available pledgged quanity.");
				//focus(document.all(event.srcElement.id));
				document.all("cmdSave").disabled=true;
			}
			else
			{
				document.all("cmdSave").disabled=false;
			}
		}

		function addhandlers(f)
		{
			try{document.all("lstSearchInstType").focus();} 
			catch(e){}
			
			for(var i = 0; i < f.length; i++){
				var e = f[i];      
		         
			// numbers  
				if (e.name == "txtSlipno" || e.name == "txtPledgeNo")
				{        
					e.onkeypress = new Function ("eventHandler('NUMBER')");		
				}
				else if (e.name == "txtQuantity")
				{        
						e.onkeypress = new Function ("eventHandler('QUANTITY')") ;	
				}
				else if (e.name == "txtSlipser")
				{        
						e.onkeypress = new Function ("eventHandler('SLIP')") ;	
				}    
				       
				else if (e.name == "txtLiqDate")
					{        
						e.onkeydown = new Function("date_onkeydown();");								
					}          
				else if (e.name == "txtIsin")
					{        
						e.onkeypress = new Function ("eventHandler('ISIN')");								
					} 
				else if (
							e.name == "txtLadsAcctID" || 
							e.name == "TxtAgNo" || 
							e.name == "txtRemarks"
						)
					{        
						e.onkeypress = new Function ("eventHandler('STRING')") ;
					} 
				}      
				return true ;
		}
		function GetLoanDetails()
		{
			if(document.all("txtLoanRequestNo").value=="")
			{
				alert("Please enter Loan Request No.");
				return false;
			}  
			return true;
		}
		function ValidateLoanLiqInputs()
		{
			var sErrors="";
			var csvLoanRequestInput="";
			var cnt=0;
			csvLoanRequestInput = document.getElementsByName("chkLoanLiqInput");
				
			for(var i=0; i < csvLoanRequestInput.length;i++)
			{
				if(csvLoanRequestInput(i).checked)
					cnt++;
			}
			if(cnt == 0)
			{	
				sErrors=sErrors +"Please select/enter atleast one Pledge No."+"\n";
			}
				
			if(document.all("txtLadsAcctID").value=="")
			{
				sErrors=sErrors +"Please Enter Account ID."+"\n";
			}
			if(document.all("txtAcctName").value=="")
			{
				sErrors=sErrors +"Please Enter Mapped Account ID."+"\n";
			}
			
			if(document.all("txtSlipno").value=="")
			{
				sErrors=sErrors +"Please Enter Slip No."+"\n";
			}
		
			if(document.all("txtLiqDate").value=="dd/mm/yyyy" || document.all("txtLiqDate").value=="" )
			{
				sErrors=sErrors + "Please Enter Request Date."+"\n";
			}
		
			if(sErrors=="" )
			{
				return true;
			}
			else
			{
				alert(sErrors);
				return false;
			}
		}

		function cmdSave_onclick()
		{		
				var sErrors="";
				var csvLoanRequestInput="";
				csvLoanRequestInput = document.getElementsByName("chkcsv");
				var cnt = 0;
				var cnt1 = 0;
				var Quantity="";
				var Rate="";
				var Total=0;
				var CurrentFolio=0;
				var Difference=0;
				var Result=0;
				var OutStanding=0;
				var Margin=0;
				var QuanXsl=0;
				var Invoked=0;
				

				for(var i=0; i < csvLoanRequestInput.length;i++)
				{
					if(csvLoanRequestInput(i).checked)
						cnt++;
				}
				//alert("cnt:"+cnt);
				if(cnt == 0)
				{	
					alert("Please select/enter atleast one ISIN for loan request.");
					return false;
				}
				csvLoanRequestInput = document.getElementsByName("chkcsv");
				for(var i=0; i < csvLoanRequestInput.length;i++)
				{
					//alert(csvLoanRequestInput(i).value+"checked : "+csvLoanRequestInput(i).checked);
					if(csvLoanRequestInput(i).checked == true)
					{	//alert(csvLoanRequestInput(i).value);
						Quantity=csvLoanRequestInput(i).value.toString().substring(csvLoanRequestInput(i).value.toString().indexOf('^')+1,csvLoanRequestInput(i).value.toString().length);
						//alert(Quantity);
						if(Quantity=="0" || Quantity=="")
							cnt1++;
					}
				}
				if(cnt1 > 0)
				{
					alert("Quantity Can Not Be Zero");
					return false;
				}
				
				csvLoanRequestInput = document.getElementsByName("chkcsv");
				cnt1=0
				for(var i=0; i < csvLoanRequestInput.length;i++)
				{
					if(csvLoanRequestInput(i).checked == true)
					{
						Quantity=csvLoanRequestInput(i).value.toString().substring(csvLoanRequestInput(i).value.toString().indexOf('^')+1,csvLoanRequestInput(i).value.toString().length);
						QuanXsl=QUANTITY(i).innerText;
						Invoked=INVOKED(i).innerText;
						if((QuanXsl - Invoked)< Quantity)
							cnt1++;
					}				
				}
				
				if(cnt1>0)
				{
					alert("Liquidation Quantity Can Not Be Greater Than Avialable Quantity");
					return false;	
				}
				cnt1=0;
				Quantity=0;
				csvLoanRequestInput = document.getElementsByName("chkcsv");
				for(var i=0; i < csvLoanRequestInput.length;i++)
				{	
					if(csvLoanRequestInput(i).checked == true)
					{
						Quantity=csvLoanRequestInput(i).value.toString().substring(csvLoanRequestInput(i).value.toString().indexOf('^')+1,csvLoanRequestInput(i).value.toString().length);
						Rate=MARKETRATE(i).innerText;
						Total=Total+(Quantity*Rate);
					}
				}
					CurrentFolio=CURRENTLIMIT.innerText;
					OutStanding=OUTSTANDINGAMT.innerText;
					//alert("Total : "+Total);			
					//alert("CURRENTFOLIO : "+CurrentFolio);
					Difference=(CurrentFolio - Total)
					//alert("CURRENTFOLIO - sum  : "+ Difference);
					Result=(OutStanding/Difference) * 100;
					//alert("Result : "+Result);
					alert(Result);
					Margin= MARGIN(0).innerText;
					//alert("Margin : "+ MARGIN(0).innerText);
					if(Result > Margin)
					{
						alert("Liquidation Quantity Is  : "+Difference);
						alert("Liquidation Quantity Can Not Be Greater Than Avialable Quantity");
						return false;
					}
					
				
				
		}

		function body_onload()
		{		
				var BranchCode = window.parent.frames("Header").document.all('lblBranch').innerText
				var SearchLADSAcctIDFrom = "";
				var BranchCodeLen = BranchCode.length;
				document.all("txtLoanRequestNo").readOnly=true;
				BranchCode = BranchCode.substring(BranchCodeLen-3, BranchCodeLen );
				//document.all("txtSeq803").value="L801"+BranchCode;
				//ALERT ("ok")
				if (document.all("txtLadsAcctID").value=="")
				{
					document.all("txtSeq803").value="L801"+BranchCode;
				}
				//document.all("txtSeq803").readOnly=true;
				PrepareInputListFromLoanDetails();
				var businessdate=window.parent.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;
				if(document.all("txtLiqDate").value=="dd/mm/yyyy" ||document.all("txtLiqDate").value=="")
				{
					document.all("txtLiqDate").value=businessdate;
				}
				var csvLoanRequestInput="";
				csvLoanRequestInput = document.getElementsByName("chkcsv");				
				
				if(document.all("hdnOpID").value=="VIEW") 
				{
					for(var i=0; i < csvLoanRequestInput.length;i++)
					{
						csvLoanRequestInput(i).disabled=true
					}
					 
					document.all("txtSlipser").readOnly=true;
					document.all("txtSlipno").readOnly=true;
					document.all("txtLadsAcctID").readOnly=true;
					document.all("txtRemarks").readOnly=true;
					document.all("txtLiqDate").readOnly=true;
					document.all("cmdAccept").disabled=true;
					document.all("optClosure").disabled=true;
					document.all("optForced").disabled=true;
					document.all("optInvokation").disabled=true;
					document.all("optNormal").disabled=true;
				}
				if(document.all("hdnOpID").value=="MODIFY") 
				{
					for(var i=0; i < csvLoanRequestInput.length;i++)
					{
						//csvLoanRequestInput(i).disabled=true
					}
				}
		}
		function ShowLadsPledgeHelpList()
		{
			var retVal;
			var oArg = new Object();	
			oArg.LadsSAcctID  = document.all("txtSeq803").value;
			oArg.LadsAcctID = document.all("txtLadsAcctID").value ;	
			retVal = window.showModalDialog("FramePledgeHelpList.htm",oArg,'dialogWidth=650px;dialogHeight=500px'); 
			
			if (retVal != null)
			{
				var Selections = retVal.Selections;
				var PledgeNo = "";
				var AllreadyAdded=0;
				var PrevRecs = document.getElementsByName("chkLoanLiqInput");
				document.all("txtPledgeNo").value=retVal.INSTRUCTION_NO;
				for(var i=0; i < Selections.length;i++)
				{
					PledgeNo=Selections[i];
					var cnt=0;
					for(var j=0; j < PrevRecs.length;j++)
					{
						if(PrevRecs(j).value==PledgeNo)
						{
							cnt++;
							AllreadyAdded++;
						}
					}
					if(cnt==0)
					{
						PrepareLoanRequestInputList(PledgeNo);
					}
				}
				if(AllreadyAdded>0)
				{
					alert("Some Pledge No's are allready added in the List.");
				}
			} 
		}
		
		function Process()
		{
			if(document.all("hdnUserID").value==document.all("hdnEntryBy").value)
				{
					alert("Maker Checker Can Not Be Same");
					return false;
				}
				else
				{
					
					return true;
				}
				
		}
		</script>
	</HEAD>
	<BODY onload="InitializeMenuArea();addhandlers(document.all);body_onload();">
		<form id="frmLoanLiquidation" method="post" runat="server">
			<DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 10px">
				<TABLE id="OuterFrame" width="100%" align="center" border="0">
					<TR id="test">
						<TD style="HEIGHT: 22px"><asp:label id="lblTitle" runat="server" CssClass="pageTitle" Font-Size="X-Small" Width="413px"
								Font-Bold="True">Loan Liquidation</asp:label><INPUT id="hdnLoanInputDetails" style="DISPLAY: none" type="text" size="10" name="hdnLoanInputDetails"
								runat="server"></TD>
					</TR>
					<tr>
						<td><asp:label id="lblMessage" runat="server" CssClass="cslmsg" ForeColor="#C00000" WIDTH="526px"
								EnableViewState="False"></asp:label></td>
					</tr>
					<TR>
						<TD>
							<!----Add the form contents and table here-->
							<table width="100%">
								<tr>
									<td align="right">
										<table style="BORDER-RIGHT: white 1px solid; BORDER-TOP: white 1px solid; BORDER-LEFT: white 1px solid; BORDER-BOTTOM: white 1px solid"
											width="100%">
											<TR>
												<TD style="WIDTH: 89px">LADS Acct No.</TD>
												<TD style="WIDTH: 370px" colSpan="3"><INPUT class="inputtext" id="txtSeq803" style="WIDTH: 54px; HEIGHT: 20px" type="text" maxLength="7"
														size="3" name="txtSeq803" runat="server">&nbsp;<INPUT class="inputtext" id="txtLadsAcctID" onblur="addZerosToLeft(this);getLADSMappedDPClientsName(document.all('txtSeq803').value + document.all('txtLadsAcctID').value);"
														style="WIDTH: 54px; HEIGHT: 20px" type="text" maxLength="7" onchange="addZerosToLeft(this);" name="txtLadsAcctID" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchAcctID" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsAcctHelpList('txtSeq803','txtLadsAcctID',null,null,null,null);getLADSMappedDPClientsName(document.all('txtSeq803').value + document.all('txtLadsAcctID').value);"
														type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputText" id="txtAcctName" style="WIDTH: 228px; HEIGHT: 20px" disabled type="text"
														maxLength="20" size="32" name="txtAcctName" runat="server"></TD>
												<td>Liq. No</td>
												<td colSpan="2"><INPUT class="inputtext" id="txtLoanRequestNo" style="WIDTH: 106px; HEIGHT: 20px" type="text"
														maxLength="14" size="12" name="txtLoanRequestNo" runat="server"><INPUT class="InputButton" id="cmdGetLoanDetails" style="WIDTH: 24px; HEIGHT: 20px" accessKey="M"
														onclick="return GetLoanDetails();" type="submit" value="Go" name="cmdGetLoanDetails" runat="server"></td>
											</TR>
											<TR>
												<TD style="WIDTH: 89px; HEIGHT: 4px">Slip No.</TD>
												<TD style="HEIGHT: 4px"><INPUT class="InputText" id="txtSlipser" style="WIDTH: 41px; HEIGHT: 20px" maxLength="16"
														size="1" name="txtSlipser" runat="server"><INPUT class="InputText" id="txtSlipno" style="WIDTH: 78px; HEIGHT: 20px" maxLength="8"
														size="7" name="txtSlipno" runat="server"></TD>
												<TD style="WIDTH: 68px; HEIGHT: 4px">Remarks</TD>
												<TD style="WIDTH: 191px; HEIGHT: 4px"><INPUT class="InputText" id="txtRemarks" style="WIDTH: 198px; HEIGHT: 20px" type="text"
														maxLength="20" size="27" name="txtRemarks" runat="server"></TD>
												<TD colSpan="3" rowSpan="3">
													<DIV id="divLoanLiqDetails" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; OVERFLOW: auto; BORDER-LEFT: 1px solid; WIDTH: 168px; BORDER-BOTTOM: 1px solid; HEIGHT: 48px"
														align="left"></DIV>
												</TD>
											</TR>
											<TR>
												<TD style="WIDTH: 89px">Liq. Date</TD>
												<TD><INPUT class="inputtext" id="txtLiqDate" style="WIDTH: 78px; HEIGHT: 20px" type="text"
														maxLength="10" size="7" value="dd/mm/yyyy" name="txtLiqDate" runat="server"></TD>
												<TD style="WIDTH: 68px">Pledge No</TD>
												<TD style="WIDTH: 191px"><INPUT class="InputText" id="txtPledgeNo" style="WIDTH: 120px; HEIGHT: 20px" maxLength="8"
														size="14" name="txtPledgeNo" runat="server">&nbsp;<BUTTON class="InputButton" id="cmdSearchPledge" style="WIDTH: 20px; HEIGHT: 20px" onclick="ShowLadsPledgeHelpList();"
														type="button" runat="server" value="Save">...</BUTTON>&nbsp;<INPUT class="InputButton" id="cmdAddLoanRequestInput" style="HEIGHT: 20px" accessKey="a"
														onclick="AddLoanRequestToList()" type="button" value="Add-->" name="cmdAddLoanRequestInput"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 89px">Closure Type</TD>
												<TD><SELECT id="lstClosureType" style="WIDTH: 144px; HEIGHT: 20px" name="lstClientType" runat="server"><OPTION value="N" selected>Normal</OPTION>
														<OPTION value="U">UniLateral</OPTION>
													</SELECT></TD>
												<TD style="WIDTH: 68px"></TD>
												<TD style="WIDTH: 191px"></TD>
											</TR>
											<TR>
												<TD style="WIDTH: 89px">Liquidation Type</TD>
												<TD><INPUT id="optForced" disabled type="radio" value="F" name="LiqType" runat="server">Forced<INPUT id="optNormal" disabled type="radio" value="N" name="LiqType" runat="server">Normal</TD>
												<TD style="WIDTH: 68px">Instr. To Generate</TD>
												<TD style="WIDTH: 191px"><INPUT id="optInvokation" type="radio" value="I" name="optPledgeType" runat="server">Invocation&nbsp;<INPUT id="optClosure" type="radio" CHECKED value="C" name="optPledgeType" runat="server">&nbsp;Closure</TD>
												<TD><INPUT id="hdnUserID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														name="hdnUserID" runat="server"></TD>
												<TD align="right" colSpan="2"><INPUT id="hdnEntryBy" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														name="hdnEntryBy" runat="server"><INPUT id="hdnOpID" style="WIDTH: 20px; HEIGHT: 19px" type="hidden" maxLength="2" size="1"
														name="hdnOpID" runat="server"><INPUT class="InputButton" id="cmdAccept" style="WIDTH: 80px; HEIGHT: 20px" accessKey="M"
														onclick="return ValidateLoanLiqInputs();" type="submit" value="Accept" name="cmdAccept" runat="server"></TD>
											</TR>
										</table>
									</td>
								</tr>
								<tr>
									<td><asp:xml id="XmlAcctMasterDetails" runat="server" TransformSource="css/AcctMasterDetails.xslt"></asp:xml></td>
								</tr>
								<tr>
									<td><asp:xml id="XmlDetailsForLiquidation" runat="server" TransformSource="css/LiquidationDetailsInput.xslt"></asp:xml></td>
								</tr>
								<tr>
									<td><asp:xml id="XmlLoanRequestSummary" runat="server"></asp:xml></td>
								</tr>
								<tr>
									<td align="right"><INPUT class="InputButton" id="cmdSave" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="return cmdSave_onclick();" type="submit" value="Save" name="cmdSave" runat="server">
										<INPUT class="inputbutton" id="cmdReject" style="WIDTH: 80px; HEIGHT: 20px" onclick="return Process();"
											type="submit" value="Reject" name="cmdReject" runat="server"><INPUT class="InputButton" id="CmdCancel" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="return Process();" type="submit" value="Cancel" name="CmdCancel" runat="server"><INPUT class="InputButton" id="cmdRelease" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											onclick="return Process();" type="submit" value="Release" name="cmdRelease" runat="server"><INPUT class="InputButton" id="cmdBack" style="DISPLAY: none; WIDTH: 80px; HEIGHT: 20px"
											type="submit" value="Back" name="cmdBack" runat="server"></td>
								</tr>
								<tr>
									<td></td>
								</tr>
							</table>
						</TD>
					</TR>
				</TABLE>
			</DIV>
			<div id="DivToggleErros" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: gainsboro"
				runat="server"><span id="s1" style="CURSOR: hand" onclick="HideErrors();" runat="server"><u>Hide 
						Errors</u></span>
			</div>
			<div id="divErrors" style="DISPLAY: none; Z-INDEX: 102; LEFT: 550px; COLOR: #ff0033; POSITION: absolute; TOP: 18px; BACKGROUND-COLOR: gainsboro"
				runat="server"></SPAN></div>
		</form>
	</BODY>
</HTML>

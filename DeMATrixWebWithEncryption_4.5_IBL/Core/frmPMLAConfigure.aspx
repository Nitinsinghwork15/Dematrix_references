<%@ Page language="c#" Codebehind="frmPMLAConfigure.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmPMLAConfigure" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmPMLAConfigure</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script type="text/javascript">
		
		String.prototype.trim = function () {
 return this.replace(/^\s*/, "").replace(/\s*$/, "");
 }
		function body_onload()
		{
		   	InitializeMenuArea();
		    var genericMask  = "!@#$%^&*_\\'{}<>?+=|-/\"";            
			var c = document.getElementsByTagName('input');
			for (var i = 0; i < c.length; i++) {
				if (c[i].type == 'text') {
					c[i].onkeypress = new Function ("eventHandler('NUMBER','"+genericMask +"');");
				}
			}
		  
		}
		
			function cmd_DisplayErrDialog_onclick()
			{
			
				var errDlg = parent.frames("main").Tblerror ;	
				if (errDlg.style.display == "none")
					errDlg.style.display = "inline";
				
				else		
					errDlg.style.display = "none";
			//	showPopupErrorDialog();		
			}
			
		 function isNewValidation(strValidationMsg)
			{
					//To check Duplicate error message
			
				oTable = document.all("Tblerror");
				var nrows = oTable.rows.length ;
				var i = 0 ;			
				var strTmpMsg ;
				for (i=0 ;i<nrows ;i++)
				{
					strTmpMsg =  oTable.rows(i).cells(0).innerHTML.trim();
					if(strTmpMsg.toUpperCase().trim() == strValidationMsg.toUpperCase().trim())
						{
						 return false; 			 
						}
				}
				return true;				
			}
	
	//-----------------------------------Validation Summary Error Table	
	function populateErrorTable(sErrMsg) 	
	{	
		var newErrorRow;
		var newErrorCell;	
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
		return false;
	}
	function clearErrorTable()
	{
	//To Clear The Error Table
		var oTable;
		oTable = document.all("Tblerror");	
		for (curr_row = oTable.rows.length-1 ; curr_row >= 0  ; curr_row--)
		{	 
		oTable.deleteRow(curr_row);  	 
		}	
	}	
		
	function oncmdUpdateVlidation()
  	 {
  	       clearErrorTable();
  		 var serror=false;
  		 	//Alert 2
  				if((document.getElementById("txt2period").value!="" && document.getElementById("txt2count").value=="") || (document.getElementById("txt2count").value!="" && document.getElementById("txt2period").value=="") )
  				{
  				   populateErrorTable("Invalid: Check Alert No 2"); 
  				       serror= true;
  				}
  				
  				//Alert 6
  					if((document.getElementById("txt6period").value!="" && document.getElementById("txt6count").value=="") || (document.getElementById("txt6count").value!="" && document.getElementById("txt6period").value=="") )
  				{
  				   populateErrorTable("Invalid: Check Alert No 6"); 
  				       serror= true;
  				}
  				
  				//Alert 8
  					if((document.getElementById("txt8period").value!="" && document.getElementById("txt8count").value=="") || (document.getElementById("txt8count").value!="" && document.getElementById("txt8period").value=="") )
  				{
  				   populateErrorTable("Invalid: Check Alert No 8"); 
  				       serror= true;
  				}
  				
  				//Alert 9
  				if((document.getElementById("txt9highervalue").value!="" && document.getElementById("txt9lowervalue").value=="") || (document.getElementById("txt9lowervalue").value!="" && document.getElementById("txt9highervalue").value==""))
  				{
  				     populateErrorTable("Invalid: Check Alert No 9"); 
  				     serror= true;
  				}
  				
  				//Alert 10
  				if((document.getElementById("txt10highervalue").value!="" && document.getElementById("txt10lowervalue").value=="") || (document.getElementById("txt10lowervalue").value!="" && document.getElementById("txt10highervalue").value==""))
  				{
  				     populateErrorTable("Invalid: Check Alert No 10"); 
  				     serror= true;
  				}
  				
  				//Alert 11
  				if((document.getElementById("txt11period").value!="" && document.getElementById("txt11count").value=="") || (document.getElementById("txt11count").value!="" && document.getElementById("txt11period").value=="") )
  				{
  				   populateErrorTable("Invalid: Check Alert No 11"); 
  				       serror= true;
  				}
  				//Alert 12
  				
  				if(((document.getElementById("txt12period").value!="" && document.getElementById("txt12count").value=="") || (document.getElementById("txt12count").value!="" && document.getElementById("txt12period").value=="")) || ((document.getElementById("txt12period2").value!="" && document.getElementById("txt12count2").value=="") || (document.getElementById("txt12count2").value!="" && document.getElementById("txt12period2").value=="")) )
  				{
  				
  					populateErrorTable("Invalid: Check Alert No 12"); 
  						serror= true;
  				
  				}
  				//Alert 13
  				if((document.getElementById("txt13highervalue").value!="" && document.getElementById("txt13period").value=="") || (document.getElementById("txt13period").value!="" && document.getElementById("txt13highervalue").value==""))
  				{
  				  populateErrorTable("Invalid: Check Alert No 13"); 
  				     serror= true;
  				  
  				}
  				//Alert 15
  				if((document.getElementById("txt15period").value!="" && document.getElementById("txt15count").value=="") || (document.getElementById("txt15count").value!="" && document.getElementById("txt15period").value=="") )
  				{
  				   populateErrorTable("Invalid: Check Alert No 15"); 
  				       serror= true;
  				}
  				//Alert 16
  				if((document.getElementById("txt16period").value!="" && document.getElementById("txt16count").value=="") || (document.getElementById("txt16count").value!="" && document.getElementById("txt16period").value=="") )
  				{
  				   populateErrorTable("Invalid: Check Alert No 16"); 
  				       serror= true;
  				}
                //PMLA Dev.|28082025|
                //Alert 23
                if ((document.getElementById("txt23period").value != "" && document.getElementById("txt23count").value == "") || (document.getElementById("txt23count").value != "" && document.getElementById("txt23period").value == ""))
                {
                        populateErrorTable("Invalid: Check Alert No 23");
                        serror = true;
                }

                //Alert 25
                if ((document.getElementById("txt25period").value != "" && document.getElementById("txt25count").value == "") || (document.getElementById("txt25count").value != "" && document.getElementById("txt25period").value == "")) {
                    populateErrorTable("Invalid: Check Alert No 25");
                    serror = true;
                }
  				//PMLA Dev.|28082025|end|
  				
  			
  				
  				
  				
  				if(serror)
  				{
  					document.getElementById("errorDialog").style.visibility = "visible" ;	   
					cmd_DisplayErrDialog_onclick();
					window.scrollTo(0, 0);	
					   
  					return false;
  				}
  				
  	 }
		</script>
	    <style type="text/css">
            .auto-style1 {
                height: 31px;
            }
        </style>
	</HEAD>
	<body onload="body_onload()">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 94%; POSITION: absolute; TOP: 16px">
			<form id="frmPMLAConfigure" method="post" runat="server">
				<h4>PMLA Configure
				</h4>
				<asp:label id="lblMessage" Width="70%" Font-Bold="True" ForeColor="#0000ff" Runat="server"></asp:label>
				<table cellSpacing="10" width="100%"> <!--style=" border: 1px solid ; "-->
					<!-- Fixed Alert Start-->
					<tr>
						<td colSpan="2"><b>Fixed Alert</b>
						</td>
					</tr>
					<tr>
						<td align="center" width="10%">1</td>
						<td>Transactions by Client marked as high risk clients.</td>
					</tr>
					<tr>
						<td align="center" width="10%">2</td>
						<td>Transactions by client marked as suspicious .</td>
					</tr>
					<tr>
						<td align="center" width="10%">3</td>
						<td>Transactions from clients of special category (CSC).</td>
					</tr>
					<tr>
						<td align="center" width="10%">4</td>
						<td>Instructions being executed in Dormant account where no transactions took place 
							in last 6 months.</td>
					</tr>
					<tr>
						<td align="center" width="10%">5</td>
						<td>DIS book issued to Dormant accounts, If Delivery Instruction Book issued to any 
							dormant client, then reflect these accounts in this alerts.</td>
					</tr>
					<tr>
						<td align="center" width="10%">6</td>
						<td>Transaction done by corporate accounts but balance sheet &amp; Share holding 
							pattern not submitted.
						</td>
					</tr>
					<!-- Fixed Alert End-->
					<!-- Value Configuration start-->
					<tr>
						<td colSpan="2"><b>Value Configurations</b></td>
					</tr>
					<tr>
						<td align="center" width="10%">1</td>
						<td>
							Transaction valuation not in-line with income details submitted by Client, High 
							transactions in low income range accounts. System to check transactions with 
							client master data, if client having annual income in low range and 
							transactions value is high, then reflects these accounts in this alert. 
							&nbsp;(Each Transaction value or total valuation of transactions for particular 
							client in fortnightly/ monthly to be compare with annual income amount and if 
							it is greater than annual income i.e. <input class="inputtext" id="txt1multipleof" style="WIDTH: 60px; TEXT-ALIGN: right" type="text"
								name="txt1multipleof" runat="server" maxlength="5"> times of annual income 
							then such accounts to be reflected in this alert).</td>
					</tr>
					<tr>
						<td align="center">2</td>
						<td>
						<!--period Indicates no of Days -->
							Frequent i.e. more than <input class="inputtext" id="txt2count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt2count" runat="server" maxlength="8"> transactions in period of <input class="inputtext" id="txt2period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt2period" runat="server" maxlength="5"> days off Market 
							transactions between two accounts.</td>
					</tr>
					<tr>
						<td align="center">3</td>
						<td>
							High Value Pledge transactions i.e. Pledge transactions with more Amount Rs. <input class="inputtext" id="txt3highervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt3highervalue" runat="server" maxlength="9">.</td>
					</tr>
					<tr>
						<td align="center">4</td>
						<td>
							Debit &amp; Credit transaction under Numerous I.e. more than <input class="inputtext" id="txt4count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt4count" runat="server" maxlength="8"> account with same PAN.</td>
					</tr>
					<tr>
						<td align="center">5</td>
						<td>
							Large i.e. more than value Rs. <input class="inputtext" id="txt5highervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt5highervalue" runat="server" maxlength="9"> Credit transactions 
							from NRI Account.</td>
					</tr>
					<tr>
						<td align="center">6</td>
						<td>
							Multiple i.e. more than <input class="inputtext" id="txt6count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt6count" runat="server" maxlength="8"> &nbsp;Credit transactions in 
							period of <input class="inputtext" id="txt6period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt6period" runat="server" maxlength="5"> days from NRI Account.</td>
					</tr>
					<tr>
						<td align="center">7</td>
						<td>
							Large i.e. more than value Rs. <input class="inputtext" id="txt7highervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt7highervalue" runat="server" maxlength="9"> &nbsp;Debit 
							transactions from NRI Account.</td>
					</tr>
					<tr>
						<td align="center">8</td>
						<td>
							Multiple i.e. more than <input class="inputtext" id="txt8count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt8count" runat="server" maxlength="8"> Debit transactions in period 
							of<input class="inputtext" id="txt8period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt8period" runat="server" maxlength="5"> days from NRI Account.</td>
					</tr>
					<tr>
						<td align="center">9</td>
						<td>
							Numerous low debits i.e. less than value <input class="inputtext" id="txt9lowervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt9lowervalue" runat="server" maxlength="9"> resulting in a high 
							amount / value<input class="inputtext" id="txt9highervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt9highervalue" runat="server" maxlength="9"> under same PAN.
						</td>
					</tr>
					<tr>
						<td align="center">10</td>
						<td>
							Numerous low credits i.e. less than value <input class="inputtext" id="txt10lowervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt10lowervalue" runat="server" maxlength="9"> resulting in a high 
							amount / value<input class="inputtext" id="txt10highervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt10highervalue" runat="server" maxlength="9"> under same PAN.
						</td>
					</tr>
					<tr>
						<td align="center">11</td>
						<td>
							Numerous i.e. more than <input class="inputtext" id="txt11count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt11count" runat="server" maxlength="8"> Demat /CRF/Remat/ 
							Repurchase/ Redemption transaction in period of<input class="inputtext" id="txt11period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt11period" runat="server" maxlength="5"> days under same PAN.</td>
					</tr>
					<tr>
						<td align="center">12</td>
						<td>
							Sudden increase in activity level. If client is having less than <input class="inputtext" id="txt12count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt12count" runat="server" maxlength="8"> transaction in a period of <input class="inputtext" id="txt12period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt12period" runat="server" maxlength="5"> days and suddenly 
							transaction frequency change more than <input class="inputtext" id="txt12count2" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt12count2" runat="server" maxlength="8"> in period of <input class="inputtext" id="txt12period2" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt12period2" runat="server" maxlength="5">, then reflect these 
							accounts in alerts.
						</td>
					</tr>
					<tr>
						<td align="center">13</td>
						<td>
							High transactions done by POA: If transactions done by Power of attorney holder 
							in high value Rs. <input class="inputtext" id="txt13highervalue" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt13highervalue" runat="server" maxlength="9"> in a period of <input class="inputtext" id="txt13period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt13period" runat="server" maxlength="5">.</td>
					</tr>
					<tr>
						<td align="center">14</td>
						<td>
							High transactions done by POA: If transactions done by Power of attorney holder 
							in high quantity i.e. <input class="inputtext" id="txt14quantity" style="WIDTH: 90px;TEXT-ALIGN: right" type="text"
								name="txt14quantity" runat="server" maxlength="9"> shares.
						</td>
					</tr>
					<tr>
						<td align="center">15</td>
						<td>
							Transactions done by POA: frequently transactions done by POA holder i.e. more 
							than <input class="inputtext" id="txt15count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt15count" runat="server" maxlength="8"> transactions in <input class="inputtext" id="txt15period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt15period" runat="server" maxlength="5"> Days.
						</td>
					</tr>
					<tr>
						<td align="center">16</td>
						<td>
							High transactions in Minor accounts. IF Demat account holder is Minor and 
							transaction frequency is high i.e. <input class="inputtext" id="txt16count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt16count" runat="server" maxlength="8"> transactions in a period <input class="inputtext" id="txt16period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt16period" runat="server" maxlength="5"> days, then reflect these 
							accounts in this alert.
						</td>
					</tr>
					<tr>
						<td align="center">17</td>
						<td>
							Contact details change before Transaction: If client changed his contact 
							details before <input class="inputtext" id="txt17period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt17period" runat="server" maxlength="5"> days before any 
							transaction.
						</td>
					</tr>
                    <%--PMLA Dev.|28082025|--%>
                   <tr>
						<td align="center">23</td>
						<td>
							Address, email id, mobile number, Authorized Signatory, POA holder details changed number of times <input class="inputtext" id="txt23count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt23count" runat="server" maxlength="8"> in number of <input class="inputtext" id="txt23period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt23period" runat="server" maxlength="5"> Days.
						</td>
                    </tr>
                    <tr>
					<td align="center">24</td>
						<td>
							Each Transaction value or total valuation of transactions for particular client in fortnightly/ monthly to be compare with annual income amount and if it is greater than annual income i.e. <input class="inputtext" id="txt24multipleof" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt24multipleof" runat="server" maxlength="8"> times of annual income then such accounts to be reflected in this alert
						</td>
                    </tr>
					<tr>
						<td align="center">25</td>
						<td>
							More than <input class="inputtext" id="txt25count" style="WIDTH: 60px;TEXT-ALIGN: right" type="text"
								name="txt25count" runat="server" maxlength="8"> transactions in period of <input class="inputtext" id="txt25period" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt25period" runat="server" maxlength="5"> days in a account and holding become zero.
						</td>
					</tr>
                   <%--PMLA Dev.end|28082025|--%>
                   <%-- byp--%>


                    <tr>
						<td colSpan="2"><b>DP Surveillance Policy Alert</b></td>
					</tr>



                    <tr>
						<td align="center">18</td>
						<td>
							Alert for multiple demat account i.e more than <input class="inputtext" id="txt18count" style="WIDTH: 50px;TEXT-ALIGN: right; height: 17px;" type="text"
								name="txt18count" runat="server" maxlength="5"> account opened with same PAN 
							
						</td>
					</tr                  
                    <tr>
						<td align="center">19</td>
						<td>
							Alert for multiple demat account i.e more than <input class="inputtext" id="txt19count" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt19count" runat="server" maxlength="5"> account opened with same  Mobile No
							
						</td>
					</tr>                    
                    <tr>
						<td align="center">20</td>
						<td>
							Alert for multiple demat account i.e more than <input class="inputtext" id="txt20count" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt20count" runat="server" maxlength="5"> account opened with same Email Id 							
						</td>
					</tr>
                   
                    <tr>
						<td align="center">21</td>
						<td>
							Alert for multiple demat account i.e more than  <input class="inputtext" id="txt21count" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt21count" runat="server" maxlength="5"> account opened with same Bank Account No  
							
						</td>
					</tr>
                     <%--PMLA Dev.|28082025|--%>
                   <tr>
						<td align="center">22</td>
						<td>
							Alert for multiple demat account i.e more than  <input class="inputtext" id="txt22count" style="WIDTH: 50px;TEXT-ALIGN: right" type="text"
								name="txt22count" runat="server" maxlength="5"> account opened with same Local address  
							
						</td>
					</tr>
                     <%--PMLA Dev.end|28082025|--%>
					<tr>
						<td></td>
						<td align="right">&nbsp; <input class="inputButton" accesskey="u" onclick="return oncmdUpdateVlidation();" id="cmdupdate"
								type="submit" value="Update" name="cmdsave" runat="server">
						</td>
					</tr>
				</table>
			</form>
			<div id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 18px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 350px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
				runat="server">
				<table id="TblerrorHeader">
					<tr>
						<th>
							<font color="#0000f">Validation summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
								&nbsp;&nbsp;&nbsp;</font></th>
						<th>
							<A id="DisplayErrDialog" accessKey="V" onclick="return cmd_DisplayErrDialog_onclick()"
								href="#" name="DisplayErrDialog">V </A>
						</th>
					</tr>
					<tr>
						<th>
							<table id="Tblerror" style="DISPLAY: none" runat="server">
							</table>
						</th>
					</tr>
				</table>
			</div>
		</div>
	</body>
</HTML>

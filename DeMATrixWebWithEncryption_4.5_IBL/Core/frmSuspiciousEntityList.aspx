<%@ Page language="c#" Codebehind="frmSuspiciousEntityList.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.Core.frmSuspiciousEntityList" %>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML>
	<HEAD>
		<title>frmSuspiciousEntityList</title>
		<meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.CSS" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script type="text/javascript">




		function Body_OnLoad() 
		{
		     InitializeMenuArea(); 
		 
		                  //Validation For name,pan,address,idproof ,Date
						var genericMask  = ",.[]!@#$%^&*_\\'{}<>?+=|-/\"";            
						document.getElementById("txtfirstname").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
						document.getElementById("txtmiddlename").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
						document.getElementById("txtlastname").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
						document.getElementById("txtcompletename").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
		 				document.getElementById("txtsearchname").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
						document.getElementById("txtakaname").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
					    document.getElementById("txtid1").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
						document.getElementById("txtid2").onkeypress = new Function ("eventHandler('STRING2','"+genericMask +"');");
						document.getElementById("txtaddress1").onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');");
						document.getElementById("txtaddress2").onkeypress = new Function ("eventHandler('ADDRESS','"+genericMask +"');");						
						document.getElementById("txtremark").onkeypress = new Function ("eventHandler('REMARK','"+genericMask +"');");
						document.getElementById("txtpan").onkeypress = new Function ("eventHandler('PAN','');");						
						document.getElementById("txtsearchentryfrom").onkeydown =new Function("date_onkeydown();");		
						document.getElementById("txtsearchentryto").onkeydown =new Function("date_onkeydown();");	
						
					
						document.getElementById("cmdauthority").style["display"]="none";
						document.getElementById("cmdmodify").style["display"]="none";
						
							if(document.getElementById("txtentityid").value!="")
							{
							document.getElementById("cmdsave").style["display"]="none";
							document.getElementById("cmdauthority").style["display"]="inline";
							document.getElementById("cmdmodify").style["display"]="inline";
							}
							
					var x=document.getElementById("ddlreportedby").selectedIndex;
					var y=document.getElementById("ddlreportedby").options;
				
					if(y.length >0 && y[x].value==99)
					{	
						document.getElementById("lblifother").style["display"]="inline";
						document.getElementById("txtother").style["display"]="inline";
					}
					 
					
					//To Check Complete Name Or First,Last,Middle name		
					if(document.getElementById("chkcompltename").checked==true)
					{
						document.getElementById("txtfirstname").disabled=true;
						document.getElementById("txtlastname").disabled=true;
						document.getElementById("txtmiddlename").disabled=true;
					}
					
					if(document.getElementById("txtfirstname").value!= "")
					{
						document.getElementById("txtfirstname").disabled=false;
						document.getElementById("txtcompletename").value="";
						document.getElementById("chkcompltename").checked=false;
						document.getElementById("txtcompletename").disabled=true;
						
					}
					
					if(document.getElementById("txtmiddlename").value!= "")
					{
						document.getElementById("txtmiddlename").disabled=false;
					}
					if(document.getElementById("txtlastname").value!= "")
					{
						document.getElementById("txtlastname").disabled=false;
					}
				
		}
					
		
	
	
		function IfOtherreportedBySelected()
		{
			//If Other Reported By is Selected Then txtother will display
					var x=document.getElementById("ddlreportedby").selectedIndex;
					var y=document.getElementById("ddlreportedby").options;
				
					if(y[x].value==99)
						{
						document.getElementById("txtother").style["display"]="inline";
						document.getElementById("lblifother").style["display"]="inline";
						}
					else
					{
						document.getElementById("txtother").style["display"]="none";
						document.getElementById("lblifother").style["display"]="none";
					  
					}
				return false;
		 
		}
	
		
		
		function DateValidationForSearch()
		{
		// To Validate Entry From Or Entry To Date Field For Search
				var bDateFilter=true; 

					var fromDate = document.all("txtsearchentryfrom").value ;
					var toDate  = document.all("txtsearchentryto").value ;
					
					if(fromDate == "dd/mm/yyyy" && toDate =="dd/mm/yyyy" )
					{
						
						return true;
					} 
			if (fromDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(fromDate)!=1 )		
				{
					alert("Incorrect From date ");
					return (false);
				}
				if(toDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry TO Date")
					return false;
				}
				
			}
			else
			{
				bDateFilter=false;
				
			}
												
			if (toDate.toString()!= "dd/mm/yyyy" )
			{		
				if (isDate(toDate)!=1)		
				{
					alert("Incorrect To date");
					return (false);	
				}
				if(fromDate=="dd/mm/yyyy")
				{
				alert("Enter The Entry From Date");
				return false;
				}
			}
			else
			{
				bDateFilter=false;
				
			}
			if(bDateFilter)
			{		//date Comparision fromDate is Greater or not
				if(!compareDates(fromDate,toDate))
				{
					alert("To date must be greater than From date");
					document.all("txtsearchentryfrom").value="dd/mm/yyyy";
					document.all("txtsearchentryto").value="dd/mm/yyyy";
					return(false);
				}
				else
				{
					
					return true;
				}				
			}
		}
		function funclear()
		{
		// To make empty control on new Submit Button
		        document.getElementById("lblifother").style["display"]="none";
				document.getElementById("txtother").style["display"]="none";
		        document.getElementById("txtfirstname").value="";
		        document.getElementById("txtlastname").value="";
		        document.getElementById("txtmiddlename").value="";
		        document.getElementById("txtaddress1").value="";
		        document.getElementById("txtaddress2").value="";
		        document.getElementById("txtremark").value="";
		        document.getElementById("txtpan").value="";
		        document.getElementById("txtentityid").value="";
		        document.getElementById("txtid1").value="";
		        document.getElementById("txtid2").value="";
		        document.getElementById("txtcompletename").value="";
		        document.getElementById("txtakaname").value="";
				document.getElementById("ddlsuspicioustype").value =-1;
				document.getElementById("ddlreportedby").value =-1;
				document.getElementById("ddlID1").value =-1;
				document.getElementById("ddlID2").value =-1;
		        
		        document.getElementById("cmdsave").style["display"]="inline";
		        document.getElementById("cmdmodify").style["display"]="none";
		        document.getElementById("errorDialog").style.visibility ="hidden"; 
				document.getElementById("ddlsuspicioustype").focus();
				document.getElementById("lblMessage").innerHTML ="";
		        return false;
		}
		
		 function clearSearchFiled()
		{
		//Clear the Search txtname,Susp Type, Entry On Date 
		  document.getElementById("txtsearchentryfrom").value ="dd/mm/yyyy";
		  document.getElementById("txtsearchentryto").value ="dd/mm/yyyy";
		  document.getElementById("txtsearchname").value ="";
		  document.getElementById("ddlsearchsuspicioustype").value =-1;
		  
		  document.getElementById("ddlsearchreportedby").value =-1;
		  return false;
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
	
	function CheckSameSelectOfID()
	{//TO Check If Same Id Proof is selected
	         var x=document.getElementById("ddlID1").selectedIndex;
	         var y=document.getElementById("ddlID2").selectedIndex;
	         if(x==y)
	         {
					alert("Select Other Id ");
					document.getElementById("ddlID2").value=-1;
	         }
	         return false;
	}
	
	
	function oncmdForValidation()
	{
		// Validation On Save Button To Control Empty or not
		        clearErrorTable();
		        var serror=false;
				var x;
				var y;	
					//Validation Of Suspicious Type DropDownList
					x=document.getElementById("ddlsuspicioustype").selectedIndex;
					y=document.getElementById("ddlsuspicioustype").options;
					if(y[x].value==-1)
					{   
					   populateErrorTable("Please Select Suspicious Type"); 
					   serror=true;
					}
				 	//Validation Of reported By DropDownList
				     x=document.getElementById("ddlreportedby").selectedIndex;
					 y=document.getElementById("ddlreportedby").options;
					if(y[x].value==-1)
					{
						populateErrorTable("Please Select Reported By"); 
						serror=true;
					}
					if(y[x].value==99)
					{
					  if(document.getElementById("txtother").value=="")
					  {
						populateErrorTable("If Other Please Enter Valid Information"); 
						serror=true;
							
					  }
					}
					//Validation Of PAN
					if(document.getElementById("txtpan").value=="")
					{
						populateErrorTable("Fill PAN Number"); 
						serror=true;
					}
					
					if(document.getElementById("txtpan").value.length != 10)
					{
					       populateErrorTable("Invalid PAN Number"); 
						serror=true;
					}
					
					//Validation Of ID1 DropDownList
					x=document.getElementById("ddlID1").selectedIndex;
					y=document.getElementById("ddlID1").options;
					if(y[x].value==-1)
					{
						populateErrorTable("Please Select Id1 Proof"); 
						serror=true;
					
					}//Validation Of ID1 Textdescription
					if(document.getElementById("txtid1").value=="")
					{
						populateErrorTable("Fill Id1 Proof Information"); 
						serror=true;
					
					}
					//Validation Of ID2 DropDownList
					x=document.getElementById("ddlID2").selectedIndex;
					y=document.getElementById("ddlID2").options;
					if(y[x].value==-1)
					{
						populateErrorTable("Please Select Id2 Proof"); 
						serror=true;
					
					}//Validation Of ID1 Textdescription
					if(document.getElementById("txtid2").value=="")
					{
						populateErrorTable("Fill Id2 Proof Information"); 
						serror=true;
					
					}
					
					//Validation Of Name
					if(document.getElementById("chkcompltename").checked==true)
					{
						if(document.getElementById("txtcompletename").value=="")
						{
						populateErrorTable("Fill Complete Name"); 
						serror=true;
						}
					}
				if(document.getElementById("chkcompltename").checked==false)
					{
					   if(document.getElementById("txtfirstname").value == "" || document.getElementById("txtmiddlename").value=="" || document.getElementById("txtlastname").value =="" )
					   {
					    populateErrorTable("Fill First.Middle,last Name");
					    serror=true;
					    }
					}
						
						//Validation Of Local address
					if(document.getElementById("txtaddress1").value=="")
					{
					  populateErrorTable("Fill The Local Address"); 
						serror=true;
					}
					
					if(serror)
					{	
					  window.scrollTo(0,0);
					  document.getElementById("errorDialog").style.visibility = "visible" ;	   
						cmd_DisplayErrDialog_onclick();
					   
					   return false;
					}
					//End Of Validation Function oncmdSaveForValidation()
	}
  	 
  	 
  	
  	 function onchknamefiled()
  	 {
  	     if(document.getElementById("chkcompltename").checked==false)
		 {
				document.getElementById("txtcompletename").value="";
				document.getElementById("txtcompletename").disabled=true;
				document.getElementById("txtfirstname").disabled=false;
				document.getElementById("txtlastname").disabled=false;
				document.getElementById("txtmiddlename").disabled=false;
		 }
		 else
		 { 
				document.getElementById("txtcompletename").disabled=false;
				document.getElementById("txtfirstname").value="";
				document.getElementById("txtlastname").value="";
				document.getElementById("txtmiddlename").value="";
				document.getElementById("txtfirstname").disabled=true;
				document.getElementById("txtlastname").disabled=true;
				document.getElementById("txtmiddlename").disabled=true;
		 
		 }
  	 }
  	 
		</script>
	</HEAD>
	<BODY onload="Body_OnLoad();">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 94%; POSITION: absolute; TOP: 5px">
			<form id="frmSuspiciousEntityList" method="post" runat="server">
				<h4>Suspicious Entity List</h4>
				<asp:label id="lblMessage" Runat="server" ForeColor="#0000ff" Font-Bold="True" Width="70%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<!-- 	    Suspicious Entity  Details Start-->
					<div style="FLOAT: left; WIDTH: 43%">
						<fieldset><legend>Entity Details</legend>
							<table cellSpacing="0" width="99%" border="0">
								<!--1-->
								<tr>
									<td width="370px">Suspicious ID
									</td>
									<td colSpan="2"><input class="inputtext" id="txtentityid" readOnly type="text" name="txtentityid" runat="server"><font color="#ff3333">*</font></td>
								</tr>
								<!--2-->
								<tr>
									<td>Suspicious Type</td>
									<td colSpan="2"><asp:dropdownlist id="ddlsuspicioustype" Runat="server" style="WIDTH: 97%"></asp:dropdownlist><font color="#ff3333">*</font></td>
								</tr>
								<!--3-->
								<tr>
									<td style="HEIGHT: 13px">Reported By</td>
									<td style="HEIGHT: 13px" colSpan="2"><asp:dropdownlist id="ddlreportedby" Runat="server" onchange="return IfOtherreportedBySelected();"></asp:dropdownlist><font color="#ff3333">*</font></td>
								</tr>
								<!--4-->
								<tr>
									<td style="HEIGHT: 20px"><asp:label id="lblifother" style="DISPLAY: none" runat="server">if Other</asp:label></td>
									<td style="HEIGHT: 20px" colSpan="2"><input class="inputtext" id="txtother" style="DISPLAY: none; MAXWIDTH: 50%" type="text"
											maxLength="100" name="txtother" Runat="server"></td>
								</tr>
								<!--5-->
								<tr>
									<td>PAN</td>
									<td colSpan="2"><input class="inputtext" id="txtpan" type="text" name="txtpan" runat="server"><font color="#ff3333">*</font></td>
								</tr>
								<!--6-->
								<tr>
									<td>ID 1</td>
									<td><asp:dropdownlist id="ddlID1" Runat="server" CssClass="InputSelect" onchange="return CheckSameSelectOfID();"></asp:dropdownlist></td>
									<td><input class="inputtext" id="txtid1" style="MAXWIDTH: 50%" type="text" maxLength="100"
											name="txtid1" runat="server"><font color="#ff3333">*</font></td>
								</tr>
								<!--7-->
								<tr>
									<td>ID 2</td>
									<td><asp:dropdownlist id="ddlID2" Runat="server" CssClass="InputSelect" onchange="return CheckSameSelectOfID();"></asp:dropdownlist></td>
									<td><input class="inputtext" id="txtid2" style="MAXWIDTH: 50%" type="text" maxLength="100"
											name="txtid2" runat="server"><font color="#ff3333">*</font></td>
								</tr>
								<!--8-->
								<tr>
									<td><b>Entity Name</b>
									</td>
									<td colSpan="2"><input id="chkcompltename" onclick="onchknamefiled()" type="checkbox" name="chkcompltename"
											runat="server"> <label for="chkcompltename">Complete Name</label></td>
								</tr>
								<!--9-->
								<tr>
									<td align="right">Complete Name</td>
									<td colSpan="2"><input class="inputtext" id="txtcompletename" style="MAXWIDTH: 70%" type="text" maxLength="255"
											size="40" name="txtcompletename" runat="server"></td>
								</tr>
								<!--10-->
								<tr>
									<td colSpan="3"><b>Or</b></td>
								</tr>
								<tr>
									<td align="right">First Name</td>
									<td colSpan="2"><input class="inputtext" id="txtfirstname" size="40" style="MAXWIDTH: 80%" type="text"
											maxLength="100" name="txtfirstname" runat="server"></td>
								</tr>
								<!--11-->
								<tr>
									<td align="right">Middle Name</td>
									<td colSpan="2"><input class="inputtext" id="txtmiddlename" size="40" style="MAXWIDTH: 80%" type="text"
											maxLength="100" name="txtmiddlename" runat="server">
									</td>
								</tr>
								<!--12-->
								<tr>
									<td align="right">Last Name</td>
									<td colSpan="2"><input class="inputtext" id="txtlastname" size="40" style="MAXWIDTH: 80%" type="text" maxLength="100"
											name="txtlastname" runat="server"></td>
								</tr>
								<!--13-->
								<tr>
									<td align="right">AKA Name</td>
									<td colSpan="2"><input class="inputtext" id="txtakaname" style="MAXWIDTH: 80%" type="text" maxLength="100"
											name="txtakaname" runat="server"></td>
								</tr>
								<!--14-->
								<tr>
									<td align="center">Address 1</td>
									<td colSpan="2"><textarea class="InputTextArea" id="txtaddress1" name="txtaddress1" rows="2" cols="39" runat="server"></textarea><font color="#ff3333">*</font></td>
								</tr>
								<!--15-->
								<tr>
									<td align="center">Address 2</td>
									<td colSpan="2"><textarea class="InputTextArea" id="txtaddress2" name="txtaddress2" rows="2" cols="39" runat="server"></textarea></td>
								</tr>
								<!--16-->
								<tr>
									<td align="center">Remarks
									</td>
									<td colSpan="2"><textarea class="InputTextArea" id="txtremark" name="txtremark" rows="2" cols="39" runat="server"></textarea></td>
								</tr>
								<!--17-->
								<tr>
									<td></td>
									<td colSpan="2"><input class="InputButton" id="cmdsave" accessKey="s" onclick="return oncmdForValidation();"
											type="submit" value="Save" name="cmdsave" runat="server"> <input class="InputButton" id="cmdmodify" accessKey="m" onclick="return oncmdForValidation();"
											type="submit" value="Modify" name="cmdmodify" runat="server"> <input class="InputButton" id="cmdnew" accessKey="n" onclick="return funclear();" type="submit"
											value="New" name="cmdnew" runat="server"> <input class="InputButton" id="cmdauthority" accessKey="a" onclick="return oncmdForValidation();"
											type="submit" value="Authorise" name="cmdauthority" runat="server">
									</td>
								</tr>
							</table>
						</fieldset>
					</div>
					<!-- 	    Suspicious Entity  Details  End-->
					<!-- 	    Search Entity-->
					<div style="FLOAT: right; WIDTH: 56%">
						<fieldset><legend>Search Entity</legend>
							<table cellSpacing="0" width="100%" border="0">
								<tr>
									<td style="WIDTH: 30%">Name</td>
									<td><input class="inputtext" id="txtsearchname" style="MAXWIDTH: 80%" type="text" maxLength="255"
											size="40" name="txtsearchname" runat="server"></td>
								</tr>
								<tr>
									<td style="WIDTH: 30%">Suspicious Type</td>
									<td><asp:dropdownlist id="ddlsearchsuspicioustype" Runat="server" CssClass="InputSelect"></asp:dropdownlist></td>
								</tr>
								<tr>
									<td style="WIDTH: 30%">Reported By</td>
									<td><asp:dropdownlist id="ddlsearchreportedby" Runat="server" CssClass="InputSelect"></asp:dropdownlist></td>
								</tr>
								<tr>
									<td>Entry on</td>
									<td><input class="inputtext" id="txtsearchentryfrom" style="WIDTH: 80px" type="text" maxLength="10"
											size="12" value="dd/mm/yyyy" name="txtsearchentryfrom" runat="server">To <input class="inputtext" id="txtsearchentryto" style="WIDTH: 80px" type="text" maxLength="10"
											size="12" value="dd/mm/yyyy" name="searchentryto" runat="server">
									</td>
								</tr>
								<tr>
									<td><asp:label id="lblsearchmessage" Runat="server" Width="152px"></asp:label></td>
									<td align="right"><input id="hdnpage" style="WIDTH: 10px" type="hidden" value="1" name="hdnpage" runat="server">
										<input id="hdnlast" style="WIDTH: 10px" type="hidden" name="hdnlast" runat="server">
										<input class="inputbutton" id="cmdsearch" accessKey="e" onclick="return DateValidationForSearch()"
											type="submit" value="Search" name="cmdsearch" runat="server"> <input class="inputbutton" id="cmdclear" accessKey="c" onclick="return clearSearchFiled()"
											type="submit" value="Clear" name="cmdclear" runat="server">
									</td>
								</tr>
								<tr>
									<td colSpan="2">
										<asp:button id="cmdFirst" accessKey="{" runat="server" Width="20px" CssClass="InputButton" Text="<<"
											Height="20px"></asp:button>&nbsp;
										<asp:button id="cmdPrev" accessKey="<" runat="server" Width="20px" CssClass="InputButton" Text="<"
											Height="20px"></asp:button>
										Page:<asp:label id="lblcurr" runat="server" Width="15px"></asp:label>Of  <asp:label id="lbltotal" runat="server" Width="15px"></asp:label>
										<asp:button id="cmdNext" accessKey=">" runat="server" Width="20px" CssClass="InputButton" Text=">"
											Height="20px"></asp:button>&nbsp;
										<asp:button id="cmdLast" accessKey="}" runat="server" Width="22px" CssClass="InputButton" Text=">>"
											Height="20px"></asp:button>
										<asp:label id="lblTotRecs" runat="server" Width="360px"></asp:label>
									</td>
								</tr>
								<tr>
									<td colSpan="2"><asp:xml id="xmlsuspiciouseentity" Runat="server" TransformSource="css/SuspiciousEntityList.xslt"></asp:xml></td>
								</tr>
							</table>
						</fieldset>
					</div>
					<!-- 	    Search Entity End-->
				</div>
			</form>
			<div id="errorDialog" style="BORDER-RIGHT: #ffffcc 1px solid; BORDER-TOP: #ffffcc 1px solid; Z-INDEX: 100; FILTER: CheckerBoard; LEFT: 18px; VISIBILITY: hidden; BORDER-LEFT: #ffffcc 1px solid; WIDTH: 350px; BORDER-BOTTOM: #ffffcc 1px solid; POSITION: absolute; TOP: 5px; BACKGROUND-COLOR: #ffffcc"
				runat="server">
				<table id="TblerrorHeader">
					<tr>
						<th>
							<font color="#0000f">Validation 
								summary&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></th>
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
	</BODY>
</HTML>

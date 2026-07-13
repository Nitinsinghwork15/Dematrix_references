<%@ Page language="c#" Codebehind="frmBGJobMaster.aspx.cs" AutoEventWireup="false" EnableEventValidation="false" Inherits="eDPBOS.Core.BGJobMaster" %>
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
		 
		                
		
		}
					
		
	
	
		function IfOtherreportedBySelected()
	    {
			
		 
		}
	
		
		
		function DateValidationForSearch()
		{
		
			
		}
		function funclear()
		{
		
		          document.getElementById("txtprocessid").value="";
				  document.getElementById("ddlservertype").value =-1;
            document.getElementById("cmdupdate").style["display"] = "none";

		  
		}
		
		 function clearSearchFiled()
		 {
			//document.all("txtDPId").value = "";
             document.all("txtProcessSearch").value = "";
              
		 }
		
		  function cmdClear_onClick()
		    {
		
                document.all("txtServerName").value = "";
                document.all("txtServerIP").value = "";

		    }
		
	
	//-----------------------------------Validation Summary Error Table	
	function populateErrorTable(sErrMsg) 	
	{	
		
	}
	function clearErrorTable()
	{
	//To Clear The Error Table
		//var oTable;
		//oTable = document.all("Tblerror");	
		//for (curr_row = oTable.rows.length-1 ; curr_row >= 0  ; curr_row--)
		//{	 
		//oTable.deleteRow(curr_row);  	 
		//}	
	}	
	
	function CheckSameSelectOfID()
	{//TO Check If Same Id Proof is selected
	    //     var x=document.getElementById("ddlID1").selectedIndex;
	    //     var y=document.getElementById("ddlID2").selectedIndex;
	    //     if(x==y)
	    //     {
					//alert("Select Other Id ");
					//document.getElementById("ddlID2").value=-1;
	    //     }
	    //     return false;
	}
	
	
	function oncmdForValidation()
	{
		//// Validation On Save Button To Control Empty or not
		          clearErrorTable();
		          var serror=false;
				  var x;
				  var y;	
		//			//Validation Of Suspicious Type DropDownList
					x=document.getElementById("ddlservertype").selectedIndex;
					y=document.getElementById("ddlservertype").options;
					if(y[x].value==-1)
				    {   
				   populateErrorTable("Please Select Suspicious Type"); 
				   serror=true;
		  		    }
		//		 	//Validation Of reported By DropDownList
					
	
					if(serror)
					{	
					  window.scrollTo(0,0);
					  //document.getElementById("errorDialog").style.visibility = "visible" ;	   
						//cmd_DisplayErrDialog_onclick();
					   
					   return false;
					}
					//End Of Validation Function oncmdSaveForValidation()
	}
  	 
  	 
  	
  	 function onSearch()
  	 {
             document.all("tblGrid").style.display = "inline";
		
     }

     function onOnceat()
     {
         
         document.all("txtonceat").disabled = false;
         document.all("txtstarttime").disabled = true;
         document.all("txtendtime").disabled = true;
         document.all("txtstarttime").value = "";
         document.all("txtendtime").value = "";
         //document.all("rdbRecurring").disabled = false;
     }

     function onRecurring()
     {
         document.all("txtstarttime").disabled = false;
         document.all("txtendtime").disabled = false;
         document.all("txtonceat").disabled = true;
         document.all("txtonceat").value = "";
         //document.all("rdbOnceat").disabled = false;
  	 }

  	 
		</script>
	    <style type="text/css">
            .auto-style2 {
                width: 187px;
            }
            .auto-style5 {
                width: 169px;
            }
            .auto-style7 {
                width: 223px;
            }
            .auto-style8 {
                width: 168px;
            }
            .auto-style9 {
                width: 108px;
            }
            .auto-style10 {
                width: 6%;
            }
            .auto-style11 {
                width: 1654px;
            }
            .auto-style12 {
                width: 77px;
            }
            </style>
	</HEAD>
      <%-- <body onload="bodyOnload()" style="background-color: aliceBlue">  --%> 
	<BODY onload="Body_OnLoad()" style="background-color: aliceBlue">
		<div style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 94%; POSITION: absolute; TOP: 5px">
			<form id="frmSuspiciousEntityList" method="post" runat="server">
				<h4><%--Schedule Activites >> Manage Schedule Activites--%></h4>
				<asp:label id="lblMessage" Runat="server" ForeColor="#0000ff" Font-Bold="True" Width="70%"></asp:label>
				<div style="WIDTH: 100%; HEIGHT: 500px">
					<!-- 	    Suspicious Entity  Details Start-->
					<div WIDTH: 43%">
						<fieldset><legend>Entity Details</legend>
							<table style="BORDER-RIGHT: black 1px solid; BORDER-TOP: black 1px solid; BORDER-LEFT: black 1px solid; BORDER-BOTTOM: black 1px solid"
					        cellSpacing="0" cellPadding="0" width="100%" border="0">
								<!--1-->
								<tr>
									<td class="auto-style2">&nbsp;Process ID</td>
									<td class="auto-style5"><input class="inputtext" id="txtprocessid"  type="text" name="txtprocessid" runat="server" disabled><font color="#ff3333"></font>&nbsp;</td>
                                    <td class="auto-style8">&nbsp;Type</td>
									<td class="auto-style7" ><input class="inputtext" id="texttype"  type="text" name="texttype" runat="server" disabled>&nbsp;</td>								    
                                </tr>                                
                                <tr>
									<td class="auto-style2">&nbsp;Server</td>
									<td class="auto-style5"><asp:dropdownlist id="ddlservertype" Runat="server" AutoPostBack="True" Height="16px" Width="136px"></asp:dropdownlist>&nbsp;</td>
                                    <td class="auto-style8">&nbsp;Frequency</td>
									<td class="auto-style7" ><asp:dropdownlist id="ddlfrequency" Runat="server" onchange="return IfOtherreportedBySelected();" Height="16px" Width="136px"></asp:dropdownlist>&nbsp;</td>
								    
                                </tr>
                                <tr>
                                    <td class="auto-style2">&nbsp;Execution Day</td>
									<td class="auto-style7" ><asp:dropdownlist id="ddlexecutionday" Runat="server" onchange="return IfOtherreportedBySelected();">
                                        <asp:ListItem Text="Monday" Value="1"></asp:ListItem>
                                        <asp:ListItem Text="Tuesday" Value="2"></asp:ListItem>
                                        <asp:ListItem Text="Wednesday" Value="3"></asp:ListItem>
                                        <asp:ListItem Text="Thursday" Value="4"></asp:ListItem>
                                        <asp:ListItem Text="Friday" Value="5"></asp:ListItem>
                                        <asp:ListItem Text="Saturday" Value="6"></asp:ListItem>
                                        <asp:ListItem Text="Sunday" Value="7"></asp:ListItem>
									                                     </asp:dropdownlist><font color="#ff3333"></font>&nbsp;</td>
                                       <td class="auto-style8"><input type="radio" id="rdbOnceat" name="rdbOnce" value="rdoOnceat" runat="server" onclick="onOnceat();"> Once at </br>
                                           <input type="radio" id="rdbRecurring" name="rdbOnce" value="rdbRecurring" runat="server" onclick="onRecurring();">Recurring between<font color="#ff3333"></font>&nbsp;
                                       </td>
									<td class="auto-style7"><input class="inputtext" id="txtonceat" type="text" name="txtonceat " runat="server" disabled="disabled"><font color="#ff3333"></font>&nbsp;</td>
                                </tr>
								<!--2-->
								<tr>
									<td class="auto-style2">&nbsp;Repeat Every (Minutes)</td>
									<td class="auto-style7" ><input class="inputtext" id="txtrepeat"  type="text" name="txtrepeatevery" runat="server"><font color="#ff3333"></font>&nbsp;</td>
                                    <td class="auto-style8">&nbsp;Start Time</td>
									<td class="auto-style7"><input class="inputtext" id="txtstarttime"  type="text" name="txtstarttime" runat="server" disabled><font color="#ff3333"></font>&nbsp;</td>
								</tr>
								<!--3-->
								<tr>
									<td class="auto-style2">&nbsp;Previous Execution</td>
									<td class="auto-style7" ><input class="inputtext" id="txtprevious"  type="text" name="txtpreviousexecution" runat="server"><font color="#ff3333"></font>&nbsp;</td>
                                    <td class="auto-style8">&nbsp;End Time </td>
									<td class="auto-style7"><input class="inputtext" id="txtendtime"  type="text" name="txtendtime" runat="server" disabled><font color="#ff3333"></font>&nbsp;</td>
								</tr>
                                <!--4-->
								<tr>
                                    <td class="auto-style2">&nbsp;Status</td>
									<td class="auto-style7" ><asp:dropdownlist id="ddlstatus" Runat="server" onchange="return IfOtherreportedBySelected();"></asp:dropdownlist><font color="#ff3333"></font>&nbsp;</td>
									
                                    <td class="auto-style8">&nbsp;Next Execution</td>
									<td class="auto-style7"><input class="inputtext" id="txtnextexecu"  type="text" name="txtnextexecution" runat="server"><font color="#ff3333"></font>&nbsp;</td>
								</tr>
                                 <!--5-->
								
                                <!--6-->
								<tr>
									<td class="auto-style8">&nbsp;</td>
									<td class="auto-style7"></td>
                                    <td class="auto-style8">&nbsp;</td>
									<td class="auto-style7"></td>
								</tr>
                                 <!--6-->
								<tr>
                                    <td class="auto-style8">&nbsp;</td>
									<td class="auto-style7"></td>
									<td class="auto-style2"><input class="auto-style9" id="cmdupdate" accessKey="s" type="submit" value="Update" name="cmdupdate" runat="server" disabled="disabled" >&nbsp;</td>
									<td class="auto-style7"></td>
                                    <td class="auto-style8">&nbsp;</td>
									<td class="auto-style7"></td>
								</tr>
								<tr>
									<td class="auto-style2"></td>
									<td colSpan="2"> <%--<--%><%--onclick="return cmdupdate_ServerClick();"  input class="InputButton" id="cmdmodify" accessKey="m" onclick="return oncmdForValidation();"
											type="submit" value="Modify" name="cmdmodify" runat="server"> <input class="InputButton" id="cmdnew" accessKey="n" onclick="return funclear();" type="submit"
											value="New" name="cmdnew" runat="server"> <input class="InputButton" id="cmdauthority" accessKey="a" onclick="return oncmdForValidation();"
											type="submit" value="Authorise" name="cmdauthority" runat="server">--%>
									</td>
								</tr>
							</table>
						</fieldset>
					</div>
					<!-- 	    Suspicious Entity  Details  End-->
					<!-- 	    Search Entity-->
					<div>
						<fieldset><legend>Search Entity</legend>
							<table cellSpacing="2" cellPadding="0" width="100%" border="0">
                                
                                <tr>   
                                    
                                   
                                   <td class="auto-style15" ></td>
                                    <td class="auto-style10" ></td>
                                    <td ></td>
                                     <td ></td>
                                    <td class="auto-style15">&nbsp;<strong>Add New Server</strong></td>

                                    
                                   </tr>
								<tr>
									<td class="auto-style10">&nbsp;Process ID</td>
									<td class="auto-style11"><input class="inputtext" id="txtProcessSearch" style="MAXWIDTH: 80%" type="text" maxLength="255" size="40" name="txtsearchname" runat="server">&nbsp;</td>
                                    <td></td>
                                    <td></td>
                                    <td class="auto-style13">&nbsp;Server Name</td>
                                    <td class="auto-style13"><input class="inputtext" id="txtServerName" style="MAXWIDTH: 50%" type="text" maxLength="255" size="40" name="txtServerName" runat="server">&nbsp;</td>              
								</tr>
                               



								<tr>
									<%--<td><asp:label id="lblsearchmessage" Runat="server" Width="152px"></asp:label></td>--%>
									<td align="right" class="auto-style10"><input id="hdnpage" style="WIDTH: 10px" type="hidden" value="1" name="hdnpage" runat="server">
										<input id="hdnlast" style="WIDTH: 10px" type="hidden" name="hdnlast" runat="server">
										<%--<input class="inputbutton" id="cmdsearch" accessKey="e" onclick="return DateValidationForSearch()"--%>
 
								       <%-- type="submit" value="Search" name="cmdsearch" runat="server" >--%> 
									</td>
                                    <td class="auto-style11"><asp:Button ID="Button1" runat="server" class="buttons" OnClick="cmdSearch_Click" style="WIDTH: 77px" Text="Search"/>&nbsp;&nbsp;
                                        <input class="buttons" id="cmdclear" accessKey="c" onclick="return clearSearchFiled()" type="submit" value="Clear" style="WIDTH: 77px" name="cmdclear" runat="server">&nbsp;
                                    </td>
                                     <td></td>
                                    <td></td>
                                     <td class="auto-style13">&nbsp;Server IP</td>
									
                                    <td class="auto-style13"><input class="inputtext" id="txtServerIP" style="MAXWIDTH: 80%" type="text" maxLength="255" size="40" name="txtsearchname" runat="server">&nbsp;</td>
                                    <td class="auto-style13"><input class="auto-style9" id="cmdInsert" accessKey="s" type="submit" value="Insert"  style="WIDTH: 77px" name="cmdInsert" runat="server" >&nbsp;&nbsp;
                                        <input class="auto-style12" id="cmd" accessKey="s"  type="submit" value="Clear" style="WIDTH: 77px"  name="cmdclear" onclick="cmdClear_onClick()" runat="server">&nbsp;
                                    </td>
								</tr>
                                </table>
                            </fieldset>
                           
                            <table id="tblGrid"> 
				            <tr>
                            <TD style="HEIGHT: 8px" colSpan="11">
                                <asp:GridView id="GridView1" runat="server" Width="640px" ForeColor="Black" Height="132px" AutoGenerateColumns="False" AllowPaging="True" OnRowDataBound="GridView1_RowDataBound1" OnPageIndexChanging="GridView1_PageIndexChanging" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1" HorizontalAlign="Center" ><%--HorizontalAlign="Center" OnPageIndexChanged="DataGrid_PageChange"--%>
									        <%--<SelectedItemStyle BackColor="LightGray"></SelectedItemStyle>OnItemCommand="DataGrid_ItemCommand"  OnPageIndexChanged="DataGrid_PageChange"
									        <ItemStyle Font-Size="Smaller" Width="10%" BackColor="#AABBCC"></ItemStyle>
									        <HeaderStyle Font-Bold="True" BackColor="Silver"></HeaderStyle>--%>
									        <Columns>
										        <%--<asp:TemplateColumn></asp:TemplateColumn>--%>
                                              <%--  <asp:BoundField DataField="SR_NO" HeaderText="SR_NO"></asp:BoundField>--%>
                                                <%-- <asp:BoundColumn DataTextField="SR_NO" HeaderText="SR_NO" CommandName="select"></asp:BoundColumn>--%>
										        <asp:BoundField DataField="BGJOB_ID" HeaderText="Process ID"></asp:BoundField>
										        <asp:BoundField DataField="BGJOB_NAME" HeaderText="ACTIVITY" ></asp:BoundField>
										        <asp:BoundField DataField="ALLOWED_FROM_SERVER_ID" HeaderText="SERVER_ID"></asp:BoundField>
										        <asp:BoundField DataField="SERVER_NAME" HeaderText="SERVER_NAME"></asp:BoundField>
                                                <asp:BoundField DataField="FREQUENCY_CD" HeaderText="FREQ_CD"></asp:BoundField>
										        <asp:BoundField DataField="FREQUENCY_DESCRIPTION" HeaderText="FREQ_DESC"></asp:BoundField>
                                                <asp:BoundField DataField="FREQUENCY_INTERVAL_MINUTES" HeaderText="FREQ_INTERVAL_MIN"></asp:BoundField>
                                                <asp:BoundField DataField="EXCEUTION_DAY" HeaderText="EXCEUTION_DAY"></asp:BoundField>
										        <asp:BoundField DataField="ONCE_AT" HeaderText="ONCE_AT"></asp:BoundField>
                                                <asp:BoundField DataField="START_TIME" HeaderText="START_TIME"></asp:BoundField>
                                                <asp:BoundField DataField="END_TIME" HeaderText="END_TIME"></asp:BoundField>
										        <asp:BoundField DataField="LAST_EXECUTION_DATE" HeaderText="LAST_EXECUTION_DATE"></asp:BoundField>
                                                <asp:BoundField DataField="NEXT_EXECTUION_DATE" HeaderText="NEXT_EXECTUION_DATE"></asp:BoundField>
                                                <asp:BoundField DataField="CURRENT_STATUS_CD" HeaderText="CURRENT_STATUS_CD"></asp:BoundField>
                                                <asp:BoundField DataField="BGJOBS_STATUS_DESCRIPTION" HeaderText="STATUS"></asp:BoundField>
										        <asp:BoundField DataField="ID" HeaderText="ID"></asp:BoundField>
                                                <asp:BoundField DataField="MODIFIED_BY" HeaderText="MODIFIED_BY"></asp:BoundField>
										        <asp:BoundField DataField="MODIFIED_ON" HeaderText="MODIFIED_ON"></asp:BoundField>
																			        </Columns>
                               
								        <%--	<PagerStyle NextPageText="Next &amp;gt;" PrevPageText="&amp;lt; Previous "></PagerStyle>--%>
                                
								        <EditRowStyle HorizontalAlign="Center" />
                                    <EmptyDataRowStyle HorizontalAlign="Center" />
                                    <HeaderStyle HorizontalAlign="Center" />
                                    <PagerStyle HorizontalAlign="Center" />
                                    <SortedAscendingCellStyle HorizontalAlign="Center" />
                                
								        </asp:GridView></TD>
                   
                            </tr>
                   </table> 
                                                      
                            </div>
			</form>
			
		</div>
        
            
	</BODY>
</HTML>


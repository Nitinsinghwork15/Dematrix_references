<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmClientLoanRequestProcess.aspx.cs" Inherits="eDPBOS.NSDL.frmClientLoanRequestProcess" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html>
<head>
    <title></title>
    </head>
	       <meta content="Microsoft Visual Studio .NET 7.1" name="GENERATOR"/>
		<meta content="C#" name="CODE_LANGUAGE"/>
		<meta content="JavaScript" name="vs_defaultClientScript"/>
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema"/>
		<link href="css/eDPBOSS.css" type="text/css" rel="stylesheet"/>
		<link href="css/menu.css" type="text/css" rel="stylesheet"/>
		<script type="text/javascript" lang="Javascript" src="../core/scripts/menu.js"></script>
		<script  type="text/javascript" lang="Javascript" src="../core/scripts/maskcontrols.js"></script>
		<script type="text/javascript" lang="Javascript" src="../core/scripts/util.js"></script>
		<script type="text/javascript" lang="Javascript" src="scripts/util.js"></script>
    <script type="text/javascript">
        <!-- -->
        function onLoad() {
            InitializeMenuArea();
            var genericMask = ",.[]!@#$%^&*_\\'{}<>?+=|-/\"";
            
            document.getElementById("txtClientId").onkeypress = new Function("eventHandler('NUMBER','" + genericMask + "');");

        }
        function cmdSearchClient_OnClick() {
            var retVal;
            retVal = window.showModalDialog("FrameBOClientHelpList.htm");
            if (retVal != null) {
                    document.getElementById("txtClientId").value = retVal.ClientId;
                    document.getElementById("txtClientName").value = retVal.FirstHolderName;
                
            }
        }
        function ValidationForSearch()
        {
            /* Validation removed as per QA mantis Issue
            if (document.getElementById("txtClientId").value == "") {
                alert("Please enter Client Id");
                return false;
            }
            else {
                var clientid=document.getElementById("txtClientId").value;
                if (clientid.length < 8)
                {
                    alert("Invalid Client Id");
                    return false;
                }
            }
            return true;
            */
        }
        function CancelValidation() {
            if (document.getElementById("hdnLoanReqId").value != "" && document.getElementById("hdnClientid").value != "") {
                var bConfirmMsg = confirm("Do you want cancel loan Request Id:" + document.getElementById("hdnLoanReqId").value);
                if (!bConfirmMsg) {
                    return false;                    
                }
                return true;
            }            
        }
        
        function ProcessValidation() {
            if (document.getElementById("hdnLoanReqId").value != "" && document.getElementById("hdnClientid").value != "") {
                var bConfirmMsg = confirm("Do you want process loan Request Id:" + document.getElementById("hdnLoanReqId").value);
                if (!bConfirmMsg) {
               
                    return false;                    
                }
              
                return true;
            }            
        }

        function onClear() {
            document.getElementById("hdnLoanReqId").value = "";
            document.getElementById("hdnClientid").value = "";
            document.getElementById("txtClientId").value = "";
            document.getElementById("txtClientName").value = "";
            document.getElementById("ddlStatus").value = "0";
        }
        function ClientId_OnChange() {
            document.all("txtClientName").value = "";

            if (!GET_DECRIPTION_FOR_CODE('ISSUESLIP', 'HOLDER', document.all("txtClientId").value, 'txtClientName')) {
                return false;
            }
        }

    </script>

	<body onload="onLoad()">
		<div style="Z-INDEX: 1; POSITION: absolute; WIDTH: 94%; VISIBILITY: visible; TOP: 5px; LEFT: 50px">
			<form id="Form1" method="post" runat="server">
    	        <asp:label id="lblTitle" runat="server" Width="264px" CssClass="pagetitle" BackColor="Transparent">Client Loan Request Process</asp:label>
				<br>   
                <asp:label id="lblMessage" runat="server" Font-Bold="True" Font-Size="10" Width="80%"></asp:label>             
                <div>
                <div style="WIDTH: 100%;">
					<div style="WIDTH: 50%; FLOAT: left">
						<fieldset><legend>Information</legend>
							<TABLE id="inputTbl" width="100%">
                                <tr>
                                    	<td align="left" width="20%">Client Id</td>
									<td align="left"><input class="inputtext" id="txtClientId" style="HEIGHT: 20px" tabIndex="1" maxLength="8"
											size="10" name="txtFromClientId" runat="server" onchange = "ClientId_OnChange();">
										<INPUT class="InputButton" id="cmdSearchFromClient" style="WIDTH: 20px; HEIGHT: 20px" onclick="cmdSearchClient_OnClick('cmdSearchFromClient');"
											tabIndex="2" type="button" value="..." name="cmdSearchClient">
                                        <input class="inputtext"  id="txtClientName" style="width:220px; HEIGHT: 20px" tabIndex="3" readonly
											 name="txtClientName" runat="server" ><font color="#ff3333">*</font>
									</td>

                                </tr>
                                <tr>
                                    <td align="left" width="20%">Status</td>
                                    <td>
                                        <select id="ddlStatus" runat="server">
                                            <option value="0">All</option>
                                          <option value="1001">Captured At BO</option>
                                          <option value="1002">Released at BO</option>
                                          <option value="1003">Cancelled at BO</option>
                                          
                                        </select>
                                    </td>
                                </tr>
								<TR>
                                    <TD align="right" colSpan="4"><INPUT class="inputbutton" tabindex="20" id="cmdSearch" accessKey="e" onclick="   return ValidationForSearch();"
											type="submit" value="Search" name="cmdSearchClient" runat="server" onserverclick="cmdSearch_ServerClick">&nbsp;<INPUT class="inputButton" id="cmdClear" accessKey="c" onclick="return onClear()" type="button"
											value="Clear" name="cmdClear" Width="90" Height="20" tabindex="21">&nbsp;
									</TD>
                                    </TR>
                                </TABLE>
                            </fieldset>
                        </div>
                     </div>
                    <br />
                    <div style="WIDTH: 100%; >
						
							<TABLE id="tblSearch" width="100%">                          							
								<TR>
									<td colSpan="4"><asp:label id="lblSearMessage" runat="server" Width="100%"></asp:label></td>
								</TR>
								<TR id="trsearchbuttons" runat="server" visible="false">
									<TD align="left" colSpan="4"><asp:button id="cmdFirst"  accessKey tabIndex=22 runat="server" Width="20px" CssClass="InputButton" Text="<<" Height="20px" OnClick="cmdFirst_Click1"></asp:button>&nbsp;
										<asp:button id="cmdPrev" tabindex="23" accessKey="<" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text="<" OnClick="cmdPrev_Click1"></asp:button>Page:<asp:label id="lblcurr" runat="server" Width="15px"></asp:label>Of
										<asp:label id="lbltotal" runat="server" Width="15px"></asp:label><asp:button id="cmdNext" accessKey=">" tabindex="24" runat="server" Width="20px" CssClass="InputButton"
											Height="20px" Text=">" OnClick="cmdNext_Click1"></asp:button>&nbsp;
										<asp:button id="cmdLast" accessKey  tabIndex=25 runat="server" Width="22px" CssClass="InputButton" Text=">>" Height="20px" OnClick="cmdLast_Click1"></asp:button>
										<asp:label id="lblTotRecs" runat="server" Width="100%"></asp:label><INPUT id="hdnlast" type="hidden" size="1" name="hdnlast" runat="server">
										<INPUT id="hdnpage" type="hidden" size="1" value="1" name="hdnpage" runat="server">
									</TD>
								</TR>
								<TR>
                                    <TD ><asp:xml id="XmlClientLoanProcess" runat="server" TransformSource="css/ClientLoanDetails.xslt"></asp:xml></TD>

                                 </TR>
                                <tr>
                                    <td align="right" colSpan="4">
                                        <asp:Button runat="server" Text="Process" CssClass="InputButton" Visible="false" OnClientClick="return ProcessValidation();"  ID="btnProcessLoan" OnClick="btnProcessLoan_Click"  ></asp:button>
                                        <asp:Button runat="server" Text="Cancel" CssClass="InputButton" ID="btnCancelLoan" Visible="false" OnClientClick="return CancelValidation();" OnClick="btnCancelLoan_Click" ></asp:button>
                                        
                                        <input type="hidden" id="hdnLoanReqId" runat="server" />
                                        <input type="hidden" id="hdnClientid" runat="server" />
                                    </td>
                                </tr>
                                </TABLE>                            
                    </div>
              </div>
            </form>
    </div>
</body>
</html>

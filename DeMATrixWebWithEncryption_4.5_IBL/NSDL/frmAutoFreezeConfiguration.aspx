<%@ Page language="c#" Codebehind="frmAutoFreezeConfiguration.aspx.cs" AutoEventWireup="false" Inherits="eDPBOS.NSDL.frmAutoFreezeConfiguration" %>
<%@ Register TagPrefix="iewc" Namespace="Microsoft.Web.UI.WebControls" Assembly="Microsoft.Web.UI.WebControls" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Configuration Setting</title>
    		<meta name="GENERATOR" content="Microsoft Visual Studio 7.0">
		<meta name="CODE_LANGUAGE" content="C#">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK rel="stylesheet" type="text/css" href="css/eDPBOSS.css">
		<LINK rel="stylesheet" type="text/css" href="css/menu.css">
		<SCRIPT language="Javascript" src="scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="scripts/Masking.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<script>
            function cmdClear_onClick()
		    {		
                    document.all("txtFreezeAmountLimit").value = "";
                    document.all("txtNoOfPostDate").value = "";
					document.getElementById("lblMessage").innerText = "";
            }
            function addhandlers(f)
		    {		
			    for(var i = 0; i < f.length; i++)
			    {	
				    var e = f[i];             
			 
	 	            if ((e.name == "txtFreezeAmountLimit") || (e.name == "txtNoOfPostDate"))			 
			        {  
					    e.onkeypress = new Function ("eventHandler('NUMBER','')") ;	
					    continue;
				    }  
			    }
		    }		
        </script>
</head >

    <body onload="InitializeMenuArea();addhandlers(document.all);" topMargin="0">
    <INPUT style="WIDTH: 18px; HEIGHT: 19px" id="hdnHelpFileName" value="Help/1033/ps_p10_A_ManageUsers.htm" size="1" type="hidden">
    <DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 0px" DESIGNTIMEDRAGDROP="1141">
    <FORM id="Form1" runat="server">
	    <TABLE id="Table2" style="BORDER-RIGHT: 1px solid; BORDER-TOP: 1px solid; BORDER-LEFT: 1px solid; WIDTH: 300px; BORDER-BOTTOM: 1px solid; HEIGHT: 99px"
									cellSpacing="0" cellPadding="0" border="0" >		
            <TBODY>
					<TR>
						<TD><asp:label id="lblTitle" runat="server" Width="533px" Font-Size="X-Small" Font-Bold="True"
								CssClass="pagetitle"></asp:label></TD>
					</TR>
					<TR>
						<TD><asp:label id="lblMessage" runat="server" Width="527px" CssClass="LabelError" EnableViewState="False"
								ForeColor="Red"></asp:label></TD>
					</TR>
					
        <TR>
							<TD style="HEIGHT: 23px" colSpan="5"><asp:label id="Label1" runat="server" Font-Bold="True" Font-Size="X-Small" CssClass="pagetitle"
									Width="328px" Height="20px">Freeze-Unfreeze</asp:label></TD>
                             
             
						</TR>
                   
		
				<TR>
					
                    
					<TD style="HEIGHT: 12px" vAlign="top" colSpan="4"><INPUT  style="WIDTH: 45px; HEIGHT: 18px" id="selectedItem" size="100" type="hidden" name="selectedItem"
							runat="server"></TD>
				</TR>

			

    <TR>
							<TD>&nbsp;&nbsp;&nbsp;Freeze Amount Limit<INPUT class="inputText" id="txtFreezeAmountLimit" style="WIDTH: 200px; HEIGHT: 20px; margin-left: 110px; margin-bottom: 0px;" tabIndex="2"
													type="text" maxLength="20" name="txtAdhocShortDesc1" runat="server" size="20"> </TD>
							
                 <TD style="HEIGHT: 17px">&nbsp;</TD>
        <TD></TD>
                   </TR>
                 <TR>
	
        <TD>&nbsp;&nbsp;&nbsp;No. of days after Post Due Date  
            <INPUT class="inputText" id="txtNoOfPostDate" style="WIDTH: 200px; HEIGHT: 20px; margin-left: 45px;" tabIndex="2"
													type="text" maxLength="20" name="txtAdhocShortDesc" runat="server"><TD style="HEIGHT: 17px">&nbsp;</TD>
            			
                                
							</TD>
        </TR>
        
                <TR>
                    <TD> </TD>
                    <TD> </TD>
            </TR>
                <TR>
                    <TD> </TD>
                    <TD> </TD>
            </TR>
        <TR>				
							
							<TD align="right" colSpan="4"><asp:button accessKey="E" id="btnSave" runat="server" Width="80px" CssClass="InputButton"
									Height="20px" CausesValidation="False" Text="Update" OnClick="btnSave_Click"></asp:button>&nbsp;&nbsp;&nbsp;&nbsp;<INPUT accessKey="C" style="WIDTH: 80px; HEIGHT: 20px" id="cmdClear" class="InputButton"								
                                        onclick="cmdClear_onClick()" value="Clear" type="button" name="cmdClear"></TD>
						</TR>
                </TBODY>
            </TABLE>
    </form>
    </DIV>        
</body>
</html>

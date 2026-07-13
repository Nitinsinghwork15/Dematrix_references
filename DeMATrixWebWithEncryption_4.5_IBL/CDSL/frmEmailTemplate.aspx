
<%@ Page Language="C#" CodeBehind="frmEmailTemplate.aspx.cs" AutoEventWireup="false" ValidateRequest="false" Inherits="eDPBOS.CDSL.frmEmailTemplate" %>


<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML xmlns="http://www.w3.org/1999/xhtml">




	<HEAD>
        <LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
         <title></title>
     <%--  <META content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<META content="C#" name="CODE_LANGUAGE">
		<META content="JavaScript" name="vs_defaultClientScript">
		<META content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
		<LINK href="css/menu.css" type="text/css" rel="stylesheet">
		<LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT type="text/javascript">


            function body_onload() {
                var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                //if(document.all("txtFDate").value == "dd/mm/yyyy")
                //	document.all("txtFDate").value = businessdate;
            }
       </SCRIPT>
   --%>
    
</HEAD>

<body language="javascript" onload="InitializeMenuArea();body_onload();">
      <META content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<META content="C#" name="CODE_LANGUAGE">
		<META content="JavaScript" name="vs_defaultClientScript">
		<META content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT type="text/javascript" language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		<SCRIPT type="text/javascript">


            function body_onload() {
                var businessdate = window.parent.frames("Header").document.all('lblNSDLBusinessDate').innerText;

                //if(document.all("txtFDate").value == "dd/mm/yyyy")
                //	document.all("txtFDate").value = businessdate;
            }
       </SCRIPT>
   <style>
        #narrow {
            width: 30%;
            float: left;
            position: absolute;
        }
        .parent
        {
            background-color:aliceblue;
        }
        .buttons {
            width: 75px;
            margin-top: 25px;
            margin-right: 10px;
            margin-bottom: 25px;
        }

        #wide {
            flex: 1;
            width: 70%;
            float: right;
        }

        .heading {
           
    border-bottom: 1px solid black;
    padding-bottom: 1rem;
    height: 40px;
    text-align: center;
    font-size: 18px;
    color: darkblue;
    background-color: aliceblue;
    margin-bottom:11px;
}

        

        .label-sty {
            font-size:16px;
        }
    </style>

   <DIV style="Z-INDEX: 1; LEFT: 45px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
		
    <form id="form1" runat="server">
      
            <div class="parent">
                <div class="heading"><span>Email Body Templates</span></div>
                <div id="narrow">
                    <asp:Label ID="lblMessage" runat="server" Width="476px" ForeColor="#C00000"></asp:Label>

                   <asp:Label ID="Label5" runat="server" Text="Available Templates" class="label-sty"></asp:Label>

                    <asp:ListBox ID="lstTemplates" runat="server" Height="238px" Width="298px" AutoPostBack="true"></asp:ListBox>

                    <p>

                     <asp:Label ID="label6" runat="server" Text="Column Tags"  class="label-sty"></asp:Label><br />


                    </p>
                    
                    <asp:ListBox ID="lstTemplateFields" runat="server" Height="217px" Width="305px"></asp:ListBox>
                    <asp:Button ID="cmdRight1" Style="position: absolute" runat="server" Text=">>" />
                </div>

                <div id="wide">

                        <asp:Label ID="Label1" runat="server" Text="MessageDetails"  class="label-sty"></asp:Label>



                    <table id="Table2" cellspacing="0" cellpadding="0" width="100%" border="0">
                        <tr>
                            <td style="height: 24px">&nbsp;<b><asp:Label ID="Label2" runat="server" Text="TemplateName"></asp:Label></b></td>
                        </tr>
                        <tr>
                            <td>
                                <asp:TextBox ID="txtTemplateName" runat="server" Width="319px"></asp:TextBox></td>
                        </tr>


                       
                            
                            <tr>
                                <td>
                                    
                                        <asp:Label ID="Label3" runat="server" Text="Subject"  class="label-sty"></asp:Label>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:TextBox ID="txtSubject" runat="server" Width="319px"></asp:TextBox>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <asp:TextBox ID="txtBodyText" runat="server" TextMode="MultiLine" Height="350px" Width="620px"></asp:TextBox>


                                </td>
                            </tr>
                            <%-- </TABLE>--%>
                        

                    </table>


                    <asp:Button class="buttons" ID="cmdnew" runat="server" Text="New" />


                    <asp:Button ID="cmdSave" class="buttons" runat="server" Text="Update" />


                    <asp:Button ID="cmdDelete" class="buttons" runat="server" Text="Delete" />

                   <%-- <asp:Button ID="cmdClose" class="buttons" runat="server" Text="Close" />--%>



                </div>
            </div>

        
    </form>
       </DIV>
</body>
</html>


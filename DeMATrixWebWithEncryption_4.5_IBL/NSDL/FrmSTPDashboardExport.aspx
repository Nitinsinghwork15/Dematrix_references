
<%@ Page Language="C#" CodeBehind="FrmSTPDashboardExport.aspx.cs" ValidateRequest="false" AutoEventWireup="true" Inherits="eDPBOS.NSDL.FrmSTPDashboardExport" %>


<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN" >
<HTML xmlns="http://www.w3.org/1999/xhtml">


<%--<html xmlns="http://www.w3.org/1999/xhtml">
--%>

    <script type='text/javascript'>


</script>

<head runat="server">
    <title></title>
    <meta content="Microsoft Visual Studio 7.0" name="GENERATOR">
		<meta content="C#" name="CODE_LANGUAGE">
		<meta content="JavaScript" name="vs_defaultClientScript">
		<meta content="http://schemas.microsoft.com/intellisense/ie5" name="vs_targetSchema">
		<SCRIPT language="Javascript" src="./scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/menu.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/util.js"></SCRIPT>
		<SCRIPT language="Javascript" src="../core/scripts/maskcontrols.js"></SCRIPT>
		

    <LINK href="css/eDPBOSS.css" type="text/css" rel="stylesheet">
        <LINK href="css/menu.css" type="text/css" rel="stylesheet">
        <LINK href="css/tabsheet.css" type="text/css" rel="stylesheet">
		
    <script>



function addhandlers(f) {

debugger;

    for(var i = 0; i < f.length; i++)

      {
         var e = f[i];

             // Dates        
        if (e.name == "txtDateForm")
			{        
					
				e.onkeydown = new Function("date_onkeydown();");						
			}

         if (e.name == "txtDateTo")
			{        
					
				e.onkeydown = new Function("date_onkeydown();");						
			}
      }



       
  }
function bodyOnload()
	{
debugger;


    

	InitializeMenuArea();
	addhandlers(document.all);
	
	}




    </script>


    
    <style>
        /*#narrow {
            width: 30%;
            float: left;
            position: absolute;
        }*/
        .parent
        {
            background-color:aliceblue;
        }
        .buttons {
            width: 75px;
            margin-top: 25px;
            margin-left: 10px;
            margin-bottom: 25px;

            float :right;
        }

        #wide {
            flex: 1;
            width: 100%;
            float: right;
        }

        .form-left {
                    float: left;
                    width: 50%;
                   }
        .form-Right{

                     float:right;
                     width: 50%;
                   }

        .form-label {
                     width: 90px;
                     display: inline-block;
                    }

        .ui-widget input, .ui-widget textarea, .ui-widget select,
        .textbox-large {
                         margin: 0 2px 3px 2px;
                       }


        .grid-header a 
{ 
  color: grey; 
  font-weight: bold;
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
        .auto-style3 {
            height: 151px;
            width: 98%;
            margin-top: 0px;
        }
        .auto-style4 {
            width: 122px;
            display: inline-block;
        }
        .auto-style9 {
            /*border-bottom: 1px solid black;*/
            padding-bottom: 1rem;
            height: 21px;
            font-size: 18px;
            color: darkblue;
            background-color: aliceblue;
            margin-bottom: 11px;
            width: 1264px;
        }
        .auto-style10 {
            width: 123px;
            display: inline-block;
        }
        .auto-style11 {
            margin-top: 0px;
            
        }
        .auto-style13 {
            width: 41%;
        }
        .auto-style14 {
            width: 1274px;
            height: 211px;
            overflow: scroll;
        }
        .auto-style15 {
            height: 56px;
        }
        .auto-style20 {
            background-color : white;
            border : 1px solid #4D4A46;
            color : windowtext;
            font-family : Verdana, Arial, Helvetica;
            width: 96px;
        }
        .auto-style21 {
            background-color : white;
            border : 1px solid #4D4A46;
            color : windowtext;
            font-family : Verdana, Arial, Helvetica;
            width: 102px;
        }
        </style>

</head>
<%--<body onload="body_onload()" style="background-color: aliceBlue">
--%>
   
    <body onload=" bodyOnload();">

    <%--<body onload="bodyOnload()">--%>
        <DIV style="Z-INDEX: 1; LEFT: 50px; VISIBILITY: visible; WIDTH: 95%; POSITION: absolute; TOP: 5px">
		
          <form id="form1" runat="server">


      
            <div class="parent">
               <asp:Label ID="lblMessaged" runat="server" Width="476px" ForeColor="#C00000"></asp:Label>

                <div class="auto-style9">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <asp:label id="lblTitle" runat="server" Font-Bold="True" Font-Size="Medium" Width="168px" CssClass="PageTitle">STP Dashboard</asp:label>

                </div>
				 <asp:panel style="border: 1px solid #808080 ; " 
                     id="pan" runat="server" Width="1265px" Height="115px">
	
                <div id="wide" class="auto-style3">

                   

                     <div class="auto-style15">
                          
                        <label class="auto-style4" for="OptDashboardType">
                           <br />
                           Dashboard</label>
                           <asp:radiobuttonlist id="OptDashboardType" runat="server" Width="388px" AutoPostBack="true"  RepeatDirection="Horizontal" tabIndex="1" OnSelectedIndexChanged="OptDashboardType_SelectedIndexChanged">
								<asp:ListItem Value="N" >Import Dashboard</asp:ListItem>
								<asp:ListItem Value="M" Selected="True">Export Dashboard</asp:ListItem>
								
							</asp:radiobuttonlist>
                           <br />

                           <br />

                    </div>

                       

                    <div class="form-group form-left">
                          
                        <label class="auto-style4" for="txtDateForm">
                           <br />
                           Export From Date</label>
                        <asp:TextBox ID="txtDateForm" runat="server"  style="width: 100px; height: 19px" tabindex="1" 
                            maxlength="10" size="8" value="dd/mm/yyyy"></asp:TextBox>

                     <%-- onchange="addhandlers(this)"--%>

                      

                        <label class="" for="txtDateTo">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Export To Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </label>
                        
                        <asp:TextBox ID="txtDateTo" runat="server"  style="width: 99px; height: 19px" tabindex="1" 
                            maxlength="10" size="8" value="dd/mm/yyyy"></asp:TextBox>

                       <%--onchange="addhandlers(this)"--%>
                           <br />

                           <br />

                    </div>


                   <%-- <div class="form-group form-left">
                          
                        <label class="auto-style4" for="txtDateForm">
                           <br />
                           Export Form Date</label>

                    <INPUT class="auto-style20" id="txtDateForms" type="text" maxLength="10" size="8" value="dd/mm/yyyy" name="txtDateForms" runat="server">
					
                             <label class="" for="txtDateTos">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Export To Date&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </label>
                        
                      <INPUT class="auto-style21" id="txtDateTos" type="text" maxLength="10" size="7" value="dd/mm/yyyy" name="txtDateTos" runat="server">

                       
                           <br />

                           <br />

                    </div>--%>
                    


                    <div class="auto-style13">
                        <label class="auto-style10" for="ddlStatus">
                        <br />
                        Status</label>
                       
                     <asp:DropDownList id="ddlStatus" runat="server" Width="110px" Height="20px" tabIndex="3">
				     <asp:ListItem Value="ALL">ALL</asp:ListItem>
					 <%--<asp:ListItem Value="C">Success</asp:ListItem>--%>
                     <asp:ListItem Value="C">Exported</asp:ListItem>
					<%-- <asp:ListItem Value="E">Exported</asp:ListItem>--%>                        
                     <asp:ListItem Value="E">Inprogress</asp:ListItem>                                <%-- mayur--%>
					 <asp:ListItem Value="F">Fail</asp:ListItem>
		             </asp:DropDownList>
                        <br />
                  </div>       
                            

                     <%--<div class="form-group form-left">
                        <label class="auto-style4" for="ddlFileName">FileName</label>                    
                          <asp:DropDownList ID="ddlFi" runat="server" Width="390px" Height="20px" tabIndex="3">   
                              <asp:ListItem Value="0">ALL</asp:ListItem>
                          </asp:DropDownList>
                    </div>--%>

                    <div class="form-group form-left">
                        <label class="auto-style4" for="ddlBatch">Batch No</label>                    
                          <asp:DropDownList ID="ddlBatchs" runat="server" Width="390px" Height="20px" tabIndex="3">   
                              <asp:ListItem Value="0">ALL</asp:ListItem>
                          </asp:DropDownList>
                        <br />
                        <br />
                    </div>

                    <div class="form-group form-lef">
                        <label class="auto-style4" for="ddlExportType">Export Type</label>
                        

                          <asp:DropDownList ID="ddlExportType" runat="server" Width="390px" Height="20px" tabIndex="3">  
                             <asp:ListItem Value="0">ALL</asp:ListItem>
                          </asp:DropDownList>
                    </div>



                    
                            
                           <asp:Button ID="cmdClear" class="buttons" runat="server" OnClick="cmdClear_Click" Text="Clear" Width="67px" />
                    <asp:Button ID="cmdSearch" class="buttons" runat="server" OnClick="cmdSearch_Click" Text="Search" Width="67px" />
                         


                 </asp:panel>


                               
                
                    
                         </br>

                
            
        <asp:panel style="border: 1px solid #808080; " 
    id="Panel1" runat="server" Width="1265px" Height="220px">

            <br>
      </br>

            <div class="auto-style14">
            <asp:GridView ID="STPGridView1"   runat="server" Width="1257px" Height="100px" AllowPaging="True" OnPageIndexChanging="STPGridView1_PageIndexChanging" OnSelectedIndexChanged="STPGridView1_SelectedIndexChanged" CssClass="auto-style11">
                <HeaderStyle BackColor="Silver" BorderColor="#003300" />
                <RowStyle BackColor="#BDD0E7" BorderColor="#003300" />
            </asp:GridView>
           </div>







          
            </asp:panel> 
        </div>
        
    </form>
        </DIV>

</body>
</html>


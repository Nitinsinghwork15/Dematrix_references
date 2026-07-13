<%@ Page language="c#" %>
<%@ Import Namespace="System.Xml"%>
<%@ Import Namespace="eDPBOS"%>
<script runat="server" ID="Script1">
string ErrMsg ="";
private void Page_Load(object sender, System.EventArgs e){
	Sess S = (Sess)Session["S"];
	if(S==null){
		S = new Sess();	
	}
	Session["S"] = S;	
	string Error = ""+ Request["Error"];
	string UserName  = "" + Request["userName"]; 
	string Password = "" + Request["password"]; 	
	try{
		if(Error.Equals("null")){		
			//Logon LogonObj = new Logon(S, UserName, Password);
			UserManager CurrUser = new UserManager();
			Response.Redirect(CurrUser.IsValid(S, UserName, Password));
			//Response.Write(CurrUser.IsValid(S, UserName, Password));
			//Response.End();
		}		
		else if(!Error.Equals("")){		
			ErrMsg = Error;
			Response.Write("<script>function PutLogonError(ErrMsg){");
			Response.Write("var ErrorNode = document.getElementById(\"ErrorLogon\");");
			Response.Write("if(ErrorNode != null)ErrorNode.innerText = ErrMsg;}</scr" + "ipt>");
			Response.Write("<script>PutLogonError('" + ErrMsg+ "');</scr" + "ipt>");
		}
	}
	catch(Exception E){}
}
</script>
<HTML>
	<HEAD>
		<META NAME="GENERATOR" Content="Microsoft Visual Studio 7.0">
		<SCRIPT src="../coreJs/logon.js" language="javascript"></SCRIPT>
		<TITLE></TITLE>
	</HEAD>
	<BODY>
		<table width="100%" height="100%" cellpadding="5" cellspacing="0" border="0" ID="Table1">
			<tr>
				<td valign="top" width="88%" align="center">
					<form action="LogonDefault.aspx?Error=null" method="post" ID="Form1">
						<br />
						<br />
						<p>
							<font face="Verdana" size="1">Username</font>
							<br />
							<input name="userName" maxlength="25" size="14" ID="Text1" />
						</p>
						<p>
							<font face="Verdana" size="1">Password </font>
							<br />
							<input name="password" maxLength="25" size="14" type="password" ID="Password1" />
						</p>
						<input name="submit" value="Submit" type="submit" ID="Submit1" />
						<p>
							<br />
							<font face="Verdana" size="1" id="ErrorLogon" color="red">
								<%=ErrMsg%>
							</font>
						</p>
					</form>
				</td>
			</tr>
		</table>
	</BODY>
</HTML>

using System;
using System.Collections;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Web;
using System.Web.SessionState; 
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using System.Xml ; 

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for ClientChargesBankMngr.
	/// </summary>
	
		
	public class ClientChargesBankMngr : System.Web.UI.Page
	{
		protected System.Data.SqlClient.SqlConnection oSYSCon ;
		protected System.Data.SqlClient.SqlConnection oCDSLCon;
		private eDPBOS.ConnectionManager oConnMngr = null ; 
		private eDPBOS.ConnectionManager oCDSLMngr = null ; 
		private eDPBOS.UserSession oUserSession = null ;
		private bool bSessionExpired=false;
		protected string strUserId ;  
		protected int PageSize = 20 ;
		protected System.Data.DataView  oDVTransactionStatus;
		protected System.Web.UI.HtmlControls.HtmlTable pnlChgDetails;
		protected System.Web.UI.WebControls.TextBox txtClientName;
		protected System.Web.UI.WebControls.TextBox txtClientId;
		protected System.Web.UI.WebControls.TextBox txtShortName;
		protected System.Web.UI.WebControls.TextBox txtAcctId;
		protected System.Web.UI.WebControls.CheckBoxList chkLstAcctType;
		protected System.Web.UI.WebControls.Label lblStatus;
		protected System.Web.UI.WebControls.DropDownList lstStatus;
		protected System.Web.UI.WebControls.TextBox txtFromDate;
		protected System.Web.UI.WebControls.TextBox txtToDate;
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.Button cmdPrev;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.WebControls.Xml XmlChrgsBnkClientAcct;
		protected System.Web.UI.WebControls.TextBox txtAcctNumber;
		protected System.Web.UI.WebControls.TextBox txtBank;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchClientAcct;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlTable pnlSrchRslt;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkSaveRecord;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSaveClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtfirstHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden htxtLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSecondHolderName;
		protected System.Web.UI.HtmlControls.HtmlSelect lstChrBankAccntType;
		protected System.Web.UI.HtmlControls.HtmlInputText txtThirdHolderName;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSaveBranch;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSaveMICR;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSaveAdd1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSaveAdd2;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSaveAdd3;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSavePIN;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrvClient;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNxt;
		protected System.Web.UI.HtmlControls.HtmlTableRow pnlSearchButton;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdLast;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdFirst;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAcctOpeningDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtAcctClosingDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtStatus;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastPage;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDpId1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtDpId2;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnFilterFlag;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdToggleFilter;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Data.DataSet dsClientAccountList;
		

        private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}	
		private void Page_Load(object sender, System.EventArgs e)
		{
			
			//this.txtClientId.Attributes.Add("onchange","addZerosToLeft(this)");
			// Put user code to initialize the page here
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );		
			oCDSLMngr = new eDPBOS.ConnectionManager (Application["CDSL_DB_SERVER"].ToString() 
				,Application["CDSL_DATABASE"].ToString() );							
			oUserSession = (UserSession)Session["USER_SESSION"];		
			if(oUserSession == null) 
			{
				///this.lblMsg.Text = "Session expired.<br>";
				///this.lblMsg.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";								
				bSessionExpired = true;
				return;
			}		
			else
			{
				oConnMngr.ClearError(); 			
				oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				oCDSLCon = oCDSLMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());						
				eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
				oUser.DataConnection = this.oSYSCon;
				oUser.Initilize();
				if(!oUser.UpdateUserSession(ref oUserSession))
					Session["USER_SESSION"] = oUserSession;
				strUserId = this.oUserSession.UserId.ToString();   		
			}			
			if(oSYSCon == null )
			{		
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}					
			if(!Page.IsPostBack)
			{
				
				StatusBind();	
				///OD:Charges Bank Accnt Type   
				BOMaster Bomaster = new BOMaster(); 
				Bomaster.DataConnection =this.oSYSCon;			
				this.lstChrBankAccntType.Items.Clear();  
				System.Collections.Specialized.NameValueCollection oCBankAccntTypes 
					= new System.Collections.Specialized.NameValueCollection();
				oCBankAccntTypes = Bomaster.GetChargeBankAccntTypes(); 

				System.Web.UI.WebControls.ListItem  oAccountType = new ListItem();   
				oAccountType.Text = "";
				oAccountType.Value = "-1";
				this.lstChrBankAccntType.Items.Add(oAccountType);  				

				for (int i=oCBankAccntTypes.AllKeys.Length-1  ;i>=0; i--)			
				{
					oAccountType = new ListItem();   
					oAccountType.Text = oCBankAccntTypes.GetKey(i);
					oAccountType.Value = oCBankAccntTypes.GetValues(i)[0].Trim(); 					
					this.lstChrBankAccntType.Items.Add(oAccountType);  				
				}	
			

				System.Web.UI.WebControls.ListItem oNewListItemIND  =
					new System.Web.UI.WebControls.ListItem();
				oNewListItemIND.Text = "Individual";
				oNewListItemIND.Selected = true ;
				oNewListItemIND.Value = AccountManager.ACCOUNT_TYPE_INDIVIDUAL; 

				System.Web.UI.WebControls.ListItem oNewListItemCORP  =
					new System.Web.UI.WebControls.ListItem();
				oNewListItemCORP.Text = "Corporate";
				oNewListItemCORP.Selected = true ;
				oNewListItemCORP.Value = AccountManager.ACCOUNT_TYPE_CORPORATE; 

				System.Web.UI.WebControls.ListItem oNewListItemCM  =
					new System.Web.UI.WebControls.ListItem();
				oNewListItemCM.Text = "Clearing Member";
				oNewListItemCM.Selected = true ;
				oNewListItemCM.Value = AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER;			
			
				this.chkLstAcctType .Items.Add(oNewListItemIND);
				this.chkLstAcctType .Items.Add(oNewListItemCORP);
				this.chkLstAcctType .Items.Add(oNewListItemCM);		
			
				CDSLBOMaster oBoMst = new CDSLBOMaster();
				oBoMst.DataConnection = this.oCDSLCon; 
				CDSL.DPInfo oDPOnfo = oBoMst.GetDPDetails();
				txtDpId1.Value = oDPOnfo.Id;
				txtDpId2.Value = oDPOnfo.Id;
				
				
			}
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
		}
		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			this.oCDSLMngr.ReleaseDBConnection(); 
			this.oConnMngr.ReleaseDBConnection();  
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}
		#region Web Form Designer generated code
		override protected void OnInit(EventArgs e)
		{
			//
			// CODEGEN: This call is required by the ASP.NET Web Form Designer.
			//
			InitializeComponent();
			base.OnInit(e);
		}
		
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()		
		{    			
			this.cmdPrev.Click += new System.EventHandler(this.cmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdSearchClientAcct.ServerClick += new System.EventHandler(this.cmdSearchClientAcct_ServerClick);
			this.cmdFirst.ServerClick += new System.EventHandler(this.cmdFirst_ServerClick);
			this.cmdLast.ServerClick += new System.EventHandler(this.cmdLast_ServerClick);
			this.cmdPrvClient.ServerClick += new System.EventHandler(this.cmdPrvClient_ServerClick);
			this.cmdSave.ServerClick += new System.EventHandler(this.cmdSave_ServerClick);
			this.cmdNxt.ServerClick += new System.EventHandler(this.cmdNxt_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion

		private void StatusBind()
		{
			eDPBOS.CDSL.CDSLBOMaster oBoMaster = new CDSLBOMaster(); 
			oBoMaster.ConnCdsl = this.oCDSLCon ;
			oBoMaster.ConnSys  = this.oSYSCon; 
			oDVTransactionStatus = oBoMaster.GetDVBOSTransactionStatus(); 
			this.lstStatus.DataSource =	oDVTransactionStatus ;								
			this.lstStatus.DataBind (); 	
			// to insert "ALL" at first position
			ListItem itm1 = this.lstStatus.Items[0];
			ListItem itm = new ListItem("ALL","0") ;	
			this.lstStatus.Items.Insert(0, itm);			
		}

		private void cmdSearchClientAcct_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdNext.Style["display"] = "inline" ;
			this.cmdPrev.Style["display"] = "inline" ; 			
			
			this.cmdLast.Style["display"] = "inline" ;
			this.cmdFirst.Style["display"] = "inline" ; 			

			this.hdnCurrentPage.Value = "1" ;
			PageBind(PageSize,1,false);		
			this.pnlSrchRslt.Style["display"] = "inline" ;
			this.pnlChgDetails.Style["display"] = "none"; 
		}		
		private void PageBind(int pageSize,int currentPage,bool bindReleaseResult)
		{	
			this.cmdNext.Visible = true;
			this.cmdPrev.Visible = true; 
			this.cmdLast.Visible = true ; 
			this.cmdFirst.Visible = true ; 
			this.cmdPrev.Enabled=(currentPage==1)?false:true; 		
			this.cmdFirst.Disabled =(currentPage==1)?true:false; 		
			try 
			{			
				eDPBOS.CDSL.AccountManager oAcctmngr =  new eDPBOS.CDSL.AccountManager();			
				dsClientAccountList = new DataSet();
				string statusCode="";
				string sFromDate = this.txtFromDate.Text.Trim();
				string sToDate = this.txtToDate.Text.Trim();
				int fromYear = 0 ;
				int fromMonth = 0 ;
				int fromDay = 0;
				int toYear = 0;
				int toMonth = 0;
				int toDay = 0;										 	
				statusCode	=
					this.lstStatus.Items[this.lstStatus.SelectedIndex].Value.ToString().Trim();		
				
				DateTime fromDate ; 
				if (sFromDate.Trim() != "dd/mm/yyyy" )
				{
					fromYear = System.Int32.Parse(sFromDate.Substring(6,4)); 
					fromMonth = System.Int32.Parse(sFromDate.Substring(3,2)); 
					fromDay = System.Int32.Parse(sFromDate.Substring(0,2)); 					
					fromDate = new DateTime(fromYear,fromMonth,fromDay);
				}	
				else 
				{
					fromDate = DateTime.MinValue;
				}	

				DateTime toDate; 	
				if (sToDate.Trim() != "dd/mm/yyyy")
				{
					toYear = System.Int32.Parse(sToDate.Substring(6,4)); 
					toMonth = System.Int32.Parse(sToDate.Substring(3,2)); 
					toDay = System.Int32.Parse(sToDate.Substring(0,2)); 
					toDate = new DateTime(toYear,toMonth,toDay);
				}
				else 
				{					
					toDate = DateTime.MinValue ;
				}			
				oAcctmngr.ConnCdsl=this.oCDSLCon ;	
				int totalRecs=0;		
				bool  searchforIND  =
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_INDIVIDUAL).Selected;     
				bool searchforCORP = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CORPORATE ).Selected;     
				bool searchforCM  = 
					this.chkLstAcctType.Items.FindByValue(AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER).Selected;     															
				string noValue ="";
				
				string ClientId ;
				if(this.txtClientId.Text.Trim()!="")
					ClientId = this.txtDpId2.Value.Trim() + this.txtClientId.Text;
				else
					ClientId = "%";

				dsClientAccountList	= 	oAcctmngr.DSGetChrgsBnkClientAcctList(
					this.txtClientName.Text,
					this.txtShortName.Text,
					noValue,//DPM Branch Code 
					this.txtAcctId.Text , 
					ClientId ,
					statusCode  , 
					fromDate, 
					toDate,
					searchforIND,
					searchforCORP,
					searchforCM,							
					currentPage,
					pageSize,
					this.oUserSession.UserId.ToString(), ref totalRecs);									
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Error .. ["+oAcctmngr.GetLastError()+"]");

				this.lblPageDetails.Text =  "Page number :<b>" + currentPage +"</b>"+" Total records :<b>" + totalRecs +"</b>" ; 
				int totpage = (totalRecs%pageSize !=0)?(totalRecs/pageSize)+1:(totalRecs/pageSize);
				this.hdnLastPage.Value = totpage.ToString(); 				
				if (totalRecs >  currentPage * this.PageSize )				
				{
					this.cmdNext.Enabled = true ;				
					this.cmdLast.Disabled = false ; 
				}
				else 				
				{
					this.cmdNext.Enabled = false  ; 							
					this.cmdLast.Disabled = true ;  
				}

				if ( dsClientAccountList == null )				
					this.lblMsg.Text  = "["+oAcctmngr.GetLastError()+"]"  ;				
				

				
				if(dsClientAccountList.Tables[0].Rows.Count != 0 )
				{					
					// handling of Single quotes
					Util.HandleXSLData(ref dsClientAccountList);
					dsClientAccountList.AcceptChanges();

					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Rows" ,dsClientAccountList.Tables[0].Rows.Count.ToString());			
					this.lblMsg.Text = "";																		
					XmlDataDocument docClientAccntList = new XmlDataDocument(dsClientAccountList); 				
					this.XmlChrgsBnkClientAcct.Document=docClientAccntList;						
				}	
				else 
				{				
					this.cmdNext.Enabled = false ; 
					this.cmdLast.Disabled = true ; 
					this.lblMsg.Text = "[No Records found]";
				}		
			}			
			catch (Exception ex)
			{				
				this.lblMsg.Text =   "ClientAccounts.aspx" + ex.Message;			
			}
	
		}

		private void cmdNext_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdPrev.Enabled = true  ; 
			this.cmdFirst.Disabled = false ;  
			int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdPrev_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdNext.Enabled  = true  ; 
			int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)- 1; 			
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			PageBind(PageSize,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Disabled = true ; 
			}			
		}

		private void cmdSave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			string strBankCode ="";
			string 	strAcctId = "";
			int strAccountType = -1;
			string strAccountNumber="";
			string user = "";
			string retValue = "";
            string strMICR = "";
            DateTime timeStamp;
			try
			{
				if (this.htxtLastModifiedOn.Value.Trim()=="")
				{
					timeStamp  = DateTime.MinValue ;					
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"time stamp " + timeStamp.ToString("dd/MM/yyyy") ); 
				}
				else
				{
					timeStamp  = System.DateTime.Parse(this.htxtLastModifiedOn.Value);
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),timeStamp.ToString("dd/MM/yyyy")); 
				}

				strBankCode = this.txtBank.Text.Trim();
				strAcctId =this.hdnSelectedItem.Value.Trim();  
				strAccountType = (this.lstChrBankAccntType.Value=="")?-1:System.Int32.Parse(this.lstChrBankAccntType.Value);  
				strAccountNumber = this.txtAcctNumber.Text.Trim();
                strMICR = this.txtSaveMICR.Value.Trim();
                user = this.oUserSession.UserId;
				AccountManager oAmngr = new AccountManager();
				oAmngr.ConnCdsl = this.oCDSLCon ;

				if (oAmngr.updateClientChargesBnk(strAcctId,strAccountNumber,strAccountType,strBankCode,user,timeStamp,ref retValue, strMICR))
				{					
					this.lblMsg.Text = "Charges Bank Details Saved for Account Id [" + strAcctId + "]" ;
					string strScript = "";
					strScript = "<script> alert(\""+this.lblMsg.Text+"\")</script>";					
					this.RegisterClientScriptBlock("script",strScript);
					this.pnlChgDetails.Style["display"]= "none" ;
					this.pnlSrchRslt.Style["display"]  = "inline" ;
					this.pnlSearchButton.Style["display"]= "inline" ;

				}
				else 
				{
					throw(new Exception("Unable to make changes "+ oAmngr.GetLastError())) ;					
				}
			}
			catch(Exception ex)
			{
				this.lblMsg.Text = ex.Message ;  
				string strScript = "";
				strScript = "<script> alert(\""+this.lblMsg.Text+"\")</script>";
				this.RegisterClientScriptBlock("script",strScript);
			}
			finally
			{
				int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value); 			
				PageBind(PageSize,pageindex,false);		
				// Getlatest Time value for selected acctID 
				AccountManager oAcctMngr = new AccountManager();
				oAcctMngr.ConnCdsl = this.oCDSLCon;
				this.htxtLastModifiedOn.Value =  oAcctMngr.GetLastModificationTimeStamp(strAcctId).ToString("yyyy-MM-dd HH:mm:ss.fff"); 
				this.pnlSrchRslt.Style["display"] = "inline" ;
				this.pnlChgDetails.Style["display"] = "none"; 
				this.pnlSearchButton.Style["display"] = "inline" ;
			}
		}

		private void cmdNxt_ServerClick(object sender, System.EventArgs e)
		{

			// Save 
			if (chkSaveRecord.Checked)
				this.cmdSave_ServerClick(this,new System.EventArgs());			
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Save Complete");
			try
			{
				//fetch next client ID 
				string clientId = "";
				clientId = this.txtDpId1.Value.Trim() + this.txtSaveClientId.Value ;  				
				if(clientId.Trim()=="")				
					throw new ApplicationException("No client Available"); 			

				AccountManager oAm = new AccountManager();		
				oAm.ConnSys  = this.oSYSCon ;
				oAm.ConnCdsl  = this.oCDSLCon;			
				Decimal newClientID =0;
				newClientID = oAm.getNearestClientId(clientId,true);								
				Trace.Warn ("Next : New client ID "  + newClientID );

				if (newClientID == -1)
				{
					this.cmdNext.Enabled = false; 
					this.cmdLast.Disabled = true ; 
					throw new ApplicationException("No client Available"); 					
				}
				else 
				{
					this.txtSaveClientId.Value  = newClientID.ToString().Substring(8); 
					CDSL.CDSLSimpleAcct Accnt  = new CDSL.CDSLSimpleAcct();
					
					
					string strAcctOpeningDate = "";
					string strAcctClosingDate = "";				
					strAcctOpeningDate = oAm.getAcctopeningDate(newClientID.ToString().Trim()  ).ToString("dd/MM/yyyy") ; 
					strAcctClosingDate = oAm.getAcctClosingDate(newClientID.ToString().Trim()).ToString("dd/MM/yyyy")  ;
					this.txtAcctOpeningDate.Value  = (strAcctOpeningDate== "01/01/0001")? "": strAcctOpeningDate; 
					this.txtAcctClosingDate.Value  = (strAcctClosingDate =="01/01/0001")?"" : strAcctClosingDate ;  
					string strBOStatus  = "";
					strBOStatus  = oAm.getBPStatus(newClientID.ToString());
					txtStatus.Value = strBOStatus  ; 					 
					Accnt.ConnCdsl  = this.oCDSLCon;
					Accnt.ConnSys = this.oSYSCon ;	
					Accnt.ClientId = System.Decimal.Parse(this.txtDpId1.Value.Trim() + this.txtSaveClientId.Value.Trim());			                    					
										
					if (Accnt.LoadChargesBankDetails())
					{					
						this.hdnSelectedItem.Value = Accnt.AcctID;												
						this.htxtLastModifiedOn.Value = Accnt.GetLastModTimeStamp().ToString("yyyy-MM-dd HH:mm:ss.fff");   		
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Next : Last modified  " + this.htxtLastModifiedOn.Value); 
						this.txtBank.Text = Accnt.Holder.ChargeBankAccnt.BankCode;						
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Charges bank acct type code = "+ Accnt.Holder.ChargeBankAccnt.AccountType ); 
						if (Accnt.Holder.ChargeBankAccnt.AccountType  != "-1")
							this.lstChrBankAccntType.SelectedIndex  =  lstChrBankAccntType.Items.IndexOf(lstChrBankAccntType.Items.FindByValue(Accnt.Holder.ChargeBankAccnt.AccountType)) ;
						else 
							this.lstChrBankAccntType.SelectedIndex =   -1;
						
							

						this.txtAcctNumber.Text= Accnt.Holder.ChargeBankAccnt.AccountNumber;
						this.txtSaveAdd1.Value= Accnt.Holder.ChargeBankAccnt.Contact.Address1; 						
						this.txtSaveBranch.Value =  Accnt.Holder.ChargeBankAccnt.BankName;						
						this.txtSaveAdd2.Value=Accnt.Holder.ChargeBankAccnt.Contact.Address2;
						this.txtSaveAdd3.Value=Accnt.Holder.ChargeBankAccnt.Contact.Address3 ;						
						this.txtSaveMICR.Value= Accnt.Holder.ChargeBankAccnt.MICR ;						
						this.txtSavePIN.Value= Accnt.Holder.ChargeBankAccnt.Contact.PIN;
						this.pnlSrchRslt.Style["display"] = "none" ;
						this.pnlChgDetails.Style["display"] = "inline"; 
						this.pnlSearchButton.Style["display"] = "none" ;
						this.txtSaveAdd1.Value  = Accnt.Holder.ChargeBankAccnt.Contact.Address1 ;						
						this.txtSaveAdd2.Value = Accnt.Holder.ChargeBankAccnt.Contact.Address2 ;
						this.txtSaveAdd3.Value = Accnt.Holder.ChargeBankAccnt.Contact.Address3 ;						
						this.txtSaveClientId.Value= Accnt.ClientId.ToString().Substring(8);
						this.txtfirstHolderName.Value  = Accnt.Holder.FirstHolderName; 
						this.txtSecondHolderName.Value  = Accnt.Holder.SecondHolderName;
						this.txtThirdHolderName.Value  = Accnt.Holder.ThirdHolderName ;
						this.txtSavePIN.Value=Accnt.Holder.ChargeBankAccnt.Contact.PIN; 												
					}
					else 
					{
						throw new ApplicationException(Accnt.GetLastError()) ;												
					}
				}
			}
			catch(Exception ex)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),ex.Message);
				// Handel exception 
				this.pnlSrchRslt.Style["display"] = "inline" ;
				this.pnlChgDetails.Style["display"] = "none"; 
				this.pnlSearchButton.Style["display"] = "inline" ;
				string sClientScript;
				sClientScript = "<SCRIPT>alert('No Client Available');</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);								
			}
		}				
		

		private void cmdPrvClient_ServerClick(object sender, System.EventArgs e)
			
		{
			
			// Save 
			if (chkSaveRecord.Checked)
				this.cmdSave_ServerClick(this,new System.EventArgs());
			try
			{
				//fetch next client ID 
				string clientId = "";
				clientId = this.txtDpId1.Value + this.txtSaveClientId.Value ;  
				if(clientId.Trim() =="")				
					throw new ApplicationException("No client Available"); 			
				AccountManager oAm = new AccountManager();													 
				oAm.ConnSys  = this.oSYSCon ;
				oAm.ConnCdsl  = this.oCDSLCon;			
				Decimal newClientID =0;
				newClientID = oAm.getNearestClientId(clientId,false);

				Trace.Warn ("Previous : New client ID "  + newClientID );
				if (newClientID == -1)
				{
					this.cmdNext.Enabled = false; 
					this.cmdLast.Disabled = true;
					throw new ApplicationException("No client Available" +oAm.GetLastError()); 					
				}
				else 
				{
					
					string strAcctOpeningDate = "";
					string strAcctClosingDate = "";				
					strAcctOpeningDate = oAm.getAcctopeningDate(newClientID.ToString().Trim()  ).ToString("dd/MM/yyyy") ; 
					strAcctClosingDate = oAm.getAcctClosingDate(newClientID.ToString().Trim()).ToString("dd/MM/yyyy")  ;
					this.txtAcctOpeningDate.Value  = (strAcctOpeningDate== "01/01/0001")? "": strAcctOpeningDate; 
					this.txtAcctClosingDate.Value  = (strAcctClosingDate =="01/01/0001")?"" : strAcctClosingDate ;  
					string strBOStatus  = "";
					strBOStatus  = oAm.getBPStatus(newClientID.ToString());
					txtStatus.Value = strBOStatus  ; 		

					this.txtSaveClientId.Value  = newClientID.ToString().Substring(8); 
					CDSL.CDSLSimpleAcct Accnt  = new CDSL.CDSLSimpleAcct();
					Accnt.ConnCdsl  = this.oCDSLCon;
					Accnt.ConnSys = this.oSYSCon ;	
					Accnt.ClientId = System.Decimal.Parse(this.txtDpId1.Value + this.txtSaveClientId.Value.Trim());			
					if (Accnt.LoadChargesBankDetails())
					{
						this.hdnSelectedItem.Value = Accnt.AcctID;						
						this.htxtLastModifiedOn.Value = Accnt.GetLastModTimeStamp().ToString("yyyy-MM-dd HH:mm:ss.fff");   		
						this.txtBank.Text = Accnt.Holder.ChargeBankAccnt.BankCode;
						if (Accnt.Holder.ChargeBankAccnt.AccountType  != "-1")
							this.lstChrBankAccntType.SelectedIndex = lstChrBankAccntType.Items.IndexOf(lstChrBankAccntType.Items.FindByValue(Accnt.Holder.ChargeBankAccnt.AccountType)) ;
						else 
							this.lstChrBankAccntType.SelectedIndex =   -1;
						
						this.txtAcctNumber.Text= Accnt.Holder.ChargeBankAccnt.AccountNumber;
						this.txtSaveAdd1.Value= Accnt.Holder.ChargeBankAccnt.Contact.Address1; 
						this.txtSaveAdd2.Value=Accnt.Holder.ChargeBankAccnt.Contact.Address2;
						this.txtSaveAdd3.Value=Accnt.Holder.ChargeBankAccnt.Contact.Address3 ;
						this.txtSaveMICR.Value= Accnt.Holder.ChargeBankAccnt.MICR ;						

						this.txtSavePIN.Value= Accnt.Holder.ChargeBankAccnt.Contact.PIN;
						this.pnlSrchRslt.Style["display"] = "none" ;
						this.pnlChgDetails.Style["display"] = "inline"; 
						this.pnlSearchButton.Style["display"] = "inline" ;
						this.txtSaveAdd1.Value  = Accnt.Holder.ChargeBankAccnt.Contact.Address1 ;
						this.txtSaveAdd2.Value = Accnt.Holder.ChargeBankAccnt.Contact.Address2 ;						
						this.txtSaveAdd3.Value = Accnt.Holder.ChargeBankAccnt.Contact.Address3 ;
						this.txtSaveBranch.Value =  Accnt.Holder.ChargeBankAccnt.BankName;
						this.txtSaveClientId.Value= Accnt.ClientId.ToString().Substring(8);												
						this.txtfirstHolderName.Value  = Accnt.Holder.FirstHolderName; 
						this.txtSecondHolderName.Value  = Accnt.Holder.SecondHolderName;
						this.txtThirdHolderName.Value  = Accnt.Holder.ThirdHolderName ;						
						this.txtSavePIN.Value=Accnt.Holder.ChargeBankAccnt.Contact.PIN; 							
						
					}
					else 
					{
						throw new ApplicationException(Accnt.GetLastError()) ;												
					}
				}
			}
			catch(Exception ex)
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),ex.Message);
				// Handel exception 
				this.pnlSrchRslt.Style["display"] = "inline" ;
				this.pnlChgDetails.Style["display"] = "none"; 
				this.pnlSearchButton.Style["display"] = "inline" ;
				string sClientScript;
				sClientScript = "<SCRIPT>alert(\"No Client Available\" );</SCRIPT>";				
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);								
			}
		}

		private void cmdLast_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdPrev.Enabled = true  ; 
			this.cmdFirst.Disabled = false ;  
			int pageindex = System.Int32.Parse(this.hdnLastPage.Value); 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			PageBind(PageSize,pageindex,false);
		}

		private void cmdFirst_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdNext.Enabled  = true  ; 
			int pageindex = 1; 			
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			PageBind(PageSize,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Enabled = false ; 
				this.cmdFirst.Disabled = true ; 
			}			
		}				
		
		
		
	}
}

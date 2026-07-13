using System;
using System.Collections;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Xml;
using System.Drawing;
using System.Web;
using System.Web.SessionState;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for SlipBookRequisition.
	/// SlipBookRequisition: Aspx page class for Inward entry screen
	/// functions
	/// validate inward slips inputs 
	/// Inserts , updates inward slips details in db
	/// delete Entry details
	/// Set hard copy rcvd flag in db
	/// view Entry details 
	/// </summary>
	public class SlipBookRequisition : System.Web.UI.Page
	{
		int CurrentPage = 1;
		int PageSize;
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Data.SqlClient.SqlConnection oNsdlConn = null;  
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oNsdlConnMngr = null;		
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		protected System.Web.UI.WebControls.DropDownList ddlInstCodeSearch;
		protected System.Web.UI.WebControls.Label lblTitle;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRecievedOnFrom;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRecievedOnTo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtReceivedOn;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBookSize;
		protected System.Web.UI.HtmlControls.HtmlSelect ddlInstCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstType;
		protected System.Web.UI.WebControls.Button cmdSearch;
		protected System.Web.UI.WebControls.Button CmdPrev;
		protected System.Web.UI.WebControls.Button cmdFirst;
		protected System.Web.UI.WebControls.Button cmdLast;
		protected System.Web.UI.WebControls.Button cmdNext;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Label Label1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocation;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchLocations;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocationName;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSave;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdUpdate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdDelete;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnTimeStamp;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optClient;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optPOA;
		protected System.Web.UI.HtmlControls.HtmlInputText txtNoOfBooks;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRequesterId1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRequesterId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchtxtRequesterId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSearchRequesterId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRequestId;
        protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPagesize;
        protected System.Web.UI.WebControls.Xml xmlSlipBookRequisition;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton rdClient;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton rdPOA;
		protected System.Web.UI.HtmlControls.HtmlSelect lstsStatus;
        protected System.Web.UI.HtmlControls.HtmlSelect ddlTotalrecoredperpage;

        private bool bSessionExpired = false ;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		string sBusinessDateWithTime = ""; 
		
		
		/// <summary>
		/// To release Sys and nsdl database connections while page unload
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			if(oConnMngr != null)
				oConnMngr.ReleaseDBConnection(); 
			if(oNsdlConnMngr != null)
				oNsdlConnMngr.ReleaseDBConnection(); 
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}
		
		/// <summary>
		/// Throws client side script (javascript) for warning of session expiry
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}

		/// <summary>
		/// functions
		/// initializes Sys and NSDL database connections
		/// Checks for the existance of User Session
		/// Gets DP info, sets business date as default in from, To recd. on , execution date
		/// Binds DeadLine Details for execution dates for each type of instruction
		/// Binds Instruction code details with combo box
		/// checks for the various opeartions allowed to login user
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void Page_Load(object sender, System.EventArgs e)
		{	
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			//Init Sys and NSDL database connection manager
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );
			oNsdlConnMngr = new eDPBOS.ConnectionManager(Application["NSDL_DB_SERVER"].ToString() 
				,Application["NSDL_DATABASE"].ToString() );
			oUserSession = (eDPBOS.UserSession)Session["USER_SESSION"];				
			oConnMngr.ClearError(); 
			if(oUserSession == null) 
			{
				this.lblMessage.Text  = " Session expired.<br>";
				this.lblMessage.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				bSessionExpired = true;
				return;
			}
			oConn = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			oNsdlConn = oNsdlConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
			eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
			oUser.DataConnection = this.oConn;
			oUser.Initilize();
			if(!oUser.UpdateUserSession(ref oUserSession))
				Session["USER_SESSION"] = oUserSession;
			lblMessage.Text = "";
				
			if(oConn == null)
			{
				lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 
				return ;
			}
			if(oNsdlConn == null)
			{
				lblMessage.Text = oNsdlConnMngr.GetLastError();				
				oNsdlConnMngr.ReleaseDBConnection(); 
				return ;
			}

			this.lblMessage.Text = "";
			if(!Page.IsPostBack)
			{
				populateInstCodes();
				this.cmdFirst.Enabled = false;
				this.CmdPrev.Enabled = false;
				this.cmdNext.Enabled = false;
				this.cmdLast.Enabled = false;

					eDPBOS.DPInfo oDPInfo;
					eDPBOS.UserManager oUserManager = new UserManager();
					oUserManager.dataConnectionNSDL = this.oNsdlConn;
					oUserManager.Initialize(); 
					oDPInfo=oUserManager.GetDPDetails();
					txtRecievedOnFrom.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
					txtRecievedOnTo.Value = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy");
					sBusinessDateWithTime = oDPInfo.NSDLBusinessDate.ToString("dd/MM/yyyy") + " " + System.DateTime.Now.ToString("HH:mm:ss");
				}
			
			

			this.txtReceivedOn.Value = System.DateTime.Now.ToString("HH:mm:ss");
			
			
			# region check for operation access show/hide buttons
			//check for operation access 
			string strUserId = oUserSession.UserId;
			eDPBOS.UserManager oUsrMngr = new UserManager();
			oUsrMngr.dataConnection = this.oConn  ;
			oUsrMngr.dataConnectionNSDL = this.oNsdlConn;
			oUsrMngr.Initialize(); 	
			this.cmdUpdate.Visible  
				= oUsrMngr.CheckUserAccessForOperation(strUserId, OperationManager.NSDL.MODIFY_INWARD_SLIPS );												
			this.cmdDelete.Visible  
				= oUsrMngr.CheckUserAccessForOperation(strUserId, OperationManager.NSDL.MODIFY_INWARD_SLIPS );												
			#endregion 
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
		}
	
		/// <summary>
		/// Binds combo box with instruction code details
		/// </summary>
		private void populateInstCodes()
		{
			eDPBOS.NSDL.SlipBookInventoryMngr cSlipRequestBookInvMngr = new eDPBOS.NSDL.SlipBookInventoryMngr();
			cSlipRequestBookInvMngr.DataConnectionNsdl = this.oNsdlConn;
			cSlipRequestBookInvMngr.Initialize(); 
			System.Data.DataView  oDVInstructions; 
			oDVInstructions = cSlipRequestBookInvMngr.getInstructionCodes();
			int i=0;
			System.Web.UI.WebControls.ListItem itm;   
			string instTypeCode;
			string instTypeDescription;
			
			itm = new ListItem("ALL","ALL");
			ddlInstCodeSearch.Items.Add(itm);	
		
			for(i=0;i<oDVInstructions.Count; i++)
			{
				instTypeCode = oDVInstructions.Table.Rows[i]["INST_CODE"].ToString();
				instTypeDescription = oDVInstructions.Table.Rows[i]["DESCRIPTION"].ToString();
				itm = new ListItem(instTypeDescription, instTypeCode);
		//		if(instTypeCode != "GN")
		//		{
					ddlInstCode.Items.Add(itm);		
					ddlInstCodeSearch.Items.Add(itm);	
		//		}
			}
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
			this.cmdSearch.Click += new System.EventHandler(this.cmdSearch_Click);
			this.cmdFirst.Click += new System.EventHandler(this.cmdFirst_Click);
			this.CmdPrev.Click += new System.EventHandler(this.CmdPrev_Click);
			this.cmdNext.Click += new System.EventHandler(this.cmdNext_Click);
			this.cmdLast.Click += new System.EventHandler(this.cmdLast_Click);
			this.cmdNew.ServerClick += new System.EventHandler(this.cmdNew_ServerClick);
			this.cmdSave.ServerClick += new System.EventHandler(this.cmdSave_ServerClick);
			this.cmdUpdate.ServerClick += new System.EventHandler(this.cmdUpdate_ServerClick);
			this.cmdDelete.ServerClick += new System.EventHandler(this.cmdDelete_ServerClick);
			this.cmdCancel.ServerClick += new System.EventHandler(this.cmdCancel_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);
			this.PreRender += new System.EventHandler(this.Page_PreRender);

		}
		#endregion
		
		/// <summary>
		/// Event handler for Search of Inward slips
		/// sets current page as 1 for search
		/// calls function BindXmlSlipBookRequisition to search and bind inward slips details
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdSearch_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			CurrentPage=1;
			currentpg.Text=CurrentPage.ToString();
			this.CmdPrev.Enabled = false ;
			this.cmdFirst.Enabled = false ; 
			this.cmdLast.Enabled =false;
			this.cmdNext.Enabled =false; 
			BindXmlSlipBookRequisition();
		}
		
		/// <summary>
		/// gets the inward slips details a page at a time 
		/// retrieves the search criteria from the page inputs 
		/// gets the inward slips details as a dataset  using getInwardSlipDetails method of SlipBookInventoryMngr class
		/// binds dataset using XmlDataDocument with xml control along with the xslt templates to display Entry details on screen
		/// </summary>
		private void BindXmlSlipBookRequisition()
		{
			if (System.Int32.Parse(this.currentpg.Text.ToString()) == 1 )			
			{
				this.CmdPrev.Enabled = false ; 
				this.cmdFirst.Enabled = false ; 
			}
			else
			{
				this.CmdPrev.Enabled = true ; 
				this.cmdFirst.Enabled = true; 
			}

			int totalRecords =0 ;

			string ViewMode = "All";
			string SlipSeries;
			string SlipNo;
			string sLocId;
			sLocId = txtLocation.Value;   
			sLocId = sLocId.Replace("*","%");
			sLocId = sLocId.Replace("?","_"); 
			sLocId = sLocId.Replace("'","");  


			System.DateTime FromDate ;
			System.DateTime ToDate;
			System.IFormatProvider format =
				new System.Globalization.CultureInfo("en-GB", true);
			if ((this.txtRecievedOnFrom.Value.Trim()=="")||(this.txtRecievedOnFrom.Value == "dd/mm/yyyy"))
			 FromDate = System.DateTime.Parse("01/01/1800");
			else 
			FromDate = System.DateTime.Parse(this.txtRecievedOnFrom.Value,format);
			if ((this.txtRecievedOnTo.Value.Trim()=="")|| (this.txtRecievedOnTo.Value == "dd/mm/yyyy"))			
			ToDate = System.DateTime.Now ;  
			else  
			ToDate = System.DateTime.Parse(this.txtRecievedOnTo.Value,format);
            if ((this.txtRecievedOnFrom.Value.Trim() != "") && (this.txtRecievedOnFrom.Value != "dd/mm/yyyy") && (this.txtRecievedOnTo.Value.Trim() != "") && (this.txtRecievedOnTo.Value != "dd/mm/yyyy"))
            {
                if (System.DateTime.Parse(this.txtRecievedOnFrom.Value, format) > System.DateTime.Parse(this.txtRecievedOnTo.Value, format))
                {
                    this.RegisterClientScriptBlock("", "<script>alert('From date should be less than To date')</script>");
                    return;
                }
            }
			string RequesterId = "All";
			if(txtSearchRequesterId.Value.Trim().Length > 0)
			{
				RequesterId = txtSearchRequesterId.Value.Trim();
			}
			
			char ReqType;
			if(rdPOA.Checked)
				ReqType='P';
			else
				ReqType='C'; 
			//else
			//	ReqType=' '; 
			string Status=this.lstsStatus.Value.Trim();
   
			DataSet dsSlipBookRequests = new DataSet();
			string InstCode = this.ddlInstCodeSearch.SelectedItem.Value;
            PageSize = Convert.ToInt32(ddlTotalrecoredperpage.Value.Trim());
			eDPBOS.NSDL.SlipBookInventoryMngr oSlipBookInventoryMngr = new eDPBOS.NSDL.SlipBookInventoryMngr();
			oSlipBookInventoryMngr.DataConnectionNsdl = this.oNsdlConn;
			oSlipBookInventoryMngr.Initialize(); 
			
			dsSlipBookRequests = oSlipBookInventoryMngr.getSlipBookRequestDetails(InstCode,RequesterId,FromDate,ToDate,ViewMode,sLocId,CurrentPage,PageSize,ReqType,Status,ref totalRecords);

			if (totalRecords >  CurrentPage * PageSize)
			{
				this.cmdNext.Enabled = true;
				this.cmdLast.Enabled = true;
			}
			else 
			{
				this.cmdNext.Enabled = false; 
				this.cmdLast.Enabled = false;
			}

			int TotalPages = totalRecords / PageSize + 1;
			TotalPg.Text = TotalPages.ToString();
			
			
			if(dsSlipBookRequests != null)
			{
				//Create xml data document from dataset
				XmlDataDocument doc = new XmlDataDocument(dsSlipBookRequests);
				//assign xml document to xml control
				this.xmlSlipBookRequisition.Document = doc;
			}
			else
			{

				lblMessage.Text = "No Record Found.";
				//lblMessage.Text = oSlipBookInventoryMngr.getLastError(); 
			}
		}
		/// <summary>
		/// Updates or inserts Inward slips details in database 
		/// using UpdateInstInwardEntry method of oInstrunctionMngr class 
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdUpdate_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			eDPBOS.NSDL.SlipBookInventoryMngr cSlipRequestBookInvMngr = new eDPBOS.NSDL.SlipBookInventoryMngr();
			cSlipRequestBookInvMngr.DataConnectionNsdl = this.oNsdlConn;
			cSlipRequestBookInvMngr.Initialize(); 

			eDPBOS.NSDL.cSlipBookRequest cSlipRequest = new eDPBOS.NSDL.cSlipBookRequest();
			eDPBOS.NSDL.SlipBookInventoryMngr oSlipInvMngr = new eDPBOS.NSDL.SlipBookInventoryMngr();  
			try
			{
				oSlipInvMngr.DataConnectionNsdl = this.oNsdlConn; 
				oSlipInvMngr.Initialize(); 

				cSlipRequest.RequestNo =  Int32.Parse(hdnRequestId.Value.ToString().Trim());   

				if(this.txtRequesterId.Value.Trim().Length > 0) 
					cSlipRequest.RequesterId = txtRequesterId.Value;
			
				if(optPOA.Checked)
					cSlipRequest.RequesterType = "P";
				else
					cSlipRequest.RequesterType = "C";

				cSlipRequest.InstCode = this.ddlInstCode.Value.ToString().Trim();
				/// for following instruction types set the not slip instruction count as 1
				if((cSlipRequest.InstCode == eDPBOS.NSDL.Instruction.InstructionCodes.DEMAT) ||
					(cSlipRequest.InstCode == eDPBOS.NSDL.Instruction.InstructionCodes.REMAT))
					cSlipRequest.BookSize = 1;
				else
					cSlipRequest.BookSize = System.Int32.Parse(this.txtBookSize.Value.ToString().Trim());
				
				cSlipRequest.EntryBy = this.oUserSession.UserId;
					
				System.IFormatProvider format =
						new System.Globalization.CultureInfo("en-GB", true);
				cSlipRequest.ReceivedOn = DateTime.Parse(Request.Form["txtReceivedOn"].ToString(),format);
				
				
				cSlipRequest.NoOfBooks = Int32.Parse(txtNoOfBooks.Value) ;
				
		
				DateTime dtTimeStamp = DateTime.Parse(this.hdnTimeStamp.Value.ToString());
				System.Data.DataTable oTblErr = new System.Data.DataTable();  				

				/// calls UpdateInstInwardEntry method to update inward slips details in db
				/// passes oTblErr as ref parameter to capture errors if any in the process
				if(!oSlipInvMngr.UpdateSlipBookRequestEntry(cSlipRequest, dtTimeStamp, ref oTblErr))
				{
					if(oTblErr != null)
						foreach (System.Data.DataRow oRow in  oTblErr.Rows)
						{
							lblMessage.Text +=  oRow[1].ToString() ; 
						}
					else
					{
						lblMessage.Text = oSlipInvMngr.getLastError() ; 
						this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
						this.lblMessage.Text = "";
					}									
				}				
				else
				{						
					lblMessage.Text = "Entry Updated successfully.";
					this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
					this.lblMessage.Text = "";
					this.txtBookSize.Value ="";
					this.txtRequesterId.Value="";
				}	
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				this.lblMessage.Text = "";
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message; 
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				this.lblMessage.Text = "";
			}
		}
		/// <summary>
		/// inserts new Entry details to database
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdSave_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			eDPBOS.NSDL.cSlipBookRequest cSlipRequest = new eDPBOS.NSDL.cSlipBookRequest();
			eDPBOS.NSDL.SlipBookInventoryMngr oSlipInvMngr = new eDPBOS.NSDL.SlipBookInventoryMngr();  
			eDPBOS.NSDL.SlipBookInventoryMngr cSlipRequestbookInvMngr = new eDPBOS.NSDL.SlipBookInventoryMngr(); 			
			string sRequestNo ="";
			try
			{
				oSlipInvMngr.DataConnectionNsdl = this.oNsdlConn; 
				oSlipInvMngr.Initialize(); 
				cSlipRequestbookInvMngr.DataConnectionNsdl = this.oNsdlConn; 
				cSlipRequestbookInvMngr.Initialize(); 

				if(this.txtRequesterId.Value.Trim().Length > 0) 
					cSlipRequest.RequesterId = txtRequesterId.Value;
				
				if(optPOA.Checked)
					cSlipRequest.RequesterType = "P";
				else
					cSlipRequest.RequesterType = "C";
 
				cSlipRequest.InstCode = this.ddlInstCode.Value.ToString().Trim();				
				cSlipRequest.BookSize = System.Int32.Parse(this.txtBookSize.Value.ToString().Trim());
				cSlipRequest.EntryBy = this.oUserSession.UserId;
				
				System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
				cSlipRequest.ReceivedOn = DateTime.Parse(Request.Form["txtReceivedOn"].ToString(),format);

				
				cSlipRequest.NoOfBooks = System.Int32.Parse(this.txtNoOfBooks.Value,format);
				
				System.Data.DataTable oTblErr = new System.Data.DataTable();
				/// calls MakeInstInwardEntry method to insert inward slips details in db
				/// passes oTblErr as ref parameter to capture errors if any in the process
				if(!oSlipInvMngr.MakeSlipBookRequestEntry(cSlipRequest, ref sRequestNo, ref oTblErr))
				{
					if(oTblErr != null)
					{
						foreach (System.Data.DataRow oRow in  oTblErr.Rows)
						{
							lblMessage.Text += "[" + oRow[1].ToString() +"]"; 
						}
					}
					else
					{
						lblMessage.Text = oSlipInvMngr.getLastError(); 
					}
									
				}
				else
				{						
					lblMessage.Text = "Request Entered Successfully with Requisition Id : " + sRequestNo;
					this.txtBookSize.Value ="";
					this.txtRequesterId.Value="";					
					this.txtNoOfBooks.Value="01";
					this.optClient.Checked=true;
					this.optPOA.Checked=false;
					this.ddlInstCode.Value="E";
				}
				this.RegisterClientScriptBlock("","<script>ShowMessage(\""+this.lblMessage.Text+"\")</script>");
				this.lblMessage.Text = "";
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message; 
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				this.lblMessage.Text = "";
			}
		}

		private void cmdNew_ServerClick(object sender, System.EventArgs e)
		{
			///Empty function just to refresh the page
			///
			this.cmdFirst.Enabled = false;
			this.CmdPrev.Enabled = false;
			this.cmdNext.Enabled = false;
			this.cmdLast.Enabled = false;
		}

		/// <summary>
		/// retrives selected slip no , slip series, inst code from form inputs  and
		/// Deletes Entry details from databse using DeleteInwardSlipEntry method 
		/// of SlipBookInventoryMngr class
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdDelete_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			string InstCode = this.ddlInstCode.Value.ToString().Trim();
			
			eDPBOS.NSDL.SlipBookInventoryMngr oSlipInvMngr = new eDPBOS.NSDL.SlipBookInventoryMngr();  
			oSlipInvMngr.DataConnectionNsdl = this.oNsdlConn; 
			oSlipInvMngr.Initialize(); 
			string RequestId="";
			//string RequesterId = "All";
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside cmdDelete:");
			if(this.hdnRequestId.Value.Trim().Length > 0)
			{
				RequestId = hdnRequestId.Value;
			}
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside cmdDelete:"+RequestId);
			if(oSlipInvMngr.DeleteSlipBookRequest(RequestId))
			{
				this.lblMessage.Text ="Record Deleted Successfully";
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				this.txtRequesterId.Value= "";
				this.txtNoOfBooks.Value= "01";
				this.txtBookSize.Value= "";
				this.ddlInstCode.SelectedIndex=0;
				//this.txtReceivedOn.Value = sBusinessDateWithTime;
				this.txtInstType.Value="";
				this.lblMessage.Text = "";
			}
			else
			{
				this.lblMessage.Text = oSlipInvMngr.getLastError().ToString();
				this.RegisterClientScriptBlock("","<script>ShowMessage('"+this.lblMessage.Text+"')</script>");
				this.lblMessage.Text = "";
			}
		}

		/// <summary>
		/// Navigates to last page of search result 
		/// retrives Total no of pages and sets it as current page no 
		/// calls BindXmlSlipBookRequisition() method
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdLast_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			int TotalPages = Int32.Parse(TotalPg.Text);
			CurrentPage= TotalPages;
			currentpg.Text=CurrentPage.ToString();
			BindXmlSlipBookRequisition();
		}

		/// <summary>
		/// Navigates to next page of search result 
		/// increases current page no by 1 
		/// calls BindXmlSlipBookRequisition() method
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdNext_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			CurrentPage=Int32.Parse(currentpg.Text.ToString().Trim());
			CurrentPage=CurrentPage + 1;
			currentpg.Text=CurrentPage.ToString();
			BindXmlSlipBookRequisition();
		}

		/// <summary>
		/// Navigates to next page of search result 
		/// decreases current page no by 1 
		/// calls BindXmlSlipBookRequisition() method
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void CmdPrev_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			CurrentPage=	Int32.Parse(currentpg.Text.ToString().Trim());
			CurrentPage=CurrentPage - 1;
			if (CurrentPage <= 0) 
				CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
			BindXmlSlipBookRequisition();
		}

		/// <summary>
		/// Navigates to next page of search result 
		/// sets current page no as 1 
		/// calls BindXmlSlipBookRequisition() method
		/// </summary>
		/// <param name="sender"></param>
		/// <param name="e"></param>
		private void cmdFirst_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			CurrentPage =1;
			currentpg.Text=CurrentPage.ToString();
			BindXmlSlipBookRequisition();
		}

		private void lstsStatus_ServerChange(object sender, System.EventArgs e)
		{
		
		}

		private void cmdCancel_ServerClick(object sender, System.EventArgs e)
		{
		
		}
	}
}

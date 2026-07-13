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
using System.Xml;
using System.Data.SqlClient;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for INST_Search.
	/// </summary>
	public class INST_Search : System.Web.UI.Page
	{
		protected System.Web.UI.WebControls.Label lblMsg;
		protected System.Web.UI.WebControls.Label lblTransaction;
		protected System.Web.UI.WebControls.DropDownList lstStatus;
		protected System.Web.UI.WebControls.Button cmdModify;
		protected System.Web.UI.WebControls.Button cmdView;
		protected System.Web.UI.WebControls.Button cmdRelease;
		protected System.Web.UI.WebControls.Button cmdReleasePending;
		protected System.Web.UI.WebControls.Button cmdReject;
		protected System.Web.UI.WebControls.Button cmdCancelInst;
		protected System.Web.UI.WebControls.Label lblPageDetails;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.WebControls.Xml XmlInstructionLookup;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnPanelDisplay;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryBy;
		protected System.Web.UI.HtmlControls.HtmlSelect lstInstructionCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txtINstructionIdFrm;
		protected System.Web.UI.HtmlControls.HtmlInputText txtINstructionIdTo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNoFrm;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNoTo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdPrev;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNext;
		protected System.Web.UI.HtmlControls.HtmlTable pnlFilter;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryOnFrm;
		protected System.Web.UI.HtmlControls.HtmlInputText txtEntryOnTo;
		protected System.Data.SqlClient.SqlConnection oSYSCon ;
		protected System.Data.SqlClient.SqlConnection oConnCdsl;
		private eDPBOS.ConnectionManager oConnMngr = null ; 
		private eDPBOS.ConnectionManager oCDSLMngr = null ; 
		private eDPBOS.UserSession oUserSession = null ;
		private const int START_PAGE = 1;
		private  const int PAGE_SIZE = 20 ;
		protected DataSet dsInstructionList = null ;
		protected System.Data.DataView oDVInstructions = null ;
		protected System.Data.DataView oDVTransactionStatus = null;
		private ArrayList  retValueReleaseOprtn = new ArrayList();
		private bool bSessionExpired = false ;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtFromClientDpId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtToClientDpId;
		protected System.Web.UI.HtmlControls.HtmlSelect lstDPMStatus;
		protected System.Web.UI.WebControls.Label lblDpmStatus;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdFirst;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdLast;
		protected System.Web.UI.WebControls.Label TotalPg;
		protected System.Web.UI.WebControls.Label currentpg;
		protected System.Web.UI.WebControls.TextBox txtInstNumFrom;
		protected System.Web.UI.WebControls.TextBox txtInstNumTo;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnFilterFlag;
		protected System.Web.UI.HtmlControls.HtmlInputText txtLocation;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchLocations;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecDtTo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecDtFrom;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSearchInst;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCurrentPage;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSelectedItem;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstructionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnCommand;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txthdnInstCode;
		protected System.Web.UI.HtmlControls.HtmlInputText txthdnDpmStatus;
		protected System.Web.UI.WebControls.Button cmdCancelReEnterInst;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdn;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnBoStatus;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdViewSlip;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnBoStatusForSlip;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnSlipOpMode;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnInstCodeForSlip;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnExecDate;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnInstId;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnHasWarnings;
		protected System.Web.UI.WebControls.Label lblReleaseAll;
		protected System.Web.UI.HtmlControls.HtmlInputCheckBox chkReleaseAll;
		protected System.Web.UI.WebControls.Xml XmlReleaseAllInst;
		protected System.Web.UI.WebControls.Button cmdReleaseAll;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden Hidden1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden Hidden2;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnDBOPMode;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFormat1;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnSetDefaultDates;
		protected System.Web.UI.HtmlControls.HtmlInputText hdnClientId;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFormat2;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optFormat3;
		protected System.Web.UI.WebControls.Label lblTitle;
		//protected System.Web.UI.HtmlControls.HtmlInputText hdnSlipNo ;
		//protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNumberOfRecords ;
		private string strUserId;
	
		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			oConnMngr.ReleaseDBConnection(); 
			oCDSLMngr.ReleaseDBConnection(); 
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}		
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
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			# region connection   region 
			// Put user code to initialize the page here
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );		
			oCDSLMngr = new eDPBOS.ConnectionManager (Application["CDSL_DB_SERVER"].ToString() 
				,Application["CDSL_DATABASE"].ToString() );							
			oUserSession = (UserSession)Session["USER_SESSION"];		

			if(oUserSession == null) 
			{				
				this.lblMsg.Text = "Session expired.<br>";
				this.lblMsg.Text += "<a href=\"../core/login.aspx?ERR=SESSION TIMEOUT&UID=\">Login again</a>";				
				//oConnCdsln = oConnMngr.GetDefaultDBConnection(); 
				bSessionExpired = true;				
				return;
			}		
			else
			{ 
				oConnMngr.ClearError(); 			
				oSYSCon = oConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());
				oConnCdsl = oCDSLMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());						
				eDPBOS.User oUser = new User(oUserSession.UserId.Trim());
				oUser.DataConnection = this.oSYSCon;
				oUser.Initilize();
				if(!oUser.UpdateUserSession(ref oUserSession))
					Session["USER_SESSION"] = oUserSession;
				strUserId = this.oUserSession.UserId.ToString();   		
			}

			if(oSYSCon == null )
			{
				//lblMessage.Text = oConnMngr.GetLastError();				
				oConnMngr.ReleaseDBConnection(); 				
				return ;
			}
			eDPBOS.CDSL.CDSLBOMaster oCDSLBOMaster;
			oCDSLBOMaster = new eDPBOS.CDSL.CDSLBOMaster();   
			oCDSLBOMaster.ConnCdsl = oConnCdsl;
			oCDSLBOMaster.Initialize();
			eDPBOS.CDSL.DPInfo oDoInfo;
			oDoInfo=oCDSLBOMaster.GetDPDetails();
			if(oDoInfo!=null)
			{
				txtFromClientDpId.Value =oDoInfo.Id.ToString().Trim();
				txtToClientDpId.Value =oDoInfo.Id.ToString().Trim();
			}
			# endregion 

			this.divErrors.InnerHtml="";
			this.divErrors.Style["display"] ="none"; 
			this.DivToggleErros.Style["display"] ="none";

			this.cmdView.Attributes.Add("onClick","cmdViewWarning_click();"); 
			this.cmdCancelInst.Attributes.Add("onClick","return CanCleInst();"); 
			
			
			string  msg = "";
			string code = "";
			if(Request.QueryString.Count > 1)
			{
				/*if(Request.QueryString["OP_ID"].Equals("Release"))
				{
					eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();			
					oInstMngr.ConnCdsl = this.oConnCdsl; 								
					string instcode = Request.QueryString["InstCode"];
					string instid = Request.QueryString["InstId"];
					DateTime last_mod;
					if(Request.QueryString["ClientTime"].Trim().Equals(""))
					{
						last_mod = DateTime.MinValue; 						
					}
					else
					{
						
						last_mod = DateTime.Parse(Request.QueryString["ClientTime"]);
					}
				
					string[] str = oInstMngr.ReleaseInstruction(instcode,instid,oUserSession.UserId.ToString(),last_mod);
					string resp="<RES><RELEASE>" + str[1] + "</RELEASE>";
					resp += "<RESCODE>" + str[2] + "</RESCODE></RES>";
					Response.Write(resp); 
					Response.End();
				}*/
				if(Request.QueryString["OP_ID"].Equals("Release"))
				{

					eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();			
					oInstMngr.ConnCdsl = this.oConnCdsl;
					string instcode = Request.QueryString["InstCode"];
					string instid = Request.QueryString["sInstId"];
									
					
					string retWarning ="";
					string retMessage ="";
					
					
					//string[] str = oInstMngr.ReleaseInstruction(instcode,instid,oUserSession.UserId.ToString(),last_mod);

					//string[] str = oInstMngr.ReleaseInst(instcode,oUserSession.UserId.ToString(),"N",instid,ref retWarning);
					DataSet dsReleaseInst = new DataSet();
					dsReleaseInst = oInstMngr.ReleaseInst(instcode,oUserSession.UserId.ToString(),"N",instid,ref retWarning, ref retMessage);

					int cnt=0;
					if( retWarning.Trim().ToUpper() == "TRUE")
					{
						msg = retMessage ;
						cnt = dsReleaseInst.Tables[1].Rows.Count;
							
						if(dsReleaseInst.Tables[1].Rows.Count!=0)
						{
							for(int i =0;i<dsReleaseInst.Tables[1].Rows.Count;i++)
							{
								msg = msg +" "+ dsReleaseInst.Tables[1].Rows[i][2].ToString();
							}
						}
						//msg ="Record Released Successfully.";
						code = "0";
						//this.RegisterClientScriptBlock("","<script>ShowMessage('"+msg+"')</script>");
				
					}
					else
					{
				
						if(dsReleaseInst == null) 
						{					
							this.lblMsg.Text = oInstMngr.GetLastError();
							return ;
						}
						else
						{
							
							cnt = dsReleaseInst.Tables[0].Rows.Count;
							
							if(dsReleaseInst.Tables[0].Rows.Count!=0)
							{
								for(int i =0;i<dsReleaseInst.Tables[0].Rows.Count;i++)
								{

									
									//msg =  msg + "InstId: "+ dsReleaseInst.Tables[0].Rows[i][1].ToString();
									//msg = msg + "Code: "+ dsReleaseInst.Tables[0].Rows[i][2].ToString();
									msg = msg + "Error: "+ dsReleaseInst.Tables[0].Rows[i][3].ToString();
									code="2";
									// in Account Transfer Form if Code is 0 or 1 then it will move to next inst id.
									// but here, we are getting some error from SP, so pass any value other than 0 or 1.

									break;
								}
								//gggg
							}
						}
					}
					
					string resp="<RES><RELEASE>" + msg+ "</RELEASE>";
					resp += "<RESCODE>" + code + "</RESCODE>";
					resp += msg +"</RES>";
					/*
					string resp="<RES><RELEASE>" + msg + "</RELEASE>";
					resp += "<RESCODE>" + msg + "</RESCODE>";
					resp += msg +"</RES>";
					*/
					Response.Clear();
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),resp);
					Response.Write(resp); 
					Response.End();
				}
				else if(Request.QueryString["OP_ID"].Equals("Slip"))
				{
					try
					{
						string sSlipSeries="";
						string sSlipNo="";
						string sInstCode="";
						string sBoStatus="";
						string sExecDate="";
						sSlipSeries=Request.QueryString["SLIP_SERIES"];
						sSlipNo=Request.QueryString["SLIP_NO"];
						sInstCode=Request.QueryString["INST_CODE"];
						sBoStatus = Request.QueryString["BO_STATUS"];

						sExecDate = Request.QueryString["EXEC_DATE"];
						//DateTime ExecDate = System.DateTime.Parse(sExecDate.ToString());


						//this.hdnInstructionCode.Value;

						this.hdnSlipOpMode.Value="Slip";
						this.hdnInstCodeForSlip.Value=sInstCode;
						this.lstInstructionCode.Value = sInstCode;
				
					
						//sInstCode = Request.Form["lstSrFrzLevel"].ToString() ;
						this.lstStatus.SelectedValue = sBoStatus;


						this.txtSlipNoFrm.Value=sSlipNo;
						this.txtSlipNoTo.Value=sSlipNo;
						this.txtSlipSeries.Value=sSlipSeries;
						//this.txtExecDtFrom.Value = ExecDate.ToString();
						//this.txtExecDtTo.Value =ExecDate.ToString();
						
						//	this.pageBind(INST_Search.PAGE_SIZE ,1,false) ;
						this.cmdSearchInst_ServerClick(sender,e);

						//					this.txtSlipNoFrm.Value=this.hdnSlipNo.Value;
						//					this.txtSlipNoFrm.Value=this.hdnSlipNo.Value;
						//					this.txtSlipSeries.Value=this.hdnSlipSeries.Value;
					}
					catch(Exception ex)
					{
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),ex.Message+ex.StackTrace);
					}

				}

				else if(Request.QueryString["OP_ID"].Equals("Cancel"))
				{
					try
					{
						eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();			
						oInstMngr.ConnCdsl  = this.oConnCdsl ;		
						string instcode = Request.QueryString["InstCode"];
						string instid = Request.QueryString["InstId"];
						DateTime last_mod;
						if(Request.QueryString["ClientTime"].Trim().Equals(""))
						{
							last_mod = DateTime.MinValue; 						
						}
						else
						{
						
							last_mod = DateTime.Parse(Request.QueryString["ClientTime"]);
						}
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"TimeStamp",last_mod.ToString());
						string rej_code=Request.QueryString["RejReasonCode"].ToString();
						string RejReasonCode="";
						RejReasonCode=rej_code;
						string[] str = oInstMngr.CancelInstruction(instcode,instid,RejReasonCode,last_mod);
						string resp="<RES><CANCEL>" + str[1] + "</CANCEL>";
						resp += "<RESCODE>" + str[2] + "</RESCODE>";
						resp += str[3] +"</RES>";
					
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),resp);
						Response.Write(resp); 
						Response.End();
						//	this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + str + "\");</script>");
						this.cmdSearchInst_ServerClick(sender,e);
					}
					catch(Exception ex)
					{
						string err="";
						err = ex.Message+ex.StackTrace;

					}
				}
			
				else if(Request.QueryString["OP_ID"].Equals("Reject"))
				{
					eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();			
					oInstMngr.ConnCdsl  = this.oConnCdsl ;								
					string instcode = Request.QueryString["InstCode"];
					string instid = Request.QueryString["InstId"];
				
					DateTime last_mod;
					
					
					if(Request.QueryString["ClientTime"].Trim().Equals(""))
					{
						last_mod = DateTime.MinValue; 						
					}
					else
					{
						
						last_mod = DateTime.Parse(Request.QueryString["ClientTime"]);
					}
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"TimeStamp",last_mod.ToString());
					string rej_code=Request.QueryString["RejReasonCode"].ToString();
					string RejReasonCode="";
					RejReasonCode=rej_code;
					
					string[] str = oInstMngr.RejectInstruction(instcode,instid,RejReasonCode,last_mod);

					string resp="<RES><REJECT>" + str[1] + "</REJECT>";
					resp += "<RESCODE>" + str[2] + "</RESCODE>";
					resp += str[3] +"</RES>";
					
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),resp);
					Response.Write(resp); 
					Response.End();
				}
		
			}
			// added by jigar on 06-dec-05
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				//sBDOPId = Request.QueryString["DBOP_ID"];
				this.hdnDBOPMode.Value= Request.QueryString["DBOP_ID"];
			}	
			this.hdnBoStatus.Value=this.lstStatus.SelectedValue;
			//added on 31-03
			//this.txthdnDpmStatus.Value = this.lstDPMStatus.Value ;
			 
			//end

			# region handle post back 

			if(!Page.IsPostBack)
			{				
				bindList();	
				this.StatusBind() ;	
				//set all hiddenform fields 
				this.hdnCurrentPage.Value  ="1";
				this.hdnInstructionCode.Value  ="";		
				this.txthdnDpmStatus.Value = "";
				this.hdnLastModifiedOn.Value  ="";
				this.hdnNumberOfRecords.Value  ="";
				this.hdnSelectedItem.Value  ="";
				this.lblTitle.Text = "Instruction Search";
				this.cmdRelease.Style["display"]= "none";
				this.cmdReject.Style["display"] = "none" ;
				this.cmdSetRejectionReason.Style["display"]= "none" ;
				this.cmdCancelInst.Style["display"]= "none"; 
				this.cmdCancelReEnterInst.Style["display"]= "none";
				this.cmdReleasePending.Style["display"]= "none"; 			
				// Add client side events 				 
				this.cmdRelease.Attributes.Add("onClick","return cmdRelease_OnClick()") ;	
				this.cmdCancelInst.Attributes["onClick"] = "return cmdCancel_OnClick()" ;
				this.cmdCancelReEnterInst.Attributes["onClick"]  = "return cmdCancelReenter_OnClick()";
				this.cmdReleasePending.Attributes["onClick"] = "return cmdReleasePending_OnClick()" ;
				
				
				
				
			}
			else 
			{
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Page is Post Back ") ;
			}
			# endregion 
			lstStatus.Attributes["onchange"] = "setStatusCombo();";

			BindXmlDPMStatus();
			this.cmdReject.Attributes["onclick"] = "return cmdReject_onClientClick()"; 
			//check filter session 
			if(Request.QueryString["DBOP_ID"]!=null)
			{
				//sBDOPId = Request.QueryString["DBOP_ID"];
				this.hdnCommand.Value= Request.QueryString["DBOP_ID"];
			}
			else
			{
				//sBDOPId = "";
				//this.hdnCommand 
			}
			InstSearchFilterSession x =null;			
			x = (InstSearchFilterSession)Session["CdslInstructionFilter"];
			
			if(x == null)
			{
				hdnSetDefaultDates.Value = "TRUE";
			}
			else
			{
				hdnSetDefaultDates.Value = "FALSE";
			}

			if (x!=null && this.hdnCommand.Value.Trim()=="")			
			{	 
				# region operation in session		
				hdnCommand.Value = x.command ;				
				if(x.PageNumber >= 1 ) 
				{
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 
					this.cmdFirst.Visible = true ; 
					this.cmdLast.Visible = true;
				}			
				this.txtEntryBy.Value = x.EntryBy ;
				this.txtLocation.Value = x.LocationId;

				//inserted line start

				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"in PAGE Load: x.DisplayFormat: "+x.DisplayFormat);
				if(x.DisplayFormat == "W")
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside if:" + x.DisplayFormat);
					this.optFormat1.Checked = true;	
					this.optFormat2.Checked = false;	
					this.optFormat3.Checked = false;	
				}
				else if(x.DisplayFormat == "S")
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside else:" +x.DisplayFormat);
					this.optFormat2.Checked = true;	
					this.optFormat1.Checked = false;	
					this.optFormat3.Checked = false;	
				}
				else if(x.DisplayFormat == "SLIP")
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside else:" +x.DisplayFormat);
					this.optFormat3.Checked = true;	
					this.optFormat1.Checked = false;	
					this.optFormat2.Checked = false;	
				}
				else
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"inside else:" +x.DisplayFormat);
					this.optFormat2.Checked = true;	
					this.optFormat1.Checked = false;	
					this.optFormat3.Checked = false;	
				}

				//inserted line end
				
				if (x.EntryOnFrom != System.DateTime.MinValue)
					this.txtEntryOnFrm.Value = x.EntryOnFrom.ToString("dd/MM/yyyy") ; 				
				else 
					this.txtEntryOnFrm.Value = "dd/mm/yyyy";

				if (x.EntryOnTo != System.DateTime.MinValue)
					this.txtEntryOnTo.Value = 	x.EntryOnTo.ToString("dd/MM/yyyy")  ;
				else 
					this.txtEntryOnTo.Value = "dd/mm/yyyy"; 				
					
				if (x.ExecDtFrom != System.DateTime.MinValue)
					this.txtExecDtFrom.Value = x.ExecDtFrom.ToString("dd/MM/yyyy") ; 				
				else 
					this.txtExecDtFrom.Value = "dd/mm/yyyy";

				if (x.ExecDtTo != System.DateTime.MinValue)
					this.txtExecDtTo.Value = 	x.ExecDtTo.ToString("dd/MM/yyyy")  ;
				else 
					this.txtExecDtTo.Value = "dd/mm/yyyy"; 				


				txtFromClientId.Value=x.FromClientId;
				txtToClientId.Value=x.ToClientId;

				this.lstInstructionCode.Value  = x.InstructionCode ;  								
				
				this.lstStatus.SelectedIndex     
					= this.lstStatus.Items.IndexOf(this.lstStatus.Items.FindByValue(x.TransactionStatus)) ;				
				string sessionTransactionStatus = x.TransactionStatus;
				this.hdnBoStatus.Value=x.TransactionStatus;
				
				this.lstDPMStatus.SelectedIndex
					= this.lstDPMStatus.Items.IndexOf(this.lstDPMStatus.Items.FindByValue(x.DPMStatus)) ;				
				this.txthdnDpmStatus.Value = x.DPMStatus.ToString() ;
				//Added on 31-march 
				//this.lstDPMStatus.SelectedIndex     
				//	= this.lstDPMStatus.Items.IndexOf(this.lstDPMStatus.Items.FindByValue(x.DPMStatus)) ;				
				
				//this.txthdnDpmStatus.Value = Request.Form["lstDPMStatus"].ToString() ;
				//this.txthdnDpmStatus.Value = this.lstDPMStatus.Value;
				//end
				// added by jigar on 06-dec-05  
				
				//end

				this.txtINstructionIdFrm.Value = x.instructionIdFrom ; 
				this.txtINstructionIdTo.Value  = x.instructionIdTo ;	
				this.txtInstNumFrom.Text=x.InstNoFrom;
				this.txtInstNumTo.Text=x.InstNoTo;
				this.hdnCurrentPage.Value = x.PageNumber.ToString()  ; 
				this.hdnNumberOfRecords.Value = x.PageSize.ToString()  ;
				this.txtSlipNoFrm.Value = x.slipNumberFrom  ;
				this.txtSlipNoTo.Value = x.slipNumberTo ; 							
				this.txtSlipSeries.Value =x.SlipSeries ;				
				if (this.hdnCurrentPage.Value!="")
				{
					int pagenum  
						= System.Int32.Parse(this.hdnCurrentPage.Value);
					pageBind(INST_Search.PAGE_SIZE,pagenum,false);					
				}
				else 
				{
					pageBind(INST_Search.PAGE_SIZE,INST_Search.START_PAGE,false);
				}				
				Session["CdslInstructionFilter"]= null ;	
				x = null ;			
				# endregion  
			}			   
			else
			{		
				# region operation in query 
				//Page has arrived at through 'release instruction' link 
				// on main menu ; check for embeded op_id in query string  				
				// or from 'back button'
				if(Request.QueryString["DBOP_ID"]!=null)
					hdnCommand.Value = Request.QueryString["DBOP_ID"];								
				# endregion 
			}
			# region flow of operation
			switch(hdnCommand.Value) 				
			{
				case "RELEASE_PENDING_INST" : 					
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 															
					this.cmdReject.Style["display"]= "none" ;					
					this.cmdSetRejectionReason.Style["display"]  = "none";
					this.cmdReleasePending.Style["display"]= "inline";  
					this.cmdCancelInst.Style["display"]= "none";
					this.cmdCancelReEnterInst.Style["display"]="none";
					this.cmdRelease.Style["display"]= "none"; 					
					lblTitle.Text = "Release Pending Instructions";
					this.StatusBind() ;			
					this.hdnCurrentPage.Value  =  INST_Search.START_PAGE.ToString() ;	
					ListItem oList = new ListItem ("Release Candidate","" + (int)InstructionMngr.InstructionStatusCodes.PENDING_FOR_DOUBLE_AUTHORISATION);
					
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ; 
					this.lstDPMStatus.Visible = false ; 
					lblTransaction.Text = "";
					lblDpmStatus.Text = "";
					int pageNumber  ;
					pageNumber = System.Int32.Parse(this.hdnCurrentPage.Value);

					//inserted lines start
					if(optFormat1.Checked)
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupPendingRelease.xslt";
					else if(optFormat2.Checked)
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupPendingRelease2.xslt";
					else if(optFormat3.Checked)
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupPendingRelease3.xslt";
					
					
					//
					//inserted lines end
						
					//this.pageBind(INST_Search.PAGE_SIZE ,pageNumber,false);
					break ;
				case "REJECT_INST" : 
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 	
					this.cmdReject.Style["display"]= "inline" ;					
					this.cmdSetRejectionReason.Style["display"]  = "inline";
					this.cmdReleasePending.Style["display"]= "none";  
					this.cmdCancelInst.Style["display"]= "none";
					this.cmdCancelReEnterInst.Style["display"]="none";
					this.cmdRelease.Style["display"]= "none"; 					
					this.cmdModify.Style["display"]= "none"; 					 					
					lblTitle.Text = "Reject Instructions";		
					this.lblTransaction.Visible= true;
					//added by jigar
					this.hdn.Value="1";
					//end
					//if(this.hdnBoStatus.Value=="")
					//{
					this.StatusBind() ;	
					//}
					//added
					//this.StatusBind() ;	
					this.lstStatus.Visible = true ; 
					
					this.lstDPMStatus.Style["display"]= "none";
					//end	

					//this.StatusBind() ;			
					//this.hdnCurrentPage.Value  =  INST_Search.START_PAGE.ToString()  ;	
					/*
					this.lstInstructionCode.Items.Remove(this.lstInstructionCode.Items.FindByValue(""));							
					oList = new ListItem ("Reject Candidate","" + (int)InstructionMngr.InstructionStatusCodes.CAPTURED_AT_BO);
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ; 
					*/

					//this.lstDPMStatus.Visible = false ; 

					//lblTransaction.Text = "";						
					lblDpmStatus.Text = "";
					//pageNumber = System.Int32.Parse(this.hdnCurrentPage.Value);
					
					//inserted lines start

					if(optFormat1.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupReject.xslt";																						
					else if(optFormat2.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupReject2.xslt";
					else if(optFormat3.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupReject3.xslt";

					//inserted lines end								
					//this.pageBind(INST_Search.PAGE_SIZE ,pageNumber,false) ;									
					break ;

				case "RELEASE_INST" :
					Trace.Write("1");		
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 	
					this.cmdReject.Style["display"]= "none" ;					
					this.cmdSetRejectionReason.Style["display"]  = "none";
					this.cmdReleasePending.Style["display"]= "none";  
					this.cmdCancelInst.Style["display"]= "none";
					this.cmdCancelReEnterInst.Style["display"]="none";
					this.cmdRelease.Style["display"]= "inline"; 					
					lblTitle.Text = "Release Instructions";
					Trace.Write("2");
					this.StatusBind() ;			
					Trace.Write("3");
					//this.hdnCurrentPage.Value  =  INST_Search.START_PAGE.ToString()  ;	
					Trace.Write("4");
					oList = new ListItem ("Release Candidate",(int)InstructionMngr.InstructionStatusCodes.CAPTURED_AT_BO + "," 
						+ (int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT);
					oList.Selected = true ;
					Trace.Write("5");
					this.lstStatus.Items.Add(oList);
					Trace.Write("6");
					this.lstStatus.Visible = false ; 
					this.lstDPMStatus.Visible = false ; 
					lblTransaction.Text = "";						
					lblDpmStatus.Text = "";
					pageNumber = System.Int32.Parse(this.hdnCurrentPage.Value);

					//inserted lines start

					if(optFormat1.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookup.xslt";	
					else if(optFormat2.Checked)
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookup2.xslt";
					else if(optFormat3.Checked)
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookup3.xslt";

					//inserted lines end																	
					Trace.Write("7");
					//this.pageBind(INST_Search.PAGE_SIZE ,pageNumber,false) ;									
					Trace.Write("8");
					break ;

				case "CANCEL_INST" : 							
					this.cmdNext.Visible = true ;  
					this.cmdPrev.Visible = true ; 	
					this.cmdLast.Style["display"] = "inline";
					this.cmdFirst.Style["display"] = "inline";
					this.cmdReject.Style["display"]= "none" ;					
					this.cmdSetRejectionReason.Style["display"]  = "none";
					this.cmdReleasePending.Style["display"]= "none";  
					this.cmdCancelInst.Style["display"]= "inline";
					this.cmdCancelReEnterInst.Style["display"]="inline";
					this.cmdRelease.Style["display"]= "none"; 
					this.cmdModify.Style["display"]= "none"; 					 
					lblTitle.Text = "Cancel Instructions";				
					this.cmdSetRejectionReason.Style["display"]  = "inline";
								
					this.StatusBind() ;
                    //this.hdnCurrentPage.Value  =  INST_Search.START_PAGE.ToString()  ;	
                    if (lstInstructionCode.Value.Trim() == "A")
                    {
                        oList = new ListItem("Cancel Candidate", (int)InstructionMngr.InstructionStatusCodes.CAPTURED_AT_BO + ","
                            + (int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT + "," + (int)InstructionMngr.InstructionStatusCodes.PENDING_FOR_DOUBLE_AUTHORISATION + "," + (int)InstructionMngr.InstructionStatusCodes.RELEASED_AT_BO);
                    }
                    else {
                        oList = new ListItem("Cancel Candidate", (int)InstructionMngr.InstructionStatusCodes.CAPTURED_AT_BO + ","
                            + (int)InstructionMngr.InstructionStatusCodes.REJECTED_BY_CDS_IMPORT + "," + (int)InstructionMngr.InstructionStatusCodes.PENDING_FOR_DOUBLE_AUTHORISATION);
                    }
					oList.Selected = true ;
					this.lstStatus.Items.Add(oList);
					this.lstStatus.Visible = false ; 
					this.lstDPMStatus.Visible = false ; 
					lblTransaction.Text = "";						
					lblDpmStatus.Text = "";
					//pageNumber = System.Int32.Parse(this.hdnCurrentPage.Value);
					//inserted lines start

					if(optFormat1.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupCancel.xslt";																						
					else if(optFormat2.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupCancel2.xslt";
					else if(optFormat3.Checked)  
						this.XmlInstructionLookup.TransformSource 
							= "css/InstructionLookupCancel3.xslt";

					//inserted lines end
																	
					//this.pageBind(INST_Search.PAGE_SIZE ,pageNumber,false) ;																				
					break;
				default :						
					break;
			}
			# endregion 
			# region check for operation access show/hide buttons
			//check for operation access 
			UserManager oUserManager = new UserManager();
			oUserManager.dataConnection = this.oSYSCon ;
			oUserManager.Initialize(); 				
			//Added by Jigar on 09-05
			// to visible/invisible Release All Instruction checkbox.
			if(oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL.RELEASE_ALL_INSTRUCTION ))
			{
				this.chkReleaseAll.Visible=true;
				this.lblReleaseAll.Visible = true;
			}
			else
			{
				this.chkReleaseAll.Visible=false;
				this.lblReleaseAll.Visible = false;
			}
	
			this.cmdRelease.Visible  
				= oUserManager.CheckUserAccessForOperation(strUserId, OperationManager.CDSL.RELEASE_INSTRUCTION );												
			this.cmdReleasePending.Visible 
				= oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.RELEASE_PENDING_INSTRUCTION) ;
			this.cmdCancelInst.Visible 
				= oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.CANCEL_INSTRUCTION);			 			
			this.cmdView.Visible 
				= oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.VIEW_INSTRUCTION);			 			
			this.cmdModify.Visible 
				= oUserManager.CheckUserAccessForOperation(strUserId,OperationManager.CDSL.MODIFY_INSTRUCTION);
			#endregion 
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
		}


		#region Web Form Designer generated code
		override protected void OnInit(EventArgs e)
		{
			//
			// CODEGEN: This call is required by the ASP.NET Web Form Designer.
			//
			InitializeComponent();
			//MyInitializeComponent();
			base.OnInit(e);
		}
		
		/// <summary>
		/// Required method for Designer support - do not modify
		/// the contents of this method with the code editor.
		/// </summary>
		private void InitializeComponent()
		{    
			this.cmdModify.Click += new System.EventHandler(this.cmdModify_Click);
			this.cmdView.Click += new System.EventHandler(this.cmdView_Click);
			this.cmdRelease.Click += new System.EventHandler(this.cmdReleaseAll_Click);
			this.cmdReleaseAll.Click += new System.EventHandler(this.cmdReleaseAll_Click);
			this.cmdReleasePending.Click += new System.EventHandler(this.cmdReleasePending_Click);
			this.cmdReject.Click += new System.EventHandler(this.cmdReject_Click);
			this.cmdCancelInst.Click += new System.EventHandler(this.cmdCancelInst_Click);
			this.cmdCancelReEnterInst.Click += new System.EventHandler(this.cmdCancelReEnterInst_Click);
			this.cmdSearchInst.ServerClick += new System.EventHandler(this.cmdSearchInst_ServerClick);
			this.cmdViewSlip.ServerClick += new System.EventHandler(this.cmdViewSlip_ServerClick);
			this.cmdFirst.ServerClick += new System.EventHandler(this.cmdFirst_ServerClick);
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdPrev_ServerClick);
			this.cmdNext.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdLast.ServerClick += new System.EventHandler(this.cmdLast_ServerClick);
			this.Load += new System.EventHandler(this.Page_Load);

		}
		private void MyInitializeComponent()
		{    
			this.cmdModify.Click += new System.EventHandler(this.cmdModify_Click);
			this.cmdView.Click += new System.EventHandler(this.cmdView_Click);
			this.cmdRelease.Click += new System.EventHandler(this.cmdRelease_Click);
			this.cmdReleasePending.Click += new System.EventHandler(this.cmdReleasePending_Click);
			this.cmdReject.Click += new System.EventHandler(this.cmdReject_Click);
			this.cmdCancelInst.Click += new System.EventHandler(this.cmdCancelInst_Click);
			this.cmdFirst.ServerClick += new System.EventHandler(this.cmdFirst_ServerClick);
			this.cmdPrev.ServerClick += new System.EventHandler(this.cmdPrev_ServerClick);
			this.cmdNext.ServerClick += new System.EventHandler(this.cmdNext_ServerClick);
			this.cmdLast.ServerClick += new System.EventHandler(this.cmdLast_ServerClick);
			this.Load += new System.EventHandler(this.Page_Load);

		}

		#endregion
		#region private user defined methods
		private void bindList()
		{			
			//this.lstInstructionCode
			InstructionMngr oInstMngr = new eDPBOS.CDSL.InstructionMngr();   
			oInstMngr.ConnCdsl = this.oConnCdsl;
			oInstMngr.Initialize();
			string command ="";
			command  = this.hdnDBOPMode.Value.Trim();
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Hidden Command is :"+command);
			if(command.Trim().Length <= 0 || command.Trim().ToUpper() == "MODIFY" )
			{
				oDVInstructions = oInstMngr.getInstructionCodesForViewInstructionExceptPledge(oUserSession.UserId);
			}
			else
			{
				
				oDVInstructions = oInstMngr.getInstructionCodesForViewInstruction(oUserSession.UserId);
			}

			int i=0;
			System.Web.UI.WebControls.ListItem itm;   
			string instTypeCode;
			string instTypeDescription;	
			this.lstInstructionCode.Items.Clear();
			itm = new ListItem("--All--","");
			// this.lstInstructionCode.Items.Add(itm);							
			for(i=0;i<oDVInstructions.Count; i++)
			{
				instTypeCode = oDVInstructions.Table.Rows[i]["INST_CODE"].ToString();
				instTypeDescription = oDVInstructions.Table.Rows[i]["DESCRIPTION"].ToString();
				itm = new ListItem(instTypeDescription, instTypeCode);
				if(instTypeCode.ToUpper() != "GN")
					this.lstInstructionCode.Items.Add(itm);
					
			}
		
		
		}
		private void StatusBind()
		{
			eDPBOS.CDSL.CDSLBOMaster oBoMaster = new CDSLBOMaster(); 
			oBoMaster.ConnCdsl = this.oConnCdsl;

			string abc= this.hdn.Value.ToString();
			// added by jigar on 06-12-2005
			// Reason: Released Instruction are also allowed to be Rrejected, so change is made to retrieving relavent BO_STATUS in Listbox.
			if(abc.Trim()=="1" || this.hdnBoStatus.Value!="")
			{
				oDVTransactionStatus = oBoMaster.GetInstBOTransactionStatus(abc); 
				this.lstStatus.DataSource =	oDVTransactionStatus ;								
				this.lstStatus.DataBind (); 				
				//ListItem itm = this.lstStatus.Items[0];
				
			}
			else
			{
			
				oDVTransactionStatus = oBoMaster.GetInstBOTransactionStatus(); 
				this.lstStatus.DataSource =	oDVTransactionStatus ;								
				this.lstStatus.DataBind (); 				
				ListItem itm1 = this.lstStatus.Items[0];
				ListItem itm = new ListItem("--All--","") ;	
				this.lstStatus.Items.Insert(0, itm);			
			}
		}

		private void BindXmlDPMStatus()
		{
			string DpmSatausXml="";
			eDPBOS.CDSL.InstructionMngr oInstructionMngr = new eDPBOS.CDSL.InstructionMngr(); 
			oInstructionMngr.ConnCdsl = this.oConnCdsl;
			DpmSatausXml = oInstructionMngr.GetXmlDpmStatus(); 

			string script = "";				
			script += "<xml id='XMLDPM'>" ;		
			script += DpmSatausXml ;
			script += "</xml>" ;		
			this.RegisterClientScriptBlock("xml", script);			

		}
		private void pageBind(int pageSize,int currentPage,bool bindReleaseResult)		
		{	
			Trace.Write("in page bind");
			this.hdnInstructionCode.Value = this.lstInstructionCode.Value ;   
			//added on 31-march
			//this.txthdnDpmStatus.Value = this.lstDPMStatus.SelectedIndex;//.Value;
			//txthdnDpmStatus.Value =this.lstDPMStatus.Items[this.lstDPMStatus.SelectedIndex].Value.ToString();

			if(currentPage==1) 		
			{
				this.cmdPrev.Disabled  = true ; 
				this.cmdFirst.Disabled = true ;
			}
			else 
			{
				this.cmdPrev.Disabled = false ; 
				this.cmdFirst.Disabled = false;
			}	
			try
			{			
				eDPBOS.CDSL.InstructionMngr  oInstmngr
					=  new eDPBOS.CDSL.InstructionMngr();			
				dsInstructionList = new DataSet();	
				long iFromClient;
				long iToClient;
				
				int iDPMStatus=0;
				string iFromSlip="0",iToSlip="0";
			
				DateTime fromDate; 
				DateTime toDate;
				DateTime fromExecDate; 
				DateTime toExecDate;
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					  				 
				
				//string sTranStatus =this.hdnBoStatus.Value.Trim();
				string sTranStatus ="";
				if(this.lstStatus.Visible == true)
				{
					sTranStatus =this.hdnBoStatus.Value.Trim();
				}
				else
				{
					sTranStatus = this.lstStatus.SelectedValue.Trim(); 
				}

				if (this.txtEntryOnFrm.Value.Trim()!="dd/mm/yyyy" )				
					fromDate  = System.DateTime.Parse(this.txtEntryOnFrm.Value,format) ;
				else 
					fromDate = System.DateTime.MinValue ; 

				if (this.txtEntryOnTo.Value.Trim()!="dd/mm/yyyy" )				
					toDate  = System.DateTime.Parse(this.txtEntryOnTo.Value,format) ;
				else 
					toDate = System.DateTime.MinValue ; 

				if (this.txtExecDtFrom.Value.Trim()!="dd/mm/yyyy" )				
					fromExecDate  = System.DateTime.Parse(this.txtExecDtFrom.Value,format) ;
				else 
					fromExecDate = System.DateTime.MinValue ; 

				if (this.txtExecDtTo.Value.Trim()!="dd/mm/yyyy" )				
					toExecDate  = System.DateTime.Parse(this.txtExecDtTo.Value,format) ;
				else 
					toExecDate = System.DateTime.MinValue ; 
				
				if(this.txtFromClientId.Value.Trim().Length==0)
					iFromClient=-1;
				else
					iFromClient=System.Int64.Parse(this.txtFromClientDpId.Value.ToString().Trim() +  this.txtFromClientId.Value.ToString().Trim());
				if(this.txtToClientId.Value.Trim().Length==0)
					iToClient=-1;
				else
					iToClient=System.Int64.Parse(this.txtToClientDpId.Value.ToString().Trim() + this.txtToClientId.Value.ToString().Trim());
				
				if(this.txthdnDpmStatus.Value=="0" || this.txthdnDpmStatus.Value=="")
					iDPMStatus=-1;
				else
					iDPMStatus=System.Int32.Parse(txthdnDpmStatus.Value);
				iFromSlip = this.txtSlipNoFrm.Value.Trim().Length==0 ? "-1" : this.txtSlipNoFrm.Value;
				iToSlip  = this.txtSlipNoTo.Value.Trim().Length==0 ? "-1" : this.txtSlipNoTo.Value;
				oInstmngr.ConnCdsl  = this.oConnCdsl;				
				int totalRecs=0;				
				string userId = "";
				userId = oUserSession.UserId.ToString().Trim() ;
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inst Code" + this.lstInstructionCode.Value);


				//Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Status Code" + this.lstStatus.SelectedItem.Value.ToString());
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Status Code" + this.lstStatus.SelectedValue.ToString());
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Series" + txtSlipSeries.Value );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"From slip" + iFromSlip.ToString());
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"To slip" + iToSlip.ToString());
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inst From" + this.txtINstructionIdFrm.Value );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inst To" + this.txtINstructionIdTo.Value );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"From Client" + this.txtFromClientId.Value );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"To Client" + this.txtToClientId.Value );
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"From Date" + fromDate.ToString("dd-mm-yyyy"));
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"To Date" + toDate.ToString("dd-mm-yyyy"));
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"DP St" + iDPMStatus.ToString());
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"user id" + userId);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"" + this.txtInstNumFrom.Text);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"" + this.txtInstNumTo.Text);	

				string sInstCode="";
				if(this.hdnSlipOpMode.Value.Trim()=="Slip")
				{
					sInstCode = this.hdnInstCodeForSlip.Value;
				}
				else
				{
					sInstCode = this.lstInstructionCode.Value;
				}
				

				//				dsInstructionList = oInstmngr.DSGetInstructionList(
				//					this.txtEntryBy.Value.Trim(),
				//					this.txtLocation.Value.Trim(),
				//					this.lstInstructionCode.Value ,this.lstStatus.SelectedValue.ToString(),  
				//					this.txtSlipSeries.Value.Trim(),
				//					iFromSlip.ToString(),iToSlip.ToString(),
				//					this.txtINstructionIdFrm.Value ,this.txtINstructionIdTo.Value ,
				//					this.txtInstNumFrom.Text, this.txtInstNumTo.Text, 
				//					iFromClient,iToClient,
				//					fromDate,toDate,fromExecDate,toExecDate,iDPMStatus,
				//					currentPage,
				//					INST_Search.PAGE_SIZE ,
				//					userId,												
				//					ref totalRecs);  

				//this.lstStatus.SelectedValue.ToString()

				dsInstructionList = oInstmngr.DSGetInstructionList(
					this.txtEntryBy.Value.Trim(),
					this.txtLocation.Value.Trim(),
					sInstCode ,sTranStatus,  
					this.txtSlipSeries.Value.Trim(),
					iFromSlip.ToString(),iToSlip.ToString(),
					this.txtINstructionIdFrm.Value ,this.txtINstructionIdTo.Value ,
					this.txtInstNumFrom.Text, this.txtInstNumTo.Text, 
					iFromClient,iToClient,
					fromDate,toDate,fromExecDate,toExecDate,iDPMStatus,
					currentPage,
					INST_Search.PAGE_SIZE ,
					userId,												
					ref totalRecs);  
				if(dsInstructionList == null) 
				{					
					Trace.Write("dsInstructionList Is NULL");
					this.lblMsg.Text = oInstmngr.GetLastError();
					return;
				}
				Trace.Write(dsInstructionList.Tables[0].Rows.Count.ToString());
				this.lblPageDetails.Text =  " Total records :<b>" + totalRecs +"</b>" ; 			
				this.currentpg.Text = currentPage.ToString();  
				
				if (totalRecs >  currentPage * INST_Search.PAGE_SIZE)				
				{
					this.cmdNext.Disabled = false ;				
					this.cmdLast.Disabled = false ;				
				}
				else 			
				{
					this.cmdNext.Disabled = true; 
					this.cmdLast.Disabled = true;
				}

				if (dsInstructionList != null )
				{
					if ((totalRecs % INST_Search.PAGE_SIZE) > 0)
						TotalPg.Text = ((totalRecs / INST_Search.PAGE_SIZE)+ 1).ToString();
					else
						TotalPg.Text = (totalRecs / INST_Search.PAGE_SIZE).ToString();
				}

				if ( dsInstructionList == null )				
					this.lblMsg.Text  = "["+oInstmngr.GetLastError()+"]"  ;								

				if(dsInstructionList.Tables[0].Rows.Count ==0)
				{
					this.cmdNext.Disabled = true;  
					this.cmdFirst.Disabled = true;
					this.lblMsg.Text = "[No Records found]";				
				}

				if (retValueReleaseOprtn.Count !=0 )
				{		
				
					//inserted lines

					if(this.optFormat1.Checked == true)
					{
						switch(this.hdnCommand.Value)
						{
							case  "RELEASE_PENDING_INST"  :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupPendingReleaseResp.xslt";						
								break ;
							case "RELEASE_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupResp.xslt";														
								break ;
							case "CANCEL_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupCancelResp.xslt";														
								break ;
							case "REJECT_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupRejectResp.xslt";														
								break ;
							default :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupResp.xslt";																						
								break;
						}
					}
					else if(this.optFormat2.Checked == true)
					{
								
						switch(this.hdnCommand.Value)
						{
							case  "RELEASE_PENDING_INST"  :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupPendingReleaseResp2.xslt";						
								this.cmdModify.Style["display"]  = "none";
								break ;
							case "RELEASE_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupResp2.xslt";														
								break ;
							case "CANCEL_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupCancelResp2.xslt";														
								break ;
							case "REJECT_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupRejectResp2.xslt";														
								break ;
							default :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupResp2.xslt";																						
								break;
						}
					
					}
					else if(this.optFormat3.Checked == true)
					{
								
						switch(this.hdnCommand.Value)
						{
							case  "RELEASE_PENDING_INST"  :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupPendingReleaseResp3.xslt";						
								this.cmdModify.Style["display"]  = "none";
								break ;
							case "RELEASE_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupResp3.xslt";														
								break ;
							case "CANCEL_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupCancelResp3.xslt";														
								break ;
							case "REJECT_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupRejectResp3.xslt";														
								break ;
							default :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupResp3.xslt";																						
								break;
						}
					
					}
					
					
					//inserted lines end

					//retValue = retValueReleaseOprtn ;
					DataTable oTable = new DataTable();						
					oTable = dsInstructionList.Tables["INSTRUCTIONS"];												
					oTable.Columns.Add("RESPONSE") ;
					foreach(string[] idandResponse  in retValueReleaseOprtn)
					{
						foreach (DataRow oRow in oTable.Rows)
						{								
							if  ( oRow["INST_ID"].ToString().Trim() == idandResponse[0].Trim() )
							{
								oRow["RESPONSE"] = idandResponse[1] ; 									
							}
						}					
					}					
					dsInstructionList.Tables.Remove("INSTRUCTIONS")  ;
					dsInstructionList.Tables.Add(oTable);	
					XmlDataDocument docInstList = new XmlDataDocument(dsInstructionList); 									
					this.XmlInstructionLookup.Document = docInstList;	
						
				}
				else 
				{
					this.lblMsg.Text = "";		
					//inserted lines start
			
					if(this.optFormat1.Checked == true)
					{
						switch(this.hdnCommand.Value)
						{
							case  "RELEASE_PENDING_INST"  :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupPendingRelease.xslt";
								break ;
							case "RELEASE_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookup.xslt";													
								break ;
							case "REJECT_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupReject.xslt";													
								break ;
							case "CANCEL_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupCancel.xslt";
								break ;
							default :
								this.XmlInstructionLookup.TransformSource ="css/InstructionViewLookup.xslt";		
								break;
						}
					}
					else if(this.optFormat2.Checked == true)
					{
						switch(this.hdnCommand.Value)
						{
							case  "RELEASE_PENDING_INST"  :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupPendingRelease2.xslt";
								this.cmdModify.Style["display"]  = "none";
								break ;
							case "RELEASE_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookup2.xslt";													
								break ;
							case "REJECT_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupReject2.xslt";													
								break ;
							case "CANCEL_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupCancel2.xslt";
								break ;
							default :
								this.XmlInstructionLookup.TransformSource ="css/InstructionViewLookup2.xslt";		
								break;
						}
					}
					else if(this.optFormat3.Checked == true)
					{
						switch(this.hdnCommand.Value)
						{
							case  "RELEASE_PENDING_INST"  :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupPendingRelease3.xslt";
								this.cmdModify.Style["display"]  = "none";
								break ;
							case "RELEASE_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookup3.xslt";													
								break ;
							case "REJECT_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupReject3.xslt";													
								break ;
							case "CANCEL_INST" :
								this.XmlInstructionLookup.TransformSource ="css/InstructionLookupCancel3.xslt";
								break ;
							default :
								this.XmlInstructionLookup.TransformSource ="css/InstructionViewLookup3.xslt";		
								break;
						}
					}
					
					//inserted lines end

					XmlDataDocument docInstList = new XmlDataDocument(dsInstructionList); 				
					this.RegisterClientScriptBlock("XmlCacheInstr","<XML id='XmlCacheInstr'>" + 
						docInstList.InnerXml.ToString().Replace("&lt;","<").Replace("&gt;",">") 
						+"</XML>"); 
					this.XmlInstructionLookup.Document = docInstList;							
				}					
						
				
			}
			catch (Exception ex)
			{				
				this.lblMsg.Text = ex.Message+ex.StackTrace;			
			}

		}
		#endregion

		private void cmdModify_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			
			InstSearchFilterSession  oFilter = new InstSearchFilterSession();
			oFilter.EntryBy  = this.txtEntryBy.Value ;
			oFilter.LocationId  = this.txtLocation.Value ;

			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					  				 
			if (this.txtEntryOnFrm.Value.Trim()!="dd/mm/yyyy" )				
				oFilter.EntryOnFrom  = System.DateTime.Parse(this.txtEntryOnFrm.Value,format) ;
			else 
				oFilter.EntryOnFrom = System.DateTime.MinValue ; 

			if (this.txtEntryOnTo.Value.Trim()!="dd/mm/yyyy")
				oFilter.EntryOnTo = System.DateTime.Parse(this.txtEntryOnTo.Value,format) ;
			else 
				oFilter.EntryOnTo  = System.DateTime.MinValue ;

			if (this.txtExecDtFrom.Value.Trim()!="dd/mm/yyyy" )
				oFilter.ExecDtFrom  = System.DateTime.Parse(this.txtExecDtFrom.Value,format) ;
			else 
				oFilter.ExecDtFrom = System.DateTime.MinValue ; 

			if (this.txtExecDtTo.Value.Trim()!= "dd/mm/yyyy")
				oFilter.ExecDtTo = System.DateTime.Parse(this.txtExecDtTo.Value,format) ;
			else 
				oFilter.ExecDtTo = System.DateTime.MinValue ;

			oFilter.InstructionCode = this.lstInstructionCode.Value;
			oFilter.TransactionStatus = this.lstStatus.SelectedItem.Value ; 
			oFilter.instructionIdFrom = this.txtINstructionIdFrm.Value;  
			oFilter.instructionIdTo = this.txtINstructionIdTo.Value ;
			oFilter.InstNoFrom=this.txtInstNumFrom.Text;
			oFilter.InstNoTo=this.txtInstNumTo.Text;

			if (this.hdnCurrentPage.Value!="")
				oFilter.PageNumber = System.Int32.Parse (this.hdnCurrentPage.Value) ;			
			if (this.hdnNumberOfRecords.Value!="")
				oFilter.PageSize  = System.Int32.Parse(this.hdnNumberOfRecords.Value) ;			
			oFilter.command  = this.hdnCommand.Value; 
			 
			oFilter.slipNumberFrom = this.txtSlipNoFrm.Value ;
			oFilter.slipNumberTo = this.txtSlipNoTo.Value  ;  			
			oFilter.DPMStatus = this.txthdnDpmStatus.Value;
			oFilter.SlipSeries=this.txtSlipSeries.Value;
			oFilter.FromClientId=this.txtFromClientId.Value;
			oFilter.ToClientId=this.txtToClientId.Value;
			if(this.optFormat1.Checked == true)
			{
				oFilter.DisplayFormat = "W"; // Wrapped
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside if: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			else if(this.optFormat2.Checked == true)
			{
				oFilter.DisplayFormat = "S"; // Single Line
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside else: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			else if(this.optFormat3.Checked == true)
			{
				oFilter.DisplayFormat = "SLIP"; // SlipWise
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside else: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			else 
			{
				oFilter.DisplayFormat = "S"; // Single Line
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside else: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			Page.Session.Add("CdslInstructionFilter" ,oFilter);			
			string InstructionCode= "";
			string Command = "MODIFY"; 
			string InstId = this.hdnSelectedItem.Value;												
			InstructionCode  = Request.Form["hdnInstructionCode"].ToString();

			switch(InstructionCode)
			{				
				
				case Instruction.InstructionCodes.PLEDGE_CONFIRMATION :
					Server.Transfer("INST_PledgeConfirmation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break;  	
				case Instruction.InstructionCodes.INTER_DEPOSITORY  :
					Server.Transfer("INST_InterDP.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ;
					break;  				
				case Instruction.InstructionCodes.OFF_MARKET :
					Server.Transfer("INST_OffMkt.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ;
					break;  				
				case Instruction.InstructionCodes.ON_MARKET:
					Server.Transfer("INST_ONMkt.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ;
					break;  				
				case Instruction.InstructionCodes.DEMAT :
					Server.Transfer("INST_DematInstruction.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ;
					break;  			  
				/*case Instruction.InstructionCodes.REMAT :
					Server.Transfer("INST_RematRequest.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ;
					break; */
				case Instruction.InstructionCodes.REMAT :
					Server.Transfer("INST_RematRequest.aspx?InstType=REMAT&INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break; 
				case Instruction.InstructionCodes.REPURCHASE :
					Server.Transfer("INST_RematRequest.aspx?InstType=REPURCHASE&INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break; 
				case Instruction.InstructionCodes.PLEDGE_INITIATION  :
					Server.Transfer("INST_PledgeInitiation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break; 							
				case Instruction.InstructionCodes.PLEDGE_INVOCATION :
					Server.Transfer("INST_PledgeInvocation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break; 
				case Instruction.InstructionCodes.PLEDGE_INVOCATION_CONFIRMATION :
					Server.Transfer("INST_PledgeInvokeConfirmation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break;
				case Instruction.InstructionCodes.PLEDGE_CLOSURE :
					Server.Transfer("INST_PledgeClosure.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ; 
					break;
				case Instruction.InstructionCodes.PLEDGE_CLOSURE_CONFIRMATION :
					Server.Transfer("INST_PledgeClosureConfirmation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ; 
					break;  
				case Instruction.InstructionCodes.EARLY_PAYIN :
					Server.Transfer("INST_EarlyPayIn.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ; 
					break;	
				default :
					this.lblMsg.Text = "[Instrctn type not included ]" + "Instruction type = " + InstructionCode;
					//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value );
					//this.PageBind(this.PageSize,currentPage,false);   
					break;
			}
		}

		

		private void cmdView_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			InstSearchFilterSession  oFilter = new InstSearchFilterSession();
			oFilter.EntryBy  = this.txtEntryBy.Value ;	
			oFilter.LocationId  = this.txtLocation.Value ;

			System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					 

			if (this.txtEntryOnFrm.Value.Trim()!="dd/mm/yyyy" )
				oFilter.EntryOnFrom  = System.DateTime.Parse(this.txtEntryOnFrm.Value,format) ;
			else 
				oFilter.EntryOnFrom = System.DateTime.MinValue ; 
			if (this.txtEntryOnTo.Value.Trim()!= "dd/mm/yyyy")
				oFilter.EntryOnTo = System.DateTime.Parse(this.txtEntryOnTo.Value,format) ;
			else 
				oFilter.EntryOnTo  = System.DateTime.MinValue ;

			if (this.txtExecDtFrom.Value.Trim()!="dd/mm/yyyy" )
				oFilter.ExecDtFrom  = System.DateTime.Parse(this.txtExecDtFrom.Value,format) ;
			else 
				oFilter.ExecDtFrom = System.DateTime.MinValue ; 

			if (this.txtExecDtTo.Value.Trim()!= "dd/mm/yyyy")
				oFilter.ExecDtTo = System.DateTime.Parse(this.txtExecDtTo.Value,format) ;
			else 
				oFilter.ExecDtTo = System.DateTime.MinValue ;

			oFilter.InstructionCode = this.lstInstructionCode.Value;
			oFilter.TransactionStatus = this.lstStatus.SelectedItem.Value ; 
			oFilter.instructionIdFrom = this.txtINstructionIdFrm.Value;  
			oFilter.instructionIdTo = this.txtINstructionIdTo.Value ;
			oFilter.InstNoFrom=this.txtInstNumFrom.Text;
			oFilter.InstNoTo=this.txtInstNumTo.Text;

			if (this.hdnCurrentPage.Value!="")
				oFilter.PageNumber = System.Int32.Parse (this.hdnCurrentPage.Value) ;			
			if (this.hdnNumberOfRecords.Value!="")
				oFilter.PageSize  = System.Int32.Parse(this.hdnNumberOfRecords.Value) ;			
			oFilter.command  = this.hdnCommand.Value ;				
			oFilter.slipNumberFrom = this.txtSlipNoFrm.Value ;
			oFilter.slipNumberTo = this.txtSlipNoTo.Value  ;
			oFilter.DPMStatus = this.txthdnDpmStatus.Value;
			oFilter.SlipSeries=this.txtSlipSeries.Value;
			oFilter.FromClientId=this.txtFromClientId.Value;
			oFilter.ToClientId=this.txtToClientId.Value;					
			if(this.optFormat1.Checked == true)
			{
				oFilter.DisplayFormat = "W"; // Wrapped
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside if: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			else if(this.optFormat2.Checked == true)
			{
				oFilter.DisplayFormat = "S"; // Single Line
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside else: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			else if(this.optFormat3.Checked == true)
			{
				oFilter.DisplayFormat = "SLIP"; // SlipWise
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside else: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			else 
			{
				oFilter.DisplayFormat = "S"; // Single Line
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Inside else: oFilter.DisplayFormat "+oFilter.DisplayFormat );
			}
			Session.Add("CdslInstructionFilter" ,oFilter);				
			string InstructionCode= "";
			string Command = "VIEW"; 
			string InstId = this.hdnSelectedItem.Value;									
			InstructionCode  = Request.Form["hdnInstructionCode"].ToString();			

			switch(InstructionCode)
			{
				
				case Instruction.InstructionCodes.INTER_DEPOSITORY  :
					Server.Transfer("INST_InterDP.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim());
					break;  				
				case Instruction.InstructionCodes.OFF_MARKET  :
					Server.Transfer("INST_OffMkt.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim());
					break;  				
				case Instruction.InstructionCodes.DEMAT  :
					Server.Transfer("INST_DematInstruction.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim());
					break;  				
				/*case Instruction.InstructionCodes.REMAT :
					Server.Transfer("INST_RematRequest.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break; */

				case Instruction.InstructionCodes.REMAT :
					Server.Transfer("INST_RematRequest.aspx?InstType=REMAT&INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim());
					break;  							
				case Instruction.InstructionCodes.REPURCHASE:
					Server.Transfer("INST_RematRequest.aspx?InstType=REPURCHASE&INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim());
					break;  							
		
				case Instruction.InstructionCodes.ON_MARKET :
					Server.Transfer("INST_ONMkt.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim());
					break;  						
				case Instruction.InstructionCodes.PLEDGE_INITIATION  :
					Server.Transfer("INST_PledgeInitiation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break;  						
				case Instruction.InstructionCodes.PLEDGE_INVOCATION :
					Server.Transfer("INST_PledgeInvocation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break;  						
				case Instruction.InstructionCodes.PLEDGE_CONFIRMATION :
					Server.Transfer("INST_PledgeConfirmation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break;  						
				case Instruction.InstructionCodes.PLEDGE_INVOCATION_CONFIRMATION :
					Server.Transfer("INST_PledgeInvokeConfirmation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ;
					break;
				case Instruction.InstructionCodes.PLEDGE_CLOSURE :
					Server.Transfer("INST_PledgeClosure.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ; 
					break;
				case Instruction.InstructionCodes.PLEDGE_CLOSURE_CONFIRMATION :
					Server.Transfer("INST_PledgeClosureConfirmation.aspx?INST_ID="+ InstId+ "&OP_ID="+Command) ; 
					break;  
				case Instruction.InstructionCodes.EARLY_PAYIN :
					Server.Transfer("INST_EarlyPayIn.aspx?INST_ID="+ InstId+ "&OP_ID="+Command+"&HAS_WARNINGS="+this.hdnHasWarnings.Value.Trim()) ; 
					break;  		
			
				default : 
					this.lblMsg.Text = "Instruction type = " + InstructionCode;
					//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value );
					//this.PageBind(this.PageSize,currentPage,false);   
					break;
			}
		
		}

		private void cmdRelease_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();			
			try 
			{
				oInstMngr.ConnCdsl = this.oConnCdsl;
				ArrayList InstList = new ArrayList(); 			
				string instCode;
				string instId ; 
				DateTime timeStamp ; 
				char[] delim = {','};
				char[] delimDollar = {'$'};
				char[] delimHash = {'#'};

				if(Request.Form["chkStatus"]!= null )
				{
					string [] Instructions =  Request.Form["chkStatus"].Split(delim);					
					int numberOfInst  = Instructions.Length ;										
					string sInstCodeId;
					string sResultMsg="<TR><TH>INST ID</TH><TH>RESPONSE</TH></TR>";
					for (int i=0 ; i<numberOfInst ; i++)
					{	                        														
						sInstCodeId = Instructions[i].Split(delimDollar)[0];
						instCode = sInstCodeId.Split(delimHash)[0];
						instId = sInstCodeId.Split(delimHash)[1];
					
						timeStamp=System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);
						//retValueReleaseOprtn.Add(oInstMngr.ReleaseInstruction(instCode,instId,strUserId,timeStamp));
						string []sResponse = oInstMngr.ReleaseInstruction(instCode,instId,strUserId,timeStamp);
						retValueReleaseOprtn.Add(sResponse);
						sResultMsg += "<TR><TD>"+sResponse[0].ToString()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>";

					}		
					this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");
				}			
				int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);				
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;				
				int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			
			}
		
		}

		private void cmdReleasePending_Click(object sender, System.EventArgs e)
		{
			///<HISTORY>
			///TRANSACTION REMOVED 
			///</HISORY>
			// need to pass inst transaction id 
			if (bSessionExpired) return;		
			eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();						
			
			hdnSetDefaultDates.Value = "FALSE"; 
			try 
			{
				oInstMngr.ConnCdsl  = this.oConnCdsl ;  
				ArrayList InstList = new ArrayList(); 			
				string instCode;
				string instId ; 
				DateTime timeStamp ;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				char[] delimHash = {'#'};

				if(Request.Form["chkPendingRelease"]!= null )
				{
					string [] Instructions =  Request.Form["chkPendingRelease"].Split(delim);					
					int numberOfInst  = Instructions.Length ;										
					string sInstCodeId;
					instId="";
					sInstCodeId="";
					instCode="";
					for (int i=0 ; i<numberOfInst ; i++)
					{	                        														
						//sInstCodeId =Instructions[i].Split(delimDollar)[0];
						sInstCodeId =Instructions[i].Trim()+","+sInstCodeId;
						instCode = sInstCodeId.Split(delimHash)[0];
						instId =sInstCodeId.Split(delimHash)[1];
							
						/*timeStamp=
							System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);																		
						retValueReleaseOprtn.Add(oInstMngr.ReleaseInstruction(instCode,instId,strUserId,timeStamp));*/
					}																

					sInstCodeId=Request.Form["chkPendingRelease"];
					DataSet dsInstListForRelease=new DataSet ();
					string retWarning="";
					string retMessage="";
					if(numberOfInst>0)
					{
						dsInstListForRelease=oInstMngr.ReleaseInst(instCode,oUserSession.UserId,"N",sInstCodeId,ref retWarning, ref retMessage);

						if( retWarning.Trim().ToUpper() == "TRUE")
						{
							string sResultMsg = "<TR><TD>"+"</TD><TD>"+"</TD></TR>";
							DataTableCollection dtColl=dsInstListForRelease.Tables;
							foreach(DataTable dt in dtColl )
							{
								DataRowCollection drColl=dt.Rows;
								foreach(DataRow dr in drColl)
								{
									sResultMsg += "<TR><TD>"+dr[0].ToString()+"</TD><TD>"+dr[2].ToString()+"</TD></TR>";
								}
							}
							this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");

							/*string msg ="Record(s) Released Successfully.";
							this.RegisterClientScriptBlock("","<script>ShowMessage('"+msg+"')</script>");
							*/

							this.divErrors.InnerHtml="";
							this.divErrors.Style["display"] ="none"; 
							this.DivToggleErros.Style["display"] ="none"; 
						}
				
						else
						{
				
							if(dsInstListForRelease == null) 
							{			
								this.lblMsg.Text = oInstMngr.GetLastError();
								return ;
							}
							else
							{
								int cnt=0;
								cnt = dsInstListForRelease.Tables[0].Rows.Count;
								if(dsInstListForRelease.Tables[0].Rows.Count!=0)
								{
									this.divErrors.Style["display"] ="block"; 
									this.DivToggleErros.Style["display"] ="block"; 

									XmlDataDocument docReleaseInstList = new XmlDataDocument(dsInstListForRelease); 		
									this.XmlReleaseAllInst.Document = docReleaseInstList ;
									//docReleaseInstList.Save("c:\\temp.xml");
								}
							}
						}
					}

				}
				
				int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);				
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;
				
				int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			
			}
		}

		private void cmdCancelInst_Click(object sender, System.EventArgs e)
		{
			///<HISTORY>
			///REMOVED TRANSACTION 
			///</HISTORY>
			/// need to pass inst transaction id 
			if (bSessionExpired) return;		
			eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();	
			
			hdnSetDefaultDates.Value = "FALSE"; 					
			try 
			{
				oInstMngr.ConnCdsl  = this.oConnCdsl;
				ArrayList InstList = new ArrayList(); 			
				string instCode;
				string instId ;  
				DateTime timeStamp ;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				char[] delimHash = {'#'};

				if(Request.Form["chkCancelInst"]!= null )
				{
					string RejectionCode ;
					try
					{
						RejectionCode =  hdnRejectionCode.Value ;
					}
					catch
					{
						RejectionCode = "";
					}

					string [] Instructions =  Request.Form["chkCancelInst"].Split(delim);					
					int numberOfInst  = Instructions.Length ;	
					string sInstCodeId;		
					// added on 30-12
					string sResultMsg="<TR><TH>INST ID</TH><TH>RESPONSE</TH></TR>";
					//end
					for (int i=0 ; i<numberOfInst ; i++)
					{	                        														
						sInstCodeId = Instructions[i].Split(delimDollar)[0];
						instCode = sInstCodeId.Split(delimHash)[0];
						instId = sInstCodeId.Split(delimHash)[1];						
						timeStamp=
							System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);																		

						//retValueReleaseOprtn.Add(oInstMngr.CancelInstruction(instCode,instId,RejectionCode,timeStamp));
						string []sResponse = oInstMngr.CancelInstruction(instCode, instId,RejectionCode,timeStamp);
						retValueReleaseOprtn.Add(sResponse);
						sResultMsg += "<TR><TD>"+sResponse[0].ToString()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>";
						//added
					}				
					this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");
											
				}				
				int currentPage = 1;
				if (this.hdnCurrentPage.Value.Trim()!="")
					currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);	
				hdnRejectionCode.Value="";			
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;	
				int currentPage = 1;
				if (this.hdnCurrentPage.Value.Trim()!="")
					currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);					
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			
			}
		}

		private void cmdReject_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			eDPBOS.CDSL.InstructionMngr  oInstMngr = new eDPBOS.CDSL.InstructionMngr();		
			hdnSetDefaultDates.Value = "FALSE"; 				
			try 
			{
				oInstMngr.ConnCdsl  = this.oConnCdsl;
				ArrayList InstList = new ArrayList(); 			
				string instCode;
				string instId ; 
				DateTime timeStamp ;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				char[] delimHash = {'#'};
								
				if(Request.Form["chkRejectInst"]!= null )
				{
					string [] Instructions =  Request.Form["chkRejectInst"].Split(delim);					
					int numberOfInst  = Instructions.Length ;
					string sInstCodeId;		
					string sResultMsg="<TR><TH>INST ID</TH><TH>RESPONSE</TH></TR>";
								
					for (int i=0 ; i<numberOfInst ; i++)
					{	                        														
						sInstCodeId = Instructions[i].Split(delimDollar)[0];
						instCode = sInstCodeId.Split(delimHash)[0];
						instId = sInstCodeId.Split(delimHash)[1];						
						timeStamp=
							System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);
						Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"TimeStamp is ",timeStamp.ToString());
						// retValueReleaseOprtn.Add(oInstMngr.RejectInstruction(instCode,instId,System.Int32.Parse(this.hdnRejectionCode.Value),timeStamp));
						string []sResponse = oInstMngr.RejectInstruction(instCode,instId,this.hdnRejectionCode.Value.ToString(),timeStamp);
						retValueReleaseOprtn.Add(sResponse);
						sResultMsg += "<TR><TD>"+sResponse[0].ToString()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>";
					
					}
					this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");
				 	
					hdnRejectionCode.Value = "0";	 											
				}				
				int currentPage = 1;
				if (this.hdnCurrentPage.Value.Trim()!="")
					currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);								
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Reject operation exception ," + ex.Message ;	
				int currentPage = 1;
				if (this.hdnCurrentPage.Value.Trim()!="")
					currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);					
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			
			}
		}

		private void cmdPrev_ServerClick(object sender, System.EventArgs e)
		{
			/*this.cmdNext.Disabled  = false  ; 
			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  			
			int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)- 1; 			
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			pageBind(INST_Search.PAGE_SIZE ,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Disabled  = true ; 
				this.cmdFirst.Disabled = true;
			}
			*/
			hdnSetDefaultDates.Value = "FALSE"; 
			this.cmdNext.Disabled  = false  ; 
			this.cmdLast.Disabled = false ;  
			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  			
			int pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)- 1; 			
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			pageBind(INST_Search.PAGE_SIZE ,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Disabled  = true ; 
				this.cmdFirst.Disabled = true ; 
			}
			
		}

		private void cmdNext_ServerClick(object sender, System.EventArgs e)
		{
			//			this.cmdPrev.Disabled = false ; 
			//			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  
			//			int pageindex = 2 ; 
			//			if (this.hdnCurrentPage.Value.Trim() !="")
			//			{
			//				pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 
			//			}			 							
			//			this.hdnCurrentPage.Value = pageindex.ToString();			
			//			pageBind(INST_Search.PAGE_SIZE,pageindex,false);	
	
			hdnSetDefaultDates.Value = "FALSE"; 
			this.cmdPrev.Disabled = false ; 
			this.cmdFirst.Disabled = false ;
  
			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  
			int pageindex = 1 ; 
			if (this.hdnCurrentPage.Value.Trim() !="")
			{
				pageindex = System.Int32.Parse(this.hdnCurrentPage.Value)+ 1; 
			}			 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),this.hdnCurrentPage.Value); 
			pageBind(INST_Search.PAGE_SIZE,pageindex,false);		
			Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),this.hdnCurrentPage.Value); 
		}

		private void cmdFirst_ServerClick(object sender, System.EventArgs e)
		{
			this.cmdNext.Disabled  = false  ; 
			hdnSetDefaultDates.Value = "FALSE"; 
			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  			
			int pageindex = 1;
			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			pageBind(INST_Search.PAGE_SIZE ,pageindex,false);			
			if (pageindex<= 1 )
			{
				this.cmdPrev.Disabled  = true ; 
				this.cmdFirst.Disabled = true ;  
			}
		}

		private void cmdLast_ServerClick(object sender, System.EventArgs e)
		{
			//			this.cmdPrev.Disabled  = false  ; 
			//			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  			
			//			int pageindex = Int32.Parse(TotalPg.Text);
			//			this.hdnCurrentPage.Value =	pageindex.ToString(); 			
			//			pageBind(INST_Search.PAGE_SIZE ,pageindex,false);			
			//			if (pageindex<= 1 )
			//			{
			//				this.cmdPrev.Disabled  = true ; 
			//				this.cmdFirst.Disabled = true ;  
			//			}
			hdnSetDefaultDates.Value = "FALSE"; 
			this.cmdPrev.Disabled = false ; 
			this.cmdFirst.Disabled = false ;

  
			this.pnlFilter.Style["display"] =  this.hdnPanelDisplay.Value.Trim();  
			int pageindex = 2 ; 
			if (this.hdnCurrentPage.Value.Trim() !="")
			{
				pageindex = Int32.Parse(TotalPg.Text);
			}			 							
			this.hdnCurrentPage.Value = pageindex.ToString();			
			pageBind(INST_Search.PAGE_SIZE,pageindex,false);		
		}

		private void cmdSearchInst_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			hdnSetDefaultDates.Value = "FALSE"; 
			Session["CdslInstructionFilter"] = null ;			
			this.cmdNext.Visible = true ;
			this.cmdPrev.Visible = true ; 									
			this.cmdFirst.Style["display"] = "inline";
			this.cmdLast.Style["display"] = "inline";
			this.hdnCurrentPage.Value = INST_Search.START_PAGE.ToString()  ;						
			pageBind(INST_Search.PAGE_SIZE,INST_Search.START_PAGE,false);					
		}

		private void cmdCancelReEnterInst_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			eDPBOS.CDSL.InstructionMngr oInstMngr = new eDPBOS.CDSL.InstructionMngr();						
			try 
			{
				oInstMngr.ConnCdsl= this.oConnCdsl ;								
				ArrayList InstList = new ArrayList(); 			
				string instCode ; 
				string instId ; 
				DateTime timeStamp ;
				char[] delim = {','};
				char[] delimDollar = {'$'};
				char[] delimHash = {'#'};

				if(Request.Form["chkCancelInst"]!= null )
				{
					string RejectionCode;
					try
					{
						RejectionCode = hdnRejectionCode.Value;
					}
					catch
					{
						RejectionCode = "";
					}


					string [] Instructions =  Request.Form["chkCancelInst"].Split(delim);					
					int numberOfInst  = Instructions.Length ;															
					string sInstCodeId,NewInstId;
					string RetValues="<TR><TH>OLD INST ID</TH><TH>NEW INST ID</TH><TH>RESPONSE</TH></TR>";
					for (int i=0 ; i<numberOfInst ; i++)
					{	
						NewInstId="";
						sInstCodeId = Instructions[i].Split(delimDollar)[0];
						instCode = sInstCodeId.Split(delimHash)[0];
						instId = sInstCodeId.Split(delimHash)[1];
						timeStamp=
							System.DateTime.Parse(Instructions[i].Split(delimDollar)[1]);

						string []sResponse;
						sResponse=oInstMngr.CancelReenterInstruction(instCode, instId,RejectionCode,timeStamp,ref NewInstId);
						retValueReleaseOprtn.Add(sResponse);
						RetValues += "<TR><TD>"+instId.Trim()+"</TD><TD>"+NewInstId.Trim()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>"; 
						
					}	
					this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + RetValues + "\");</script>"); 										
				}				
				int currentPage = 1;
				if (this.hdnCurrentPage.Value.Trim()!="")
					currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);								
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
			catch (Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;	
				int currentPage = 1;
				if (this.hdnCurrentPage.Value.Trim()!="")
					currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);					
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			
			}
		}

		private void cmdViewSlip_ServerClick(object sender, System.EventArgs e)
		{
			string InstCode="";
			string SlipSeries="";
			string SlipNo="";
			string BoStatus="";
			InstCode = this.hdnInstructionCode.Value;
			SlipSeries= this.hdnSlipSeries.Value;
			SlipNo = this.hdnSlipNo.Value;
			BoStatus = this.hdnBoStatusForSlip.Value;
			Server.Transfer("INST_Search.aspx?INST_CODE="+ InstCode+ "&SLIP_SERIES="+SlipSeries+ "&BO_STATUS="+BoStatus+ "&SLIP_NO="+SlipNo+ "&OP_ID=Slip") ;
		}

		private void cmdReleaseAll_Click(object sender, System.EventArgs e)
		{
			try
			{
				hdnSetDefaultDates.Value = "FALSE"; 
				
				System.Data.DataTable ErrTable = new DataTable();
				eDPBOS.CDSL.InstructionMngr  oInstmngr
					=  new eDPBOS.CDSL.InstructionMngr();	
			
				DataSet dsInstListForRelease = new DataSet();
				string RetVal = "";

				string sInstructions = "";
				char[] delim = {','};
				char[] delimDollar = {'$'};
				char[] delimHash = {'#'};
				string  Instructions = "" ;
				string ClientTimeStamp ="";
				string tClientStamp = "";
				DateTime dtTempStamp ;
				if(Request.Form["chkStatus"]!= null )
				{
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"chk status " + Request.Form["chkStatus"].ToString()); 

					sInstructions = Request.Form["chkStatus"].ToString();
					//sInstructions = sInstructions (sInstructions.IndexOf('#'),sInstructions.IndexOf('$'));
                    sInstructions = "";
					string [] tmpInstList =  Request.Form["chkStatus"].Split(delim);

					for ( int i=0; i < tmpInstList.Length ; i++)
					{                        
                        string INSTCode=tmpInstList[i].Substring(0,1); 
						int startIndex = tmpInstList[i].IndexOf('#') + 1;
						int endIndex = tmpInstList[i].IndexOf('$') - 2;
						Instructions =  tmpInstList[i].Substring(startIndex,endIndex) ;

                        int startIndexdate = tmpInstList[i].IndexOf('$') + 1;
                        int endIndexdate = tmpInstList[i].Length - startIndexdate;
                        string tmpClientStamp = "";
                        tmpClientStamp = tmpInstList[i].Substring(startIndexdate, endIndexdate); // changes to endIndexdate by navnath

                        dtTempStamp = System.DateTime.Parse(tmpClientStamp);
                        tClientStamp = dtTempStamp.ToString("yyyy'-'MM'-'dd'T'HH':'mm':'ss.fffffffK");
                        
                        sInstructions += INSTCode + "#" + Instructions +"$"+ tClientStamp + ",";

					}
                    if (sInstructions.Length >= 0)
                    {
                        sInstructions = sInstructions.Remove(sInstructions.Length - 1, 1);
                    }
				
				/*	Unused Code
                 * for ( int i=0; i < tmpInstList.Length ; i++)
					{
						int startIndex = tmpInstList[i].IndexOf('$') + 1;
						int endIndex = tmpInstList[i].Length - startIndex ;
						//ClientTimeStamp = ClientTimeStamp + tmpInstList[i].Substring(startIndex,endIndex) + ",";

						string tmpClientStamp  = "";
						tmpClientStamp = tmpInstList[i].Substring(startIndex,endIndex);
						
						dtTempStamp  = System.DateTime.Parse(tmpClientStamp);
						//dtTempStamp  = tmpClientStamp.ToString("yyyy-MM-dd HH:mm:ss.fff");
						tClientStamp = dtTempStamp.ToString("yyyy-MM-dd HH:mm:ss.fff");
						
						//ClientTimeStamp = ClientTimeStamp + tmpInstList[i].Substring(startIndex,endIndex) + ",";
						ClientTimeStamp = ClientTimeStamp + tClientStamp + ",";
						
						
					}*/
					// string [] tmpInstList =  Request.Form["chkStatus"].Split(delim);					
					int numberOfInst  = sInstructions.Length ;										
					string sInstCodeId;
				}
					
				dsInstructionList = new DataSet();	
				long iFromClient;
				long iToClient;
				
				int iDPMStatus=0;
				string iFromSlip="0",iToSlip="0";
			
				DateTime fromDate; 
				DateTime toDate;
				DateTime fromExecDate; 
				DateTime toExecDate;
				System.IFormatProvider format = new System.Globalization.CultureInfo("en-GB",true );  					  				 
				
				//string sTranStatus =this.hdnBoStatus.Value.Trim();
				string sTranStatus ="";
				if(this.lstStatus.Visible == true)
				{
					sTranStatus =this.hdnBoStatus.Value.Trim();
				}
				else
				{
					sTranStatus = this.lstStatus.SelectedValue.Trim(); 
				}

				if (this.txtEntryOnFrm.Value.Trim()!="dd/mm/yyyy" )				
					fromDate  = System.DateTime.Parse(this.txtEntryOnFrm.Value,format) ;
				else 
					fromDate = System.DateTime.MinValue ; 

				if (this.txtEntryOnTo.Value.Trim()!="dd/mm/yyyy" )				
					toDate  = System.DateTime.Parse(this.txtEntryOnTo.Value,format) ;
				else 
					toDate = System.DateTime.MinValue ; 

				if (this.txtExecDtFrom.Value.Trim()!="dd/mm/yyyy" )				
					fromExecDate  = System.DateTime.Parse(this.txtExecDtFrom.Value,format) ;
				else 
					fromExecDate = System.DateTime.MinValue ; 

				if (this.txtExecDtTo.Value.Trim()!="dd/mm/yyyy" )				
					toExecDate  = System.DateTime.Parse(this.txtExecDtTo.Value,format) ;
				else 
					toExecDate = System.DateTime.MinValue ; 
				
				if(this.txtFromClientId.Value.Trim().Length==0)
					iFromClient=-1;
				else
					iFromClient=System.Int64.Parse(this.txtFromClientDpId.Value.ToString().Trim() +  this.txtFromClientId.Value.ToString().Trim());
				if(this.txtToClientId.Value.Trim().Length==0)
					iToClient=-1;
				else
					iToClient=System.Int64.Parse(this.txtToClientDpId.Value.ToString().Trim() + this.txtToClientId.Value.ToString().Trim());
				
				if(this.txthdnDpmStatus.Value=="0" || this.txthdnDpmStatus.Value=="")
					iDPMStatus=-1;
				else
					iDPMStatus=System.Int32.Parse(txthdnDpmStatus.Value);
				iFromSlip = this.txtSlipNoFrm.Value.Trim().Length==0 ? "-1" : this.txtSlipNoFrm.Value;
				iToSlip  = this.txtSlipNoTo.Value.Trim().Length==0 ? "-1" : this.txtSlipNoTo.Value;
				oInstmngr.ConnCdsl  = this.oConnCdsl;				
				int totalRecs=0;				
				string userId = "";
				userId = oUserSession.UserId.ToString().Trim() ;

				string sInstCode="";
				if(this.hdnSlipOpMode.Value.Trim()=="Slip")
				{
					sInstCode = this.hdnInstCodeForSlip.Value;
				}
				else
				{
					sInstCode = this.lstInstructionCode.Value;
				}
	
				int currentPage = 1;
				int pageSize = 2000;
				//pageSize= INST_Search.PAGE_SIZE
				//string userId ="";
				string InstCode="";
				userId = oUserSession.UserId.ToString().Trim() ;
				InstCode = this.lstInstructionCode.Value;
				string ReleaseAllFlag = "";
				if(this.chkReleaseAll.Checked == true )
				{
					ReleaseAllFlag =  "Y";
				}
				else
				{
					ReleaseAllFlag =  "N";
				}
			


				dsInstListForRelease = oInstmngr.ReleaseAllInstructions(
					this.txtEntryBy.Value.Trim(),
					this.txtLocation.Value.Trim(),
					sInstCode ,sTranStatus,  
					this.txtSlipSeries.Value.Trim(),
					iFromSlip.ToString(),iToSlip.ToString(),
					this.txtINstructionIdFrm.Value ,this.txtINstructionIdTo.Value ,
					this.txtInstNumFrom.Text, this.txtInstNumTo.Text, 
					iFromClient,iToClient,
					fromDate,toDate,fromExecDate,toExecDate,iDPMStatus,
					currentPage,
					pageSize ,
					userId,												
					ref totalRecs,ReleaseAllFlag,sInstructions, ref RetVal);  

				if( RetVal.Trim().ToUpper() == "TRUE")
				{
					string sResultMsg = "<TR><TD>"+"</TD><TD>"+"</TD></TR>";
					DataTableCollection dtColl=dsInstListForRelease.Tables;
					foreach(DataTable dt in dtColl )
					{
						DataRowCollection drColl=dt.Rows;
						foreach(DataRow dr in drColl)
						{
							sResultMsg += "<TR><TD>"+dr[0].ToString()+"</TD><TD>"+dr[2].ToString()+"</TD></TR>";
						}
					}
					this.RegisterClientScriptBlock("","<script>DisplayOperationResult(\"" + sResultMsg + "\");</script>");
					//string msg ="Record(s) Released Successfully.";
					//sResultMsg += "<TR><TD>"+sResponse[0].ToString()+"</TD><TD>"+sResponse[1].ToString()+"</TD></TR>";
					//this.RegisterClientScriptBlock("","<script>ShowMessage('"+msg+"')</script>");
					this.divErrors.InnerHtml="";
					this.divErrors.Style["display"] ="none"; 
					this.DivToggleErros.Style["display"] ="none"; 
				}
				
				else
				{
				
					if(dsInstListForRelease == null) 
					{			
						this.lblMsg.Text = oInstmngr.GetLastError();
						return ;
					}
					else
					{
						int cnt=0;
						cnt = dsInstListForRelease.Tables[0].Rows.Count;
						if(dsInstListForRelease.Tables[0].Rows.Count!=0)
						{
							this.divErrors.Style["display"] ="block"; 
							this.DivToggleErros.Style["display"] ="block"; 

							XmlDataDocument docReleaseInstList = new XmlDataDocument(dsInstListForRelease); 		
							this.XmlReleaseAllInst.Document = docReleaseInstList ;
							//docReleaseInstList.Save("c:\\temp.xml");
						}
					}
				}
				
				//int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);				
				//int currentPage ;
				//currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"From cmdRelease_Click" +currentPage.ToString()); 
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
			catch(Exception ex)
			{
				this.lblMsg.Text = "Release operation exception ," + ex.Message ;				
				int currentPage = System.Int32.Parse(this.hdnCurrentPage.Value);
				pageBind(INST_Search.PAGE_SIZE,currentPage,true);
			}
		}
	}
}

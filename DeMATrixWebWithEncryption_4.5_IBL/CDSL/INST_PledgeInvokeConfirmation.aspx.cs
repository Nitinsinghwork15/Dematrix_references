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
using System.Data.SqlClient;
using System.Xml;

namespace eDPBOS.CDSL
{
	/// <summary>
	/// Summary description for INST_PledgeClosureConfirmation.
	/// </summary>
	public class INST_PledgeInvokeConfirmation : System.Web.UI.Page
	{
		#region Declarations
		eDPBOS.CDSL.InstructionMngr oInstructionMngr = null;
		eDPBOS.ConnectionManager oConnMngr = null;
		eDPBOS.ConnectionManager oCdslConnMngr = null;
		private eDPBOS.UserSession oUserSession=null;
		public System.Data.SqlClient.SqlConnection oConn = null;
		public System.Data.SqlClient.SqlConnection oCdslConn = null;
		protected System.Web.UI.WebControls.Label lblMessage;
		protected System.Web.UI.HtmlControls.HtmlForm DematInstruction;
		protected System.Web.UI.HtmlControls.HtmlInputText txtExecutionDate;
		protected System.Web.UI.HtmlControls.HtmlInputText txtClosureDate;
		private const int SAVE_NEW = 1; 
		private const int SAVE_COPY = 2;
		protected System.Web.UI.HtmlControls.HtmlGenericControl DivToggleErros;
		protected System.Web.UI.HtmlControls.HtmlGenericControl s1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl divErrors;
		protected System.Web.UI.WebControls.Xml xmlPledgeDetails;
		protected System.Web.UI.WebControls.Xml xmlConfiscationDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtInstId;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSeries;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtSlipSrNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtPledgeInstNo;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRemarks;
		protected System.Web.UI.HtmlControls.HtmlInputText txtBusinessDate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSaveCopy;
		protected System.Web.UI.HtmlControls.HtmlInputText txtQty;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnLastModifiedOn;
		protected System.Web.UI.HtmlControls.HtmlButton cmdGetDetails;
		protected System.Web.UI.HtmlControls.HtmlInputText txtCounterNo;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdNew;
		protected System.Web.UI.HtmlControls.HtmlButton cmdClear;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdUpdate;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdSetRejectionReason;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdReject;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdCancel;
		protected System.Web.UI.HtmlControls.HtmlInputButton cmdRelease;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejectionCode;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnNextInstId;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optAccept;
		protected System.Web.UI.HtmlControls.HtmlInputRadioButton optReject;
		protected System.Web.UI.HtmlControls.HtmlInputText txtRejReason1;
		protected System.Web.UI.HtmlControls.HtmlButton cmdRejReason1;
		protected System.Web.UI.HtmlControls.HtmlInputHidden hdnRejReason1;
		protected System.Web.UI.HtmlControls.HtmlGenericControl lblTitle;
		private bool bSessionExpired = false ;
		#endregion
	
		#region Page Load and unload
		private void Page_PreRender(object sender, System.EventArgs e)
		{
			if (bSessionExpired)
			{
				string sClientScript;
				sClientScript = "<SCRIPT>SessionExpire();</SCRIPT>";
				this.RegisterClientScriptBlock("CLIENT_SCRIPT",sClientScript);
			}
		}

		private void Page_Unload(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Unload of" + this.Page.ToString()); }
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Unload of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End  Page_Unload of" + this.Page.ToString()); }
		}
		private void Page_Load(object sender, System.EventArgs e)
		{
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); } catch { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"Start Page_Load of" + this.Page.ToString()); }
			oConnMngr = new eDPBOS.ConnectionManager(Application["SYS_DB_SERVER"].ToString() 
				,Application["SYS_DATABASE"].ToString() );
			oCdslConnMngr = new eDPBOS.ConnectionManager(Application["CDSL_DB_SERVER"].ToString() 
				,Application["CDSL_DATABASE"].ToString() );
			//oConnMngr = new ConnectionManager();			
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
			oCdslConn = oCdslConnMngr.GetDBConnection("eDPBOS_"+oUserSession.UserId.Trim().ToUpper());	
			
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
			if(oCdslConn == null)
			{
				lblMessage.Text = oCdslConnMngr.GetLastError();				
				oCdslConnMngr.ReleaseDBConnection(); 
				return ;
			}
			oInstructionMngr = new eDPBOS.CDSL.InstructionMngr();   
			oInstructionMngr.ConnCdsl= oCdslConn;
			oInstructionMngr.Initialize();

			CDSLBOMaster  Bomstr  = new CDSLBOMaster();
			Bomstr.ConnCdsl = this.oCdslConn ;			

			eDPBOS.CDSL.DPInfo oDPInfo;
			eDPBOS.UserManager oUserManager = new UserManager();
			oUserManager.dataConnectionCDSL= this.oCdslConn;
			oUserManager.Initialize(); 
			oDPInfo=Bomstr.GetDPDetails();
			
			/// Throws variable , a flag to client side 
			/// used to check if auto fill of remark is required 
			string remarkRequiredFlag= "";
			remarkRequiredFlag  ="<script> \n" ;
			remarkRequiredFlag += "var remarkRequiredFlag " + "\n" ;
			remarkRequiredFlag += "remarkRequiredFlag  = 'Y' "+ "\n" ;
			remarkRequiredFlag += "</script>" ;
			if (Bomstr.IsStingInRemarkRequired(Instruction.InstructionCodes.PLEDGE_CLOSURE))
				this.RegisterClientScriptBlock ("Flags",remarkRequiredFlag);
			if(!Page.IsPostBack)
			{				
				// operation id 
				string operationId = "" ;
				if (Request.QueryString["OP_ID"]!=null)
					operationId = Request.QueryString["OP_ID"].ToString();  				
						
				cPledgeInvConfirmInstruction oInstruction = null;
				oInstruction = new cPledgeInvConfirmInstruction();
				string instId  = "";
				switch(operationId)
				{
					case "MODIFY" :
						/*	if(Request.QueryString["INST_ID"]!= null)
								instId = Request.QueryString["INST_ID"].ToString();  	
							oInstruction.InstId =  instId ;
							oInstruction.ConnCdsl = this.oCdslConn;
						
							oInstruction.Initialise();
							fillForm(ref oInstruction);
							if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
								this.BORej.Style["display"]="block";
							if(oInstruction.DpmRejReasonCode!=-1)
								this.DPMRej1.Style["display"]="block";
							this.txtInstrId.Value = instId.ToString();
							this.cmdSaveCopy.Value= "Update";
							this.cmdSaveNew.Visible = false;
							this.cmdBack.Visible = true;
							this.cmdReloadValues.Visible  = true;
							this.cmdReloadValues.Enabled = true;
							this.cmdClear.Visible = false;
							this.cmdOnlySave.Visible=false;
							this.cmdNew.Visible=false;
							this.InstrDtls.Style["display"]= "block";
							break ;
						case "REFRESH_MODIFY" :
							if(Request.QueryString["INST_ID"]!= null)
								instId = Request.QueryString["INST_ID"].ToString();  	
							oInstruction.InstId =  instId ;
							oInstruction.ConnCdsl = this.oCdslConn;
						
							oInstruction.Initialise();
							fillForm(ref oInstruction);
							if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
								this.BORej.Style["display"]="block";
							if(oInstruction.DpmRejReasonCode!=-1)
								this.DPMRej1.Style["display"]="block";
							this.txtInstrId.Value = instId.ToString();
							this.cmdSaveCopy.Value= "Update";
							this.cmdSaveNew.Visible = false;
							this.cmdBack.Visible = false;
							this.cmdReloadValues.Visible  = true;
							this.cmdReloadValues.Text = "Refresh";
							this.cmdReloadValues.Enabled = true;
							this.cmdClear.Visible = false;
							this.cmdNew.Visible=true;
							this.cmdOnlySave.Visible=false;
							this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + instId;
							break ;
						case "ADD" :
							break;
						case "VIEW" :
						
							if(Request.QueryString["INST_ID"]!= null)
								instId = Request.QueryString["INST_ID"].ToString();  	
							oInstruction.InstId =  instId ;
							oInstruction.ConnCdsl = this.oCdslConn;
							oInstruction.Initialise();
							fillForm(ref oInstruction);
							if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
								this.BORej.Style["display"]="block";
							if(oInstruction.DpmRejReasonCode!=-1)
								this.DPMRej1.Style["display"]="block";
							this.txtInstrId.Value = instId.ToString();
							this.cmdBack.Visible = true;
							this.cmdClear.Visible = false;
							this.cmdReloadValues.Visible = false;
							this.cmdOnlySave.Visible=false;
							this.cmdNew.Visible=false;
							this.InstrDtls.Style["display"]= "block";
							this.cmdSaveNew.Visible = false;
							this.cmdSaveCopy.Visible = false;
							LockControls();
							break ;
						case "REFRESH_VIEW" :
						
							if(Request.QueryString["INST_ID"]!= null)
								instId = Request.QueryString["INST_ID"].ToString();  	
							oInstruction.InstId =  instId ;
							oInstruction.ConnCdsl = this.oCdslConn;
							oInstruction.Initialise();
							fillForm(ref oInstruction);
							if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
								this.BORej.Style["display"]="block";
							if(oInstruction.DpmRejReasonCode!=-1)
								this.DPMRej1.Style["display"]="block";
							this.txtInstrId.Value = instId.ToString();
							this.cmdBack.Visible = false;
							this.cmdClear.Visible = false;
							this.cmdReloadValues.Visible = true;
							this.cmdReloadValues.Text="Refresh";
							this.cmdNew.Visible=true;
							this.cmdOnlySave.Visible=false;
							this.cmdSaveNew.Visible = false;
							this.cmdSaveCopy.Visible = false;
							this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + instId;
							LockControls();
							break ;
						*/
					default :
						//this.cmdReloadValues.Visible  = false;
						//this.cmdBack.Visible=false; 
						//txtPledgeeDPId.Value = oDPInfo.CDSLDpId ;
						//txtPledgeeDPName.Value= oDPInfo.CDSL_DP_NAME ;
						this.txtBusinessDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						//this.txtExecutionDate.Value = oDPInfo.CDSLBusinessDate.ToString("dd/MM/yyyy");
						//this.cmdNew.Visible=false;
						break;
				}
				
			}
			try { Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"End Page_Load of" + this.Page.ToString()); } catch {Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),"",this.Page.ToString(),"End Page_Load of" + this.Page.ToString());  }
		}
		#endregion

		
		#region Private Methods		
		
		private void LockControls()
		{	
			/*this.txtSlipSeries.Disabled = true;
			this.txtSlipNo.Disabled = true;
			this.cmdSearchSlipNo.Disabled = true;
			this.txtISINNo.Disabled = true;
			this.txtISINShortName.Disabled = true;
			this.txtRemarks.Disabled = true;
			this.chkBillable.Disabled = true;
			this.chkFAX.Disabled = true;		
			this.txtExecutionDate.Disabled = true;
			this.txtBusinessDate.Disabled = true;			
			this.txtSlipSrNo.Disabled = true;
			this.txtInstrId.Disabled = true;
			this.optNormal.Disabled=true;
			this.optUnilateral.Disabled=true;
			*/
			
		}

		private void PopulateConfiscationDetails(string PledgeNo,string Confiscation_No,string Confisc_Inst_Id)
		{
			oInstructionMngr = new eDPBOS.CDSL.InstructionMngr();   
			oInstructionMngr.ConnCdsl= oCdslConn;
			oInstructionMngr.Initialize();
				
			DataSet dsConfiscate = new DataSet(); 
			dsConfiscate = oInstructionMngr.getUnpledgeConfirmationDetails(Int64.Parse(PledgeNo),0,""); 
			if(dsConfiscate != null)
			{
				XmlDataDocument XmlDoc = new XmlDataDocument(dsConfiscate); 
				xmlConfiscationDetails.Document= XmlDoc;
				xmlPledgeDetails.Document = XmlDoc;
			}
		}

		private bool SaveEntry(ref string InstId, cPledgeInvConfirmInstruction oPledgeInvConfirm)
		{	
			try
			{
				System.Data.DataTable ErrTable = new DataTable();
				
				if(oInstructionMngr.addUnpledgeConfirmationInstruction(oPledgeInvConfirm ,ref InstId,ref ErrTable))
				{
					this.lblMessage.Text ="Details Stored sucessfully, Instruction Code  is " + InstId;
					this.RegisterClientScriptBlock("","<script>alert('"+this.lblMessage.Text+"')</script>");
					fillForm(ref oPledgeInvConfirm);
					this.txtInstId.Value = InstId;
					this.divErrors.InnerHtml="";
					this.divErrors.Style["display"] ="none"; 
					this.DivToggleErros.Style["display"] ="none"; 
					return true;
				}
				else
				{				
					if(ErrTable != null)
					{
						string strErrors="";
						for(int i =0 ; i < ErrTable.Rows.Count;i++)
						{
							strErrors += "<LI>" + ErrTable.Rows[i][1].ToString();
						}
						if(strErrors.Trim() !="")
						{
							this.divErrors.InnerHtml="";
							this.divErrors.InnerHtml = strErrors ;
							this.divErrors.Style["display"] ="block"; 
							this.DivToggleErros.Style["display"] ="block"; 
							return false;
						}
						else
						{
							//this.divErrors.InnerHtml="";
							this.divErrors.InnerHtml = strErrors ;
							this.divErrors.Style["display"] ="none"; 
							this.DivToggleErros.Style["display"] ="none"; 
						}

					}
					this.lblMessage.Text = oInstructionMngr.GetLastError();
					Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"UNEXPECTED ERROR");
					return false;
				}
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message; 
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),"UNEXPECTED",ex.Message);
				return false;
			}
		}
		private void fillForm(ref cPledgeInvConfirmInstruction oInstruction)
		{
			try
			{
				if(txtPledgeInstNo.Value.Trim().Length > 0)
					PopulateConfiscationDetails(txtPledgeInstNo.Value.Trim(),"0","");   

				/*ISIN oISIN;
				oISIN=new ISIN();
				oISIN.DataConnectionCDSL=this.oCdslConn ;	
				CDSLBOMaster oBOMaster;	
				oBOMaster= new CDSLBOMaster();
				oBOMaster.ConnCdsl = this.oCdslConn ; 
				InstructionMngr oInstMng = new InstructionMngr();
				oInstMng.ConnCdsl = this.oCdslConn ;
				oInstMng.Initialize();

				txtSlipSeries.Value=oInstruction.SlipSeries;
				txtSlipNo.Value=oInstruction.SlipNo;
				if(oInstruction.SlipSrNo!=-1)
					txtSlipSrNo.Value=oInstruction.SlipSrNo.ToString();
				if (oInstruction.InstructionNo!=-1)
					txtInstructionNo.Value = ""+oInstruction.InstructionNo;
				txtInstrStatus.Value= oInstMng.getStatusDescription(Instruction.InstructionCodes.PLEDGE_CLOSURE,oInstruction.BoStatus);
				if (oInstruction.BusinessDate != DateTime.MinValue)
					txtBusinessDate.Value=oInstruction.BusinessDate.ToString("dd/MM/yyyy");
				else
					txtBusinessDate.Value="";
				txtPledgeInstNo.Value=oInstruction.PledgeNo.ToString();
				txtClientId.Value=oInstruction.ClientId.ToString();
				txtPledgeeDPId.Value=oInstruction.PledgeeDpId;
				txtPledgeeClientId.Value=oInstruction.PledgeeClientId.ToString();
				txtISINNo.Value=oInstruction.Isin;
				txtQty.Value=oInstruction.ClosedQty.ToString();
				if(oInstruction.ExecutionDate != System.DateTime.MinValue)
					txtExecutionDate.Value = oInstruction.ExecutionDate.ToString("dd/MM/yyyy");
				else
					txtExecutionDate.Value = "";
				txtPendingQty.Value=oInstruction.PendingQty.ToString();
				if(oInstruction.ClosureDate != System.DateTime.MinValue)
					txtClosureDate.Value = oInstruction.ClosureDate.ToString("dd/MM/yyyy");		
				else
					txtClosureDate.Value = "";
				txtRemarks.Value=oInstruction.Remarks;
				if(oInstruction.ClosureType.Trim()=="N")
					optNormal.Checked=true;
				else
					optUnilateral.Checked=true;
		
				if(oInstruction.IsBillable.Trim()=="Y")
					chkBillable.Checked =true;
				else
					chkBillable.Checked =false;
				if (oInstruction.BusinessDate !=DateTime.MinValue)
					txtBusinessDate.Value = oInstruction.BusinessDate.ToString("dd/MM/yyyy");
				else
					txtBusinessDate.Value ="";
				//Names
				if (oISIN.Initialize(txtISINNo.Value)==false)
				{
					lblMessage.Text = oISIN.GetLastError();
				}
				txtISINShortName.Value=oISIN.CompanyName;
				txtClientName.Value = oBOMaster.GetClientName(oInstruction.ClientId);
				txtPledgeeClientName.Value= oBOMaster.GetClientName(oInstruction.PledgeeClientId);
				eDPBOS.CDSL.BusinessPartner oBp;			
				oBp = oBOMaster.GetBPDetails(oInstruction.PledgeeDpId,CDSLBOMaster.BP_ROLE_DP); 
				txtPledgeeDPName.Value=oBp.BP_NAME;
				hdnLastModifiedOn.Value = oInstruction.LastModifiedOn.ToString("yyyy-MM-dd HH:mm:ss.fff");
				
				//Get description for BO Rejection codes
				if(oInstruction.BoStatus==System.Int32.Parse(Instruction.InstructionStatus.REJECTED_AT_BO))
				{
					if(oInstruction.RejReasonCode!=-1)
					{
						DataTable oTblRej = new DataTable();
						oTblRej=oInstMng.getBORejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_CLOSURE,oInstruction.RejReasonCode);
						if(oTblRej!=null)
						{
							string sReasons="";
							foreach(DataRow oRow in oTblRej.Rows)
							{
								sReasons=sReasons+oRow["REJ_REASON"] + "\n";
							}
							txtBORejReason.Value=sReasons;
						}
					}
				}
				*/
				//Get description for DPM Rejection codes
				/*if(oInstruction.DpmRejReasonCode!=-1)
					txtDPMRejReason1.Value=oInstMng.getDPMRejectionReasonDescription(Instruction.InstructionCodes.PLEDGE_CLOSURE,oInstruction.DpmRejReasonCode);
				*/
				//end
				//Get Fax indemnity status
				/*
				string sFaxStatus="";
				sFaxStatus=oBOMaster.getClientFaxIndemnityStatus(oInstruction.ClientId);
				Util.WriteTrace(Application["RPT_FILES_PATH"].ToString(),((eDPBOS.UserSession)Session["USER_SESSION"]).UserId,this.Page.ToString(),sFaxStatus);
				if(sFaxStatus.Trim().Length!=0)
				{
					if(sFaxStatus.ToUpper()=="N")
						this.chkFAX.Checked=false;
					else
						this.chkFAX.Checked=true;
				}
				*/
				//End
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message;
			}

		}
		private bool InitPledgeClosure(ref cPledgeInvConfirmInstruction oPldgInvoke)
		{
			try
			{
				System.IFormatProvider format =	new System.Globalization.CultureInfo("en-GB", true);
				oPldgInvoke.InstCode = Instruction.InstructionCodes.PLEDGE_CLOSURE;
				oPldgInvoke.SlipSeries = txtSlipSeries.Value.ToString().Trim();
				oPldgInvoke.SlipNo = txtSlipNo.Value.ToString().Trim();
				oPldgInvoke.SlipSrNo = System.Int32.Parse(txtSlipSrNo.Value.ToString().Trim());
				oPldgInvoke.BusinessDate = DateTime.Parse(this.txtBusinessDate.Value.ToString(),format);//System.DateTime.Parse(txtBusinessDate.Value);
				//oPldgInvoke.ClientId= System.Int32.Parse(this.txtClientId.Value.ToString().Trim());
				oPldgInvoke.PledgeNo =System.Int64.Parse(this.txtPledgeInstNo.Value.ToString().Trim());
				//Trace.Write("in Init" + this.txtPledgeeDPId.Value.ToString().Trim());
				//oPldgInvoke.PledgeeDpId= this.txtPledgeeDPId.Value.ToString().Trim();
				//oPldgInvoke.PledgeeClientId= System.Int32.Parse(this.txtPledgeeClientId.Value.ToString().Trim());
				//oPldgInvoke.Isin= txtISINNo.Value.ToString().Trim();
				oPldgInvoke.Quantity =System.Decimal.Parse(this.txtQty.Value.ToString());
				
				if(this.optAccept.Checked)
					oPldgInvoke.Accept = "A";
				else if(this.optReject.Checked  )
					oPldgInvoke.Accept = "R";

				if(this.hdnRejReason1.Value.Trim() == "" ) 
					oPldgInvoke.RejectionReasonCode1 = -1 ;
				else 
					oPldgInvoke.RejectionReasonCode1  = System.Int32.Parse(this.hdnRejReason1.Value);


				//oPldgInvoke.PendingQty=System.Decimal.Parse(this.txtPendingQty.Value.ToString());
				//if (this.txtClosureDate.Value.Trim() == "dd/mm/yyyy")
				//	oPldgInvoke.ClosureDate = System.DateTime.MinValue ;  
				//else
				//	oPldgInvoke.ClosureDate = DateTime.Parse(this.txtClosureDate.Value.ToString(),format);
				//if (this.txtClosureDate.Value.Trim() == "dd/mm/yyyy")
				//	oPldgInvoke.ExecutionDate = DateTime.MinValue;
				//else
				//	oPldgInvoke.ExecutionDate = DateTime.Parse(this.txtExecutionDate.Value.ToString(),format);
				//if (this.optNormal.Checked==true)
				//	oPldgInvoke.ClosureType = "N";  
				//else
				//	oPldgInvoke.ClosureType  = "U"; 

				//if(this.chkBillable.Checked == true )
				oPldgInvoke.IsBillable = "Y" ;
				//else
				//	oPldgInvoke.IsBillable = "N";
				oPldgInvoke.Remarks = txtRemarks.Value.ToString().Trim();
				oPldgInvoke.EntryBy =oUserSession.UserId;
				oPldgInvoke.LastModifiedBy =oUserSession.UserId;
				oPldgInvoke.EntryOn = System.DateTime.Now; 
				if(this.cmdSaveCopy.Value=="Update")
				{ 
					oPldgInvoke.LastModifiedOn = System.DateTime.Parse(hdnLastModifiedOn.Value.ToString()); 
				}
				return true;
			}
			catch(Exception ex)
			{
				this.lblMessage.Text = ex.Message;
				return false;
			}
		}
		private void ClearControls(int SaveMode)
		{
			this.txtInstId.Value="";
			if(this.cmdSaveCopy.Value.ToUpper()!="UPDATE")	
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.ConnCdsl=this.oCdslConn;
				oInst.Initialize();
				int slipsrNo = oInst.getBlankSlipSerialNo(eDPBOS.CDSL.Instruction.InstructionCodes.PLEDGE_INVOCATION_CONFIRMATION,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
				if(slipsrNo!=0)
				{
					this.txtSlipSrNo.Value=slipsrNo.ToString();
				}
				else
				{
					this.txtSlipSrNo.Value="";
					lblMessage.Text=oInst.GetLastError();
				}
			}
			/*if (this.cmdSaveCopy.Value!="Update")
			{
				txtInstrId.Value="";
			}
			txtRemarks.Value="";
			chkBillable.Checked=true;
			optNormal.Checked=true;
			txtQty.Value="";

			if (SaveMode == SAVE_NEW)
			{
				txtSlipSeries.Value="";
				txtSlipNo.Value="";
				txtSlipSrNo.Value="";
				txtClientId.Value="";
				txtClientName.Value="";
				txtPledgeInstNo.Value="";
				txtPledgeeDPId.Value="";
				txtPledgeeDPName.Value="";
				txtPledgeeClientId.Value="";
				txtPledgeeClientName.Value="";
				txtExecutionDate.Value="";
				txtPendingQty.Value="";
				txtClosureDate.Value="";
				txtRemarks.Value="";
				txtAgreementNo.Value="";
			}
			else
			{
				InstructionMngr oInst= new InstructionMngr();
				oInst.ConnCdsl=this.oCdslConn;
				oInst.Initialize();
				int slipsrNo = oInst.getBlankSlipSerialNo(Instruction.InstructionCodes.PLEDGE_CLOSURE,txtSlipSeries.Value.ToString(),txtSlipNo.Value.ToString());
				if(slipsrNo!=0)
				{
					this.txtSlipSrNo.Value=slipsrNo.ToString();
				}
				else
				{
					this.txtSlipSrNo.Value="";
					lblMessage.Text=oInst.GetLastError();
				}
			}
			*/
		}	
		#endregion
		private void cmdBack_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;			
			Server.Transfer("INST_Search.aspx");
		}

		private void cmdReloadValues_Click(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;		
			/*if(cmdReloadValues.Text.ToUpper()=="REFRESH")
				Server.Transfer("INST_PledgeInvokeConfirmation.aspx?INST_ID="+ this.txtInstrId.Value + "&OP_ID=REFRESH_MODIFY") ;
			else
				Server.Transfer("INST_PledgeInvokeConfirmation.aspx?INST_ID="+ this.txtInstrId.Value + "&OP_ID=MODIFY") ;
			*/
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
			this.cmdGetDetails.ServerClick += new System.EventHandler(this.cmdGetDetails_ServerClick);
			this.cmdNew.ServerClick += new System.EventHandler(this.cmdNew_ServerClick);
			this.cmdSaveCopy.ServerClick += new System.EventHandler(this.cmdSaveCopy_ServerClick);
			this.cmdUpdate.ServerClick += new System.EventHandler(this.cmdUpdate_ServerClick);
			this.cmdClear.ServerClick += new System.EventHandler(this.cmdClear_ServerClick);
			this.Unload += new System.EventHandler(this.Page_Unload);
			this.Load += new System.EventHandler(this.Page_Load);

		}
		#endregion

		private void cmdClear_ServerClick(object sender, System.EventArgs e)
		{
			ClearControls(SAVE_NEW);
		}

		private void cmdSaveCopy_ServerClick(object sender, System.EventArgs e)
		{
			try
			{
				if (bSessionExpired) return;		
				string InstId="";
				cPledgeInvConfirmInstruction oPledgeClsInst = new cPledgeInvConfirmInstruction();			
				if(!InitPledgeClosure (ref oPledgeClsInst))			
					this.lblMessage.Text ="\n Error In Initialization\n";			

				oPledgeClsInst.InstId ="";
				
				if(SaveEntry(ref InstId, oPledgeClsInst))
					ClearControls(SAVE_COPY);				
				fillForm(ref oPledgeClsInst);	
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message;
			}
		}

		private void txtPledgeInstNo_ServerChange(object sender, System.EventArgs e)
		{
			if(txtPledgeInstNo.Value.Trim().Length > 0)
				PopulateConfiscationDetails(txtPledgeInstNo.Value.Trim(),"0","");   
		}

		private void cmdGetDetails_ServerClick(object sender, System.EventArgs e)
		{
			if(txtPledgeInstNo.Value.Trim().Length > 0)
				PopulateConfiscationDetails(txtPledgeInstNo.Value.Trim(),"0","");   

		}

		private void cmdNew_ServerClick(object sender, System.EventArgs e)
		{
			if (bSessionExpired) return;
			this.cmdClear.Visible=true;
			this.cmdSaveCopy.Visible=true;
			this.cmdSaveCopy.Value="Save & Copy";
			this.cmdNew.Visible=false;
			//this.InstrDtls.Style["display"]= "none";
		}

		private void cmdUpdate_ServerClick(object sender, System.EventArgs e)
		{
			try
			{
				if (bSessionExpired) return;		
				string InstId="";
				cPledgeInvConfirmInstruction oPledgeClsInst = new cPledgeInvConfirmInstruction();			
				if(!InitPledgeClosure (ref oPledgeClsInst))			
					this.lblMessage.Text ="\n Error In Initialization\n";			
				
				oPledgeClsInst.InstId  = this.txtInstId.Value;
				
				if(SaveEntry(ref InstId, oPledgeClsInst))
					ClearControls(SAVE_COPY);				
				fillForm(ref oPledgeClsInst);	
			}
			catch(Exception ex)
			{
				lblMessage.Text = ex.Message;
			}
		}

		private void cmdCancel_ServerClick(object sender, System.EventArgs e)
		{
		
		}

		private void cmdReject_ServerClick(object sender, System.EventArgs e)
		{
		
		}

		private void cmdRelease_ServerClick(object sender, System.EventArgs e)
		{
		
		}
		
	}
}

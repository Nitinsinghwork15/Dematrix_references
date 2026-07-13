using System;
using System.Web;
using System.Configuration;
using System.ComponentModel;
using System.Diagnostics;
using System.Data.SqlClient;
using System.Threading;
using System.Data;
namespace eDPBOS.Core.Components
{
    public class BSDABulkModification : System.Web.UI.Page
    {
         private string mLastError;	
		private string mUserId;
		private System.Data.SqlClient.SqlConnection mCon;
		private System.ComponentModel.Container components = null;
        public string RPTFilepath="";
		public BSDABulkModification()
		{
			InitializeComponent();
		
		}
        public BSDABulkModification(System.ComponentModel.IContainer container)
		{
			container.Add(this);
			InitializeComponent();
		}
		private void InitializeComponent()
		{
			components = new System.ComponentModel.Container();
		}
		public bool Initialize()
		{
			return(true );
		}

		public  System.Data.SqlClient.SqlConnection DataConnection 
		{
			get {return(this.mCon );}
			set {mCon = value ;}
		}
		public string GetLastError()
		{
			return(this.mLastError ); 
            
		}

        public bool TruncateTable(string TempTableName)
        {
            try
            {
                string strQuery;
                if (TempTableName == "" || TempTableName == null)
                {
                    this.mLastError = "Table Name is Empty";
                    return false;

                }
                else
                {
                    strQuery = "TRUNCATE TABLE " + TempTableName;

                    SqlCommand cmd = new SqlCommand(strQuery, this.mCon);
                    cmd.ExecuteNonQuery();
                    return true;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }

        }
        
        public bool ImportDTSFileBSDA(string PackageName, string FileName, string TempTable, string SQLServerName, string SQLDatabase, string UserId, ref string Message, ref string status)
        {
            try
            {

                eDPBOS.DTSActions oDts;
                oDts = new eDPBOS.DTSActions(PackageName, FileName, TempTable, SQLServerName, SQLDatabase, UserId);
                oDts.start();
                while (oDts.jobstatus.Equals("In Progress"))
                {
                    Thread.Sleep(10);

                }
                if (oDts.abortstatus == false && oDts.JobStatus == DTSActions.JOBSTATUS.Finished)
                {
                    status = oDts.JobStatus.ToString();
                    Message = oDts.LastError;
                    return true;
                }
                else
                {
                    this.mLastError = "DTS Failed. Failed to process the file.Please Check the File Format [" + oDts.LastError + "]";
                    Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Import DTS File Failed : " + oDts.LastError);
                    return false;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Import DTS File Failed catch : " + ex.Message);
                return false;
            }

        } 
        public bool ImportDTSFile(string PackageName, string FileName, string TempTable, string SQLServerName, string SQLDatabase, string UserId, ref string status)
        {
            try
            {

                eDPBOS.DTSActions oDts;
                //Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Before Calling DTS Action:");
                oDts = new eDPBOS.DTSActions(PackageName, FileName, TempTable, SQLServerName, SQLDatabase, UserId);
              //  Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "PackageName :" + PackageName);
              //  Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "FileName :" + FileName);
              //  Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "TempTable :" + TempTable);
              //  Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "SQLServerName :" + SQLServerName);
                oDts.start();
                while (oDts.jobstatus.Equals("In Progress"))
                {
                    Thread.Sleep(10);

                }
                if (oDts.abortstatus == false && oDts.JobStatus == DTSActions.JOBSTATUS.Finished)
                {
                    status = oDts.JobStatus.ToString();
                    //Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Status :" + status);
                    //Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Import DTS File Sucessfully :");
                    return true;
                }
                else
                {
                    status = oDts.JobStatus.ToString();                                    
                    this.mLastError = "DTS Failed. Failed to process the file.Please Check the File Format [" + oDts.LastError + "]";
                    Util.WriteTrace(RPTFilepath, ((eDPBOS.UserSession)Session["USER_SESSION"]).UserId, this.Page.ToString(), "Import DTS File Failed :" + oDts.LastError);
                    return false;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }

        }

        public void PRC_BSDA_EXPCLIENTELIGIBILITY(string Mode ,int CURRENTPAGE, int PAGESIZE, ref int TOTALRECS, ref DataSet dsBSDAEligibility)
        {
            try
            {
                dsBSDAEligibility = new DataSet();

                SqlCommand cmd = new SqlCommand("PRC_BSDA_EXPCLIENTELIGIBILITY", this.mCon);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@mode", SqlDbType.VarChar, 20));
                cmd.Parameters["@mode"].Value = Mode;

                cmd.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.VarChar, 20));
                cmd.Parameters["@currentPage"].Value = CURRENTPAGE;

                cmd.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.VarChar, 20));
                cmd.Parameters["@pageSize"].Value = PAGESIZE;

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                cmd.Parameters.Add(outParameter);

                SqlDataAdapter dtApt = new SqlDataAdapter(cmd);
                dtApt.Fill(dsBSDAEligibility, "BSDA_ELIGIBILITY");
                TOTALRECS = System.Int32.Parse(cmd.Parameters["@TotalRecs"].Value.ToString());
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
            }

        }

        public bool PRC_BSDA_CHK_ELIG_CRITERIA(string UserId, ref string RetVal, ref string RetMsg)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("PRC_BSDA_CHK_ELIG_CRITERIA", this.mCon);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@ENTRY_BY", SqlDbType.VarChar,20));
                cmd.Parameters["@ENTRY_BY"].Value = UserId;

                SqlParameter outParameter = new SqlParameter("@RETVAL", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 50;
                cmd.Parameters.Add(outParameter);

                SqlParameter outParameter1 = new SqlParameter("@RETMESG", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 255;
                cmd.Parameters.Add(outParameter1);

                cmd.ExecuteNonQuery();

                RetVal = cmd.Parameters["@RETVAL"].Value.ToString();
                RetMsg = cmd.Parameters["@RETMESG"].Value.ToString();

                if (RetVal.ToUpper() == "TRUE")
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                RetVal = ex.Message;
                return false;
            }

        }
    }
}
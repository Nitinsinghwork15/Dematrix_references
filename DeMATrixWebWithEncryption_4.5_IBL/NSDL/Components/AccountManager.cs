using System;
using System.ComponentModel;
using System.Collections;
using System.Diagnostics;
using System.Data.SqlClient;
using System.Collections.Specialized;
using System.Data;
using System.IO;
using eDPBOS.NSDL;
using System.Drawing.Imaging;

namespace eDPBOS.NSDL
{

    public class SignatureDetails
    {

        string mAcctId;
        string mClientId;
        string mSigType;
        byte[] mSigBytes;
        string mRemarks;
        string TmpDir;
        string Tmp_View_Dir;
        System.Drawing.Image img;
        string mLastError;
        string mFileExtension = "";

        public string GetLastError
        {
            get { return mLastError; }
            set { mLastError = value; }
        }

        public string Temp_Directory
        {
            get { return TmpDir; }
            set { TmpDir = value; }
        }

        public string View_Directory
        {
            get { return Tmp_View_Dir; }
            set { Tmp_View_Dir = value; }
        }

        public System.Drawing.Image SignImage
        {
            get { return img; }
            set { img = value; }
        }

        public string AcctId
        {
            get { return mAcctId; }
            set { mAcctId = value; }
        }
        public string ClientId
        {
            get { return mClientId; }
            set { mClientId = value; }
        }
        public string SigType
        {
            get { return mSigType; }
            set { mSigType = value; }
        }
        public byte[] SigBytes
        {
            get { return mSigBytes; }
            set { mSigBytes = value; }
        }
        public string Remarks
        {
            get { return mRemarks; }
            set { mRemarks = value; }
        }

        public string FileExtension
        {
            get { return mFileExtension; }
            set { mFileExtension = value; }
        }

        public int GetFrameCount()
        {
            try
            {
                Guid objGuid = img.FrameDimensionsList[0];
                FrameDimension objDimension = new FrameDimension(objGuid);
                return img.GetFrameCount(objDimension);
            }
            catch (Exception ex)
            {
                mLastError = ex.Message + ex.StackTrace;
                return 0;
            }
        }

        public string GetImgaePage(string fileName, int CurrPage)
        {

            try
            {
                //img.Save(@"c:\ajaytif.tif");
                Guid objGuid = img.FrameDimensionsList[0];
                FrameDimension objDimension = new FrameDimension(objGuid);
                System.Drawing.Imaging.Encoder enc = System.Drawing.Imaging.Encoder.Compression;
                img.SelectActiveFrame(objDimension, CurrPage);
                EncoderParameters ep = new EncoderParameters(1);
                ep.Param[0] = new EncoderParameter(enc, (long)EncoderValue.CompressionNone);
                ImageCodecInfo info = GetEncoderInfo("image/png");
                fileName = TmpDir + @fileName + "_" + CurrPage.ToString() + ".png";
                img.Save(fileName, info, ep);
                return fileName;
            }
            catch (Exception ex)
            {
                mLastError = ex.Message + ex.StackTrace;
                return null;
            }

        }
        public string GetImagePDF(string filename, int currentpage)
        {

            // byte [] fileContent= System.IO.File.ReadAllBytes(filename);
            //System.IO.File.WriteAllBytes(filename+".pdf", fileContent);

            FileStream stream = File.OpenRead(filename);
            byte[] fileBytes = new byte[stream.Length];

            stream.Read(fileBytes, 0, fileBytes.Length);
            stream.Close();
            //Begins the process of writing the byte array back to a file

            using (Stream file = File.OpenWrite(filename + ".pdf"))
            {
                file.Write(fileBytes, 0, fileBytes.Length);
            }

            return filename + ".pdf";
        }

        private ImageCodecInfo GetEncoderInfo(string mimeType)
        {
            ImageCodecInfo[] encoders = ImageCodecInfo.GetImageEncoders();
            for (int j = 0; j < encoders.Length; j++)
            {
                if (encoders[j].MimeType == mimeType)
                    return encoders[j];
            }

            throw new Exception(mimeType + " mime type not found in ImageCodecInfo");
        }

    }

    public class SlipDetails
    {

        Decimal mSlipNo;
        string mClientId;
        string mInstCode;
        byte[] mSigBytes;
        string mRemarks;
        string mSlipSeries;
        string mFileExtension;
        DateTime mScanOn;
        DateTime mAuthOn;
        string mScanBy;
        string mAuthBy;
        int mStatus;
        string mOperation;
        int mSlipId;
        string mImageFileName;

        public Decimal SlipNo
        {
            get { return mSlipNo; }
            set { mSlipNo = value; }
        }
        public string ClientId
        {
            get { return mClientId; }
            set { mClientId = value; }
        }
        public string InstCode
        {
            get { return mInstCode; }
            set { mInstCode = value; }
        }
        public byte[] SigBytes
        {
            get { return mSigBytes; }
            set { mSigBytes = value; }
        }
        public string Remarks
        {
            get { return mRemarks; }
            set { mRemarks = value; }
        }
        public string SlipSeries
        {
            get { return mSlipSeries; }
            set { mSlipSeries = value; }
        }
        public string FileExtension
        {
            get { return mFileExtension; }
            set { mFileExtension = value; }
        }

        public DateTime ScanOn
        {
            get { return mScanOn; }
            set { mScanOn = value; }
        }
        public DateTime AuthOn
        {
            get { return mAuthOn; }
            set { mAuthOn = value; }
        }
        public string ScanBy
        {
            get { return mScanBy; }
            set { mScanBy = value; }
        }
        public string AuthBy
        {
            get { return mAuthBy; }
            set { mAuthBy = value; }
        }
        public int Status
        {
            get { return mStatus; }
            set { mStatus = value; }
        }
        public string Operation
        {
            get { return mOperation; }
            set { mOperation = value; }
        }
        public int SlipId
        {
            get { return mSlipId; }
            set { mSlipId = value; }
        }
        public string ImageFileName
        {
            get { return mImageFileName; }
            set { mImageFileName = value; }
        }


    }
    public class IPVDetails
    {

        string mAcctId;
        string mClientId;
        string mHolderIndicator;
        string mHolderName;
        string mPAN;
        byte[] mSigBytes;
        string mRemarks;
        string mIPVType;
        string mFileExtension;
        DateTime mEntryOn;
        DateTime mAuthOn;
        string mOpID;
        string mEntryBy;
        string mAuthBy;
        string mIPVImageFileName;

        public string AcctId
        {
            get { return mAcctId; }
            set { mAcctId = value; }
        }
        public string ClientId
        {
            get { return mClientId; }
            set { mClientId = value; }
        }
        public string HolderIndicator
        {
            get { return mHolderIndicator; }
            set { mHolderIndicator = value; }
        }
        public string HolderName
        {
            get { return mHolderName; }
            set { mHolderName = value; }
        }
        public string PAN
        {
            get { return mPAN; }
            set { mPAN = value; }
        }
        public byte[] SigBytes
        {
            get { return mSigBytes; }
            set { mSigBytes = value; }
        }
        public string Remarks
        {
            get { return mRemarks; }
            set { mRemarks = value; }
        }
        public string IPVType
        {
            get { return mIPVType; }
            set { mIPVType = value; }
        }
        public string FileExtension
        {
            get { return mFileExtension; }
            set { mFileExtension = value; }
        }
        public string OpID
        {
            get { return mOpID; }
            set { mOpID = value; }
        }
        public DateTime EntryOn
        {
            get { return mEntryOn; }
            set { mEntryOn = value; }
        }
        public DateTime AuthOn
        {
            get { return mAuthOn; }
            set { mAuthOn = value; }
        }
        public string EntryBy
        {
            get { return mEntryBy; }
            set { mEntryBy = value; }
        }
        public string AuthBy
        {
            get { return mAuthBy; }
            set { mAuthBy = value; }
        }
        public string IPVImageFileName
        {
            get { return mIPVImageFileName; }
            set { mIPVImageFileName = value; }
        }


    }
    /// <summary>
    /// Used for returning response code from release account method
    /// </summary>
    struct AccountResponse
    {
        public string clientId;
        public string retMessage;
    }
    /// <summary>
    /// Summary description for AccountManager.
    /// </summary>

    public class AccountManager : System.ComponentModel.Component
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        /// 
        #region // Constants 
        public const int STATE_REGISTERED_AT_BO = 1000;
        public const int STATE_CAPTURED_AT_BO = 1001;
        public const int STATE_RELEASED_AT_BO = 1002;
        public const int CANCELLED_AT_BO = 1003;
        public const int EXPORTED_TO_DPM = 1004;
        public const int EXPORTED_TO_HO = 1005;
        public const int REJECTED_BY_DPM_IMPORT = 1006;
        public const int CAPTURED_AT_DPM = 1007;
        public const int MODIFIED = 1008;
        public const int MODIFICATION_RELEASED = 1009;
        public const int REJECTED_AT_BO = 1013;
        public const int MODIFIED_EXPORTED_TO_DPM = 1010;
        public const int PENDING_FOR_DOUBLE_AUTHORISATION = 1011;


        public const string TYPE_NOMINEE = "N";
        public const string TYPE_GUARDIAN = "G";
        public const string TYPE_NONE = "";
        #endregion
        private System.ComponentModel.Container components = null;
        private System.Data.SqlClient.SqlConnection mConn;
        private System.Data.SqlClient.SqlConnection mConnSYS;
        private System.Data.SqlClient.SqlConnection mConnNSDL;
        private System.Data.SqlClient.SqlConnection mConnEmail;
        private System.Data.SqlClient.SqlTransaction oTrans = null;
        private string mLastError;

        //byp 7 dec email
        private string strTemplateName;
        private string strSubject;
        private string strBodyText;
        private string strUser;
        private bool boolIsError;




        //byp 18 april

        protected bool bSTP = false;
        protected bool bSTPDt = false;
        protected System.DateTime mSTPDt;
        public DateTime STPDt
        {
            get { return (this.mSTPDt); }
            set { this.bSTPDt = true; this.mSTPDt = value; }
        }
        //end

        //byp 18 april

        protected bool bSTPf = false;
        protected bool bSTPDtf = false;
        protected System.DateTime mSTPDtf;
        public DateTime STPDtf
        {
            get { return (this.mSTPDtf); }
            set { this.bSTPDtf = true; this.mSTPDtf = value; }
        }

        //protected System.String mSTPDtf;
        //public string STPDtf
        //{
        //    get { return (this.mSTPDtf); }
        //    set { this.bSTPDtf = true; this.mSTPDtf = value; }
        //}

        //end

        //byp  7 dec
        public string TemplateName
        {
            get { return strTemplateName; }
            set { strTemplateName = value; }
        }
        //byp  7 dec
        public string Subject
        {
            get { return strSubject; }
            set { strSubject = value; }
        }
        //byp  7 dec
        public string BodyText
        {
            get { return strBodyText; }
            set { strBodyText = value; }
        }
        //byp  7 dec
        public bool IsError
        {
            get { return boolIsError; }
            set { boolIsError = value; }
        }

        protected ArrayList mDocumentRecieved = new ArrayList();

        public ArrayList oDocumentRecieved
        {
            get { return (this.mDocumentRecieved); }
            set { this.mDocumentRecieved = value; }
        }
        public System.Data.SqlClient.SqlConnection ConnNsdl
        {
            get { return (this.mConnNSDL); }
            set { this.mConnNSDL = value; }
        }

        public System.Data.SqlClient.SqlConnection ConnNdsl
        {
            get { return (this.mConnNSDL); }
            set { this.mConnNSDL = value; }
        }
        //byp 30 nov
        public System.Data.SqlClient.SqlConnection ConnEmail
        {
            get { return (this.mConnEmail); }
            set { this.mConnEmail = value; }
        }


        #region // genereal database fields 
        public string GetLastError()
        {
            return (this.mLastError);

        }

        public System.Data.SqlClient.SqlConnection dataConnection
        {
            get { return (this.mConn); }
            set { mConn = value; }
        }
        public System.Data.SqlClient.SqlConnection dataConnectionSYS
        {
            get { return (this.mConnSYS); }
            set { mConnSYS = value; }
        }
        public System.Data.SqlClient.SqlConnection dataConnectionNSDL
        {
            get { return (this.mConnNSDL); }
            set { mConnNSDL = value; }
        }
        public System.Data.SqlClient.SqlTransaction Transaction
        {
            get { return (this.oTrans); }
            set { oTrans = value; }
        }
        #endregion

        public const string ACCOUNT_TYPE_INDIVIDUAL = "00";
        public const string ACCOUNT_TYPE_CORPORATE = "01";
        public const string ACCOUNT_TYPE_CLEARING_MEMBER = "02";

        public const int CATEGORYCODE_HOUSE_BENEFICIARY = 1;
        public const int CATEGORYCODE_NONHOUSE_BENEFICIARY = 2;

        public ArrayList ModTypeToArrayList(int tempModCode)
        {
            this.mDocumentRecieved = this.ModificationTypeToArrayList(tempModCode);
            return mDocumentRecieved;
        }

        private ArrayList ModificationTypeToArrayList(int ModCode)
        {
            SqlCommand oCommand = new SqlCommand();
            ArrayList SelectedDocuments = new ArrayList();
            SqlDataReader oReader = null;
            string strAllDocuments = "";
            int currentDocCode = 0;

            strAllDocuments = "SELECT MODIFICATION_TYPE_CODE,MODIFICATION_DESCRIPTION FROM CLIENT_MODIFICATION_TYPE_MASTER ";

            oCommand.CommandText = strAllDocuments;
            oCommand.Connection = this.mConnNSDL;
            oReader = oCommand.ExecuteReader();

            while (oReader.Read())
            {
                currentDocCode = System.Int32.Parse(oReader["MODIFICATION_TYPE_CODE"].ToString());
                if ((ModCode & currentDocCode) != 0)/*CHECK IF DOC IS SELECTED ONE */
                {
                    SelectedDocuments.Add(currentDocCode.ToString());
                }
            }
            oReader.Close();
            return (SelectedDocuments);

        }

        public System.Data.DataSet getAccountStatistics
            (string LocationID, string UserID, string BranchCode,
            DateTime EntryDateFrom, DateTime EntryDateTo, string CurrentUserId, string AcctCategory)
        {
            try
            {
                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmd = new SqlCommand("GETACCOUNTSTATASTICS", nwconnect);
                oCmd.CommandType = CommandType.StoredProcedure;

                LocationID = LocationID.Replace("?", "_");
                LocationID = LocationID.Replace("*", "%");
                UserID = UserID.Replace("?", "_");
                UserID = UserID.Replace("*", "%");

                oCmd.Parameters.Add(new SqlParameter("@LocationID", SqlDbType.VarChar, 15));
                oCmd.Parameters.Add(new SqlParameter("@UserID", SqlDbType.VarChar, 8));
                oCmd.Parameters.Add(new SqlParameter("@BranchCode", SqlDbType.VarChar, 6));
                oCmd.Parameters.Add(new SqlParameter("@FROMENTRYDATE", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@TOENTRYDATE", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@CurrUserID", SqlDbType.VarChar, 8));
                oCmd.Parameters.Add(new SqlParameter("@ACCTCATEGORY", SqlDbType.VarChar, 3));

                oCmd.Parameters["@LocationID"].Value = LocationID.Trim();
                oCmd.Parameters["@UserID"].Value = UserID.Trim();

                if (BranchCode.ToUpper() == "ALL")
                {
                    oCmd.Parameters["@BranchCode"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmd.Parameters["@BranchCode"].Value = BranchCode.Trim();
                }

                if (EntryDateFrom == System.DateTime.MinValue)
                {
                    oCmd.Parameters["@FROMENTRYDATE"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmd.Parameters["@FROMENTRYDATE"].Value = EntryDateFrom;
                }
                if (EntryDateTo == System.DateTime.MinValue)
                {
                    oCmd.Parameters["@TOENTRYDATE"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmd.Parameters["@TOENTRYDATE"].Value = EntryDateTo;
                }

                oCmd.Parameters["@CurrUserID"].Value = CurrentUserId.Trim();
                oCmd.Parameters["@ACCTCATEGORY"].Value = AcctCategory.Trim();

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
                DataSet oDSAcct = new DataSet();
                oDbAdptr.Fill(oDSAcct, "INSTRUCTIONS");

                return (oDSAcct);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return null;
            }

        }

        public string getRequiredAcctOpeningDocs(string BenefAcctType, string BenefAcctSubType, string AcctType)
        {
            try
            {
                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmd = new SqlCommand();
                oCmd.CommandText = "getRequiredAcctOpeningDocs";
                oCmd.CommandType = CommandType.StoredProcedure;
                oCmd.Connection = nwconnect;
                oCmd.Parameters.Add(new SqlParameter("@BenefAcctType", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@BenefAcctSubType", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@AcctType", SqlDbType.VarChar, 10));

                if (BenefAcctType.Trim() != "")
                    oCmd.Parameters["@BenefAcctType"].Value = System.Int32.Parse(BenefAcctType.Trim());
                else
                    oCmd.Parameters["@BenefAcctType"].Value = DBNull.Value;

                if (BenefAcctType.Trim() != "")
                    oCmd.Parameters["@BenefAcctSubType"].Value = System.Int32.Parse(BenefAcctSubType.Trim());
                else
                    oCmd.Parameters["@BenefAcctSubType"].Value = DBNull.Value;

                if (BenefAcctType.Trim() != "")
                    oCmd.Parameters["@AcctType"].Value = AcctType.Trim();
                else
                    oCmd.Parameters["@AcctType"].Value = DBNull.Value;



                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
                DataSet DSTables = new DataSet();
                oDbAdptr.Fill(DSTables, "XMLRequiredDocs");
                return DSTables.GetXml();

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return null;
            }
        }

        public bool UpdatePanDetails(
            string CLIENT_ID, string FIRST_HOLDER_PAN,
            string SECOND_HOLDER_PAN, string THIRD_HOLDER_PAN,
            string FIRST_HOLDER_PAN_FLAG, string SECOND_HOLDER_PAN_FLAG, string
            THIRD_HOLDER_PAN_FLAG, string User_ID, string PROOF1, string PROOF2,
            string CLI_LIST, string OP_ID, string Client_List, ref string RetVal

            )
        {
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("PRC_UPDATEPANDETAILS", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@CLIENT_ID", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@FIRST_HOLDER_PAN", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@SECOND_HOLDER_PAN", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@THIRD_HOLDER_PAN", SqlDbType.VarChar));

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@FIRST_HOLDER_PAN_FLAG", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@SECOND_HOLDER_PAN_FLAG", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@THIRD_HOLDER_PAN_FLAG", SqlDbType.VarChar));

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@User_ID", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@PROOF1", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@PROOF2", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@CLI_LIST", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@OP_ID", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@PARA_LIST", SqlDbType.VarChar, 1000));


                SqlParameter outParameter = new SqlParameter("@RETVAL", SqlDbType.VarChar, 100);

                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@CLIENT_ID"].Value = CLIENT_ID;

                if (FIRST_HOLDER_PAN != "")
                    oCmdClientAccounts.Parameters["@FIRST_HOLDER_PAN"].Value = FIRST_HOLDER_PAN;
                else
                    oCmdClientAccounts.Parameters["@FIRST_HOLDER_PAN"].Value = DBNull.Value;

                if (SECOND_HOLDER_PAN != "")
                    oCmdClientAccounts.Parameters["@SECOND_HOLDER_PAN"].Value = SECOND_HOLDER_PAN;
                else
                    oCmdClientAccounts.Parameters["@SECOND_HOLDER_PAN"].Value = DBNull.Value;

                if (THIRD_HOLDER_PAN != "")
                    oCmdClientAccounts.Parameters["@THIRD_HOLDER_PAN"].Value = THIRD_HOLDER_PAN;
                else
                    oCmdClientAccounts.Parameters["@THIRD_HOLDER_PAN"].Value = DBNull.Value;

                if (FIRST_HOLDER_PAN_FLAG != "")
                    oCmdClientAccounts.Parameters["@FIRST_HOLDER_PAN_FLAG"].Value = FIRST_HOLDER_PAN_FLAG;
                else
                    oCmdClientAccounts.Parameters["@FIRST_HOLDER_PAN_FLAG"].Value = DBNull.Value;

                if (SECOND_HOLDER_PAN_FLAG != "")
                    oCmdClientAccounts.Parameters["@SECOND_HOLDER_PAN_FLAG"].Value = SECOND_HOLDER_PAN_FLAG;
                else
                    oCmdClientAccounts.Parameters["@SECOND_HOLDER_PAN_FLAG"].Value = DBNull.Value;

                if (THIRD_HOLDER_PAN_FLAG != "")
                    oCmdClientAccounts.Parameters["@THIRD_HOLDER_PAN_FLAG"].Value = THIRD_HOLDER_PAN_FLAG;
                else
                    oCmdClientAccounts.Parameters["@THIRD_HOLDER_PAN_FLAG"].Value = DBNull.Value;


                oCmdClientAccounts.Parameters["@User_ID"].Value = User_ID;


                if (PROOF1 != null)
                    oCmdClientAccounts.Parameters["@PROOF1"].Value = PROOF1;
                else
                    oCmdClientAccounts.Parameters["@PROOF1"].Value = "";

                if (PROOF2 != null)
                    oCmdClientAccounts.Parameters["@PROOF2"].Value = PROOF2;
                else
                    oCmdClientAccounts.Parameters["@PROOF2"].Value = "";

                if (CLI_LIST != null)
                    oCmdClientAccounts.Parameters["@CLI_LIST"].Value = CLI_LIST;
                else
                    oCmdClientAccounts.Parameters["@CLI_LIST"].Value = "";

                oCmdClientAccounts.Parameters["@OP_ID"].Value = OP_ID;

                oCmdClientAccounts.Parameters["@PARA_LIST"].Value = Client_List;

                DataSet ds = new DataSet();
                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdClientAccounts);
                dtApt.Fill(ds);
                RetVal = oCmdClientAccounts.Parameters["@RETVAL"].Value.ToString();
                return true;

            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                RetVal = ex.Message;
                return false;
            }
        }
        public DataSet GetPanDetails
            (
            string FROM_CLIENT_ID, string TO_CLIENT_ID,
            string PAN_NO, string STATUS, string BRANCH, DateTime DtFrom, DateTime DtTo,
            int CURRENTPAGE, int PAGESIZE, ref int TOTALRECS
            )
        {
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("PRC_GETPANDETAILS", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@FROM_CLIENT_ID", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@TO_CLIENT_ID", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@PAN_NO", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@STATUS", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@BRANCH", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@FromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ToDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@CURRENTPAGE", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@PAGESIZE", SqlDbType.Int));
                SqlParameter outParameter = new SqlParameter("@TOTALRECS", SqlDbType.Int);

                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                if (FROM_CLIENT_ID != "")
                {
                    oCmdClientAccounts.Parameters["@FROM_CLIENT_ID"].Value = FROM_CLIENT_ID;
                    oCmdClientAccounts.Parameters["@TO_CLIENT_ID"].Value = TO_CLIENT_ID;
                }
                else
                {
                    oCmdClientAccounts.Parameters["@FROM_CLIENT_ID"].Value = DBNull.Value;
                    oCmdClientAccounts.Parameters["@TO_CLIENT_ID"].Value = DBNull.Value;
                }

                if (PAN_NO != "")
                    oCmdClientAccounts.Parameters["@PAN_NO"].Value = PAN_NO;
                else
                    oCmdClientAccounts.Parameters["@PAN_NO"].Value = DBNull.Value;


                oCmdClientAccounts.Parameters["@STATUS"].Value = STATUS;

                if (BRANCH != "")
                    oCmdClientAccounts.Parameters["@BRANCH"].Value = BRANCH;
                else
                    oCmdClientAccounts.Parameters["@BRANCH"].Value = DBNull.Value;
                if (DtFrom == DateTime.MinValue)
                {
                    oCmdClientAccounts.Parameters["@FromDate"].Value = DBNull.Value;
                }
                else
                {
                    oCmdClientAccounts.Parameters["@FromDate"].Value = DtFrom;
                }

                if (DtTo == DateTime.MinValue)
                {
                    oCmdClientAccounts.Parameters["@ToDate"].Value = DBNull.Value;
                }
                else
                {
                    oCmdClientAccounts.Parameters["@ToDate"].Value = DtTo;
                }
                oCmdClientAccounts.Parameters["@CURRENTPAGE"].Value = CURRENTPAGE;
                oCmdClientAccounts.Parameters["@PAGESIZE"].Value = PAGESIZE;

                DataSet ds = new DataSet();
                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdClientAccounts);
                dtApt.Fill(ds, "Client_Pan");
                TOTALRECS = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return ds;
            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                return null;
            }
        }

        /// <summary>
        /// this functin return description for the account status code
        /// </summary>
        /// <param name="status_code"></param>
        /// <returns> Descrion for the status code.
        ///		"UNKNOWN STATE" if code not found 
        ///		</returns>
        public static string getAcctStatusDescription(int status_code)
        {
            string retVal;
            switch (status_code)
            {
                case AccountManager.STATE_REGISTERED_AT_BO:
                    retVal = "REGISTERED AT BO";
                    break;
                case AccountManager.STATE_CAPTURED_AT_BO:
                    retVal = "CAPTURED AT BO";
                    break;
                case AccountManager.STATE_RELEASED_AT_BO:
                    retVal = "RELEASED AT BO";
                    break;
                case AccountManager.CANCELLED_AT_BO:
                    retVal = "CANCELED AT BO";
                    break;
                case AccountManager.EXPORTED_TO_DPM:
                    retVal = "EXPORTED TO DPM";
                    break;
                case AccountManager.REJECTED_BY_DPM_IMPORT:
                    retVal = "REJECTED BY DPM";
                    break;
                case AccountManager.CAPTURED_AT_DPM:
                    retVal = "CAPTURED AT DPM";
                    break;
                case AccountManager.MODIFIED:
                    retVal = "MODIFIED";
                    break;
                case AccountManager.MODIFICATION_RELEASED:
                    retVal = "MODIFICATION RELEASED";
                    break;
                case AccountManager.REJECTED_AT_BO:
                    retVal = "REJECTED AT BO";
                    break;
                case AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION:
                    retVal = "PENDING FOR SECOND AUTHORISATION";
                    break;
                case AccountManager.MODIFIED_EXPORTED_TO_DPM:
                    retVal = "MODIFIED AND EXPORTED TO DPM";
                    break;
                default:
                    retVal = "UNKNOWN STATE";
                    break;
            }
            return retVal;
        }
        public bool IsCM(string bpId)
        {
            bool sResponse;
            sResponse = false;
            System.Data.SqlClient.SqlDataReader oRdr = null;
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
            try
            {

                oCommand.CommandText = "SELECT COUNT(BP_ID) FROM BP_MASTER WHERE BP_ID = '" + bpId + "'";
                oCommand.Connection = this.mConnNSDL;

                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;

                oRdr = oCommand.ExecuteReader();
                int count = 0;
                oRdr.Read();
                if (oRdr[0] != System.DBNull.Value)
                    count = System.Int32.Parse(oRdr[0].ToString());
                if (count > 0)
                    sResponse = true;
                else
                    sResponse = false;

                oRdr.Close();
                oCommand.Dispose();

                return (sResponse);
            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                oRdr.Close();
                oCommand.Dispose();
                return (false);
            }


        }

        public bool IsCM(string bpId, bool CheckIsActive, bool CheckSameDP)
        {
            bool sResponse;
            sResponse = false;
            System.Data.SqlClient.SqlDataReader oRdr = null;
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
            try
            {
                if (CheckSameDP == true)
                    oCommand.CommandText = "SELECT COUNT(BP_ID) FROM BP_MASTER B,DP_INFO D WHERE D.DP_ID = B.DP_ID AND BP_ID = '" + bpId + "'";
                else
                    oCommand.CommandText = "SELECT COUNT(BP_ID) FROM BP_MASTER WHERE BP_ID = '" + bpId + "' WHERE 1=1 ";

                if (CheckIsActive == true)
                    oCommand.CommandText += " AND BP_STATUS_CODE = 1";

                oCommand.Connection = this.mConnNSDL;

                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;
                oRdr = oCommand.ExecuteReader();
                int count = 0;
                oRdr.Read();
                if (oRdr[0] != System.DBNull.Value)
                    count = System.Int32.Parse(oRdr[0].ToString());
                if (count > 0)
                    sResponse = true;
                else
                    sResponse = false;
                oRdr.Close();
                oRdr = null;
                oCommand.Dispose();
                return (sResponse);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                if (oRdr != null)
                {
                    oRdr.Close();
                    oRdr = null;
                }
                oCommand.Dispose();
                return (false);
            }

        }

        public bool IsValidBank(string bankCode)
        {
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
            try
            {

                string Query = "";
                Query = " SELECT COUNT(1) "
                    + " FROM BANK_BRANCH_MASTER A  "
                    + " JOIN BANK_MASTER B ON A.BANK_CODE = B.BANK_CODE "
                    + " WHERE BRANCH_CODE   ='" + bankCode.Trim() + "'";

                oCommand.CommandText = Query;
                oCommand.Connection = this.mConn;
                if (oCommand.ExecuteScalar().ToString() == "0")
                {
                    return false;
                }
                else
                {
                    return true;
                }

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }
        }
        public bool IsValidBranch(string branchCode)
        {

            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();

            try
            {
                oCommand.CommandText = "SELECT COUNT(1) FROM BRANCH_MASTER WHERE BRANCH_CODE ='" + branchCode + "'";
                oCommand.Connection = this.mConnNSDL;
                if (oCommand.ExecuteScalar().ToString() == "0")
                {
                    return false;
                }
                else
                {
                    return true;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }
        }

        public bool IsClient(string clientId)
        {
            bool sResponse;
            sResponse = false;
            System.Data.SqlClient.SqlDataReader oRdr = null;
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand();
            try
            {
                oCommand.CommandText = "SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + clientId;
                oCommand.Connection = this.mConnNSDL;
                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;
                mLastError = oCommand.CommandText;
                oRdr = oCommand.ExecuteReader();
                int count = 0;
                if (oRdr.Read())
                    sResponse = true;
                else
                    sResponse = false;

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                sResponse = false;
            }
            if (oRdr != null)
                oRdr.Close();
            oCommand.Dispose();
            return (sResponse);
        }
        //Summary
        //This function will return the status of the client ID
        //<param> sclientId: Client ID </param>
        //0 invalid client
        //1 Active                  
        //2 Inactive
        //<return>
        //</return>
        //End
        public int IsActiveClient(string sClientId)
        {
            int count;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "SELECT BENEFICIARY_STATUS_CODE FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + sClientId;
                oComm.Connection = this.mConnNSDL;
                object obj;
                obj = oComm.ExecuteScalar();
                if (obj == null)
                {
                    count = 0;
                }
                else
                {
                    count = System.Int32.Parse(obj.ToString());
                    if ((count > 1) && (count != 3))
                        count = 2;
                    if (count == 3)
                        count = 1;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                count = 0;
            }
            oComm.Dispose();
            return (count);
        }

        public bool IsValidPOA(string sPOAId)
        {
            int count = 0;
            int countNSDL = 0;
            string sValue = "";
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {

                oComm.CommandText = "select count(1) 'cnt' from NSDL_POA_master WHERE POA_STATUS = 1 AND POA_ID = '" + sPOAId + "'";
                oComm.Connection = this.mConnNSDL;
                countNSDL = Int32.Parse(oComm.ExecuteScalar().ToString());


                oComm.CommandText = "select count(1) 'cnt' from POA_MASTER WHERE BO_STATUS = 1002 AND POA_ID = '" + sPOAId + "'";
                oComm.Connection = this.mConnNSDL;
                count = Int32.Parse(oComm.ExecuteScalar().ToString());
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                count = 0;
                countNSDL = 0;
            }
            oComm.Dispose();
            if (count > 0 || countNSDL > 0)
                return true;
            else
                return false;
        }

        public bool IsValidClient(int ClientId)
        {
            int count;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "SELECT COUNT(1) FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + ClientId.ToString();
                oComm.Connection = this.mConnNSDL;
                object obj;
                obj = oComm.ExecuteScalar();
                count = System.Int32.Parse(obj.ToString());
                if (count > 0)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }
        }

        public bool CheckUserClientAccess(string sClientId, string sUserId)
        {
            int count;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {

                oComm.CommandText = "SELECT COUNT(1) FROM VUSER_ACCTS " +
                    " WHERE [USER_ID] = '" + sUserId + "' AND CLIENT_ID =" + sClientId;

                oComm.Connection = this.mConnNSDL;
                object obj;
                obj = oComm.ExecuteScalar();
                count = System.Int32.Parse(obj.ToString());
                if (count > 0)
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }
        }

        public bool RemoveGroup(int groupId)
        {
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                oComm.CommandText = "SELECT COUNT(*) FROM BO_CLIENT_MASTER WHERE [GROUP] = " + groupId;
                int iCnt = Int32.Parse(oComm.ExecuteScalar().ToString());
                if (iCnt <= 1)
                {
                    oComm.CommandText = "DELETE from ACCTS_GROUPS WHERE GROUP_ID = " + groupId;
                    oComm.ExecuteNonQuery();

                    oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP] = NULL where [GROUP] = " + groupId;
                    oComm.ExecuteNonQuery();

                    return (true);
                }
                else
                {
                    this.mLastError = iCnt.ToString() + " account exists with this group \\n Unable to delete";
                    return (false);
                }

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (false);
            }

        }

        public bool AddGroup(string groupName, string groupHead, string sessionUser)
        {
            try
            {
                SqlCommand oComm = new SqlCommand();
                SqlCommand oComm1 = new SqlCommand();
                SqlCommand oComm2 = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                oComm1.Connection = this.mConnNSDL;
                oComm2.Connection = this.mConnNSDL;
                // check for Acct id exists
                oComm.CommandText = "SELECT COUNT(*) FROM BO_CLIENT_MASTER WHERE ACCT_ID = " + groupHead;
                if (oComm.ExecuteScalar().ToString() == "0")
                {
                    this.mLastError = "Account id " + groupHead + " does not exists";
                    return false;
                }

                //Acct id is not assigned to any Group
                oComm1.CommandText = "SELECT count(*) FROM ACCTS_GROUPS WHERE GROUP_HEAD = " + groupHead;
                if (oComm1.ExecuteScalar().ToString() != "0")
                {
                    this.mLastError = "Account id " + groupHead + " is Group Head for other group";
                    return false;
                }
                oComm2.CommandText = "SELECT COUNT(*) FROM (SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE ACCT_ID =" + groupHead + ") A LEFT JOIN EXEMPTED_CLIENTS B ON A.CLIENT_ID = B.CLIENT_ID WHERE B.CLIENT_ID IS NOT NULL";
                if (oComm2.ExecuteScalar().ToString() != "0")
                {
                    this.mLastError = "Account id " + groupHead + " is Exempted.";
                    return false;
                }

                System.Data.SqlClient.SqlParameter oParam = null;

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@DESCRIPTION";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = groupName.Trim();
                oComm.Parameters.Add(oParam);


                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@CREATED_BY";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = sessionUser;
                oComm.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@GROUP_HEAD";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                if (groupHead.Trim() == "")
                    oParam.Value = System.DBNull.Value;
                else
                    oParam.Value = groupHead;
                oComm.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@CREATED_ON";
                oParam.SqlDbType = System.Data.SqlDbType.DateTime;
                oParam.Size = 14;
                oParam.Value = System.DateTime.Now;
                oComm.Parameters.Add(oParam);

                // check for duplicate group 
                oComm.CommandText = "SELECT COUNT(*) FROM ACCTS_GROUPS WHERE DESCRIPTION = @DESCRIPTION";
                if (oComm.ExecuteScalar().ToString() == "0")
                {
                    oComm.CommandText = "INSERT INTO ACCTS_GROUPS(DESCRIPTION,GROUP_HEAD,CREATED_BY ,CREATED_ON)"
                        + "VALUES (@DESCRIPTION,@GROUP_HEAD,@CREATED_BY ,@CREATED_ON)";
                    oComm.ExecuteNonQuery();

                    oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP] = ( SELECT MAX(GROUP_ID) FROM ACCTS_GROUPS ) WHERE ACCT_ID = " + groupHead;
                    oComm.ExecuteNonQuery();
                }
                else
                {
                    this.mLastError = "Group name already in use ";
                    return (false);
                }

                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (false);
            }

        }

        public bool IsvalidBankAccNo(string mAccNo, string cAccType, string cAccCode, string AccountId)
        {
            try
            {

                string str = "";
                if (AccountId == "0")
                    str = "select count(*) from bo_client_master_other_details where CHARGE_BANK_ACCT_NO = '" + mAccNo + "' and CHARGE_BANK_ACCT_TYPE = '" + cAccType + "' and CHARGE_BANK_CODE = '" + cAccCode + "'";
                else
                    str = "select count(*) from bo_client_master_other_details where CHARGE_BANK_ACCT_NO = '" + mAccNo + "' and CHARGE_BANK_ACCT_TYPE = '" + cAccType + "' and CHARGE_BANK_CODE = '" + cAccCode + "' and acct_id <> '" + AccountId + "'";

                System.Data.SqlClient.SqlCommand sqlcmd = new SqlCommand();
                sqlcmd.Connection = this.mConnNSDL;
                sqlcmd.CommandType = CommandType.Text;
                sqlcmd.CommandText = str;
                int obj = System.Int32.Parse(sqlcmd.ExecuteScalar().ToString());
                if (obj == 0)
                    return true;
                else
                    return false;
            }
            catch (Exception Ex)
            {
                this.mLastError = Ex.Message;
                return false;
            }
        }
        public bool IsValidGroup(int iGroup)
        {
            bool retVal = false;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "SELECT * FROM ACCTS_GROUPS	WHERE GROUP_ID = " + iGroup;
                oComm.Connection = this.mConnNSDL;
                object obj = oComm.ExecuteScalar();
                if (obj == null)
                    retVal = false;
                else
                    retVal = true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

        public bool IsValidScheme(string sScheme)
        {
            bool retVal = false;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "SELECT * FROM BILL_SCHEME_HEADER WHERE BO_STATUS = 1002 AND BILL_SCHEME_CODE = '" + sScheme + "'";
                oComm.Connection = this.mConnNSDL;
                object obj = oComm.ExecuteScalar();
                if (obj == null)
                    retVal = false;
                else
                    retVal = true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

        public bool IsClientIndividual(string Client_ID)
        {
            int CategoryCode;
            bool retVal = false;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                string Query = " SELECT COUNT(1) FROM BO_CLIENT_MASTER BCM JOIN BENEFICIARY_TYPE_MASTER BTM "
                    + " ON BCM.BENEFICIARY_TYPE_CODE=BTM.BENEFICIARY_TYPE_CODE "
                    + " WHERE ACCT_TYPE='00' "
                    + " AND Client_ID =  " + Client_ID;


                oComm.CommandText = Query;
                oComm.Connection = this.mConnNSDL;
                object obj;
                obj = oComm.ExecuteScalar();
                if (obj == null)
                {
                    CategoryCode = 0;
                }
                else
                {
                    CategoryCode = System.Int32.Parse(obj.ToString());
                    if (CategoryCode == 0)
                        retVal = false;
                    else
                        retVal = true;

                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

        public bool IsClientCM(string sClientId)
        {
            int CategoryCode;
            bool retVal = false;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "SELECT BENEFICIARY_CATEGORY_CODE FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + sClientId;
                oComm.Connection = this.mConnNSDL;
                object obj;
                obj = oComm.ExecuteScalar();
                if (obj == null)
                {
                    CategoryCode = 0;
                }
                else
                {
                    CategoryCode = System.Int32.Parse(obj.ToString());
                    if (CategoryCode == 3)
                        retVal = true;
                    else
                        retVal = false;

                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }


        public System.Data.DataSet getBusinessNatureDetails()
        {

            try
            {
                SqlConnection sqlConn = this.mConnNSDL;
                DataSet DSBusinessNatureDetails = new DataSet();
                //SqlCommand oCmd = new SqlCommand();
                string QueryString = "SELECT * FROM BUSINESS_NATURE_MASTER ";

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(QueryString, sqlConn);
                oDbAdptr.Fill(DSBusinessNatureDetails, "BUSINESS_NATURE_MASTER");
                return DSBusinessNatureDetails;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return null;
            }
        }

        public bool InsertBusinessNatureDetails(string BusinessNature)
        {
            string sReason = "";
            string QueryString;
            SqlCommand oCommand = new SqlCommand();
            SqlConnection oConn = this.mConnNSDL; //.ConnCdsl
            oCommand.Connection = oConn;
            try
            {
                System.Data.SqlClient.SqlDataReader oReader = null;
                try
                {

                    oCommand.CommandText = "SELECT BUSINESS_NATURE FROM BUSINESS_NATURE_MASTER ORDER BY BUSINESS_NATURE";
                    oReader = oCommand.ExecuteReader();

                    while (oReader.Read())
                    {
                        sReason = oReader["BUSINESS_NATURE"].ToString();
                        if (sReason == BusinessNature)
                        {
                            oReader.Close();
                            oConn.Close();
                            return false;

                        }
                    }
                    oConn.Close();
                }
                catch (Exception ex)
                {
                    if (oReader != null)
                        oReader.Close();
                    Trace.Write(ex.StackTrace);
                    this.mLastError = "Failed to retrieve Business Nature details";
                    return false;
                }
                oConn.Open();
                QueryString = "INSERT INTO BUSINESS_NATURE_MASTER VALUES(@BUSINESS_NATURE) ";
                oCommand = new SqlCommand(QueryString, oConn);

                oCommand.Parameters.Add(new SqlParameter("@BUSINESS_NATURE", SqlDbType.VarChar, 255));
                oCommand.Parameters["@BUSINESS_NATURE"].Value = BusinessNature;

                oCommand.CommandType = CommandType.Text;
                oCommand.ExecuteNonQuery();
                return true;

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return false;
            }
        }

        public bool IsBSDAAccountExists(string sPAN, string sAcctId)
        {
            bool retVal = false;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                //oComm.CommandText = "SELECT ACCT_ID FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID != '" + sAcctId + "' AND BSDA_FLAG = 'Y' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND FIRST_HOLDER_PAN = '" + sPAN + "' UNION SELECT ACCT_ID FROM BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID != '" + sAcctId + "' AND BSDA_FLAG = 'Y' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND FIRST_HOLDER_PAN = '" + sPAN + "'";
                oComm.CommandText = "SELECT BCM.ACCT_ID FROM TMP_BO_CLIENT_MASTER BCM join TMP_BO_CLIENT_MASTER_OTHER_DETAILS BCMOD on BCM.ACCT_ID = BCMOD.ACCT_ID WHERE BCMOD.ACCT_ID != '" + sAcctId + "' AND BSDA_FLAG = 'Y' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND STATUS_CODE NOT IN (1003,1006,1013) AND FIRST_HOLDER_PAN = '" + sPAN + "' UNION SELECT BCMOD.ACCT_ID FROM BO_CLIENT_MASTER BCM JOIN BO_CLIENT_MASTER_OTHER_DETAILS BCMOD on BCM.ACCT_ID = BCMOD.ACCT_ID WHERE BCMOD.ACCT_ID != '" + sAcctId + "' AND BSDA_FLAG = 'Y' AND ISNULL(BENEFICIARY_STATUS_CODE,0) not in (4) AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND FIRST_HOLDER_PAN = '" + sPAN + "'";
                oComm.Connection = this.mConnNSDL;
                object obj = oComm.ExecuteScalar();
                if (obj == null)
                    retVal = false;
                else
                    retVal = true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

        public bool MaskedFieldsView(string UserId)
        {
            bool retVal = false;
            System.Data.SqlClient.SqlDataReader oReader = null;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                oComm.CommandText = "getMaskedFields";
                oComm.CommandType = CommandType.StoredProcedure;
                oComm.Connection = this.mConn;

                SqlParameter oParam;

                oParam = new SqlParameter();
                oParam.ParameterName = "@USERID";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 8;
                oParam.Value = UserId;
                oComm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@FINYEAR";
                oParam.SqlDbType = SqlDbType.Char;
                oParam.Size = 20;
                oParam.Value = UserId;
                oComm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@RET_VALUE";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 10;
                oParam.Direction = ParameterDirection.Output;
                oComm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@RET_MSG";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 10;
                oParam.Direction = ParameterDirection.Output;
                oComm.Parameters.Add(oParam);

                oReader = oComm.ExecuteReader();
                oReader.Close();
                if (oComm.Parameters["@RET_VALUE"].Value.ToString().ToUpper() == "TRUE")
                    return true;
                else
                    return false;

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

        public bool IsFirstHolderPANExists(string sPAN, string sAcctId)
        {
            bool retVal = false;
            System.Data.SqlClient.SqlCommand oComm;
            oComm = new System.Data.SqlClient.SqlCommand();
            try
            {
                //oComm.CommandText = "SELECT ACCT_ID FROM TMP_BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID != '" + sAcctId + "' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND FIRST_HOLDER_PAN = '" + sPAN + "' UNION SELECT ACCT_ID FROM BO_CLIENT_MASTER_OTHER_DETAILS WHERE ACCT_ID != '" + sAcctId + "' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND FIRST_HOLDER_PAN = '" + sPAN + "'";
                oComm.CommandText = "SELECT BCM.ACCT_ID FROM TMP_BO_CLIENT_MASTER BCM join TMP_BO_CLIENT_MASTER_OTHER_DETAILS BCMOD on BCM.ACCT_ID = BCMOD.ACCT_ID WHERE BCMOD.ACCT_ID != '" + sAcctId + "' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND STATUS_CODE NOT IN (1003,1006,1013) AND FIRST_HOLDER_PAN = '" + sPAN + "' UNION SELECT BCMOD.ACCT_ID FROM BO_CLIENT_MASTER BCM JOIN BO_CLIENT_MASTER_OTHER_DETAILS BCMOD on BCM.ACCT_ID = BCMOD.ACCT_ID WHERE BCMOD.ACCT_ID != '" + sAcctId + "' AND FIRST_HOLDER_PAN != 'EXMPT1234E' AND ISNULL(BENEFICIARY_STATUS_CODE,0) not in (4) AND FIRST_HOLDER_PAN = '" + sPAN + "'";
                oComm.Connection = this.mConnNSDL;
                object obj = oComm.ExecuteScalar();
                if (obj == null)
                    retVal = false;
                else
                    retVal = true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                retVal = false;

            }
            oComm.Dispose();
            return retVal;
        }

        public bool UpdateBusinessNatureDetails(int id, string BusinessNature)
        {

            try
            {
                string QueryString = "UPDATE BUSINESS_NATURE_MASTER SET BUSINESS_NATURE = @BUSINESS_NATURE where ID=@ID";

                SqlCommand oCommand = new SqlCommand(QueryString, this.mConnNSDL);

                oCommand.Parameters.Add(new SqlParameter("@BUSINESS_NATURE", SqlDbType.VarChar, 255));
                oCommand.Parameters["@BUSINESS_NATURE"].Value = BusinessNature;

                oCommand.Parameters.Add(new SqlParameter("@ID", SqlDbType.Int, 4));
                oCommand.Parameters["@ID"].Value = id;

                oCommand.CommandType = CommandType.Text;
                oCommand.ExecuteNonQuery();
                return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return false;
            }



        }
        public bool DeleteBusinessNatureDetails(int id)
        {
            try
            {
                string QueryString = "DELETE FROM BUSINESS_NATURE_MASTER where ID=@ID";

                SqlCommand oCommand = new SqlCommand(QueryString, this.mConnNSDL);


                oCommand.Parameters.Add(new SqlParameter("@ID", SqlDbType.Int, 4));
                oCommand.Parameters["@ID"].Value = id;

                oCommand.CommandType = CommandType.Text;
                oCommand.ExecuteNonQuery();
                return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return false;
            }


        }

        public AccountManager(System.ComponentModel.IContainer container)
        {
            /// <summary>
            /// Required for Windows.Forms Class Composition Designer support
            /// </summary>
            container.Add(this);
            InitializeComponent();

            //
            // TODO: Add any constructor code after InitializeComponent call
            //
        }

        public AccountManager()
        {
            /// <summary>
            /// Required for Windows.Forms Class Composition Designer support
            /// </summary>
            InitializeComponent();
            //
            // TODO: Add any constructor code after InitializeComponent call
            //
        }

        ////		public  System.Data.DataView  GetBankAccountTypesDataView()
        ////		{						
        ////			System.Data.DataTable  acTbl  =
        ////				new System.Data.DataTable (); 			
        ////			try
        ////			{	
        ////				System.Data.SqlClient.SqlDataAdapter oDataAdap =
        ////				new System.Data.SqlClient.SqlDataAdapter("SELECT * "+
        ////				" FROM BANK_ACCT_TYPE_MASTER ",this.mConnNSDL );  
        ////				oDataAdap.Fill(acTbl);	
        ////				System.Data.DataView roles = new System.Data.DataView(acTbl)  ; 						
        ////				return(roles);			
        ////			}
        ////			catch (Exception ex)
        ////			{
        ////				this.mLastError = ex.Message ; 										
        ////				return(null);
        ////			}
        ////		}

        public System.Data.DataView GetNomineeGuardianRelations()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT RELATIONSHIP_CODE,DESCRIPTION FROM RELATIONSHIP_MASTER";

                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }//added by shweta
        public System.Data.DataView Getgrossanualincome(string ClientId, string BENEFICIARY_TYPE_CODE)
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "";
                if (BENEFICIARY_TYPE_CODE == "16")
                {
                    query = "Select FIN_CODE,FIN_DESCRIPTION from FIN_INCOME_MASTER WHERE FIN_TYPE = (SELECT TOP 1 CASE WHEN ACCT_TYPE = '00' THEN 'N' ELSE 'I' END FROM BENEFICIARY_TYPE_MASTER B join BO_CLIENT_MASTER C on B.BENEFICIARY_TYPE_CODE = C.BENEFICIARY_TYPE_CODE where C.CLIENT_ID = " + ClientId + ")";
                }
                else
                {
                    query = "Select FIN_CODE,FIN_DESCRIPTION from FIN_INCOME_MASTER WHERE FIN_TYPE = (SELECT TOP 1 CASE WHEN ACCT_TYPE = '00' THEN 'I' ELSE 'N' END FROM BENEFICIARY_TYPE_MASTER B join BO_CLIENT_MASTER C on B.BENEFICIARY_TYPE_CODE = C.BENEFICIARY_TYPE_CODE where C.CLIENT_ID = " + ClientId + ")";
                }
                // string query = "Select FIN_CODE,FIN_DESCRIPTION from FIN_INCOME_MASTER WHERE FIN_TYPE = (SELECT TOP 1 CASE WHEN ACCT_TYPE = '00' THEN 'I' ELSE 'N' END FROM BENEFICIARY_TYPE_MASTER where BENEFICIARY_TYPE_CODE = " + ClientId + ")";
                //string query = "Select FIN_CODE,FIN_DESCRIPTION from FIN_INCOME_MASTER where FIN_TYPE ='I'";

                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["FIN_CODE"] = "0";
                dr["FIN_DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }
        //added by shweta
        public System.Data.DataView GetPanflagvalues()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT PAN_CODE,DESCRIPTION FROM PAN_FLAG_MASTER";

                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetStateMaster()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT STATE_NAME AS STATE_VALUE , STATE_NAME FROM STATE_MASTER WHERE KRA_CODE=2 ORDER BY STATE_NAME";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["STATE_VALUE"] = "";
                dr["STATE_NAME"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetDPMStateMaster()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT CAST(STATE_CODE AS VARCHAR(5))  STATE_CODE,STATE_NAME FROM GST_STATE_MASTER where STATE_CODE not in ('37') order by  STATE_NAME";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["STATE_CODE"] = " ";
                dr["STATE_NAME"] = "--Select--";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }




        public System.Data.DataView GetGSTStateMaster()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT DISTINCT UPPER(STATE_NAME) STATE_CODE,UPPER(STATE_NAME) as STATE_NAME FROM GST_STATE_MASTER order by  STATE_NAME ";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["STATE_CODE"] = "";
                dr["STATE_NAME"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }
        //kiran
        public System.Data.DataView GetStateCode()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT cast(STATE_CODE as varchar(10)) as STATE_CODE,STATE_NAME FROM GST_STATE_MASTER where state_code not in ('37')";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["STATE_CODE"] = "";
                dr["STATE_NAME"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetDPMCountry()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT CAST(COUNTRY_CODE AS VARCHAR(5)) COUNTRY_CODE,COUNTRY_NAME FROM DPM_COuntry_Master ORDER BY COUNTRY_NAME";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow Row = acTbl.NewRow();
                Row["COUNTRY_CODE"] = "";
                Row["COUNTRY_NAME"] = "Select";
                acTbl.Rows.InsertAt(Row, 0);
                acTbl.AcceptChanges();
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        //
        public System.Data.DataView GetAccounttype()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "select CAST(BENEFICIARY_TYPE_CODE as varchar(5)) as BENEFICIARY_TYPE_CODE,DESCRIPTION  from beneficiary_type_master";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow Row = acTbl.NewRow();
                Row["BENEFICIARY_TYPE_CODE"] = "";
                Row["DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(Row, 0);
                acTbl.AcceptChanges();
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }
         public string getsubtypevalue(string subtypecode,string typecode )
        {
            try { 
            System.Data.SqlClient.SqlCommand oComm
                   = new System.Data.SqlClient.SqlCommand();
            oComm.CommandText = "SELECT DESCRIPTION FROM beneficiary_subType_master WHERE BENEFICIARY_SUBTYPE_CODE ='" + subtypecode+ "' and  BENEFICIARY_TYPE_CODE='"+typecode+"'";

            oComm.Connection = this.mConnNSDL;
            return oComm.ExecuteScalar().ToString();
            }
            catch(Exception ex)
            {
                return "";
            }


        }

        public System.Data.DataView GetAccountSubtype()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "select CAST(BENEFICIARY_SUBTYPE_CODE as varchar(5)) as BENEFICIARY_SUBTYPE_CODE,DESCRIPTION , BENEFICIARY_TYPE_CODE from beneficiary_subType_master";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow Row = acTbl.NewRow();
                Row["BENEFICIARY_SUBTYPE_CODE"] = "";
                Row["DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(Row, 0);
                acTbl.AcceptChanges();
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        public System.Data.DataView GetCountryMaster()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT CAST(COUNTRY_CODE AS VARCHAR(5)) COUNTRY_CODE,COUNTRY_NAME FROM DPM_COUNTRY_MASTER ORDER BY COUNTRY_NAME";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow Row = acTbl.NewRow();
                Row["COUNTRY_CODE"] = "";
                Row["COUNTRY_NAME"] = "Select";
                acTbl.Rows.InsertAt(Row, 0);
                acTbl.AcceptChanges();
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetAadharNonUpdateReasonCode()
        {
            System.Data.DataTable HolderReasonCode = new System.Data.DataTable();
            try
            {
                string query = "select * from AADHAAR_REASON_MASTER order by REASON_CODE";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(HolderReasonCode);
                DataRow Row = HolderReasonCode.NewRow();
                System.Data.DataView relations = new System.Data.DataView(HolderReasonCode);
                return (relations);
            }
            catch (Exception ex)
            {
                return (null);
            }
        }
        //byp
        public System.Data.DataView GetPANFlag()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "select PAN_CODE,DESCRIPTION from PAN_FLAG_MASTER";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["PAN_CODE"] = "";
                dr["DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetPANFlagFin()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "select PAN_CODE,DESCRIPTION from PAN_FLAG_MASTER";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["PAN_CODE"] = "0";
                dr["DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        public System.Data.DataView GetGrossIncome1()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "Select FIN_CODE,FIN_DESCRIPTION from FIN_INCOME_MASTER WHERE FIN_TYPE ='N' ";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["FIN_CODE"] = "0";
                dr["FIN_DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        public System.Data.DataView GetGrossIncome()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "Select FIN_CODE,FIN_DESCRIPTION from FIN_INCOME_MASTER where FIN_TYPE ='I'";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["FIN_CODE"] = "0";
                dr["FIN_DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }




        public System.Data.DataView GetMobileEmailRelationShipMaster()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT RELATIVE_CODE , RELATIVE_DESCRIPTION FROM HOLDER_RELATIVE_MASTER WHERE CATEGORY='00' ORDER BY RELATIVE_CODE";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["RELATIVE_CODE"] = "-";
                dr["RELATIVE_DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }
        public System.Data.DataView GetMobileEmailCorpRelationShipMaster()
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = "SELECT RELATIVE_CODE , RELATIVE_DESCRIPTION FROM HOLDER_RELATIVE_MASTER WHERE CATEGORY='02' ORDER BY RELATIVE_CODE";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["RELATIVE_CODE"] = "-";
                dr["RELATIVE_DESCRIPTION"] = "Select";
                acTbl.Rows.InsertAt(dr, 0);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetMobileEmailRelationShipMasterForClientModification(string ClientId)
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string query = " SELECT RELATIVE_CODE , RELATIVE_DESCRIPTION  " +
                    " FROM HOLDER_RELATIVE_MASTER H " +
                    " WHERE CATEGORY in  " +
                    " (select case when ACCT_TYPE = '00' then '00' else '02' end ACCT_TYPE " +
                    " from bo_client_master a join beneficiary_type_master c " +
                    " on a.BENEFICIARY_TYPE_CODE = C.BENEFICIARY_TYPE_CODE " +
                    " where client_id = '" + ClientId + "') " +
                    " ORDER BY RELATIVE_CODE ";
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(query, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                DataRow dr = acTbl.NewRow();
                dr["RELATIVE_CODE"] = "-";
                dr["RELATIVE_DESCRIPTION"] = "Select";
                acTbl.Rows.Add(dr);
                System.Data.DataView relations = new System.Data.DataView(acTbl);
                return (relations);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        ////		public  System.Collections.ArrayList GetBankAccountTypes()
        ////		{						
        ////			System.Data.SqlClient.SqlDataReader oReader = null ;				
        ////			System.Collections.ArrayList  BankAccountTypes =
        ////				new System.Collections.ArrayList();  	
        ////			System.Collections.ArrayList row        = 
        ////				new System.Collections.ArrayList();   
        ////			try
        ////			{						
        ////				SqlCommand oComm = new SqlCommand();     							 	
        ////				oComm.Connection = this.mConn  ;		
        ////				oComm.CommandText = "SELECT * FROM BENEFICIARY_TYPE_MASTER";				
        ////				oReader   = oComm.ExecuteReader();	 						
        ////				while (oReader.Read())
        ////				{					
        ////					row.Add(oReader["TYPE_CODE"].ToString() ) ;
        ////					row.Add(oReader["DESCRIPTION"].ToString() ) ;										
        ////				}				
        ////				BankAccountTypes.Add(row) ;
        ////				oReader.Close ();
        ////				return(BankAccountTypes);		
        ////			}
        ////			catch (Exception ex)
        ////			{
        ////				this.mLastError = ex.Message + ":"+this.mConn.ConnectionString   ; 						
        ////				return(null);
        ////			}
        ////			
        ////		
        ////		}
        ////		
        ////		public  System.Data.DataView  GetBeneficiaryAccountTypesDataView()
        ////		{						
        ////			System.Data.DataTable  acTbl  =
        ////				new System.Data.DataTable (); 			
        ////			try
        ////			{	
        ////				System.Data.SqlClient.SqlDataAdapter oDataAdap =
        ////					new System.Data.SqlClient.SqlDataAdapter("SELECT * "+
        ////					" FROM BENEFICIARY_TYPE_MASTER",this.mConn );  
        ////				oDataAdap.Fill(acTbl);	
        ////				System.Data.DataView roles = new System.Data.DataView(acTbl)  ; 						
        ////				return(roles);			
        ////			}
        ////			catch (Exception ex)
        ////			{
        ////				this.mLastError = ex.Message ; 										
        ////				return(null);
        ////			}
        ////		}


        public string getAcctIdFromClientId(int ClientId)
        {
            string AcctId;
            try
            {
                System.Data.SqlClient.SqlCommand oComm
                    = new System.Data.SqlClient.SqlCommand();
                oComm.CommandText = "SELECT ACCT_ID FROM BO_CLIENT_MASTER WHERE CLIENT_ID = "
                    + ClientId;
                oComm.CommandType = CommandType.Text;
                oComm.Connection = this.mConnNSDL;
                AcctId = oComm.ExecuteScalar().ToString();
                return (AcctId);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return ("");

            }
        }

        public string GetClientName(int ClientId)
        {
            string sClientName = "";
            try
            {
                System.Data.SqlClient.SqlCommand oComm
                    = new System.Data.SqlClient.SqlCommand();
                oComm.CommandText = "SELECT ISNULL(RTRIM(LTRIM(FIRST_HOLDER_NAME)),'') CLIENT_NAME FROM BO_CLIENT_MASTER WHERE CLIENT_ID = "
                    + ClientId;
                oComm.CommandType = CommandType.Text;
                oComm.Connection = this.mConnNSDL;
                sClientName = oComm.ExecuteScalar().ToString();
                return (sClientName);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return ("");
            }
        }

        public bool isMappedPOAForClient(string sClientId)
        {
            //			NameValueCollection MappedClientPOAID = new NameValueCollection();						
            DataSet MappedClientPOAID = new DataSet();
            //			System.Data.SqlClient.SqlDataReader oReader = null ;
            SqlCommand oComm = new SqlCommand();
            try
            {

                oComm.Connection = this.mConnNSDL;

                oComm.CommandText = "SELECT  COUNT(1) 'CNT' "
                    + "	FROM NSDL_POA_CLIENT_MAPPING PCM JOIN NSDL_POA_MASTER PM ON PCM.POA_ID = PM.POA_ID "
                    + "	WHERE PM.POA_STATUS = 1 AND PCM.MAPPING_STATUS = 'A' AND PCM.CLIENT_ID = " + sClientId + " ";

                int RecCount = Int32.Parse(oComm.ExecuteScalar().ToString());
                if (RecCount > 0)
                    return true;
                else
                    return false;

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + " " + oComm.CommandText;
                return false;
            }
        }

        public bool isMappedSignatoriesForClient(string sClientId)
        {
            //NameValueCollection MappedClientPOAID = new NameValueCollection();						
            DataSet MappedClientPOAID = new DataSet();
            //System.Data.SqlClient.SqlDataReader oReader = null ;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;


                oComm.CommandText = " SELECT COUNT(1) 'CNT' "
                    + " FROM CORPORATE_SIGNATORY_CLIENT_MAPPING PCM JOIN CORPORATE_SIGNATORY_MASTER PM "
                    + " ON PCM.CORP_SIGNATORY_ID = PM.CORP_SIGNATORY_ID "
                    + " WHERE PM.CORP_SIGNATORY_STATUS = 1 AND PCM.MAPPING_STATUS = 'A' AND PCM.CLIENT_ID = " + sClientId;

                int RecCount = Int32.Parse(oComm.ExecuteScalar().ToString());
                if (RecCount > 0)
                    return true;
                else
                    return false;

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }
        }

        public DataSet GetMappedPOAForClient(string sClientId)
        {
            //			NameValueCollection MappedClientPOAID = new NameValueCollection();						
            DataSet MappedClientPOAID = new DataSet();
            //			System.Data.SqlClient.SqlDataReader oReader = null ;
            SqlCommand oComm = new SqlCommand();
            try
            {

                oComm.Connection = this.mConnNSDL;

                oComm.CommandText = "SELECT  PCM.POA_ID, CASE WHEN PCM.HOLDER_INDICATOR =1  THEN '1st'WHEN PCM.HOLDER_INDICATOR =2  THEN '2nd'ELSE '3rd'END + '-HLDR[' + "
                    + " CAST(PCM.POA_ID AS VARCHAR) + '-' + rtrim(ltrim(PM.POA_NAME)) + '(' + case PCM.POA_TYPE when 'C' then 'Corp' else 'Ind' end + ')]' 'POA' "
                    + " ,MIN_NO_OF_SIGNATORY,TOTAL_NO_OF_SIGNATORY,MODE_OF_OPERATION,PM.REMARKS "
                    + "	FROM NSDL_POA_CLIENT_MAPPING PCM JOIN NSDL_POA_MASTER PM ON PCM.POA_ID = PM.POA_ID "
                    + "	WHERE PM.POA_STATUS = 1 AND PCM.MAPPING_STATUS = 'A' AND PCM.CLIENT_ID = " + sClientId + " ORDER BY PCM.HOLDER_INDICATOR DESC ";

                //				oReader   = oComm.ExecuteReader();
                //				while (oReader.Read())
                //				{						
                //					string sPOADtls = oReader["POA"].ToString();
                //					MappedClientPOAID.Add(sPOADtls,oReader["POA_ID"].ToString()) ; 					 
                //				}						
                //				oReader.Close ();

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oComm);
                oDbAdptr.Fill(MappedClientPOAID, "SignPOA");
                return (MappedClientPOAID);

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + " " + oComm.CommandText;
                return (null);
            }
        }

        public bool ValidatePOASignatoryUploads(string csvUploadTypes, ref string sRetMessage)
        {
            SqlCommand sqlcomm = new SqlCommand();
            try
            {

                sqlcomm.CommandText = "PRC_CHK_POASIGNATORYUPLOAD";
                sqlcomm.CommandType = CommandType.StoredProcedure;
                sqlcomm.Connection = this.mConnNSDL;

                SqlParameter oParam;

                oParam = new SqlParameter();
                oParam.ParameterName = "@csvUploadTypes";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 50;
                oParam.Value = csvUploadTypes;
                sqlcomm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@ChkType";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 6;
                oParam.Value = "HEADER";
                sqlcomm.Parameters.Add(oParam);


                oParam = new SqlParameter();
                oParam.ParameterName = "@RetMsg";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 1000;
                oParam.Direction = ParameterDirection.Output;
                sqlcomm.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@RetVal";
                oParam.SqlDbType = SqlDbType.VarChar;
                oParam.Size = 5;
                oParam.Direction = ParameterDirection.Output;
                sqlcomm.Parameters.Add(oParam);

                sqlcomm.ExecuteScalar();
                //SqlDataAdapter adap = new SqlDataAdapter(sqlcomm);
                //dsWarnings = new DataSet();
                //adap.Fill(dsWarnings);

                sRetMessage = sqlcomm.Parameters["@RetMsg"].Value.ToString();

                if (sqlcomm.Parameters["@RetVal"].Value.ToString().ToUpper() == "TRUE")
                    return true;
                else
                    return false;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + " " + sqlcomm.CommandText;
                return false;
            }
        }

        public DataSet GetMappedSignatoriesForClient(string sClientId)
        {
            //NameValueCollection MappedClientPOAID = new NameValueCollection();						
            DataSet MappedClientPOAID = new DataSet();
            //System.Data.SqlClient.SqlDataReader oReader = null ;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;


                oComm.CommandText = " SELECT  PCM.CORP_SIGNATORY_ID, "
                    + " CASE "
                    + " WHEN PCM.HOLDER_INDICATOR =1  THEN '1st' "
                    + " WHEN PCM.HOLDER_INDICATOR =2  THEN '2nd' "
                    + " ELSE '3rd'END + '-HLDR [' + CAST(PCM.CORP_SIGNATORY_ID AS VARCHAR) + '-' "
                    + " + rtrim(ltrim(PM.CORP_SIGNATORY_NAME)) +']' 'CORP_SIGNATORY' "
                    + " ,MIN_NO_OF_SIGNATORY,TOTAL_NO_OF_SIGNATORY,MODE_OF_OPEARTION,PM.REMARK  "
                    + " FROM CORPORATE_SIGNATORY_CLIENT_MAPPING PCM JOIN CORPORATE_SIGNATORY_MASTER PM "
                    + " ON PCM.CORP_SIGNATORY_ID = PM.CORP_SIGNATORY_ID "
                    + " WHERE PM.CORP_SIGNATORY_STATUS = 1 AND PCM.MAPPING_STATUS = 'A' AND PCM.CLIENT_ID = " + sClientId
                    + " ORDER BY PCM.HOLDER_INDICATOR DESC ";


                //				oReader   = oComm.ExecuteReader();
                //				while (oReader.Read())
                //				{						
                //					string sPOADtls = oReader["CORP_SIGNATORY"].ToString();
                //					MappedClientPOAID.Add(sPOADtls,oReader["CORP_SIGNATORY_ID"].ToString()) ; 					 
                //				}						
                //				oReader.Close ();
                SqlDataAdapter da = new SqlDataAdapter(oComm);
                da.Fill(MappedClientPOAID, "SignPOA");

                return (MappedClientPOAID);

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        public NameValueCollection GetMappedSignatories(string sPOAId)
        {
            NameValueCollection MappedSignatories = new NameValueCollection();
            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;

                oComm.CommandText = "select AUTHORIZED_SIGNATORY_ID,AUTH_SIGNATORY_NAME,CORP_POA_ID "
                    + " FROM NSDL_POA_GROUP_MAP_MASTER G JOIN CORP_POA_AUTH_SIGNATORY_MASTER A on G.AUTHORIZED_SIGNATORY_ID = A.AUTH_SIGNATORY_ID "
                    + " join POA_STATUS_MASTER S ON S.POA_TYPE='A' AND A.AUTH_SIGNATORY_STATUS=S.STATUS_CODE "
                    + " WHERE G.CORP_POA_ID=  " + sPOAId + " ORDER BY AUTHORIZED_SIGNATORY_ID ";

                oReader = oComm.ExecuteReader();
                while (oReader.Read())
                {
                    string sPOADtls = oReader["AUTHORIZED_SIGNATORY_ID"].ToString() + "-" + oReader["AUTH_SIGNATORY_NAME"].ToString();
                    MappedSignatories.Add(sPOADtls, oReader["AUTHORIZED_SIGNATORY_ID"].ToString());
                }
                oReader.Close();
                return (MappedSignatories);

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        public NameValueCollection GetMappedSignatoryMembers(string sPOAId)
        {
            NameValueCollection MappedSignatories = new NameValueCollection();
            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;

                oComm.CommandText = "select  SMD.AUTH_SIGNATORY_ID, SMD.AUTH_SIGNATORY_NAME,CSM.CORP_SIGNATORY_ID "
                    + " from CORPORATE_SIGNATORY_MASTER CSM  "
                    + " join CORPORATE_SIGNATORY_GROUP_MAP_MASTER MAP on CSM.CORP_SIGNATORY_ID = MAP.CORP_SIGNATORY_ID "
                    + " join SIGNATORY_MEMBER_MASTER SMD on MAP.AUTH_SIGNATORY_ID = SMD.AUTH_SIGNATORY_ID "
                    + " where CSM.CORP_SIGNATORY_ID = " + sPOAId + " and MAP.MAPPING_STATUS = 'A' order by SMD.AUTH_SIGNATORY_ID ";

                oReader = oComm.ExecuteReader();
                while (oReader.Read())
                {
                    string sPOADtls = oReader["AUTH_SIGNATORY_ID"].ToString() + "-" + oReader["AUTH_SIGNATORY_NAME"].ToString();
                    MappedSignatories.Add(sPOADtls, oReader["AUTH_SIGNATORY_ID"].ToString());
                }
                oReader.Close();
                return (MappedSignatories);

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }


        public string GetBeneficiaryAccountTypesDetailsXML(string AccntType)
        {
            System.Data.DataSet oDSBATypes = new System.Data.DataSet();
            try
            {
                string headerQuery;
                string detailsQuery;
                headerQuery = "select * from beneficiary_type_master where acct_type like '" + AccntType.Trim() + "'";
                detailsQuery = "select * from beneficiary_subType_master where  beneficiary_type_code in "
                    + "(select beneficiary_type_code from beneficiary_type_master where acct_type like '" + AccntType.Trim() + "')";
                System.Data.SqlClient.SqlDataAdapter oDABATypes =
                    new System.Data.SqlClient.SqlDataAdapter(headerQuery + ";" + detailsQuery, this.mConn);
                oDABATypes.Fill(oDSBATypes);
                oDSBATypes.Tables[0].TableName = "beneficiary_type_master";
                oDSBATypes.Tables[1].TableName = "beneficiary_subType_master";
                System.Data.DataRelation dr = new System.Data.DataRelation("FK",
                    oDSBATypes.Tables[0].Columns["beneficiary_type_CODE"],
                    oDSBATypes.Tables[1].Columns["beneficiary_type_CODE"],
                    true);
                dr.Nested = true;
                oDSBATypes.Relations.Add(dr);
                return (oDSBATypes.GetXml());
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }

        }

        public string GetBeneficiaryAccountTypesDetailsXML_modify(string AccntType)
        {
            System.Data.DataSet oDSBATypes = new System.Data.DataSet();
            try
            {
                string headerQuery;
                string detailsQuery;
                headerQuery = "select * from beneficiary_type_master where BENEFICIARY_TYPE_CODE in(1,4) and acct_type like '" + AccntType.Trim() + "'"  ;
                detailsQuery = "select * from beneficiary_subType_master where  beneficiary_type_code in "
                    + "(select beneficiary_type_code from beneficiary_type_master where BENEFICIARY_TYPE_CODE in(1,4) and acct_type like '" + AccntType.Trim() + "')";
                System.Data.SqlClient.SqlDataAdapter oDABATypes =
                    new System.Data.SqlClient.SqlDataAdapter(headerQuery + ";" + detailsQuery, this.mConn);
                oDABATypes.Fill(oDSBATypes);
                oDSBATypes.Tables[0].TableName = "beneficiary_type_master";
                oDSBATypes.Tables[1].TableName = "beneficiary_subType_master";
                System.Data.DataRelation dr = new System.Data.DataRelation("FK",
                    oDSBATypes.Tables[0].Columns["beneficiary_type_CODE"],
                    oDSBATypes.Tables[1].Columns["beneficiary_type_CODE"],
                    true);
                dr.Nested = true;
                oDSBATypes.Relations.Add(dr);
                return (oDSBATypes.GetXml());
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }

        }
        public string GetBeneficiaryAccountTypesDetailsXML()
        {
            System.Data.DataSet oDSBATypes = new System.Data.DataSet();
            try
            {
                string headerQuery;
                string detailsQuery;
                headerQuery = "select -1 BENEFICIARY_TYPE_CODE,'--All--' 'DESCRIPTION', '00' ACCT_TYPE " +
                            " from beneficiary_type_master " +
                            " union select * from beneficiary_type_master  " +
                            " order by BENEFICIARY_TYPE_CODE ";
                detailsQuery = " select -1 BENEFICIARY_TYPE_CODE,-1 BENEFICIARY_SUBTYPE_CODE,'--All--' 'DESCRIPTION' " +
                                " from beneficiary_subType_master " +
                                " union  select * from beneficiary_subType_master " +
                                " union select BENEFICIARY_TYPE_CODE,-1 BENEFICIARY_SUBTYPE_CODE,'--All--' 'DESCRIPTION'  " +
                                " from beneficiary_type_master  " +
                                " order by BENEFICIARY_TYPE_CODE, [DESCRIPTION]  ";
                System.Data.SqlClient.SqlDataAdapter oDABATypes =
                    new System.Data.SqlClient.SqlDataAdapter(headerQuery + ";" + detailsQuery, this.mConn);
                oDABATypes.Fill(oDSBATypes);
                oDSBATypes.Tables[0].TableName = "beneficiary_type_master";
                oDSBATypes.Tables[1].TableName = "beneficiary_subType_master";
                System.Data.DataRelation dr = new System.Data.DataRelation("FK",
                    oDSBATypes.Tables[0].Columns["beneficiary_type_CODE"],
                    oDSBATypes.Tables[1].Columns["beneficiary_type_CODE"],
                    true);
                dr.Nested = true;
                oDSBATypes.Relations.Add(dr);
                return (oDSBATypes.GetXml());
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                Trace.Write(ex.StackTrace);
                return (null);
            }

        }
        ////		
        ////		public  System.Data.DataView  GetBankAccountSubTypesDataView()
        ////		{						
        ////			System.Data.DataTable  acTbl  =
        ////				new System.Data.DataTable (); 			
        ////			try
        ////			{	
        ////				System.Data.SqlClient.SqlDataAdapter oDataAdap =
        ////					new System.Data.SqlClient.SqlDataAdapter("SELECT * "+
        ////					" FROM BANK_ACCT_TYPE_MASTER ",this.mConn );  
        ////				oDataAdap.Fill(acTbl);	
        ////				System.Data.DataView roles = new System.Data.DataView(acTbl)  ; 						
        ////				return(roles);			
        ////			}
        ////			catch (Exception ex)
        ////			{
        ////				this.mLastError = ex.Message ; 										
        ////				return(null);
        ////			}
        ////		}

        ////		public  System.Data.DataView  GetBankAccountSubTypesDataView(string AccountCode)
        ////		{						
        ////			System.Data.DataTable  acTbl  =
        ////				new System.Data.DataTable (); 			
        ////			try
        ////			{	
        ////				System.Data.SqlClient.SqlDataAdapter oDataAdap =
        ////					new System.Data.SqlClient.SqlDataAdapter("SELECT * "+
        ////					" FROM BANK_ACCT_TYPE_MASTER ",this.mConn );  
        ////				oDataAdap.Fill(acTbl);	
        ////				System.Data.DataView roles = new System.Data.DataView(acTbl)  ; 						
        ////				return(roles);			
        ////			}
        ////			catch (Exception ex)
        ////			{
        ////				this.mLastError = ex.Message ; 										
        ////				return(null);
        ////			}
        ////		}	

        public System.Data.DataView GetRejectionReasons()
        {
            System.Data.DataTable Tbl =
                new System.Data.DataTable();
            try
            {
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter("SELECT REASON_CODE,DESCRIPTION FROM ACCTS_REJ_REASONS"
                    , this.mConnNSDL);
                oDataAdap.Fill(Tbl);
                System.Data.DataView reasons = new System.Data.DataView(Tbl);
                return (reasons);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public System.Data.DataView GetRequiredDocuments(string AccountCode)
        {
            return GetRequiredDocuments(AccountCode, null, null);
        }

        public System.Data.DataView GetRequiredDocuments(string AccountCode, string AcctType, string AcctSubType)
        {
            System.Data.DataTable acTbl =
                new System.Data.DataTable();
            try
            {
                string strCmd = "SELECT * FROM ACCTOPENDOCS_MASTER "
                    + " WHERE ACCOUNT_TYPE =  '" + AccountCode + "'";
                if (AcctType != null && AcctSubType != null)
                {
                    strCmd += " and BENF_ACCT_TYPE = " + AcctType + " and BENF_ACCT_SUBTYPE = " + AcctSubType + " ";
                }
                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(strCmd, this.mConnNSDL);
                oDataAdap.Fill(acTbl);
                System.Data.DataView documents = new System.Data.DataView(acTbl);
                return (documents);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        public ArrayList GetRcvdDocuments(string sAcctId, string AccountCode, string AcctType, string AcctSubType)
        {
            try
            {
                int iDocsRcvd = 0;
                Object oDocsRcvd;
                string strCmd = "SELECT DOC_RCVD FROM BO_CLIENT_MASTER "
                    + " WHERE ACCT_ID =  '" + sAcctId + "'";
                SqlCommand oSqlCmd = new SqlCommand(strCmd, this.mConnNSDL);
                oDocsRcvd = oSqlCmd.ExecuteScalar();

                iDocsRcvd = Int32.Parse(oDocsRcvd.ToString());

                return DocsIntToArrayList(iDocsRcvd, AccountCode, AcctType, AcctSubType);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (null);
            }
        }

        private ArrayList DocsIntToArrayList(int docsRevieved, string AccountCode, string AcctType, string AcctSubType)
        {
            SqlCommand oCommand = new SqlCommand();
            ArrayList SelectedDocuments = new ArrayList();
            SqlDataReader oReader = null;
            string strAllDocuments = "";
            int currentDocCode = 0;

            if (AccountCode == "00")
                strAllDocuments = "SELECT DOC_CODE,DOC_DESCRIPTION FROM  ACCTOPENDOCS_MASTER WHERE ACCOUNT_TYPE LIKE '"
                    + AccountManager.ACCOUNT_TYPE_INDIVIDUAL + "'";
            else if (AccountCode == "01")
                strAllDocuments = "SELECT DOC_CODE,DOC_DESCRIPTION FROM  ACCTOPENDOCS_MASTER WHERE ACCOUNT_TYPE LIKE '"
                    + AccountManager.ACCOUNT_TYPE_CLEARING_MEMBER + "'";
            else
                strAllDocuments = "SELECT DOC_CODE,DOC_DESCRIPTION FROM  ACCTOPENDOCS_MASTER WHERE ACCOUNT_TYPE LIKE '"
                    + AccountManager.ACCOUNT_TYPE_CORPORATE + "'";

            oCommand.CommandText = strAllDocuments;
            oCommand.Connection = this.mConnNSDL;
            oReader = oCommand.ExecuteReader();
            while (oReader.Read())
            {
                currentDocCode = System.Int32.Parse(oReader["DOC_CODE"].ToString());
                if ((docsRevieved & currentDocCode) != 0)/*CHECK IF DOC IS SELECTED ONE */
                {
                    SelectedDocuments.Add(currentDocCode.ToString());
                }
            }
            oReader.Close();
            return (SelectedDocuments);

        }

        public NameValueCollection GetBankAccntTypes()
        {
            NameValueCollection BankAccntTypes = new NameValueCollection();
            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                // oComm.CommandText = "SELECT  '' AS ACCT_TYPE,'Select' AS DESCRIPTION,''AS CODE UNION select CAST(ACCT_TYPE AS VARCHAR),DESCRIPTION,CODE from bank_acct_type_master ORDER by ACCT_TYPE desc";				
                /*Changed For Client Modidfication default selection toSELECT*/
                oComm.CommandText = "select * from bank_acct_type_master ORDER BY  ACCT_TYPE DESC";
                oReader = oComm.ExecuteReader();
                while (oReader.Read())
                {
                    BankAccntTypes.Add(oReader["DESCRIPTION"].ToString(), oReader["ACCT_TYPE"].ToString());
                }
                oReader.Close();
                return (BankAccntTypes);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ":" + this.mConn.ConnectionString;
                return (null);
            }



        }
        public string GetBeneficiaryAccntType(string acctId)
        {
            string AccntType;
            try
            {
                System.Data.SqlClient.SqlCommand oComm
                    = new System.Data.SqlClient.SqlCommand();
                oComm.CommandText = "SELECT ACCT_TYPE FROM BENEFICIARY_TYPE_MASTER WHERE BENEFICIARY_TYPE_CODE = (SELECT BENEFICIARY_TYPE_CODE FROM BO_CLIENT_MASTER WHERE ACCT_ID = '"
                    + acctId + "' )";
                oComm.CommandType = CommandType.Text;
                oComm.Connection = this.mConnNSDL;
                AccntType = oComm.ExecuteScalar().ToString();
                return (AccntType);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return ("");

            }

        }
        public string GetBeneficiaryAccntTypeForTmpClient(string acctId)
        {
            string AccntType;
            try
            {
                System.Data.SqlClient.SqlCommand oComm
                    = new System.Data.SqlClient.SqlCommand();
                oComm.CommandText = "SELECT ACCT_TYPE FROM BENEFICIARY_TYPE_MASTER WHERE BENEFICIARY_TYPE_CODE = (SELECT BENEFICIARY_TYPE_CODE FROM TMP_BO_CLIENT_MASTER WHERE ACCT_ID = '"
                    + acctId + "' )";
                oComm.CommandType = CommandType.Text;
                oComm.Connection = this.mConnNSDL;
                AccntType = oComm.ExecuteScalar().ToString();
                return (AccntType);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return ("");

            }

        }
        public NameValueCollection GetOccupations()
        {
            NameValueCollection OccupationTypes = new NameValueCollection();
            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                oComm.CommandText = "select * from occupation_master ";
                oReader = oComm.ExecuteReader();
                while (oReader.Read())
                {
                    OccupationTypes.Add(oReader["DESCRIPTION"].ToString(), oReader["OCCUPATION_CODE"].ToString());
                }
                oReader.Close();
                return (OccupationTypes);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ":" + this.mConn.ConnectionString;
                return (null);
            }

        }

        public bool RemoveClientsFromGroup(System.Collections.ArrayList ClientList)
        {
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                this.oTrans = this.mConnNSDL.BeginTransaction();
                oComm.Transaction = this.oTrans;
                foreach (string client in ClientList)
                {
                    oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP] = NULL WHERE ACCT_ID = '" + client + "'";
                    oComm.ExecuteNonQuery();
                }
                this.oTrans.Commit();
                return (true);
            }
            catch (Exception ex)
            {
                this.oTrans.Rollback();
                this.mLastError = ex.Message;
                return (false);
            }
        }

        public bool ChageGroupHeads(int GroupId, string accountId)
        {
            try
            {
                if (accountId.Trim() == "")
                    throw (new Exception("No Client Account Id"));
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                oComm.Transaction = this.oTrans;
                oComm.CommandText = "UPDATE ACCTS_GROUPS SET GROUP_HEAD = '" + accountId + "' where GROUP_ID = " + GroupId;
                oComm.ExecuteNonQuery();
                return (true);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (false);
            }
        }

        public bool AddClientsToGroup(int GroupId, System.Collections.ArrayList ClientList)
        {
            DataSet ds = new DataSet();
            DataSet dsExempt = new DataSet();
            try
            {
                string sClientList = "", sql = "", sqlExempt;
                foreach (string client in ClientList)
                    sClientList += "'" + client + "',";
                sClientList = sClientList.Remove(sClientList.Length - 1, 1);
                sql = "SELECT GROUP_HEAD FROM ACCTS_GROUPS WHERE GROUP_HEAD IN (" + sClientList + ")";
                SqlDataAdapter da = new SqlDataAdapter(sql, mConnNSDL);
                da.Fill(ds, "Group");

                sqlExempt = "SELECT B.CLIENT_ID FROM (SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE ACCT_ID IN(" + sClientList + ")) A LEFT JOIN EXEMPTED_CLIENTS B ON A.CLIENT_ID = B.CLIENT_ID WHERE B.CLIENT_ID IS NOT NULL";
                SqlDataAdapter daExempt = new SqlDataAdapter(sqlExempt, mConnNSDL);
                daExempt.Fill(dsExempt, "ExemptedClients");


                if (ds.Tables[0].Rows.Count != 0)
                {
                    /*foreach (DataRow oRow in ds.Tables[0].Rows)
					{
						mLastError += oRow["GROUP_HEAD"].ToString()+"/";
					}
					mLastError = mLastError.Remove(mLastError.Length - 1,1);*/
                    mLastError += "Client(s) are Present in Other Group as Group Head";
                    return (false);
                }
                else if (dsExempt.Tables[0].Rows.Count != 0)
                {
                    foreach (DataRow oRowExempt in dsExempt.Tables[0].Rows)
                    {
                        mLastError += oRowExempt["CLIENT_ID"].ToString() + "/";
                    }
                    mLastError = mLastError.Remove(mLastError.Length - 1, 1);
                    mLastError += " Client(s) are Exempted";
                    return (false);

                }

                else
                {
                    SqlCommand oComm = new SqlCommand();
                    oComm.Connection = this.mConnNSDL;
                    oComm.CommandText = "UPDATE BO_CLIENT_MASTER SET [GROUP] = " + GroupId + " WHERE ACCT_ID IN (" + sClientList + ")";
                    oComm.ExecuteNonQuery();
                    return (true);
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return (false);
            }
        }


        public NameValueCollection GetGroups()
        {
            NameValueCollection groups = new NameValueCollection();
            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConn;
                oComm.CommandText = "select * from accts_groups";
                oReader = oComm.ExecuteReader();
                while (oReader.Read())
                {

                    groups.Add(oReader["DESCRIPTION"].ToString(), oReader["GROUP_ID"].ToString());
                }
                oReader.Close();
                return (groups);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ":" + this.mConn.ConnectionString;
                return (null);
            }

        }

        public NameValueCollection GetFrequencies()
        {
            NameValueCollection oFrequencies = new NameValueCollection();
            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SqlCommand oComm = new SqlCommand();
                oComm.Connection = this.mConnNSDL;
                oComm.CommandText = "SELECT  FREQ_CODE ,DESCRIPTION FROM STATEMENT_FREQ_MASTER ORDER BY ORDER_NO DESC";
                oReader = oComm.ExecuteReader();
                while (oReader.Read())
                {
                    oFrequencies.Add(oReader["DESCRIPTION"].ToString(), oReader["FREQ_CODE"].ToString());
                }
                oReader.Close();
                return (oFrequencies);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ":" + this.mConn.ConnectionString;
                return (null);
            }


        }

        /// <summary>
        /// create individual account 
        /// </summary>
        /// <param name="Name">Name : Name of the first holder </param>
        /// <param name="shortName">Short name : Optional Referene for the account</param>
        /// <returns>String representing Account ID  </returns>
        public eDPBOS.NSDL.IndAccount createIndividualAccount(string Name, string shortName)
        {
            SqlCommand oCommand = new SqlCommand();
            try
            {
                string accntId;
                this.mLastError = this.mLastError + "1";
                oCommand.CommandText = "SELECT CONVERT(NUMERIC,VALUE) + 1 FROM KEY_VALUE where [KEY] = 'ACCT_ID'";
                oCommand.Connection = this.mConnNSDL;
                this.mLastError = this.mLastError + "2";
                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;
                this.mLastError = this.mLastError + "2a";
                accntId = oCommand.ExecuteScalar().ToString();
                this.mLastError = this.mLastError + "2b";

                oCommand.CommandText = "INSERT INTO TMP_BO_CLIENT_MASTER (ACCT_ID,FIRST_HOLDER_NAME,SHORT_NAME,STATUS_CODE,BENEFICIARY_CATEGORY_CODE)VALUES ('"
                    + accntId + "','" + Name + "','" + shortName + "'," + AccountManager.STATE_REGISTERED_AT_BO + "," + AccountManager.CATEGORYCODE_NONHOUSE_BENEFICIARY + " )";
                oCommand.ExecuteNonQuery();
                this.mLastError = this.mLastError + "3";
                oCommand.CommandText = "INSERT INTO TMP_BO_CLIENT_MASTER_OTHER_DETAILS (ACCT_ID) VALUES ('" + accntId + "')";
                this.mLastError = this.mLastError + oCommand.CommandText + "<br>";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS (ACCT_ID) VALUES ('" + accntId + "')";
                this.mLastError = this.mLastError + oCommand.CommandText + "<br>";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "UPDATE KEY_VALUE SET [VALUE] ='" + (System.Int32.Parse(accntId)) + "' WHERE [KEY] = 'ACCT_ID'";
                this.mLastError = this.mLastError + oCommand.CommandText + "<br>";
                oCommand.ExecuteNonQuery();
                this.mLastError = this.mLastError + "4";
                IndAccount oaccount = new IndAccount(accntId);
                this.mLastError = this.mLastError + "5";
                oaccount.dataConnectionNSDL = this.mConnNSDL;
                this.mLastError = this.mLastError + "6";
                oaccount.Transaction = this.oTrans;
                this.mLastError = this.mLastError + "7";
                oaccount.InitialiseNew();
                this.mLastError = this.mLastError + "8";
                return (oaccount);
            }
            catch (Exception ex)
            {
                this.mLastError = "Account creation failed " + ex.Message;
                return (null);
            }
        }
        public eDPBOS.NSDL.CorpAccount createCorpAccount(string Name, string shortName)
        {
            SqlCommand oCommand = new SqlCommand();
            try
            {
                string accntId;
                oCommand.CommandText = "SELECT CONVERT(NUMERIC,VALUE) + 1 FROM KEY_VALUE where [KEY] = 'ACCT_ID'";
                oCommand.Connection = this.mConnNSDL;
                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;
                accntId = oCommand.ExecuteScalar().ToString();

                oCommand.CommandText = "INSERT INTO  TMP_BO_CLIENT_MASTER (ACCT_ID,FIRST_HOLDER_NAME,SHORT_NAME,STATUS_CODE,LAST_MODIFIED_ON)VALUES ('"
                    + accntId + "','" + Name + "','" + shortName + "'," + AccountManager.STATE_REGISTERED_AT_BO + ",GETDATE())";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "INSERT INTO TMP_BO_CLIENT_MASTER_OTHER_DETAILS (ACCT_ID) VALUES ('" + accntId + "')";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS (ACCT_ID) VALUES ('" + accntId + "')";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "UPDATE KEY_VALUE SET [VALUE] ='" + (System.Int32.Parse(accntId)) + "' WHERE [KEY] = 'ACCT_ID'";
                oCommand.ExecuteNonQuery();
                CorpAccount oaccount = new CorpAccount(accntId);
                oaccount.dataConnectionNSDL = this.mConnNSDL;
                oaccount.Transaction = this.oTrans;
                oaccount.InitialiseNew();
                return (oaccount);
            }
            catch (Exception ex)
            {
                this.mLastError = "Account creation failed " + ex.Message;
                return (null);
            }
        }

        public eDPBOS.NSDL.CMAccount createCMAccount(string Name, string shortName)
        {
            SqlCommand oCommand = new SqlCommand();
            try
            {
                string accntId;
                oCommand.CommandText = "SELECT CONVERT(NUMERIC,VALUE) + 1 FROM KEY_VALUE where [KEY] = 'ACCT_ID'";
                oCommand.Connection = this.mConnNSDL;
                if (this.oTrans != null)
                    oCommand.Transaction = this.oTrans;

                accntId = oCommand.ExecuteScalar().ToString();

                oCommand.CommandText = "INSERT INTO TMP_BO_CLIENT_MASTER (ACCT_ID,FIRST_HOLDER_NAME,SHORT_NAME,STATUS_CODE,LAST_MODIFIED_ON)VALUES ('"
                    + accntId + "','" + Name + "','" + shortName + "'," + AccountManager.STATE_REGISTERED_AT_BO + ", GETDATE())";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "INSERT INTO TMP_BO_CLIENT_MASTER_OTHER_DETAILS (ACCT_ID) VALUES ('" + accntId + "')";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "INSERT INTO TMP_ACCT_CORRESPONDANCE_DETAILS (ACCT_ID) VALUES ('" + accntId + "')";
                oCommand.ExecuteNonQuery();
                oCommand.CommandText = "UPDATE KEY_VALUE SET [VALUE] ='" + (System.Int32.Parse(accntId)) + "' WHERE [KEY] = 'ACCT_ID'";
                oCommand.ExecuteNonQuery();
                CMAccount oaccount = new CMAccount(accntId);
                oaccount.dataConnectionNSDL = this.mConnNSDL;
                oaccount.Transaction = this.oTrans;
                oaccount.InitialiseNew();
                return (oaccount);
            }
            catch (Exception ex)
            {
                this.mLastError = "Account creation failed " + ex.Message;
                return (null);
            }
        }

        //GetClientAccountList  Method is to relocate to new component 		
        /// <summary>
        /// 
        /// </summary>
        /// <param name="clientName"></param>
        /// <param name="shortName"></param>
        /// <param name="branch"></param>
        /// <param name="clientId"></param>
        /// <param name="status"></param>
        /// <param name="fromDate"></param>
        /// <param name="toDate"></param>
        /// <param name="currentPage"></param>
        /// <param name="pageSize"></param>
        /// <param name="sessionUser"></param>
        /// <param name="totalRecs"></param>
        /// <returns></returns>
        public System.Data.DataView GetClientAccountList(
            string clientName, string shortName, string branch,
            string clientId, int status, System.DateTime fromDate,
            System.DateTime toDate, int currentPage,
            int pageSize, string sessionUser, ref int totalRecs)
        {

            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("getClientAccts", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);
                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@status"].Value = status;
                oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                oCmdClientAccounts.Parameters["@toDate"].Value = toDate;
                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                oDbAdptr.Fill(oDTClientAccounts);
                System.Data.DataView oDVClientAccounts = new DataView(oDTClientAccounts);
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDVClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = this.mLastError + ex.Message + query;
                return (null);
            }
        }
        public System.Data.DataSet DSGetGroupClientListByPage(int groupId, int currentPage, int pageSize,
            string sessionUser, ref int totalRecs)
        {
            System.Data.DataTable oDTGroupClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("getGroupClientsListByPage", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@groupId", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@groupId"].Value = groupId;
                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSGroupClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSGroupClientAccounts, "BO_CLIENT_MASTER");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSGroupClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="acct_id"></param>
        /// <returns></returns>
        public bool IsClientInTempTable(string acct_id)
        {
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandText = "SELECT * FROM TMP_BO_CLIENT_MASTER where acct_id='" + acct_id + "'";
                cmd.Connection = this.mConnNSDL;

                SqlDataAdapter dtApt = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);

                if (ds.Tables[0].Rows.Count == 0)
                    return false;
                else
                    return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return false;
            }
        }
        public bool IsPOAInTempTable(string acct_id)
        {
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.CommandText = "SELECT * FROM TMP_NSDL_POA_MASTER where POA_SIG_ACCT_ID='" + acct_id + "'";
                cmd.Connection = this.mConnNSDL;

                SqlDataAdapter dtApt = new SqlDataAdapter(cmd);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);

                if (ds.Tables[0].Rows.Count == 0)
                    return false;
                else
                    return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + ex.StackTrace;
                return false;
            }
        }
        /// <summary>
        /// 
        /// </summary>
        /// <param name="clientName"></param>
        /// <param name="shortName"></param>
        /// <param name="branch"></param>
        /// <param name="clientId"></param>
        /// <param name="status"></param>
        /// <param name="fromDate"></param>
        /// <param name="toDate"></param>
        /// <param name="currentPage"></param>
        /// <param name="pageSize"></param>
        /// <param name="sessionUser"></param>
        /// <param name="totalRecs"></param>
        /// <returns></returns>

        public System.Data.DataSet DSGetClientAccountList(
            string clientName, string shortName, string branch, string sLocId, string AccountId,
            string clientId, string status, string bstatus, System.DateTime fromDate,
            System.DateTime toDate, bool ind, bool corp, bool cm, string BankAcctNo, int AcctType, int AcctSubType, int currentPage, int pageSize,
            string sessionUser, string OP_ID, ref int totalRecs, int dummy, string PanNo, string DocumentStatus, string TradingID,
            string BSDAFlag, string RGESSFlag, string MobileNo, string EmailId, string ModifiedBy)


        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand();
                if (OP_ID == "RELEASE_ACCTS" || OP_ID == "CANCEL_ACCT" || OP_ID == "REJECT_ACCTS" || OP_ID == "RELEASE_PENDING_ACCTS" || OP_ID == "VIEW_NEW" || OP_ID == "37_NEW" || OP_ID == "UN_RELEASE")
                    oCmdClientAccounts.CommandText = "getClientNewAccts";
                else
                    oCmdClientAccounts.CommandText = "getClientAccts";

                oCmdClientAccounts.Connection = this.mConnNSDL;

                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;


                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/

                oCmdClientAccounts.CommandTimeout = 600;

                if (branch.Trim() == "") { branch = "%"; }
                if (clientName.Trim() == "") { clientName = "%"; }
                if (shortName.Trim() == "") { shortName = "%"; }
                if (clientId.Trim() == "") { clientId = "%"; }
                if (AccountId.Trim() == "") { AccountId = "%"; }
                if (TradingID.Trim() == "") { TradingID = "%"; }
                //////////////
                if (MobileNo.Trim() == "") { MobileNo = "%"; }
                if (EmailId.Trim() == "") { EmailId = "%"; }
                clientName = clientName.Replace("*", "%");
                shortName = shortName.Replace("*", "%");

                clientId = clientId.Replace("*", "%");
                AccountId = AccountId.Replace("*", "%");
                TradingID = TradingID.Replace("*", "%");


                clientName = clientName.Replace("?", "_");
                shortName = shortName.Replace("?", "_");
                clientId = clientId.Replace("?", "_");
                AccountId = AccountId.Replace("?", "_");
                TradingID = TradingID.Replace("?", "_");

                sLocId = sLocId.Replace("*", "%");
                sLocId = sLocId.Replace("?", "_");
                sLocId = sLocId.Replace("'", "");


                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 


                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@LocId", SqlDbType.VarChar, 50));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@benefstatus", SqlDbType.VarChar, 24));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                //added
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@BankAcctNo", SqlDbType.VarChar, 30));
                //end
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@Pan_No", SqlDbType.VarChar));

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@AcctType", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@AcctSubType", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@Document_Status", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@TradingID", SqlDbType.VarChar, 10));

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@BSDAFlag", SqlDbType.VarChar, 3));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@RGESSFlag", SqlDbType.VarChar, 3));
                /////////////////
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@Mobile_No ", SqlDbType.VarChar, 20));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@Email_Id", SqlDbType.VarChar, 50));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@Modified_BY", SqlDbType.VarChar, 20));

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;
                oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
                if (sLocId.Trim().Length != 0)
                    oCmdClientAccounts.Parameters["@LocId"].Value = sLocId;
                else
                    oCmdClientAccounts.Parameters["@LocId"].Value = System.DBNull.Value;

                if (bstatus.Equals("0"))
                    oCmdClientAccounts.Parameters["@benefstatus"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@benefstatus"].Value = bstatus.ToString();

                oCmdClientAccounts.Parameters["@status"].Value = status.ToString();
                oCmdClientAccounts.Parameters["@status"].Size = 8000;
                if (fromDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@fromDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@toDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@toDate"].Value = toDate;

                if (ind)
                    oCmdClientAccounts.Parameters["@ind"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmdClientAccounts.Parameters["@corp"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmdClientAccounts.Parameters["@cm"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@cm"].Value = 0;

                //Added
                oCmdClientAccounts.Parameters["@BankAcctNo"].Value = BankAcctNo;
                //End

                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;

                if (AcctType == -1)
                {
                    oCmdClientAccounts.Parameters["@AcctType"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmdClientAccounts.Parameters["@AcctType"].Value = AcctType;
                }

                if (AcctSubType == -1)
                {
                    oCmdClientAccounts.Parameters["@AcctSubType"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmdClientAccounts.Parameters["@AcctSubType"].Value = AcctSubType;
                }


                if (PanNo != "")
                    oCmdClientAccounts.Parameters["@Pan_No"].Value = PanNo;
                else
                    oCmdClientAccounts.Parameters["@Pan_No"].Value = System.DBNull.Value;
                //////////////
                if (MobileNo != "")
                    oCmdClientAccounts.Parameters["@Mobile_No "].Value = MobileNo;
                else
                    oCmdClientAccounts.Parameters["@Mobile_No "].Value = System.DBNull.Value;
                if (EmailId != "")
                    oCmdClientAccounts.Parameters["@Email_Id"].Value = EmailId;
                else
                    oCmdClientAccounts.Parameters["@Email_Id"].Value = System.DBNull.Value;

                if (ModifiedBy != "")
                    oCmdClientAccounts.Parameters["@Modified_BY"].Value = ModifiedBy;
                else
                    oCmdClientAccounts.Parameters["@Modified_BY"].Value = System.DBNull.Value;

                if (DocumentStatus == "ALL")
                    oCmdClientAccounts.Parameters["@Document_Status"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@Document_Status"].Value = DocumentStatus;

                oCmdClientAccounts.Parameters["@TradingID"].Value = TradingID;

                oCmdClientAccounts.Parameters["@BSDAFlag"].Value = BSDAFlag;
                oCmdClientAccounts.Parameters["@RGESSFlag"].Value = RGESSFlag;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_ACCTS");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }

        public System.Data.DataSet DSGetClientAccountList(
            string clientName, string shortName, string branch, string AccountId,
            string clientId, string status, System.DateTime fromDate,
            System.DateTime toDate, bool ind, bool corp, bool cm, int currentPage, int pageSize,
            string sessionUser, ref int totalRecs)

        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("getClientAccts", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;
                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/

                oCmdClientAccounts.CommandTimeout = 600;

                if (branch.Trim() == "") { branch = "%"; }
                if (clientName.Trim() == "") { clientName = "%"; }
                if (shortName.Trim() == "") { shortName = "%"; }
                if (clientId.Trim() == "") { clientId = "%"; }
                if (AccountId.Trim() == "") { AccountId = "%"; }

                clientName = clientName.Replace("*", "%");
                shortName = shortName.Replace("*", "%");
                clientId = clientId.Replace("*", "%");
                AccountId = AccountId.Replace("*", "%");


                clientName = clientName.Replace("?", "_");
                shortName = shortName.Replace("?", "_");
                clientId = clientId.Replace("?", "_");
                AccountId = AccountId.Replace("?", "_");

                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 


                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));

                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;
                oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
                oCmdClientAccounts.Parameters["@status"].Value = status.ToString();
                oCmdClientAccounts.Parameters["@status"].Size = 8000;
                if (fromDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@fromDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@toDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@toDate"].Value = toDate;

                if (ind)
                    oCmdClientAccounts.Parameters["@ind"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmdClientAccounts.Parameters["@corp"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmdClientAccounts.Parameters["@cm"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@cm"].Value = 0;

                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSClientAccounts = new DataSet();

                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_ACCTS");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }


        public System.Data.DataSet DSGetClientAccountList(
            string clientName, string shortName, string branch, string sLocId, string AccountId,
            string clientId, string status, string bstatus, System.DateTime fromDate,
            System.DateTime toDate, bool ind, bool corp, bool cm, string BankAcctNo, int currentPage, int pageSize,
            string sessionUser, ref int totalRecs)

        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("getClientAccts", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/

                oCmdClientAccounts.CommandTimeout = 600;

                if (branch.Trim() == "") { branch = "%"; }
                if (clientName.Trim() == "") { clientName = "%"; }
                if (shortName.Trim() == "") { shortName = "%"; }
                if (clientId.Trim() == "") { clientId = "%"; }
                if (AccountId.Trim() == "") { AccountId = "%"; }

                clientName = clientName.Replace("*", "%");
                shortName = shortName.Replace("*", "%");
                clientId = clientId.Replace("*", "%");
                AccountId = AccountId.Replace("*", "%");


                clientName = clientName.Replace("?", "_");
                shortName = shortName.Replace("?", "_");
                clientId = clientId.Replace("?", "_");
                AccountId = AccountId.Replace("?", "_");

                sLocId = sLocId.Replace("*", "%");
                sLocId = sLocId.Replace("?", "_");
                sLocId = sLocId.Replace("'", "");


                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 


                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@LocId", SqlDbType.VarChar, 50));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@benefstatus", SqlDbType.VarChar, 24));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                //added
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@BankAcctNo", SqlDbType.VarChar, 30));
                //end
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;
                oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
                if (sLocId.Trim().Length != 0)
                    oCmdClientAccounts.Parameters["@LocId"].Value = sLocId;
                else
                    oCmdClientAccounts.Parameters["@LocId"].Value = System.DBNull.Value;

                if (bstatus.Equals("0"))
                    oCmdClientAccounts.Parameters["@benefstatus"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@benefstatus"].Value = bstatus.ToString();

                oCmdClientAccounts.Parameters["@status"].Value = status.ToString();
                oCmdClientAccounts.Parameters["@status"].Size = 8000;
                if (fromDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@fromDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@toDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@toDate"].Value = toDate;

                if (ind)
                    oCmdClientAccounts.Parameters["@ind"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmdClientAccounts.Parameters["@corp"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmdClientAccounts.Parameters["@cm"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@cm"].Value = 0;

                //Added
                oCmdClientAccounts.Parameters["@BankAcctNo"].Value = BankAcctNo;
                //End

                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_ACCTS");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }

        /// <summary>
        /// Takes in account id and rejection reason code 
        /// rejects the client account  
        /// </summary>
        /// <param name="sAccountId"></param>
        /// <param name="RejectionReasons"></param>
        /// <param name="clientTimeStamp"></param>
        /// <returns></returns>
        public bool RejectClient(string sAccountId, string RejectionReasons, DateTime clientTimeStamp)
        {
            bool retVal = false;
            this.mLastError = "";
            AccountResponse response = new AccountResponse();
            try
            {
                SqlCommand oCmd = new SqlCommand("RejectAccount", this.mConnNSDL);
                oCmd.Connection = this.dataConnectionNSDL;
                if (this.Transaction != null)
                    oCmd.Transaction = this.Transaction;
                oCmd.CommandType = CommandType.StoredProcedure;
                oCmd.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmd.Parameters.Add(new SqlParameter("@rejectionReason", SqlDbType.VarChar));
                oCmd.Parameters.Add(new SqlParameter("@clientTimeStamp", SqlDbType.DateTime));
                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmd.Parameters.Add(outParameter);
                oCmd.Parameters["@clientId"].Value = sAccountId;
                oCmd.Parameters["@rejectionReason"].Value = RejectionReasons;
                oCmd.Parameters["@clientTimeStamp"].Value = clientTimeStamp;
                oCmd.ExecuteNonQuery();
                int ProcRetVal = System.Int32.Parse(oCmd.Parameters["@retValue"].Value.ToString());
                switch (ProcRetVal)
                {
                    case 0:
                        retVal = true;
                        break;
                    case 1:
                        this.mLastError = "Unspecified error 1";
                        break;
                    case 2:
                        this.mLastError = "Unspecified error 2";
                        break;
                    case 3:
                        this.mLastError = "Records updated by some other user";
                        break;
                    case 4:
                        this.mLastError = "Unspecified error 4"; ;
                        break;
                    case 9:
                        this.mLastError = "Unspecified error 9";
                        break;
                    default:
                        this.mLastError = "Unspecified error ";
                        break;
                }
            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                retVal = false;
            }
            return (retVal);
        }


        public bool CancelClient(string sAccountId, DateTime clientTimeStamp)
        {
            bool retVal = false;
            this.mLastError = "";
            AccountResponse response = new AccountResponse();
            try
            {
                SqlCommand oCmdRelease = new SqlCommand("CancelAccount", this.mConnNSDL);
                oCmdRelease.Connection = this.dataConnectionNSDL;
                if (this.Transaction != null)
                    oCmdRelease.Transaction = this.Transaction;
                oCmdRelease.CommandType = CommandType.StoredProcedure;
                oCmdRelease.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdRelease.Parameters.Add(new SqlParameter("@statusCode", SqlDbType.Int));
                oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp", SqlDbType.DateTime));
                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdRelease.Parameters.Add(outParameter);
                oCmdRelease.Parameters["@clientId"].Value = sAccountId;
                oCmdRelease.Parameters["@statusCode"].Value = AccountManager.CANCELLED_AT_BO;
                oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp;
                oCmdRelease.ExecuteNonQuery();
                int ProcRetVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
                switch (ProcRetVal)
                {
                    case 0:
                        retVal = true;
                        break;
                    case 1:
                        this.mLastError = "Unspecified error 1";
                        break;
                    case 2:
                        this.mLastError = "Unspecified error 2";
                        break;
                    case 3:
                        this.mLastError = "Records updated by some other user";
                        break;
                    case 4:
                        this.mLastError = "Unspecified error 4"; ;
                        break;
                    case 9:
                        this.mLastError = "Unspecified error 9";
                        break;
                    default:
                        this.mLastError = "Unspecified error ";
                        break;
                }

            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                retVal = false;
            }
            return (retVal);
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="accountIdList"></param>
        /// <param name="clientTimeStamp"></param>
        /// <returns></returns>
        public ArrayList CancelClients(System.Collections.ArrayList accountIdList, DateTime clientTimeStamp)
        {
            ArrayList responseList = new ArrayList();

            try
            {
                foreach (string accountId in accountIdList)
                {
                    //SqlCommand oCmdRelease = new SqlCommand("ReleaseAccount",this.mConnNSDL);
                    SqlCommand oCmdRelease = new SqlCommand("CancelAccount", this.mConnNSDL);
                    oCmdRelease.Connection = this.dataConnectionNSDL;
                    if (this.Transaction != null)
                        oCmdRelease.Transaction = this.Transaction;
                    oCmdRelease.CommandType = CommandType.StoredProcedure;
                    oCmdRelease.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                    oCmdRelease.Parameters.Add(new SqlParameter("@statusCode", SqlDbType.Int));
                    oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp", SqlDbType.DateTime));
                    SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                    outParameter.Direction = ParameterDirection.Output;
                    oCmdRelease.Parameters.Add(outParameter);
                    oCmdRelease.Parameters["@clientId"].Value = accountId;
                    oCmdRelease.Parameters["@statusCode"].Value = AccountManager.CANCELLED_AT_BO;
                    oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp;
                    oCmdRelease.ExecuteNonQuery();
                    AccountResponse response = new AccountResponse();
                    response.clientId = accountId;
                    int retVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
                    switch (retVal)
                    {
                        case 1:
                            response.retMessage = "";
                            break;
                        case 2:
                            response.retMessage = "";
                            break;
                        case 3:
                            response.retMessage = "Records updated by some other user";
                            break;
                        case 4:
                            response.retMessage = "";
                            break;
                        case 9:
                            response.retMessage = "Unknown error";
                            break;
                        default:
                            response.retMessage = "";
                            break;
                    }
                    responseList.Add(response);
                }

                return (responseList);
            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                return (null);
            }

        }

        public bool AuthoriseClientAcct(string sAccountId, DateTime clientTimeStamp, bool forceRelease, string UserId, int ActiveClientCount, ref int BoStatus)
        {
            bool retVal = false;
            this.mLastError = "";
            AccountResponse response = new AccountResponse();
            try
            {
                SqlCommand oCmdRelease = new SqlCommand("ReleaseAccount", this.mConnNSDL);
                oCmdRelease.Connection = this.dataConnectionNSDL;
                if (this.Transaction != null)
                    oCmdRelease.Transaction = this.Transaction;
                oCmdRelease.CommandType = CommandType.StoredProcedure;
                oCmdRelease.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdRelease.Parameters.Add(new SqlParameter("@UserId", SqlDbType.VarChar, 8));
                oCmdRelease.Parameters.Add(new SqlParameter("@statusCode", SqlDbType.Int));
                oCmdRelease.Parameters.Add(new SqlParameter("@clientTimeStamp", SqlDbType.DateTime));
                oCmdRelease.Parameters.Add(new SqlParameter("@forceRelease", SqlDbType.Bit));

                oCmdRelease.Parameters.Add(new SqlParameter("@DpDeliteCall", SqlDbType.Char, 1));
                oCmdRelease.Parameters.Add(new SqlParameter("@ActiveCliCnt", SqlDbType.Int));

                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdRelease.Parameters.Add(outParameter);

                outParameter = new SqlParameter("@BO_STATUS", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdRelease.Parameters.Add(outParameter);

                oCmdRelease.Parameters["@clientId"].Value = sAccountId;
                oCmdRelease.Parameters["@statusCode"].Value = AccountManager.PENDING_FOR_DOUBLE_AUTHORISATION;
                oCmdRelease.Parameters["@UserId"].Value = UserId;
                oCmdRelease.Parameters["@clientTimeStamp"].Value = clientTimeStamp.ToString();
                if (forceRelease)
                    oCmdRelease.Parameters["@forceRelease"].Value = 1;
                else
                    oCmdRelease.Parameters["@forceRelease"].Value = 0;

                oCmdRelease.Parameters["@DpDeliteCall"].Value = "Y";
                oCmdRelease.Parameters["@ActiveCliCnt"].Value = ActiveClientCount;

                oCmdRelease.ExecuteNonQuery();

                int ProcRetVal = System.Int32.Parse(oCmdRelease.Parameters["@retValue"].Value.ToString());
                int Bo_Status = 0;
                if (oCmdRelease.Parameters["@BO_STATUS"].Value != System.DBNull.Value)
                {
                    Bo_Status = System.Int32.Parse(oCmdRelease.Parameters["@BO_STATUS"].Value.ToString());
                }
                switch (ProcRetVal)
                {
                    case 0:
                        {
                            BoStatus = Bo_Status;
                            retVal = true;
                            break;
                        }
                    case 1:
                        this.mLastError = "Document not sumitted";
                        break;
                    case 2:
                        this.mLastError = "Unspecified error 2";
                        break;
                    case 3:
                        this.mLastError = "Records updated by some other user";
                        break;
                    case 4:
                        this.mLastError = "Unexpected error. Record not found";
                        break;

                    case 5:
                        this.mLastError = "Failed to release. No of active client is exceeded";
                        break;

                    case 9:
                        this.mLastError = "Unspecified error 9";
                        break;
                    default:
                        this.mLastError = "Unspecified error ";
                        break;
                }

            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                retVal = false;
            }
            return (retVal);
        }

        public bool SaveClientSignature(eDPBOS.NSDL.SignatureDetails oSig)
        {
            bool bRetVal;
            try
            {
                SqlConnection oConn = this.mConnNSDL;
                SqlCommand oCommand = new SqlCommand();
                oCommand.Connection = oConn;

                oCommand.CommandText = "DELETE CLIENT_SIGNATURE WHERE ACCT_ID='" + oSig.AcctId + "'";
                oCommand.ExecuteNonQuery();

                oCommand.CommandText = "INSERT INTO CLIENT_SIGNATURE "
                    + "(ACCT_ID, CLIENT_ID, SIGNATURE,"
                    + " REMARKS)"
                    + "VALUES ( @ACCT_ID, @CLIENT_ID, @SIGNATURE,"
                    + " @REMARKS)";
                System.Data.SqlClient.SqlParameter oParam;

                oParam = new SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = oSig.AcctId;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@CLIENT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.Int;
                oParam.Value = System.DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@SIGNATURE";
                oParam.SqlDbType = System.Data.SqlDbType.Image;
                oParam.Value = oSig.SigBytes;
                oCommand.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@REMARKS";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 50;
                oParam.Value = oSig.Remarks;
                oCommand.Parameters.Add(oParam);

                oCommand.ExecuteNonQuery();
                this.mLastError = "Signature Saved Successfully";
                bRetVal = true;
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to Save Signature";
                bRetVal = false;
            }
            return bRetVal;
        }
        public bool SavePOASignature(eDPBOS.NSDL.SignatureDetails oSig)
        {
            bool bRetVal;
            try
            {
                SqlConnection oConn = this.mConnNSDL;
                SqlCommand oCommand = new SqlCommand();
                oCommand.Connection = oConn;

                oCommand.CommandText = "DELETE POA_SIGNATURE WHERE ACCT_ID='" + oSig.AcctId + "'";
                oCommand.ExecuteNonQuery();

                oCommand.CommandText = "INSERT INTO POA_SIGNATURE "
                    + "(ACCT_ID, CLIENT_ID, SIGNATURE,"
                    + " REMARKS)"
                    + "VALUES ( @ACCT_ID, @CLIENT_ID, @SIGNATURE,"
                    + " @REMARKS)";
                System.Data.SqlClient.SqlParameter oParam;

                oParam = new SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = oSig.AcctId;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@CLIENT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.Int;
                oParam.Value = System.DBNull.Value;
                oCommand.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@SIGNATURE";
                oParam.SqlDbType = System.Data.SqlDbType.Image;
                oParam.Value = oSig.SigBytes;
                oCommand.Parameters.Add(oParam);

                oParam = new SqlParameter();
                oParam.ParameterName = "@REMARKS";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 50;
                oParam.Value = oSig.Remarks;
                oCommand.Parameters.Add(oParam);

                oCommand.ExecuteNonQuery();
                this.mLastError = "Signature Saved Successfully";
                bRetVal = true;
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to Save Signature";
                bRetVal = false;
            }
            return bRetVal;
        }
        //start 
        public DataSet GetBranchUpdationDetails(string sClientId, string sBranchCode, int currentPage, int pageSize,
            ref int totalRecs)
        {
            try
            {
                SqlCommand oCmdDetails = new SqlCommand("SearchBranchUpdationDetails", this.mConnNSDL);
                oCmdDetails.CommandType = CommandType.StoredProcedure;

                oCmdDetails.Parameters.Add(new SqlParameter("@CLIENTID", SqlDbType.VarChar, 8));
                oCmdDetails.Parameters.Add(new SqlParameter("@BRANCHCODE", SqlDbType.VarChar, 6));

                oCmdDetails.Parameters.Add(new SqlParameter("@CURRENTPAGE", SqlDbType.Int));
                oCmdDetails.Parameters.Add(new SqlParameter("@PAGESIZE", SqlDbType.Int));

                SqlParameter outParameter = new SqlParameter("@TOTALRECS", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdDetails.Parameters.Add(outParameter);
                if (sClientId != "")
                    oCmdDetails.Parameters["@CLIENTID"].Value = sClientId.Trim();
                else
                    oCmdDetails.Parameters["@CLIENTID"].Value = System.DBNull.Value;

                if (sBranchCode != "")
                    oCmdDetails.Parameters["@BRANCHCODE"].Value = sBranchCode;
                else
                    oCmdDetails.Parameters["@BRANCHCODE"].Value = System.DBNull.Value;

                oCmdDetails.Parameters["@CurrentPage"].Value = currentPage;
                oCmdDetails.Parameters["@PageSize"].Value = pageSize;

                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdDetails);
                DataSet ds = new DataSet();
                dtApt.Fill(ds, "BRANCH");
                if (oCmdDetails.Parameters["@TotalRecs"].Value != System.DBNull.Value)
                    totalRecs = System.Int32.Parse(oCmdDetails.Parameters["@TotalRecs"].Value.ToString());
                return ds;

            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                return null;
            }
        }

        public bool updateBranchCodeForClient(int clientId, string oldBranchCode, string newBranchCode, string entryBy, DateTime entryOn, string Remarks, ref string retValue)
        {
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("updateBranchForClientId", this.mConnNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                SqlParameter outParameter = new SqlParameter("@retVal", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 2000;

                oCommand.Parameters.Add(outParameter);

                SqlParameter outParameter1 = new SqlParameter("@retMsg", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 100;

                oCommand.Parameters.Add(outParameter1);

                oCommand.Parameters.Add(new SqlParameter("@clientId", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@oldBranchCode", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@newBranchCode", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@entryBy", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@entryOn", SqlDbType.DateTime));
                oCommand.Parameters.Add(new SqlParameter("@Remarks", SqlDbType.VarChar, 50));

                oCommand.Parameters["@clientId"].Value = clientId;
                oCommand.Parameters["@oldBranchCode"].Value = oldBranchCode;
                oCommand.Parameters["@newBranchCode"].Value = newBranchCode;
                oCommand.Parameters["@entryBy"].Value = entryBy;
                if (entryOn != DateTime.MinValue)
                    oCommand.Parameters["@entryOn"].Value = entryOn;
                else
                    oCommand.Parameters["@entryOn"].Value = System.DBNull.Value;
                if (Remarks != "")
                    oCommand.Parameters["@Remarks"].Value = Remarks;
                else
                    oCommand.Parameters["@Remarks"].Value = System.DBNull.Value;

                oCommand.ExecuteNonQuery();

                string ProcRetVal = oCommand.Parameters["@retVal"].Value.ToString();
                string ProcRetMsg = oCommand.Parameters["@retMsg"].Value.ToString();
                if (ProcRetVal == "True")
                    return true;
                else
                {
                    retValue = ProcRetMsg.Trim();
                    throw (new Exception("Error :" + ProcRetVal));
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }

        }
        //end

        public bool updateFaxIndemnityForClient(int clientId, string oldFaxIndemnity, string newFaxIndemnity, string entryBy, DateTime entryOn, ref string retValue)
        {
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("updateFaxIndemnityForClientId", this.mConnNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                SqlParameter outParameter = new SqlParameter("@retVal", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 2000;

                oCommand.Parameters.Add(outParameter);

                SqlParameter outParameter1 = new SqlParameter("@retMsg", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 100;

                oCommand.Parameters.Add(outParameter1);

                oCommand.Parameters.Add(new SqlParameter("@clientId", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@oldFaxIndemnityFlag", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@newFaxIndemnityFlag", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@entryBy", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@entryOn", SqlDbType.DateTime));

                oCommand.Parameters["@clientId"].Value = clientId;
                oCommand.Parameters["@oldFaxIndemnityFlag"].Value = oldFaxIndemnity;
                oCommand.Parameters["@newFaxIndemnityFlag"].Value = newFaxIndemnity;
                oCommand.Parameters["@entryBy"].Value = entryBy;
                if (entryOn != DateTime.MinValue)
                    oCommand.Parameters["@entryOn"].Value = entryOn;
                else
                    oCommand.Parameters["@entryOn"].Value = System.DBNull.Value;
                oCommand.ExecuteNonQuery();

                string ProcRetVal = oCommand.Parameters["@retVal"].Value.ToString();
                string ProcRetMsg = oCommand.Parameters["@retMsg"].Value.ToString();
                if (ProcRetVal.ToUpper() == "TRUE")
                {
                    retValue = ProcRetMsg;
                    return true;
                }
                else
                {
                    retValue = ProcRetMsg.Trim();
                    throw (new Exception("Error :" + ProcRetVal));
                }
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }

        }
        //Added by kajal 16/01/2017        
        public bool updateFatcaDetails(string strAcctId, string countryofbirth, string countryoftin, string placeofbirth, string TinNo, string TinType, bool FatcaDetails, bool SecHoldFatcaDetails, string SecHoldCountryofBirth, string SecHoldPlaceofBirth, string SecondHoldTinNo,
                  string SecHoldTinCountry, string SecHoldTinType, bool ThrdHoldFatcaDetails, string ThrdHoldCountryofBirth, string ThrdHoldPlaceofBirth, string ThrdHoldTinNo, string ThrdHoldTinCountry, string ThrdHoldTinType,
            string FrstHldKYCRefNo, string SecHldKYCRefNo, string ThrdHldKYCRefNo, string user, DateTime lstModDate, ref string retValue, ref string retMsg)
        {
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("PRC_UpdateFATCADetails", this.mConnNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                oCommand.Parameters.Add(new SqlParameter("@ACCTID", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_DETAILS", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_PLACE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_TIN", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_DETAILS", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_PLACE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_TIN", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_DETAILS", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_PLACE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_TIN", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_TIN_COUNTRY", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_FATCA_TIN_TYPE", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@FIRST_HOLDER_KYC_REF_NO", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@SECOND_HOLDER_KYC_REF_NO", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@THIRD_HOLDER_KYC_REF_NO", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@USER_ID", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@LAST_MODIFIED_ON", SqlDbType.DateTime));


                SqlParameter outParameter = new SqlParameter("@RET_VAL", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 5;
                SqlParameter outParameter1 = new SqlParameter("@RET_MSG", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 1000;

                oCommand.Parameters.Add(outParameter);
                oCommand.Parameters.Add(outParameter1);

                oCommand.Parameters["@ACCTID"].Value = strAcctId;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_DETAILS"].Value = FatcaDetails;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_COUNTRY"].Value = countryofbirth;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_PLACE"].Value = placeofbirth;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_TIN"].Value = TinNo;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_TIN_COUNTRY"].Value = countryoftin;
                oCommand.Parameters["@FIRST_HOLDER_FATCA_TIN_TYPE"].Value = TinType;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_DETAILS"].Value = SecHoldFatcaDetails;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_COUNTRY"].Value = SecHoldCountryofBirth;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_PLACE"].Value = SecHoldPlaceofBirth;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_TIN"].Value = SecondHoldTinNo;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_TIN_COUNTRY"].Value = SecHoldTinCountry;
                oCommand.Parameters["@SECOND_HOLDER_FATCA_TIN_TYPE"].Value = SecHoldTinType;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_DETAILS"].Value = ThrdHoldFatcaDetails;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_COUNTRY"].Value = ThrdHoldCountryofBirth;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_PLACE"].Value = ThrdHoldPlaceofBirth;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_TIN"].Value = ThrdHoldTinNo;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_TIN_COUNTRY"].Value = ThrdHoldTinCountry;
                oCommand.Parameters["@THIRD_HOLDER_FATCA_TIN_TYPE"].Value = ThrdHoldTinType;
                oCommand.Parameters["@FIRST_HOLDER_KYC_REF_NO"].Value = FrstHldKYCRefNo;
                oCommand.Parameters["@SECOND_HOLDER_KYC_REF_NO"].Value = SecHldKYCRefNo;
                oCommand.Parameters["@THIRD_HOLDER_KYC_REF_NO"].Value = ThrdHldKYCRefNo;
                oCommand.Parameters["@USER_ID"].Value = user;
                oCommand.Parameters["@LAST_MODIFIED_ON"].Value = lstModDate;

                oCommand.ExecuteNonQuery();

                string ProcRetVal = oCommand.Parameters["@RET_VAL"].Value.ToString();
                if (ProcRetVal == "TRUE")
                    return true;
                else
                    throw (new Exception("Error :" + ProcRetVal));

                string ProcRetMsg = oCommand.Parameters["@RET_MSG"].Value.ToString();
                if (ProcRetMsg == "FATCA Details updated successfully.")
                    return true;
                else
                    throw (new Exception("Error :" + ProcRetMsg));

            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                this.mLastError += lstModDate.ToString("dd-MM-yyyy");
                return false;
            }

        }
        //end

        public bool updateClientChargesBnk(string acctId, string bnkAcctNumber, int bnkAcctType, string branchCode, string user, DateTime lstModDate, ref string retValue)
        {
            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("updateClientChargesBnk", this.mConnNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {

                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 2000;

                oCommand.Parameters.Add(outParameter);

                oCommand.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@bnkAcctNum", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@bnkAcctType", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@user", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@lstModDate", SqlDbType.DateTime));

                oCommand.Parameters["@acctId"].Value = acctId;
                oCommand.Parameters["@bnkAcctNum"].Value = bnkAcctNumber;
                if (bnkAcctType == -1)
                    oCommand.Parameters["@bnkAcctType"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@bnkAcctType"].Value = bnkAcctType;
                oCommand.Parameters["@branchCode"].Value = branchCode;
                oCommand.Parameters["@user"].Value = user;
                if (lstModDate != DateTime.MinValue)
                    oCommand.Parameters["@lstModDate"].Value = lstModDate;
                else
                    oCommand.Parameters["@lstModDate"].Value = System.DBNull.Value;
                oCommand.ExecuteNonQuery();

                string ProcRetVal = oCommand.Parameters["@retValue"].Value.ToString();
                if (ProcRetVal == "SUCCESS")
                    return true;
                else
                    throw (new Exception("Error :" + ProcRetVal));
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                this.mLastError += lstModDate.ToString("dd-MM-yyyy");
                return false;
            }

        }

        //13-01-2017
        public System.Data.DataSet DSGetFatcaDetails(
            string clientName, string shortName, string branch, string AccountId,
            string clientId, int status, System.DateTime fromDate,
            System.DateTime toDate, bool ind, bool corp, bool cm, int currentPage, int pageSize,
            string sessionUser, ref int totalRecs)
        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("PRC_GetFATCADetails", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
                *@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
                */
                if (branch.Trim() == "") { branch = "%"; }
                if (clientName.Trim() == "") { clientName = "%"; }
                if (shortName.Trim() == "") { shortName = "%"; }
                if (clientId.Trim() == "") { clientId = "%"; }
                if (AccountId.Trim() == "") { AccountId = "%"; }

                clientName = clientName.Replace("*", "%");
                shortName = shortName.Replace("*", "%");
                clientId = clientId.Replace("*", "%");
                AccountId = AccountId.Replace("*", "%");


                clientName = clientName.Replace("?", "_");
                shortName = shortName.Replace("?", "_");
                clientId = clientId.Replace("?", "_");
                AccountId = AccountId.Replace("?", "_");

                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 


                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;
                oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
                if (status == -1)
                    oCmdClientAccounts.Parameters["@status"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@status"].Value = status;

                if (fromDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@fromDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@toDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@toDate"].Value = toDate;

                if (ind)
                    oCmdClientAccounts.Parameters["@ind"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmdClientAccounts.Parameters["@corp"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmdClientAccounts.Parameters["@cm"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@cm"].Value = 0;

                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_ACCTS");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }

        //End

        public System.Data.DataSet DSGetChrgsBnkClientAcctList(
            string clientName, string shortName, string branch, string AccountId,
            string clientId, int status, System.DateTime fromDate,
            System.DateTime toDate, bool ind, bool corp, bool cm, int currentPage, int pageSize,
            string sessionUser, ref int totalRecs)

        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmdClientAccounts = new SqlCommand("getChrgsBnkClientAccts", this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.StoredProcedure;

                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/
                if (branch.Trim() == "") { branch = "%"; }
                if (clientName.Trim() == "") { clientName = "%"; }
                if (shortName.Trim() == "") { shortName = "%"; }
                if (clientId.Trim() == "") { clientId = "%"; }
                if (AccountId.Trim() == "") { AccountId = "%"; }

                clientName = clientName.Replace("*", "%");
                shortName = shortName.Replace("*", "%");
                clientId = clientId.Replace("*", "%");
                AccountId = AccountId.Replace("*", "%");


                clientName = clientName.Replace("?", "_");
                shortName = shortName.Replace("?", "_");
                clientId = clientId.Replace("?", "_");
                AccountId = AccountId.Replace("?", "_");

                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 


                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@clientId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@acctId", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@branchCode", SqlDbType.VarChar));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@status", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@fromDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@toDate", SqlDbType.DateTime));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmdClientAccounts.Parameters.Add(new SqlParameter("@sessionUser", SqlDbType.VarChar));
                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdClientAccounts.Parameters.Add(outParameter);

                oCmdClientAccounts.Parameters["@clientName"].Value = clientName;
                oCmdClientAccounts.Parameters["@shortName"].Value = shortName;
                oCmdClientAccounts.Parameters["@clientId"].Value = clientId;
                oCmdClientAccounts.Parameters["@acctId"].Value = AccountId;
                oCmdClientAccounts.Parameters["@branchCode"].Value = branch;
                if (status == -1)
                    oCmdClientAccounts.Parameters["@status"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@status"].Value = status;

                if (fromDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@fromDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@fromDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmdClientAccounts.Parameters["@toDate"].Value = System.DBNull.Value;
                else
                    oCmdClientAccounts.Parameters["@toDate"].Value = toDate;

                if (ind)
                    oCmdClientAccounts.Parameters["@ind"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmdClientAccounts.Parameters["@corp"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmdClientAccounts.Parameters["@cm"].Value = 1;
                else
                    oCmdClientAccounts.Parameters["@cm"].Value = 0;

                oCmdClientAccounts.Parameters["@currentPage"].Value = currentPage;
                oCmdClientAccounts.Parameters["@pageSize"].Value = pageSize;
                oCmdClientAccounts.Parameters["@sessionUser"].Value = sessionUser;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdClientAccounts);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_ACCTS");
                totalRecs = System.Int32.Parse(oCmdClientAccounts.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }

        public DataSet GetMappedPOAs(string Client_ID)
        {
            try
            {
                SqlCommand oCmdPoaDetails = new SqlCommand("GET_POA_SIGNATURE_SIGNATORY_DETAILS", this.mConnNSDL);
                oCmdPoaDetails.CommandType = CommandType.StoredProcedure;

                oCmdPoaDetails.Parameters.Add(new SqlParameter("@CLIENT_ID", SqlDbType.VarChar, 8));
                oCmdPoaDetails.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 20));

                oCmdPoaDetails.Parameters["@CLIENT_ID"].Value = Client_ID.Trim();
                oCmdPoaDetails.Parameters["@MODE"].Value = "GETMAPPEDPOAS";

                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdPoaDetails);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);
                return ds;
            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                return null;
            }
        }

        public eDPBOS.NSDL.SignatureDetails Get_NSDL_POA_Signature(string POA_ID)
        {
            try
            {
                SignatureDetails oSig = new SignatureDetails();

                SqlCommand oCmdPoaDetails = new SqlCommand("GET_POA_SIGNATURE_SIGNATORY_DETAILS", this.mConnNSDL);
                oCmdPoaDetails.CommandType = CommandType.StoredProcedure;

                oCmdPoaDetails.Parameters.Add(new SqlParameter("@CLIENT_ID", SqlDbType.VarChar, 8));
                oCmdPoaDetails.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 20));

                oCmdPoaDetails.Parameters["@CLIENT_ID"].Value = Int32.Parse(POA_ID.Trim());
                oCmdPoaDetails.Parameters["@MODE"].Value = "GETSIGNATURE";

                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdPoaDetails);
                DataSet ds = new DataSet();
                dtApt.Fill(ds);

                if (ds.Tables[0].Rows.Count != 0)
                {
                    foreach (DataRow dr in ds.Tables[0].Rows)
                    {
                        oSig.AcctId = "";
                        oSig.ClientId = "";
                        oSig.SigBytes = (byte[])dr[1];
                        oSig.Remarks = "";
                    }
                }
                else
                {
                    return null;
                }

                return oSig;


            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                return null;
            }
        }

        public DataSet Get_NSDL_POA_Signatory_Details(string client_ID)
        {
            try
            {
                SignatureDetails oSig = new SignatureDetails();

                SqlCommand oCmdPoaDetails = new SqlCommand("GET_POA_SIGNATURE_SIGNATORY_DETAILS", this.mConnNSDL);
                oCmdPoaDetails.CommandType = CommandType.StoredProcedure;

                oCmdPoaDetails.Parameters.Add(new SqlParameter("@CLIENT_ID", SqlDbType.VarChar, 8));
                oCmdPoaDetails.Parameters.Add(new SqlParameter("@MODE", SqlDbType.VarChar, 20));

                oCmdPoaDetails.Parameters["@CLIENT_ID"].Value = Int32.Parse(client_ID.Trim());
                oCmdPoaDetails.Parameters["@MODE"].Value = "GETSIGNATORYDETAILS";

                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdPoaDetails);
                DataSet ds = new DataSet();
                dtApt.Fill(ds, "SignatoryDetails");
                return ds;
            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                return null;
            }
        }

        public eDPBOS.NSDL.SignatureDetails GetClientSignature(string AcctId)
        {

            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SignatureDetails oSig = new SignatureDetails();
                SqlConnection oConn = this.mConnNSDL;
                SqlCommand oCommand = new SqlCommand();
                oCommand.Connection = oConn;

                oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,SIGNATURE,REMARKS FROM CLIENT_SIGNATURE WHERE ACCT_ID=@ACCT_ID";
                System.Data.SqlClient.SqlParameter oParam = null;
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = AcctId;
                oCommand.Parameters.Add(oParam);

                oReader = oCommand.ExecuteReader();
                if (oReader.Read())
                {

                    oSig.AcctId = oReader["ACCT_ID"].ToString();
                    oSig.ClientId = oReader["CLIENT_ID"].ToString();
                    oSig.SigBytes = (byte[])oReader["SIGNATURE"];
                    oSig.Remarks = oReader["REMARKS"].ToString();
                }
                else
                {
                    oSig = null;
                }

                oReader.Close();
                return oSig;
            }
            catch (Exception ex)
            {
                if (oReader != null)
                    oReader.Close();
                this.mLastError = "Failed to retrieve Signature details" + ex.Message + ex.StackTrace;
                return null;
            }

        }
        public DateTime getAcctopeningDate(string ClientID)
        {
            System.Data.SqlClient.SqlCommand oComm =
                new SqlCommand();
            DateTime newDate = new DateTime();
            oComm.Connection = this.mConnNSDL;
            try
            {
                oComm.CommandText = "SELECT CLIENT_ACTIVATION_DATE_TIME " +
                    "FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + ClientID;
                if (oComm.ExecuteScalar() == System.DBNull.Value)
                    newDate = System.DateTime.MinValue;
                else
                    newDate = (DateTime)oComm.ExecuteScalar();
                return newDate;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return System.DateTime.MinValue;
            }

        }

        public string getBPStatus(string ClientID)
        {
            System.Data.SqlClient.SqlCommand oComm =
                new SqlCommand();
            string newStatus = "";
            oComm.Connection = this.mConnNSDL;
            try
            {
                oComm.CommandText = "SELECT BSM.[DESCRIPTION]  from BO_CLIENT_MASTER BCM JOIN "
                    + "BENEFICIARY_STATUS_MASTER BSM "
                    + " on BSM.BENEFICIARY_STATUS_CODE =  BCM.BENEFICIARY_STATUS_CODE "
                    + " WHERE CLIENT_ID  = " + ClientID;
                if (oComm.ExecuteScalar() == System.DBNull.Value)
                    newStatus = "";
                else
                    newStatus = oComm.ExecuteScalar().ToString();
                return newStatus;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return newStatus;
            }


        }


        public DateTime getAcctClosingDate(string ClientID)
        {
            System.Data.SqlClient.SqlCommand oComm =
                new SqlCommand();
            DateTime newDate = new DateTime();
            oComm.Connection = this.mConnNSDL;
            try
            {
                oComm.CommandText = "SELECT BENEFICIARY_AC_CLOSURE_DATE " +
                    " FROM BO_CLIENT_MASTER WHERE CLIENT_ID = " + ClientID;
                if (oComm.ExecuteScalar() == System.DBNull.Value)
                    newDate = System.DateTime.MinValue;
                else
                    newDate = (DateTime)oComm.ExecuteScalar();
                return newDate;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return System.DateTime.MinValue;
            }
        }

        public int getNearestClientId(string ClientID, bool next)
        {
            /// get next big client when next : true 
            ///  prev client when next : false 
            System.Data.SqlClient.SqlCommand oComm =
                new SqlCommand();
            int newClintId;
            oComm.Connection = this.mConnNSDL;
            try
            {
                if (next)
                    oComm.CommandText = "SELECT TOP 1 CLIENT_ID  FROM BO_CLIENT_MASTER WHERE CLIENT_ID > " + ClientID + " ORDER BY CLIENT_ID";
                else
                    oComm.CommandText = "SELECT TOP 1 CLIENT_ID  FROM BO_CLIENT_MASTER  WHERE CLIENT_ID < " + ClientID + " ORDER BY CLIENT_ID DESC";
                newClintId = (int)oComm.ExecuteScalar();
                return newClintId;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return -1;
            }
        }

        public int updateDocumentRequired(string acctType, int code,
            string desc, string CliType, string accountSubType, string Mandatory)
        {

            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("updateDocumentRequired", this.dataConnectionNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {

                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCommand.Parameters.Add(outParameter);
                oCommand.Parameters.Add(new SqlParameter("@acctType", SqlDbType.VarChar));
                oCommand.Parameters.Add(new SqlParameter("@code", SqlDbType.Int));

                oCommand.Parameters.Add(new SqlParameter("@BENF_ACCT_Type", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@BENF_ACCT_SubType", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@Mandatory", SqlDbType.Char));

                oCommand.Parameters.Add(new SqlParameter("@desc", SqlDbType.VarChar));
                if (-1 == code)
                    oCommand.Parameters["@code"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@code"].Value = code;
                oCommand.Parameters["@desc"].Value = desc;
                if ("" == acctType.Trim())
                    oCommand.Parameters["@acctType"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@acctType"].Value = acctType;


                oCommand.Parameters["@Mandatory"].Value = Mandatory;
                if ("" == CliType.Trim())
                    oCommand.Parameters["@BENF_ACCT_Type"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@BENF_ACCT_Type"].Value = System.Int32.Parse(CliType);


                if ("" == accountSubType.Trim())
                    oCommand.Parameters["@BENF_ACCT_SubType"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@BENF_ACCT_SubType"].Value = System.Int32.Parse(accountSubType);


                oCommand.ExecuteNonQuery();
                int ProcRetVal = System.Int32.Parse(oCommand.Parameters["@retValue"].Value.ToString());
                return ProcRetVal;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return -1;
            }
        }

        public bool updateInstRejectionReason(string instCode, int code, string desc, ref string strResponse)
        {

            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("updateInstRejectionReason", this.dataConnectionNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {

                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.VarChar, 240);
                outParameter.Direction = ParameterDirection.Output;
                oCommand.Parameters.Add(outParameter);
                oCommand.Parameters.Add(new SqlParameter("@instCode", SqlDbType.VarChar, 2));
                oCommand.Parameters.Add(new SqlParameter("@code", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@desc", SqlDbType.VarChar));
                if (code == -1)
                    oCommand.Parameters["@code"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@code"].Value = code;
                oCommand.Parameters["@desc"].Value = desc;
                oCommand.Parameters["@instCode"].Value = instCode;
                oCommand.ExecuteNonQuery();
                strResponse = oCommand.Parameters["@retValue"].Value.ToString();
                return true;
            }
            catch (Exception ex)
            {
                strResponse = oCommand.Parameters["@retValue"].Value.ToString();
                this.mLastError = ex.Message;
                return false;
            }
        }

        public int updateAccountRejectionReason(Decimal code, string desc)
        {

            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("updateAccountRejectionReason", this.dataConnectionNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {

                SqlParameter outParameter = new SqlParameter("@retValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCommand.Parameters.Add(outParameter);
                oCommand.Parameters.Add(new SqlParameter("@code", SqlDbType.Decimal));
                oCommand.Parameters.Add(new SqlParameter("@desc", SqlDbType.VarChar));
                if (code == -1)
                    oCommand.Parameters["@code"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@code"].Value = code;

                oCommand.Parameters["@desc"].Value = desc;
                oCommand.ExecuteNonQuery();
                int ProcRetVal = System.Int32.Parse(oCommand.Parameters["@retValue"].Value.ToString());
                return ProcRetVal;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return -1;
            }
        }
        public DateTime GetLastModificationTimeStamp(string AcctId)
        {
            SqlCommand oComm = new SqlCommand();
            DateTime TimeStamp;
            try
            {
                oComm.Connection = this.mConnNSDL;
                oComm.CommandText = "SELECT LAST_MODIFIED_ON FROM BO_CLIENT_MASTER WHERE ACCT_ID = '" + AcctId + "'";
                TimeStamp = (DateTime)oComm.ExecuteScalar();
                return TimeStamp;
            }
            catch (Exception Ex)
            {
                return System.DateTime.MinValue;
            }
        }

        public eDPBOS.NSDL.SignatureDetails GetPOASignature(string AcctId)
        {

            System.Data.SqlClient.SqlDataReader oReader = null;
            try
            {
                SignatureDetails oSig = new SignatureDetails();
                SqlConnection oConn = this.mConnNSDL;
                SqlCommand oCommand = new SqlCommand();
                oCommand.Connection = oConn;

                oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,SIGNATURE,REMARKS FROM POA_SIGNATURE WHERE ACCT_ID=@ACCT_ID";
                System.Data.SqlClient.SqlParameter oParam = null;
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = AcctId;
                oCommand.Parameters.Add(oParam);

                oReader = oCommand.ExecuteReader();
                if (oReader.Read())
                {

                    oSig.AcctId = oReader["ACCT_ID"].ToString();
                    oSig.ClientId = oReader["CLIENT_ID"].ToString();
                    oSig.SigBytes = (byte[])oReader["SIGNATURE"];
                    oSig.Remarks = oReader["REMARKS"].ToString();
                }
                else
                {
                    oSig = null;
                }

                oReader.Close();
                return oSig;
            }
            catch (Exception ex)
            {
                if (oReader != null)
                    oReader.Close();
                this.mLastError = "Failed to retrieve Signature details";
                return null;
            }

        }
        // SACH
        public string getClientIdFromAcctId(long AcctId)
        {
            string ClientId;
            try
            {
                System.Data.SqlClient.SqlCommand oComm
                    = new System.Data.SqlClient.SqlCommand();
                oComm.CommandText = "SELECT CLIENT_ID FROM BO_CLIENT_MASTER WHERE ACCT_ID = "
                    + AcctId;
                oComm.CommandType = CommandType.Text;
                oComm.Connection = this.mConnNSDL;
                ClientId = oComm.ExecuteScalar().ToString();
                return (ClientId);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return ("");

            }
        }

        // sach

        public eDPBOS.NSDL.SignatureDetails GetClientSignature(string AcctId, string FileName)
        {
            try
            {
                SignatureDetails oSig = new SignatureDetails();
                byte[] sigBytes = null;

                //FileStream fs = new FileStream(FileName,FileMode.Open);
                FileStream fs = new FileStream(FileName, FileMode.Open);

                BinaryReader br = new BinaryReader(fs);
                sigBytes = br.ReadBytes(Convert.ToInt32(fs.Length));

                fs.Close();
                br.Close();

                oSig.AcctId = "";
                oSig.ClientId = "";
                oSig.SigBytes = (byte[])sigBytes;
                oSig.Remarks = "";

                return oSig;
            }
            catch (Exception ex)
            {
                mLastError = ex.Message + ex.StackTrace;
                return null;
            }
        }

        public eDPBOS.NSDL.SignatureDetails GetPOASignature(string POAID, string FileName, int i)
        {
            try
            {
                SignatureDetails oSig = new SignatureDetails();
                byte[] sigBytes = null;

                FileStream fs = new FileStream(FileName, FileMode.Open);

                BinaryReader br = new BinaryReader(fs);
                sigBytes = br.ReadBytes(Convert.ToInt32(fs.Length));

                fs.Close();
                br.Close();

                oSig.AcctId = "";
                oSig.ClientId = "";
                oSig.SigBytes = (byte[])sigBytes;
                oSig.Remarks = "";

                return oSig;
            }
            catch (Exception ex)
            {
                mLastError = ex.Message + ex.StackTrace;
                return null;
            }
        }
        // sach
        public eDPBOS.NSDL.SignatureDetails GetPOASignature(string AcctId, string FileName)
        {
            try
            {
                SignatureDetails oSig = new SignatureDetails();
                byte[] sigBytes = null;

                //FileStream fs = new FileStream(FileName,FileMode.Open);
                FileStream fs = new FileStream(FileName, FileMode.Open);

                BinaryReader br = new BinaryReader(fs);
                sigBytes = br.ReadBytes(Convert.ToInt32(fs.Length));

                fs.Close();
                br.Close();

                oSig.AcctId = "";
                oSig.ClientId = "";
                oSig.SigBytes = (byte[])sigBytes;
                oSig.Remarks = "";

                return oSig;
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        // sach
        public bool SaveClientSignature(eDPBOS.NSDL.SignatureDetails oSig, string FileName)
        {
            try
            {
                FileStream fs = new FileStream(FileName, FileMode.Create);
                BinaryWriter bw = new BinaryWriter(fs);
                bw.Write(oSig.SigBytes);
                fs.Close();
                bw.Close();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        // sach
        public bool SavePOASignature(eDPBOS.NSDL.SignatureDetails oSig, string FileName)
        {
            try
            {
                FileStream fs = new FileStream(FileName, FileMode.Create);
                BinaryWriter bw = new BinaryWriter(fs);
                bw.Write(oSig.SigBytes);
                fs.Close();
                bw.Close();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }
        }




        public class SigFileDetails
        {
            #region declare variables
            string strDPID;
            string strAccountID;
            string strClientID;
            string strFilePath;
            string strClientPath;
            string strPOAPath;
            #endregion

            #region declare properties
            public string DPID
            {
                get
                {
                    return strDPID;
                }
                set
                {
                    strDPID = value;
                }
            }

            public string AccountID
            {
                get
                {
                    return strAccountID;
                }
                set
                {
                    strAccountID = value;
                }
            }
            public string ClientID
            {
                get
                {
                    return strClientID;
                }
                set
                {
                    strClientID = value;
                }
            }
            public string FilePath
            {
                get
                {
                    return strFilePath;
                }
                set
                {
                    strFilePath = value;
                }
            }
            public string ClientPath
            {
                get
                {
                    return strClientPath;
                }
                set
                {
                    strClientPath = value;
                }
            }
            public string POAPath
            {
                get
                {
                    return strPOAPath;
                }
                set
                {
                    strPOAPath = value;
                }
            }
            #endregion
        }

        #region Component Designer generated code
        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            components = new System.ComponentModel.Container();
        }
        #endregion

        public System.Data.DataSet getNonBillableClientMappingDetails(string BranchCode, string ClientIdForm, string ClientIdTo, string ShortName, System.DateTime ModificationFromDate, System.DateTime ModificationToDate, string ModiStatus, string Status, int CurrentPage, int PageSize, ref int TotalRecs)
        {
            try
            {
                DataSet DSGetDetail = new DataSet();
                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmdGetDetail = new SqlCommand("PRC_CLI_GetClientModificationDetails", nwconnect);
                oCmdGetDetail.CommandType = CommandType.StoredProcedure;
                oCmdGetDetail = Util.SetTimeOut(oCmdGetDetail);
                oCmdGetDetail.Parameters.Add(new SqlParameter("@MODIFICATION_TYPE", SqlDbType.Int));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@MODIFIED_DATE_FROM", SqlDbType.DateTime));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@MODIFIED_DATE_TO", SqlDbType.DateTime));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@SHORT_NAME", SqlDbType.VarChar, 16));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@BRANCH_CODE_FROM", SqlDbType.VarChar, 6));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@BRANCH_CODE_TO", SqlDbType.VarChar, 6));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@CLIENT_ID_FROM", SqlDbType.Int));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@CLIENT_ID_TO", SqlDbType.Int));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@STATUS", SqlDbType.VarChar, 1));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@CurrentPage", SqlDbType.Int));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@PageSize", SqlDbType.Int));

                if (ClientIdForm.Length == 0)
                    oCmdGetDetail.Parameters["@CLIENT_ID_FROM"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@CLIENT_ID_FROM"].Value = ClientIdForm;
                if (BranchCode.Length == 0)
                    oCmdGetDetail.Parameters["@BRANCH_CODE_FROM"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@BRANCH_CODE_FROM"].Value = BranchCode;

                oCmdGetDetail.Parameters["@BRANCH_CODE_TO"].Value = System.DBNull.Value;
                if (ShortName.Length == 0)
                    oCmdGetDetail.Parameters["@SHORT_NAME"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@SHORT_NAME"].Value = ShortName;

                if (ClientIdTo.Length == 0)
                    oCmdGetDetail.Parameters["@CLIENT_ID_TO"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@CLIENT_ID_TO"].Value = ClientIdTo;

                if (ModificationFromDate == DateTime.MinValue)
                    oCmdGetDetail.Parameters["@MODIFIED_DATE_FROM"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@MODIFIED_DATE_FROM"].Value = ModificationFromDate;

                if (ModificationToDate == DateTime.MinValue)
                    oCmdGetDetail.Parameters["@MODIFIED_DATE_TO"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@MODIFIED_DATE_TO"].Value = ModificationToDate;

                if (ModiStatus == "ALL")
                    oCmdGetDetail.Parameters["@MODIFICATION_TYPE"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@MODIFICATION_TYPE"].Value = ModiStatus;

                if (Status == "ALL")
                    oCmdGetDetail.Parameters["@STATUS"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@STATUS"].Value = Status;

                oCmdGetDetail.Parameters["@CurrentPage"].Value = CurrentPage;
                oCmdGetDetail.Parameters["@PageSize"].Value = PageSize;

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdGetDetail.Parameters.Add(outParameter);

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetDetail);
                oDbAdptr.Fill(DSGetDetail, "NonBillableClientMapping");
                TotalRecs = (int)oCmdGetDetail.Parameters["@TotalRecs"].Value;
                return DSGetDetail;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
                return null;
            }
        }

        public string SaveNonBillableMapping(string UserId, string strCSV)
        {
            string strOut = "";
            try
            {
                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmdNonBillableMapping = new SqlCommand("PRC_CLI_MarkNonBillableClientModifications", nwconnect);
                oCmdNonBillableMapping.CommandType = CommandType.StoredProcedure;
                oCmdNonBillableMapping = Util.SetTimeOut(oCmdNonBillableMapping);
                oCmdNonBillableMapping.Parameters.Add(new SqlParameter("@USER_ID", SqlDbType.VarChar, 20));
                oCmdNonBillableMapping.Parameters.Add(new SqlParameter("@CSVMODSRBILLFLAG", SqlDbType.VarChar, 8000));
                oCmdNonBillableMapping.Parameters["@USER_ID"].Value = UserId;
                oCmdNonBillableMapping.Parameters["@CSVMODSRBILLFLAG"].Value = strCSV;

                SqlParameter outParameter1 = new SqlParameter("@RETVAL", SqlDbType.Int);
                outParameter1.Direction = ParameterDirection.Output;
                oCmdNonBillableMapping.Parameters.Add(outParameter1);

                SqlParameter outParameter2 = new SqlParameter("@RETMSG", SqlDbType.VarChar, 200);
                outParameter2.Direction = ParameterDirection.Output;
                oCmdNonBillableMapping.Parameters.Add(outParameter2);
                oCmdNonBillableMapping.ExecuteNonQuery();

                strOut = (string)oCmdNonBillableMapping.Parameters["@RETMSG"].Value;
                return strOut;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public System.Data.DataTable GetModificationType()
        {
            //string sConnect="Data Source=winsoft2003;Initial Catalog=eDPBOS_NSDL;user id=sa;password=;";     
            SqlConnection oConnection = this.mConnNSDL;
            System.Data.DataTable ModificationType = new System.Data.DataTable();
            try
            {
                string strCom = "SELECT * FROM CLIENT_MODIFICATION_TYPE_MASTER ORDER BY MODIFICATION_TYPE_CODE ";

                System.Data.SqlClient.SqlDataAdapter oDataAdap =
                    new System.Data.SqlClient.SqlDataAdapter(strCom, oConnection);
                oDataAdap.Fill(ModificationType);
                return (ModificationType);
            }
            catch (Exception ex)
            {

                this.mLastError = ex.Message;
                return (null);
            }
        }
        //byp 15 april
        public DataSet GetddlReportType()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                //oCmdGroup.CommandText = "select DISTINCT FILE_TYPE,IMPORT_TYPE_CODE from IMPORT_SESSION_HEADER";

                //oCmdGroup.CommandText = "select DISTINCT FILE_TYPE from IMPORT_SESSION_HEADER";
				oCmdGroup.CommandText = "select DISTINCT FILE_TYPE from IMPORT_SESSION_HEADER where FILE_TYPE is not null";

				

				
                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }

        //byp 15 april
        public DataSet GetddlReportTypeExport()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();

                //oCmdGroup.CommandText = "select DISTINCT EXPORT_TYPE_CODE from EXPORT_SESSION_HEADER";
                oCmdGroup.CommandText = "select DISTINCT File_Type, TYPE_CODE from stp_export_master";


                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }


        //byp std
        public DataSet GetFieldsdata(string Status, string Import_typeCode, string File_Type, DateTime dtform, DateTime dtto, string mode)
        {
            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "PRC_STPDashbord1";
                oCmdGroup.Connection = this.mConnNSDL;
                oCmdGroup.CommandType = CommandType.StoredProcedure;
                oCmdGroup.Parameters.Add(new SqlParameter("@Status", SqlDbType.Char, 1));
                if (Status != "ALL" || Status != "")
                    oCmdGroup.Parameters["@Status"].Value = Status;
                else
                    oCmdGroup.Parameters["@Status"].Value = System.DBNull.Value;
                oCmdGroup.Parameters.Add(new SqlParameter("@Import_typeCode", SqlDbType.VarChar, 50));
                if (Import_typeCode != "ALL" || Import_typeCode != " ")
                    oCmdGroup.Parameters["@Import_typeCode"].Value = Import_typeCode;
                else
                    oCmdGroup.Parameters["@Import_typeCode"].Value = System.DBNull.Value;
                oCmdGroup.Parameters.Add(new SqlParameter("@File_Type", SqlDbType.VarChar, 50));
                if (File_Type != "ALL" || File_Type != " ")
                    oCmdGroup.Parameters["@File_Type"].Value = File_Type;
                else
                    oCmdGroup.Parameters["@File_Type"].Value = System.DBNull.Value;

                oCmdGroup.Parameters.Add(new SqlParameter("@Date1", SqlDbType.DateTime));
                if (dtform == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date1"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date1"].Value = Convert.ToDateTime(dtform).ToString("yyyy-MM-dd");
                oCmdGroup.Parameters.Add(new SqlParameter("@Date2", SqlDbType.DateTime));
                if (dtto == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date2"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date2"].Value = Convert.ToDateTime(dtto).ToString("yyyy-MM-dd");

                oCmdGroup.Parameters.Add(new SqlParameter("@Mode", SqlDbType.NVarChar, 20));
                oCmdGroup.Parameters["@Mode"].Value = mode;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }
        //byp std
        //byp std
        public DataSet GetFieldsdata7(string Status, string Batch_No, string Export_Type, DateTime dtform, DateTime dtto, string mode)
        {
            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "PRC_STPDashbordExport";
                oCmdGroup.Connection = this.mConnNSDL;
                oCmdGroup.CommandType = CommandType.StoredProcedure;

                oCmdGroup.Parameters.Add(new SqlParameter("@Status", SqlDbType.Char, 1));
                if (Status != "ALL" || Status != "")
                    oCmdGroup.Parameters["@Status"].Value = Status;
                else
                    oCmdGroup.Parameters["@Status"].Value = System.DBNull.Value;

                oCmdGroup.Parameters.Add(new SqlParameter("@Batch_No", SqlDbType.VarChar, 50));
                if (Batch_No != "ALL" || Batch_No != " ")
                    oCmdGroup.Parameters["@Batch_No"].Value = Batch_No;
                else
                    oCmdGroup.Parameters["@Batch_No"].Value = System.DBNull.Value;


                oCmdGroup.Parameters.Add(new SqlParameter("@Export_Type", SqlDbType.VarChar, 50));
                if (Export_Type != "ALL" || Export_Type != " ")
                    oCmdGroup.Parameters["@Export_Type"].Value = Export_Type;
                else
                    oCmdGroup.Parameters["@Export_Type"].Value = System.DBNull.Value;



                oCmdGroup.Parameters.Add(new SqlParameter("@Date1", SqlDbType.DateTime));
                if (dtform == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date1"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date1"].Value = Convert.ToDateTime(dtform).ToString("yyyy-MM-dd");
                oCmdGroup.Parameters.Add(new SqlParameter("@Date2", SqlDbType.DateTime));
                if (dtto == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date2"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date2"].Value = Convert.ToDateTime(dtto).ToString("yyyy-MM-dd");

                oCmdGroup.Parameters.Add(new SqlParameter("@Mode", SqlDbType.NVarChar, 20));
                oCmdGroup.Parameters["@Mode"].Value = mode;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }
        //byp std
        //byp 15 april
        public DataSet GetGridFieldsExport()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();

                oCmdGroup.CommandText = "select e.FILE_TYPE as ExportType,EXPORT_FLAG AS STATUS,EXPORTED_ON, REMARKS as Error,EXPORT_ATTRIBUTES AS BatchNo from EXPORT_SESSION_HEADER es inner join stp_export_master e on e.Type_code = es.export_type_code";

                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }

        public System.Data.DataSet getClientWithoutStmDetails(string ClientId, string Status, string HolderName, string Address, string ShortName, int CurrentPage, int PageSize, ref int TotalRecs)
        {
            try
            {
                ShortName = ShortName.Replace("*", "%");
                HolderName = HolderName.Replace("*", "%");
                Address = Address.Replace("*", "%");
                DataSet DSGetDetail = new DataSet();
                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmdGetDetail = new SqlCommand("PRC_TRN_GETSKIPPEDSTATEMENTCLIENTS", nwconnect);
                oCmdGetDetail.CommandType = CommandType.StoredProcedure;
                oCmdGetDetail = Util.SetTimeOut(oCmdGetDetail);
                oCmdGetDetail.Parameters.Add(new SqlParameter("@ClientId", SqlDbType.Int));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@HolderName", SqlDbType.VarChar, 100));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@ShortName", SqlDbType.VarChar, 16));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@Address", SqlDbType.VarChar, 50));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@Status", SqlDbType.VarChar, 1));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@CURRENTPAGE", SqlDbType.Int));
                oCmdGetDetail.Parameters.Add(new SqlParameter("@PAGESIZE", SqlDbType.Int));


                if (ClientId.Length == 0)
                    oCmdGetDetail.Parameters["@ClientId"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@ClientId"].Value = ClientId;

                if (HolderName.Length == 0)
                    oCmdGetDetail.Parameters["@HolderName"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@HolderName"].Value = HolderName;

                if (ShortName.Length == 0)
                    oCmdGetDetail.Parameters["@ShortName"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@ShortName"].Value = ShortName;

                if (Address.Length == 0)
                    oCmdGetDetail.Parameters["@Address"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@Address"].Value = Address;

                if (Status == "ALL")
                    oCmdGetDetail.Parameters["@Status"].Value = System.DBNull.Value;
                else
                    oCmdGetDetail.Parameters["@Status"].Value = Status;

                oCmdGetDetail.Parameters["@CURRENTPAGE"].Value = CurrentPage;
                oCmdGetDetail.Parameters["@PAGESIZE"].Value = PageSize;

                SqlParameter outParameter = new SqlParameter("@TOTALRECS", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdGetDetail.Parameters.Add(outParameter);

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGetDetail);
                oDbAdptr.Fill(DSGetDetail, "ClientWithoutStm");
                TotalRecs = (int)oCmdGetDetail.Parameters["@TotalRecs"].Value;

                return DSGetDetail;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + "[" + ex.StackTrace + "]";
                return null;
            }
        }
        public string MarkSkippedStatementClients(string UserId, string strCSV, string Reason)
        {
            string strOut = "";
            try
            {
                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmdSkipClient = new SqlCommand("PRC_TRN_MARKSKIPPEDSTATEMENTCLIENTS", nwconnect);
                oCmdSkipClient.CommandType = CommandType.StoredProcedure;
                oCmdSkipClient = Util.SetTimeOut(oCmdSkipClient);
                oCmdSkipClient.Parameters.Add(new SqlParameter("@USER_ID", SqlDbType.VarChar, 20));
                oCmdSkipClient.Parameters.Add(new SqlParameter("@CSV_SKIPCLIENTIDFLAG", SqlDbType.VarChar, 8000));
                oCmdSkipClient.Parameters.Add(new SqlParameter("@REASON", SqlDbType.VarChar, 256));

                oCmdSkipClient.Parameters["@USER_ID"].Value = UserId;
                oCmdSkipClient.Parameters["@CSV_SKIPCLIENTIDFLAG"].Value = strCSV;
                oCmdSkipClient.Parameters["@REASON"].Value = Reason;

                SqlParameter outParameter1 = new SqlParameter("@RETVAL", SqlDbType.Int);
                outParameter1.Direction = ParameterDirection.Output;
                oCmdSkipClient.Parameters.Add(outParameter1);

                SqlParameter outParameter2 = new SqlParameter("@RETMSG", SqlDbType.VarChar, 200);
                outParameter2.Direction = ParameterDirection.Output;
                oCmdSkipClient.Parameters.Add(outParameter2);
                oCmdSkipClient.ExecuteNonQuery();

                strOut = (string)oCmdSkipClient.Parameters["@RETMSG"].Value;
                return strOut;
            }
            catch (Exception ex)
            {
                return ex.Message;
            }
        }

        public DataSet GetExemptedClientsDetails()
        {
            try
            {
                string Querry = "";
                Querry = "SELECT E.CLIENT_ID,BCM.FIRST_HOLDER_NAME,E.ENTRY_BY,CONVERT(VARCHAR(10),E.ENTRY_ON,103) 'ENTRY_ON' FROM EXEMPTED_CLIENTS E join BO_CLIENT_MASTER BCM ON E.CLIENT_ID=BCM.CLIENT_ID";
                SqlCommand oCmdClientAccounts = new SqlCommand(Querry, this.mConnNSDL);
                oCmdClientAccounts.CommandType = CommandType.Text;
                DataSet ds = new DataSet();
                SqlDataAdapter dtApt = new SqlDataAdapter(oCmdClientAccounts);
                dtApt.Fill(ds, "ExemptedClients");

                return ds;
            }
            catch (Exception ex)
            {
                this.mLastError += ex.Message;
                return null;
            }
        }

        public bool ExemptClients(int ClientId, string UserId, string OpMode, ref string RetMsg)
        {

            System.Data.SqlClient.SqlCommand oCommand = new SqlCommand("PRC_Manage_GroupExemptions", this.dataConnectionNSDL);
            oCommand.CommandType = System.Data.CommandType.StoredProcedure;
            try
            {
                //				
                //				SqlParameter outParameter = new SqlParameter("@retValue",SqlDbType.Int);					
                //				outParameter.Direction = ParameterDirection.Output; 
                //				oCommand.Parameters.Add(outParameter);	
                oCommand.Parameters.Add(new SqlParameter("@ClientId", SqlDbType.Int));
                oCommand.Parameters.Add(new SqlParameter("@UserID", SqlDbType.VarChar, 8));
                oCommand.Parameters.Add(new SqlParameter("@OpMode", SqlDbType.Char, 1));

                //oCommand.Parameters.Add(new SqlParameter("@ClientId",SqlDbType.Int));				
                if (ClientId == 0)
                    oCommand.Parameters["@ClientId"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@ClientId"].Value = ClientId;

                if (UserId == "")
                    oCommand.Parameters["@UserID"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@UserID"].Value = UserId;

                if (OpMode == "")
                    oCommand.Parameters["@OpMode"].Value = System.DBNull.Value;
                else
                    oCommand.Parameters["@OpMode"].Value = OpMode;

                SqlParameter outParameter = new SqlParameter("@RetValue", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCommand.Parameters.Add(outParameter);

                outParameter = new SqlParameter("@RetMsg", SqlDbType.VarChar, 255);
                outParameter.Direction = ParameterDirection.Output;
                oCommand.Parameters.Add(outParameter);

                DataSet ds = new DataSet();
                SqlDataAdapter dtApt = new SqlDataAdapter(oCommand);
                dtApt.Fill(ds);
                RetMsg = oCommand.Parameters["@RetMsg"].Value.ToString();

                //oCommand.ExecuteNonQuery();				
                //int ProcRetVal = System.Int32.Parse(oCommand.Parameters["@retValue"].Value.ToString());
                return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                RetMsg = ex.Message;
                return false;
            }

        }

        public bool SaveScannedSlipDetails(eDPBOS.NSDL.SlipDetails oSlip)
        {
            try
            {
                SqlCommand oCmdScanedSlip = new SqlCommand("prcAddModifyScanSlips", this.mConnNSDL);
                oCmdScanedSlip.Connection = this.mConnNSDL;

                oCmdScanedSlip.CommandType = CommandType.StoredProcedure;
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@instruction_code", SqlDbType.VarChar, 2));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_series", SqlDbType.VarChar, 8));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_no", SqlDbType.Decimal));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_image", SqlDbType.Image));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@scan_by", SqlDbType.VarChar, 8));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@scan_on", SqlDbType.DateTime));

                oCmdScanedSlip.Parameters.Add(new SqlParameter("@AUTHORIZED_BY", SqlDbType.VarChar, 8));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@AUTHORIZED_ON", SqlDbType.DateTime));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@REMARKS", SqlDbType.DateTime));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@STATUS", SqlDbType.SmallInt));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@operation", SqlDbType.Char));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slip_id", SqlDbType.Int));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@ImageFileName", SqlDbType.VarChar, 50));

                SqlParameter outParameter = new SqlParameter("@RetVal", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdScanedSlip.Parameters.Add(outParameter);

                outParameter = new SqlParameter("@RetMsg", SqlDbType.VarChar, 255);
                outParameter.Direction = ParameterDirection.Output;
                oCmdScanedSlip.Parameters.Add(outParameter);
                if (oSlip.InstCode != "")
                {
                    oCmdScanedSlip.Parameters["@instruction_code"].Value = oSlip.InstCode;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@instruction_code"].Value = System.DBNull.Value;
                }
                if (oSlip.SlipSeries != "")
                {
                    oCmdScanedSlip.Parameters["@slip_series"].Value = oSlip.SlipSeries;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@slip_series"].Value = System.DBNull.Value;
                }
                if (oSlip.SlipNo != 0)
                {
                    oCmdScanedSlip.Parameters["@slip_no"].Value = oSlip.SlipNo;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@slip_no"].Value = System.DBNull.Value;
                }
                if (oSlip.SigBytes != null)
                    oCmdScanedSlip.Parameters["@slip_image"].Value = oSlip.SigBytes;
                else
                    oCmdScanedSlip.Parameters["@slip_image"].Value = System.DBNull.Value;
                if (oSlip.ScanBy != "")
                {
                    oCmdScanedSlip.Parameters["@scan_by"].Value = oSlip.ScanBy;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@scan_by"].Value = System.DBNull.Value;
                }
                if (oSlip.ScanOn != System.DateTime.MinValue)
                {
                    oCmdScanedSlip.Parameters["@scan_on"].Value = oSlip.ScanOn;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@scan_on"].Value = System.DBNull.Value;
                }
                if (oSlip.AuthBy != "")
                {
                    oCmdScanedSlip.Parameters["@AUTHORIZED_BY"].Value = oSlip.AuthBy;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@AUTHORIZED_BY"].Value = System.DBNull.Value;
                }
                if (oSlip.AuthOn != System.DateTime.MinValue)
                {
                    oCmdScanedSlip.Parameters["@AUTHORIZED_ON"].Value = oSlip.AuthOn;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@AUTHORIZED_ON"].Value = System.DBNull.Value;
                }
                if (oSlip.Remarks != "")
                {
                    oCmdScanedSlip.Parameters["@REMARKS"].Value = oSlip.Remarks;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@REMARKS"].Value = System.DBNull.Value;
                }
                if (oSlip.Status != 0)
                {
                    oCmdScanedSlip.Parameters["@STATUS"].Value = oSlip.Status;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@STATUS"].Value = System.DBNull.Value;
                }
                if (oSlip.Operation != "")
                {
                    oCmdScanedSlip.Parameters["@operation"].Value = oSlip.Operation;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@operation"].Value = System.DBNull.Value;
                }
                if (oSlip.SlipId != 0)
                {
                    oCmdScanedSlip.Parameters["@slip_id"].Value = oSlip.SlipId;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@slip_id"].Value = System.DBNull.Value;
                }
                if (oSlip.ImageFileName != "")
                {
                    oCmdScanedSlip.Parameters["@ImageFileName"].Value = oSlip.ImageFileName;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@ImageFileName"].Value = System.DBNull.Value;
                }

                oCmdScanedSlip.ExecuteNonQuery();

                int RetVal = System.Int32.Parse(oCmdScanedSlip.Parameters["@RetVal"].Value.ToString());
                string RetMsg = oCmdScanedSlip.Parameters["@RetMsg"].Value.ToString();
                this.mLastError = RetMsg;
                if (RetVal == 0)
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
                this.mLastError = "AccountManager : " + ex.Message;
                return false;
            }
        }


        public System.Data.DataSet SearchScannedSlipDetails(string Instcode, string Slipseries, Decimal Slipnofrom,
            Decimal Slipnoto, DateTime Scanonfrom, DateTime Scanonto, string Scannedby, DateTime ExecutionDateFrom, DateTime ExecutionDateTo, int Status, int currentPage, int pageSize,
            ref int totalRecs)
        {
            try
            {
                SqlCommand oCmdScanedSlip = new SqlCommand("Get_scannedslips_Deatails", this.mConnNSDL);
                oCmdScanedSlip.Connection = this.mConnNSDL;

                oCmdScanedSlip.CommandType = CommandType.StoredProcedure;
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@instcode", SqlDbType.VarChar, 3));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slipseries", SqlDbType.VarChar, 8));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slipnofrom", SqlDbType.Decimal));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@slipnoto", SqlDbType.Decimal));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@scanonfrom", SqlDbType.DateTime));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@scannedby", SqlDbType.VarChar));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@scanonto", SqlDbType.DateTime));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@ExecDateFrom", SqlDbType.DateTime));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@ExecDateTo", SqlDbType.DateTime));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@Status", SqlDbType.Int));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@CurrentPage", SqlDbType.Int));
                oCmdScanedSlip.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));

                if (Instcode != "")
                {
                    oCmdScanedSlip.Parameters["@instcode"].Value = Instcode;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@instcode"].Value = System.DBNull.Value;
                }
                if (Slipseries != "")
                {
                    oCmdScanedSlip.Parameters["@slipseries"].Value = Slipseries;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@slipseries"].Value = System.DBNull.Value;
                }
                if (Slipnofrom != 0)
                {
                    oCmdScanedSlip.Parameters["@slipnofrom"].Value = Slipnofrom;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@slipnofrom"].Value = System.DBNull.Value;
                }
                if (Slipnoto != 0)
                {
                    oCmdScanedSlip.Parameters["@slipnoto"].Value = Slipnoto;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@slipnoto"].Value = System.DBNull.Value;
                }
                if (Scanonfrom != System.DateTime.MinValue)
                {
                    oCmdScanedSlip.Parameters["@scanonfrom"].Value = Scanonfrom;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@scanonfrom"].Value = System.DBNull.Value;
                }
                if (Scanonto != System.DateTime.MinValue)
                {
                    oCmdScanedSlip.Parameters["@scanonto"].Value = Scanonto;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@scanonto"].Value = System.DBNull.Value;
                }
                if (Scannedby != "")
                {
                    oCmdScanedSlip.Parameters["@scannedby"].Value = Scannedby;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@scannedby"].Value = System.DBNull.Value;
                }
                /// Execution Date From and To		
                if (ExecutionDateFrom != System.DateTime.MinValue)
                    oCmdScanedSlip.Parameters["@ExecDateFrom"].Value = ExecutionDateFrom;
                else
                    oCmdScanedSlip.Parameters["@ExecDateFrom"].Value = System.DBNull.Value;
                if (ExecutionDateTo != System.DateTime.MinValue)
                    oCmdScanedSlip.Parameters["@ExecDateTo"].Value = ExecutionDateTo;
                else
                    oCmdScanedSlip.Parameters["@ExecDateTo"].Value = System.DBNull.Value;

                ///
                if (Status != 0)
                {
                    oCmdScanedSlip.Parameters["@Status"].Value = Status;
                }
                else
                {
                    oCmdScanedSlip.Parameters["@Status"].Value = System.DBNull.Value;
                }

                oCmdScanedSlip.Parameters["@CurrentPage"].Value = currentPage;
                oCmdScanedSlip.Parameters["@pageSize"].Value = pageSize;

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdScanedSlip.Parameters.Add(outParameter);

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdScanedSlip);
                DataSet oDSScanedSlip = new DataSet();
                oDbAdptr.Fill(oDSScanedSlip);
                totalRecs = System.Int32.Parse(oCmdScanedSlip.Parameters["@TotalRecs"].Value.ToString());
                return (oDSScanedSlip);
            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                return null;
            }
        }
        /// Save IPV Details
        public bool SaveIPVDetails(eDPBOS.NSDL.IPVDetails oIPV)
        {
            try
            {
                SqlCommand oCmdIPV = new SqlCommand("PRC_MANAGE_IPV_DETAILS", this.mConn);
                oCmdIPV.Connection = this.mConn;

                oCmdIPV.CommandType = CommandType.StoredProcedure;
                oCmdIPV.Parameters.Add(new SqlParameter("@AcctId", SqlDbType.VarChar, 14));
                oCmdIPV.Parameters.Add(new SqlParameter("@ClientId", SqlDbType.VarChar, 8));
                oCmdIPV.Parameters.Add(new SqlParameter("@HolderIndicator", SqlDbType.VarChar, 1));
                oCmdIPV.Parameters.Add(new SqlParameter("@HolderName", SqlDbType.VarChar, 135));
                oCmdIPV.Parameters.Add(new SqlParameter("@IpvType", SqlDbType.VarChar, 3));
                oCmdIPV.Parameters.Add(new SqlParameter("@Pan", SqlDbType.VarChar, 10));
                oCmdIPV.Parameters.Add(new SqlParameter("@IpvImage", SqlDbType.Image));
                oCmdIPV.Parameters.Add(new SqlParameter("@EntryBy", SqlDbType.VarChar, 8));
                oCmdIPV.Parameters.Add(new SqlParameter("@EntryOn", SqlDbType.DateTime));
                oCmdIPV.Parameters.Add(new SqlParameter("@Remarks", SqlDbType.VarChar, 100));
                oCmdIPV.Parameters.Add(new SqlParameter("@OpId", SqlDbType.Char));
                //oCmdIPV.Parameters.Add(new SqlParameter("@IPV_IMAGE_FILE_NAME",SqlDbType.VarChar,50));

                SqlParameter outParameter = new SqlParameter("@RetVal", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdIPV.Parameters.Add(outParameter);

                outParameter = new SqlParameter("@RetMsg", SqlDbType.VarChar, 255);
                outParameter.Direction = ParameterDirection.Output;
                oCmdIPV.Parameters.Add(outParameter);
                if (oIPV.AcctId != "")
                {
                    oCmdIPV.Parameters["@AcctId"].Value = oIPV.AcctId;
                }
                else
                {
                    oCmdIPV.Parameters["@AcctId"].Value = System.DBNull.Value;
                }
                if (oIPV.ClientId != "")
                {
                    oCmdIPV.Parameters["@ClientId"].Value = oIPV.ClientId;
                }
                else
                {
                    oCmdIPV.Parameters["@ClientId"].Value = System.DBNull.Value;
                }
                if (oIPV.HolderIndicator != "")
                {
                    oCmdIPV.Parameters["@HolderIndicator"].Value = oIPV.HolderIndicator;
                }
                else
                {
                    oCmdIPV.Parameters["@HolderIndicator"].Value = System.DBNull.Value;
                }
                if (oIPV.HolderName != "")
                {
                    oCmdIPV.Parameters["@HolderName"].Value = oIPV.HolderName;
                }
                else
                {
                    oCmdIPV.Parameters["@HolderName"].Value = System.DBNull.Value;
                }
                if (oIPV.IPVType != "")
                {
                    oCmdIPV.Parameters["@IPVType"].Value = oIPV.IPVType;
                }
                else
                {
                    oCmdIPV.Parameters["@IPVType"].Value = System.DBNull.Value;
                }
                if (oIPV.PAN != "")
                {
                    oCmdIPV.Parameters["@Pan"].Value = oIPV.PAN;
                }
                else
                {
                    oCmdIPV.Parameters["@Pan"].Value = System.DBNull.Value;
                }
                if (oIPV.SigBytes != null)
                    oCmdIPV.Parameters["@IpvImage"].Value = oIPV.SigBytes;
                else
                    oCmdIPV.Parameters["@IpvImage"].Value = System.DBNull.Value;
                if (oIPV.EntryBy != "")
                {
                    oCmdIPV.Parameters["@EntryBy"].Value = oIPV.EntryBy;
                }
                else
                {
                    oCmdIPV.Parameters["@EntryBy"].Value = System.DBNull.Value;
                }
                if (oIPV.EntryOn != System.DateTime.MinValue)
                {
                    oCmdIPV.Parameters["@EntryOn"].Value = oIPV.EntryOn;
                }
                else
                {
                    oCmdIPV.Parameters["@EntryOn"].Value = System.DBNull.Value;
                }

                if (oIPV.Remarks != "")
                {
                    oCmdIPV.Parameters["@Remarks"].Value = oIPV.Remarks;
                }
                else
                {
                    oCmdIPV.Parameters["@Remarks"].Value = System.DBNull.Value;
                }

                if (oIPV.OpID != "")
                {
                    oCmdIPV.Parameters["@OpId"].Value = oIPV.OpID;
                }
                else
                {
                    oCmdIPV.Parameters["@OpId"].Value = System.DBNull.Value;
                }
                /*if(oIPV.IPVImageFileName!= "")
				{
					oCmdIPV.Parameters["@IPV_IMAGE_FILE_NAME"].Value =oIPV.IPVImageFileName;
				}
				else
				{
					oCmdIPV.Parameters["@IPV_IMAGE_FILE_NAME"].Value =System.DBNull.Value;
				}
				*/
                oCmdIPV.ExecuteNonQuery();

                int RetVal = System.Int32.Parse(oCmdIPV.Parameters["@RetVal"].Value.ToString());
                string RetMsg = oCmdIPV.Parameters["@RetMsg"].Value.ToString();
                this.mLastError = RetMsg;
                if (RetVal == 0)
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
                this.mLastError = "AccountManager : " + ex.Message;
                return false;
            }
        }

        /// Get IPV Image	
        public DataSet GetIPVPhotoImage(string sAcctId, string sHolderIndicator, string sPAN)
        {
            try
            {
                SqlConnection oConn = this.mConn;
                SqlCommand oCommand = new SqlCommand();
                oCommand.Connection = oConn;

                if (sHolderIndicator != "-1")
                {
                    oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,PAN,HOLDER_INDICATOR,HOLDER_NAME,HOLDER_IPV_IMAGE,IPV_TYPE,REMARK,ENTRY_BY,ENTRY_ON FROM IPV_MASTER WHERE  (ACCT_ID =  @ACCT_ID OR @ACCT_ID IS NULL ) AND (PAN= @PAN OR @PAN IS NULL) AND (HOLDER_INDICATOR = @HolderIndicator )";
                }
                else
                {
                    oCommand.CommandText = "SELECT ACCT_ID,CLIENT_ID,PAN,HOLDER_INDICATOR,HOLDER_NAME,HOLDER_IPV_IMAGE,IPV_TYPE,REMARK,ENTRY_BY,ENTRY_ON FROM IPV_MASTER WHERE  (ACCT_ID =  @ACCT_ID OR @ACCT_ID IS NULL ) AND (PAN= @PAN OR @PAN IS NULL)";
                }
                System.Data.SqlClient.SqlParameter oParam = null;
                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@ACCT_ID";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = sAcctId;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@HolderIndicator";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 1;
                oParam.Value = sHolderIndicator;
                oCommand.Parameters.Add(oParam);

                oParam = new System.Data.SqlClient.SqlParameter();
                oParam.ParameterName = "@PAN";
                oParam.SqlDbType = System.Data.SqlDbType.VarChar;
                oParam.Size = 14;
                oParam.Value = sPAN;
                oCommand.Parameters.Add(oParam);

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCommand);
                DataSet oDSIPVDtls = new DataSet();
                oDbAdptr.Fill(oDSIPVDtls);
                return (oDSIPVDtls);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve In_Person Verification details";
                return null;
            }
        }

        public DataSet GetIPVImage(string sAcctId, string sPAN)
        {
            try
            {

                SqlCommand oCmdIPV = new SqlCommand("PRC_VIEW_IPV_DETAILS", this.mConn);
                oCmdIPV.Connection = this.mConn;

                oCmdIPV.CommandType = CommandType.StoredProcedure;
                oCmdIPV.Parameters.Add(new SqlParameter("@AcctId", SqlDbType.VarChar, 14));
                oCmdIPV.Parameters.Add(new SqlParameter("@PAN", SqlDbType.VarChar, 100));

                if (sAcctId != "")
                {
                    oCmdIPV.Parameters["@AcctId"].Value = sAcctId;
                }
                else
                    oCmdIPV.Parameters["@AcctId"].Value = System.DBNull.Value;

                if (sPAN != "")
                {
                    oCmdIPV.Parameters["@PAN"].Value = sPAN;
                }
                else
                    oCmdIPV.Parameters["@PAN"].Value = System.DBNull.Value;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdIPV);
                DataSet oDSIPVDtls = new DataSet();
                oDbAdptr.Fill(oDSIPVDtls);
                return (oDSIPVDtls);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve In_Person Verification details";
                return null;
            }
        }

        /// Search IPV Details
        public System.Data.DataSet SearchIPVDetails(string sAcctId, string sClientId, string sPAN, string sIpvType,
                string sIpvPerformed, DateTime dFromDate, DateTime dToDate, int currentPage, int pageSize, ref int totalRecs)
        {
            try
            {
                SqlCommand oCmdIPV = new SqlCommand("PRC_GET_IPV_DETAILS", this.mConn);
                oCmdIPV.Connection = this.mConn;

                oCmdIPV.CommandType = CommandType.StoredProcedure;
                oCmdIPV.Parameters.Add(new SqlParameter("@AcctId", SqlDbType.VarChar, 14));
                oCmdIPV.Parameters.Add(new SqlParameter("@ClientId", SqlDbType.VarChar, 8));
                oCmdIPV.Parameters.Add(new SqlParameter("@Pan", SqlDbType.VarChar, 30));
                oCmdIPV.Parameters.Add(new SqlParameter("@IpvType", SqlDbType.VarChar, 3));
                oCmdIPV.Parameters.Add(new SqlParameter("@IpvPerformed", SqlDbType.VarChar, 1));
                oCmdIPV.Parameters.Add(new SqlParameter("@CapturedOnFromDate", SqlDbType.DateTime));
                oCmdIPV.Parameters.Add(new SqlParameter("@CapturedOnToDate", SqlDbType.DateTime));
                oCmdIPV.Parameters.Add(new SqlParameter("@CurrentPage", SqlDbType.Int));
                oCmdIPV.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));

                if (sAcctId != "")
                {
                    oCmdIPV.Parameters["@AcctId"].Value = sAcctId;
                }
                else
                {
                    oCmdIPV.Parameters["@AcctId"].Value = System.DBNull.Value;
                }
                if (sClientId != "")
                {
                    oCmdIPV.Parameters["@ClientId"].Value = sClientId;
                }
                else
                {
                    oCmdIPV.Parameters["@ClientId"].Value = System.DBNull.Value;
                }
                if (sPAN != "")
                {
                    oCmdIPV.Parameters["@Pan"].Value = sPAN;
                }
                else
                {
                    oCmdIPV.Parameters["@Pan"].Value = System.DBNull.Value;
                }
                if (sIpvType != "")
                {
                    oCmdIPV.Parameters["@IpvType"].Value = sIpvType;
                }
                else
                {
                    oCmdIPV.Parameters["@IpvType"].Value = System.DBNull.Value;
                }
                if (sIpvPerformed != "")
                {
                    oCmdIPV.Parameters["@IpvPerformed"].Value = sIpvPerformed;
                }
                else
                {
                    oCmdIPV.Parameters["@IpvPerformed"].Value = System.DBNull.Value;
                }

                if (dFromDate != System.DateTime.MinValue)
                {
                    oCmdIPV.Parameters["@CapturedOnFromDate"].Value = dFromDate;
                }
                else
                {
                    oCmdIPV.Parameters["@CapturedOnFromDate"].Value = System.DBNull.Value;
                }
                if (dToDate != System.DateTime.MinValue)
                {
                    oCmdIPV.Parameters["@CapturedOnToDate"].Value = dToDate;
                }
                else
                {
                    oCmdIPV.Parameters["@CapturedOnToDate"].Value = System.DBNull.Value;
                }

                oCmdIPV.Parameters["@CurrentPage"].Value = currentPage;
                oCmdIPV.Parameters["@pageSize"].Value = pageSize;

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmdIPV.Parameters.Add(outParameter);

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdIPV);
                DataSet oDSIPVDtls = new DataSet();
                oDbAdptr.Fill(oDSIPVDtls);
                totalRecs = System.Int32.Parse(oCmdIPV.Parameters["@TotalRecs"].Value.ToString());
                return (oDSIPVDtls);
            }
            catch (Exception ex)
            {
                this.mLastError = "AccountManager : " + ex.Message;
                return null;
            }
        }

        public DataSet GetGroupDtls()
        {
            try
            {
                SqlCommand oCmdGroup = new SqlCommand("PRC_GET_GROUPDETAILS", this.mConnNSDL);
                oCmdGroup.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet oDSGroup = new DataSet();
                oDbAdptr.Fill(oDSGroup);
                return (oDSGroup);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve group name details from DeMATrix Email DB, " + ex.Message;
                return null;
            }
        }

        //byp 29 nov
        public DataSet GetTemplates()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand("PRC_AE_GetTemplateTagNames", this.mConnNSDL);
                oCmdGroup.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve TemplateTagName, " + ex.Message;
                return null;
            }



        }
        //byp  6 dec

        public DataSet Search()
        {

            string RetVal;
            string RetMsg = "";
            try
            {
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                


                SqlConnection nwconnect = this.mConnNSDL;
                SqlCommand oCmd = new SqlCommand("PRC_AE_ManageTemplatesWebDematrix", nwconnect);
                oCmd.CommandType = CommandType.StoredProcedure;
                oCmd.Connection = nwconnect;
                

               
                oCmd.Parameters.AddWithValue("@TemplateName", System.DBNull.Value);
                oCmd.Parameters.AddWithValue("@EmailSubject", System.DBNull.Value);
                oCmd.Parameters.AddWithValue("@BodyText", System.DBNull.Value);
                oCmd.Parameters.AddWithValue("@OMode", "Search");
                oCmd.Parameters.AddWithValue("@UserId", System.DBNull.Value);
                oCmd.Parameters.AddWithValue("@TEMPLATE_NAME", System.DBNull.Value);
                SqlParameter outParameter = new SqlParameter("@RetVal", SqlDbType.VarChar);

                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 100;
                oCmd.Parameters.Add(outParameter);


                SqlParameter outParameter1 = new SqlParameter("@RetMsg", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 100;
                oCmd.Parameters.Add(outParameter1);

             

                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);



            }
            catch (Exception Ex)
            {
                return null;
            }
           
        }

        public DataSet Search1()
        {
            
            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "SELECT * FROM DEMATRIX_EMAIL.dbo.SCHEDULER_EMAIL_TEMPLATE_DETAILS";
                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve TemplateTagName, " + ex.Message;
                return null;
            }

        }

        //byp 15 april
        public DataSet GetGridFields()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "select IMPORT_TYPE_CODE,IMPORT_FLAG AS STATUS,IMPORTED_ON,IMPORT_FILENAME,REMARKS,FILE_TYPE as Report_Type from IMPORT_SESSION_HEADER ";
                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }


      

        //byp 15 april
        //public DataSet GetGridFieldsCurrentDated(string Status, string Import_typeCode, string File_Type, DateTime dtform, DateTime dtto, string mode)
        //{

        //    try
        //    {
        //        SqlCommand oCmdGroup = new SqlCommand();
        //        oCmdGroup.CommandText = "select IMPORT_FILENAME,IMPORT_FILEPATH,FILE_TYPE from IMPORT_SESSION_HEADER where IMPORTED_ON between @Param_Date1" ;
        //        oCmdGroup.Connection = this.mConnNSDL;
        //        SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
        //        DataSet dsTemplates;
        //        dsTemplates = new DataSet();
        //        oDbAdptr.Fill(dsTemplates);
        //        return (dsTemplates);
        //    }
        //    catch (Exception ex)
        //    {
        //        this.mLastError = "Failed to retrieve Details, " + ex.Message;
        //        return null;
        //    }

        //}


        //byp 15 april
        public DataSet GetddlFileName()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                //oCmdGroup.CommandText = "select DISTINCT IMPORT_FILENAME,IMPORT_TYPE_CODE from IMPORT_SESSION_HEADER";

               // oCmdGroup.CommandText = "select DISTINCT IMPORT_TYPE_CODE from IMPORT_SESSION_HEADER";

                oCmdGroup.CommandText = "select DISTINCT IMPORT_TYPE_CODE from IMPORT_SESSION_HEADER where  IMPORT_TYPE_CODE != ''";

                



                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }

        //byp export
        public DataSet GetddlFileNameExport()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
               
                oCmdGroup.CommandText = "select DISTINCT EXPORT_TYPE_CODE from EXPORT_SESSION_HEADER";


                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }

        //byp export
        public DataSet GetddlBatchNoExport()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();

                oCmdGroup.CommandText = "select DISTINCT EXPORT_ATTRIBUTES from EXPORT_SESSION_HEADER where EXPORT_ATTRIBUTES!='' ";


                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }
        //byp 15 april
        public DataSet GetddlReportTypes()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                //oCmdGroup.CommandText = "select DISTINCT FILE_TYPE,IMPORT_TYPE_CODE from IMPORT_SESSION_HEADER";
				oCmdGroup.CommandText = "select DISTINCT FILE_TYPE from IMPORT_SESSION_HEADER where FILE_TYPE is not null";

                //oCmdGroup.CommandText = "select DISTINCT FILE_TYPE from IMPORT_SESSION_HEADER";
                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }

        //byp 15 april
        public DataSet GetddlReportTypeExports()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
               
                //oCmdGroup.CommandText = "select DISTINCT EXPORT_TYPE_CODE from EXPORT_SESSION_HEADER";
                oCmdGroup.CommandText = "select DISTINCT File_Type, TYPE_CODE from stp_export_master";

                
                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }


        //byp std
        public DataSet GetFieldsdata6(string Status, string Import_typeCode, string File_Type, DateTime dtform, DateTime dtto, string mode)
        {
            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "PRC_STPDashbord1";
                oCmdGroup.Connection = this.mConnNSDL;
                oCmdGroup.CommandType = CommandType.StoredProcedure;
                oCmdGroup.Parameters.Add(new SqlParameter("@Status", SqlDbType.Char,1));
                if (Status != "ALL" || Status != "")
                    oCmdGroup.Parameters["@Status"].Value = Status;
                else
                    oCmdGroup.Parameters["@Status"].Value = System.DBNull.Value;
                oCmdGroup.Parameters.Add(new SqlParameter("@Import_typeCode", SqlDbType.VarChar,50));
                if (Import_typeCode != "ALL" || Import_typeCode != " ")
                    oCmdGroup.Parameters["@Import_typeCode"].Value = Import_typeCode;
                else
                    oCmdGroup.Parameters["@Import_typeCode"].Value = System.DBNull.Value;
                oCmdGroup.Parameters.Add(new SqlParameter("@File_Type", SqlDbType.VarChar,50));
                if (File_Type != "ALL" || File_Type != " ")
                    oCmdGroup.Parameters["@File_Type"].Value = File_Type;
                else
                    oCmdGroup.Parameters["@File_Type"].Value = System.DBNull.Value;

                oCmdGroup.Parameters.Add(new SqlParameter("@Date1", SqlDbType.DateTime));
                if (dtform == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date1"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date1"].Value = Convert.ToDateTime(dtform).ToString("yyyy-MM-dd");
                oCmdGroup.Parameters.Add(new SqlParameter("@Date2", SqlDbType.DateTime));
                if (dtto == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date2"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date2"].Value = Convert.ToDateTime(dtto).ToString("yyyy-MM-dd");

                oCmdGroup.Parameters.Add(new SqlParameter("@Mode", SqlDbType.NVarChar, 20));
                    oCmdGroup.Parameters["@Mode"].Value = mode;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }
        //byp std

        //byp std
        public DataSet GetFieldsdatas7(string Status, string Batch_No, string Export_Type, DateTime dtform, DateTime dtto, string mode)
        {
            try
            {
                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "PRC_STPDashbordExport";
                oCmdGroup.Connection = this.mConnNSDL;
                oCmdGroup.CommandType = CommandType.StoredProcedure;

                oCmdGroup.Parameters.Add(new SqlParameter("@Status", SqlDbType.Char, 1));
                if (Status != "ALL" || Status != "")
                    oCmdGroup.Parameters["@Status"].Value = Status;
                else
                    oCmdGroup.Parameters["@Status"].Value = System.DBNull.Value;

                oCmdGroup.Parameters.Add(new SqlParameter("@Batch_No", SqlDbType.VarChar, 50));
                if (Batch_No != "ALL" || Batch_No != " ")
                    oCmdGroup.Parameters["@Batch_No"].Value = Batch_No;
                else
                    oCmdGroup.Parameters["@Batch_No"].Value = System.DBNull.Value;


                oCmdGroup.Parameters.Add(new SqlParameter("@Export_Type", SqlDbType.VarChar, 50));
                if (Export_Type != "ALL" || Export_Type != " ")
                    oCmdGroup.Parameters["@Export_Type"].Value = Export_Type;
                else
                    oCmdGroup.Parameters["@Export_Type"].Value = System.DBNull.Value;



                oCmdGroup.Parameters.Add(new SqlParameter("@Date1", SqlDbType.DateTime));
                if (dtform == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date1"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date1"].Value = Convert.ToDateTime(dtform).ToString("yyyy-MM-dd");
                oCmdGroup.Parameters.Add(new SqlParameter("@Date2", SqlDbType.DateTime));
                if (dtto == System.DateTime.MinValue)
                    oCmdGroup.Parameters["@Date2"].Value = System.DBNull.Value;
                else
                    oCmdGroup.Parameters["@Date2"].Value = Convert.ToDateTime(dtto).ToString("yyyy-MM-dd");

                oCmdGroup.Parameters.Add(new SqlParameter("@Mode", SqlDbType.NVarChar, 20));
                oCmdGroup.Parameters["@Mode"].Value = mode;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }
        //byp std


        public System.Data.DataSet DSGetClientModificationAccountList(
            string clientName, string shortName, string branch, string FclientId, string TclientId,
            string status, System.DateTime fromDate, System.DateTime toDate, string ModificationFor,
            string ModificationForFlag, bool ind, bool corp, bool cm, string AppType, int AcctType,
            int AcctSubType, string USERNAME, int currentPage, int pageSize, string Modification_Action, ref int totalRecs)

        {
            System.Data.DataTable oDTClientAccounts =
                new System.Data.DataTable();
            string query = "";
            try
            {
                SqlCommand oCmd = new SqlCommand();

                oCmd.CommandText = "PRC_CLI_MOD_SearchModifiedRecords";

                oCmd.Connection = this.mConnNSDL;

                oCmd.CommandType = CommandType.StoredProcedure;


                /*@clientName ,	@shortName ,@clientId ,	@status ,@fromDate,
				*@toDate ,@currentPage ,@pageSize ,@sessionUser,@TotalRecs 
				*/

                oCmd.CommandTimeout = 600;

                //if(branch.Trim() =="") {branch = "%";}
                //if(clientName.Trim() =="") { clientName="%";}
                //if(shortName.Trim()=="") { shortName="%";}
                //if(clientId.Trim()=="") { clientId="%";}
                //if(AccountId.Trim()=="") {AccountId = "%";} 
                //if(TradingID.Trim() =="") { TradingID="%";}

                /*clientName = clientName.Replace("*","%");
				shortName = shortName.Replace("*","%") ; 

				clientId = clientId.Replace("*","%") ; 
				AccountId  = AccountId.Replace("*","%"); 
				TradingID = TradingID.Replace("*","%");


				clientName = clientName.Replace("?","_");
				shortName = shortName.Replace("?","_") ; 
				clientId = clientId.Replace("?","_") ; 
				AccountId  =  AccountId.Replace("?", "_") ; 
				TradingID  =  TradingID.Replace("?", "_") ; 

				sLocId = sLocId.Replace("*","%"); 
				sLocId = sLocId.Replace("?","_");
				sLocId = sLocId.Replace("'","");*/


                //				clientName = clientName.Replace("'","");
                //				shortName = shortName.Replace("'","") ; 
                //				clientId = clientId.Replace("'","") ; 	
                //				AccountId = AccountId.Replace("'",""); 

                oCmd.Parameters.Add(new SqlParameter("@FromClientId", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@ToClientId", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@BranchCode", SqlDbType.VarChar, 6));
                oCmd.Parameters.Add(new SqlParameter("@clientName", SqlDbType.VarChar, 135));
                oCmd.Parameters.Add(new SqlParameter("@shortName", SqlDbType.VarChar, 50));
                oCmd.Parameters.Add(new SqlParameter("@status", SqlDbType.VarChar, 8000));
                oCmd.Parameters.Add(new SqlParameter("@AccountType", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@AccountSubtype", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@FromModificationDate", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@ToModificationDate", SqlDbType.DateTime));
                oCmd.Parameters.Add(new SqlParameter("@ModificationFor", SqlDbType.VarChar, 135));
                oCmd.Parameters.Add(new SqlParameter("@ModificationForFlag", SqlDbType.VarChar, 1));
                oCmd.Parameters.Add(new SqlParameter("@ind", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@corp", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@cm", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@currentPage", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@pageSize", SqlDbType.Int));
                oCmd.Parameters.Add(new SqlParameter("@ApplicationId", SqlDbType.VarChar, 20));
                oCmd.Parameters.Add(new SqlParameter("@USERNAME", SqlDbType.VarChar, 8));
                oCmd.Parameters.Add(new SqlParameter("@Modification_Action", SqlDbType.VarChar, 1));
                //oCmd.Parameters.Add(new SqlParameter("@StatusNew",SqlDbType.VarChar,8000));
                //statusCode

                SqlParameter outParameter = new SqlParameter("@TotalRecs", SqlDbType.Int);
                outParameter.Direction = ParameterDirection.Output;
                oCmd.Parameters.Add(outParameter);

                if (FclientId != "")
                    oCmd.Parameters["@FromClientId"].Value = FclientId;
                else
                    oCmd.Parameters["@FromClientId"].Value = System.DBNull.Value;

                if (TclientId != "")
                    oCmd.Parameters["@ToClientId"].Value = TclientId;
                else
                    oCmd.Parameters["@ToClientId"].Value = System.DBNull.Value;

                if (branch != "")
                    oCmd.Parameters["@BranchCode"].Value = branch;
                else
                    oCmd.Parameters["@BranchCode"].Value = System.DBNull.Value;

                if (clientName != "")
                    oCmd.Parameters["@clientName"].Value = clientName;
                else
                    oCmd.Parameters["@clientName"].Value = System.DBNull.Value;

                if (shortName != "")
                    oCmd.Parameters["@shortName"].Value = shortName;
                else
                    oCmd.Parameters["@shortName"].Value = System.DBNull.Value;

                oCmd.Parameters["@status"].Value = System.DBNull.Value;

                if (status == "0")
                    oCmd.Parameters["@status"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@status"].Value = status.ToString();


                //oCmd.Parameters["@status"].Size =8000;
                if (fromDate == DateTime.MinValue)
                    oCmd.Parameters["@FromModificationDate"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@FromModificationDate"].Value = fromDate;
                if (toDate == DateTime.MinValue)
                    oCmd.Parameters["@ToModificationDate"].Value = System.DBNull.Value;
                else
                    oCmd.Parameters["@ToModificationDate"].Value = toDate;

                if (ModificationFor != "")
                    oCmd.Parameters["@ModificationFor"].Value = ModificationFor;
                else
                    oCmd.Parameters["@ModificationFor"].Value = System.DBNull.Value;

                if (ModificationForFlag != "")
                    oCmd.Parameters["@ModificationForFlag"].Value = ModificationForFlag;
                else
                    oCmd.Parameters["@ModificationForFlag"].Value = System.DBNull.Value;

                if (AppType != "ALL")
                    oCmd.Parameters["@ApplicationId"].Value = AppType;
                else
                    oCmd.Parameters["@ApplicationId"].Value = System.DBNull.Value;

                if (ind)
                    oCmd.Parameters["@ind"].Value = 1;
                else
                    oCmd.Parameters["@ind"].Value = 0;

                if (corp)
                    oCmd.Parameters["@corp"].Value = 1;
                else
                    oCmd.Parameters["@corp"].Value = 0;

                if (cm)
                    oCmd.Parameters["@cm"].Value = 1;
                else
                    oCmd.Parameters["@cm"].Value = 0;


                if (Modification_Action != "")
                    oCmd.Parameters["@Modification_Action"].Value = Modification_Action;
                else
                    oCmd.Parameters["@Modification_Action"].Value = System.DBNull.Value;

                oCmd.Parameters["@currentPage"].Value = currentPage;
                oCmd.Parameters["@pageSize"].Value = pageSize;

                if (AcctType == -1)
                {
                    oCmd.Parameters["@AccountType"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmd.Parameters["@AccountType"].Value = AcctType;
                }

                if (AcctSubType == -1)
                {
                    oCmd.Parameters["@AccountSubtype"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmd.Parameters["@AccountSubtype"].Value = AcctSubType;
                }

                if (USERNAME.Trim() == "")
                {
                    oCmd.Parameters["@USERNAME"].Value = System.DBNull.Value;
                }
                else
                {
                    oCmd.Parameters["@USERNAME"].Value = USERNAME;
                }
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
                DataSet oDSClientAccounts = new DataSet();
                oDbAdptr.Fill(oDSClientAccounts, "CLIENT_MOD");
                totalRecs = System.Int32.Parse(oCmd.Parameters["@TotalRecs"].Value.ToString());
                return (oDSClientAccounts);
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message + query;
                return (null);
            }


        }
        public bool getPOASignature(string POAId, string sSigPOAType, ref DataSet dsSign)
        {
            SqlCommand oCmd = new SqlCommand();
            try
            {

                oCmd.Connection = this.mConnNSDL;
                oCmd.CommandType = CommandType.Text;
                if (sSigPOAType.ToUpper() == "HOLDERPOA")
                {
                    oCmd.CommandText = "SELECT SIGNATURE FROM POA_SIGNATURE WHERE POA_ID=" + POAId;
                }
                else
                {
                    oCmd.CommandText = "SELECT SIGNATURE FROM SIGNATORY_SIGNATURE WHERE AUTH_SIGNATORY_ID=" + POAId;
                }
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmd);
                oDbAdptr.Fill(dsSign, "Sign");
                if (dsSign.Tables["Sign"].Rows.Count > 0 && dsSign.Tables["Sign"].Rows[0]["Signature"] != System.DBNull.Value)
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
                this.mLastError = ex.Message + oCmd.CommandText;
                return false;
            }
        }


        public bool UnReleaseAccount(string AccountId, ref string RetMsg)
        {
            try
            {
                SqlCommand cmd = new SqlCommand("UnReleaseAccount", this.dataConnectionNSDL);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add(new SqlParameter("@clientId", SqlDbType.NVarChar, 135));
                SqlParameter param = new SqlParameter("@retValue", SqlDbType.NVarChar, 135);
                param.Direction = ParameterDirection.Output;
                cmd.Parameters.Add(param);
                cmd.Parameters["@clientId"].Value = AccountId;

                cmd.ExecuteNonQuery();
                RetMsg = cmd.Parameters["@retValue"].Value.ToString();
                return true;
            }
            catch (Exception ex)
            {
                this.mLastError = ex.Message;
                return false;
            }
        }





        //byp 6 dec


        public bool initinfo()
        {
            try
            {
                SqlCommand oCommand = new SqlCommand();

                SqlDataReader oReader = null;
                //DataSet dsTemplates;






                SqlCommand oCmdGroup = new SqlCommand();
                oCmdGroup.CommandText = "SELECT * FROM DEMATRIX_EMAIL.dbo.SCHEDULER_EMAIL_TEMPLATE_DETAILS WHERE TEMPLATE_NAME=@TemplateName";

                oCmdGroup.Parameters.Add("@TemplateName", TemplateName);

                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);





                if (dsTemplates != null)
                {
                    if (dsTemplates.Tables.Count > 0)
                    {
                        if (dsTemplates.Tables[0].Rows.Count == 1)
                        {
                            TemplateName = dsTemplates.Tables[0].Rows[0]["TEMPLATE_NAME"].ToString();
                            Subject = dsTemplates.Tables[0].Rows[0]["EMAIL_SUBJECT"].ToString();
                            BodyText = dsTemplates.Tables[0].Rows[0]["EMAIL_BODY"].ToString();
                            boolIsError = true;
                        }
                        else
                        {
                            TemplateName = "";
                            Subject = "";
                            BodyText = "";
                        }
                    }
                    else
                    {
                        boolIsError = false;

                    }

                }

            }

            catch (Exception Ex)
            {
                boolIsError = false;

            }
            return boolIsError;
        }
       
      







        //byp 15 april
        public DataSet GetGridFieldsExported()
        {

            try
            {
                SqlCommand oCmdGroup = new SqlCommand();

                oCmdGroup.CommandText = "select e.FILE_TYPE as ExportType,EXPORT_FLAG AS STATUS,EXPORTED_ON, REMARKS as Error,EXPORT_ATTRIBUTES AS BatchNo from EXPORT_SESSION_HEADER es inner join stp_export_master e on e.Type_code = es.export_type_code";

                oCmdGroup.Connection = this.mConnNSDL;
                SqlDataAdapter oDbAdptr = new SqlDataAdapter(oCmdGroup);
                DataSet dsTemplates;
                dsTemplates = new DataSet();
                oDbAdptr.Fill(dsTemplates);
                return (dsTemplates);
            }
            catch (Exception ex)
            {
                this.mLastError = "Failed to retrieve Details, " + ex.Message;
                return null;
            }

        }






        //byp 10 dec
        public string PrepareCommand(string Mode, string TemplateName, string  Subject, string BodyText,string UserId)
        {
            string RetVal;
            string RetMsg = "";

            //TemplateName = txtTemplateName.Text.ToString();
            //Subject = txtSubject.Text.ToString();
            //BodyText = txtBodyText.Text.ToString();
            try
            {

                 UserId = UserId.Replace("?", "_");
                UserId = UserId.Replace("*", "%");


                SqlCommand oCommAcct = new SqlCommand("PRC_AE_ManageTemplatesWebDematrix", this.mConnNSDL);
                oCommAcct.CommandType = CommandType.StoredProcedure;

                oCommAcct.Connection = this.mConnNSDL;
                oCommAcct.Parameters.AddWithValue("@TemplateName", TemplateName);
                oCommAcct.Parameters.AddWithValue("@EmailSubject", Subject);
                oCommAcct.Parameters.AddWithValue("@BodyText", BodyText);

                oCommAcct.Parameters.AddWithValue("@OMode", Mode);


                oCommAcct.Parameters.AddWithValue("@UserId", UserId);

                SqlParameter outParameter = new SqlParameter("@RetVal", SqlDbType.VarChar);
                outParameter.Direction = ParameterDirection.Output;
                outParameter.Size = 100;
                oCommAcct.Parameters.Add(outParameter);


                SqlParameter outParameter1 = new SqlParameter("@RetMsg", SqlDbType.VarChar);
                outParameter1.Direction = ParameterDirection.Output;
                outParameter1.Size = 100;
                oCommAcct.Parameters.Add(outParameter1);

              
                oCommAcct.ExecuteNonQuery();

               

                return (RetVal = "true");

            }
            catch (Exception ex)
            {
                RetVal = "false";
                RetMsg = "Error occured  " + ex.Message;
                //this.mLastError += RetMsg;
                return (RetVal = "false");
            }
           

        }


    }
}


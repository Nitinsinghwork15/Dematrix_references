using System;

namespace eDPBOS.NSDL
{
	/// <summary>
	/// Summary description for Holder.
	/// </summary>
	public class Holder
	{
		public string HolderName ;
		public string PAN;
		public string FatherHusbandName ;
		public string MAPINid ;

        //byp
        public string PANFlag2ndholder;
        public string PANFlag3rdholder;

        public DateTime DOB;
		public string MobileNo ;

        //byp
        public string ISDCode;
        public string FinancialPANFlag = "";
        //public string SecondHolderPANFlag = "";        
        //public string ThirdHolderPANFlag = "";    

        public string GIncomeRange = "";     

        public string SMSFlag ;
		public string EMail ;
        public string AlternateEMail; 
		public string Address_Building ;
		public string Address_Street ;
		public string Address_Locality ;
		public string Address_City ;
		public string Address_Pin ;
		public string Address_Country;
		public string Address_Phone ;
        public string FinancialStatusSecHolder;
        public string FinancialStatusThrdHolder;
        public string FatcaTax ="";
        public string FatcaBirthofCountry ="";
        public string FatcaBirthofPlace ="";
        public string FatcaTINContry= "";
        public string FatcaTINNo= "";
        public string FatcaTINType= "";
        public string KYCRefNo = "";
        public string GSTIN = "";
        protected string mNameAsAadhar = "";
        protected string mShareAadharDetails = "";
        protected string mAadharVaultNo = "";
        public string mGender = "";
        public bool bGender = false;
        protected string mVID = "";

        public string NameAsAadhar
        {
            get { return this.mNameAsAadhar; }
            set { this.mNameAsAadhar = value; }
        }
        public string ShareAadharDetails
        {
            get { return this.mShareAadharDetails; }
            set { this.mShareAadharDetails = value; }
        }
        public string AadharVaultno
        {
            get { return this.mAadharVaultNo; }
            set { this.mAadharVaultNo = value; }
        }

        public string VID
        {
            get { return this.mVID; }
            set { this.mVID = value; }
        }

        public string Gender
        {
            get { return (this.mGender); }
            set { this.mGender = value; this.bGender = true; }
        }



        public Holder()
		{
			
		}
		public string getXML()
		{
			string ResponseXML = "";
			
			ResponseXML += "<FHNAME>"	+  this.FatherHusbandName	+ "</FHNAME>"  ;
			ResponseXML += "<NAME>"		+  this.HolderName	 		+ "</NAME>"  ;
			ResponseXML += "<PAN>"		+  this.PAN 				+ "</PAN>"  ;			
			ResponseXML += "<MAPIN>"	+  this.MAPINid 			+ "</MAPIN>"  ;			
			ResponseXML += "<MOBILE>"	+  this.MobileNo 			+ "</MOBILE>"  ;			
			ResponseXML += "<SMS>"		+  this.SMSFlag 			+ "</SMS>"  ;			
			ResponseXML += "<EMAIL>"	+  this.EMail 				+ "</EMAIL>"  ;
			ResponseXML += "<BUILDING>"	+  this.Address_Building 	+ "</BUILDING>"  ;			
			ResponseXML += "<STREET>"	+  this.Address_Street 		+ "</STREET>"  ;			
			ResponseXML += "<LOCALITY>"	+  this.Address_Locality 	+ "</LOCALITY>"  ;			
			ResponseXML += "<CITY>"		+  this.Address_City 		+ "</CITY>"  ;			
			ResponseXML += "<PIN>"		+  this.Address_Pin 		+ "</PIN>"  ;			
			ResponseXML += "<PHONE>"	+  this.Address_Phone 		+ "</PHONE>"  ;		
			ResponseXML += "<COUNTRY>"	+  this.Address_Country 		+ "</COUNTRY>"  ;

            //byp
            ResponseXML += "<ISDCode>" + this.ISDCode + "</ISDCode>";

            ResponseXML += "<PANFlag2ndholder>" + this.PANFlag2ndholder + "</PANFlag2ndholder>";
            ResponseXML += "<PANFlag3rdholder>" + this.PANFlag3rdholder + "</PANFlag3rdholder>";

            return (ResponseXML);
		}

	}
}

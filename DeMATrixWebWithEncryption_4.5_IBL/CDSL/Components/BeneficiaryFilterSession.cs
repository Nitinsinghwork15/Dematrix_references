using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace eDPBOS.CDSL.Components
{
    public class BeneficiaryFilterSession
    {
        public BeneficiaryFilterSession()
        {

        }

		public int PageNumber;
		public string FromClientId;
		public string ToClientId;
		public string StatusCode;
		public string FromDate;
		public string ToDate;
		public int PageSize;
		public string sBDOPId;
		public string command;
		public string AcctId;
	}
}
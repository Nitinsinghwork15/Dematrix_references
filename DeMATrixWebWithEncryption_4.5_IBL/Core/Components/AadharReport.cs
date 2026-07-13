using System;
using System.Data;
using System.Configuration;
using System.ComponentModel;
using System.Diagnostics;
using System.Data.SqlClient;
using ExcelExport;
using System.Globalization;
using eDPBOS.NSDL.Components;
using eDPBOS.CDSL.Components;
namespace eDPBOS.Core.Components
{
	public class AadharReport
	{
		public System.Data.SqlClient.SqlConnection oConn = null;

		/* GC
		 * SP name PRC_GET_ALL_AADHAR_IN_SYSTEM
		 @ClientID_From numeric(16,0)=null
		,@ClientID_To numeric(16,0)=null
		,@ModifiedDate_From datetime=null
		,@ModifiedDate_To datetime=null
		*/
		private Decimal _ClientIDFrom;
		private Decimal _ClientIDTo;
		private DateTime _ModifiedDateFrom;
		private DateTime _ModifiedDateTo;
		private string _StrModifiedDateFrom;
		private string _StrModifiedDateTo;

		public Decimal ClientIDFrom {get{return _ClientIDFrom; }set{_ClientIDFrom=value;}}
		public Decimal ClientIDTo {get{return _ClientIDTo; }set{_ClientIDTo=value;}}
		public DateTime ModifiedDateFrom {get{return _ModifiedDateFrom;}set{ _ModifiedDateFrom=value;}}
		public DateTime ModifiedDateTo {get{return _ModifiedDateTo;}set{ _ModifiedDateTo=value;}}
		public string StrModifiedDateFrom {get{return _StrModifiedDateFrom;}set{ _StrModifiedDateFrom=value;}}
		public string StrModifiedDateTo {get{return _StrModifiedDateTo;}set{ _StrModifiedDateTo=value;}}

		public System.Data.DataSet GetAadharReportData(ref string RetMsg)
		{
			try
			{
				DataSet ds= new DataSet();
				SqlConnection con = this.oConn;
				SqlCommand cmd= new SqlCommand("PRC_GET_ALL_AADHAR_IN_SYSTEM",con);
				cmd.CommandType=CommandType.StoredProcedure;
				SqlDataAdapter ad= new SqlDataAdapter(cmd);				
							
				cmd.Parameters.Add(new SqlParameter("@ClientID_From",SqlDbType.Decimal));
				cmd.Parameters.Add(new SqlParameter("@ClientID_To",SqlDbType.Decimal));
				cmd.Parameters.Add(new SqlParameter("@ModifiedDate_From",SqlDbType.DateTime));				
				cmd.Parameters.Add(new SqlParameter("@ModifiedDate_To",SqlDbType.DateTime));
				
				if (this.ModifiedDateFrom == DateTime.MinValue)
				{cmd.Parameters["@ModifiedDate_From"].Value =System.DBNull.Value;}
				else
				{cmd.Parameters["@ModifiedDate_From"].Value = this.ModifiedDateFrom;}
				
				if (this.ModifiedDateTo == DateTime.MinValue)
				{cmd.Parameters["@ModifiedDate_To"].Value =System.DBNull.Value;}
				else
				{cmd.Parameters["@ModifiedDate_To"].Value = this.ModifiedDateTo;}

				if(this.ClientIDFrom == -1)
				{cmd.Parameters["@ClientID_From"].Value = DBNull.Value;}
				else
				{cmd.Parameters["@ClientID_From"].Value = this.ClientIDFrom;}
				if(this.ClientIDTo == -1)
				{cmd.Parameters["@ClientID_To"].Value = DBNull.Value;}
				else
				{cmd.Parameters["@ClientID_To"].Value = this.ClientIDTo;}

				ad.Fill(ds);	
				if( ds == null || ds.Tables.Count == 0 ||ds.Tables[0].Rows.Count == 0 )
					RetMsg="No records";
				else
					RetMsg="SUCCESS";
				return ds;
			}
			catch(Exception ex)
			{	
				RetMsg="FAILURE : "+ ex.Message;
				throw ex;				
			}
		}
	}
}

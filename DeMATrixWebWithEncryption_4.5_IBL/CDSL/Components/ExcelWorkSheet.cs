using OfficeOpenXml;
using OfficeOpenXml.Drawing.Chart;
using OfficeOpenXml.Style;
using OfficeOpenXml.Table.PivotTable;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;

namespace eDPBOS.CDSL.Components
{
    public class ExcelWorkSheet
    {
        private ExcelPackage XL;
        private bool _IsSaved = false;
        public bool IsSaved
        {
            get
            {
                return _IsSaved;
            }
            set
            {
                _IsSaved = value;
            }
        }
        public ExcelWorkSheet()
        {
            XL = new ExcelPackage();
        }
        /// <summary>
        /// 		''' This Function gives CellAddress value by index Number Provided for Column and Row
        /// 		''' </summary>
        /// 		''' <param name="iColindex">ColumnIndex</param>
        /// 		''' <param name="iRowIndex">RowIndex</param>
        /// 		''' <returns>String</returns>
        /// 		''' <remarks></remarks>
        public static string GetExcelColumnByNumber(int iColindex, int iRowIndex)
        {
            int dividend = iColindex;
            string columnName = String.Empty;
            int modulo;

            while (dividend > 0)
            {
                modulo = (dividend - 1) % 26;
                columnName = Convert.ToChar(65 + modulo).ToString() + columnName;
                dividend = System.Convert.ToInt32((dividend - modulo) / 26);
            }

            return columnName + iRowIndex.ToString();
        }

        /// <summary>
        /// 		''' To Save Excel File by providing path
        /// 		''' </summary>
        /// 		''' <param name="Path"> Directory Path to save Excel file</param>
        public void Save(string Path)
        {
            // foreach( ExcelWorksheet sheet in  XL.Workbook.Worksheets.ToList() )
            // sheet.Cells[sheet.Dimension.Address].AutoFitColumns();

            FileInfo fInfo = new FileInfo(Path);
            XL.SaveAs(fInfo);
            IsSaved = true;
        }
        public bool FormatSheetHeader(ref ExcelRange Range)
        {
            Range.Style.Fill.PatternType = ExcelFillStyle.Solid;
            Range.Style.Fill.BackgroundColor.SetColor(System.Drawing.Color.Maroon);
            Range.Style.Font.Color.SetColor(System.Drawing.Color.White);
            Range.Style.VerticalAlignment = ExcelVerticalAlignment.Bottom;
            return true;
        }
        public bool FormatSheet(ref ExcelRange Range)
        {
            Range.Style.Border.Bottom.Style = ExcelBorderStyle.Thin;
            Range.Style.Border.Left.Style = ExcelBorderStyle.Thin;
            Range.Style.Border.Right.Style = ExcelBorderStyle.Thin;
            Range.Style.Border.Top.Style = ExcelBorderStyle.Thin;
            Range.Style.VerticalAlignment = ExcelVerticalAlignment.Top;
            return true;
        }
        /// <summary>
        /// 		'''Add DataTable to workbook as workSheet
        /// 		''' </summary>
        /// 		''' <param name="dt">Datatable to Add in SpreadSheet</param>
        /// 		''' <returns></returns>
        public ExcelRangeBase AddDataTable(DataTable dt)
        {
            Util.WriteTrace(HttpContext.Current.Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)HttpContext.Current.Session["USER_SESSION"]).UserId, "ExcelWorkSheet.cs", "Inside AddDataTable function of ExcelWorsheet Page");

            IsSaved = false;
            ExcelWorksheet ws = XL.Workbook.Worksheets.Add(dt.TableName);
            // For i As Integer = 0 To dt.Columns.Count - 1
            // dt.Columns(i).ColumnName = dt.Columns(i).ColumnName.Replace("_", " ")
            // Next
            var dataRange = ws.Cells["A1"].LoadFromDataTable(dt, true);
            var Header = dataRange.Worksheet.Cells["A1:" + GetExcelColumnByNumber(dt.Columns.Count, 1)];
            if (dt.Rows.Count > 0)
            {
                var detail = dataRange.Worksheet.Cells["A2:" + GetExcelColumnByNumber(dt.Columns.Count, dt.Rows.Count + 1)];
                FormatSheet(ref detail);
            }
            FormatSheetHeader(ref Header);
            return dataRange;
        }
        /// <summary>
		/// 		'''  Add DataTable to workbook as workSheet
		/// 		''' </summary>
		/// 		''' <param name="dt"> Datatable to Add in SpreadSheet</param>
		/// 		''' <param name="CellReference"> Cell Refrence from which Table will be started </param>
		/// 		''' <param name="SheetName"> Sheet Name </param>
		/// 		''' <returns></returns>
        public ExcelRangeBase AddDataTable(DataTable dt, string CellReference, string SheetName)
        {
            IsSaved = false;
            var ws = XL.Workbook.Worksheets.Where(x => x.Name == SheetName).FirstOrDefault();
            if (ws == null)
                ws = XL.Workbook.Worksheets.Add(SheetName);
            // For i As Integer = 0 To dt.Columns.Count - 1
            // dt.Columns(i).ColumnName = dt.Columns(i).ColumnName.Replace("_", " ")
            // Next
            var dataRange = ws.Cells["A1"].LoadFromDataTable(dt, true);
            var Header = dataRange.Worksheet.Cells["A1:" + GetExcelColumnByNumber(dt.Columns.Count, 1)];
            if (dt.Rows.Count > 0)
            {
                var detail = dataRange.Worksheet.Cells["A2:" + GetExcelColumnByNumber(dt.Columns.Count, dt.Rows.Count + 1)];
                FormatSheet(ref detail);
            }
            // var detail = dataRange.Worksheet.Cells["A2:" + GetExcelColumnByNumber(dt.Columns.Count, dt.Rows.Count+1)];
            FormatSheetHeader(ref Header);
            // FormatSheet(ref detail);
            return dataRange;
        }
        /// <summary>
		/// 		''' 
		/// 		''' </summary>
		/// 		''' <param name="dataRange"></param>
		/// 		''' <param name="tableName"></param>
		/// 		''' <param name="GroupByColumns"></param>
		/// 		''' <param name="SummaryColumns"></param>
        public void AddPivotTable(ExcelRangeBase dataRange, string tableName, List<string> GroupByColumns, ColumnLables[] SummaryColumns, int funCallCount)
        {
            Util.WriteTrace(HttpContext.Current.Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)HttpContext.Current.Session["USER_SESSION"]).UserId, "ExcelWorkSheet.cs", "Inside AddPivotTable function of ExcelWorsheet Page");

            IsSaved = false;

            string pageName = "Pivot-" + tableName + funCallCount;
            var wsPivot = XL.Workbook.Worksheets.Add(pageName);

            var pivotTable = wsPivot.PivotTables.Add(wsPivot.Cells["C3"], dataRange, "Pivot_" + tableName);
            pivotTable.ShowHeaders = true;
            pivotTable.UseAutoFormatting = true;
            pivotTable.ApplyWidthHeightFormats = true;
            pivotTable.ShowDrill = true;
            pivotTable.FirstHeaderRow = 1;
            // first row has headers
            pivotTable.FirstDataCol = 1;
            // first col of data
            pivotTable.FirstDataRow = 2;
            // first row of data
            foreach (string row in GroupByColumns)
            {
                var field = pivotTable.Fields[row];
                pivotTable.RowFields.Add(field);
                field.SubtotalTop = true;
                field.Sort = eSortType.Ascending;
            }

            foreach (ColumnLables column in SummaryColumns)
            {
                var field = pivotTable.Fields[column.CName];
                var result = pivotTable.DataFields.Add(field);
                result.Name = column.DName;
                result.Function = column.SFunction;
            }

            pivotTable.ColumGrandTotals = true;
            pivotTable.MultipleFieldFilters = true;
            pivotTable.DataOnRows = false;
        }

        public void CreatePivotWorksheet(ExcelRangeBase dataRange, string tableName, List<string> GroupByColumns, ColumnLables[] SummaryColumns)
        {
            Util.WriteTrace(HttpContext.Current.Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)HttpContext.Current.Session["USER_SESSION"]).UserId, "ExcelWorkSheet.cs", "Inside CreatePivotWorksheet function of ExcelWorsheet Page");

            IsSaved = false;

            string pageName = "Pivot-" + tableName ;
            var wsPivot = XL.Workbook.Worksheets.Add(pageName);

            var pivotTable = wsPivot.PivotTables.Add(wsPivot.Cells["C3"], dataRange, "Pivot_" + tableName);

            //ExcelRangeBase dataRange = dataWorksheet.Cells[dataWorksheet.Dimension.Address];
            //ExcelPivotTable pivotTable = pivotWorksheet.PivotTables.Add(pivotWorksheet.Cells[1, 1], dataRange, "pivotTable");

            pivotTable.RowGrandTotals = false;

            pivotTable.RowFields.Add(pivotTable.Fields["BO_STATUS_DESCRIPTION"]);
            //pivotTable.RowFields.Add(pivotTable.Fields["CLIENT_ID"])
            //    .AddNumericGrouping(0, 500000, 30);
            //☺pivotTable.RowFields.Add(pivotTable.Fields["FIRST_HOLDER_NAME"]);
            //pivotTable.RowFields.Add(pivotTable.Fields["FREEZE_ACTIVATION_DATE"]);
            //pivotTable.RowFields.Add(pivotTable.Fields["FREEZE_EXPIRY_DATE"]);

            var FIRST_HOLDER_NAME = pivotTable.DataFields.Add(pivotTable.Fields["FIRST_HOLDER_NAME"]);
            FIRST_HOLDER_NAME.Function = DataFieldFunctions.Count;
            var FREEZE_EXPIRY_DATE = pivotTable.DataFields.Add(pivotTable.Fields["FREEZE_EXPIRY_DATE"]);
            FREEZE_EXPIRY_DATE.Function = DataFieldFunctions.Count;
            var FREEZE_STATUS = pivotTable.DataFields.Add(pivotTable.Fields["FREEZE_STATUS"]);
            FREEZE_STATUS.Function = DataFieldFunctions.Count;
            var REMARKS = pivotTable.DataFields.Add(pivotTable.Fields["REMARKS"]);
            REMARKS.Function = DataFieldFunctions.Count;
            var FREEZE_ACTIVATION_DATE = pivotTable.DataFields.Add(pivotTable.Fields["FREEZE_ACTIVATION_DATE"]);
            FREEZE_ACTIVATION_DATE.Function = DataFieldFunctions.Count;
            //FreezeAct.Format = "0.00%";
            //var pessimisticField = pivotTable.DataFields.Add(pivotTable.Fields["PessimisticScenario - Percent"]);
            //pessimisticField.Function = DataFieldFunctions.Average;
            //pessimisticField.Format = "0.00%";
            //var mediumField = pivotTable.DataFields.Add(pivotTable.Fields["MediumScenario - Percent"]);
            //mediumField.Function = DataFieldFunctions.Average;
            //mediumField.Format = "0.00%";
            //var optimisticField = pivotTable.DataFields.Add(pivotTable.Fields["optimisticScenario - Percent"]);
            //optimisticField.Function = DataFieldFunctions.Average;
            //optimisticField.Format = "0.00%";

            foreach (ExcelPivotTableField rowField in pivotTable.RowFields)
            {
                rowField.SubTotalFunctions = eSubTotalFunctions.None;
            }
            //return pivotWorksheet;
        }

        public void CreatePivotTable(ExcelRangeBase dataRange, string tableName, string[] RowColumns, string[] DataColumns)
        {
            Util.WriteTrace(HttpContext.Current.Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)HttpContext.Current.Session["USER_SESSION"]).UserId, "ExcelWorkSheet.cs", "Inside CreatePivotTable function of ExcelWorsheet Page");
            string pageName = "Pivot-" + tableName;
            var wsPivot = XL.Workbook.Worksheets.Add(pageName);

            var pivotTable = wsPivot.PivotTables.Add(wsPivot.Cells["C3"], dataRange, "Pivot_" + tableName);
            
            pivotTable.RowGrandTotals = false;

            foreach(string rowField in RowColumns)
            {
                pivotTable.RowFields.Add(pivotTable.Fields[rowField]);
            }

            foreach(string dataField in DataColumns)
            {
                var dataCol = pivotTable.DataFields.Add(pivotTable.Fields[dataField]);
                dataCol.Function = DataFieldFunctions.Count;
            }

            foreach (ExcelPivotTableField rowField in pivotTable.RowFields)
            {
                rowField.SubTotalFunctions = eSubTotalFunctions.None;
            }
            Util.WriteTrace(HttpContext.Current.Application["RPT_FILES_PATH"].ToString(), ((eDPBOS.UserSession)HttpContext.Current.Session["USER_SESSION"]).UserId, "ExcelWorkSheet.cs", "Inside CreatePivotTable function - Pivot table created successfully.");
        }

        /// <summary>
        /// 		''' 
        /// 		''' </summary>
        /// 		''' <param name="CellFormulas"></param>
        /// 		''' <param name="SheetName"></param>
        public void AddFormulasToSheet(Dictionary<string, string> CellFormulas, string SheetName)
        {
            IsSaved = false;
            var ws = XL.Workbook.Worksheets.Where(x => x.Name == SheetName).FirstOrDefault();
            if (ws == null)
                throw new Exception("Sheet with name " + SheetName + " does not exist in workbook.");
            foreach (KeyValuePair<string, string> CellFor in CellFormulas)
                ws.Cells[CellFor.Key].Formula = CellFor.Value;
        }
        public void InsertRow(string SheetName, int RowPosition, int NoOfRows)
        {
            var ws = XL.Workbook.Worksheets.Where(x => x.Name == SheetName).FirstOrDefault();
            if (ws == null)
                throw new Exception("Sheet with name " + SheetName + " does not exist in workbook.");
            ws.InsertRow(RowPosition, NoOfRows);
        }
        public void MergedCells(string SheetName, Dictionary<string, bool> MergedCells)
        {
            var ws = XL.Workbook.Worksheets.Where(x => x.Name == SheetName).FirstOrDefault();
            if (ws == null)
                throw new Exception("Sheet with name " + SheetName + " does not exist in workbook.");

            foreach (KeyValuePair<string, bool> Entry in MergedCells)
                ws.Cells[Entry.Key].Merge = Entry.Value;
        }
        public void AssignCellValue(string SheetName, Dictionary<string, string> Cells)
        {
            var ws = XL.Workbook.Worksheets.Where(x => x.Name == SheetName).FirstOrDefault();
            if (ws == null)
                throw new Exception("Sheet with name " + SheetName + " does not exist in workbook.");

            foreach (KeyValuePair<string, string> Entry in Cells)
                ws.Cells[Entry.Key].Value = Entry.Value;
        }
        public ExcelRange Cells(string SheetName, string CellReference)
        {
            var ws = XL.Workbook.Worksheets.Where(x => x.Name == SheetName).FirstOrDefault();
            if (ws == null)
                throw new Exception("Sheet with name " + SheetName + " does not exist in workbook.");
            return ws.Cells[CellReference];
        }
        public void Vertical_Bar_Chart(ExcelRangeBase dataRange,DataTable dt, string tableName)
        {
            //var existingFile = new FileInfo(@"d:\temp\temp.xlsx");
            //if (existingFile.Exists)
            //    existingFile.Delete();

            //using (var package = new ExcelPackage(existingFile))
            //{
            //var workbook = package.Workbook;
            string pageName = "Bar Chart-" + tableName;
            var ws = XL.Workbook.Worksheets.Add(pageName);
            string firstRowRange = dataRange.Worksheet.Cells["A2:A" + (dt.Rows.Count + 1)].ToString();
            string lastRowRange= dataRange.Worksheet.Cells["AC2:" + GetExcelColumnByNumber(dt.Columns.Count, dt.Rows.Count + 1)].ToString();
            //Some data
            //ws.Cells["A12"].Value = "wer";
            ws.Cells[firstRowRange].Merge = true;
            ws.Cells[firstRowRange].Style.Font.Size = 14.3f;
            ws.Cells[firstRowRange].Style.HorizontalAlignment = OfficeOpenXml.Style.ExcelHorizontalAlignment.Center;
            ws.Cells[firstRowRange].Style.VerticalAlignment = OfficeOpenXml.Style.ExcelVerticalAlignment.Center;
            //ws.Cells["A1:A21"].Value = "Bar Chart";
            ws.Cells[1,1].LoadFromDataTable(dt, true, OfficeOpenXml.Table.TableStyles.Light11);

            //Create the chart
            var chart = (ExcelBarChart)ws.Drawings.AddChart("barChart", eChartType.ColumnClustered);
            chart.SetSize(500, 500);
            chart.SetPosition(10, 10);
            chart.Title.Text = "Bar Graph Report";
            //chart.Direction = eDirection.Column; // error: Property or indexer 'OfficeOpenXml.Drawing.Chart.ExcelBarChart.Direction' cannot be assigned to -- it is read only
            chart.Series.Add(firstRowRange, lastRowRange);
            //chart.Series.Add(ExcelRange.GetAddress(2, 2, 15, 2), ExcelRange.GetAddress(12, 1, 15, 1));

            //package.Save();

            //}
        }

    }
    // ' <summary>
    // ' Define Structure for ExcelColumn
    // ' </summary>
    // ' <remarks></remarks>
    public struct ExcelColumn
    {
        public string ExcelHeader;
        public string datacolName;
        public int Width;
        public ExcelColumn(string ExcelHeader, string datacolName, int width)
        {
            this.ExcelHeader = ExcelHeader;
            this.datacolName = datacolName;
            this.Width = width;
        }
    }

    public class ColumnLables
    {
        public string CName
        {
            get
            {
                return m_CName;
            }
            set
            {
                m_CName = value;
            }
        }
        private string m_CName;
        public string DName
        {
            get
            {
                return m_DName;
            }
            set
            {
                m_DName = value;
            }
        }
        private string m_DName;
        public DataFieldFunctions SFunction
        {
            get
            {
                return m_SFunction;
            }
            set
            {
                m_SFunction = value;
            }
        }
        private DataFieldFunctions m_SFunction;
        public ColumnLables()
        {
            CName = string.Empty;
            DName = string.Empty;
            SFunction = DataFieldFunctions.Sum;
        }
        public ColumnLables(string ColumnName, string DisplayName, DataFieldFunctions SummaryFunction)
        {
            this.CName = ColumnName;
            this.DName = DisplayName;
            this.SFunction = SummaryFunction;
        }
    }

}
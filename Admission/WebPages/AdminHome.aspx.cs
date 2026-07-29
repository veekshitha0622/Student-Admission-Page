using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;



public partial class WebPages_AdminHome : System.Web.UI.Page
{
    DataManager dm = new DataManager();
    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());
    public string TodayDate = DateTime.Now.ToString("yyyy-MM-dd");
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindDashboard();
            //BindCharts();
            
        }
    }

    private void BindDashboard()
    {
        string qryTotal = "SELECT COUNT(*) FROM tbl_application WHERE application_ActiveFlag = 1";
        string qryToday = "SELECT COUNT(*) FROM tbl_application WHERE CAST(application_created_on AS DATE) = @Today";

        string qryTPAY = "SELECT COUNT(*) FROM tbl_payment where payment_ActiveFlag=1";
        string qryTodayP = "SELECT COUNT(*) FROM tbl_payment WHERE CAST(payment_created_on AS DATE) = @Today";

        string qryMale = "SELECT COUNT(*) FROM tbl_application WHERE application_gender = 'Male'";
        string qryFemale = "SELECT COUNT(*) FROM tbl_application WHERE application_gender = 'Female'";

        string finalQry = qryTotal + ";" + qryToday + ";" + qryTPAY +";" +qryTodayP+ "; " + qryMale + ";" + qryFemale;

        //SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString()); 
        objsql.Open(); 

        SqlCommand cmd = new SqlCommand(finalQry, objsql);
        cmd.Parameters.AddWithValue("@Today", DateTime.Today);
        SqlDataReader reader = cmd.ExecuteReader();

        if (reader.Read())
            LabelTotalApplications.Text = reader[0].ToString();

        if (reader.NextResult() && reader.Read())
            LabelTodayApplications.Text = reader[0].ToString();

        if (reader.NextResult() && reader.Read())
            LabelTotalPayments.Text = reader[0].ToString();

        if (reader.NextResult() && reader.Read())
            LabelTodayPayments.Text = reader[0].ToString();

        if (reader.NextResult() && reader.Read())
            LabelMale.Text = reader[0].ToString();

        if (reader.NextResult() && reader.Read())
            LabelFemale.Text = reader[0].ToString();

        reader.Close();
        objsql.Close();
    }
    protected void btnLogin_Click(object sender, EventArgs e)
    {
        // generateStopSpamText();
    }
   
}

//    private void BindCharts()
//    {
//        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());
//        con.Open();

//        // PIE CHART - Gender Distribution
//        string qryPie = "SELECT application_gender, COUNT(*) AS Count FROM tbl_application GROUP BY Gender";
//        SqlCommand cmdPie = new SqlCommand(qryPie, con);
//        SqlDataReader rdrPie = cmdPie.ExecuteReader();

//        PieChartGender.Series["GenderSeries"].Points.Clear();
//        while (rdrPie.Read())
//        {
//            PieChartGender.Series["GenderSeries"].Points.AddXY(rdrPie["Gender"].ToString(), rdrPie["Count"]);
//        }
//        rdrPie.Close();

//        // BAR CHART - Applications Count
//        string qryBar = @"
//        SELECT 'Total' AS Category, COUNT(*) AS Count FROM OnlineApplications
//        UNION ALL
//        SELECT 'Today', COUNT(*) FROM OnlineApplications WHERE CAST(Date AS DATE) = CAST(GETDATE() AS DATE)
//        UNION ALL
//        SELECT 'Male', COUNT(*) FROM OnlineApplications WHERE application_gender = 'Male'
//        UNION ALL
//        SELECT 'Female', COUNT(*) FROM OnlineApplications WHERE application_gender = 'Female'";
//        SqlCommand cmdBar = new SqlCommand(qryBar, con);
//        SqlDataReader rdrBar = cmdBar.ExecuteReader();

//        BarChartApplications.Series["AppSeries"].Points.Clear();
//        while (rdrBar.Read())
//        {
//            BarChartApplications.Series["AppSeries"].Points.AddXY(rdrBar["Category"].ToString(), rdrBar["Count"]);
//        }
//        rdrBar.Close();

//        con.Close();
//    }


   

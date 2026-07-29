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

public partial class WebPages_Report : System.Web.UI.Page
{
    DataManager dm = new DataManager();
    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());

    public string TodayDate = DateTime.Now.ToString("yyyy-MM-dd");
    protected void Page_Load(object sender, EventArgs e)

    {
        if (Request.Cookies["UserId"] != null)
        if (!Page.IsPostBack)
        {
            //BindGrid();
            lblmid.Text = "";
            panelEdit.Visible = false;
        }
        BindGrid();
    }
   
    private void GetDetails(int mid)
    {
      
       string query="SELECT * FROM  tbl_application a INNER JOIN tbl_payment p ON a.application_mid = p.payment_application_mid WHERE a.application_mid = @Mid AND a.application_activeflag = 1";
         //string query = "SELECT * FROM tbl_application WHERE application_mid = @Mid AND application_activeflag = 1";
        SqlCommand cmd = new SqlCommand(query, objsql);
        cmd.Parameters.AddWithValue("@Mid", mid);
        cmd.Parameters.AddWithValue("@Today", DateTime.Today);
        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);
       
        if (dt.Rows.Count > 0)
        {
            divView.Visible = false;
            panelEdit.Visible = true;
            lblEditAppNoValue.Text = dt.Rows[0]["application_number"].ToString();
            //TextEditName.Text = dt.Rows[0]["application_name"].ToString();
            TextEditCourse.Text = dt.Rows[0]["application_course"].ToString();
            TextEditAmount.Text = dt.Rows[0]["payment_amount"].ToString();
            RadioEditMode.Text = dt.Rows[0]["payment_mode"].ToString();
            TextEditTransactionNo.Text = dt.Rows[0]["payment_transaction_id"].ToString();
            hfEditOnlineApplicationMid.Value = dt.Rows[0]["application_mid"].ToString();
            hfEditPaymentMid.Value = dt.Rows[0]["payment_mid"].ToString();
            //PreviewImage.ImageUrl = dt.Rows[0]["payment_transaction_photo"].ToString().Replace("~", "..");
            //lblPath.Text = dt.Rows[0]["payment_transaction_photo"].ToString().Replace("~", "..");
           
        }
    }

    protected void btnsrch_Click(object sender, EventArgs e)
    {
        BindGrid();
    }

    protected void btnreset_Click(object sender, EventArgs e)
    {
        Response.Redirect("Report.aspx");
    }

    protected void btnexcel_Click(object sender, EventArgs e)
    {
        try
        {
            gvfiles.Columns[0].Visible = true;
            gvfiles.Columns[1].Visible = false;
            gvfiles.Columns[2].Visible = true;
            gvfiles.Columns[3].Visible = true;
            gvfiles.Columns[4].Visible = true;
            gvfiles.Columns[5].Visible = true;
            gvfiles.Columns[6].Visible = true;
            gvfiles.Columns[7].Visible = false;

            lblExportHead.Visible = true;
            Response.Buffer = true;
            Response.ExpiresAbsolute = DateTime.Now.AddDays(-1d);
            Response.Expires = -1500;
            Response.CacheControl = "no-cache";
            string strFileName = "Report list" + DateTime.Now.ToString("dd_MM_yyyy");
            Response.Clear();
            Response.AddHeader("content-disposition", String.Format("attachment;filename={0}.xls", strFileName));
            Response.Charset = "";
            Response.ContentType = "application/vnd.ms-excel";
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            System.IO.StringWriter stringWrite = new System.IO.StringWriter();
            HtmlTextWriter htmlWrite = new HtmlTextWriter(stringWrite);
            DivExport.RenderControl(htmlWrite);
            Response.Write(stringWrite.ToString());
            Response.Flush();
            Response.End();
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }

    //protected void btnSavePayment_Click(object sender, EventArgs e)
    protected void btnSubmitReport_Click(object sender, EventArgs e) 
    {
        try
        {

            if (!string.IsNullOrWhiteSpace(hfEditOnlineApplicationMid.Value) && !string.IsNullOrWhiteSpace(hfEditPaymentMid.Value))

            //if (!(hfEditOnlineApplicationMid.Value == null || hfEditPaymentMid.Value.Trim() == ""))
            {
                string quert = "SELECT * FROM tbl_application WHERE application_activeflag = 1 ORDER BY application_mid DESC";
                string query = "UPDATE tbl_application SET application_number = @ApplicationNo,application_course=@Course WHERE application_mid = @Mid";
                SqlCommand cmdapp = new SqlCommand(query, objsql);
                cmdapp.Parameters.AddWithValue("@ApplicationNo", lblEditAppNoValue.Text.Trim()); 
                //cmdapp.Parameters.AddWithValue("@Name", TextEditName.Text.Trim());
                cmdapp.Parameters.AddWithValue("@Course", TextEditCourse.Text.Trim());
                cmdapp.Parameters.AddWithValue("@Mid", hfEditOnlineApplicationMid.Value);


                string querp = "SELECT * FROM tbl_payment WHERE payment_activeflag = 1 ORDER BY payment_mid DESC";
                string querypay = "UPDATE tbl_payment SET payment_amount = @Amount,payment_mode=@Modeofpayment,payment_transaction_id=@TransactionNo WHERE payment_mid = @Mid";
                SqlCommand cmdpay = new SqlCommand(querypay, objsql);
                cmdpay.Parameters.AddWithValue("@Amount", TextEditAmount.Text.Trim());
                cmdpay.Parameters.AddWithValue("@Modeofpayment", RadioEditMode.Text.Trim());
                cmdpay.Parameters.AddWithValue("@TransactionNo", TextEditTransactionNo.Text.Trim());
                cmdpay.Parameters.AddWithValue("@Mid", hfEditPaymentMid.Value);

                objsql.Open();
              
                int appresult = cmdapp.ExecuteNonQuery();
                int payresult = cmdpay.ExecuteNonQuery();
                objsql.Close();

                if (appresult > 0 || payresult > 0)

                {
                    ShowMessage("update success!");
                    panelEdit.Visible = false;
                    divView.Visible = true;
                    BindGrid();
                }
                else
                {
                    ShowMessage("Update failed.");
                }
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }

    protected void btnCancelEdit_Click(object sender, EventArgs e)
    {
        panelEdit.Visible = false;
        divView.Visible = true;
    }

    private void BindGrid()
    {
        try
        {
            gvfiles.DataSource = null;
            gvfiles.DataBind();
            btnexcel.Visible = false;
            lblCount.Visible = false;

            string countClause = "";
            if (ddlShowTop.SelectedValue != "ALL")
            {
                int top = int.Parse(ddlShowTop.SelectedValue);
                countClause = " TOP(" + top + ") ";
            }
            string qry = "SELECT a.application_mid, a.application_number, a.application_course, " +
             "p.payment_mid, p.payment_amount, p.payment_mode, p.payment_transaction_id  " +
             "FROM tbl_application a " +
             "LEFT JOIN tbl_payment p ON a.application_mid = p.payment_application_mid " +  // 🔁 Changed INNER JOIN to LEFT JOIN
             "WHERE a.application_activeflag = 1";


            //string qry = "SELECT " + countClause + " application_mid, application_number,application_name,application_course FROM tbl_application WHERE application_activeflag = 1";

            if (!(TextApplicationNo.Text == null || TextApplicationNo.Text.Trim() == ""))
            {
                qry += " AND a.application_number LIKE '%" + TextApplicationNo.Text.Trim() + "%'";
            }

          
            if (DropDownCourse.SelectedIndex > 0)
            {
                qry += " AND a.application_course LIKE '%" + DropDownCourse.SelectedValue.ToString() + "%'";
            }
            if (!(TextAmount.Text == null || TextAmount.Text.Trim() == ""))
            {
                qry += " AND p.payment_amount LIKE '%" + TextAmount.Text.Trim() + "%'";
            }

            if (RadioButtonMode.SelectedIndex > 0)
            {
                qry += " AND p.payment_mode LIKE '%" + RadioButtonMode.SelectedValue.ToString() + "%'";
            }
            //no image
            if (!(TextransactionNo.Text == null || TextransactionNo.Text.Trim() == ""))
            {
                qry += " AND p.payment_transaction_id LIKE '%" + TextransactionNo.Text.Trim() + "%'";
            }
            //no image
           

            qry += " ORDER BY application_mid DESC;";

            //string countQuery = "SELECT COUNT(application_mid) AS TotalRecords FROM tbl_application WHERE application_ActiveFlag = 1";
            string countQuery = "SELECT COUNT(DISTINCT a.application_mid) AS TotalRecords " +
                     "FROM tbl_application a " +
                     "LEFT JOIN tbl_payment p ON a.application_mid = p.payment_application_mid " +  // 🔁 Changed INNER JOIN to LEFT JOIN
                     "WHERE a.application_activeflag = 1";

            if (!(TextApplicationNo.Text == null || TextApplicationNo.Text.Trim() == ""))
            {
                countQuery += " AND a.application_number LIKE '%" + TextApplicationNo.Text.Trim() + "%'";
            }

            if (DropDownCourse.SelectedIndex > 0)
            {
                countQuery += " AND a.application_course LIKE '%" + DropDownCourse.SelectedValue.ToString() + "%'";
            }
            if (!(TextAmount.Text == null || TextAmount.Text.Trim() == ""))
            {
                countQuery += " AND p.payment_amount LIKE '%" + TextAmount.Text.Trim() + "%'";
            }
            if (RadioButtonMode.SelectedIndex > 0)
            {
                countQuery += " AND p.payment_mode LIKE '%" + RadioButtonMode.SelectedValue.ToString() + "%'";
            }
            if (!(TextransactionNo.Text == null || TextransactionNo.Text.Trim() == ""))
            {
                countQuery += " AND p.payment_transaction_id LIKE '%" + TextransactionNo.Text.Trim() + "%'";
            }
          
            //no image
            string finalQuery = qry + countQuery;

            DataSet ds = dm.GetDataSet(finalQuery);

            if (ds != null && ds.Tables.Count >= 2 && ds.Tables[0].Rows.Count > 0)
            {
                lblCount.Text = ds.Tables[0].Rows.Count + " Records Found Out Of " + ds.Tables[1].Rows[0]["TotalRecords"].ToString();
                lblCount.Visible = true;

                gvfiles.DataSource = ds.Tables[0];
                gvfiles.DataBind();
                btnexcel.Visible = true;
            }
            else
            {
                lblCount.Text = "No Records Found!";
                lblCount.Visible = true;
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }

    protected void gvfiles_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "EditR")
        {
            int mid = int.Parse(e.CommandArgument.ToString());
            GetDetails(mid);
        }
        if (e.CommandName == "Del")
        {
            int mid = int.Parse(e.CommandArgument.ToString());
            string query = "UPDATE tbl_application SET application_activeFlag = 0 WHERE application_mid = @Mid";
            SqlCommand cmdapp = new SqlCommand(query, objsql);
            cmdapp.Parameters.AddWithValue("@Mid", mid);

            string queryp = "UPDATE tbl_payment SET payment_activeFlag = 0 WHERE payment_mid = @Mid";
            SqlCommand cmdpay = new SqlCommand(queryp, objsql);
            cmdpay.Parameters.AddWithValue("@Mid", mid);
            objsql.Open();
            int appresult = cmdapp.ExecuteNonQuery();
            int payresult = cmdpay.ExecuteNonQuery();
            objsql.Close();


            if (appresult > 0 || payresult > 0)
            {
                BindGrid();
                ShowMessage("Successfully Deleted");
            }
            else
            {
                ShowMessage("Sorry! Try Again");
            }
        }
    }

    public override void VerifyRenderingInServerForm(Control control)
   {
    //    // Required for exporting to Excel
   }

    public void ShowMessage(string msg)
    {
        StringBuilder bd = new StringBuilder();
        bd.Append(@"<script type='text/javascript'>"); // ✅ fixed MIME
        bd.Append("alert('" + msg + "');");             // ✅ fixed function name case
        bd.Append(@"</script>");
        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "Message", bd.ToString(), false);
    }

    protected void gvfiles_RowDataBound(object sender, GridViewRowEventArgs e)
   {
    }

}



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


public partial class WebPages_ViewPayment : System.Web.UI.Page
{
    DataManager dm = new DataManager();
    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());
    public string TodayDate = DateTime.Now.ToString("yyyy-MM-dd");
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.Cookies["UserId"] != null)
        {
            if (!Page.IsPostBack)
            {
                //BindGrid();
                lblmid.Text = "";
                panelEdit.Visible = false;
            }
        }
        BindGrid();
    }

    private void GetDetails(int mid)
    {
        string query = "SELECT * FROM tbl_payment WHERE payment_mid = @Mid AND payment_activeflag = 1";
        string qryToday = "SELECT COUNT(*) FROM tbl_payment WHERE CAST(payment_created_on AS DATE) = @Today";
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
            lblEditAppNoValue.Text = dt.Rows[0]["payment_application_number"].ToString();
            TextEditAmount.Text = dt.Rows[0]["payment_amount"].ToString();
            RadioEditMode.Text = dt.Rows[0]["payment_mode"].ToString();
            TextEditTransactionNo.Text = dt.Rows[0]["payment_transaction_id"].ToString();
            PreviewImage.ImageUrl = dt.Rows[0]["payment_transaction_photo"].ToString().Replace("~", "..");
            lblPath.Text = dt.Rows[0]["payment_transaction_photo"].ToString().Replace("~", "..");
            hfEditPaymentMid.Value = mid.ToString();
        }
    }

    protected void btnsrch_Click(object sender, EventArgs e)
    {
        BindGrid();
    }

    protected void btnreset_Click(object sender, EventArgs e)
    {
        Response.Redirect("ViewPayment.aspx");
    }

    protected void btnexcel_Click(object sender, EventArgs e)
    {
        try
        {
            gvpay.Columns[0].Visible = true;
            gvpay.Columns[1].Visible = false;
            gvpay.Columns[2].Visible = true;
            gvpay.Columns[3].Visible = true;
            gvpay.Columns[4].Visible = true;
            gvpay.Columns[5].Visible = true;
            gvpay.Columns[6].Visible = false;
            gvpay.Columns[7].Visible = false;

            lblExportHead.Visible = true;
            Response.Buffer = true;
            Response.ExpiresAbsolute = DateTime.Now.AddDays(-1d);
            Response.Expires = -1500;
            Response.CacheControl = "no-cache";
            string strFileName = "Payment list" + DateTime.Now.ToString("dd_MM_yyyy");
            Response.Clear();
            Response.AddHeader("content-disposition", String.Format("attachment;filename={0}.xls", strFileName));
            Response.Charset = "";
            Response.ContentType = "ViewPayment/ms-excel";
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

    protected void btnUpdatePayment_Click(object sender, EventArgs e)
    {
        try
        {

            if (!(hfEditPaymentMid.Value == null || hfEditPaymentMid.Value.Trim() == ""))
            {
                string quert = "SELECT * FROM tbl_payment WHERE payment_activeflag = 1 ORDER BY payment_mid DESC;";
                string query = "UPDATE tbl_payment SET payment_amount = @Amount,payment_mode=@Modeofpayment,payment_transaction_id=@TransactionNo WHERE payment_mid = @Mid";
                SqlCommand cmd = new SqlCommand(query, objsql);
                cmd.Parameters.AddWithValue("@Amount", TextEditAmount.Text.Trim());
                cmd.Parameters.AddWithValue("@Modeofpayment", RadioEditMode.Text.Trim());
                cmd.Parameters.AddWithValue("@TransactionNo", TextEditTransactionNo.Text.Trim());
                cmd.Parameters.AddWithValue("@Mid", hfEditPaymentMid.Value);

             
                objsql.Open();
                int result = cmd.ExecuteNonQuery();
                objsql.Close();

                if (result > 0)
                {
                    ShowMessage(" updated successfully!");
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
            gvpay.DataSource = null;
            gvpay.DataBind();
            btnexcel.Visible = false;
            lblCount.Visible = false;

            string countClause = "";
            if (ddlShowTop.SelectedValue != "ALL")
            {
                int top = int.Parse(ddlShowTop.SelectedValue);
                countClause = " TOP(" + top + ") ";
            }

            string qry = "SELECT " + countClause + " payment_mid, payment_application_number,payment_amount,payment_mode, payment_transaction_id,payment_transaction_photo FROM tbl_payment WHERE payment_activeflag = 1";

            if (!(TextApplicationNo.Text == null || TextApplicationNo.Text.Trim() == ""))
            {
                qry += " AND payment_application_number LIKE '%" + TextApplicationNo.Text.Trim() + "%'";
            }

            if (!(TextAmount.Text == null || TextAmount.Text.Trim() == ""))
            {
                qry += " AND payment_amount LIKE '%" + TextAmount.Text.Trim() + "%'";
            }

            if (Radiomode.SelectedIndex > 0)
            {
                qry += " AND payment_mode LIKE '%" + Radiomode.SelectedValue.ToString() + "%'";
            }
            //no image
            if (!(TextransactionNo.Text == null || TextransactionNo.Text.Trim() == ""))
            {
                qry += " AND payment_transaction_id LIKE '%" + TextransactionNo.Text.Trim() + "%'";
            }

            qry += " ORDER BY Payment_mid DESC;";

            string countQuery = "SELECT COUNT(payment_mid) AS TotalRecords FROM tbl_payment WHERE payment_ActiveFlag = 1";

            if (!(TextApplicationNo.Text == null || TextApplicationNo.Text.Trim() == ""))
            {
                countQuery += " AND payment_application_number LIKE '%" + TextApplicationNo.Text.Trim() + "%'";
            }

            if (!(TextAmount.Text == null || TextAmount.Text.Trim() == ""))
            {
                countQuery += " AND payment_amount LIKE '%" + TextAmount.Text.Trim() + "%'";
            }
            if (Radiomode.SelectedIndex > 0)
            {
                countQuery += " AND payment_mode LIKE '%" + Radiomode.SelectedValue.ToString() + "%'";
            }
            if (!(TextransactionNo.Text == null || TextransactionNo.Text.Trim() == ""))
            {
                countQuery += " AND payment_transaction_id LIKE '%" + TextransactionNo.Text.Trim() + "%'";
            }

            //no image
            string finalQuery = qry + countQuery;

            DataSet ds = dm.GetDataSet(finalQuery);

            if (ds != null && ds.Tables.Count >= 2 && ds.Tables[0].Rows.Count > 0)
            {
                lblCount.Text = ds.Tables[0].Rows.Count + " Records Found Out Of " + ds.Tables[1].Rows[0]["TotalRecords"].ToString();
                lblCount.Visible = true;

                gvpay.DataSource = ds.Tables[0];
                gvpay.DataBind();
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

    protected void gvpay_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "EditPay")
        {
            int Mid = int.Parse(e.CommandArgument.ToString());
            GetDetails(Mid);
        }
        if (e.CommandName == "Del")
        {
            int Mid = int.Parse(e.CommandArgument.ToString());
            string query = "UPDATE tbl_payment SET payment_ActiveFlag = 0 WHERE payment_mid = @Mid";
            SqlCommand cmd = new SqlCommand(query, objsql);
            cmd.Parameters.AddWithValue("@Mid", Mid);

            objsql.Open();
            int res = cmd.ExecuteNonQuery();
            objsql.Close();

            if (res > 0)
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
        // Required for exporting to Excel
    }

    public void ShowMessage(string msg)
    {
        StringBuilder bd = new StringBuilder();
        bd.Append(@"<script type='txt/javascript'>");
        bd.Append("Alert('" + msg + "');");
        bd.Append(@"</script>");
        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "Message", bd.ToString(), false);
    }
    protected void gvpay_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }
}
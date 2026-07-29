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

public partial class WebPages_PaymentApplication : System.Web.UI.Page
{

    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());
    public string TodayDate = DateTime.Now.ToString("yyyy-MM-dd");

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.Cookies["UserId"] != null)
        if (!Page.IsPostBack)
        {
            TextApplicationNo.Focus();
            //generateStopSpamText();
        }

    }
    private void generateStopSpamText()
    {
        Random r = new Random();
        int Fno = r.Next(1, 9);
        int Sno = r.Next(1, 9);
        ViewState["spam"] = Fno + Sno;
        lblStopSpam.Text = Fno.ToString() + " + " + Sno.ToString() + " = ";
    }
    private void ShowMessageAndRedirect(string msg, string url)
    {
        try
        {
            StringBuilder sb = new StringBuilder();
            sb.Append("function Redirect()");
            sb.Append("{");
            sb.Append(" window.location.href='" + url + "'");
            sb.Append("}");
            sb.Append("alert('" + msg + "');");
            sb.Append("setTimeout('Redirect()',1000);");
            Response.Write("<script>" + sb + "</script>");
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }
    public void UploadPhoto()
    {

        try
        {
            string filename = System.IO.Path.GetFileName(FileTphoto.PostedFile.FileName);
            string randomno = DateTime.Now.Ticks.ToString();
            HttpPostedFile file = FileTphoto.PostedFile;
            if ((file != null) && (file.ContentLength > 0))
            {
                int iFileSize = file.ContentLength;
                if (iFileSize <= 2097152)  //2mb
                {
                    string sImageFileExtension = filename.Substring(filename.LastIndexOf(".")).ToLower();
                    if (sImageFileExtension == ".gif" || sImageFileExtension == ".png" || sImageFileExtension == ".jpg" || sImageFileExtension == ".jpeg" || sImageFileExtension == ".bmp")
                    {
                        string newfilename = randomno + sImageFileExtension;

                        string strFPath = "~/RegPhoto/" + TextApplicationNo.Text.ToUpper().Replace(' ', '_') + "_" + newfilename;
                        FileTphoto.PostedFile.SaveAs(Server.MapPath(strFPath));
                        lblphoto.Text = strFPath;
                        //Session["MYPHOTO_Reg"] = strFPath;
                    }
                    else
                    {
                        lblphoto.Text = "Please Select Valid Photo";
                        // Session["MYPHOTO_Reg"] = "Please Select Valid Photo";
                    }
                }

            }
            else
            {
                lblphoto.Text = "Please Select Valid Photo";
                //Session["MYPHOTO_Reg"] = "Please Select Valid Photo";
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }
    protected void btnsave_Click(object sender, EventArgs e)
    {
         try
        {
            if (textStopSpam.Text == ViewState["spam"].ToString())
            {

            string applicationno = TextApplicationNo.Text.Trim();
            string amount = TextAmount.Text.Trim();
            string modeofpayment = RadioPayment.Text.Trim();
            string transactionno = TextTransactionNo.Text.Trim();
            string filephoto = "";
            if (Buttonsave.Text == "Save")
            {
            if (FileTphoto.HasFile)
            {
                UploadPhoto();
            }
            if (lblphoto.Text == "Please Select Valid Photo")
            {
                Response.Write("<script>alert(" + lblphoto.Text + ");<script>");
            }
            else
            {
                if (lblphoto.Text == "")
                    lblphoto.Text = "../ASPX_Images/noimage.jpg";
                filephoto = lblphoto.Text;

                string application_mid = "";

                string midQuery = "SELECT application_mid FROM tbl_application WHERE application_number = @AppNo";
                SqlCommand cmdMid = new SqlCommand(midQuery, objsql);
                cmdMid.Parameters.AddWithValue("@AppNo", applicationno);

                objsql.Open();
                object midResult = cmdMid.ExecuteScalar();
                objsql.Close();

                if (midResult != null)
                {
                    application_mid = midResult.ToString();
                }
                else
                {
                    ShowMessage("Invalid Application Number. MID not found.");
                    return;
                }

                string qry = "INSERT INTO tbl_payment(payment_application_number,payment_application_mid,payment_amount,payment_mode,payment_transaction_id,payment_transaction_photo,payment_created_on) VALUES (@Applicationnumber,@Applicationmid,@Amount,@Modeofpayment,@Transactionnumber,@FileTphoto,@TodayDate)";

                SqlCommand cmd = new SqlCommand(qry, objsql);
                cmd.Parameters.AddWithValue("@ApplicationMid",application_mid);
                cmd.Parameters.AddWithValue("@Applicationnumber",applicationno);
                cmd.Parameters.AddWithValue("@Amount",amount);
                cmd.Parameters.AddWithValue("@Modeofpayment",modeofpayment);
                cmd.Parameters.AddWithValue("@Transactionnumber",transactionno);
                cmd.Parameters.AddWithValue("@FileTphoto",filephoto);
                cmd.Parameters.AddWithValue("@TodayDate",TodayDate);
                objsql.Open();
                int res = cmd.ExecuteNonQuery();
                objsql.Close();

                if (res > 0)
                {
                    ShowMessageAndRedirect("Payment Details submitted successfully.", "PaymentApplication.aspx");
                }
                else
                {
                    ShowMessageAndRedirect("Sorry! Try again.", "PaymentApplication.aspx");
                }
            }
        }
    }

            else
            {
                CustomValidator val = new CustomValidator();
                val.ErrorMessage = "Invalid Captcha";
                ShowMessage("Invalid Captcha");
                textStopSpam.Focus();
            }
        }
         catch (Exception ex)
         {
             ex.Data.Clear();
         }

    }

    public void ShowMessage(string msg)
    {
        StringBuilder bd = new StringBuilder();
        bd.Append(@"<script type='txt/javascript'>");
        bd.Append("Alert('" + msg + "');");
        bd.Append(@"</script>");
        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "Message", bd.ToString(), false);


    }
    protected void btnverify_Click(object sender, EventArgs e)
    {
        string appNumber = TextApplicationNo.Text.Trim();

        if (string.IsNullOrEmpty(appNumber))
        {
            lblVerifyMessage.Text = "Please enter an Application Number.";
            lblVerifyMessage.ForeColor = System.Drawing.Color.Red;
            panelPaymentDetails.Visible = false;
            return;
        }
        // Check if application number exists in Tbl
        string appCheckQuery = "SELECT COUNT(*) FROM tbl_application WHERE application_number = @AppNo";
        SqlCommand appCheckCmd = new SqlCommand(appCheckQuery, objsql);
        appCheckCmd.Parameters.AddWithValue("@AppNo", appNumber);
        objsql.Open();
        int appExists = Convert.ToInt32(appCheckCmd.ExecuteScalar());
        objsql.Close();

        if (appExists == 0)
        {
            lblVerifyMessage.Text = "Invalid Application Number.";
            lblVerifyMessage.ForeColor = System.Drawing.Color.Red;
            panelPaymentDetails.Visible = false;
            return;
        }

        // Check if payment already exists
        string paymentCheckQuery = "SELECT COUNT(*) FROM tbl_payment WHERE payment_application_number = @AppNo";
        SqlCommand paymentCheckCmd = new SqlCommand(paymentCheckQuery, objsql);
        paymentCheckCmd.Parameters.AddWithValue("@AppNo", appNumber);
        objsql.Open();
        int paymentExists = Convert.ToInt32(paymentCheckCmd.ExecuteScalar());
        objsql.Close();

        if (paymentExists > 0)
        {
            ShowMessageAndRedirect("Payment for this Application Number has already been submitted.", "PaymentApplication.aspx");
            panelPaymentDetails.Visible = true;
            //return;
        }
        btnVerify.Visible = true;
        TextApplicationNo.ReadOnly = true; // Make textbox non-editable
        //txtAppNum.BackColor = System.Drawing.Color.LightGray; // Optional: Change color to indicate non-editable
        lblVerifyMessage.Text = "Application number verified. You can proceed.";
        lblVerifyMessage.ForeColor = System.Drawing.Color.Green;
        TextTransactionNo.Focus();
        generateStopSpamText();
        panelPaymentDetails.Visible = true;

    }

    protected void Linkbutton1_Click(object sender, EventArgs e)
    {
        generateStopSpamText();
    }
}



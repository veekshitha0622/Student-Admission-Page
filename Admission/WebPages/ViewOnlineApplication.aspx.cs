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


public partial class WebPages_ViewOnlineApplication : System.Web.UI.Page
{
    DataManager dm = new DataManager();
    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());

    public string TodayDate = DateTime.Now.ToString("yyyy-MM-dd");
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Request.Cookies["UserId"] != null)
        if (!Page.IsPostBack)
        {
            //if (Request.Cookies["UserId"] != null )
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
        string query = "SELECT * FROM tbl_application WHERE application_mid = @Mid AND application_activeflag = 1 ";
        string qryToday = "SELECT COUNT(*) FROM tbl_application WHERE CAST(application_created_on AS DATE) = @Today";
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
            TextEditName.Text = dt.Rows[0]["application_name"].ToString();
            TextEditEmailId.Text = dt.Rows[0]["application_email"].ToString();
            TextEditPhoneNo.Text = dt.Rows[0]["application_phone"].ToString();
            TextEditDOB.Text = dt.Rows[0]["application_dob"].ToString();
            RadioEditGender.Text = dt.Rows[0]["application_gender"].ToString();
            TextEditAddress.Text = dt.Rows[0]["application_address"].ToString();
            TextEditState.Text = dt.Rows[0]["application_state"].ToString();
            TextEditCity.Text = dt.Rows[0]["application_city"].ToString();
            TextEditPincode.Text = dt.Rows[0]["application_pincode"].ToString();
            TextEditCourse.Text = dt.Rows[0]["application_course"].ToString();
            TextEditFatherName.Text = dt.Rows[0]["application_father_name"].ToString();
            TextEditFatherOccupation.Text = dt.Rows[0]["application_father_occupation"].ToString();
            TextEditMotherName.Text = dt.Rows[0]["application_mother_name"].ToString();
            TextEditMotherOccupation.Text = dt.Rows[0]["application_mother_occupation"].ToString();
            TextEditGuardianName.Text = dt.Rows[0]["application_guardian_name"].ToString();
            TextEditGuardianName.Text = dt.Rows[0]["application_guardian_occupation"].ToString();
            TextEditEmergencyPhoneNo.Text = dt.Rows[0]["application_emergency_number"].ToString(); 
            TextEditSSLCMarks.Text = dt.Rows[0]["application_sslc_marks"].ToString();
            PreviewImage.ImageUrl = dt.Rows[0]["application_sslc_markscard"].ToString().Replace("~", "..");
            lblSSLC.Text = dt.Rows[0]["application_sslc_markscard"].ToString().Replace("~", "..");
            PreviewPhoto.ImageUrl = dt.Rows[0]["application_idcard"].ToString().Replace("~", "..");
            lblPhoto.Text = dt.Rows[0]["application_idcard"].ToString().Replace("~", "..");
            PreviewID.ImageUrl = dt.Rows[0]["application_photo"].ToString().Replace("~", "..");
            lblID.Text = dt.Rows[0]["application_photo"].ToString().Replace("~", "..");
            hfEditOnlineApplicationMid.Value = mid.ToString();
        }
    }
    protected void btnsrch_Click(object sender, EventArgs e)
    {
        BindGrid();
    }
    protected void btnreset_Click(object sender, EventArgs e)
    {
        Response.Redirect("ViewOnlineApplication.aspx");
    }

    protected void btnexcel_Click(object sender, EventArgs e)
    {
        try
        {
            gvapplication.Columns[0].Visible = true;
            gvapplication.Columns[1].Visible = false;
            gvapplication.Columns[2].Visible = true;
            gvapplication.Columns[3].Visible = true;
            gvapplication.Columns[4].Visible = true;
            gvapplication.Columns[5].Visible = true;
            gvapplication.Columns[6].Visible = true;
            gvapplication.Columns[7].Visible = true;
            gvapplication.Columns[8].Visible = true;
            gvapplication.Columns[9].Visible = true;
            gvapplication.Columns[10].Visible = true;
            gvapplication.Columns[11].Visible = true;
            gvapplication.Columns[12].Visible = true;
            gvapplication.Columns[13].Visible = true;
            gvapplication.Columns[14].Visible = true;
            gvapplication.Columns[15].Visible = true;
            gvapplication.Columns[16].Visible = true;
            gvapplication.Columns[17].Visible = true;
            gvapplication.Columns[18].Visible = true;
            gvapplication.Columns[19].Visible = true;
            gvapplication.Columns[20].Visible = true;
            gvapplication.Columns[21].Visible = true;
            gvapplication.Columns[22].Visible = false;
            gvapplication.Columns[23].Visible = false;
            gvapplication.Columns[24].Visible = false;
            
            lblExportHead.Visible = true;
            Response.Buffer = true;
            Response.ExpiresAbsolute = DateTime.Now.AddDays(-1d);
            Response.Expires = -1500;
            Response.CacheControl = "no-cache";
            string strFileName = "Application list" + DateTime.Now.ToString("dd_MM_yyyy");
            Response.Clear();
            Response.AddHeader("content-disposition", String.Format("attachment;filename={0}.xls", strFileName));
            Response.Charset = "";
            Response.ContentType = "ViewOnlineApplication/ms-excel";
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
   
    protected void btnSubmitOnlineApplication_Click(object sender, EventArgs e)
    {
        try
        {
            if (!(hfEditOnlineApplicationMid.Value == null || hfEditOnlineApplicationMid.Value.Trim() == ""))
            {
                string query = @"UPDATE tbl_application SET 
                application_name = @Name,
                application_email = @EmailId,
                application_phone = @PhoneNo,
                application_dob = @DOB,
                application_gender = @Gender,
                application_address = @Address,
                application_state = @State,
                application_city = @City,
                application_pincode = @Pincode,
                application_course = @Course,
                application_father_name = @FatherName,
                application_father_occupation = @FatherOccupation,
                application_mother_name = @MotherName,
                application_mother_occupation = @MotherOccupation,
                application_guardian_name = @GuardianName,
                application_guardian_occupation = @GuardianOccupation,
                application_emergency_number = @EmergencyPhoneNo,
                application_sslc_marks = @SSLCMarks
            WHERE application_mid = @Mid";

                SqlCommand cmd = new SqlCommand(query, objsql);
                cmd.Parameters.AddWithValue("@Name", TextEditName.Text.Trim());
                cmd.Parameters.AddWithValue("@EmailId", TextEditEmailId.Text.Trim());
                cmd.Parameters.AddWithValue("@PhoneNo", TextEditPhoneNo.Text.Trim());
                cmd.Parameters.AddWithValue("@DOB", TextEditDOB.Text.Trim());
                cmd.Parameters.AddWithValue("@Gender", RadioEditGender.Text.Trim());
                cmd.Parameters.AddWithValue("@Address", TextEditAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@State", TextEditState.Text.Trim());
                cmd.Parameters.AddWithValue("@City", TextEditCity.Text.Trim());
                cmd.Parameters.AddWithValue("@Pincode", TextEditPincode.Text.Trim());
                cmd.Parameters.AddWithValue("@Course", TextEditCourse.Text.Trim());
                cmd.Parameters.AddWithValue("@FatherName", TextEditFatherName.Text.Trim());
                cmd.Parameters.AddWithValue("@FatherOccupation", TextEditFatherOccupation.Text.Trim());
                cmd.Parameters.AddWithValue("@MotherName", TextEditMotherName.Text.Trim());
                cmd.Parameters.AddWithValue("@MotherOccupation", TextEditMotherOccupation.Text.Trim());
                cmd.Parameters.AddWithValue("@GuardianName", TextEditGuardianName.Text.Trim());
                cmd.Parameters.AddWithValue("@GuardianOccupation", TextEditGuardianOccupation.Text.Trim());
                cmd.Parameters.AddWithValue("@EmergencyPhoneNo", TextEditEmergencyPhoneNo.Text.Trim());
                cmd.Parameters.AddWithValue("@SSLCMarks", TextEditSSLCMarks.Text.Trim());
                cmd.Parameters.AddWithValue("@Mid", hfEditOnlineApplicationMid.Value);

                objsql.Open();
                int result = cmd.ExecuteNonQuery();
                objsql.Close();

                if (result > 0)
                {
                    ShowMessage("Updated successfully!");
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
            ShowMessage("Error: " + ex.Message);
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
            gvapplication.DataSource = null;
            gvapplication.DataBind();
            btnexcel.Visible = false;
            lblCount.Visible = false;

            string countClause = "";
            if (ddlShowTop.SelectedValue != "ALL")
            {
                int top = int.Parse(ddlShowTop.SelectedValue);
                countClause = " TOP(" + top + ") ";
            }

            string qry = "SELECT " + countClause + " application_mid,application_number,application_name,application_email, application_phone ,convert(varchar,application_dob,105) as dob, application_dob ,application_gender,application_address,application_city,application_state,application_pincode,application_course,application_father_name,application_father_occupation,application_mother_name,application_mother_occupation,application_guardian_name,application_guardian_occupation,application_emergency_number,application_sslc_marks,application_sslc_markscard,application_photo,application_idcard FROM tbl_application WHERE application_activeflag = 1";

            if (!(TextName.Text == null || TextName.Text.Trim() == ""))
            {
                qry += " AND application_name LIKE '%" + TextName.Text.Trim() + "%'";
            }

            if (!(TextEmailId.Text == null || TextEmailId.Text.Trim() == ""))
            {
                qry += " AND application_email LIKE '%" + TextEmailId.Text.Trim() + "%'";
            }

            if (!(TextPhone.Text == null || TextPhone.Text.Trim() == ""))
            {
                qry += " AND application_phone LIKE '%" + TextPhone.Text.Trim() + "%'";
            }

            if (!(TextDOB.Text == null || TextDOB.Text.Trim() == ""))
            {
                qry += " AND application_dob LIKE '%" + TextDOB.Text.Trim() + "%'";
            }

            if (RadioGender.SelectedIndex > 0)
            {
                qry += " AND application_gender LIKE '%" + RadioGender.SelectedValue.ToString() + "%'";
            }

            if (DropDownState.SelectedIndex > 0)
            {
                qry += " AND application_state LIKE '%" + DropDownState.SelectedValue.ToString() + "%'";
            }

            if (CityDropDownList.SelectedIndex > 0)
            {
                qry += " AND application_city LIKE '%" + CityDropDownList.SelectedValue.ToString() + "%'";
            }

            if (DropDownCourse.SelectedIndex > 0)
            {
                qry += " AND application_course LIKE '%" + DropDownCourse.SelectedValue.ToString() + "%'";
            }


            //if (!(TextFatherName.Text == null || TextFatherName.Text.Trim() == ""))
            //{
            //    qry += " AND application_father_name LIKE '%" + TextFatherName.Text.Trim() + "%'";
            //}

            //if (!(TextFatherOccupation.Text == null || TextFatherOccupation.Text.Trim() == ""))
            //{
            //    qry += " AND application_father_occupation LIKE '%" + TextFatherOccupation.Text.Trim() + "%'";
            //}

            //if (!(TextMotherName.Text == null || TextMotherName.Text.Trim() == ""))
            //{
            //    qry += " AND application_mother_name LIKE '%" + TextMotherName.Text.Trim() + "%'";
            //}

            //if (!(TextMotherOccupation.Text == null || TextMotherOccupation.Text.Trim() == ""))
            //{
            //    qry += " AND application_mother_occupation LIKE '%" + TextMotherOccupation.Text.Trim() + "%'";
            //}

            //if (!(TextGuardianName.Text == null || TextGuardianName.Text.Trim() == ""))
            //{
            //    qry += " AND application_guardian_name LIKE '%" + TextGuardianName.Text.Trim() + "%'";
            //}

            //if (!(TextGuardianOccupation.Text == null || TextGuardianOccupation.Text.Trim() == ""))
            //{
            //    qry += " AND application_guardian_occupation LIKE '%" + TextGuardianOccupation.Text.Trim() + "%'";
            //}

            if (!(TextEmergencyPhoneNo.Text == null || TextEmergencyPhoneNo.Text.Trim() == ""))
            {
                qry += " AND application_emergency_number LIKE '%" + TextEmergencyPhoneNo.Text.Trim() + "%'";
            }
            if (!(TextSSLCMarks.Text == null || TextSSLCMarks.Text.Trim() == ""))
            {
                qry += " AND application_sslc_marks LIKE '%" + TextSSLCMarks.Text.Trim() + "%'";
            }
            //if (Radiomode.SelectedIndex > 0)
            //{
            //    qry += " AND payment_mode LIKE '%" + Radiomode.SelectedValue.ToString() + "%'";
            //}
            //no image
            

            qry += " ORDER BY application_mid DESC;";

            string countQuery = "SELECT COUNT(application_mid) AS TotalRecords FROM tbl_application WHERE application_ActiveFlag = 1";

            //if (!(TextApplicationNo.Text == null || TextApplicationNo.Text.Trim() == ""))
            //{
            //    countQuery += " AND payment_application_number LIKE '%" + TextApplicationNo.Text.Trim() + "%'";
            //}



            if (!(TextName.Text == null || TextName.Text.Trim() == ""))
            {
                countQuery += " AND application_name LIKE '%" + TextName.Text.Trim() + "%'";
            }

            if (!(TextEmailId.Text == null || TextEmailId.Text.Trim() == ""))
            {
                countQuery += " AND application_email LIKE '%" + TextEmailId.Text.Trim() + "%'";
            }

            if (!(TextPhone.Text == null || TextPhone.Text.Trim() == ""))
            {
                countQuery += " AND application_phone LIKE '%" + TextPhone.Text.Trim() + "%'";
            }

            if (!(TextDOB.Text == null || TextDOB.Text.Trim() == ""))
            {
                countQuery += " AND application_dob LIKE '%" + TextDOB.Text.Trim() + "%'";
            }

            if (RadioGender.SelectedIndex > 0)
            {
                countQuery += " AND application_gender LIKE '%" + RadioGender.SelectedValue.ToString() + "%'";
            }

            if (DropDownState.SelectedIndex > 0)
            {
                countQuery += " AND application_state LIKE '%" + DropDownState.SelectedValue.ToString() + "%'";
            }

            if (CityDropDownList.SelectedIndex > 0)
            {
                countQuery += " AND application_city LIKE '%" + CityDropDownList.SelectedValue.ToString() + "%'";
            }

            if (DropDownCourse.SelectedIndex > 0)
            {
                countQuery += " AND application_course LIKE '%" + DropDownCourse.SelectedValue.ToString() + "%'";
            }


            //if (!(TextFatherName.Text == null || TextFatherName.Text.Trim() == ""))
            //{
            //    countQuery += " AND application_father_name LIKE '%" + TextFatherName.Text.Trim() + "%'";
            //}

            //if (!(TextFatherOccupation.Text == null || TextFatherOccupation.Text.Trim() == ""))
            //{
            //    countQuery += " AND application_father_occupation LIKE '%" + TextFatherOccupation.Text.Trim() + "%'";
            //}

            //if (!(TextMotherName.Text == null || TextMotherName.Text.Trim() == ""))
            //{
            //    countQuery += " AND application_mother_name LIKE '%" + TextMotherName.Text.Trim() + "%'";
            //}

            //if (!(TextMotherOccupation.Text == null || TextMotherOccupation.Text.Trim() == ""))
            //{
            //    countQuery += " AND application_mother_occupation LIKE '%" + TextMotherOccupation.Text.Trim() + "%'";
            //}

            //if (!(TextGuardianName.Text == null || TextGuardianName.Text.Trim() == ""))
            //{
            //    countQuery += " AND application_guardian_name LIKE '%" + TextGuardianName.Text.Trim() + "%'";
            //}

            //if (!(TextGuardianOccupation.Text == null || TextGuardianOccupation.Text.Trim() == ""))
            //{
            //    countQuery += " AND application_guardian_occupation LIKE '%" + TextGuardianOccupation.Text.Trim() + "%'";
            //}

            if (!(TextEmergencyPhoneNo.Text == null || TextEmergencyPhoneNo.Text.Trim() == ""))
            {
                countQuery += " AND application_emergency_number LIKE '%" + TextEmergencyPhoneNo.Text.Trim() + "%'";
            }
            if (!(TextSSLCMarks.Text == null || TextSSLCMarks.Text.Trim() == ""))
            {
                countQuery += " AND application_sslc_marks LIKE '%" + TextSSLCMarks.Text.Trim() + "%'";
            }
     
            //no image
            string finalQuery = qry + countQuery;

            DataSet ds = dm.GetDataSet(finalQuery);

            if (ds != null && ds.Tables.Count >= 2 && ds.Tables[0].Rows.Count > 0)
            {
                lblCount.Text = ds.Tables[0].Rows.Count + " Records Found Out Of " + ds.Tables[1].Rows[0]["TotalRecords"].ToString();
                lblCount.Visible = true;

                gvapplication.DataSource = ds.Tables[0];
                gvapplication.DataBind();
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
    protected void gvapplication_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "lnkEdit")
        {
            int Mid = int.Parse(e.CommandArgument.ToString());
            GetDetails(Mid);
        }
        if (e.CommandName == "Del")
        {
            int Mid = int.Parse(e.CommandArgument.ToString());
            string query = "UPDATE tbl_application SET application_ActiveFlag = 0 WHERE application_mid = @Mid";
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

    protected void gvapplication_RowDataBound(object sender, GridViewRowEventArgs e)
    {

    }
    protected void ddlShowTop_SelectedIndexChanged(object sender, EventArgs e)
    {
        BindGrid(); // This re-binds the GridView based on new selection
    }


}
  //  private void generateStopSpamText()
  //  {
  //      //Random r = new Random();
  //      //int Fno = r.Next(1, 9);
  //      //int Sno = r.Next(1, 9);
  //      //ViewState["spam"] = Fno + Sno;
  //      //lblStopSpam.Text = Fno.ToString() + " + " + Sno.ToString() + " = ";*//
  //  }

  //  protected void btnLogin_Click(object sender, EventArgs e)
  //  {
  //      generateStopSpamText();
  //  }
  //  protected void Linkbutton1_Click(object sender, EventArgs e)
  //  {
  //      generateStopSpamText();
  //  }

  //  protected void btnsrch_Click(object sender, EventArgs e)
  //  {
  //      generateStopSpamText();
  //  }
  //  protected void btnreset_Click(object sender, EventArgs e)
  //  {
  //      generateStopSpamText();
  //  }
  //  protected void btnexcel_Click(object sender, EventArgs e)
  //  {
  //     generateStopSpamText();
  //  }
   //protected void gvapplication_RowCommand(object sender, GridViewCommandEventArgs e)
   //{
   //    generateStopSpamText();
   //}
//}
  

         


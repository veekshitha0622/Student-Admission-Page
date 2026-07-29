using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPages_OnlineApplicationForm : System.Web.UI.Page
{
    DataManager dm = new DataManager();
    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());
     string TodayDate = DateTime.Now.ToString("yyyy-MM-dd");

    protected void Page_Load(object sender, EventArgs e)
    {
        //if (Request.Cookies["UserId"] != null)

        if (!Page.IsPostBack)
        {
            TextName.Focus();
            generateStopSpamText();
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

    protected void StateDropDownList_SelectedIndexChanged(object sender, EventArgs e)
    {
    
        string selectedState = StateDropDownList.SelectedValue.ToUpper();

        CityDropDownList.Items.Clear(); // Clear existing cities

        CityDropDownList.Items.Add("-- Select City --");

        switch (selectedState)
        {
            case "KARNATAKA":
                CityDropDownList.Items.Add("MANGALORE");
                CityDropDownList.Items.Add("SULYA");
                CityDropDownList.Items.Add("SURATHKAL");
                break;

            case "KERALA":
                CityDropDownList.Items.Add("KOCHI");
                CityDropDownList.Items.Add("TRIVANDRUM");
                CityDropDownList.Items.Add("CALICUT");
                break;

            case "ANDRA PRADESH":
                CityDropDownList.Items.Add("VIJAYAWADA");
                CityDropDownList.Items.Add("VISAKHAPATNAM");
                CityDropDownList.Items.Add("GUNTUR");
                break;

            case "TAMILNADU":
                CityDropDownList.Items.Add("CHENNAI");
                CityDropDownList.Items.Add("COIMBATORE");
                CityDropDownList.Items.Add("MADURAI");
                break;

        }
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


    public void UploadSSLC()
    {

        try
        {
            string filename = System.IO.Path.GetFileName(FileSSLC.PostedFile.FileName);
            string randomno = DateTime.Now.Ticks.ToString();
            HttpPostedFile file = FileSSLC.PostedFile;
            if ((file != null) && (file.ContentLength > 0))
            {
                int iFileSize = file.ContentLength;
                if (iFileSize <= 2097152)  //2mb
                {
                    string sImageFileExtension = filename.Substring(filename.LastIndexOf(".")).ToLower();
                    if (sImageFileExtension == ".gif" || sImageFileExtension == ".png" || sImageFileExtension == ".jpg" || sImageFileExtension == ".jpeg" || sImageFileExtension == ".bmp")
                    {
                        string newfilename = randomno + sImageFileExtension;
                        string uploadPath = ConfigurationManager.AppSettings["UploadFolder"];
                        string strFPath = "~/RegPhoto/" + TextName.Text.ToUpper().Replace(' ', '_') + "_" + newfilename;
                        FileSSLC.PostedFile.SaveAs(Server.MapPath(strFPath));
                        lblSSLC.Text = strFPath;
                        //Session["MYPHOTO_Reg"] = strFPath;
                    }
                    else
                    {
                        lblSSLC.Text = "Please Select Valid File";
                        // Session["MYPHOTO_Reg"] = "Please Select Valid File";
                    }
                }

            }
            else
            {
                lblSSLC.Text = "Please Select Valid File";
                //Session["MYPHOTO_Reg"] = "Please Select Valid File";
            }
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
            string filename = System.IO.Path.GetFileName(FilePhoto.PostedFile.FileName);
            string randomno = DateTime.Now.Ticks.ToString();
            HttpPostedFile file = FilePhoto.PostedFile;
            if ((file != null) && (file.ContentLength > 0))
            {
                int iFileSize = file.ContentLength;
                if (iFileSize <= 2097152)  //2mb
                {
                    string sImageFileExtension = filename.Substring(filename.LastIndexOf(".")).ToLower();
                    if (sImageFileExtension == ".gif" || sImageFileExtension == ".png" || sImageFileExtension == ".jpg" || sImageFileExtension == ".jpeg" || sImageFileExtension == ".bmp")
                    {
                        string newfilename = randomno + sImageFileExtension;

                        string strFPath = "~/RegPhoto/" + TextName.Text.ToUpper().Replace(' ', '_') + "_" + newfilename;
                        FilePhoto.PostedFile.SaveAs(Server.MapPath(strFPath));
                        lblPhoto.Text = strFPath;
                        //Session["MYPHOTO_Reg"] = strFPath;
                    }
                    else
                    {
                        lblPhoto.Text = "Please Select Valid Photo";
                        // Session["MYPHOTO_Reg"] = "Please Select Valid Photo";
                    }
                }

            }
            else
            {
                lblPhoto.Text = "Please Select Valid Photo";
                //Session["MYPHOTO_Reg"] = "Please Select Valid Photo";
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }

    public void UploadID()
    {

        try
        {
            string filename = System.IO.Path.GetFileName(FileID.PostedFile.FileName);
            string randomno = DateTime.Now.Ticks.ToString();
            HttpPostedFile file = FileID.PostedFile;
            if ((file != null) && (file.ContentLength > 0))
            {
                int iFileSize = file.ContentLength;
                if (iFileSize <= 2097152)  //2mb
                {
                    string sImageFileExtension = filename.Substring(filename.LastIndexOf(".")).ToLower();
                    if (sImageFileExtension == ".gif" || sImageFileExtension == ".png" || sImageFileExtension == ".jpg" || sImageFileExtension == ".jpeg" || sImageFileExtension == ".bmp")
                    {
                        string newfilename = randomno + sImageFileExtension;

                        string strFPath = "~/RegPhoto/" + TextName.Text.ToUpper().Replace(' ', '_') + "_" + newfilename;
                        FileID.PostedFile.SaveAs(Server.MapPath(strFPath));
                        lblID.Text = strFPath;
                        //Session["MYPHOTO_Reg"] = strFPath;
                    }
                    else
                    {
                        lblID.Text = "Please Select Valid Photo";
                        // Session["MYPHOTO_Reg"] = "Please Select Valid Photo";
                    }
                }

            }
            else
            {
                lblID.Text = "Please Select Valid Photo";
                //Session["MYPHOTO_Reg"] = "Please Select Valid Photo";
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }



    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
           // int application_mid = int.Parse(Request.Cookies["UserId"].Value);
            string name = TextName.Text;
            string emailid = TextEmailId.Text;
            string phoneno = TextPhoneNo.Text;
            string dob = TextDOB.Text;
            string gender = RadioGender.SelectedValue;
            string address = TextAddress.Text;
            string state = StateDropDownList.SelectedValue;
            string city = CityDropDownList.SelectedValue;
            string pincode = TextPincode.Text;
            string course = CourseDropDownList.SelectedValue;
            string fathername = TextFatherName.Text;
            string fatheroccupation = TextFatherOccupation.Text;
            string mothername = TextMotherName.Text;
            string motheroccupation = TextMotherOccupation.Text;
            string guardname = TextGuardianName.Text;
            string guardoccupation = TextGuardianOccupation.Text;
            string emergencyphone = TextEmergencyPhoneNo.Text;
            string sslcmarks = TextSSLCMarks.Text;
            string filesslc = "";
            string filephoto = "";
            string fileidcard = "";

            if (Buttonsubmit.Text == "Submit")
            {
                if (FileSSLC.HasFile)
                {
                    UploadSSLC();
                }
                if (FilePhoto.HasFile)
                {
                    UploadPhoto();
                }
                if (FileID.HasFile)
                {
                    UploadID();
                }
                if (lblSSLC.Text == "Please Select Valid File")
                {
                    Response.Write("<script>alert('" + lblSSLC.Text + "');</script>");
                }
                else if(lblPhoto.Text == "Please Select Valid Photo")
                {
                    //Response.Write("<script>alert(" + lblPhoto.Text + ");<script>");
                    Response.Write("<script>alert('" + lblPhoto.Text + "');</script>");

                }
                else if(lblID.Text == "Please Select Valid Photo")
                {
                    Response.Write("<script>alert('" + lblID.Text + "');</script>");
                }
                else
                {
                    if (lblSSLC.Text == "")
                        lblSSLC.Text = "../ASPX_Images/noimage.jpg";
                    filesslc = lblSSLC.Text;

                    if (lblPhoto.Text == "")
                        lblPhoto.Text = "../ASPX_Images/noimage.jpg";
                    filephoto = lblPhoto.Text;

                    if (lblID.Text == "")
                        lblID.Text = "../ASPX_Images/noimage.jpg";
                    fileidcard = lblID.Text;




                    string qry = @"INSERT INTO tbl_application(application_name,application_email,application_phone,application_dob,application_gender,application_address,application_state,application_city,application_pincode,application_course,application_father_name,application_father_occupation,application_mother_name,application_mother_occupation,application_guardian_name,application_guardian_occupation,application_emergency_number,application_sslc_marks,application_sslc_markscard,application_photo,application_idcard,application_created_on)
               VALUES (@Name,@Email,@Phone,@DOB,@Gender,@Address,@State,@City,@Pincode,@Course,@Fathername,@Fatheroccupation,@Mothername,@Motheroccupation,@Guardianname,@Guardianoccupation,@EmergencyNumber,@SSLCmarks,@FileSSLC,@FilePhoto,@FileID,@TodayDate);
               SELECT SCOPE_IDENTITY();";

                    objsql.Open();
                    SqlCommand cmd = new SqlCommand(qry, objsql);
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", emailid);
                    cmd.Parameters.AddWithValue("@Phone", phoneno);
                    cmd.Parameters.AddWithValue("@DOB", dob);
                    cmd.Parameters.AddWithValue("@Gender", gender);
                    cmd.Parameters.AddWithValue("@Address", address);
                    cmd.Parameters.AddWithValue("@State", state);
                    cmd.Parameters.AddWithValue("@City", city);
                    cmd.Parameters.AddWithValue("@Pincode", pincode);
                    cmd.Parameters.AddWithValue("@Course", course);
                    cmd.Parameters.AddWithValue("@Fathername", fathername);
                    cmd.Parameters.AddWithValue("@Fatheroccupation",fatheroccupation);
                    cmd.Parameters.AddWithValue("@Mothername", mothername);
                    cmd.Parameters.AddWithValue("@Motheroccupation",motheroccupation);
                    cmd.Parameters.AddWithValue("@Guardianname", guardname);
                    cmd.Parameters.AddWithValue("@Guardianoccupation", guardoccupation);
                    cmd.Parameters.AddWithValue("@EmergencyNumber", emergencyphone);
                    cmd.Parameters.AddWithValue("@SSLCmarks", sslcmarks);
                    cmd.Parameters.AddWithValue("@FileSSLC",filesslc);
                    cmd.Parameters.AddWithValue("@FilePhoto",filephoto);
                    cmd.Parameters.AddWithValue("@FileID", fileidcard);
                    cmd.Parameters.AddWithValue("@TodayDate", TodayDate);
                    
                    object result = cmd.ExecuteScalar();
                 
                    objsql.Close();

                    if (result != null)
                    {
                        int newID = Convert.ToInt32(Convert.ToDecimal(result)); 

                        string appNumber = "APP" + newID.ToString("D3");

                        string updateQuery = "UPDATE tbl_application SET application_number = @AppNo WHERE application_mid = @ID";
                        objsql.Open();
                        SqlCommand cmd2 = new SqlCommand(updateQuery, objsql);
                        cmd2.Parameters.AddWithValue("@AppNo", appNumber);
                        cmd2.Parameters.AddWithValue("@ID", newID);
                        cmd2.ExecuteNonQuery();
                        objsql.Close();
                        generateStopSpamText();
                        ShowMessageAndRedirect("Submitted Successfully! Your Application Number is: " + appNumber, "PaymentApplication.aspx");
                       
                    }
                    else
                    {
                        ShowMessageAndRedirect("Sorry, Try Again!", "OnlineApplicationForm.aspx");
                    }

                }
               
            }

        }


        catch (Exception ex)
        {
            ex.Data.Clear();
        }

    }

  

    protected void btnreset_Click(object sender, EventArgs e)
    {
        TextName.Text = "";
        TextEmailId.Text ="";
        TextPhoneNo.Text ="";
        TextDOB.Text = "";
        RadioGender.ClearSelection();  
        TextAddress.Text ="";
        StateDropDownList.SelectedIndex = 0;

        CityDropDownList.SelectedIndex = 0;
        TextPincode.Text ="";
        CourseDropDownList.SelectedValue ="";
        TextFatherName.Text ="";
        TextFatherOccupation.Text ="";
        TextMotherName.Text ="";
        TextMotherOccupation.Text ="";
        TextGuardianName.Text ="";
        TextGuardianOccupation.Text ="";
        TextEmergencyPhoneNo.Text ="";
        TextSSLCMarks.Text = "";
        PreviewImage.ImageUrl = "";
        PreviewPhoto.ImageUrl = "";
        PreviewID.ImageUrl = "";
        textStopSpam.Text = "";         // ✅ clears CAPTCHA input
        
       
        //lblSSLC.Text = "";
        //lblPhoto.Text = "";
        //lblID.Text = "";

        
    }
    protected void Linkbutton1_Click(object sender, EventArgs e)
    {
        generateStopSpamText();
    }

 
}
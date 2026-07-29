using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPages_AdminLogin : System.Web.UI.Page
{
      DataManager dm= new DataManager();
    SqlConnection objsql = new SqlConnection(ConfigurationManager.AppSettings["ConnStr"].ToString());
    protected void Page_Load(object sender, EventArgs e)
    {
        //if (Request.Cookies["UserId"] != null)
        //{
        if (!Page.IsPostBack)
        {
            TextEmailId.Focus();
            generateStopSpamText();
        }
        //}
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
    private void generateStopSpamText()
    {
        Random r = new Random();
        int Fno = r.Next(1, 9);
        int Sno = r.Next(1, 9);
        ViewState["spam"] = Fno + Sno;
        lblStopSpam.Text = Fno.ToString() + " + " + Sno.ToString() + " = ";
    }
    public void ShowMessage(string msg)
    {

        StringBuilder bd = new StringBuilder();
        bd.Append(@"<script type='txt/javascript'>");
        bd.Append("Alert('" + msg + "');");
        bd.Append(@"</script>");
        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "Message", bd.ToString(), false);
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        try
        {
            if (textStopSpam.Text == ViewState["spam"].ToString())
            {
                string emailid = TextEmailId.Text;
                string password = TextPassword.Text;

                string qry = "select login_mid,login_emailid from tbl_login where login_emailid='" + emailid + "' and login_password='" + password + "' and login_activeflag=1";
                int res = 0;

                objsql.Open();
                SqlCommand cmd = new SqlCommand(qry, objsql);
                SqlDataReader d = cmd.ExecuteReader();
                while (d.Read())
                {
                    res = int.Parse(d["login_mid"].ToString());
                }
                objsql.Close();

                if (res > 0)
                {
                    Response.Cookies["UserId"].Value = res.ToString();
                    Response.Cookies["UserId"].Expires = DateTime.Now.AddDays(1);
                    Response.Redirect("AdminHome.aspx", false);
                }
                else
                {
                    // Just reload login page silently
                    Response.Redirect("AdminLogin.aspx", false);
                }
            }
            else
            {
                // Invalid captcha: quietly clear it and refocus
                textStopSpam.Text = "";
                textStopSpam.Focus();
                generateStopSpamText(); // regenerate new captcha
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear(); // optional: log this
        }
    }


    protected void btnReset_Click(object sender, EventArgs e)
    {
        //generateStopSpamText();
        
        Clearall();
    }

    private void Clearall()
    {
        TextEmailId.Text = "";
        TextPassword.Text = "";
        textStopSpam.Text = "";
        
    }

    
    protected void Linkbutton1_Click(object sender, EventArgs e)
    {
        generateStopSpamText();
    }

}

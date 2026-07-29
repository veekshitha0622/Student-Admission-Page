using System;
using System.Data;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;
using System.Data.SqlClient;


/// <summary>
/// Summary description for DataManager
/// </summary>
public class DataManager
{
    public SqlConnection myConn;
    private SqlTransaction myTrans;
    public int ConnectionTimeOut;


    public DataManager()
    {
    }

    //Get values from Config Settings
    public static string GetConfig(string configSettingName)
    {
        return
System.Configuration.ConfigurationManager.AppSettings[configSettingName];
    }
    public DataView GetDataView(string a_strSQLCommand)
    {

        DataView oDV = new DataView();
        try
        {
            DataTable oDT;
            System.Data.SqlClient.SqlDataReader oSQLDR = GetSQLDataReader(a_strSQLCommand);
            oDT = new DataTable("tmpTable");
            DataRow oDR;
            for (int iCount = 0; iCount < oSQLDR.FieldCount - 1; iCount++)
            {
                oDT.Columns.Add(oSQLDR.GetName(iCount), oSQLDR.GetFieldType(iCount));
            }
            while (oSQLDR.Read())
            {
                oDR = oDT.NewRow();
                for (int iCount = 0; iCount < oSQLDR.FieldCount - 1; iCount++)
                {
                    oDR.ItemArray[iCount] = oSQLDR.GetValue(iCount);
                }
                oDT.Rows.Add(oDR);
            }
            oSQLDR.Close();
            oDV.AllowDelete = false;
            oDV.AllowEdit = false;
            oDV.AllowNew = false;

        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
        return oDV;
    }
    # region Routine to Establish SQL Connection
    /* ------------------------------------------
       Routine to establish SQL Connection
      ------------------------------------------*/
    public bool OpenSQLConnection()
    {
        bool bAttemptToConnect = false;
        try
        {
            if (myConn == null)
                bAttemptToConnect = true;
            if (bAttemptToConnect == false)
            {
                if ((myConn.State == ConnectionState.Closed) || (myConn.State == ConnectionState.Broken))
                    bAttemptToConnect = true;
            }
            if (bAttemptToConnect)
            {
              myConn = new SqlConnection();
              myConn.ConnectionString = GetConnectionString();
              myConn.Open();
            }
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
        return bAttemptToConnect;
    }

    public void CloseConnection()
    {
        try
        {
            if (myConn.State == ConnectionState.Open)
                myConn.Close();
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
        }
    }
    public string GetConnectionString()
    {
        string strConnectionString = ConfigurationManager.AppSettings["ConnStr"];
        return strConnectionString;
    }

    public DataSet GetDataSet(string a_strDataSource)
    {
        System.Data.SqlClient.SqlDataAdapter myAdapter;
        DataSet DS;
        try
        {
                DS= new DataSet();
                myAdapter = new 
                System.Data.SqlClient.SqlDataAdapter(a_strDataSource,GetConnectionString());
                myAdapter.SelectCommand.CommandTimeout = ConnectionTimeOut;
                myAdapter.Fill(DS);
                myAdapter.Dispose();
                myAdapter = null;
                return DS;
            
         }
          catch (Exception ex)
            {
              ex.Data.Clear();
              return null;
            }
        finally
        {
            // DS.Dispose();
        }
    }
    #  endregion


    
    /*------------------------------------------------------
       'Routine to Execute SQL Command
       '----------------------------------------------------------*/

    public string ExecuteSQLCommand(string a_strSQLCommand, bool a_bReturnValue)
    {
        if (!a_bReturnValue)
        {
            if (OpenSQLConnection())
            {
                System.Data.SqlClient.SqlCommand objCommand = new
  System.Data.SqlClient.SqlCommand(a_strSQLCommand);
                try
                {
                    objCommand.Connection = myConn;
                    objCommand.CommandType = CommandType.Text;
                    objCommand.ExecuteNonQuery();
                    objCommand.Dispose();
                    return string.Empty;
                }
                catch (Exception ex)
                {
                    return ex.Message.Trim();
                }
            }
            else
            {
                return "Connection Failed";
            }
        }
        else
        {
            try
            {
                DataView oDv = GetDataView(a_strSQLCommand);
                DataTable oDt = oDv.Table;
                if (oDt == null)
                {
                    return String.Empty;
                }
                string strRetString = String.Empty;
                try
                {
                    strRetString = oDt.Rows[0].ItemArray[0] as string;
                }
                catch (Exception ex)
                {
                    ex.Data.Clear();
                }
                oDt.Dispose();
                oDt = null;
                return strRetString;
            }
            catch (Exception ex)
            {
                ex.Data.Clear();
                return String.Empty;
            }
        }
    }

    public SqlDataReader GetSQLDataReader(string a_strSQLCommand)
    {
        System.Data.SqlClient.SqlDataReader oSQLDR;
        System.Data.SqlClient.SqlCommand objCommand;
        try
        {
            bool AttemptToConnect = OpenSQLConnection();
            objCommand = new System.Data.SqlClient.SqlCommand(a_strSQLCommand);
            objCommand.Connection = myConn;
            objCommand.CommandTimeout = ConnectionTimeOut;
            objCommand.CommandType = CommandType.Text;
            oSQLDR = objCommand.ExecuteReader();
            objCommand.Dispose();
            return oSQLDR;
        }
        catch (Exception ex)
        {
            ex.Data.Clear();
            return null;
        }
    }
    public bool CheckIsRecordExist(string a_strChkSQLCommand)
    {
        System.Data.SqlClient.SqlCommand objCommand;
        bool RecordExists = false;

        try
        {
            bool AttemptToConnect = OpenSQLConnection();
            objCommand = new
System.Data.SqlClient.SqlCommand(a_strChkSQLCommand);
            objCommand.Connection = myConn;
            objCommand.CommandTimeout = ConnectionTimeOut;
            objCommand.CommandType = CommandType.Text;
            string result = Convert.ToString(objCommand.ExecuteScalar());
            objCommand.Dispose();

            if (result != "")
            {
                RecordExists = true;
            }

            return RecordExists;
        }
        catch (SqlException ex)
        {
            ex.Data.Clear();
            return RecordExists;
        }
        finally
        {
            CloseConnection();
        }
    }
    public string BindtoGrid(GridView grdDefault, string strSql)
    {
        string count = "0";
        try
        {
           
            DataSet DS = new DataSet();
            DS = GetDataSet(strSql);
            grdDefault.DataSource = DS.Tables[0];
            count = DS.Tables[0].Rows.Count.ToString();
            grdDefault.DataBind();
        }
        catch
        {
            count = "0";
        }
        return count;
    }

    public void BindToDDL(DropDownList drpexpl, string strQry)
    {
        try
        {
            DataSet ds;
            ds = GetDataSet(strQry);
            drpexpl.DataSource = ds.Tables[0];
            drpexpl.DataTextField = ds.Tables[0].Columns[1].ToString();
            drpexpl.DataValueField = ds.Tables[0].Columns[0].ToString();
            drpexpl.DataBind();
        }
        catch (Exception ex)
        {

        }
    }

    public string BindtoDataList(DataList dlDefault, string strSql)
    {
        string count = "0";
        try
        {
            DataSet DS = new DataSet();
            DS = GetDataSet(strSql);
            dlDefault.DataSource = DS.Tables[0];
            count = DS.Tables[0].Rows.Count.ToString();
            dlDefault.DataBind();
        }
        catch
        {
            count = "0";
        }
        return count;
    }
 }
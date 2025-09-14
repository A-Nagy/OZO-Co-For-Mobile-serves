using System;
using System.Web;
using System.Web.Services;
using System.Web.Services.Protocols;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Data;

public class OZO_Co_Class
{
    public SqlConnection conn = new SqlConnection();
    public SqlCommand cmd = new SqlCommand();
    public DataTable dt = new DataTable();
    public string errmsg;
    static DataTable dtper = new DataTable();
    public DataTable perm()
    {
        return dtper;
    }
    public OZO_Co_Class()
    {
        conn.ConnectionString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|OZODB.mdf;Integrated Security=True;User Instance=True";
    }
    public string rundml(string stmt)
    {
        try
        {
            cmd.CommandText = stmt;
            cmd.Connection = conn;
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
            return "ok";
        }
        catch(SqlException ex)
        {
            errmsg = ex.Message;
            conn.Close();
            return errmsg;
        }
    }
    public DataTable runquery(string stmt)
    {
        try
        {
            cmd.CommandText = stmt;
            cmd.Connection = conn;
            DataTable tbl = new DataTable();
            conn.Open();
            tbl.Load( cmd.ExecuteReader());
            if(stmt.Contains("view user"))
            {
                dtper = new DataTable();
                dtper.Load(cmd.ExecuteReader());
            }
            conn.Close();
            return tbl;
        }
        catch (SqlException ex)
        {
            conn.Close();
            return null;
        }
        
    }
    public string runq(string stmt)
    {
        dt = new DataTable();
        try
        {
            cmd.CommandText = stmt;
            cmd.Connection = conn;
            conn.Open();
            dt.Load(cmd.ExecuteReader());

        }
        catch (SqlException ex)
        {
            conn.Close();
            errmsg = ex.Message;
        }
        finally
        {
            conn.Close();
        }
        return errmsg;
    }

}

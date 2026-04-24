using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace ESmartHealthCard
{
    public partial class branch : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) DataShow(); }
        public void DataShow() { using (SqlConnection con = new SqlConnection(connStr)) { SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM branch", con); DataTable dt = new DataTable(); sda.Fill(dt); GridView1.DataSource = dt; GridView1.DataBind(); } }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO branch (branchid, name, address) VALUES (@id, @name, @addr)", con);
                cmd.Parameters.AddWithValue("@id", txtbranchid.Text); cmd.Parameters.AddWithValue("@name", txtname.Text); cmd.Parameters.AddWithValue("@addr", txtaddress.Text);
                cmd.ExecuteNonQuery(); DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Branch Saved Successfully!');", true);
            }
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("UPDATE branch SET name=@name, address=@addr WHERE branchid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtbranchid.Text); cmd.Parameters.AddWithValue("@name", txtname.Text); cmd.Parameters.AddWithValue("@addr", txtaddress.Text);
                cmd.ExecuteNonQuery(); DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Branch Updated Successfully!');", true);
            }
        }

        protected void btndelete_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM branch WHERE branchid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtbranchid.Text);
                cmd.ExecuteNonQuery(); DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Branch Deleted Successfully!');", true);
            }
        }

        protected void txtsearch_Click(object sender, EventArgs e) { /* Search Logic */ }
        protected void txthome_Click(object sender, EventArgs e) { Response.Redirect("Chairman.aspx"); }
    }
}
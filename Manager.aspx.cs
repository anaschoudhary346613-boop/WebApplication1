using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ESmartHealthCard
{
    public partial class Manager : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) DataShow(); }

        public void DataShow()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM managers", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void btnsave_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO managers (managerid, name, mobile, address, emailid, password) VALUES (@id, @name, @mobile, @addr, @email, @pass)", con);
                cmd.Parameters.AddWithValue("@id", txtmanagerid.Text); cmd.Parameters.AddWithValue("@name", txtname.Text); cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                cmd.Parameters.AddWithValue("@addr", txtaddress.Text); cmd.Parameters.AddWithValue("@email", txtemail.Text); cmd.Parameters.AddWithValue("@pass", txtpassword.Text);
                cmd.ExecuteNonQuery(); DataShow();
            }
        }

        protected void btndelete_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM managers WHERE managerid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtmanagerid.Text); cmd.ExecuteNonQuery(); DataShow();
            }
        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM managers WHERE managerid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtmanagerid.Text);
                SqlDataAdapter sd = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable(); sd.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    txtname.Text = dt.Rows[0]["name"].ToString(); txtmobile.Text = dt.Rows[0]["mobile"].ToString();
                    txtaddress.Text = dt.Rows[0]["address"].ToString(); txtemail.Text = dt.Rows[0]["emailid"].ToString(); txtpassword.Text = dt.Rows[0]["password"].ToString();
                }
            }
        }
        protected void btnload_Click(object sender, EventArgs e) { DataShow(); }
        protected void txthome_Click(object sender, EventArgs e) { Response.Redirect("Chairman.aspx"); }
    }
}
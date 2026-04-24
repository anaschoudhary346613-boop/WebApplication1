using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace ESmartHealthCard
{
    public partial class Doctor : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) DataShow(); }

        public void DataShow()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM doctors", con);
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
                SqlCommand check = new SqlCommand("SELECT doctorid FROM doctors WHERE doctorid=@id", con);
                check.Parameters.AddWithValue("@id", txtdoctorid.Text);
                SqlDataAdapter sd = new SqlDataAdapter(check);
                DataTable dt = new DataTable();
                sd.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "alert('Doctor ID Already Exists');", true);
                }
                else
                {
                    string query = "INSERT INTO doctors (doctorid, name, mobile, address, branch, emailid, password) VALUES (@id, @name, @mobile, @addr, @branch, @email, @pass)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", txtdoctorid.Text);
                    cmd.Parameters.AddWithValue("@name", txtname.Text);
                    cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                    cmd.Parameters.AddWithValue("@addr", txtaddress.Text);
                    cmd.Parameters.AddWithValue("@branch", DropDownList1.SelectedItem.Text);
                    cmd.Parameters.AddWithValue("@email", txtemail.Text);
                    cmd.Parameters.AddWithValue("@pass", txtpassword.Text);
                    cmd.ExecuteNonQuery();
                    DataShow();

                    // NEW POPUP CALL
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Doctor Added Successfully!');", true);
                }
            }
        }

        protected void btnedit_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = "UPDATE doctors SET name=@name, mobile=@mobile, address=@addr, branch=@branch, emailid=@email, password=@pass WHERE doctorid=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", txtdoctorid.Text);
                cmd.Parameters.AddWithValue("@name", txtname.Text);
                cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                cmd.Parameters.AddWithValue("@addr", txtaddress.Text);
                cmd.Parameters.AddWithValue("@branch", DropDownList1.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@email", txtemail.Text);
                cmd.Parameters.AddWithValue("@pass", txtpassword.Text);
                cmd.ExecuteNonQuery();
                DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Doctor Updated Successfully!');", true);
            }
        }

        protected void btndelete_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM doctors WHERE doctorid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtdoctorid.Text);
                cmd.ExecuteNonQuery();
                DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Doctor Deleted Successfully!');", true);
            }
        }

        protected void btnsearch_Click(object sender, EventArgs e)
        {
            // Keep search as is
            using (SqlConnection con = new SqlConnection(connStr)) { /* Search Logic... */ }
        }
        protected void btnload_Click(object sender, EventArgs e) { DataShow(); }
        protected void txthome_Click(object sender, EventArgs e) { Response.Redirect("Chairman.aspx"); }
    }
}
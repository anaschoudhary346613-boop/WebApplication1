using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace ESmartHealthCard
{
    public partial class Reception : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) DataShow();
        }

        public void DataShow()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM dbo.receptionist", con);
                DataTable dt = new DataTable();
                int v = sda.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // --- SEARCH RECEPTIONIST ---
        protected void btnsearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtreceptionid.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Please Enter Reception ID to search');", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM receptionist WHERE receptionid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtreceptionid.Text);

                SqlDataAdapter sd = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sd.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    txtname.Text = dt.Rows[0]["name"].ToString();
                    txtmobile.Text = dt.Rows[0]["mobile"].ToString();
                    txtaddress.Text = dt.Rows[0]["address"].ToString();

                    string branch = dt.Rows[0]["branch"].ToString();
                    if (DropDownList1.Items.FindByText(branch) != null) DropDownList1.SelectedValue = branch;

                    txtemail.Text = dt.Rows[0]["emailid"].ToString();
                    txtpassword.Text = dt.Rows[0]["password"].ToString();
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Receptionist Not Found!');", true);
                    txtname.Text = ""; txtmobile.Text = ""; txtaddress.Text = ""; txtemail.Text = ""; txtpassword.Text = "";
                }
            }
        }

        // --- SAVE RECEPTIONIST ---
        protected void btnsave_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtreceptionid.Text) || string.IsNullOrEmpty(txtname.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Please Enter Reception ID and Name');", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Check if ID already exists
                SqlCommand check = new SqlCommand("SELECT receptionid FROM receptionist WHERE receptionid=@id", con);
                check.Parameters.AddWithValue("@id", txtreceptionid.Text);
                SqlDataAdapter sd = new SqlDataAdapter(check);
                DataTable dt = new DataTable();
                sd.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Reception ID Already Exists');", true);
                }
                else
                {
                    SqlCommand cmd = new SqlCommand("INSERT INTO receptionist (receptionid, name, mobile, address, branch, emailid, password) VALUES (@id, @name, @mobile, @addr, @branch, @email, @pass)", con);
                    cmd.Parameters.AddWithValue("@id", txtreceptionid.Text);
                    cmd.Parameters.AddWithValue("@name", txtname.Text);
                    cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                    cmd.Parameters.AddWithValue("@addr", txtaddress.Text);
                    cmd.Parameters.AddWithValue("@branch", DropDownList1.SelectedItem.Text);
                    cmd.Parameters.AddWithValue("@email", txtemail.Text);
                    cmd.Parameters.AddWithValue("@pass", txtpassword.Text);

                    cmd.ExecuteNonQuery();
                    DataShow();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Receptionist Added Successfully!');", true);
                }
            }
        }

        // --- EDIT RECEPTIONIST ---
        protected void btnedit_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtreceptionid.Text)) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("UPDATE receptionist SET name=@name, mobile=@mobile, address=@addr, branch=@branch, emailid=@email, password=@pass WHERE receptionid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtreceptionid.Text);
                cmd.Parameters.AddWithValue("@name", txtname.Text);
                cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                cmd.Parameters.AddWithValue("@addr", txtaddress.Text);
                cmd.Parameters.AddWithValue("@branch", DropDownList1.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@email", txtemail.Text);
                cmd.Parameters.AddWithValue("@pass", txtpassword.Text);

                cmd.ExecuteNonQuery();
                DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Receptionist Updated Successfully!');", true);
            }
        }

        // --- DELETE RECEPTIONIST ---
        protected void btndelete_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtreceptionid.Text)) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM receptionist WHERE receptionid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtreceptionid.Text);

                cmd.ExecuteNonQuery();
                DataShow();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Receptionist Deleted Successfully!');", true);
            }
        }

        protected void btnload_Click(object sender, EventArgs e)
        {
            DataShow();
        }

        protected void txtlogout_Click(object sender, EventArgs e)
        {
            Response.Redirect("Chairman.aspx");
        }
    }
}
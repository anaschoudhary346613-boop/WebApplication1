using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace ESmartHealthCard
{
    public partial class patient : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadData();
        }

        void LoadData()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter("Select * from patient", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        // --- SEARCH BUTTON (The Fix) ---
        protected void Button4_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtpatientid.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Please Enter Patient ID');", true);
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Fetch details based on Patient ID
                SqlCommand cmd = new SqlCommand("SELECT * FROM patient WHERE patientid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtpatientid.Text);

                SqlDataAdapter sd = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sd.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    // Fill textboxes with data
                    txtname.Text = dt.Rows[0]["name"].ToString();
                    txtmobile.Text = dt.Rows[0]["mobile"].ToString();
                    txtemail.Text = dt.Rows[0]["email"].ToString();
                    txtcardno.Text = dt.Rows[0]["cardno"].ToString();
                    txtaddress.Text = dt.Rows[0]["address"].ToString();

                    // Handle Dropdowns safely
                    string cType = dt.Rows[0]["cardtype"].ToString();
                    if (DropDownList1.Items.FindByText(cType) != null) DropDownList1.SelectedValue = cType;

                    string validity = dt.Rows[0]["cardvalidity"].ToString();
                    if (DropDownList2.Items.FindByText(validity) != null) DropDownList2.SelectedValue = validity;
                }
                else
                {
                    // Show Error Popup if not found
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Patient Not Found!');", true);

                    // Clear fields
                    txtname.Text = ""; txtmobile.Text = ""; txtemail.Text = ""; txtcardno.Text = ""; txtaddress.Text = "";
                }
            }
        }

        // SAVE
        protected void Button1_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("INSERT INTO patient (patientid, name, mobile, email, cardtype, cardno, cardvalidity, address) VALUES (@id, @name, @mobile, @email, @ctype, @cno, @valid, @addr)", con);
                cmd.Parameters.AddWithValue("@id", txtpatientid.Text);
                cmd.Parameters.AddWithValue("@name", txtname.Text);
                cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                cmd.Parameters.AddWithValue("@email", txtemail.Text);
                cmd.Parameters.AddWithValue("@ctype", DropDownList1.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@cno", txtcardno.Text);
                cmd.Parameters.AddWithValue("@valid", DropDownList2.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@addr", txtaddress.Text);

                cmd.ExecuteNonQuery();
                LoadData();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Patient Saved Successfully!');", true);
            }
        }

        // UPDATE
        protected void Button2_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("UPDATE patient SET name=@name, mobile=@mobile, email=@email, cardtype=@ctype, cardno=@cno, cardvalidity=@valid, address=@addr WHERE patientid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtpatientid.Text);
                cmd.Parameters.AddWithValue("@name", txtname.Text);
                cmd.Parameters.AddWithValue("@mobile", txtmobile.Text);
                cmd.Parameters.AddWithValue("@email", txtemail.Text);
                cmd.Parameters.AddWithValue("@ctype", DropDownList1.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@cno", txtcardno.Text);
                cmd.Parameters.AddWithValue("@valid", DropDownList2.SelectedItem.Text);
                cmd.Parameters.AddWithValue("@addr", txtaddress.Text);

                cmd.ExecuteNonQuery();
                LoadData();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Patient Updated Successfully!');", true);
            }
        }

        // DELETE
        protected void Button3_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("DELETE FROM patient WHERE patientid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtpatientid.Text);
                cmd.ExecuteNonQuery();
                LoadData();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal('Patient Deleted Successfully!');", true);
            }
        }

        protected void Button5_Click(object sender, EventArgs e) { LoadData(); }

        protected void btncard_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtpatientid.Text))
            {
                Response.Redirect("PatientRegistration.aspx?id=" + txtpatientid.Text);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Please Search Patient First');", true);
            }
        }

        protected void txthome_Click(object sender, EventArgs e) { Response.Redirect("Chairman.aspx"); }
    }
}
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ESmartHealthCard
{
    public partial class PatientRegistration : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if an ID was passed in the URL (e.g., PatientRegistration.aspx?id=301)
                string patientId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(patientId))
                {
                    LoadCardDetails(patientId);
                }
            }
        }

        private void LoadCardDetails(string id)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM patient WHERE patientid = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.Read())
                {
                    lblID.Text = rdr["patientid"].ToString();
                    lblName.Text = rdr["name"].ToString();
                    lblMobile.Text = rdr["mobile"].ToString();
                    lblCardType.Text = rdr["cardtype"].ToString();
                    lblValidity.Text = rdr["cardvalidity"].ToString();
                }
                else
                {
                    Response.Write("<script>alert('Patient not found!');</script>");
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Patient.aspx");
        }
    }
}
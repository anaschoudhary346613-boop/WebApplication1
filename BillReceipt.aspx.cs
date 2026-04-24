using System;
using System.Data.SqlClient;
using System.Configuration;

namespace ESmartHealthCard
{
    public partial class BillReceipt : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string patientId = Request.QueryString["id"];
                if (!string.IsNullOrEmpty(patientId))
                {
                    LoadReceiptDetails(patientId);
                }
            }
        }

        private void LoadReceiptDetails(string id)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Notice: I removed PaymentDate from this query so it won't crash!
                string query = @"
                    SELECT TOP 1 
                        p.patientid, p.name, p.cardtype, 
                        pay.Amount, pay.Discount, pay.FinalAmount, pay.PaymentMode
                    FROM patient p
                    INNER JOIN PatientPayment pay ON p.patientid = pay.PatientId
                    WHERE p.patientid = @id
                    ORDER BY pay.PaymentId DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.Read())
                {
                    lblPatientId.Text = rdr["patientid"].ToString();
                    lblName.Text = rdr["name"].ToString();
                    lblCardType.Text = rdr["cardtype"].ToString();

                    lblAmount.Text = rdr["Amount"].ToString();
                    lblDiscount.Text = rdr["Discount"].ToString();
                    lblFinalAmount.Text = rdr["FinalAmount"].ToString();
                    lblMode.Text = rdr["PaymentMode"].ToString();

                    // Automatically generate today's date and time for the receipt
                    lblDate.Text = DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt");
                }
                else
                {
                    Response.Write("<script>alert('No billing records found for this patient.');</script>");
                }
            }
        }
    }
}
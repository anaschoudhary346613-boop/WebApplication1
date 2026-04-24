using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace ESmartHealthCard
{
    public partial class GenerateBill : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e) { }

        protected void txtsearch_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtPatientId.Text)) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT name, cardtype FROM patient WHERE patientid=@id", con);
                cmd.Parameters.AddWithValue("@id", txtPatientId.Text);

                SqlDataAdapter sd = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sd.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    txtname.Text = dt.Rows[0]["name"].ToString();
                    txtCardType.Text = dt.Rows[0]["cardtype"].ToString();
                    txtAmount.Text = ""; txtDiscount.Text = ""; txtFinalAmount.Text = "";
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "alert('Patient Not Found');", true);
                }
            }
        }

        protected void btnDiscount_Click(object sender, EventArgs e)
        {
            double amount = 0;
            if (!double.TryParse(txtAmount.Text, out amount))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "alert('Please enter a valid amount');", true);
                return;
            }

            double discountPercent = 0;
            string cardType = txtCardType.Text.Trim();

            if (cardType == "Silver") discountPercent = 0.10;
            else if (cardType == "Gold") discountPercent = 0.20;
            else if (cardType == "Platinum") discountPercent = 0.30;

            double discountAmount = amount * discountPercent;
            double finalAmount = amount - discountAmount;

            txtDiscount.Text = Math.Round(discountAmount, 2).ToString();
            txtFinalAmount.Text = Math.Round(finalAmount, 2).ToString();
        }

        protected void btnConfirmPayment_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtPatientId.Text) || string.IsNullOrEmpty(txtFinalAmount.Text)) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                string query = "INSERT INTO PatientPayment (PatientId, Amount, Discount, FinalAmount, PaymentMode) VALUES (@pid, @amt, @disc, @final, @mode)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@pid", txtPatientId.Text);
                cmd.Parameters.AddWithValue("@amt", txtAmount.Text);
                cmd.Parameters.AddWithValue("@disc", txtDiscount.Text);
                cmd.Parameters.AddWithValue("@final", txtFinalAmount.Text);
                cmd.Parameters.AddWithValue("@mode", dripPaymode.Text);

                cmd.ExecuteNonQuery();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showSuccessModal();", true);
            }
        }

        protected void btnPrint_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtPatientId.Text))
            {
                Response.Redirect("BillReceipt.aspx?id=" + txtPatientId.Text);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "alert('Please search a patient first');", true);
            }
        }

        protected void txthome_Click(object sender, EventArgs e) { Response.Redirect("Chairman.aspx"); }
    }
}
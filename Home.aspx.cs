using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;

namespace ESmartHealthCard
{
    public partial class Home : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["HealthCardDB"].ConnectionString;

        protected void Button1_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Secure parameterized query
                string query = "SELECT * FROM PortalUser WHERE emailid = @user AND password = @pass AND role = @role";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@user", txtUser.Text);
                cmd.Parameters.AddWithValue("@pass", txtPass.Text);
                cmd.Parameters.AddWithValue("@role", DropDownList1.SelectedItem.ToString());

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    // Login Success - Redirect based on role
                    if (DropDownList1.SelectedIndex == 0) // Chairman
                        Server.Transfer("Chairman.aspx");
                    else if (DropDownList1.SelectedIndex == 1) // Manager
                        Server.Transfer("Branch.aspx");
                    else if (DropDownList1.SelectedIndex == 2) // Doctor
                        Server.Transfer("Doctor.aspx");
                    else if (DropDownList1.SelectedIndex == 3) // Receptionist
                        Server.Transfer("Reception.aspx");
                }
                else
                {
                    // Login Failed - Show Professional Popup
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "script", "showErrorModal('Invalid Email, Password or Role');", true);
                }
            }
        }
    }
}
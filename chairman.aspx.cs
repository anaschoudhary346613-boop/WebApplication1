using System;

namespace ESmartHealthCard
{
    public partial class Director : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void Button1_Click(object sender, EventArgs e) { Response.Redirect("Patient.aspx"); }
        protected void Button2_Click(object sender, EventArgs e) { Response.Redirect("Manager.aspx"); }
        protected void Button3_Click(object sender, EventArgs e) { Response.Redirect("Branch.aspx"); }
        protected void btndoc_Click(object sender, EventArgs e) { Response.Redirect("Doctor.aspx"); }
        protected void btnReceptionist_Click(object sender, EventArgs e) { Response.Redirect("Reception.aspx"); }
        protected void Button4_Click(object sender, EventArgs e) { Response.Redirect("GenerateBill.aspx"); }
        protected void btnlogout_Click(object sender, EventArgs e) { Response.Redirect("Home.aspx"); }
    }
}
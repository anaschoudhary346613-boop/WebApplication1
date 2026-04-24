<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Manager.aspx.cs" Inherits="ESmartHealthCard.Manager" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manager Management</title>
    <style type="text/css">
        html, body { height: 100%; margin: 0; padding: 0; }
        body { background-image: url('Images/background.jpg'); background-size: cover; background-attachment: fixed; font-family: 'Times New Roman', serif; }
        .main-container { min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px; }
        .content-box { background-color: rgba(255, 255, 255, 0.9); padding: 30px; border-radius: 15px; box-shadow: 0px 0px 15px rgba(0,0,0,0.3); text-align: center; width: 800px; }
        h1 { color: #000080; font-family: Algerian, serif; font-size: 35px; text-transform: uppercase; }
        .form-row { margin: 10px 0; text-align: left; padding-left: 20%; }
        label { font-weight: bold; display: inline-block; width: 120px; }
        .btn-style { background-color: #660066; color: white; border: none; padding: 8px 15px; margin: 5px; cursor: pointer; border-radius: 5px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="main-container">
            <div class="content-box">
                <div style="text-align:right;"><asp:Button ID="txthome" runat="server" Text="HOME" OnClick="txthome_Click" BackColor="#9966FF" Height="30px" /></div>
                <h1>Manager</h1>
                <div class="form-row"><label>Manager ID:</label><asp:TextBox ID="txtmanagerid" runat="server"></asp:TextBox> <asp:Button ID="btnsearch" runat="server" Text="Search" OnClick="btnsearch_Click" /></div>
                <div class="form-row"><label>Name:</label><asp:TextBox ID="txtname" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Mobile:</label><asp:TextBox ID="txtmobile" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Address:</label><asp:TextBox ID="txtaddress" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>E-Mail:</label><asp:TextBox ID="txtemail" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Password:</label><asp:TextBox ID="txtpassword" runat="server"></asp:TextBox></div>
                <br />
                <asp:Button ID="btnsave" runat="server" Text="Save" OnClick="btnsave_Click" CssClass="btn-style" />
                <asp:Button ID="btndelete" runat="server" Text="Delete" OnClick="btndelete_Click" CssClass="btn-style" />
                <asp:Button ID="btnload" runat="server" Text="Load List" OnClick="btnload_Click" CssClass="btn-style" />
                <br /><br />
                <asp:GridView ID="GridView1" runat="server" Width="100%" BackColor="White" AutoGenerateColumns="true"></asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
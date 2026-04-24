<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Doctor.aspx.cs" Inherits="ESmartHealthCard.Doctor" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Doctor Management</title>
    <style type="text/css">
        html, body { height: 100%; margin: 0; padding: 0; }
        body {
            background-image: url('Images/background.jpg');
            background-size: cover; background-attachment: fixed;
            font-family: 'Times New Roman', serif;
        }
        .main-container { min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px; }
        .content-box {
            background-color: rgba(255, 255, 255, 0.9); padding: 30px; border-radius: 15px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.3); text-align: center; width: 800px;
        }
        h1 { color: #000080; font-family: Algerian, serif; font-size: 35px; text-transform: uppercase; }
        .form-row { margin: 10px 0; text-align: left; padding-left: 20%; }
        label { font-weight: bold; display: inline-block; width: 120px; }
        .btn-style { background-color: #660066; color: white; border: none; padding: 8px 15px; margin: 5px; cursor: pointer; border-radius: 5px; }
        
        /* POPUP STYLES */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-card { background-color: white; width: 350px; padding: 30px; border-radius: 15px; text-align: center; animation: popUp 0.3s ease-out; font-family: sans-serif; }
        .icon-circle { width: 60px; height: 60px; border-radius: 50%; background-color: #28a745; color: white; font-size: 35px; line-height: 60px; margin: 0 auto 20px auto; }
        .modal-btn { background-color: #660066; color: white; border: none; padding: 10px 30px; font-size: 16px; border-radius: 50px; cursor: pointer; }
        @keyframes popUp { from { transform: scale(0.8); opacity: 0; } to { transform: scale(1); opacity: 1; } }
    </style>
    <script>
        function showSuccessModal(msg) {
            document.getElementById('modalMsg').innerText = msg;
            document.getElementById('successModal').style.display = 'flex';
        }
        function closeModal() { document.getElementById('successModal').style.display = 'none'; }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div id="successModal" class="modal-overlay">
            <div class="modal-card">
                <div class="icon-circle">&#10003;</div>
                <h2 style="margin:0;">Success!</h2>
                <p id="modalMsg" style="color:#666; margin: 15px 0;">Operation Successful</p>
                <button type="button" class="modal-btn" onclick="closeModal()">OK</button>
            </div>
        </div>

        <div class="main-container">
            <div class="content-box">
                <div style="text-align:right;"><asp:Button ID="txthome" runat="server" Text="HOME" OnClick="txthome_Click" BackColor="#9966FF" Height="30px" /></div>
                <h1>Doctor Management</h1>
                <div class="form-row"><label>Doctor ID:</label><asp:TextBox ID="txtdoctorid" runat="server"></asp:TextBox> <asp:Button ID="btnsearch" runat="server" Text="Search" OnClick="btnsearch_Click" /></div>
                <div class="form-row"><label>Name:</label><asp:TextBox ID="txtname" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Mobile:</label><asp:TextBox ID="txtmobile" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Address:</label><asp:TextBox ID="txtaddress" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Branch:</label><asp:DropDownList ID="DropDownList1" runat="server"><asp:ListItem>Kandivali</asp:ListItem><asp:ListItem>Borivali</asp:ListItem></asp:DropDownList></div>
                <div class="form-row"><label>E-Mail:</label><asp:TextBox ID="txtemail" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Password:</label><asp:TextBox ID="txtpassword" runat="server"></asp:TextBox></div>
                <br />
                <asp:Button ID="btnsave" runat="server" Text="Save" OnClick="btnsave_Click" CssClass="btn-style" />
                <asp:Button ID="btnedit" runat="server" Text="Edit" OnClick="btnedit_Click" CssClass="btn-style" />
                <asp:Button ID="btndelete" runat="server" Text="Delete" OnClick="btndelete_Click" CssClass="btn-style" OnClientClick="return confirm('Delete?');" />
                <asp:Button ID="btnload" runat="server" Text="Load List" OnClick="btnload_Click" CssClass="btn-style" />
                <asp:GridView ID="GridView1" runat="server" Width="100%" BackColor="White" AutoGenerateColumns="true" style="margin-top:20px;"></asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
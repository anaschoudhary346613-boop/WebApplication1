<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Patient.aspx.cs" Inherits="ESmartHealthCard.patient" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Registration</title>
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
            box-shadow: 0px 0px 15px rgba(0,0,0,0.3); text-align: center; width: 850px;
        }
        h1 { color: blue; font-family: Algerian, serif; font-size: 35px; text-transform: uppercase; }
        .form-row { margin: 10px 0; text-align: left; padding-left: 25%; }
        label { font-weight: bold; display: inline-block; width: 120px; }
        .btn-style { background-color: #660066; color: white; border: none; padding: 8px 15px; margin: 5px; cursor: pointer; border-radius: 5px; }

        /* --- POPUP STYLES --- */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-card { background-color: white; width: 350px; padding: 30px; border-radius: 15px; text-align: center; animation: popUp 0.3s ease-out; font-family: sans-serif; }
        
        /* Icons */
        .icon-success { width: 60px; height: 60px; border-radius: 50%; background-color: #28a745; color: white; font-size: 35px; line-height: 60px; margin: 0 auto 20px auto; }
        .icon-error { width: 60px; height: 60px; border-radius: 50%; background-color: #dc3545; color: white; font-size: 35px; line-height: 60px; margin: 0 auto 20px auto; }

        .modal-btn { padding: 10px 30px; font-size: 16px; border-radius: 50px; cursor: pointer; color: white; border: none; }
        .btn-green { background-color: #28a745; }
        .btn-red { background-color: #dc3545; }
        
        @keyframes popUp { from { transform: scale(0.8); opacity: 0; } to { transform: scale(1); opacity: 1; } }
    </style>
    
    <script type="text/javascript">
        function showSuccessModal(msg) {
            document.getElementById('successMsg').innerText = msg;
            document.getElementById('successModal').style.display = 'flex';
        }
        function showErrorModal(msg) {
            document.getElementById('errorMsg').innerText = msg;
            document.getElementById('errorModal').style.display = 'flex';
        }
        function closeModal(id) { document.getElementById(id).style.display = 'none'; }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        
        <div id="successModal" class="modal-overlay">
            <div class="modal-card">
                <div class="icon-success">&#10003;</div>
                <h2 style="margin:0; color:#28a745;">Success!</h2>
                <p id="successMsg" style="color:#666; margin: 15px 0;">Operation Successful</p>
                <button type="button" class="modal-btn btn-green" onclick="closeModal('successModal')">OK</button>
            </div>
        </div>

        <div id="errorModal" class="modal-overlay">
            <div class="modal-card">
                <div class="icon-error">&#10005;</div>
                <h2 style="margin:0; color:#dc3545;">Error</h2>
                <p id="errorMsg" style="color:#666; margin: 15px 0;">Something went wrong</p>
                <button type="button" class="modal-btn btn-red" onclick="closeModal('errorModal')">Close</button>
            </div>
        </div>

        <div class="main-container">
            <div class="content-box">
                <div style="text-align:right;"><asp:Button ID="txthome" runat="server" Text="HOME" OnClick="txthome_Click" BackColor="#CC33FF" /></div>
                <h1>PATIENT</h1>
                <div class="form-row"><label>Patient ID:</label><asp:TextBox ID="txtpatientid" runat="server"></asp:TextBox> <asp:Button ID="Button4" runat="server" Text="Search" OnClick="Button4_Click" /></div>
                <div class="form-row"><label>Name:</label><asp:TextBox ID="txtname" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Mobile:</label><asp:TextBox ID="txtmobile" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Email:</label><asp:TextBox ID="txtemail" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Card Type:</label><asp:DropDownList ID="DropDownList1" runat="server"><asp:ListItem>Gold</asp:ListItem><asp:ListItem>Silver</asp:ListItem><asp:ListItem>Platinum</asp:ListItem></asp:DropDownList></div>
                <div class="form-row"><label>Card No:</label><asp:TextBox ID="txtcardno" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Validity:</label><asp:DropDownList ID="DropDownList2" runat="server"><asp:ListItem>1</asp:ListItem><asp:ListItem>2</asp:ListItem><asp:ListItem>3</asp:ListItem><asp:ListItem>4</asp:ListItem><asp:ListItem>5</asp:ListItem></asp:DropDownList></div>
                <div class="form-row"><label>Address:</label><asp:TextBox ID="txtaddress" runat="server" TextMode="MultiLine"></asp:TextBox></div>
                <br />
                <asp:Button ID="Button1" runat="server" Text="Save" OnClick="Button1_Click" CssClass="btn-style"/>
                <asp:Button ID="Button2" runat="server" Text="Edit" OnClick="Button2_Click" CssClass="btn-style"/>
                <asp:Button ID="Button3" runat="server" Text="Delete" OnClick="Button3_Click" CssClass="btn-style"/>
                <asp:Button ID="Button5" runat="server" Text="Load" OnClick="Button5_Click" CssClass="btn-style"/>
                <br /><br />
                <asp:Button ID="buttoncard" runat="server" Text="Generate Card" OnClick="btncard_Click" BackColor="#0066CC" ForeColor="White" Height="40px" />
                <br /><br />
                <asp:GridView ID="GridView1" runat="server" Width="100%" BackColor="White" AutoGenerateColumns="true"></asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="ESmartHealthCard.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>E-SMART HEALTH CARD - Login</title>
    <style type="text/css">
        html, body { height: 100%; margin: 0; padding: 0; overflow: hidden; }
        body {
            background-image: url('Images/background.jpg');
            background-size: cover; background-position: center;
            font-family: 'Times New Roman', serif;
        }
        .main-container { height: 100%; display: flex; justify-content: center; align-items: center; }
        .login-box {
            background-color: rgba(255, 255, 255, 0.85); 
            padding: 40px; 
            border-radius: 15px;
            text-align: center; 
            box-shadow: 0px 0px 20px rgba(0,0,0,0.4);
            width: 350px;
        }
        h1 { color: #000080; font-family: Algerian, serif; font-size: 40px; text-shadow: 1px 1px 2px white; margin-bottom: 30px; }
        .input-group { margin-bottom: 20px; text-align: left; }
        label { font-weight: bold; color: #000080; display: block; margin-bottom: 5px; }
        
        .txt-style {
            width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box;
        }

        .btn-login {
            background-color: #660066; color: white; border: none; padding: 10px 0; width: 100%;
            font-size: 18px; font-weight: bold; border-radius: 5px; cursor: pointer; transition: background 0.3s;
        }
        .btn-login:hover { background-color: #990099; }

        /* POPUP STYLES */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-card { background-color: white; width: 300px; padding: 30px; border-radius: 15px; text-align: center; animation: popUp 0.3s ease-out; font-family: sans-serif; }
        
        /* Error Icon (Red) */
        .icon-error { width: 60px; height: 60px; border-radius: 50%; background-color: #dc3545; color: white; font-size: 35px; line-height: 60px; margin: 0 auto 20px auto; }
        
        .modal-btn { background-color: #dc3545; color: white; border: none; padding: 10px 30px; font-size: 16px; border-radius: 50px; cursor: pointer; }
        @keyframes popUp { from { transform: scale(0.8); opacity: 0; } to { transform: scale(1); opacity: 1; } }
    </style>

    <script type="text/javascript">
        function showErrorModal(msg) {
            document.getElementById('modalMsg').innerText = msg;
            document.getElementById('errorModal').style.display = 'flex';
        }
        function closeModal() { document.getElementById('errorModal').style.display = 'none'; }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        
        <div id="errorModal" class="modal-overlay">
            <div class="modal-card">
                <div class="icon-error">&#10005;</div> <h2 style="margin:0; color: #dc3545;">Login Failed</h2>
                <p id="modalMsg" style="color:#666; margin: 15px 0;">Incorrect Credentials</p>
                <button type="button" class="modal-btn" onclick="closeModal()">Try Again</button>
            </div>
        </div>

        <div class="main-container">
            <div class="login-box">
                <h1>Health Card</h1>
                
                <div class="input-group">
                    <label>E-Mail ID</label>
                    <asp:TextBox ID="txtUser" runat="server" CssClass="txt-style" placeholder="Enter Email"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" CssClass="txt-style" placeholder="Enter Password"></asp:TextBox>
                </div>

                <div class="input-group">
                    <label>Role</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="txt-style">
                        <asp:ListItem>Chairman</asp:ListItem>
                        <asp:ListItem>Manager</asp:ListItem>
                        <asp:ListItem>Doctor</asp:ListItem>
                        <asp:ListItem>Receptionist</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <br />
                <asp:Button ID="Button1" runat="server" Text="Login" OnClick="Button1_Click" CssClass="btn-login" />
            </div>
        </div>
    </form>
</body>
</html>
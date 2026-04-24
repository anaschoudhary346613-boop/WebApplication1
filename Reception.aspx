<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reception.aspx.cs" Inherits="ESmartHealthCard.Reception" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Receptionist Management</title>
    <style type="text/css">
        html, body { height: 100%; margin: 0; padding: 0; }
        body {
            background-image: url('Images/background.jpg'); /* Local image for fast loading */
            background-size: cover; background-attachment: fixed;
            font-family: 'Times New Roman', serif;
        }
        .main-container { min-height: 100vh; display: flex; justify-content: center; align-items: center; padding: 20px; }
        
        .content-box {
            background-color: rgba(255, 255, 255, 0.85); padding: 30px; border-radius: 15px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.3); text-align: center; width: 800px;
            position: relative;
        }

        h1 { color: #000080; font-family: Algerian, serif; font-size: 35px; text-transform: uppercase; margin-top: 10px; }
        .form-row { margin: 10px 0; text-align: left; padding-left: 20%; }
        label { font-weight: bold; display: inline-block; width: 120px; color: #333; }
        
        .btn-style { background-color: #660066; color: white; border: none; padding: 8px 15px; margin: 5px; cursor: pointer; border-radius: 5px; font-weight: bold;}
        .btn-style:hover { background-color: #990099; }
        
        .btn-home { background-color: #9966FF; color: white; border: none; padding: 8px 20px; font-weight: bold; cursor: pointer; border-radius: 5px; }

        /* --- POPUP STYLES --- */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-card { background-color: white; width: 350px; padding: 30px; border-radius: 15px; text-align: center; animation: popUp 0.3s ease-out; font-family: sans-serif; }
        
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
                <div style="text-align:left; position:absolute; top: 20px; left: 20px;">
                    <asp:Button ID="txtlogout" runat="server" Text="HOME" OnClick="txtlogout_Click" CssClass="btn-home" />
                </div>
                
                <h1>RECEPTIONIST</h1>
                
                <div class="form-row">
                    <label>Reception ID:</label>
                    <asp:TextBox ID="txtreceptionid" runat="server"></asp:TextBox> 
                    <asp:Button ID="btnsearch" runat="server" Text="Search" OnClick="btnsearch_Click" />
                </div>
                <div class="form-row"><label>Name:</label><asp:TextBox ID="txtname" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Mobile:</label><asp:TextBox ID="txtmobile" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Address:</label><asp:TextBox ID="txtaddress" runat="server"></asp:TextBox></div>
                <div class="form-row">
                    <label>Branch:</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" Width="150px">
                        <asp:ListItem>Kandivali</asp:ListItem>
                        <asp:ListItem>Borivali</asp:ListItem>
                        <asp:ListItem>Andheri</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-row"><label>E-Mail:</label><asp:TextBox ID="txtemail" runat="server"></asp:TextBox></div>
                <div class="form-row"><label>Password:</label><asp:TextBox ID="txtpassword" runat="server"></asp:TextBox></div>
                
                <br />
                <asp:Button ID="btnsave" runat="server" Text="Save" OnClick="btnsave_Click" CssClass="btn-style" />
                <asp:Button ID="btnedit" runat="server" Text="Edit" OnClick="btnedit_Click" CssClass="btn-style" />
                <asp:Button ID="btndelete" runat="server" Text="Delete" OnClick="btndelete_Click" CssClass="btn-style" OnClientClick="return confirm('Are you sure you want to delete?');" />
                <asp:Button ID="btnload" runat="server" Text="Load" OnClick="btnload_Click" CssClass="btn-style" />
                
                <br /><br />
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="true" Width="100%" BackColor="White">
                    <HeaderStyle BackColor="#CCCCCC" ForeColor="Black" Font-Bold="true" />
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
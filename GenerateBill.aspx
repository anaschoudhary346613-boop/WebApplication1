<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GenerateBill.aspx.cs" Inherits="ESmartHealthCard.GenerateBill" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Generate Bill</title>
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
            box-shadow: 0px 0px 15px rgba(0,0,0,0.3); text-align: center; width: 700px;
        }
        h1 { color: #000080; font-family: Algerian, serif; font-size: 35px; text-transform: uppercase; }
        .form-row { margin: 15px 0; text-align: left; padding-left: 15%; }
        label { font-weight: bold; display: inline-block; width: 140px; color: #333; }
        .btn-style { background-color: #660066; color: white; border: none; padding: 10px 20px; margin: 5px; cursor: pointer; border-radius: 5px; font-weight: bold; }
        .btn-home { background-color: #CC33FF; color: white; border: none; padding: 5px 15px; cursor: pointer; font-weight: bold; }

        /* POPUP STYLES */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0, 0, 0, 0.5); z-index: 1000; justify-content: center; align-items: center; }
        .modal-card { background-color: white; width: 350px; padding: 30px; border-radius: 15px; text-align: center; box-shadow: 0 10px 25px rgba(0,0,0,0.5); animation: popUp 0.3s ease-out; font-family: sans-serif; }
        .icon-circle { width: 60px; height: 60px; border-radius: 50%; background-color: #28a745; color: white; font-size: 35px; line-height: 60px; margin: 0 auto 20px auto; }
        .modal-btn { background-color: #660066; color: white; border: none; padding: 10px 30px; font-size: 16px; border-radius: 50px; cursor: pointer; }
        @keyframes popUp { from { transform: scale(0.8); opacity: 0; } to { transform: scale(1); opacity: 1; } }
    </style>
    <script type="text/javascript">
        function showSuccessModal() { document.getElementById('successModal').style.display = 'flex'; }
        function closeModal() { document.getElementById('successModal').style.display = 'none'; }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div id="successModal" class="modal-overlay">
            <div class="modal-card">
                <div class="icon-circle">&#10003;</div>
                <h2 style="margin:0;">Success!</h2>
                <p style="color:#666; margin: 15px 0;">Bill saved successfully.</p>
                <button type="button" class="modal-btn" onclick="closeModal()">OK</button>
            </div>
        </div>

        <div class="main-container">
            <div class="content-box">
                <div style="text-align:right;"><asp:Button ID="txthome" runat="server" Text="HOME" OnClick="txthome_Click" CssClass="btn-home" Height="30px" Width="80px" /></div>
                <h1>Generate Bill</h1>
                <div class="form-row"><label>Patient ID:</label><asp:TextBox ID="txtPatientId" runat="server"></asp:TextBox> <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="txtsearch_Click" BackColor="#0066CC" ForeColor="White" BorderStyle="None" Height="28px" /></div>
                <div class="form-row"><label>Name:</label><asp:TextBox ID="txtname" runat="server" ReadOnly="true" BackColor="#E0E0E0"></asp:TextBox></div>
                <div class="form-row"><label>Card Type:</label><asp:TextBox ID="txtCardType" runat="server" ReadOnly="true" BackColor="#E0E0E0"></asp:TextBox></div>
                <div class="form-row"><label>Bill Amount:</label><asp:TextBox ID="txtAmount" runat="server"></asp:TextBox></div>
                <div class="form-row" style="text-align: center; padding-left: 0;"><asp:Button ID="btnDiscount" runat="server" Text="Calculate Discount" OnClick="btnDiscount_Click" CssClass="btn-style" Width="200px" /></div>
                <div class="form-row"><label>Discount:</label><asp:TextBox ID="txtDiscount" runat="server" ReadOnly="true" BackColor="#E0E0E0"></asp:TextBox></div>
                <div class="form-row"><label>Final Amount:</label><asp:TextBox ID="txtFinalAmount" runat="server" ReadOnly="true" BackColor="#E0E0E0" Font-Bold="true"></asp:TextBox></div>
                <div class="form-row"><label>Payment Mode:</label><asp:TextBox ID="dripPaymode" runat="server"></asp:TextBox></div>
                <br />
                <div style="display: flex; gap: 10px; justify-content: center;">
                    <asp:Button ID="btnConfirm" runat="server" Text="Confirm Payment" OnClick="btnConfirmPayment_Click" CssClass="btn-style" Width="220px" Height="45px" Font-Size="Large" />
                    <asp:Button ID="btnPrint" runat="server" Text="Print Receipt" OnClick="btnPrint_Click" CssClass="btn-style" Width="220px" Height="45px" Font-Size="Large" BackColor="#0066CC" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
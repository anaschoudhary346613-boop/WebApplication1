<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientRegistration.aspx.cs" Inherits="ESmartHealthCard.PatientRegistration" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Health Card</title>
    <style>
        body {
            background-color: #f0f0f0; font-family: 'Times New Roman', serif;
            display: flex; justify-content: center; align-items: center; height: 100vh;
        }
        .card-container {
            background: linear-gradient(135deg, #660066, #990099);
            width: 450px; height: 280px;
            border-radius: 15px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.3);
            color: white; padding: 20px; position: relative;
        }
        .card-header {
            text-align: center; border-bottom: 2px solid white; padding-bottom: 10px; margin-bottom: 15px;
        }
        .card-title { font-family: Algerian; font-size: 24px; letter-spacing: 2px; }
        .info-row { margin: 8px 0; font-size: 18px; }
        .info-label { font-weight: bold; color: #ffccff; width: 100px; display: inline-block; }
        .print-btn {
            margin-top: 20px; padding: 10px 20px; background-color: #000080; color: white; 
            border: none; cursor: pointer; font-weight: bold; font-size: 16px;
        }
    </style>
    <script type="text/javascript">
        function printCard() {
            var printContents = document.getElementById('pnlCard').innerHTML;
            var originalContents = document.body.innerHTML;
            document.body.innerHTML = printContents;
            window.print();
            document.body.innerHTML = originalContents;
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div align="center">
            <asp:Panel ID="pnlCard" runat="server" CssClass="card-container">
                <div class="card-header">
                    <span class="card-title">E-SMART HEALTH CARD</span>
                </div>
                
                <div class="info-row"><span class="info-label">ID:</span> <asp:Label ID="lblID" runat="server" Text="---"></asp:Label></div>
                <div class="info-row"><span class="info-label">Name:</span> <asp:Label ID="lblName" runat="server" Text="---"></asp:Label></div>
                <div class="info-row"><span class="info-label">Mobile:</span> <asp:Label ID="lblMobile" runat="server" Text="---"></asp:Label></div>
                <div class="info-row"><span class="info-label">Card Type:</span> <asp:Label ID="lblCardType" runat="server" Font-Bold="true" ForeColor="Yellow" Text="---"></asp:Label></div>
                <div class="info-row"><span class="info-label">Valid For:</span> <asp:Label ID="lblValidity" runat="server" Text="---"></asp:Label> Years</div>
                
                <div style="position: absolute; bottom: 15px; right: 20px; font-size: 12px;">
                    *Show this card to avail discounts.
                </div>
            </asp:Panel>
            
            <br />
            <input type="button" value="Print / Download" onclick="printCard()" class="print-btn" />
            <asp:Button ID="btnBack" runat="server" Text="Back" OnClick="btnBack_Click" CssClass="print-btn" BackColor="#666666" />
        </div>
    </form>
</body>
</html>
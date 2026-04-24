<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BillReceipt.aspx.cs" Inherits="ESmartHealthCard.BillReceipt" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Hospital Bill Receipt</title>
    <style>
        body { font-family: 'Arial', sans-serif; background-color: #f4f4f4; padding: 20px; }
        .receipt-container {
            background: white; width: 600px; margin: 0 auto; padding: 30px;
            border: 1px solid #ccc; box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .header { text-align: center; border-bottom: 2px solid #000080; padding-bottom: 10px; margin-bottom: 20px; }
        .header h1 { margin: 0; color: #000080; font-family: 'Algerian', serif; }
        .header p { margin: 5px 0; color: #555; }
        
        .info-table { width: 100%; margin-bottom: 20px; }
        .info-table td { padding: 5px; font-size: 14px; }
        .info-label { font-weight: bold; width: 120px; }

        .bill-table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        .bill-table th, .bill-table td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        .bill-table th { background-color: #f2f2f2; color: #000080; }
        
        .total-row { font-weight: bold; font-size: 16px; background-color: #e6f2ff; }
        
        .footer { text-align: center; margin-top: 30px; font-size: 12px; color: #777; border-top: 1px dashed #ccc; padding-top: 10px; }
        
        .btn-print { display: block; width: 150px; margin: 20px auto; padding: 10px; background-color: #28a745; color: white; text-align: center; font-weight: bold; border: none; cursor: pointer; border-radius: 5px; }
        .btn-back { display: block; width: 150px; margin: 10px auto; padding: 10px; background-color: #666; color: white; text-align: center; font-weight: bold; border: none; cursor: pointer; border-radius: 5px; text-decoration: none; }
        
        @media print {
            body { background: white; padding: 0; }
            .receipt-container { box-shadow: none; border: none; width: 100%; }
            .btn-print, .btn-back { display: none; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="receipt-container">
            <div class="header">
                <h1>E-SMART HEALTH HOSPITAL</h1>
                <p>Main Market, Mumbai | Phone: +91-9876543210</p>
                <h2>PATIENT RECEIPT</h2>
            </div>

            <table class="info-table">
                <tr>
                    <td class="info-label">Patient ID:</td>
                    <td><asp:Label ID="lblPatientId" runat="server" Text="---"></asp:Label></td>
                    <td class="info-label">Date:</td>
                    <td><asp:Label ID="lblDate" runat="server" Text="---"></asp:Label></td>
                </tr>
                <tr>
                    <td class="info-label">Patient Name:</td>
                    <td><asp:Label ID="lblName" runat="server" Text="---"></asp:Label></td>
                    <td class="info-label">Card Type:</td>
                    <td><asp:Label ID="lblCardType" runat="server" Font-Bold="true" ForeColor="Green" Text="---"></asp:Label></td>
                </tr>
            </table>

            <table class="bill-table">
                <tr>
                    <th>Description</th>
                    <th>Amount (₹)</th>
                </tr>
                <tr>
                    <td>Total Medical Consultation & Services</td>
                    <td><asp:Label ID="lblAmount" runat="server" Text="0.00"></asp:Label></td>
                </tr>
                <tr>
                    <td>Smart Card Discount Applied</td>
                    <td style="color: red;">- <asp:Label ID="lblDiscount" runat="server" Text="0.00"></asp:Label></td>
                </tr>
                <tr class="total-row">
                    <td>FINAL NET AMOUNT PAID</td>
                    <td>₹ <asp:Label ID="lblFinalAmount" runat="server" Text="0.00"></asp:Label></td>
                </tr>
            </table>

            <div class="footer">
                <p>Thank you for choosing E-Smart Health Hospital. Get well soon!</p>
                <p>Payment Mode: <asp:Label ID="lblMode" runat="server" Text="---"></asp:Label></p>
            </div>
        </div>

        <button type="button" class="btn-print" onclick="window.print()">🖨️ Print Receipt</button>
        <a href="GenerateBill.aspx" class="btn-back">⬅️ Back to Billing</a>
    </form>
</body>
</html>
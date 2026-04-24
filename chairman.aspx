<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Chairman.aspx.cs" Inherits="ESmartHealthCard.Director" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Chairman Dashboard</title>
    <style type="text/css">
        html, body {
            height: 100%; margin: 0; padding: 0; overflow: hidden;
        }

        body {
            background-image: url('Images/background.jpg');
            background-size: cover; background-position: center;
            font-family: 'Times New Roman', serif;
        }

        #form1 {
            height: 100%; display: flex; flex-direction: column; justify-content: center;
        }

        /* Top Right Section */
        .header-right {
            position: absolute; top: 20px; right: 30px; text-align: right; z-index: 10;
        }

        .welcome-text {
            font-size: 20px; font-weight: bold; color: #000; display: block; margin-bottom: 10px;
            text-shadow: 0px 0px 5px white;
        }

        .logout-btn {
            background-color: #dc3545; color: white; border: none; padding: 8px 20px;
            font-weight: bold; cursor: pointer; border-radius: 5px; box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        .logout-btn:hover { background-color: #c82333; }

        /* Main Content */
        .main-content {
            text-align: center; width: 100%; margin-top: -50px;
        }

        h1 {
            color: #000080; font-family: 'Algerian', serif; font-size: 50px;
            text-shadow: 2px 2px 4px white; margin-bottom: 60px;
        }

        /* Buttons Row - Added flex-wrap so it handles 6 buttons perfectly */
        .button-container {
            display: flex; flex-wrap: wrap; gap: 20px; justify-content: center; align-items: center;
            max-width: 1000px; margin: 0 auto;
        }

        .menu-btn {
            background-color: rgba(102, 0, 102, 0.9);
            color: white; border: 2px solid white; padding: 15px 0;
            font-size: 16px; font-weight: bold; width: 150px; cursor: pointer;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3); border-radius: 10px;
            transition: transform 0.2s, background 0.2s;
        }

        .menu-btn:hover {
            background-color: #990099; transform: translateY(-5px);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <div class="header-right">
             <asp:Label ID="lblWelcome" runat="server" CssClass="welcome-text" Text="Welcome Chairman"></asp:Label>
            <asp:Button ID="btnlogout" runat="server" Text="Log Out" OnClick="btnlogout_Click" CssClass="logout-btn" />
        </div>

        <div class="main-content">
            <h1>E SMART HEALTH CARD</h1>
            
            <div class="button-container">
                <asp:Button ID="Button1" runat="server" Text="Patient" OnClick="Button1_Click" CssClass="menu-btn" />
                <asp:Button ID="Button2" runat="server" Text="Manager" OnClick="Button2_Click" CssClass="menu-btn" />
                <asp:Button ID="Button3" runat="server" Text="Branch" OnClick="Button3_Click" CssClass="menu-btn" />
                <asp:Button ID="btndoc" runat="server" Text="Doctor" OnClick="btndoc_Click" CssClass="menu-btn" />
                
                <asp:Button ID="btnReceptionist" runat="server" Text="Receptionist" OnClick="btnReceptionist_Click" CssClass="menu-btn" />
                
                <asp:Button ID="Button4" runat="server" Text="Generate Bill" OnClick="Button4_Click" CssClass="menu-btn" />
            </div>
        </div>
    </form>
</body>
</html>
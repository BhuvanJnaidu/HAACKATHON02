<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MyWords.aspx.cs" Inherits="Hackathon2.MyWords" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Words</title>
</head>
<body>
    <form id="form1" runat="server">
        
        <h2>Search Word</h2>
        <asp:TextBox ID="txtWord" runat="server" />
        <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" />
        <br /><br />

        
        <asp:Panel ID="pnlAdd" runat="server" Visible="false">
            <h2>Add to My Words</h2>
            <table>
                <tr>
                    <th>Word</th>
                    <th>Translation</th>
                    <th>Action</th>
                </tr>
                <tr>
                    <td><asp:Label ID="lblWord" runat="server" /></td>
                    <td><asp:TextBox ID="txtTranslation" runat="server" /></td>
                    <td><asp:Button ID="btnAdd" runat="server" Text="Add to My words" OnClick="btnAdd_Click" /></td>
                </tr>
            </table>
        </asp:Panel>
        <br />

        
        <asp:Panel ID="pnlList" runat="server" Visible="false">
            <h2>My Words</h2>
            <asp:GridView ID="gvWords" runat="server" AutoGenerateColumns="false">
                <Columns>
                    <asp:BoundField DataField="Key" HeaderText="Word" />
                    <asp:BoundField DataField="Value" HeaderText="Translation" />
                </Columns>
            </asp:GridView>
        </asp:Panel>

       
        <asp:Label ID="lblError" runat="server" ForeColor="Red" Visible="false" />
    </form>
</body>
</html>

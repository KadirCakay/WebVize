<%@ Page Title="" Language="C#" MasterPageFile="~/Ana_Sayfa.Master" AutoEventWireup="true" CodeBehind="sayfa3.aspx.cs" Inherits="WebApplication1.sayfa3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style1 {
        width: 100%;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <p>
        <table class="auto-style1">
            <tr>
                <td>
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Arac_Marka_id" DataSourceID="SqlDataSource1" AllowSorting="True" CellPadding="4" ForeColor="#333333" GridLines="None">
                        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
                            <asp:BoundField DataField="Arac_Marka_id" HeaderText="Arac_Marka_id" InsertVisible="False" ReadOnly="True" SortExpression="Arac_Marka_id" Visible="False" />
                            <asp:BoundField DataField="Arac_Marka_adi" HeaderText="Arac_Marka_adi" SortExpression="Arac_Marka_adi" />
                            <asp:CommandField ButtonType="Button" ShowEditButton="True" />
                        </Columns>
                        <EditRowStyle BackColor="#999999" />
                        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                        <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                        <SortedAscendingCellStyle BackColor="#E9E7E2" />
                        <SortedAscendingHeaderStyle BackColor="#506C8C" />
                        <SortedDescendingCellStyle BackColor="#FFFDF8" />
                        <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ARAC_KIRALAMA_DBConnectionString %>" DeleteCommand="DELETE FROM [TBL_ARAC_MARKALARI] WHERE [Arac_Marka_id] = @Arac_Marka_id" InsertCommand="INSERT INTO [TBL_ARAC_MARKALARI] ([Arac_Marka_adi]) VALUES (@Arac_Marka_adi)" ProviderName="<%$ ConnectionStrings:ARAC_KIRALAMA_DBConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [TBL_ARAC_MARKALARI]" UpdateCommand="UPDATE [TBL_ARAC_MARKALARI] SET [Arac_Marka_adi] = @Arac_Marka_adi WHERE [Arac_Marka_id] = @Arac_Marka_id">
                        <DeleteParameters>
                            <asp:Parameter Name="Arac_Marka_id" Type="Int32" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="Arac_Marka_adi" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="Arac_Marka_adi" Type="String" />
                            <asp:Parameter Name="Arac_Marka_id" Type="Int32" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
            </tr>
        </table>
</p>
</asp:Content>

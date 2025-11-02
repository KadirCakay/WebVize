<%@ Page Title="" Language="C#" MasterPageFile="~/Ana_Sayfa.Master" AutoEventWireup="true" CodeBehind="sayfa4.aspx.cs" Inherits="WebApplication1.sayfa4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1">
        <tr>
            <td>
                <asp:FormView ID="FormView1" runat="server" AllowPaging="True" DataKeyNames="Renk_id" DataSourceID="SqlDataSource1">
                    <EditItemTemplate>
                        Renk_id:
                        <asp:Label ID="Renk_idLabel1" runat="server" Text='<%# Eval("Renk_id") %>' />
                        <br />
                        Renk_Adi:
                        <asp:TextBox ID="Renk_AdiTextBox" runat="server" Text='<%# Bind("Renk_Adi") %>' />
                        <br />
                        <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Güncelleştir" />
                        &nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" />
                    </EditItemTemplate>
                    <InsertItemTemplate>
                        Renk_Adi:
                        <asp:TextBox ID="Renk_AdiTextBox" runat="server" Text='<%# Bind("Renk_Adi") %>' />
                        <br />
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Ekle" />
                        &nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="İptal" />
                    </InsertItemTemplate>
                    <ItemTemplate>
                        <br />
                        Renk_id:
                        <asp:Label ID="Renk_idLabel" runat="server" Text='<%# Eval("Renk_id") %>' />
                        <br />
                        Renk_Adi:
                        <asp:Label ID="Renk_AdiLabel" runat="server" Text='<%# Bind("Renk_Adi") %>' />
                        <br />
                        <asp:LinkButton ID="EditButton" runat="server" CausesValidation="False" CommandName="Edit" Text="Düzenle" />
                        &nbsp;<asp:LinkButton ID="DeleteButton" runat="server" CausesValidation="False" CommandName="Delete" Text="Sil" />
                        &nbsp;<asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Yeni" />
                    </ItemTemplate>
                </asp:FormView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ARAC_KIRALAMA_DBConnectionString2 %>" DeleteCommand="DELETE FROM [TBL_RENKLER] WHERE [Renk_id] = @Renk_id" InsertCommand="INSERT INTO [TBL_RENKLER] ([Renk_Adi]) VALUES (@Renk_Adi)" ProviderName="<%$ ConnectionStrings:ARAC_KIRALAMA_DBConnectionString2.ProviderName %>" SelectCommand="SELECT * FROM [TBL_RENKLER]" UpdateCommand="UPDATE [TBL_RENKLER] SET [Renk_Adi] = @Renk_Adi WHERE [Renk_id] = @Renk_id">
                    <DeleteParameters>
                        <asp:Parameter Name="Renk_id" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:Parameter Name="Renk_Adi" Type="String" />
                    </InsertParameters>
                    <UpdateParameters>
                        <asp:Parameter Name="Renk_Adi" Type="String" />
                        <asp:Parameter Name="Renk_id" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Ana_Sayfa.Master" AutoEventWireup="true" CodeBehind="sayfa1.aspx.cs" Inherits="WebApplication1.sayfa1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
        .auto-style2 {
            width: 355px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="auto-style1"> 
        <tr>
            <td class="auto-style2">AD / SOYAD :</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2">CİNSİYET : </td>
            
            <td >

               Erkek <asp:RadioButton ID="RadioButton1" runat="server" GroupName="Cinsiyet" />
               Kadın <asp:RadioButton ID="RadioButton2" runat="server" GroupName="Cinsiyet" />

</td>
        </tr>
        <tr>
            <td class="auto-style2">Meslek:</td>
            
            <td >

                <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1" DataTextField="meslek_adi" DataValueField="meslek_adi">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PERSONEL_DBConnectionString %>" ProviderName="<%$ ConnectionStrings:PERSONEL_DBConnectionString.ProviderName %>" SelectCommand="SELECT [meslek_adi] FROM [TBL_MESLEKLER]" OnSelecting="SqlDataSource1_Selecting"></asp:SqlDataSource>

</td>
        </tr>
    </table>
</asp:Content>

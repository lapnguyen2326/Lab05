<%@ Page Title="" Language="C#" MasterPageFile="~/Customer.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebBanSach.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Noidung" runat="server">
       <h4 class="alert alert-info">Sách mới</h4>

       <!--su dung dieu khien Repeater-->
            <div class="row mt-2">
             <asp:Repeater ID="rptSachMoi" runat="server" DataSourceID="dsSach">
                 <ItemTemplate>
                     <div class="col-md-4 text-center pb-2">
                        <img src="/Bia_sach/<%# Eval("AnhBia") %>" class="img-thumbnail w-75"> <br />
                        <%# Eval("TenSach") %> <br />
                        Giá bán : <span class="text-danger"> <%# Eval("DonGia","{0: #,##0} đồng") %> </span>  <br />
                        <a href="Detail.aspx?masach=<%# Eval("masach") %>" class="btn btn-success"> Chi tiết</a>
                     </div>
                 </ItemTemplate>                  
             </asp:Repeater>
           </div>   


    <asp:SqlDataSource ID="dsSach" runat="server" 
        ConnectionString="<%$ ConnectionStrings:BookStoreDBConStr %>"
        SelectCommand="SELECT top 6 * FROM [Sach] ORDER BY [Ngaycapnhat] DESC"></asp:SqlDataSource>

</asp:Content>

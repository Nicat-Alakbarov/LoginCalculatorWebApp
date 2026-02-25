<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LoginCalculatorWebApp.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container vh-100 d-flex justify-content-center align-items-center">
            <div class="card shadow-lg p-4" style="width: 400px; border-radius: 15px;">

                <h3 class="text-center mb-4">Login</h3>

                <div class="mb-3">
                    <label class="form-label">Username</label>
                    <input type="text" class="form-control" id="txt_username" runat="server" placeholder="Username daxil edin">
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" class="form-control" id="txt_password" runat="server" placeholder="Password daxil edin">
                </div>

                <div class="d-grid mb-3">
                    <button runat="server" id="btn_submit"
                        onserverclick="btn_submit_ServerClick"
                        class="btn btn-primary">
                        Daxil ol
                    </button>
                </div>

                <label class="text-center text-danger" id="login_informtion" runat="server"></label>

            </div>
        </div>
</asp:Content>

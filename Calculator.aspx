<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Calculator.aspx.cs" Inherits="LoginCalculatorWebApp.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container vh-100 d-flex justify-content-center align-items-center">
        <div class="card shadow-lg p-4 position-relative" style="width: 500px; border-radius: 15px;">

            <button runat="server" id="btn_logout"
                onserverclick="btn_logout_ServerClick"
                class="btn btn-danger position-absolute top-0 end-0 m-3">
                Log out
            </button>

            <h3 class="text-center mb-4">Kalkulyator</h3>

            <div class="mb-3">
                <label class="form-label">1-ci ədəd</label>
                <input type="number" placeholder="0" class="form-control" id="txt_firstnumber" runat="server">
            </div>

            <div class="mb-3">
                <label class="form-label">2-ci ədəd</label>
                <input type="number" placeholder="0" class="form-control" id="txt_secondnumber" runat="server">
            </div>

            <div class="mb-3">
                <label class="form-label">Operator seçin</label>
                <select class="form-select" id="txt_operation" runat="server">
                    <option value="+">Toplama (+)</option>
                    <option value="-">Çıxma (-)</option>
                    <option value="*">Vurma (*)</option>
                    <option value="/">Bölmə (/)</option>
                </select>
            </div>

            <div class="d-grid mb-3">
                <button runat="server" id="btn_calc"
                    onserverclick="btn_calc_ServerClick"
                    class="btn btn-success">
                    Hesabla
                </button>
            </div>

            <div class="mb-3">
                <label class="form-label">Nəticə</label>
                <input type="text" class="form-control text-center fw-bold"
                    id="txt_result" runat="server" readonly>
            </div>

        </div>
    </div>
</asp:Content>
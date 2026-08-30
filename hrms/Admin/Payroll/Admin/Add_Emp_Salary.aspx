<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Add_Emp_Salary.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.Add_Emp_Salary" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


        <div class="card">

            <div class="card-header">
                <h5 class="mb-0">
                    Add Employee Salary
                </h5>
            </div>

            <div class="card-body">

                <!-- Employee -->
                <div class="mb-3">

                    <label class="form-label">
                        Select Employee
                    </label>

                    <asp:DropDownList ID="ddlEmployee"
                        runat="server"
                        CssClass="form-select" 
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlEmployee_SelectedIndexChanged">
                    </asp:DropDownList>

                </div>

                <!-- Salary -->
                <div class="mb-4">

                    <label class="form-label">
                        Total Salary
                    </label>

                    <asp:TextBox ID="txtSalary"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Number"
                        AutoPostBack="true"
                        OnTextChanged="txtSalary_TextChanged"
                        >
                    </asp:TextBox>

                </div>

                <div class="row">

                    <!-- Earnings -->
                    <div class="col-md-6">

                        <div class="card">

                            <div class="card-header">
                                <h5 class="mb-0">
                                    Earnings
                                </h5>
                            </div>

                            <div class="card-body">

                                <div class="table-responsive">

                                    <asp:GridView ID="GridViewEarnings"
                                        runat="server"
                                        AutoGenerateColumns="False"
                                        CssClass="table table-bordered">

                                        <Columns>

                                            <asp:TemplateField HeaderText="Earning">
                                                <ItemTemplate>
                                                    <%# Eval("EarningName") %>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="%">
                                                <ItemTemplate>
                                                    <%# Eval("EarningsPercentage") %>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            

                                        </Columns>

                                    </asp:GridView>

                                </div>

                                <div class="text-end">

                                    <strong>
                                        Total Earnings :
                                    </strong>

                                    ₹
                                    <asp:Label ID="lblTotalEarnings"
                                        runat="server"
                                        Text="0">
                                    </asp:Label>

                                </div>

                            </div>

                        </div>

                    </div>

                    <!-- Deductions -->
                    <div class="col-md-6">

                        <div class="card">

                            <div class="card-header">
                                <h5 class="mb-0">
                                    Deductions
                                </h5>
                            </div>

                            <div class="card-body">

                                <div class="table-responsive">

                                    <asp:GridView ID="GridViewDeductions"
                                        runat="server"
                                        AutoGenerateColumns="False"
                                        CssClass="table table-bordered">

                                        <Columns>

                                            <asp:TemplateField HeaderText="Deduction">
                                                <ItemTemplate>
                                                    <%# Eval("DeductionsName") %>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="%">
                                                <ItemTemplate>
                                                    <%# Eval("DeductionPercentage") %>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            

                                        </Columns>

                                    </asp:GridView>

                                </div>

                                <div class="text-end">

                                    <strong>
                                        Total Deductions :
                                    </strong>

                                    ₹
                                    <asp:Label ID="lblTotalDeductions"
                                        runat="server"
                                        Text="0">
                                    </asp:Label>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>

                <!-- Net Salary -->
                <div class="row mt-4">

                    <div class="col-md-12 text-center">

                        <h3 class="fw-bold text-success">

                            Net Salary :
                            ₹
                            <asp:Label ID="lblNetSalary"
                                runat="server"
                                Text="0">
                            </asp:Label>

                        </h3>

                    </div>

                </div>

                <!-- Save -->
                <div class="text-end mt-4">

                    <asp:Button ID="btnSaveSalary"
                        runat="server"
                        Text="Save Salary"
                        CssClass="btn btn-primary px-4" 
                        OnClick="btnSaveSalary_Click"
                        />

                </div>

            </div>

        </div>

</asp:Content>

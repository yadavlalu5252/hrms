<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="PaySlip.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.PaySlip" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


        <!-- Breadcrumb -->
        <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
            <div class="my-auto">
                <h2 class="mb-1">Payslip</h2>
                <nav>
                    <ol class="breadcrumb mb-0">
                        <li class="breadcrumb-item">
                            <a href="#"><i class="ti ti-smart-home"></i></a>
                        </li>
                        <li class="breadcrumb-item">Payroll</li>
                        <li class="breadcrumb-item active">Payslip</li>
                    </ol>
                </nav>
            </div>
        </div>
        <!-- /Breadcrumb -->

        <div class="card">
            <div class="card-body">

                <!-- Header -->
                <div class="text-center mb-5">

                    <h2 class="fw-bold">
                        Salary Payslip
                    </h2>

                    <h4 class="mt-3">

                        Month :
                        <asp:Label ID="lblMonth"
                            runat="server">
                        </asp:Label>

                    </h4>

                </div>

                <!-- Company & Employee -->
                <div class="row mb-5">

                    <!-- Company -->
                    <div class="col-md-6">

                        <h4 class="fw-bold mb-3">
                            From
                        </h4>

                        <h5>
                            <asp:Label ID="lblCompanyName"
                                runat="server"
                                Text="Pal Software">
                            </asp:Label>
                        </h5>

                        <p>
                            <asp:Label ID="lblCompanyAddress"
                                runat="server"
                                Text="Mumbai, India">
                            </asp:Label>
                        </p>

                        <p>

                            Email :
                            <asp:Label ID="lblCompanyEmail"
                                runat="server"
                                Text="hr@palsoftware.com">
                            </asp:Label>

                        </p>

                        <p>

                            Phone :
                            <asp:Label ID="lblCompanyPhone"
                                runat="server"
                                Text="+91 9876543210">
                            </asp:Label>

                        </p>

                    </div>

                    <!-- Employee -->
                    <div class="col-md-6">

                        <h4 class="fw-bold mb-3">
                            To
                        </h4>

                        <h5>

                            <asp:Label ID="lblEmployeeName"
                                runat="server">
                            </asp:Label>

                        </h5>

                        <p>

                            Designation :
                            <asp:Label ID="lblDesignation"
                                runat="server">
                            </asp:Label>

                        </p>

                        <p>

                            Department :
                            <asp:Label ID="lblDepartment"
                                runat="server">
                            </asp:Label>

                        </p>

                        <p>

                            Email :
                            <asp:Label ID="lblEmployeeEmail"
                                runat="server">
                            </asp:Label>

                        </p>

                        <p>

                            Phone :
                            <asp:Label ID="lblEmployeePhone"
                                runat="server">
                            </asp:Label>

                        </p>

                    </div>

                </div>

                <hr />

                <!-- Salary Summary -->
                <div class="row text-center my-4">

                    <div class="col-md-4">

                        <div class="border rounded p-3">

                            <h6 class="text-muted">
                                Basic Salary
                            </h6>

                            <h4 class="text-primary">

                                ₹<asp:Label ID="lblBasicSalary"
                                    runat="server"
                                    Text="0">
                                </asp:Label>

                            </h4>

                        </div>

                    </div>

                    <div class="col-md-4">

                        <div class="border rounded p-3">

                            <h6 class="text-muted">
                                Total Earnings
                            </h6>

                            <h4 class="text-success">

                                ₹<asp:Label ID="lblTotalEarnings"
                                    runat="server"
                                    Text="0">
                                </asp:Label>

                            </h4>

                        </div>

                    </div>

                    <div class="col-md-4">

                        <div class="border rounded p-3">

                            <h6 class="text-muted">
                                Total Deductions
                            </h6>

                            <h4 class="text-danger">

                                ₹<asp:Label ID="lblTotalDeductions"
                                    runat="server"
                                    Text="0">
                                </asp:Label>

                            </h4>

                        </div>

                    </div>

                </div>

                <!-- Earnings & Deductions -->
                <div class="row mt-4">

                    <!-- Earnings -->
                    <div class="col-md-6">

                        <div class="card">

                            <div class="card-header bg-success text-white">
                                <h5 class="mb-0">
                                    Earnings
                                </h5>
                            </div>

                            <div class="card-body">

                                <asp:GridView ID="GridViewEarnings"
                                    runat="server"
                                    AutoGenerateColumns="False"
                                    CssClass="table table-bordered">

                                    <Columns>

                                        <asp:BoundField
                                            DataField="Description"
                                            HeaderText="Earning" />

                                        <asp:BoundField
                                            DataField="Amount"
                                            HeaderText="Amount"
                                            DataFormatString="₹{0:N2}" />

                                    </Columns>

                                </asp:GridView>

                            </div>

                        </div>

                    </div>

                    <!-- Deductions -->
                    <div class="col-md-6">

                        <div class="card">

                            <div class="card-header bg-danger text-white">
                                <h5 class="mb-0">
                                    Deductions
                                </h5>
                            </div>

                            <div class="card-body">

                                <asp:GridView ID="GridViewDeductions"
                                    runat="server"
                                    AutoGenerateColumns="False"
                                    CssClass="table table-bordered">

                                    <Columns>

                                        <asp:BoundField
                                            DataField="Description"
                                            HeaderText="Deduction" />

                                        <asp:BoundField
                                            DataField="Amount"
                                            HeaderText="Amount"
                                            DataFormatString="₹{0:N2}" />

                                    </Columns>

                                </asp:GridView>

                            </div>

                        </div>

                    </div>

                </div>

                <!-- Net Salary -->
                <div class="text-center mt-5">

                    <h2 class="fw-bold text-primary">

                        Net Salary :
                        ₹<asp:Label ID="lblNetSalary"
                            runat="server"
                            Text="0">
                        </asp:Label>

                    </h2>


                </div>

            </div>
        </div>

</asp:Content>

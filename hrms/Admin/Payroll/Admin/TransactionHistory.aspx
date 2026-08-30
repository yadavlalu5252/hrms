<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="TransactionHistory.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.TransactionHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
    <script src="https://cdn.datatables.net/2.3.8/js/dataTables.min.js"></script>
    <script>
        $(document).ready(function () {
            $('#<%= GridView1.ClientID %>').DataTable();
    });
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <!-- Breadcrumb -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto">
            <h2 class="mb-1">Transaction History</h2>

            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="#">
                            <i class="ti ti-smart-home"></i>
                        </a>
                    </li>
                    <li class="breadcrumb-item">HR
                    </li>
                    <li class="breadcrumb-item active">Employee Salary
                    </li>
                </ol>
            </nav>
        </div>

        <div>
            <asp:Button ID="btnExport"
                runat="server"
                Text="Export"
                CssClass="btn btn-outline-secondary" />
        </div>
    </div>
    <!-- /Breadcrumb -->

    <div class="card">

        <div class="card-header">

            <div class="d-flex justify-content-between align-items-center flex-wrap">

                <h5 class="mb-0">Payslip List
                </h5>

                <div class="d-flex gap-2">

                    <asp:DropDownList ID="ddlMonth"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Month" Value="" />
                        <asp:ListItem Text="January" Value="January" />
                        <asp:ListItem Text="February" Value="February" />
                        <asp:ListItem Text="March" Value="March" />
                        <asp:ListItem Text="April" Value="April" />
                        <asp:ListItem Text="May" Value="May" />
                        <asp:ListItem Text="June" Value="June" />
                        <asp:ListItem Text="July" Value="July" />
                        <asp:ListItem Text="August" Value="August" />
                        <asp:ListItem Text="September" Value="September" />
                        <asp:ListItem Text="October" Value="October" />
                        <asp:ListItem Text="November" Value="November" />
                        <asp:ListItem Text="December" Value="December" />

                    </asp:DropDownList>

                    <asp:DropDownList ID="ddlYear"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Year" Value="" />
                        <asp:ListItem Text="2025" Value="2025" />
                        <asp:ListItem Text="2026" Value="2026" />

                    </asp:DropDownList>

                    <asp:DropDownList ID="ddlDepartment"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Department" Value="" />

                    </asp:DropDownList>

                    <asp:DropDownList ID="ddlDesignation"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="Select Designation" Value="" />

                    </asp:DropDownList>

                    <asp:Button ID="btnFilter"
                        runat="server"
                        Text="Apply Filters"
                        CssClass="btn btn-primary"
                        OnClick="btnFilter_Click" />

                </div>

            </div>

        </div>

        <div class="card-body">



            <!-- Grid -->
            <div class="table-responsive">

                <asp:GridView ID="GridView1"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover"
                    OnRowCommand="GridView1_RowCommand">

                    <Columns>

                        <asp:TemplateField HeaderText="Emp ID">
                            <ItemTemplate>
                                <%# Eval("UserId") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Employee">
                            <ItemTemplate>

                                <div class="d-flex align-items-center">

                                    <div>

                                        <strong>
                                            <%# Eval("EmployeeName") %>
                                        </strong>

                                        <br />

                                        <small>
                                            <%# Eval("DesignationName") %>
                                        </small>

                                    </div>

                                </div>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Email">
                            <ItemTemplate>
                                <%# Eval("Email") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Phone">
                            <ItemTemplate>
                                <%# Eval("PhoneNumber") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Department">
                            <ItemTemplate>
                                <%# Eval("DepartmentName") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Generated On">
                            <ItemTemplate>
                                <%# Convert.ToDateTime(Eval("GeneratedOn")).ToString("dd-MM-yyyy") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Month / Year">
                            <ItemTemplate>
                                <%# Eval("Month") %> /
                                    <%# Eval("Year") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">

                            <ItemTemplate>

                                <!-- View -->
                                <asp:LinkButton ID="btnView"
                                    runat="server"
                                    CssClass="me-2"
                                    CommandName="ViewPayslip"
                                    CommandArgument='<%# Eval("PayslipPath") %>'>

                                        <i class="ti ti-eye"></i>

                                </asp:LinkButton>

                                <!-- Download -->
                                <asp:LinkButton ID="btnDownload"
                                    runat="server"
                                    CssClass="me-2"
                                    CommandName="DownloadPayslip"
                                    CommandArgument='<%# Eval("PayslipId") %>'>

                                        <i class="ti ti-download"></i>

                                </asp:LinkButton>

                                <!-- Delete -->
                                <asp:LinkButton ID="btnDelete"
                                    runat="server"
                                    CssClass="text-danger"
                                    CommandName="DeletePayslip"
                                    CommandArgument='<%# Eval("PayslipId") %>'
                                    OnClientClick="return confirm('Delete this payslip?');">

                                        <i class="ti ti-trash"></i>

                                </asp:LinkButton>

                            </ItemTemplate>

                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>



    <!-- Footer -->
    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">

        <p class="mb-0">
            2014 - 2025 © SmartHR.
        </p>

        <p>
            Designed & Developed By
            <a href="#" class="text-primary">Dreams
            </a>
        </p>

    </div>


</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Employee_Sal_List.aspx.cs" Inherits="HRMS.Admin.Payroll.Admin.Employee_Sal_List" %>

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


    <!-- Page Header -->
    <div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
        <div class="my-auto">
            <h2 class="mb-1">Employee Salary List</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="#"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Payroll</li>
                    <li class="breadcrumb-item active">Employee Salary List</li>
                </ol>
            </nav>
        </div>


    </div>
    <!-- /Page Header -->


    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">

            <h5 class="mb-0">Employee Salary List
            </h5>

            <div class="d-flex gap-2">

                <div class="d-flex gap-2">
                    <asp:Label ID="Label1" runat="server" Text="Start Date" CssClass="filter-label mt-2"></asp:Label>
                    <asp:TextBox ID="txtStartDate"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Date"
                        placeholder="Start Date">
                    </asp:TextBox>
                    <asp:Label ID="Label2" runat="server" Text="End date" CssClass="filter-label mt-2"></asp:Label>
                    <asp:TextBox ID="txtEndDate"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Date"
                        placeholder="End Date">
                    </asp:TextBox>

                </div>

                <asp:DropDownList ID="ddlFilter"
                    runat="server"
                    CssClass="form-select">

                    <asp:ListItem Text="Recently Added" Value="" />
                    <asp:ListItem Text="Newest First" Value="new" />
                    <asp:ListItem Text="Oldest First" Value="old" />

                </asp:DropDownList>

                <asp:Button ID="btnFilter"
                    runat="server"
                    Text="Filter"
                    CssClass="btn btn-primary"
                    OnClick="btnFilter_Click" />

            </div>

        </div>

        <div class="card-body">

            <div class="table-responsive">

                <asp:GridView ID="GridView1"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-hover" OnRowCommand="GridView1_RowCommand">

                    <Columns>



                        <asp:TemplateField HeaderText="Emp ID">
                            <ItemTemplate>
                                Emp-<%# Eval("UserId") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate>
                                <%# Eval("EmployeeName") %>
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

                        <asp:TemplateField HeaderText="Joining Date">
                            <ItemTemplate>
                                <%# Convert.ToDateTime(Eval("DateOfJoining")).ToString("dd MMM yyyy") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Salary">
                            <ItemTemplate>
                                <%# Eval("TotalSalary") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Generate Payslip PDF">
                            <ItemTemplate>

                                <asp:LinkButton ID="btnGeneratePdf"
                                    runat="server"
                                    Text="Generate Payslip PDF"
                                    CommandName="GeneratePDF"
                                    CommandArgument='<%# Eval("UserId") %>' />

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>

                                <asp:LinkButton ID="btnDelete"
                                    runat="server"
                                    CssClass="text-danger"
                                    CommandName="DeleteSalary"
                                    CommandArgument='<%# Eval("SalaryId") %>'
                                    OnClientClick="return confirm('Delete this employee salary?');">

                    <i class="ti ti-trash"></i>

                                </asp:LinkButton>

                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>
    </div>

</asp:Content>

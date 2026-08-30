<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="TimeSheet.aspx.cs" Inherits="HRMS.Admin.Leave.TimeSheet" %>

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
        <div class="my-auto mb-2">
            <h2 class="mb-1">Timesheets</h2>
        </div>

        <div class="d-flex my-xl-auto right-content align-items-center flex-wrap">

            <div class="me-2 mb-2">
                <div class="dropdown">
                    <a href="javascript:void(0);"
                        class="dropdown-toggle btn btn-white d-inline-flex align-items-center"
                        data-bs-toggle="dropdown">
                        <i class="ti ti-file-export me-1"></i>Export
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li>
                            <a href="javascript:void(0);" class="dropdown-item rounded-1">
                                <i class="ti ti-file-type-pdf me-1"></i>Export as PDF
                            </a>
                        </li>
                        <li>
                            <a href="javascript:void(0);" class="dropdown-item rounded-1">
                                <i class="ti ti-file-type-xls me-1"></i>Export as Excel
                            </a>
                        </li>
                    </ul>
                </div>
            </div>


            <div class="ms-2 head-icons">
                <a href="javascript:void(0);" id="collapse-header">
                    <i class="ti ti-chevrons-up"></i>
                </a>
            </div>

        </div>
    </div>
    <!-- /Breadcrumb -->

    <!-- Filters -->
    <div>
        <asp:Button ID="Button1"
            runat="server"
            Text="Approve Selected"
            CssClass="btn btn-success me-2"
            OnClick="btnApproveSelected_Click" />

        <asp:Button ID="Button2"
            runat="server"
            Text="Reject Selected"
            CssClass="btn btn-danger"
            OnClick="btnRejectSelected_Click" />
    </div>

    <!-- Card -->
    <div class="card">

        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">

            <h5>Timesheet</h5>

            <div class="d-flex align-items-center">



                <div>
                    <div class="d-flex align-items-center">

                        <div class="me-3">
                            <asp:TextBox ID="TextBox1"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Search by Project Name" AutoPostBack="True" OnTextChanged="TextBox1_TextChanged">
                            </asp:TextBox>
                        </div>

                        <div class="me-3">
                            <asp:DropDownList ID="ddlStatus"
                                runat="server"
                                CssClass="form-select" AutoPostBack="True" OnSelectedIndexChanged="FilterChanged">
                                <asp:ListItem Text="All Status" Value="" />
                                <asp:ListItem Text="Approved" Value="Approved" />
                                <asp:ListItem Text="Rejected" Value="Rejected" />

                            </asp:DropDownList>
                        </div>

                        <div>
                            <asp:DropDownList ID="ddlProjects"
                                runat="server"
                                OnSelectedIndexChanged="FilterChanged"
                                CssClass="form-select" AutoPostBack="True">
                                <asp:ListItem Text="Projects" Value="" />
                            </asp:DropDownList>
                        </div>

                    </div>

                </div>

            </div>

        </div>

        <div class="card-body p-0">

            <div class="table-responsive">

                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-hover">
                    <Columns>
                        <asp:TemplateField HeaderText="Select">


                            <ItemTemplate>
                                <asp:HiddenField ID="hidden_timesheet_id"
                                    runat="server"
                                    Value='<%# Eval("TimesheetId") %>' />
                                <asp:CheckBox ID="checkbox_select"
                                    runat="server" />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Employee">
                            <ItemTemplate>
                                <%# Eval("EmployeeName") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Created At">
                            <ItemTemplate>
                                <%# Eval("CreatedAt") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Project">
                            <ItemTemplate>
                                <%# Eval("ProjectName") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Worked Hours">
                            <ItemTemplate>
                                <%# Eval("WorkHours") %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>

                                <span class='<%# Eval("Status").ToString() == "Approved"
        ? "badge badge-success-transparent"
        : "badge badge-danger-transparent" %>'>

                                    <%# Eval("Status") %>

                                </span>

                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>

        </div>

    </div>

    </div>
        <!-- Add Timesheet Modal -->
    <div class="modal fade" id="add_timesheet">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title">Add today's Work</h4>

                    <button type="button"
                        class="btn-close custom-btn-close"
                        data-bs-dismiss="modal">
                        <i class="ti ti-x"></i>
                    </button>
                </div>

                <div class="modal-body">

                    <div class="d-flex justify-content-between align-items-center mb-3">



                        <div>
                            <div class="dropdown">
                                <a href="javascript:void(0);"
                                    class="dropdown-toggle btn btn-white d-inline-flex align-items-center"
                                    data-bs-toggle="dropdown">
                                    <i class="ti ti-file-export me-1"></i>Export
                                </a>

                                <ul class="dropdown-menu dropdown-menu-end p-3">
                                    <li>
                                        <a href="#" class="dropdown-item">Export as PDF
                                        </a>
                                    </li>
                                    <li>
                                        <a href="#" class="dropdown-item">Export as Excel
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </div>

                    </div>

                    <div class="mb-3">
                        <label class="form-label">Date</label>

                        <asp:TextBox ID="txtDate"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Date">
                        </asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Hours</label>

                        <asp:TextBox ID="txtHours"
                            runat="server"
                            CssClass="form-control">
                        </asp:TextBox>
                    </div>

                </div>

                <div class="modal-footer">

                    <asp:Button ID="btnAdd"
                        runat="server"
                        Text="Add"
                        CssClass="btn btn-primary" />

                </div>

            </div>
        </div>

        <!-- jQuery -->
        <script src="assets/js/jquery-3.7.1.min.js"></script>

        <!-- Bootstrap Core JS -->
        <script src="assets/js/bootstrap.bundle.min.js"></script>

        <!-- Feather Icon JS -->
        <script src="assets/js/feather.min.js"></script>

        <!-- Slimscroll JS -->
        <script src="assets/js/jquery.slimscroll.min.js"></script>

        <!-- Color Picker JS -->
        <script src="assets/plugins/@simonwep/pickr/pickr.es5.min.js"></script>

        <!-- Datatable JS -->
        <script src="assets/js/jquery.dataTables.min.js"></script>
        <script src="assets/js/dataTables.bootstrap5.min.js"></script>

        <!-- Daterangepikcer JS -->
        <script src="assets/js/moment.js"></script>
        <script src="assets/plugins/daterangepicker/daterangepicker.js"></script>
        <script src="assets/js/bootstrap-datetimepicker.min.js"></script>

        <!-- Select2 JS -->
        <script src="assets/plugins/select2/js/select2.min.js"></script>

        <!-- Chart JS -->
        <script src="assets/plugins/apexchart/apexcharts.min.js"></script>
        <script src="assets/plugins/apexchart/chart-data.js"></script>

        <!-- Custom JS -->
        <script src="assets/js/circle-progress.js"></script>
        <script src="assets/js/theme-colorpicker.js"></script>
        <script src="assets/js/script.js"></script>
</asp:Content>

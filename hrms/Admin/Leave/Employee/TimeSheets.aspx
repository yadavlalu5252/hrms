<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="TimeSheets.aspx.cs" Inherits="HRMS.Admin.Leave.Employee.TimeSheets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdn.datatables.net/2.3.8/css/dataTables.dataTables.min.css" />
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

                    <div class="mb-2">
                        <asp:LinkButton ID="btnAddTimesheet"
                            runat="server"
                            CssClass="btn btn-primary d-flex align-items-center"
                            data-bs-toggle="modal"
                            data-bs-target="#add_timesheet">
                        <i class="ti ti-circle-plus me-2"></i>Add Timesheet
                        </asp:LinkButton>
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
            <div class="mb-3">
                <asp:Button ID="btnAll" runat="server" Text="All"
                    CssClass="btn btn-outline-primary me-2" />

                <asp:Button ID="btnWeekly" runat="server" Text="Weekly"
                    CssClass="btn btn-outline-primary me-2" />

                <asp:Button ID="btnMonthly" runat="server" Text="Monthly"
                    CssClass="btn btn-outline-primary me-2" />

                <asp:Button ID="btnSendApproval" runat="server"
                    Text="Send for Approval"
                    CssClass="btn btn-outline-warning" />
            </div>

            <!-- Card -->
            <div class="card">

                <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">

                    <h5>Timesheet</h5>

                    <div class="d-flex align-items-center">

                        <div class="me-3">
                            <asp:TextBox ID="txtSearch"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Search by project Name">
                            </asp:TextBox>
                        </div>

                        <div>
                            <asp:DropDownList ID="ddlSort"
                                runat="server"
                                CssClass="form-select">
                                <asp:ListItem Text="Sort By" />
                            </asp:DropDownList>
                            
                        </div>
                        
                    </div>

                </div>

                <div class="card-body p-0">

                    <div class="table-responsive">

                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" >
                            <Columns>
                                <asp:TemplateField HeaderText="Select">
                                    

                                    <ItemTemplate >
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

                        <div class="mb-3">
                            <label class="form-label">Project</label>

                            <asp:DropDownList ID="ddlProject"
                                runat="server"
                                CssClass="form-select">

                                <asp:ListItem Text="Select a Project" />
                                <asp:ListItem Text="Hospital" />
                                <asp:ListItem Text="Restaurant" />
                                <asp:ListItem Text="Estate" />

                            </asp:DropDownList>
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

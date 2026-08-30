<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Attendance_Admin.aspx.cs" Inherits="HRMS.Admin.Leave.Attendance_Admin" %>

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
            <h2 class="mb-1">Attendance Admin</h2>
            <nav>
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item">
                        <a href="index.html"><i class="ti ti-smart-home"></i></a>
                    </li>
                    <li class="breadcrumb-item">Employee
                    </li>
                    <li class="breadcrumb-item active" aria-current="page">Attendance Admin</li>
                </ol>
            </nav>
        </div>
        <div class="d-flex my-xl-auto right-content align-items-center flex-wrap ">
            <div class="me-2 mb-2">
            </div>
            <div class="me-2 mb-2">
                <div class="dropdown">
                    <a href="#" class="btn btn-white d-inline-flex align-items-center"
                        data-bs-toggle="dropdown">
                        <i class="ti ti-file-export me-1"></i>Export
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end p-3">
                        <li>
                            <asp:LinkButton ID="btnPdf"
                                runat="server"
                                CssClass="dropdown-item rounded-1">
                <i class="ti ti-file-type-pdf me-1"></i>Export as PDF
                            </asp:LinkButton>
                        </li>

                        <li>
                            <asp:LinkButton ID="btnExcel"
                                runat="server"
                                CssClass="dropdown-item rounded-1">
                <i class="ti ti-file-type-xls me-1"></i>Export as Excel
                            </asp:LinkButton>
                        </li>
                    </ul>
                </div>
            </div>
            <div class="mb-2">
                <asp:LinkButton ID="btnReport"
                    runat="server"
                    CssClass="btn btn-primary d-flex align-items-center"
                    data-bs-target="#attendance_report"
                    data-bs-toggle="modal"><i
                                class="ti ti-file-analytics me-2"></i>Report</asp:LinkButton>
            </div>
            <div class="ms-2 head-icons">
                <a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
                    <i class="ti ti-chevrons-up"></i>
                </a>
            </div>
        </div>
    </div>
    <!-- /Breadcrumb -->

    <div class="card border-0">
        <div class="card-body">
            <div class="row align-items-center mb-4">
                <div class="col-md-5">
                    <div class="mb-3 mb-md-0">
                        <h4 class="mb-1">Attendance Details Today</h4>
                        <p>Data from the
                            <asp:Label ID="Label10" runat="server" Text="Label"></asp:Label>
                            total no of employees</p>
                    </div>
                </div>
                <div class="col-md-7">
                    <div class="d-flex align-items-center justify-content-md-end">
                        <h6>Total Absenties today</h6>

                    </div>
                </div>
            </div>
            <div class="border rounded">
                <div class="row gx-0">
                    <div class="col-md col-sm-4 border-end">
                        <div class="p-3">
                            <span class="fw-medium mb-1 d-block">Present</span>
                            <div class="d-flex align-items-center justify-content-between">
                                <h2>
                                    <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label></h2>
                                <span class="badge badge-success d-inline-flex align-items-center">
                                    <i class="ti ti-arrow-wave-right-down me-1"></i>
                                    +1%
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md col-sm-4 border-end">
                        <div class="p-3">
                            <span class="fw-medium mb-1 d-block">Late Login</span>
                            <div class="d-flex align-items-center justify-content-between">
                                <h2>
                                    <asp:Label ID="Label8" runat="server" Text="Label"></asp:Label></h2>
                                <span class="badge badge-danger d-inline-flex align-items-center">
                                    <i class="ti ti-arrow-wave-right-down me-1"></i>
                                    -1%
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md col-sm-4 border-end">
                        <div class="p-3">
                            <span class="fw-medium mb-1 d-block">Uninformed</span>
                            <div class="d-flex align-items-center justify-content-between">
                                <h5>15</h5>
                                <span class="badge badge-danger d-inline-flex align-items-center">
                                    <i class="ti ti-arrow-wave-right-down me-1"></i>
                                    -12%
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md col-sm-4 border-end">
                        <div class="p-3">
                            <span class="fw-medium mb-1 d-block">Permisson</span>
                            <div class="d-flex align-items-center justify-content-between">
                                <h5>03</h5>
                                <span class="badge badge-success d-inline-flex align-items-center">
                                    <i class="ti ti-arrow-wave-right-down me-1"></i>
                                    +1%
                                </span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md col-sm-4">
                        <div class="p-3">
                            <span class="fw-medium mb-1 d-block">Absent</span>
                            <div class="d-flex align-items-center justify-content-between">
                                <h2>
                                    <asp:Label ID="Label9" runat="server" Text="Label"></asp:Label></h2>
                                <span class="badge badge-danger d-inline-flex align-items-center">
                                    <i class="ti ti-arrow-wave-right-down me-1"></i>
                                    -19%
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-header d-flex align-items-center justify-content-between flex-wrap row-gap-3">
            <h5>Admin Attendance</h5>
            <div class="d-flex align-items-center gap-3">

                <div style="width: 180px;">
                    <asp:TextBox ID="txtStartDate"
                        runat="server"
                        CssClass="form-control datetimepicker"
                        placeholder="Start Date" TextMode="Date" AutoPostBack="True" OnTextChanged="FilterChanged">
                    </asp:TextBox>
                </div>

                <div style="width: 180px;">
                    <asp:TextBox ID="txtEndDate"
                        runat="server"
                        CssClass="form-control datetimepicker"
                        placeholder="End Date" TextMode="Date" AutoPostBack="True" OnTextChanged="FilterChanged">
                    </asp:TextBox>
                </div>

                <div style="width: 200px;">
                    <asp:DropDownList ID="dropdown_department"
                        runat="server"
                        CssClass="form-select" AutoPostBack="True" OnSelectedIndexChanged="FilterChanged">
                    </asp:DropDownList>
                </div>

                <div style="width: 180px;">
                    <asp:DropDownList ID="dropdown_status"
                        runat="server"
                        CssClass="form-select" AutoPostBack="True" OnSelectedIndexChanged="FilterChanged">
                        <asp:ListItem Value="">All</asp:ListItem>
                        <asp:ListItem>Present</asp:ListItem>
                        <asp:ListItem>Absent</asp:ListItem>
                        <asp:ListItem>Half Day</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div style="width: 200px;">
                    <asp:DropDownList ID="dropdown_sort"
                        runat="server"
                        CssClass="form-select" AutoPostBack="True" OnSelectedIndexChanged="FilterChanged">
                        <asp:ListItem>Recently Added</asp:ListItem>
                        <asp:ListItem>Ascending</asp:ListItem>
                        <asp:ListItem>Descending</asp:ListItem>

                    </asp:DropDownList>
                </div>

            </div>
        </div>
        <div class="card-body p-0">
            <div class="custom-datatable-filter table-responsive">
                <asp:GridView ID="GridView1" runat="server" CssClass="table table-bordered"
                    AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Aid">
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("AttendanceId") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Date">
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("Date","{0:yyyy-MM-dd}") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Employee">
                            <ItemTemplate>
                                <div class="d-flex align-items-center file-name-icon">

                                    <a href="#" class="avatar avatar-md border avatar-rounded">
                                        <img src='<%# Eval("ProfilePicture") %>'
                                            class="img-fluid"
                                            alt="img" />
                                    </a>

                                    <div class="ms-2">
                                        <h6 class="fw-medium">
                                            <%# Eval("EmployeeName") %>
                        </h6>

                                        <span class="fs-12 fw-normal">
                                            <%# Eval("DepartmentName") %>
                        </span>
                                    </div>

                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">

                            <ItemTemplate>
                                <span class='<%# Eval("Status").ToString() == "Present"
                    ? "badge badge-success-transparent d-inline-flex align-items-center"
                    : "badge badge-danger-transparent d-inline-flex align-items-center" %>'>

                                    <i class="ti ti-point-filled me-1"></i>
                                    <%# Eval("Status") %>

                </span>
                            </ItemTemplate>


                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Check In">
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("CheckIn") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Check Out">
                            <ItemTemplate>
                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("CheckOut") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Break Hours">
                            <ItemTemplate>
                                <asp:Label ID="Label5" runat="server" Text='<%# Eval("BreakHours") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Late">
                            <ItemTemplate>
                                <asp:Label ID="Label6" runat="server" Text='<%# Eval("Late") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Production Hours">
                            <ItemTemplate>

                                <span class="badge badge-danger d-inline-flex align-items-center">
                                    <i class="ti ti-clock-hour-11 me-1"></i>
                                    <%# Eval("ProductionHours") %>
                </span>

                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>

                                <asp:LinkButton ID="button_edit"
                                    runat="server"
                                    Text="Edit"
                                    CommandName="EditAttendance"
                                    CommandArgument='<%# Eval("AttendanceId") %>'>
                                </asp:LinkButton>

                            </ItemTemplate>
                        </asp:TemplateField>


                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    </div>

        <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
            <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
            <p>Designed &amp; Developed By <a href="javascript:void(0);" class="text-primary">Dreams</a></p>
        </div>
    <div class="modal fade" id="edit_attendance">
        <asp:HiddenField ID="hidden_attendance_id"
            runat="server" />
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Edit Attendance</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal" aria-label="Close">
                        <i class="ti ti-x"></i>
                    </button>
                </div>

                <div class="modal-body pb-0">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="mb-3">
                                <label class="form-label">Date</label>
                                <div class="input-icon position-relative w-100 me-2">
                                    <asp:TextBox ID="txtDate"
                                        runat="server"
                                        CssClass="form-control datetimepicker ps-3"
                                        Text='<%# Eval("Date") %>'>
                                    </asp:TextBox>
                                    <span class="input-icon-addon">
                                        <i class="ti ti-calendar"></i>
                                    </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label">Check In</label>
                                <div class="input-icon position-relative w-100">
                                    <asp:TextBox ID="txtCheckIn"
                                        runat="server"
                                        CssClass="form-control timepicker ps-3"
                                        Text="09:00 AM">
                                    </asp:TextBox>
                                    <span class="input-icon-addon">
                                        <i class="ti ti-clock-hour-3"></i>
                                    </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label">Check Out</label>
                                <div class="input-icon position-relative w-100">
                                    <asp:TextBox ID="txtCheckOut"
                                        runat="server"
                                        CssClass="form-control timepicker ps-3"
                                        Text="06:45 PM">
                                    </asp:TextBox>
                                    <span class="input-icon-addon">
                                        <i class="ti ti-clock-hour-3"></i>
                                    </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label">Break</label>
                                <asp:TextBox ID="txtBreak"
                                    runat="server"
                                    CssClass="form-control"
                                    Text="30 Min">
                                </asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label">Late</label>
                                <asp:TextBox ID="txtLate"
                                    runat="server"
                                    CssClass="form-control"
                                    Text="32 Min">
                                </asp:TextBox>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="mb-3">
                                <label class="form-label">Production Hours</label>
                                <div class="input-icon position-relative w-100">
                                    <asp:TextBox ID="txtProductionHours"
                                        runat="server"
                                        CssClass="form-control timepicker ps-3"
                                        Text="8.55 Hrs">
                                    </asp:TextBox>
                                    <span class="input-icon-addon">
                                        <i class="ti ti-clock-hour-3"></i>
                                    </span>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="mb-3 ">
                                <label class="form-label">Status</label>
                                <asp:DropDownList ID="ddlAttendanceStatus"
                                    runat="server"
                                    CssClass="select">
                                    <asp:ListItem>Select</asp:ListItem>
                                    <asp:ListItem>Present</asp:ListItem>
                                    <asp:ListItem>Absent</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light me-2" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSave"
                        runat="server"
                        Text="Save Changes"
                        CssClass="btn btn-primary" OnClick="btnSave_Click" />
                </div>

            </div>
        </div>
    </div>
    <div class="modal fade" id="attendance_report">
        <div class="modal-dialog modal-dialog-centered modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 class="modal-title">Attendance</h4>
                    <button type="button" class="btn-close custom-btn-close" data-bs-dismiss="modal"
                        aria-label="Close">
                        <i class="ti ti-x"></i>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="card shadow-none bg-transparent-light">
                        <div class="card-body pb-1">
                            <div class="row align-items-center">
                                <div class="col-lg-4">
                                    <div class="d-flex align-items-center mb-3">
                                        <span class="avatar avatar-sm avatar-rounded flex-shrink-0 me-2">
                                            <img src="assets/img/profiles/avatar-02.jpg" alt="Img">
                                        </span>
                                        <div>
                                            <h6 class="fw-medium">Anthony Lewis</h6>
                                            <span>UI/UX Team</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-lg-8">
                                    <div class="row">
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Date</span>
                                                <p class="text-gray-9 fw-medium">15 Apr 2025</p>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Punch in at</span>
                                                <p class="text-gray-9 fw-medium">09:00 AM</p>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Punch out at</span>
                                                <p class="text-gray-9 fw-medium">06:45 PM</p>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="mb-3 text-sm-end">
                                                <span>Status</span>
                                                <p class="text-gray-9 fw-medium">Present</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="card shadow-none border mb-0">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-dark-transparent me-1"></i>Total
												Working hours
                                        </p>
                                        <h3>12h 36m</h3>
                                    </div>
                                </div>
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-success me-1"></i>Productive Hours
                                        </p>
                                        <h3>08h 36m</h3>
                                    </div>
                                </div>
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-warning me-1"></i>Break hours
                                        </p>
                                        <h3>22m 15s</h3>
                                    </div>
                                </div>
                                <div class="col-xl-3">
                                    <div class="mb-4">
                                        <p class="d-flex align-items-center mb-1">
                                            <i
                                                class="ti ti-point-filled text-info me-1"></i>Overtime
                                        </p>
                                        <h3>02h 15m</h3>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-8 mx-auto">
                                    <div class="progress bg-transparent-dark mb-3" style="height: 24px;">
                                        <div class="progress-bar bg-success rounded me-2" role="progressbar"
                                            style="width: 18%;">
                                        </div>
                                        <div class="progress-bar bg-warning rounded me-2" role="progressbar"
                                            style="width: 5%;">
                                        </div>
                                        <div class="progress-bar bg-success rounded me-2" role="progressbar"
                                            style="width: 28%;">
                                        </div>
                                        <div class="progress-bar bg-warning rounded me-2" role="progressbar"
                                            style="width: 17%;">
                                        </div>
                                        <div class="progress-bar bg-success rounded me-2" role="progressbar"
                                            style="width: 22%;">
                                        </div>
                                        <div class="progress-bar bg-warning rounded me-2" role="progressbar"
                                            style="width: 5%;">
                                        </div>
                                        <div class="progress-bar bg-info rounded me-2" role="progressbar"
                                            style="width: 3%;">
                                        </div>
                                        <div class="progress-bar bg-info rounded" role="progressbar"
                                            style="width: 2%;">
                                        </div>
                                    </div>

                                </div>
                                <div class="co-md-12">
                                    <div class="d-flex align-items-center justify-content-between">
                                        <span class="fs-10">06:00</span>
                                        <span class="fs-10">07:00</span>
                                        <span class="fs-10">08:00</span>
                                        <span class="fs-10">09:00</span>
                                        <span class="fs-10">10:00</span>
                                        <span class="fs-10">11:00</span>
                                        <span class="fs-10">12:00</span>
                                        <span class="fs-10">01:00</span>
                                        <span class="fs-10">02:00</span>
                                        <span class="fs-10">03:00</span>
                                        <span class="fs-10">04:00</span>
                                        <span class="fs-10">05:00</span>
                                        <span class="fs-10">06:00</span>
                                        <span class="fs-10">07:00</span>
                                        <span class="fs-10">08:00</span>
                                        <span class="fs-10">09:00</span>
                                        <span class="fs-10">10:00</span>
                                        <span class="fs-10">11:00</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
</asp:Content>

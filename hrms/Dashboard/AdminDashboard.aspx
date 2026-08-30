<%@ Page Language="C#" MasterPageFile="~/MasterPage/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="hrms.Dashboard.AdminDashboard" %>

<%@ Register Assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" Namespace="System.Web.UI.DataVisualization.Charting" TagPrefix="asp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <div class="content">

				<!-- Breadcrumb -->
				<div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
					<div class="my-auto mb-2">
						<h2 class="mb-1">Admin Dashboard</h2>
						<nav>
							<ol class="breadcrumb mb-0">
								<li class="breadcrumb-item">
									<a href="index.html"><i class="ti ti-smart-home"></i></a>
								</li>
								<li class="breadcrumb-item">
									Dashboard
								</li>
								<li class="breadcrumb-item active" aria-current="page">Admin Dashboard</li>
							</ol>
						</nav>
					</div>
					<div class="d-flex my-xl-auto right-content align-items-center flex-wrap ">
						<div class="me-2 mb-2">
							<div class="dropdown">
								<a href="javascript:void(0);" class="dropdown-toggle btn btn-white d-inline-flex align-items-center" data-bs-toggle="dropdown">
									<i class="ti ti-file-export me-1"></i>Export
								</a>
								<ul class="dropdown-menu  dropdown-menu-end p-3">
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1"><i class="ti ti-file-type-pdf me-1"></i>Export as PDF</a>
									</li>
									<li>
										<a href="javascript:void(0);" class="dropdown-item rounded-1"><i class="ti ti-file-type-xls me-1"></i>Export as Excel </a>
									</li>
								</ul>
							</div>
						</div>
						<div class="mb-2">
							<div class="input-icon w-120 position-relative">
								<span class="input-icon-addon">
									<i class="ti ti-calendar text-gray-9"></i>
								</span>
								<input type="text" class="form-control yearpicker" value="2025">
							</div>
						</div>
						<div class="ms-2 head-icons">
							<a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
								<i class="ti ti-chevrons-up"></i>
							</a>
						</div>
					</div>
				</div>
				<!-- /Breadcrumb -->

				<!-- Welcome Wrap -->
				<div class="card border-0">
					<div class="card-body d-flex align-items-center justify-content-between flex-wrap pb-1">
						<div class="d-flex align-items-center mb-3">
							<span class="avatar avatar-xl flex-shrink-0">
								<img src="assets/img/profiles/avatar-31.jpg" class="rounded-circle" alt="img">
							</span>
							<div class="ms-3">
								<h3 class="mb-2">Welcome Back, Adrian <a href="javascript:void(0);" class="edit-icon"><i class="ti ti-edit fs-14"></i></a></h3>
								<p>You have <span class="text-primary text-decoration-underline">21</span> Pending Approvals & <span class="text-primary text-decoration-underline">14</span> Leave Requests</p>
							</div>
						</div>
						<div class="d-flex align-items-center flex-wrap mb-1">
							<a href="#" class="btn btn-secondary btn-md me-2 mb-2" data-bs-toggle="modal" data-bs-target="#add_project"><i class="ti ti-square-rounded-plus me-1"></i>Add Project</a>
							<a href="#" class="btn btn-primary btn-md mb-2" data-bs-toggle="modal" data-bs-target="#add_leaves"><i class="ti ti-square-rounded-plus me-1"></i>Add Requests</a>
						</div>
					</div>
				</div>
				<!-- /Welcome Wrap -->

				<div class="row">

					<!-- Widget Info -->
                     <div class="col-xxl-8 d-flex">
                        <div class="row flex-fill">
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-primary mb-2">
                                            <i class="ti ti-calendar-share fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Attendance Overview</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblAttendanceOverview" runat="server" Text="0/0"></asp:Label>
                                        </h3>
                                        <a href="attendance-employee.html" class="link-default">View Details</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-secondary mb-2">
                                            <i class="ti ti-browser fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Total No of Project's</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblProjectsCount" runat="server" Text="0/0"></asp:Label>
                                        </h3>
                                        <a href="projects.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-info mb-2">
                                            <i class="ti ti-users-group fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Total No of Clients</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblClientsCount" runat="server" Text="0"></asp:Label>
                                        </h3>
                                        <a href="clients.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-pink mb-2">
                                            <i class="ti ti-checklist fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Total No of Tasks</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblTasksCount" runat="server" Text="0"></asp:Label>
                                        </h3>
                                        <a href="tasks.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-purple mb-2">
                                            <i class="ti ti-moneybag fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Earnings</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblEarnings" runat="server" Text="$0"></asp:Label>
                                        </h3>
                                        <a href="expenses.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-danger mb-2">
                                            <i class="ti ti-browser fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Profit This Week</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblWeeklyProfit" runat="server" Text="$0"></asp:Label>
                                        </h3>
                                        <a href="purchase-transaction.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-success mb-2">
                                            <i class="ti ti-users-group fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">Job Applicants</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblApplicantsCount" runat="server" Text="0"></asp:Label>
                                        </h3>
                                        <a href="job-list.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-3 d-flex">
                                <div class="card flex-fill">
                                    <div class="card-body">
                                        <span class="avatar rounded-circle bg-dark mb-2">
                                            <i class="ti ti-user-star fs-16"></i>
                                        </span>
                                        <h6 class="fs-13 fw-medium text-default mb-1">New Hire</h6>
                                        <h3 class="mb-3">
                                            <asp:Label ID="lblNewHires" runat="server" Text="0/0"></asp:Label>
                                        </h3>
                                        <a href="candidates.html" class="link-default">View All</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
					<!-- /Widget Info -->

					<!-- Employees By Department -->
                    <div class="col-xxl-4 d-flex">
                        <div class="card flex-fill">
                            <div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
                                <h5 class="mb-2">Employees By Department</h5>
                                <div class="dropdown mb-2">
                                    <a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                        <i class="ti ti-calendar me-1"></i>This Week
                                    </a>
                                    <ul class="dropdown-menu  dropdown-menu-end p-3">
                                        <li>
                                            <a href="javascript:void(0);" class="dropdown-item rounded-1">This Month</a>
                                        </li>
                                        <li>
                                            <a href="javascript:void(0);" class="dropdown-item rounded-1">This Week</a>
                                        </li>
                                        <li>
                                            <a href="javascript:void(0);" class="dropdown-item rounded-1">Last Week</a>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="card-body">
                                <div id="emp-department"></div>
                                <p class="fs-13">
                                    <i class="ti ti-circle-filled me-2 fs-8 text-primary"></i>No of
									Employees increased by <span class="text-success fw-bold">+20%</span> from last Week
                                </p>
                            </div>
                        </div>
                    </div>
					<!-- /Employees By Department -->

				</div>

				<div class="row">

					<!-- Total Employee -->
					<div class="col-xxl-4 col-xl-6 d-flex">
    <div class="card flex-fill">
        <div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
            <h5 class="mb-2">Employee Status</h5>
            <div class="dropdown mb-2">
                <a href="javascript:void(0);"
                   class="btn btn-white border btn-sm d-inline-flex align-items-center"
                   data-bs-toggle="dropdown">
                    <i class="ti ti-calendar me-1"></i>This Week
                </a>

                <ul class="dropdown-menu dropdown-menu-end p-3">
                    <li>
                        <a href="javascript:void(0);" class="dropdown-item rounded-1">This Month</a>
                    </li>
                    <li>
                        <a href="javascript:void(0);" class="dropdown-item rounded-1">This Week</a>
                    </li>
                    <li>
                        <a href="javascript:void(0);" class="dropdown-item rounded-1">Last Week</a>
                    </li>
                </ul>
            </div>
        </div>

        <div class="card-body">
            <div class="mb-3">
                <h6 class="fs-13 fw-medium text-default mb-1">
                    Total Employee
                </h6>

                <h3>
                    <asp:Label ID="lblTotalEmployeeStatus"
                        runat="server"
                        Text="0"></asp:Label>
                </h3>
            </div>

            <div class="mb-3">
                <div class="d-flex justify-content-between">
                    <span class="fs-13">Production Hours (%)</span>
                    <span class="fs-13">
                        <asp:Label ID="lblProductionPercentage"
                            runat="server"
                            Text="0"></asp:Label>%
                    </span>
                </div>

                <div class="progress progress-xs mt-2">
                    <div class="progress-bar"
                         role="progressbar"
                         id="productionBar"
                         runat="server">
                    </div>
                </div>
            </div>

            <div class="mb-3">
                <div class="d-flex justify-content-between">
                    <span class="fs-13">Working Hours (%)</span>
                    <span class="fs-13">
                        <asp:Label ID="lblWorkingPercentage"
                            runat="server"
                            Text="0"></asp:Label>%
                    </span>
                </div>

                <div class="progress progress-xs mt-2">
                    <div class="progress-bar"
                         role="progressbar"
                         id="workingBar"
                         runat="server">
                    </div>
                </div>
            </div>

            <div class="mb-3">
                <div class="d-flex justify-content-between">
                    <span class="fs-13">Break Hours (%)</span>
                    <span class="fs-13">
                        <asp:Label ID="lblBreakPercentage"
                            runat="server"
                            Text="0"></asp:Label>%
                    </span>
                </div>

                <div class="progress progress-xs mt-2">
                    <div class="progress-bar"
                         role="progressbar"
                         id="breakBar"
                         runat="server">
                    </div>
                </div>
            </div>

            <div>
                <div class="d-flex justify-content-between">
                    <span class="fs-13">Overtime Hours (%)</span>
                    <span class="fs-13">
                        <asp:Label ID="lblOvertimePercentage"
                            runat="server"
                            Text="0"></asp:Label>%
                    </span>
                </div>

                <div class="progress progress-xs mt-2">
                    <div class="progress-bar"
                         role="progressbar"
                         id="overtimeBar"
                         runat="server">
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>
					<!-- /Total Employee -->

					<!-- Attendance Overview -->
                    <div class="col-xxl-4 col-xl-6 d-flex">
                        <div class="card flex-fill">
                            <div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
                                <h5 class="mb-2">Attendance Overview</h5>

                                <div class="dropdown mb-2">
                                    <a href="javascript:void(0);"
                                        class="btn btn-white border btn-sm d-inline-flex align-items-center"
                                        data-bs-toggle="dropdown">
                                        <i class="ti ti-calendar me-1"></i>Today
                                    </a>

                                    <ul class="dropdown-menu dropdown-menu-end p-3">
                                        <li>
                                            <a href="javascript:void(0);" class="dropdown-item rounded-1">This Month</a>
                                        </li>
                                        <li>
                                            <a href="javascript:void(0);" class="dropdown-item rounded-1">This Week</a>
                                        </li>
                                        <li>
                                            <a href="javascript:void(0);" class="dropdown-item rounded-1">Today</a>
                                        </li>
                                    </ul>
                                </div>
                            </div>

                            <div class="card-body">

                                <div class="chartjs-wrapper-demo position-relative mb-4">
                                    <canvas id="attendance" height="200"></canvas>

                                    <div class="position-absolute text-center attendance-canvas">
                                        <p class="fs-13 mb-1">Total Attendance</p>

                                        <h3>
                                            <asp:Label ID="lblTotalAttendance"
                                                runat="server"
                                                Text="0"></asp:Label>
                                        </h3>
                                    </div>
                                </div>

                                <h6 class="mb-3">Status</h6>

                                <!-- Present -->
                                <div class="d-flex align-items-center justify-content-between">
                                    <p class="f-13 mb-2">
                                        <i class="ti ti-circle-filled text-success me-1"></i>Present
                                    </p>

                                    <p class="f-13 fw-medium text-gray-9 mb-2">
                                        <asp:Label ID="lblPresentPercentage"
                                            runat="server"
                                            Text="0"></asp:Label>
                                    </p>
                                </div>

                                <!-- Late -->
                                <div class="d-flex align-items-center justify-content-between">
                                    <p class="f-13 mb-2">
                                        <i class="ti ti-circle-filled text-secondary me-1"></i>Late
                                    </p>

                                    <p class="f-13 fw-medium text-gray-9 mb-2">
                                        <asp:Label ID="lblLatePercentage"
                                            runat="server"
                                            Text="0"></asp:Label>
                                    </p>
                                </div>

                                <!-- Permission -->
                                <div class="d-flex align-items-center justify-content-between">
                                    <p class="f-13 mb-2">
                                        <i class="ti ti-circle-filled text-warning me-1"></i>Permission
                                    </p>

                                    <p class="f-13 fw-medium text-gray-9 mb-2">
                                        <asp:Label ID="lblPermissionPercentage"
                                            runat="server"
                                            Text="0"></asp:Label>
                                    </p>
                                </div>

                                <!-- Absent -->
                                <div class="d-flex align-items-center justify-content-between mb-2">
                                    <p class="f-13 mb-2">
                                        <i class="ti ti-circle-filled text-danger me-1"></i>Absent
                                    </p>

                                    <p class="f-13 fw-medium text-gray-9 mb-2">
                                        <asp:Label ID="lblAbsentPercentage"
                                            runat="server"
                                            Text="0"></asp:Label>
                                    </p>
                                </div>

                                <!-- Total Absenties -->
                                <div class="bg-light br-5 box-shadow-xs p-2 pb-0 d-flex align-items-center justify-content-between flex-wrap">

                                    <div class="d-flex align-items-center">
                                        <p class="mb-2 me-2">
                                            Total Absenties:
   
                                            <asp:Label ID="lblTotalAbsenties" runat="server" Text="0"></asp:Label>
                                        </p>

                                        <div class="avatar-list-stacked avatar-group-sm mb-2">

                                            <span class="avatar avatar-rounded">
                                                <img class="border border-white"
                                                    src="<%= ResolveUrl("~/assets/img/profiles/avatar-27.jpg") %>"
                                                    alt="img">
                                            </span>

                                            <span class="avatar avatar-rounded">
                                                <img class="border border-white"
                                                    src="<%= ResolveUrl("~/assets/img/profiles/avatar-30.jpg") %>"
                                                    alt="img">
                                            </span>

                                            <span class="avatar avatar-rounded">
                                                <img src="<%= ResolveUrl("~/assets/img/profiles/avatar-14.jpg") %>"
                                                    alt="img">
                                            </span>

                                            <span class="avatar avatar-rounded">
                                                <img src="<%= ResolveUrl("~/assets/img/profiles/avatar-29.jpg") %>"
                                                    alt="img">
                                            </span>

                                            <a class="avatar bg-primary avatar-rounded text-fixed-white fs-10"
                                                href="javascript:void(0);">+1
                                            </a>

                                        </div>
                                    </div>

                                    <a href="leaves.html"
                                        class="fs-13 link-primary text-decoration-underline mb-2">View Details
                                    </a>

                                </div>

                            </div>
                        </div>
                    </div>
					<script>
    var attendanceChartInstance = null;

    function loadAttendanceChart() {

        var ctx = document.getElementById('attendance');

        if (!ctx) return;

        var present = parseFloat('<%= lblPresentPercentage.Text %>') || 0;
        var late = parseFloat('<%= lblLatePercentage.Text %>') || 0;
        var permission = parseFloat('<%= lblPermissionPercentage.Text %>') || 0;
        var absent = parseFloat('<%= lblAbsentPercentage.Text %>') || 0;

        if (attendanceChartInstance != null) {
            attendanceChartInstance.destroy();
        }

        attendanceChartInstance = new Chart(ctx, {
            type: 'doughnut',

            data: {
                labels: ['Present', 'Late', 'Permission', 'Absent'],

                datasets: [{
                    data: [present, late, permission, absent],
                    backgroundColor: [
                        '#00C875',
                        '#3B7280',
                        '#FFC107',
                        '#F00000'
                    ],
                    borderWidth: 0
                }]
            },

            options: {
                responsive: true,
                maintainAspectRatio: false,

                cutout: '65%',

                plugins: {
                    legend: {
                        display: false
                    }
                }
            }
        });
    }

    loadAttendanceChart();
                    </script>
					<!-- /Attendance Overview -->

					<!-- Clock-In/Out -->
                    <div class="col-xxl-4 col-xl-6 d-flex">
                        <div class="card flex-fill">

                            <!-- Header -->
                            <div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">

                                <h5 class="mb-2">Clock-In/Out</h5>

                                <div class="d-flex align-items-center">

                                    <!-- Department Dropdown -->
                                    <div class="dropdown mb-2">

                                        <a href="javascript:void(0);"
                                            class="dropdown-toggle btn btn-white btn-sm d-inline-flex align-items-center border-0 fs-13 me-2"
                                            data-bs-toggle="dropdown">All Departments

                                        </a>

                                        <ul class="dropdown-menu dropdown-menu-end p-3">

                                            <li>
                                                <a href="javascript:void(0);"
                                                    class="dropdown-item rounded-1">Finance
                                                </a>
                                            </li>

                                            <li>
                                                <a href="javascript:void(0);"
                                                    class="dropdown-item rounded-1">Development
                                                </a>
                                            </li>

                                            <li>
                                                <a href="javascript:void(0);"
                                                    class="dropdown-item rounded-1">Marketing
                                                </a>
                                            </li>

                                        </ul>

                                    </div>


                                    <!-- Date Dropdown -->
                                    <div class="dropdown mb-2">

                                        <a href="javascript:void(0);"
                                            class="btn btn-white border btn-sm d-inline-flex align-items-center"
                                            data-bs-toggle="dropdown">

                                            <i class="ti ti-calendar me-1"></i>

                                            <asp:Label ID="lblClockFilter"
                                                runat="server"
                                                Text="Today">
                                            </asp:Label>

                                        </a>


                                        <ul class="dropdown-menu dropdown-menu-end p-3">

                                            <li>

                                                <asp:LinkButton ID="btnClockMonth"
                                                    runat="server"
                                                    CssClass="dropdown-item rounded-1"
                                                    CommandArgument="This Month"
                                                    OnClick="ClockFilter_Click">

                                This Month

                                                </asp:LinkButton>

                                            </li>


                                            <li>

                                                <asp:LinkButton ID="btnClockWeek"
                                                    runat="server"
                                                    CssClass="dropdown-item rounded-1"
                                                    CommandArgument="This Week"
                                                    OnClick="ClockFilter_Click">

                                This Week

                                                </asp:LinkButton>

                                            </li>


                                            <li>

                                                <asp:LinkButton ID="btnClockToday"
                                                    runat="server"
                                                    CssClass="dropdown-item rounded-1"
                                                    CommandArgument="Today"
                                                    OnClick="ClockFilter_Click">

                                Today

                                                </asp:LinkButton>

                                            </li>

                                        </ul>

                                    </div>

                                </div>

                            </div>


                            <!-- Body -->
                            <div class="card-body">


                                <!-- Employee Clock In / Out -->
                                <asp:Repeater ID="rptClockInOut"
                                    runat="server">

                                    <ItemTemplate>

                                        <div class="mb-3 p-2 border br-5">

                                            <!-- Employee Information -->
                                            <div class="d-flex align-items-center justify-content-between">

                                                <div class="d-flex align-items-center">

                                                    <a href="javascript:void(0);"
                                                        class="avatar flex-shrink-0">

                                                        <img src='<%# ResolveUrl("~/" + Eval("ProfilePicture")) %>'
                                                            class="rounded-circle border border-2"
                                                            alt="img">
                                                    </a>


                                                    <div class="ms-2">

                                                        <h6 class="fs-14 fw-medium text-truncate">

                                                            <%# Eval("EmployeeName") %>

                                                        </h6>


                                                        <p class="fs-13">

                                                            <%# Eval("DesignationName") %>
                                                        </p>

                                                    </div>

                                                </div>


                                                <!-- Check In Badge -->
                                                <div class="d-flex align-items-center">

                                                    <a href="javascript:void(0);"
                                                        class="link-default me-2">

                                                        <i class="ti ti-clock-share"></i>

                                                    </a>


                                                    <span class="fs-10 fw-medium d-inline-flex align-items-center badge badge-success">

                                                        <i class="ti ti-circle-filled fs-5 me-1"></i>

                                                        <%# Eval("CheckIn", "{0:HH:mm}") %>

                                                    </span>

                                                </div>

                                            </div>


                                            <!-- Clock Details -->
                                            <div class="d-flex align-items-center justify-content-between flex-wrap mt-2 border br-5 p-2 pb-0">


                                                <!-- Clock In -->
                                                <div>

                                                    <p class="mb-1 d-inline-flex align-items-center">

                                                        <i class="ti ti-circle-filled text-success fs-5 me-1"></i>

                                                        Clock In

                                                    </p>


                                                    <h6 class="fs-13 fw-normal mb-2">

                                                        <%# Eval("CheckIn", "{0:hh:mm tt}") %>

                                                    </h6>

                                                </div>


                                                <!-- Clock Out -->
                                                <div>

                                                    <p class="mb-1 d-inline-flex align-items-center">

                                                        <i class="ti ti-circle-filled text-danger fs-5 me-1"></i>

                                                        Clock Out

                                                    </p>


                                                    <h6 class="fs-13 fw-normal mb-2">

                                                        <%# Eval("CheckOut", "{0:hh:mm tt}") %>

                                                    </h6>

                                                </div>


                                                <!-- Production -->
                                                <div>

                                                    <p class="mb-1 d-inline-flex align-items-center">

                                                        <i class="ti ti-circle-filled text-warning fs-5 me-1"></i>

                                                        Production

                                                    </p>


                                                    <h6 class="fs-13 fw-normal mb-2">

                                                        <%# Eval("ProductionHours") %> Hrs

                                                    </h6>

                                                </div>

                                            </div>

                                        </div>

                                    </ItemTemplate>

                                </asp:Repeater>


                                <!-- Late -->
                                <h6 class="mb-2">Late</h6>


                                <div class="d-flex align-items-center justify-content-between mb-3 p-2 border border-dashed br-5">

                                    <div class="d-flex align-items-center">

                                        <span class="avatar flex-shrink-0">

                                            <img src="<%= ResolveUrl("~/assets/img/profiles/avatar-29.jpg") %>"
                                                class="rounded-circle border border-2"
                                                alt="img">
                                        </span>


                                        <div class="ms-2">

                                            <h6 class="fs-14 fw-medium text-truncate">Anthony Lewis

                            <span class="fs-10 fw-medium d-inline-flex align-items-center badge badge-success">

                                <i class="ti ti-clock-hour-11 me-1"></i>

                                30 Min

                            </span>

                                            </h6>


                                            <p class="fs-13">
                                                Marketing Head

                                            </p>

                                        </div>

                                    </div>


                                    <div class="d-flex align-items-center">

                                        <a href="javascript:void(0);"
                                            class="link-default me-2">

                                            <i class="ti ti-clock-share"></i>

                                        </a>


                                        <span class="fs-10 fw-medium d-inline-flex align-items-center badge badge-danger">

                                            <i class="ti ti-circle-filled fs-5 me-1"></i>

                                            08:35

                                        </span>

                                    </div>

                                </div>


                                <!-- View All Attendance -->
                                <a href="attendance-report.html"
                                    class="btn btn-light btn-md w-100">View All Attendance

                                </a>

                            </div>

                        </div>
                    </div>
					<!-- /Clock-In/Out -->

				</div>

				<div class="row">

					<!-- Employees -->
					<div class="col-xxl-4 col-xl-6 d-flex">
						<div class="card flex-fill">
							<div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
								<h5 class="mb-2">Employees</h5>
								<a href="employees.html" class="btn btn-light btn-md mb-2">View All</a>
							</div>
							<div class="card-body p-0">
								<div class="table-responsive">	
									<table class="table table-nowrap mb-0">
										<thead>
											<tr>
												<th>Name</th>
												<th>Department</th>
												<th>Date Of Joining</th>
												<th>Status</th>
											</tr>
										</thead>
                                        <tbody>

                                            <asp:Repeater ID="rptEmployees" runat="server">

                                                <ItemTemplate>

                                                    <tr>

                                                        <td>
                                                            <div class="d-flex align-items-center">

                                                                <div class="avatar avatar-md me-2">
                                                                    <img src='<%# ResolveUrl("~/" + Eval("ProfileImage")) %>'
                                                                        class="rounded-circle"
                                                                        alt="User">
                                                                </div>

                                                                <div>
                                                                    <h6 class="fw-medium mb-0">
                                                                        <%# Eval("FirstName") %> <%# Eval("LastName") %>
                                                                    </h6>
                                                                </div>

                                                            </div>
                                                        </td>

                                                        <td>
                                                            <%# Eval("DepartmentName") %>
                                                        </td>

                                                        <td>
                                                            <%# DateTime.Parse(Eval("DateOfJoining").ToString()).ToString("dd-MM-yyyy") %>
                                                        </td>

                                                        <td>
                                                            <%# Eval("Status") %>
                                                        </td>

                                                    </tr>

                                                </ItemTemplate>

                                            </asp:Repeater>

                                        </tbody>
									</table>
								</div>
							</div>
						</div>
					</div>
					<!-- /Employees -->

				</div>



				<div class="row">
					
					<!-- Projects -->
                    <div class="col-xxl-8 col-xl-7 d-flex">
                        <div class="card flex-fill">
                            <div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
                                <h5 class="mb-2">Projects</h5>
                                <div class="d-flex align-items-center">
                                    <div class="dropdown mb-2">
                                        <a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
                                            <i class="ti ti-calendar me-1"></i>This Week
                                        </a>
                                        <ul class="dropdown-menu  dropdown-menu-end p-3">
                                            <li>
                                                <a href="javascript:void(0);" class="dropdown-item rounded-1">This Month</a>
                                            </li>
                                            <li>
                                                <a href="javascript:void(0);" class="dropdown-item rounded-1">This Week</a>
                                            </li>
                                            <li>
                                                <a href="javascript:void(0);" class="dropdown-item rounded-1">Today</a>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="card-body p-0">
                                <div class="table-responsive">
                                    <table class="table table-nowrap mb-0">
                                        <thead>
                                            <tr>
                                                <th>ID</th>
                                                <th>Name</th>
                                                <th>Team</th>
                                                <th>Hours</th>
                                                <th>Deadline</th>
                                                <th>Priority</th>
                                            </tr>
                                        </thead>
                                        <tbody>

                                            <asp:Repeater ID="rptProjects" runat="server">

                                                <ItemTemplate>

                                                    <tr>

                                                        <!-- ID -->
                                                        <td>
                                                            <a href="project-details.html" class="link-default">
                                                                <%# Eval("ProjectId") %>
                                                            </a>
                                                        </td>

                                                        <!-- Name -->
                                                        <td>
                                                            <h6 class="fw-medium">
                                                                <a href="project-details.html">
                                                                    <%# Eval("ProjectName") %>
                                                                </a>
                                                            </h6>
                                                        </td>

                                                        <!-- Team -->
                                                        <td>
                                                            <div class="avatar-list-stacked avatar-group-sm">

                                                                <span class="avatar avatar-rounded">
                                                                    <img class="border border-white"
                                                                        src="<%= ResolveUrl("~/assets/img/profiles/avatar-02.jpg") %>"
                                                                        alt="img">
                                                                </span>

                                                                <span class="avatar avatar-rounded">
                                                                    <img class="border border-white"
                                                                        src="<%= ResolveUrl("~/assets/img/profiles/avatar-03.jpg") %>"
                                                                        alt="img">
                                                                </span>

                                                                <span class="avatar avatar-rounded">
                                                                    <img class="border border-white"
                                                                        src="<%= ResolveUrl("~/assets/img/profiles/avatar-05.jpg") %>"
                                                                        alt="img">
                                                                </span>

                                                            </div>
                                                        </td>

                                                        <!-- Hours -->
                                                        <td>
                                                            <p class="mb-1">-</p>

                                                            <div class="progress progress-xs w-100"
                                                                role="progressbar"
                                                                aria-valuenow="0"
                                                                aria-valuemin="0"
                                                                aria-valuemax="100">

                                                                <div class="progress-bar bg-primary"
                                                                    style="width: 0%">
                                                                </div>

                                                            </div>
                                                        </td>

                                                        <!-- Deadline -->
                                                        <td>
                                                            <%# Eval("Deadline", "{0:dd MMM yyyy}") %>
                                                        </td>

                                                        <!-- Priority -->
                                                        <td>

                                                            <span class='<%# Eval("Priority").ToString() == "High" ? "badge badge-danger d-inline-flex align-items-center badge-xs" : Eval("Priority").ToString() == "Medium" ? "badge badge-pink d-inline-flex align-items-center badge-xs" : "badge badge-success d-inline-flex align-items-center badge-xs" %>'>

                                                                <i class="ti ti-point-filled me-1"></i>

                                                                <%# Eval("Priority") %>

    </span>

                                                        </td>

                                                    </tr>

                                                </ItemTemplate>

                                            </asp:Repeater>

                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
					<!-- /Projects -->

					<!-- Tasks Statistics -->
					<div class="col-xxl-4 col-xl-5 d-flex">
						<div class="card flex-fill">
							<div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
								<h5 class="mb-2">Tasks Statistics</h5>
								<div class="d-flex align-items-center">
									<div class="dropdown mb-2">
										<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center"  data-bs-toggle="dropdown">
											<i class="ti ti-calendar me-1"></i>This Week
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">This Month</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">This Week</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">Today</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="chartjs-wrapper-demo position-relative mb-4">
									<canvas id="mySemiDonutChart" height="190"></canvas>
									<div class="position-absolute text-center attendance-canvas">
										<p class="fs-13 mb-1">Total Tasks</p>
										<h3>124/165</h3>
									</div>
								</div>
								<div class="d-flex align-items-center flex-wrap">
									<div class="border-end text-center me-2 pe-2 mb-3">
										<p class="fs-13 d-inline-flex align-items-center mb-1"><i class="ti ti-circle-filled fs-10 me-1 text-warning"></i>Ongoing</p>
										<h5>24%</h5>
									</div>
									<div class="border-end text-center me-2 pe-2 mb-3">
										<p class="fs-13 d-inline-flex align-items-center mb-1"><i class="ti ti-circle-filled fs-10 me-1 text-info"></i>On Hold </p>
										<h5>10%</h5>
									</div>
									<div class="border-end text-center me-2 pe-2 mb-3">
										<p class="fs-13 d-inline-flex align-items-center mb-1"><i class="ti ti-circle-filled fs-10 me-1 text-danger"></i>Overdue</p>
										<h5>16%</h5>
									</div>
									<div class="text-center me-2 pe-2 mb-3">
										<p class="fs-13 d-inline-flex align-items-center mb-1"><i class="ti ti-circle-filled fs-10 me-1 text-success"></i>Ongoing</p>
										<h5>40%</h5>
									</div>
								</div>
								<div class="bg-dark br-5 p-3 pb-0 d-flex align-items-center justify-content-between">
									<div class="mb-2">
										<h4 class="text-success">389/689 hrs</h4>
										<p class="fs-13 mb-0">Spent on Overall Tasks This Week</p>
									</div>
									<a href="tasks.html" class="btn btn-sm btn-light mb-2 text-nowrap">View All</a>
								</div>
							</div>
						</div>
					</div>
					<!-- /Tasks Statistics -->

				</div>

				<div class="row">

					<!-- Schedules -->
					<!-- /Schedules -->



					<!-- Birthdays -->
					<div class="col-xxl-4 col-xl-6 d-flex">
						<div class="card flex-fill">
							<div class="card-header pb-2 d-flex align-items-center justify-content-between flex-wrap">
								<h5 class="mb-2">Birthdays</h5>
								<a href="javascript:void(0);" class="btn btn-light btn-md mb-2">View All</a>
							</div>
							<div class="card-body pb-1">
								<h6 class="mb-2">Today</h6>
								<div class="bg-light p-2 border border-dashed rounded-top mb-3">
									<div class="d-flex align-items-center justify-content-between">
										<div class="d-flex align-items-center">
											<a href="javascript:void(0);" class="avatar">
												<img src="assets/img/users/user-38.jpg" class="rounded-circle" alt="img">
											</a>
											<div class="ms-2 overflow-hidden">
												<h6 class="fs-medium ">Andrew Jermia</h6>
												<p class="fs-13">IOS Developer</p>
											</div>
										</div>
										<a href="javascript:void(0);" class="btn btn-secondary btn-xs"><i class="ti ti-cake me-1"></i>Send</a>
									</div>
								</div>
								<h6 class="mb-2">Tomorow</h6>
								<div class="bg-light p-2 border border-dashed rounded-top mb-3">
									<div class="d-flex align-items-center justify-content-between">
										<div class="d-flex align-items-center">
											<a href="javascript:void(0);" class="avatar">
												<img src="assets/img/users/user-10.jpg" class="rounded-circle" alt="img">
											</a>
											<div class="ms-2 overflow-hidden">
												<h6 class="fs-medium"><a href="javascript:void(0);">Mary Zeen</a></h6>
												<p class="fs-13">UI/UX Designer</p>
											</div>
										</div>
										<a href="javascript:void(0);" class="btn btn-secondary btn-xs"><i class="ti ti-cake me-1"></i>Send</a>
									</div>
								</div>
								<div class="bg-light p-2 border border-dashed rounded-top mb-3">
									<div class="d-flex align-items-center justify-content-between">
										<div class="d-flex align-items-center">
											<a href="javascript:void(0);" class="avatar">
												<img src="assets/img/users/user-09.jpg" class="rounded-circle" alt="img">
											</a>
											<div class="ms-2 overflow-hidden">
												<h6 class="fs-medium "><a href="javascript:void(0);">Antony Lewis</a></h6>
												<p class="fs-13">Android Developer</p>
											</div>
										</div>
										<a href="javascript:void(0);" class="btn btn-secondary btn-xs"><i class="ti ti-cake me-1"></i>Send</a>
									</div>
								</div>
								<h6 class="mb-2">25 Jan 2025</h6>
								<div class="bg-light p-2 border border-dashed rounded-top mb-3">
									<div class="d-flex align-items-center justify-content-between">
										<div class="d-flex align-items-center">
											<span class="avatar">
												<img src="assets/img/users/user-12.jpg" class="rounded-circle" alt="img">
											</span>
											<div class="ms-2 overflow-hidden">
												<h6 class="fs-medium ">Doglas Martini</h6>
												<p class="fs-13">.Net Developer</p>
											</div>
										</div>
										<a href="javascript:void(0);" class="btn btn-secondary btn-xs"><i class="ti ti-cake me-1"></i>Send</a>
									</div>
								</div>
							</div>
						</div>
					</div>
					<!-- /Birthdays -->

				</div>

			</div>




</asp:Content>

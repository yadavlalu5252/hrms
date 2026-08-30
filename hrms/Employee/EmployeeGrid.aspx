<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeeGrid.aspx.cs" Inherits="hrms.Employee.EmployeeGrid" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Employee Grid</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
        }

        .employee-card {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            background-color: white;
            padding: 20px;
            height: 100%;
            box-shadow: 0 1px 3px rgba(0,0,0,0.08);
        }

        .employee-image {
            width: 75px;
            height: 75px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #ff6b00;
        }

        .employee-name {
            font-size: 16px;
            font-weight: 600;
            margin-top: 10px;
        }

        .designation {
            color: #777;
            font-size: 14px;
        }

        .employee-stats {
            margin-top: 20px;
        }

        .stat-title {
            font-size: 13px;
            color: #777;
        }

        .stat-value {
            font-size: 14px;
            font-weight: 500;
        }

        .productivity {
            margin-top: 20px;
            color: #777;
            font-size: 14px;
        }

        .progress {
            height: 5px;
            margin-top: 8px;
        }

        .page-title {
            font-size: 28px;
            font-weight: 600;
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="container-fluid p-4">

            <!-- =========================
             PAGE HEADER
        ========================= -->

            <div class="d-flex justify-content-between align-items-center mb-4">

                <div>

                    <h2 class="page-title mb-1">Employee
                    </h2>

                    <div class="text-muted">
                        Home / Employee / Employee Grid
                    </div>

                </div>


                <div>

                    <button type="button"
                        class="btn btn-outline-secondary me-2">
                        ☷

                    </button>

                    <button type="button"
                        class="btn btn-outline-secondary me-2">
                        ▦

                    </button>

                    <button type="button"
                        class="btn btn-outline-secondary me-2">
                        Export ▾

                    </button>

                    <button type="button"
                        class="btn btn-warning text-white">
                        ⊕ Add Employee

                    </button>

                </div>

            </div>


            <!-- =========================
             STATISTICS
        ========================= -->

            <div class="row g-4 mb-4">


                <!-- TOTAL EMPLOYEE -->

                <div class="col-md-3">

                    <div class="card shadow-sm border-0">

                        <div class="card-body">

                            <div class="d-flex align-items-center">

                                <div class="bg-dark text-white rounded-circle
                                        d-flex align-items-center justify-content-center"
                                    style="width: 50px; height: 50px;">
                                    👥

                                </div>

                                <div class="ms-3">

                                    <div class="text-muted">
                                        Total Employee
                                    </div>

                                    <h5 class="mb-0">
                                        <asp:Label ID="lblTotalEmployee" runat="server"></asp:Label>
                                    </h5>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>


                <!-- ACTIVE -->

                <div class="col-md-3">

                    <div class="card shadow-sm border-0">

                        <div class="card-body">

                            <div class="d-flex align-items-center">

                                <div class="bg-success text-white rounded-circle
                                        d-flex align-items-center justify-content-center"
                                    style="width: 50px; height: 50px;">
                                    👤

                                </div>

                                <div class="ms-3">

                                    <div class="text-muted">
                                        Active
                                    </div>

                                    <h5 class="mb-0">
                                        <asp:Label ID="lblActiveEmployee" runat="server"></asp:Label>
                                    </h5>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>


                <!-- INACTIVE -->

                <div class="col-md-3">

                    <div class="card shadow-sm border-0">

                        <div class="card-body">

                            <div class="d-flex align-items-center">

                                <div class="bg-danger text-white rounded-circle
                                        d-flex align-items-center justify-content-center"
                                    style="width: 50px; height: 50px;">
                                    👤

                                </div>

                                <div class="ms-3">

                                    <div class="text-muted">
                                        InActive
                                    </div>

                                    <h5 class="mb-0">
                                        <asp:Label ID="lblInactiveEmployee" runat="server"></asp:Label>
                                    </h5>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>


                <!-- NEW JOINERS -->

                <div class="col-md-3">

                    <div class="card shadow-sm border-0">

                        <div class="card-body">

                            <div class="d-flex align-items-center">

                                <div class="bg-primary text-white rounded-circle
                                        d-flex align-items-center justify-content-center"
                                    style="width: 50px; height: 50px;">
                                    👤

                                </div>

                                <div class="ms-3">

                                    <div class="text-muted">
                                        New Joiners
                                    </div>

                                    <h5 class="mb-0">
                                        <asp:Label ID="lblNewJoiners" runat="server"></asp:Label>
                                    </h5>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>


            <!-- =========================
             EMPLOYEE LIST HEADER
        ========================= -->

            <div class="card shadow-sm border-0 mb-4">

                <div class="card-body">

                    <div class="d-flex justify-content-between align-items-center">

                        <h5 class="mb-0">Employee List
                        </h5>


                        <div class="d-flex gap-3">

                            <select class="form-select">

                                <option>Select Designation
                                </option>

                                <option>Software Developer
                                </option>

                                <option>Manager
                                </option>

                            </select>


                            <select class="form-select">

                                <option>Sorting By
                                </option>

                                <option>Name
                                </option>

                                <option>Date
                                </option>

                            </select>

                        </div>

                    </div>

                </div>

            </div>


            <!-- =========================
             EMPLOYEE CARDS
        ========================= -->

            <div class="row g-4">

                <asp:Repeater ID="rptEmployees" runat="server">

                    <ItemTemplate>

                        <div class="col-lg-4 col-md-6">

                            <div class="employee-card text-center">

                                <div class="form-check text-start">

                                    <input class="form-check-input"
                                        type="checkbox" />

                                </div>

                                <img src='<%# Eval("ProfileImage") %>'
                                    class="employee-image"
                                    alt="Employee" />

                                <div class="employee-name">

                                    <%# Eval("FirstName") %>
                                    <%# Eval("LastName") %>
                                </div>

                                <div class="designation">

                                    <%# Eval("DesignationName") %>
                                </div>

                                <div class="row employee-stats">

                                    <div class="col-4">

                                        <div class="stat-title">
                                            Projects
                                        </div>

                                        <div class="stat-value">
                                            0
                                        </div>

                                    </div>

                                    <div class="col-4">

                                        <div class="stat-title">
                                            Done
                                        </div>

                                        <div class="stat-value">
                                            0
                                        </div>

                                    </div>

                                    <div class="col-4">

                                        <div class="stat-title">
                                            Progress
                                        </div>

                                        <div class="stat-value">
                                            0
                                        </div>

                                    </div>

                                </div>

                                <div class="productivity">
                                    Productivity:
                        <span class="text-danger">0%
                        </span>

                                </div>

                                <div class="progress">

                                    <div class="progress-bar"
                                        style="width: 0%;">
                                    </div>

                                </div>

                            </div>

                        </div>

                    </ItemTemplate>

                </asp:Repeater>

            </div>

        </div>

    </form>

</body>

</html>

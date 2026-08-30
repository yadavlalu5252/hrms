<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeeList.aspx.cs" Inherits="hrms.Employee.EmployeeList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Employee List</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

</head>

<body>

    <form id="form1" runat="server">

        <div class="container-fluid mt-4">

            <!-- Header -->

            <div class="d-flex justify-content-between align-items-center mb-3">

                <h2>Employee</h2>

                <button type="button"
                    class="btn btn-primary"
                    data-bs-toggle="modal"
                    data-bs-target="#addEmployeeModal">
                    + Add Employee
                </button>

            </div>


            <!-- Employee Table -->

            <div class="card">

    <div class="card-body">

        <asp:GridView ID="gvEmployee"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="table table-bordered table-hover"
            EmptyDataText="No employees found"
            OnRowCommand="gvEmployee_RowCommand">

            <Columns>

                <asp:BoundField DataField="EmployeeId"
                    HeaderText="Id" />

                <asp:BoundField DataField="FirstName"
                    HeaderText="First Name" />

                <asp:BoundField DataField="LastName"
                    HeaderText="Last Name" />

                <asp:BoundField DataField="Email"
                    HeaderText="Email" />

                <asp:BoundField DataField="PhoneNumber"
                    HeaderText="Number" />

                <asp:BoundField DataField="DepartmentName"
                    HeaderText="Department" />

                <asp:BoundField DataField="ReportingManager"
                    HeaderText="Reporting Manager" />

                <asp:BoundField DataField="DateOfJoining"
                    HeaderText="DOJ"
                    DataFormatString="{0:yyyy-MM-dd}" />

                <asp:BoundField DataField="Status"
                    HeaderText="Status" />

                <asp:BoundField DataField="CreatedBy"
                    HeaderText="Created By" />

                <asp:BoundField DataField="ModifiedBy"
                    HeaderText="Modified By" />

                <asp:TemplateField HeaderText="Action">

                    <ItemTemplate>

                       <asp:LinkButton
    ID="btnEdit"
    runat="server"
    Text="Edit"
    CssClass="btn btn-sm btn-primary"
    CommandName="EditEmployee"
    CommandArgument='<%# Eval("EmployeeId") %>'>
</asp:LinkButton>

            <asp:LinkButton
            ID="btnDelete"
            runat="server"
            Text="Delete"
            CssClass="btn btn-sm btn-danger"
            CommandName="DeleteEmployee"
            CommandArgument='<%# Eval("EmployeeId") %>'
            OnClientClick="return confirm('Are you sure you want to delete this employee?');">
        </asp:LinkButton>


                    </ItemTemplate>

                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

</div>

            <!-- Add Employee Modal -->

            <div class="modal fade"
                id="addEmployeeModal"
                tabindex="-1">

                <div class="modal-dialog modal-lg modal-dialog-scrollable">

                    <div class="modal-content">

                        <!-- Modal Header -->

                        <div class="modal-header">

                            <h5 class="modal-title">
                                Add New Employee
                            </h5>

                            <button type="button"
                                class="btn-close"
                                data-bs-dismiss="modal">
                            </button>

                        </div>


                        <!-- Modal Body -->

                        <div class="modal-body">

                            <!-- Profile Image -->

                            <div class="mb-3">

                                <label class="form-label">
                                    Upload Profile Image
                                </label>

                                <asp:FileUpload ID="fuProfileImage"
                                    runat="server"
                                    CssClass="form-control" />

                            </div>


                            <!-- First Name / Last Name -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        First Name *
                                    </label>

                                    <asp:TextBox ID="txtFirstName"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Last Name
                                    </label>

                                    <asp:TextBox ID="txtLastName"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                            </div>


                            <!-- Email / Password -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Email *
                                    </label>

                                    <asp:TextBox ID="txtEmail"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Password *
                                    </label>

                                    <asp:TextBox ID="txtPassword"
                                        runat="server"
                                        TextMode="Password"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                            </div>


                            <!-- Joining Date / Birth Date -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Joining Date *
                                    </label>

                                    <asp:TextBox ID="txtJoiningDate"
                                        runat="server"
                                        TextMode="Date"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Birth Date *
                                    </label>

                                    <asp:TextBox ID="txtBirthDate"
                                        runat="server"
                                        TextMode="Date"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                            </div>


                            <!-- Role / Department -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Role
                                    </label>

                                    <asp:DropDownList ID="ddlRole"
                                        runat="server"
                                        CssClass="form-select">

                                        <asp:ListItem
                                            Text="-- Select Role --"
                                            Value="">
                                        </asp:ListItem>

                                    </asp:DropDownList>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Department
                                    </label>

                                    <asp:DropDownList ID="ddlDepartment"
                                        runat="server"
                                        CssClass="form-select">

                                        <asp:ListItem
                                            Text="-- Select Department --"
                                            Value="">
                                        </asp:ListItem>

                                    </asp:DropDownList>

                                </div>

                            </div>


                            <!-- Manager / Designation -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Manager
                                    </label>

                                    <asp:DropDownList ID="ddlManager"
                                        runat="server"
                                        CssClass="form-select">

                                        <asp:ListItem
                                            Text="-- Select Manager --"
                                            Value="">
                                        </asp:ListItem>

                                    </asp:DropDownList>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Designation
                                    </label>

                                    <asp:DropDownList ID="ddlDesignation"
                                        runat="server"
                                        CssClass="form-select">

                                        <asp:ListItem
                                            Text="-- Select Designation --"
                                            Value="">
                                        </asp:ListItem>

                                    </asp:DropDownList>

                                </div>

                            </div>


                            <!-- Phone / Address -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Phone Number *
                                    </label>

                                    <asp:TextBox ID="txtPhone"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Address *
                                    </label>

                                    <asp:TextBox ID="txtAddress"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                            </div>


                            <!-- Gender / Status -->

                            <div class="row">

                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Gender
                                    </label>

                                    <asp:DropDownList ID="ddlGender"
                                        runat="server"
                                        CssClass="form-select">

                                        <asp:ListItem Text="Select"
                                            Value="">
                                        </asp:ListItem>

                                        <asp:ListItem Text="Male"
                                            Value="Male">
                                        </asp:ListItem>

                                        <asp:ListItem Text="Female"
                                            Value="Female">
                                        </asp:ListItem>

                                    </asp:DropDownList>

                                </div>


                                <div class="col-md-6 mb-3">

                                    <label class="form-label">
                                        Status
                                    </label>

                                    <asp:DropDownList ID="ddlStatus"
                                        runat="server"
                                        CssClass="form-select">

                                        <asp:ListItem Text="Select"
                                            Value="">
                                        </asp:ListItem>

                                        <asp:ListItem Text="Active"
                                            Value="Active">
                                        </asp:ListItem>

                                        <asp:ListItem Text="Inactive"
                                            Value="Inactive">
                                        </asp:ListItem>

                                    </asp:DropDownList>

                                </div>

                            </div>


                            <!-- About -->

                            <div class="mb-3">

                                <label class="form-label">
                                    About *
                                </label>

                                <asp:TextBox ID="txtAbout"
                                    runat="server"
                                    TextMode="MultiLine"
                                    Rows="4"
                                    CssClass="form-control">
                                </asp:TextBox>

                            </div>

                        </div>


                        <!-- Modal Footer -->

                        <div class="modal-footer">

                            <button type="button"
                                class="btn btn-secondary"
                                data-bs-dismiss="modal">
                                Cancel
                            </button>

                            <asp:Button ID="btnSave"
                                runat="server"
                                Text="Save"
                                CssClass="btn btn-primary"
                                OnClick="btnSave_Click" />

                        </div>

                    </div>

                </div>

            </div>

        </div>


        <!-- Bootstrap JS -->

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    </form>

</body>
</html>
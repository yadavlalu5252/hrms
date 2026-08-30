<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Designations.aspx.cs" Inherits="hrms.Employee.Designations" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Designations</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet" />

    <!-- DataTables -->
    <link href="https://cdn.datatables.net/2.3.3/css/dataTables.dataTables.min.css"
        rel="stylesheet" />

</head>

<body>

    <form id="form1" runat="server">

        <div class="container-fluid mt-4">

            <!-- Header -->

            <div class="d-flex justify-content-between align-items-center mb-4">

                <div>

                    <h2 class="fw-bold">Designations</h2>

                    <p class="text-muted mb-0">
                        Manage designations
                    </p>

                </div>

                <button type="button"
                    class="btn btn-primary"
                    data-bs-toggle="modal"
                    data-bs-target="#designationModal">

                    + Add Designation

                </button>

            </div>


            <!-- Designation List -->

            <div class="card shadow-sm">

                <div class="card-header bg-white">

                    <h5 class="mb-0">
                        Designation List
                    </h5>

                </div>

                <div class="card-body">

                    <div class="table-responsive">

                        <asp:GridView
                            ID="GridView1"
                            runat="server"
                            AutoGenerateColumns="False"
                            UseAccessibleHeader="true"
                            OnRowCommand="GridView1_RowCommand"
                            CssClass="table table-bordered table-hover">

                            <Columns>

                                <asp:BoundField
                                    DataField="DesignationId"
                                    HeaderText="ID" />

                                <asp:BoundField
                                    DataField="Name"
                                    HeaderText="Designation Name" />

                                <asp:BoundField
                                    DataField="DepartmentName"
                                    HeaderText="Department" />

                                <asp:BoundField
                                    DataField="NoOfEmployee"
                                    HeaderText="No Of Employee" />

                                <asp:BoundField
                                    DataField="Status"
                                    HeaderText="Status" />

                                <asp:BoundField
                                    DataField="CreatedBy"
                                    HeaderText="Created By" />

                                <asp:BoundField
                                    DataField="ModifiedBy"
                                    HeaderText="Modified By" />

                                <asp:TemplateField HeaderText="Action">

                                    <ItemTemplate>

                                        <asp:LinkButton
                                            ID="btnEdit"
                                            runat="server"
                                            Text="Edit"
                                            CommandName="EditDesignation"
                                            CommandArgument='<%# Eval("DesignationId") %>'
                                            CssClass="btn btn-sm btn-outline-primary me-1">
                                        </asp:LinkButton>

                                        <asp:LinkButton
                                            ID="btnDelete"
                                            runat="server"
                                            Text="Delete"
                                            CommandName="DeleteDesignation"
                                            CommandArgument='<%# Eval("DesignationId") %>'
                                            CssClass="btn btn-sm btn-outline-danger"
                                            OnClientClick="return confirm('Are you sure you want to delete this designation?');">
                                        </asp:LinkButton>

                                    </ItemTemplate>

                                </asp:TemplateField>

                            </Columns>

                        </asp:GridView>

                    </div>

                </div>

            </div>

        </div>


        <!-- Add Designation Modal -->

        <div class="modal fade"
            id="designationModal"
            tabindex="-1"
            aria-hidden="true">

            <div class="modal-dialog">

                <div class="modal-content">

                    <div class="modal-header">

                        <h5 class="modal-title">
                            Add Designation
                        </h5>

                        <button type="button"
                            class="btn-close"
                            data-bs-dismiss="modal">
                        </button>

                    </div>


                    <div class="modal-body">

                        <!-- Designation Name -->

                        <div class="mb-3">

                            <asp:Label
                                ID="Label1"
                                runat="server"
                                Text="Designation Name"
                                CssClass="form-label">
                            </asp:Label>

                            <asp:TextBox
                                ID="TextBox1"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Enter designation name">
                            </asp:TextBox>

                        </div>


                        <!-- Department -->

                        <div class="mb-3">

                            <asp:Label
                                ID="Label2"
                                runat="server"
                                Text="Department"
                                CssClass="form-label">
                            </asp:Label>

                            <asp:DropDownList
                                ID="DropDownList1"
                                runat="server"
                                CssClass="form-select">
                            </asp:DropDownList>

                        </div>


                        <!-- Status -->

                        <div class="mb-3">

                            <asp:Label
                                ID="Label3"
                                runat="server"
                                Text="Status"
                                CssClass="form-label">
                            </asp:Label>

                            <asp:DropDownList
                                ID="DropDownList2"
                                runat="server"
                                CssClass="form-select">

                                <asp:ListItem
                                    Text="Active"
                                    Value="Active">
                                </asp:ListItem>

                                <asp:ListItem
                                    Text="Inactive"
                                    Value="Inactive">
                                </asp:ListItem>

                            </asp:DropDownList>

                        </div>

                    </div>


                    <div class="modal-footer">

                        <button type="button"
                            class="btn btn-secondary"
                            data-bs-dismiss="modal">

                            Close

                        </button>

                        <asp:Button
                            ID="Button1"
                            runat="server"
                            Text="Add Designation"
                            CssClass="btn btn-primary"
                            OnClick="Button1_Click" />

                    </div>

                </div>

            </div>

        </div>


        <!-- jQuery -->

        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>


        <!-- Bootstrap -->

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


        <!-- DataTables -->

        <script src="https://cdn.datatables.net/2.3.3/js/dataTables.min.js"></script>


        <script>

            $(document).ready(function () {

                $('#<%= GridView1.ClientID %>').DataTable({

                    paging: true,
                    searching: true,
                    ordering: true,
                    info: true,
                    pageLength: 5

                });

            });

        </script>

    </form>

</body>

</html>
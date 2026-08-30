<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Add_Leave.aspx.cs" Inherits="HRMS.Admin.Leave.Add_Leave" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="card">
        <div class="card-header">
            <h5>Allocate Leave Deptwise</h5>
        </div>

        <div class="card-body">
            <div class="row">

                <div class="col-md-12">
                    <div class="mb-3">
                        <label class="form-label">Select Department</label>
                        <asp:DropDownList ID="ddlDepartment" runat="server"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="col-md-12">
                    <div class="mb-3">
                        <label class="form-label">Select Leave Type</label>
                        <asp:DropDownList ID="ddlLeaveType" runat="server"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="col-md-12">
                    <div class="mb-4">
                        <label class="form-label">Number of Leaves Allocated</label>
                        <asp:TextBox ID="txtLeavesCount"
                            runat="server"
                            TextMode="Number"
                            CssClass="form-control"
                            placeholder="Enter Number of Leaves">
                        </asp:TextBox>
                    </div>
                </div>

                <div class="col-md-12">
                    <asp:Button ID="btnAllocateLeave"
                        runat="server"
                        Text="Allocate Leave"
                        CssClass="btn btn-primary"
                        OnClick="btnAllocateLeave_Click" />
                </div>

            </div>
        </div>
    </div>




    <div class="footer d-sm-flex align-items-center justify-content-between border-top bg-white p-3">
        <p class="mb-0">2014 - 2025 &copy; SmartHR.</p>
        <p>Designed &amp; Developed By <a href="javascript:void(0);" class="text-primary">Dreams</a></p>
    </div>

</asp:Content>

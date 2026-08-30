using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace HRMS.Admin.Leave
{
    public partial class Attendance_Admin : System.Web.UI.Page
    {
        SqlConnection conn;
        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new SqlConnection(ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString);
            conn.Open();
            if (!IsPostBack)
            {
                FetchRows();
                loaddepartments();
                LoadAttendanceCounts();
            }
        }
        public void FetchRows()
        {
            string q = "exec sp_attendance_admin_fetch";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataTable dt = new DataTable();

            da.Fill(dt);

            GridView1.DataSource = dt;

            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                GridView1.HeaderRow.TableSection =
                    TableRowSection.TableHeader;
            }
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            string q = "exec sp_attendance_admin_filter " +
                       "@startdate,@enddate,@deptid,@status,@sort";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@startdate",
                string.IsNullOrEmpty(txtStartDate.Text)
                ? (object)DBNull.Value
                : txtStartDate.Text);

            cmd.Parameters.AddWithValue(
                "@enddate",
                string.IsNullOrEmpty(txtEndDate.Text)
                ? (object)DBNull.Value
                : txtEndDate.Text);

            cmd.Parameters.AddWithValue(
                "@deptid",
                string.IsNullOrEmpty(dropdown_department.SelectedValue)
                ? (object)DBNull.Value
                : dropdown_department.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@status",
                string.IsNullOrEmpty(dropdown_status.SelectedValue)
                ? (object)DBNull.Value
                : dropdown_status.SelectedValue);

            cmd.Parameters.AddWithValue(
                "@sort",
                dropdown_sort.SelectedValue);

            SqlDataAdapter da = new SqlDataAdapter(cmd);

            DataTable dt = new DataTable();

            da.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                GridView1.HeaderRow.TableSection =
                    TableRowSection.TableHeader;
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string q = "exec sp_attendance_update " +
                       "@AttendanceId,@Date,@CheckIn,@CheckOut," +
                       "@BreakHours,@Late,@ProductionHours,@Status";

            SqlCommand cmd = new SqlCommand(q, conn);

            cmd.Parameters.AddWithValue(
                "@AttendanceId",
                hidden_attendance_id.Value);

            cmd.Parameters.AddWithValue(
                "@Date",
                txtDate.Text);

            cmd.Parameters.AddWithValue(
                "@CheckIn",
                txtCheckIn.Text);

            cmd.Parameters.AddWithValue(
                "@CheckOut",
                txtCheckOut.Text);

            cmd.Parameters.AddWithValue(
                "@BreakHours",
                txtBreak.Text);

            cmd.Parameters.AddWithValue(
                "@Late",
                txtLate.Text);

            cmd.Parameters.AddWithValue(
                "@ProductionHours",
                txtProductionHours.Text);

            cmd.Parameters.AddWithValue(
                "@Status",
                ddlAttendanceStatus.SelectedValue);

            cmd.ExecuteNonQuery();

            FetchRows();

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "msg",
                "alert('Attendance Updated Successfully');",
                true);
            LoadAttendanceCounts();
        }


        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditAttendance")
            {
                int attendanceId = Convert.ToInt32(e.CommandArgument);

                hidden_attendance_id.Value = attendanceId.ToString();

                string q = "exec sp_attendance_fetchusingID @AttendanceId";

                SqlCommand cmd = new SqlCommand(q, conn);

                cmd.Parameters.AddWithValue("@AttendanceId", attendanceId);

                SqlDataReader rdr = cmd.ExecuteReader();

                if (rdr.Read())
                {
                    txtDate.Text = Convert.ToDateTime(
                        rdr["Date"]).ToString("yyyy-MM-dd");

                    txtCheckIn.Text = rdr["CheckIn"].ToString();

                    txtCheckOut.Text = rdr["CheckOut"].ToString();

                    txtBreak.Text = rdr["BreakHours"].ToString();

                    txtLate.Text = rdr["Late"].ToString();

                    txtProductionHours.Text = rdr["ProductionHours"].ToString();

                    ddlAttendanceStatus.SelectedValue =
                        rdr["Status"].ToString();
                }

                rdr.Close();

                ScriptManager.RegisterStartupScript(
                    this,
                    GetType(),
                    "openModal",
                    @"setTimeout(function(){
                var modal = new bootstrap.Modal(
                    document.getElementById('edit_attendance')
                );
                modal.show();
            },100);",
                    true);
            }
        }



        public void LoadAttendanceCounts()
        {
            string q = "exec sp_attendance_admin_counts";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            if (rdr.Read())
            {
                Label7.Text =
                    rdr["PresentCount"].ToString();

                Label9.Text =
                    rdr["AbsentCount"].ToString();

                Label8.Text =
                    rdr["LateLoginCount"].ToString();

                Label10.Text = rdr["TotalRecords"].ToString();
            }

            rdr.Close();
        }
        public void loaddepartments()
        {
            
            string q = "exec sp_leaves_loaddept_mg";

            SqlCommand cmd = new SqlCommand(q, conn);

            SqlDataReader rdr = cmd.ExecuteReader();

            dropdown_department.Items.Clear();
            dropdown_department.Items.Insert(
    0,
    new ListItem("All Departments", "")
);

            while (rdr.Read())
            {
                dropdown_department.Items.Add(
                    new ListItem(
                        rdr["Name"].ToString(),
                        rdr["DepartmentId"].ToString()
                    )
                );
            }

            rdr.Close();
        }

    }
}
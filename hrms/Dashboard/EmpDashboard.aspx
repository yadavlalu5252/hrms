<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage/Employee.Master" AutoEventWireup="true" CodeBehind="EmpDashboard.aspx.cs" Inherits="hrms.Dashboard.EmpDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>



<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <div class="content">

				<!-- Breadcrumb -->
				<div class="d-md-flex d-block align-items-center justify-content-between page-breadcrumb mb-3">
					<div class="my-auto mb-2">
						<h2 class="mb-1">Employee Dashboard</h2>
						<nav>
							<ol class="breadcrumb mb-0">
								<li class="breadcrumb-item">
									<a href="index.html"><i class="ti ti-smart-home"></i></a>
								</li>
								<li class="breadcrumb-item">
									Dashboard
								</li>
								<li class="breadcrumb-item active" aria-current="page">Employee Dashboard</li>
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
						<div class="input-icon w-120 position-relative mb-2">
							<span class="input-icon-addon">
								<i class="ti ti-calendar text-gray-9"></i>
							</span>
							<input type="text" class="form-control datetimepicker" value="15 Apr 2025">
						</div>
						<div class="ms-2 head-icons">
							<a href="javascript:void(0);" class="" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-original-title="Collapse" id="collapse-header">
								<i class="ti ti-chevrons-up"></i>
							</a>
						</div>
					</div>
				</div>
				<!-- /Breadcrumb -->

				<div class="alert bg-secondary-transparent alert-dismissible fade show mb-4">
					Your Leave Request on“24th April 2024”has been Approved!!!
					<button type="button" class="btn-close fs-14" data-bs-dismiss="alert" aria-label="Close"><i class="ti ti-x"></i></button>
				</div>
				<div class="row">
					<div class="col-xl-4 d-flex">
						<div class="card position-relative flex-fill">
							<div class="card-header bg-dark">
								<div class="d-flex align-items-center">
									<span class="avatar avatar-lg avatar-rounded border border-white border-2 flex-shrink-0 me-2">
										<img src="assets/img/users/user-01.jpg" alt="Img">
									</span>
									<div>
										<h5 class="text-white mb-1">Stephan Peralt</h5>
										<div class="d-flex align-items-center">
										<p class="text-white fs-12 mb-0">Senior Product Designer</p>
										<span class="mx-1"><i class="ti ti-point-filled text-primary"></i></span>
										<p class="fs-12">UI/UX Design</p>
									</div>
									</div>
								</div>
								<a href="#" class="btn btn-icon btn-sm text-white rounded-circle edit-top"><i class="ti ti-edit"></i></a>
							</div>
							<div class="card-body">
								<div class="mb-3">
									<span class="d-block mb-1 fs-13">Phone Number</span>
									<p class="text-gray-9">+1 324 3453 545</p>
								</div>
								<div class="mb-3">
									<span class="d-block mb-1 fs-13">Email Address</span>
									<p class="text-gray-9">Steperde124@example.com</p>
								</div>
								<div class="mb-3">
									<span class="d-block mb-1 fs-13">Report Office</span>
									<p class="text-gray-9">Doglas Martini</p>
								</div>
								<div>
									<span class="d-block mb-1 fs-13">Joined on</span>
									<p class="text-gray-9">15  Jan 2024</p>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-5 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>Leave Details</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											<i class="ti ti-calendar me-1"></i>2024
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2024</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2023</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2022</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="row align-items-center">
									<div class="col-md-6">
										<div class="mb-3">
											<div class="mb-3">
												<p class="d-flex align-items-center"><i class="ti ti-circle-filled fs-8 text-dark me-1"></i>
													<span class="text-gray-9 fw-semibold me-1">1254</span>
													on time
												</p>
											</div>
											<div class="mb-3">
												<p class="d-flex align-items-center"><i class="ti ti-circle-filled fs-8 text-success me-1"></i>
													<span class="text-gray-9 fw-semibold me-1">32</span>
													Late Attendance
												</p>
											</div>
											<div class="mb-3">
												<p class="d-flex align-items-center"><i class="ti ti-circle-filled fs-8 text-primary me-1"></i>
													<span class="text-gray-9 fw-semibold me-1">658</span>
													Work From Home
												</p>
											</div>
											<div class="mb-3">
												<p class="d-flex align-items-center"><i class="ti ti-circle-filled fs-8 text-danger me-1"></i>
													<span class="text-gray-9 fw-semibold me-1">14</span>
													Absent
												</p>
											</div>
											<div>
												<p class="d-flex align-items-center"><i class="ti ti-circle-filled fs-8 text-warning me-1"></i>
													<span class="text-gray-9 fw-semibold me-1">68</span>
													Sick Leave
												</p>
											</div>
										</div>
									</div>
									<div class="col-md-6">
										<div class="mb-3 d-flex justify-content-md-end">
											<div id="leaves_chart" style="min-height: 258px;"><div id="apexcharts7wc5h578" class="apexcharts-canvas apexcharts7wc5h578 apexcharts-theme-" style="width: 300px; height: 258px;"><svg id="SvgjsSvg1239" width="300" height="258" xmlns="http://www.w3.org/2000/svg" version="1.1" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:svgjs="http://svgjs.dev" class="apexcharts-svg" xmlns:data="ApexChartsNS" transform="translate(0, 0)"><foreignObject x="0" y="0" width="300" height="258"><div class="apexcharts-legend" xmlns="http://www.w3.org/1999/xhtml"></div><style type="text/css">
      .apexcharts-flip-y {
        transform: scaleY(-1) translateY(-100%);
        transform-origin: top;
        transform-box: fill-box;
      }
      .apexcharts-flip-x {
        transform: scaleX(-1);
        transform-origin: center;
        transform-box: fill-box;
      }
      .apexcharts-legend {
        display: flex;
        overflow: auto;
        padding: 0 10px;
      }
      .apexcharts-legend.apx-legend-position-bottom, .apexcharts-legend.apx-legend-position-top {
        flex-wrap: wrap
      }
      .apexcharts-legend.apx-legend-position-right, .apexcharts-legend.apx-legend-position-left {
        flex-direction: column;
        bottom: 0;
      }
      .apexcharts-legend.apx-legend-position-bottom.apexcharts-align-left, .apexcharts-legend.apx-legend-position-top.apexcharts-align-left, .apexcharts-legend.apx-legend-position-right, .apexcharts-legend.apx-legend-position-left {
        justify-content: flex-start;
      }
      .apexcharts-legend.apx-legend-position-bottom.apexcharts-align-center, .apexcharts-legend.apx-legend-position-top.apexcharts-align-center {
        justify-content: center;
      }
      .apexcharts-legend.apx-legend-position-bottom.apexcharts-align-right, .apexcharts-legend.apx-legend-position-top.apexcharts-align-right {
        justify-content: flex-end;
      }
      .apexcharts-legend-series {
        cursor: pointer;
        line-height: normal;
        display: flex;
        align-items: center;
      }
      .apexcharts-legend-text {
        position: relative;
        font-size: 14px;
      }
      .apexcharts-legend-text *, .apexcharts-legend-marker * {
        pointer-events: none;
      }
      .apexcharts-legend-marker {
        position: relative;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        margin-right: 1px;
      }

      .apexcharts-legend-series.apexcharts-no-click {
        cursor: auto;
      }
      .apexcharts-legend .apexcharts-hidden-zero-series, .apexcharts-legend .apexcharts-hidden-null-series {
        display: none !important;
      }
      .apexcharts-inactive-legend {
        opacity: 0.45;
      }</style></foreignObject><g id="SvgjsG1241" class="apexcharts-inner apexcharts-graphical" transform="translate(22.5, 0)"><defs id="SvgjsDefs1240"><clipPath id="gridRectMask7wc5h578"><rect id="SvgjsRect1242" width="255" height="255" x="0" y="0" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fff"></rect></clipPath><clipPath id="gridRectBarMask7wc5h578"><rect id="SvgjsRect1243" width="261" height="261" x="-3" y="-3" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fff"></rect></clipPath><clipPath id="gridRectMarkerMask7wc5h578"><rect id="SvgjsRect1244" width="255" height="255" x="0" y="0" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fff"></rect></clipPath><clipPath id="forecastMask7wc5h578"></clipPath><clipPath id="nonForecastMask7wc5h578"></clipPath></defs><g id="SvgjsG1247" class="apexcharts-pie"><g id="SvgjsG1248" transform="translate(0, 0) scale(1)"><circle id="SvgjsCircle1249" r="76.95365853658537" cx="127.5" cy="127.5" fill="transparent"></circle><g id="SvgjsG1250" class="apexcharts-slices"><g id="SvgjsG1251" class="apexcharts-series apexcharts-pie-series" seriesName="series-1" rel="1" data:realIndex="0"><path id="SvgjsPath1252" d="M 127.50000000000001 9.109756097560961 A 118.39024390243904 118.39024390243904 0 0 1 223.2797192852682 57.91196061883744 L 189.75681753542432 82.26777440224434 A 76.95365853658537 76.95365853658537 0 0 0 127.5 50.546341463414635 L 127.50000000000001 9.109756097560961 z " fill="rgba(242,101,34,1)" fill-opacity="1" stroke-opacity="1" stroke-linecap="butt" stroke-width="2" stroke-dasharray="0" class="apexcharts-pie-area apexcharts-donut-slice-0" index="0" j="0" data:angle="54" data:startAngle="0" data:strokeWidth="2" data:value="15" data:pathOrig="M 127.50000000000001 9.109756097560961 A 118.39024390243904 118.39024390243904 0 0 1 223.2797192852682 57.91196061883744 L 189.75681753542432 82.26777440224434 A 76.95365853658537 76.95365853658537 0 0 0 127.5 50.546341463414635 L 127.50000000000001 9.109756097560961 z " stroke="#ffffff"></path></g><g id="SvgjsG1253" class="apexcharts-series apexcharts-pie-series" seriesName="series-2" rel="2" data:realIndex="1"><path id="SvgjsPath1254" d="M 223.2797192852682 57.91196061883744 A 118.39024390243904 118.39024390243904 0 0 1 245.89024390243904 127.5 L 204.45365853658535 127.5 A 76.95365853658537 76.95365853658537 0 0 0 189.75681753542432 82.26777440224434 L 223.2797192852682 57.91196061883744 z " fill="rgba(255,193,7,1)" fill-opacity="1" stroke-opacity="1" stroke-linecap="butt" stroke-width="2" stroke-dasharray="0" class="apexcharts-pie-area apexcharts-donut-slice-1" index="0" j="1" data:angle="36" data:startAngle="54" data:strokeWidth="2" data:value="10" data:pathOrig="M 223.2797192852682 57.91196061883744 A 118.39024390243904 118.39024390243904 0 0 1 245.89024390243904 127.5 L 204.45365853658535 127.5 A 76.95365853658537 76.95365853658537 0 0 0 189.75681753542432 82.26777440224434 L 223.2797192852682 57.91196061883744 z " stroke="#ffffff"></path></g><g id="SvgjsG1255" class="apexcharts-series apexcharts-pie-series" seriesName="series-3" rel="3" data:realIndex="2"><path id="SvgjsPath1256" d="M 245.89024390243904 127.5 A 118.39024390243904 118.39024390243904 0 0 1 240.09581292918722 164.08459733404865 L 200.68727840397167 151.2799882671316 A 76.95365853658537 76.95365853658537 0 0 0 204.45365853658535 127.5 L 245.89024390243904 127.5 z " fill="rgba(231,13,13,1)" fill-opacity="1" stroke-opacity="1" stroke-linecap="butt" stroke-width="2" stroke-dasharray="0" class="apexcharts-pie-area apexcharts-donut-slice-2" index="0" j="2" data:angle="18" data:startAngle="90" data:strokeWidth="2" data:value="5" data:pathOrig="M 245.89024390243904 127.5 A 118.39024390243904 118.39024390243904 0 0 1 240.09581292918722 164.08459733404865 L 200.68727840397167 151.2799882671316 A 76.95365853658537 76.95365853658537 0 0 0 204.45365853658535 127.5 L 245.89024390243904 127.5 z " stroke="#ffffff"></path></g><g id="SvgjsG1257" class="apexcharts-series apexcharts-pie-series" seriesName="series-4" rel="4" data:realIndex="3"><path id="SvgjsPath1258" d="M 240.09581292918722 164.08459733404865 A 118.39024390243904 118.39024390243904 0 0 1 197.08803938116256 223.2797192852682 L 172.73222559775564 189.75681753542432 A 76.95365853658537 76.95365853658537 0 0 0 200.68727840397167 151.2799882671316 L 240.09581292918722 164.08459733404865 z " fill="rgba(3,201,90,1)" fill-opacity="1" stroke-opacity="1" stroke-linecap="butt" stroke-width="2" stroke-dasharray="0" class="apexcharts-pie-area apexcharts-donut-slice-3" index="0" j="3" data:angle="36" data:startAngle="108" data:strokeWidth="2" data:value="10" data:pathOrig="M 240.09581292918722 164.08459733404865 A 118.39024390243904 118.39024390243904 0 0 1 197.08803938116256 223.2797192852682 L 172.73222559775564 189.75681753542432 A 76.95365853658537 76.95365853658537 0 0 0 200.68727840397167 151.2799882671316 L 240.09581292918722 164.08459733404865 z " stroke="#ffffff"></path></g><g id="SvgjsG1259" class="apexcharts-series apexcharts-pie-series" seriesName="series-5" rel="5" data:realIndex="4"><path id="SvgjsPath1260" d="M 197.08803938116256 223.2797192852682 A 118.39024390243904 118.39024390243904 0 1 1 127.47933700452151 9.109757900747482 L 127.48656905293899 50.54634263548587 A 76.95365853658537 76.95365853658537 0 1 0 172.73222559775564 189.75681753542432 L 197.08803938116256 223.2797192852682 z " fill="rgba(12,75,94,1)" fill-opacity="1" stroke-opacity="1" stroke-linecap="butt" stroke-width="2" stroke-dasharray="0" class="apexcharts-pie-area apexcharts-donut-slice-4" index="0" j="4" data:angle="216" data:startAngle="144" data:strokeWidth="2" data:value="60" data:pathOrig="M 197.08803938116256 223.2797192852682 A 118.39024390243904 118.39024390243904 0 1 1 127.47933700452151 9.109757900747482 L 127.48656905293899 50.54634263548587 A 76.95365853658537 76.95365853658537 0 1 0 172.73222559775564 189.75681753542432 L 197.08803938116256 223.2797192852682 z " stroke="#ffffff"></path></g></g></g></g><line id="SvgjsLine1261" x1="0" y1="0" x2="255" y2="0" stroke="#b6b6b6" stroke-dasharray="0" stroke-width="1" stroke-linecap="butt" class="apexcharts-ycrosshairs"></line><line id="SvgjsLine1262" x1="0" y1="0" x2="255" y2="0" stroke-dasharray="0" stroke-width="0" stroke-linecap="butt" class="apexcharts-ycrosshairs-hidden"></line></g><g id="SvgjsG1245" class="apexcharts-datalabels-group" transform="translate(0, 0) scale(1)"></g><g id="SvgjsG1246" class="apexcharts-datalabels-group" transform="translate(0, 0) scale(1)"></g></svg><div class="apexcharts-tooltip apexcharts-theme-dark"><div class="apexcharts-tooltip-series-group apexcharts-tooltip-series-group-0" style="order: 1;"><span class="apexcharts-tooltip-marker" style="background-color: rgb(242, 101, 34);"></span><div class="apexcharts-tooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"><div class="apexcharts-tooltip-y-group"><span class="apexcharts-tooltip-text-y-label"></span><span class="apexcharts-tooltip-text-y-value"></span></div><div class="apexcharts-tooltip-goals-group"><span class="apexcharts-tooltip-text-goals-label"></span><span class="apexcharts-tooltip-text-goals-value"></span></div><div class="apexcharts-tooltip-z-group"><span class="apexcharts-tooltip-text-z-label"></span><span class="apexcharts-tooltip-text-z-value"></span></div></div></div><div class="apexcharts-tooltip-series-group apexcharts-tooltip-series-group-1" style="order: 2;"><span class="apexcharts-tooltip-marker" style="background-color: rgb(255, 193, 7);"></span><div class="apexcharts-tooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"><div class="apexcharts-tooltip-y-group"><span class="apexcharts-tooltip-text-y-label"></span><span class="apexcharts-tooltip-text-y-value"></span></div><div class="apexcharts-tooltip-goals-group"><span class="apexcharts-tooltip-text-goals-label"></span><span class="apexcharts-tooltip-text-goals-value"></span></div><div class="apexcharts-tooltip-z-group"><span class="apexcharts-tooltip-text-z-label"></span><span class="apexcharts-tooltip-text-z-value"></span></div></div></div><div class="apexcharts-tooltip-series-group apexcharts-tooltip-series-group-2" style="order: 3;"><span class="apexcharts-tooltip-marker" style="background-color: rgb(231, 13, 13);"></span><div class="apexcharts-tooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"><div class="apexcharts-tooltip-y-group"><span class="apexcharts-tooltip-text-y-label"></span><span class="apexcharts-tooltip-text-y-value"></span></div><div class="apexcharts-tooltip-goals-group"><span class="apexcharts-tooltip-text-goals-label"></span><span class="apexcharts-tooltip-text-goals-value"></span></div><div class="apexcharts-tooltip-z-group"><span class="apexcharts-tooltip-text-z-label"></span><span class="apexcharts-tooltip-text-z-value"></span></div></div></div><div class="apexcharts-tooltip-series-group apexcharts-tooltip-series-group-3" style="order: 4;"><span class="apexcharts-tooltip-marker" style="background-color: rgb(3, 201, 90);"></span><div class="apexcharts-tooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"><div class="apexcharts-tooltip-y-group"><span class="apexcharts-tooltip-text-y-label"></span><span class="apexcharts-tooltip-text-y-value"></span></div><div class="apexcharts-tooltip-goals-group"><span class="apexcharts-tooltip-text-goals-label"></span><span class="apexcharts-tooltip-text-goals-value"></span></div><div class="apexcharts-tooltip-z-group"><span class="apexcharts-tooltip-text-z-label"></span><span class="apexcharts-tooltip-text-z-value"></span></div></div></div><div class="apexcharts-tooltip-series-group apexcharts-tooltip-series-group-4" style="order: 5;"><span class="apexcharts-tooltip-marker" style="background-color: rgb(12, 75, 94);"></span><div class="apexcharts-tooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"><div class="apexcharts-tooltip-y-group"><span class="apexcharts-tooltip-text-y-label"></span><span class="apexcharts-tooltip-text-y-value"></span></div><div class="apexcharts-tooltip-goals-group"><span class="apexcharts-tooltip-text-goals-label"></span><span class="apexcharts-tooltip-text-goals-value"></span></div><div class="apexcharts-tooltip-z-group"><span class="apexcharts-tooltip-text-z-label"></span><span class="apexcharts-tooltip-text-z-value"></span></div></div></div></div></div></div>
										</div>
									</div>
									<div class="col-md-12">
										<div class="form-check mt-2">
											<input class="form-check-input" type="checkbox" id="todo1">
											<label class="form-check-label" for="todo1">Better than  <span class="text-gray-9">85%</span> of Employees</label>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-3 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>Leave Details</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											<i class="ti ti-calendar me-1"></i>2024
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2024</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2023</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2022</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="row align-items-center">
									<div class="col-sm-6">
										<div class="mb-4">
											<span class="d-block mb-1">Total Leaves</span>
											<h4>16</h4>
										</div>
									</div>
									<div class="col-sm-6">
										<div class="mb-4">
											<span class="d-block mb-1">Taken</span>
											<h4>10</h4>
										</div>
									</div>
									<div class="col-sm-6">
										<div class="mb-4">
											<span class="d-block mb-1">Absent</span>
											<h4>2</h4>
										</div>
									</div>
									<div class="col-sm-6">
										<div class="mb-4">
											<span class="d-block mb-1">Request</span>
											<h4>0</h4>
										</div>
									</div>
									<div class="col-sm-6">
										<div class="mb-4">
											<span class="d-block mb-1">Worked Days</span>
											<h4>240</h4>
										</div>
									</div>
									<div class="col-sm-6">
										<div class="mb-4">
											<span class="d-block mb-1">Loss of Pay</span>
											<h4>2</h4>
										</div>
									</div>
									<div class="col-sm-12">
										<div>
											<a href="#" class="btn btn-dark w-100" data-bs-toggle="modal" data-bs-target="#add_leaves">Apply New Leave</a>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="row">
					<div class="col-xl-4 d-flex">
						<div class="card flex-fill border-primary attendance-bg">
							<div class="card-body">
								<div class="mb-4 text-center">
									<h6 class="fw-medium text-gray-5 mb-1">Attendance</h6>
									<h4>08:35 AM, 11 Mar 2025</h4>
								</div>
								<div class="attendance-circle-progress attendance-progress mx-auto mb-3" data-value="65">
									<span class="progress-left">
										<span class="progress-bar border-success" style="transform: rotate(54deg);"></span>
									</span>
									<span class="progress-right">
										<span class="progress-bar border-success" style="transform: rotate(180deg);"></span>
									</span>
									<div class="total-work-hours text-center w-100">
										<span class="fs-13 d-block mb-1">Total Hours</span>
										<h6>5:45:32</h6>
									</div>
								</div>
								<div class="text-center">
									<div class="badge badge-dark badge-md mb-3">Production :  3.45 hrs</div>
									<h6 class="fw-medium d-flex align-items-center justify-content-center mb-4">
										<i class="ti ti-fingerprint text-primary me-1"></i>
										Punch In at  10.00 AM
									</h6>
									<a href="#" class="btn btn-primary w-100">Punch Out</a>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-8 d-flex">
						<div class="row flex-fill">
							<div class="col-xl-3 col-md-6">
								<div class="card">
									<div class="card-body">
										<div class="border-bottom mb-3 pb-2">
											<span class="avatar avatar-sm bg-primary mb-2"><i class="ti ti-clock-stop"></i></span>
											<h2 class="mb-2">8.36 / <span class="fs-20 text-gray-5"> 9</span></h2>
											<p class="fw-medium text-truncate">Total Hours Today</p>
										</div>
										<div>
											<p class="d-flex align-items-center fs-13">
												<span class="avatar avatar-xs rounded-circle bg-success flex-shrink-0 me-2">
													<i class="ti ti-arrow-up fs-12"></i>
												</span>
												<span>5% This Week</span>
											</p>
										</div>
									</div>
								</div>
							</div>
							<div class="col-xl-3 col-md-6">
								<div class="card">
									<div class="card-body">
										<div class="border-bottom mb-3 pb-2">
											<span class="avatar avatar-sm bg-dark mb-2"><i class="ti ti-clock-up"></i></span>
											<h2 class="mb-2">10 / <span class="fs-20 text-gray-5"> 40</span></h2>
											<p class="fw-medium text-truncate">Total Hours Week</p>
										</div>
										<div>
											<p class="d-flex align-items-center fs-13">
												<span class="avatar avatar-xs rounded-circle bg-success flex-shrink-0 me-2">
													<i class="ti ti-arrow-up fs-12"></i>
												</span>
												<span>7% Last Week</span>
											</p>
										</div>
									</div>
								</div>
							</div>
							<div class="col-xl-3 col-md-6">
								<div class="card">
									<div class="card-body">
										<div class="border-bottom mb-3 pb-2">
											<span class="avatar avatar-sm bg-info mb-2"><i class="ti ti-calendar-up"></i></span>
											<h2 class="mb-2">75 / <span class="fs-20 text-gray-5"> 98</span></h2>
											<p class="fw-medium text-truncate">Total Hours Month</p>
										</div>
										<div>
											<p class="d-flex align-items-center fs-13 text-truncate">
												<span class="avatar avatar-xs rounded-circle bg-danger flex-shrink-0 me-2">
													<i class="ti ti-arrow-down fs-12"></i>
												</span>
												<span>8% Last Month</span>
											</p>
										</div>
									</div>
								</div>
							</div>
							<div class="col-xl-3 col-md-6">
								<div class="card">
									<div class="card-body">
										<div class="border-bottom mb-3 pb-2">
											<span class="avatar avatar-sm bg-pink mb-2"><i class="ti ti-calendar-star"></i></span>
											<h2 class="mb-2">16 / <span class="fs-20 text-gray-5"> 28</span></h2>
											<p class="fw-medium text-truncate">Overtime this Month</p>
										</div>
										<div>
											<p class="d-flex align-items-center fs-13 text-truncate">
												<span class="avatar avatar-xs rounded-circle bg-danger flex-shrink-0 me-2">
													<i class="ti ti-arrow-down fs-12"></i>
												</span>
												<span>6% Last Month</span>
											</p>
										</div>
									</div>
								</div>
							</div>
							<div class="col-md-12">
								<div class="card">
									<div class="card-body">
										<div class="row">
											<div class="col-xl-3">
												<div class="mb-4">
													<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-dark-transparent me-1"></i>Total Working hours</p>
													<h3>12h 36m</h3>
												</div>
											</div>
											<div class="col-xl-3">
												<div class="mb-4">
													<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-success me-1"></i>Productive Hours</p>
													<h3>08h 36m</h3>
												</div>
											</div>
											<div class="col-xl-3">
												<div class="mb-4">
													<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-warning me-1"></i>Break hours</p>
													<h3>22m 15s</h3>
												</div>
											</div>
											<div class="col-xl-3">
												<div class="mb-4">
													<p class="d-flex align-items-center mb-1"><i class="ti ti-point-filled text-info me-1"></i>Overtime</p>
													<h3>02h 15m</h3>
												</div>
											</div>
										</div>
										<div class="row">
											<div class="col-md-12">
												<div class="progress bg-transparent-dark mb-3" style="height: 24px;">
													<div class="progress-bar bg-white rounded" role="progressbar" style="width: 18%;"></div>
													<div class="progress-bar bg-success rounded me-2" role="progressbar" style="width: 18%;"></div>
													<div class="progress-bar bg-warning rounded me-2" role="progressbar" style="width: 5%;"></div>
													<div class="progress-bar bg-success rounded me-2" role="progressbar" style="width: 28%;"></div>
													<div class="progress-bar bg-warning rounded me-2" role="progressbar" style="width: 17%;"></div>
													<div class="progress-bar bg-success rounded me-2" role="progressbar" style="width: 22%;"></div>
													<div class="progress-bar bg-warning rounded me-2" role="progressbar" style="width: 5%;"></div>
													<div class="progress-bar bg-info rounded me-2" role="progressbar" style="width: 3%;"></div>
													<div class="progress-bar bg-info rounded" role="progressbar" style="width: 2%;"></div>
													<div class="progress-bar bg-white rounded" role="progressbar" style="width: 18%;"></div>
												</div>
												
											</div>
											<div class="co-md-12">
												<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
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
				</div>
				<div class="row">
					<div class="col-xl-6 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>Projects</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border-0 dropdown-toggle border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											Ongoing Projects
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">All Projects</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">Ongoing Projects</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="row">
									<div class="col-md-6">
										<div class="card mb-4 shadow-none mb-md-0">
											<div class="card-body">
												<div class="d-flex align-items-center justify-content-between mb-3">
													<h6>Office Management</h6>
													<div class="dropdown">
														<a href="javascript:void(0);" class="d-inline-flex align-items-center" data-bs-toggle="dropdown">
															<i class="ti ti-dots-vertical"></i>
														</a>
														<ul class="dropdown-menu dropdown-menu-end p-3">
															<li>
																<a href="javascript:void(0);" class="dropdown-item rounded-1" data-bs-toggle="modal" data-bs-target="#edit_task"><i class="ti ti-edit me-2"></i>Edit</a>
															</li>
															<li>
																<a href="javascript:void(0);" class="dropdown-item rounded-1" data-bs-toggle="modal" data-bs-target="#delete_modal"><i class="ti ti-trash me-2"></i>Delete</a>
															</li>
														</ul>
													</div>
												</div>
												<div>
													<div class="d-flex align-items-center mb-3">
														<a href="javascript:void(0);" class="avatar">
															<img src="assets/img/users/user-32.jpg" class="img-fluid rounded-circle" alt="img">
														</a>
														<div class="ms-2">
															<h6 class="fw-normal"><a href="javascript:void(0);">Anthony Lewis</a></h6>
															<span class="fs-13 d-block">Project Leader</span>
														</div>
													</div>
													<div class="d-flex align-items-center mb-3">
														<a href="javascript:void(0);" class="avatar bg-soft-primary rounded-circle">
															<i class="ti ti-calendar text-primary fs-16"></i>
														</a>
														<div class="ms-2">
															<h6 class="fw-normal">14 Jan 2024</h6>
															<span class="fs-13 d-block">Deadline</span>
														</div>
													</div>
													<div class="d-flex align-items-center justify-content-between bg-transparent-light border border-dashed rounded p-2 mb-3">
														<div class="d-flex align-items-center">
															<span class="avatar avatar-sm bg-success-transparent rounded-circle me-1"><i class="ti ti-checklist fs-16"></i></span>
															<p>Tasks : <span class="text-gray-9">6 </span> /10</p>
														</div>
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-06.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-07.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-08.jpg" alt="img">
															</span>
															<a class="avatar bg-primary avatar-rounded text-fixed-white fs-12 fw-medium" href="javascript:void(0);">
																+2
															</a>
														</div>
													</div>
													<div class="bg-soft-secondary p-2 rounded d-flex align-items-center justify-content-between">
														<p class="text-secondary mb-0 text-truncate">Time Spent</p>
														<h5 class="text-secondary text-truncate">65/120 <span class="fs-14 fw-normal">Hrs</span></h5>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="col-md-6">
										<div class="card shadow-none mb-0">
											<div class="card-body">
												<div class="d-flex align-items-center justify-content-between mb-3">
													<h6>Office Management</h6>
													<div class="dropdown">
														<a href="javascript:void(0);" class="d-inline-flex align-items-center" data-bs-toggle="dropdown">
															<i class="ti ti-dots-vertical"></i>
														</a>
														<ul class="dropdown-menu dropdown-menu-end p-3">
															<li>
																<a href="javascript:void(0);" class="dropdown-item rounded-1" data-bs-toggle="modal" data-bs-target="#edit_task"><i class="ti ti-edit me-2"></i>Edit</a>
															</li>
															<li>
																<a href="javascript:void(0);" class="dropdown-item rounded-1" data-bs-toggle="modal" data-bs-target="#delete_modal"><i class="ti ti-trash me-2"></i>Delete</a>
															</li>
														</ul>
													</div>
												</div>
												<div>
													<div class="d-flex align-items-center mb-3">
														<a href="javascript:void(0);" class="avatar">
															<img src="assets/img/users/user-33.jpg" class="img-fluid rounded-circle" alt="img">
														</a>
														<div class="ms-2">
															<h6 class="fw-normal"><a href="javascript:void(0);">Anthony Lewis</a></h6>
															<span class="fs-13 d-block">Project Leader</span>
														</div>
													</div>
													<div class="d-flex align-items-center mb-3">
														<a href="javascript:void(0);" class="avatar bg-soft-primary rounded-circle">
															<i class="ti ti-calendar text-primary fs-16"></i>
														</a>
														<div class="ms-2">
															<h6 class="fw-normal">14 Jan 2024</h6>
															<span class="fs-13 d-block">Deadline</span>
														</div>
													</div>
													<div class="d-flex align-items-center justify-content-between bg-transparent-light border border-dashed rounded p-2 mb-3">
														<div class="d-flex align-items-center">
															<span class="avatar avatar-sm bg-success-transparent rounded-circle me-1"><i class="ti ti-checklist fs-16"></i></span>
															<p>Tasks : <span class="text-gray-9">6 </span> /10</p>
														</div>
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-06.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-07.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-08.jpg" alt="img">
															</span>
															<a class="avatar bg-primary avatar-rounded text-fixed-white fs-12 fw-medium" href="javascript:void(0);">
																+2
															</a>
														</div>
													</div>
													<div class="bg-soft-secondary p-2 rounded d-flex align-items-center justify-content-between">
														<p class="text-secondary mb-0 text-truncate">Time Spent</p>
														<h5 class="text-secondary text-truncate">65/120 <span class="fs-14 fw-normal">Hrs</span></h5>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-6 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>Tasks</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border-0 dropdown-toggle border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											All Projects
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">All Projects</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">Ongoing Projects</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="list-group list-group-flush">
									<div class="list-group-item border rounded mb-3 p-2">
										<div class="row align-items-center row-gap-3">
											<div class="col-md-8">
												<div class="todo-inbox-check d-flex align-items-center">
													<span><i class="ti ti-grid-dots me-2"></i></span>
													<div class="form-check">
														<input class="form-check-input" type="checkbox">
													</div>
													<span class="me-2 d-flex align-items-center rating-select"><i class="ti ti-star-filled filled"></i></span>
													<div class="strike-info">
														<h4 class="fs-14 text-truncate">Patient appointment booking</h4>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-3">
													<span class="badge bg-soft-pink d-inline-flex align-items-center me-2"><i class="fas fa-circle fs-6 me-1"></i>Onhold</span>
													<div class="d-flex align-items-center">
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-13.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-14.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-15.jpg" alt="img">
															</span>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="list-group-item border rounded mb-3 p-2">
										<div class="row align-items-center row-gap-3">
											<div class="col-md-8">
												<div class="todo-inbox-check d-flex align-items-center">
													<span><i class="ti ti-grid-dots me-2"></i></span>
													<div class="form-check">
														<input class="form-check-input" type="checkbox">
													</div>
													<span class="me-2 rating-select d-flex align-items-center"><i class="ti ti-star"></i></span>
													<div class="strike-info">
														<h4 class="fs-14 text-truncate">Appointment booking with payment</h4>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-3">
													<span class="badge bg-transparent-purple d-flex align-items-center me-2"><i class="fas fa-circle fs-6 me-1"></i>Inprogress</span>
													<div class="d-flex align-items-center">
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-20.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-21.jpg" alt="img">
															</span>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="list-group-item border rounded mb-3 p-2">
										<div class="row align-items-center row-gap-3">
											<div class="col-md-8">
												<div class="todo-inbox-check d-flex align-items-center">
													<span><i class="ti ti-grid-dots me-2"></i></span>
													<div class="form-check">
														<input class="form-check-input" type="checkbox">
													</div>
													<span class="me-2 rating-select d-flex align-items-center"><i class="ti ti-star"></i></span>
													<div class="strike-info">
														<h4 class="fs-14 text-truncate">Patient and Doctor video conferencing</h4>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-3">
													<span class="badge badge-soft-success align-items-center me-2"><i class="fas fa-circle fs-6 me-1"></i>Completed</span>
													<div class="d-flex align-items-center">
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-28.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-29.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-24.jpg" alt="img">
															</span>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="list-group-item border rounded mb-3 p-2">
										<div class="row align-items-center row-gap-3">
											<div class="col-md-8">
												<div class="todo-inbox-check d-flex align-items-center todo-strike-content">
													<span><i class="ti ti-grid-dots me-2"></i></span>
													<div class="form-check">
														<input class="form-check-input" type="checkbox" checked="">
													</div>
													<span class="me-2 rating-select d-flex align-items-center"><i class="ti ti-star"></i></span>
													<div class="strike-info">
														<h4 class="fs-14 text-truncate">Private chat module</h4>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-3">
													<span class="badge badge-secondary-transparent d-flex align-items-center me-2"><i class="fas fa-circle fs-6 me-1"></i>Pending</span>
													<div class="d-flex align-items-center">
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-23.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-24.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-25.jpg" alt="img">
															</span>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
									<div class="list-group-item border rounded p-2">
										<div class="row align-items-center row-gap-3">
											<div class="col-md-8">
												<div class="todo-inbox-check d-flex align-items-center">
													<span><i class="ti ti-grid-dots me-2"></i></span>
													<div class="form-check">
														<input class="form-check-input" type="checkbox">
													</div>
													<span class="me-2 rating-select d-flex align-items-center"><i class="ti ti-star"></i></span>
													<div class="strike-info">
														<h4 class="fs-14 text-truncate">Go-Live and Post-Implementation Support</h4>
													</div>
												</div>
											</div>
											<div class="col-md-4">
												<div class="d-flex align-items-center justify-content-md-end flex-wrap row-gap-3">
													<span class="badge bg-transparent-purple d-flex align-items-center me-2"><i class="fas fa-circle fs-6 me-1"></i>Inprogress</span>
													<div class="d-flex align-items-center">
														<div class="avatar-list-stacked avatar-group-sm">
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-28.jpg" alt="img">
															</span>
															<span class="avatar avatar-rounded">
																<img class="border border-white" src="assets/img/profiles/avatar-29.jpg" alt="img">
															</span>
														</div>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="row">
					<div class="col-xl-5 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>Performance</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											<i class="ti ti-calendar me-1"></i>2024
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2024</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2023</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2022</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div>
									<div class="bg-light d-flex align-items-center rounded p-2">
										<h3 class="me-2">98%</h3>
										<span class="badge badge-outline-success bg-success-transparent rounded-pill me-1">12%</span>
										<span>vs last years</span>
									</div>
									<div id="performance_chart2" style="min-height: 288px;"><div id="apexcharts8vck5cd7" class="apexcharts-canvas apexcharts8vck5cd7 apexcharts-theme-" style="width: 696px; height: 273px;"><svg id="SvgjsSvg1123" width="696" height="273" xmlns="http://www.w3.org/2000/svg" version="1.1" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:svgjs="http://svgjs.dev" class="apexcharts-svg" xmlns:data="ApexChartsNS" transform="translate(0, 0)"><foreignObject x="0" y="0" width="696" height="273"><div class="apexcharts-legend" xmlns="http://www.w3.org/1999/xhtml" style="max-height: 136.5px;"></div><style type="text/css">
      .apexcharts-flip-y {
        transform: scaleY(-1) translateY(-100%);
        transform-origin: top;
        transform-box: fill-box;
      }
      .apexcharts-flip-x {
        transform: scaleX(-1);
        transform-origin: center;
        transform-box: fill-box;
      }
      .apexcharts-legend {
        display: flex;
        overflow: auto;
        padding: 0 10px;
      }
      .apexcharts-legend.apx-legend-position-bottom, .apexcharts-legend.apx-legend-position-top {
        flex-wrap: wrap
      }
      .apexcharts-legend.apx-legend-position-right, .apexcharts-legend.apx-legend-position-left {
        flex-direction: column;
        bottom: 0;
      }
      .apexcharts-legend.apx-legend-position-bottom.apexcharts-align-left, .apexcharts-legend.apx-legend-position-top.apexcharts-align-left, .apexcharts-legend.apx-legend-position-right, .apexcharts-legend.apx-legend-position-left {
        justify-content: flex-start;
      }
      .apexcharts-legend.apx-legend-position-bottom.apexcharts-align-center, .apexcharts-legend.apx-legend-position-top.apexcharts-align-center {
        justify-content: center;
      }
      .apexcharts-legend.apx-legend-position-bottom.apexcharts-align-right, .apexcharts-legend.apx-legend-position-top.apexcharts-align-right {
        justify-content: flex-end;
      }
      .apexcharts-legend-series {
        cursor: pointer;
        line-height: normal;
        display: flex;
        align-items: center;
      }
      .apexcharts-legend-text {
        position: relative;
        font-size: 14px;
      }
      .apexcharts-legend-text *, .apexcharts-legend-marker * {
        pointer-events: none;
      }
      .apexcharts-legend-marker {
        position: relative;
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        margin-right: 1px;
      }

      .apexcharts-legend-series.apexcharts-no-click {
        cursor: auto;
      }
      .apexcharts-legend .apexcharts-hidden-zero-series, .apexcharts-legend .apexcharts-hidden-null-series {
        display: none !important;
      }
      .apexcharts-inactive-legend {
        opacity: 0.45;
      }</style></foreignObject><text id="SvgjsText1126" font-family="Helvetica, Arial, sans-serif" x="10" y="16.5" text-anchor="start" dominant-baseline="auto" font-size="14px" font-weight="900" fill="#373d3f" class="apexcharts-title-text" style="font-family: Helvetica, Arial, sans-serif; opacity: 1;"></text><rect id="SvgjsRect1129" width="0" height="0" x="0" y="0" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fefefe"></rect><g id="SvgjsG1134" class="apexcharts-datalabels-group" transform="translate(0, 0) scale(1)"></g><g id="SvgjsG1135" class="apexcharts-datalabels-group" transform="translate(0, 0) scale(1)"></g><g id="SvgjsG1191" class="apexcharts-yaxis" rel="0" transform="translate(17.2353515625, 0)"><g id="SvgjsG1192" class="apexcharts-yaxis-texts-g"><text id="SvgjsText1194" font-family="Helvetica, Arial, sans-serif" x="20" y="38.666666666666664" text-anchor="end" dominant-baseline="auto" font-size="11px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-yaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1195">60K</tspan><title>60K</title></text><text id="SvgjsText1197" font-family="Helvetica, Arial, sans-serif" x="20" y="78.73626666666667" text-anchor="end" dominant-baseline="auto" font-size="11px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-yaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1198">50K</tspan><title>50K</title></text><text id="SvgjsText1200" font-family="Helvetica, Arial, sans-serif" x="20" y="118.80586666666667" text-anchor="end" dominant-baseline="auto" font-size="11px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-yaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1201">40K</tspan><title>40K</title></text><text id="SvgjsText1203" font-family="Helvetica, Arial, sans-serif" x="20" y="158.87546666666668" text-anchor="end" dominant-baseline="auto" font-size="11px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-yaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1204">30K</tspan><title>30K</title></text><text id="SvgjsText1206" font-family="Helvetica, Arial, sans-serif" x="20" y="198.9450666666667" text-anchor="end" dominant-baseline="auto" font-size="11px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-yaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1207">20K</tspan><title>20K</title></text><text id="SvgjsText1209" font-family="Helvetica, Arial, sans-serif" x="20" y="239.0146666666667" text-anchor="end" dominant-baseline="auto" font-size="11px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-yaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1210">10K</tspan><title>10K</title></text></g></g><g id="SvgjsG1125" class="apexcharts-inner apexcharts-graphical" transform="translate(47.2353515625, 35)"><defs id="SvgjsDefs1124"><clipPath id="gridRectMask8vck5cd7"><rect id="SvgjsRect1131" width="638.7646484375" height="200.348" x="0" y="0" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fff"></rect></clipPath><clipPath id="gridRectBarMask8vck5cd7"><rect id="SvgjsRect1132" width="646.7646484375" height="208.348" x="-4" y="-4" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fff"></rect></clipPath><clipPath id="gridRectMarkerMask8vck5cd7"><rect id="SvgjsRect1133" width="638.7646484375" height="200.348" x="0" y="0" rx="0" ry="0" opacity="1" stroke-width="0" stroke="none" stroke-dasharray="0" fill="#fff"></rect></clipPath><clipPath id="forecastMask8vck5cd7"></clipPath><clipPath id="nonForecastMask8vck5cd7"></clipPath><linearGradient id="SvgjsLinearGradient1140" x1="0" y1="0" x2="0" y2="1"><stop id="SvgjsStop1141" stop-opacity="0.65" stop-color="rgba(3,201,90,0.65)" offset="0"></stop><stop id="SvgjsStop1142" stop-opacity="0.5" stop-color="rgba(129,228,173,0.5)" offset="1"></stop><stop id="SvgjsStop1143" stop-opacity="0.5" stop-color="rgba(129,228,173,0.5)" offset="1"></stop></linearGradient></defs><line id="SvgjsLine1130" x1="0" y1="0" x2="0" y2="200.348" stroke="#b6b6b6" stroke-dasharray="3" stroke-linecap="butt" class="apexcharts-xcrosshairs" x="0" y="0" width="1" height="200.348" fill="#b1b9c4" filter="none" fill-opacity="0.9" stroke-width="1"></line><line id="SvgjsLine1150" x1="0" y1="200.348" x2="0" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><line id="SvgjsLine1151" x1="106.46077473958333" y1="200.348" x2="106.46077473958333" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><line id="SvgjsLine1152" x1="212.92154947916666" y1="200.348" x2="212.92154947916666" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><line id="SvgjsLine1153" x1="319.38232421875" y1="200.348" x2="319.38232421875" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><line id="SvgjsLine1154" x1="425.8430989583333" y1="200.348" x2="425.8430989583333" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><line id="SvgjsLine1155" x1="532.3038736979166" y1="200.348" x2="532.3038736979166" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><line id="SvgjsLine1156" x1="638.7646484375" y1="200.348" x2="638.7646484375" y2="206.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-xaxis-tick"></line><g id="SvgjsG1146" class="apexcharts-grid"><g id="SvgjsG1147" class="apexcharts-gridlines-horizontal"><line id="SvgjsLine1158" x1="0" y1="40.0696" x2="638.7646484375" y2="40.0696" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-gridline"></line><line id="SvgjsLine1159" x1="0" y1="80.1392" x2="638.7646484375" y2="80.1392" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-gridline"></line><line id="SvgjsLine1160" x1="0" y1="120.2088" x2="638.7646484375" y2="120.2088" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-gridline"></line><line id="SvgjsLine1161" x1="0" y1="160.2784" x2="638.7646484375" y2="160.2784" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-gridline"></line></g><g id="SvgjsG1148" class="apexcharts-gridlines-vertical"></g><line id="SvgjsLine1164" x1="0" y1="200.348" x2="638.7646484375" y2="200.348" stroke="transparent" stroke-dasharray="0" stroke-linecap="butt"></line><line id="SvgjsLine1163" x1="0" y1="1" x2="0" y2="200.348" stroke="transparent" stroke-dasharray="0" stroke-linecap="butt"></line></g><g id="SvgjsG1149" class="apexcharts-grid-borders"><line id="SvgjsLine1157" x1="0" y1="0" x2="638.7646484375" y2="0" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-gridline"></line><line id="SvgjsLine1162" x1="0" y1="200.348" x2="638.7646484375" y2="200.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-linecap="butt" class="apexcharts-gridline"></line><line id="SvgjsLine1190" x1="0" y1="200.348" x2="638.7646484375" y2="200.348" stroke="#e0e0e0" stroke-dasharray="0" stroke-width="1" stroke-linecap="butt"></line></g><g id="SvgjsG1136" class="apexcharts-area-series apexcharts-plot-series"><g id="SvgjsG1137" class="apexcharts-series" zIndex="0" seriesName="performance" data:longestSeries="true" rel="1" data:realIndex="0"><path id="SvgjsPath1144" d="M 0 160.27840000000003 L 106.46077473958334 160.27840000000003 L 212.92154947916669 100.174 L 319.38232421875 100.174 L 425.84309895833337 80.13920000000002 L 532.3038736979166 0 L 638.7646484375 0 L 638.7646484375 200.348 L 0 200.348z" fill="url(#SvgjsLinearGradient1140)" fill-opacity="1" stroke-opacity="1" stroke-linecap="butt" stroke-width="0" stroke-dasharray="0" class="apexcharts-area" index="0" clip-path="url(#gridRectMask8vck5cd7)" pathTo="M 0 160.27840000000003 L 106.46077473958334 160.27840000000003 L 212.92154947916669 100.174 L 319.38232421875 100.174 L 425.84309895833337 80.13920000000002 L 532.3038736979166 0 L 638.7646484375 0 L 638.7646484375 200.348 L 0 200.348z" pathFrom="M 0 240.41760000000002 L 0 240.41760000000002 L 106.46077473958334 240.41760000000002 L 212.92154947916669 240.41760000000002 L 319.38232421875 240.41760000000002 L 425.84309895833337 240.41760000000002 L 532.3038736979166 240.41760000000002 L 638.7646484375 240.41760000000002z"></path><path id="SvgjsPath1145" d="M 0 160.27840000000003 L 106.46077473958334 160.27840000000003 L 212.92154947916669 100.174 L 319.38232421875 100.174 L 425.84309895833337 80.13920000000002 L 532.3038736979166 0 L 638.7646484375 0" fill="none" fill-opacity="1" stroke="#03c95a" stroke-opacity="1" stroke-linecap="butt" stroke-width="4" stroke-dasharray="0" class="apexcharts-area" index="0" clip-path="url(#gridRectMask8vck5cd7)" pathTo="M 0 160.27840000000003 L 106.46077473958334 160.27840000000003 L 212.92154947916669 100.174 L 319.38232421875 100.174 L 425.84309895833337 80.13920000000002 L 532.3038736979166 0 L 638.7646484375 0" pathFrom="M 0 240.41760000000002 L 0 240.41760000000002 L 106.46077473958334 240.41760000000002 L 212.92154947916669 240.41760000000002 L 319.38232421875 240.41760000000002 L 425.84309895833337 240.41760000000002 L 532.3038736979166 240.41760000000002 L 638.7646484375 240.41760000000002" fill-rule="evenodd"></path><g id="SvgjsG1138" class="apexcharts-series-markers-wrap apexcharts-hidden-element-shown" data:realIndex="0"><g class="apexcharts-series-markers"><path id="SvgjsPath1214" d="M 0, 0 
           m -0, 0 
           a 0,0 0 1,0 0,0 
           a 0,0 0 1,0 -0,0" fill="#03c95a" fill-opacity="1" stroke="#ffffff" stroke-opacity="0.9" stroke-linecap="butt" stroke-width="2" stroke-dasharray="0" cx="0" cy="0" shape="circle" class="apexcharts-marker wn3h7u4o9 no-pointer-events" default-marker-size="0"></path></g></g></g><g id="SvgjsG1139" class="apexcharts-datalabels" data:realIndex="0"></g></g><line id="SvgjsLine1165" x1="0" y1="0" x2="638.7646484375" y2="0" stroke="#b6b6b6" stroke-dasharray="0" stroke-width="1" stroke-linecap="butt" class="apexcharts-ycrosshairs"></line><line id="SvgjsLine1166" x1="0" y1="0" x2="638.7646484375" y2="0" stroke-dasharray="0" stroke-width="0" stroke-linecap="butt" class="apexcharts-ycrosshairs-hidden"></line><g id="SvgjsG1167" class="apexcharts-xaxis" transform="translate(0, 0)"><g id="SvgjsG1168" class="apexcharts-xaxis-texts-g" transform="translate(0, -4)"><text id="SvgjsText1170" font-family="Helvetica, Arial, sans-serif" x="0" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1171">Jan</tspan><title>Jan</title></text><text id="SvgjsText1173" font-family="Helvetica, Arial, sans-serif" x="106.46077473958334" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1174">Feb</tspan><title>Feb</title></text><text id="SvgjsText1176" font-family="Helvetica, Arial, sans-serif" x="212.92154947916666" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1177">Mar</tspan><title>Mar</title></text><text id="SvgjsText1179" font-family="Helvetica, Arial, sans-serif" x="319.38232421874994" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1180">Apr</tspan><title>Apr</title></text><text id="SvgjsText1182" font-family="Helvetica, Arial, sans-serif" x="425.84309895833326" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1183">May</tspan><title>May</title></text><text id="SvgjsText1185" font-family="Helvetica, Arial, sans-serif" x="532.3038736979166" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1186">Jun</tspan><title>Jun</title></text><text id="SvgjsText1188" font-family="Helvetica, Arial, sans-serif" x="638.7646484375" y="228.348" text-anchor="middle" dominant-baseline="auto" font-size="12px" font-weight="400" fill="#373d3f" class="apexcharts-text apexcharts-xaxis-label " style="font-family: Helvetica, Arial, sans-serif;"><tspan id="SvgjsTspan1189">Jul</tspan><title>Jul</title></text></g></g><g id="SvgjsG1211" class="apexcharts-yaxis-annotations"></g><g id="SvgjsG1212" class="apexcharts-xaxis-annotations"></g><g id="SvgjsG1213" class="apexcharts-point-annotations"></g></g></svg><div class="apexcharts-tooltip apexcharts-theme-light"><div class="apexcharts-tooltip-title" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"></div><div class="apexcharts-tooltip-series-group apexcharts-tooltip-series-group-0" style="order: 1;"><span class="apexcharts-tooltip-marker" style="background-color: rgb(3, 201, 90);"></span><div class="apexcharts-tooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"><div class="apexcharts-tooltip-y-group"><span class="apexcharts-tooltip-text-y-label"></span><span class="apexcharts-tooltip-text-y-value"></span></div><div class="apexcharts-tooltip-goals-group"><span class="apexcharts-tooltip-text-goals-label"></span><span class="apexcharts-tooltip-text-goals-value"></span></div><div class="apexcharts-tooltip-z-group"><span class="apexcharts-tooltip-text-z-label"></span><span class="apexcharts-tooltip-text-z-value"></span></div></div></div></div><div class="apexcharts-xaxistooltip apexcharts-xaxistooltip-bottom apexcharts-theme-light"><div class="apexcharts-xaxistooltip-text" style="font-family: Helvetica, Arial, sans-serif; font-size: 12px;"></div></div><div class="apexcharts-yaxistooltip apexcharts-yaxistooltip-0 apexcharts-yaxistooltip-left apexcharts-theme-light"><div class="apexcharts-yaxistooltip-text"></div></div><div class="apexcharts-toolbar" style="top: 0px; right: 3px;"><div class="apexcharts-menu-icon" title="Menu"><svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"><path fill="none" d="M0 0h24v24H0V0z"></path><path d="M3 18h18v-2H3v2zm0-5h18v-2H3v2zm0-7v2h18V6H3z"></path></svg></div><div class="apexcharts-menu"><div class="apexcharts-menu-item exportSVG" title="Download SVG">Download SVG</div><div class="apexcharts-menu-item exportPNG" title="Download PNG">Download PNG</div><div class="apexcharts-menu-item exportCSV" title="Download CSV">Download CSV</div></div></div></div></div>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-4 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>My Skills</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											<i class="ti ti-calendar me-1"></i>2024
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2024</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2023</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">2022</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div>
									<div class="border border-dashed bg-transparent-light rounded p-2 mb-2">
										<div class="d-flex align-items-center justify-content-between">
											<div class="d-flex align-items-center">
												<span class="d-block border border-2 h-12 border-primary rounded-5 me-2"></span>
												<div>
													<h6 class="fw-medium mb-1">Figma</h6>
													<p>Updated : 15 May 2025</p>
												</div>
											</div>
											<div class="circle-progress circle-progress-md" data-value="95">
												<span class="progress-left">
													<span class="progress-bar border-primary" style="transform: rotate(162deg);"></span>
												</span>
												<span class="progress-right">
													<span class="progress-bar border-primary" style="transform: rotate(180deg);"></span>
												</span>
												<div class="progress-value">95%</div>
											</div>
										</div>
									</div>
									<div class="border border-dashed bg-transparent-light rounded p-2 mb-2">
										<div class="d-flex align-items-center justify-content-between">
											<div class="d-flex align-items-center">
												<span class="d-block border border-2 h-12 border-success rounded-5 me-2"></span>
												<div>
													<h6 class="fw-medium mb-1">HTML</h6>
													<p>Updated : 12 May 2025</p>
												</div>
											</div>
											<div class="circle-progress circle-progress-md" data-value="85">
												<span class="progress-left">
													<span class="progress-bar border-success" style="transform: rotate(126deg);"></span>
												</span>
												<span class="progress-right">
													<span class="progress-bar border-success" style="transform: rotate(180deg);"></span>
												</span>
												<div class="progress-value">85%</div>
											</div>
										</div>
									</div>
									<div class="border border-dashed bg-transparent-light rounded p-2 mb-2">
										<div class="d-flex align-items-center justify-content-between">
											<div class="d-flex align-items-center">
												<span class="d-block border border-2 h-12 border-purple rounded-5 me-2"></span>
												<div>
													<h6 class="fw-medium mb-1">CSS</h6>
													<p>Updated : 12 May 2025</p>
												</div>
											</div>
											<div class="circle-progress circle-progress-md" data-value="70">
												<span class="progress-left">
													<span class="progress-bar border-purple" style="transform: rotate(72deg);"></span>
												</span>
												<span class="progress-right">
													<span class="progress-bar border-purple" style="transform: rotate(180deg);"></span>
												</span>
												<div class="progress-value">70%</div>
											</div>
										</div>
									</div>
									<div class="border border-dashed bg-transparent-light rounded p-2 mb-2">
										<div class="d-flex align-items-center justify-content-between">
											<div class="d-flex align-items-center">
												<span class="d-block border border-2 h-12 border-info rounded-5 me-2"></span>
												<div>
													<h6 class="fw-medium mb-1">Wordpress</h6>
													<p>Updated : 15 May 2025</p>
												</div>
											</div>
											<div class="circle-progress circle-progress-md" data-value="61">
												<span class="progress-left">
													<span class="progress-bar border-info" style="transform: rotate(39.6deg);"></span>
												</span>
												<span class="progress-right">
													<span class="progress-bar border-info" style="transform: rotate(180deg);"></span>
												</span>
												<div class="progress-value">61%</div>
											</div>
										</div>
									</div>
									<div class="border border-dashed bg-transparent-light rounded p-2">
										<div class="d-flex align-items-center justify-content-between">
											<div class="d-flex align-items-center">
												<span class="d-block border border-2 h-12 border-dark rounded-5 me-2"></span>
												<div>
													<h6 class="fw-medium mb-1">Javascript</h6>
													<p>Updated : 13 May 2025</p>
												</div>
											</div>
											<div class="circle-progress circle-progress-md" data-value="58">
												<span class="progress-left">
													<span class="progress-bar border-dark" style="transform: rotate(28.8deg);"></span>
												</span>
												<span class="progress-right">
													<span class="progress-bar border-dark" style="transform: rotate(180deg);"></span>
												</span>
												<div class="progress-value">58%</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-3 d-flex">
						<div class="flex-fill">
							<div class="card card-bg-5 bg-dark mb-3">
								<div class="card-body">
									<div class="text-center">
										<h5 class="text-white mb-4">Team Birthday</h5>
										<span class="avatar avatar-xl avatar-rounded mb-2">
											<img src="assets/img/users/user-35.jpg" alt="Img">
										</span>
										<div class="mb-3">
											<h6 class="text-white fw-medium mb-1">Andrew Jermia</h6>
											<p>IOS Developer</p>
										</div>
										<a href="#" class="btn btn-sm btn-primary">Send Wishes</a>
									</div>
								</div>
							</div>
							<div class="card bg-secondary mb-3">
								<div class="card-body d-flex align-items-center justify-content-between p-3">
									<div>
										<h5 class="text-white mb-1">Leave Policy</h5>
										<p class="text-white">Last Updated : Today</p>
									</div>
									<a href="#" class="btn btn-white btn-sm px-3">View All</a>
								</div>
							</div>
							<div class="card bg-warning">
								<div class="card-body d-flex align-items-center justify-content-between p-3">
									<div>
										<h5 class="mb-1">Next Holiday</h5>
										<p class="text-gray-9">Diwali, 15 Sep 2025</p>
									</div>
									<a href="holidays.html" class="btn btn-white btn-sm px-3">View All</a>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="row">
					<div class="col-xl-4 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap">
									<h5>Team Members</h5>
									<div>
										<a href="#" class="btn btn-light btn-sm">View All</a>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="d-flex align-items-center justify-content-between mb-4">
									<div class="d-flex align-items-center">
										<a href="javascript:void(0);" class="avatar flex-shrink-0">
											<img src="assets/img/users/user-27.jpg" class="rounded-circle border border-2" alt="img">
										</a>
										<div class="ms-2">
											<h6 class="fs-14 fw-medium text-truncate mb-1"><a href="#">Alexander Jermai</a></h6>
											<p class="fs-13">UI/UX Designer</p>
										</div>
									</div>
									<div class="d-flex align-items-center">
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
									</div>
								</div>
								<div class="d-flex align-items-center justify-content-between mb-4">
									<div class="d-flex align-items-center">
										<a href="javascript:void(0);" class="avatar flex-shrink-0">
											<img src="assets/img/users/user-42.jpg" class="rounded-circle border border-2" alt="img">
										</a>
										<div class="ms-2">
											<h6 class="fs-14 fw-medium text-truncate mb-1"><a href="#">Doglas Martini</a></h6>
											<p class="fs-13">Product Designer</p>
										</div>
									</div>
									<div class="d-flex align-items-center">
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
									</div>
								</div>
								<div class="d-flex align-items-center justify-content-between mb-4">
									<div class="d-flex align-items-center">
										<a href="javascript:void(0);" class="avatar flex-shrink-0">
											<img src="assets/img/users/user-43.jpg" class="rounded-circle border border-2" alt="img">
										</a>
										<div class="ms-2">
											<h6 class="fs-14 fw-medium text-truncate mb-1"><a href="#">Daniel Esbella</a></h6>
											<p class="fs-13">Project Manager</p>
										</div>
									</div>
									<div class="d-flex align-items-center">
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
									</div>
								</div>
								<div class="d-flex align-items-center justify-content-between mb-4">
									<div class="d-flex align-items-center">
										<a href="javascript:void(0);" class="avatar flex-shrink-0">
											<img src="assets/img/users/user-11.jpg" class="rounded-circle border border-2" alt="img">
										</a>
										<div class="ms-2">
											<h6 class="fs-14 fw-medium text-truncate mb-1"><a href="#">Daniel Esbella</a></h6>
											<p class="fs-13">Team Lead</p>
										</div>
									</div>
									<div class="d-flex align-items-center">
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
									</div>
								</div>
								<div class="d-flex align-items-center justify-content-between mb-4">
									<div class="d-flex align-items-center">
										<a href="javascript:void(0);" class="avatar flex-shrink-0">
											<img src="assets/img/users/user-44.jpg" class="rounded-circle border border-2" alt="img">
										</a>
										<div class="ms-2">
											<h6 class="fs-14 fw-medium text-truncate mb-1"><a href="#">Stephan Peralt</a></h6>
											<p class="fs-13">Team Lead</p>
										</div>
									</div>
									<div class="d-flex align-items-center">
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
									</div>
								</div>
								<div class="d-flex align-items-center justify-content-between">
									<div class="d-flex align-items-center">
										<a href="javascript:void(0);" class="avatar flex-shrink-0">
											<img src="assets/img/users/user-54.jpg" class="rounded-circle border border-2" alt="img">
										</a>
										<div class="ms-2">
											<h6 class="fs-14 fw-medium text-truncate mb-1"><a href="#">Andrew Jermia</a></h6>
											<p class="fs-13">Project  Lead</p>
										</div>
									</div>
									<div class="d-flex align-items-center">
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-phone fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm me-2"><i class="ti ti-mail-bolt fs-16"></i></a>
										<a href="#" class="btn btn-light btn-icon btn-sm"><i class="ti ti-brand-hipchat fs-16"></i></a>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-4 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap">
									<h5>Notifications</h5>
									<div>
										<a href="#" class="btn btn-light btn-sm">View All</a>
									</div>
								</div>
							</div>
							<div class="card-body">
								<div class="d-flex align-items-start mb-4">
									<a href="javascript:void(0);" class="avatar flex-shrink-0">
										<img src="assets/img/users/user-27.jpg" class="rounded-circle border border-2" alt="img">
									</a>
									<div class="ms-2">
										<h6 class="fs-14 fw-medium text-truncate mb-1">Lex Murphy requested access to UNIX </h6>
										<p class="fs-13 mb-2">Today at 9:42 AM</p>
										<div class="d-flex align-items-center">
											<a href="#" class="avatar avatar-sm border flex-shrink-0 me-2"><img src="assets/img/social/pdf-icon.svg" class="w-auto h-auto" alt="Img"></a>
											<h6 class="fw-normal"><a href="#">EY_review.pdf</a></h6>
										</div>
									</div>
								</div>
								<div class="d-flex align-items-start mb-4">
									<a href="javascript:void(0);" class="avatar flex-shrink-0">
										<img src="assets/img/users/user-28.jpg" class="rounded-circle border border-2" alt="img">
									</a>
									<div class="ms-2">
										<h6 class="fs-14 fw-medium text-truncate mb-1">Lex Murphy requested access to UNIX </h6>
										<p class="fs-13 mb-0">Today at 10:00 AM</p>
									</div>
								</div>
								<div class="d-flex align-items-start mb-4">
									<a href="javascript:void(0);" class="avatar flex-shrink-0">
										<img src="assets/img/users/user-29.jpg" class="rounded-circle border border-2" alt="img">
									</a>
									<div class="ms-2">
										<h6 class="fs-14 fw-medium text-truncate mb-1">Lex Murphy requested access to UNIX </h6>
										<p class="fs-13 mb-2">Today at 10:50 AM</p>
										<div class="d-flex align-items-center">
											<a href="#" class="btn btn-primary btn-sm me-2">Approve</a>
											<a href="#" class="btn btn-outline-primary btn-sm">Decline</a>
										</div>
									</div>
								</div>
								<div class="d-flex align-items-start mb-4">
									<a href="javascript:void(0);" class="avatar flex-shrink-0">
										<img src="assets/img/users/user-30.jpg" class="rounded-circle border border-2" alt="img">
									</a>
									<div class="ms-2">
										<h6 class="fs-14 fw-medium text-truncate mb-1">Lex Murphy requested access to UNIX </h6>
										<p class="fs-13 mb-0">Today at 12:00 PM</p>
									</div>
								</div>
								<div class="d-flex align-items-start">
									<a href="javascript:void(0);" class="avatar flex-shrink-0">
										<img src="assets/img/users/user-33.jpg" class="rounded-circle border border-2" alt="img">
									</a>
									<div class="ms-2">
										<h6 class="fs-14 fw-medium text-truncate mb-1">Lex Murphy requested access to UNIX </h6>
										<p class="fs-13 mb-0">Today at 05:00 PM</p>
									</div>
								</div>
							</div>
						</div>
					</div>
					<div class="col-xl-4 d-flex">
						<div class="card flex-fill">
							<div class="card-header">
								<div class="d-flex align-items-center justify-content-between flex-wrap row-gap-2">
									<h5>Meetings Schedule</h5>
									<div class="dropdown">
										<a href="javascript:void(0);" class="btn btn-white border btn-sm d-inline-flex align-items-center" data-bs-toggle="dropdown">
											<i class="ti ti-calendar me-1"></i>Today
										</a>
										<ul class="dropdown-menu  dropdown-menu-end p-3">
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">Today</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">This Month</a>
											</li>
											<li>
												<a href="javascript:void(0);" class="dropdown-item rounded-1">This Year</a>
											</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="card-body schedule-timeline">
								<div class="d-flex align-items-start">
									<div class="d-flex align-items-center active-time">
										<span>09:25 AM</span>
										<span><i class="ti ti-point-filled text-primary fs-20"></i></span>
									</div>
									<div class="flex-fill ps-3 pb-4 timeline-flow">
										<div class="bg-light p-2 rounded">
											<p class="fw-medium text-gray-9 mb-1">Marketing Strategy Presentation</p>
											<span>Marketing</span>
										</div>
									</div>
								</div>
								<div class="d-flex align-items-start">
									<div class="d-flex align-items-center active-time">
										<span>09:20 AM</span>
										<span><i class="ti ti-point-filled text-secondary fs-20"></i></span>
									</div>
									<div class="flex-fill ps-3 pb-4 timeline-flow">
										<div class="bg-light p-2 rounded">
											<p class="fw-medium text-gray-9 mb-1">Design Review Hospital, doctors Management Project</p>
											<span>Review</span>
										</div>
									</div>
								</div>
								<div class="d-flex align-items-start">
									<div class="d-flex align-items-center active-time">
										<span>09:18 AM</span>
										<span><i class="ti ti-point-filled text-warning fs-20"></i></span>
									</div>
									<div class="flex-fill ps-3 pb-4 timeline-flow">
										<div class="bg-light p-2 rounded">
											<p class="fw-medium text-gray-9 mb-1">Birthday Celebration of Employee</p>
											<span>Celebration</span>
										</div>
									</div>
								</div>
								<div class="d-flex align-items-start">
									<div class="d-flex align-items-center active-time">
										<span>09:10 AM</span>
										<span><i class="ti ti-point-filled text-success fs-20"></i></span>
									</div>
									<div class="flex-fill ps-3 timeline-flow">
										<div class="bg-light p-2 rounded">
											<p class="fw-medium text-gray-9 mb-1">Update of Project Flow</p>
											<span>Development</span>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>


</asp:Content>

<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="stylesheets/enb.css" rel="styleSheet" type="text/css">

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">

				<%Dim dbConn, rs, nDex, nMonth, nYear, dtDate, dtTemp
				' Get the current date
				dtDate = Now()

				' Set the Month and Year
				nMonth = Request.QueryString("nMonth")
				nYear = Request.QueryString("nYear")
				if nMonth = "" then nMonth = Month(dtDate)
				if nYear = "" then nYear = Year(dtDate)

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				Set rs = dbConn.Execute ("GetLWUSchedule " & nMonth & ", " & nYear)
				%>

				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Add/Remove Events</b></font></td>
					</tr>
				</table>

			<form method="get" action="AddLWUEvent.asp">

   <br>Currently Scheduled Events for <b><%
    Response.Write MonthName(nMonth) & "&nbsp;&nbsp;" & nYear
    %></b>:<p>
   <table bgcolor="gray" border=1 cellpadding=3>
   <tr bgcolor="Blue"><td><font color="white"><b>Day</b></font></td>
        <td><font color="white"><b>Time</b></font></td>
      <td colspan=2><font color="white"><b>Event</b></font></td></tr>

   <% if rs.EOF then
      Response.Write "<tr><td colspan=3 bgcolor=""#ffffc0"">No events listed</td></tr>"
   end if

   while not rs.EOF
      Response.Write "<tr bgcolor=""#ffffc0""><td>" & rs("nDay") & "</td><td>" &rs("nTime")& "</td><td>"
      Response.Write rs("vcEvent") & "</td><td><input type=""button"" value=""Remove"""
      Response.Write " onClick=""window.location.href='RemoveLWUEvent.asp?nMonth=" & nMonth
      Response.Write "&nYear=" & nYear & "&idSchedule=" & rs("idSchedule") & "'""></td></tr>"
      rs.MoveNext
   wend
   %></table>

   <p><br>
   <table bgcolor="gray" border=1 cellpadding=3>
      <tr bgcolor="Blue"><td><font color="white"><b>Add New Event:</b></font></td></tr>
      <tr bgcolor="#ffffc0"><td>
      Day: <select name="nDay"><%
         ' Set the date to the first of the current month
         dtDate = DateSerial(nYear, nMonth, 1)

         dtTemp = dtDate
         do
            Response.Write "<option value=""" & Day(dtTemp) & """>" & Day(dtTemp)
            dtTemp = DateAdd("d", 1, dtTemp)
         loop until (Month(dtTemp) <> CInt(nMonth)) %></select>
      Time:
         <input type="text" size=3 maxlength=7 name="nTime"> 
      Event:
         <input type="text" size=30 maxlength=500 name="Event"> 
         <input type="hidden" name="nMonth" value="<%= nMonth %>">
         <input type="hidden" name="nYear" value="<%= nYear %>">
         <input type="Submit" value="Add Event"></td></tr>
   </table>
   </form>

   <p><a href="LWupAgenda.asp?nMonth=<%= nMonth %>&nYear=<%= nYear %>">Back to Calendar</a>



			<%'Close and dereference database objects
			rs.Close
			Set rs = Nothing
			dbConn.Close
			Set dbConn = Nothing
			%>

					</td>
			</tr>
		</table>
	</body>

</html>


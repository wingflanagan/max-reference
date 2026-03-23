<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Calendar</title>
		<link href="stylesheets/enb.css" rel="styleSheet" type="text/css">

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">

				<%Dim dbConn, rs, nDex, nMonth, nYear, dtDate
				' Get the current date
				dtDate = Now()

				' Set the Month and Year
				nMonth = Request.QueryString("nMonth")
				nYear = Request.QueryString("nYear")
				if nMonth = "" then nMonth = Month(dtDate)
				if nYear = "" then nYear = Year(dtDate)

				' Set the date to the first of the current month
				dtDate = DateSerial(nYear, nMonth, 1)

				Set dbConn = Server.CreateObject("ADODB.connection")
				dbConn.open Session("conn_max")

				Set rs = dbConn.Execute ("GetSchedule " & nMonth & ", " & nYear)

				%>
				<form method="get" name="DateSelect" action="Calendar.asp">

				<table border="0" cellpadding="0" cellspacing="0" >
				<tr><td colspan=2><select name="nMonth" onChange="DateSelect.submit();"><%
      for nDex = 1 to 12
         Response.Write "<option value=""" & nDex & """"
         if MonthName(nDex) = MonthName(nMonth) then
            Response.Write " selected"
         end if
         Response.Write ">" & MonthName(nDex)
      next %></select>&nbsp;
   <select name="nYear" onChange="DateSelect.submit();"><%
     for nDex = nYear-1 to nYear+2
         Response.Write "<option value=""" & nDex & """"
         if nDex = CInt(nYear) then Response.Write " selected"
         Response.Write ">" & nDex
      next %></select></td></tr>

<tr><td colspan=2>
   <table border=1 bgcolor="gray" cellpadding=3>
   <tr bgcolor="Blue"><td width=90><font color="white"><b>Sunday</b></font></td>
      <td width=90><font color="white"><b>Monday</b></font></td>
      <td width=90><font color="white"><b>Tuesday</b></font></td>
      <td width=90><font color="white"><b>Wednesday</b></font></td>
      <td width=90><font color="white"><b>Thursday</b></font></td>
      <td width=90><font color="white"><b>Friday</b></font></td>
      <td width=90><font color="white"><b>Saturday</b></font></td></tr>
   <tr bgcolor="#ffffc0">
      <%
      ' Add blank cells until the proper day
      for nDex = 1 to Weekday(dtDate) - 1
         Response.Write "<td bgcolor=""#c0c0c0"">&nbsp;</td>"
      next

      do
         Response.Write "<td valign=""top"">" & Day(dtDate) & "<br>&nbsp;<br>"

         if not rs.EOF then
            do
               if CInt(rs("nDay")) <> CInt(Day(dtDate)) then exit do

               Response.Write "<font size=""-2"">" & rs("vcEvent")
               Response.Write "</font><br>"
               rs.MoveNext

               if rs.EOF then exit do
            loop
         end if

            Response.Write "</td>"

            if WeekDay(dtDate) = 7 then
               Response.Write "</tr>" & vbCrLf & "<tr  bgcolor=""#ffffc0"">"
            end if
            dtDate = DateAdd("d", 1, dtDate)
         loop until (Month(dtDate) <> CInt(nMonth))

         ' Add blank cells to fill out the rest of the month if needed
         if Weekday(dtDate) <> 1 then
            for nDex = Weekday(dtDate) to 7
               Response.Write "<td bgcolor=""#C0C0C0"">&nbsp;</td>"
            next
         end if
         %>
      </tr>
   </table></td></tr>

<tr><td colspan=2 align="center"><b><a
   href="Events.asp?nMonth=<%= nMonth %>&nYear=<%= nYear %>"
   >Add/Remove Events</a></td></tr>

<tr><td><a href="Calendar.asp?nMonth=<%
            if nMonth = 1 then
               Response.Write "12&nYear=" & nYear - 1
            else
               Response.Write nMonth - 1 & "&nYear=" & nYear
            end if %>"><b>&lt;- Previous Month</b></a></td>
      <td align=right><a href="Calendar.asp?nMonth=<%
         if nMonth = 12 then
            Response.Write "1&nYear=" & nYear + 1
         else
            Response.Write nMonth + 1 & "&nYear=" & nYear
         end if %>"><b>Next Month - &gt;</b></a>
      </td>
   </tr>
</table>

</form>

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


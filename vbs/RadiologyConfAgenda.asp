<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">



// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}



function validateSubmission(){
return confirm("Are you sure you want to send the note to ORCA/Mind?");
}

</SCRIPT>

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">

				<%Dim oConn
				Dim adCmdStoredProc
				Dim adInteger
				Dim adParamInput
				Dim objCmd2
				Dim objParm2
				Dim objRS2
				
				adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
				
				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				If Len(Request.QueryString("ID"))>0 then
				    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
				End If
				
				
				Dim dbConn, rs, nDex, nMonth, nYear, dtDate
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
				<form method="get" name="DateSelect" action="RadiologyConfAgenda.asp">
			
            <h2>Select a Day for Liver Transplant Radiology Conference</h2>
            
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
      If Len(Request.QueryString ("ID"))>0 then%>
         <td valign="top"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=rad&MRN=U<%=replace(objRS2("HospitalNum"),"-","")%>&page=vbs/reports/RadiologyAgenda.asp?Conf=<%=dtDate%> ><%=Day(dtDate)%></a><br>&nbsp;<br>
      <%else %>
         <td valign="top"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=SCA&page=vbs/reports/RadiologyAgenda.asp?Conf=<%=dtDate%> ><%=Day(dtDate)%></a><br>&nbsp;<br>
      <%end if %>
        <% if not rs.EOF then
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

<tr><td><a href="RadiologyConfAgenda.asp?nMonth=<%
            if nMonth = 1 then
               Response.Write "12&nYear=" & nYear - 1
            else
               Response.Write nMonth - 1 & "&nYear=" & nYear
            end if %>"><b>&lt;- Previous Month</b></a></td>
      <td align=right><a href="RadiologyConfAgenda.asp?nMonth=<%
         if nMonth = 12 then
            Response.Write "1&nYear=" & nYear + 1
         else
            Response.Write nMonth + 1 & "&nYear=" & nYear
         end if %>"><b>Next Month - &gt;</b></a>
      </td>
   </tr>
</table>

</form>

  <form target="report" action="/vbs/reports/RadiologyAgendaFromTo.asp" method=post name=frmDisplay>
	<font face="Arial Black">Radiology Conference Agenda Report</font> 
	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Start Date')" maxlength=10>
	and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'End Date')" maxlength=10>
	<input type=submit name=btnSubmit value="View" ID="Submit6"><form>
	
	
			<%'Close and dereference database objects
			rs.Close
			Set rs = Nothing
			dbConn.Close
			Set dbConn = Nothing
			
			If Len(Request.QueryString("ID"))>0 then
			objRS2.Close
		    Set objRS2 = Nothing
		    Set objParm2 = Nothing
		    Set objCmd2 = Nothing
			End If
			
			oConn.Close
	    	Set oConn = Nothing
			%>

					</td>
			</tr>
		</table>
	</body>

</html>


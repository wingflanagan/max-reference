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



</SCRIPT>

	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<table border="0" cellpadding="0" cellspacing="0" width="100%">
			<tr>

				<td valign="top" width="597">

				<%Dim dbConn, rs, nDex, nMonth, nYear, dtDate
				Dim UserRS
				Dim objRSDelete
				Dim strSQL
				Dim objCmd3
				Dim strInsert
				Dim UserRS1
				Dim checkDate
				Dim strValues
				Dim adCmdText
				adCmdText = 1
				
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

				
				
				Set UserRS=Server.CreateObject("ADODB.recordset")
				Set UserRS = dbConn.Execute("SELECT * FROM Users WHERE FullAccess = 1 and UserLogin = '" &Session("user_id")& "'")
		        Set UserRS1 =Server.CreateObject("ADODB.recordset")
		        Set UserRS1 = dbConn.Execute("SELECT * FROM Employees WHERE (Title like '%transplant%' or Title like '%hepatology%') and Job = 'Nurse' and Inactive = 0 and EmployeeLogin = '" &Session("user_id")& "'")
		
		If not UserRS1.EOF or UserRS("UserName")="Kay Wicks"  or UserRS("UserName")="Yen Nguyen"  or UserRS("UserName")="Marie Lauer"  then		
		        If Request.Form("btnSubmit") = "Save" Then
		        
		        
		        End if
		
		         If Request.Form("btnSubmit") = "Save" Then
		                 Response.write "<font color=red size=+1>Data Saved!</font>"	   
		                        
		                              
		                 
		                 
		                 Set rs = dbConn.Execute ("GetRNBreakSchedule " & nMonth & ", " & nYear & ", '"&UserRS("UserName")& "'")
		                 Do While not rs.EOF
        		          
        		         If Len(Request.Form("txtStart"&rs("idSchedule")))=0 then
        		         
        		             'delete record
        		                 Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						        objRSDelete.Open "Select * from max_adm.RNBreakSchedule where (idSchedule = " &rs("idSchedule")&")  " , dbConn, 1, 3

						        objRSDelete.Delete

						        'Close and dereference database objects
						        objRSDelete.Close
						        Set objRSDelete = Nothing	
        		         
        		         else
        		         
            		         'update record
					            strSQL = "UPDATE max_adm.RNBreakSchedule SET "

					            'Add the value to the SQL string
					            strSQL = strSQL & "dtDate = '"& Cstr(rs("calendarDate")&" "&Request.Form("txtStart"&rs("idSchedule"))) & "'"
					            strSQL = strSQL & ", dtDateEnd = '"& Cstr(rs("calendarDate")&" "&Request.Form("txtEnd"&rs("idSchedule")))&"'"
                                
					            'Set the Where clause
					            strSQL = strSQL & " Where (idSchedule =" & rs("idSchedule")&") "

					            'Create the command object
					            Set objCmd3 = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd3.ActiveConnection = dbConn
					            objCmd3.CommandText = strSQL
					            objCmd3.CommandType = adCmdText

					            'Execute the command
					            objCmd3.Execute

					            'Close and dereference database objects
					            Set objCmd3 = Nothing
            					
					        end if 
					        
					          					
					        rs.MoveNext
					        Loop

				            rs.Close
				            Set rs = Nothing
				            
				            
				            
				             checkDate = dtDate
		                         do
		                         If Len(Request.Form("txtStart1"&checkDate))>0 and Len(Request.Form("txtEnd1"&checkDate))>0 then
		                          
		                            strInsert = "INSERT INTO max_adm.RNBreakSchedule (dtDate, dtDateEnd, vcEvent "
						            strValues = "Values ('"& Cstr(checkDate&" "&Request.Form("txtStart1"&checkDate)) & "','"& Cstr(checkDate&" "&Request.Form("txtEnd1"&checkDate)) & "','"&Cstr(UserRS("UserName"))&"'  "
                                    
                                                                    
						            'Create the command object
						            Set objCmd3 = Server.CreateObject("ADODB.Command")

						            'Set the command object properties
						            Set objCmd3.ActiveConnection = dbConn
						            objCmd3.CommandText = strInsert &") "& strValues &")"
						            objCmd3.CommandType = adCmdText

						            'Execute the command
						            objCmd3.Execute

						            'Close and dereference database objects
						            Set objCmd3 = Nothing
		                         
		                         End if
		                         If Len(Request.Form("txtStart2"&checkDate))>0 and Len(Request.Form("txtEnd2"&checkDate))>0 then
		                          
		                            strInsert = "INSERT INTO max_adm.RNBreakSchedule (dtDate, dtDateEnd, vcEvent "
						            strValues = "Values ('"& Cstr(checkDate&" "&Request.Form("txtStart2"&checkDate)) & "','"& Cstr(checkDate&" "&Request.Form("txtEnd2"&checkDate)) & "','"&Cstr(UserRS("UserName"))&"'  "
                                    
                                                                    
						            'Create the command object
						            Set objCmd3 = Server.CreateObject("ADODB.Command")

						            'Set the command object properties
						            Set objCmd3.ActiveConnection = dbConn
						            objCmd3.CommandText = strInsert &") "& strValues &")"
						            objCmd3.CommandType = adCmdText

						            'Execute the command
						            objCmd3.Execute

						            'Close and dereference database objects
						            Set objCmd3 = Nothing
		                         
		                         End if
		                         If Len(Request.Form("txtStart3"&checkDate))>0 and Len(Request.Form("txtEnd3"&checkDate))>0 then
		                          
		                            strInsert = "INSERT INTO max_adm.RNBreakSchedule (dtDate, dtDateEnd, vcEvent "
						            strValues = "Values ('"& Cstr(checkDate&" "&Request.Form("txtStart3"&checkDate)) & "','"& Cstr(checkDate&" "&Request.Form("txtEnd3"&checkDate)) & "','"&Cstr(UserRS("UserName"))&"'  "
                                    
                                                                    
						            'Create the command object
						            Set objCmd3 = Server.CreateObject("ADODB.Command")

						            'Set the command object properties
						            Set objCmd3.ActiveConnection = dbConn
						            objCmd3.CommandText = strInsert &") "& strValues &")"
						            objCmd3.CommandType = adCmdText

						            'Execute the command
						            objCmd3.Execute

						            'Close and dereference database objects
						            Set objCmd3 = Nothing
		                         
		                         End if
		                        
		                         
		                         checkDate = DateAdd("d", 1, checkDate)
		                       
                                 loop until (Month(checkDate) <> CInt(nMonth))
		         
		         End if
		
				if UserRS("UserName")="Kay Wicks"  or UserRS("UserName")="Yen Nguyen" or UserRS("UserName")="Marie Lauer" then
				Set rs = dbConn.Execute ("GetRNBreakScheduleK " & nMonth & ", " & nYear)
				Else
				Set rs = dbConn.Execute ("GetRNBreakSchedule " & nMonth & ", " & nYear & ", '"&UserRS("UserName")& "'")
                End If
                
				%>
				
				
			<%if UserRS("UserName")="Kay Wicks" or UserRS("UserName")="Yen Nguyen" or UserRS("UserName")="Marie Lauer" then%>
            <h2>RN Break Schedule for all Nurses in Liver and KP Transplant Programs</h2>
            <%Else%>
            <h2>RN Break Schedule for <%=UserRS("UserName")%> <i> (Enter time with AM/PM)</i></h2>
         
            <%end if %>
            
            
				<table border="0" cellpadding="0" cellspacing="0"  >
				<tr>
				<form method="get" name="DateSelect" action="RNBreakCalendar.asp">
				<td><select name="nMonth" onChange="DateSelect.submit();"><%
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
      next %></select></td></form>
      <td align="center">
      <form action="RNBreakCalendar.asp?nMonth=<%=nMonth%>&nYear=<%=nYear%>" method=post name=frmDisplay>
        Pre-Populate all days of the month with this schedule:<br><font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart1"  size=5 > - <input type=text style="font-size: 9px;" name="txtEnd1" size=5 > </font><br>
<font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart2"  size=5 > - <input type=text style="font-size: 9px;" name="txtEnd2" size=5 > </font><br>
<font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart3"  size=5 > - <input type=text style="font-size: 9px;" name="txtEnd3" size=5 > </font><br>   
    <input type=submit name=btnSubmit value="Submit"> to populate data, then Click Save
     </form> </td>
      </tr>

<tr><td colspan=2>

               

   <table border=1 bgcolor="gray" cellpadding=3 >
   <form action="RNBreakCalendar.asp?nMonth=<%=nMonth%>&nYear=<%=nYear%>" method=post name=frmDisplay>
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

      do%>
          
           <% if WeekDay(dtDate) = 1 or WeekDay(dtDate) = 7  then %>
           <td valign="top"><%=Day(dtDate)%><br> 
            <%else %>
            <td valign="top"><%=Day(dtDate)%><br> 
            <%End if %>
        
       <% if UserRS("UserName")="Kay Wicks" or UserRS("UserName")="Yen Nguyen" or UserRS("UserName")="Marie Lauer" then
       if not rs.EOF then
            do
               if CInt(rs("nDay")) <> CInt(Day(dtDate)) then exit do
                Response.Write "<font size=""-2"" color=purple>" &rs("nTime")&" - "&rs("nTimeEnd")&" "&rs("vcEvent")
                Response.Write "</font><br>"
                
                 rs.MoveNext

               if rs.EOF then exit do
            loop
           end if

          
        Else%>  
         <% if WeekDay(dtDate) <> 1 and WeekDay(dtDate) <> 7  then %>
                 <% if rs.EOF then%>   
                 <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart1<%=dtDate%>"  size=5 value="<%=Request.Form("txtStart1")%>"> - <input type=text style="font-size: 9px;" name="txtEnd1<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd1")%>"  > </font><br>
                 <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart2<%=dtDate%>"  size=5 value="<%=Request.Form("txtStart2")%>"> - <input type=text style="font-size: 9px;" name="txtEnd2<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd2")%>"> </font><br>
                 <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart3<%=dtDate%>"  size=5 value="<%=Request.Form("txtStart3")%>"> - <input type=text style="font-size: 9px;" name="txtEnd3<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd3")%>"> </font><br>   
                  <%else 
                  do
                          if CInt(rs("nDay")) = CInt(Day(dtDate)) then %>  
                         <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart<%=rs("idSchedule")%>"  size=5 value="<%=rs("nTime") %>"> - <input type=text style="font-size: 9px;" name="txtEnd<%=rs("idSchedule")%>" size=5 value="<%=rs("nTimeEnd") %>"> </font><br>
                         <%rs.MoveNext
                         else %>
                         <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart1<%=dtDate%>" size=5 value="<%=Request.Form("txtStart1")%>"  > - <input type=text style="font-size: 9px;" name="txtEnd1<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd1")%>"> </font><br>
                          <%end if %>
                    <%
                        if rs.EOF then%>
                        <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart2<%=dtDate%>" size=5 value="<%=Request.Form("txtStart2")%>" > - <input type=text style="font-size: 9px;" name="txtEnd2<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd2")%>"> </font><br>
                        <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart3<%=dtDate%>" size=5 value="<%=Request.Form("txtStart3")%>" > - <input type=text style="font-size: 9px;" name="txtEnd3<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd3")%>"> </font><br>
                        <%exit do
                        else
                              if CInt(rs("nDay")) = CInt(Day(dtDate)) then %>  
                             <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart<%=rs("idSchedule")%>"  size=5 value="<%=rs("nTime") %>"> - <input type=text style="font-size: 9px;" name="txtEnd<%=rs("idSchedule")%>" size=5 value="<%=rs("nTimeEnd") %>"> </font><br>
                             <%rs.MoveNext
                             else %>
                             <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart2<%=dtDate%>"   size=5 value="<%=Request.Form("txtStart2")%>"> - <input type=text style="font-size: 9px;" name="txtEnd2<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd2")%>"> </font><br>
                             <%end if 
                                                          
                             if rs.EOF then%>
                             <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart3<%=dtDate%>" size=5 value="<%=Request.Form("txtStart3")%>"> - <input type=text style="font-size: 9px;" name="txtEnd3<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd3")%>"> </font><br>
                             <%exit do
                               else
                                      if CInt(rs("nDay")) = CInt(Day(dtDate)) then %>  
                                     <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart<%=rs("idSchedule")%>"  size=5 value="<%=rs("nTime") %>"> - <input type=text style="font-size: 9px;" name="txtEnd<%=rs("idSchedule")%>" size=5 value="<%=rs("nTimeEnd") %>"> </font><br>
                                     <%rs.MoveNext
                                     else %>
                                     <font size=""-2"" color=purple><input type=text style="font-size: 9px;" name="txtStart3<%=dtDate%>"  size=5 value="<%=Request.Form("txtStart3")%>"> - <input type=text style="font-size: 9px;" name="txtEnd3<%=dtDate%>" size=5 value="<%=Request.Form("txtEnd3")%>"> </font><br>
                                     <%end if 
                             End if   
                             
                         end if 
                         exit do
                  loop %>        
                  <%end if 

           End if
                   
        End if
        
        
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
      <%if UserRS("UserName")<>"Kay Wicks" and UserRS("UserName")<>"Yen Nguyen" and UserRS("UserName")<>"Marie Lauer" then%>
      <input type=submit name=btnSubmit value="Save">
      <%end if %>
      </form>
   </table></td></tr>

<tr><td colspan=2 align="center"><br /></tr>

<tr><td><a href="RNBreakCalendar.asp?nMonth=<%
            if nMonth = 1 then
               Response.Write "12&nYear=" & nYear - 1
            else
               Response.Write nMonth - 1 & "&nYear=" & nYear
            end if %>"><b>&lt;- Previous Month</b></a></td>
      <td align=right><a href="RNBreakCalendar.asp?nMonth=<%
         if nMonth = 12 then
            Response.Write "1&nYear=" & nYear + 1
         else
            Response.Write nMonth + 1 & "&nYear=" & nYear
         end if %>"><b>Next Month - &gt;</b></a>
      </td>
   </tr>
</table>




			<%'Close and dereference database objects
			rs.Close
			Set rs = Nothing
	End If		
			UserRS.Close
			Set UserRS = Nothing
			
			UserRS1.Close
			Set UserRS1 = Nothing
			
			dbConn.Close
			Set dbConn = Nothing
			%>

					</td>
			</tr>
		</table>
	</body>

</html>


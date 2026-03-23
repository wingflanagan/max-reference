<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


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

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSMD
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objParm2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim iReason
					Dim OrderingID
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3

					If objRS3.EOF Then
					  Response.Write "<h2>Not Authorized</h2>"
					  Response.End
					End If

					
               

            If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.qTestScheduleFinReq   ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update  table
						strSQL = "UPDATE Workup SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", FinSchedulingComment = '"& Cstr(newstr(Request.Form("txtFinSchedulingComment"&objRS1("ReferralID"))))&"'"
						

						'Set the Where clause
						strSQL = strSQL & " Where (ReferralID =" & objRS1("ReferralID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>List of Patients Requested Financial Authorization for Tests Scheduling</b></font></td>
					</tr>
					</table>
				  <br />

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						if Request.QueryString("ORD")="PCC" then											
						strSQL = "Select * from max_adm.qTestScheduleFinReq ORDER BY PCC,FinReq  "
						Else
						strSQL = "Select * from max_adm.qTestScheduleFinReq ORDER BY FinReq, PCC "
						End If
					    objRS.Open strSQL, Oconn, 1, 3%>
						<form action="listTestFinReq.asp" method="post" name="frmUpdate">
						<Table border=1 >
						<%
					If not UserRS.EOF then%>
					
					<input type=submit name=btnSubmit value="Save">
					<%End If
					%>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">U#</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient Status</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Organ</th>
						<th bgcolor="#dbdbdb" align="center"><a href="listTestFinReq.asp?ORD=PCC"><font size="-1">Fin Requested</a></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Comment</th>

						<%Do While not objRS.EOF%>

						<TR <%If datediff("d",Now(),objRS("FinReq"))< -14 then response.write "bgcolor=#F3D5D5" %>>
						
						<TD align="center"><a target=new href=<%=Session("max2Url")%>default.aspx?tab=tests&page=vbs/patient/testSchedule.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>><%=objRS("Lastname")&", "&objRS("Firstname")%></TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
						<td align="center"><%=objRS("FinAuth")%> &nbsp;</td>
						<td align="center"><input type=text style="font-size: 7pt"  name="txtFinSchedulingComment<%=objRS("ReferralID")%>" value="<%=objRS("FinSchedulingComment")%>" size=65></td>
						</TR>
							<%objRS.MoveNext

						Loop%>
						</table>
						
						<%
					If not UserRS.EOF then%>
					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					%>

					</form>
						
					<%	objRS.Close
					Set objRS = Nothing
		objRS3.Close
		Set objRS3 = Nothing

        UserRS.Close
					Set UserRS=Nothing

					oConn.Close
					Set oConn = Nothing%>


					</td>
			</tr>
		</table>
	</body>

</html>


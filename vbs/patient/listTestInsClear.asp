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
					Dim objRSMD
					Dim objRSIns1
					Dim objRSIns2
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

				If Len(Request.QueryString("ID")) > 0 Then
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
					%>
			<tr>


				<td valign="top" width="597">

				<%

				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3



					UserRS.Close
					Set UserRS=Nothing


				If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				if Len(Request.Form("txtside"))>0 then
				objRS1.Open "Select* from max_adm.qTestClear where TestingSide='"&Request.Form("txtside")&"' ", oConn, 1, 3
				Else
				objRS1.Open "Select* from max_adm.qTestClear  ", oConn, 1, 3
				End If

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TestScheduling SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& CStr(objRS1("PatientID"))

					strSQL = strSQL & ", Comments = '"&  Cstr(newstr(Request.Form("txtComments"&objRS1("ScheduleID"))))&"'"

					If Request.Form("txtCleared"&objRS1("ScheduleID"))=1 Then
					strSQL = strSQL & ", DateCleared = '"& Date()&"'"
					strSQL = strSQL & ", ClearedBy = '"& Cstr(objRS3("EmployeeID"))&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ScheduleID =" & objRS1("ScheduleID")&") "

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
						<td><font color="#191995" size=3><b>List of Test to be Financially Cleared</b></font></td>
					</tr>
					</table>
					<form action="listTestInsClear.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<b>See Test Side:	</b>
						<Select name=txtSide ID="Select1">
											<Option>
											<Option>Pre KP Tx
											<Option>Pre Liver Tx
											<Option>Post KP Tx
											<Option>Post Liver Tx
											</Select>
					<input type=submit name=btnSubmit value="GO" ID="Submit1">
					</form>
					<br>
						<form action="listTestInsClear.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

						<%

						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						if Len(Request.Form("txtside"))>0 then%>
						<input type="hidden" name="txtside" value="<%=Request.Form("txtside")%>" ID="Hidden1">
						<%
						strSQL = "Select * from max_adm.qTestClear where TestingSide='"&Request.Form("txtside")&"' ORDER BY TestDueDate, PatientID "
						Else
						strSQL = "Select * from max_adm.qTestClear ORDER BY TestDueDate, PatientID "
						End If
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>


						<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save" ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
							<%End IF%>

						<Table border=1 >
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Clear</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Entered</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Ordered</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Patient Status</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Test Name<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Due Date</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Prim Insurance</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Sec Insurance</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Comments</th>

						<%Do While not objRS.EOF%>

						<%Set objRSIns1 =  Server.CreateObject("ADODB.Recordset")
						objRSIns1.Open  "Select OrderNum, Type, GroupName, NetworkName, PlanName, Inactive from Insurance Where PatientID =" &objRS("PatientID")&" and Inactive=0 and OrderNum=1 ", Oconn, 1, 3

						Set objRSIns2 =  Server.CreateObject("ADODB.Recordset")
						objRSIns2.Open  "Select OrderNum, Type, GroupName, NetworkName, PlanName, Inactive from Insurance Where PatientID =" &objRS("PatientID")&" and Inactive=0 and OrderNum=2 ", Oconn, 1, 3
						%>

						<TR>
						<td align="center"><input type=checkbox name="txtCleared<%=objRS("ScheduleID")%>" value=1 ></td>
						<TD align="center"><%=objRS("TestingSide") &" "&objRS("Requestor")&" "&objRS("DateEntered")%> &nbsp; </TD>
						<TD align="center"><%=objRS("EmployLName")&" "&objRS("DateOrdered")%> &nbsp; </TD>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=insur&page=vbs/patient/insurance1.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD align="center"><%=objRS("TestName")&" "&objRS("Other")%> &nbsp; </TD>
						<td align="center"><%=objRS("TestDueDate")%></td>
						<td align="center"> <%If not objRSIns1.EOF then response.Write objRSIns1("type")&", "&objRSIns1("GroupName")&", "&objRSIns1("NetworkName")&", "&objRSIns1("PlanName")%>&nbsp;</td>
						<td align="center"> <%If not objRSIns2.EOF then response.Write objRSIns2("type")&", "&objRSIns2("GroupName")&", "&objRSIns2("NetworkName")&", "&objRSIns2("PlanName")%>&nbsp;</td>
						<TD align="center"><textarea rows=2 cols=30 name=txtComments<%=objRS("ScheduleID")%>><%=objRS("Comments")%></textarea></TD>
						</TR>
							<%
							objRSIns1.Close
							Set objRSIns1 = Nothing

							objRSIns2.Close
							Set objRSIns2 = Nothing

							objRS.MoveNext

						Loop%>
						</table>
						<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
							<%End IF%>
						</form>
					<%objRS.Close
					Set objRS = Nothing
		            objRS3.Close
		            Set objRS3 = Nothing
				    If Len(Request.QueryString("ID")) > 0 Then
		              objRS2.Close
		              Set objRS2 = Nothing
		              Set objParm2 = Nothing
		              Set objCmd2 = Nothing
		            End If
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>


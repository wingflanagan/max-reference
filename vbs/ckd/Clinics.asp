<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtNewVisitDate,"The Visit Date is empty")==false) {txtNewVisitDate.focus(); return false;};
		if (txtNewProgram.selectedIndex == 0) {alert('The Program is empty'); txtNewProgram.focus(); return false;};
		}
		}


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


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd3
					Dim objCmd5
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim ObjRS1
					Dim ObjRS4
					Dim ObjRS3
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim strInsert
					Dim strValues

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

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
					%>

			<tr>

				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<%


' *******************************************************************************************************
' * Step1: Display the clinic list of a selected patient from scrollbar
' *******************************************************************************************************

If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select PatientID, CKDID from CKDClinic where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE CKDClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& Cstr(Request.QueryString("ID")) & ""
					strSQL = strSQL & ", Resident = '"& Cstr(Request.Form("txtResident"&objRS1("CKDID")))&"'"
					strSQL = strSQL & ", Status = '"& Cstr(Request.Form("txtStatus"&objRS1("CKDID")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (CKDID =" & objRS1("CKDID")&") "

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


				If Len(Request.Form("txtNewVisitDate"))>0 and Len(Request.Form("txtNewClinicType"))>0 and Len(Request.Form("cboUPIN"))>0 Then

							'Start building the SQL string
							strInsert = "Insert into CKDClinic (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", VisitDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitDate"))&"' "

							strInsert = strInsert & ", ClinicType"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewClinicType"))&"' "
							strInsert = strInsert & ", Attending"
							strValues = strValues &", '" & Cstr(Request.Form("cboUPIN"))&"' "
							strInsert = strInsert & ", Resident"
							strValues = strValues &", '" & Cstr(Request.Form("txtResident"))&"' "
							strInsert = strInsert & ", Status"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewStatus"))&"' "

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute
							
							Dim maxnum
					        'Get autonumber field value of record just inserted
					        strSQL="SELECT Max(CKDID) AS maxnum FROM CKDClinic"
					        Set objRS1 = oConn.Execute(strSQL)
					        maxnum = objRS1("maxnum").Value
					        Set objRS1 = Nothing

							'Close and dereference database objects
							Set objCmd = Nothing
							
			    	'Insert previous problems in new clinic visit			

							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from CKDPbList Where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3

							Do While not objRS1.EOF

								'Start building the SQL string
								strInsert = "Insert into CKDPbList (PatientID"
								strValues = "Values (" &CStr(Request.QueryString("ID")) & " "
								
								strInsert = strInsert & ", CKDID"
					            strValues = strValues &", '"& Cstr(maxnum) & "' "
					
					            strInsert = strInsert & ", Problem"
				        	    strValues = strValues &", '"& Cstr(objRS1("Problem")) & "' "
				        	    
				        	    If Len(objRS1("OrderNum"))>0 then
				        	    strInsert = strInsert & ", OrderNum"
				        	    strValues = strValues &", '"& Cint(objRS1("OrderNum")) & "' "
				        	    End If

								'Create the command object
								Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								Set objCmd.ActiveConnection = oConn
								objCmd.CommandText = strInsert &") "& strValues &")"
								objCmd.CommandType = adCmdText

								'Execute the command
								objCmd.Execute

								'Close and dereference database objects
								Set objCmd = Nothing
							objRS1.MoveNext
			    	        Loop
							objRS1.Close
							Set objRS1 = Nothing

					End If
					
					
					
					
					

End If

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from qCKDClinic Where (PatientID =" & Request.QueryString("ID")&") order by VisitDate desc", oConn, 1, 3

					%>

					<br><br>List of CDK Clinic Visits</p>
					<form   action="Clinics.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<Table border=1 >

							<th  bgcolor="#dbdbdb" align="center">Visit Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Type <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Status <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Attending <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Resident</th>

						

						<TR><TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewClinicType>
											<Option value="">
											<Option value="Initial">Initial
											<Option value="Return">Return
											</Select></TD>
							<TD align="center"><Select name=txtNewStatus>
											<Option value="Scheduled">Scheduled
											<Option value="Cancelled">Cancelled
											<Option value="No Show">No Show
											<Option value="Note Created">Note Created
											</Select></TD>
							<td>
								<select name=cboUPIN>
                                <option>
								<option value="G43947">Anderson
								<option value="A06450">Davis
								<option value="H71195">Jefferson
								<option value="H90399">Pichler

								</select>	</td>
							<TD align="center"><input type=text name="txtResident" maxlength=50  size=19 ></TD>

							<td align="center"><input type=submit name=btnSubmit value="Save"></td>

							</TR>
						
							<%Do While not objRS.EOF%>
							<TR>
							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=ckd&page=vbs/ckd/system.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							

							<TD align="center"><%=objRS("ClinicType")%>&nbsp; </TD>
							<TD align="center"><Select name="txtStatus<%=objRS("CKDID")%>">
											<Option <% If objRS("Status")="Scheduled" Then Response.Write "Selected"%>>Scheduled
											<Option <% If objRS("Status")="Cancelled" Then Response.Write "Selected"%>>Cancelled
											<Option <% If objRS("Status")="No Show" Then Response.Write "Selected"%>>No Show
											<Option <% If objRS("Status")="Note Created" Then Response.Write "Selected"%>>Note Created
											</Select></TD>
							<TD align="center"><%=objRS("Name")%>&nbsp; </TD>
							<TD align="center"><input type=text name="txtResident<%=objRS("CKDID")%>" maxlength=50  size=19 value="<%=objRS("Resident")%>"></TD>

							</TR>
							<%objRS.MoveNext
							Loop%>
							</form>
					</table>
					<br>


					<%objRS.Close
					Set objRS = Nothing

					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>


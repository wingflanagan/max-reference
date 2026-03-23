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

// End script hiding -->



	</SCRIPT>

	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim MindRS
					Dim MindRS1
					Dim conn_mind
					Dim conn_mindh
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim SQL
					Dim MRN
					Dim conn_amalga
					Dim result
					Dim amalgaRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim strSQL3
					Dim TiterLevel
					Dim TiterDate
					Dim myMail
					Dim LabsDate

					Dim PCRResult
					Dim HBVsAGResult
					Dim HBVeabResult
					Dim HBVeagResult
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")


					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")


					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")




					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select TxID, TxDate, ReferralID, LiverType From Transplants Where PatientID="&Request.QueryString("ID")&" and Len(LiverType)>0 order by TxDate Desc" , oConn, 1, 3
					If not objRS.EOF then
						Dim DateOfTx
						DateOfTx = objRS("TxDate")
					End If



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


				<td valign="top" width="597">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")&" "&DateOfTx%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
				<hr>
			<%
				Dim Diagnosis1
				Diagnosis1=" "
				Dim Diagnosis2
				Diagnosis2=" "

					If objRS2("HospitalNum")="#-##-##-##" then
					MRN = "U"
					Else
					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
					ENd If

			If not objRS.EOF then
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				strSQL3 = "Select PrimDx, SecDx, PrimDxSpecify, SecDxSpecify from PreTxLClinical Where (ReferralID =" & objRS("ReferralID")&")"
				objRS3.Open strSQL3, Oconn, 1, 3
				If not objRS3.EOF then
						Diagnosis1=objRS3("PrimDx")&" "&objRS3("PrimDxSpecify")
						Diagnosis2=objRS3("SecDx")&" "&objRS3("SecDxSpecify")
				End If


				objRS3.Close
				Set objRS3 = Nothing

			End if

			objRS.Close
			Set objRS = Nothing

			%>





		<%If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "Laboratory = '" &Cstr(newstr(Request.Form("txtLaboratory"))) & "'"

					strSQL = strSQL & ", PrimeCare = '" &Cstr(newstr(Request.Form("txtPrimeCare"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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



					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from IDTBTherapy where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update table
						strSQL = "UPDATE IDTBTherapy SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"

						If Len(Request.Form("txtStartDate"&objRS1("TBID")))=0 Then
						strSQL = strSQL & ", StartDate = Null"
					    Else
						strSQL = strSQL & ", StartDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtStartDate"&objRS1("TBID"))) & "'"
					    End If

					    If Len(Request.Form("txtStopDate"&objRS1("TBID")))=0 Then
						strSQL = strSQL & ", StopDate = Null"
					    Else
						strSQL = strSQL & ", StopDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtStopDate"&objRS1("TBID"))) & "'"
					    End If

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("TBID"))))&"'"

						strSQL = strSQL & ", Labs = '"& Cstr(newstr(Request.Form("txtLabs"&objRS1("TBID"))))&"'"
						strSQL = strSQL & ", AnticipatedStop = '"& Cstr(newstr(Request.Form("txtAnticipatedStop"&objRS1("TBID"))))&"'"
						strSQL = strSQL & ", Diagnosis = '"& Cstr(newstr(Request.Form("txtDiagnosis"&objRS1("TBID"))))&"'"


						strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"&objRS1("TBID"))))&"'"



						'Set the Where clause
						strSQL = strSQL & " Where (TBID =" & objRS1("TBID")&") "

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

                 If Len(Request.Form("txtNewStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into IDTBTherapy (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewStartDate"))&"' "

					If Len(Request.Form("txtNewStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewStopDate"))&"' "
                    End If

					If Len(Request.Form("txtNewLabs"))>0 Then
					strInsert = strInsert & ", Labs"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLabs")))&"' "
					End If

					If Len(Request.Form("txtNewMedications"))>0 Then
					strInsert = strInsert & ", Medications"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewMedications")))&"' "
					End If

					If Len(Request.Form("txtNewDiagnosis"))>0 Then
					strInsert = strInsert & ", Diagnosis"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDiagnosis")))&"' "
					End If

					If Len(Request.Form("txtNewAnticipatedStop"))>0 Then
					strInsert = strInsert & ", AnticipatedStop"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAnticipatedStop")))&"' "
					End If

					If Len(Request.Form("txtNewComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComments")))&"' "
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
				End If

                objRS2.Requery

				End If


		%>
			<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
			objRS3.Open "Select * From IDTBTherapy where PatientID ="&Request.QueryString("ID")&"  order by StartDate desc" , oConn, 1, 3

				%>

				<form action="TBTherapyManagmt.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate" ID="Form1">
				<input type="hidden" name="Action" value="Update" ID="Hidden1">
				<font color="#191995" size=3><b>Transplant TB Therapy</b></font><br /><br />
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
				    <%if objRS2("PatientType")<>"Infectious Disease" then %>
					<tr> <td colspan="2"><p>Tx Diagnosis: <font color="Red"><%=Diagnosis1&" "&Diagnosis2%></font></p></td>
					</tr>
					<%end if %>
					<tr> <td><p>Labs from: <font color="Blue"><input type=text name="txtLaboratory"  size=70 value="<%=objRS2("Laboratory")%>" ></font></p></td>
					</tr>
					<tr> <td><p>Primary Care Clinic: <font color="Blue"><input type=text name="txtPrimeCare" size=65 value="<%=objRS2("PrimeCare")%>" ></font></p></td>
					</tr>
			</table>
			<%if FullAccess then%>
				<input type=submit name=btnSubmit value="Save">
					<%end If%>
		<hr color="#191995">


			<Table border=1 cellpadding="0" cellspacing="0" width="70%">
				<th bgcolor="#dbdbdb"><font size="-2">Start Date<font color="Red">*</font></font></th>
				<th bgcolor="#dbdbdb"><font size="-2">Stop Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">Anticipated Stop</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">Diagnosis</font></th>
			    <th bgcolor="#dbdbdb"><font size="-2">Medications</font></th>
			    <th bgcolor="#dbdbdb"><font size="-2">Labs</font></th>
			    <th bgcolor="#dbdbdb"><font size="-2">Comments</font></th>

                <tr>
					<td align="center"><font size="-2"><input type=text name="txtNewStartDate" onBlur="validate_date(this,'Start Date')" maxlength=10 size=7  ></td>
					<td align="center"><font size="-2"><input type=text name="txtNewStopDate" onBlur="validate_date(this,'Stop Date')" maxlength=10 size=7  ></td>
					<td align="center"><font size="-2"><input type=text maxlength=50 size=17  name="txtNewAnticipatedStop"></TD>
				    <td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtNewDiagnosis"></textarea></TD>
				    <td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtNewMedications"></textarea></TD>
				    <td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtNewLabs"></textarea></TD>
					<td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtNewComments"></textarea></td>
				</tr>
			<%

				Do While not objRS3.EOF

					 result = ""

					 set objRS5 = Server.CreateObject("ADODB.Recordset")
				    objRS5.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate = '" & objRS3("LastLabsDate") & "'  " , oConn, 1, 3
				    if not objRS5.EOF then

			            result = objRS5("LabValue")

			        End If
			        objRS5.Close
					Set objRS5 = Nothing

					if len(result)=0 then


			        MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

			            sql = "SELECT DISTINCT code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm = '" & objRS3("LastLabsDate") & "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq"


                	    Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
					     ElseIf Len(MindRS("result_txt")) > 0 Then
					        result = MindRS("result_txt")
					        If IsNumeric(result) Then
					         result = Round(result,2)&" "&MindRS("test_units")
					        End If
					     End If
					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					     If MindRS1("result") > -1 Then
					     result = Cstr(Round(MindRS1("result"),2))&" "&MindRS1("test_units")
					   ElseIf Len(MindRS1("result_txt")) > 0 Then
					     result = MindRS1("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)&" "&MindRS1("test_units")
					     End If
					   End If

					   End If
					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If

			        End If%>




				<tr>
					<td align="center"><font size="-2"><input type=text name="txtStartDate<%=objRS3("TBID")%>" onBlur="validate_date(this,'Start Date')" maxlength=10 size=7 value="<%=objRS3("StartDate")%>" ></td>
					<td align="center"><font size="-2"><input type=text name="txtStopDate<%=objRS3("TBID")%>" onBlur="validate_date(this,'Stop Date')" maxlength=10 size=7 value="<%=objRS3("StopDate")%>" ></td>
					<td align="center"><font size="-2"><input type=text name="txtAnticipatedStop<%=objRS3("TBID")%>" value="<%=objRS3("AnticipatedStop")%>" ></TD>
				    <td align="center"><font size="-2"><textarea rows=4 cols=20 maxlength=50 size=17  name="txtDiagnosis<%=objRS3("TBID")%>"><%=objRS3("Diagnosis")%></textarea></TD>
				    <td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtMedications<%=objRS3("TBID")%>"><%=objRS3("Medications")%></textarea></TD>
				    <td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtLabs<%=objRS3("TBID")%>"><%=objRS3("Labs")%></textarea></TD>
					<td align="center"><font size="-2"><textarea rows=4 cols=20 name="txtComments<%=objRS3("TBID")%>"><%=objRS3("Comments")%></textarea></td>
					</tr>

			<%

				objRS3.MoveNext
				Loop%>

			</table>
			</form>

			<%	objRS3.Close
				Set objRS3 = Nothing%>

			<%
					UserRS.Close
					Set UserRS=Nothing

						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing

					conn_mindh.Close
					Set conn_mindh = Nothing
						%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


